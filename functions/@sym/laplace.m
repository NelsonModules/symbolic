%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = laplace(f, t, s)
  % LAPLACE  Laplace transform F(s) of f(t).
  %   laplace(f), laplace(f, t, s)
  b = sym_backend();
  sp = b.sympy;
  hf = toPy(f);
  if nargin < 2
    t = firstSymbol(hf);
  else
    t = toPy(t);
  end
  if nargin < 3
    s = sp.Symbol('s');
  else
    s = toPy(s);
  end
  r = sym.fromPy(sp.laplace_transform(hf, t, s, pyargs('noconds', true)));
end
%=============================================================================
