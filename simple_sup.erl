-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0, init/1]).

%% 启动监督者
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% 监督者初始化
init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        % 示例：添加一个工作进程
        #{id => worker1,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]},
        % 示例：添加一个gen_server
        #{id => my_server,
          start => {my_gen_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_gen_server]}
    ],
    % 监督策略
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.