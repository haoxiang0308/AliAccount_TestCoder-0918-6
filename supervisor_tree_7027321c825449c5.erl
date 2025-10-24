%% OTP Application Supervisor Tree Definition
%% This file defines the complete supervision tree for the OTP application

-module(supervisor_tree_7027321c825449c5).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define the child specifications for the supervision tree
    ChildSpecs = [
        % First worker process
        #{id => my_worker1,
          start => {my_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]},
        
        % Gen server process
        #{id => my_gen_server,
          start => {my_gen_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_gen_server]}
    ],
    
    % Define the supervision strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 5,
                 period => 10},
    
    {ok, {SupFlags, ChildSpecs}}.