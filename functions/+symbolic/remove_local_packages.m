%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function remove_local_packages()
  % Delete the packages that symbolic.install() put in your own folder.
  %
  %   symbolic.remove_local_packages()
  %
  % The Python environment itself is not touched.
  folder = [prefdir(), '/symbolic-python'];
  if ~isdir(folder)
    disp(_('There is no local Python package to remove.'));
    return
  end
  if symbolic.internal.libraries_loaded()
    error('symbolic:RestartRequired', '%s', ...
      _('SymPy is in use. Restart Nelson, then run this command before using the toolbox.'));
  end
  [status, msg] = rmdir(folder, 's');
  if ~status
    error('symbolic:RemoveFailed', '%s', [_('Could not remove the folder. Restart Nelson and try again.'), char(10), ...
      '  ', folder, char(10), msg]);
  end
  disp([_('Removed: '), folder]);
end
%=============================================================================
