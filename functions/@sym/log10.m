%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = log10(x)
  sp = sym_backend().sympy;
  r = sym.fromPy(sp.log(toPy(x), sp.Integer(10)));
end
%=============================================================================
