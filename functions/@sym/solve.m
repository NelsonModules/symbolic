%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = solve(varargin)
  % SOLVE  Solve symbolic equations.
  %   solve(eq, x)              solutions for x, as a column vector
  %   solve(eq)                 solve for the default variable
  %   solve([e1, e2], [x, y])   solve a system
  %   S = solve([e1, e2], x, y) system solution as a struct
  %   [x, y] = solve(...)       system solution as separate outputs
  b = sym_backend();
  eqs = {};
  vars = {};
  for k = 1:numel(varargin)
    a = varargin{k};
    if ischar(a) || isstring(a)
      continue;
    end
    els = b.helper.elements_of(toPy(a)).cell;
    for m = 1:numel(els)
      ha = els{m};
      if b.helper.is_symbol(ha)
        vars{end + 1} = ha; %#ok<AGROW>
      else
        eqs{end + 1} = ha; %#ok<AGROW>
      end
    end
  end
  if isempty(eqs)
    eqs = vars;
    vars = {};
  end
  if numel(eqs) == 1 && numel(vars) <= 1
    if isempty(vars)
      x = firstSymbol(eqs{1});
    else
      x = vars{1};
    end
    try
      sols = b.helper.solve_list(eqs{1}, x).cell;
    catch me
      if ~contains(me.message, 'NotImplementedError')
        rethrow(me);
      end
      error('symbolic:solve:noExplicitSolution', '%s', ...
        _('Unable to find an explicit solution. Try vpasolve.'));
    end
    varargout{1} = packColumn(b, sols);
    return;
  end
  if isempty(vars)
    vars = b.helper.free_symbols_of_list(eqs).cell;
  end
  res = b.helper.solve_dict(eqs, vars).cell;
  names = res{1}.cell;
  handles = res{2}.cell;
  if nargout <= 1
    S = struct();
    for k = 1:numel(names)
      S.(char(names{k})) = sym.fromPy(handles{k});
    end
    varargout{1} = S;
  else
    for k = 1:numel(handles)
      varargout{k} = sym.fromPy(handles{k});
    end
  end
end
%=============================================================================
function col = packColumn(b, handles)
  if isempty(handles)
    col = sym.fromPy(b.helper.empty_matrix());
    return;
  end
  parts = cell(1, numel(handles));
  for k = 1:numel(handles)
    parts{k} = sym.fromPy(handles{k});
  end
  if numel(parts) == 1
    col = parts{1};
  else
    col = vertcat(parts{:});
  end
end
%=============================================================================
