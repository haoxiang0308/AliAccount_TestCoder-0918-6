%% OTP Application Supervision Tree
%% This module demonstrates a basic OTP application with supervisor and worker

-module(iirjhcvdfe).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor specification
-export([supervisor_spec/0]).

%% Simple worker for the supervision tree
-export([simple_worker/0]).

%% Main application start
start(_StartType, _StartArgs) ->
    supervisor:start_link({local, iirjhcvdfe_sup}, ?MODULE, []).

%% Main application stop
stop(_State) ->
    ok.

%% Supervisor specification for the application
supervisor_spec() ->
    ChildSpec = #{id => simple_worker,
                  start => {?MODULE, simple_worker, []},
                  restart => permanent,
                  shutdown => 5000,
                  type => worker,
                  modules => [?MODULE]},
    Procs = [ChildSpec],
    {ok, {{one_for_one, 1, 5}, Procs}}.

%% Simple worker process
simple_worker() ->
    Pid = spawn(fun() ->
        io:format("Simple worker started~n"),
        worker_loop()
    end),
    {ok, Pid}.

%% Worker loop
worker_loop() ->
    receive
        stop ->
            io:format("Simple worker stopping~n"),
            ok;
        _Msg ->
            worker_loop()
    end.