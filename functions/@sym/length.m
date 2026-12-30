%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function n = length(obj)
  % LENGTH  Largest dimension of a symbolic scalar or matrix.
  sz = size(obj);
  if any(sz == 0)
    n = 0;
  else
    n = max(sz);
  end
end
%=============================================================================
