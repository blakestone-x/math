'use strict';
// Root three frequent colors, three active residues except F4^×.
// The special F4^× support is excluded analytically in the proof.
const assert=require('node:assert/strict');

function mul(a,b){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const delta=(a,b)=>M[a[0]^b[0]][a[1]^b[1]];
let supports=0,weights=0,counts=0,nomono=0,found=0, maxsupport=0;
const ex=[];
function subsets(xs){return Array.from({length:1<<xs.length},(_,m)=>xs.filter((_,i)=>m>>i&1));}
for(let a=2;a<16;a++)for(let b=a+1;b<16;b++){
if(a===6&&b===7)continue;
const R=[1,a,b];
const small=subsets([a,b]).map(X=>[1,...X]);
for(const S of small)for(const T of small){
 if(S.some(s=>T.some(t=>!R.includes(M[s][t]))))continue;
 const base=[[0,0],...S.map(s=>[0,s]),...T.map(t=>[t,0])];
 let O=[];
 for(let x=1;x<16;x++)for(let y=1;y<16;y++)
   if(base.every(z=>{let r=delta(z,[x,y]);return !r||R.includes(r);}))O.push([x,y]);
 for(const out of subsets(O)){
  if(!out.length||out.length>7||out.some((x,i)=>out.slice(i+1).some(y=>{let r=delta(x,y);return r&&!R.includes(r);})))continue;
  const V=[...base,...out],n=V.length,num=base.length,edge=V.map(x=>V.map(y=>R.indexOf(delta(x,y))));
  if(R.some((_,i)=>!edge.some(x=>x.includes(i))))continue;
  supports++;maxsupport=Math.max(maxsupport,n);
  const nb=Array.from({length:3},(_,r)=>edge.map(l=>l.map((x,i)=>x===r?i:-1).filter(x=>x>=0)));
  const comm=nb.map(u=>u.map(A=>u.map(B=>A.filter(x=>B.includes(x)))));
  const row=Array(16).fill(0),col=Array(16).fill(0),W=Array(n).fill(0),E=[0,0,0];
  function weight(i,left,t){
   if(i===n){
    if(left)return;weights++;if(E.some(x=>x<18))return;
    const d=-1;
    if(W.some((_,k)=>edge[k].reduce((s,r,l)=>r<0?s:s+W[l],0)<t))return;
    counts++;
    for(let r=0;r<3;r++)for(let j=0;j<n;j++)for(let k=j;k<n;k++){
     if(j===k&&W[j]<2)continue;
     if(comm[r][j][k].reduce((s,z)=>s+W[z],0)>(r===d?1:2)){nomono++;return;}
    }
    found++;if(ex.length<30)ex.push({R,S,T,out,W:W.slice(),E:E.slice(),d,t});return;
   }
   const [x,y]=V[i],L=Math.min(left-(n-i-1),11-row[x],11-col[y],i<num?left:7-t);
   const prev=[0,0,0];for(let j=0;j<i;j++)if(edge[i][j]>=0)prev[edge[i][j]]+=W[j];
   for(let w=1;w<=L;w++){const tt=t+(i>=num?w:0);if(E.reduce((s,e,j)=>s+e+w*prev[j],0)>60)break;
    W[i]=w;row[x]+=w;col[y]+=w;prev.forEach((z,j)=>E[j]+=w*z);
    weight(i+1,left-w,tt);
    prev.forEach((z,j)=>E[j]-=w*z);row[x]-=w;col[y]-=w;W[i]=0;
   }
  }
  weight(0,17,0);
 }
}
}
assert.deepEqual([supports,weights,counts,nomono,found,maxsupport],[392,649120,4836,4836,0,8]);
const rectangles=[];
for(let t=1;t<=4;t++)for(let A=t;A<=11;A++)for(let B=A;B<=11;B++){
 const C=17-t-A-B;if(C<t||Math.max(A+C,B+C,A+t,B+t)>11)continue;
 const R=A*B+t*C;if(R>=54&&R<=60)rectangles.push([A,B,C,t,R]);
}
assert.deepEqual(rectangles,[[6,9,1,1,55],[7,8,1,1,57]]);
console.log(JSON.stringify({supports,weights,counts,nomono,found,maxsupport,rectangles}));
