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
sym_equiv(factor(x^2 - 1), (x - 1) * (x + 1));
sym_equiv(simplify(sin(x)^2 + cos(x)^2), sym(1));
sym_equiv(collect(x * (x + 1) + x^2, x), 2 * x^2 + x);
sym_equiv(simplifyFraction((x^2 - 1) / (x - 1)), x + 1);
%=============================================================================
[n, d] = numden((x + 1) / (x - 1));
sym_equiv(n, x + 1);
sym_equiv(d, x - 1);
%=============================================================================
num_equiv(horner(x^3 + 2 * x^2 + 3 * x + 4), x^3 + 2 * x^2 + 3 * x + 4, {x});
%=============================================================================
% Structure queries.
assert_istrue(has(x^2 + sin(x), sin(x)));
assert_isfalse(has(x^2 + 1, cos(x)));
ch = children(x + 2);
assert_isequal(class(ch), 'cell');
assert_istrue(numel(ch) >= 2);
%=============================================================================
