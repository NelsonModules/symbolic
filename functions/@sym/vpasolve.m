%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = vpasolve(eq, x, d)
  % VPASOLVE  Numeric solutions of an equation, to variable precision.
  %   vpasolve(eq, x)      solve for x using the current digits setting
  %   vpasolve(eq, x, d)   solve using d significant digits
  b = sym_backend();
  he = toPy(eq);
  if nargin < 2
    x = firstSymbol(he);
  else
    x = toPy(x);
  end
  if nargin < 3
    d = digits();
  else
    d = double(d);
  end
  lst = b.helper.vpasolve_list(he, x, int32(d)).cell;
  if isempty(lst)
    r = sym.fromPy(b.helper.empty_matrix());
    return;
  end
  parts = cell(1, numel(lst));
  for k = 1:numel(lst)
    parts{k} = sym.fromPy(lst{k});
  end
  if numel(parts) == 1
    r = parts{1};
  else
    r = vertcat(parts{:});
  end
end
%=============================================================================
