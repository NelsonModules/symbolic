%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = makeSymbol(name, assumptions)
  % MAKESYMBOL  Build a SymPy Symbol with optional assumption keywords.
  %   assumptions is a cell array of keyword strings ('real', 'positive', ...).
  sp = sym_backend().sympy;
  if nargin < 2 || isempty(assumptions)
    h = sp.Symbol(name);
    return;
  end
  kv = cell(1, 2 * numel(assumptions));
  for k = 1:numel(assumptions)
    kv{2 * k - 1} = char(assumptions{k});
    kv{2 * k} = true;
  end
  h = sp.Symbol(name, pyargs(kv{:}));
end
%=============================================================================
