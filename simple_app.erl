-module(simple_app).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Start the application
start(_StartType, _StartArgs) ->
    simple_supervisor:start_link([]).

%% Stop the application
stop(_State) ->
    ok.