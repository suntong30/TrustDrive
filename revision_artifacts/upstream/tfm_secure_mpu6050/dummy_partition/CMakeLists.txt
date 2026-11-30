#
# Copyright (c) 2021 Nordic Semiconductor ASA
#
# SPDX-License-Identifier: Apache-2.0
#

add_library(tfm_app_rot_partition_dp STATIC)
set(REPLAYER_LIB_PATH ${CMAKE_CURRENT_SOURCE_DIR}/../../../../replayer_template)

target_include_directories(tfm_app_rot_partition_dp
    INTERFACE
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
    PRIVATE
        ${CMAKE_BINARY_DIR}/dummy_partition
        ${REPLAYER_LIB_PATH}
        ${CMAKE_CURRENT_SOURCE_DIR}/../src
        /backup/ZEPHYR/zephyrproject/modules/tee/tf-m/trusted-firmware-m/secure_fw/spm/include
        /backup/ZEPHYR/zephyrproject/modules/tee/tf-m/trusted-firmware-m/secure_fw/spm/core
        /backup/ZEPHYR/zephyrproject/modules/tee/tf-m/trusted-firmware-m/secure_fw/partitions/lib/runtime/include
)
target_include_directories(tfm_partitions
    INTERFACE
        ${CMAKE_BINARY_DIR}/dummy_partition
)
file(GLOB_RECURSE REPLAYER_SOURCES "${REPLAYER_LIB_PATH}/*.c")

target_sources(tfm_app_rot_partition_dp
    PRIVATE
        dummy_partition.c
        mpu6050.c
        ${CMAKE_CURRENT_SOURCE_DIR}/../src/hello.h
        ${REPLAYER_SOURCES}
)

# The generated sources
target_sources(tfm_app_rot_partition_dp
    PRIVATE
        ${CMAKE_BINARY_DIR}/dummy_partition/auto_generated/intermedia_tfm_dummy_partition.c

)
target_sources(tfm_partitions
    INTERFACE
        ${CMAKE_BINARY_DIR}/dummy_partition/auto_generated/load_info_tfm_dummy_partition.c
)

target_link_libraries(tfm_app_rot_partition_dp
    PRIVATE
        platform_s
        tfm_sprt
        psa_crypto_config

)

target_link_libraries(tfm_spm
    PRIVATE
        tfm_app_rot_partition_dp
)

############################ Partition Defs ####################################

target_link_libraries(tfm_partitions
    INTERFACE
        tfm_app_rot_partition_dp
)

target_compile_definitions(tfm_config
    INTERFACE
        TFM_PARTITION_DUMMY_PARTITION
)
