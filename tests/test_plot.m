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
% <--ADV-CLI MODE-->
%=============================================================================
addpath([fileparts(mfilename('fullpath')), '/../functions']);
%=============================================================================
close all
f = figure('Visible', 'off');
%=============================================================================
% fplot of a single-variable expression returns a function line.
syms x
h1 = fplot(sin(x));
assert_isequal(class(h1), 'nelson.graphics.function.FunctionLine');
h2 = fplot(x^2, [-2 2]);
assert_isequal(class(h2), 'nelson.graphics.function.FunctionLine');
%=============================================================================
% ezplot is an alias for fplot.
h3 = ezplot(cos(x));
assert_isequal(class(h3), 'nelson.graphics.function.FunctionLine');
%=============================================================================
% fsurf / fmesh / fcontour of a two-variable expression.
syms y
hs = fsurf(x^2 + y^2);
assert_isequal(class(hs), 'nelson.graphics.function.FunctionSurface');
hm = fmesh(x^2 - y^2);
assert_isequal(class(hm), 'nelson.graphics.function.FunctionSurface');
fcontour(x^2 + y^2);
%=============================================================================
% fplot3 of a parametric curve.
syms t
hp = fplot3(cos(t), sin(t), t);
assert_istrue(isgraphics(hp));
%=============================================================================
% Implicit curve and surface (expression or equation form).
hi = fimplicit(x^2 + y^2 - 1);
assert_isequal(class(hi), 'nelson.graphics.function.ImplicitFunctionLine');
hie = fimplicit(x^2 + y^2 == 2);
assert_isequal(class(hie), 'nelson.graphics.function.ImplicitFunctionLine');
syms z
h3 = fimplicit3(x^2 + y^2 + z^2 - 1);
assert_isequal(class(h3), 'nelson.graphics.function.ImplicitFunctionSurface');
%=============================================================================
close all
%=============================================================================
