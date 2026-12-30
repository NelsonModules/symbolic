%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = libraries_loaded()
  % True when this session has already imported SymPy.
  tf = false;
  try
    tf = logical(pyrun("import sys as __s__; __v__ = 'sympy' in __s__.modules", "__v__"));
  catch
  end
end
%=============================================================================
