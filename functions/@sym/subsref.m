%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = subsref(obj, s)
  % SUBSREF  Indexing and member access for symbolic values.
  switch s(1).type
    case '()'
      if ~isempty(obj.Vars)
        r = applySymFun(obj, s(1).subs);
      else
        r = indexSym(obj, s(1).subs);
      end
      if numel(s) > 1
        [varargout{1:nargout}] = subsref(r, s(2:end));
      else
        varargout{1} = r;
      end
    case '.'
      [varargout{1:nargout}] = builtin('subsref', obj, s);
    case '{}'
      error('symbolic:subsref:cellIndex', '{} indexing is not supported for sym.');
  end
end
%=============================================================================
function r = applySymFun(obj, idx)
  % Substitute the formal arguments of a symbolic function with the given
  % values: f(v1, v2, ...) with f declared as f(x1, x2, ...).
  b = sym_backend();
  if numel(idx) ~= numel(obj.Vars)
    error('symbolic:subsref:argCount', 'Wrong number of arguments for this symbolic function.');
  end
  newc = cell(1, numel(idx));
  for k = 1:numel(idx)
    newc{k} = toPy(idx{k});
  end
  r = sym.fromPy(b.helper.subs_many(obj.PyObj, obj.Vars, newc));
end
%=============================================================================
function r = indexSym(obj, idx)
  b = sym_backend();
  h = obj.PyObj;
  if numel(idx) == 1
    k = idx{1};
    if isColon(k)
      r = sym.fromPy(b.helper.get_all_col(h));
      return;
    end
    if ~isscalar(k)
      parts = arrayfun(@(v) sym.fromPy(b.helper.get_linear(h, int32(v))), ...
        k(:).', 'UniformOutput', false);
      r = horzcat(parts{:});
      return;
    end
    r = sym.fromPy(b.helper.get_linear(h, int32(k)));
  elseif numel(idx) == 2
    i = idx{1};
    j = idx{2};
    ci = isColon(i);
    cj = isColon(j);
    if ci && cj
      r = sym.fromPy(h);
    elseif ci
      r = sym.fromPy(b.helper.get_col(h, int32(j)));
    elseif cj
      r = sym.fromPy(b.helper.get_row(h, int32(i)));
    else
      r = sym.fromPy(b.helper.get_item(h, int32(i), int32(j)));
    end
  else
    error('symbolic:subsref:dims', 'Only linear or two-dimensional indexing is supported.');
  end
end
%=============================================================================
function tf = isColon(k)
  tf = ischar(k) && strcmp(k, ':');
end
%=============================================================================
