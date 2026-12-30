%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = pade(f, x, m, n)
  b = sym_backend();
  if nargin < 2; x = firstSymbol(toPy(f)); else; x = toPy(x); end
  if nargin < 3; m = 3; end
  if nargin < 4; n = 3; end
  r = sym.fromPy(b.helper.pade_of(toPy(f), x, int32(m), int32(n)));
end
%=============================================================================
