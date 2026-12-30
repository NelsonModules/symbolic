%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function tf = useAccelerator()
  % USEACCELERATOR  True if the SymEngine accelerator should be used.
  %   Requires the 'backend' preference to be 'symengine' or 'auto' and the
  %   SymEngine bindings to be present. Defaults to false (SymPy backend).
  choice = lower(char(sympref('backend')));
  if strcmp(choice, 'sympy')
    tf = false;
    return;
  end
  tf = sym_backend().hasSymengine;
end
%=============================================================================
