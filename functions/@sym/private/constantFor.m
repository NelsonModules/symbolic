%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = constantFor(name)
  % CONSTANTFOR  SymPy handle of a named symbolic constant, or [] otherwise.
  sp = sym_backend().sympy;
  switch name
    case 'pi'
      h = sp.pi;
    case {'i', 'j', 'I', 'J'}
      h = sp.I;
    otherwise
      switch lower(name)
        case {'inf', 'infinity'}
          h = sp.oo;
        case 'nan'
          h = sp.nan;
        case 'eulergamma'
          h = sp.EulerGamma;
        case 'catalan'
          h = sp.Catalan;
        case 'goldenratio'
          h = sp.GoldenRatio;
        otherwise
          h = [];
      end
  end
end
%=============================================================================
