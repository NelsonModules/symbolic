%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function install(varargin)
  % Install (or upgrade) SymPy and its dependencies with pip.
  %
  %   symbolic.install()                 % installs SymPy
  %   symbolic.install('--upgrade')      % passes extra flags to pip
  %
  % pip installs into the Python environment when it can. When it cannot (Python
  % under Program Files, system Python on Linux or macOS), the packages go to a
  % folder of your own, and no administrator rights are needed.
  executable = symbolic.internal.python_executable();
  flags = {};
  for k = 1:numel(varargin)
    flags{end + 1} = char(varargin{k}); %#ok<AGROW>
  end

  symbolic.internal.check_pip(executable);

  [folder, isLocal] = symbolic.internal.user_packages();
  firstMessage = '';
  if ~isLocal
    disp(_('Installing SymPy (and dependencies) ...'));
    cmd = ['"', executable, '" -m pip install sympy', joinFlags(flags)];
    [status, firstMessage] = system(cmd);
    if status == 0 && symbolic.internal.importable(executable, '')
      disp(firstMessage);
      disp(_('SymPy installed. Restart Nelson if it was already imported.'));
      return
    end
  end

  if isLocal
    if isempty(flags) && symbolic.internal.importable(executable, folder)
      disp([_('SymPy is already installed in: '), folder]);
      return
    end
    % Replacing a package that is in use would leave a mix of both versions.
    if symbolic.internal.libraries_loaded()
      error('symbolic:RestartRequired', '%s', ...
        _('SymPy is in use. Restart Nelson, then run this command before using the toolbox.'));
    end
  end

  disp(_('Installing SymPy into your own folder (this can take a few minutes) ...'));
  disp(['  ', folder]);
  % --user cannot be combined with --target; --upgrade replaces what is there.
  flags = flags(~strcmp(flags, '--user'));
  if ~any(strcmp(flags, '--upgrade'))
    flags{end + 1} = '--upgrade';
  end
  cmd = ['"', executable, '" -m pip install --target "', folder, '" sympy', joinFlags(flags)];
  [status, msg] = system(cmd);
  if status ~= 0 || ~symbolic.internal.importable(executable, folder)
    error('symbolic:InstallFailed', '%s', [_('Automatic installation of SymPy failed.'), char(10), ...
      _('Install it manually with:'), char(10), ...
      '  ', cmd, char(10), ...
      firstMessage, msg]);
  end
  disp(msg);
  disp(_('SymPy installed. Restart Nelson if it was already imported.'));
end
%=============================================================================
function text = joinFlags(flags)
  text = '';
  for k = 1:numel(flags)
    text = [text, ' ', flags{k}]; %#ok<AGROW>
  end
end
%=============================================================================
