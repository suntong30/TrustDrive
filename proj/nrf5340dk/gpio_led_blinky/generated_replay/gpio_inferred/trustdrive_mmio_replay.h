/*
 * Generated from Laelaps MMIO log.
 * trustdrive_replay_all() is a linear replay of one observed execution.
 * Optional function-style helpers are heuristic and not path-coverage proof.
 */
#include <stddef.h>
#include <stdint.h>

#define TRUSTDRIVE_MMIO_READ  0u
#define TRUSTDRIVE_MMIO_WRITE 1u

typedef struct {
    uint8_t op;
    uint8_t size;
    uint8_t has_value;
    uint8_t reserved;
    uint32_t addr;
    uint32_t value;
    uint32_t pc;
} trustdrive_mmio_record_t;

static const trustdrive_mmio_record_t trustdrive_mmio_records[] = {
    { TRUSTDRIVE_MMIO_WRITE, 4u, 1u, 0u, 0x5084250cu, 0x10000000u, 0x00001bd8u }, /* GPIO write pc=0x00001bd8u source=qemu */
    { TRUSTDRIVE_MMIO_READ, 4u, 1u, 0u, 0x50842770u, 0x00000002u, 0x00004b60u }, /* GPIO read pc=0x00004b60u source=jlink */
    { TRUSTDRIVE_MMIO_WRITE, 4u, 1u, 0u, 0x50842770u, 0x00000003u, 0x00004b92u }, /* GPIO write pc=0x00004b92u source=qemu */
    { TRUSTDRIVE_MMIO_READ, 4u, 1u, 0u, 0x50842504u, 0x00180000u, 0x00004838u }, /* GPIO read pc=0x00004838u source=jlink */
    { TRUSTDRIVE_MMIO_WRITE, 4u, 1u, 0u, 0x50842508u, 0x10000000u, 0x00004840u }, /* GPIO write pc=0x00004840u source=qemu */
    { TRUSTDRIVE_MMIO_WRITE, 4u, 1u, 0u, 0x5084250cu, 0x00000000u, 0x00004844u }, /* GPIO write pc=0x00004844u source=qemu */
};

#define TRUSTDRIVE_MMIO_RECORD_COUNT \
    (sizeof(trustdrive_mmio_records) / sizeof(trustdrive_mmio_records[0]))

#ifndef TRUSTDRIVE_MMIO_READ8
#define TRUSTDRIVE_MMIO_READ8(addr) (*(volatile uint8_t *)(uintptr_t)(addr))
#endif
#ifndef TRUSTDRIVE_MMIO_READ16
#define TRUSTDRIVE_MMIO_READ16(addr) (*(volatile uint16_t *)(uintptr_t)(addr))
#endif
#ifndef TRUSTDRIVE_MMIO_READ32
#define TRUSTDRIVE_MMIO_READ32(addr) (*(volatile uint32_t *)(uintptr_t)(addr))
#endif
#ifndef TRUSTDRIVE_MMIO_WRITE8
#define TRUSTDRIVE_MMIO_WRITE8(addr, value) (*(volatile uint8_t *)(uintptr_t)(addr) = (uint8_t)(value))
#endif
#ifndef TRUSTDRIVE_MMIO_WRITE16
#define TRUSTDRIVE_MMIO_WRITE16(addr, value) (*(volatile uint16_t *)(uintptr_t)(addr) = (uint16_t)(value))
#endif
#ifndef TRUSTDRIVE_MMIO_WRITE32
#define TRUSTDRIVE_MMIO_WRITE32(addr, value) (*(volatile uint32_t *)(uintptr_t)(addr) = (uint32_t)(value))
#endif

static inline void trustdrive_mmio_barrier(void)
{
#if defined(__arm__) || defined(__thumb__)
    __asm__ volatile("dsb sy" ::: "memory");
#else
    __asm__ volatile("" ::: "memory");
#endif
}

static inline uint32_t trustdrive_read32(uint32_t addr)
{
    uint32_t value = TRUSTDRIVE_MMIO_READ32(addr);
    trustdrive_mmio_barrier();
    return value;
}

static inline void trustdrive_write32(uint32_t addr, uint32_t value)
{
    TRUSTDRIVE_MMIO_WRITE32(addr, value);
    trustdrive_mmio_barrier();
}

