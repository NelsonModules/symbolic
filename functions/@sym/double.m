%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function d = double(obj)
  % DOUBLE  Numeric value of a symbolic number or matrix.
  %   Errors if the expression still contains free symbols.
  b = sym_backend();
  sz = size(obj);
  if prod(sz) == 1
    helper = b.helper;
    try
      d = helper.as_double(obj.PyObj);
      return;
    catch
    end
    try
      d = helper.as_complex(obj.PyObj);
      return;
    catch
    end
    error('symbolic:double:notNumeric', 'Unable to convert a symbolic value with free variables to double.');
  end
  res = b.helper.flatten_double(obj.PyObj).cell;
  nr = double(res{1});
  nc = double(res{2});
  buf = double(res{3});
  d = reshape(buf, [nr, nc]);
end
%=============================================================================
