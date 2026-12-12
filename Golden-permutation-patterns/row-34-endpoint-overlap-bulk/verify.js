'use strict';
const alt=process.argv.includes('--alt');
const P=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
const cap=[6617973188,6617568984,6600832197,6603944350,6606371956,6606405957,6600766444,6609128300,6608349249,6608473964,6611860369,6598389753,6570335175,6569926188,6600384754,6611401867,6617324544,6611959017,6608619861,6604023051,6611234224,6600109471,6606462798,6607715440,6606496721,6606647332,6605817825,6611569271,6615676566,6613031155,6604632273,6604299908,6601375995],I=13184901083;
function pop(x){x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24;}
function binom(n,k){let z=1;for(let j=0;j<k;j++)z=z*(n-j)/(j+1);return k>n?0:z;}
function layer(k,sources,sourceBitwords){
  const cap0=sourceBitwords.reduce((s,w)=>s+binom(w.length,k),0);
  let cap=2;while(cap<cap0*1.25)cap*=2;
  const lo=new Uint32Array(cap),mi=new Uint32Array(cap),hi=new Uint32Array(cap),cm=cap-1;
  let count=0,visits=0,prior=[],bits;
  function add(l,m,h){
    let hl=Math.imul(l^0x9e3779b9,0x85ebca6b)^Math.imul(m^0x9e3779b9,0xc2b2ae35)^Math.imul(h^0x9e3779b9,0x27d4eb2f);
    hl=Math.imul(hl^(hl>>>16),0x7feb352d);hl=Math.imul(hl^(hl>>>15),0x846ca68b);hl^=hl>>>16;
    let j=hl&cm;++l;
    while(lo[j]!==0){
      if(lo[j]===l && mi[j]===m && hi[j]===h)return;
      j=(j+1)&cm;
    }
    lo[j]=l;mi[j]=m;hi[j]=h;count++;
  }
  const B=2**30, MASK=B-1;
  function dfs(i,d,mask,l,m,h){
    if(d===k){
      for(let j=0;j<prior.length;j++)if((mask&prior[j])===mask)return;
      visits++;add(l,m,h);return;
    }
    const f=d+1, end=bits.length-k+d;
    for(;i<=end;i++){
      let b=bits[i],r=pop(mask&(b-1));
      if(alt)r=pop(mask)-r;
      let L=l*f+r, M=m*f+Math.floor(L/B), H=h*f+Math.floor(M/B);
      dfs(i+1,f,mask|b,L&MASK,M&MASK,H);
    }
  }
  for(let i=0;i<sources.length;i++){bits=sourceBitwords[i];dfs(0,0,0,0,0,0);prior.push(sources[i]);}
  return [count,visits];
}


