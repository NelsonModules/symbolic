%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function c = children(f)
  % CHILDREN  Immediate operands of an expression, as a cell array of sym.
  b = sym_backend();
  lst = b.helper.children_of(toPy(f)).cell;
  c = cell(1, numel(lst));
  for k = 1:numel(lst)
    c{k} = sym.fromPy(lst{k});
  end
end
%=============================================================================
