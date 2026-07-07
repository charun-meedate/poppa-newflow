'use strict';
const fs = require('fs');

const GLOBAL = `
color/mono/black = #000000
color/mono/white = #ffffff
color/mono/black-10 = #0000001a
color/mono/black-20 = #00000033
color/mono/black-30 = #0000004d
color/mono/black-40 = #00000066
color/mono/black-50 = #00000080
color/mono/black-60 = #00000099
color/mono/black-70 = #000000b2
color/mono/black-80 = #000000cc
color/mono/black-90 = #000000e5
color/poppa/50 = #fff7f2
color/poppa/100 = #ffdecc
color/poppa/200 = #ffbd99
color/poppa/300 = #ff9b66
color/poppa/400 = #ff7a33
color/poppa/500 = #ff5900
color/poppa/600 = #cc4700
color/poppa/700 = #993500
color/poppa/800 = #662400
color/poppa/900 = #331200
color/poppa/950 = #0d0400
color/poppa/500-10 = #ff59001a
color/poppa/500-20 = #ff590033
color/poppa/500-30 = #ff59004d
color/poppa/500-40 = #ff590066
color/poppa/500-50 = #ff590080
color/poppa/500-60 = #ff590099
color/slate/50 = #f8fafc
color/slate/100 = #f1f5f9
color/slate/200 = #e2e8f0
color/slate/300 = #cad5e2
color/slate/400 = #90a1b9
color/slate/500 = #62748e
color/slate/600 = #45556c
color/slate/700 = #314158
color/slate/800 = #1d293d
color/slate/900 = #0f172b
color/slate/950 = #020618
color/gray/50 = #f9fafb
color/gray/100 = #f2f3f5
color/gray/200 = #e5e7eb
color/gray/300 = #d1d5dc
color/gray/400 = #99a1af
color/gray/500 = #6a7282
color/gray/600 = #4a5565
color/gray/700 = #364153
color/gray/800 = #1e2939
color/gray/900 = #101828
color/gray/950 = #030712
color/zinc/50 = #fafafa
color/zinc/100 = #f4f4f5
color/zinc/200 = #e4e4e7
color/zinc/300 = #d4d4d8
color/zinc/400 = #9f9fa9
color/zinc/500 = #71717b
color/zinc/600 = #52525c
color/zinc/700 = #3f3f47
color/zinc/800 = #27272a
color/zinc/900 = #18181b
color/zinc/950 = #09090b
color/neutral/50 = #fafafa
color/neutral/100 = #f5f5f5
color/neutral/200 = #e5e5e5
color/neutral/300 = #d4d4d4
color/neutral/400 = #a1a1a1
color/neutral/500 = #737373
color/neutral/600 = #525252
color/neutral/700 = #404040
color/neutral/800 = #262626
color/neutral/900 = #171717
color/neutral/950 = #0a0a0a
color/stone/50 = #fafaf9
color/stone/100 = #f5f5f4
color/stone/200 = #e7e5e4
color/stone/300 = #d6d3d1
color/stone/400 = #a6a09b
color/stone/500 = #79716b
color/stone/600 = #57534d
color/stone/700 = #44403b
color/stone/800 = #292524
color/stone/900 = #1c1917
color/stone/950 = #0c0a09
color/red/50 = #fef2f2
color/red/100 = #ffe2e2
color/red/200 = #ffc9c9
color/red/300 = #ffa2a2
color/red/400 = #ff6467
color/red/500 = #fb2c36
color/red/600 = #e7000b
color/red/700 = #c10007
color/red/800 = #9f0712
color/red/900 = #82181a
color/red/950 = #460809
color/orange/50 = #fff7ed
color/orange/100 = #ffedd4
color/orange/200 = #ffd6a8
color/orange/300 = #ffb86a
color/orange/400 = #ff8904
color/orange/500 = #ff6900
color/orange/600 = #f54900
color/orange/700 = #ca3500
color/orange/800 = #9f2d00
color/orange/900 = #7e2a0c
color/orange/950 = #441306
color/amber/50 = #fffbeb
color/amber/100 = #fef3c6
color/amber/200 = #fee685
color/amber/300 = #ffd230
color/amber/400 = #ffb900
color/amber/500 = #fe9a00
color/amber/600 = #e17100
color/amber/700 = #bb4d00
color/amber/800 = #973c00
color/amber/900 = #7b3306
color/amber/950 = #461901
color/yellow/50 = #fefce8
color/yellow/100 = #fef9c2
color/yellow/200 = #fff085
color/yellow/300 = #ffdf20
color/yellow/400 = #fdc700
color/yellow/500 = #f0b100
color/yellow/600 = #d08700
color/yellow/700 = #a65f00
color/yellow/800 = #894b00
color/yellow/900 = #733e0a
color/yellow/950 = #432004
color/lime/50 = #f7fee7
color/lime/100 = #ecfcca
color/lime/200 = #d8f999
color/lime/300 = #bbf451
color/lime/400 = #9ae600
color/lime/500 = #7ccf00
color/lime/600 = #5ea500
color/lime/700 = #497d00
color/lime/800 = #3c6300
color/lime/900 = #35530e
color/lime/950 = #192e03
color/green/50 = #f0fdf4
color/green/100 = #dcfce7
color/green/200 = #b9f8cf
color/green/300 = #7bf1a8
color/green/400 = #05df72
color/green/500 = #00c950
color/green/600 = #00a63e
color/green/700 = #008236
color/green/800 = #016630
color/green/900 = #0d542b
color/green/950 = #032e15
color/emerald/50 = #ecfdf5
color/emerald/100 = #d0fae5
color/emerald/200 = #a4f4cf
color/emerald/300 = #5ee9b5
color/emerald/400 = #00d492
color/emerald/500 = #00bc7d
color/emerald/600 = #009966
color/emerald/700 = #007a55
color/emerald/800 = #006045
color/emerald/900 = #004f3b
color/emerald/950 = #002c22
color/teal/50 = #f0fdfa
color/teal/100 = #cbfbf1
color/teal/200 = #96f7e4
color/teal/300 = #46ecd5
color/teal/400 = #00d5be
color/teal/500 = #00bba7
color/teal/600 = #009689
color/teal/700 = #00786f
color/teal/800 = #005f5a
color/teal/900 = #0b4f4a
color/teal/950 = #022f2e
color/cyan/50 = #ecfeff
color/cyan/100 = #cefafe
color/cyan/200 = #a2f4fd
color/cyan/300 = #53eafd
color/cyan/400 = #00d3f3
color/cyan/500 = #00b8db
color/cyan/600 = #0092b8
color/cyan/700 = #007595
color/cyan/800 = #005f78
color/cyan/900 = #104e64
color/cyan/950 = #053345
color/sky/50 = #f0f9ff
color/sky/100 = #dff2fe
color/sky/200 = #b8e6fe
color/sky/300 = #74d4ff
color/sky/400 = #00bcff
color/sky/500 = #00a6f4
color/sky/600 = #0084d1
color/sky/700 = #0069a8
color/sky/800 = #00598a
color/sky/900 = #024a70
color/sky/950 = #052f4a
color/blue/50 = #eff6ff
color/blue/100 = #dbeafe
color/blue/200 = #bedbff
color/blue/300 = #8ec5ff
color/blue/400 = #51a2ff
color/blue/500 = #2b7fff
color/blue/600 = #155dfc
color/blue/700 = #1447e6
color/blue/800 = #193cb8
color/blue/900 = #1c398e
color/blue/950 = #162456
color/indigo/50 = #eef2ff
color/indigo/100 = #e0e7ff
color/indigo/200 = #c6d2ff
color/indigo/300 = #a3b3ff
color/indigo/400 = #7c86ff
color/indigo/500 = #615fff
color/indigo/600 = #4f39f6
color/indigo/700 = #432dd7
color/indigo/800 = #372aac
color/indigo/900 = #312c85
color/indigo/950 = #1e1a4d
color/violet/50 = #f5f3ff
color/violet/100 = #ede9fe
color/violet/200 = #ddd6ff
color/violet/300 = #c4b4ff
color/violet/400 = #a684ff
color/violet/500 = #8e51ff
color/violet/600 = #7f22fe
color/violet/700 = #7008e7
color/violet/800 = #5d0ec0
color/violet/900 = #4d179a
color/violet/950 = #2f0d68
color/purple/50 = #faf5ff
color/purple/100 = #f3e8ff
color/purple/200 = #e9d4ff
color/purple/300 = #dab2ff
color/purple/400 = #c27aff
color/purple/500 = #ad46ff
color/purple/600 = #9810fa
color/purple/700 = #8200db
color/purple/800 = #6e11b0
color/purple/900 = #59168b
color/purple/950 = #3c0366
color/fuchsia/50 = #fdf4ff
color/fuchsia/100 = #fae8ff
color/fuchsia/200 = #f6cfff
color/fuchsia/300 = #f4a8ff
color/fuchsia/400 = #ed6aff
color/fuchsia/500 = #e12afb
color/fuchsia/600 = #c800de
color/fuchsia/700 = #a800b7
color/fuchsia/800 = #8a0194
color/fuchsia/900 = #721378
color/fuchsia/950 = #4b004f
color/pink/50 = #fdf2f8
color/pink/100 = #fce7f3
color/pink/200 = #fccee8
color/pink/300 = #fda5d5
color/pink/400 = #fb64b6
color/pink/500 = #f6339a
color/pink/600 = #e60076
color/pink/700 = #c6005c
color/pink/800 = #a3004c
color/pink/900 = #861043
color/pink/950 = #510424
color/rose/50 = #fff1f2
color/rose/100 = #ffe4e6
color/rose/200 = #ffccd3
color/rose/300 = #ffa1ad
color/rose/400 = #ff637e
color/rose/500 = #ff2056
color/rose/600 = #ec003f
color/rose/700 = #c70036
color/rose/800 = #a50036
color/rose/900 = #8b0836
color/rose/950 = #4d0218
color/social/apple/primary = #000000
color/social/apple/secondary = #ffffff
color/social/facebook/primary = #0866ff
color/social/facebook/secondary = #ffffff
color/social/line/primary = #06c755
color/social/line/secondary = #ffffff
`;

