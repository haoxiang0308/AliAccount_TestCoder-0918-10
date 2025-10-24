-module(simple_supervisor).
-behaviour(supervisor).

%% API
-export([start_link/1]).

%% Supervisor callbacks
-export([init/1]).

%% Start the supervisor
start_link(Args) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, Args).

%% Supervisor init callback
init(_Args) ->
    RestartStrategy = one_for_one,
    MaxRestarts = 5,
    MaxTime = 60,
    
    ChildSpecs = [
        #{id => simple_worker,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]}
    ],
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.