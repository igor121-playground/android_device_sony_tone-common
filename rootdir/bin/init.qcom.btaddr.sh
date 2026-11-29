#!/vendor/bin/sh
#
# Give the Broadcom BCM4359 a stable, locally administered Bluetooth address.
#
# The Sony bootloader does not export a Bluetooth MAC (there is no
# ro.boot.btmacaddr on the kernel command line) and this port has no factory
# bdaddr stored in /persist, so the AOSP Bluetooth HAL aborts during
# VendorInterface::Open() with "Open: No Bluetooth Address!" and init keeps
# restarting it.  Derive an address from the device serial number once and
# keep it in /data, the same place a factory address would live.
#
# dora only: the value is stable across reboots and ROM updates (as long as
# /data is kept), and the locally-administered bit keeps it from colliding
# with real vendor-assigned addresses on other devices.

DST=/data/vendor/bluetooth/bluetooth_bdaddr

# Already generated (or a real factory address was restored).
[ -s "$DST" ] && exit 0

SERIAL="$(getprop ro.serialno)"
[ -n "$SERIAL" ] || SERIAL="$(getprop ro.boot.serialno)"
[ -n "$SERIAL" ] || SERIAL="dora"

# Two independent 32 bit FNV-1a style accumulators over the serial string.
h1=2166136261
h2=3735928559
for c in $(printf '%s' "$SERIAL" | od -An -tu1); do
    h1=$(( ((h1 ^ c) * 16777619) & 0xffffffff ))
    h2=$(( ((h2 + c) * 2654435761 + 0x9e3779b9) & 0xffffffff ))
done

b1=$((  (h1 >> 24) & 0xff ))
b2=$((  (h1 >> 16) & 0xff ))
b3=$((  (h1 >>  8) & 0xff ))
b4=$((   h1        & 0xff ))
b5=$((  (h2 >> 24) & 0xff ))
b6=$((  (h2 >> 16) & 0xff ))

# Locally administered (bit 1 set), unicast (bit 0 clear).
b1=$(( (b1 | 0x02) & 0xfd ))

MAC=$(printf '%02X:%02X:%02X:%02X:%02X:%02X' \
      "$b1" "$b2" "$b3" "$b4" "$b5" "$b6")

mkdir -p /data/vendor/bluetooth
chown bluetooth:bluetooth /data/vendor/bluetooth
chmod 2770 /data/vendor/bluetooth

printf '%s\n' "$MAC" > "$DST"
chown bluetooth:bluetooth "$DST"
chmod 0660 "$DST"
