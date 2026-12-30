%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function s = nelson_display(obj)
  % NELSON_DISPLAY  Multi-line reference-style rendering used by disp/display.
  %   Honors the FloatingPointOutput preference (numbers shown as decimals).
  b = sym_backend();
  h = obj.PyObj;
  if logical(sympref('FloatingPointOutput'))
    h = h.evalf();
  end
  s = char(b.helper.grid_str(h));
end
%=============================================================================
