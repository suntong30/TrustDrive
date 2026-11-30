add_library(tfm_app_rot_partition_dp STATIC)
set(SUBJECT ${CMAKE_CURRENT_LIST_DIR}/../../subject)
target_include_directories(tfm_app_rot_partition_dp PRIVATE
  ${CMAKE_BINARY_DIR}/dummy_partition ${SUBJECT} ${SUBJECT}/replayer_template)
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/dummy_partition)
file(GLOB REPLAYER_SOURCES ${SUBJECT}/replayer_template/*.c)
target_sources(tfm_app_rot_partition_dp PRIVATE ${SUBJECT}/dummy_partition.c
  ${SUBJECT}/mpu6050.c ${REPLAYER_SOURCES} ${CMAKE_CURRENT_LIST_DIR}/test_canary.c
  ${CMAKE_BINARY_DIR}/dummy_partition/auto_generated/intermedia_tfm_dummy_partition.c)
target_sources(tfm_partitions INTERFACE
  ${CMAKE_BINARY_DIR}/dummy_partition/auto_generated/load_info_tfm_dummy_partition.c)
target_link_libraries(tfm_app_rot_partition_dp PRIVATE platform_s tfm_sprt psa_crypto_config)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_dp)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_dp)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_DUMMY_PARTITION)
target_link_options(tfm_s PRIVATE -Wl,--undefined=td_dma_canary)
