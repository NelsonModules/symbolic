%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% <--PYTHON ENVIRONMENT REQUIRED-->
%=============================================================================
addpath([fileparts(mfilename('fullpath')), '/../functions']);
addpath([fileparts(mfilename('fullpath')), '/support']);
%=============================================================================
syms x y a b c d
%=============================================================================
% Linear algebra on symbolic matrices.
M = [a, b; c, d];
sym_equiv(det(M), a * d - b * c);
sym_equiv(trace(M), a + d);
assert_isequal(double(det(sym([1 2; 3 4]))), -2);
assert_isequal(double(inv(sym([1 2; 3 4])) * sym([1 2; 3 4])), eye(2));
assert_isequal(rank(sym([1 2; 2 4])), 1);
ev = eig(sym([2 0; 0 3]));
assert_istrue(is_same_set(double(ev), [2; 3]));
assert_isequal(double(diag(sym([1 2 3]))), diag([1 2 3]));
%=============================================================================
% Complex parts.
sym_equiv(real(sym(2) + 3i), sym(2));
sym_equiv(imag(sym(2) + 3i), sym(3));
sym_equiv(conj(sym(2) + 3i), sym(2) - 3i);
%=============================================================================
% Sums and products.
sym_equiv(symsum(x, x, 1, 4), sym(10));
sym_equiv(symprod(x, x, 1, 4), sym(24));
%=============================================================================
% Jacobian / gradient / hessian.
J = jacobian([x * y; x + y], [x, y]);
assert_isequal(double(subs(J, {x, y}, {1, 1})), [1 1; 1 1]);
g = gradient(x^2 + y^2, [x, y]);
sym_equiv(g(1), 2 * x);
H = hessian(x^2 + y^2, [x, y]);
assert_isequal(double(H), [2 0; 0 2]);
%=============================================================================
% Number theory.
sym_equiv(mod(sym(7), sym(3)), sym(1));
sym_equiv(gcd(sym(12), sym(18)), sym(6));
sym_equiv(nchoosek(sym(5), sym(2)), sym(10));
%=============================================================================
% Polynomials.
assert_isequal(sym2poly(x^2 + 2 * x + 3, x), [1 2 3]);
sym_equiv(poly2sym([1 2 3], x), x^2 + 2 * x + 3);
sym_equiv(partfrac(1 / (x * (x + 1)), x), 1 / x - 1 / (x + 1));
%=============================================================================
