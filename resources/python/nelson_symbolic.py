# =============================================================================
# Copyright (c) 2016-present Allan CORNET (Nelson)
# =============================================================================
# This file is part of the nelson-symbolic module.
# =============================================================================
# LICENCE_BLOCK_BEGIN
# SPDX-License-Identifier: LGPL-3.0-or-later
# LICENCE_BLOCK_END
# =============================================================================
# Reference-style printing helpers for the Nelson symbolic toolbox.
# The symbolic display is intentionally close to the reference symbolic toolbox
# (caret for powers, infix relational operators). Exact output is not a
# contract: symbolic expressions have no unique canonical form.
# =============================================================================
import ast
import math
import warnings
from fractions import Fraction

import sympy
from sympy.printing.str import StrPrinter

# Keep the console clean: SymPy emits deprecation warnings for some legacy
# attributes that the bridge may probe during object introspection.
try:
    from sympy.utilities.exceptions import SymPyDeprecationWarning
    warnings.filterwarnings("ignore", category=SymPyDeprecationWarning)
except Exception:
    pass
warnings.filterwarnings("ignore", category=DeprecationWarning, module="sympy")


class _NelsonPrinter(StrPrinter):
    """StrPrinter variant that emits '^' for powers and infix relationals."""

    def _print_Pow(self, expr, rational=False):
        prec = 60
        base = self.parenthesize(expr.base, prec)
        exp = self.parenthesize(expr.exp, prec)
        return "%s^%s" % (base, exp)

    def _print_Equality(self, expr):
        return "%s == %s" % (self._print(expr.lhs), self._print(expr.rhs))

    def _print_Relational(self, expr):
        op_map = {
            "==": "==",
            "!=": "~=",
            "<": "<",
            "<=": "<=",
            ">": ">",
            ">=": ">=",
        }
        op = op_map.get(expr.rel_op, expr.rel_op)
        return "%s %s %s" % (self._print(expr.lhs), op, self._print(expr.rhs))


# --- optional SymEngine accelerator -----------------------------------------
# SymEngine (MIT) is a fast C++ core with Python bindings. When available it can
# accelerate the common hot operations (expand, diff). SymPy stays the reference
# backend: results are converted back to SymPy so the rest of the facade (the
# printer, the casts, every other function) is unchanged. The native C++
# SymEngine backend under the same facade is a future optimization.

def has_symengine():
    """True if the SymEngine Python bindings are importable."""
    try:
        import symengine  # noqa: F401
        return True
    except Exception:
        return False


def se_expand(expr):
    """expand() routed through SymEngine, returning a SymPy expression."""
    import symengine
    e = symengine.sympify(sympy.sympify(expr))
    return sympy.sympify(symengine.expand(e))


def se_diff(expr, x, n):
    """diff() routed through SymEngine, returning a SymPy expression."""
    import symengine
    e = symengine.sympify(sympy.sympify(expr))
    v = symengine.sympify(sympy.sympify(x))
    return sympy.sympify(e.diff(v, int(n)))


def nelson_str(expr):
    """Single-line reference-style string for a sympy expression."""
    return _NelsonPrinter().doprint(sympy.sympify(expr))


def display_str(expr):
    """Reference-style string, laying matrices out as [a, b; c, d]."""
    e = sympy.sympify(expr)
    sh = getattr(e, "shape", None)
    if sh is not None and len(sh) == 2:
        rows = []
        for i in range(int(sh[0])):
            rows.append(", ".join(nelson_str(e[i, j]) for j in range(int(sh[1]))))
        return "[" + "; ".join(rows) + "]"
    return nelson_str(e)


def grid_str(expr):
    """Multi-line reference-style layout: each matrix row on its own line."""
    e = sympy.sympify(expr)
    sh = getattr(e, "shape", None)
    if sh is None or len(sh) != 2:
        return nelson_str(e)
    rows, cols = int(sh[0]), int(sh[1])
    if rows == 1 and cols == 1:
        return nelson_str(e[0, 0])
    cells = [[nelson_str(e[i, j]) for j in range(cols)] for i in range(rows)]
    widths = [max(len(cells[i][j]) for i in range(rows)) for j in range(cols)]
    lines = []
    for i in range(rows):
        row = ", ".join(cells[i][j].rjust(widths[j]) for j in range(cols))
        lines.append("[ " + row + " ]")
    return "\n".join(lines)


def get_item(expr, i, j):
    """Return element (i, j), 1-based, of a symbolic matrix."""
    return sympy.sympify(expr)[int(i) - 1, int(j) - 1]


