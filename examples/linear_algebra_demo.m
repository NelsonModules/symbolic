%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Symbolic linear algebra.
%=============================================================================
syms a b c d lambda

% A symbolic 2-by-2 matrix.
A = [a, b; c, d]

% Determinant, trace and inverse.
detA = det(A)
traceA = trace(A)
invA = inv(A)

% Characteristic polynomial and eigenvalues of a numeric symbolic matrix.
M = sym([2, 1; 0, 3]);
p = charpoly(M, lambda)
lambdas = eig(M)

% Solve a linear system A*z = rhs symbolically.
rhs = [sym(1); 1];
z = inv(A) * rhs
%=============================================================================
