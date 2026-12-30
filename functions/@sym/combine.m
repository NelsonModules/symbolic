%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = combine(f, kind)
  % COMBINE  Combine sub-expressions (kind: 'log', 'exp', 'power', 'sincos').
  if nargin < 2
    kind = '';
  end
  r = sym.fromPy(sym_backend().helper.combine_as(toPy(f), char(kind)));
end
%=============================================================================
