#!/bin/bash

 
#  Backup + Version Control Script

# -------------------- НАСТРОЙКИ --------------------
BACKUP_DIR="/backup"                    # директория сохранения
SOURCES=(                               # сохраняемые директории
    "/home/user/documents"
    "/home/user/projects"
    "/etc/nginx"
)
EXCLUDE=(                               # Исключения 
    "*.tmp"
    "*.log"
    "node_modules"
    ".git"
    "__pycache__"
)
KEEP_DAYS=30                            
KEEP_COUNT=15                           
MIN_FREE_SPACE_MB=2048                  
LOG_FILE="/var/log/backup.log"          
# --------------------------------------------------

set -euo pipefail
 
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log() {
    local level="$1"
    shift
    local msg="$*"
    local timestamp
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo -e "[$timestamp] [$level] $msg" | tee -a "$LOG_FILE"
}

check_space() {
    local free_mb
    free_mb=$(df -m "$BACKUP_DIR" | awk 'NR==2 {print $4}')
    if (( free_mb < MIN_FREE_SPACE_MB )); then
        log "ERROR" "Недостаточно места: ${free_mb} МБ свободно (нужно минимум ${MIN_FREE_SPACE_MB} МБ)"
        exit 1
    fi
    log "INFO" "Свободно места: ${free_mb} МБ"
}

create_backup() {
    local timestamp
    timestamp=$(date '+%Y%m%d_%H%M%S')
    local archive_name="backup_${timestamp}.tar.gz"
    local archive_path="${BACKUP_DIR}/${archive_name}"

    log "INFO" "Начинаю создание бэкапа: $archive_name"

    # Собираем исключения для tar
    local exclude_args=()
    for pattern in "${EXCLUDE[@]}"; do
        exclude_args+=(--exclude="$pattern")
    done
# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - 
    if tar -czf "$archive_path" "${exclude_args[@]}" "${SOURCES[@]}" 2>>"$LOG_FILE"; then
        local size
        size=$(du -h "$archive_path" | cut -f1)
        log "INFO" "Бэкап успешно создан: $archive_path ($size)"
    else
        log "ERROR" "Ошибка при создании архива"
        rm -f "$archive_path"
        exit 1
    fi
}

cleanup_old_backups() {
    log "INFO" "Очистка старых бэкапов..."

# удаление файлов по возрасту 
    find "$BACKUP_DIR" -name "backup_*.tar.gz" -type f -mtime +$KEEP_DAYS -print -delete | while read -r f; do
        log "INFO" "Удалён (по возрасту): $f"
    done

# удаление по лимиту, кроме KEEP_COUNT
    local count
    count=$(find "$BACKUP_DIR" -name "backup_*.tar.gz" -type f | wc -l)
    if (( count > KEEP_COUNT )); then
        local to_delete=$((count - KEEP_COUNT))
        find "$BACKUP_DIR" -name "backup_*.tar.gz" -type f -printf '%T@ %p\n' | \
            sort -n | head -n "$to_delete" | cut -d' ' -f2- | while read -r f; do
            log "INFO" "Удалён (по лимиту): $f"
            rm -f "$f"
        done
    fi
}

list_backups() {
    echo -e "\n${GREEN}Список существующих бэкапов:${NC}"
    ls -lh "$BACKUP_DIR"/backup_*.tar.gz 2>/dev/null || echo "Бэкапов пока нет"
}

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - 
main() {
    log "INFO" "===== Запуск бэкапа ====="

    if [[ $EUID -ne 0 ]] && [[ ! -w "$BACKUP_DIR" ]]; then
        log "WARN" "Скрипт запущен не от root и нет прав на запись в $BACKUP_DIR"
    fi

    mkdir -p "$BACKUP_DIR"
    touch "$LOG_FILE"

    check_space
    create_backup
    cleanup_old_backups
    list_backups

    log "INFO" "===== Бэкап завершён ====="
}

main "$@"
