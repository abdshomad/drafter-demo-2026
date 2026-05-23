# drafter-demo-2026

Wrapper scripts run the bundled [Drafter](drafter-2026) Git submodule locally on port 3039. Drafter is an AI-native document creation app that uses the Google Gemini API to turn prompts and context files into structured outlines and full documents, ready to review and export.

## Run on port 3039

1. **Initialize the submodule** (first clone):

```bash
git submodule update --init --recursive
```

2. **Port and public config** — create a `.env` file in this directory (optional; defaults to port 3039):

```bash
PORT=3039
APP_URL=http://localhost:3039
```

3. **API keys** — create a `.secrets` file (gitignored) with your Gemini key for document generation:

```bash
GEMINI_API_KEY=your_api_key_here
```

4. From this directory:

```bash
./run-3039.sh
```

This frees anything already listening on `PORT`, raises the open-file descriptor limit where allowed, starts Vite in the background, and writes `logs/vite-3039.pid`. Dependencies install via `./install.sh` when `node_modules` is missing, or with `REINSTALL=1 ./run-3039.sh`.

Logs append to `logs/vite-3039.log`. In another terminal:

```bash
./log-monitoring.sh
```

Requires Node.js and npm.

## Submodule only

To run the app directly inside the submodule instead of the wrapper:

```bash
cd drafter-2026
npm install
echo 'GEMINI_API_KEY=your_api_key_here' > .env.local
npm run dev
```

Firebase auth and Firestore are configured in [drafter-2026/firebase-applet-config.json](drafter-2026/firebase-applet-config.json). See [drafter-2026/prd/](drafter-2026/prd/) for product requirements and feature details.
