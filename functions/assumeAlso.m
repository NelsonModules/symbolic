%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function assumeAlso(varargin)
  % ASSUMEALSO  Add an assumption while keeping the existing ones.
  %   assumeAlso(x > 0)   add a condition to x without clearing prior ones
  [names, values] = sym.assumeTargets(varargin, true);
  for k = 1:numel(names)
    assignin('caller', names{k}, values{k});
  end
end
%=============================================================================
