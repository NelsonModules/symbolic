%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Special functions.
%=============================================================================
syms x

% Classic special values.
half_gamma = gamma(sym(1) / 2)
zeta_two = zeta(sym(2))
erf_zero = erf(sym(0))

% Bessel and confluent hypergeometric functions stay symbolic.
J0 = besselj(sym(0), x)
W = whittakerW(sym(0), sym(1) / 2, x)

% ... and evaluate numerically to any precision.
W_at_2 = vpa(whittakerW(sym(0), sym(1) / 2, sym(2)), 15)
%=============================================================================
