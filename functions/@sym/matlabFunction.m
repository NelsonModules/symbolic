%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function h = matlabFunction(f, varargin)
  % MATLABFUNCTION  Convert a symbolic expression to a function handle.
  %   h = matlabFunction(f)                anonymous handle @(vars) body
  %   h = matlabFunction(f, 'Vars', v)     fix the input variable order
  %   matlabFunction(f, 'File', 'name')    also write name.m and return a handle
  %
  %   The generated body uses element-wise operators (.^, .*, ./) so the
  %   handle vectorizes over array inputs.
  b = sym_backend();
  vars = [];
  filename = '';
  k = 1;
  while k <= numel(varargin)
    key = varargin{k};
    if (ischar(key) || isstring(key)) && strcmpi(char(key), 'Vars')
      vars = varargin{k + 1};
      k = k + 2;
    elseif (ischar(key) || isstring(key)) && strcmpi(char(key), 'File')
      filename = char(varargin{k + 1});
      k = k + 2;
    else
      k = k + 1;
    end
  end
  if isempty(vars)
    vars = symvar(f);
  end
  names = variableNames(b, vars);
  body = char(b.helper.nelson_function_code(toPy(f)));
  varlist = strjoin(names, ', ');
  if isempty(filename)
    h = str2func(['@(', varlist, ') ', body]);
  else
    writeFunctionFile(filename, names, body);
    h = str2func(filename);
  end
end
%=============================================================================
function names = variableNames(b, vars)
  % Names of the input variables. Element names come from the backend so that
  % no in-method paren-indexing of the sym is required.
  if iscell(vars)
    names = cell(1, numel(vars));
    for k = 1:numel(vars)
      v = vars{k};
      if ischar(v) || isstring(v)
        names{k} = char(v);
      else
        names{k} = char(b.helper.symbol_name(toPy(v)));
      end
    end
  else
    els = b.helper.elements_of(toPy(vars)).cell;
    names = cell(1, numel(els));
    for k = 1:numel(els)
      names{k} = char(b.helper.symbol_name(els{k}));
    end
  end
end
%=============================================================================
function writeFunctionFile(filename, names, body)
  [folder, base] = fileparts(filename);
  if isempty(folder)
    target = [base, '.m'];
  else
    target = [folder, '/', base, '.m'];
  end
  varlist = strjoin(names, ', ');
  lines = { ['function out = ', base, '(', varlist, ')'], ...
    ['  out = ', body, ';'], 'end' };
  filewrite(target, lines);
end
%=============================================================================
