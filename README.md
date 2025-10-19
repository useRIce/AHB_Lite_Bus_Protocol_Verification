# AHB-Lite Bus Protocol Verification Project

This project contains a Universal Verification Methodology (UVM) testbench designed to verify an AHB-Lite slave module. The testbench is written in SystemVerilog.

## Project Structure

The project is organized into the following main components:

-   **DUT (Design Under Test)**: `ahb_lite_slave.sv` - A simple AHB-Lite slave with a memory model.
-   **UVM Testbench**:
    -   `ahb_lite_pkg.sv`: The main package containing all UVM component imports.
    -   `ahb_lite_if.sv`: The AHB-Lite interface connecting the testbench to the DUT.
    -   `ahb_lite_transaction.sv`: Defines the transaction item for AHB-Lite transfers.
    -   `ahb_lite_sequencer.sv`: The sequencer that controls the flow of transactions.
    -   `ahb_lite_driver.sv`: Drives the transactions onto the DUT via the interface.
    -   `ahb_lite_monitor.sv`: Monitors the bus and collects transaction data.
    -   `ahb_lite_agent.sv`: Encapsulates the driver, monitor, and sequencer.
    -   `ahb_lite_scoreboard.sv`: Checks the correctness of the monitored transactions (currently a placeholder).
    -   `ahb_lite_env.sv`: The top-level environment containing the agent and scoreboard.
    -   `ahb_lite_sequence.sv`: Base and random sequences to generate stimulus.
    -   `ahb_lite_base_test.sv`: The base test from which other tests are derived.
    -   `ahb_lite_random_test.sv`: A test that runs a random sequence.
-   **Top Level**:
    -   `top_tb.sv`: The top-level testbench module that instantiates the DUT, the interface, and runs the UVM test.

## Getting Started

This project is in its initial stages. To run a simulation, you will need a SystemVerilog simulator that supports UVM.

1.  **Compile the files**: Compile the DUT, the interface, the UVM testbench package, and the top-level testbench module. The compilation order is important.
2.  **Run the simulation**: Run the `top_tb` module with the desired UVM test. For example, to run the random test, you can use `+UVM_TESTNAME=ahb_lite_random_test`.

## Current Status

-   The basic UVM components are in place.
-   A random sequence and test have been created.
-   The scoreboard is a simple placeholder and does not perform any checking yet.
-   The project is under active development.
