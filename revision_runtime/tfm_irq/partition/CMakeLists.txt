add_library(tfm_app_rot_partition_irqrev STATIC)
target_include_directories(tfm_app_rot_partition_irqrev PRIVATE
  ${CMAKE_BINARY_DIR}/partition ${CMAKE_CURRENT_LIST_DIR}/..
  ${CMAKE_CURRENT_LIST_DIR}/../.. ${TD_GENERATED_DIR})
target_include_directories(tfm_partitions INTERFACE ${CMAKE_BINARY_DIR}/partition)
target_sources(tfm_app_rot_partition_irqrev PRIVATE partition.c ../runtime.c
  ${CMAKE_CURRENT_LIST_DIR}/../../bounded_i2c.c
  ${TD_GENERATED_DIR}/generated_mpu_irq.c
  ${CMAKE_BINARY_DIR}/partition/auto_generated/intermedia_tfm_irq_partition.c)
target_compile_definitions(tfm_app_rot_partition_irqrev PRIVATE TD_IRQ_POLLING=${TD_IRQ_POLLING})
target_compile_options(tfm_app_rot_partition_irqrev PRIVATE -Wall -Wextra -Werror)
target_sources(tfm_partitions INTERFACE
  ${CMAKE_BINARY_DIR}/partition/auto_generated/load_info_tfm_irq_partition.c)
target_link_libraries(tfm_app_rot_partition_irqrev PRIVATE platform_s tfm_sprt)
target_link_libraries(tfm_spm PRIVATE tfm_app_rot_partition_irqrev)
target_link_libraries(tfm_partitions INTERFACE tfm_app_rot_partition_irqrev)
target_compile_definitions(tfm_config INTERFACE TFM_PARTITION_IRQ_REVISION)
