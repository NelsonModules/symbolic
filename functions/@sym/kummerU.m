%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = kummerU(a, b, z)
  % KUMMERU  Confluent hypergeometric function U(a, b, z) (Tricomi).
  r = sym.fromPy(sym_backend().helper.kummer_u(toPy(a), toPy(b), toPy(z)));
end
%=============================================================================
