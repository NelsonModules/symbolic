%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = firstSymbol(hexpr)
  % FIRSTSYMBOL  Handle of the first free symbol of a SymPy expression handle.
  %   Falls back to a symbol named x when the expression has no free symbol.
  b = sym_backend();
  lst = b.helper.symvar_list(hexpr).cell;
  if isempty(lst)
    h = b.sympy.Symbol('x');
  else
    h = lst{1};
  end
end
%=============================================================================
