%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = taylor(f, varargin)
  % TAYLOR  Taylor series expansion.
  %   taylor(f)                       series about 0, order 6
  %   taylor(f, x)                    series in x about 0
  %   taylor(f, x, a)                 series in x about a
  %   taylor(f, x, 'Order', n)        n terms (truncate at degree n)
  %   taylor(f, x, 'ExpansionPoint', a, 'Order', n)
  b = sym_backend();
  hf = toPy(f);
  x = [];
  a = [];
  order = 6;
  args = varargin;
  positional = {};
  k = 1;
  while k <= numel(args)
    key = args{k};
    if (ischar(key) || isstring(key)) ...
        && any(strcmpi(char(key), {'ExpansionPoint', 'Order'}))
      value = args{k + 1};
      if strcmpi(char(key), 'ExpansionPoint')
        a = toPy(value);
      else
        order = double(value);
      end
      k = k + 2;
    else
      positional{end + 1} = key; %#ok<AGROW>
      k = k + 1;
    end
  end
  if numel(positional) >= 1
    x = toPy(positional{1});
  end
  if numel(positional) >= 2
    a = toPy(positional{2});
  end
  if isempty(x)
    x = firstSymbol(hf);
  end
  if isempty(a)
    a = b.sympy.Integer(0);
  end
  r = sym.fromPy(b.helper.taylor_series(hf, x, a, int32(order)));
end
%=============================================================================
