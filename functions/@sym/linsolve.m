%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function x = linsolve(A, b)
  x = sym.fromPy(sym_backend().helper.linsolve_of(toPy(A), toPy(b)));
end
%=============================================================================
