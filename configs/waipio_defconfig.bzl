# SPDX-License-Identifier: GPL-2.0-only

waipio_board_config = {
    "CONFIG_MACH_XIAOMI_MARBLE": "y",
    "CONFIG_MSM_TMECOM_QMP": "m",
    "CONFIG_I2C_EUSB2_REPEATER": "m",
    "CONFIG_PHY_QCOM_UFS_V4_CAPE": "m",
    "CONFIG_REGULATOR_QCOM_PM8008_LEGACY": "m",
    "CONFIG_FINGERPRINT_GOODIX_TEE": "m",
}

# External DDK options are not part of the kernel defconfig.
waipio_module_config = {
    "CONFIG_TOUCHSCREEN_GOODIX_BRL": "m",
    "CONFIG_TOUCHSCREEN_XIAOMI_TOUCHFEATURE": "m",
    "CONFIG_SND_SOC_AW882XX": "m",
    "CONFIG_DRM_XIAOMI": "y",
    "CONFIG_QCOM_LEGACY_FASTRPC": "y",
    "CONFIG_QCOM_LEGACY_SECUREMSM": "y",
}
