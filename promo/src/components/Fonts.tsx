import React from 'react';
import {staticFile} from 'remotion';

export const FontFaces: React.FC = () => (
  <style>{`
@font-face{font-family:'Nastaliq';src:url('${staticFile('fonts/NotoNastaliqUrdu-Regular.ttf')}') format('truetype');font-weight:400;}
@font-face{font-family:'Nastaliq';src:url('${staticFile('fonts/NotoNastaliqUrdu-Bold.ttf')}') format('truetype');font-weight:700;}
@font-face{font-family:'DMSerif';src:url('${staticFile('fonts/DMSerifDisplay-Regular.ttf')}') format('truetype');}
@font-face{font-family:'NotoSansP';src:url('${staticFile('fonts/NotoSans-Regular.ttf')}') format('truetype');font-weight:400;}
@font-face{font-family:'NotoSansP';src:url('${staticFile('fonts/NotoSans-Bold.ttf')}') format('truetype');font-weight:700;}
@font-face{font-family:'Naskh';src:url('${staticFile('fonts/NotoNaskhArabic-Regular.ttf')}') format('truetype');}
@font-face{font-family:'Deva';src:url('${staticFile('fonts/NotoSansDevanagari-Regular.ttf')}') format('truetype');}
`}</style>
);
