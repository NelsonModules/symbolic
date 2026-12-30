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
% Single equation: roots compared as a set (order is not contractual).
r = solve(x^2 - 1 == 0, x);
assert_istrue(is_same_set(double(r), [-1; 1]));
%=============================================================================
r2 = solve(x^2 + 2 * x - 3, x);
assert_istrue(is_same_set(double(r2), [1; -3]));
%=============================================================================
% Equation with an expression (implicitly == 0) and default variable.
sym_equiv(solve(2 * x - 8), sym(4));
%=============================================================================
% Linear system as a struct.
S = solve([x + y == 3, x - y == 1], [x, y]);
sym_equiv(S.x, sym(2));
sym_equiv(S.y, sym(1));
%=============================================================================
% System with two outputs.
[sx, sy] = solve([x + y == 5, x - y == 1], x, y);
sym_equiv(sx, sym(3));
sym_equiv(sy, sym(2));
%=============================================================================
