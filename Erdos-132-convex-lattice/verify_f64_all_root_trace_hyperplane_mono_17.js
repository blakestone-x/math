'use strict';
function assert(x,m='assertion failed'){if(!x)throw new Error(m);}
function fm(x,y){let r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&64)x^=67;}return r;}
function pow(x,n){let r=1;while(n){if(n&1)r=fm(r,x);n>>=1;x=fm(x,x);}return r;}
const F=Array.from({length:64},(_,i)=>i);
const m=F.map(x=>Uint8Array.from(F,y=>fm(x,y)));
const F4=F.filter(x=>pow(x,4)===x),F8=F.filter(x=>pow(x,8)===x);
const iv=F.map(x=>x?pow(x,62):0), transforms=F.map(r=>Array.from({length:6},(_,j)=>F.map(x=>pow(m[x][iv[r]],1<<j))));
assert(F4.length===4&&F8.length===8);
for(const x of F.slice(1))assert(m[x][iv[x]]===1);
function tr(x){let s=0;for(let i=0;i<6;i++){s^=x;x=m[x][x]}assert(s<2);return s;}

const expected={
  5:{eligible:868,H:{0:862,1:3,2:3}},
  6:{eligible:13888,H:{0:13692,1:189,7:7}},
};
const normGraphs=new Set();
for(const k of [5,6]){
 const xs=F.filter(x=>k===6||!tr(x)),basis=[];
 const v=[0];
 for(const x of xs)if(!v.includes(x)){
   basis.push(x);const n=v.length;
   for(let j=0;j<n;j++)v.push(v[j]^x);
 }
 assert(basis.length===k);
 const pair=F.map(y=>basis.reduce((v,x,i)=>v|(tr(m[x][y])<<i),0));
 const repr=Array(1<<k).fill(-1),numRep=new Uint8Array(1<<k);
 for(const y of F){if(repr[pair[y]]<0)repr[pair[y]]=y;numRep[pair[y]]++;}
 assert(numRep.every(z=>z===(1<<(6-k))));
 if(k===5)assert(pair[0]===0&&pair[1]===0);
 const ix=[];for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)ix.push([i,j]);
 assert(ix.length===(k===5?10:15));
 let eligible=0;
 const H={};
 for(let mask=0;mask<1<<ix.length;mask++){
   const cols=Array(k).fill(0);
   for(let t=0;t<ix.length;t++)if(mask>>t&1){const [i,j]=ix[t];cols[i]|=1<<j;cols[j]|=1<<i;}
   const ys=[0];
   for(const col of cols){
     const n=ys.length;for(let i=0;i<n;i++)ys.push(ys[i]^repr[col]);
   }
   const ysize=new Set(ys.flatMap(y=>k===5?[y,y^1]:[y])).size;
   if(ysize<32)continue;
   assert(ysize===(1<<k),'projection ranks');
   eligible++;
   const pairs=[],slope=new Uint8Array(64);
   for(let i=0;i<v.length;i++)for(let j=0;j<(1<<(6-k));j++){
      const x=v[i],y=ys[i]^j;
      assert(tr(m[x][y])===0);
      if(!x||!y)continue;
      const r=m[x][y],s=m[y][iv[x]];
      slope[s]++;pairs.push([s,r]);
   }
   const C=Array(64).fill(0);
   for(const [s,r] of pairs){
      assert(bitCount(slope[s]+1)===1);
      C[r]+=Math.min(8,(slope[s]+1)/2);
   }
   const strong=C.filter(n=>n>=18).length;
   H[strong]=(H[strong]||0)+1;
   if(strong<7)continue;
   const a=m[ys[1]][iv[pow(v[1],8)]];
   assert(k===6&&a!==0&&F8.includes(a));
   assert(ys.every((y,j)=>y===m[a][pow(v[j],8)]),'not a scalar norm graph');
   assert(C.flatMap((n,r)=>n?[r]:[]).join()===F8.slice(1).join());
   normGraphs.add(a);
 }
 assert(eligible===expected[k].eligible&&JSON.stringify(H)===JSON.stringify(expected[k].H));
 console.log(JSON.stringify({projectionRank:k,eligible,highCapacityHueHistogram:H}));
}
function bitCount(n){let k=0;while(n){n&=n-1;k++;}return k;}
assert(normGraphs.size===7);
console.log('No proper-binary-span all-mono configuration can have seven frequent hues plus an eighth active hue');
