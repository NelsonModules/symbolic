%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function c = normalizeSubsList(v)
  % NORMALIZESUBSLIST  Turn a subs argument into a row cell of SymPy handles.
  %   Accepts a scalar, a cell array, a numeric vector, or a sym vector; the
  %   latter two are expanded element-wise.
  if iscell(v)
    c = cell(1, numel(v));
    for k = 1:numel(v)
      c{k} = toPy(v{k});
    end
  elseif isa(v, 'sym')
    c = sym_backend().helper.elements_of(toPy(v)).cell;
  elseif isnumeric(v) && ~isscalar(v)
    c = cell(1, numel(v));
    for k = 1:numel(v)
      c{k} = toPy(v(k));
    end
  else
    c = { toPy(v) };
  end
end
%=============================================================================
