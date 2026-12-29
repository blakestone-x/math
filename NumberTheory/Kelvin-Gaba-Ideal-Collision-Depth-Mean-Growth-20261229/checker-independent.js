// Independent collision enumeration by generators, not reduced forms.
const mod=(a,m)=>((a%m)+m)%m;
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const primes=n=>{let P=[];for(let p=2;p*p<=n;p++)if(n%p===0){P.push(p);while(n%p===0)n/=p}if(n>1)P.push(n);return P};
function conductor(D){let b=D;for(let p=2;p*p<=-b;p++)while(b%(p*p)===0)b/=p*p;let DK=mod(b,4)===1?b:4*b;let f=Math.sqrt(D/DK);if(!Number.isInteger(f))throw Error("conductor");return f}
function rootLists(D,m){let ep=mod(D,4),q=(ep-D)/4;return primes(m).map(p=>[p,...Array.from({length:p},(_,x)=>x).filter(x=>mod(x*x-ep*x+q,p)===0)])}
let models=0,triples=0,generatedEdges=0,distinctEdges=0,components=0,high=0,meanChecks=0;
const sums={};
for(let m=2;m<=60;m++){
 const P=primes(m);if(P.reduce((x,y)=>x*y,1)!==m)continue;models++;
 const byD=new Map();
 for(let d=2;d<=m;d++)if(m%d===0)for(let t=1;t<2*d;t++){
  if(gcd(t,d)>1)continue;
  const n=4*d*d-t*t;
  for(let u=1;3*u*u<=n;u++){
   if(n%(u*u)!==0)continue;
   let D=-n/(u*u);if(![0,1].includes(mod(D,4)))continue;
   let f=conductor(D);if(gcd(m,f)>1)continue;
   const R=rootLists(D,m);if(R.some(a=>a.length===1))continue;
   let x=(t-u*mod(D,4))/2;if(!Number.isInteger(x))continue;
   let pairs=[["",""]],ok=true;
   for(let [p,...r] of R){
    let choices;
    if(d%p===0){if(r.length!==2){ok=false;break}const z=r.filter(v=>mod(x+u*v,p)===0);if(z.length!==1){ok=false;break}choices=[[z[0],r.find(v=>v!==z[0])]]}
    else choices=r.map(z=>[z,z]);
    pairs=pairs.flatMap(([a,b])=>choices.map(([z,v])=>[a+"/"+z,b+"/"+v]));
   }
   if(!ok)continue;triples++;
   if(!byD.has(D))byD.set(D,new Set());let E=byD.get(D);
   for(let [a,b] of pairs){E.add([a,b].sort().join("|"));generatedEdges++}
  }
 }
 let s=0;
 for(let [D,E] of byD){
  distinctEdges+=E.size;const adj=new Map();
  for(let e of E){let[a,b]=e.split("|");if(!adj.has(a))adj.set(a,new Set());if(!adj.has(b))adj.set(b,new Set());adj.get(a).add(b);adj.get(b).add(a)}
  let left=new Set(adj.keys()),cnt=0;
  while(left.size){let a=left.values().next().value,Q=[a],V=new Set([a]);left.delete(a);for(let x of Q)for(let y of adj.get(x))if(!V.has(y)){V.add(y);Q.push(y);left.delete(y)}for(let v of V)if(adj.get(v).size!==V.size-1)throw Error("collision not clique");cnt++;components++;s+=V.size-1;
    if(-D>=m*m&&(V.size!==2||cnt!==1))throw Error("high multiplicity");
  }
  if(-D>=m*m){let t=Math.sqrt(4*m*m+D);if(!Number.isInteger(t)||gcd(t,m)!==1||t<1)throw Error("high trace");high++}
 }
 for(let t=1;t*t<=3*m*m;t++)if(gcd(t,m)===1&&!byD.has(t*t-4*m*m))throw Error("high missing");
 if([2,3,6,10,30].includes(m)){sums[m]=s/2;meanChecks++}
}
console.log({models,triples,generatedEdges,distinctEdges,components,high,meanChecks,sums});
