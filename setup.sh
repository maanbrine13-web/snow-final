set -e
sudo apt-get update
sudo apt-get install -y libnss3 libdbus-1-3 libatk1.0-0 libatk-bridge2.0-0 \
  libgbm-dev libasound2t64 libxrandr2 libxkbcommon-dev libxfixes3 \
  libxcomposite1 libxdamage1 libpango-1.0-0 libcairo2 libcups2 ffmpeg
npm ci --no-audit --no-fund || npm install --no-audit --no-fund
pip install numpy scipy imageio-ffmpeg faster-whisper
