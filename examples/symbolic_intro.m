%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Getting started with symbolic math.
%
% This tour introduces symbolic variables, expression manipulation,
% substitution, calculus and equation solving.
%=============================================================================

% Create symbolic variables in the workspace.
syms x y

% Build an expression and rewrite it in different forms.
f = (x + 1)^2
expanded = expand(f)
factored = factor(expanded)

% Evaluate an expression by substitution.
value_at_3 = subs(f, x, 3)
numeric_value = double(value_at_3)

% Exact arithmetic with symbolic numbers.
one_third = sym(1) / 3
approx = vpa(one_third, 10)

% Differentiate and integrate.
df = diff(f, x)
F = int(f, x)

% Solve a quadratic equation (roots as a column vector).
roots = solve(x^2 - x - 6 == 0, x)

% Work with more than one variable.
g = x^2 + y^2;
grad = gradient(g, [x y])
%=============================================================================
