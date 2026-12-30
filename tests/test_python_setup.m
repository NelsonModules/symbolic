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
%=============================================================================
addpath([fileparts(mfilename('fullpath')), '/../functions']);
%=============================================================================
assert_istrue(symbolic.isavailable());
exe = symbolic.internal.python_executable();
assert_istrue(isfile(exe));
assert_istrue(symbolic.internal.importable(exe, ''));
[folder, installed] = symbolic.internal.user_packages();
assert_istrue(contains(folder, '/symbolic-python/'));
assert_istrue(islogical(installed));
msg = evalc('symbolic.doctor()');
assert_istrue(contains(msg, 'sympy'));
%=============================================================================
