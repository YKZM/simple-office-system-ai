<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\View;


class Trip
{
    public function index()
    {
        if (request()->isAjax()) {
            $param = get_params();
            $param['user_id'] = get_login_admin('id');

            // 直接查询用户信息
            $user = Db::name('admin')
                ->where('id', $param['user_id'])
                ->find();

            // 直接获取姓名
            $userName = $user['nickname']; // 表中 姓名 的列名

            return table_assign(0, '', $userName);
        } else {
            // 返回视图并传递用户名
            $userId = get_login_admin('id');
            $user = Db::name('admin')
                ->where('id', $userId)
                ->find();
            $userName = $user['nickname']; // 直接获取昵称

            // 查询 trip_records 表中的 字段
            $leaveRecord = Db::name('trip_records')
                ->where('user_id', $userId)
                ->where('finish', 0)  // 确保 流程未结束
                ->find();

            // 切分地址 字符串 用 - 分割  分成前后两个
            // 获取目的地字符串，如果为空则设置为空字符串
            $destination = $leaveRecord['destination'] ?? null;
            // 如果 destination 为 null，则将 $destination_province 和 $destination_city 都设置为 null
            if ($destination == null) {
                $destination_province = null;
                $destination_city = null;
            } else {
                list($destination_province, $destination_city) = explode('-', $destination);
            }

            // 将用户姓名、状态及其他信息传递到视图
            return view('', [
                'userName' => $userName,
                'employeeStatus' => $leaveRecord['employee_status'] ?? '',
                'destination' => $leaveRecord['destination'] ?? '',// 出差地址

                'destination_province' => $destination_province ?? '',
                'destination_city' => $destination_city ?? '',

                'purpose' => $leaveRecord['purpose'] ?? '',
                'startDate' => $leaveRecord['start_date'] ?? '',
                'endDate' => $leaveRecord['end_date'] ?? '',
                'status' => $leaveRecord['status'] ?? '',
            ]);

        }
    }


    public function add()
    {
        if (request()->isAjax()) {
            // 接收前端传递的数据
            $data = input('post.');
            $param['user_id'] = get_login_admin('id');


            // 处理传来的时间范围
            $timeRange = $data['leave_date']; // 格式: "2024-10-19 00:00:00 - 2024-11-19 23:59:59"
            list($startDate, $endDate) = explode(' - ', $timeRange);

            // 处理出差目的地
            $destination_province = $data['province'];
            $destination_city = $data['city'];
            $destination = $destination_province . '-' . $destination_city;


            // 获取当前时间
            $nowTime = date('Y-m-d H:i:s');

            // 组装插入数据
            $insertData = [
                'user_id' => $param['user_id'],
                'destination' => $destination,
                'start_date' => date('Y-m-d', strtotime($startDate)), // 处理开始日期
                'end_date' => date('Y-m-d', strtotime($endDate)), // 假设结束日期与开始日期相同
                'created_at' => $nowTime,
                'is_deleted' => 0,
                'status' => 1,
                'employee_status' => 1,
                'finish' => 0,
                'purpose' => $data['purpose'],
            ];


            // 将数据插入到数据库
            Db::name('trip_records')->insert($insertData);

            return json(['code' => 0, 'msg' => '请假申请已提交！']);
        } else {
            return view();
        }
    }

    // 查看请假状态的处理方法
    public function checkStatus()
    {
        $userId = get_login_admin('id');
        $applications = Db::name('trip_records')
            ->where('user_id', $userId)
            ->where('finish', 0)  // 确保 流程未结束
            ->select();

        return json(['code' => 0, 'data' => $applications]);
    }




    public function process()
    {
        // 从数据库中获取请假记录
        $userId = get_login_admin('id');
        // 查询 leave_records 表中的 employee_status 和其他相关字段
        $leaveRecord = Db::name('trip_records')
            ->where('user_id', $userId)
            ->where('finish', 0)  // 确保 流程未结束
            ->find();

        $approvedById = $leaveRecord['approved_by'] ?? ''; // 获取审批人ID
        $approvedName = Db::name('admin')
            ->where('id', $approvedById)
            ->value('nickname'); // 查找nickname

        // 将用户姓名、状态及其他信息传递到视图
        return view('trip/process', [
            'employeeStatus' => $leaveRecord['employee_status'] ?? '',  // 员工状态
            'approvedName' => $approvedName, // 审批人
            'approvedAt' => $leaveRecord['approved_at'] ?? '',  // 审批时间
            'status' => $leaveRecord['status'] ?? '',  // 审批状态
            'createdAt' => $leaveRecord['created_at'] ?? '',  // 提交时间
        ]);
    }


    // 销差
    public function cancelTrip()
    {
        $param['user_id'] = get_login_admin('id');

        // 更新请假记录的 employee_status 为 2（已销假）
        $affectedRows = DB::table('cms_trip_records')
            ->where('user_id', $param['user_id'])
            ->where('employee_status', 1) // 确保 出差中
            ->where('is_deleted', 0) // 确保未删除
            ->update([
                'employee_status' => 2,
                'finish' => 1, // 销假后流程结束
            ]);



        if ($affectedRows > 0) {
            return json(['success' => true, 'message' => '销差成功']);
        } else {
            return json(['error' => false, 'message' => '销差失败，记录未找到或已销差']);
        }
    }



}
