%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = poly2sym(c, x)
  b = sym_backend();
  if nargin < 2
    x = b.sympy.Symbol(x);
  else
    x = toPy(x);
  end
  r = sym.fromPy(b.helper.poly2sym_build(toPy(c), x));
end
%=============================================================================
