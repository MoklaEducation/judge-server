#!/usr/bin/env bash
set -euo pipefail

export DMOJ_IN_DOCKER=1
export PYTHONUNBUFFERED=1
export LANG=C.UTF-8
export PYTHONIOENCODING=utf8
cd /judge

case "${1:-}" in
  run) command=(/env/bin/dmoj) ;;
  cli) command=(/env/bin/dmoj-cli) ;;
  test) command=(/env/bin/python3 -m dmoj.testsuite testsuite) ;;
  *)
    printf 'Usage: judge-entrypoint.sh [run|cli|test] [arguments...]\n' >&2
    exit 2
    ;;
esac
shift
export HOME=/home/judge
if [[ -f /home/judge/.profile ]]; then
  source /home/judge/.profile
fi
exec setpriv --reuid judge --regid judge --clear-groups "${command[@]}" "$@"
