%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = ezcontour(varargin)
  % EZCONTOUR  Deprecated alias for fcontour on a symbolic expression.
  if nargout == 0
    fcontour(varargin{:});
  else
    [varargout{1:nargout}] = fcontour(varargin{:});
  end
end
%=============================================================================
