%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = rot90(A, k)
  if nargin < 2; k = 1; end
  r = sym.fromPy(sym_backend().helper.rot90_of(toPy(A), int32(k)));
end
%=============================================================================
