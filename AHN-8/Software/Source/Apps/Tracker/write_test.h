#ifndef WRITE_TEST_H
#define WRITE_TEST_H
#include <stdint.h>
extern uint16_t fs_write_result,fs_write_verified;
uint16_t fs_test_data(const uint8_t *name);
#endif
