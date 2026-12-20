set -e

DATE=$(date +%Y%m%d_%H%M%S)

BACKUP_DIR="/opt/rentaride/backups"

mkdir -p "$BACKUP_DIR"

mongodump \
  --uri="$MONGO_URI" \
  --archive="$BACKUP_DIR/backup_$DATE.archive" \
  --gzip

echo "Database backup completed!"