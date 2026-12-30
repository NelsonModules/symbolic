%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = airy(varargin)
  b = sym_backend();
  if nargin == 1
    r = sym.fromPy(b.helper.airy_of(int32(0), toPy(varargin{1})));
  else
    r = sym.fromPy(b.helper.airy_of(int32(varargin{1}), toPy(varargin{2})));
  end
end
%=============================================================================
