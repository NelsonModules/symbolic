%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = lhs(e)
  % LHS  Left side of an equation or inequality, element by element.
  r = sym.fromPy(sym_backend().helper.unary('lhs', toPy(e)));
end
%=============================================================================
