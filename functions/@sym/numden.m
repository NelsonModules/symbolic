%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function [n, d] = numden(f)
  % NUMDEN  Numerator and denominator of a symbolic expression.
  res = sym_backend().helper.numden(toPy(f)).cell;
  n = sym.fromPy(res{1});
  d = sym.fromPy(res{2});
end
%=============================================================================
