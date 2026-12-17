#!/bin/bash
# sbx state is per user, so run as the learner. Adjust the greps to the real
# command output.
runuser -l learner -c 'sbx ls' | grep -q 'vscode-demo' || exit 1
runuser -l learner -c 'sbx exec vscode-demo pgrep -f code' >/dev/null 2>&1
