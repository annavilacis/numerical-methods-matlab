# Numerical Methods in MATLAB

Selected coursework from the Numerical Methods course of my Telecommunications Engineering degree at Pompeu Fabra University (UPF).

## One-dimensional heat equation

[heat_equation.m](heat_equation.m) simulates heat diffusion along a rod using an implicit finite-difference discretisation. It compares a direct linear-system solver (MATLAB's backslash operator) with an iterative Jacobi solver.

### Simulation setup

| Parameter | Value |
| --- | --- |
| Rod length | 1 m |
| Total simulation time | 1 s |
| Thermal diffusivity | 0.05 m²/s |
| Spatial grid | 11 points |
| Spatial step | 0.1 m |
| Time step | 0.2 s |
| Initial interior temperature | 25 °C |
| Boundary temperatures | 100 °C and −20 °C |
| Maximum Jacobi iterations per time step | 10 |
| Jacobi convergence tolerance | 10⁻⁶ |

The script constructs the coefficient matrix, applies fixed-temperature (Dirichlet) boundary conditions, advances the solution in time, prints the final temperature distributions from both solvers, and plots the evolution obtained with Jacobi.

The Jacobi iteration uses a fixed iteration cap, so the specified convergence tolerance is not guaranteed to be reached at every time step.

## Technical skills

- MATLAB programming
- Numerical solution of partial differential equations (PDEs)
- Implicit finite-difference methods
- Matrix formulation and linear systems
- Direct and iterative numerical solvers
- Scientific visualisation

## How to run

Open `heat_equation.m` in MATLAB and run the script.

## Academic context

This repository preserves the original selected academic implementation; the source code has not been modified. It is an educational numerical simulation, not a fully validated engineering model.
