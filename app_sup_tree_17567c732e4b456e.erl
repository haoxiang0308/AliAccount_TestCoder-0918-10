%% Supervision tree for an OTP application
%% Generated with random name: app_sup_tree_17567c732e4b456e.erl

-module(app_sup_tree_17567c732e4b456e).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Start the application
start(_StartType, _StartArgs) ->
    app_sup_tree_sup:start_link().

%% Stop the application
stop(_State) ->
    ok.

%% Supervisor module for the supervision tree
-module(app_sup_tree_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor init callback - this defines the supervision tree
init(_Args) ->
    RestartStrategy = one_for_one,
    MaxRestarts = 5,
    MaxTime = 60,
    
    ChildSpecs = [
        #{id => worker_1,
          start => {app_sup_tree_worker, start_link, [worker_1]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [app_sup_tree_worker]},
        #{id => worker_2,
          start => {app_sup_tree_worker, start_link, [worker_2]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [app_sup_tree_worker]}
    ],
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.

%% Worker module
-module(app_sup_tree_worker).
-behaviour(gen_server).

%% API
-export([start_link/1]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% Start the worker
start_link(Name) ->
    gen_server:start_link(?MODULE, Name, []).

%% Gen Server callbacks
init(Name) ->
    {ok, Name}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.