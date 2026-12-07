#!/bin/bash

BACKUP_DIR=../mirror-storage/backup

DUMP=$1
if [ -z "$DUMP" ]; then
    DUMP=$(cd $BACKUP_DIR && ls *.sql.gz | tail -n 1)
fi

read -p "Replace the mirror database with $DUMP? (y/n) " input
if [ "$input" != "y" ]; then
    exit 1
fi

CMD='PGPASSWORD=$PG_PASSWORD psql -h mirror-postgres -U $PG_USERNAME -d $PG_DATABASE --single-transaction -v ON_ERROR_STOP=1'
zcat $BACKUP_DIR/$DUMP | podman exec -i mirror-backup bash -c "$CMD"