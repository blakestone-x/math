'use strict';
// Pre-weight workload upper counts for five root colors with diameter.
const assert=require('node:assert/strict');

function mul(a,b){let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&16)a^=19;}return z;}
const M=Array.from({length:16},(_,a)=>Array.from({length:16},(_,b)=>mul(a,b)));
const prod=(a,b)=>M[a[0]^b[0]][a[1]^b[1]];
const subs=X=>Array.from({length:1<<X.length},(_,i)=>X.filter((_,j)=>i>>j&1));
function pals(k,low=2,L=[1]){if(k===1)return [L];return Array.from({length:16-low},(_,i)=>i+low).flatMap(x=>pals(k-1,x+1,[...L,x]));}
const F4s=[1,6,7];const C=(n,k)=>{let c=1;for(let i=1;i<=k;i++)c=c*(n-i+1)/i;return c;};
function run(k, options={}){
 const stats={k,rawPalettes:0,palettes:0,shoulders:0,rawSupports:0,supports:0,maxOutsideCandidates:0,maxSupport:0,unrestrictedWeightBound:0,supportSize:{}};
 for(const R of pals(k)){
  stats.rawPalettes++;let Q=R.slice(),ok=true;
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
   stats.maxOutsideCandidates=Math.max(stats.maxOutsideCandidates,O.length);
   let baseMask=0;for(let i=0;i<B.length;i++)for(let j=0;j<i;j++){let r=R.indexOf(prod(B[i],B[j]));if(r>=0)baseMask|=1<<r;}
   function rec(V,O,mask,outLen){
    if(outLen){
     stats.rawSupports++;
     if(mask===(1<<k)-1){stats.supports++;stats.maxSupport=Math.max(stats.maxSupport,V.length);stats.supportSize[V.length]=(stats.supportSize[V.length]||0)+1;stats.unrestrictedWeightBound+=C(16,V.length-1);}
    }
    if(outLen===9||V.length>=17)return;
    for(let i=0;i<O.length;i++){
     const P=O[i],m=V.reduce((z,Q)=>{let r=R.indexOf(prod(P,Q));return r<0?z:z|(1<<r);},mask);
     rec([...V,P],O.slice(i+1).filter(Q=>!prod(P,Q)||R.includes(prod(P,Q))),m,outLen+1);
    }
   }
   rec(B,O,baseMask,0);
  }
 }
 return stats;
}

const report=[3,4,5].map(k=>run(k));
assert.deepEqual(report.map(x=>[x.rawPalettes,x.palettes,x.shoulders,x.supports,x.maxOutsideCandidates,x.maxSupport,x.unrestrictedWeightBound]),[
 [91,25,111,5191,9,16,48081960],
 [364,94,856,694,11,8,3067908],
 [1001,257,5112,13406,17,12,106337998]
]);
console.log(JSON.stringify(report));
