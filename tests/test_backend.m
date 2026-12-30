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
syms x
%=============================================================================
% Default backend is SymPy.
assert_isequal(char(sympref('backend')), 'sympy');
sym_equiv(expand((x + 1)^3), x^3 + 3 * x^2 + 3 * x + 1);
sym_equiv(diff(x^4, x, 2), 12 * x^2);
%=============================================================================
% Switching to the SymEngine accelerator yields equivalent results and,
% when SymEngine is unavailable, falls back to SymPy transparently.
old = sympref('backend', 'symengine');
assert_isequal(char(old), 'sympy');
sym_equiv(expand((x + 1)^3), x^3 + 3 * x^2 + 3 * x + 1);
sym_equiv(diff(x^4, x, 2), 12 * x^2);
sym_equiv(diff(sin(x), x), cos(x));
%=============================================================================
% Restore and confirm.
sympref('backend', old);
assert_isequal(char(sympref('backend')), 'sympy');
%=============================================================================
