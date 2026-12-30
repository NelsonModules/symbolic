%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = colon(a, b, c)
  % COLON  a:b or a:step:b with exact values.
  if nargin < 3
    c = b;
    b = 1;
  end
  r = sym.fromPy(sym_backend().helper.colon_row(toPy(a), toPy(b), toPy(c)));
end
%=============================================================================
