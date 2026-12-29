name: Make videos
on:
  workflow_dispatch:
    inputs:
      song:
        description: "Song file name without .json, or all"
        default: "01-tidy-up"
jobs:
  render:
    runs-on: ubuntu-latest
    timeout-minutes: 120
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: sudo apt-get update && sudo apt-get install -y ffmpeg fonts-dejavu-core
      - run: pip install pillow==11.0.0
      - run: python render.py "$SONG"
        env:
          SONG: ${{ inputs.song }}
      - run: python render.py "$SONG" --short
        env:
          SONG: ${{ inputs.song }}
      - run: python extras.py
      - uses: actions/upload-artifact@v4
        with:
          name: videos
          path: |
            output/*.mp4
            output/*.pdf
