%% OTP Application Supervision Tree
%% 
%% This file describes a complete OTP application supervision tree.
%% The application follows the OTP design principles with:
%% 
%% 1. Application callback module (my_app_app)
%%    - Defines the application's entry point
%%    - Starts the top-level supervisor
%% 
%% 2. Top-level supervisor (my_app_sup)
%%    - Uses a one_for_one restart strategy
%%    - Supervises worker processes
%%    - Defines child specifications
%% 
%% 3. Worker process (my_worker)
%%    - Implements the gen_server behavior
%%    - Performs the actual work of the application
%%    - Handles messages and maintains state
%% 
%% The supervision tree structure:
%% 
%%                    my_app_sup (supervisor)
%%                         |
%%                    my_worker (gen_server)
%% 
%% This design provides fault tolerance as the supervisor will
%% automatically restart the worker process if it crashes.
%% 
%% To compile and run this application:
%% 
%% 1. Compile the modules:
%%    erlc my_app_app.erl my_app_sup.erl my_worker.erl
%% 
%% 2. Create the application resource file (my_app.app)
%% 
%% 3. Start the Erlang node with the application in the code path
%% 
%% 4. Start the application:
%%    application:start(my_app).
%% 
%% The supervision tree will then be running with the supervisor
%% monitoring the worker process according to the defined restart strategy.