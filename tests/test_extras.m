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
syms x y
%=============================================================================
% Equation sides.
e = (x^2 + 1 == 2 * x);
sym_equiv(lhs(e), x^2 + 1);
sym_equiv(rhs(e), 2 * x);
%=============================================================================
% Inverse trigonometric / hyperbolic identities.
num_equiv(acot(x), atan(1 / x), {x});
sym_equiv(asec(sym(1)), sym(0));
sym_equiv(acsc(sym(1)), sym('pi') / 2);
assert_isequal(class(acoth(x)), 'sym');
assert_isequal(class(asech(x)), 'sym');
assert_isequal(class(acsch(x)), 'sym');
%=============================================================================
% Special functions.
sym_equiv(beta(sym(2), sym(3)), sym(1) / 12);
sym_equiv(harmonic(sym(3)), sym(11) / 6);
assert_isapprox(double(psi(sym(1))), -0.5772156649015329, 1e-12);
assert_isequal(class(ei(x)), 'sym');
assert_isequal(class(sinint(x)), 'sym');
assert_isequal(class(cosint(x)), 'sym');
assert_isequal(class(polylog(sym(2), x)), 'sym');
assert_isequal(class(hypergeom([sym(1), 1], sym(2), x)), 'sym');
%=============================================================================
% equationsToMatrix.
[A, b] = equationsToMatrix([x + 2 * y == 0, 3 * x - y == 5], [x, y]);
assert_isequal(double(A), [1 2; 3 -1]);
assert_isequal(double(b), [0; 5]);
%=============================================================================
