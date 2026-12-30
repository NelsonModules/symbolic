%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = isequal(a, b, varargin)
  % ISEQUAL  True for same size and same expressions.
  helper = sym_backend().helper;
  others = [{b}, varargin];
  tf = true;
  for k = 1:numel(others)
    tf = tf && logical(helper.same(toPy(a), toPy(others{k}), false));
  end
end
%=============================================================================
