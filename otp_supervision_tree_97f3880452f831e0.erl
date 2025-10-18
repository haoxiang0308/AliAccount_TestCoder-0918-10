%% @doc OTP Supervision Tree Example
%% This module demonstrates a complete OTP supervision tree with:
%% - Application behaviour
%% - Supervisor behaviour 
%% - Gen_server worker process
-module(otp_supervision_tree_97f3880452f831e0).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/0, get_worker_pid/0]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    otp_sup_tree_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% API functions
%%====================================================================

start_worker() ->
    supervisor:start_child(otp_sup_tree_sup, []).

get_worker_pid() ->
    case supervisor:get_childspec(otp_sup_tree_sup, worker1) of
        {ok, ChildSpec} ->
            {_, Pid, _, _} = ChildSpec,
            Pid;
        _ ->
            undefined
    end.

%%====================================================================
%% Internal functions
%%====================================================================

%%--------------------------------------------------------------------
%% Supervisor Module
%%--------------------------------------------------------------------
-module(otp_sup_tree_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},

    ChildSpecs = [
        #{id => worker1,
          start => {otp_sup_tree_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_sup_tree_worker]}
    ],
    
    {ok, {SupFlags, ChildSpecs}}.

%%--------------------------------------------------------------------
%% Worker Gen Server Module
%%--------------------------------------------------------------------
-module(otp_sup_tree_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, ping/1, stop/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-define(SERVER, ?MODULE).
-define(TIMEOUT, 5000).

-record(state, {name = "default_worker"}).

%%====================================================================
%% API
%%====================================================================

start_link() ->
    gen_server:start_link(?MODULE, [], []).

ping(Pid) ->
    gen_server:call(Pid, ping, ?TIMEOUT).

stop(Pid) ->
    gen_server:call(Pid, stop, ?TIMEOUT).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    process_flag(trap_exit, true),
    {ok, #state{}}.

handle_call(ping, _From, State) ->
    {reply, {pong, self()}, State};
handle_call(stop, _From, State) ->
    {stop, normal, ok, State};
handle_call(_Request, _From, State) ->
    {reply, {error, unknown_call}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    io:format("Worker ~p terminating~n", [self()]),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%%====================================================================
%% Internal functions
%%====================================================================