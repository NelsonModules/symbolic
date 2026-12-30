%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Assumptions on symbolic variables.
%=============================================================================
syms x

% Without assumptions, sqrt(x^2) stays as abs(x).
general = simplify(sqrt(x^2))

% Declaring x positive lets it simplify to x.
assume(x > 0)
positive_case = simplify(sqrt(x^2))
current = assumptions(x)

% Declaring n a positive integer.
syms n
assume(n, 'integer')
assumeAlso(n > 0)
n_assumptions = assumptions(n)
%=============================================================================
