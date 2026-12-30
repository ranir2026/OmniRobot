# OmniRobot Movement
## Goal and Constraints
### Goal
Roll forward and backward, turn, and stop on command from a phone, using only weight shifted inside a closed shell.
### Constraints
- <150mm diameter sphere (current design: 120 mm)
- No wheels
- No limbs
- Wi-Fi controlled from a phone
## How it moves
The motors, battery, and electronics hang below the axle as a pendulum. Moving that weight off center moves the robot.

![Side view of the pendulum leaning forward, and rear view of the axle tilted for a turn](images/lean-and-tilt.svg)

Blue = pendulum; θ = lean; δ = servo angle; φ = axle tilt

| Symbol | Meaning | Value |
|---|---|---|
| R | Shell radius | 60 mm |
| r | Axle to pendulum center of mass | 25 mm |
| m | Pendulum mass (everything inside) | 150 g |
| M | Total mass | 230 g |
| θ | Forward lean | 35° max |

Masses and r are estimates until the robot is built.

### Rolling
```mermaid
flowchart LR
    A[Motors turn the shell] --> B[Pendulum swings forward in reaction]
    B --> C[Gravity resists the swing]
    C --> D[Motors have something to push against]
    D --> E[Shell rolls forward]
```
Leaning back brakes, then reverses. With the motors off, the pendulum hangs straight down, so the robot is stable without control.

**Steepest slope it can hold:** about 9°
```math
\sin(\text{slope}) = \frac{m\,r\,\sin\theta}{M\,R} = \frac{150 \times 25 \times \sin 35°}{230 \times 60} = 0.156 \hspace{0.1cm} rad
```

**Highest steady acceleration on flat ground:** about 1.5 m/s², taking the shell as a thin sphere ($I = \tfrac{2}{3} m_{shell} R^2$, $m_{shell}$ = 80 g)
```math
a = \frac{m\,r\,g\,\sin\theta}{R\,(M + I/R^2) - m\,r\,\cos\theta}
```

Both assume no slipping, no rolling resistance, and enough motor torque

### Turning
The servo tilts the pendulum sideways. The weight settles under the center, which tips the axle toward the turn. The shell then rolls like a cone, in an arc of radius $\frac{R}{tan φ}$

At low speed, φ is at most the servo angle, so the 30° servo limit gives a turn radius of 10 cm at best. The real radius will be larger, because the motors don't tilt with the pendulum.
## Control
Two nested loops run at 200 Hz. The outer loop picks a lean angle to reach the target speed. The inner loop drives the motors to hold that lean.

```mermaid
flowchart TD
    P[Phone] -->|target speed| S["Speed loop (PI)"]
    S -->|"target lean, ±35°"| L["Lean loop (PID)"]
    L -->|PWM| M[Motors, pendulum and shell]
    M -->|motion| I[IMU and complementary filter]
    I -->|lean angle and rate| L
    I --> E[Speed estimate]
    L -->|PWM| E
    E -->|estimated speed| S
```

Steering is a separate loop:
```mermaid
flowchart LR
    P[Phone] -->|target heading| H[Steering loop]
    H -->|"servo angle, ±30°"| V[Servo]
    V -->|axle tilt| R[Robot turns]
    R -->|yaw rate from IMU| H
```
## Safety
```mermaid
stateDiagram-v2
    [*] --> Disarmed: power on or reset
    Disarmed --> Armed: arm command
    Armed --> Disarmed: disarm command or any fault
```
Motors get power only when they're armed. Any of these faults cuts them, and the robot must be armed again:

| Fault | Limit |
|---|---|
| IMU | Any failed read |
| Lean | Over 80° |
| Battery | Under 3.3 V, averaged over 1 s so brief dips don't trip it |
| Phone link | No command for 500 ms |
## Key Decisions
| Decision | Instead of | Why | Downside |
|---|---|---|---|
| Steer by tilting the pendulum with a servo | Driving each half of the shell separately | The halves lock into one rigid shell | Extra servo, hinge and 5 V supply |
| Motors run straight from the battery | Boosting to their rated 6 V | Fewer parts; keeps cost lower | Top attainable speed is lower |
| Separate 5 V supply for the servo | Running it from the battery | Full servo torque and speed | Costs extra money (have to buy another part) |
## Risks and Testing
| Risk | Effect |
|---|---|
| No speed sensor | Speed drifts from its target |
| Motors and servo stall together (about 3.3 A) | Charger board cuts power near 3 A and the robot resets, disarmed |
| Too little motor torque | Can't reach 35° lean |
| Shell slips | Speed and turn estimates are wrong |

Order of testing:
```mermaid
flowchart LR
    A[Unit tests on laptop] --> B[Simulation] --> C[Lean loop on a stand] --> D[Both loops on the floor] --> E[Phone control]
```
**Passes when:** speed settles at its target, lean stays within 35°, and every fault above cuts the motors.
