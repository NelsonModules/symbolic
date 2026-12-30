%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = importable(executable, folder)
  % True when SymPy can be imported, with 'folder' first on the Python path.
  code = 'import sympy';
  argument = '';
  if ~isempty(folder)
    code = ['import sys; sys.path.insert(0, sys.argv[1]); ', code];
    argument = [' "', folder, '"'];
  end
  [status, ~] = system(['"', executable, '" -c "', code, '"', argument]);
  tf = (status == 0);
end
%=============================================================================
