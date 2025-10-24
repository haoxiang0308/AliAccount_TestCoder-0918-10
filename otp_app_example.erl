-module(otp_app_example).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    % Start the supervisor
    otp_supervisor_example:start_link().

stop(_State) ->
    ok.