%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function obj = subsasgn(obj, s, value)
  % SUBSASGN  A(i, j) = value, A(i) = [] and f(x) = expression.
  switch s(1).type
    case '()'
      if numel(s) > 1
        error('symbolic:subsasgn:unsupported', '%s', _('This assignment is not supported for sym.'));
      end
      if ~isa(obj, 'sym')
        obj = sym(obj);
      end
      idx = s(1).subs;
      if isFunctionDefinition(idx)
        args = cell(1, numel(idx));
        for k = 1:numel(idx)
          args{k} = toPy(idx{k});
        end
        obj = sym.fromPy(toPy(value));
        obj.Vars = args;
      else
        obj = assignElements(obj, idx, value);
      end
    case '.'
      obj = builtin('subsasgn', obj, s, value);
    case '{}'
      error('symbolic:subsref:cellIndex', '{} indexing is not supported for sym.');
  end
end
%=============================================================================
function tf = isFunctionDefinition(idx)
  tf = ~isempty(idx);
  for k = 1:numel(idx)
    tf = tf && isa(idx{k}, 'sym') && logical(sym_backend().helper.is_symbol(idx{k}.PyObj));
  end
end
%=============================================================================
function obj = assignElements(obj, idx, value)
  % Old elements are numbered 1..n and new ones -1..-m in a numeric map, so that
  % Nelson handles growth, deletion and size mismatches.
  b = sym_backend();
  sz = size(obj);
  map = reshape(1:prod(sz), sz);
  if isnumeric(value) && isempty(value)
    map(idx{:}) = [];
    rhs = obj.PyObj;
  else
    vsz = size(value);
    if prod(vsz) == 1
      map(idx{:}) = -1;
    else
      map(idx{:}) = reshape(-(1:prod(vsz)), vsz);
    end
    rhs = toPy(value);
  end
  obj = sym.fromPy(b.helper.assign(obj.PyObj, num2cell(map(:).'), rhs, ...
    int32(size(map, 1)), int32(size(map, 2))));
end
%=============================================================================
