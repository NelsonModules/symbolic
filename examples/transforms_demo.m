%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Integral transforms.
%=============================================================================
syms t s w

% Laplace transform and its inverse.
F = laplace(exp(-2 * t), t, s)
f = ilaplace(1 / (s^2 + 1), s, t)

% Convert a symbolic result to a numeric function handle.
h = matlabFunction(f);
value_at_pi = h(pi)

% Generate C and LaTeX from a symbolic expression.
c_code = ccode(t^2 + 3 * t + 1)
latex_form = latex((t + 1)^2)
%=============================================================================
