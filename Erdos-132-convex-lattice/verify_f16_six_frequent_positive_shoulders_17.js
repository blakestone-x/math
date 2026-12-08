'use strict';
// Exact normalized F16 board scan: six frequent root colors, positive shoulders.
// Replay with Node; no input files.
const assert=require('node:assert/strict');

function mul(a,b){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const prod=(a,b)=>M[a[0]^b[0]][a[1]^b[1]], bit=i=>1<<i;
const subs=X=>Array.from({length:1<<X.length},(_,i)=>X.filter((_,j)=>i>>j&1));
function pals(k,low=2,L=[1]){if(k===1)return [L];return Array.from({length:16-low},(_,i)=>i+low).flatMap(x=>pals(k-1,x+1,[...L,x]));}
const pop=m=>{let n=0;while(m){m&=m-1;n++;}return n;};
function weighted(m,W){let n=0;while(m){const l=m&-m;m^=l;n+=W[31-Math.clz32(l)];}return n;}

function types(k){
 const out=[];
 let F=[];
 function fill(j,left){
  if(j===k){if(left===0)out.push(F.map(f=>({f,d:0,l:18*f,h:18*f+6,pairCap:f===1?2:f===2?8:99,bigCap:f===2?5:99})));return;}
  for(let a=1;a<=left;a++){F[j]=a;fill(j+1,left-a);}
 }
 fill(0,6);
 return out;
}
function has4(nb,W,minRight){
 function rec(start,c,and){
   if(c>=4)return weighted(and,W)>=minRight;
   for(let j=start;j<W.length;j++){const a=and&nb[j];if(weighted(a,W)<minRight)continue;if(rec(j+1,c+W[j],a))return true;}
   return false;
 }
 return rec(0,0,(1<<W.length)-1);
}
// The field-table validation is deliberately independent of the scan loops.
for(let a=0;a<16;a++){
 if(M[a][1]!==a||(a&&!M[a].includes(1)))throw Error("invalid multiplication table");
 for(let b=0;b<16;b++)for(let c=0;c<16;c++)
  if(M[a][b]!==M[b][a]||M[M[a][b]][c]!==M[a][M[b][c]]||M[a][b^c]!==(M[a][b]^M[a][c]))throw Error("invalid field");
}
if((6^7)!==1||M[6][6]!==7||M[7][7]!==6)throw Error("bad F4 labels");
const axis=a=>Math.min(a,M[a][6],M[a][7]);
function run(k,cap,isolate){
 const stats={k,palettes:0,shoulders:0,supports:0,staticAlloc:0,weights:0,degreeOK:0,windowsOK:0,mixed44:0,mixed45:0,bicliquesOK:0};
 const profiles={}, examples=[];
 const allocations=types(k);
 for(const R of pals(k)){
  let Q=R.slice(),ok=true;
  for(let j=0;j<3;j++){Q=Q.map(x=>M[x][x]).sort((a,b)=>a-b);if(Q.join(',')<R.join(','))ok=false;}if(!ok)continue;
  stats.palettes++;
  const small=subs(R.slice(1)).map(S=>[1,...S]);
  for(const S of small)for(const T of small){
   if(S.join(',')>T.join(',')||S.some(s=>T.some(t=>!R.includes(M[s][t]))))continue;
   stats.shoulders++;
   const B=[[0,0],...S.map(s=>[0,s]),...T.map(t=>[t,0])],O=[];
   for(let x=1;x<16;x++)for(let y=1;y<16;y++){
    const Q=[x,y];if(B.every(P=>!prod(P,Q)||R.includes(prod(P,Q))))O.push(Q);
   }
   let baseMask=0;for(let i=0;i<B.length;i++)for(let j=0;j<i;j++){const r=R.indexOf(prod(B[i],B[j]));if(r>=0)baseMask|=bit(r);}
   function profile(V){
    const n=V.length,s0=B.length,E=Array(k).fill(0),row=Array(16).fill(0),col=Array(16).fill(0),W=Array(n).fill(1);
    const nb=R.map(()=>Array(n).fill(0)), directions=R.map(()=>new Set());const edges=R.map(()=>[]);
    for(let i=0;i<n;i++){
     row[V[i][0]]++;col[V[i][1]]++;
     for(let j=0;j<i;j++){const r=R.indexOf(prod(V[i],V[j]));if(r<0)continue;
      E[r]++;nb[r][i]|=bit(j);nb[r][j]|=bit(i);directions[r].add(axis(V[i][0]^V[j][0]));edges[r].push([i,j]);}
    }
    if(row.some(x=>x>cap)||col.some(x=>x>cap))return;
    const iso=V.map(([x,y])=>!isolate||row[x]===1&&col[y]===1);
    const comm=[],triMask=Array(k).fill(0),cliq=Array(k).fill(false),diamBad=Array(k).fill(false);
    for(let r=0;r<k;r++){
     const A=[];const P=nb[r];
     for(let i=0;i<n;i++)for(let j=i;j<n;j++){
      const m=P[i]&P[j];if(m)A.push([i===j?i:-1,m]);
      if(i===j||!(P[i]&bit(j)))continue;
      let z=m;while(z){const l=z&-z;z^=l;const k=31-Math.clz32(l),t=bit(i)|bit(j)|l;
       triMask[r]|=t;
       if(m&P[k])cliq[r]=true;
       if(edges[r].some(([i,j])=>!(t&bit(i))&&!(t&bit(j))))diamBad[r]=true;
      }
     }
     comm.push(A);
    }
    let opts=allocations.filter(A=>A.every((z,r)=>{
     if(E[r]>z.h)return false;
     if(z.f+z.d===1){
      if(cliq[r])return false;
      if(z.d&&diamBad[r])return false;
      if(z.f&&directions[r].size===1)return false;
     }
     return comm[r].every(([i,m])=>i>=0||pop(m)<=z.pairCap);
    }));
    if(!opts.length)return;stats.staticAlloc+=opts.length;
    function walk(i,left,t,opts){
     if(i===n){if(left)return;stats.weights++;
      if(nb[0].some((_,j)=>nb.reduce((s,N)=>s+weighted(N[j],W),0)<t))return;
      stats.degreeOK++;
      for(const A of opts){
       if(!A.every((Z,r)=>E[r]>=Z.l&&E[r]<=Z.h))continue;
       stats.windowsOK++;
       const badMixed=A.findIndex((Z,r)=>Z.bigCap<99&&has4(nb[r],W,Z.bigCap));
       if(badMixed>=0){if(A[badMixed].bigCap===4)stats.mixed44++;else stats.mixed45++;continue;}
       stats.bicliquesOK++;
       const key=JSON.stringify({E:E.slice().sort((a,b)=>a-b),t,n});profiles[key]=(profiles[key]||0)+1;
       if(examples.length<20)examples.push({R,S,T,V,W:W.slice(),E:E.slice(),A,t});
      }return;
     }
     const [x,y]=V[i];
     const L=Math.min(left-(n-i-1),cap+1-row[x],cap+1-col[y],iso[i]?left:1,i<s0?left:13-t-(n-i-1));
     const add=nb.map(N=>weighted(N[i],W));
     for(let w=1;w<=L;w++){
      if(w>1){W[i]++;row[x]++;col[y]++;for(let r=0;r<k;r++)E[r]+=add[r];}
      if(E.reduce((s,e)=>s+e,0)>114)break;
      const ok=opts.filter(A=>A.every((Z,r)=>{
       if(E[r]>Z.h)return false;
       if(Z.f+Z.d===1&&w>1&&(triMask[r]&bit(i)))return false;
       return comm[r].every(([z,m])=>(z>=0&&W[z]<2)||weighted(m,W)<=Z.pairCap);
      }));
      if(ok.length)walk(i+1,left-w,t+(i>=s0?w:0),ok);
     }
     const back=W[i]-1;W[i]=1;row[x]-=back;col[y]-=back;for(let r=0;r<k;r++)E[r]-=back*add[r];
    }
    walk(0,17,0,opts);
   }
   function rec(V,O,mask,outLen){
    if(outLen&&mask===(1<<k)-1){stats.supports++;profile(V);}
    if(outLen===13||V.length>=17)return;
    for(let i=0;i<O.length;i++){
     const P=O[i],m=V.reduce((z,Q)=>{let r=R.indexOf(prod(P,Q));return r<0?z:z|bit(r);},mask);
     rec([...V,P],O.slice(i+1).filter(Q=>!prod(P,Q)||R.includes(prod(P,Q))),m,outLen+1);
    }
   }
   rec(B,O,baseMask,0);
  }
 }
 return {stats,profiles,examples};
}


const results=[
 {mode:'isolated multis',stats:[3,4,5,6].map(k=>run(k,5,true).stats)},
 {mode:'all axes at most 3',stats:[3,4,5,6].map(k=>run(k,3,false).stats)}
];
const short=results.map(x=>x.stats.map(z=>[z.k,z.palettes,z.shoulders,z.supports,z.staticAlloc,z.weights,z.degreeOK,z.windowsOK]));
assert.deepEqual(short,[
 [[3,25,111,5191,5258,0,0,0],[4,94,856,694,1867,0,0,0],[5,257,5112,13784,5425,0,0,0],[6,508,21442,96635,4075,0,0,0]],
 [[3,25,111,5191,2198,0,0,0],[4,94,856,694,1867,0,0,0],[5,257,5112,13784,5313,0,0,0],[6,508,21442,96635,3909,0,0,0]]
]);
console.log(JSON.stringify(results));
