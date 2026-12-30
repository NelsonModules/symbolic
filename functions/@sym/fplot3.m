%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = fplot3(varargin)
  % FPLOT3  Plot a symbolic expression by sampling it numerically.
  args = symToHandleArgs(varargin);
  if nargout == 0
    fplot3(args{:});
  else
    [varargout{1:nargout}] = fplot3(args{:});
  end
end
%=============================================================================
