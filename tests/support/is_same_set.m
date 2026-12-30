%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = is_same_set(v1, v2, tol)
  % IS_SAME_SET  True if two numeric vectors hold the same values (any order).
  if nargin < 3
    tol = 1e-9;
  end
  v1 = sort(v1(:));
  v2 = sort(v2(:));
  tf = numel(v1) == numel(v2) && all(abs(v1 - v2) < tol);
end
%=============================================================================
