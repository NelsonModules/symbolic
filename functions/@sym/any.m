%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = any(A, dim)
  % ANY  True when any element along dim is nonzero.
  if nargin < 2
    dim = 0;
  end
  r = sym.fromPy(sym_backend().helper.reduce_dim('any', toPy(A), int32(dim)));
  tf = logical(double(r));
end
%=============================================================================
