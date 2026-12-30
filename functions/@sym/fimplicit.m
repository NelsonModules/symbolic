%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = fimplicit(varargin)
  % FIMPLICIT  Plot the implicit curve f(x, y) == 0 of a symbolic expression.
  %   An equation lhs == rhs is plotted as lhs - rhs == 0.
  args = varargin;
  if ~isempty(args) && isa(args{1}, 'sym') ...
      && logical(sym_backend().helper.is_relational(toPy(args{1})))
    args{1} = lhs(args{1}) - rhs(args{1});
  end
  args = symToHandleArgs(args);
  if nargout == 0
    fimplicit(args{:});
  else
    [varargout{1:nargout}] = fimplicit(args{:});
  end
end
%=============================================================================
