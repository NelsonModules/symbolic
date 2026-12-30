%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = compose(f, g, x)
  b = sym_backend();
  if nargin < 3; xv = firstSymbol(toPy(f)); else; xv = toPy(x); end
  h = sym.fromPy(b.helper.subs_many(toPy(f), {xv}, {toPy(g)}));
end
%=============================================================================
