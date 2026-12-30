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
% Construction and size.
A = sym([1 2; 3 4]);
assert_isequal(class(A), 'sym');
assert_isequal(size(A), [2 3] - [0 1]);
assert_isequal(size(A), [2 2]);
assert_isequal(numel(A), 4);
%=============================================================================
% Indexing (2-D and column-major linear).
sym_equiv(A(1, 1), sym(1));
sym_equiv(A(2, 1), sym(3));
sym_equiv(A(3), sym(2));
%=============================================================================
% double round-trip.
assert_isequal(double(A), [1 2; 3 4]);
assert_isequal(double(A.'), [1 3; 2 4]);
%=============================================================================
% Symbolic matrix arithmetic.
syms x
M = [x, 1; 0, x];
sym_equiv(M(1, 1), x);
assert_isequal(double(subs(M, x, 5)), [5 1; 0 5]);
%=============================================================================
% symvar and coeffs.
syms a b
vars = symvar(a * x + b);
assert_isequal(numel(vars), 3);
c = coeffs(x^2 + 2 * x + 3, x);
assert_isequal(double(c), [3 2 1]);
%=============================================================================
