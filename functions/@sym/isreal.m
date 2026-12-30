%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = isreal(obj)
  % ISREAL  True where the value is known to be real.
  res = sym_backend().helper.flags(obj.PyObj, 'real').cell;
  tf = logical(reshape(double(res{3}), [double(res{1}), double(res{2})]));
  tf = all(tf(:));
end
%=============================================================================
