%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = meijerG(an, ap, bm, bq, z)
  % MEIJERG  Meijer G-function with parameter lists an, ap, bm, bq at z.
  b = sym_backend();
  r = sym.fromPy(b.helper.meijerg_of( ...
    b.helper.elements_of(toPy(an)), b.helper.elements_of(toPy(ap)), ...
    b.helper.elements_of(toPy(bm)), b.helper.elements_of(toPy(bq)), toPy(z)));
end
%=============================================================================
