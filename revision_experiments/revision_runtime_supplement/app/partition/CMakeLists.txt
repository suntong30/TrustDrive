add_library(tfm_app_rot_partition_revsupp STATIC)
target_include_directories(tfm_app_rot_partition_revsupp PRIVATE
  ${CMAKE_BINARY_DIR}/partition ${CMAKE_CURRENT_LIST_DIR}/../..)
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/partition)
target_sources(tfm_app_rot_partition_revsupp PRIVATE partition.c ../../runtime.c ../../dac/model.c ../../dac/mcp47xx.c ../../dac/generated_dac.c
  ${CMAKE_BINARY_DIR}/partition/auto_generated/intermedia_tfm_revsupp_partition.c)
target_compile_options(tfm_app_rot_partition_revsupp PRIVATE -Wall -Wextra)
target_sources(tfm_partitions INTERFACE
  ${CMAKE_BINARY_DIR}/partition/auto_generated/load_info_tfm_revsupp_partition.c)
target_link_libraries(tfm_app_rot_partition_revsupp PRIVATE platform_s tfm_sprt)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_revsupp)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_revsupp)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_REV_SUPP)

target_include_directories(tfm_app_rot_partition_revsupp PRIVATE ../../dac ../../dac/shim)
