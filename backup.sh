#!/bin/bash

# --- CẤU HÌNH ---
# Thư mục chứa dữ liệu server
SOURCE_DIR="/home/mcserver/server"
# Thư mục chứa file backup
BACKUP_DIR="/home/mcserver/backups"
# Tên file (kèm ngày-giờ-phút)
DATE=$(date +%Y-%m-%d-%H%M)
FILENAME="backup-$DATE.tar.gz"

# --- BẮT ĐẦU ---
echo "Dang bat dau backup: $DATE"

# 1. Nén dữ liệu (Bỏ qua file .jar và log để cho nhẹ)
# Dùng tar -czf: Create Zip File
tar -czf "$BACKUP_DIR/$FILENAME" "$SOURCE_DIR" \
    --exclude='*.jar' \
    --exclude='logs/*' \
    --exclude='cache/*'

# 2. Xóa các bản backup cũ hơn 7 ngày (Retention Policy)
# Lệnh find cực mạnh trong Linux
find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -delete

echo "Backup thanh cong! File luu tai: $BACKUP_DIR/$FILENAME"
echo "Da xoa cac file cu hon 7 ngay."
