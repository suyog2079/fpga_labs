# 2026-07-24T16:00:37.355406793
import vitis

client = vitis.create_client()
client.set_workspace(path="fpga_labs")

platform = client.create_platform_component(name = "led_matrix",hw_design = "$COMPONENT_LOCATION/../after_theory/design_1_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",compiler = "gcc")

