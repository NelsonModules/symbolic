%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = subs(f, varargin)
  % SUBS  Symbolic substitution.
  %   subs(f, old, new)  replace old with new (scalars or cell arrays)
  %   subs(f, new)       replace the default variable of f with new
  b = sym_backend();
  hf = toPy(f);
  if numel(varargin) == 0
    r = sym.fromPy(hf);
    return;
  elseif numel(varargin) == 1
    oldc = { firstSymbol(hf) };
    newc = normalizeSubsList(varargin{1});
  else
    oldc = normalizeSubsList(varargin{1});
    newc = normalizeSubsList(varargin{2});
  end
  if numel(oldc) == 1 && numel(newc) > 1 && ~iscell(varargin{end})
    % One variable, several values: one result per value, in the same shape.
    values = cell(1, numel(newc));
    for k = 1:numel(newc)
      values{k} = b.helper.subs_many(hf, oldc, newc(k));
    end
    sz = size(varargin{end});
    r = sym.fromPy(b.helper.pick(b.helper.vcat_any(values), ...
      num2cell(1:numel(values)), int32(sz(1)), int32(sz(2))));
    return;
  end
  if numel(oldc) ~= numel(newc)
    error('symbolic:subs:sizeMismatch', 'OLD and NEW must have the same number of elements.');
  end
  r = sym.fromPy(b.helper.subs_many(hf, oldc, newc));
end
%=============================================================================
