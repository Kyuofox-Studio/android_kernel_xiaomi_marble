load("//vendor/xiaomi/marble-modules/xiaomi/bazel:xiaomi_modules.bzl", "get_xiaomi_modules")
load("//vendor/xiaomi/marble:configs/waipio_defconfig.bzl", "waipio_module_config")

def get_techpack_modules(target_variant):
    if target_variant not in ["waipio_perf", "waipio_consolidate"]:
        return []

    vendor_modules = get_xiaomi_modules(target_variant, waipio_module_config)
    modules = [label for label in vendor_modules if "/audio:" not in label]
    for option, module in [
        ("CONFIG_QTS_ENABLE", "qts"),
        ("CONFIG_TOUCHSCREEN_GOODIX_BRL", "goodix_core"),
    ]:
        if waipio_module_config.get(option) in ["m", "y"]:
            package = "qcom/opensource/touch-drivers"
            modules.append("//vendor/xiaomi/marble-modules/{}:{}_{}".format(package, target_variant, module))

    modules += [
        "//vendor/xiaomi/marble-modules/qcom/opensource/mmrm-driver:{}_mmrm_driver".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/mm-drivers/msm_ext_display:{}_msm_ext_display".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/audio-kernel:{}_modules".format(target_variant),
    ]
    modules += [label for label in vendor_modules if "/audio:" in label]
    modules += [
        "//vendor/xiaomi/marble-modules/qcom/opensource/display-drivers:{}_msm_drm".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/video-driver:{}_video_modules".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/camera-kernel:{}_camera".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/synx-kernel:{}_modules".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/graphics-kernel:{}_msm_kgsl".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/dsp-kernel:{}_frpc-adsprpc".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/dsp-kernel:{}_cdsp-loader".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/securemsm-kernel:{}_qseecom_dlkm".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/securemsm-kernel:{}_smcinvoke_dlkm".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/securemsm-kernel:{}_qce50_dlkm".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/securemsm-kernel:{}_qcedev-mod_dlkm".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/platform:{}_cnss2".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/platform:{}_cnss_plat_ipc_qmi_svc".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/platform:{}_cnss_nl".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/platform:{}_cnss_prealloc".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/platform:{}_cnss_utils".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/platform:{}_wlan_firmware_service".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/wlan/qcacld-3.0:{}_qca_cld_qca6490".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/bt-kernel:{}_btpower".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/bt-kernel:{}_bt_fm_slim".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/bt-kernel:{}_radio-i2c-rtc6226-qca".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/dataipa:{}_gsim".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/dataipa:{}_ipam".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/dataipa:{}_ipanetm".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet:{}_rmnet_ctl".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet:{}_rmnet_core".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/mem:{}_rmnet_mem".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/offload:{}_offload".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/perf_tether:{}_perf_tether".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/perf:{}_perf".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/shs:{}_shs".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/wlan:{}_wlan".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/aps:{}_aps".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/datarmnet-ext/sch:{}_sch".format(target_variant),
        "//vendor/xiaomi/marble-modules/qcom/opensource/eva-kernel:{}_eva_modules".format(target_variant),
    ]
    modules += get_dataipa_test_module(target_variant)
    return modules


def get_dataipa_test_module(target_variant):
    if target_variant == "waipio_consolidate":
        return ["//vendor/xiaomi/marble-modules/qcom/opensource/dataipa:{}_ipatestm".format(target_variant)]
    return []
