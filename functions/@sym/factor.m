%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = factor(f)
  % FACTOR  Factor an expression, or the prime factors of an integer.
  %   factor(expr)  factored symbolic form
  %   factor(n)     row vector of prime factors of the integer n
  b = sym_backend();
  h = toPy(f);
  if logical(b.helper.is_integer_number(h))
    lst = b.helper.prime_factors(h).cell;
    if isempty(lst)
      r = sym(f);
      return;
    end
    parts = cell(1, numel(lst));
    for k = 1:numel(lst)
      parts{k} = sym.fromPy(lst{k});
    end
    r = horzcat(parts{:});
  else
    r = sym.fromPy(b.sympy.factor(h));
  end
end
%=============================================================================
