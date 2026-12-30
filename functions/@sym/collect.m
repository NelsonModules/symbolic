%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = collect(f, x)
  % COLLECT  Collect coefficients of powers of a variable.
  b = sym_backend();
  if nargin < 2
    x = firstSymbol(toPy(f));
  else
    x = toPy(x);
  end
  r = sym.fromPy(b.sympy.collect(toPy(f), x));
end
%=============================================================================