const rows=[{"c":1,"s":0,"e":1,"oldUpper":6617568984,"scope":[[13,21,8,29,3,16,24,11,19,6,27,1,14,22,9,30,17,4,25,12,20,7,28,15,2,23],[13,21,8,3,16,24,11,19,6,1,14,22,9,17,4,25,12,20,7,15,2,23,10,18,5],[13,21,8,29,3,16,24,11,32,19,6,27,1,14,22,9,30,17,4,25,12]],"checked":[13,14,12,15,11,16,10],"overlap":54461838,"upper":13180676131,"strict":true},{"c":2,"s":33,"e":2,"oldUpper":6600832197,"scope":[[5,18,10,23,2,15,7,20,12,25,4,17,9,22,14,1,6,19,11,24,16,3,8,21,13]],"checked":[13,14,12,15,11],"overlap":17254823,"upper":13184409572,"strict":true},{"c":6,"s":0,"e":6,"oldUpper":6600766444,"scope":[[10,31,18,5,26,13,21,8,29,3,16,24,11,32,19,6,27,1,14,22,9,30,17,4,25,12],[10,18,5,26,13,21,8,3,16,24,11,19,6,27,1,14,22,9,17,4,25,12,20,7],[10,18,5,13,21,8,3,16,11,19,6,1,14,22,9,17,4,12,20,7,15,2]],"checked":[13,14,12],"overlap":26681291,"upper":13174851598,"strict":true},{"c":9,"s":33,"e":9,"oldUpper":6608473964,"scope":[[28,7,20,12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18],[7,20,12,4,17,9,22,14,1,6,19,11,16,3,8,21,13,5,18,10],[7,12,4,9,14,1,6,11,3,8,13,5,10,2]],"checked":[13,14,12,15,11],"overlap":32131600,"upper":13184816329,"strict":true},{"c":11,"s":33,"e":11,"oldUpper":6598389753,"scope":[[20,12,25,4,17,9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15],[20,12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18]],"checked":[13,14,12],"overlap":25706263,"upper":13171073244,"strict":true},{"c":14,"s":0,"e":14,"oldUpper":6600384754,"scope":[[12,20,7,28,15,2,23,10,18,5,26,13,21,8,29,3,16,24,11,19,6,27,1,14,22,9],[12,20,7,15,2,23,10,18,5,13,21,8,3,16,24,11,19,6,1,14,22,9,17,4],[12,20,7,28,15,2,23,10,31,18,5,26,13,21,8,29,3,16,24,11]],"checked":[13,14,12],"overlap":25849967,"upper":13174919542,"strict":true},{"c":15,"s":0,"e":15,"oldUpper":6611401867,"scope":[[25,12,20,7,28,15,2,23,10,18,5,26,13,21,8,29,3,16,24,11,19,6,27,1,14,22],[25,12,20,7,28,15,2,23,10,31,18,5,26,13,21,8,29,3,16,24,11]],"checked":[13,14,12,15,11,16,10],"overlap":38232355,"upper":13184571380,"strict":true},{"c":19,"s":0,"e":19,"oldUpper":6604023051,"scope":[[9,30,17,4,25,12,20,7,28,15,2,23,10,31,18,5,26,13,21,8,29,3,16,24,11],[9,17,4,25,12,20,7,15,2,23,10,18,5,26,13,21,8,3,16,24,11,19,6],[9,17,4,12,20,7,15,2,10,18,5,13,21,8,3,16,11,19,6,1,14]],"checked":[13,14,12,15,11,16,10],"overlap":23378642,"upper":13184667461,"strict":true},{"c":20,"s":0,"e":20,"oldUpper":6611234224,"scope":[[22,9,30,17,4,25,12,20,7,28,15,2,23,10,31,18,5,26,13,21,8,29,3,16,24,11],[22,9,17,4,25,12,20,7,15,2,23,10,18,5,26,13,21,8,3,16,24,11,19,6],[9,4,12,7,2,10,5,13,8,3,11,6,1]],"checked":[13,14,12,15,11],"overlap":37835826,"upper":13184632623,"strict":true},{"c":20,"s":33,"e":20,"oldUpper":6611234224,"scope":[[14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4],[14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20],[14,1,6,19,11,16,3,8,21,13,5,18,10,2,15,7,20,12,4,17,9]],"checked":[13,14,12,15,11],"overlap":43354919,"upper":13179113530,"strict":true},{"c":23,"s":33,"e":23,"oldUpper":6607715440,"scope":[[6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,7,20,12,25,4,17,9,22,14,1],[6,19,11,24,16,3,29,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17],[6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20]],"checked":[13,14,12,15,11],"overlap":39060082,"upper":13176370799,"strict":true},{"c":30,"s":33,"e":30,"oldUpper":6604632273,"scope":[[29,8,21,13,26,5,18,31,10,23,2,15,28,7,20,12,25,4,17,30,9,22,14,1,27,6],[8,21,13,5,18,10,23,2,15,7,20,12,4,17,9,22,14,1,6,19,11]],"checked":[13,14,12,15,11],"overlap":31914126,"upper":13177350421,"strict":true},{"c":32,"s":0,"e":32,"oldUpper":6601375995,"scope":[[8,29,3,16,24,11,19,6,27,1,14,22,9,30,17,4,25,12,20,7,28,15,2,23,10],[8,3,16,24,11,19,6,1,14,22,9,17,4,25,12,20,7,15,2,23,10,18,5],[8,3,16,11,19,6,1,14,9,17,4,12,20,7,15,2,10,18,5,13],[8,29,3,16,24,11,32,19,6,27,1,14,22,9,30,17,4,25,12]],"checked":[13,14,12,15,11],"overlap":19171843,"upper":13183580148,"strict":true},{"c":32,"s":33,"e":32,"oldUpper":6601375995,"scope":[[21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17,9,22,14,1,27,6,19,11,24,16],[21,13,26,5,18,31,10,23,2,15,28,7,20,12,25,4,17,30,9,22,14,1,27,6,19]],"checked":[13,14,12],"overlap":29828675,"upper":13172923316,"strict":true}];
for(const {c,s,e,oldUpper,scope,checked,overlap,upper,strict} of rows){
  let q=P.slice(c).concat(P.slice(0,c));if(s===0)q.reverse();
  const prefix=q.map((v,i)=>q.slice(0,i).filter(w=>w<v));
  if(!scope.every(w=>prefix.some(p=>w.every(y=>p.includes(y)))&&w.join()===q.filter(y=>w.includes(y)).join()))throw Error('invalid scope');
  const wbits=scope.map(w=>(alt?w.slice().reverse():w).map(y=>1<<(y-1))),masks=wbits.map(w=>w.reduce((a,b)=>a|b,0));
  if((s!==0&&s!==33)||new Set(checked).size!==checked.length||checked.some(k=>!Number.isInteger(k)||k<0||k>26))throw Error('invalid seam or layers');
  const o=checked.reduce((z,k)=>z+layer(k,masks,wbits)[0],0);
  if(o!==overlap||oldUpper!==cap[c]||upper!==2*oldUpper+1-o||upper>=I||e!==(c+s)%33)throw Error('bad cap');
  console.log(c,s,e,overlap,upper);
}
if(process.argv[2]&&!process.argv[2].startsWith('--')){
 const fs=require('node:fs'),crypto=require('node:crypto'),assert=require('node:assert/strict');
 const raw=fs.readFileSync(process.argv[2]);
 const sha=x=>crypto.createHash('sha256').update(x).digest('hex');
 assert.equal(sha(raw),'3ed33c0b10ca43a3bc0418da1d42188315ab73b03344b4c2196abf8c4f61c55a');
 if(process.argv[3]&&!process.argv[3].startsWith('--')){
  const raw2=fs.readFileSync(process.argv[3]);
  assert.equal(sha(raw2),'91e79cbfbfbd823cac8ea058feb4134bdae4039b90d1ad5524718be6244963f1');
  assert.deepEqual(raw2.toString().trim().split('\n').map(s=>Number(s.trim().split(/\s+/)[3])),cap);
 }
 const t=raw.toString().trim().split('\n').map(l=>l.trim().split(/\s+/).map(Number));
 assert.equal(t.length,1122);assert.equal(new Set(t.map(([c,s])=>c+'/'+s)).size,1122);
 const old={'13/3':13153148869,'13/0':13014986611,'12/33':13014986611};
 const updates=Object.fromEntries(rows.map(r=>[r.c+'/'+r.s,r.upper]));
 updates['0/33']=13184577937;
 const out=t.map(([c,s,e,u])=>{assert(c>=0&&c<33&&s>=0&&s<=33&&e===(c+s)%33);return [c,s,e,Math.min(u,old[c+'/'+s]??Infinity)];});
 assert.equal(out.filter(a=>a[3]<I).length,718);
 assert(out.filter(a=>a[3]>=I&&updates[a[0]+'/'+a[1]]<I).length===15);
 assert.deepEqual(Array.from({length:33},(_,e)=>e).filter(e=>out.filter(a=>a[2]===e).every(a=>Math.min(a[3],updates[a[0]+'/'+a[1]]??Infinity)<I)),[12,13,16,17]);
 console.log('exclusions',733,'remaining',389);
}

