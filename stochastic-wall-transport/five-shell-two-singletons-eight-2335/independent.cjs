function run(log) {
 const T=[32,33,441,2466,2467], norm=v=>v.reduce((a,c)=>a+c*c,0), dot=(a,b)=>a.reduce((s,c,i)=>s+c*b[i],0);
 const sub=(a,b)=>a.map((c,i)=>c-b[i]); const key=a=>a.join(",");
 const ps=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]], mem=new Map();
 function shell(s) {
   if(mem.has(s))return mem.get(s);
   const a=new Map();
   for(let i=0;3*i*i<=s;i++)for(let j=i;i*i+2*j*j<=s;j++){
     const k2=s-i*i-j*j,k=Math.floor(Math.sqrt(k2)); if(k<j||k*k!==k2)continue;
     const seed=[i,j,k];
     for(const p of ps)for(let m=0;m<8;m++){const v=p.map((r,z)=>(m>>z&1?-1:1)*seed[r]).map(x=>x||0);a.set(key(v),v);}
   }
   const ans=[...a.values()];mem.set(s,ans);return ans;
 }
 function ok(q,m){if(!q)throw Error(m);}
 const c=(s,t)=>shell(s).reduce((n,p)=>n+shell(t-s).filter(v=>dot(p,v)===0).length,0);
 log("shell sizes "+T.map(s=>shell(s).length).join(" "));
 for(const s of T)for(const t of T)if(t>s)log("coupling "+s+" "+t+" "+c(s,t));
 const rows=[[441,2467,2466,33],[2466,2467,441,33],[32,441,2466,33],[32,33,2467,441],[32,33,2466,441],[32,33,441,2466]];
 for(const [s,t,m,extra] of rows){
   const extraAll=[32,...(s!==32?[s,extra]:[extra,T.find(k=>k!==s&&k!==t&&k!==m&&k!==extra)])].filter(k=>k!==s);
   ok(extraAll.length===2&&extraAll.every(k=>k>t||c(k,t)===0),"row exclusion "+s+","+t+","+m);
   let couples=0,carriers=0,off=0,gamma=0,potential=0;
   for(const p of shell(s)){
     const vs=shell(t-s).filter(v=>dot(p,v)===0);
     if(t-s===1&&vs.length)ok(vs.length===2&&key(vs[0])===key(vs[1].map(z=>-z||0)),"unit uniqueness");
     for(const v of vs){
       couples++;
       const bs=shell(s).filter(b=>dot(b,v)===0);
       if(t-s!==1)ok(bs.length===2&&bs.every(b=>Math.abs(dot(p,b))===s),"nonunit carrier");
       for(const b of bs){
         carriers++;
         const h=shell(m-s).filter(q=>dot(q,p)===0);
         const fiber=shell(m-s).filter(q=>dot(q,b)===0);
         const ks=new Set(fiber.map(key));
         for(const q of fiber)ok(!ks.has(key(sub(q,v.map(x=>2*x)))),"separation collision");
         gamma+=fiber.length;
         if(Math.abs(dot(p,b))!==s&&m>s){
           off++;
           for(const q of h){
             const ell=sub(q,v.map(x=>x*dot(v,q))),j=Math.abs(dot(v,q));
             const squares=[m-norm(ell.map((x,i)=>x+b[i])),m-norm(sub(ell,b))];
             const allowable=squares.filter(x=>x>=0&&Math.floor(Math.sqrt(x))**2===x).map(x=>Math.floor(Math.sqrt(x)));
             ok(allowable.length<=1&&allowable.every(x=>x!==j),"off-axis fiber cancellation");
             potential+=allowable.length;
           }
         }
       }
     }
   }
   log([s,t,m,couples,carriers,off,gamma,potential].join(" "));
 }
}
run(console.log);
