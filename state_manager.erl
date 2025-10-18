-module(state_manager).
-export([start_server/1, save_to_random_file/0, get_random_filename/0]).

%% Function to start the state server
start_server(InitialData) ->
    simple_state_server:start_link(InitialData).

%% Function to save the server module to a file with a random name
save_to_random_file() ->
    RandomName = get_random_filename(),
    FileName = RandomName ++ ".erl",
    {ok, Source} = file:read_file("simple_state_server.erl"),
    file:write_file(FileName, Source),
    io:format("Saved gen_server module to ~s~n", [FileName]),
    {ok, FileName}.

%% Function to generate a random filename
get_random_filename() ->
    Characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789",
    Length = 10,
    RandomString = lists:map(
        fun(_) -> 
            Index = rand:uniform(length(Characters)),
            lists:nth(Index, Characters)
        end,
        lists:seq(1, Length)
    ),
    "random_server_" ++ RandomString.