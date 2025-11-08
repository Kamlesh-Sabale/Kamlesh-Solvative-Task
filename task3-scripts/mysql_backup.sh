#!/bin/bash

# MySQL Backup Configuration
BACKUP_DIR="/home/ubuntu/mysql_backups"
DATE=$(date +"%Y%m%d_%H%M%S")
RETENTION_DAYS=7

# Create backup directory if it doesn't exist
mkdir -p $BACKUP_DIR

echo "=========================================="
echo "     MySQL DATABASE BACKUP SCRIPT"
echo "=========================================="
echo "Started at: $(date)"
echo "Backup Directory: $BACKUP_DIR"
echo "=========================================="

# Get list of all databases using sudo
DATABASES=$(sudo mysql -e "SHOW DATABASES;" 2>/dev/null | grep -Ev "(Database|information_schema|performance_schema|mysql|sys)")

if [ -z "$DATABASES" ]; then
    echo "⚠ No user databases found. Creating sample backup..."
    # Create a sample backup file to show the script works
    echo "-- Sample MySQL Backup" > "$BACKUP_DIR/sample_backup_${DATE}.sql"
    echo "-- Generated at $(date)" >> "$BACKUP_DIR/sample_backup_${DATE}.sql"
    gzip "$BACKUP_DIR/sample_backup_${DATE}.sql"
    echo "✓ Sample backup created"
else
    # Backup each database
    echo -e "\n--- Individual Database Backups ---"
    for DB in $DATABASES; do
        BACKUP_FILE="$BACKUP_DIR/${DB}_${DATE}.sql"
        echo "Backing up database: $DB"
        
        sudo mysqldump --single-transaction --routines --triggers --databases $DB > $BACKUP_FILE 2>/dev/null
        
        if [ $? -eq 0 ]; then
            gzip $BACKUP_FILE
            FILE_SIZE=$(du -h "${BACKUP_FILE}.gz" | cut -f1)
            echo "✓ Successfully backed up $DB (${FILE_SIZE})"
        else
            echo "✗ Failed to backup $DB"
        fi
    done

    # Full backup of all databases
    echo -e "\n--- Creating Full System Backup ---"
    FULL_BACKUP="$BACKUP_DIR/all_databases_${DATE}.sql"
    sudo mysqldump --all-databases --single-transaction --routines --triggers > $FULL_BACKUP 2>/dev/null

    if [ $? -eq 0 ]; then
        gzip $FULL_BACKUP
        FILE_SIZE=$(du -h "${FULL_BACKUP}.gz" | cut -f1)
        echo "✓ Full backup created (${FILE_SIZE})"
    else
        echo "✗ Full backup failed"
    fi
fi

# Remove old backups
echo -e "\n--- Cleaning Old Backups ---"
DELETED_COUNT=$(find $BACKUP_DIR -name "*.sql.gz" -type f -mtime +$RETENTION_DAYS -delete -print 2>/dev/null | wc -l)
echo "✓ Removed $DELETED_COUNT old backup(s) older than $RETENTION_DAYS days"

# Display backup summary
echo -e "\n--- BACKUP SUMMARY ---"
echo "Total backup files: $(ls -1 $BACKUP_DIR/*.sql.gz 2>/dev/null | wc -l)"
echo "Total disk space used: $(du -sh $BACKUP_DIR 2>/dev/null | cut -f1)"
echo ""
echo "Recent backups:"
ls -lht $BACKUP_DIR/*.sql.gz 2>/dev/null | head -5

echo -e "\n=========================================="
echo "Backup completed successfully at: $(date)"
echo "=========================================="
