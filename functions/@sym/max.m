%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = max(a, b, dim)
  % MAX  max(A), max(A, B) or max(A, [], dim).
  helper = sym_backend().helper;
  if nargin < 2 || (isnumeric(b) && isempty(b))
    if nargin < 3
      dim = 0;
    end
    r = sym.fromPy(helper.reduce_dim('max', toPy(a), int32(dim)));
  else
    r = sym.fromPy(helper.elementwise('max', toPy(a), toPy(b)));
  end
end
%=============================================================================
