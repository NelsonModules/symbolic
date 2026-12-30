%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% Plotting symbolic expressions.
%=============================================================================
syms x y t

% A damped oscillation over a chosen range.
figure('Visible', 'off');
fplot(sin(x) * exp(-x / 5), [0 20]);
title('fplot of a damped sine');

% A surface and its contour lines.
figure('Visible', 'off');
fsurf(x^2 - y^2);

figure('Visible', 'off');
fcontour(sin(x) + cos(y));

% A parametric space curve (a helix).
figure('Visible', 'off');
fplot3(cos(t), sin(t), t);

close all
%=============================================================================
