%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function p = poles(f, x)
  % POLES  Poles (denominator roots) of a rational expression, as a column.
  b = sym_backend();
  if nargin < 2
    x = firstSymbol(toPy(f));
  else
    x = toPy(x);
  end
  lst = b.helper.poles_of(toPy(f), x).cell;
  if isempty(lst)
    p = sym.fromPy(b.helper.empty_matrix());
    return;
  end
  parts = cell(1, numel(lst));
  for k = 1:numel(lst)
    parts{k} = sym.fromPy(lst{k});
  end
  if numel(parts) == 1
    p = parts{1};
  else
    p = vertcat(parts{:});
  end
end
%=============================================================================
