add_library(tfm_app_rot_partition_e1sensor STATIC)
set(SUBJECT ${CMAKE_CURRENT_LIST_DIR}/../../subjects/${E1_SUBJECT})
target_include_directories(tfm_app_rot_partition_e1sensor PRIVATE
  ${CMAKE_BINARY_DIR}/partition ${CMAKE_CURRENT_LIST_DIR}/../..
  ${CMAKE_CURRENT_LIST_DIR}/support ${SUBJECT} ${SUBJECT}/replayer_template ${SUBJECT}/support)
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/partition)
file(GLOB DRIVER_SOURCES ${SUBJECT}/*.c)
list(FILTER DRIVER_SOURCES EXCLUDE REGEX "dummy_partition.c$")
file(GLOB TRANSPORT_SOURCES ${SUBJECT}/replayer_template/*.c)
list(FILTER TRANSPORT_SOURCES EXCLUDE REGEX "replayer_common.c$")
target_sources(tfm_app_rot_partition_e1sensor PRIVATE partition.c
  ${DRIVER_SOURCES} ${TRANSPORT_SOURCES}
  ${CMAKE_BINARY_DIR}/partition/auto_generated/intermedia_tfm_e1sensor_partition.c)
target_compile_definitions(tfm_app_rot_partition_e1sensor PRIVATE E1_SUBJECT_${E1_SUBJECT}=1
  printf=e1_sensor_printf puts=e1_sensor_puts)
target_sources(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/partition/auto_generated/load_info_tfm_e1sensor_partition.c)
target_link_libraries(tfm_app_rot_partition_e1sensor PRIVATE platform_s tfm_sprt)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_e1sensor)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_e1sensor)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_E1_SENSOR)
