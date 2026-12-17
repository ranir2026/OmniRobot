#pragma once

class PID {
    public:
        PID(float kp, float ki, float kd, float outMin, float outMax);
        float update(float error, float measRate, float dt);
        void reset();

    private:
        float kp_, ki_, kd_, outMin_, outMax_; 
        float integral_ = 0.0f;
};