const ALIAS = `
brand/50 = #fff7f2
brand/100 = #ffdecc
brand/200 = #ffbd99
brand/300 = #ff9b66
brand/400 = #ff7a33
brand/500 = #ff5900
brand/600 = #cc4700
brand/700 = #993500
brand/800 = #662400
brand/900 = #331200
brand/950 = #0d0400
brand/500-10 = #ff59001a
brand/500-20 = #ff590033
brand/500-30 = #ff59004d
brand/500-40 = #ff590066
brand/500-50 = #ff590080
brand/500-60 = #ff590099
static/black = #000000
static/white = #ffffff
static/black-10 = #0000001a
static/black-20 = #00000033
static/black-30 = #0000004d
static/black-40 = #00000066
static/black-50 = #00000080
static/black-60 = #00000099
static/black-70 = #000000b2
static/black-80 = #000000cc
static/black-90 = #000000e5
neutral/50 = #fafafa
neutral/100 = #f5f5f5
neutral/200 = #e5e5e5
neutral/300 = #d4d4d4
neutral/400 = #a1a1a1
neutral/500 = #737373
neutral/600 = #525252
neutral/700 = #404040
neutral/800 = #262626
neutral/900 = #171717
neutral/950 = #0a0a0a
base/50 = #f9fafb
base/100 = #f2f3f5
base/200 = #e5e7eb
base/300 = #d1d5dc
base/400 = #99a1af
base/500 = #6a7282
base/600 = #4a5565
base/700 = #364153
base/800 = #1e2939
base/900 = #101828
base/950 = #030712
success/50 = #f0fdf4
success/100 = #dcfce7
success/200 = #b9f8cf
success/300 = #7bf1a8
success/400 = #05df72
success/500 = #00c950
success/600 = #00a63e
success/700 = #008236
success/800 = #016630
success/900 = #0d542b
success/950 = #032e15
danger/50 = #fef2f2
danger/100 = #ffe2e2
danger/200 = #ffc9c9
danger/300 = #ffa2a2
danger/400 = #ff6467
danger/500 = #fb2c36
danger/600 = #e7000b
danger/700 = #c10007
danger/800 = #9f0712
danger/900 = #82181a
danger/950 = #460809
warning/50 = #fff7ed
warning/100 = #ffedd4
warning/200 = #ffd6a8
warning/300 = #ffb86a
warning/400 = #ff8904
warning/500 = #ff6900
warning/600 = #f54900
warning/700 = #ca3500
warning/800 = #9f2d00
warning/900 = #7e2a0c
warning/950 = #441306
info/50 = #eff6ff
info/100 = #dbeafe
info/200 = #bedbff
info/300 = #8ec5ff
info/400 = #51a2ff
info/500 = #2b7fff
info/600 = #155dfc
info/700 = #1447e6
info/800 = #193cb8
info/900 = #1c398e
info/950 = #162456
accent/rose 50 = #fff1f2
accent/rose = #ff2056
accent/yellow 50 = #fefce8
accent/yellow = #f0b100
accent/emerald 50 = #ecfdf5
accent/emerald = #00bc7d
accent/sky 50 = #f0f9ff
accent/sky = #00a6f4
accent/pink 50 = #fdf2f8
accent/pink = #f6339a
accent/violate 50 = #f5f3ff
accent/violate = #8e51ff
`;

