%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function num_equiv(a, b, vars, tol)
  % NUM_EQUIV  Assert equivalence by evaluating at random points.
  %   vars is a cell array of symbolic variables; a and b are evaluated at
  %   several random real points and compared numerically.
  if nargin < 4
    tol = 1e-9;
  end
  if ~iscell(vars)
    vars = { vars };
  end
  for trial = 1:20
    pts = num2cell(randn(1, numel(vars)));
    va = double(subs(sym(a), vars, pts));
    vb = double(subs(sym(b), vars, pts));
    if isfinite(va) && isfinite(vb) && abs(va - vb) >= tol
      error('symbolic:test:notNumericallyEquivalent', ...
        'Values differ at a random point: %g vs %g', va, vb);
    end
  end
end
%=============================================================================
