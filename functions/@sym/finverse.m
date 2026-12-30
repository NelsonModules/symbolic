%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function g = finverse(f, x)
  b = sym_backend();
  if nargin < 2; xv = firstSymbol(toPy(f)); else; xv = toPy(x); end
  g = sym.fromPy(b.helper.finverse_expr(toPy(f), xv));
end
%=============================================================================
