%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = toPy(x)
  % TOPY  Return the underlying SymPy handle of x, converting natives to sym.
  if isa(x, 'sym')
    h = x.PyObj;
  else
    tmp = sym(x);
    h = tmp.PyObj;
  end
end
%=============================================================================
