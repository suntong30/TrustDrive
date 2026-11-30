add_library(tfm_app_rot_partition_e1capture STATIC)
target_include_directories(tfm_app_rot_partition_e1capture PRIVATE
  ${CMAKE_BINARY_DIR}/partition ${CMAKE_CURRENT_LIST_DIR}/../..)
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/partition)
target_sources(tfm_app_rot_partition_e1capture PRIVATE partition.c ../../capture.c ../../fixture.c
  ${CMAKE_BINARY_DIR}/partition/auto_generated/intermedia_tfm_e1capture_partition.c)
target_compile_options(tfm_app_rot_partition_e1capture PRIVATE -Wall -Wextra -Werror)
target_sources(tfm_partitions INTERFACE
  ${CMAKE_BINARY_DIR}/partition/auto_generated/load_info_tfm_e1capture_partition.c)
target_link_libraries(tfm_app_rot_partition_e1capture PRIVATE platform_s tfm_sprt)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_e1capture)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_e1capture)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_E1_CAPTURE)
