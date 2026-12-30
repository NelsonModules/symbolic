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
% Function syntax.
syms('a', 'b');
assert_isequal(class(a), 'sym');
assert_isequal(class(b), 'sym');
assert_isequal(char(a), 'a');
%=============================================================================
% Command syntax injects variables in this workspace.
syms x y z
assert_isequal(class(x), 'sym');
assert_isequal(class(y), 'sym');
assert_isequal(class(z), 'sym');
%=============================================================================
% Assumptions after the names.
syms p real positive
assert_isequal(class(p), 'sym');
%=============================================================================
% Symbolic function declaration via command syntax (with parentheses).
syms f(u, v)
assert_isequal(class(f), 'sym');
assert_isequal(char(f), 'f(u, v)');
assert_isequal(class(u), 'sym');
%=============================================================================
% eq builds a symbolic equation, not a logical.
e = (x == 4);
assert_isequal(class(e), 'sym');
assert_isequal(char(e), 'x == 4');
%=============================================================================
