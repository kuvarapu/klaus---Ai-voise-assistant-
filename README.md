# LiveKit Klaus Agent

This project implements a voice assistant using LiveKit Agents framework.

## Setup and Configuration

### Prerequisites
- Python 3.8 or higher
- Virtual environment (venv)
- Required API keys (LiveKit, Google, OpenAI)

### Installation

1. Clone the repository
2. Create and activate a virtual environment:
   ```
   python -m venv venv
   .\venv\Scripts\activate
   ```
3. Install dependencies:
   ```
   pip install -r requirements.txt
   ```

### Environment Variables

Create a `.env` file in the project root with the following variables:
```
LIVEKIT_URL=your_livekit_url
LIVEKIT_API_KEY=your_api_key
LIVEKIT_API_SECRET=your_api_secret
GOOGLE_API_KEY=your_google_api_key
OPENAI_API_KEY=your_openai_api_key
GMAIL_USER=your_gmail_address
GMAIL_APP_PASSWORD=your_app_password
```

## Running the Agent

### Using the Batch File (Recommended)

The easiest way to run the agent is using the provided batch file:
```
.\run_agent.bat
```

This script:
1. Clears any proxy settings that might interfere with the application
2. Activates the virtual environment
3. Runs the agent in console mode
4. Deactivates the virtual environment when done

### Manual Execution

Alternatively, you can run the agent manually:
```
.\venv\Scripts\activate
python agent.py console
```

## Troubleshooting

### Proxy Issues

If you encounter proxy-related errors like `httpx.InvalidURL: Invalid port: 'port'`, use the provided scripts to fix them:

1. Clear proxy settings:
   ```
   powershell -ExecutionPolicy Bypass -File .\clear_proxy.ps1
   ```

2. Set up environment variables:
   ```
   powershell -ExecutionPolicy Bypass -File .\set_env_vars.ps1
   ```

### Permanent Fix

The `clear_proxy.ps1` script creates a startup script that will clear proxy settings on system startup. This ensures that the proxy settings won't interfere with the application in future sessions.

## Available Commands

- `python agent.py console` - Run the agent in console mode
- `python agent.py connect` - Connect to a specific room
- `python agent.py dev` - Start the worker in development mode
- `python agent.py start` - Start the worker in production mode
- `python agent.py download-files` - Download plugin dependency files

## Tools

The agent has access to the following tools:
- Weather information
- Web search
- Email sending

## License

This project is proprietary and confidential.