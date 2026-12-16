# TypeTrans

在任意 Windows 软件的输入框里正常打中文，一停笔，光标旁边就弹出英文译文。按 **空格 + 回车** 把中文直接换成英文再发送。

适合用 Teams、钉钉、Outlook、浏览器等和外国同事沟通时，边打中文边出英文。

## 功能

- **实时翻译**：停笔约 0.5 秒后自动翻译，译文边出边显示，弹窗不抢输入框的焦点
- **空格 + 回车替换**：先按空格再按回车，中文换成英文（不发送）；直接回车照常发中文原文
- **支持带图片的消息**：翻译时跳过图片，替换只换文字，图片保留（Teams 已测试）
- **可调节的悬浮窗**：拖动位置、调透明度 / 字号 / 宽度，译文可以用鼠标选中复制，设置自动记住
- **托盘图标**：绿色 = 启用，灰色 = 暂停；右键进入设置窗口修改模型服务、语言、API Key、热键等
- **快速启停**：按住空格约 0.3 秒再按 P，或 `Ctrl+Alt+P`
- **三个预设模型服务**：DeepSeek、OpenAI、Anthropic（Claude），可以都填好，在设置或托盘「模型」菜单里随时切换当前用哪个；设置里每个服务都有「测试」按钮；「获取模型列表」用你的 Key 查出能用的模型供下拉选择，并推荐便宜又快的（DeepSeek：deepseek-flash，OpenAI：gpt-4o-mini，Claude：claude-haiku-5-5）

## 下载使用

1. 到 [Releases](../../releases) 下载 `TypeTrans.exe`
2. 运行一次，会在 exe 旁边生成 `config.json`
3. 用记事本打开 `config.json`，把 `api_key` 换成你的 DeepSeek API Key（或在托盘图标 → 设置… 里填）
4. 再次运行。开机自启：`Win+R` 输入 `shell:startup`，把 exe 的快捷方式放进去

详细用法见 [README.txt](README.txt)。

## 快捷键

| 操作 | 按键 |
|---|---|
| 把中文换成英文 | 先按空格，再按回车 |
| 启用 / 暂停 | 按住空格约 0.3 秒再按 P，或 `Ctrl+Alt+P` |
| 用英文替换输入框内容 | `Ctrl+Alt+E` |
| 复制译文 | `Ctrl+Alt+C` |
| 退出 | `Ctrl+Alt+Q` |

## 从源码打包

需要 Windows 和 Python 3.9 以上：

```bat
build.bat
```

或者手动执行：

```bat
pip install -r requirements.txt
pyinstaller --onefile --noconsole --name TypeTrans --collect-all uiautomation --collect-submodules comtypes --collect-submodules pystray typetrans.py
```

打包结果在 `dist\TypeTrans.exe`。也可以直接运行源码：`python typetrans.py`。

## 工作原理

- 键盘钩子只感知"在打字"和"停笔"，**不记录任何按键内容**
- 停笔时通过 Windows UI Automation 读取当前输入框的文字
- 发送给配置的翻译接口（默认 DeepSeek），流式显示译文
- 替换时用剪贴板粘贴；输入框里有图片时，用键盘只选中文字再粘贴，粘贴后检查图片还在，否则自动撤销

## 隐私说明

- 输入框里的中文会发送到你在 `config.json` 里配置的翻译接口
- 密码框不读取；`exclude_processes` 里列出的程序（默认包括常见密码管理器、远程桌面）不监听
- 诊断日志默认关闭，开启后也只记录判断过程和文字长度，不记录文字内容
- `config.json`（含 API Key）不会被提交到仓库

## 已知限制

- 拼音还没上屏时读不到，字上屏后才翻译
- 以管理员身份运行的软件读不到，需要把 TypeTrans 也用管理员身份运行
- 终端、远程桌面、游戏里不弹出
- 用到了键盘钩子，个别杀毒软件可能会提示

## 许可证

[MIT](LICENSE)
