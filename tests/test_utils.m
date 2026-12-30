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
% str2sym and string.
f = str2sym('x^2 + 2*x + 1');
assert_isequal(class(f), 'sym');
syms x
sym_equiv(f, (x + 1)^2);
s = string(x^2);
assert_isequal(class(s), 'string');
assert_isequal(s, "x^2");
%=============================================================================
% formula and argnames of a symbolic function.
syms g(x, y)
fm = formula(g);
assert_isequal(char(fm), 'g(x, y)');
an = argnames(g);
assert_isequal(numel(an), 2);
%=============================================================================
% membership predicate and symbolic type queries.
assert_isequal(class(in(x, 'real')), 'sym');
assert_isequal(symType(x), 'variable');
assert_isequal(symType(sym(3)), 'number');
assert_isequal(symType(x + 1), 'plus');
assert_istrue(hasSymType(sin(x) + 1, 'sin'));
assert_isfalse(hasSymType(x + 1, 'sin'));
%=============================================================================
% number theory.
sym_equiv(fibonacci(sym(10)), sym(55));
sym_equiv(nextprime(sym(10)), sym(11));
sym_equiv(prevprime(sym(10)), sym(7));
%=============================================================================
