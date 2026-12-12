def register_modules(registry):
    registry.register(
        name = "drivers/input/fingerprint/goodix_tee",
        out = "goodix_tee.ko",
        config = "CONFIG_FINGERPRINT_GOODIX_TEE",
        srcs = [
            # Keep the legacy object order used by the Xiaomi driver.
            "drivers/input/fingerprint/goodix_tee/gf_spi.c",
            "drivers/input/fingerprint/goodix_tee/gf_spi.h",
            "drivers/input/fingerprint/goodix_tee/platform.c",
            "drivers/input/fingerprint/goodix_tee/netlink.c",
        ],
    )
