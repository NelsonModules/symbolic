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
addpath([fileparts(mfilename('fullpath')), '/support']);
%=============================================================================
% Jordan form of a defective matrix.
[V, J] = jordan(sym([2 1; 0 2]));
assert_isequal(double(J), [2 1; 0 2]);
assert_isequal(class(V), 'sym');
%=============================================================================
% Pseudo-inverse of a full-rank square matrix equals its inverse.
assert_isapprox(double(pinv(sym([1 2; 3 4]))), inv([1 2; 3 4]), 1e-9);
%=============================================================================
% Condition number and singular values of a diagonal matrix.
assert_isequal(double(cond(sym([2 0; 0 1]))), 2);
assert_istrue(is_same_set(double(svd(sym([3 0; 0 4]))), [3; 4]));
%=============================================================================
% Column space and an orthonormal basis.
assert_isequal(size(colspace(sym([1 2; 2 4]))), [2 1]);
Q = orth(sym([1 0; 0 1]));
assert_isequal(double(Q' * Q), eye(2));
%=============================================================================
