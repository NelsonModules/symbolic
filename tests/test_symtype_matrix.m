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
syms x y
%=============================================================================
% assume(x, 'clear') removes the assumptions.
assume(x > 0);
assert_istrue(numel(assumptions(x)) >= 1);
assume(x, 'clear');
assert_isequal(numel(assumptions(x)), 0);
%=============================================================================
% findSymType collects subexpressions of a given type.
vars = findSymType(x^2 + y, 'variable');
assert_isequal(numel(vars), 2);
trigs = findSymType(sin(x) + cos(y), 'sin');
assert_isequal(numel(trigs), 1);
%=============================================================================
% mapSymType applies a function to every matching subexpression.
r = mapSymType(sin(x) + sin(y), 'sin', @(t) t^2);
num_equiv(r, sin(x)^2 + sin(y)^2, {x, y});
%=============================================================================
% Abstract symbolic matrix variables.
A = symmatrix('A', [2 3]);
assert_isequal(class(A), 'sym');
assert_isequal(size(A), [2 3]);
B = symmatrix('B', 3, 2);
assert_isequal(size(A * B), [2 2]);
% Expand a 2-by-2 abstract matrix to element-wise form.
M = symmatrix('M', 2, 2);
E = symmatrix2sym(M);
assert_isequal(size(E), [2 2]);
assert_isequal(char(E(1, 1)), 'M[0, 0]');
%=============================================================================
