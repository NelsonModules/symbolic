%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = vpa(x, d)
  % VPA  Variable-precision evaluation of a symbolic value.
  %   vpa(x)     evaluate using the current digits() setting
  %   vpa(x, d)  evaluate using d significant digits
  if nargin < 2
    d = digits();
  end
  hx = toPy(x);
  r = sym.fromPy(hx.evalf(int32(d)));
end
%=============================================================================
