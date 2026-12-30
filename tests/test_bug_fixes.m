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
syms x y
A = sym([1 2; 3 4]);
%=============================================================================
% left and right division
assert_isequal(double(A \ [1; 2]), [0; 0.5]);
assert_isequal(double(sym([1 2]) / A), [1 0]);
assert_isequal(double(A / 2), [0.5 1; 1.5 2]);
assert_isequal(double(2 .\ A), [0.5 1; 1.5 2]);
%=============================================================================
% no solution, sides of equations
assert_checkerror('sym([1 1; 1 1]) \ sym([1; 2])', 'The linear system has no solution.', 'symbolic:mldivide:noSolution');
assert_isequal(char(lhs([x; y] == [1; 2])), '[x; y]');
assert_isequal(double(rhs([x; y] == [1; 2])), [1; 2]);
%=============================================================================
% indexing with end, vectors and logical masks
assert_isequal(double(A(end)), 4);
assert_isequal(double(A(end, 1)), 3);
assert_isequal(double(A(1, end)), 2);
assert_isequal(double(A(2, :)), [3 4]);
assert_isequal(double(A(:, :)), [1 2; 3 4]);
assert_isequal(double(A([true false; false true])), [1; 4]);
%=============================================================================
% indexed assignment
B = A; B(2, 1) = 7;
assert_isequal(double(B), [1 2; 7 4]);
B(:, 1) = [8; 9];
assert_isequal(double(B), [8 2; 9 4]);
B(:, 1) = [];
assert_isequal(double(B), [2; 4]);
B(4) = 1;
assert_isequal(double(B), [2; 4; 0; 1]);
v = [x y]; v(2) = 5;
assert_isequal(char(v), '[x, 5]');
%=============================================================================
% symbolic function definition
syms h(x)
h(x) = x^2;
assert_isequal(double(h(3)), 9);
%=============================================================================
% relations are element-wise
r = sym([1 2 3]) == sym([1 5 3]);
assert_isequal(size(r), [1 3]);
assert_isequal(logical(r), [true false true]);
assert_isequal(isAlways(A > 2), [false false; true true]);
%=============================================================================
% element-wise operators
assert_isequal(double(sym([1 2 3]) .* sym([4 5 6])), [4 10 18]);
assert_isequal(double(sym(2) .^ [1 2 3]), [2 4 8]);
assert_isequal(double(sym(1) + [1 2]), [2 3]);
assert_isequal(double(subs(x^2, x, [1 2 3])), [1 4 9]);
%=============================================================================
% parsing and exact numbers
assert_isequal(char(str2sym('x^2 == 4')), 'x^2 == 4');
assert_isequal(char(sym('x + 1 >= 0')), 'x + 1 >= 0');
assert_isequal(char(sym(uint64(18446744073709551615))), '18446744073709551615');
assert_isequal(char(sym(pi / 2)), 'pi/2');
assert_isequal(char(sym(sqrt(2))), '2^(1/2)');
assert_isequal(char(sym(0.1)), '1/10');
assert_checkerror('sym(''x'', ''positve'')', 'Unknown assumption: positve', 'symbolic:sym:unknownAssumption');
M = sym('A', [2 2]);
assert_isequal(char(M), '[A1_1, A1_2; A2_1, A2_2]');
%=============================================================================
% tests and reductions
assert_istrue(isequal(sym(2), 2));
assert_istrue(isreal(sym(1)));
assert_isfalse(isreal(x));
assert_isequal(isnan(sym([1 NaN])), [false true]);
assert_isequal(isinf(sym([Inf 0])), [true false]);
assert_isequal(double(max(sym([1 3 2]))), 3);
assert_isequal(double(min(A)), [1 2]);
assert_isequal(double(max(A, 2)), [2 2; 3 4]);
assert_istrue(any(sym([0 1])));
assert_isfalse(all(sym([0 1])));
assert_isequal(find(sym([0 1 0])), 2);
assert_isequal(double(mean(sym([1 2 3]))), 2);
assert_isequal(double(round(sym(-5) / 2)), -3);
assert_isequal(double(fix(sym(-5) / 2)), -2);
assert_isequal(double(sym(1):sym(3)), [1 2 3]);
assert_isequal(char(linspace(sym(0), sym(1), 3)), '[0, 1/2, 1]');
assert_isequal(num2str(sym(3)), '3');
%=============================================================================
% coefficients and numeric solving
[c, t] = coeffs(x^2 + 3 * x + 2, x);
assert_isequal(double(c), [1 3 2]);
assert_isequal(char(t), '[x^2, x, 1]');
s = double(vpasolve(cos(x) == x, x));
assert_istrue(abs(cos(s) - s) < 1e-12);
assert_checkerror('solve(sin(x) == x / 2, x)', 'Unable to find an explicit solution. Try vpasolve.', 'symbolic:solve:noExplicitSolution');
%=============================================================================
syms x positive
syms x clear
assert_isequal(numel(solve(x^2 - 1 == 0, x)), 2);
%=============================================================================
% save and load
syms u v
syms g(u)
g(u) = u^2 + 1;
m = [u / 3, sym(pi); sqrt(sym(2)), v];
e = u == v + 1;
r = [u v] > 0;
filename = [tempname(), '.mat'];
save(filename, 'g', 'm', 'e', 'r');
expected = {char(m), char(e), char(r)};
clear g m e r;
load(filename);
assert_isequal(double(g(3)), 10);
assert_isequal(char(m), expected{1});
assert_isequal(char(e), expected{2});
assert_isequal(char(r), expected{3});
rmfile(filename);
% a saved file cannot run Python code
helper = pyrun(["import nelson_symbolic as __h__"], "__h__");
refused = false;
try
  helper.from_text('__import__("os").system("echo x")');
catch
  refused = true;
end
assert_istrue(refused);
%=============================================================================
