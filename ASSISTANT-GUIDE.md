# Driving the factory from GitHub (for the owner's assistant, e.g. Instinct)

Everything is a GitHub issue in a `TopTierSlop/*` repo. The dispatcher polls every 2 minutes, then comments on the issue and closes it when done. Only labels added by the owner (`devashar13`) or the assistant (`toptierslopbot`) count.

## 1. Give agents work
Open an issue in the repo with label **`team:sde`** (or `team:ml`). Body: goal, acceptance criteria (checkboxes), out of scope.
Sonnet plans it into `sub-task` issues, Claude agents open PRs, Haiku reviews and merges (the `factory` repo is never auto-merged; the owner merges there), and the parent is closed with a summary.
- To skip planning, write the sub-issue yourself: labels `team:sde` + `sub-task` (+ `agent:haiku` for small, mechanical work) and a last line `Parent: #<n>`.
- If the app should be hosted, add this line to the body: "Must include a Dockerfile at repo root; the server must listen on $PORT (default 8080)".

## 2. Deploy / user-test an app
Open an issue in the app's repo with label **`deploy`** (no team label). The body is optional:
```
ref: main            # branch to deploy (default main)
public: no           # tailnet only (default: public)
autodeploy: no       # don't redeploy on every merge to main (default: follow main)
```
The dispatcher builds the image, health-checks it, comments `URL: https://<repo>.2-29-98-90.sslip.io` and closes the issue. Apps deployed from `main` then **redeploy automatically after every merge**, so test the URL, file bugs as `team:sde` issues, and re-test after the fix merges.
Label **`undeploy`** takes it down (data is kept). Max 3 apps at once. A failure leaves the issue open with `needs-human` and the build logs in a comment.

## 3. Create a new repo (admin)
Open an issue (any repo, `factory` is fine) with label **`team:admin`**:
```
Repo: my-new-app
Description: one line
Visibility: private          # default private
Kickoff title: Build the MVP # optional
## Kickoff
What the agents should build first (goal + acceptance criteria). This becomes a team:sde issue in the new repo.
```
The dispatcher creates `TopTierSlop/my-new-app` with a README and the factory labels, opens the kickoff issue so agents start right away, comments the link and closes. It only creates repos; it never deletes, renames or changes visibility. Max 3 per day.

## Status / pausing
- Add the `blocked` label to pause any issue; remove it to resume. `needs-human` means the factory stopped and wants the owner.
- Status comments follow `prompts/status-format.md` (`FROM / STATUS / NOTE`).
