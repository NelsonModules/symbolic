%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function s = nelson_printer(obj)
  % NELSON_PRINTER  Reference-style single-line string of a sym.
  helper = sym_backend().helper;
  s = char(helper.display_str(obj.PyObj));
end
%=============================================================================
