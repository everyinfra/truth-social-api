#!/usr/bin/env bash
# Truth Social API 的 curl 示例：所有能力都发到同一个地址，只换 action 和 params。
# curl examples for the Truth Social API: every capability uses the same URL; only action and params change.
#
#   export EVERYINFRA_API_KEY=<your API key>
#   bash examples/curl.sh profile realDonaldTrump    # 账号短名 / a username
#   bash examples/curl.sh user_posts realDonaldTrump
#   bash examples/curl.sh post "<post url>"          # posts 结果里的 url / the url from a posts result
#   bash examples/curl.sh trending
set -euo pipefail
: "${EVERYINFRA_API_KEY:?Set EVERYINFRA_API_KEY first: https://everyinfra.com/docs#quickstart}"
action=${1:?"usage: bash examples/curl.sh <profile|user_posts|post|trending> <value>"}
value=${2:-}
need() { [ -n "$value" ] || { echo "value: a username or a post url" >&2; exit 2; }; }

case "$action" in
  profile | user_posts) need; params="{\"username\":\"$value\"}" ;;
  post)                 need; params="{\"url\":\"$value\"}" ;;
  trending)             params="{}" ;;
  *) echo "unknown action: $action (use profile, user_posts, post or trending)" >&2; exit 2 ;;
esac

curl -sS -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"platform\":\"truth_social\",\"action\":\"$action\",\"params\":$params}"
echo
