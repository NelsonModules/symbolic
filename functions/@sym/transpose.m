%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = transpose(obj)
  % TRANSPOSE  Non-conjugate transpose (a.') of a symbolic matrix.
  r = sym.fromPy(sym_backend().helper.transpose_expr(obj.PyObj));
end
%=============================================================================
