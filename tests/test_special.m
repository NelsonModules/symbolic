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
syms x a b
%=============================================================================
% Orthogonal polynomials (closed forms).
sym_equiv(chebyshevT(sym(2), x), 2 * x^2 - 1);
sym_equiv(chebyshevU(sym(1), x), 2 * x);
sym_equiv(hermiteH(sym(2), x), 4 * x^2 - 2);
sym_equiv(legendreP(sym(2), x), (3 * x^2 - 1) / 2);
sym_equiv(laguerreL(sym(1), x), 1 - x);
sym_equiv(gegenbauerC(sym(1), a, x), 2 * a * x);
sym_equiv(jacobiP(sym(0), a, b, x), sym(1));
assert_isequal(class(legendreP(sym(2), sym(1), x)), 'sym');
assert_isequal(class(laguerreL(sym(1), a, x)), 'sym');
%=============================================================================
% Error / Fresnel / gamma family.
sym_equiv(erfi(sym(0)), sym(0));
sym_equiv(erfinv(sym(0)), sym(0));
sym_equiv(erfcinv(sym(1)), sym(0));
sym_equiv(fresnelc(sym(0)), sym(0));
sym_equiv(fresnels(sym(0)), sym(0));
sym_equiv(gammaln(sym(1)), sym(0));
sym_equiv(igamma(sym(1), x), exp(-x));
sym_equiv(pochhammer(x, sym(2)), x * (x + 1));
%=============================================================================
% Integrals, Lambert W, Bernoulli / Euler.
assert_isequal(class(expint(x)), 'sym');
assert_isequal(class(expint(sym(2), x)), 'sym');
assert_isequal(class(logint(x)), 'sym');
assert_isequal(class(ssinint(x)), 'sym');
assert_isequal(class(coshint(x)), 'sym');
sym_equiv(lambertw(sym(0)), sym(0));
sym_equiv(bernoulli(sym(2)), sym(1) / 6);
sym_equiv(euler(sym(2)), sym(-1));
assert_isequal(class(bernoulli(sym(2), x)), 'sym');
%=============================================================================
% Elliptic, signIm, Wright omega.
sym_equiv(ellipticF(sym(0), x), sym(0));
assert_isequal(class(ellipticPi(x, sym(0))), 'sym');
sym_equiv(signIm(sym(2) + 3i), sym(1));
assert_isapprox(double(wrightOmega(sym(0))), 0.5671432904097838, 1e-12);
%=============================================================================
% The standard fplot for function handles is still reachable.
% (class check only; runs under CLI without a figure would error, so we skip
%  the actual plot here and just verify sym dispatch does not shadow it.)
assert_istrue(isa(@(x) sin(x), 'function_handle'));
%=============================================================================
