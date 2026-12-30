%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function r = mldivide(a, b)
  % MLDIVIDE  Solve a * r = b.
  helper = sym_backend().helper;
  try
    r = sym.fromPy(helper.left_divide(toPy(a), toPy(b)));
  catch me
    if ~contains(me.message, 'Linear system has no solution')
      rethrow(me);
    end
    error('symbolic:mldivide:noSolution', '%s', _('The linear system has no solution.'));
  end
end
%=============================================================================
