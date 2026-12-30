%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = eval(s)
  % EVAL  Evaluate a symbolic expression using caller workspace values.
  %   Substitutes the numeric value of any variable of the caller that shares
  %   a name with a symbolic variable of s, then returns a double when the
  %   result is fully numeric, otherwise a sym.
  b = sym_backend();
  els = b.helper.symvar_list(toPy(s)).cell;
  olds = {};
  news = {};
  for k = 1:numel(els)
    nm = char(b.helper.symbol_name(els{k}));
    if evalin('caller', ['exist(''', nm, ''', ''var'')']) == 1
      value = evalin('caller', nm);
      if isnumeric(value) && isscalar(value)
        olds{end + 1} = els{k}; %#ok<AGROW>
        news{end + 1} = toPy(sym(value)); %#ok<AGROW>
      end
    end
  end
  if isempty(olds)
    h = toPy(s);
  else
    h = b.helper.subs_many(toPy(s), olds, news);
  end
  res = sym.fromPy(h);
  if isempty(b.helper.symvar_list(h).cell)
    r = double(res);
  else
    r = res;
  end
end
%=============================================================================
