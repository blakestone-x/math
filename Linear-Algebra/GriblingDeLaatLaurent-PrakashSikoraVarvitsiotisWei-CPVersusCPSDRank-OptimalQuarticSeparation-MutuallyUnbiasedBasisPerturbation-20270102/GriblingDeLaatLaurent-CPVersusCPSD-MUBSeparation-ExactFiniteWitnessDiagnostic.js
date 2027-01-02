'use strict';
// Exact integer checks of the order-six Pauli/Bloch witness and affine OA.
function assert(x,m){if(!x)throw new Error(m);}
const den=761n*381n, c12=39n*381n,c13=19n*761n,c23=760n*20n+39n*19n;
assert(760n**2n+39n**2n===761n**2n,"unit v");
assert(20n**2n+380n**2n+19n**2n===381n**2n,"unit w");
assert(c12===14859n&&c13===14459n&&c23===15941n&&den===289941n,"pair dots");
const signs=[-1n,1n],rows=signs.flatMap(x=>signs.flatMap(y=>signs.map(z=>[x,y,z])));
const h=([x,y,z])=>den+c12*x*y+c13*x*z+c23*y*z;
const vals=Array.from(new Set(rows.map(r=>h(r).toString()))).map(BigInt);
assert(vals.length===4&&vals.every(a=>a>0n),"distinct positive baseline");
const hmin=vals.reduce((a,b)=>a<b?a:b);
for(const tau of [-hmin,0n,hmin]){
 const p=rows.map(r=>h(r)+tau*r[0]*r[1]*r[2]);
 assert(p.every(a=>a>=0n),"positive law");
 assert(p.reduce((a,b)=>a+b,0n)===8n*den,"normalization");
 assert(p.filter(a=>a>0n).length===(tau===0n?8:7),"support");
 for(let i=0;i<3;i++)assert(p.reduce((z,a,j)=>z+a*rows[j][i],0n)===0n,"single");
 for(const [i,j,c] of [[0,1,c12],[0,2,c13],[1,2,c23]])assert(p.reduce((z,a,k)=>z+a*rows[k][i]*rows[k][j],0n)===8n*c,"pair");
}
let oaChecks=0;
for(const p of [2,3,5,7,11,13]){
 const forms=Array.from({length:p+1},(_,i)=>(x,y)=>i===p?y:(x+i*y)%p);
 for(let i=0;i<=p;i++)for(let j=i+1;j<=p;j++){
  const seen=new Set;
  for(let x=0;x<p;x++)for(let y=0;y<p;y++)seen.add(forms[i](x,y)*p+forms[j](x,y));
  assert(seen.size===p*p,"orthogonal array");oaChecks++;
 }
}
console.log(JSON.stringify({status:"PASS",den:String(den),baseline:vals.map(String),hmin:String(hmin),endpointSupport:7,oaChecks}));