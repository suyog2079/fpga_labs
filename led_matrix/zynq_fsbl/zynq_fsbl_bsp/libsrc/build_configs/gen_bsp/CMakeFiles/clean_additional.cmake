# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/diskio.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/ff.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/ffconf.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/sleep.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/xilffs.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/xilffs_config.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/xilrsa.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/xiltimer.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/include/xtimer_config.h"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/lib/libxilffs.a"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/lib/libxilrsa.a"
  "/home/blank/stuff/fpga_labs/led_matrix/zynq_fsbl/zynq_fsbl_bsp/lib/libxiltimer.a"
  )
endif()
