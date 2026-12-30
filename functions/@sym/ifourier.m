%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = ifourier(F, w, x)
  % IFOURIER  Inverse Fourier transform of F.
  %   ifourier(F), ifourier(F, w, x)
  b = sym_backend();
  sp = b.sympy;
  hF = toPy(F);
  if nargin < 2
    w = firstSymbol(hF);
  else
    w = toPy(w);
  end
  if nargin < 3
    x = sp.Symbol('x');
  else
    x = toPy(x);
  end
  r = sym.fromPy(sp.inverse_fourier_transform(hF, w, x));
end
%=============================================================================
