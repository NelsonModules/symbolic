%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = end(obj, k, n)
  % END  Last index, as in A(end) or A(end, 1).
  sz = size(obj);
  if n == 1
    r = prod(sz);
  elseif k == 1
    r = sz(1);
  elseif k == 2
    r = sz(2);
  else
    r = 1;
  end
end
%=============================================================================
