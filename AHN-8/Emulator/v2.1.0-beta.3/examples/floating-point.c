#include <stdint.h>
#include <float.h>

// Native software floating point, executed on the AHN-8.
float one = 1.0f;
float three = 3.0f;
float single_ratio;
double double_ratio;
double astronomical = 1.5e11;
double scaled;
float zero = 0.0f;
float infinity;
float not_a_number;

struct Motion {
    float seconds;
    float velocity;
    float acceleration;
    double distance;
    float final_speed;
};
struct Motion motion = {4.0f, 12.5f, 2.5f, 0.0, 0.0f};

double displacement(float t, float v, float a)
{
    return (double)v * t + 0.5 * (double)a * t * t;
}

int main(void)
{
    single_ratio = one / three;
    double_ratio = (double)one / (double)three;
    scaled = astronomical / 1000.0;
    motion.distance = displacement(motion.seconds, motion.velocity, motion.acceleration);
    motion.final_speed = motion.velocity + motion.acceleration * motion.seconds;
    infinity = one / zero;
    not_a_number = zero / zero;
    if (motion.distance == 70.0 &&
        motion.final_speed == 22.5f &&
        scaled == 150000000.0 &&
        infinity > FLT_MAX &&
        not_a_number != not_a_number)
        return 42;
    return 1;
}
