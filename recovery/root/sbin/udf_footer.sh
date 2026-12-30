#!/sbin/sh
src=/persist/udf
bak=/tmp/udf.bak
orig=/tmp/udf.orig

size() {
    stat -c %s "$1" 2>/dev/null
}

case "$1" in
    backup)
        rm -f "$bak"
        [ "$(size "$src")" = 16384 ] || exit 1
        dd if="$src" of="$bak" bs=16384 count=1
        [ -f "$orig" ] || dd if="$src" of="$orig" bs=16384 count=1
        ;;
    restore)
        [ "$(size "$bak")" = 16384 ] || exit 1
        dd if="$bak" of="$src" bs=16384 count=1 conv=notrunc
        sync
        ;;
esac
