'use strict';
// Frozen p47 negative-subband catalog views; no candidate recovery or terminal mode.
const fs=require('node:fs'),crypto=require('node:crypto'),assert=require('node:assert/strict');
const [mode,file]=process.argv.slice(2);
assert(process.argv.length===4&&['fixed','negative173'].includes(mode));
assert(fs.statSync(file).size<=40000);
let src=fs.readFileSync(file,'utf8');
assert.equal(crypto.createHash('sha256').update(src).digest('hex'),'f2d8ca00268ab7a005f21ec136ab97084c3b62f36e76a4cff1309433cda93a6b');
const from='}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));';
assert.equal(src.split(from).length,2);
src=src.replace(from,'}else process.stdout.write(local.map(r=>JSON.stringify(r)+"\\n").join(""));');
process.argv=[process.argv[0],file,mode];eval(src);
