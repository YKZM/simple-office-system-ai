<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\View;
use think\Log;


class ReleaseTask
{
    public function index()
    {
        if (request()->isAjax()) {
            $param = get_params();
            $param['created_by'] = get_login_admin('id');
            $where[] = ['is_deleted', '=', 0]; // 未删除才能被查询到
//            $where[] = ['created_by', '=', $param['created_by']];// 查询 id为当前登录
            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];


            $list = Db::name('tasks')
                ->alias('t') // 为 tasks 表起个别名
                ->join('admin a1', 't.created_by = a1.id', 'LEFT') // 联接 admin 表获取创建者的 nickname
                ->join('admin a2', 't.assigned_to = a2.id', 'LEFT') // 联接 admin 表获取发布对象的 nickname
                ->where($where)
                ->field('t.*, a1.nickname as created_name, a2.nickname as assigned_nickname') // 选择需要的字段
                ->paginate($rows);


            return table_assign(0, '', $list);
        } else {
            return view();
        }
    }

    // 按时间区查询
    public function data()
    {
        if (request()->isAjax()) {
            $param = get_params();
            $param['created_by'] = get_login_admin('id');
            $where[] = ['is_deleted', '=', 0]; // 未删除才能被查询到
//            $where[] = ['created_by', '=', $param['created_by']];// 查询 id为当前登录
            if (!empty($param['keywords'])) {
                $where[] = ['name', 'like', '%' . $param['keywords'] . '%'];
            }

            if (!empty($param['start']) && !empty($param['end'])) {
                // 将 Unix 时间戳转换为 datetime 格式的字符串
                $start_datetime = date('Y-m-d H:i:s', strtotime($param['start']));
                $end_datetime = date('Y-m-d H:i:s', strtotime($param['end']));
                $where[] = ['created_at', '>=', $start_datetime];
                $where[] = ['created_at', '<=', $end_datetime];
            }

            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];

            $data = Db::name('tasks')
                ->alias('t') // 为 tasks 表起个别名
                ->join('admin a', 't.created_by = a.id', 'LEFT') // 联接 admin 表
                ->where($where)
                ->field('t.*, a.nickname as created_name') // 选择需要的字段
                ->paginate($rows);
            return table_assign(0, '', $data);
        } else {
            return view();
        }
    }



    public function add()
    {
        if (request()->isAjax()) {

            // 接收前端传递的 JSON 数据
            $data = input('post.');
            (int)$employeeIds = input('post.employeeIds/a'); // 使用数组接收

            $param['user_id'] = get_login_admin('id');

            $due_date = $data['due_date'];
            $dates = explode(' - ', $due_date);
            $end_date = $dates[1];


            // 遍历每个员工ID，为每个员工创建一个任务

            foreach ($employeeIds as $employeeId) {

                // 执行插入操作
                $result = Db::name('tasks')->insert([
                    'title' => $data['title'],
                    'description' => $data['description'],
                    'assigned_to' => $employeeId,          // 各自的员工 ID
                    'created_by' => $param['user_id'],
                    'created_at' => date('Y-m-d H:i:s'),
                    'due_date' => $end_date,
                    'status' => 'in_progress',
                    'is_deleted' => '0'
                ]);
            }

            return json(['code' => "0", 'msg' => '发布成功']);


        } else {
            //根据需要添加其它操作，
            // View::assign('？', ？);  //向前台传送数据
            return view();
        }
    }


    // 发送头像
    public function release()
    {
        $employees = Db::name('admin')
            ->where('job_title', 'employee')
            ->field('id, thumb, username')
            ->select();

        View::assign('employees', $employees);

        return view('release_task/release');
    }





}