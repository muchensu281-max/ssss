#!/bin/bash
# 🎰 抖音抽奖工具 — 本地版

lsof -ti:3456 | xargs kill -9 2>/dev/null
sleep 1

echo "🎰 启动中..."

# 刷新 Cookie
python3 -c "
import pycookiecheat
cookies = pycookiecheat.chrome_cookies('https://www.douyin.com')
if cookies:
    cookie_str = '; '.join([f'{k}={v}' for k, v in cookies.items()])
    with open('/Users/mac/Documents/douyin-lottery/proxy/.env', 'w') as f:
        f.write(f'DOUYIN_COOKIE={cookie_str}\nPORT=3456\n')
    print(f'🍪 Cookie 已刷新 ({len(cookies)} 条)')
"

# 启动代理
node /Users/mac/Documents/douyin-lottery/proxy/proxy.js > /tmp/proxy.log 2>&1 &
sleep 3

echo "✅ 已启动"
open "http://localhost:3456"
