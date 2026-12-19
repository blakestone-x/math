'use strict';
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(a,m)=>((a%m)+m)%m;
const ok=(a,m)=>a.reduce((g,x)=>gcd(g,x),m)===1;
const cnt={residueLifts:0,uniformDivisorFibres:0,positiveHyperplaneLifts:0,orderMultipliers:0};
for(let t=1;t<=24;t++){
 const all=[];
 for(let a=0;a<t;a++)for(let b=0;b<t;b++)for(let c=0;c<t;c++)if(ok([a,b,c],t))all.push([a,b,c]);
 for(const r of all){
  // Columns of an index-t congruence lattice need not each use a unit pivot.
  // Directly count the residue kernel using only two looping coordinates.
  let tot=0;const u=gcd(r[2],t);
  for(let x=0;x<t;x++)for(let y=0;y<t;y++)if(mod(r[0]*x+r[1]*y,u)===0)tot+=u;
  if(tot!==t*t)throw Error('index');cnt.residueLifts+=tot;
 }
 for(let e=1;e<=t;e++)if(t%e===0){
  const map=new Map;
  for(const r of all){const key=r.map(x=>x%e).join();map.set(key,1+(map.get(key)??0));}
  for(const [key,v] of map){
   if(!ok(key.split(',').map(Number),e)||v*map.size!==all.length)throw Error('nonuniform divisor reduction');
   ++cnt.uniformDivisorFibres;
  }
  for(const r of all.slice(0,Math.min(80,all.length)))for(let s=1;s<=e;s++)if(gcd(s,e)===1){
   const w=r.map(x=>x*s%e);if(!ok(w,e))throw Error('wrong exact order');
   ++cnt.orderMultipliers;
  }
 }
}
for(let a=-8;a<=8;a++)for(let b=-8;b<=8;b++)for(let c=-8;c<=8;c++)for(let k=-8;k<=8;k++){
 const v=[a,b,c,k];if(!ok(v,0))continue;
 const t=Math.abs(k);let x=[0,0,0,1];
 if(t){
  // Find a positive congruence solution of smallest cube radius, at most t.
  let found=false;
  for(let h=1;h<=t&&!found;h++)for(let i=1;i<=h&&!found;i++)for(let j=1;j<=h&&!found;j++)for(let l=1;l<=h&&!found;l++){
   const u=a*i+b*j+c*l;if(mod(u,t)===0){x=[i,j,l,-u/k];found=true;}
  }
  if(!found||x.slice(0,3).some(z=>z<=0))throw Error('no positive target');
 }
 const prod=v.reduce((s,z,i)=>s+z*x[i],0);
 if(prod!==0)throw Error('wrong orthogonal lift');
 // If C congruent to an exact-order multiplier of a mod ell,
 // then multiplying the lift by g creates a mod-g*ell relation.
 const ell=19,g=3,h=7,C=v.map((z,i)=>h*z+ell*(i+1));
 if(mod(C.reduce((s,z,i)=>s+z*g*x[i],0),g*ell)!==0)throw Error('wrong exact-order lift');
 ++cnt.positiveHyperplaneLifts;
}
console.log(cnt);