const SEMANTIC = `
text/primary/default = #030712
text/primary/inverse = #fafafa
text/secondary/default = #6a7282
text/secondary/inverse = #a1a1a1
text/tertiary/default = #99a1af
text/tertiary/inverse = #525252
text/quaternary/default = #d1d5dc
text/quaternary/inverse = #404040
text/disabled/default = #d4d4d4
text/disabled/inverse = #525252
text/brand/default = #ff5900
text/brand/strong = #cc4700
text/danger/default = #e7000b
text/success/default = #00a63e
text/warning/default = #f54900
text/information/default = #155dfc
text/miscellaneous/rose = #ff2056
text/miscellaneous/yellow = #f0b100
text/miscellaneous/emerald = #00bc7d
text/miscellaneous/sky = #00a6f4
text/miscellaneous/violate = #8e51ff
text/miscellaneous/pink = #f6339a
icon/primary/default = #030712
icon/primary/inverse = #fafafa
icon/secondary/default = #6a7282
icon/secondary/inverse = #a1a1a1
icon/tertiary/default = #99a1af
icon/tertiary/inverse = #525252
icon/quaternary/default = #d1d5dc
icon/quaternary/inverse = #404040
icon/disabled/default = #d4d4d4
icon/disabled/inverse = #525252
icon/brand/default = #ff5900
icon/brand/strong = #cc4700
icon/danger/default = #e7000b
icon/success/default = #00a63e
icon/warning/default = #f54900
icon/information/default = #155dfc
icon/miscellaneous/rose = #ff2056
icon/miscellaneous/yellow = #f0b100
icon/miscellaneous/emerald = #00bc7d
icon/miscellaneous/sky = #00a6f4
icon/miscellaneous/violate = #8e51ff
icon/miscellaneous/pink = #f6339a
icon/social/line/primary = #06c755
icon/social/line/secondary = #ffffff
icon/social/apple/primary = #000000
icon/social/apple/secondary = #ffffff
icon/social/facebook/primary = #0866ff
icon/social/facebook/secondary = #ffffff
surface/main/primary = #ffffff
surface/main/secondary = #f2f3f5
surface/main/tertiary = #e5e7eb
surface/main/disabled = #f5f5f5
surface/strong/primary = #0a0a0a
surface/strong/secondary = #262626
surface/strong/tertiary = #525252
surface/strong/quaternary = #d4d4d4
surface/brand/solid/default = #ff5900
surface/brand/solid/subtle 50 = #fff7f2
surface/brand/solid/subtle 100 = #ffdecc
surface/brand/solid/strong 600 = #cc4700
surface/brand/solid/strong 700 = #993500
surface/brand/solid/strong 800 = #662400
surface/brand/transparent/10% = #ff59001a
surface/brand/transparent/20% = #ff590033
surface/brand/transparent/50% = #ff590080
surface/overlay/80% = #000000cc
surface/overlay/60% = #00000099
surface/overlay/50% = #00000080
surface/overlay/30% = #0000004d
surface/overlay/20% = #00000033
surface/overlay/10% = #0000001a
surface/danger/default = #e7000b
surface/danger/subtle = #fef2f2
surface/success/default = #00a63e
surface/success/subtle = #f0fdf4
surface/warning/default = #f54900
surface/warning/subtle = #fff7ed
surface/information/default = #155dfc
surface/information/subtle = #eff6ff
surface/miscellaneous/rose = #ff2056
surface/miscellaneous/rose 50 = #fff1f2
surface/miscellaneous/yellow = #f0b100
surface/miscellaneous/yellow 50 = #fefce8
surface/miscellaneous/emerald = #00bc7d
surface/miscellaneous/emerald 50 = #ecfdf5
surface/miscellaneous/sky = #00a6f4
surface/miscellaneous/sky 50 = #f0f9ff
surface/miscellaneous/violate = #8e51ff
surface/miscellaneous/violate 50 = #f5f3ff
surface/miscellaneous/pink = #f6339a
surface/miscellaneous/pink 50 = #fdf2f8
surface/social/line/primary = #06c755
surface/social/line/secondary = #ffffff
surface/social/apple/primary = #000000
surface/social/apple/secondary = #ffffff
surface/social/facebook/primary = #0866ff
surface/social/facebook/secondary = #ffffff
border/main/primary = #ffffff
border/main/secondary = #f2f3f5
border/main/tertiary = #e5e7eb
border/main/disabled = #f5f5f5
border/strong/primary = #171717
border/strong/secondary = #404040
border/strong/tertiary = #737373
border/strong/quaternary = #d4d4d4
border/brand/default = #ff5900
border/brand/subtle = #fff7f2
border/danger/default = #e7000b
border/danger/subtle = #fef2f2
border/success/default = #00a63e
border/success/subtle = #f0fdf4
border/warning/default = #f54900
border/warning/subtle = #fff7ed
border/information/default = #155dfc
border/information/subtle = #eff6ff
border/miscellaneous/rose = #ff2056
border/miscellaneous/rose 50 = #fff1f2
border/miscellaneous/yellow = #f0b100
border/miscellaneous/yellow 50 = #fefce8
border/miscellaneous/emerald = #00bc7d
border/miscellaneous/emerald 50 = #ecfdf5
border/miscellaneous/sky = #00a6f4
border/miscellaneous/sky 50 = #f0f9ff
border/miscellaneous/violate = #8e51ff
border/miscellaneous/violate 50 = #f5f3ff
border/miscellaneous/pink = #f6339a
border/miscellaneous/pink 50 = #fdf2f8
`;

