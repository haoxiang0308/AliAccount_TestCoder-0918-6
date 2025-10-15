%% OTP Application Supervision Tree
%%
%% Application: simple_app
%% Description: A simple OTP application with a supervisor and worker
%%
%% Supervision Tree:
%% 
%% simple_app_app (application)
%% └── simple_app_sup (supervisor)
%%     └── example_worker (gen_server worker)
%%
%% The supervision strategy is 'one_for_one', meaning if a child process
%% terminates, only that process will be restarted.
%%
%% Child Specifications:
%% - ID: example_worker
%% - Start function: example_worker:start_link([])
%% - Restart: permanent (always restart)
%% - Shutdown: 5000ms (wait up to 5 seconds for graceful shutdown)
%% - Type: worker (gen_server)
%% - Modules: [example_worker]
%%
%% Supervisor Specifications:
%% - Strategy: one_for_one
%% - Intensity: 1 (max 1 restart in the period)
%% - Period: 5 seconds (time window for restarts)
%%
%% This is a basic OTP application structure following OTP design principles.
-module(otp_supervision_tree_7429).
-export([info/0]).

info() ->
    io:format("OTP Supervision Tree Structure:~n"),
    io:format("Application: simple_app~n"),
    io:format("└── Supervisor: simple_app_sup (one_for_one)~n"),
    io:format("    └── Worker: example_worker (gen_server)~n").

%% End of supervision tree description