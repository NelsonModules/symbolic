# nelson-symbolic

Symbolic mathematics for [Nelson](https://nelson-lang.github.io/nelson-website/):
a `sym` class and reference-compatible syntax, powered by
[SymPy](https://www.sympy.org).

The user-facing syntax is designed to match the de-facto symbolic math toolbox
(`syms`, `sym`, overloaded operators, `==` as a symbolic equation, and more).
Under the hood it is a thin, pure-Nelson facade over SymPy, reached through
Nelson's built-in `python_engine` bridge.

Correctness is validated by **mathematical equivalence** (symbolic `simplify` or
random-point numerical checks), not by string-exact output: symbolic results
have no single canonical form.

## Requirements

- Nelson `>= 2.0.0` with the `python_engine` module.
- A Python interpreter reachable by Nelson, with SymPy installed (see
  [Python dependencies](#python-dependencies)).

Note: declaring a symbolic function as a command with several arguments, e.g.
`syms f(x, y)`, relies on a recent interpreter build. `syms f(x)` and the
function-call form `syms('f(x, y)')` work on any supported Nelson.

## Python dependencies

The toolbox needs a Python environment (3.10 or later, see `pyenv`) with SymPy.
Python itself is never installed for you.

- `builder.m` (also run by `nmm('install', <git url or folder>)`) installs SymPy
  with pip when it is missing.
- A prebuilt package installs without Python. The first use then tells you to run
  `symbolic.install()`. Loading the module never installs anything.
- When Python cannot be written to (Program Files, system Python on Linux or
  macOS), SymPy goes to a folder of your own under `prefdir()`.
  `symbolic.remove_local_packages()` deletes it. `pip` is required.
- `symbolic.doctor()` shows the setup, `symbolic.isavailable()` tests it.

```matlab
pyenv('Version', '<path to the python executable>')
symbolic.install()
symbolic.doctor()
```

## Limits with Nelson 2.0

These need Nelson 2.1.0 or later:

- `z = zeros(1, 2); z(2) = x` fails. Write `z = sym(zeros(1, 2))` instead.
- `k(x) = x^2` fails when `k` does not exist yet. Declare it first with
  `syms k(x)`.

## Install

```matlab
nmm('install', 'https://github.com/NelsonModules/symbolic.git');
nmm('load', 'symbolic');
```

To load it automatically at every startup:

```matlab
nmm('autoload', 'symbolic', true);
```

## Quick start

```matlab
syms x
f = x^2 + 2*x + 1
e = (x == 4)          % a symbolic equation, not a logical
a = sym(1)/sym(3)     % exact rational 1/3
double(sym(2)^sym(10))
```

## What works

- Construction: `sym`, `syms` (command and function syntax, assumptions such as
  `syms x real positive`, and `syms f(x)` symbolic functions), symbolic matrices.
- Operators: `+ - * / ^`, unary minus, `.'` / `'`, indexing, concatenation, and
  the relational operators `== ~= < <= > >=` as symbolic (in)equations.
- Calculus: `diff`, `int`, `limit`, `taylor`, `subs`, `expand`.
- Algebra: `factor`, `collect`, `simplify`, `simplifyFraction`, `numden`,
  `horner`, `coeffs`, `symvar`, `children`, `has`.
- Rewriting: `combine`, `rewrite`.
- Equations: `solve` (single and systems), `dsolve`, `isolate`, `poles`.
- Transforms: `laplace`, `ilaplace`, `fourier`, `ifourier`, `ztrans`, `iztrans`.
- Numerics and interop: `double`, `vpa`, `digits`, `matlabFunction`.
- Assumptions: `assume`, `assumeAlso`, `assumptions`.
- Reference-style display, `char`, and `pretty`.

- Linear algebra: `det`, `inv`, `trace`, `rank`, `rref`, `diag`, `eig`.
- Complex: `real`, `imag`, `conj`, `angle`.
- Sums/products and vector calculus: `symsum`, `symprod`, `jacobian`,
  `gradient`, `hessian`; number theory `mod`, `gcd`, `lcm`, `nchoosek`;
  polynomials `sym2poly`, `poly2sym`, `partfrac`.

Elementary functions (`sin`, `cos`, `exp`, `log`, `sqrt`, `abs`, ...) are
overloaded for `sym`.

## Backend

The reference backend is SymPy. If the [SymEngine](https://symengine.org)
Python bindings are installed, hot operations (`expand`, `diff`) can be routed
through them for speed:

```matlab
sympref('backend', 'symengine');   % or 'auto'; default is 'sympy'
```

Results are converted back to SymPy so every other function is unchanged, and
the call falls back to SymPy automatically when SymEngine is unavailable. A
native (C++) SymEngine backend under the same facade is a planned future
optimization.

## License

LGPL-3.0-or-later. See [LICENSE](LICENSE).
