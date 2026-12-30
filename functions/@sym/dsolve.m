%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = dsolve(varargin)
  % DSOLVE  Solve an ordinary differential equation or a system.
  %   dsolve(ode)                    general solution (arbitrary constants)
  %   dsolve(ode, cond1, cond2, ...) solution with initial conditions
  %   dsolve([ode1, ode2], ...)      system; returns a struct, or use
  %   [y, z] = dsolve([ode1, ode2])  to get separate outputs
  %
  %   The scalar result is the right-hand side of the solution. Arbitrary
  %   constants are named C1, C2, ... by the backend.
  b = sym_backend();
  odesTuple = b.helper.elements_of(toPy(varargin{1}));
  odesCell = odesTuple.cell;
  conds = cell(1, numel(varargin) - 1);
  for k = 2:numel(varargin)
    conds{k - 1} = toPy(varargin{k});
  end
  if numel(odesCell) <= 1
    varargout{1} = sym.fromPy(b.helper.dsolve_solve(toPy(varargin{1}), conds));
    return;
  end
  res = b.helper.dsolve_system(odesTuple, conds).cell;
  names = res{1}.cell;
  handles = res{2}.cell;
  if nargout <= 1
    solution = struct();
    for k = 1:numel(names)
      solution.(char(names{k})) = sym.fromPy(handles{k});
    end
    varargout{1} = solution;
  else
    for k = 1:numel(handles)
      varargout{k} = sym.fromPy(handles{k});
    end
  end
end
%=============================================================================
