%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function g = gradient(f, vars)
  b = sym_backend();
  if nargin < 2
    v = symvar(f);
  else
    v = vars;
  end
  g = sym.fromPy(b.helper.gradient_of(toPy(f), toPy(v)));
end
%=============================================================================
