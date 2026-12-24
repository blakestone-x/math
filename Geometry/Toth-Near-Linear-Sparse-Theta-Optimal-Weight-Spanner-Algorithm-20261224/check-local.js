// Deterministic floating-point regression for local inequalities in SparseTheta.
// Not a full graph implementation, and not a proof/certificate of the theorem.
// Run with node regression.js. Tests normalized representative projection L=1,
// several dimensions and epsilon values; no fine-direction-net enumeration.
let seed=0x4b1dabad;
function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296}
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const norm=a=>Math.sqrt(dot(a,a));
const scale=(a,t)=>a.map(x=>x*t);
const add=(a,b)=>a.map((x,i)=>x+b[i]);
const sub=(a,b)=>a.map((x,i)=>x-b[i]);
const unit=a=>scale(a,1/norm(a));
const sym=()=>2*rng()-1;
const inf=a=>Math.max(...a.map(Math.abs));
function ok(cond,msg){if(!cond)throw Error(msg)}
function tilt(u,h){
 let z=Array.from(u,()=>sym());
 z=sub(z,scale(u,dot(z,u)));
 if(norm(z)<1e-12)return u.slice();
 // Angle at most h/2; thus in every box cone of width h.
 return unit(add(u,scale(unit(z),Math.tan(h/2*rng()))));
}
let far=0, near=0, scaleCount=0, pairCount=0;
let maxDeficit=0, maxNearOvershoot=0;
for(const d of [2,3,4,8])for(const eps of [1/16,1/128,1e-3,1e-5,1e-8]){
 const de=Math.sqrt(eps),al=de/(1000*Math.sqrt(d)),be=eps/(10000*Math.sqrt(d)),b=eps/(10000*Math.sqrt(d));
 for(let k=0;k<500;k++){
  const x=.5+2.5*rng(),v=[x,...Array.from({length:d-1},()=>al*x*sym())];
  const w=[de/100*rng(),...Array.from({length:d-1},()=>b*sym())];
  const bp=sub(v,w),t=norm(bp),u=unit(bp);
  ok(t>=.4975-1e-12,"lower target length");
  const A=norm(w)-dot(u,w);
  ok(A<eps/4000+1e-14,"deletion deficit");
  let g;
  if(t>=2){
    g=[1,...Array.from({length:d-1},()=>al*sym())];
    far++;
  }else{
    const f=tilt(u,be),qdir=tilt(f,be),maxProj=dot(f,bp);
    ok(maxProj>.25,"target threshold");
    // Half of tests intentionally select the largest permitted projection.
    const proj=k%2?maxProj:.25+(maxProj-.25)*rng();
    g=scale(qdir,proj/dot(qdir,f));
    ok(dot(f,g)>=.25-1e-12&&dot(f,g)<=maxProj+1e-12,"fine query premises");
    ok(dot(f,g)<2+1e-12,"fine cutoff");
    maxNearOvershoot=Math.max(maxNearOvershoot,(norm(g)-t)/t);
    near++;
  }
  const l=norm(g),z=sub(bp,g),B=l-dot(u,g),C=norm(z)-dot(u,z);
  ok(l>=.25-1e-12,"edge length");
  ok(A+B+C<=eps*l/2+1e-14,"total directional deficit");
  ok(norm(w)<norm(v)&&norm(z)<norm(v),"strict induction");
  ok((1+eps)*(norm(w)+norm(z))+l<=(1+eps)*norm(v)+1e-13,"concatenated stretch");
  maxDeficit=Math.max(maxDeficit,(A+B+C)/(eps*l));
  // Intersecting cores with l <= L/4: generate a common point at origin.
  const L=1+3*rng(),ls=L*rng()/4;
  const big=[L*(.5+.125*rng()),...Array.from({length:d-1},()=>al*L/8*sym())];
  const small=[ls*(.5+.125*rng()),...Array.from({length:d-1},()=>al*ls/8*sym())];
  const apexDifference=sub(big,small);
  ok(apexDifference[0]>0&&apexDifference[0]<L&&inf(apexDifference.slice(1))<al*apexDifference[0],"small apex inside large truncated cone");
  scaleCount++;
  // In a common length bucket [1,2), close transverse separation.
  const La=1+rng(),Lb=1+rng(),dy=Array.from({length:d-1},()=>eps/(200000*Math.sqrt(d))*sym());
  const dx=.75*rng();
  if(dx>0&&inf(dy)<=al*dx){
    // A forward apex is in the empty cone of the other: impossible if both selected.
    ok(dx<Math.min(La,Lb),"empty cone alternative");
  }else{
    // If neither violates empty cone, ordering/deletion removes the earlier-x point.
    ok(dx<de*La/100&&inf(dy)<=eps*La/(10000*Math.sqrt(d)),"deletion alternative");
  }
  pairCount++;
 }
}
console.log(JSON.stringify({far,near,scaleCount,pairCount,maxDeficit,maxNearOvershoot,scope:"floating local regression only"}));
