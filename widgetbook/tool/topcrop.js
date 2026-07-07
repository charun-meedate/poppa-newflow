const fs=require('fs'); const {PNG}=require('pngjs');
const [,,src,dst,h]=process.argv;
const img=PNG.sync.read(fs.readFileSync(src));
const H=Math.min(parseInt(h),img.height);
const out=new PNG({width:img.width,height:H});
PNG.bitblt(img,out,0,0,img.width,H,0,0);
fs.writeFileSync(dst,PNG.sync.write(out));
