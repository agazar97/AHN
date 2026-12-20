#include <math.h>
#include <stddef.h>
#include <stdint.h>

#define DEG_TO_RAD(x) ((x) * M_PI / 180.0)

union Reading {
    double value;
    uint64_t bits;
};
struct Geometry {
    double angle;
    double radius;
    double x;
    double y;
    double distance;
    unsigned int measurements;
};
struct Geometry result = {.radius = 5.0, .angle = 30.0};
union Reading reading;

unsigned int next_measurement(void)
{
    static unsigned int count = 0;
    return ++count;
}

int main(void)
{
    double radians = DEG_TO_RAD(result.angle);
    result.x = result.radius * cos(radians);
    result.y = result.radius * sin(radians);
    result.distance = sqrt(result.radius * result.radius);
    reading.value = result.distance;
    result.measurements = next_measurement();
    result.measurements = next_measurement();
    if (offsetof(struct Geometry, distance) != 32)
        return 1;
    if (result.x > 4.33 && result.x < 4.34 &&
        result.y > 2.49 && result.y < 2.51 &&
        reading.value == 5.0 && result.measurements == 2)
        return 42;
    return 2;
}
