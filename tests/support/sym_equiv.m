%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function sym_equiv(a, b)
  % SYM_EQUIV  Assert that two symbolic values are mathematically equivalent.
  %   Equivalence is decided by simplification of (a - b), not by exact
  %   display: symbolic results have no single canonical form.
  ok = isAlways(sym(a) == sym(b));
  if ~all(ok(:))
    error('symbolic:test:notEquivalent', ...
      'Expected symbolic equivalence: %s vs %s', char(sym(a)), char(sym(b)));
  end
end
%=============================================================================
