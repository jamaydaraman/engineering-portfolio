# Numerical Methods

Solvers written from scratch and checked against built-in tools (`fzero`, `integral`, `ode45`; SciPy).

- `matlab/functions/`: reusable MATLAB solvers, one function per file
- `python/numerics/`: the same solvers as an importable Python package (`from numerics import ...`)
- `matlab/practice/` and `python/practice/`: practice scripts and notebooks that call those functions

Setup is in the main README (`setup_paths` for MATLAB, `pip install -e .` for Python).
