<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\Request;
use think\facade\View;


class TaskLog
{
//    public function index()
//    {
//        // 判断是否为 Ajax 请求
//        if (request()->isAjax()) {
//            $param = get_params();  // 获取请求参数
//            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID
//            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];
//
//            // 设置查询条件
//            $where = [
//                ['cms_tasks.is_deleted', '=', 0],  // 仅查询未删除记录
//            ];
//
//            // 获取关键词（员工姓名）
//            $keywords = $param['keywords'] ?? '';
//
//            if ($keywords) {
//                $where[] = ['title', 'like', '%' . $keywords . '%'];  // 按标题模糊匹配
//            }
//
//            // 查询并按创建时间分组
//            $list = Db::table('cms_tasks')
//                ->alias('t')
//                ->join('cms_admin a', 't.created_by = a.id', 'LEFT')  // 联表查询cms_admin表
//                ->where($where)
//                ->field('
//                t.created_at,
//                GROUP_CONCAT(t.assigned_to SEPARATOR ", ") as ids,
//                GROUP_CONCAT(DISTINCT t.title SEPARATOR "; ") as title,
//                GROUP_CONCAT(DISTINCT t.description SEPARATOR "; ") as description,
//                GROUP_CONCAT(t.status SEPARATOR ", ") as statuses,
//                GROUP_CONCAT(DISTINCT t.due_date ORDER BY t.due_date SEPARATOR ", ") as due_date,
//                a.nickname as publisher
//            ')  // 聚合字段
//                ->group('t.created_at, a.nickname')  // 按 created_at 和 publisher 分组
//                ->order('t.created_at DESC')  // 按创建时间降序排列
//                ->paginate($rows);
//
//
//            // 获取所有任务中的分配人员 IDs
//            $assignedIds = [];
//            foreach ($list as $task) {
//                $assignedIds = array_merge($assignedIds, explode(", ", $task['ids']));
//            }
//            $assignedIds = array_unique($assignedIds);
//
//            // 查询所有分配人员的姓名
//            $admins = Db::table('cms_admin')
//                ->whereIn('id', $assignedIds)
//                ->column('nickname', 'id');
//
//            // 替换每个任务中的分配人员 ID 为姓名
//            foreach ($list as &$task) {
//                $task['assigned_to'] = implode(", ", array_map(function($id) use ($admins) {
//                    return $admins[$id] ?? '未知';  // 如果没有找到对应的员工，返回“未知”
//                }, explode(", ", $task['ids'])));
//            }
//
//            // 返回 JSON 数据
//            return json(table_assign(0, '', $list));
//
//        } else {
//            // 非 Ajax 请求时返回视图
//            return view();
//        }
//    }

//    public function index()
//    {
//        // 判断是否为 Ajax 请求
//        if (request()->isAjax()) {
//            $param = get_params();  // 获取请求参数
//            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID
//            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];
//
//            // 设置查询条件
//            $where = [
//                ['cms_tasks.is_deleted', '=', 0],  // 仅查询未删除记录
//            ];
//
//            // 获取关键词（员工姓名）
//            $keywords = $param['keywords'] ?? '';
//
//            if ($keywords) {
//                $where[] = ['title', 'like', '%' . $keywords . '%'];  // 按标题模糊匹配
//            }
//
//            // 查询并按创建时间分组
//            $list = Db::table('cms_tasks')
//                ->alias('t')
//                ->join('cms_admin a', 't.created_by = a.id', 'LEFT')  // 联表查询cms_admin表
//                ->join('cms_admin b', 'FIND_IN_SET(b.id, t.assigned_to)', 'LEFT') // 根据 assigned_to 字段联接 cms_admin 表，找到分配的员工
//                ->where($where)
//                ->field('
//                t.created_at,
//                GROUP_CONCAT(DISTINCT b.nickname SEPARATOR ", ") as employee_name,  -- 连接所有分配的员工的姓名
//                GROUP_CONCAT(DISTINCT t.title SEPARATOR "; ") as title,
//                GROUP_CONCAT(DISTINCT t.description SEPARATOR "; ") as description,
//                GROUP_CONCAT(t.status SEPARATOR ", ") as statuses,
//                GROUP_CONCAT(DISTINCT t.due_date ORDER BY t.due_date SEPARATOR ", ") as due_date,
//                a.nickname as publisher
//            ')  // 聚合字段
//                ->group('t.created_at, a.nickname')  // 按 created_at 和 publisher 分组
//                ->order('t.created_at DESC')  // 按创建时间降序排列
//                ->paginate($rows);
//
//            // 返回 JSON 数据
//            return json(table_assign(0, '', $list));
//
//        } else {
//            // 非 Ajax 请求时返回视图
//            return view();
//        }
//    }

    public function index()
    {
        // 判断是否为 Ajax 请求
        if (request()->isAjax()) {
            $param = get_params();  // 获取请求参数
            $param['user_id'] = get_login_admin('id');  // 获取当前登录用户的 ID
            $rows = empty($param['limit']) ? get_config('app.page_size') : $param['limit'];

            // 设置查询条件
            $where = [
                ['cms_tasks.is_deleted', '=', 0],  // 仅查询未删除记录
            ];

            // 获取关键词（员工姓名）
            $keywords = $param['keywords'] ?? '';

            if ($keywords) {
                $where[] = ['title', 'like', '%' . $keywords . '%'];  // 按标题模糊匹配
            }

            // 查询并按创建时间分组
            $list = Db::table('cms_tasks')
                ->alias('t')
                ->join('cms_admin a', 't.created_by = a.id', 'LEFT')  // 联表查询cms_admin表
                ->join('cms_admin b', 'FIND_IN_SET(b.id, t.assigned_to)', 'LEFT') // 根据 assigned_to 字段联接 cms_admin 表，找到分配的员工
                ->where($where)
                ->field('
                t.created_at,
                GROUP_CONCAT(DISTINCT t.assigned_to SEPARATOR ", ") as ids,  -- 所有分配的员工 ID
                GROUP_CONCAT(DISTINCT b.nickname SEPARATOR ", ") as employee_name,  -- 连接所有分配的员工的姓名
                GROUP_CONCAT(DISTINCT t.title SEPARATOR "; ") as title,
                GROUP_CONCAT(DISTINCT t.description SEPARATOR "; ") as description,
                GROUP_CONCAT(t.status SEPARATOR ", ") as statuses,
                GROUP_CONCAT(DISTINCT t.due_date ORDER BY t.due_date SEPARATOR ", ") as due_date,
                a.nickname as publisher
            ')  // 聚合字段
                ->group('t.created_at, a.nickname')  // 按 created_at 和 publisher 分组
                ->order('t.created_at DESC')  // 按创建时间降序排列
                ->paginate($rows);

            // 返回 JSON 数据
            return json(table_assign(0, '', $list));

        } else {
            // 非 Ajax 请求时返回视图
            return view();
        }
    }






}