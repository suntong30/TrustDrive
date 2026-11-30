add_library(tfm_app_rot_partition_dp STATIC)
target_include_directories(tfm_app_rot_partition_dp PRIVATE
  ${CMAKE_BINARY_DIR}/dummy_partition ${CMAKE_CURRENT_LIST_DIR}/..
  ${CMAKE_CURRENT_LIST_DIR}/../..)
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/dummy_partition)
target_sources(tfm_app_rot_partition_dp PRIVATE dummy_partition.c
  ${CMAKE_CURRENT_LIST_DIR}/../../bounded_i2c.c
  ${CMAKE_BINARY_DIR}/dummy_partition/auto_generated/intermedia_tfm_dummy_partition.c)
target_sources(tfm_partitions INTERFACE
  ${CMAKE_BINARY_DIR}/dummy_partition/auto_generated/load_info_tfm_dummy_partition.c)
target_link_libraries(tfm_app_rot_partition_dp PRIVATE platform_s tfm_sprt)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_dp)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_dp)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_DUMMY_PARTITION)
target_compile_definitions(tfm_app_rot_partition_dp PRIVATE TD_ENABLE_FAULT_TESTS=1)
if(TD_GENERATED_MPU_DIR)
  target_sources(tfm_app_rot_partition_dp PRIVATE ${TD_GENERATED_MPU_DIR}/generated_mpu.c)
  target_include_directories(tfm_app_rot_partition_dp PRIVATE ${TD_GENERATED_MPU_DIR})
  target_compile_definitions(tfm_app_rot_partition_dp PRIVATE TD_GENERATED_MPU=1)
endif()
