# Patches

Patches for repositories outside this device tree. Run after `repo sync`:

```sh
./apply-patches.sh
```

| Patch | Repository | Purpose |
| --- | --- | --- |
| 0001-media-hal-4.9-kernel.patch | hardware/qcom/media/msm8996 | Build the media HAL against the 4.9 kernel headers |
| 0002-nxp-nfc-64bit-fw-path.patch | Android root (vendor/nxp/opensource/pn5xx) | Use the 64-bit NFC firmware directory |
| 0003-camera-provider-ignore-sigpipe.patch | hardware/interfaces | Keep the camera provider alive when a HAL socket closes |

The script is idempotent: it skips patches that are already applied.
