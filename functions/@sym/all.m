%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = all(A, dim)
  % ALL  True when all elements along dim are nonzero.
  if nargin < 2
    dim = 0;
  end
  r = sym.fromPy(sym_backend().helper.reduce_dim('all', toPy(A), int32(dim)));
  tf = logical(double(r));
end
%=============================================================================
