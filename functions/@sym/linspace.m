%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = linspace(a, b, n)
  % LINSPACE  n exact, equally spaced values from a to b (default n = 100).
  if nargin < 3
    n = 100;
  end
  r = sym.fromPy(sym_backend().helper.linspace_row(toPy(a), toPy(b), int32(double(n))));
end
%=============================================================================
