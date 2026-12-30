%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function assume(varargin)
  % ASSUME  Set assumptions on symbolic variables.
  %   assume(x, 'real')   assume x is real (also 'positive', 'integer', ...)
  %   assume(x > 0)       assume a condition on x
  %
  %   The variable is recreated with the new assumption and reassigned in the
  %   caller workspace. Expressions built before the call are not updated.
  [names, values] = sym.assumeTargets(varargin, false);
  for k = 1:numel(names)
    assignin('caller', names{k}, values{k});
  end
end
%=============================================================================
