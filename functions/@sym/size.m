%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = size(obj, dim)
  % SIZE  Size of a symbolic scalar or matrix.
  s = sym_backend().helper.shape_of(obj.PyObj).cell;
  sz = [double(s{1}), double(s{2})];
  if nargin > 1
    if dim > 2
      varargout{1} = 1;
    else
      varargout{1} = sz(dim);
    end
    return;
  end
  if nargout <= 1
    varargout{1} = sz;
  else
    for k = 1:nargout
      if k <= numel(sz)
        varargout{k} = sz(k);
      else
        varargout{k} = 1;
      end
    end
  end
end
%=============================================================================
