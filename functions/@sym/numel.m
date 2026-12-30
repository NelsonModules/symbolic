%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function n = numel(obj)
  % NUMEL  Number of elements of a symbolic scalar or matrix.
  sz = size(obj);
  n = prod(sz);
end
%=============================================================================
