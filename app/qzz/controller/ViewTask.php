<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\Request;
use think\facade\View;


class ViewTask
{
    public function index()
    {
        // 判断是否为 Ajax 请求
        if (request()->isAjax()) {
            $param = get_params();  // 获取请求参数
            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID

            // 设置查询条件
            $where = [
                ['is_deleted', '=', 0],  // 仅查询未删除任务
                ['assigned_to', '=', $param['user_id']]  // 仅查询分配给当前用户的任务
            ];

            // 如果存在搜索关键词，添加到查询条件
            if (!empty($param['keywords'])) {
                $where[] = ['title', 'like', '%' . $param['keywords'] . '%']; // 关键词模糊搜索
            }

            // 设置分页条数
            $rows = $param['limit'] ?? get_config('app.page_size');  // 如果 `limit` 参数为空，则使用默认分页大小

            // 查询任务数据并关联 admin 表以获取创建者昵称
            $list = Db::name('tasks')
                ->alias('t')  // 为 cms_tasks 表设置别名
                ->join('admin a', 't.created_by = a.id')  // 关联 admin 表以获取昵称
                ->where($where)
                ->field('t.id, t.title, a.nickname as created_by_nickname, t.due_date, t.status, t.created_at')
                ->paginate($rows);

            // 返回 JSON 数据
            return json(table_assign(0, '', $list));
        } else {
            // 非 Ajax 请求时返回视图
            return view();
        }
    }

    // 查看任务详情
    public function details()
    {
        $param = get_params();  // 获取请求参数
        $taskId = $param['id'];  // 任务 ID

        // 查询任务详细信息
        $task = Db::name('tasks')
            ->where('id', $taskId)
            ->where('is_deleted', 0)  // 确保任务未被删除
            ->find();

        if ($task) {
            return json(['code' => 0, 'data' => $task]);  // 返回任务信息
        } else {
            return json(['code' => 1, 'message' => '任务不存在或已被删除']);
        }
    }

    // 完成任务按钮
    public function updateStatus(Request $request)
    {
        $id = $request::param('id');
        $status = $request::param('status');

        // 更新数据库
        $result = Db::table('cms_tasks')
            ->where('id', $id)
            ->update(['status' => $status]);

        if ($result) {
            return json(['success' => true]);
        } else {
            return json(['success' => false]);
        }
    }


}