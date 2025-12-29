// 添加 Font Awesome
const fontAwesome = document.createElement('link');
fontAwesome.rel = 'stylesheet';
fontAwesome.href = 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css';
document.head.appendChild(fontAwesome);

// 添加推荐卡片样式
const recommendationStyle = document.createElement('link');
recommendationStyle.rel = 'stylesheet';
recommendationStyle.href = '/static/home/css/weather/recommendation.css';
document.head.appendChild(recommendationStyle);

// 动态加载 axios CDN
const script = document.createElement('script');
script.src = 'https://cdn.jsdelivr.net/npm/axios@1.8.4/dist/axios.min.js';
document.head.appendChild(script);
script.onload = function() {
    console.log('axios 加载完成');
};




let wObj = {};
let cityCode = 0;

function getWeather() {
    // console.log('开始获取天气...');
    getCityByIP()
        .then((result) => {
            console.log(result)
            wObj = result.cityInfo;
            cityCode = result.cityInfo.ad_info.adcode;
            // cityCode = 130200;

            getWeatherDataByCity(wObj); // 获取天气数据
        })
        .catch((error) => {
            console.error("无法获取城市信息:", error);
        });
}
function getCityByIP() {
    return new Promise((resolve, reject) => {
        // 生成一个唯一的回调函数名
        const callbackName = 'jsonp_callback_' + Math.round(100000 * Math.random());

        // 创建一个全局回调函数来处理API的响应
        window[callbackName] = function(response) {
            // 判断返回的状态
            if (response.status === 0) {
                cityCode = response.result.ad_info.adcode;
                // console.log({cityInfo: response.result});
                resolve({cityInfo: response.result});
            } else {
                reject("定位失败，无法获取城市信息");
            }
            // 清理回调函数
            delete window[callbackName];
            document.body.removeChild(script);
        };

        // 创建script标签，并将它添加到页面
        const script = document.createElement('script');
        script.src = `https://apis.map.qq.com/ws/location/v1/ip?key=BGTBZ-2KBWN-XG7FH-SOJFS-G6VZH-IGBYP&output=jsonp&callback=${callbackName}`;
        document.body.appendChild(script);  // 发起请求
    });

}
function getWeatherDataByCity(cityInfo) {
    // console.log("开始获取天气数据，城市:", cityCode);

    // 使用城市编号获取天气数据
    myAxios({
        url: "http://hmajax.itheima.net/api/weather",
        params: {
            city: cityCode,
        },
    })
        .then((result) => {
            hideLoading();
            // console.log(result);
            wObj = result.data;
            // 1.2 数据展示到页面
            const dateStr = `
                <span class="dateShort">${wObj.dateShort}</span>
                <span class="calendar">农历&nbsp;
                    <span class="dateLunar">${wObj.dateLunar}</span>
                </span>`;
            document.querySelector(".top-box .title").innerHTML = dateStr;
            document.querySelector(".area").innerHTML = cityInfo.ad_info.province + " " + cityInfo.ad_info.city + " " + wObj.area;

            const nowWStr = `
                <div class="tem-box">
                    <span class="temp">
                        <span class="temperature">${wObj.temperature}</span>
                        <span>°</span>
                    </span>
                </div>
                <div class="climate-box">
                    <div class="air">
                        <span class="psPm25">${wObj.psPm25}</span>
                        <span class="psPm25Level">${wObj.psPm25Level}</span>
                    </div>
                    <ul class="weather-list">
                        <li>
                            <img src="${wObj.weatherImg}" class="weatherImg" alt="">
                            <span class="weather">${wObj.weather}</span>
                        </li>
                        <li class="windDirection">${wObj.windDirection}</li>
                        <li class="windPower">${wObj.windPower}</li>
                    </ul>
                </div>`;
            document.querySelector(".weather-box").innerHTML = nowWStr;

            // 今日天气
            const twObj = wObj.todayWeather;
            const todayWStr = `
                <div class="range-box">
                    <span>今天：</span>
                    <span class="range">
                        <span class="weather">${twObj.weather}</span>
                        <span class="temNight">${twObj.temNight}</span>
                        <span>-</span>
                        <span class="temDay">${twObj.temDay}</span>
                        <span>℃</span>
                    </span>
                </div>
                <ul class="sun-list">
                    <li>
                        <span>湿度</span>
                        <span class="humidity">${twObj.humidity}</span>%
                    </li>
                    <li>
                        <span>日出</span>
                        <span class="sunriseTime">${twObj.sunriseTime}</span>
                    </li>
                    <li>
                        <span>日落</span>
                        <span class="sunsetTime">${twObj.sunsetTime}</span>
                    </li>
                </ul>`;
            document.querySelector('.today-weather').innerHTML = todayWStr;

            // 7日天气预报数据展示
            const dayForecast = wObj.dayForecast;
            const dayForecastStr = dayForecast.map(item => {
                return `<li class="item">
                    <div class="date-box">
                        <span class="dateFormat">${item.dateFormat}</span>
                        <span class="date">${item.date}</span>
                    </div>
                    <img src="${item.weatherImg}" alt="" class="weatherImg">
                    <span class="weather">${item.weather}</span>
                    <div class="temp">
                        <span class="temNight">${item.temNight}</span>-
                        <span class="temDay">${item.temDay}</span>
                        <span>℃</span>
                    </div>
                    <div class="wind">
                        <span class="windDirection">${item.windDirection}</span>
                        <span class="windPower">${item.windPower}</span>
                    </div>
                </li>`;
            }).join('');
            document.querySelector('.week-wrap').innerHTML = dayForecastStr;

            //////////////////////////////////////////////////////////////////////////
            // 查询 天气建议！！！！！！！！！！！！！！！！！！！！！！！！！！！！！
            fetchWeatherRecommendation(cityCode, wObj.date)

        })
        .catch((error) => {
            console.log(new Error(error));
        });
}

