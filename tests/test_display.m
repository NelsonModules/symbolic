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
% Matrices display as a multi-line grid; char stays single-line.
A = sym([1 2; 3 4]);
txt = evalc('disp(A)');
assert_istrue(contains(txt, '[ 1, 2 ]'));
assert_istrue(contains(txt, '[ 3, 4 ]'));
assert_isequal(char(A), '[1, 2; 3, 4]');
%=============================================================================
% FloatingPointOutput shows decimals in the display only.
old = sympref('FloatingPointOutput', true);
d = evalc('disp(sym(1) / 2)');
assert_istrue(contains(d, '0.5'));
assert_isequal(char(sym(1) / 2), '1/2');
sympref('FloatingPointOutput', old);
%=============================================================================
% pretty returns a multi-line ASCII form.
syms x
ps = pretty(x^2);
assert_isequal(class(ps), 'char');
%=============================================================================
% assumptions reports domain membership for integer/real.
syms n
assume(n, 'integer');
an = assumptions(n);
assert_istrue(contains(char(an), 'integer'));
%=============================================================================
