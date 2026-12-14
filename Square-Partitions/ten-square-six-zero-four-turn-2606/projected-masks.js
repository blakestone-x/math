'use strict';
const fs=require('node:fs'), assert=require('node:assert/strict');
const a=JSON.parse(fs.readFileSync(0,'utf8')); assert.equal(new Set(a).size,546);assert(a.every(m=>typeof m==='number'&&Number.isInteger(m)&&m>0&&m<1<<19&&m.toString(2).replaceAll('0','').length===6));

const S=3600, V=Object.create(null), E=[];
const id=v=>{if(!(v in V))V[v]=Object.keys(V).length;return V[v]};
const add=(a,b)=>E.push([id(a),id(b)]);
const K=(k,s,t)=>k+s+t;
const pair=["++","+-","-+","--"];
add("A-0","A+0");
for(const st of pair){const [s,t]=st;add("A"+s+"0",K("B",s,t));add(K("B",s,t),K("D",s,t));add(K("B",s,t),K("S",s,t));add(K("D",s,t),K("T",s,t));}
add("D++","D-+");add("D+-","D--");
const ET=new Map(E.map(([u,v],i)=>[[u,v].sort((a,b)=>a-b).join(),i]));
const e=(a,b)=>ET.get([V[a],V[b]].sort((x,y)=>x-y).join());
const face={};
for(const s of ["+","-"])for(const t of ["+","-"]){
 const st=s+t;
 face["K"+st]=[e("B"+st,"D"+st),e("B"+st,"S"+st),e("D"+st,"T"+st)];
}
for(const t of ["+","-"]){
 face["I"+t]=[0,e("A+0","B+"+t),e("B+"+t,"D+"+t),e("D+"+t,"D-"+t),e("D-"+t,"B-"+t),e("B-"+t,"A-0")];
 face["H"+t]=[e("D+"+t,"T+"+t),e("D-"+t,"T-"+t),e("D+"+t,"D-"+t)];
}
for(const s of ["+","-"])face["J"+s]=[e("A"+s+"0","B"+s+"+"),e("A"+s+"0","B"+s+"-"),e("B"+s+"+","S"+s+"+"),e("B"+s+"-","S"+s+"-")];
const is=(m,j)=>!(m>>j&1);
function jKind(s,p){
 const a=p[0]!==undefined&&p.includes(face["J"+s][0]),b=p.includes(face["J"+s][1]);
 if(a&&b)return "AA";
 if(p.includes(face["J"+s][a?2:3]))return "BS120";
 return "BS60";
}
function charge(m,l,ed){
 const p=ed.filter(j=>is(m,j));
 if(l[0]==="H"&&p.length===2)return p.includes(ed[2])?4932:4800;
 if(l[0]==="K"&&p.length===2)return 4536;
 if(l[0]==="J"&&p.length===2)return {AA:6408,BS60:5004,BS120:7128}[jKind(l[1],p)];
 if(l[0]==="I"&&p.length===3){
  const z=p.map(x=>ed.indexOf(x));
  return z.every((x,i)=>(z[(i+1)%3]-x+6)%6===2)?5040:5508;
 }
 return 4032;
}
function project(m){
 const P=Array.from({length:18},(_,i)=>i);
 const root=x=>P[x]===x?x:(P[x]=root(P[x]));
 for(let j=0;j<19;j++)if(!is(m,j))P[root(E[j][0])]=root(E[j][1]);
 const id=Array.from(new Set(P.map(root))), i=v=>id.indexOf(root(V[v]));
 const B=id.map(()=>[[-1800,1800],[-1800,1800]]);
 const put=(v,k,a,b)=>{const j=i(v);B[j][k][0]=Math.max(B[j][k][0],a);B[j][k][1]=Math.min(B[j][k][1],b);};
 const sg=x=>x==="+"?1:-1;
 for(const v of Object.keys(V)){
  if(v[0]==="S")put(v,0,1800*sg(v[1]),1800*sg(v[1]));
  if(v[0]==="T")put(v,1,1800*sg(v[2]),1800*sg(v[2]));
 }
 const groups=[];
 for(const t of ["+","-"]){
  const p=face["H"+t].filter(j=>is(m,j));
  if(p.length!==2)continue;
  if(!is(m,e("D+"+t,"D-"+t))){
   groups.push([p,3600]);
   const lo=t==="+"?-108:-810,hi=t==="+"?810:108;
   put("D+"+t,1,lo,hi);put("T+"+t,0,-900,1800);put("T-"+t,0,-1800,900);
   for(const s of ["+","-"]){
    if(!is(m,e("B"+s+t,"D"+s+t))){if(s==="+")put("D"+s+t,0,-600,1800);else put("D"+s+t,0,-1800,600);}
   }
  }else{
   groups.push([p,3000]);put("T+"+t,0,120,1800);put("T-"+t,0,-1800,-120);
  }
 }
 for(const s of ["+","-"]){
  const p=face["J"+s].filter(j=>is(m,j));
  if(p.length!==2)continue;
  const j=jKind(s,p),d=j==="BS60"?1600:2880;
  groups.push([p,{AA:3420,BS60:3348,BS120:4140}[j]]);
  put("S"+s+"+",1,d-1800,1800);put("S"+s+"-",1,-1800,1800-d);
 }
 if(B.some(x=>x.some(y=>y[0]>y[1])))return "endpoint conflict";
 for(let mask=0;mask<(1<<groups.length);mask++){
  let rem=new Set(), pay=0;
  for(let j=0;j<groups.length;j++)if(mask>>j&1){ for(const k of groups[j][0]){if(rem.has(k))throw Error("duplicate owned edge");rem.add(k);}pay+=groups[j][1];}
  const lists=E.map(([a,b],j)=>[id.indexOf(root(a)),id.indexOf(root(b)),j]).filter(([a,b,j])=>is(m,j)&&!rem.has(j));
  const proj=[];
  for(let k=0;k<2;k++){
   const cuts=Array.from(new Set(B.flatMap(x=>x[k]))).sort((x,y)=>x-y);
   let sum=0;
   for(let i=0;i+1<cuts.length;i++){
    const mid=(cuts[i]+cuts[i+1])/2;
    const L=[],R=[],F=[];
    B.forEach((x,j)=>{if(x[k][1]<=mid)L.push(j);else if(x[k][0]>=mid)R.push(j);else F.push(j);});
    if(!L.length||!R.length)continue;
    let opt=99;const left=L.reduce((s,x)=>s+(1<<x),0);
    for(let v=0;v<(1<<F.length);v++){
     let label=left;F.forEach((x,j)=>{if(v>>j&1)label|=1<<x;});
     opt=Math.min(opt,lists.reduce((s,[a,b,j])=>s+(((label>>a)&1)!==((label>>b)&1)),0));
    }
    sum+=(cuts[i+1]-cuts[i])*opt;
   }
   proj.push(sum);
  }
  const value=proj[0]**2+proj[1]**2, budget=15264-pay;
  if(budget<0||value>budget*budget||(pay>0&&value===budget*budget))return ["projected cut",pay,proj];
 }
 return null;
}

const keep=[],count={};
for(const m of a){let why;if(Object.entries(face).reduce((s,[l,E])=>s+charge(m,l,E),0)>=44928){why="additive";}else{why=project(m);if(why)why=why[0];}if(why)count[why]=(count[why]??0)+1;else keep.push(m);}
assert.deepEqual(count,{additive:414,"projected cut":32});assert.equal(keep.length,100);
const vs=Object.keys(V),sg=["++","+-","-+","--"];function flip(m,rx,ry){let z=0;for(let j=0;j<19;j++)if(m>>j&1){const r=E[j].map(i=>{const [k,x,y]=vs[i];return k+(rx&&x!=='0'?(x==='+'?'-':'+'):x)+(ry&&y!=='0'?(y==='+'?'-':'+'):y)});z|=1<<e(r[0],r[1]);}return z;}
const reps=[...new Set(keep.map(m=>Math.min(...sg.map(([x,y])=>flip(m,x==='-',y==='-')))))];for(const m of keep)for(const[x,y]of sg)assert(keep.includes(flip(m,x==='-',y==='-')));
assert.equal(reps.length,27);console.log(JSON.stringify({count,keep,reps}));
