%% 文件：supervision_tree_otp_app.erl
%% 这是一个完整的OTP应用监督树示例

%% 应用程序回调模块
-module(simple_app).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    simple_sup:start_link().

stop(_State) ->
    ok.


%% 监督者模块
-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        {
            simple_worker,  % 子进程ID
            {simple_worker, start_link, []},  % 启动函数
            permanent,      % 重启策略
            5000,          % 关闭时间
            worker,        % 进程类型
            [simple_worker] % 需要重启的模块列表
        }
    ],
    % 监督策略
    SupFlags = {
        one_for_one,  % 重启策略：一个失败只重启一个
        5,            % 最大重启次数
        10            % 时间窗口（秒）
    },
    {ok, {SupFlags, ChildSpecs}}.


%% 工作者模块
-module(simple_worker).
-behaviour(gen_server).

-export([start_link/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {}).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #state{}}.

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


%% 应用资源文件内容 (作为注释)
%% {application, simple_app,
%%  [{description, "A simple OTP application with supervision tree"},
%%   {vsn, "1.0.0"},
%%   {registered, [simple_sup]},
%%   {applications, [kernel, stdlib]},
%%   {mod, {simple_app, []}},
%%   {env, []}
%%  ]}.