%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the nelson-symbolic module.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
function args = symToHandleArgs(inargs)
  % SYMTOHANDLEARGS  Replace each sym argument by an anonymous function handle.
  %   Non-symbolic arguments (ranges, option strings, numbers) are left as-is.
  args = inargs;
  for k = 1:numel(args)
    if isa(args{k}, 'sym')
      args{k} = matlabFunction(args{k});
    end
  end
end
%=============================================================================
