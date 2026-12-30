%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = find(obj)
  % FIND  Indices of the nonzero elements.
  res = sym_backend().helper.nonzero_mask(obj.PyObj).cell;
  mask = reshape(double(res{3}), [double(res{1}), double(res{2})]);
  [varargout{1:max(1, nargout)}] = find(mask);
end
%=============================================================================
