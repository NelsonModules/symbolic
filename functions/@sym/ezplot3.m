%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = ezplot3(varargin)
  % EZPLOT3  Deprecated alias for fplot3 on a symbolic expression.
  if nargout == 0
    fplot3(varargin{:});
  else
    [varargout{1:nargout}] = fplot3(varargin{:});
  end
end
%=============================================================================
