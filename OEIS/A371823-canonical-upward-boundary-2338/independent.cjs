function independent(log){
 function ord(p,m){const s=[];for(let i=0;i<p.length;i++)if((m>>i)&1)s.push(p[i]);return s.map(x=>s.reduce((k,y)=>k+(y<x),1)).join(",");}
 function* perms(p){if(p.length===0){yield [];return;}for(const i of p.keys())for(const q of perms(p.filter((_,j)=>j!==i)))yield [p[i],...q];}
 function order(m,n){const a=[];for(let i=0;i<n;i++)if((m>>i)&1)a.push(i);return a;}
 function before(a,b,n){const x=order(a,n),y=order(b,n);for(let i=0;i<x.length;i++){if(x[i]!==y[i])return x[i]<y[i];}return false;}
 const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n;};
 for(let n=1;n<=6;n++){
   let races=0,totalGood=0,totalBoundary=0,rev=0;
   for(const p of perms(Array.from({length:n},(_,i)=>i+1))){
     const typ=Array.from({length:1<<n},(_,m)=>ord(p,m)), groups=new Map(), r=new Map();
     for(const m of typ.keys()){const a=typ[m];if(!groups.has(a))groups.set(a,[]);groups.get(a).push(m);if(!r.has(a)||before(m,r.get(a),n))r.set(a,m);}
     const family=new Set(r.values());let U=0,D=0,A=0;
     for(let i=0;i<n;i++){
       const z=1<<i; const ambiguous=new Set([...groups].filter(([a,ms])=>new Set(ms.map(m=>pop(m&(z-1)))).size>1).map(([a])=>a));
       const charged=new Set();A+=ambiguous.size;
       for(const m of family){
         const k=m^z;if(family.has(k))continue;
         if(m&z)D++;
         else {U++;if(!ambiguous.has(typ[k])||charged.has(typ[k]))throw Error("upward injection failed");charged.add(typ[k]);}
       }
     }
     if(U-D!==[...family].reduce((v,m)=>v+n-2*pop(m),0))throw Error("orientation identity failed");
     if(U>A)throw Error("sum bound failed");
     races++; totalGood+=r.size; totalBoundary+=U; rev+=D;
     if(p.join("")==="312"&&(A!==3||U!==3||D!==4))throw Error("counterexample mismatch");
   }
   log([n,races,totalGood,totalBoundary,rev].join(" "));
 }
}
independent(console.log);
