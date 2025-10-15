-module(simple_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker - you can replace this with actual workers
        #{id => example_worker,
          start => {example_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_worker]}
    ],
    % Supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.