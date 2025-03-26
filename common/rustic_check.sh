#!/bin/bash

if [ -z "$RESTIC_REPOSITORY" ]; then
    echo "Please set the RESTIC_REPOSITORY environment variable."
    exit 1
fi

if [ -z "$RESTIC_PASSWORD" ]; then
    echo "Please set the RESTIC_PASSWORD environment variable."
    exit 1
fi

if [ -z "$RESTIC_CHECK_ARGS" ]; then
    echo "Please set the RESTIC_CHECK_ARGS environment variable."
    exit 1
fi

echo "[$(date)] Starting Check process..."

restic --repo="$RESTIC_REPOSITORY" check "$RESTIC_CHECK_ARGS"

echo "[$(date)] Check process completed."
