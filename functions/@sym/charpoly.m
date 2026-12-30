%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = charpoly(A, x)
  b = sym_backend();
  if nargin < 2; xh = b.sympy.Symbol(x); else; xh = toPy(x); end
  r = sym.fromPy(b.helper.charpoly_of(toPy(A), xh));
end
%=============================================================================
