%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Series, limits and approximations.
%=============================================================================
syms x n

% A classic limit defining the exponential.
e_limit = limit((1 + x / n)^n, n, Inf)

% Taylor expansion of a logarithm.
log_series = taylor(log(1 + x), x, 'Order', 5)

% An infinite series with a closed form (the number e).
e_series = symsum(1 / factorial(n), n, 0, Inf)

% A rational (Pade) approximation of the exponential.
exp_pade = pade(exp(x), x, 2, 2)
%=============================================================================
