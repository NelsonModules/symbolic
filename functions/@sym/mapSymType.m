%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = mapSymType(f, type, fun)
  b = sym_backend();
  lst = b.helper.find_symtype(toPy(f), char(type)).cell;
  r = f;
  for k = 1:numel(lst)
    m = sym.fromPy(lst{k});
    r = subs(r, m, fun(m));
  end
end
%=============================================================================
