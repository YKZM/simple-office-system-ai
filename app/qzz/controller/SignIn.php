<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\View;


class SignIn
{
    public function index()
    {
        if (request()->isAjax()) {
            $param = get_params();
            $param['user_id'] = get_login_admin('id');
            $where[] = ['is_deleted', '=', 0]; // 未删除才能被查询到
            $where[] = ['user_id', '=', $param['user_id']];// 查询 id为当前登录
            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];


            $list = Db::name('attendance_records')
                ->where($where)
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
            $param['user_id'] = get_login_admin('id');
            $where[] = ['is_deleted', '=', 0]; // 未删除才能被查询到
            $where[] = ['user_id', '=', $param['user_id']];// 查询 id为当前登录
            if (!empty($param['keywords'])) {
                $where[] = ['name', 'like', '%' . $param['keywords'] . '%'];
            }

            if (!empty($param['start']) && !empty($param['end'])) {
                // 将 Unix 时间戳转换为 datetime 格式的字符串
                $start_datetime = date('Y-m-d H:i:s', strtotime($param['start']));
                $end_datetime = date('Y-m-d H:i:s', strtotime($param['end']));
                $where[] = ['check_in_time', '>=', $start_datetime];
                $where[] = ['check_out_time', '<=', $end_datetime];
            }

            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];

            $data = Db::name('attendance_records')
                ->where($where)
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
            $param['user_id'] = get_login_admin('id');

            // 防止重复签到验证
            $checkInTime = $data['check_in_time'];
            // 计算时间范围：checkInTime 前后一小时  // 防止重复签到验证
            $oneHourBefore = date('Y-m-d H:i:s', strtotime($checkInTime . ' -1 hour'));
            $oneHourAfter = date('Y-m-d H:i:s', strtotime($checkInTime . ' +1 hour'));

            // 是否迟到
            //  9点上班  签到时间为8 - 10 ；    9 - 10 认为迟到
            $param['is_late'] = 1;
            $today = date('Y-m-d'); // 获取当前日期，格式为YYYY-MM-DD
            $comparison_time = $today . ' 9:00'; // 拼接成完整的日期时间
            if (strtotime($data['check_in_time']) < strtotime($comparison_time)) {
                $param['is_late'] = 0;
            }


            // 查询数据库，检查该用户在该时间范围内是否已经签到
            $existingRecord = Db::name('attendance_records')
                ->where('user_id', $param['user_id'])
                ->where('check_in_time', '>=', $oneHourBefore)
                ->where('check_in_time', '<=', $oneHourAfter)
                ->where('is_deleted', 0)
                ->find();

            if (!empty($existingRecord)) {
                return json(['code' => "1", 'msg' => '您已签到，不能重复签到']);
            }

            // 使用数据库查询构造器插入数据到 attendance_records 表
            Db::name('attendance_records')->insert([
                'user_id' => $param['user_id'],
                'check_in_time' => $data['check_in_time'],
                'created_at' => $data['created_at'],
                'is_deleted' => $data['is_deleted'],
                'is_late' => $param['is_late']
            ]);

            if ($param['is_late'] == 1) {
                return json(['code' => "2", 'msg' => '签到成功，但您已迟到']);
            }

            return json(['code' => "0", 'msg' => '签到成功']);


        } else {
            //根据需要添加其它操作，
            // View::assign('？', ？);  //向前台传送数据
            return view();
        }
    }

    public function edit()
    {
        if (request()->isAjax()) {
            // 数据保存代码 ...
            return to_assign();
        } else {
            //根据需要添加其它操作，
            // View::assign('？', ？);  //向前台传送数据
            return view();
        }
    }

    public function delete()
    {
        $id = get_params('id');         //获得前台传来的删除id
        Db::name('表名')->delete($id);  //此处是按主键删除
        return to_assign();
    }


}