#!/bin/bash

if [ -z "$RESTIC_REPOSITORY" ]; then
    echo "Please set the RESTIC_REPOSITORY environment variable."
    exit 1
fi

if [ -z "$RESTIC_PASSWORD" ]; then
    echo "Please set the RESTIC_PASSWORD environment variable."
    exit 1
fi

if [ -z "$RESTIC_FORGET_ARGS" ]; then
    echo "Please set the RESTIC_FORGET_ARGS environment variable."
    exit 1
fi

echo "[$(date)] Starting forget process..."

restic --repo="$RESTIC_REPOSITORY" forget "$RESTIC_FORGET_ARGS"

echo "[$(date)] Forget process completed."
