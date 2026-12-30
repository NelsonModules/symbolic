%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = repmat(A, m, n)
  if nargin < 3; n = m; end
  r = sym.fromPy(sym_backend().helper.repmat_of(toPy(A), int32(m), int32(n)));
end
%=============================================================================
