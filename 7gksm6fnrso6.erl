%% OTP Application Supervisor Tree
%% Random filename as requested

-module('7gksm6fnrso6').
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        #{id => simple_worker,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]}
    ],
    % Supervisor flags
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.