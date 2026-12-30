%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = scalarToPy(x)
  % SCALARTOPY  Convert a real or complex numeric scalar to an exact SymPy number.
  %   Integers become Integer; other reals are rationalized (reference 'r'
  %   behavior) so that sym(0.5) is 1/2 and sym(0.1) is 1/10.
  if islogical(x)
    x = double(x);
  end
  sp = sym_backend().sympy;
  if ~isreal(x)
    h = scalarToPy(real(x)) + scalarToPy(imag(x)) * sp.I;
    return;
  end
  if isinteger(x)
    % No conversion: int64 would saturate large unsigned values.
    h = sp.Integer(x);
    return;
  end
  if ~isfinite(x)
    if isnan(x)
      h = sp.nan;
    elseif x > 0
      h = sp.oo;
    else
      h = -sp.oo;
    end
    return;
  end
  if floor(x) == x
    if abs(x) < 9e18
      h = sp.Integer(int64(x));
    else
      h = sp.Integer(sprintf('%.0f', double(x)));
    end
  elseif isa(x, 'single')
    h = sp.nsimplify(x, pyargs('rational', true));
  else
    h = sym_backend().helper.exact_number(x);
  end
end
%=============================================================================
