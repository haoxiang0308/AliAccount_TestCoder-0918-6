%% OTP Application Supervisor Tree
%% This file contains the main components of an OTP application with supervisor and worker

-module(otp_sup_tree_e32bfb6a).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([init/1]).

%% API
-export([start_link/0]).

start(StartType, StartArgs) ->
    start_link().

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ExampleWorker = #{id => example_worker,
                      start => {example_worker, start_link, []},
                      restart => permanent,
                      shutdown => 5000,
                      type => worker,
                      modules => [example_worker]},
    
    % Return supervisor specification
    {ok, {{one_for_one, 5, 10}, [ExampleWorker]}}.

stop(_State) ->
    ok.

%% Example worker module implementation
-module(example_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.