cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
get_target_property(TFM_BINARY_DIR tfm TFM_BINARY_DIR)
set(E1_SUBJECT "mpu9250" CACHE STRING "Pinned source subject")
configure_file(partition/tfm_manifest_list.yaml.in ${CMAKE_CURRENT_BINARY_DIR}/partition/tfm_manifest_list.yaml)
set_property(TARGET zephyr_property_target APPEND PROPERTY TFM_CMAKE_OPTIONS
  -DTFM_EXTRA_MANIFEST_LIST_FILES=${CMAKE_CURRENT_BINARY_DIR}/partition/tfm_manifest_list.yaml
  -DTFM_EXTRA_PARTITION_PATHS=${CMAKE_CURRENT_LIST_DIR}/partition
  -DE1_SUBJECT=${E1_SUBJECT})
project(e1_sensor_service_bridge)
target_sources(app PRIVATE src/main.c)
target_include_directories(app PRIVATE .. $<TARGET_PROPERTY:tfm,TFM_BINARY_DIR>/api_ns/interface/include)
