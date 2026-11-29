#!/usr/bin/env bash
# Usage: scripts/setup-labels.sh org/repo   (idempotent)
set -euo pipefail
repo="${1:?usage: $0 org/repo}"
mk() { gh label create "$1" --repo "$repo" --color "$2" --description "$3" --force; }
mk team:sde     1d76db "SDE team"
mk team:ml      5319e7 "ML team"
mk needs-human  d93f0b "Agents stopped; human input needed"
mk in-progress  fbca04 "Claimed and being worked on"
mk blocked      b60205 "Waiting on something"
mk sub-task     c5def5 "Sub-issue created by a lead"
mk agent:sonnet 0e8a16 "Coding agent: Claude Sonnet (default for sub-tasks)"
mk agent:haiku  bfd4f2 "Coding agent: Claude Haiku (small/mechanical tasks)"
mk deploy       0052cc "Owner: build + host this repo (public URL); dispatcher closes the issue with the URL"
mk undeploy     cccccc "Owner: take this repo's app down (data kept)"
mk team:admin   000000 "Owner: admin request (create a repo); handled by the dispatcher, not agents"
