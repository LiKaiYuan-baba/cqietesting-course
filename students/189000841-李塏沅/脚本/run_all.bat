@echo off
chcp 936 >nul
setlocal
set "JMETER=F://JAVA//apache-jmeter-5.5//bin//jmeter.bat"
cd /d "%~dp0"
if not exist "测试结果" mkdir "测试结果"
echo 造口手术后台管理系统性能测试 · 李塏沅 189000841
echo 开始批量执行 6 个场景（约 7 分钟，稳定性场景 300 秒）...
for %%f in ("jmx\*.jmx") do (
  echo ===== 执行 %%~nxf
  call "%JMETER%" -n -t "%%~ff" -l "测试结果\%%~nf.jtl" -j "测试结果\%%~nf.log"
)
echo 全部场景执行完成，结果见 测试结果 目录（.jtl / .log），汇总见 性能指标汇总.csv
pause
