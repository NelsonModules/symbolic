%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function add_venv_packages(executable)
  % Put the packages of a virtual environment first on the Python path.
  % Only for Nelson older than 2.1.0, which ignores the environment at run time.
  folder = fileparts(executable);
  if ~isfile([folder, '/pyvenv.cfg']) && ~isfile([fileparts(folder), '/pyvenv.cfg'])
    return
  end
  [status, msg] = system(['"', executable, '" -c "import sysconfig; print(sysconfig.get_paths()[''purelib''])"']);
  if status ~= 0
    return
  end
  pyrun("import sys as __nlsym_sys__");
  pyrun("if __nlsym_venv__ not in __nlsym_sys__.path: __nlsym_sys__.path.insert(0, __nlsym_venv__)", ...
    '__nlsym_venv__', strtrim(msg));
end
%=============================================================================
