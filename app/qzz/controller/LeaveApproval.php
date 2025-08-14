<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\Request;
use think\facade\View;


class LeaveApproval
{
    public function index()
    {
        // 判断是否为 Ajax 请求
        if (request()->isAjax()) {
            $param = get_params();  // 获取请求参数
            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID

            // 设置查询条件
            $where = [
                ['lr.is_deleted', '=', 0]  // 仅查询未删除任务
            ];

            // 如果传递了 employeeName 参数，通过 admin 表查找对应的 user_id
            if (!empty($param['employeeName'])) {
                // 查找 admin 表中对应的 user_id
                $adminUser = Db::name('admin')
                    ->where('nickname', '=', $param['employeeName'])
                    ->value('id'); // 获取 admin 表中对应的 user_id

                if ($adminUser) {
                    $where[] = ['lr.user_id', '=', $adminUser]; // 确保 lr.user_id 与找到的 adminUser 一致
                } else {
                    // 如果找不到匹配的 adminUser，直接返回空结果
                    return json([
                        'code' => 0,
                        'message' => '未找到匹配的员工名称',
                        'data' => [] // 这里的 data 为空数组
                    ]);

                }
            }

            // 如果传递了 status 参数，过滤未审批的记录
            if (isset($param['status']) && $param['status'] == 1) {
                $where[] = ['lr.status', '=', 1]; // 仅显示未审批的记录
            }

            // 设置分页条数
            $rows = $param['limit'] ?? get_config('app.page_size');  // 如果 `limit` 参数为空，则使用默认分页大小

            // 查询任务数据并关联 admin 表以获取创建者昵称
            $list = Db::name('leave_records')
                ->alias('lr')
                ->leftJoin('admin a', 'lr.user_id = a.id')  // 使用 user_id 关联 admin 表
                ->field('lr.*, a.nickname as employee_name')
                ->where($where)
                ->paginate($rows);



            // 返回 JSON 数据
            return json(table_assign(0, '', $list));

        } else {
            // 非 Ajax 请求时返回视图
            return view();
        }
    }



    // 查看任务详情
    public function reason()
    {
        $param = get_params();  // 获取请求参数
        $taskId = $param['id'];  // 任务 ID

        // 查询任务详细信息
        $task = Db::name('leave_records')
            ->where('id', $taskId)
            ->where('is_deleted', 0)  // 确保任务未被删除
            ->find();

        if ($task) {
            return json(['code' => 0, 'data' => $task]);  // 返回任务信息
        } else {
            return json(['code' => 1, 'message' => '原因不存在或已被删除']);
        }
    }

    // 查看任务详情
    public function approval()
    {
        $param = get_params(); // 获取请求参数
        $taskId = $param['id'];
        $status = $param['status'];
        $approvalId = get_login_admin('id'); // 获取审批人 ID
        $approvalTime = date('Y-m-d H:i:s'); // 获取当前时间作为审批时间

        // 检查任务是否存在
        $task = Db::name('leave_records')
            ->where('id', $taskId)
            ->where('is_deleted', 0)
            ->find();

        if (!$task) {
            return json(['error' => false, 'message' => '任务不存在或已被删除']);
        }

        // 更新任务状态
        $result = Db::name('leave_records')
            ->where('id', $taskId)
            ->update([
                'status' => $status,
                'approved_by' => $approvalId,
                'approved_at' => $approvalTime
            ]);

        if ($result) {
            return json(['success' => true, 'message' => '状态更新成功']);
        } else {
            return json(['success' => false, 'message' => '状态更新失败']);
        }
    }





}