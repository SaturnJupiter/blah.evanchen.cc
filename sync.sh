#!/usr/bin/env bash
set -euxo pipefail

make all

[[ -f blah.pdf ]] || {
  echo "ERROR: blah.pdf not found in top directory"
  exit 1
}
[[ -e blah.pdf ]]

rclone copyto -v --progress blah.pdf web:textbooks/blah.pdf
#
# Records the commit that was last deployed
git rev-parse HEAD >.last-sync
