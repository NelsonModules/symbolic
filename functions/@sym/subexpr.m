%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function [r, sigma] = subexpr(f, varargin)
  % SUBEXPR  Rewrite an expression using its common subexpressions.
  %   [r, sigma] = subexpr(f)  returns r written in terms of the column of
  %   abbreviations sigma (named sigma0, sigma1, ...).
  res = sym_backend().helper.subexpr_of(toPy(f)).cell;
  r = sym.fromPy(res{1});
  sigma = sym.fromPy(res{2});
end
%=============================================================================
