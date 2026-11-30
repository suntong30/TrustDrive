add_library(tfm_app_rot_partition_ext STATIC)
target_include_directories(tfm_app_rot_partition_ext PRIVATE
  ${CMAKE_BINARY_DIR}/partition ${CMAKE_CURRENT_LIST_DIR}/..
  ${CMAKE_CURRENT_LIST_DIR}/../.. ${TD_GENERATED_DIR})
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/partition)
target_sources(tfm_app_rot_partition_ext PRIVATE partition.c
  ${CMAKE_CURRENT_LIST_DIR}/../../bounded_i2c.c
  ${CMAKE_CURRENT_LIST_DIR}/../../extension_io.c
  ${TD_GENERATED_DIR}/generated_extensions.c
  ${CMAKE_BINARY_DIR}/partition/auto_generated/intermedia_tfm_extension_partition.c)
target_sources(tfm_partitions INTERFACE
  ${CMAKE_BINARY_DIR}/partition/auto_generated/load_info_tfm_extension_partition.c)
target_link_libraries(tfm_app_rot_partition_ext PRIVATE platform_s tfm_sprt)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_ext)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_ext)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_EXTENSION_PARTITION)
