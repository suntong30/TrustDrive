#include<stdio.h>
inline void print()
{
    static int num = 0;
    ++num;
    printf("hello world: %d\n", num);
}