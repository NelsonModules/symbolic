%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = symmatrix2sym(A)
  r = sym.fromPy(sym_backend().helper.matrixsymbol_expand(toPy(A)));
end
%=============================================================================
