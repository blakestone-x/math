function exactFibers(p,q,b){
 const w=[0,p,q,b], out=[];
 let before2=new Uint8Array(1), before1=new Uint8Array([1]);
 for(let h=1;h<=2*b;h++){
  const cur=new Uint8Array(h*b+1);
  for(let t=0;t<cur.length;t++){
   let adj=w.map((a,i)=>before1[t-a]?1<<i:0), mask=adj.reduce((a,y)=>a|y,0);
   if(!mask)continue;
   cur[t]=1;
   for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(before2[t-w[i]-w[j]]){adj[i]|=1<<j;adj[j]|=1<<i;}
   let c=0;
   while(mask){c++;let z=mask&-mask,r=0;while(z!==r){r=z;for(let i=0;i<4;i++)if((r>>i)&1)z|=adj[i];}mask&=~r;}
   if(c>1)out.push([h,t,c-1]);
  }
  before2=before1;before1=cur;
 }
 return out;
}
const gcd=(a,b)=>b?gcd(b,a%b):a;
const b=42,T=[0,1,11],S=new Set();
for(let u=1;u<b;u++) if(gcd(u,b)===1) for(let base of T){
 const [p,q]=T.filter(x=>x!==base).map(x=>((x-base)*u%b+b)%b).sort((a,b)=>a-b);
 S.add(b*p+q);
}
let good=0;
for (const k of S) good+=exactFibers(Math.floor(k/b),k%b,b).reduce((s,x)=>s+x[2],0)<=5;
if(S.size!==36 || good!==16) throw Error(JSON.stringify([S.size,good]));
console.log({total:S.size,good,bad:S.size-good});

{
let total=0, mid=0;for (let b=8;b<=40;b+=4) {const r=b/2-1,A=new Set(), B=new Set(), M=[]; let f=0;for(let u=1;u<b;u++)if(gcd(u,b)===1){f++;const v=(r*u)%b, key=(a,z)=>Math.min(a,z)*b+Math.max(a,z);A.add(key(u,v));let e=(b/2-2*u+b*2)%b;let k=key(b-u,e);B.add(k);if(b/4<u&&u<3*b/4)M.push(k);} if(A.size!==f/2||B.size!==f||M.length!==f/2||[...A].some(k=>B.has(k)))throw Error("partition "+b); for (const k of M){const p=Math.floor(k/b),q=k%b;const G=exactFibers(p,q,b).reduce((a,x)=>a+x[2],0);if(G>3)throw Error("middle "+[b,p,q,G]);mid++;} total+=A.size+B.size;}console.log({total,mid});
}
