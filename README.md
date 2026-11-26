# Integrated Circuit Design Laboratory Projects

Coursework and design exercises from the Spring 2023 Integrated Circuit Design Laboratory. The repository covers Verilog RTL, testbench-based verification, synthesis, clock-domain crossing, and low-power design, together with course specifications and lecture material.

## Design guide

| Lab | Representative module | Focus |
| --- | --- | --- |
| [Lab01](Lab/Lab01/) | `CC` | Combinational logic, sorting, and arithmetic |
| [Lab02](Lab/Lab02/) | `QUEEN` | Sequential search and control |
| [Lab03](Lab/Lab03/) | `SUBWAY` | Sequential decision logic and verification |
| [Lab04](Lab/Lab04/) | `NN` | Neural-network arithmetic using floating-point operators |
| [Lab05](Lab/Lab05/) | `MMT` | Matrix operations and SRAM integration |
| [Lab06](Lab/Lab06/) | `EC_TOP` | Elliptic-curve arithmetic and modular-inverse IP |
| [Lab07](Lab/Lab07/) | `CDC`, `AFIFO` | Clock-domain crossing and asynchronous FIFO integration |
| [Lab08](Lab/Lab08/) | `SNN`, `GATED_OR` | Neural-network computation and clock-gating comparison |

Later lab folders also preserve specifications and selected generated artifacts. Consult each folder for the files available for that exercise.

## Directory conventions

Most exercises use the following layout, with capitalization varying between labs.

```text
Lab/LabXX/
  Exercise/ or EXERCISE/
    00_TESTBED/     Testbench and input patterns
    01_RTL/         RTL implementation
    02_SYN/         Synthesis scripts, reports, and netlists
    09_SUBMIT/      Submission snapshots, where available
  LabXX_Exercise.pdf
Lecture/
```

Start with the lab specification, then inspect `01_RTL` and the associated testbench. Submission snapshots and generated netlists may represent different stages of a design.

## Simulation and synthesis environment

The exercises were prepared for a university EDA environment. Requirements vary by lab and include a Verilog simulator, Synopsys Design Compiler, DesignWare models, and the standard-cell or memory libraries referenced by the scripts.

For example, the [Lab04 RTL](Lab/Lab04/Exercise/01_RTL/NN.v) includes floating-point DesignWare models using absolute installation paths. Its [testbench](Lab/Lab04/Exercise/00_TESTBED/TESTBED.v) selects RTL or gate-level simulation through the `RTL` and `GATE` macros and uses FSDB waveform dumping. The [synthesis script](Lab/Lab04/Exercise/02_SYN/syn.tcl) references a course-specific cell library.

To reproduce a lab, configure the simulator's include paths and required models, select the matching RTL and testbench revision, and update the synthesis-library locations for your licensed environment. Gate-level simulation additionally requires the matching netlist and timing annotation files. The saved environment paths need local configuration.

## Coursework context and attribution

This collection includes student implementations alongside course-provided specifications, test patterns, headers, and library-dependent material. Existing author and copyright notices apply to their respective files.

In this course, I ranked first among 105 students on one assignment's power, performance, and area evaluation. This result refers to the individual assignment's PPA ranking.
