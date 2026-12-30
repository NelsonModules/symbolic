%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = isavailable()
  % Return true if SymPy is importable in the Python environment.
  tf = false;
  try
    executable = symbolic.internal.python_executable();
    [folder, isLocal] = symbolic.internal.user_packages();
    if ~isLocal
      folder = '';
    end
    tf = symbolic.internal.importable(executable, folder);
  catch
  end
end
%=============================================================================
