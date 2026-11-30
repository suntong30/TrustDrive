cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
get_target_property(TFM_BINARY_DIR tfm TFM_BINARY_DIR)
set(TD_GENERATED_DIR "" CACHE PATH "Validated normal IRQ tokens")
set(TD_IRQ_POLLING 0 CACHE STRING "Matched completion-mechanism ablation")
set(TD_IRQ_STRESS 0 CACHE STRING "Normal-only stress calls, zero selects full suite")
foreach(name generated_mpu_irq.c generated_mpu_irq.h generation.json)
  if(NOT EXISTS "${TD_GENERATED_DIR}/${name}")
    message(FATAL_ERROR "Missing ${name}")
  endif()
endforeach()
configure_file(partition/tfm_manifest_list.yaml.in
  ${CMAKE_CURRENT_BINARY_DIR}/partition/tfm_manifest_list.yaml)
set_property(TARGET zephyr_property_target APPEND PROPERTY TFM_CMAKE_OPTIONS
  -DTFM_EXTRA_MANIFEST_LIST_FILES=${CMAKE_CURRENT_BINARY_DIR}/partition/tfm_manifest_list.yaml
  -DTFM_EXTRA_PARTITION_PATHS=${CMAKE_CURRENT_LIST_DIR}/partition
  -DTFM_EXTRA_CONFIG_PATH=${CMAKE_CURRENT_LIST_DIR}/tfm_config.cmake
  -DTD_GENERATED_DIR=${TD_GENERATED_DIR} -DTD_IRQ_POLLING=${TD_IRQ_POLLING})
project(trustdrive_revision_irq)
target_sources(app PRIVATE src/main.c)
target_compile_definitions(app PRIVATE TD_IRQ_POLLING=${TD_IRQ_POLLING} TD_IRQ_STRESS=${TD_IRQ_STRESS})
target_include_directories(app PRIVATE ${CMAKE_CURRENT_LIST_DIR}
  $<TARGET_PROPERTY:tfm,TFM_BINARY_DIR>/api_ns/interface/include)
