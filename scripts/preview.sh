#!/bin/sh
set -eu
# Allow git history reads when the checkout belongs to another user.
export GIT_CONFIG_COUNT=1
export GIT_CONFIG_KEY_0=safe.directory
export GIT_CONFIG_VALUE_0=/site
jekyll_command=$1
shift
exec bundle exec jekyll "$jekyll_command" --destination /tmp/rleaf-site --disable-disk-cache "$@"
