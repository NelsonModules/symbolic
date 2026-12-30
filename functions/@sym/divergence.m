%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = divergence(F, vars)
  b = sym_backend();
  if nargin < 2; v = symvar(F); else; v = vars; end
  r = sym.fromPy(b.helper.divergence_of(toPy(F), toPy(v)));
end
%=============================================================================
