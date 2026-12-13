function run(log){
 const K=v=>v.join(","), dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0), norm=a=>dot(a,a);
 const add=(a,b)=>a.map((x,i)=>x+b[i]), sub=(a,b)=>a.map((x,i)=>x-b[i]), scl=(a,s)=>a.map(x=>x*s||0);
 const mem=new Map();function shell(t){
   if(mem.has(t))return mem.get(t);const out=[];
   if(t>=0){const a=Math.floor(Math.sqrt(t));
     for(let z=-a;z<=a;z++)for(let y=-a;y<=a;y++){
       const b=t-y*y-z*z;if(b<0)continue;const x=Math.floor(Math.sqrt(b));
       if(x*x!==b)continue;out.push([x,y,z]);if(x>0)out.push([-x,y,z]);
     }
   }mem.set(t,out);return out;
 }
 const L=shell(33),B=shell(2467), Lset=new Set(L.map(K)), Bmap=new Map(B.map((b,i)=>[K(b),i]));
 function yes(c,s){if(!c)throw Error(s);}
 let min=Infinity;
 const sums=new Map(), ds=[...new Map(L.flatMap(d=>L.map(e=>sub(d,e))).map(x=>[K(x),x])).values()].filter(x=>norm(x)>0);
 for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++){const key=K(add(B[i],B[j]));sums.set(key,(sums.get(key)||0)+1);}
 const adj=B.map(b=>ds.map(d=>Bmap.get(K(add(b,d)))).filter(j=>j!==undefined));
 const seen=new Set(), cnt={}, edgeNorm={}, gap={}, proto=[[[ -9,19,45],[-1,21,45],[1,21,45],[9,19,45]],[[3,33,37],[3,37,33]],[[17,33,33]]];
 const ords=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]], model=new Set();
 for(const p of proto)for(const o of ords)for(let z=0;z<8;z++)model.add(p.map(x=>K(o.map((d,i)=>x[d]*(z>>i&1?-1:1)))).sort().join(";"));
 for(const start of B.keys())if(!seen.has(start)){
   const s=[start];seen.add(start);
   for(let i=0;i<s.length;i++)for(const j of adj[s[i]])if(!seen.has(j)){s.push(j);seen.add(j);}
   cnt[s.length]=(cnt[s.length]||0)+1;
   yes(model.has(s.map(j=>K(B[j])).sort().join(";")),"missing prototype");
   for(const i of s)yes(!s.includes(Bmap.get(K(scl(B[i],-1)))),"negative within coset");
   for(const d of L){
     const hits=[];
     for(const i of s)for(const j of adj[i])if(Lset.has(K(add(d,sub(B[j],B[i])))))hits.push([i,j]);
     yes(hits.length<=1,"multiple ordered partners");
   }
   for(const i of s)for(const j of s)if(i<j){
     const a=add(B[i],B[j]);yes(sums.get(K(a))===1 && norm(a)>8104,"nonunique or small high sum");min=Math.min(min,norm(a));
     if(!adj[i].includes(j))continue;
     const v=scl(sub(B[i],B[j]),.5),w=scl(a,.5), t=norm(v);
     yes(v.every(Number.isInteger)&&w.every(Number.isInteger)&&dot(v,w)===0&&[1,8,17].includes(t),"bad half-difference");
     const gcd=(x,y)=>y?gcd(y,x%y):Math.abs(x),g=v.reduce(gcd,0);
     yes(norm(scl(v,1/g))==={1:1,8:2,17:17}[t],"wrong primitive norm");
     const M=shell(33-t).filter(x=>dot(x,v)===0);
     for(const x of M)for(const y of M)if(K(x)!==K(y)){const d=norm(sub(x,y));yes(d>=64,"carrier spacing");gap[t]=Math.min(gap[t]??Infinity,d);}
     edgeNorm[t]=(edgeNorm[t]||0)+1;
   }
 }
 log("components "+JSON.stringify(cnt)+" exact model "+model.size+" min high squared sum "+min);
 log("half-differences "+JSON.stringify(edgeNorm)+" min center spacings squared "+JSON.stringify(gap));
 for(const t of [1,8,17])for(const h of [1,2026]){
   const f={1:1,8:2,17:17}[t],q=h*(2467-t-h);yes(q%f!==0||Math.floor(Math.sqrt(q/f))**2!==q/f,"h chord possible");log("norm gate "+[t,h,q,f].join(" "));
 }
 yes(shell(440).every(q=>q[0]!==0&&q[1]!==0&&q[2]!==0),"planar 440 mode");
 const cases=[[32,33,2467],[32,33,441],[32,33,2466],[441,2467,2466],[2466,2467,441]];
 for(const [s,t,m] of cases){let ctr=0,off=0;
   for(const p of shell(s))for(const v of shell(t-s).filter(v=>dot(p,v)===0)){
     if(t-s===1)yes(shell(1).filter(u=>dot(u,p)===0).length===2,"ambiguous unit shift");
     const bs=shell(s).filter(b=>dot(b,v)===0);for(const b of bs){
       ctr++;if(t-s!==1)yes(Math.abs(dot(p,b))===s,"wrong long carrier");
       const G=shell(m-s).filter(q=>dot(q,b)===0), gs=new Set(G.map(K));
       for(const q of G)yes(!gs.has(K(add(q,scl(v,2)))),"Gamma overlap");
       if(Math.abs(dot(p,b))!==s&&m>s){
         const hs=shell(m-s).filter(q=>dot(q,p)===0);for(const q of hs){
           off++;const k=dot(q,v),l=sub(q,scl(v,k));
           const Sq=[m-norm(add(l,b)),m-norm(sub(l,b))];
           const live=Sq.filter(x=>x>=0&&Math.floor(Math.sqrt(x))**2===x);
           yes(live.length<=1&&live.every(x=>x!==k*k),"off-axis collision");
         }
       }
     }
   }log("transfer "+[s,t,m,ctr,off].join(" "));
 }
}
run(console.log);
