%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function c = sym2poly(f, x)
  % SYM2POLY  Numeric coefficient vector of a polynomial (descending powers).
  b = sym_backend();
  if nargin < 2
    x = firstSymbol(toPy(f));
  else
    x = toPy(x);
  end
  lst = b.helper.sym2poly_list(toPy(f), x).cell;
  c = zeros(1, numel(lst));
  for k = 1:numel(lst)
    c(k) = double(sym.fromPy(lst{k}));
  end
end
%=============================================================================
