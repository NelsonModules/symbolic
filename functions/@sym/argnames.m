%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function v = argnames(f)
  b = sym_backend();
  if isempty(f.Vars)
    v = sym.fromPy(b.helper.empty_matrix()); return;
  end
  parts = cell(1, numel(f.Vars));
  for k = 1:numel(f.Vars); parts{k} = sym.fromPy(f.Vars{k}); end
  v = horzcat(parts{:});
end
%=============================================================================
