# 2D Quantum Particle Confinement

A MATLAB project for numerically exploring the confinement of a quantum particle in two-dimensional potential fields using the **Finite Difference Method (FDM)**.

The application constructs a discretized Hamiltonian for the time-independent Schrödinger equation, estimates low-energy eigenstates with MATLAB's sparse eigenvalue solver, and visualizes the potential, wavefunction, and probability density.

## Project at a glance

| Item | Details |
|---|---|
| Language | MATLAB |
| Numerical method | Finite Difference Method |
| Equation | Time-independent Schrödinger equation |
| Eigenvalue solver | MATLAB `eigs()` |
| Spatial model | Two-dimensional Cartesian grid |
| Interface | MATLAB GUI |

## Features

- Numerical treatment of a two-dimensional quantum confinement problem.
- Sparse-matrix formulation of the Hamiltonian.
- Low-energy eigenvalue and eigenfunction calculation.
- Interactive selection of potential models.
- Three-dimensional surface visualizations.
- Custom potential expression input.

## Available potential models

1. Infinite Square Well
2. Harmonic Oscillator
3. Gaussian Well
4. Inverted Gaussian
5. Yukawa Potential
6. User Defined Potential

The exact expressions and numerical parameters are defined in `Quantum2D.m`. Check the source before interpreting a result or comparing it with another model.

## Repository structure

```text
.
├── Quantum2D.m
├── README.md
├── CONTRIBUTING.md
├── .gitignore
└── docs/
    └── NUMERICAL_METHOD.md
```

## Requirements

- MATLAB with support for `uifigure`, `uiaxes`, `uipanel`, and related UI components.
- MATLAB sparse linear algebra and `eigs()`.

A minimum MATLAB release has not yet been established. If a compatibility issue occurs, check the documentation for the UI components and `eigs` options used by your MATLAB version.

## Run the application

1. Clone or download this repository.
2. Open MATLAB and set the Current Folder to the repository directory.
3. Run:

   ```matlab
   Quantum2D
   ```

4. Select a potential model, configure the available inputs, and run the simulation.

For a custom potential, enter a MATLAB expression in terms of `X` and `Y`. Only use expressions you understand and trust.

## Numerical method

The program represents the two-dimensional Hamiltonian as a sparse matrix. The kinetic-energy operator is approximated using finite differences, while the potential-energy contribution is represented by a diagonal matrix. The sparse eigenvalue solver estimates selected eigenvalues and eigenvectors.

See [Numerical Method](docs/NUMERICAL_METHOD.md) for a concise description of the model and its assumptions.

## Important limitations

- Results depend on the spatial grid, domain, boundary treatment, and numerical parameters in the source.
- This is an educational numerical model, not a general-purpose quantum simulation package.
- Numerical convergence and agreement with analytical solutions should be checked before using results in a report or publication.
- Visual appearance alone does not establish numerical accuracy.
- Custom potential expressions are executable MATLAB input and must come from a trusted source.

## Reproducibility

Record the MATLAB release, selected potential, input parameters, and source-code version whenever you save or share simulation results.

## Contributing

Suggestions, bug reports, and improvements are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before proposing changes.

## Author

**Washiul Istiak Hisham**  
Undergraduate Student, Department of Electrical and Electronic Engineering (EEE)  
**Bangladesh University of Engineering and Technology (BUET)**  
GitHub: [@wihisham](https://github.com/wihisham)

---

*This repository is an academic computational project. Numerical results should be independently validated before being used as scientific evidence.*
