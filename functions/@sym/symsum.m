%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = symsum(f, k, a, b)
  % SYMSUM  Symbolic summation of f over k from a to b.
  %   symsum(f, k, a, b)
  sp = sym_backend().sympy;
  r = sym.fromPy(sp.summation(toPy(f), {toPy(k), toPy(a), toPy(b)}));
end
%=============================================================================
