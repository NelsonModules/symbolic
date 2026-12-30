%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Turning symbolic expressions into code.
%=============================================================================
syms x y

f = x^2 + sin(y);

% An anonymous function handle that vectorizes over arrays.
h = matlabFunction(f);
value = h(2, 0)

% C, Fortran and LaTeX for the same expression.
c_code = ccode(f)
fortran_code = fortran(f)
latex_code = latex(f)
%=============================================================================
