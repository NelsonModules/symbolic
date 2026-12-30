%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = fmesh(varargin)
  % FMESH  Plot a symbolic expression by sampling it numerically.
  args = symToHandleArgs(varargin);
  if nargout == 0
    fmesh(args{:});
  else
    [varargout{1:nargout}] = fmesh(args{:});
  end
end
%=============================================================================
