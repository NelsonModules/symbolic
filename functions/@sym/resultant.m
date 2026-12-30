%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = resultant(p, q, x)
  b = sym_backend();
  if nargin < 3; x = firstSymbol(toPy(p)); else; x = toPy(x); end
  r = sym.fromPy(b.helper.resultant_of(toPy(p), toPy(q), x));
end
%=============================================================================
