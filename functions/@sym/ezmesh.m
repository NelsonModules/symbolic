%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = ezmesh(varargin)
  % EZMESH  Deprecated alias for fmesh on a symbolic expression.
  if nargout == 0
    fmesh(varargin{:});
  else
    [varargout{1:nargout}] = fmesh(varargin{:});
  end
end
%=============================================================================
