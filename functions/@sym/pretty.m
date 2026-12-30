%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = pretty(f)
  % PRETTY  Display an expression in a multi-line ASCII layout.
  s = char(sym_backend().helper.nelson_pretty(toPy(f)));
  if nargout == 0
    disp(s);
  else
    varargout{1} = s;
  end
end
%=============================================================================
