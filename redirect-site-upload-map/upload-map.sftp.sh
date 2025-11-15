#!/bin/bash

LOCAL_FILE="/home/arul/auto-scripts/professional-site-scripts/redirect-site-upload-map/redirect-slugs/tech-blogs.map"
REMOTE_USER="root"
REMOTE_HOST="74.208.74.61"
REMOTE_FILE="/root/redirect-slugs/tech-blogs.map"
KEY_PATH="/home/arul/.ssh/id_rsa"

sftp -i "$KEY_PATH" ${REMOTE_USER}@${REMOTE_HOST} <<EOF
put ${LOCAL_FILE} ${REMOTE_FILE}
bye
EOF

