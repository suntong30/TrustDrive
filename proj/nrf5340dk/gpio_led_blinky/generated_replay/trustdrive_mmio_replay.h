/*
 * Generated from Laelaps MMIO log.
 * trustdrive_replay_all() is a linear replay of one observed execution.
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
    { TRUSTDRIVE_MMIO_READ, 4u, 1u, 0u, 0x50015504u, 0x000b7c67u, 0x000020f6u }, /* peripheral read pc=0x000020f6u source=jlink */
    { TRUSTDRIVE_MMIO_READ, 4u, 1u, 0u, 0x50015504u, 0x000b82f4u, 0x000020f6u }, /* peripheral read pc=0x000020f6u source=jlink */
    { TRUSTDRIVE_MMIO_READ, 4u, 1u, 0u, 0x50015504u, 0x000b8aeau, 0x000020f6u }, /* peripheral read pc=0x000020f6u source=jlink */
    { TRUSTDRIVE_MMIO_READ, 4u, 1u, 0u, 0x50015504u, 0x000b9186u, 0x000020f6u }, /* peripheral read pc=0x000020f6u source=jlink */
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