static inline uint32_t trustdrive_mmio_read(const trustdrive_mmio_record_t *record)
{
#ifdef TRUSTDRIVE_USE_RECORDED_READS
    return record->value;
#else
    uint32_t value = 0u;
    if (record->size == 1u) {
        value = TRUSTDRIVE_MMIO_READ8(record->addr);
    } else if (record->size == 2u) {
        value = TRUSTDRIVE_MMIO_READ16(record->addr);
    } else {
        value = TRUSTDRIVE_MMIO_READ32(record->addr);
    }
    trustdrive_mmio_barrier();
    return value;
#endif
}

static inline void trustdrive_mmio_write(const trustdrive_mmio_record_t *record)
{
    if (record->size == 1u) {
        TRUSTDRIVE_MMIO_WRITE8(record->addr, record->value);
    } else if (record->size == 2u) {
        TRUSTDRIVE_MMIO_WRITE16(record->addr, record->value);
    } else {
        TRUSTDRIVE_MMIO_WRITE32(record->addr, record->value);
    }
    trustdrive_mmio_barrier();
}

static inline uint32_t trustdrive_replay_record(const trustdrive_mmio_record_t *record)
{
    if (record->op == TRUSTDRIVE_MMIO_WRITE) {
        trustdrive_mmio_write(record);
        return record->value;
    }
    return trustdrive_mmio_read(record);
}

static inline size_t trustdrive_replay_all(void)
{
    size_t mismatch_count = 0u;
    for (size_t i = 0u; i < TRUSTDRIVE_MMIO_RECORD_COUNT; ++i) {
        const trustdrive_mmio_record_t *record = &trustdrive_mmio_records[i];
        uint32_t value = trustdrive_replay_record(record);
#ifdef TRUSTDRIVE_COMPARE_READS
        if (record->op == TRUSTDRIVE_MMIO_READ && record->has_value && value != record->value) {
            ++mismatch_count;
        }
#else
        (void)value;
#endif
    }
    return mismatch_count;
}

/*
 * Heuristic GPIO function-style driver.
 * This is inferred from the MMIO trace plus known Zephyr/Nordic GPIO semantics.
 * It is not proven by a single concrete record. Use symbolic execution or
 * multiple traces to validate unobserved paths before treating it as final.
 */
#define TRUSTDRIVE_GPIO_LED0_PIN       28u
#define TRUSTDRIVE_GPIO_LED0_MASK      0x10000000u
#define TRUSTDRIVE_GPIO_LED0_OUT       0x50842504u
#define TRUSTDRIVE_GPIO_LED0_OUTSET    0x50842508u
#define TRUSTDRIVE_GPIO_LED0_OUTCLR    0x5084250cu
#define TRUSTDRIVE_GPIO_LED0_PIN_CNF   0x50842770u
#define TRUSTDRIVE_GPIO_LED0_PIN_CONF  0x00000003u

static inline int trustdrive_gpio_pin_configure_dt_output_active(void)
{
    uint32_t value;
    trustdrive_write32(0x5084250cu, 0x10000000u);
    value = trustdrive_read32(TRUSTDRIVE_GPIO_LED0_PIN_CNF);
    (void)value;
    trustdrive_write32(TRUSTDRIVE_GPIO_LED0_PIN_CNF, TRUSTDRIVE_GPIO_LED0_PIN_CONF);
    return 0;
}

static inline int trustdrive_gpio_pin_toggle_dt(void)
{
    uint32_t value = trustdrive_read32(TRUSTDRIVE_GPIO_LED0_OUT);
    uint32_t set_mask = TRUSTDRIVE_GPIO_LED0_MASK & ~value;
    uint32_t clear_mask = TRUSTDRIVE_GPIO_LED0_MASK & value;
    trustdrive_write32(TRUSTDRIVE_GPIO_LED0_OUTSET, set_mask);
    trustdrive_write32(TRUSTDRIVE_GPIO_LED0_OUTCLR, clear_mask);
    return 0;
}

#ifdef TRUSTDRIVE_REPLACE_ZEPHYR_GPIO_API
#define gpio_pin_configure_dt(spec, flags) trustdrive_gpio_pin_configure_dt_output_active()
#define gpio_pin_toggle_dt(spec) trustdrive_gpio_pin_toggle_dt()
#endif
