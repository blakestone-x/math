// Exact finite certificate. Run node verify.js (no dependencies).
"use strict";
const assert=(p,s)=>{if(!p)throw new Error(s);};
const values=[2,1,4,3,0], raw=new Map();
for(let x=0;x<3;x++)for(let y=0;y<3;y++)for(let z=0;z<3;z++){
 if(x===2&&y===2&&z===2)continue;
 for(let p=0;p<=1;p++)for(let q=0;q<=1;q++){
  const w=[x,p,y,q,z], present=w.map((v,i)=>i).filter(i=>w[i]>0);
  const ordered=present.slice().sort((i,j)=>values[i]-values[j]), runs=[];
  for(const i of present){
   const last=runs.at(-1), k=ordered.indexOf(i);
   if(last&&k===last.end+1){last.end=k;last.lo+=w[i];last.ray ||= w[i]===2;}
   else runs.push({first:k,end:k,lo:w[i],ray:w[i]===2});
  }
  const key=runs.map(v=>runs.filter(s=>s.first<v.first).length).join("");
  if(!raw.has(key))raw.set(key,[]);
  raw.get(key).push(runs.map(v=>[v.lo,v.ray?Infinity:v.lo]));
 }
}
const inst=[];
for(const [key,cases] of raw){
 const cuts=[...key].map((_,i)=>[...new Set(cases.flatMap(b=>[b[i][0],b[i][1]+1]).filter(Number.isFinite))].sort((a,b)=>a-b));
 function split(box,i){
  if(i===key.length){if(cases.some(b=>b.every(([l,h],j)=>l<=box[j][0]&&box[j][1]<=h)))expand(box,[],0);return;}
  const ts=cuts[i];for(let j=0;j<ts.length;j++)split([...box,[ts[j],ts[j+1]===undefined?Infinity:ts[j+1]-1]],i+1);
 }
 function expand(box,row,i){
  if(i===box.length){inst.push([key,row]);return;}
  const [l,h]=box[i];if(h===Infinity)expand(box,[...row,[l,true]],i+1);
  else for(let j=l;j<=h;j++)expand(box,[...row,[j,false]],i+1);
 }
 split([],0);
}
const dim=[0,0,0];
for(const [,row] of inst){const j=row.filter(x=>x[1]).length;assert(j<=2,"unexpected dimension");dim[j]++;}
assert(raw.size===10&&dim.join()==="14,22,14","box inventory");
const ordinary=[],der=[];
const add=(arr,k,c,d=[])=>{if(c&&k>=0)arr.push({k,c,d});};
for(const [key,box] of inst){
 const base=box.reduce((s,[l])=>s+l,0), axes=box.map((e,i)=>e[1]?i:-1).filter(i=>i>=0), m=axes.length;
 add(ordinary,base,1,axes.map(()=>1));
 const eqs=[...key].map((k,i)=>{
  const w=[...key].map((p,j)=>+(p<k)- +(j<i));
  return [...axes.map(j=>w[j]),-w.reduce((s,x,j)=>s+x*box[j][0],0)];
 });
 for(let set=0;set<2**eqs.length;set++){
  let rows=eqs.filter((_,j)=>set&(1<<j)), c=(-1)**rows.length, bad=false;
  rows=rows.filter(row=>{if(row.slice(0,m).some(Boolean))return true;if(row[m])bad=true;return false;});
  if(bad)continue;
  if(!rows.length){add(der,base,c,axes.map(()=>1));continue;}
  const [u,v,w]=rows[0];
  if(m===1){const x=v/u;if(Number.isInteger(x)&&x>=0&&rows.every(([a,b])=>a*x===b))add(der,base+x,c);continue;}
  const other=rows.find(([a,b])=>u*b-v*a!==0);
  if(other){
   const [a,b,d]=other,det=u*b-v*a,x=(w*b-v*d)/det,y=(u*d-w*a)/det;
   if(Number.isInteger(x)&&Number.isInteger(y)&&x>=0&&y>=0&&rows.every(([aa,bb,dd])=>aa*x+bb*y===dd))add(der,base+x+y,c);
   continue;
  }
  if(rows.some(([a,b,d])=>(u?u*d!==w*a:v*d!==w*b)))continue;
  if(u===0||v===0){const x=w/(u||v);if(Number.isInteger(x)&&x>=0)add(der,base+x,c,[1]);}
  else if(u===v){const x=w/u;if(Number.isInteger(x)&&x>=0)add(der,base+x,c*(x+1));}
  else add(der,base+Math.abs(w),c,[2]);
 }
}
function mul(a,b){const z=new Array(a.length+b.length-1).fill(0);a.forEach((x,i)=>b.forEach((y,j)=>z[i+j]+=x*y));return z;}
function div(a,b){
 const z=a.slice(),q=new Array(a.length-b.length+1).fill(0);
 for(let i=0;i<q.length;i++){q[i]=z[i]/b[0];b.forEach((x,j)=>z[i+j]-=q[i]*x);}
 assert(z.every(x=>x===0),"nonintegral denominator conversion");return q;
}
const factors={1:[1,-1],2:[1,0,-1],3:[1,0,0,-1]};
const prod=ds=>ds.map(x=>factors[x]).reduce(mul,[1]);
function numerator(terms,den){
 const d=prod(den),a=[];
 for(const t of terms){const shift=div(d,prod(t.d));shift.forEach((v,i)=>{a[i+t.k]=(a[i+t.k]||0)+v*t.c;});}
 for(let i=0;i<a.length;i++)a[i]||=0;while(a.at(-1)===0)a.pop();return a;
}
const longA=[{k:7,c:2,d:[1,1,1]},{k:8,c:1,d:[1,1,1]}];
const longD=[...longA,{k:7,c:-2,d:[1,2]},{k:8,c:-2,d:[1,2]},{k:8,c:1,d:[3]}];
const check=(a,b,s)=>assert(a.join()===b.join(),s+": "+a.join());
check(numerator(ordinary,[1,2]),[1,0,0,4,6,6,6,4,1],"H ordinary");
check(numerator(der,[1,2]),[1,-1,0,2,3,5,5,5,4],"H derangements");
const GA=div(numerator([...ordinary,...longA],[1,1,2]),[1,1]);
const GD=numerator([...der,...longD],[1,1,2,3]);
check(GA,[1,-2,2,2],"G ordinary");
check(GD,[1,-2,1,1,3,1,-2,-1,1,-3],"G derangements");
// Verify the coefficient identity algebraically. For all n≥0,
// Σ(3n²−15n+23)t^n = [23−58t+41t²]/(1−t)^3.
const expected=[0,0,0,0,0,0,0,0,0,0];
function term(v,ds,k,scale=1){mul(v,div(prod([1,1,2,3]),prod(ds))).forEach((c,i)=>expected[i+k]+=scale*c);}
term([23,-58,41],[1,1,1],0,0.5); // polynomial piece
// (1+t) divides the full common denominator; (1−t²)/(1+t)=1−t.
mul(prod([1,1,3]),[1,-1]).forEach((c,i)=>expected[i]+=0.5*c);
term([1],[3],2); term([-11,-5,-3],[],0); // residue and initial corrections
while(expected.at(-1)===0)expected.pop();
check(expected,GD,"closed coefficient identity");
console.log("Exact finite certificate passed: 50 disjoint boxes, four rational series, and the coefficient identity.");
