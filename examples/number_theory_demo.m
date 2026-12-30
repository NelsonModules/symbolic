%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Exact integer and number-theory computations.
%=============================================================================

% Prime factorization of an integer.
factors = factor(sym(360))

% Primality and combinatorics.
is97prime = isprime(sym(97))
choose = nchoosek(sym(10), sym(3))

% Greatest common divisor and least common multiple.
g = gcd(sym(48), sym(36))
l = lcm(sym(4), sym(6))

% An exact harmonic number.
H5 = harmonic(sym(5))
%=============================================================================
