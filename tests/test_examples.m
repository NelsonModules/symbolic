%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% <--PYTHON ENVIRONMENT REQUIRED-->
% <--ADV-CLI MODE-->
%=============================================================================
% Run every example file and check that none of them errors.
close all
addpath([fileparts(mfilename('fullpath')), '/../functions']);
examplesDir = [fileparts(mfilename('fullpath')), '/../examples'];
entries = dir([examplesDir, '/*.m']);
for k = 1:numel(entries)
  name = entries(k).name;
  evalc('run([examplesDir, ''/'', name])');
end
%=============================================================================
