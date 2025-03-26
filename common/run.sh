#!/bin/bash
# Save all current environment variables so that they are available in the cron jobs.
printenv > /etc/environment
# >> /var/log/backup.log 2>&1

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

if [ -n "$BACKUP_CRON" ] && [ -n "$CHECK_CRON" ] && [ -n "$FORGET_CRON" ]; then
    echo "BACKUP_CRON, CHECK_CRON, and FORGET_CRON are set, enabling all cron jobs."
fi

# >> /var/log/backup.log 2>&1
rm -f /etc/crontabs/root
echo "$BACKUP_CRON /usr/local/bin/rustic_backup.sh" >> /etc/crontabs/root
# RESTIC_BACKUP_ARGS

if [ -n "$CHECK_CRON" ]; then
    echo "CHECK_CRON is set, enabling check cron job."
    echo "$CHECK_CRON /usr/local/bin/rustic_check.sh" >> /etc/crontabs/root
fi
# RESTIC_CHECK_ARGS

if [ -n "$FORGET_CRON" ]; then
    echo "FORGET_CRON is set, enabling forget cron job."
    echo "$FORGET_CRON /usr/local/bin/rustic_forget.sh" >> /etc/crontabs/root
fi
# RESTIC_FORGET_ARGS

cat /etc/crontabs/root

exec crond -f -l 2
