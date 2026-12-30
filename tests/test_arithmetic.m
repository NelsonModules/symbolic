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
% Arithmetic is validated numerically (equivalence), not by exact display.
addpath([fileparts(mfilename('fullpath')), '/../functions']);
%=============================================================================
a = sym(2);
b = sym(3);
assert_isequal(double(a + b), 5);
assert_isequal(double(a - b), -1);
assert_isequal(double(a * b), 6);
assert_isequal(double(a ^ b), 8);
assert_isequal(double(-a), -2);
assert_isequal(double(b / a), 1.5);
%=============================================================================
% Mixed sym / native operands.
assert_isequal(double(a + 10), 12);
assert_isequal(double(10 - a), 8);
assert_isequal(double(2 * b), 6);
%=============================================================================
% A symbolic expression stays symbolic.
x = sym('x');
f = x ^ 2 + 2 * x + 1;
assert_isequal(class(f), 'sym');
%=============================================================================
