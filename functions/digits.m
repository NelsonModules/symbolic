%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = digits(varargin)
  % DIGITS  Get or set the number of significant digits used by vpa.
  %   digits(d)   set the working precision to d digits
  %   d = digits  return the current precision (default 32)
  persistent currentDigits
  if isempty(currentDigits)
    currentDigits = 32;
  end
  if nargin >= 1
    value = varargin{1};
    if isa(value, 'sym')
      value = double(value);
    end
    if ~isnumeric(value) || ~isscalar(value) || value < 1
      error('symbolic:digits:invalid', 'digits expects a positive integer.');
    end
    currentDigits = double(round(value));
  end
  if nargout >= 1 || nargin == 0
    varargout{1} = currentDigits;
  end
end
%=============================================================================
