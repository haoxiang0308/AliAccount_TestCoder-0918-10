-module(simple_app).
-behaviour(application).

-export([start/2, stop/1]).

%% 应用启动回调
start(_StartType, _StartArgs) ->
    simple_sup:start_link().

%% 应用停止回调
stop(_State) ->
    ok.