def get_linear(expr, k):
    """Return the k-th element (1-based, column-major) of a matrix/scalar."""
    e = sympy.sympify(expr)
    sh = getattr(e, "shape", None)
    if sh is None or len(sh) != 2:
        return e
    rows = int(sh[0])
    idx = int(k) - 1
    return e[idx % rows, idx // rows]


def get_row(expr, i):
    """Row i (1-based) of a matrix as a 1-by-N matrix."""
    return sympy.sympify(expr)[int(i) - 1, :]


def get_col(expr, j):
    """Column j (1-based) of a matrix as an N-by-1 matrix."""
    return sympy.sympify(expr)[:, int(j) - 1]


def get_all_col(expr):
    """All elements as a single column vector (column-major)."""
    e = sympy.sympify(expr)
    sh = getattr(e, "shape", None)
    if sh is None or len(sh) != 2:
        return sympy.Matrix([e])
    rows, cols = int(sh[0]), int(sh[1])
    return sympy.Matrix([e[i, j] for j in range(cols) for i in range(rows)])


def _as_matrix(x):
    e = sympy.sympify(x)
    if getattr(e, "shape", None) is not None and len(e.shape) == 2:
        return e
    return sympy.Matrix([[e]])


def hcat(items):
    """Horizontal concatenation of scalars/matrices into a Matrix."""
    return sympy.Matrix.hstack(*[_as_matrix(x) for x in items])


def vcat(items):
    """Vertical concatenation of scalars/matrices into a Matrix."""
    return sympy.Matrix.vstack(*[_as_matrix(x) for x in items])


def transpose_expr(expr):
    e = sympy.sympify(expr)
    return e.T if hasattr(e, "T") else e


def ctranspose_expr(expr):
    e = sympy.sympify(expr)
    if hasattr(e, "conjugate") and getattr(e, "shape", None) is not None:
        return e.conjugate().T
    return sympy.conjugate(e)


def empty_matrix():
    """A 0-by-0 symbolic matrix."""
    return sympy.Matrix(0, 0, [])


def nelson_pretty(expr):
    """Multi-line ASCII pretty form for a sympy expression."""
    return sympy.pretty(sympy.sympify(expr), use_unicode=False)


def as_double(expr):
    """Return a Python float for a numeric expression (raises otherwise)."""
    return float(sympy.N(expr))


def as_complex(expr):
    """Return a Python complex for a numeric expression (raises otherwise)."""
    return complex(sympy.N(expr))


def is_number(expr):
    """True if the expression has no free symbols."""
    return bool(sympy.sympify(expr).is_number)


import array as _array


# --- equivalence -----------------------------------------------------------

def is_zero_expr(expr):
    """True if expr simplifies to 0 (used for equivalence checks)."""
    return bool(sympy.simplify(sympy.sympify(expr)) == 0)


def is_always(expr):
    """Reduce a relational/boolean expression to a Python bool when possible."""
    e = sympy.sympify(expr)
    s = sympy.simplify(e)
    if s == sympy.true:
        return True
    if s == sympy.false:
        return False
    if isinstance(e, sympy.Equality):
        return bool(sympy.simplify(e.lhs - e.rhs) == 0)
    return bool(s)


# --- substitution ----------------------------------------------------------

def subs_many(expr, olds, news):
    """Substitute pairs (olds[i] -> news[i]) into expr."""
    e = sympy.sympify(expr)
    pairs = list(zip([sympy.sympify(o) for o in olds],
                     [sympy.sympify(n) for n in news]))
    return e.subs(pairs)


# --- matrices --------------------------------------------------------------

def shape_of(expr):
    """Return (rows, cols) as floats; scalars report (1, 1)."""
    sh = getattr(expr, "shape", None)
    if sh is not None and len(sh) == 2:
        return (float(sh[0]), float(sh[1]))
    return (1.0, 1.0)


def flatten_double(expr):
    """Return (rows, cols, column-major float buffer) of a numeric matrix/scalar."""
    e = sympy.sympify(expr)
    sh = getattr(e, "shape", None)
    if sh is not None and len(sh) == 2:
        rows, cols = int(sh[0]), int(sh[1])
        buf = _array.array("d")
        for j in range(cols):
            for i in range(rows):
                buf.append(float(e[i, j]))
        return (float(rows), float(cols), buf)
    return (1.0, 1.0, _array.array("d", [float(sympy.N(e))]))


# --- variables -------------------------------------------------------------

def symvar_list(expr):
    """Sorted tuple of free-symbol handles of expr."""
    e = sympy.sympify(expr)
    syms = sorted(e.free_symbols, key=lambda s: s.name)
    return tuple(syms)


# --- polynomials / fractions ----------------------------------------------

def numden(expr):
    """Return (numerator, denominator) of the together-form of expr."""
    n, d = sympy.fraction(sympy.together(sympy.sympify(expr)))
    return (n, d)


def coeffs_of(expr, x, descending=True):
    """Return the polynomial coefficients of expr in x as a tuple of handles."""
    p = sympy.Poly(sympy.sympify(expr), sympy.sympify(x))
    c = p.all_coeffs()
    if not descending:
        c = list(reversed(c))
    return tuple(c)


# --- series ----------------------------------------------------------------

def taylor_series(expr, x, a, order):
    """Truncated Taylor expansion of expr about x = a up to (order - 1)."""
    e = sympy.sympify(expr)
    return e.series(sympy.sympify(x), sympy.sympify(a), int(order)).removeO()


# --- solving ---------------------------------------------------------------

def is_symbol(expr):
    """True if expr is a bare symbol (a variable, not an equation/expression)."""
    return bool(isinstance(sympy.sympify(expr), sympy.Symbol))


def resultant_of(p, q, x):
    """Resultant of two polynomials with respect to x."""
    return sympy.resultant(sympy.sympify(p), sympy.sympify(q), sympy.sympify(x))


def gbasis_of(polys, gens):
    """Groebner basis of the given polynomials, as a tuple of expressions."""
    G = sympy.groebner([sympy.sympify(p) for p in polys],
                       *[sympy.sympify(g) for g in gens])
    return tuple(G.exprs)


def polyreduce_of(p, divs, gens):
    """Reduce p modulo the given divisors; return (remainder, row of quotients)."""
    q, r = sympy.reduced(sympy.sympify(p),
                         [sympy.sympify(d) for d in divs],
                         *[sympy.sympify(g) for g in gens])
    return (r, sympy.Matrix([q]))


def linsolve_of(A, b):
    """Solve the linear system A x = b symbolically."""
    A = sympy.sympify(A)
    b = sympy.sympify(b)
    if A.rows == A.cols:
        return A.LUsolve(b)
    return A.pinv() * b


def eliminate_of(eqs, vars):
    """Eliminate the given variables from a system; return remaining polys."""
    exprs = []
    for e in eqs:
        e = sympy.sympify(e)
        exprs.append(e.lhs - e.rhs if isinstance(e, sympy.Equality) else e)
    vs = [sympy.sympify(v) for v in vars]
    used = set()
    for p in exprs:
        used |= p.free_symbols
    others = sorted(used - set(vs), key=str)
    gens = vs + others
    G = sympy.groebner(exprs, *gens, order="lex")
    keep = [g for g in G.exprs if not (g.free_symbols & set(vs))]
    return tuple(keep)


def symbol_name(expr):
    """Name of a symbol expression."""
    return str(sympy.sympify(expr))


def symtype_of(expr):
    """A short name for the top-level type of an expression."""
    e = sympy.sympify(expr)
    if isinstance(e, sympy.Symbol):
        return "variable"
    if e.is_number:
        return "number"
    name = type(e).__name__
    return {"Add": "plus", "Mul": "times", "Pow": "power"}.get(name, name)


def has_symtype(expr, typename):
    """True if expr contains a subexpression of the given type."""
    e = sympy.sympify(expr)
    t = str(typename)
    if t == "variable":
        return bool(e.free_symbols)
    if t == "number":
        return any(node.is_number for node in sympy.preorder_traversal(e))
    inv = {"plus": sympy.Add, "times": sympy.Mul, "power": sympy.Pow}
    cls = inv.get(t)
    if cls is not None:
        return any(isinstance(node, cls) for node in sympy.preorder_traversal(e))
    return any(type(node).__name__ == t for node in sympy.preorder_traversal(e))


def in_predicate(x, typename):
    """Membership predicate in(x, type) as a symbolic expression."""
    return sympy.Function("in")(sympy.sympify(x), sympy.Symbol(str(typename)))


def find_symtype(expr, typename):
    """All subexpressions of the given type, as a tuple of handles."""
    e = sympy.sympify(expr)
    t = str(typename)
    if t == "variable":
        return tuple(sorted(e.free_symbols, key=str))
    inv = {"plus": sympy.Add, "times": sympy.Mul, "power": sympy.Pow}
    cls = inv.get(t)
    out = []
    for node in sympy.preorder_traversal(e):
        if t == "number":
            match = bool(node.is_number)
        elif cls is not None:
            match = isinstance(node, cls)
        else:
            match = type(node).__name__ == t
        if match and node not in out:
            out.append(node)
    return tuple(out)


def make_matrixsymbol(name, r, c):
    """Create an abstract symbolic matrix variable of the given size."""
    return sympy.MatrixSymbol(str(name), int(r), int(c))


def matrixsymbol_expand(expr):
    """Expand a matrix expression into an explicit element-wise matrix."""
    e = sympy.sympify(expr)
    if hasattr(e, "as_explicit"):
        return e.as_explicit()
    return e


def mrank(A):
    """Rank of a symbolic matrix as a float."""
    return float(sympy.sympify(A).rank())


def eigenvalues(A):
    """Eigenvalues of a symbolic matrix as a tuple (with multiplicity)."""
    e = sympy.sympify(A)
    out = []
    for val, mult in e.eigenvals().items():
        out.extend([val] * int(mult))
    return tuple(out)


def diag_of(x):
    """Diagonal matrix from a vector, or the diagonal of a matrix."""
    e = sympy.sympify(x)
    sh = getattr(e, "shape", None)
    if sh is not None and min(sh) == 1 and max(sh) > 1:
        return sympy.diag(*list(e))
    if sh is not None and len(sh) == 2 and sh[0] == sh[1]:
        return sympy.Matrix([e[i, i] for i in range(sh[0])])
    return sympy.Matrix([[e]])


def rref_of(A):
    """Reduced row echelon form of a symbolic matrix."""
    return sympy.sympify(A).rref()[0]


def _as_col(v):
    e = sympy.sympify(v)
    if getattr(e, "shape", None) is None:
        return sympy.Matrix([e])
    return sympy.Matrix(list(e))


def jacobian_of(f, vars):
    """Jacobian matrix of vector f with respect to the variables vars."""
    return _as_col(f).jacobian(list(_as_col(vars)))


def gradient_of(f, vars):
    """Gradient (column) of a scalar f with respect to vars."""
    fv = sympy.sympify(f)
    return sympy.Matrix([sympy.diff(fv, v) for v in _as_col(vars)])


def hessian_of(f, vars):
    """Hessian matrix of a scalar f with respect to vars."""
    return sympy.hessian(sympy.sympify(f), list(_as_col(vars)))


def sym2poly_list(expr, x):
    """Descending-power coefficients of a polynomial as a tuple of handles."""
    return tuple(sympy.Poly(sympy.sympify(expr), sympy.sympify(x)).all_coeffs())


def poly2sym_build(coeffs, x):
    """Build a polynomial in x from descending-power coefficients."""
    xx = sympy.sympify(x)
    terms = list(coeffs)
    n = len(terms)
    return sum(sympy.sympify(c) * xx ** (n - 1 - i) for i, c in enumerate(terms))


def partfrac_of(expr, x):
    """Partial-fraction decomposition of expr with respect to x."""
    return sympy.apart(sympy.sympify(expr), sympy.sympify(x))


def children_of(expr):
    """Immediate operands (arguments) of an expression, as a tuple of handles."""
    return tuple(sympy.sympify(expr).args)


# --- code / string output --------------------------------------------------

def latex_str(expr):
    """LaTeX form of an expression."""
    return sympy.latex(sympy.sympify(expr))


def ccode_str(expr):
    """C code for an expression."""
    return sympy.ccode(sympy.sympify(expr))


def fortran_str(expr):
    """Fortran code for an expression."""
    return sympy.fcode(sympy.sympify(expr), standard=95)


# --- numeric solving -------------------------------------------------------

def vpasolve_list(eq, x, digits):
    """Numeric solutions of eq for x, evaluated to the given digits."""
    e = sympy.sympify(eq)
    x = sympy.sympify(x)
    try:
        sols = sympy.solve(e, x)
    except NotImplementedError:
        # No closed form: look for one numeric root from a few starting points.
        if isinstance(e, sympy.Equality):
            e = e.lhs - e.rhs
        for start in (0, 1, -1, 0.5, 3, -3, 10, -10):
            try:
                return (sympy.nsolve(e, x, start, prec=int(digits)),)
            except (ValueError, ZeroDivisionError, TypeError):
                pass
        return ()
    return tuple(sympy.N(s, int(digits)) for s in sols)


# --- function algebra ------------------------------------------------------

def finverse_expr(f, x):
    """Functional inverse of f with respect to x (in terms of x)."""
    xx = sympy.sympify(x)
    y = sympy.Dummy("y")
    sols = sympy.solve(sympy.Eq(y, sympy.sympify(f)), xx)
    if not sols:
        raise ValueError("no inverse")
    return sols[0].subs(y, xx)


# --- vector calculus -------------------------------------------------------

def divergence_of(field, vars):
    F = list(_as_col(field))
    V = list(_as_col(vars))
    return sum(sympy.diff(F[i], V[i]) for i in range(len(F)))


def curl_of(field, vars):
    F = list(_as_col(field))
    V = list(_as_col(vars))
    return sympy.Matrix([
        sympy.diff(F[2], V[1]) - sympy.diff(F[1], V[2]),
        sympy.diff(F[0], V[2]) - sympy.diff(F[2], V[0]),
        sympy.diff(F[1], V[0]) - sympy.diff(F[0], V[1]),
    ])


def laplacian_of(f, vars):
    V = list(_as_col(vars))
    fe = sympy.sympify(f)
    return sum(sympy.diff(fe, v, 2) for v in V)


def dot_of(a, b):
    return _as_col(a).dot(_as_col(b))


def cross_of(a, b):
    return _as_col(a).cross(_as_col(b))


def norm_of(a):
    v = list(_as_col(a))
    return sympy.sqrt(sum(sympy.Abs(x) ** 2 for x in v))


# --- matrices --------------------------------------------------------------

def charpoly_of(A, x):
    return sympy.sympify(A).charpoly(sympy.sympify(x)).as_expr()


def jordan_of(A):
    """Return (P, J): the transform and the Jordan canonical form."""
    P, J = sympy.sympify(A).jordan_form()
    return (P, J)


def svd_of(A):
    """Singular values of a symbolic matrix, as a tuple."""
    return tuple(sympy.sympify(A).singular_values())


def orth_of(A):
    """Orthonormal basis of the column space (Gram-Schmidt)."""
    cols = sympy.sympify(A).columnspace()
    if not cols:
        return sympy.Matrix(0, 0, [])
    return sympy.Matrix.hstack(*sympy.GramSchmidt(cols, True))


def colspace_of(A):
    """Basis of the column space of a symbolic matrix."""
    cols = sympy.sympify(A).columnspace()
    if not cols:
        return sympy.Matrix(0, 0, [])
    return sympy.Matrix.hstack(*cols)


def nullspace_of(A):
    ns = sympy.sympify(A).nullspace()
    if not ns:
        return sympy.Matrix(0, 0, [])
    return sympy.Matrix.hstack(*ns)


def kron_of(A, B):
    from sympy.matrices import kronecker_product
    return sympy.Matrix(kronecker_product(_as_matrix(A), _as_matrix(B)))


# --- number theory ---------------------------------------------------------

def is_integer_number(expr):
    return bool(sympy.sympify(expr).is_Integer)


def prime_factors(expr):
    fs = sympy.factorint(sympy.sympify(expr))
    out = []
    for p in sorted(fs):
        out.extend([p] * fs[p])
    return tuple(out)


def is_prime(n):
    return bool(sympy.isprime(sympy.sympify(n)))


# --- reductions ------------------------------------------------------------

def _shape2(e):
    sh = getattr(e, "shape", None)
    if sh is None or len(sh) != 2:
        return None
    return int(sh[0]), int(sh[1])


def _auto_dim(r, c, dim):
    if dim and int(dim) != 0:
        return int(dim)
    return 2 if r == 1 else 1


def _scalarize(m):
    rc = _shape2(m)
    if rc == (1, 1):
        return m[0, 0]
    return m


def reduce_sum(A, dim):
    e = sympy.sympify(A)
    rc = _shape2(e)
    if rc is None:
        return e
    r, c = rc
    d = _auto_dim(r, c, dim)
    if d == 1:
        return _scalarize(sympy.Matrix([[sum((e[i, j] for i in range(r)),
                              sympy.Integer(0)) for j in range(c)]]))
    return _scalarize(sympy.Matrix([[sum((e[i, j] for j in range(c)),
                         sympy.Integer(0))] for i in range(r)]))


def reduce_prod(A, dim):
    e = sympy.sympify(A)
    rc = _shape2(e)
    if rc is None:
        return e
    r, c = rc
    d = _auto_dim(r, c, dim)
    if d == 1:
        return _scalarize(sympy.Matrix([[sympy.prod([e[i, j] for i in range(r)])
                              for j in range(c)]]))
    return _scalarize(sympy.Matrix([[sympy.prod([e[i, j] for j in range(c)])]
                         for i in range(r)]))


def cumsum_of(A, dim):
    e = sympy.Matrix(sympy.sympify(A))
    rc = _shape2(e)
    if rc is None:
        return e
    r, c = rc
    d = _auto_dim(r, c, dim)
    if d == 1:
        for j in range(c):
            for i in range(1, r):
                e[i, j] = e[i, j] + e[i - 1, j]
    else:
        for i in range(r):
            for j in range(1, c):
                e[i, j] = e[i, j] + e[i, j - 1]
    return e


def cumprod_of(A, dim):
    e = sympy.Matrix(sympy.sympify(A))
    rc = _shape2(e)
    if rc is None:
        return e
    r, c = rc
    d = _auto_dim(r, c, dim)
    if d == 1:
        for j in range(c):
            for i in range(1, r):
                e[i, j] = e[i, j] * e[i - 1, j]
    else:
        for i in range(r):
            for j in range(1, c):
                e[i, j] = e[i, j] * e[i, j - 1]
    return e


# --- vector / matrix manipulation ------------------------------------------

def _is_row(e):
    rc = _shape2(e)
    return rc is not None and rc[0] == 1


def _order_key(items):
    try:
        keyed = sorted(items, key=lambda z: float(z))
        return keyed
    except Exception:
        return sorted(items, key=sympy.default_sort_key)


def sort_of(v):
    e = sympy.sympify(v)
    items = list(e) if _shape2(e) else [e]
    items = _order_key(items)
    if _is_row(e):
        return sympy.Matrix([items])
    return sympy.Matrix([[x] for x in items])


def unique_of(v):
    e = sympy.sympify(v)
    items = list(e) if _shape2(e) else [e]
    seen = []
    for x in items:
        if x not in seen:
            seen.append(x)
    seen = _order_key(seen)
    if _is_row(e):
        return sympy.Matrix([seen])
    return sympy.Matrix([[x] for x in seen])


def fliplr_of(A):
    return sympy.sympify(A)[:, ::-1]


def flipud_of(A):
    return sympy.sympify(A)[::-1, :]


def flip_of(A):
    e = sympy.sympify(A)
    rc = _shape2(e)
    if rc is not None and rc[0] == 1:
        return e[:, ::-1]
    return e[::-1, :]


def rot90_of(A, k):
    e = sympy.sympify(A)
    for _ in range(int(k) % 4):
        e = (e.T)[::-1, :]
    return e


def circshift_of(A, k):
    e = sympy.sympify(A)
    rc = _shape2(e)
    if rc is None:
        return e
    r, c = rc
    k = int(k)
    if r == 1:
        idx = [(j - k) % c for j in range(c)]
        return sympy.Matrix([[e[0, idx[j]] for j in range(c)]])
    idx = [(i - k) % r for i in range(r)]
    return sympy.Matrix([[e[idx[i], j] for j in range(c)] for i in range(r)])


# --- rare special functions ------------------------------------------------

def airy_of(k, x):
    fns = [sympy.airyai, sympy.airyaiprime, sympy.airybi, sympy.airybiprime]
    return fns[int(k)](sympy.sympify(x))


def elliptic_k_of(m):
    return sympy.elliptic_k(sympy.sympify(m))


def elliptic_e_of(m):
    return sympy.elliptic_e(sympy.sympify(m))


def dilog_of(x):
    return sympy.polylog(2, 1 - sympy.sympify(x))


def meijerg_of(an, ap, bm, bq, z):
    to = lambda seq: tuple(sympy.sympify(t) for t in seq)
    return sympy.meijerg((to(an), to(ap)), (to(bm), to(bq)), sympy.sympify(z))


# --- calculus of variations and ODE systems --------------------------------

def functional_derivative(f, y):
    from sympy.calculus.euler import euler_equations
    e = sympy.sympify(f)
    yy = sympy.sympify(y)
    x = yy.args[0]
    eqs = euler_equations(e, yy, x)
    if not eqs:
        return sympy.Integer(0)
    return eqs[0].lhs


def dsolve_system(odes, ics):
    e = [sympy.sympify(o) for o in odes]
    icd = {}
    for c in ics:
        cc = sympy.sympify(c)
        icd[cc.lhs] = cc.rhs
    sols = sympy.dsolve(e, ics=icd) if icd else sympy.dsolve(e)
    if not isinstance(sols, (list, tuple)):
        sols = [sols]
    names = []
    handles = []
    for s in sols:
        lhs = s.lhs
        name = str(lhs.func) if hasattr(lhs, "func") else str(lhs)
        names.append(name)
        handles.append(s.rhs)
    return (tuple(names), tuple(handles))


import mpmath as _mpmath


def _mp_call(fn, args, prec):
    dps = max(15, int(prec * 0.31) + 5)
    with _mpmath.workdps(dps):
        vals = [_mpmath.mpmathify(complex(sympy.N(a, dps))) for a in args]
        result = fn(*vals)
    c = complex(result)
    if abs(c.imag) < 1e-12 * (1 + abs(c.real)):
        return sympy.Float(c.real)
    return sympy.sympify(c)


class kummerM(sympy.Function):
    """Kummer confluent hypergeometric function M(a, b, z) = 1F1(a; b; z)."""
    nargs = 3

    def _eval_evalf(self, prec):
        return _mp_call(_mpmath.hyp1f1, self.args, prec)


class kummerU(sympy.Function):
    """Tricomi confluent hypergeometric function U(a, b, z)."""
    nargs = 3

    def _eval_evalf(self, prec):
        return _mp_call(_mpmath.hyperu, self.args, prec)


class whittakerM(sympy.Function):
    """Whittaker function M_{a, b}(z)."""
    nargs = 3

    def _eval_evalf(self, prec):
        return _mp_call(_mpmath.whitm, self.args, prec)


class whittakerW(sympy.Function):
    """Whittaker function W_{a, b}(z)."""
    nargs = 3

    def _eval_evalf(self, prec):
        return _mp_call(_mpmath.whitw, self.args, prec)


def kummer_m(a, b, z):
    return kummerM(sympy.sympify(a), sympy.sympify(b), sympy.sympify(z))


def kummer_u(a, b, z):
    return kummerU(sympy.sympify(a), sympy.sympify(b), sympy.sympify(z))


def whittaker_m(a, b, z):
    return whittakerM(sympy.sympify(a), sympy.sympify(b), sympy.sympify(z))


def whittaker_w(a, b, z):
    return whittakerW(sympy.sympify(a), sympy.sympify(b), sympy.sympify(z))


def pade_of(f, x, m, n):
    """[m/n] Pade approximant of f about x = 0."""
    xx = sympy.sympify(x)
    ff = sympy.sympify(f)
    m, n = int(m), int(n)
    N = m + n
    ser = ff.series(xx, 0, N + 1).removeO()
    c = [ser.coeff(xx, i) for i in range(N + 1)]
    a = list(sympy.symbols("nlsym_a0:%d" % (m + 1)))
    b = list(sympy.symbols("nlsym_b1:%d" % (n + 1)))
    Q = [sympy.Integer(1)] + b
    eqs = []
    for k in range(N + 1):
        lhs = a[k] if k <= m else sympy.Integer(0)
        rhs = sum(c[k - j] * Q[j] for j in range(0, min(k, n) + 1))
        eqs.append(sympy.Eq(lhs, rhs))
    sol = sympy.solve(eqs, a + b, dict=True)
    if not sol:
        raise ValueError("pade: no solution")
    sol = sol[0]
    num = sum(sol.get(a[i], a[i]) * xx ** i for i in range(m + 1))
    den = 1 + sum(sol.get(b[i], b[i]) * xx ** (i + 1) for i in range(n))
    return sympy.simplify(num / den)


def hypergeom_of(a_terms, b_terms, z):
    """Generalized hypergeometric function pFq(a; b; z)."""
    a = tuple(sympy.sympify(t) for t in a_terms)
    b = tuple(sympy.sympify(t) for t in b_terms)
    return sympy.hyper(a, b, sympy.sympify(z))


def equations_to_matrix(eqs, vars):
    """Return (A, b) so that A*vars = b for a linear system."""
    A, b = sympy.linear_eq_to_matrix(
        [sympy.sympify(e) for e in eqs],
        [sympy.sympify(v) for v in vars])
    return (A, b)


# --- matrix reshaping ------------------------------------------------------

def reshape_of(A, m, n):
    """Reshape a matrix to m-by-n, column-major (like the reference)."""
    e = sympy.sympify(A)
    m, n = int(m), int(n)
    sh = getattr(e, "shape", None)
    if sh is None or len(sh) != 2:
        elems = [e]
    else:
        rows, cols = int(sh[0]), int(sh[1])
        elems = [e[i, j] for j in range(cols) for i in range(rows)]
    if len(elems) != m * n:
        raise ValueError("reshape: number of elements must not change")
    out = sympy.zeros(m, n)
    idx = 0
    for j in range(n):
        for i in range(m):
            out[i, j] = elems[idx]
            idx += 1
    return out


def repmat_of(A, m, n):
    """Tile a matrix m-by-n times."""
    e = _as_matrix(A)
    row = sympy.Matrix.hstack(*([e] * int(n)))
    return sympy.Matrix.vstack(*([row] * int(m)))


def tril_of(A, k):
    """Lower triangular part, keeping the k-th diagonal and below."""
    e = sympy.sympify(A)
    r, c = e.shape
    kk = int(k)
    return sympy.Matrix(r, c,
        lambda i, j: e[i, j] if (j - i) <= kk else sympy.Integer(0))


def triu_of(A, k):
    """Upper triangular part, keeping the k-th diagonal and above."""
    e = sympy.sympify(A)
    r, c = e.shape
    kk = int(k)
    return sympy.Matrix(r, c,
        lambda i, j: e[i, j] if (j - i) >= kk else sympy.Integer(0))


# --- numeric integration ---------------------------------------------------

def vpaintegral_of(f, x, a, b, d):
    """Numeric definite integral to d significant digits."""
    integral = sympy.Integral(sympy.sympify(f),
        (sympy.sympify(x), sympy.sympify(a), sympy.sympify(b)))
    return integral.evalf(int(d))


# --- common subexpressions -------------------------------------------------

def subexpr_of(expr):
    """Return (reduced expression, column of common subexpressions).

    The reduced expression is written in terms of symbols sigma0, sigma1, ...
    """
    e = sympy.sympify(expr)
    repl, reduced = sympy.cse(e, symbols=sympy.numbered_symbols("sigma"))
    red = reduced[0] if isinstance(reduced, (list, tuple)) else reduced
    if not repl:
        return (red, sympy.Matrix(0, 0, []))
    vals = sympy.Matrix([v for _, v in repl])
    return (red, vals)


# --- ODE to a first-order vector field -------------------------------------

def ode_to_vectorfield(eq):
    """Convert a scalar higher-order ODE to a first-order vector field.

    Returns a column [Y2; Y3; ...; rhs] with Y1 = y, Y2 = y', ...
    """
    e = sympy.sympify(eq)
    if not isinstance(e, sympy.Equality):
        e = sympy.Eq(e, 0)
    funcs = e.atoms(sympy.core.function.AppliedUndef)
    if not funcs:
        raise ValueError("odeToVectorField: no function found in the equation")
    f = sorted(funcs, key=lambda z: str(z))[0]
    t = f.args[0]
    order = sympy.ode_order(e, f)
    highest = f.diff(t, order)
    sol = sympy.solve(e, highest)
    if not sol:
        raise ValueError("odeToVectorField: cannot isolate the highest derivative")
    rhs = sol[0]
    Y = sympy.symbols("Y1:%d" % (order + 1))
    subs_map = {}
    for k in range(order):
        subs_map[f.diff(t, k)] = Y[k]
    rhs_sub = rhs.subs(subs_map)
    field = list(Y[1:]) + [rhs_sub]
    return sympy.Matrix(field)


# --- matrix functions ------------------------------------------------------

def funm_of(A, fname):
    """Apply a scalar function to a matrix via diagonalization."""
    e = sympy.sympify(A)
    table = {"sin": sympy.sin, "cos": sympy.cos, "exp": sympy.exp,
             "sqrt": sympy.sqrt, "log": sympy.log, "tan": sympy.tan}
    fn = table.get(str(fname))
    if fn is None:
        raise ValueError("funm: unsupported function")
    P, D = e.diagonalize()
    Df = sympy.diag(*[fn(D[i, i]) for i in range(D.shape[0])])
    return P * Df * P.inv()


def piecewise_build(conds, vals, has_default, default):
    """Build a Piecewise from (condition, value) pairs and an optional default."""
    args = []
    for c, v in zip(conds, vals):
        args.append((sympy.sympify(v), sympy.sympify(c)))
    if has_default:
        args.append((sympy.sympify(default), True))
    return sympy.Piecewise(*args)


def has_sub(expr, sub):
    """True if expr contains the sub-expression sub."""
    return bool(sympy.sympify(expr).has(sympy.sympify(sub)))


def is_relational(expr):
    """True if expr is a relational (equation or inequality)."""
    return bool(isinstance(sympy.sympify(expr), sympy.core.relational.Relational))


def _assumption_kwargs(cond):
    c = sympy.sympify(cond)
    kwargs = {}
    if isinstance(c, sympy.StrictGreaterThan):
        kwargs["positive"] = True
    elif isinstance(c, sympy.StrictLessThan):
        kwargs["negative"] = True
    elif isinstance(c, sympy.GreaterThan):
        kwargs["nonnegative"] = True
    elif isinstance(c, sympy.LessThan):
        kwargs["nonpositive"] = True
    elif isinstance(c, sympy.Unequality):
        kwargs["nonzero"] = True
    return c, kwargs


def _first_symbol(cond):
    syms = sorted(sympy.sympify(cond).free_symbols, key=lambda z: z.name)
    if not syms:
        raise ValueError("assume: no symbol in the condition")
    return syms[0]


def assume_symbol(cond):
    """Return (name, new symbol) recreating the symbol with the assumption."""
    c, kwargs = _assumption_kwargs(cond)
    x = _first_symbol(c)
    return (x.name, sympy.Symbol(x.name, **kwargs))


def assume_also_symbol(cond):
    """Like assume_symbol but keep the symbol's existing assumptions."""
    c, kwargs = _assumption_kwargs(cond)
    x = _first_symbol(c)
    keep = ("positive", "negative", "nonnegative", "nonpositive", "nonzero",
            "real", "integer", "rational")
    existing = {k: v for k, v in x.assumptions0.items() if k in keep and v}
    existing.update(kwargs)
    return (x.name, sympy.Symbol(x.name, **existing))


def assumptions_of(x):
    """Tuple of relational conditions describing the assumptions on x."""
    e = sympy.sympify(x)
    syms = {e} if isinstance(e, sympy.Symbol) else e.free_symbols
    out = []
    zero = sympy.Integer(0)
    isin = sympy.Function("in")
    for s in sorted(syms, key=lambda z: z.name):
        a = s.assumptions0
        emitted_sign = True
        if a.get("positive"):
            out.append(sympy.Gt(s, zero, evaluate=False))
        elif a.get("negative"):
            out.append(sympy.Lt(s, zero, evaluate=False))
        elif a.get("nonnegative"):
            out.append(sympy.Ge(s, zero, evaluate=False))
        elif a.get("nonpositive"):
            out.append(sympy.Le(s, zero, evaluate=False))
        elif a.get("nonzero"):
            out.append(sympy.Ne(s, zero, evaluate=False))
        else:
            emitted_sign = False
        if a.get("integer"):
            out.append(isin(s, sympy.Symbol("integer")))
        elif a.get("rational"):
            out.append(isin(s, sympy.Symbol("rational")))
        elif a.get("real") and not emitted_sign:
            out.append(isin(s, sympy.Symbol("real")))
    return tuple(out)


def elements_of(expr):
    """Column-major tuple of element handles of a matrix; (expr,) for a scalar."""
    e = sympy.sympify(expr)
    sh = getattr(e, "shape", None)
    if sh is not None and len(sh) == 2:
        rows, cols = int(sh[0]), int(sh[1])
        return tuple(e[i, j] for j in range(cols) for i in range(rows))
    return (e,)


def free_symbols_of_list(items):
    """Sorted tuple of the free symbols across a list of expressions."""
    acc = set()
    for it in items:
        acc |= sympy.sympify(it).free_symbols
    return tuple(sorted(acc, key=lambda z: z.name))


def solve_list(eq, gen):
    """Solutions of a single-variable equation as a tuple of handles."""
    sols = sympy.solve(sympy.sympify(eq), sympy.sympify(gen), dict=False)
    if not isinstance(sols, (list, tuple)):
        sols = [sols]
    return tuple(sols)


def solve_dict(eqs, gens):
    """Solve a system; return (names_tuple, handles_tuple).

    Each handle is a scalar solution, or a column Matrix if several solution
    sets exist for that variable.
    """
    genlist = [sympy.sympify(g) for g in gens]
    sols = sympy.solve([sympy.sympify(e) for e in eqs], genlist, dict=True)
    names = [str(g) for g in genlist]
    handles = []
    for g in genlist:
        vals = [d.get(g, g) for d in sols]
        if len(vals) == 1:
            handles.append(vals[0])
        else:
            handles.append(sympy.Matrix([[v] for v in vals]))
    return (tuple(names), tuple(handles))


def make_symfun(name, args):
    """Apply an undefined function name to its formal arguments: name(args...)."""
    f = sympy.Function(str(name))
    return f(*[sympy.sympify(a) for a in args])


def dsolve_solve(ode, ics):
    """Solve an ODE, returning the right-hand side of the solution.

    ics is a (possibly empty) list of initial-condition equations such as
    y(0) == 1 or Dy(0) == 0.
    """
    e = sympy.sympify(ode)
    icd = {}
    for c in ics:
        cc = sympy.sympify(c)
        icd[cc.lhs] = cc.rhs
    if icd:
        sol = sympy.dsolve(e, ics=icd)
    else:
        sol = sympy.dsolve(e)
    if isinstance(sol, sympy.Equality):
        return sol.rhs
    return sol


def poles_of(expr, x):
    """Return the poles (denominator roots) of expr in x as a tuple of handles."""
    e = sympy.sympify(expr)
    xx = sympy.sympify(x)
    _, den = sympy.fraction(sympy.together(e))
    roots = sympy.roots(sympy.Poly(den, xx))
    out = []
    for r, mult in roots.items():
        out.extend([r] * mult)
    return tuple(out)


def isolate_expr(eq, target):
    """Rearrange an equation so that target appears alone on the left."""
    e = sympy.sympify(eq)
    t = sympy.sympify(target)
    if not isinstance(e, sympy.Equality):
        e = sympy.Eq(e, 0)
    sols = sympy.solve(e, t)
    if not sols:
        return e
    return sympy.Eq(t, sols[0])


def ztrans_sum(f, n, z):
    """Best-effort one-sided Z-transform via its defining sum."""
    fn = sympy.sympify(f)
    nn = sympy.sympify(n)
    zz = sympy.sympify(z)
    return sympy.summation(fn * zz ** (-nn), (nn, 0, sympy.oo))


def iztrans_residues(F, z, n):
    """Inverse Z-transform of a rational F(z) via the sum of residues."""
    ff = sympy.sympify(F)
    zz = sympy.sympify(z)
    nn = sympy.sympify(n)
    expr = ff * zz ** (nn - 1)
    _, den = sympy.fraction(sympy.together(ff))
    poles = sympy.roots(sympy.Poly(den, zz))
    total = sympy.Integer(0)
    for p in poles:
        total += sympy.residue(expr, zz, p)
    return sympy.simplify(total)


# --- rewriting -------------------------------------------------------------

def rewrite_as(expr, target):
    """Rewrite expr in terms of a named target function (exp, sin, cos, ...)."""
    e = sympy.sympify(expr)
    table = {
        "exp": sympy.exp,
        "sin": sympy.sin,
        "cos": sympy.cos,
        "tan": sympy.tan,
        "log": sympy.log,
        "sqrt": sympy.sqrt,
        "sincos": (sympy.sin, sympy.cos),
    }
    tgt = table.get(str(target), str(target))
    return e.rewrite(tgt)


# --- code generation -------------------------------------------------------

def nelson_function_code(expr, varnames=None):
    """Return reference-style code for an expression, using octave_code."""
    e = sympy.sympify(expr)
    body = sympy.octave_code(e)
    return body


def combine_as(expr, kind):
    """Combine sub-expressions of a given kind (log, exp, power, sincos)."""
    e = sympy.sympify(expr)
    k = str(kind)
    if k == "log":
        return sympy.logcombine(e, force=True)
    if k in ("exp", "power"):
        return sympy.powsimp(e, force=True)
    if k in ("sincos", "sinhcosh", "trig"):
        return sympy.trigsimp(e)
    return sympy.simplify(e)


def horner_form(expr, x):
    """Nested (Horner) form of a polynomial expression in x."""
    from sympy.polys.polyfuncs import horner
    return horner(sympy.sympify(expr), sympy.sympify(x))


def inverse_laplace(F, s, t):
    """Inverse Laplace transform, with the causal Heaviside step dropped.

    The reference toolbox assumes a causal (t >= 0) signal and does not print
    the Heaviside factor that SymPy attaches, so it is replaced by 1.
    """
    e = sympy.inverse_laplace_transform(
        sympy.sympify(F), sympy.sympify(s), sympy.sympify(t), noconds=True)
    e = e.replace(lambda a: isinstance(a, sympy.Heaviside),
                  lambda a: sympy.Integer(1))
    return e


# --- element-wise operations, indexing and reductions -----------------------

def _is_array(e):
    return isinstance(e, (sympy.MatrixBase, sympy.NDimArray))


def is_array(expr):
    return _is_array(expr)


def _cells(e):
    """(rows, cols, column-major list) of an array or a scalar."""
    if not _is_array(e):
        return 1, 1, [e]
    rows, cols = int(e.shape[0]), int(e.shape[1])
    return rows, cols, [e[i, j] for j in range(cols) for i in range(rows)]


def _build(rows, cols, values):
    """Matrix from column-major values; an Array when it holds relations."""
    if rows * cols == 0:
        return sympy.Matrix(rows, cols, [])
    if rows == 1 and cols == 1:
        return values[0]
    table = [[values[j * rows + i] for j in range(cols)] for i in range(rows)]
    if all(isinstance(v, sympy.Expr) for v in values):
        return sympy.Matrix(table)
    return sympy.Array(table)


def _round_half_away(v):
    if not v.is_number:
        return sympy.Function("round")(v)
    return sympy.sign(v) * sympy.floor(sympy.Abs(v) + sympy.Rational(1, 2))


def _fix(v):
    if not v.is_number:
        return sympy.Function("fix")(v)
    return sympy.sign(v) * sympy.floor(sympy.Abs(v))


_BINARY = {
    "add": lambda a, b: a + b,
    "sub": lambda a, b: a - b,
    "mul": lambda a, b: a * b,
    "div": lambda a, b: a / b,
    "pow": lambda a, b: a ** b,
    "eq": sympy.Eq,
    "ne": sympy.Ne,
    "lt": sympy.Lt,
    "le": sympy.Le,
    "gt": sympy.Gt,
    "ge": sympy.Ge,
    "max": sympy.Max,
    "min": sympy.Min,
}


def elementwise(op, a, b):
    """Apply a binary operator element by element, expanding size-1 dimensions."""
    a, b = sympy.sympify(a), sympy.sympify(b)
    f = _BINARY[str(op)]
    if not (_is_array(a) or _is_array(b)):
        return f(a, b)
    ra, ca, va = _cells(a)
    rb, cb, vb = _cells(b)
    if (ra != rb and 1 not in (ra, rb)) or (ca != cb and 1 not in (ca, cb)):
        raise ValueError("Matrix dimensions must agree.")
    rows = rb if ra == 1 else ra
    cols = cb if ca == 1 else ca
    values = [f(va[(j if ca > 1 else 0) * ra + (i if ra > 1 else 0)],
                vb[(j if cb > 1 else 0) * rb + (i if rb > 1 else 0)])
              for j in range(cols) for i in range(rows)]
    return _build(rows, cols, values)


def unary(op, a):
    f = {"round": _round_half_away, "fix": _fix,
         "lhs": lambda v: v.lhs, "rhs": lambda v: v.rhs}[str(op)]
    rows, cols, values = _cells(sympy.sympify(a))
    return _build(rows, cols, [f(v) for v in values])


def pick(expr, indices, rows, cols):
    """Elements of expr at the 1-based column-major indices, as rows x cols."""
    values = _cells(sympy.sympify(expr))[2]
    return _build(int(rows), int(cols), [values[int(k) - 1] for k in indices])


def assign(expr, keys, rhs, rows, cols):
    """Rebuild a matrix: key > 0 keeps an old element, key < 0 takes one of
    rhs, key == 0 is a new zero element."""
    old = _cells(sympy.sympify(expr))[2]
    new = _cells(sympy.sympify(rhs))[2]
    values = []
    for key in keys:
        k = int(key)
        if k > 0:
            values.append(old[k - 1])
        elif k < 0:
            values.append(new[-k - 1])
        else:
            values.append(sympy.Integer(0))
    return _build(int(rows), int(cols), values)


def hcat_any(items):
    """[a, b, ...] for scalars, matrices and arrays of relations."""
    parts = [sympy.sympify(x) for x in items]
    if any(isinstance(x, sympy.MatrixExpr) for x in parts):
        return hcat(parts)
    blocks = [p for p in map(_cells, parts) if p[0] * p[1] > 0]
    if not blocks:
        return empty_matrix()
    rows = blocks[0][0]
    if any(b[0] != rows for b in blocks):
        raise ValueError("Matrix dimensions must agree.")
    values = [v for b in blocks for v in b[2]]
    return _build(rows, sum(b[1] for b in blocks), values)


def vcat_any(items):
    parts = [sympy.sympify(x) for x in items]
    if any(isinstance(x, sympy.MatrixExpr) for x in parts):
        return vcat(parts)
    blocks = [p for p in map(_cells, parts) if p[0] * p[1] > 0]
    if not blocks:
        return empty_matrix()
    cols = blocks[0][1]
    if any(b[1] != cols for b in blocks):
        raise ValueError("Matrix dimensions must agree.")
    values = [b[2][j * b[0] + i] for j in range(cols)
              for b in blocks for i in range(b[0])]
    return _build(sum(b[0] for b in blocks), cols, values)


def left_divide(a, b):
    """a \\ b."""
    a, b = sympy.sympify(a), sympy.sympify(b)
    if not _is_array(a):
        return elementwise("div", b, a)
    b = _as_matrix(b)
    if a.rows != b.rows:
        raise ValueError("Matrix dimensions must agree.")
    if a.rows == a.cols and sympy.simplify(a.det()) != 0:
        x = a.LUsolve(b)
    else:
        x, free = a.gauss_jordan_solve(b)
        x = x.subs({p: 0 for p in free})
    x = x.applyfunc(sympy.simplify)
    return x[0, 0] if x.shape == (1, 1) else x


def right_divide(a, b):
    """a / b."""
    a, b = sympy.sympify(a), sympy.sympify(b)
    if not _is_array(b):
        return elementwise("div", a, b)
    x = left_divide(b.T, _as_matrix(a).T)
    return _as_matrix(x).T if _is_array(x) else x


def _truth(v):
    if v is sympy.true or v is sympy.false:
        return bool(v)
    if v.is_number:
        return v != 0
    raise ValueError("Unable to convert a symbolic value to logical.")


def reduce_dim(op, expr, dim):
    """max, min, any and all along dim (0: first non-singleton dimension)."""
    op = str(op)
    rows, cols, values = _cells(sympy.sympify(expr))
    dim = int(dim) or (2 if rows == 1 else 1)
    if op in ("max", "min"):
        if not values:
            return empty_matrix()
        f = lambda group: _BINARY[op](*group)
    else:
        agg = any if op == "any" else all
        f = lambda group: sympy.Integer(int(agg(_truth(v) for v in group)))
    if dim == 1:
        return _build(1, cols, [f(values[j * rows:(j + 1) * rows]) for j in range(cols)])
    if dim == 2:
        return _build(rows, 1, [f(values[i::rows]) for i in range(rows)])
    return sympy.sympify(expr)


def nonzero_mask(expr):
    """(rows, cols, column-major 0/1 buffer) of the nonzero elements."""
    rows, cols, values = _cells(sympy.sympify(expr))
    return (float(rows), float(cols),
            _array.array("d", [0.0 if v == 0 or v is sympy.false else 1.0 for v in values]))


def flags(expr, kind):
    """(rows, cols, column-major 0/1 buffer) of isnan / isinf / isreal."""
    rows, cols, values = _cells(sympy.sympify(expr))
    test = {
        "nan": lambda v: v is sympy.nan,
        "inf": lambda v: v in (sympy.oo, -sympy.oo, sympy.zoo),
        "real": lambda v: bool(v.is_extended_real),
    }[str(kind)]
    return (float(rows), float(cols),
            _array.array("d", [1.0 if test(v) else 0.0 for v in values]))


def same(a, b, nan_equal):
    a, b = sympy.sympify(a), sympy.sympify(b)
    ra, ca, va = _cells(a)
    rb, cb, vb = _cells(b)
    if (ra, ca) != (rb, cb):
        return False
    if not nan_equal and any(v is sympy.nan for v in va + vb):
        return False
    return all(x == y for x, y in zip(va, vb))


def always(expr):
    """(rows, cols, column-major 0/1 buffer) of is_always on every element."""
    rows, cols, values = _cells(sympy.sympify(expr))
    return (float(rows), float(cols),
            _array.array("d", [1.0 if is_always(v) else 0.0 for v in values]))


def linspace_row(a, b, n):
    a, b, n = sympy.sympify(a), sympy.sympify(b), int(n)
    if n == 1:
        return b
    return _build(1, max(n, 0), [a + (b - a) * sympy.Rational(k, n - 1) for k in range(n)])


def colon_row(a, step, b):
    a, step, b = sympy.sympify(a), sympy.sympify(step), sympy.sympify(b)
    count = 0 if step == 0 else max(int(sympy.floor((b - a) / step)) + 1, 0)
    return _build(1, count, [a + k * step for k in range(count)])


def symbol_matrix(name, rows, cols):
    name, rows, cols = str(name), int(rows), int(cols)
    if rows == 1 or cols == 1:
        names = ["%s%d" % (name, k + 1) for k in range(rows * cols)]
    else:
        names = ["%s%d_%d" % (name, i + 1, j + 1)
                 for j in range(cols) for i in range(rows)]
    return _build(rows, cols, [sympy.Symbol(n) for n in names])


def exact_number(x):
    """Exact form of a double: p/q, p*pi/q or sqrt(p/q) when it matches."""
    x = float(x)
    r = Fraction(x).limit_denominator(10 ** 6)
    if float(r) == x:
        return sympy.Rational(r.numerator, r.denominator)
    q = Fraction(x / math.pi).limit_denominator(10 ** 5)
    if q and math.isclose(float(q) * math.pi, x, rel_tol=4e-16):
        return sympy.Rational(q.numerator, q.denominator) * sympy.pi
    s = Fraction(x * x).limit_denominator(10 ** 5) if abs(x) < 1e150 else 0
    if s and math.isclose(math.sqrt(s), abs(x), rel_tol=4e-16):
        root = sympy.sqrt(sympy.Rational(s.numerator, s.denominator))
        return root if x > 0 else -root
    return sympy.nsimplify(x, rational=True)


def parse_expr(text):
    """sympify() that also reads ==, ~=, <, <=, > and >= as relations."""
    text = str(text)
    depth = 0
    for k, c in enumerate(text):
        if c in "([":
            depth += 1
        elif c in ")]":
            depth -= 1
        elif depth == 0:
            for token, f in (("==", sympy.Eq), ("~=", sympy.Ne), ("!=", sympy.Ne),
                             ("<=", sympy.Le), (">=", sympy.Ge),
                             ("<", sympy.Lt), (">", sympy.Gt)):
                if text.startswith(token, k):
                    return f(sympy.sympify(text[:k]), sympy.sympify(text[k + len(token):]))
    return sympy.sympify(text)


def coeffs_terms(expr, x):
    """(coefficients, terms) of a polynomial in x, highest degree first."""
    x = sympy.sympify(x)
    terms = sympy.Poly(sympy.sympify(expr), x).terms()
    return (tuple(c for _, c in terms), tuple(x ** m[0] for m, _ in terms))


# --- save and load ----------------------------------------------------------

# Only these constructors may receive text: others would evaluate it.
_TEXT_CONSTRUCTORS = ("Symbol", "Dummy", "Function", "Float", "MatrixSymbol", "Str")


def to_text(expr):
    return sympy.srepr(sympy.sympify(expr))


def from_text(text):
    """Rebuild an expression from to_text() without eval(): a saved file must
    not be able to run Python code."""
    def build(node, textual=False):
        if isinstance(node, ast.Constant):
            if isinstance(node.value, str) and not textual:
                raise ValueError("Invalid saved symbolic value.")
            return node.value
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
            return -build(node.operand)
        if isinstance(node, (ast.List, ast.Tuple)):
            items = [build(e) for e in node.elts]
            return items if isinstance(node, ast.List) else tuple(items)
        if isinstance(node, ast.Name):
            value = getattr(sympy, node.id, None)
            if isinstance(value, sympy.Basic):
                return value
            if isinstance(value, type) and issubclass(
                    value, (sympy.Basic, sympy.MatrixBase)):
                return value
        if isinstance(node, ast.Call):
            f = build(node.func)
            named = isinstance(node.func, ast.Name) and node.func.id in _TEXT_CONSTRUCTORS
            args = [build(a, named) for a in node.args]
            kwargs = {k.arg: build(k.value) for k in node.keywords if k.arg}
            if isinstance(f, type) or isinstance(f, sympy.core.function.UndefinedFunction):
                return f(*args, **kwargs)
        raise ValueError("Invalid saved symbolic value.")
    return build(ast.parse(str(text), mode="eval").body)

