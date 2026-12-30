%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = symprod(f, k, a, b)
  % SYMPROD  Symbolic product of f over k from a to b.
  %   symprod(f, k, a, b)
  sp = sym_backend().sympy;
  r = sym.fromPy(sp.product(toPy(f), {toPy(k), toPy(a), toPy(b)}));
end
%=============================================================================
