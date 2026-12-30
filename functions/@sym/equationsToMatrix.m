%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function [A, b] = equationsToMatrix(eqs, vars)
  % EQUATIONSTOMATRIX  Coefficient matrix A and vector b of a linear system.
  %   [A, b] = equationsToMatrix(eqs, vars) so that A*vars = b.
  bk = sym_backend();
  he = bk.helper.elements_of(toPy(eqs));
  hv = bk.helper.elements_of(toPy(vars));
  res = bk.helper.equations_to_matrix(he, hv).cell;
  A = sym.fromPy(res{1});
  b = sym.fromPy(res{2});
end
%=============================================================================
