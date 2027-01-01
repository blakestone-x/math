"use strict";
const assert=require("node:assert/strict");
// Finite annotation: transformation profiles of substituted prefixes.
function annotate(h,start,delta,lambda){
 const A=Object.keys(h),Q=delta.length;
 const id=Array.from({length:Q},(_,i)=>i);
 const compose=(x,y)=>x.map(i=>y[i]); // read x then y
 function mapWord(w,F){let z=id;for(const a of w)z=compose(z,F[a]);return z;}
 const layers=[], seen=new Map();
 let f=Object.fromEntries(A.map(a=>[a,delta.map(r=>r[a])]));
 let tail;
 while(true){const key=JSON.stringify(A.map(a=>f[a]));if(seen.has(key)){tail=seen.get(key);break;}
 seen.set(key,layers.length);layers.push(f);f=Object.fromEntries(A.map(a=>[a,mapWord(h[a],f)]));}
 const prof=Object.fromEntries(A.map(a=>[a,layers.map(f=>f[a])]));
 const empty=layers.map(()=>id);
 const combine=(x,y)=>x.map((q,i)=>compose(q,y[i]));
 const shift=x=>[...x.slice(1),x[tail]];
 const labels=[], out=[], emitted=[], images=[], ids=new Map();
 function intern(a,p){const k=JSON.stringify([a,p]);if(ids.has(k))return ids.get(k);const i=labels.length;ids.set(k,i);labels.push([a,p]);return i;}
 intern(start,empty);
 for(let i=0;i<labels.length;i++){
   const [a,p]=labels[i];emitted[i]=lambda[p[0][0]][a];out[i]=BigInt(emitted[i].length);
   let z=shift(p),img=[];
   for(const b of h[a]){img.push(intern(b,z));z=combine(z,prof[b]);}
   images[i]=img;
 }
 return {labels,images,out,emitted,tail,period:layers.length-tail};
}

function stableErasure(z){
 const n=z.labels.length, ids=Array.from({length:n},(_,i)=>i);
 let supports=ids.map(i=>[i]), seen=new Map(), it=0, tail,period;
 while(true){const key=JSON.stringify(supports);if(seen.has(key)){tail=seen.get(key);period=it-tail;break;}
 seen.set(key,it++);supports=supports.map(s=>[...new Set(s.flatMap(i=>z.images[i]))].sort((a,b)=>a-b));}
 const r=period*Math.max(1,Math.ceil(tail/period));
 function expand(w,t){for(let i=0;i<t;i++)w=w.flatMap(j=>z.images[j]);return w;}
 const H=ids.map(i=>expand([i],r));
 const dead=ids.map(i=>z.emitted[i]===""&&H[i].every(j=>z.emitted[j]===""));
 const Hclean=H.map(w=>w.filter(i=>!dead[i]));
 const blocks=[], blockIds=new Map();
 function internBlock(w){const k=JSON.stringify(w);if(blockIds.has(k))return blockIds.get(k);const i=blocks.length;blockIds.set(k,i);blocks.push(w);return i;}
 const b=Hclean.map(w=>{
  if(!w.length)return [];
  assert.equal(w.some(i=>z.emitted[i]!==""),true);
  let have=false,cur=[],out=[];
  for(const i of w){if(z.emitted[i]!==""){if(have){out.push(internBlock(cur));cur=[];}have=true;}cur.push(i);}
  out.push(internBlock(cur));return out;
 });
 const tau=blocks.map(w=>w.flatMap(i=>b[i]));
 let v=b[0], checks=0;
 // Exact output words for small enough generation depth, including plateau.
 for(let t=0;t<5;t++){
  const want=expand([0],r*(t+1)).map(i=>z.emitted[i]).join("");
  const got=v.flatMap(i=>blocks[i]).map(i=>z.emitted[i]).join("");
  assert.equal(got,want);
  const next=v.flatMap(i=>tau[i]);assert.equal(JSON.stringify(next.slice(0,v.length)),JSON.stringify(v));
  v=next;checks++;
 }
 return {stablePower:r,blocks:blocks.length,wordChecks:checks};
}
function test({name,h,start="a",delta,lambda,check}){
 const z=annotate(h,start,delta,lambda);
 let cnt=Array(z.labels.length).fill(0n);cnt[0]=1n;
 let word=start, report=[];
 for(let n=0;n<=12;n++){
  const inCount=cnt.reduce((s,x)=>s+x,0n);
  const outCount=cnt.reduce((s,x,i)=>s+x*z.out[i],0n);
  let q=0,l=0;
  for(const a of word){l+=lambda[q][a].length;q=delta[q][a];}
  assert.equal(inCount,BigInt(word.length));assert.equal(outCount,BigInt(l));
  check(n,inCount,outCount);
  if(n>=8)report.push([n,String(inCount),String(outCount)]);
  const next=Array(cnt.length).fill(0n);cnt.forEach((x,i)=>{for(const j of z.images[i])next[j]+=x;});cnt=next;
  if(n<12)word=[...word].map(a=>h[a]).join("");
 }
 return {name,erasureNormalForm:stableErasure(z),annotatedAlphabet:z.labels.length,profilePreperiod:z.tail,profilePeriod:z.period,lastFive:report};
}
function one(h,emit){return {delta:[Object.fromEntries(Object.keys(h).map(a=>[a,0]))],lambda:[Object.fromEntries(Object.keys(h).map(a=>[a,emit.includes(a)?a:""]))]};}
const h1={a:"ab#",b:"ba#","#":"###"};
const h2={a:"ab#",b:"ba#","#":"##"};
const h3={a:"ab#",b:"bc#",c:"c##","#":"###"};
const h4={a:"ab",b:"bc",c:"cc"};
const h5={a:"ab",b:"bc",c:"c"};
const h6={a:"ab",b:"bb"};
const h7={a:"ab",b:"cc",c:"bb"};
const cases=[
 {name:"3 to 2 erasing TH",h:h1,...one(h1,"ab"),check(n,a,b){assert.equal(a,3n**BigInt(n));assert.equal(b,2n**BigInt(n));}},
 {name:"2 to 2 with logarithmic density loss",h:h2,...one(h2,"ab"),check(n,a,b){assert.equal(b,2n**BigInt(n));assert.equal(2n*a,BigInt(n+2)*b);}},
 {name:"3 to polynomial output",h:h3,...one(h3,"abc"),check(n,a,b){assert.equal(a,3n**BigInt(n));assert.equal(b,BigInt(1+n*(n+1)/2));}},
 {name:"state-selected sparse emissions",h:h4,delta:[{a:0,b:1,c:0},{a:0,b:1,c:0}],lambda:[{a:"",b:"",c:""},{a:"a",b:"b",c:"c"}],check(n,a,b){assert.equal(a,2n**BigInt(n));assert.equal(b,BigInt(n===1?0:n));}},
 {name:"quadratic to linear polynomial",h:h5,...one(h5,"ab"),check(n,a,b){assert.equal(a,BigInt(1+n*(n+1)/2));assert.equal(b,BigInt(n+1));}},
 {name:"finite one output",h:h6,...one(h6,"a"),check(n,a,b){assert.equal(b,1n);}},
 {name:"empty output",h:h6,...one(h6,""),check(n,a,b){assert.equal(b,0n);}},
 {name:"period two visible SCC",h:h7,...one(h7,"b"),check(n,a,b){let s=0n;for(let i=0;i<n;i+=2)s+=2n**BigInt(i);assert.equal(b,s);}}
];
console.log(JSON.stringify({status:"PASS",generationChecks:cases.length*13,cases:cases.map(test)},null,2));
