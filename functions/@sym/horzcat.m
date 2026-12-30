%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = horzcat(varargin)
  % HORZCAT  Horizontal concatenation [a, b, ...] of symbolic values.
  b = sym_backend();
  items = cell(1, numel(varargin));
  for k = 1:numel(varargin)
    items{k} = toPy(varargin{k});
  end
  r = sym.fromPy(b.helper.hcat_any(items));
end
%=============================================================================
