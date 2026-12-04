#!/usr/bin/env bash
# Forward the interactive Codex CLI's terminal notifications to Blip.

if [[ ! -t 0 || ! -t 1 ]]; then
    exec codex "$@"
fi

forward_notifications() {
    local frame message level payload
    local blip_url="${BLIP_URL:-http://127.0.0.1:7788}"
    local prefix=']777;notify;Codex;'
    while IFS= read -r -d $'\033' frame; do
        [[ $frame == "$prefix"* ]] || continue
        message=${frame#"$prefix"}
        case $message in
            'Approval requested'*|'Codex wants to edit '*|'Plan mode prompt: '*|'Question: '*) level=critical ;;
            *) level=normal ;;
        esac
        payload=$(jaq -nc \
            --arg title "Codex · ${PWD##*/}" --arg body "$message" \
            --arg level "$level" --arg id "codex-tui-$$" \
            '{title: $title, body: $body, level: $level, id: $id, source: "codex"}') || continue
        curl --silent --output /dev/null --max-time 1 --noproxy '*' \
            --header 'Content-Type: application/json' --data-binary "$payload" \
            "${blip_url%/}/notify" || true
    done
}

exec {log_fd}> >(forward_notifications)
forward_pid=$!

printf -v command '%q ' env "SHELL=${SHELL:-/bin/bash}" codex \
    -c 'tui.notification_method="osc777"' \
    -c 'tui.notification_condition="always"' \
    -c 'tui.notifications=["agent-turn-complete","approval-requested","plan-mode-prompt","async-question"]' \
    "$@"

# util-linux script keeps the terminal interactive and copies output into the pipe.
SHELL=/bin/bash /usr/bin/script -qef --force --log-out "/proc/self/fd/$log_fd" \
    -c "exec $log_fd>&-; exec $command"
status=$?
exec {log_fd}>&-
wait "$forward_pid"
exit "$status"
