%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function v = assumptions(x)
  % ASSUMPTIONS  Conditions currently assumed on a symbolic variable.
  b = sym_backend();
  lst = b.helper.assumptions_of(toPy(x)).cell;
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
