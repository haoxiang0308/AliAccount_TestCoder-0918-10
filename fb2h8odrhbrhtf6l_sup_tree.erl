%% OTP Application Supervisor Tree
%% This module represents the supervision tree for the example application

-module(fb2h8odrhbrhtf6l_sup_tree).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% Start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor initialization
%% The supervision tree includes:
%% - A top-level supervisor that manages worker processes
%% - Two worker processes (my_worker1 and my_worker2) that are supervised
%% - The supervisor uses a one_for_one restart strategy
init([]) ->
    % Supervisor flags
    % - one_for_one: if a child process terminates, only that process is restarted
    % - Max restarts: 1000 restarts allowed within MaxTime seconds
    % - Max time: 3600 seconds (1 hour)
    SupFlags = #{strategy => one_for_one,
                 intensity => 1000,
                 period => 3600},

    % Child specifications for the worker processes
    ChildSpecs = [
        % First worker process
        #{id => my_worker1,
          start => {my_worker, start_link, [worker1]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]},
        
        % Second worker process
        #{id => my_worker2,
          start => {my_worker, start_link, [worker2]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]}
    ],

    % Return the supervisor specification
    {ok, {SupFlags, ChildSpecs}}.

%% The supervision tree structure:
%%
%%                    my_app_sup (supervisor)
%%                         |
%%        +----------------+----------------+
%%        |                                |
%%   my_worker1                      my_worker2
%%   (gen_server)                    (gen_server)
%%
%% This is a one_for_one supervision strategy, meaning if one worker
%% crashes, only that specific worker will be restarted by the supervisor.