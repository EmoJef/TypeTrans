TypeTrans 使用说明

它做什么
在任意软件的输入框里正常打中文（钉钉、Teams、Outlook、浏览器、记事本、微信……），
一停笔（约 0.5 秒），光标旁边弹出英文。弹窗不抢焦点，你可以接着打。
切到别的窗口、清空输入框、或者打的是纯英文时，弹窗自动消失。

翻译范围
  输入框里的字不超过 600 个（聊天、短邮件）：整段翻译
  超过 600 个（长邮件、长文档）：只翻光标所在的那一句

回车
  弹窗出来后先按空格、再按回车：把输入框里的中文换成英文（这一下不会发送）
  再按一次回车：照常发送英文
  直接按回车（前面没按空格）：照常发送中文原文
  刚打完最后一个字就按空格+回车也行，会等译文出来再替换
  用空格选字上屏的那一下不算，要上屏之后再按一次空格
  打拼音时候选框还开着，回车照常把拼音上屏
  消息里有图片时：翻译会跳过图片；空格+回车只替换文字，图片保留
    （文字夹在两张图片中间这种情况除外：会把译文复制好，选中中文后按 Ctrl+V）
  长内容（只翻了一句）时空格+回车不替换，照常换行或发送
  Shift+回车、Ctrl+回车 不受影响
  不想要这个功能：config.json 里 "enter_to_replace" 改成 false

悬浮窗（翻译弹窗）
  选中译文：在英文上按住鼠标拖选，松开就自动复制选中的部分（不用按 Ctrl+C）
  拖动：按住弹窗标题行、底部提示行或边框拖到想要的地方，之后就固定在那里显示
  右上角小按钮：◐− / ◐+ 调透明度，A− / A+ 调字号，↺ 回到光标旁边显示
  鼠标滚轮：在弹窗上滚动也能调透明度
  右下角 ◢：左右拖动调宽度
  以上调整自动记住，下次启动还在（保存在 config.json 的 popup 里）
  点弹窗不会抢走输入框的焦点，可以接着打字

托盘图标
  任务栏右下角的"译"字图标：绿色 = 正在翻译，灰色 = 已暂停（没看到就点 ^ 展开隐藏图标）
  双击或右键 → 设置…：改模型服务、目标语言、API Key、热键、弹窗样式等，保存后自动重启生效
  右键 → 模型：在 DeepSeek / OpenAI / Anthropic (Claude) 之间切换，立即生效不用重启
  设置里的「获取模型列表」：用你的 Key 查出能用的模型，下拉选择；「用推荐」填入便宜又快的模型
    推荐：DeepSeek deepseek-flash，OpenAI gpt-4o-mini，Claude claude-haiku-5-5
  右键菜单还有：暂停/继续翻译、打开 config.json、退出

启用 / 暂停
  按住空格不放，约 0.3 秒后再按 P：切换启用 / 暂停（托盘图标绿色 = 启用，灰色 = 暂停）
  快速打字时空格和 P 连着按不会误触；按住空格时多打出的空格会自动删掉
  不想要：托盘 → 设置… 里取消勾选，Ctrl+Alt+P 一直可用

全局热键
  Ctrl+Alt+E  用英文替换输入框里的内容
  Ctrl+Alt+C  复制英文
  Ctrl+Alt+P  暂停 / 继续
  Ctrl+Alt+Q  退出

安装
1. build.bat、typetrans.py、README.txt 放同一个文件夹，双击 build.bat，得到 dist\TypeTrans.exe
2. 以前运行过的：先退出旧的 TypeTrans，删掉旧的 dist 文件夹和 config.json
3. 运行 TypeTrans.exe，第一次会生成 config.json，填入 DeepSeek 的 API Key，再运行
4. 开机自启：Win+R 输入 shell:startup，把 exe 的快捷方式放进去

config.json 常用项
  target            翻译成什么语言，默认 English
  debounce_ms       停笔多久后翻译
  max_chars         整段翻译的字数上限
  exclude_processes 不监听的程序（密码管理器等），填进程名
  popup             弹窗宽度、字号、透明度
  providers         三个模型服务（deepseek / openai / anthropic），各自的 base_url、model、api_key
  active_provider   当前使用哪个，默认 deepseek
                    Anthropic 的 api_key 留空时，用环境变量 ANTHROPIC_API_KEY 或 ant auth login 的登录
                    旧版 config.json 里的 provider 会自动并入 deepseek，不用重填

已知限制
- 拼音还没上屏时读不到，字上屏后才翻。
- 以管理员身份运行的软件读不到，遇到这种情况把 TypeTrans 也用管理员身份运行。
- 终端、远程桌面、游戏里不弹。
- 用到了键盘监听，个别杀毒软件可能提示；程序不记录任何按键。
- DeepSeek 若报参数错误，删掉 config.json 里的 "extra_body" 再试。
