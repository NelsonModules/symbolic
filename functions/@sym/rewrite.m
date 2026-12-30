%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = rewrite(f, target)
  % REWRITE  Rewrite an expression in terms of a target function.
  %   target is one of 'exp', 'log', 'sin', 'cos', 'tan', 'sqrt', 'sincos'.
  r = sym.fromPy(sym_backend().helper.rewrite_as(toPy(f), char(target)));
end
%=============================================================================
