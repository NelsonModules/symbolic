%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = minus(a, b)
  % MINUS  Element-wise operator, with implicit expansion.
  r = sym.fromPy(sym_backend().helper.elementwise('sub', toPy(a), toPy(b)));
end
%=============================================================================
