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
long labs(long);
long long llabs(long long);
long strtol(const char *,char **,int);
unsigned long strtoul(const char *,char **,int);
long long strtoll(const char *,char **,int);
unsigned long long strtoull(const char *,char **,int);
long atol(const char *);
long long atoll(const char *);
double strtod(const char *,char **);
float strtof(const char *,char **);
double atof(const char *);
