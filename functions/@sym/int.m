%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = int(f, varargin)
  % INT  Symbolic integral.
  %   int(f)            indefinite integral w.r.t. the default variable
  %   int(f, x)         indefinite integral w.r.t. x
  %   int(f, a, b)      definite integral over the default variable
  %   int(f, x, a, b)   definite integral of x from a to b
  b = sym_backend();
  sp = b.sympy;
  hf = toPy(f);
  switch numel(varargin)
    case 0
      r = sym.fromPy(sp.integrate(hf, firstSymbol(hf)));
    case 1
      r = sym.fromPy(sp.integrate(hf, toPy(varargin{1})));
    case 2
      x = firstSymbol(hf);
      r = sym.fromPy(sp.integrate(hf, {x, toPy(varargin{1}), toPy(varargin{2})}));
    otherwise
      r = sym.fromPy(sp.integrate(hf, ...
        {toPy(varargin{1}), toPy(varargin{2}), toPy(varargin{3})}));
  end
end
%=============================================================================
