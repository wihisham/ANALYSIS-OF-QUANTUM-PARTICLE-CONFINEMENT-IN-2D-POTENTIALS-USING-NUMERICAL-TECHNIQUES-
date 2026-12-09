# Numerical Method Overview

## 1. Governing equation

The project addresses the time-independent Schrödinger eigenvalue problem in two spatial dimensions:

\[
\hat{H}\psi(x,y)=E\psi(x,y).
\]

Here, \(\psi\) is a spatial eigenfunction and \(E\) is its corresponding energy eigenvalue.

## 2. Hamiltonian representation

The source code builds a discretized Hamiltonian from two contributions:

\[
H = T + V,
\]

where:

- \(T\) is the finite-difference approximation to the kinetic-energy operator.
- \(V\) is the potential-energy contribution represented on the grid.

Sparse matrices are used to reduce memory requirements compared with a fully dense matrix representation.

## 3. Eigenvalue calculation

MATLAB's `eigs()` function estimates a subset of eigenvalues and eigenvectors. The computed eigenvectors are reshaped to the two-dimensional grid for visualization.

## 4. Potential models

The GUI currently offers an infinite square well, harmonic oscillator, Gaussian well, inverted Gaussian, Yukawa potential, and a user-defined expression. Their implementation details and parameters are in `Quantum2D.m`.

## 5. Visualization

The application displays three-dimensional surface plots for the potential field, the selected eigenfunction, and the probability-density representation used by the current source.

## 6. Interpretation and validation

A numerical eigenvalue problem is sensitive to grid resolution, domain size, boundary conditions, and solver settings. A visually smooth plot is not sufficient evidence of convergence.

Before drawing physical conclusions:

1. Compare selected cases with known analytical solutions where available.
2. Repeat calculations with different grid resolutions.
3. Check whether reported eigenvalues remain stable under reasonable numerical refinement.
4. Verify normalization and boundary behavior using the conventions adopted by the model.
5. Record all parameters and the MATLAB release.

This document describes the existing project at a high level. It does not certify the implementation's numerical accuracy or replace a detailed validation study.