function parse(block) {
  return block.trim().split('\n').map(l => l.trim()).filter(Boolean).map(line => {
    const i = line.indexOf('=');
    const name = line.slice(0, i).trim();
    const hex = line.slice(i + 1).trim();
    return { name, hex };
  });
}

function toDartColor(hex) {
  hex = hex.replace('#', '').trim().toLowerCase();
  let r, g, b, a;
  if (hex.length === 6) { a = 'ff'; r = hex.slice(0, 2); g = hex.slice(2, 4); b = hex.slice(4, 6); }
  else if (hex.length === 8) { r = hex.slice(0, 2); g = hex.slice(2, 4); b = hex.slice(4, 6); a = hex.slice(6, 8); }
  else throw new Error('bad hex: ' + hex);
  return '0x' + (a + r + g + b).toUpperCase();
}

function slug(name, dropPrefix) {
  let n = name;
  if (dropPrefix && n.startsWith(dropPrefix)) n = n.slice(dropPrefix.length);
  const words = n.split(/[\/\s\-]+/).filter(Boolean)
    .map(w => w.replace(/%/g, 'pct').replace(/[^a-zA-Z0-9]/g, ''))
    .filter(Boolean);
  return words.map((w, i) => i === 0
    ? w.charAt(0).toLowerCase() + w.slice(1)
    : w.charAt(0).toUpperCase() + w.slice(1)).join('');
}

