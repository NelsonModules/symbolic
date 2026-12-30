%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = fourier(f, x, w)
  % FOURIER  Fourier transform of f.
  %   fourier(f), fourier(f, x, w)
  b = sym_backend();
  sp = b.sympy;
  hf = toPy(f);
  if nargin < 2
    x = firstSymbol(hf);
  else
    x = toPy(x);
  end
  if nargin < 3
    w = sp.Symbol('w');
  else
    w = toPy(w);
  end
  r = sym.fromPy(sp.fourier_transform(hf, x, w));
end
%=============================================================================
