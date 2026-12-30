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
  try
    sp = pyrun('import sympy as ___nlsym_sympy', '___nlsym_sympy');
  catch me
    error('symbolic:backendMissing', 'SymPy is required by the symbolic toolbox but could not be imported.\nInstall it in the Python interpreter used by Nelson, e.g.:\n    pip install sympy\nthen point Nelson to that interpreter with pyenv() if needed.\nUnderlying error: %s', me.message);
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
