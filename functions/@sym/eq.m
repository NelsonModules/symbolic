%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = eq(a, b)
  % EQ  Build a symbolic equation a == b (not a logical).
  sp = sym_backend().sympy;
  r = sym.fromPy(sp.Eq(toPy(a), toPy(b)));
end
%=============================================================================
