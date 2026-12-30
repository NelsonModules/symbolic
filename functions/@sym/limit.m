%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = limit(f, varargin)
  % LIMIT  Symbolic limit.
  %   limit(f, x, a)          limit as x -> a
  %   limit(f, a)             limit of the default variable -> a
  %   limit(f, x, a, 'left')  one-sided limit ('left' or 'right')
  %   limit(f)                limit of the default variable -> 0
  b = sym_backend();
  sp = b.sympy;
  hf = toPy(f);
  direction = '+';
  side = '';
  if numel(varargin) >= 1 && (ischar(varargin{end}) || isstring(varargin{end}))
    side = char(varargin{end});
    varargin(end) = [];
  end
  switch numel(varargin)
    case 0
      x = firstSymbol(hf);
      a = sp.Integer(0);
    case 1
      x = firstSymbol(hf);
      a = toPy(varargin{1});
    otherwise
      x = toPy(varargin{1});
      a = toPy(varargin{2});
  end
  if strcmpi(side, 'left')
    direction = '-';
  end
  r = sym.fromPy(sp.limit(hf, x, a, direction));
end
%=============================================================================
