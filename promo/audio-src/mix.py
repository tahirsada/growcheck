"""Final mix: supplied narration (unaltered, delayed by the lead-in), original score ducked under the
voice, and synthesised SFX. Output: public/audio/mix_final.wav (48 kHz stereo, -14 LUFS, true peak <= -1.5 dBTP).
Run from promo/: python audio-src/mix.py"""
import subprocess, json
OFF = 1.5          # narration lead-in (must match src/data/timeline.ts NARR_OFFSET)
TOTAL = 161.5
A = 'public/audio/'
# (sfx, narration-time seconds, gain dB)
SFX = [
  ('riser', 32.6, -16), ('chime', 35.45, -13), ('whoosh', 37.3, -20),
  ('tap', 55.7, -20), ('tap', 57.6, -20), ('pop', 59.1, -18), ('whoosh', 61.0, -22), ('pop', 63.4, -20),
  ('whoosh', 65.4, -20), ('pop', 70.8, -21),
  ('whoosh', 75.0, -22), ('whoosh', 83.6, -22), ('whoosh', 93.2, -22),
  ('whoosh', 103.6, -22), ('pop', 114.3, -21), ('pop', 117.3, -21), ('pop', 120.0, -21),
  ('chime', 142.4, -15), ('chime', 152.4, -17),
]
inputs = ['-i', A + 'narration_original.wav', '-i', A + 'music_score.wav']
for name, *_ in SFX:
    inputs += ['-i', f'{A}sfx_{name}.wav']
fc = []
fc.append(f"[0:a]aresample=48000,pan=stereo|c0=c0|c1=c0,adelay={int(OFF*1000)}|{int(OFF*1000)},apad=whole_dur={TOTAL},asplit=2[voice][key]")
fc.append(f"[1:a]volume=-3dB,apad=whole_dur={TOTAL}[mus]")
fc.append("[mus][key]sidechaincompress=threshold=0.03:ratio=6:attack=80:release=900:makeup=1[ducked]")
labels = []
for i, (name, t, g) in enumerate(SFX):
    d = int((t + OFF) * 1000)
    fc.append(f"[{i+2}:a]volume={g}dB,adelay={d}|{d}[s{i}]")
    labels.append(f"[s{i}]")
fc.append(f"[voice][ducked]{''.join(labels)}amix=inputs={2+len(SFX)}:normalize=0:duration=first,atrim=0:{TOTAL}[pre]")
cmd_pre = ['ffmpeg', '-y', '-hide_banner', '-loglevel', 'error'] + inputs + ['-filter_complex', ';'.join(fc), '-map', '[pre]', '-ar', '48000', '-c:a', 'pcm_s24le', '/tmp/_pre.wav']
subprocess.check_call(cmd_pre)
# two-pass loudnorm
r = subprocess.run(['ffmpeg', '-hide_banner', '-i', '/tmp/_pre.wav', '-af', 'loudnorm=I=-14:TP=-1.5:LRA=11:print_format=json', '-f', 'null', '-'], capture_output=True, text=True)
j = json.loads(r.stderr[r.stderr.rindex('{'):])
ln = (f"loudnorm=I=-14:TP=-1.5:LRA=11:measured_I={j['input_i']}:measured_TP={j['input_tp']}:measured_LRA={j['input_lra']}"
      f":measured_thresh={j['input_thresh']}:offset={j['target_offset']}:linear=true")
subprocess.check_call(['ffmpeg', '-y', '-hide_banner', '-loglevel', 'error', '-i', '/tmp/_pre.wav', '-af', ln + ',aresample=48000', '-c:a', 'pcm_s16le', A + 'mix_final.wav'])
# music-only stem with the same lead-in, for the deliverables
subprocess.check_call(['ffmpeg', '-y', '-hide_banner', '-loglevel', 'error', '-i', A + 'music_score.wav', '-af', f'apad=whole_dur={TOTAL},atrim=0:{TOTAL},loudnorm=I=-18:TP=-1.5', '-ar', '48000', '-c:a', 'pcm_s16le', A + 'music_track.wav'])
print('mixed', j['input_i'], '->', -14)
