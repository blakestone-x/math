
"use strict";
function pc(x){let s=0;for(;x;x&=x-1)s++;return s;}
function profiles(n,E){
  const d=Array(n).fill(0);
  for(const [u,v] of E){d[u]|=1<<v;d[v]|=1<<u;}
  const best=Array.from({length:8},()=>new Int8Array(64).fill(-100)),seen=new Uint8Array(1<<n);
  function visit(free,used){
    if(free){const a=free&-free,i=31-Math.clz32(a);free^=a;
       visit(free,used);for(let v=free&d[i];v;v&=v-1){const b=v&-v;visit(free^b,used|a|b);}return;}
    if(seen[used])return;seen[used]=1;
    for(let t=0;t<8;t++)if(!(used&t)){
      let s=used|t,p=Array.from({length:n},(_,i)=>i),rt=x=>x===p[x]?x:rt(p[x]),ok=true;
      for(const [u,v] of E)if(s>>u&1&&s>>v&1){let a=rt(u),b=rt(v);if(a===b){ok=false;break;}p[a]=b;}
      if(!ok)continue;
      let mask=0,k=0;for(let i=0;i<3;i++)for(let j=i+1;j<3;j++){if((s>>i&1)&&(s>>j&1)&&rt(i)===rt(j))mask|=1<<k;k++;}
      let idx=((used&7)<<3)|mask;best[t][idx]=Math.max(best[t][idx],pc(used)/2);
    }
  }
  visit((1<<n)-1,0);
  return best.map(row=>Array.from(row).flatMap((k,idx)=>k<0?[]:[[idx,k]]));
}
const cache={};
function star(q){
 let arr=[];
 for(let a=0;a<=q;a++)for(let b=0;b<=q-a;b++){
   let len=[a,b,q-a-b],n=4,E=[];
   for(let k=0;k<3;k++){
     let x=k;for(let i=0;i<len[k];i++){E.push([x,n]);x=n++;}
     E.push([x,3]);
   }
   arr.push([len,profiles(n,E)]);
 }
 return arr;
}
function delta(A,B){
 let ans=100;
 for(let i=0;i<8;i++)for(const [x,ax]of A[i]){
   let b=-100;
   for(const [y,by]of B[i])if((y&~x)===0)b=Math.max(b,by);
   ans=Math.min(ans,b-ax);
 }
 return ans;
}

const assert=require("node:assert/strict"), stats=[];
for(let inner=0;inner<8;inner++)for(let arm=0;arm<8;arm++){
 let n=6,E=[],B=[...[[3,4],[4,5],[3,5]],...[0,1,2].map(j=>[j,j+3])],bits=inner|(arm<<3);
 for(let i=0;i<B.length;i++){let [a,b]=B[i];if(bits>>i&1){E.push([a,n]);a=n++;}E.push([a,b]);}
 let q=pc(bits)-1,p=profiles(n,E),pass=0;
 for(let r=14;r<=15;r++){
  let t=q+r-14;if(t<0)continue;
  cache[t]??=star(t);
  if(cache[t].some(([,o])=>delta(o,p)>=1)){pass=r;break;}
 }
 assert.equal(pass,bits?14:0);
 stats.push({inner,arm,pass});
}
console.log({tested:stats.length,rank14:stats.filter(x=>x.pass===14).length,rank15:stats.filter(x=>x.pass===15).length,failed:stats.filter(x=>!x.pass)});
