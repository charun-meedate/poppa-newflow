'use strict';
// Pixel diff: Figma export vs Flutter render.
//   node tool/pixel_diff.js <figma.png> <flutter.png> [diff.png] [threshold] [maxPct]
// If dimensions differ slightly (sub-pixel text-width rounding), both images are
// padded (transparent, top-left aligned) to the max canvas and diffed; the size
// delta is reported separately so it is not confused with color/position error.
const fs = require('fs');
const { PNG } = require('pngjs');
const pixelmatch = require('pixelmatch');

const [, , aPath, bPath, outPath = 'diff.png', thrStr = '0.1', maxPctStr = '1.0'] = process.argv;
if (!aPath || !bPath) {
  console.error('usage: node pixel_diff.js <figma.png> <flutter.png> [diff.png] [threshold] [maxPct]');
  process.exit(2);
}
const figma = PNG.sync.read(fs.readFileSync(aPath));
const flutter = PNG.sync.read(fs.readFileSync(bPath));

const W = Math.max(figma.width, flutter.width);
const H = Math.max(figma.height, flutter.height);
function pad(src) {
  if (src.width === W && src.height === H) return src;
  const dst = new PNG({ width: W, height: H, fill: true }); // transparent
  PNG.bitblt(src, dst, 0, 0, src.width, src.height, 0, 0);
  return dst;
}
const a = pad(figma);
const b = pad(flutter);
const diff = new PNG({ width: W, height: H });
const mismatch = pixelmatch(a.data, b.data, diff.data, W, H, {
  threshold: parseFloat(thrStr),
  includeAA: false,
});
fs.writeFileSync(outPath, PNG.sync.write(diff));

const total = W * H;
const pct = (mismatch / total) * 100;
const sizeMatch = figma.width === flutter.width && figma.height === flutter.height;
console.log(JSON.stringify({
  figma: `${figma.width}x${figma.height}`,
  flutter: `${flutter.width}x${flutter.height}`,
  sizeMatch,
  sizeDeltaPx: { w: flutter.width - figma.width, h: flutter.height - figma.height },
  mismatchedPixels: mismatch,
  totalPixels: total,
  mismatchPct: +pct.toFixed(3),
  diff: outPath,
}, null, 2));
process.exit(pct <= parseFloat(maxPctStr) ? 0 : 1);
