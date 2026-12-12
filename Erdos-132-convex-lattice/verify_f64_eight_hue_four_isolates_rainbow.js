"use strict";
const assert=require("node:assert/strict");
const f=0x43, start=Date.now();
function mul(x,y){let r=0;for(;y;y>>=1){if(y&1)r^=x;x<<=1;if(x&64)x^=f;}return r;}
function pow(x,n){let r=1;for(;n;n>>=1){if(n&1)r=mul(r,x);x=mul(x,x);}return r;}
function deg(x){return x?31-Math.clz32(x):-1;}
function rem(x,y){while(deg(x)>=deg(y))x^=y<<(deg(x)-deg(y));return x;}
function gcd(x,y){return y?gcd(y,rem(x,y)):x;}
assert.equal(pow(2,64),2);
assert.equal(gcd(pow(2,8)^2,f),1);
assert.equal(gcd(pow(2,4)^2,f),1);
const F=Array.from({length:64},(_,x)=>x), M=F.map(x=>F.map(y=>mul(x,y)));
const cache=Array.from({length:64},()=>Array.from({length:64},()=>[]));
for(let x=2;x<64;x++)for(let y=2;y<64;y++)cache[M[x][y]][M[x^1][y^1]].push(x*64+y);
function canon(x,y){
 const code=x*64+y;
 for(let i=0;i<6;i++){
   if(x*64+y<code||y*64+x<code)return false;
   x=M[x][x];y=M[y][y];
 }
 return true;
}
function rank(H,affine){
 const row=Array(6).fill(0);let r=0;
 for(let i=affine?1:0;i<H.length;i++){
   let x=H[i]^(affine?H[0]:0);
   for(let j=5;j>=0;j--)if(x>>j&1){
    if(row[j])x^=row[j];else{row[j]=x;r++;break;}
   }
 }
 return r;
}
const stamp=new Uint32Array(64),hist={};
let canonicalThirds=0,quartets=0,rainbow=0,rankEligible=0,max=0,record=null;
function budget(){
 assert(Date.now()-start<120000,"120 s wall-clock cap");
 if(typeof process!=="undefined"&&process.memoryUsage)assert(process.memoryUsage().rss<300*1024*1024,"300 MiB RSS cap");
}
for(let a=2;a<64;a++)for(let b=2;b<64;b++){
 if(!canon(a,b))continue;
 canonicalThirds++;budget();
 const ab=M[a][b],a1b1=M[a^1][b^1];
 for(let c=2;c<64;c++)if(c!==a)for(let d=2;d<64;d++)if(d!==b){
   if((a^c)===1&&(b^d)===1)continue; // forbidden binary parallelogram among the four anchors
   assert(++quartets<=1500000,"canonical anchor cap");
   const H=[1,ab,a1b1,M[c][d],M[c^1][d^1],M[a^c][b^d]];
   let good=true,tag=quartets;
   for(const h of H){if(stamp[h]===tag){good=false;break;}stamp[h]=tag;}
   if(!good)continue;
   rainbow++;
   if(rank(H,false)!==5||rank(H,true)!==5)continue;
   rankEligible++;
   let count=0;
   for(const r of H)for(const s of H)for(const p of cache[r][s]){
     const x=p>>6,y=p&63;
     if(x===a||x===c||y===b||y===d)continue;
     if(stamp[M[x^a][y^b]]===tag&&stamp[M[x^c][y^d]]===tag)count++;
   }
   hist[count]=(hist[count]??0)+1;
   if(count>max){max=count;record={a,b,c,d,H};}
 }
}
budget();
assert.equal(canonicalThirds,335);
assert.equal(quartets,1246200);
assert.equal(rainbow,965516);
assert.equal(rankEligible,329356);
assert.deepEqual(hist,{0:193512,1:50445,2:10425,3:2512,4:54870,5:8994,6:6996,7:894,8:612,9:96});
assert.equal(max,9);
assert(max<13,"rainbow isolate quartet survives the pool bound");
console.log(JSON.stringify({canonicalThirds,quartets,rainbow,rankEligible,hist,max,record}));
