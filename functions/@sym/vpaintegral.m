%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = vpaintegral(f, x, a, b, d)
  % VPAINTEGRAL  Numeric definite integral to variable precision.
  %   vpaintegral(f, x, a, b)      integrate f over x from a to b
  %   vpaintegral(f, x, a, b, d)   using d significant digits
  bk = sym_backend();
  if nargin < 5
    d = digits();
  else
    d = double(d);
  end
  r = sym.fromPy(bk.helper.vpaintegral_of(toPy(f), toPy(x), ...
    toPy(a), toPy(b), int32(d)));
end
%=============================================================================
