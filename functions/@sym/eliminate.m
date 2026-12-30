%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function e = eliminate(eqs, vars)
  b = sym_backend();
  lst = b.helper.eliminate_of(b.helper.elements_of(toPy(eqs)), b.helper.elements_of(toPy(vars))).cell;
  if isempty(lst)
    e = sym.fromPy(b.helper.empty_matrix()); return;
  end
  parts = cell(1, numel(lst));
  for k = 1:numel(lst); parts{k} = sym.fromPy(lst{k}); end
  e = horzcat(parts{:});
end
%=============================================================================
