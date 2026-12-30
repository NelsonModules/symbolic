%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Solving algebraic and differential equations.
%=============================================================================
syms x y a b

% Solve a parametric quadratic for x.
quad_roots = solve(a * x^2 + b * x + 1 == 0, x)

% Solve a linear system; the result is a struct with fields x and y.
S = solve([x + y == 3, x - y == 1], [x, y]);
sol_x = S.x
sol_y = S.y

% Numeric roots to variable precision.
approx_roots = vpasolve(x^2 - 2 == 0, x, 12)

% A first-order ordinary differential equation with an initial condition.
syms u(t)
decay = dsolve(diff(u, t) == -u, u(0) == 1)
%=============================================================================
