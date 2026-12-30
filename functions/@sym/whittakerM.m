%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = whittakerM(a, b, z)
  % WHITTAKERM  Whittaker M function M_{a,b}(z).
  r = sym.fromPy(sym_backend().helper.whittaker_m(toPy(a), toPy(b), toPy(z)));
end
%=============================================================================
