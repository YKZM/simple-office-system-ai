<?php

namespace app\qzz\controller;

use DateTime;
use PDO;
use think\facade\Db;
use think\facade\View;
use function Sodium\add;


class SignOut
{
//    public function index()
//    {
//        if (request()->isAjax()) {
//            $param = get_params();
//            $param['user_id'] = get_login_admin('id');
//            $where[] = ['is_deleted', '=', 0];
//            $where[] = ['user_id', '=', $param['user_id']];
//            $where[] = ['check_out_time', '<>', null]; // 过滤 NULL
//            $where[] = ['check_out_time', '>', '0000-00-00 00:00:00']; // 确保不是无效日期
//
//            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];
//
//
//            $list = Db::name('attendance_records')
//                ->where($where)
//                ->paginate($rows);
//
//            return table_assign(0, '', $list);
//        } else {
//            return view();
//        }
//    }


    public function index()
    {
        if (request()->isAjax()) {
            $param = get_params();
            $param['user_id'] = get_login_admin('id');

            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];

            $list = Db::name('attendance_records')
                ->where('is_deleted', '=', 0)
                ->where('user_id', '=', $param['user_id'])
                ->where('check_out_time', '<>', null) // 过滤 NULL
                ->where('check_out_time', '>', '0000-00-00 00:00:00') // 确保不是无效日期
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


            if (!empty($param['start']) && !empty($param['end'])) {
                // 将 Unix 时间戳转换为 datetime 格式的字符串
                $start_datetime = date('Y-m-d H:i:s', strtotime($param['start']));
                $end_datetime = date('Y-m-d H:i:s', strtotime($param['end']));
                $where[] = ['check_out_time', '>=', $start_datetime];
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

            $checkOutTime = $data['check_out_time'];


            //、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、

            // 将 check_out_time 转换为 DateTime 对象
            $checkOutDateTime = new DateTime($checkOutTime);

            // 创建两个时间区间
            $timeMinus10Hours = clone $checkOutDateTime;
            $timeMinus10Hours->modify('-16 hours');  //  24点-16h = 8点

            $timeMinus8Hours = clone $checkOutDateTime;
            $timeMinus8Hours->modify('-8 hours'); // 24点-8h = 16点

            // 格式化时间为字符串，用于 SQL 查询
            $timeMinus10HoursStr = $timeMinus10Hours->format('Y-m-d H:i:s');
            $timeMinus8HoursStr = $timeMinus8Hours->format('Y-m-d H:i:s');


//            // 测试时间格式问题  解决！！！！！！！！
//            // 将时间字符串放入一个数组
//            $response = [
//                'check_out_time' => $data['check_out_time'],
//                'timeMinus10Hours' => $timeMinus10HoursStr,
//                'timeMinus8Hours' => $timeMinus8HoursStr,
//            ];
//
//            // 返回 JSON 格式的响应
//            return json(['code' => 0, 'data' => $response]);




            // 构建 SQL 查询语句
            $sql = "SELECT id FROM cms_attendance_records 
                    WHERE check_in_time BETWEEN :timeMinus10Hours AND :timeMinus8Hours
                    AND user_id = :userId";

            $pdo = new PDO('mysql:host=localhost;dbname=myweb', 'root', '123456');

            // 准备并执行查询
            $stmt = $pdo->prepare($sql);
            $stmt->bindParam(':timeMinus10Hours', $timeMinus10HoursStr);
            $stmt->bindParam(':timeMinus8Hours', $timeMinus8HoursStr);
            $stmt->bindParam(':userId', $param['user_id']);
            $stmt->execute();

            // 获取结果
            $results = $stmt->fetchAll(PDO::FETCH_ASSOC);

            // 如果查询不到结果，返回指定的响应
            if (empty($results)) {
                return json(['code' => "2", 'msg' => '未查询到您今日签到，无法进行签退']);
            }


            // 以上成功！！！！！
            //、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、、



            // 计算加班时间
            ////////////////////////////////////////////////////////////////
            // 定义加班起始时间
            $overtimeStart = '18:20:00';
            // 获取签退时间的小时和分钟
            $checkOutHour = date('H', strtotime($checkOutTime));
            $checkOutMinute = date('i', strtotime($checkOutTime));

            // 获取加班起始时间的小时和分钟
            $overtimeStartHour = date('H', strtotime($overtimeStart));
            $overtimeStartMinute = date('i', strtotime($overtimeStart));

            // 计算加班时间
            if ($checkOutHour > $overtimeStartHour || ($checkOutHour === $overtimeStartHour && $checkOutMinute > $overtimeStartMinute)) {
                // 计算加班分钟数
                $startTime = strtotime($overtimeStart);
                $endTime = strtotime($checkOutTime);
                $overtimeMinutes = ($endTime - $startTime) / 60; // 将秒转换为分钟
                $overtimeHours = floor($overtimeMinutes / 60); // 加班小时
                $overtimeMinutes = $overtimeMinutes % 60; // 加班分钟

                $overtimeMessage = "{$overtimeHours}h{$overtimeMinutes}min";
            } else {
                $overtimeMessage = "未加班";
            }
            Db::name('attendance_records')
                ->where('id', $results[0]['id']) // 根据 ID 更新
                ->update(['overtime_hours' => $overtimeMessage]); // 更新字段
            ////////////////////////////////////////////////////////////////
            // 防止重复签到验证

            // 查询数据库，检查该用户在该时间范围内是否已经签退
            $existingRecord = Db::name('attendance_records')
                ->where('id', $results[0]['id'])
                ->where('is_deleted', 0)
                ->whereNotNull('check_out_time')
                ->find();


            if (!empty($existingRecord)) {
                return json(['code' => "1", 'msg' => '您已签退，不能重复签退']);
            }

            // 如果不存在签退记录，更新(插入) check_out_time 和 overtime_hours
            Db::name('attendance_records')
                ->where('id', $results[0]['id']) // 根据 id 更新记录
                ->update([
                    'check_out_time' => $data['check_out_time'],  // 更新签退时间
                ]);

            return json(['code' => "0", 'msg' => '签退成功']);


        } else {
            //根据需要添加其它操作，
            // View::assign('？', ？);  //向前台传送数据
            return view();
        }
    }



}