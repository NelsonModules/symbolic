%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = hypergeom(a, b, z)
  % HYPERGEOM  Generalized hypergeometric function pFq(a; b; z).
  %   a and b are vectors of upper and lower parameters.
  bk = sym_backend();
  ha = bk.helper.elements_of(toPy(a));
  hb = bk.helper.elements_of(toPy(b));
  r = sym.fromPy(bk.helper.hypergeom_of(ha, hb, toPy(z)));
end
%=============================================================================
