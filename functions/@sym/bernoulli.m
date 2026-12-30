%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = bernoulli(n, varargin)
  sp = sym_backend().sympy;
  if isempty(varargin)
    r = sym.fromPy(sp.bernoulli(toPy(n)));
  else
    r = sym.fromPy(sp.bernoulli(toPy(n), toPy(varargin{1})));
  end
end
%=============================================================================
