#!/usr/bin/env bash

set -euo pipefail

source .env

if ! command -v lftp >/dev/null 2>&1; then
  echo "Error: lftp is required."
  echo "Install it with: sudo apt install lftp"
  exit 1
fi

EXCLUDE_OPTIONS=""

if [[ -n "${FTP_EXCLUDE:-}" ]]; then
  for pattern in ${FTP_EXCLUDE}; do
    EXCLUDE_OPTIONS+=" --exclude-glob \"${pattern}\""
  done
fi

echo "Deploying dist/${PROJECT_NAME}/browser/ to ${FTP_USER}@${FTP_HOST}:${FTP_PATH}/"

lftp -u "${FTP_USER},${FTP_PASSWORD}" "sftp://${FTP_HOST}" <<LFTP
set cmd:fail-exit yes
set sftp:auto-confirm yes
mirror \
  --reverse \
  --delete \
  --verbose \
  ${EXCLUDE_OPTIONS} \
  "dist/${PROJECT_NAME}/browser/" \
  "${FTP_PATH}/"
bye
LFTP

echo "Deployment completed."
