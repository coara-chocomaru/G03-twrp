#!/sbin/sh
src=/persist/udf
bak=/tmp/udf.bak
orig=/tmp/udf.orig
mounted=0

log() {
    echo "udf_footer: $*" > /dev/kmsg
}

size() {
    if [ -f "$1" ]; then
        echo $(wc -c < "$1")
    else
        echo none
    fi
}

finish() {
    [ "$mounted" = 1 ] && umount /persist
    exit "$1"
}

if ! grep -q " /persist " /proc/mounts; then
    mount -t ext4 /dev/block/bootdevice/by-name/persist /persist && mounted=1
fi

case "$1" in
    backup)
        rm -f "$bak"
        if [ ! -s "$src" ]; then
            log "backup skipped, $src size=$(size "$src")"
            finish 1
        fi
        if ! dd if="$src" of="$bak" 2>/dev/null; then
            rm -f "$bak"
            log "backup failed"
            finish 1
        fi
        [ -f "$orig" ] || dd if="$bak" of="$orig" 2>/dev/null
        log "backup ok, size=$(size "$bak")"
        ;;
    restore)
        if [ ! -s "$bak" ]; then
            log "restore skipped, no backup"
            finish 1
        fi
        if ! dd if="$bak" of="$src" conv=notrunc 2>/dev/null; then
            log "restore failed, backup kept at $bak"
            finish 1
        fi
        sync
        log "restore ok, size=$(size "$src")"
        rm -f "$bak"
        ;;
esac
finish 0
