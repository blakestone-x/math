"use strict";
const bin=(n,k)=>{let a=1;for(let i=1;i<=k;i++)a=a*(n-k+i)/i;return a;};
const gcd=(a,b)=>b?gcd(b,a%b):a;
const dist=(x,y,m)=>Math.min(Math.abs(x-y),m-Math.abs(x-y));
function check(P,k,literal){
 const m=P.length,N=m+1,pos=[]; P.forEach((v,i)=>pos[v]=i);
 for(let i=1;i<=m;i++)for(let j=i+1;j<=m;j++)if(dist(pos[i],pos[j],m)+j-i<k+2)throw Error("bad breadth");
 const w=t=>bin(m-t,k-t), inc=t=>t*(2*N-t-1);
 let second=0n;for(let t=1;t<=k;t++)second+=BigInt(inc(t))*BigInt(w(t))**2n;
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){
   if(2*i>k-3)continue;
   const d=dist(pos[m-i],pos[m-j],m);
   for(const D of [d,d-m])for(let x=.5-k+i;x<=k-i-.5;x++){
    const h=Math.abs(x)+.5, l=Math.abs(x-D)+.5;
    if(l>k-j)continue;
    const z=(x>Math.min(0,D) && x<Math.max(0,D))?h+l:Math.max(h,l);
    second+=2n*BigInt(w(i+h))*BigInt(w(j+l))*BigInt(N-z);
   }
 }
 const histogram=new Map(),add=(mp,x,n)=>mp.set(x,(mp.get(x)||0)+n);
 let actual=0n,clean=0;
 for(let g=0;g<m;g++){
  const C=[...P.slice(0,g),N,...P.slice(g)];
  let zero=0;
  for(let cut=0;cut<N;cut++){
   const Q=[...C.slice(cut),...C.slice(0,cut)];
   let L=0;
   if(literal){
    const ranks=new Int16Array(N+1); for(let i=1;i<=N;i++)ranks[i]=i;
    const S=new Set(),K=[];
    function gen(i,t){
      if(t===0){K.length=0;for(const x of Q)if(ranks[x]>0)K.push(ranks[x]);S.add(String.fromCharCode(...K));return;}
      for(let a=i;a<=N-t+1;a++){
       const z=ranks[a];ranks[a]=0;
       for(let b=a+1;b<=N;b++)ranks[b]--;
       gen(a+1,t-1);
       for(let b=a+1;b<=N;b++)ranks[b]++;
       ranks[a]=z;
      }
    }
    gen(1,k); L=bin(N,k)-S.size;
   }else{
    const at=Q.indexOf(N);
    for(let i=0;i<k;i++){const t=i+Math.abs(at-Q.indexOf(m-i));if(t<=k)L+=w(t);}
   }
   add(histogram,L,1);actual+=BigInt(L)**2n;if(L===0)zero++;
  }
  if(zero===N)clean++;
 }
 if(actual!==second)throw Error("second "+actual+" != "+second);
 const {H:full,example,mx}=sparsePGF(P,k);
 for(const t of new Set([...histogram.keys(),...full.keys()]))if((histogram.get(t)||0)!==(full.get(t)||0))throw Error("PGF");
 if(k===4){
  let Pairs=0,U=0,zc=m-20;
  for(let j=1;j<=3;j++){
   const d=dist(pos[m],pos[m-j],m);
   for(const s of [d,m-d]){
    if(s===6-j){zc+=2;Pairs+=(j===3?1:2)*(N-7+j);if(j===3)U+=N-4;}
    if(s===7-j){zc++;U+=N-8+j;}
   }
  }
  const H=new Map();[1,2,3,4].forEach(t=>add(H,w(t),inc(t)));
  add(H,w(3)+1,Pairs);add(H,w(3),-Pairs);add(H,1,-Pairs-2*U);add(H,2,U);
  add(H,0,m*N-[1,2,3,4].reduce((a,t)=>a+inc(t),0)+Pairs+U);
  for(const t of new Set([...histogram.keys(),...H.keys()]))if((histogram.get(t)||0)!==(H.get(t)||0))throw Error("hist "+t);
  if(clean!==zc)throw Error("clean");
 }
 return [m,k,literal,m*N,String(actual),clean,mx,example];
}
function sparsePGF(P,k){
 const m=P.length,N=m+1, gaps=new Map(), H=new Map([[0,m*N]]);
 const pos=[];P.forEach((x,i)=>pos[x]=i);
 for(let i=0;i<k;i++)for(let h=1;h<=k-i;h++)for(const sign of [-1,1]){
   const g=(pos[m-i]+(sign===1?1-h:h)+m)%m; // gap just before old index g
   const a=gaps.get(g)||[];a.push([sign*h,bin(m-i-h,k-i-h),i]);gaps.set(g,a);
 }
 let mx=0,example=null;
 for(const [g,a] of gaps){
  mx=Math.max(mx,a.length);if(a.length===3)example=[g,a];
  if(a.length>3)throw Error("packing");
  for(let mask=1;mask<1<<a.length;mask++){
   let l=0,r=0;
   for(let j=0;j<a.length;j++)if((mask>>j)&1){l=Math.max(l,-a[j][0]);r=Math.max(r,a[j][0]);}
   const n=N-l-r;
   for(let b=mask;;b=(b-1)&mask){
    let w=0,s=1;
    for(let j=0;j<a.length;j++)if((mask>>j)&1){if((b>>j)&1)w+=a[j][1];else s=-s;}
    H.set(w,(H.get(w)||0)+s*n);
    if(b===0)break;
   }
  }
 }
 return {H,example,mx};
}
for(const [m,s] of [[18,5],[18,7],[21,8]]){const p=Array.from({length:m},(_,i)=>1+i*s%m);console.log(JSON.stringify(check(p,4,true)));}
let triple=null;let H=0,children=0,dat={},span=[];for(let k=1;k<=8;k++){let ct=0;for(let m=2*k+1;m<=60;m++)for(let s=1;s<m/2;s++){if(gcd(m,s)>1)continue;let p=Array.from({length:m},(_,i)=>1+i*s%m),pos=[];p.forEach((x,i)=>pos[x]=i);let good=true;for(let i=1;i<=m;i++)for(let j=i+1;j<=m && j-i<=k;j++)if(dist(pos[i],pos[j],m)+j-i<k+2)good=false;if(!good)continue;let r=check(p,k,false);if(!triple&&r[6]===3)triple=[m,s,k,r[7]];H++;children+=r[3];ct++; if(k===4){const ds=[1,2,3].map(j=>dist(pos[m],pos[m-j],m));dat[ds.map((d,i)=>d===5-i?"A":d===6-i?"B":"-").join("")]=1;}}span.push(ct);}
console.log(JSON.stringify({parents:H,children,parentsByK:span,K4classes:Object.keys(dat),triple}));
