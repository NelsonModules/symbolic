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
% Symbolic function declaration and application (command syntax).
syms y(t)
assert_isequal(class(y), 'sym');
assert_isequal(char(y), 'y(t)');
%=============================================================================
% First-order ODE with an initial condition.
sol = dsolve(diff(y, t) == y, y(0) == 1);
sym_equiv(sol, exp(t));
%=============================================================================
% Growth equation, general solution is available as a sym.
sol2 = dsolve(diff(y, t) == 2 * y);
assert_isequal(class(sol2), 'sym');
%=============================================================================
% Second-order ODE: harmonic oscillator with two conditions.
syms z(t)
sol3 = dsolve(diff(z, t, 2) == -z, z(0) == 0, subs(diff(z, t), t, 0) == 1);
sym_equiv(sol3, sin(t));
%=============================================================================
