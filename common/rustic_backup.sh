#!/bin/bash
if [ -z "$RESTIC_REPOSITORY" ]; then
    echo "Please set the RESTIC_REPOSITORY environment variable."
    exit 1
fi

if [ -z "$RESTIC_BACKUP_PATH" ]; then
    echo "Please set the RESTIC_BACKUP_PATH environment variable."
    exit 1
fi

if [ -z "$RESTIC_PASSWORD" ]; then
    echo "Please set the RESTIC_PASSWORD environment variable."
    exit 1
fi

if [ -z "$BACKUP_CRON" ]; then
    echo "Please set the RESTIC_PASSWORD environment variable."
    exit 1
fi

# If repository is not initialized, run `restic init`
if ! restic snapshots --repo "$RESTIC_REPOSITORY" &>/dev/null; then
    echo "Repository not initialized. Running restic init..."
    restic init --repository-version 2 --repo "$RESTIC_REPOSITORY"
fi

#restic init --repository-version 2 --repo hyperworldv2restic --repo hyperworldv2 backup --tag 20-02-2022 worlds
#restic --repo worlds snapshots
#restic --repo RPI-restic restore latest --target RPI/BOOT3rs
#restic --repo hyperworldv2 tag 0c9349e9 --add 11-01-2022
#restic --repo hyperworldv2 forget 8659da06
#restic --repo hyperworldv2 prune

echo "[$(date)] Starting backup process..."

restic --verbose --repo "$RESTIC_REPOSITORY" backup "$RESTIC_BACKUP_ARGS" "$RESTIC_BACKUP_PATH"

echo "[$(date)] Backup process completed."

restic --repo "$RESTIC_REPOSITORY" snapshots
