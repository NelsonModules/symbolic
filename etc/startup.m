%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
addpath([modulepath('symbolic'), '/functions'], '-frozen');
if isdir([modulepath('symbolic'), '/locale'])
  [status, message] = i18nHelpers('register', 'symbolic', modulepath('symbolic'));
  if ~status
    warning(message);
  end
end
%=============================================================================
