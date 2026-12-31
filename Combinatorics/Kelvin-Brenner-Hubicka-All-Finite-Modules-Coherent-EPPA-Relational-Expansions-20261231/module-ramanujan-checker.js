// Exact integer checker, finite abelian groups and composite exponents.
const assert=(v,m)=>{if(!v)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a, lcm=(a,b)=>a*b/gcd(a,b);
const mob=n=>{let z=1;for(let p=2;p<=n;p++)if(n%p===0){n/=p;z=-z;if(n%p===0)return 0}return z};
const prod=ds=>ds.reduce((a,b)=>a*b,1);
const arr=ds=>Array.from({length:prod(ds)},(_,j)=>ds.map(d=>{let a=j%d;j=Math.floor(j/d);return a}));
const tot={cases:0,weights:0,tupleDecodings:0,marginalFibers:0,subgroups:0};
for(const [ds,k] of [[[2],1],[[3],2],[[4],1],[[4],2],[[2,2],2],[[2,4],1],[[6],1],[[6],2],[[2,3],2]]) {
 const m=ds.reduce(lcm,1),n=prod(ds),D=[...ds,m],A=arr(D),V=arr(ds);
 const ph=Array.from({length:m},(_,j)=>j).filter(u=>gcd(u,m)===1).length;
 const ram=t=>{let z=0;for(let h=1;h<=m;h++)if(m%h===0&&t%h===0)z+=h*mob(m/h);return z};
 const evalA=(alpha,x)=>alpha.reduce((s,b,i)=>s+b*x[i]*(m/D[i]),0)%m;
 const tuples=arr(Array(k).fill(n)),c=tuples.map((T,i)=>(i*i+5*i+3)%5);
 const C=1+ph*c.reduce((a,b)=>a+b,0);
 const H=arr(Array(k+1).fill(A.length));
 const psi=(h,T)=>{let x=A[h[0]][D.length-1];for(let j=0;j<k;j++)x+=evalA(A[h[j+1]],[...V[T[j]],0]);return ram(x%m)};
 const w=H.map(h=>C+tuples.reduce((s,T,i)=>s+c[i]*psi(h,T),0));
 assert(w.every(x=>x>=1),"positive");assert(w.reduce((a,b)=>a+b,0)===H.length*C,"total");tot.weights+=w.length;
 tuples.forEach((T,i)=>{let s=0;H.forEach((h,j)=>s+=w[j]*psi(h,T));assert(s===H.length*ph*c[i],"decode");tot.tupleDecodings++});
 const key=v=>v.reduceRight((a,b,i)=>a*ds[i]+b,0);
 for(let mask=1;mask<1<<n;mask+=2){let U=V.map((_,i)=>i).filter(i=>mask>>i&1);
 if(!U.every(i=>U.every(j=>mask>>key(V[i].map((a,t)=>(a+V[j][t])%ds[t]))&1)))continue;
 tot.subgroups++;
 const contained=tuples.map((T,i)=>[T,i]).filter(([T])=>T.every(x=>mask>>x&1));
 const restriction=alpha=>[...U.map(i=>evalA(alpha,[...V[i],0])),alpha[D.length-1]].join(",");
 const restrictionKeys=A.map(restriction), F=new Map;
 H.forEach((h,j)=>{const s=h.map(a=>restrictionKeys[a]).join(";");if(!F.has(s))F.set(s,[0,0,h]);let p=F.get(s);p[0]+=w[j];p[1]++});
 for(const [s,[sum,count,h]] of F){let expected=count*(C+contained.reduce((a,[T,i])=>a+c[i]*psi(h,T),0));assert(count===(n/U.length)**(k+1),"fiber size");assert(sum===expected,"marginal");tot.marginalFibers++}
 }
 tot.cases++;
}
console.log(JSON.stringify(tot));
