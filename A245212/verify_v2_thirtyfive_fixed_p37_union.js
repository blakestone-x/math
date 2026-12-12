'use strict';
// Read-only union of already frozen p37 exact receipts. Never computes an exponent.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const SHA_MANIFEST='17f773c235d78f33db711b2b0b0d7d104f0f42bae2becd6c4c42f0f37cf4d97c';
const SHA_CATALOG='b9741633618fe5e728d7ae4d4c0955178325358008f199dddc8f8338d91b90d0';
const TRANCHE_SHA=[
 'a39cf0b6b10728f087d1aca0fc27424a49ae853647cecc1e92c050ba8c6e8e33',
 '29b08fd01242d13cdca3cf8ff71ac562ba42f98427c65a70765b92f27a8d9ff6',
 '2f8448d907ce77a3aa50868f20df7f90223ab826d51519ef22c3d8269a79d189',
 '37b284e397e658b5cccf29787199b86cd975ac2690baa3aed6b6c0f13a9561c8'
];
const scopes=[[1,8,0,2048],[9,24,2048,6144],[25,44,6144,11264],[45,63,11264,15903]];
const STEM='v2-thirtyfive-fixed-p37-', hex=/^[0-9a-f]{64}$/;
function ck(test,why){if(!test)throw Error(why);}
function same(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function sha(s){return crypto.createHash('sha256').update(s).digest('hex');}
function parseCanonical(s,digest,label){
 ck(sha(s)===digest,'immutable SHA '+label);
 const x=JSON.parse(s);
 ck(JSON.stringify(x)+'\n'===s,'canonical encoding '+label);return x;
}
function empty(n){return Array(n).fill(0);}
function peak(a,b){return a.map((x,i)=>Math.max(x,b[i]));}
function add(a,b){return a.map((x,i)=>x+b[i]);}
function addCounts(a,b){return a.map((x,i)=>i>=9?Math.max(x,b[i]):x+b[i]);}
function safeVec(x,n){return Array.isArray(x)&&x.length===n&&x.every(v=>Number.isSafeInteger(v)&&v>=0);}
function num(s){return String(s).padStart(2,'0');}
function verify(read,has){
 const man=STEM+'manifest.json';
 const mb=has(man)?read(man):[1,2,3].map(x=>read(STEM+'manifest.part'+x)).join('');
 const m=parseCanonical(mb,SHA_MANIFEST,man);
 ck(m.schema===1&&m.p===37&&m.supportCount===15903&&m.catalogSHA===SHA_CATALOG&&m.blocks.length===63&&m.shards===646,'full bounded support manifest');
 const geometry=new Map();
 let cursor=0;
 for(let i=0;i<m.blocks.length;i++){
  const b=i+1, blk=m.blocks[i], aa=256*i,bb=Math.min(15903,aa+256);
  ck(blk[0]===b&&blk[1]===aa&&blk[2]===bb&&hex.test(blk[3])&&hex.test(blk[4]),'catalog block geometry '+b);
  for(let k=0;k<blk[5].length;k++){
   const s=blk[5][k],j=k+1;
   ck(s[0]===cursor&&s[1]>s[0]&&s[1]<=bb&&s[15].match(hex),'catalog shard geometry '+b+'/'+j);
   ck(s[1]-s[0]<=176&&s[7]<=12000&&s[8]<=300000,'catalog declared caps '+b+'/'+j);
   geometry.set(b+':'+j,s);cursor=s[1];
  }
  ck(cursor===bb,'catalog block end '+b);
 }
 ck(geometry.size===646&&cursor===15903,'catalog complete union');
 let totals=empty(11), planTotals=empty(6), exponents=empty(3);
 const checked=new Set(), allRows=[], summary=[];
 cursor=0;
 for(let ti=0;ti<4;ti++){
  const t=ti+1, name=STEM+'tranche'+num(t)+'-results.json';
  const p=parseCanonical(read(name),TRANCHE_SHA[ti],name),scope=scopes[ti], [b0,b1,a0,a1]=scope;
  ck(p.schema===1&&p.p===37&&p.tranche===t&&p.pinnedCatalog===SHA_CATALOG&&p.pinnedManifest===SHA_MANIFEST&&same(p.range,[a0,a1]),'fixed tranche scope '+t);
  ck(same(p.columns,[t===1?"windowCount":"windows","slots","zero","sign","mod","belowFloor","exponentBits","powerDivisibility","terminalEqualityTests","maxZBits","maxPowerBits"]),'exclusive count schema '+t);
  const rows=[];
  if(t===1){
   ck(p.rows.length===72&&p.pilot[0]===8&&p.pilot[1]===8,'one immutable pilot receipt');
   rows.push(...p.rows);
   const [b,j,rd,c,e,receipts]=p.pilot, k=geometry.get('8:8');
   ck(k[0]===2047&&k[1]===2048&&k[15]==='4c92a562125b49e446c509067e926cd816b0e683e92256d0126049eff81c1680'&&rd==='50779aff0c6a4169f00cf1aae4f5b29031ac093ffb96a2e795c894f78b805f15','pinned pilot row digest');
   rows.push([b,j,k[0],k[1],k[4],k[5],k[6],k[15],rd,c,e,receipts]);
  }else{
   ck(same(p.blocks,[b0,b1]),'tranche block scope');
   ck(same(p.sectionColumns,["block","shard","start","end","analyticOnly","first","HonlyCuts","planDigest","resultDigest","counts","maxExponentsLocalLastPair","receipts"]),'tranche section schema');
   let next=b0;
   for(const s of p.sections){
    const [lo,hi]=s.blocks, file=STEM+'tranche'+num(t)+'-section'+num(lo)+'-'+hi+'.json';
    ck(lo===next&&hi>=lo&&hi<=b1,'tranche section interval');
    const q=parseCanonical(read(file),s.sha256,file);
    ck(q.schema===1&&q.p===37&&same(q.blocks,[lo,hi])&&q.rows.length===s.rows&&q.rows.every(r=>r[0]>=lo&&r[0]<=hi),'tranche section content');
    rows.push(...q.rows);next=hi+1;
   }
   ck(next===b1+1,'tranche sections complete');
  }
  let subtotal=empty(11), subPlan=empty(6), subEx=empty(3);
  ck(cursor===a0,'tranche ordered start');
  for(const r of rows){
   ck(Array.isArray(r)&&r.length===12,'receipt row schema');
   const [b,j,a,z,analytic,first,cut,planDigest,resultDigest,counts,e,receipts]=r,key=b+':'+j,g=geometry.get(key);
   ck(g&&b>=b0&&b<=b1&&!checked.has(key),'unique authorized shard '+key);
   ck(a===cursor&&a===g[0]&&z===g[1]&&z<=a1,'gap-free ordered shard '+key);
   ck(analytic===g[4]&&first===g[5]&&cut===g[6]&&planDigest===g[15]&&hex.test(resultDigest),'literal geometry caps and row digest '+key);
   ck(safeVec(counts,11)&&counts[0]===g[7]&&counts[1]===g[8]&&counts.slice(2,9).reduce((x,y)=>x+y,0)===counts[1],'exhaustive ray counts '+key);
   ck(counts[9]<=g[9]&&counts[10]<=g[9]*g[14].toString(2).length&&safeVec(e,3)&&Math.max(...e)<=20000,'actual bound and exponent guards '+key);
   ck(Array.isArray(receipts)&&receipts.length===counts[8]&&receipts.every(x=>x.coordinates.length===6&&x.coordinates.every(v=>/^[0-9]+$/.test(v))&&[1,-1].includes(x.sign)&&x.directBits>=1&&hex.test(x.directDigest)&&hex.test(x.rayDigest)),'only resolved exact comparison receipts '+key);
   subtotal=addCounts(subtotal,counts);subPlan=add(subPlan,[z-a,analytic,first,cut,counts[0],counts[1]]);subEx=peak(subEx,e);
   allRows.push(r);checked.add(key);cursor=z;
  }
  ck(cursor===a1&&same(subtotal,p.totals)&&same(subPlan,p.planTotals)&&same(subEx,p.maxExponentsLocalLastPair),'immutable exact tranche totals '+t);
  totals=addCounts(totals,subtotal);planTotals=add(planTotals,subPlan);exponents=peak(exponents,subEx);
  summary.push([t,b0,b1,rows.length,subPlan]);
 }
 ck(cursor===15903&&checked.size===geometry.size&&checked.size===646,'entire p37 support range and every shard');
 ck(same(planTotals,[m.supportCount,...m.totals]),'global exact arithmetic catalog counts');
 ck(same(planTotals,[15903,617,1579500,5266,1988094,180451175]),'literal full support phase accounting');
 ck(process.resourceUsage().maxRSS<=150*1024,"union audit RSS hard cap");
 return {scope:"p37 fixed negative-mixed supports, read-only receipts",verified:true,supportRange:[0,cursor],shards:checked.size,planTotals,gateTotals:totals,maxExponentsLocalLastPair:exponents,sectionSummaries:summary,orderedUnionDigest:sha(JSON.stringify(allRows)),pinnedManifest:SHA_MANIFEST};
}
function run(read,has){const r=verify(read,has);console.log(JSON.stringify(r));}
if(process.argv.includes('--bundle')||process.env.P37_UNION_BUNDLE==='1'){
 // Read-only framed stream transport, used for replay in a read-only workspace.
 const files=new Map();let rest='',done=false;
 process.stdin.setEncoding('utf8');
 function finish(){
  if(done)return;done=true;process.stdin.pause();
  run(k=>{ck(files.has(k),'missing bundle artifact '+k);return files.get(k);},k=>files.has(k));
  process.stdin.destroy();
 }
 process.stdin.on('data',data=>{
  rest+=data;
  for(let at;(at=rest.indexOf('\n'))>=0;){
   const row=rest.slice(0,at);rest=rest.slice(at+1);
   if(row==='END_P37_UNION'){ck(rest.length===0,'trailing input after end marker');finish();return;}
   const [name,txt]=JSON.parse(row);
   ck(!files.has(name)&&typeof txt==='string','duplicate or invalid bundle artifact');
   files.set(name,txt);
  }
 });
 process.stdin.on('end',()=>{ck(!rest,'partial bundle record');finish();});
}else{
 const dir=process.argv[2]||__dirname;
 run(k=>fs.readFileSync(path.join(dir,k),'utf8'),k=>fs.existsSync(path.join(dir,k)));
}
