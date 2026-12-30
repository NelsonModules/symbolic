%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function exe = python_executable()
  % Return the Python executable selected by pyenv, or raise a clear error.
  exe = '';
  try
    e = pyenv();
    exe = char(e.Executable);
  catch
  end
  if isempty(exe) || ~isfile(exe)
    error('symbolic:PythonNotFound', '%s', [_('Python was not found.'), char(10), ...
      _('Install Python 3.10 or later, then select it from Nelson with:'), char(10), ...
      '  pyenv(''Version'', ''<path to the python executable>'')']);
  end
end
%=============================================================================
