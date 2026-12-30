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
% Resultant: zero when the polynomials share a root.
sym_equiv(resultant(x^2 - 1, x - 1, x), sym(0));
assert_isequal(class(resultant(x^2 - 1, x - 2, x)), 'sym');
%=============================================================================
% Polynomial reduction: x^2 mod (x - 1) is 1.
[r, q] = polynomialReduce(x^2, x - 1, x);
sym_equiv(r, sym(1));
assert_isequal(class(q), 'sym');
%=============================================================================
% Groebner basis.
g = gbasis([x^2 + y^2 - 1, x - y], [x, y]);
assert_isequal(class(g), 'sym');
assert_istrue(numel(g) >= 1);
%=============================================================================
% Linear solve A x = b.
xsol = linsolve(sym([1 2; 3 4]), sym([1; 1]));
assert_isequal(double(xsol), [-1; 1]);
%=============================================================================
% Eliminate a variable from a system.
e = eliminate([x + y == 3, x - y == 1], y);
assert_isequal(class(e), 'sym');
assert_istrue(is_same_set(double(solve(e(1) == 0, x)), 2));
%=============================================================================
