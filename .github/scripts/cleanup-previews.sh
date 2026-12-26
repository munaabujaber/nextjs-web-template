#!/usr/bin/env bash
set -euo pipefail

branch=$1
keep=${2:-}
api=https://api.vercel.com
auth="Authorization: Bearer $VERCEL_TOKEN"

curl -fsSG "$api/v7/deployments" -H "$auth" \
  -d "projectId=$VERCEL_PROJECT_ID" \
  -d target=preview -d limit=100 \
  --data-urlencode "branch=$branch" |
  jq -r --arg branch "$branch" --arg keep "$keep" '
    .deployments[]
    | select(.projectId == env.VERCEL_PROJECT_ID)
    | select(.target == null and .customEnvironment == null)
    | select(.meta.githubCommitRef == $branch and .meta.previewPr)
    | select("https://\(.url)" != $keep)
    | .uid
  ' |
  while read -r id; do
    echo "Deleting preview $id"
    curl -fsS -X DELETE -H "$auth" "$api/v13/deployments/$id" -o /dev/null
  done
