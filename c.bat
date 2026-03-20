@echo off
setlocal enabledelayedexpansion

echo Поиск и удаление файлов
echo.

set "extensions=opt precompilecache bootinfo bootinfo_guids compileinfo"
set "count=0"

for %%e in (%extensions%) do (
    echo Поиск файлов *.%%e...
    for /r %%f in (*.%%e) do (
        if exist "%%f" (
            echo Удаление: %%f
			del "%%f" /q
            set /a count+=1
        )
    )
)

echo.
echo Удалено файлов: %count%
echo Готово!