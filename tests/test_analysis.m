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
% integration (indefinite validated by differentiating back)
sym_equiv(diff(int(cos(x), x), x), cos(x));
sym_equiv(int(2 * x, x), x^2);
sym_equiv(int(x, 0, 1), sym(1) / 2);
%=============================================================================
% limits
sym_equiv(limit(sin(x) / x, x, 0), sym(1));
sym_equiv(limit(1 / x, x, Inf), sym(0));
%=============================================================================
% taylor
sym_equiv(taylor(exp(x), x, 'Order', 4), 1 + x + x^2 / 2 + x^3 / 6);
%=============================================================================
% rewrite (validated numerically)
num_equiv(rewrite(sin(x), 'exp'), sin(x), {x});
%=============================================================================
