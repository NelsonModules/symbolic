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
syms x t
%=============================================================================
% Constants.
assert_isapprox(double(sym('eulergamma')), 0.5772156649015329, 1e-12);
assert_isequal(double(sym('Inf')), Inf);
sym_equiv(sym('i')^2, sym(-1));
sym_equiv(sym('pi'), sym(pi));
%=============================================================================
% Reductions (vector -> scalar, matrix -> per column / row).
assert_isequal(double(sum(sym([1 2 3 4]))), 10);
assert_isequal(double(prod(sym([1 2 3 4]))), 24);
assert_isequal(double(sum(sym([1 2; 3 4]))), [4 6]);
assert_isequal(double(cumsum(sym([1 2 3]))), [1 3 6]);
assert_isequal(double(cumprod(sym([1 2 3 4]))), [1 2 6 24]);
%=============================================================================
% Vector / matrix manipulation.
assert_isequal(double(sort(sym([3 1 2]))), [1 2 3]);
assert_isequal(double(unique(sym([3 1 3 2 1]))), [1 2 3]);
assert_isequal(double(flip(sym([1 2 3]))), [3 2 1]);
assert_isequal(double(fliplr(sym([1 2; 3 4]))), [2 1; 4 3]);
assert_isequal(double(flipud(sym([1 2; 3 4]))), [3 4; 1 2]);
assert_isequal(double(rot90(sym([1 2; 3 4]))), rot90([1 2; 3 4]));
assert_isequal(double(circshift(sym([1 2 3 4]), 1)), [4 1 2 3]);
%=============================================================================
% Rare special functions.
assert_isequal(class(airy(x)), 'sym');
assert_isequal(class(airy(2, x)), 'sym');
assert_isequal(class(ellipticK(x)), 'sym');
assert_isequal(class(ellipticE(x)), 'sym');
assert_isequal(class(dilog(x)), 'sym');
assert_isequal(class(meijerG(sym([]), sym(1), sym(0), sym([]), x)), 'sym');
%=============================================================================
% Functional derivative: Euler-Lagrange of (1/2) y'^2 is -y''.
syms y(t)
fd = functionalDerivative(diff(y, t)^2 / 2, y);
sym_equiv(fd, -diff(y, t, 2));
%=============================================================================
% Pade approximant of exp(x): [1/1] is (2 + x) / (2 - x).
sym_equiv(pade(exp(x), x, 1, 1), (2 + x) / (2 - x));
%=============================================================================
% System of ODEs.
syms u(t) v(t)
S = dsolve([diff(u, t) == v, diff(v, t) == -u], u(0) == 1, v(0) == 0);
sym_equiv(S.u, cos(t));
sym_equiv(S.v, -sin(t));
%=============================================================================
