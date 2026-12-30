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
syms x n t
%=============================================================================
% Special functions: identities and structure.
sym_equiv(erf(sym(0)), sym(0));
num_equiv(erf(x) + erfc(x), sym(1), {x});
sym_equiv(zeta(sym(2)), sym('pi')^2 / 6);
assert_isequal(class(besselj(sym(0), x)), 'sym');
assert_isequal(class(bessely(sym(1), x)), 'sym');
assert_isequal(class(besseli(sym(0), x)), 'sym');
assert_isequal(class(besselk(sym(1), x)), 'sym');
%=============================================================================
% Triangular parts, reshape and repmat.
A = sym([1 2 3; 4 5 6; 7 8 9]);
assert_isequal(double(tril(A)), tril(double(A)));
assert_isequal(double(triu(A)), triu(double(A)));
assert_isequal(double(tril(A, -1)), tril(double(A), -1));
assert_isequal(double(reshape(sym([1 2 3 4 5 6]), 2, 3)), reshape(1:6, 2, 3));
assert_isequal(double(repmat(sym([1 2]), 2, 3)), repmat([1 2], 2, 3));
%=============================================================================
% Numeric integral to variable precision.
assert_isapprox(double(vpaintegral(exp(-x^2), x, 0, Inf, 12)), sqrt(pi) / 2, 1e-10);
%=============================================================================
% Common subexpression elimination.
[r, sg] = subexpr((x + 1)^2 + (x + 1)^3);
assert_isequal(class(r), 'sym');
assert_istrue(numel(sg) >= 1);
%=============================================================================
% funm: matrix function via diagonalization.
assert_isequal(double(funm(sym([0 0; 0 0]), 'cos')), eye(2));
%=============================================================================
% odeToVectorField: reduce a second-order ODE to a first-order system.
syms y(t)
V = odeToVectorField(diff(y, t, 2) == -y);
assert_isequal(numel(V), 2);
sym_equiv(V(1), sym('Y2'));
sym_equiv(V(2), -sym('Y1'));
%=============================================================================
