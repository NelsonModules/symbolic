%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = piecewise(varargin)
  % PIECEWISE  Conditionally defined symbolic expression.
  %   piecewise(cond1, val1, cond2, val2, ...)
  %   piecewise(cond1, val1, ..., otherwiseVal)
  b = sym_backend();
  n = numel(varargin);
  hasDefault = mod(n, 2) == 1;
  if hasDefault
    default = toPy(varargin{n});
    m = n - 1;
  else
    default = toPy(sym(0));
    m = n;
  end
  conds = cell(1, m / 2);
  vals = cell(1, m / 2);
  idx = 0;
  for k = 1:2:m
    idx = idx + 1;
    conds{idx} = toPy(varargin{k});
    vals{idx} = toPy(varargin{k + 1});
  end
  r = sym.fromPy(b.helper.piecewise_build(conds, vals, hasDefault, default));
end
%=============================================================================
