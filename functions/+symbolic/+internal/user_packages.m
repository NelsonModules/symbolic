%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function [folder, installed] = user_packages()
  % Per-user folder that receives SymPy when the Python environment cannot be
  % written to. There is one folder per Python version.
  version = '';
  try
    e = pyenv();
    version = char(e.Version);
  catch
  end
  folder = [prefdir(), '/symbolic-python/', version];
  installed = isfile([folder, '/sympy/__init__.py']);
end
%=============================================================================
