'use strict';
console.log((() => {
let seed=117733; const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
const F=(t,j)=>2n*t+2n*BigInt(j)-1n;
const mod=(a,m)=>((a%m)+m)%m;
const gcd=(a,b)=>b?gcd(b,a%b):a;
const lcm=(a,b)=>a/gcd(a,b)*b;
const abs=x=>x<0n?-x:x;
const evalrow=(r, ys, q)=>{let v=r.p[0]+r.p[1]*q+r.p[2]*q*q;ys.forEach((y,i)=>v+=y*r.a[i]);return r.m?mod(v,r.m)==0n:v>=0n;};
const shift=(r,k)=>({...r,p:[r.p[0]+k,...r.p.slice(1)]});
const mul=(r,c)=>({a:r.a.map(z=>z*c),p:r.p.map(z=>z*c),m:r.m*c});
const sub=(r,b,s,i)=>({a:r.a.slice(1).map((z,j)=>z+s*b.a[j+1]),p:r.p.map((z,j)=>z+s*b.p[j]+(j==0?s*i:0n)),m:r.m});
function eliminate(rs){
  const d=rs[0].a.length; if(!d)return [rs];
  let A=1n;for(const r of rs)if(r.a[0]) A=lcm(A,abs(r.a[0]));
  const es=rs.map(r=>r.a[0]?mul(r,A/abs(r.a[0])):r).map(r=>({...r,a:[r.a[0]/A,...r.a.slice(1)]}));
  es.push({a:[1n,...Array(d-1).fill(0n)],p:[0n,0n,0n],m:A});
  let M=1n;for(const r of es)if(r.m&&r.a[0])M=lcm(M,r.m);
  const lows=es.filter(r=>!r.m&&r.a[0]==1n);
  let branches=[];
  if(lows.length){
    for(const b of lows)for(let j=0n;j<M;j++){
      branches.push(es.map(r=>sub(r,b,-r.a[0],-j)));
    }
  }else{
    for(let j=0n;j<M;j++)branches.push(es.filter(r=>r.m||!r.a[0]).map(r=>({a:r.a.slice(1),p:[r.p[0]+j*r.a[0],...r.p.slice(1)],m:r.m})));
  }
  return branches.flatMap(eliminate);
}
let tests=0,noLower=0,huge=0;
for(let trial=0;trial<70;trial++){
  const d=trial<36?1:2, zero=Array(d).fill(0n), lows=trial%5!==0||d===2;
  let rs=[];
  if(lows){for(let i=0;i<d;i++)for(const sg of [-1n,1n]){let a=zero.slice();a[i]=sg;rs.push({a,p:[3n,0n,0n],m:0n});}}
  else{noLower++;rs.push({a:[-1n],p:[2n,0n,0n],m:0n});}
  for(let k=0;k<(lows?3:1);k++){
    const a=zero.map(()=>BigInt((lows?rand(5)-2:-(1+rand(2)))));let p=Array.from({length:3},()=>BigInt(rand(13)-6));
    if(trial%6===1){p[1]*=10n**38n;huge++;}
    const m=trial%2?0n:2n;rs.push({a,p,m});
  }
  const proj=eliminate(rs);
  for(let q=0n;q<=11n;q++){
    let direct=false;
    for(let u=lows?-3n:-30n;u<=3n;u++) for(let v=d==1?0n:-3n;v<=(d==1?0n:3n);v++)if(rs.every(r=>evalrow(r,d==1?[u]:[u,v],q)))direct=true;
    const computed=proj.some(z=>z.every(r=>evalrow(r,[],q)));
    if(direct!==computed) throw Error('projection discrepancy '+[trial,q,direct,computed]);tests++;
  }
}
let boundaries=0,alloc=0,rank=0,central=0;
const spread=(n,hs,t)=>{
 const B=new Set(hs),a=Array.from({length:n},(_,i)=>i+1).filter(j=>!B.has(j)),m=a.length,T=a.reduce((s,j)=>s+F(t,j),0n);
 const S=new Set();const branch=new Set();const C=2048*Math.max(hs.length,2)**2;
 const Prefix=v=>{if(v===0)return 0;let seen=[];for(let j=0;j<=hs.length;j++)if((hs[j-1]??0)<v+j&&v+j<(hs[j]??n+1))seen.push(j);if(seen.length!==1||v+seen[0]!==a[v-1])throw Error('prefix');rank++;let u=v+seen[0];return u*(u+1)/2-hs.slice(0,seen[0]).reduce((x,y)=>x+y,0)};
 for(let mask=0;mask<2**m;mask++){
   let q=0,s=0;for(let j=0;j<m;j++)if(mask&(1<<j)){q++;s+=a[j];}
   S.add(q+':'+((2n*t-1n)*BigInt(q)+2n*BigInt(s)));
 }
 for(let q=0;q<=m;q++){
   if(q===0||q===m){branch.add(q+':'+(q?T:0n));continue;}
   if(q===1||q===m-1){for(let j=0;j<=hs.length;j++)for(let z=(hs[j-1]??0)+1;z<(hs[j]??n+1);z++)branch.add(q+':'+(q===1?F(t,z):T-F(t,z)));continue;}
   const L=Prefix(q);
   function go(i,prev,z,r){
     if(r>=C)return;
     if(i>q){
       const cap=(2n*t-1n)*BigInt(q)+2n*BigInt(L+z);
       if(z<C){branch.add(q+':'+cap);branch.add((m-q)+':'+(T-cap));boundaries++}return;
     }
     for(let e=prev;e<=m-q;e++){
       let ja=a[i+e-1]-(i+e),jb=a[i-1]-i;
       if(Prefix(i+e)-Prefix(i+e-1)!==i+e+ja)throw Error('index correction');
       go(i+1,e,z+e+ja-jb,r+e);
     }
   }go(1,0,0,0);
 }
 if(S.size!==branch.size||[...S].some(x=>!branch.has(x)))throw Error('allocation discrepancy');alloc+=S.size;
};
for(let i=0;i<120;i++){
 let n=rand(11);let h=n?rand(1+Math.min(n,4)):0, hs=new Set();while(hs.size<h)hs.add(1+rand(n));
 spread(n,[...hs].sort((x,y)=>x-y),i%2?BigInt(rand(30)):10n**72n+BigInt(i));
}
for(let i=0;i<15;i++){
 let n=256+rand(85),h=rand(5),hs=new Set();while(hs.size<h)hs.add(1+rand(n));
 let m=n-h,a=Array.from({length:n},(_,i)=>i+1).filter(j=>!hs.has(j)), q=2+rand(m-3);
 let R=[1n,...Array(q).fill(0n)]; for(const x of a)for(let k=q;k>=1;k--)R[k]|=R[k-1]<<BigInt(x);
 let H=Math.max(h,2), r=Math.ceil(Math.log2(H+1)), C=34*H*r, lo=a.slice(0,q).reduce((v,x)=>v+x,0),hi=a.slice(-q).reduce((v,x)=>v+x,0);
 if(n<64*(H+r))continue;
 let bits=R[q]>>BigInt(lo+C);for(let d=lo+C;d<=hi-C;d++,bits>>=1n){if((bits&1n)===0n)throw Error('central');central++;}
}
return {tests,noLower,huge,boundaries,alloc,rank,central};
})());
