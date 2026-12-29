// Exact arithmetic diagnostics for arbitrary Abelian k-power lift.
let seed=219381; function rand(m){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%m}
function prime(n){outer:for(let p=n+1;;p++){for(let a=2;a*a<=p;a++)if(p%a===0)continue outer;return p}}
function eq(a,b){return a.length===b.length&&a.every((x,i)=>x===b[i])}
const key=x=>x.join(",");
function mod(a,p){return ((a%p)+p)%p}
function dot(a,b,p){return mod(a.reduce((s,v,i)=>s+v*b[i],0),p)}
let families=0, hashes=0, progressions=0, spacing=0, tensor=0;
for(let k=2;k<=12;k++)for(let dim=1;dim<=4;dim++)for(let trial=0;trial<10;trial++){
 let L=k+1, G=[], seen=new Set();
 for(let z=0;z<32;z++){
  let d=Array.from({length:dim},()=>rand(13)-6),a=Array.from({length:dim},()=>rand(11)-5);
  if(d.every(v=>v===0)||seen.has(key(d)))continue;
  seen.add(key(d)); G.push({a,d,layers:Array.from({length:L},(_,j)=>a.map((v,i)=>v+j*d[i]))});
 }
 const N=Math.max(2,G.length,...G.flatMap(g=>[...g.d.map(Math.abs),...g.layers.flat().map(Math.abs)])); const p=prime(8*L*N);
 if(p>=16*L*N)throw Error("Bertrand");
 let retained=[],alpha,beta;
 while(retained.length<=G.length/2){
  hashes++; alpha=Array.from({length:dim},()=>rand(p));beta=Array.from({length:dim},()=>rand(p));
  let layers=Array.from({length:L},(_,j)=>{let m=new Map();for(let g of G){let v=g.layers[j],a=dot(alpha,v,p);if(!m.has(a))m.set(a,key(v));else if(m.get(a)!==key(v))m.set(a,null)}return m});
  let dirs=new Set();retained=[];
  for(let g of G){
   if(g.layers.some((v,j)=>layers[j].get(dot(alpha,v,p))!==key(v)))continue;
   let h=[dot(alpha,g.d,p),dot(beta,g.d,p)].join(",");
   if(dirs.has(h))continue;dirs.add(h);retained.push(g)
  }
 }
 let P=BigInt(p),R=BigInt(k+2)*P,H=BigInt(L*(k+4))*P*P,Q=BigInt(L*L*(k+4))*P, V=new Map(),E=[];
 for(let g of retained){
  let aa=BigInt(dot(alpha,g.a,p)),ad=BigInt(dot(alpha,g.d,p)),ba=BigInt(dot(beta,g.a,p)),bd=BigInt(dot(beta,g.d,p));
  let pts=Array.from({length:L},(_,j)=>{let J=BigInt(j),a=aa+J*ad,b=ba+J*bd;return[J*H+R*a+b,J*H+(R+1n)*a+b]});
  let e=pts[1].map((v,i)=>v-pts[0][i]);E.push(e);
  for(let j=0;j<L;j++){if(!eq(pts[j],pts[0].map((v,i)=>v+BigInt(j)*e[i])))throw Error("AP");if(pts[j].some(v=>v<0n||v>P*(Q-1n)))throw Error("bound");V.set(key(pts[j]),pts[j])}
  progressions++;
 }
 if(new Set(E.map(e=>key(e.map(x=>x%P)))).size!==E.length)throw Error("residue");
 let vs=[...V.values()].sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:0);
 for(let i=1;i<vs.length;i++){if(vs[i].some((x,j)=>x-vs[i-1][j]<P))throw Error("spacing");spacing++}
 let EE=new Set();for(let e of E)for(let f of E){let g=e.map((x,j)=>Q*x+f[j]);if(EE.has(key(g)))throw Error("tensor");EE.add(key(g));tensor++}
 families++;
}
console.log({families,hashes,progressions,spacing,tensor});
