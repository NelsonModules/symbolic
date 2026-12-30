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
% Colon indexing.
A = sym([1 2 3; 4 5 6]);
assert_isequal(double(A(1, :)), [1 2 3]);
assert_isequal(double(A(:, 2)), [2; 5]);
assert_isequal(double(A(:)), [1; 4; 2; 5; 3; 6]);
assert_isequal(double(A(:, :)), [1 2 3; 4 5 6]);
%=============================================================================
% subs with sym-vector and numeric-vector old/new.
sym_equiv(subs(x + y, [x, y], [1, 2]), sym(3));
sym_equiv(subs(x * y, [x y], sym([3 4])), sym(12));
%=============================================================================
% piecewise.
p = piecewise(x < 0, -1, x > 0, 1, 0);
assert_isequal(double(subs(p, x, -5)), -1);
assert_isequal(double(subs(p, x, 7)), 1);
assert_isequal(double(subs(p, x, 0)), 0);
%=============================================================================
% eval uses caller workspace values.
x = 3;
y = 4; %#ok<NASGU>
syms a b
expr = a^2 + b;
a = 5; %#ok<NASGU>
b = 1; %#ok<NASGU>
assert_isequal(eval(expr), 26);
%=============================================================================
