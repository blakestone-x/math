'use strict';
// Exact normalized split F16 board scan for root three frequent colors + diameter.
// Run: node verify_f16_four_root_with_diameter_17.js
const assert=require('node:assert/strict');
function run(opts){


const M=Array.from({length:16},(_,a0)=>Array.from({length:16},(_,b)=>{
 let a=a0,z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;
}));

for(let a=0;a<16;a++){
 assert(M[a][1]===a);
 if(a)assert(M[a].includes(1));
 for(let b=0;b<16;b++)for(let c=0;c<16;c++){
  assert(M[a][b]===M[b][a]);
  assert(M[M[a][b]][c]===M[a][M[b][c]]);
  assert(M[a][b^c]===(M[a][b]^M[a][c]));
 }
}
assert(M[6][6]===7&&M[7][7]===6&&(6^7)===1);

const diff=(p,q)=>M[p[0]^q[0]][p[1]^q[1]];
function subs(a){return Array.from({length:1<<a.length},(_,m)=>a.filter((_,i)=>m>>i&1));}
function pals(k,max=15,low=2,L=[1]){if(k===1)return [L];return Array.from({length:max-low+1},(_,i)=>i+low).flatMap(x=>pals(k-1,max,x+1,[...L,x]));}
const stats={q:opts,rawPalettes:0,palettes:0,st:0,support:0,staticAlloc:0,weights:0,degreeOK:0,fullCounts:0,passing:0};
const boxes={},examples=[];
function dominance(m,ww){let n=0;while(m){let l=m&-m;m^=l;n+=ww[31-Math.clz32(l)];}return n;}
function possible44(nb,ww,thr){const n=ww.length;
 function rec(j,c,m){
  if(c>=4)return dominance(m,ww)>=thr;
  for(let k=j;k<n;k++){
   const q=m&nb[k];if(dominance(q,ww)<thr)continue;
   if(rec(k+1,c+ww[k],q))return true;
  }return false;
 }
 return rec(0,0,(1<<n)-1);
}
function classes(q){
 let alloc=[];
 for(let d=0;d<q;d++){
   if(q===4)alloc.push(Array.from({length:q},(_,i)=>i===d?0:1)); // 0=D;1=freq
   else for(let b=0;b<q;b++)
      alloc.push(Array.from({length:q},(_,i)=>i===d? (i===b?2:0): (i===b?3:1))); // 2=D+freq;3=twofreq
 }
 return alloc;
}
const minE=[4,18,22,36],maxE=[10,24,28,42],smallCap=[1,2,7,8],bigCap=[99,99,4,5];
for(const R of pals(opts)){
 stats.rawPalettes++;
 if(opts===3&&R.join(',')==='1,6,7')continue;
 let zz=R.slice(),rep=true;
 for(let i=0;i<3;i++){zz=zz.map(x=>M[x][x]).sort((a,b)=>a-b);if(zz.join(',')<R.join(','))rep=false;}
 if(!rep)continue;stats.palettes++;
 const shoulders=subs(R.slice(1)).map(xs=>[1,...xs]);
 for(const S of shoulders)for(const T of shoulders){
  if(S.join(',')>T.join(',')||S.some(x=>T.some(y=>!R.includes(M[x][y]))))continue;
  stats.st++;
  const base=[[0,0],...S.map(s=>[0,s]),...T.map(t=>[t,0])],s0=base.length;
  const O=[];
  for(let a=1;a<16;a++)for(let b=1;b<16;b++)if(base.every(y=>!diff([a,b],y)||R.includes(diff([a,b],y))))O.push([a,b]);
  for(const P of subs(O)){
   if(!P.length||P.length>7||P.some((x,i)=>P.slice(i+1).some(y=>diff(x,y)&&!R.includes(diff(x,y)))))continue;
   const V=[...base,...P],n=V.length;
   const edge=V.map(x=>V.map(y=>R.indexOf(diff(x,y))));
   if(R.some((_,i)=>!edge.some(x=>x.includes(i))))continue;
   stats.support++;
   const nb=R.map((_,r)=>edge.map(a=>a.reduce((s,x,k)=>x===r?s|(1<<k):s,0)));
   const comm=nb.map(u=>{const L=[];for(let j=0;j<n;j++)for(let k=j;k<n;k++)if(u[j]&u[k])L.push([j===k?j:-1,u[j]&u[k]]);return L;});
   let allowed=classes(opts).filter(A=>A.every((c,r)=>comm[r].every(([j,k])=>j!==-1||dominance(k,Array(n).fill(1))<=smallCap[c])));
   if(!allowed.length)continue;stats.staticAlloc+=allowed.length;
   const E=Array(opts).fill(0),row=Array(16).fill(0),col=Array(16).fill(0),W=Array(n).fill(0),floor=Array(n).fill(1);
   function walk(i,left,t,AA){
    if(i===n){
     if(left)return;stats.weights++;
     if(W.some((_,k)=>edge[k].reduce((s,r,z)=>r<0?s:s+W[z],0)<t))return;
     stats.degreeOK++;
     for(const A of AA){
      if(!A.every((c,r)=>E[r]>=minE[c]&&E[r]<=maxE[c]))continue;
      stats.fullCounts++;
      if(A.some((c,r)=>bigCap[c]<99&&possible44(nb[r],W,bigCap[c])))continue;
      stats.passing++;
      const typ=JSON.stringify([A,E,t,n]);
      boxes[typ]=(boxes[typ]||0)+1;
      if(examples.length<40)examples.push({R,S,T,P,W:W.slice(),E:E.slice(),A,t});
     }return;
    }
    const [x,y]=V[i],L=Math.min(left-(n-i-1),9-row[x],9-col[y],i<s0?left:7-t),prev=Array(opts).fill(0);
    for(let j=0;j<i;j++)if(edge[i][j]>=0)prev[edge[i][j]]+=W[j];
    for(let w=1;w<=L;w++){
     if(E.reduce((s,e,j)=>s+e+w*prev[j],0)>64)break;
     const sum=E.map((e,r)=>e+w*prev[r]);floor[i]=w;W[i]=w;
     const ok=AA.filter(A=>A.every((c,r)=>sum[r]<=maxE[c]&&comm[r].every(([j,K])=>(j!==-1&&floor[j]<2)||dominance(K,floor)<=smallCap[c])));
     if(!ok.length)continue;
     row[x]+=w;col[y]+=w;for(let r=0;r<opts;r++)E[r]=sum[r];
     walk(i+1,left-w,t+(i>=s0?w:0),ok);
     row[x]-=w;col[y]-=w;for(let r=0;r<opts;r++)E[r]-=w*prev[r];
    }
    floor[i]=1;W[i]=0;
   }
   walk(0,17,0,allowed);
  }
 }
}
return {stats,boxes,examples};

}
const three=run(3),four=run(4);



assert.deepEqual(three.stats,{q:3,rawPalettes:91,palettes:24,st:101,support:84,staticAlloc:754,weights:3200,degreeOK:1004,fullCounts:0,passing:0});
assert.deepEqual(four.stats,{q:4,rawPalettes:364,palettes:94,st:856,support:694,staticAlloc:2565,weights:0,degreeOK:0,fullCounts:0,passing:0});
console.log(JSON.stringify({three:three.stats,four:four.stats}));

