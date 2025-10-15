%% @doc OTP Application Supervisor Tree Example
%% This module demonstrates a complete OTP application structure with:
%% - Application behavior implementation
%% - Supervisor behavior implementation with child specifications
%% - A sample gen_server worker process

-module(otp_supervisor_tree).
-export([start_app/0, stop_app/0]).

%% @doc Start the OTP application
start_app() ->
    application:ensure_all_started(my_app).

%% @doc Stop the OTP application
stop_app() ->
    application:stop(my_app).

%% Below are the complete OTP application components:

%% Application Callback Module: my_app_app.erl
%%
%% -module(my_app_app).
%% -behaviour(application).
%% 
%% -export([start/2, stop/1]).
%% 
%% start(_StartType, _StartArgs) ->
%%     my_app_sup:start_link().
%% 
%% stop(_State) ->
%%     ok.

%% Supervisor Module: my_app_sup.erl
%%
%% -module(my_app_sup).
%% -behaviour(supervisor).
%% 
%% -export([start_link/0]).
%% -export([init/1]).
%% 
%% start_link() ->
%%     supervisor:start_link({local, ?MODULE}, ?MODULE, []).
%% 
%% init(_Args) ->
%%     SupFlags = #{strategy => one_for_one,
%%                  intensity => 1,
%%                  period => 5},
%%     
%%     ChildSpecs = [
%%         #{id => my_worker,
%%           start => {my_worker, start_link, []},
%%           restart => permanent,
%%           shutdown => 5000,
%%           type => worker,
%%           modules => [my_worker]}
%%     ],
%%     
%%     {ok, {SupFlags, ChildSpecs}}.

%% Worker Module: my_worker.erl
%%
%% -module(my_worker).
%% -behaviour(gen_server).
%% 
%% -export([start_link/0]).
%% -export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).
%% 
%% start_link() ->
%%     gen_server:start_link(?MODULE, [], []).
%% 
%% init(_Args) ->
%%     {ok, #{}}.
%% 
%% handle_call(_Request, _From, State) ->
%%     {reply, ok, State}.
%% 
%% handle_cast(_Msg, State) ->
%%     {noreply, State}.
%% 
%% handle_info(_Info, State) ->
%%     {noreply, State}.
%% 
%% terminate(_Reason, _State) ->
%%     ok.
%% 
%% code_change(_OldVsn, State, _Extra) ->
%%     {ok, State}.
