%% OTP Application Supervisor Tree
%% Randomly generated file containing a complete OTP supervision tree

-module(otp_supervisor_1760813523).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% Start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor initialization
init([]) ->
    % Define a child specification for our worker process
    ChildSpec = {
        simple_worker, 
        {simple_worker, start_link, []},
        permanent, 
        5000, 
        worker, 
        [simple_worker]
    },
    
    % Return the supervisor specification
    % one_for_one: if a child process dies, only that process is restarted
    % 5: maximum restart frequency (5 restarts)
    % 10: time period in seconds (within which the 5 restarts count)
    {ok, { {one_for_one, 5, 10}, [ChildSpec]} }.