%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = iztrans(F, z, n)
  % IZTRANS  Inverse Z-transform of a rational F(z) (via residues).
  %   iztrans(F, z, n)
  b = sym_backend();
  hF = toPy(F);
  if nargin < 2
    z = firstSymbol(hF);
  else
    z = toPy(z);
  end
  if nargin < 3
    n = b.sympy.Symbol('n');
  else
    n = toPy(n);
  end
  r = sym.fromPy(b.helper.iztrans_residues(hF, z, n));
end
%=============================================================================