// 数据库中查询天气建议   如果有直接展示  如果没有则调用 AI 生成并存入数据库
async function fetchWeatherRecommendation(city, date) {
    // console.log("发送请求的 city:", city, "date:", date); // 测试
    try {
        // 调用后端 getInformation() 方法获取数据库中的天气推荐
        const response = await myAxios({
            url: "/qzz/Index/getInformation",
            method: "GET",
            params: { city, date }
        });
        console.log("数据库返回数据:", response.data);



        if (response.code === 0) {
            console.log(wObj)
            console.log("数据库中有建议")
            // 渲染天气信
            // console.log("渲染天气信   " + response.data)
            const parts = response.data.match(/出行建议：(.*)穿戴建议：(.*)护肤建议：(.*)/s);

            // console.log("分割后的数组: ", parts);

            const weatherAdvice = {
                travel_advice: parts[1].trim(),
                clothing_advice: parts[2].trim(),
                skincare_advice: parts[3].trim()
            };
            console.log("天气建议:", weatherAdvice);
            displayWeatherRecommendation(weatherAdvice);
        } else {
            console.log("数据库无数据，调用 AI 获取推荐...");
            getAIWeatherRecommendation(city); // 调用 AI 获取天气推荐
        }
    } catch (error) {
        console.error("获取天气推荐失败:");
    }
}

// 调用 AI 生成天气推荐并存入数据库
async function getAIWeatherRecommendation(city) {
    try {
        const aiResponse = await axios({
            url: "https://open.hunyuan.tencent.com/openapi/v1/agent/chat/completions",
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                "X-Source": "openapi",
                "Authorization": "Bearer lbCi4vebjfkkcPEeaX2R256ZEFoUmYFz"
            },
            data: {
                assistant_id: "Bz2MEGcyVUJ0",
                user_id: "weather_user_001",
                stream: false,
                messages: [
                    {
                        role: "user",
                        content: [
                            {
                                type: "text",
                                text: `请根据以下天气数据为用户提供穿衣、出行建议：
                                城市：${wObj.area}
                                当前温度：${wObj.temperature}℃
                                天气状况：${wObj.weather}
                                风向：${wObj.windDirection}
                                风力：${wObj.windPower}
                                空气质量：${wObj.psPm25Level}
                                PM2.5：${wObj.psPm25}
                                湿度：${wObj.todayWeather.humidity}%`
                            }
                        ]
                    }
                ]
            }
        });

        if (aiResponse.data && aiResponse.data.choices) {
            // 获取 AI 返回的文本
            const aiText = aiResponse.data.choices[0].message.content;
            console.log("AI 返回的文本:", aiText)
            
            // 解析文本成对象格式
            const match = aiText.match(/出行建议：(.*)穿戴建议：(.*)护肤建议：(.*)。/s);
            const aiGeneratedText = {
                travel_advice: match[1].trim(),
                clothing_advice: match[2].trim(),
                skincare_advice: match[3].trim()
            };

            console.log("AI 生成的天气推荐:", aiGeneratedText);

            // 存入数据库
            await saveWeatherRecommendation(city, aiGeneratedText);

            // 渲染天气信息
            displayWeatherRecommendation(aiGeneratedText);
        } else {
            throw new Error("AI 返回数据格式错误");
        }
    } catch (error) {
        console.error("获取天气推荐失败:", error);
    }
}

