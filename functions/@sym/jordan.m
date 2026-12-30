%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = jordan(A)
  res = sym_backend().helper.jordan_of(toPy(A)).cell;
  if nargout <= 1
    varargout{1} = sym.fromPy(res{2});
  else
    varargout{1} = sym.fromPy(res{1});
    varargout{2} = sym.fromPy(res{2});
  end
end
%=============================================================================
