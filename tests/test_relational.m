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
%=============================================================================
syms x
%=============================================================================
% Relational operators build symbolic (in)equations, not logicals.
assert_isequal(class(x < 1), 'sym');
assert_isequal(class(x <= 1), 'sym');
assert_isequal(class(x > 1), 'sym');
assert_isequal(class(x >= 1), 'sym');
assert_isequal(class(x ~= 1), 'sym');
assert_isequal(class(x == 1), 'sym');
%=============================================================================
% isAlways / logical on decidable statements.
assert_istrue(isAlways(sym(2) + sym(2) == sym(4)));
assert_isfalse(isAlways(sym(2) == sym(3)));
assert_istrue(logical(sym(1) < sym(2)));
%=============================================================================
% A true identity holds for all x.
assert_istrue(isAlways((x + 1)^2 == x^2 + 2 * x + 1));
%=============================================================================