function emitClass(className, doc, entries, dropPrefix) {
  const seen = new Map();
  const lines = [];
  const mapLines = [];
  for (const { name, hex } of entries) {
    const id = slug(name, dropPrefix);
    if (seen.has(id)) throw new Error(`identifier collision: "${id}" from "${name}" and "${seen.get(id)}"`);
    seen.set(id, name);
    lines.push(`  static const Color ${id} = Color(${toDartColor(hex)}); // ${name} = ${hex}`);
    mapLines.push(`    '${name}': ${id},`);
  }
  return `/// ${doc} (count: ${entries.length}).
abstract final class ${className} {
  const ${className}._();

${lines.join('\n')}

  /// Every token keyed by its exact Figma name.
  static const Map<String, Color> all = <String, Color>{
${mapLines.join('\n')}
  };
}
`;
}

const global = parse(GLOBAL);
const alias = parse(ALIAS);
const semantic = parse(SEMANTIC);

const out = `// GENERATED — do not edit by hand.
// Source: Figma "[PP] Design System" (fileKey 1aHYp1CNL5AHI154KdRCHf).
// Color tiers: Global (${global.length}) -> Alias (${alias.length}) -> Semantic (${semantic.length}).
// Single mode; light/dark concepts are baked into explicit token names
// (e.g. text/primary/inverse). Regenerate via tool/gen_colors.js.
// ignore_for_file: lines_longer_than_80_chars
import 'package:flutter/widgets.dart';

${emitClass('PoppaPalette', 'GLOBAL primitive palette — the raw color values', global, 'color/')}
${emitClass('PoppaAlias', 'ALIAS colors — semantic groupings over the palette', alias, null)}
${emitClass('PoppaColors', 'SEMANTIC colors — the layer every component binds to', semantic, null)}`;

const dest = process.argv[2];
fs.writeFileSync(dest, out);
console.log(`wrote ${dest}`);
console.log(`global=${global.length} alias=${alias.length} semantic=${semantic.length} total=${global.length + alias.length + semantic.length}`);
