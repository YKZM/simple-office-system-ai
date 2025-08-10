<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\Request;
use think\facade\View;


class AttendanceLog
{
    public function index()
    {
        // 判断是否为 Ajax 请求
        if (request()->isAjax()) {
            $param = get_params();  // 获取请求参数
            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID

            // 设置查询条件
            $where = [
                ['is_deleted', '=', 0],  // 仅查询未删除记录
            ];

            // 设置分页条数
            $rows = $param['limit'] ?? get_config('app.page_size');  // 如果 `limit` 参数为空，则使用默认分页大小

            // 查询考勤记录数据并关联 admin 表以获取员工姓名
            $list = Db::name('attendance_records')
                ->alias('a')
                ->join('admin u', 'a.user_id = u.id')  // 关联 admin 表以获取员工姓名
                ->where($where)
                ->field('a.id, u.nickname as nickname, a.check_in_time, a.check_out_time, a.overtime_hours')
                ->paginate($rows);

            // 获取当前分页数据
            $data = $list->getCollection();  // 获取分页数据中的实际记录

            // 使用 map 对每条数据进行处理
            $data = $data->map(function ($item) {
                // 计算是否迟到
                $checkInTime = strtotime($item['check_in_time']);
                $nineAM = strtotime('09:00:00');
                $item['is_late'] = $checkInTime > $nineAM ? '已迟到' : '未迟到';  // 迟到判断

                return $item;  // 返回修改后的每一条数据
            });

            // 重新设置分页对象的数据集合
            $list->setCollection($data);

            // 返回 JSON 数据
            return json(table_assign(0, '', $list));
        } else {
            // 非 Ajax 请求时返回视图
            return view();
        }
    }

    public function data()
    {
        // 判断是否为 Ajax 请求
        if (request()->isAjax()) {
            $param = get_params();  // 获取请求参数
            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID

            // 设置查询条件
            $where = [
                ['is_deleted', '=', 0],  // 仅查询未删除记录
            ];

            // 获取关键词（员工姓名）
            $keywords = $param['keywords'] ?? '';

            // 获取时间区间（开始时间和结束时间）
            $startTime = $param['start'] ?? '';
            $endTime = $param['end'] ?? '';

            // 如果有关键词，则添加姓名筛选条件
            if ($keywords) {
                $where[] = ['u.nickname', 'like', '%' . $keywords . '%'];  // 姓名模糊匹配
            }

            // 如果有时间区间，则添加时间筛选条件
            if ($startTime && $endTime) {
                $where[] = ['a.check_in_time', 'between', [$startTime, $endTime]];  // 签到时间在时间区间内
            }

            // 设置分页条数
            $rows = $param['limit'] ?? get_config('app.page_size');  // 如果 `limit` 参数为空，则使用默认分页大小

            // 查询考勤记录数据并关联 admin 表以获取员工姓名
            $list = Db::name('attendance_records')
                ->alias('a')
                ->join('admin u', 'a.user_id = u.id')  // 关联 admin 表以获取员工姓名
                ->where($where)
                ->field('a.id, u.nickname as nickname, a.check_in_time, a.check_out_time, a.overtime_hours')
                ->paginate($rows);

            // 获取当前分页数据
            $data = $list->getCollection();  // 获取分页数据中的实际记录

            // 使用 map 对每条数据进行处理
            $data = $data->map(function ($item) {
                // 计算是否迟到
                $checkInTime = strtotime($item['check_in_time']);
                $nineAM = strtotime('09:00:00');
                $item['is_late'] = $checkInTime > $nineAM ? '已迟到' : '未迟到';  // 迟到判断

                return $item;  // 返回修改后的每一条数据
            });


            // 重新设置分页对象的数据集合
            $list->setCollection($data);

            // 返回 JSON 数据
            return json(table_assign(0, '', $list));
        } else {
            // 非 Ajax 请求时返回视图
            return view();
        }
    }













}