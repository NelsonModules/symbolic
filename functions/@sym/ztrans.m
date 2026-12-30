%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = ztrans(f, n, z)
  % ZTRANS  One-sided Z-transform (best effort, via the defining sum).
  %   ztrans(f, n, z)
  b = sym_backend();
  hf = toPy(f);
  if nargin < 2
    n = firstSymbol(hf);
  else
    n = toPy(n);
  end
  if nargin < 3
    z = b.sympy.Symbol('z');
  else
    z = toPy(z);
  end
  r = sym.fromPy(b.helper.ztrans_sum(hf, n, z));
end
%=============================================================================
