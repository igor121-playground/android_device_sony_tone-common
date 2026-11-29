#
# Filesystem configuration for Sony tone (dora)
#
# AID definitions first: ueventd resolves names through /vendor/etc/passwd,
# which is generated from the [AID_*] entries below.
#

[AID_VENDOR_TRIMAREA]
value: 2993

[AID_VENDOR_CREDMGR_CLI]
value: 2996

[AID_VENDOR_TAD]
value: 2997

[AID_VENDOR_TA_QMI]
value: 2998

# ---------------------------------------------------------------------------
# Vendor executables
# ---------------------------------------------------------------------------
[vendor/bin/*]
mode: 0755
user: AID_ROOT
group: AID_SHELL
caps: 0

[vendor/bin/hw/*]
mode: 0755
user: AID_ROOT
group: AID_SHELL
caps: 0

[vendor/bin/adsprpcd]
mode: 0755
user: AID_SYSTEM
group: AID_SYSTEM
caps: NET_BIND_SERVICE

[vendor/bin/pm-service]
mode: 0755
user: AID_SYSTEM
group: AID_SYSTEM
caps: NET_BIND_SERVICE

[vendor/bin/pm-proxy]
mode: 0755
user: AID_SYSTEM
group: AID_SYSTEM
caps: NET_BIND_SERVICE

[vendor/bin/sensors.qcom]
mode: 0755
user: AID_SYSTEM
group: AID_SYSTEM
caps: NET_BIND_SERVICE

[vendor/bin/rmt_storage]
mode: 0755
user: AID_ROOT
group: AID_SYSTEM
caps: 0

[vendor/bin/tad_static]
mode: 0755
user: AID_ROOT
group: AID_SYSTEM
caps: 0

[vendor/bin/cnss-daemon]
mode: 0755
user: AID_SYSTEM
group: AID_SYSTEM
caps: NET_BIND_SERVICE

# ---------------------------------------------------------------------------
# Firmware and misc
# ---------------------------------------------------------------------------
[vendor/firmware/*]
mode: 0644
user: AID_ROOT
group: AID_ROOT
caps: 0

[vendor/firmware_mnt/]
mode: 0755
user: AID_ROOT
group: AID_SHELL
caps: 0

[vendor/bt_firmware/]
mode: 0755
user: AID_ROOT
group: AID_SHELL
caps: 0
