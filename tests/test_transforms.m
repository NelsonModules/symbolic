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
syms t s
%=============================================================================
% Laplace transform and its inverse.
sym_equiv(laplace(sym(1), t, s), 1 / s);
sym_equiv(laplace(t, t, s), 1 / s^2);
sym_equiv(ilaplace(1 / s, s, t), sym(1));
sym_equiv(ilaplace(1 / (s + 1), s, t), exp(-t));
%=============================================================================
% Fourier transform is available and returns a sym.
syms x w
assert_isequal(class(fourier(exp(-x^2), x, w)), 'sym');
assert_isequal(class(ifourier(fourier(exp(-x^2), x, w), w, x)), 'sym');
%=============================================================================
