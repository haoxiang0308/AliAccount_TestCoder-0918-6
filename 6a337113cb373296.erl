-module(supervision_tree).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        % Example: Add a simple worker process
        #{id => simple_worker,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]}
    ],
    
    % Define supervisor strategy for the supervision tree
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 100},
    
    {ok, {SupFlags, ChildSpecs}}.