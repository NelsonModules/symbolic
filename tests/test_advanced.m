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
% assume: sqrt(x^2) simplifies to x only when x is known positive.
syms x
assume(x > 0);
sym_equiv(simplify(sqrt(x^2)), x);
a = assumptions(x);
assert_isequal(class(a), 'sym');
%=============================================================================
% matlabFunction: anonymous handle with element-wise operators.
syms u v
h = matlabFunction(u^2 + 1);
assert_isequal(h(3), 10);
assert_isequal(h([1 2 3]), [2 5 10]);
g = matlabFunction(u * v);
assert_isequal(g(2, 5), 10);
%=============================================================================
% isolate.
syms y
eqn = y^2 == x;
r = isolate(eqn, y);
assert_isequal(class(r), 'sym');
%=============================================================================
% poles.
p = poles(1 / ((x - 2) * (x + 3)), x);
assert_istrue(is_same_set(double(p), [2; -3]));
%=============================================================================
% z-transform round-trip on a rational transform.
syms n
sym_equiv(iztrans(x / (x - 2), x, n), 2^n);
%=============================================================================
