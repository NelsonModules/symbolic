%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function doctor()
  % Diagnose the toolbox setup: Python environment and SymPy.
  try
    executable = symbolic.internal.python_executable();
  catch ex
    fprintf('  problem    : %s\n', ex.message);
    return
  end
  fprintf('  executable : %s\n', executable);
  code = 'import platform, sympy; print(platform.python_version(), sympy.__version__)';
  argument = '';
  [folder, isLocal] = symbolic.internal.user_packages();
  if isLocal
    fprintf('  packages   : %s\n', folder);
    code = ['import sys; sys.path.insert(0, sys.argv[1]); ', code];
    argument = [' "', folder, '"'];
  end
  [status, msg] = system(['"', executable, '" -c "', code, '"', argument]);
  if status ~= 0
    fprintf('  problem    : %s\n', _('SymPy is not installed. Run symbolic.install()'));
    return
  end
  versions = strsplit(strtrim(msg), ' ');
  fprintf('  python     : %s\n', versions{1});
  fprintf('  sympy      : %s\n', versions{2});
end
%=============================================================================
