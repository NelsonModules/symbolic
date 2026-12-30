%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = expand(f)
  % EXPAND  Expand a symbolic expression.
  b = sym_backend();
  h = toPy(f);
  if useAccelerator()
    try
      r = sym.fromPy(b.helper.se_expand(h));
      return;
    catch
    end
  end
  r = sym.fromPy(b.sympy.expand(h));
end
%=============================================================================
