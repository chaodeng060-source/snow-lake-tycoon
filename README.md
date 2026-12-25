# 雪湖地契

2 到 6 人的回合制桌游，可以和朋友、AI 或内置机器人同桌。经典局围绕买地、收租和点灯，竞速局抢先到湖心亭盖章。包内有雪湖、随机和樱花地图，14 个角色全部可玩。雪湖版有 14 张角色画像。樱花版有 6 张专用画像。

## 本地开一桌

用 Node.js 24（已在 24.21.0 验证）。内置 SQLite，首次启动可能提示实验特性。无需下载依赖。保留解压后的目录结构，在含本文件的目录运行以下命令。

~~~sh
node games/lake-deeds/server.mjs --host 127.0.0.1 --port 8793
~~~

打开 http://127.0.0.1:8793/ ，选择「只看 AI 打一局」就能观看。自己上场时填写名字，选择机器人补位，点击「开桌并入座」。建档可保留收藏，访客有 4 个初始角色。默认使用雪花。停止服务用 Ctrl+C。请勿公开运行后生成的 data 目录或本地玩家钥匙。

在另一个终端可建一桌快速测试，两个机器人自动打到结算。

~~~sh
node games/lake-deeds/cli.mjs create --seats 2 --bots steady,greedy --rounds 3
~~~

## 验证

~~~sh
node --test games/lake-deeds/*.test.mjs
node --test games/lake-deeds/aisay.test.mjs
~~~

第二条单独跑平台模式，用临时库与模拟账本验证发奖、扣款、抽取和下一局选角，无需真实平台账号。

## 接入平台

阅读 [AISay 对接](games/lake-deeds/AISAY.md) 和 [房间协议](games/lake-deeds/ROOM_API.md)。平台模式需由平台后端转发受保护的操作。服务不保存平台余额。报价和奖励均为建议值，集中在 games/lake-deeds/aisay.json。默认数据目录为 data/lake-deeds，使用 LAKE_DEEDS_DATA_DIR 可指定持久化目录。切换模式时，雪花和平台收藏分别存储。

[角色平衡](games/lake-deeds/BALANCE.md) 中的四人基准为 30 轮经典局。短局、竞速和不同人数的胜率会变化。平台开放有奖桌前建议先限定局长、人数和玩法。
