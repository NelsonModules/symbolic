%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Calculus: derivatives, integrals, limits and series.
%=============================================================================
syms x

% Product-rule derivative.
d = diff(sin(x) * exp(x), x)

% Indefinite and definite integrals.
antiderivative = int(1 / (1 + x^2), x)
area = int(exp(-x), 0, Inf)

% A classic limit.
L = limit(sin(x) / x, x, 0)

% Taylor expansion about 0.
approx = taylor(cos(x), x, 'Order', 6)

% An infinite series with a closed form.
basel = symsum(1 / x^2, x, 1, Inf)
%=============================================================================
