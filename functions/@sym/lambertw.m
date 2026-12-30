%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = lambertw(varargin)
  sp = sym_backend().sympy;
  if numel(varargin) == 1
    r = sym.fromPy(sp.LambertW(toPy(varargin{1})));
  else
    r = sym.fromPy(sp.LambertW(toPy(varargin{2}), toPy(varargin{1})));
  end
end
%=============================================================================
