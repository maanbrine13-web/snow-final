# Snow Falls Upward: render-ready project

Everything for the video is in `projects/snow-upward/`:
`script.txt` (approved script), `audio/narration.wav` (your voice-over), `cast.json` (6 characters),
`make_story.py` (all 61 shots, in code), `story.json` / `final.json` (generated), `words.json` (word timings).
The mixed audio (voice + your sound pack) is `public/audio/snow-upward.wav`.

## Render (about 12 min on a normal PC; 4,654 frames, 155 s, 720x960, 30 fps)
```
npm install
npx remotion render src/index.ts Final out/snow-falls-upward.mp4 --props=projects/snow-upward/final.json --gl=angle --crf=16 --concurrency=2 --timeout=180000
```

## Recommended first: exact word timings (captions and cuts)
`words.json` was ESTIMATED from the pauses in the recording (scripts/approx_align.py) because the speech model
could not be downloaded where this was built. On your computer, get exact timings, then rebuild:
```
pip install faster-whisper imageio-ffmpeg numpy opencv-python
python scripts/align.py projects/snow-upward/audio/narration.wav projects/snow-upward/script.txt projects/snow-upward/words.json
cd projects/snow-upward && python make_story.py && cd ../..
npx tsx scripts/build-video.ts projects/snow-upward
python scripts/mix_audio.py projects/snow-upward/audio/narration.wav projects/snow-upward/words.json public/audio/snow-upward.wav --sounds projects/snow-upward/sounds.json
```
Then run the render command above. To preview shots first: `npx tsx scripts/storyboard.ts projects/snow-upward`.
Change staging only in `make_story.py` (word numbers = position in the script, starting at 0).
