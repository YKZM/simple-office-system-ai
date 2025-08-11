<?php

namespace app\qzz\controller;

use think\facade\Db;
use think\facade\Request;
use think\facade\View;

class Index
{
    // 获取今日天气推荐
    public function getInformation()
    {
        header('Content-Type: application/json');



        $city = request()->get('city');
        $date = request()->get('date');

        if (empty($city)) {
            return json(['code' => 2, 'message' => '城市编号不能为空']);
        }

        $weather = Db::name('weather_information')
            ->where('city', $city)
            ->where('date', $date)
            ->find();

        if ($weather) {
            return json(['code' => 0, 'data' => $weather['content']]);
        } else {
            return json(['code' => 1, 'message' => '暂无该城市的天气推荐']);
        }

    }


    // 存入今日天气推荐
    public function setInformation()
    {
        header('Content-Type: application/json');
        
        $param = get_params();
        $city = $param['city'] ?? '';
        $date = $param['date'] ?? date('Y-m-d');
        $content = $param['content'] ?? '';

        // 参数验证
        if (empty($city)) {
            return json(['code' => 1, 'message' => '城市名称不能为空']);
        }

        if (empty($content)) {
            return json(['code' => 1, 'message' => '天气推荐内容不能为空']);
        }

        // 插入新数据
        $result = Db::name('weather_information')->insert([
            'city' => $city,
            'date' => $date,
            'content' => $content,
            'created_at' => date('Y-m-d H:i:s')
        ]);

        if ($result !== false) {
            return json(['code' => 0, 'message' => '天气推荐存入成功']);
        } else {
            return json(['code' => 1, 'message' => '天气推荐存入失败']);
        }
    }

}
