@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo [1/3] 检查 Python...
where python >nul 2>nul
if errorlevel 1 (
  echo 没找到 Python。请先从 python.org 安装 Python 3.9 以上，安装时勾选 Add to PATH，然后重新运行本文件。
  pause
  exit /b 1
)
echo [2/3] 安装依赖 PyInstaller 和 uiautomation...
python -m pip install --upgrade pyinstaller uiautomation pystray pillow anthropic
if errorlevel 1 (
  echo 安装依赖失败，请检查网络。
  pause
  exit /b 1
)
echo [3/3] 打包...
python -m PyInstaller --onefile --noconsole --name TypeTrans --collect-all uiautomation --collect-submodules comtypes --collect-submodules pystray --collect-submodules anthropic typetrans.py
if errorlevel 1 (
  echo 打包失败，请把上面的报错发给我。
  pause
  exit /b 1
)
copy /y README.txt dist\ >nul
echo.
echo 完成！程序在：%~dp0dist\TypeTrans.exe
echo 第一次运行会在 exe 旁边生成 config.json，填好 API Key 再运行。
echo 开机自启：按 Win+R，输入 shell:startup，把 TypeTrans.exe 的快捷方式放进去。
pause
