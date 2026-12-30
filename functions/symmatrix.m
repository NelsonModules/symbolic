%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function A = symmatrix(name, varargin)
  % SYMMATRIX  Create an abstract symbolic matrix variable.
  %   symmatrix('A', [m n])   or   symmatrix('A', m, n)
  if numel(varargin) == 1
    sz = varargin{1};
    r = sz(1);
    c = sz(2);
  else
    r = varargin{1};
    c = varargin{2};
  end
  A = sym.matrixSymbol(char(name), r, c);
end
%=============================================================================
