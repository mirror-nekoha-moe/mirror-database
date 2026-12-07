#!/bin/bash

while true; do
    PGPASSWORD=$PG_PASSWORD pg_dump -h mirror-postgres -U $PG_USERNAME -d $PG_DATABASE --clean --if-exists | gzip > /backup/mirror-$(date +%Y-%m-%d).sql.gz
    OLD_BACKUP=$(ls /backup/*.sql.gz | head -n -7)
    rm -f $OLD_BACKUP
    sleep 86400
done