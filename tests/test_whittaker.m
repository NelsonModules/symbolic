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
syms a b z
%=============================================================================
% Confluent hypergeometric (Kummer) functions.
assert_isapprox(double(kummerM(sym(1), sym(2), sym(2))), (exp(2) - 1) / 2, 1e-10);
assert_isapprox(double(kummerU(sym(1), sym(2), sym(2))), 0.5, 1e-10);
%=============================================================================
% Whittaker functions, closed-form checks.
assert_isapprox(double(whittakerM(sym(0), sym(1) / 2, sym(2))), 2 * sinh(1), 1e-9);
assert_isapprox(double(whittakerW(sym(0), sym(1) / 2, sym(2))), exp(-1), 1e-9);
%=============================================================================
% They stay symbolic with symbolic arguments and vpa evaluates them.
assert_isequal(class(whittakerM(a, b, z)), 'sym');
assert_isequal(class(whittakerW(a, b, z)), 'sym');
assert_isequal(class(kummerU(a, b, z)), 'sym');
assert_isapprox(double(vpa(whittakerW(sym(0), sym(1) / 2, sym(2)), 12)), exp(-1), 1e-10);
%=============================================================================
