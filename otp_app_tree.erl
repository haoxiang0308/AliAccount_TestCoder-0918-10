%% -*- mode: erlang -*-
%% @author Developer
%% @copyright 2023 Developer
%% @doc OTP Application with Supervisor Tree

-module(otp_app_tree).
-behaviour(application).
-behaviour(supervisor).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-export([init/1]).

%% Example worker process
-export([worker_start_link/1, worker_loop/1]).

%% Helper functions
-export([start_worker/1]).

%%----------------------------------------------------------------------
%% Application callbacks
%%----------------------------------------------------------------------

start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%%----------------------------------------------------------------------
%% Supervisor callbacks
%%----------------------------------------------------------------------

init([]) ->
    RestartStrategy = one_for_one,
    MaxRestarts = 5,
    MaxTime = 3600,
    
    ChildSpecs = [
        {worker1, 
         {otp_app_tree, worker_start_link, [worker1_data]}, 
         permanent, 
         5000, 
         worker, 
         [otp_app_tree]},
         
        {worker2, 
         {otp_app_tree, worker_start_link, [worker2_data]}, 
         permanent, 
         5000, 
         worker, 
         [otp_app_tree]}
    ],
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.

%%----------------------------------------------------------------------
%% Example worker implementation
%%----------------------------------------------------------------------

worker_start_link(Name) ->
    proc_lib:start_link(?MODULE, worker_loop, [Name]).

worker_loop(Name) ->
    process_flag(trap_exit, true),
    {ok, Pid} = gen_event:start_link({local, Name}),
    register(Name, self()),
    worker_loop(Name, Pid).

worker_loop(Name, Pid) ->
    receive
        {'EXIT', Pid, Reason} ->
            exit(Reason);
        {stop, From} ->
            gen_event:stop(Pid),
            From ! {self(), stopped},
            exit(normal);
        Message ->
            io:format("Worker ~p received message: ~p~n", [Name, Message]),
            worker_loop(Name, Pid)
    after 5000 ->
        worker_loop(Name, Pid)
    end.

%%----------------------------------------------------------------------
%% Helper function to start additional workers dynamically
%%----------------------------------------------------------------------

start_worker(Name) ->
    ChildSpec = {
        Name, 
        {otp_app_tree, worker_start_link, [Name]}, 
        temporary, 
        5000, 
        worker, 
        [otp_app_tree]
    },
    supervisor:start_child(otp_app_tree, ChildSpec).
