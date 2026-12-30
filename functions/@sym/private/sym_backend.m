%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function b = sym_backend()
  % SYM_BACKEND  Import SymPy and the printing helper once, return their handles.
  %   b.sympy   pyobject handle of the sympy module
  %   b.helper  pyobject handle of the nelson_symbolic helper module
  %
  %   All backend access goes through method calls on these handles (the robust
  %   invoke path), never through the py.* dotted syntax, which is not reliable
  %   inside function bodies on every interpreter build.
  persistent cached
  if ~isempty(cached)
    b = cached;
    return;
  end
  executable = symbolic.internal.python_executable();
  try
    % Packages installed in the user folder by symbolic.install() come first.
    [userDir, isLocal] = symbolic.internal.user_packages();
    pyrun("import sys as __nlsym_sys__");
    if isLocal
      pyrun("if __nlsym_user__ not in __nlsym_sys__.path: __nlsym_sys__.path.insert(0, __nlsym_user__)", ...
        '__nlsym_user__', userDir);
    end
  catch me
    error('symbolic:PythonNotFound', '%s', [_('Python could not be started. Check the environment selected with pyenv:'), char(10), ...
      '  ', executable, char(10), me.message]);
  end
  % Nelson 2.0 runs the base Python even when pyenv selects a virtual environment.
  if verLessThan('nelson', '2.1.0')
    symbolic.internal.add_venv_packages(executable);
  end
  try
    sp = pyrun('import sympy as ___nlsym_sympy', '___nlsym_sympy');
  catch me
    % Without pip, the advice to run symbolic.install() would lead nowhere.
    symbolic.internal.check_pip(executable);
    % Keep the Python error itself, not the whole traceback.
    lines = strsplit(strtrim(me.message), char(10));
    error('symbolic:backendMissing', '%s', [_('SymPy must be installed in the Python environment.'), char(10), ...
      _('Install it from Nelson with:'), char(10), '  symbolic.install()', char(10), ...
      _('or manually with:'), char(10), ...
      '  "', executable, '" -m pip install sympy', char(10), ...
      strtrim(lines{end})]);
  end
  here = fileparts(mfilename('fullpath'));
  moduleRoot = fileparts(fileparts(fileparts(here)));
  helperDir = [moduleRoot, '/resources/python'];
  code = ["import sys"; "sys.path.append(___nlsym_dir)"; ...
    "import nelson_symbolic as ___nlsym_helper"];
  hp = pyrun(code, '___nlsym_helper', '___nlsym_dir', helperDir);
  cached = struct('sympy', sp, 'helper', hp, ...
    'hasSymengine', logical(hp.has_symengine()));
  b = cached;
end
%=============================================================================
