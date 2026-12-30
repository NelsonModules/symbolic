%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = has(f, sub)
  % HAS  True if the expression contains a given sub-expression.
  tf = logical(sym_backend().helper.has_sub(toPy(f), toPy(sub)));
end
%=============================================================================
