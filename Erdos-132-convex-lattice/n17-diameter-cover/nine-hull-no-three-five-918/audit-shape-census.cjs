'use strict';
const strict=require('node:assert/strict');
const result=(function(){
'use strict';const n=9,m=8,N=n,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n,ord=(a,b)=>mod(b-a),canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),edges=pairs.filter(([a,b])=>Math.min(ord(a,b),ord(b,a))>=1), dis=(e,f)=>e.every(x=>!f.includes(x)),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&a!=c&&a!=d&&b!=c&&b!=d,diag=(e,f)=>{let q=[...e,...f].sort((a,b)=>a-b);return [[q[0],q[2]],[q[1],q[3]]]},pc=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
const ids=new Map(edges.map((e,i)=>[key(...e),i])),bit=i=>1n<<BigInt(i),bits=edges.map((_,i)=>bit(i)),mc=(e,f)=>!dis(e,f)||cross(e,f),di=seq(2*n).map(a=>edges.map(([x,y])=>ids.get(key(mod(a+(a<n?x:-x)),mod(a+(a<n?y:-y))))));
function nbs(r){return seq(n).map(a=>r.U.reduce((z,e)=>e.includes(a)?z|(1<<(e[0]+e[1]-a)):z,0));}
function runs(mask){let rr=[];for(let i=0;i<n;i++)if((mask>>i&1)&&!(mask>>mod(i-1)&1)){let x=i,k=[];while(mask>>x&1){k.push(x);x=mod(x+1);}rr.push(k);}return rr;}
function profiles(r){let N=nbs(r),active=seq(n).filter(a=>N[a]),sign=(a,b,c)=>a==c||b==c?0:ord(a,b)<ord(a,c)?1:-1,cones={};for(let a of active){let v=r.U.filter(e=>!e.includes(a)).map(e=>e.map(x=>ord(a,x)).sort((a,b)=>a-b));let lo=Math.max(1,...v.map(p=>p[0])),hi=Math.min(n-1,...v.map(p=>p[1]));let wedge=[a,...seq(Math.max(0,hi-lo+1)).map(j=>mod(a+lo+j))];if(lo>hi){cones[a]=[];continue;}
cones[a]=runs(N[a]).map(run=>{let p=mod(run[0]-1),q=mod(run.at(-1)+1),ear=[p,...run,q];return pairs.map(([i,j])=>{let m=7;for(let vs of [ear,wedge]){let s=vs.map(k=>sign(i,j,k)),v=(s.includes(-1)?1:0)|(s.includes(1)?4:0);if(v==5||s.filter(x=>x==0).length>=2)v|=2;m&=v;}if(key(i,j)==key(p,q))m&=sign(i,j,run[0])==1?4:1;return m;});});}
let masks=new Set();function go(i,marks,sigs){if(i==active.length){masks.add(marks);return;}go(i+1,marks,sigs);let a=active[i],next=marks|(1<<a);if(N.some(z=>pc(z&next)>2))return;for(let row of cones[a]){let common=row.map((v,j)=>v&sigs[j]);if(common.every(v=>v))go(i+1,next,common);}}go(0,0,pairs.map(()=>7));return [...masks];}
function im(r,k){let U=r.U;function go(st,j){if(st.length==k)return true;for(;j<U.length;j++){let e=U[j];if(st.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...st,e],j+1))return true;}return false;}return go([],0);}
function dprofiles(r){let nbsA=nbs(r),has=im(r,2),rows=profiles(r);return rows.filter(s=>{if(pc(s)!=2||!has)return true;let [a,b]=seq(n).filter(i=>s>>i&1),common=nbsA[a]&nbsA[b];if(!common)return true;let P=seq(n).find(i=>common>>i&1),v=seq(n).map(i=>mod(i+P+1)).filter(i=>nbsA[P]>>i&1);return (v[0]==a||v[0]==b)&&(v.at(-1)==a||v.at(-1)==b);});}
function census(){'use strict';
const assert={equal(a,b){if(a!==b)throw Error('eq')},deepEqual(a,b){if(JSON.stringify(a)!==JSON.stringify(b))throw Error('deep')}};
const n=9,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n;
const E=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)E.push([a,b]);
const key=(a,b)=>a<b?a+','+b:b+','+a;
const ids=new Map(E.map((e,i)=>[key(...e),i]));
const compatible=([a,b],[c,d])=>a==c||a==d||b==c||b==d||((a<c&&c<b)!=(a<d&&d<b));
const transforms=[];for(let s=0;s<n;s++)for(let sign of [1,-1])transforms.push(E.map(([a,b])=>ids.get(key(mod(s+sign*a),mod(s+sign*b)))));
const rows=new Map();let labeled=0;
function accept(S){
 labeled++;
 let canonical=null;for(let t of transforms){let code=0n;for(let i of S)code|=1n<<BigInt(t[i]);if(canonical===null||code<canonical)canonical=code;}
 if(!rows.has(canonical))rows.set(canonical,{U:E.filter((_,i)=>canonical&(1n<<BigInt(i))),labels:0});
 rows.get(canonical).labels++;
}
function visit(S,pool,parent,active){
 if(active===511&&S.length>=5)accept(S);
 if(S.length===8)return;
 for(let j=0;j<pool.length;j++){
  let i=pool[j],[a,b]=E[i],p=parent.slice(),find=x=>p[x]===x?x:find(p[x]);
  if(find(a)===find(b))continue;
  p[find(a)]=find(b);
  visit([...S,i],pool.slice(j+1).filter(k=>compatible(E[i],E[k])),p,active|(1<<a)|(1<<b));
 }
}
visit([],seq(E.length),seq(n),0);
const pc=x=>{let z=0;for(;x;x&=x-1)z++;return z;};
const retained=[],degrees={},byEdges={},labelsByEdges={};
for(let r of rows.values()){
 let tau=9;
 for(let S=0;S<512;S++)if(r.U.every(([a,b])=>(S>>a&1)||(S>>b&1)))tau=Math.min(tau,pc(S));
 if(tau<4)continue;
 assert.equal(tau,4);
 let deg=seq(n).map(a=>r.U.filter(e=>e.includes(a)).length),delta=Math.max(...deg);
 retained.push({...r,tau,delta});degrees[delta]=(degrees[delta]||0)+1;
 byEdges[r.U.length]=(byEdges[r.U.length]||0)+1;
 labelsByEdges[r.U.length]=(labelsByEdges[r.U.length]||0)+r.labels;
}
const high=retained.filter(r=>r.delta>=4).map(r=>r.U);
const expected=[
[[0,3],[0,4],[0,5],[0,6],[1,6],[1,7],[2,7],[3,8]],
[[0,3],[0,4],[0,5],[0,6],[1,6],[2,6],[2,7],[3,8]],
[[0,3],[0,4],[0,5],[0,6],[1,6],[2,7],[3,8]]
];
assert.equal(labeled,1137);assert.equal(rows.size,76);assert.equal(retained.length,28);
assert.deepEqual(high.map(JSON.stringify).sort(),expected.map(JSON.stringify).sort());
return retained;}
const R=census(), out=[],shape={},perDegree={},bothD={};for(const r of R){
if(!im(r,2)||Math.max(...profiles(r).map(pc))>2)throw Error("profile");
const possible=dprofiles(r).filter(x=>pc(x)===2&&seq(9).some(i=>x===((1<<i)|(1<<mod(i+1))))),unit=(e)=>r.U.some(f=>key(...e)===key(...f)),D=pairs.filter(e=>!unit(e)&&r.U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(unit))),E=[...D,...r.U];let hist=[0,0,0,0,0],best=-1,zok=0;
for(let s=0;s<1<<possible.length;s++){let e=pc(s);if(e>8)continue;let parent=seq(n),f=i=>parent[i]==i?i:f(parent[i]);for(let j=0;j<possible.length;j++)if(s>>j&1){let [a,b]=seq(n).filter(i=>possible[j]>>i&1);parent[f(a)]=f(b);}
let good=new Set(E.filter(([a,b])=>f(a)==f(b)).map(([a])=>f(a))).size;if(good===2){let C=[...new Set(seq(n).map(f))].map(k=>seq(n).filter(i=>f(i)==k)),G=C.filter(C=>E.some(([a,b])=>C.includes(a)&&C.includes(b)));let sizes=G.map(C=>C.length).sort((a,b)=>a-b).join('+');shape[sizes]=(shape[sizes]||0)+1;if(sizes==='3+5')console.log(JSON.stringify({U:r.U,doubles:possible.filter((_,j)=>s>>j&1).map(x=>seq(n).filter(i=>x>>i&1))}));let dg=G.filter(C=>r.U.some(([a,b])=>C.includes(a)&&C.includes(b))).length;bothD[dg]=(bothD[dg]||0)+1;}hist[good]++;best=Math.max(best,good);if(good>=2&&D.length+7+e>=18)zok++;}(perDegree[r.delta]??=[0,0,0]);for(let i=0;i<=2;i++)perDegree[r.delta][i]+=hist[i];out.push([r.delta,r.U.length,possible.length,D.length,best,zok,hist]);}return {shape,perDegree,bothD,out};
})();
strict.deepEqual(result.perDegree,{'2':[2919,2126,65],'3':[908,412,0],'4':[98,46,0]});
strict.deepEqual(result.shape,{'3+5':2,'3+6':1,'4+5':49,'4+4':13});
strict.deepEqual(result.bothD,{'0':39,'1':26});
strict(result.out.every(r=>r[4]<=2));
console.log(JSON.stringify({perDegree:result.perDegree,shape:result.shape,diameterBlocks:result.bothD}));

