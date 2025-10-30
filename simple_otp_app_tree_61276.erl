%% OTP Application Supervision Tree
%% This file contains a complete OTP application structure with:
%% 1. Application callback module
%% 2. Supervisor module
%% 3. Sample worker process

-module(simple_otp_app_tree_61276).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([init/1]).

%% Gen Server worker
-behaviour(gen_server).
-export([start_link/0, init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

%% Application API
start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor API
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Worker = #{id => simple_worker,
               start => {simple_otp_app_tree_61276, start_link, []},
               restart => permanent,
               shutdown => 5000,
               type => worker,
               modules => [simple_otp_app_tree_61276]},
    Procs = [Worker],
    {ok, {{one_for_one, 1, 5}, Procs}}.

%% Gen Server implementation
start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ignored, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.