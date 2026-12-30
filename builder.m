%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% This module is macros-only (builtin: false): there is no C/C++ to compile.
% The build step checks the Python dependencies (SymPy is installed with pip when
% missing) and generates the help archives (.nhz) from the help XML so that the
% package manager can deploy them into the documentation browser.
this_dir = [fileparts(mfilename('fullpath')), '/'];
added_here = ~ismodule('symbolic');
if added_here
  addmodule(this_dir, 'symbolic');
end
%=============================================================================
fprintf(_('Checking Python dependencies for ''%s''.\n'), 'symbolic');
python_exe = symbolic.internal.python_executable();
[user_dir, is_local] = symbolic.internal.user_packages();
if ~is_local
  user_dir = '';
end
if ~symbolic.internal.importable(python_exe, user_dir)
  fprintf(_('SymPy not found in the Python environment; installing it with pip ...\n'));
  symbolic.install();
end
clear python_exe user_dir is_local;
%=============================================================================
try
  buildhelp('symbolic');
catch buildhelp_error
  warning('symbolic:helpBuild', ...
    ['Unable to build the symbolic help archives: ', buildhelp_error.message]);
end
% Leave the module registration to loader.m: undo the temporary registration
% used only to locate the help sources during the build.
if added_here && ismodule('symbolic')
  removemodule('symbolic');
end
clear this_dir added_here buildhelp_error;
%=============================================================================
