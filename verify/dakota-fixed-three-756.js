"use strict";
const sub={1:"13",2:"23",3:"14",4:"24"},letter={1:[1,2],2:[2,0],3:[1,0],4:[2,1]};
function ck(ok,err){if(!ok)throw Error(err);}
function images(w){return [...w].map(c=>sub[c]).join("");}
const pairs=new Set(["13"]);
for(let fresh=true;fresh;){
 fresh=false;
 for(const p of [...pairs]){
  const w=images(p);
  for(let j=0;j<w.length-1;j++){
   const q=w.slice(j,j+2);
   if(!pairs.has(q)){pairs.add(q);fresh=true;}
  }
 }
}
ck([...pairs].sort().join(",")==="13,14,23,24,31,32,41,42","pair closure");
const R=8192;
let L=2,blocks={...letter};
while(L<2*R-1){
 const newBlocks={};
 for(let c=1;c<=4;c++)newBlocks[c]=[...sub[c]].flatMap(x=>blocks[x]);
 blocks=newBlocks;L*=2;
}
function prime(n){if(n%2===0)return false;for(let j=3;j*j<=n;j+=2)if(n%j===0)return false;return true;}
function invert(a,p){
 let [u,v,x,y]=[a,p,1,0];
 while(v){let q=Math.floor(u/v);[u,v]=[v,u-q*v];[x,y]=[y,x-q*y];}
 ck(u===1,"nonunit");return (x%p+p)%p;
}
function count(w,p) {
 let a=new Uint32Array(w.length+2).fill(1),b=Uint32Array.from(w);
 let total=b.length;
 ck(!b.includes(0),"first order");
 for(let n=2;n<=R;n++){
  const len=b.length-2;
  const c=new Uint32Array(len),prod=new Uint32Array(len+1);prod[0]=1;
  for(let s=0;s<len;s++)prod[s+1]=prod[s]*a[s+2]%p;
  let j=invert(prod[len],p);
  for(let s=len-1;s>=0;s--){
   const i=modinv(j,prod[s],p);
   const d=(b[s]*b[s+2]%p+p-b[s+1]*b[s+1]%p)%p;
   c[s]=d*i%p;j=j*a[s+2]%p;
   if(!c[s])return {failure:[n,s]};
  }
  total+=len;[a,b]=[b,c];
 }
 return {total};
}
function modinv(x,y,p){return x*y%p;}
let total=0;
for(const ab of [...pairs].sort()){
 const w=[...blocks[ab[0]],...blocks[ab[1]]].map(x=>x+1);
 let result,trial=0;
 for(const p of [ab==='31'||ab==='41'?94906219:94906171]){
  ck(prime(p)&&p*p<Number.MAX_SAFE_INTEGER,'exact modulus');
  trial++;result=count(w,p);
  if(result.total){
   console.log(JSON.stringify({ab,R,L,p,trial,matrices:result.total}));total+=result.total;break;
  }
 }
 ck(result.total,"no single certifying prime for "+ab+"; last failure "+JSON.stringify(result));
}
console.log(JSON.stringify({R,L,pairs:pairs.size,matrices:total}));
