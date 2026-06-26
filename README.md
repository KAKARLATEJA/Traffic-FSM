# Traffic Light Controller FSM
A robust Verilog implementation of a sensor-based Traffic Light Controller using a modern, hardware-efficient **Three-Always-Block Moore Finite State Machine (FSM)** architecture.
 🚀 Features
3-Always-Block Design: Clean separation of state registers (sequential), next-state logic (combinational), and output generation (combinational).
Dynamic Sensor Integration: Real-time sensor checking prevents the light from blinking rapidly, maintaining a stable `GREEN` phase while traffic is present.
Race-Condition-Free Testbench: The testbench drives stimulus precisely off the clock edges to ensure flawless, predictable simulation behavior.
Waveform Dumping:Native support for `$dumpfile` and `$dumpvars` to easily visualize transitions in GTKWave or other waveform viewers.
🚦 State Transition Diagram
The FSM cycles through three distinct states based on the `sensor` input:
RED (2'b00): Default/Reset state. Transitions to `GREEN` if `sensor == 1`.
GREEN (2'b01):Remains `GREEN` as long as `sensor == 1`. Transitions to `YELLOW` when `sensor == 0`.
YELLOW (2'b10): Transitionally short state. Unconditionally moves back to `RED`.
🛠️ How to Compile and Run
This project is optimized for **Icarus Verilog (iverilog)** and **vvp**. 
1. Clone the Repository
Ensure both `traffic_fsm.v` and `tb_traffic_fsm.v` are placed in the same working directory.
2. Compile the Design
Since the testbench file safely links the design via the `include "traffic_fsm.v" directive, you only need to pass the testbench file to the compiler:
iverilog -o traffic_fsm.vvp .\tb_traffic_fsm.v
3. Run the Simulation
Execute the compiled simulation object using the runtime engine:
vvp .\traffic_fsm.vvp
4. View Waveforms
Open the generated dump.vcd file in GTKWave to inspect the clock, state registers, and output timing diagrams:
gtkwave dump.vcd
📋 File Structure
traffic_fsm.v — Core synthesizable RTL design code for the FSM.
tb_traffic_fsm.v — Behavioral testbench containing time-accurate verification scenarios.
README.md — Project documentation.
