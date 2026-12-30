%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function v = symvar(f, n)
  % SYMVAR  Symbolic variables in an expression, as a row vector.
  %   symvar(f)     all variables (sorted)
  %   symvar(f, n)  the first n variables
  b = sym_backend();
  lst = b.helper.symvar_list(toPy(f)).cell;
  if nargin >= 2 && n < numel(lst)
    lst = lst(1:n);
  end
  if isempty(lst)
    v = sym.fromPy(b.helper.empty_matrix());
    return;
  end
  parts = cell(1, numel(lst));
  for k = 1:numel(lst)
    parts{k} = sym.fromPy(lst{k});
  end
  v = horzcat(parts{:});
end
%=============================================================================
