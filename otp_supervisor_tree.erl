-module(otp_supervisor_tree).
-behaviour(application).
-behaviour(supervisor).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor.
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% Application callbacks
%% ===================================================================

start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================

init([]) ->
    % Define child processes
    ChildSpecs = [
        ?CHILD(my_worker, worker),
        ?CHILD(my_gen_server, worker),
        ?CHILD(my_supervisor, supervisor)
    ],
    
    % Define supervision strategy
    SupFlags = #{
        strategy => one_for_one,
        intensity => 1,
        period => 5
    },
    
    {ok, {SupFlags, ChildSpecs}}.


%% Example worker module
-module(my_worker).
-behaviour(gen_server).

-export([start_link/0, init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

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


%% Example gen_server module
-module(my_gen_server).
-behaviour(gen_server).

-export([start_link/0, init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{counter => 0}}.

handle_call(get_counter, _From, State) ->
    Counter = maps:get(counter, State),
    {reply, Counter, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast({increment, Value}, State) ->
    Counter = maps:get(counter, State),
    NewState = State#{counter => Counter + Value},
    {noreply, NewState};
handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.


%% Example supervisor module
-module(my_supervisor).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link(?MODULE, []).

init([]) ->
    ChildSpecs = [
        ?CHILD(another_worker, worker)
    ],
    
    SupFlags = #{
        strategy => one_for_one,
        intensity => 1,
        period => 5
    },
    
    {ok, {SupFlags, ChildSpecs}}.


%% Another worker for the nested supervisor
-module(another_worker).
-behaviour(gen_server).

-export([start_link/0, init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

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