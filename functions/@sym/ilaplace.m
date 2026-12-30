%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = ilaplace(F, s, t)
  % ILAPLACE  Inverse Laplace transform f(t) of F(s).
  %   ilaplace(F), ilaplace(F, s, t)
  b = sym_backend();
  sp = b.sympy;
  hF = toPy(F);
  if nargin < 2
    s = firstSymbol(hF);
  else
    s = toPy(s);
  end
  if nargin < 3
    t = sp.Symbol('t');
  else
    t = toPy(t);
  end
  r = sym.fromPy(b.helper.inverse_laplace(hF, s, t));
end
%=============================================================================
