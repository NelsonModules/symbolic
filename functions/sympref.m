%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function varargout = sympref(name, value)
  % SYMPREF  Get or set symbolic preferences.
  %   sympref                       return all preferences as a struct
  %   old = sympref(name)           return a preference value
  %   old = sympref(name, value)    set a preference, returning the old value
  %   sympref('default')            reset all preferences
  %
  %   Supported names: 'FloatingPointOutput', 'AbbreviateOutput', and
  %   'backend' ('sympy' by default, 'symengine' or 'auto' to use the
  %   SymEngine accelerator for hot operations when it is available).
  persistent prefs
  if isempty(prefs)
    prefs = defaultPrefs();
  end
  if nargin == 0
    varargout{1} = prefs;
    return;
  end
  name = char(name);
  if strcmpi(name, 'default')
    prefs = defaultPrefs();
    return;
  end
  fn = fieldnames(prefs);
  idx = find(strcmpi(fn, name), 1);
  if isempty(idx)
    error('symbolic:sympref:unknown', 'Unknown preference: %s', name);
  end
  key = fn{idx};
  old = prefs.(key);
  if nargin >= 2
    prefs.(key) = value;
  end
  varargout{1} = old;
end
%=============================================================================
function p = defaultPrefs()
  p = struct('FloatingPointOutput', false, ...
    'AbbreviateOutput', true, 'backend', 'sympy');
end
%=============================================================================