// 存入数据库
async function saveWeatherRecommendation(city, content) {
    try {
        // 获取当前日期，格式为 YYYY-MM-DD
        const today = new Date();
        const date = today.getFullYear() + '-' + 
                    String(today.getMonth() + 1).padStart(2, '0') + '-' + 
                    String(today.getDate()).padStart(2, '0');
        
        // 将对象转换为文本格式
        const contentStr = `出行建议：${content.travel_advice}穿戴建议：${content.clothing_advice}护肤建议：${content.skincare_advice}`;
        
        console.log("准备存入数据库的数据:", { 
            city: city, 
            date: date, 
            content: contentStr 
        });
        const saveResponse = await myAxios({
            url: "/qzz/Index/setInformation",
            method: "POST",
            data: { 
                city: city, 
                date: date, 
                content: contentStr 
            }
        });

        console.log("数据库响应:", saveResponse);

        if (saveResponse.code === 0) {
            console.log("天气推荐存入数据库成功");
        } else {
            console.error("存入数据库失败:", saveResponse.message || "未知错误");
        }
    } catch (error) {
        console.error("存入天气推荐失败:", error);
    }
}




// 显示loading效果
function showLoading() {
    const loading = document.createElement('div');
    loading.className = 'weather-loading';
    loading.innerHTML = '<div class="loading-spinner"></div><div class="loading-text">正在获取天气数据...</div>';
    document.body.appendChild(loading);
}
// 隐藏loading效果
function hideLoading() {
    const loading = document.querySelector('.weather-loading');
    if (loading) {
        loading.remove();
    }
}
// 展示ai建议卡片
function displayWeatherRecommendation(recommendations) {
    // 先移除已存在的推荐卡片（如果有）
    const existingCard = document.querySelector('.recommendation-card');
    if (existingCard) {
        existingCard.remove();
    }

    // 创建推荐卡片容器
    const card = document.createElement('div');
    card.className = 'recommendation-card';
    
    // 添加关闭按钮
    const closeBtn = document.createElement('button');
    closeBtn.className = 'recommendation-close';
    closeBtn.innerHTML = '×';
    closeBtn.onclick = () => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(100%)';
        setTimeout(() => card.remove(), 500);
    };

    // 创建内容
    card.innerHTML = `
        <div class="recommendation-content">
        <h3>今日建议</h3>
            <div class="recommendation-item">
                <div class="icon-wrapper">
                    <i class="fas fa-walking"></i>
                </div>
                <div class="text-wrapper">
                    <h3>出行建议</h3>
                    <p>${recommendations.travel_advice}</p>
                </div>
            </div>
            <div class="recommendation-item">
                <div class="icon-wrapper">
                    <i class="fas fa-tshirt"></i>
                </div>
                <div class="text-wrapper">
                    <h3>穿戴建议</h3>
                    <p>${recommendations.clothing_advice}</p>
                </div>
            </div>
            <div class="recommendation-item">
                <div class="icon-wrapper">
                    <i class="fas fa-sun"></i>
                </div>
                <div class="text-wrapper">
                    <h3>护肤建议</h3>
                    <p>${recommendations.skincare_advice}</p>
                </div>
            </div>
        </div>
    `;

    // 添加关闭按钮到卡片
    card.insertBefore(closeBtn, card.firstChild);

    // 添加到页面
    document.body.appendChild(card);

    // 确保卡片初始状态是在底部
    card.style.transform = 'translateY(100%)';
    card.style.opacity = '0';

    // 使用 requestAnimationFrame 确保初始状态被应用
    requestAnimationFrame(() => {
        // 添加一个小延迟，确保过渡效果生效
        setTimeout(() => {
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, 50);
    });
}









// 在页面加载时调用
window.onload = function() {
    const loadingElement = document.querySelector('.weather-loading');
    if (!loadingElement) {
        showLoading();
    }
    getWeather();
};

