set -e
python scripts/align.py projects/snow-upward/audio/narration.wav \
  projects/snow-upward/script.txt projects/snow-upward/words.json
(cd projects/snow-upward && python make_story.py)
npx tsx scripts/build-video.ts projects/snow-upward
python scripts/mix_audio.py projects/snow-upward/audio/narration.wav \
  projects/snow-upward/words.json public/audio/snow-upward.wav \
  --sounds projects/snow-upward/sounds.json
