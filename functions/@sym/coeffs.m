%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function [c, t] = coeffs(f, x)
  % COEFFS  Coefficients of a univariate polynomial, ascending powers.
  %   [c, t] = coeffs(...) also returns the terms, highest degree first.
  b = sym_backend();
  if nargin < 2
    x = firstSymbol(toPy(f));
  else
    x = toPy(x);
  end
  if nargout > 1
    res = b.helper.coeffs_terms(toPy(f), x).cell;
    c = sym.fromPy(b.helper.hcat_any(res{1}));
    t = sym.fromPy(b.helper.hcat_any(res{2}));
    return;
  end
  lst = b.helper.coeffs_of(toPy(f), x, false).cell;
  if isempty(lst)
    c = sym.fromPy(b.helper.empty_matrix());
    return;
  end
  parts = cell(1, numel(lst));
  for k = 1:numel(lst)
    parts{k} = sym.fromPy(lst{k});
  end
  c = horzcat(parts{:});
end
%=============================================================================
