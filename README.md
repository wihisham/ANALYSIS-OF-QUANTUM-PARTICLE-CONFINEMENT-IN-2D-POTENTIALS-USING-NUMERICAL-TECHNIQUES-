# Analysis of Quantum Particle Confinement in 2D Potentials

A MATLAB project for studying bound-state energies and wavefunctions of a quantum particle in two-dimensional potential fields. The numerical model uses a five-point finite-difference approximation to the time-independent Schrödinger equation and MATLAB's sparse eigensolver.

## Model

The dimensionless Hamiltonian is

    H psi(x,y) = E psi(x,y)
    H = -1/2 Laplacian + V(x,y)

with hbar = m = 1. The computational domain is a square of width L. Homogeneous Dirichlet boundary conditions are imposed by solving only at interior grid points.

The Laplacian is approximated with the standard five-point finite-difference stencil. The sparse Hamiltonian is diagonalized with eigs to obtain the lowest-energy states.

## Included potentials

- Infinite Square Well: zero potential in the interior, with hard-wall Dirichlet boundaries.
- Harmonic Oscillator: V(x,y) = 0.5(x^2 + y^2).
- Gaussian Well: attractive Gaussian potential.
- Gaussian Barrier: repulsive Gaussian potential.
- Yukawa Potential: screened attractive potential with soft-core regularization at the origin.
- User Defined: a MATLAB expression in X and Y, using element-wise operators where needed.

Gaussian and Yukawa parameters are dimensionless model parameters defined in solveQuantum2D.m. They are not fitted physical constants.

## Repository structure

    .
    ├── Quantum2D.m
    ├── solveQuantum2D.m
    ├── README.md
    ├── tests/
    │   └── testQuantum2D.m
    └── .gitignore

## Requirements

- MATLAB R2020a or newer.
- MATLAB UI components: uifigure, uigridlayout, and uiaxes.
- No external toolbox is intended to be required; eigs is part of MATLAB.

## Run

1. Open MATLAB.
2. Add the repository folder and its tests folder to the MATLAB path.
3. Run Quantum2D from the MATLAB command window.
4. Choose a potential, grid size, domain width, and eigenstate index.
5. Select RUN SIMULATION.

The app displays the potential surface, the real part of the selected wavefunction, its probability density, and the corresponding energy eigenvalue.

## Custom potential expressions

Example:

    -5*exp(-(X.^2+Y.^2))

Use .^, .* and ./ for element-wise operations. Custom expressions are evaluated as MATLAB expressions. Only enter expressions that you trust.

## Numerical notes and limitations

- Increasing grid size generally improves spatial resolution but also increases memory use and computation time.
- The finite-difference method introduces discretization error. Check grid convergence before treating results as quantitative physical predictions.
- Energies are dimensionless under the stated hbar=m=1 convention. Physical units require explicit length and energy scales.
- The Yukawa potential uses softening to avoid evaluating its singular center on the finite grid; this is a numerical regularization.
- Degenerate eigenstates may appear in different linear combinations across runs.
- This is a numerical teaching/research project, not a validated general-purpose quantum simulation package.

## Validation

The test suite includes a finite-difference benchmark for the two-dimensional infinite square well. Run in MATLAB:

    results = runtests('tests');
    table(results)

Compare results at multiple grid resolutions before drawing conclusions about convergence.

## Author

Washiul Istiak Hisham  
Department of Electrical and Electronic Engineering, BUET

## Scope

This repository contains the MATLAB implementation and its supporting documentation. Unrelated notebooks, datasets, or project files should be maintained in their respective repositories.
