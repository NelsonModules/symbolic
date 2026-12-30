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
  % Index a numeric map of the elements: Nelson then handles colons, logical
  % masks, vectors and out of range errors.
  b = sym_backend();
  sz = size(obj);
  map = reshape(1:prod(sz), sz);
  J = map(idx{:});
  r = sym.fromPy(b.helper.pick(obj.PyObj, num2cell(J(:).'), ...
    int32(size(J, 1)), int32(size(J, 2))));
end
%=============================================================================
