%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function display(obj, name)
  if nargin < 2
    name = inputname(1);
  end
  s = nelson_display(obj);
  if isempty(name)
    fprintf('%s\n', s);
  else
    fprintf('\n%s =\n\n%s\n\n', name, s);
  end
end
%=============================================================================
