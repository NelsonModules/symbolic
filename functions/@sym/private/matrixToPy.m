%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = matrixToPy(A)
  % MATRIXTOPY  Build a SymPy Matrix from a numeric Nelson matrix.
  sp = sym_backend().sympy;
  [nr, nc] = size(A);
  rows = cell(1, nr);
  for i = 1:nr
    rowc = cell(1, nc);
    for j = 1:nc
      rowc{j} = scalarToPy(A(i, j));
    end
    rows{i} = rowc;
  end
  h = sp.Matrix(rows);
end
%=============================================================================
