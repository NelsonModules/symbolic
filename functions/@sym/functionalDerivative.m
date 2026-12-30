%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = functionalDerivative(f, y)
  r = sym.fromPy(sym_backend().helper.functional_derivative(toPy(f), toPy(y)));
end
%=============================================================================
