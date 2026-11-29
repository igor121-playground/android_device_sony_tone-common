# GNSS

TONE_COMMON_PATH := device/sony/tone-common

PRODUCT_COPY_FILES += \
    $(TONE_COMMON_PATH)/gnss/vendor/bin/hw/android.hardware.gnss@1.1-service-qti:$(TARGET_COPY_OUT_VENDOR)/bin/hw/android.hardware.gnss@1.1-service-qti \
    $(TONE_COMMON_PATH)/gnss/vendor/etc/init/android.hardware.gnss@1.1-service-qti.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/android.hardware.gnss@1.1-service-qti.rc \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/hw/android.hardware.gnss@1.1-impl-qti.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.gnss@1.1-impl-qti.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libgps.utils.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libgps.utils.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libgnss.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libgnss.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libgnsspps.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libgnsspps.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libloc_api_v02.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libloc_api_v02.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libloc_core.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libloc_core.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libloc_ds_api.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libloc_ds_api.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/libloc_loader.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libloc_loader.so \
    $(TONE_COMMON_PATH)/gnss/vendor/lib64/liblocation_api.so:$(TARGET_COPY_OUT_VENDOR)/lib64/liblocation_api.so
