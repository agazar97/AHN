#pragma once
#define RAND_MAX 32767
int abs(int);
int atoi(const char *);
int rand(void);
void srand(unsigned int);
void *malloc(size_t);
void *calloc(size_t, size_t);
void *realloc(void *, size_t);
void free(void *);
