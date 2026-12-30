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
syms x y z
%=============================================================================
% latex / code generation return strings.
assert_isequal(class(latex(x^2)), 'char');
assert_istrue(contains(latex(sqrt(x)), '\sqrt'));
assert_istrue(contains(ccode(x^2 + 1), 'pow') || contains(ccode(x^2 + 1), 'x*x'));
%=============================================================================
% factor of an integer gives prime factors; of an expression, factored form.
assert_isequal(double(factor(sym(12))), [2 2 3]);
sym_equiv(factor(x^2 - 1), (x - 1) * (x + 1));
assert_istrue(isprime(sym(7)));
assert_isfalse(isprime(sym(8)));
%=============================================================================
% vpasolve numeric roots.
rr = double(vpasolve(x^2 - 2 == 0, x, 10));
assert_istrue(is_same_set(rr, [sqrt(2); -sqrt(2)], 1e-8));
%=============================================================================
% finverse and compose.
sym_equiv(finverse(2 * x + 1, x), (x - 1) / 2);
sym_equiv(compose(x^2, x + 1, x), (x + 1)^2);
%=============================================================================
% vectors.
a = [sym(1); 2; 3];
b = [sym(4); 5; 6];
sym_equiv(dot(a, b), sym(32));
sym_equiv(cross(a, b), [sym(-3); 6; -3]);
sym_equiv(norm([sym(3); 4]), sym(5));
%=============================================================================
% vector calculus.
sym_equiv(divergence([x^2; y^2; z^2], [x y z]), 2 * x + 2 * y + 2 * z);
sym_equiv(laplacian(x^2 + y^2, [x y]), sym(4));
sym_equiv(curl([x * y; y * z; z * x], [x y z]), [-y; -z; -x]);
%=============================================================================
% matrix functions.
sym_equiv(charpoly(sym([2 0; 0 3]), x), (x - 2) * (x - 3));
assert_isequal(double(expm(sym(zeros(2, 2)))), eye(2));
assert_isequal(size(null(sym([1 1; 1 1]))), [2 1]);
assert_isequal(double(kron(sym([1 0; 0 1]), sym([1 2; 3 4]))), kron(eye(2), [1 2; 3 4]));
%=============================================================================
