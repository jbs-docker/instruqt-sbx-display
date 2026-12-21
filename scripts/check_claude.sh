#!/bin/bash
# sbx state is per user, so run as the learner. Adjust the grep to the real
# `sbx ls` output.
runuser -l learner -c 'sbx ls' | grep -q 'claude-demo' || exit 1
ls /home/learner/sales-demo/*.py >/dev/null 2>&1
