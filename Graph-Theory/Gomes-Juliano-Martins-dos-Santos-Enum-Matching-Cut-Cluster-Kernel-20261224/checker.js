'use strict';
// Independent direct enumeration of edge sets and polynomial-delay lifting structure.
const assert=(b,m)=>{if(!b)throw Error(m)};
const range=n=>Array.from({length:n},(_,i)=>i);
const uniq=a=>[...new Set(a)];
function components(V,E){
 let un=new Set(V),out=[];
 while(un.size){let q=[un.values().next().value];un.delete(q[0]);
 for(let i=0;i<q.length;i++)for(let [u,v] of E){let z=u===q[i]?v:v===q[i]?u:-1;if(un.has(z)){un.delete(z);q.push(z)}}
 out.push(q.sort((a,b)=>a-b));
 }return out;
}
function cuts(V,E){let out=new Map();
 for(let b=1;b<(1<<V.length)-1;b++){
 let R=new Set(V.filter((_,i)=>(b>>i)&1)),M=[],used=new Set(),ok=true;
 for(let [u,v,id] of E)if(R.has(u)!==R.has(v)){
 if(used.has(u)||used.has(v)){ok=false;break}
 used.add(u);used.add(v);M.push(id);}
 if(ok)out.set(M.sort((a,b)=>a-b).join(','),M);
 }return out;
}
function validMatching(edges){let s=new Set();for(let [u,v] of edges){if(s.has(u)||s.has(v))return false;s.add(u);s.add(v)}return true}
let cases=0,solutions=0,fibers=0,nonemptyMarker=0,optional=0;
function check(n,E,U){
 let V=range(n),S=new Set(U),C=components(V.filter(v=>!S.has(v)),E);
 let adj=Array.from({length:n},()=>new Set());for(let [u,v] of E){adj[u].add(v);adj[v].add(u)}
 if(C.some(c=>c.some(u=>c.some(v=>u!==v&&!adj[u].has(v)))))return;
 cases++;
 let target=cuts(V,E),actual=new Map();
 solutions+=target.size;
 function add(ids){let k=ids.slice().sort((a,b)=>a-b).join(',');assert(!actual.has(k),'duplicate '+k);actual.set(k,ids)}
 if(!U.length){
  if(n>=2&&components(V,E).length>1){let K=C.filter(c=>c.length===2).map(c=>E.find(e=>e[0]===c[0]&&e[1]===c[1])[2]);for(let b=0;b<1<<K.length;b++)add(K.filter((_,i)=>(b>>i)&1));fibers++}
  else if(n===2&&E.length===1){add([E[0][2]]);fibers++}
 }else{
 let mark=new Set(),N=(c,u)=>c.some(v=>adj[u].has(v));
 for(let i=0;i<U.length;i++)for(let j=i+1;j<U.length;j++){
 let u=U[i],v=U[j],common=C.map((c,k)=>N(c,u)&&N(c,v)?k:-1).filter(k=>k>=0);
 if(common.length)mark.add(common[0]);
 let witness=common.filter(k=>C[k].length>=3||C[k].some(w=>adj[u].has(w)&&adj[v].has(w)));
 for(let k of witness.slice(0,3))mark.add(k);
 }
 let H=U.slice(),unmarked=[];
 for(let k=0;k<C.length;k++){let c=C[k];if(!mark.has(k)){unmarked.push(c);continue}
 if(c.length<=2)H.push(...c);
 else{let keep=uniq(U.flatMap(u=>c.filter(v=>adj[u].has(v)).slice(0,2)));for(let v of c)if(keep.length<3&&!keep.includes(v))keep.push(v);H.push(...keep)}
 }
 let HS=new Set(H),HE=E.filter(([u,v])=>HS.has(u)&&HS.has(v));
 let ccH=components(H,HE),ccG=components(V,E),connected=ccG.length===1;
 function options(c,col){
 let local=E.filter(([u,v])=>c.includes(u)||c.includes(v));
 let bvalues=c.length>=3?[0,(1<<c.length)-1]:range(1<<c.length);
 if(!local.some(([u,v])=>S.has(u)||S.has(v)))bvalues=bvalues.filter(b=>!(b&1));
 let opts=[];
 for(let b of bvalues){let color=new Map(col);c.forEach((v,i)=>color.set(v,(b>>i)&1));let cross=local.filter(([u,v])=>color.get(u)!==color.get(v));
 if(validMatching(cross))opts.push({ids:cross.map(e=>e[2]),sat:uniq(cross.flatMap(e=>e.slice(0,2)).filter(v=>S.has(v)))});
 }
 assert(opts.some(o=>!o.sat.length),'no default');
 return opts;
 }
 let emptyPossible=!connected||unmarked.some(c=>options(c,new Map(U.map(u=>[u,0]))).some(o=>o.ids.length));
 // Kernel contains isolated marker iff necessary for empty projection.
 let HV=H.slice();if(ccH.length===1&&emptyPossible){HV.push(n);if(connected)nonemptyMarker++}
 let ks=cuts(HV,HE);
 for(let M of ks.values()){
 fibers++;let Mset=new Set(M),color=new Map();
 for(let comp of ccH){let q=[comp[0]];color.set(q[0],0);for(let i=0;i<q.length;i++)for(let [u,v,id] of HE){let w=u===q[i]?v:v===q[i]?u:-1;if(w<0)continue;let z=color.get(q[i])^(Mset.has(id)?1:0);if(!color.has(w)){color.set(w,z);q.push(w)}else assert(color.get(w)===z,'color conflict')}}
 let sat=new Set(HE.filter(e=>Mset.has(e[2])).flatMap(e=>e.slice(0,2)).filter(v=>S.has(v)));
 let O=unmarked.map(c=>options(c,color));optional+=O.length;
 let before=actual.size;
 function visit(k,used,ids){if(k===O.length){if(ids.length||!connected)add(ids);return}
 for(let o of O[k])if(o.sat.every(u=>!used.has(u)))visit(k+1,new Set([...used,...o.sat]),ids.concat(o.ids))}
 visit(0,sat,M);
 assert(actual.size>before,'empty fiber');
 }
 }
 assert(actual.size===target.size&&[...target.keys()].every(k=>actual.has(k)),'bad partition '+JSON.stringify({n,E,U,target:[...target.keys()],actual:[...actual.keys()]}));
}
for(let n=0;n<=5;n++){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j,pairs.length]);
 for(let g=0;g<1<<pairs.length;g++){let E=pairs.filter((_,i)=>(g>>i)&1);for(let m=0;m<1<<n;m++)check(n,E,range(n).filter(i=>(m>>i)&1))}
}
let state=123456789;function rand(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
for(let z=0;z<600;z++){
 let n=6+rand(7),t=1+rand(4),U=range(t),cl=Array(n).fill(-1);let k=0;
 for(let v=t;v<n;){let r=Math.min(n-v,1+rand(5));for(let j=0;j<r;j++)cl[v+j]=k;v+=r;k++}
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(i<t?rand(5)<2:cl[i]===cl[j])E.push([i,j,E.length]);
 check(n,E,U);
}
console.log(JSON.stringify({cases,solutions,fibers,nonemptyMarker,optional,failures:0}));
