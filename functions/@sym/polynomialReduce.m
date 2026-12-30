%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function [r, q] = polynomialReduce(p, divisors, vars)
  b = sym_backend();
  if nargin < 3; vars = symvar(p); end
  res = b.helper.polyreduce_of(toPy(p), b.helper.elements_of(toPy(divisors)), b.helper.elements_of(toPy(vars))).cell;
  r = sym.fromPy(res{1});
  q = sym.fromPy(res{2});
end
%=============================================================================
