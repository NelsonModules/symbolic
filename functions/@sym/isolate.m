%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = isolate(eq, expr)
  % ISOLATE  Rearrange an equation to put expr alone on the left-hand side.
  r = sym.fromPy(sym_backend().helper.isolate_expr(toPy(eq), toPy(expr)));
end
%=============================================================================
