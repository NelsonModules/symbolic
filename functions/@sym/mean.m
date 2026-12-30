%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = mean(A, dim)
  % MEAN  Average along dim (default: first non-singleton dimension).
  sz = size(A);
  if nargin < 2
    dim = 1;
    if sz(1) == 1
      dim = 2;
    end
  end
  r = sum(A, dim) ./ size(A, dim);
end
%=============================================================================
