%% OTP Application Supervision Tree
%%
%% This module demonstrates the structure of an OTP supervision tree.
%% The supervision tree consists of:
%% 1. An application module (otp_app_example)
%% 2. A supervisor module (otp_supervisor_example) 
%% 3. One or more worker modules (example_worker)
%%
%% The supervisor uses a one_for_one restart strategy, meaning if a child process
%% terminates, only that process will be restarted.

-module(supervision_tree_1761287912).
-export([start/0, tree_structure/0]).

%% Function to start the OTP application
start() ->
    % Start the application
    application:ensure_started(otp_app_example).

%% Function that describes the supervision tree structure
tree_structure() ->
    io:format("Supervision Tree Structure:~n"),
    io:format("=============================~n"),
    io:format("Application: otp_app_example~n"),
    io:format("  \\- Supervisor: otp_supervisor_example (one_for_one)~n"),
    io:format("     \\- Worker: example_worker (gen_server)~n"),
    io:format("~nSupervision Strategy: one_for_one~n"),
    io:format("Max Restart Intensity: 1~n"),
    io:format("Restart Period: 5 seconds~n").

%% Example of how to check the status of the supervision tree
status() ->
    case whereis(otp_supervisor_example) of
        Pid when is_pid(Pid) ->
            Children = supervisor:which_children(otp_supervisor_example),
            io:format("Supervisor PID: ~p~n", [Pid]),
            io:format("Children: ~p~n", [Children]);
        undefined ->
            io:format("Supervisor is not running~n")
    end.