#!/bin/bash
# sbx state is per user, so run as the learner. Adjust the grep to the real
# command output.
runuser -l learner -c 'sbx settings get feature.sandbox-display' | grep -qi true
