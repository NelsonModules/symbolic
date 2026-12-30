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
syms x y
%=============================================================================
% diff
sym_equiv(diff(x^3, x), 3 * x^2);
sym_equiv(diff(sin(x), x), cos(x));
sym_equiv(diff(x^4, x, 2), 12 * x^2);
sym_equiv(diff(exp(2 * x), x), 2 * exp(2 * x));
%=============================================================================
% expand
sym_equiv(expand((x + 1)^2), x^2 + 2 * x + 1);
sym_equiv(expand((x + y)^2), x^2 + 2 * x * y + y^2);
%=============================================================================
% subs
sym_equiv(subs(x^2 + 1, x, 3), sym(10));
sym_equiv(subs(x + y, {x, y}, {1, 2}), sym(3));
sym_equiv(subs(x^2, 5), sym(25));
%=============================================================================
% subs then diff round-trip is numerically consistent
num_equiv(diff(sin(x) * cos(x), x), cos(2 * x), {x});
%=============================================================================
% vpa
assert_isapprox(double(vpa(sqrt(sym(2)))), sqrt(2), 1e-10);
assert_isequal(char(vpa(sym(1) / sym(2), 4)), '0.5000');
%=============================================================================
