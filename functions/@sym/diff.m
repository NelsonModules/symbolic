%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = diff(f, varargin)
  % DIFF  Differentiate a symbolic expression.
  %   diff(f)         derivative with respect to the default variable
  %   diff(f, x)      derivative with respect to x
  %   diff(f, n)      n-th derivative with respect to the default variable
  %   diff(f, x, n)   n-th derivative with respect to x
  %   diff(f, x, y)   mixed derivative with respect to x then y
  b = sym_backend();
  sp = b.sympy;
  hf = toPy(f);
  vars = {};
  n = [];
  for k = 1:numel(varargin)
    a = varargin{k};
    if ~isa(a, 'sym') && isnumeric(a) && isscalar(a) && isreal(a) ...
        && a == floor(a) && a >= 0
      n = double(a);
    else
      vars{end + 1} = toPy(a); %#ok<AGROW>
    end
  end
  if isempty(vars) && isempty(n)
    r = sym.fromPy(sp.diff(hf));
  elseif isempty(vars)
    x = firstSymbol(hf);
    r = diffOnce(b, hf, x, n);
  elseif isempty(n)
    if numel(vars) == 1
      r = diffOnce(b, hf, vars{1}, 1);
    else
      r = sym.fromPy(sp.diff(hf, vars{:}));
    end
  else
    r = diffOnce(b, hf, vars{1}, n);
  end
end
%=============================================================================
function r = diffOnce(b, hf, x, n)
  % Single-variable n-th derivative, optionally accelerated by SymEngine.
  if useAccelerator()
    try
      r = sym.fromPy(b.helper.se_diff(hf, x, int32(n)));
      return;
    catch
    end
  end
  r = sym.fromPy(b.sympy.diff(hf, x, int32(n)));
end
%=============================================================================
