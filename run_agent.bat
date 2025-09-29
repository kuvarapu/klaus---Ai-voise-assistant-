@echo off
echo Clearing proxy settings and running LiveKit Klaus agent...

:: Clear proxy settings for this session
set HTTP_PROXY=
set HTTPS_PROXY=
set NO_PROXY=
set http_proxy=
set https_proxy=
set no_proxy=

:: Activate virtual environment
call .\venv\Scripts\activate.bat

:: Run the agent
python agent.py console

:: Deactivate virtual environment when done
call deactivate

echo Agent session ended.
pause