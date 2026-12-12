// Independent n13 census, separated endpoints and a step-four diameter.
'use strict';const assert=require('node:assert/strict');const n=13,m=Number(process.argv.at(-1)),N=n,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n,ord=(a,b)=>mod(b-a),canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),edges=pairs.filter(([a,b])=>Math.min(ord(a,b),ord(b,a))>=n-10), dis=(e,f)=>e.every(x=>!f.includes(x)),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&a!=c&&a!=d&&b!=c&&b!=d,diag=(e,f)=>{let q=[...e,...f].sort((a,b)=>a-b);return [[q[0],q[2]],[q[1],q[3]]]},pc=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
const ids=new Map(edges.map((e,i)=>[key(...e),i])),bit=i=>1n<<BigInt(i),bits=edges.map((_,i)=>bit(i)),mc=(e,f)=>!dis(e,f)||cross(e,f),di=seq(2*n).map(a=>edges.map(([x,y])=>ids.get(key(mod(a+(a<n?x:-x)),mod(a+(a<n?y:-y))))));
function types(){let all=0,cyc=0,uniq=new Map(),limited=0,short=seq(n).map(i=>ids.get(key(i,mod(i+n-10)))),other=seq(edges.length).filter(i=>!short.includes(i));
function put(used){all++;let p=seq(n),f=i=>p[i]==i?i:f(p[i]),act=new Set(),bad=false;for(let i of used){let [a,b]=edges[i];act.add(a);act.add(b);if(f(a)==f(b))bad=true;p[f(a)]=f(b);}if(bad)cyc++;
let canon=di.reduce((q,row)=>{let z=used.reduce((c,k)=>c|bits[row[k]],0n);return z<q?z:q;},(1n<<BigInt(edges.length))-1n);
if(!uniq.has(canon))uniq.set(canon,{cyclic:bad,k:act.size-m,U:edges.filter((_,i)=>canon&bits[i]),labels:0});uniq.get(canon).labels++;}
for(let j=0;j<(1<<n);j++){let S=new Set();for(let i=0;i<n;i++)if(j>>i&1){S.add(short[i]);S.add(ids.get(key(i,mod(i+n-9))));S.add(ids.get(key(mod(i-1),mod(i+n-10))));}let used=[...S];if(used.length>m||!used.every(i=>used.every(j=>mc(edges[i],edges[j]))))continue;let pool=other.filter(i=>!S.has(i)&&used.every(j=>mc(edges[i],edges[j])));function rec(q,sel){if(sel.length==m){put(sel);return;}for(let i=0;sel.length+q.length-i>=m;i++)rec(q.slice(i+1).filter(j=>mc(edges[q[i]],edges[j])),[...sel,q[i]]);}rec(pool,used);}
return {all,cyc,rows:[...uniq.values()]};}
function nbs(r){return seq(n).map(a=>r.U.reduce((z,e)=>e.includes(a)?z|(1<<(e[0]+e[1]-a)):z,0));}
function runs(mask){let rr=[];for(let i=0;i<n;i++)if((mask>>i&1)&&!(mask>>mod(i-1)&1)){let x=i,k=[];while(mask>>x&1){k.push(x);x=mod(x+1);}rr.push(k);}return rr;}
function profiles(r){let N=nbs(r),active=seq(n).filter(a=>N[a]),sign=(a,b,c)=>a==c||b==c?0:ord(a,b)<ord(a,c)?1:-1,cones={};for(let a of active){let v=r.U.filter(e=>!e.includes(a)).map(e=>e.map(x=>ord(a,x)).sort((a,b)=>a-b));let lo=Math.max(1,...v.map(p=>p[0])),hi=Math.min(n-1,...v.map(p=>p[1]));let wedge=[a,...seq(Math.max(0,hi-lo+1)).map(j=>mod(a+lo+j))];if(lo>hi){cones[a]=[];continue;}
cones[a]=runs(N[a]).map(run=>{let p=mod(run[0]-1),q=mod(run.at(-1)+1),ear=[p,...run,q];return pairs.map(([i,j])=>{let m=7;for(let vs of [ear,wedge]){let s=vs.map(k=>sign(i,j,k)),v=(s.includes(-1)?1:0)|(s.includes(1)?4:0);if(v==5||s.filter(x=>x==0).length>=2)v|=2;m&=v;}if(key(i,j)==key(p,q))m&=sign(i,j,run[0])==1?4:1;return m;});});}
let masks=new Set();function go(i,marks,sigs){if(i==active.length){masks.add(marks);return;}go(i+1,marks,sigs);let a=active[i],next=marks|(1<<a);if(N.some(z=>pc(z&next)>2))return;for(let row of cones[a]){let common=row.map((v,j)=>v&sigs[j]);if(common.every(v=>v))go(i+1,next,common);}}go(0,0,pairs.map(()=>7));return [...masks];}
function im(r,k){let U=r.U;function go(st,j){if(st.length==k)return true;for(;j<U.length;j++){let e=U[j];if(st.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...st,e],j+1))return true;}return false;}return go([],0);}
function dprofiles(r){if(dprofMemo.has(r))return dprofMemo.get(r);let nbsA=nbs(r),has=im(r,2),rows=profiles(r);const ans=rows.filter(s=>{if(pc(s)!=2||!has)return true;let [a,b]=seq(n).filter(i=>s>>i&1),common=nbsA[a]&nbsA[b];if(!common)return true;let P=seq(n).find(i=>common>>i&1),v=seq(n).map(i=>mod(i+P+1)).filter(i=>nbsA[P]>>i&1);return (v[0]==a||v[0]==b)&&(v.at(-1)==a||v.at(-1)==b);});dprofMemo.set(r,ans);return ans;}
function countD(r,min){let U=r.U,has=(a,b)=>U.some(e=>key(...e)==key(a,b)),A=new Set(U.flat()),q=pairs.filter(e=>!has(...e)&&U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(g=>has(...g))));
q=q.filter(([a,b])=>A.has(a)||A.has(b)||Math.min(ord(a,b),ord(b,a))>=n-9);
let forced=new Set();for(let e of U)for(let [a,b] of [e,[...e].reverse()]){let t=ord(a,b);for(let i=0;i<=t;i++)for(let j=i+1;j<=t;j++){if(i==0&&j==t)continue;let x=mod(a+i),y=mod(a+j);if(j-i>9||j-i==9&&!has(x,y))return 0;if(j-i>=8&&!has(x,y))forced.add(key(x,y));}}
let need=q.map(e=>{if(e.some(v=>A.has(v)))return[];let [a,b]=e;if(ord(a,b)<ord(b,a))[a,b]=[b,a];if(ord(a,b)!=9)return[];return [key(a,mod(b-1)),key(mod(a+1),b)];});
if([...forced].some(e=>!q.some(f=>key(...f)==e)))return 0;
let cf=(e,f)=>dis(e,f)&&!cross(e,f)&&!diag(e,f).some(g=>has(...g));let F=q.map((e,i)=>forced.has(key(...e))?i:-1).filter(i=>i>=0);
if(F.some(i=>F.some(j=>cf(q[i],q[j]))))return 0;
let P=q.map((e,i)=>i).filter(i=>!F.includes(i)&&F.every(j=>!cf(q[i],q[j]))),total=0;
function visit(P,S){if(P.length+S.length<min)return;if(!P.length){let K=new Set(S.map(i=>key(...q[i])));if(S.every(i=>need[i].every(e=>K.has(e))))total++;return;}let [i,...rest]=P;visit(rest.filter(j=>!cf(q[i],q[j])),[...S,i]);visit(rest,S);}visit(P,F);return total;}
// Independent ternary sign encoding for relaxed pair capacities.
function pairCap(r,refined=false){
 const active=[...new Set(r.U.flat())],N=nbs(r),sign=(a,b,c)=>a==c||b==c?0:ord(a,b)<ord(a,c)?4:1;
 let table={};
 for(const a of active)table[a]=runs(N[a]).map(run=>{
  const p=mod(run[0]-1),q=mod(run.at(-1)+1),vertices=[p,...run,q];
  return pairs.map(([i,j])=>{
   if(key(i,j)==key(p,q))return sign(i,j,run[0]);
   const ss=vertices.map(c=>sign(i,j,c));let x=(ss.includes(1)?1:0)|(ss.includes(4)?4:0);
   if(x===5||ss.filter(v=>v===0).length>=2)x|=2;
   return x;
  });
 });
 if(refined)for(const a of active)for(const [u,v] of r.U){
  if(a===u||a===v)continue;
  const W=seq(n).filter(x=>sign(u,v,x)!==sign(u,v,a));
  const regions=[W];if((N[a]>>u&1)||(N[a]>>v&1))regions.push([a,u,v]);
  const signs=regions.map(Y=>pairs.map(([i,j])=>{
   const S=Y.map(x=>sign(i,j,x));let m=(S.includes(1)?1:0)|(S.includes(4)?4:0);
   if(m===5||S.filter(x=>x===0).length>=2)m|=2;return m;}));
  table[a]=table[a].flatMap(X=>signs.map(Y=>X.map((x,i)=>x&Y[i])).filter(Z=>Z.every(Boolean)));
 }
 let k=6;
 for(let i=0;i<pairs.length;i++){
  const [a,b]=pairs[i];if(!table[a]||!table[b])continue;
  let m=0;
  for(const X of table[a])for(const Y of table[b])if(X.every((x,j)=>x&Y[j]))m|=X[i]&Y[i];
  k+=Math.max(m?1:0,pc(m&5));
 }
 return k;
}
const allTypes=types().rows;assert(allTypes.length===218);
const keyGroup=process.argv.find(x=>x==='refined'||/^match(8|9|10)$/.test(x));
const cfg={refined:[5,10,15],match8:[6,8,28],match9:[6,9,19],match10:[6,10,3]}[keyGroup];
assert(cfg);const [vertexCount,baseTarget,num]=cfg;
const out=[];
for(const r of allTypes){
 const v=[...new Set(r.U.flat())];if(v.length!==vertexCount||!v.some(a=>v.includes(mod(a+1))))continue;
 const b=pairCap(r);if(b!==baseTarget)continue;
 const off=keyGroup==='refined'?pairCap(r,true):b;
 out.push({U:r.U,off,count:countD(r,20-off)});
}
assert(out.length===num);console.log(JSON.stringify(out));
