%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function syms(varargin)
  % SYMS  Create symbolic variables in the caller workspace.
  %   syms x y z            create symbolic variables x, y, z
  %   syms x real positive  create x with assumptions
  %
  %   Command syntax (syms x y) and function syntax (syms('x','y')) are both
  %   accepted. Variables are injected into the caller workspace.
  if nargin == 0
    return;
  end
  keywords = { 'real', 'positive', 'negative', 'integer', 'rational', ...
    'complex', 'nonnegative', 'nonpositive', 'nonzero', 'finite', ...
    'imaginary', 'even', 'odd', 'prime', 'irrational', 'noninteger', 'clear' };
  names = {};
  assumptions = {};
  funcs = {};
  for k = 1:nargin
    tok = varargin{k};
    if ~(ischar(tok) || (isstring(tok) && isscalar(tok)))
      error('symbolic:syms:invalidArgument', 'syms arguments must be character vectors or string scalars.');
    end
    tok = char(tok);
    if any(strcmp(tok, keywords))
      assumptions{end + 1} = tok; %#ok<AGROW>
    elseif contains(tok, '(')
      funcs{end + 1} = tok; %#ok<AGROW>
    else
      names{end + 1} = tok; %#ok<AGROW>
    end
  end
  assumptions(strcmp(assumptions, 'complex')) = [];
  for k = 1:numel(names)
    assignin('caller', names{k}, sym(names{k}, assumptions{:}));
  end
  for k = 1:numel(funcs)
    [declNames, declValues] = buildSymFun(funcs{k}, assumptions);
    for j = 1:numel(declNames)
      assignin('caller', declNames{j}, declValues{j});
    end
  end
end
%=============================================================================
function [names, values] = buildSymFun(token, assumptions)
  op = strfind(token, '(');
  fname = strtrim(token(1:op(1) - 1));
  inner = token(op(1) + 1:end);
  inner = strrep(inner, ')', '');
  argnames = strtrim(strsplit(inner, ','));
  argSyms = cell(1, numel(argnames));
  for m = 1:numel(argnames)
    argSyms{m} = sym(argnames{m}, assumptions{:});
  end
  fsym = sym.symfun(fname, argSyms);
  names = [argnames, {fname}];
  values = [argSyms, {fsym}];
end
%=============================================================================
%=============================================================================
