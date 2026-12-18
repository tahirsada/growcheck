import {Config} from '@remotion/cli/config';

Config.setBrowserExecutable('/opt/pw-browsers/chromium');
Config.setVideoImageFormat('jpeg');
Config.setJpegQuality(92);
// One tab at a time: with several parallel tabs Chromium's software raster falls behind and
// some frames are captured with unpainted tiles (blank or half-drawn captions).
Config.setConcurrency(1);
Config.setCodec('h264');
Config.setCrf(18);
Config.setPixelFormat('yuv420p');
Config.setChromiumOpenGlRenderer('swangle');
