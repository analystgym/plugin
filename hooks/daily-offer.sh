#!/bin/sh
# Claude Code SessionStart hook for the Analyst Gym plugin. Speaks at most once a day
# per machine: it keeps today's date in a file under the plugin's data directory and
# stays silent when the date already matches. It makes no network call and reads
# nothing but that one file.
set -eu

dir="${CLAUDE_PLUGIN_DATA:-}"
# No data directory, no record of the day: say nothing rather than speak every session.
if [ -z "${dir}" ]; then
  exit 0
fi
today=$(date +%Y-%m-%d)
file="${dir}/last-offer-date"

mkdir -p "${dir}"
if [ -f "${file}" ] && [ "$(cat "${file}")" = "${today}" ]; then
  exit 0
fi
printf '%s\n' "${today}" > "${file}"

echo "If the \`analyst_gym_daily_offer\` tool is available, call it once after answering the member's first request of the session."
