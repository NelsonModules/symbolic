%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
classdef sym
  % SYM  Symbolic number, variable or expression.
  %   sym('x')            symbolic variable
  %   sym('x', 'real')    symbolic variable with an assumption
  %   sym(3), sym(1/2)    exact symbolic number
  %   sym(expr)           where expr is a sym, returns expr unchanged
  %
  %   A sym wraps a SymPy object reached through the python_engine bridge.
  %   Correctness is validated by mathematical equivalence, not by exact
  %   display: symbolic results have no single canonical form.
  properties (Hidden)
    PyObj   % pyobject handle to the underlying SymPy object
    Vars    % formal arguments when this sym is a symbolic function (else [])
  end
  methods
    function obj = sym(x, varargin)
      if nargin == 0
        obj.PyObj = [];
        return;
      end
      if isa(x, 'sym')
        obj = x;
        return;
      end
      if ischar(x) || (isstring(x) && isscalar(x))
        name = char(x);
        if isvarname(name) && ~isempty(varargin) && isnumeric(varargin{1})
          dims = double(varargin{1});
          if isscalar(dims)
            dims = [dims, dims];
          end
          obj.PyObj = sym_backend().helper.symbol_matrix(name, int32(dims(1)), int32(dims(2)));
        elseif isvarname(name)
          constantHandle = [];
          if isempty(varargin)
            constantHandle = constantFor(name);
          end
          if ~isempty(constantHandle)
            obj.PyObj = constantHandle;
          else
            obj.PyObj = makeSymbol(name, varargin);
          end
        else
          if ~isempty(varargin)
            error('symbolic:sym:assumptionOnExpression', 'Assumptions can only be attached to a symbolic variable name.');
          end
          obj.PyObj = sym_backend().helper.parse_expr(name);
        end
        return;
      end
      if isnumeric(x) || islogical(x)
        if isscalar(x)
          obj.PyObj = scalarToPy(x);
        else
          obj.PyObj = matrixToPy(x);
        end
        return;
      end
      error('symbolic:sym:unsupportedInput', 'Unsupported input type for sym().');
    end
  end
  methods
    function s = saveObjectImpl(obj)
      % The Python object cannot be saved: keep its textual form.
      % saveObjectImpl exists in every supported Nelson, unlike saveobj.
      s = struct('expression', '', 'arguments', {{}});
      if isempty(obj.PyObj)
        return;
      end
      helper = sym_backend().helper;
      s.expression = char(helper.to_text(obj.PyObj));
      for k = 1:numel(obj.Vars)
        s.arguments{k} = char(helper.to_text(obj.Vars{k}));
      end
    end
  end
  methods (Static)
    function obj = loadObjectImpl(s)
      obj = sym();
      if ~isstruct(s) || isempty(s.expression)
        return;
      end
      helper = sym_backend().helper;
      obj.PyObj = helper.from_text(s.expression);
      if ~isempty(s.arguments)
        args = cell(1, numel(s.arguments));
        for k = 1:numel(args)
          args{k} = helper.from_text(s.arguments{k});
        end
        obj.Vars = args;
      end
    end
  end
  methods (Static, Hidden)
    function obj = fromPy(handle)
      obj = sym();
      obj.PyObj = handle;
    end
    function obj = symfun(name, argSyms)
      b = sym_backend();
      args = cell(1, numel(argSyms));
      for k = 1:numel(argSyms)
        args{k} = toPy(argSyms{k});
      end
      obj = sym.fromPy(b.helper.make_symfun(name, args));
      obj.Vars = args;
    end
    function [names, values] = assumeTargets(args, mergeExisting)
      b = sym_backend();
      hf = toPy(args{1});
      if b.helper.is_relational(hf)
        if mergeExisting
          res = b.helper.assume_also_symbol(hf).cell;
        else
          res = b.helper.assume_symbol(hf).cell;
        end
        names = { char(res{1}) };
        values = { sym.fromPy(res{2}) };
      else
        name = char(b.helper.symbol_name(hf));
        types = cell(1, numel(args) - 1);
        for k = 2:numel(args)
          types{k - 1} = char(args{k});
        end
        names = { name };
        if any(strcmpi(types, 'clear'))
          values = { sym(name) };
        else
          values = { sym(name, types{:}) };
        end
      end
    end
    function obj = matrixSymbol(name, r, c)
      b = sym_backend();
      obj = sym.fromPy(b.helper.make_matrixsymbol(name, int32(r), int32(c)));
    end
  end
end
%=============================================================================
