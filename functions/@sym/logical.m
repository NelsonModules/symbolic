%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = logical(obj)
  % LOGICAL  Reduce a symbolic relational/boolean to a logical when decidable.
  b = sym_backend();
  tf = b.helper.is_always(obj.PyObj);
end
%=============================================================================
