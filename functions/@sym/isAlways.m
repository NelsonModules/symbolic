%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = isAlways(cond)
  % ISALWAYS  Test whether a symbolic condition holds for all values.
  b = sym_backend();
  tf = logical(b.helper.is_always(toPy(cond)));
end
%=============================================================================
