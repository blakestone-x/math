'use strict';
/* Exact remaining three-part tree normal forms after parallel rotation. */
function bits(k,m){let a=[];for(let i=0;i<m;i++)if(k>>i&1)a.push(i);return a}
function roots(n,es){let p=Array.from({length:n},(_,i)=>i);const r=x=>p[x]===x?x:r(p[x]);let f=true;for(let [a,b]of es){a=r(a);b=r(b);if(a===b){f=false;continue}p[a]=b}return {conn:p.every((_,i)=>r(i)===r(0)),forest:f}}
function solve(N,Es,e,fail,B,badP){let all=[...Es,e],k=all.length-N+1,flags=[...fail,badP];let Ps=e.filter(v=>B[v]<=7&&!(badP>>v&1)); if(Es.length===N-1){function path(v,t,U){if(v===t)return [];for(let i=0;i<Es.length;i++){if(!Es[i].includes(v))continue;let u=Es[i][0]^Es[i][1]^v;if(U>>u&1)continue;let r=path(u,t,U|1<<u);if(r)return[i,...r]}return null}let P=path(e[0],e[1],1<<e[0]);for(let i=1;i<P.length;i++){let x=Es[P[i-1]].find(v=>Es[P[i]].includes(v));if(B[x]<=7&&(!(fail[P[i-1]]>>x&1)||!(fail[P[i]]>>x&1)))Ps.push(x)}}
for(const p of Ps){for(let set=0;set<1<<all.length;set++){let D=bits(set,all.length);if(D.length!==k||!roots(N,all.filter((_,i)=>!(set>>i&1))).forest)continue;function assign(j,U){if(j===k)return true;let i=D[j];for(let v of all[i]){if(U>>v&1||flags[i]>>v&1)continue;if(assign(j+1,U|1<<v))return true}return false}if(assign(0,1<<p))return true}}return false}
function run(B,m,tau=[],target=8){let N=B.length,pairs=[];for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)pairs.push([a,b]);let total=0,max=0,maxN=0,examples=[],C=0;for(let mask=0;mask<1<<pairs.length;mask++){let im=bits(mask,pairs.length);if(im.length!==m)continue;let E=im.map(i=>pairs[i]);if(!roots(N,E).conn)continue;let d=B.map((_,v)=>E.filter(e=>e.includes(v)).length),parts=B.map((b,v)=>({leaf:Math.max(0,b-6),flag:tau[v]??0}));
let f=E.map(()=>0),rb=parts.map(o=>o.flag===1?2: o.flag===2?99:o.flag===3?4:2*o.leaf);
function goV(v){if(v===N){record();return}let inc=E.flatMap((e,i)=>e.includes(v)?[i]:[]),M=rb[v];for(let z=0;z<1<<inc.length;z++){let sel=bits(z,inc.length);if(sel.length>M||parts[v].flag===2&&sel.length!==inc.length)continue;for(let i of sel)f[inc[i]]|=1<<v;rb[v]-=sel.length;goV(v+1);rb[v]+=sel.length;for(let i of sel)f[inc[i]]&=~(1<<v)}}
function record(){if(!roots(N,E.filter((e,i)=>e.every(v=>B[v]===7&&!parts[v].flag&&(f[i]>>v&1)))).forest)return;C++;let bad=[];for(let e of pairs)for(let bf of [0,1<<e[0],1<<e[1],(1<<e[0])|(1<<e[1])]){if(e.some(v=>(bf>>v&1)&&rb[v]<=0||parts[v].flag===2&&!(bf>>v&1)))continue;total++;let pp=parts.map((o,v)=>o.flag?100:B[v]);if(!solve(N,E,e,f,pp,bf))bad.push({e,bf})}if(!bad.length)return;
let cap=B.map((b,v)=>b-d[v]),maxX=0,example=[], allres=[];
let mp=new Map();for(let [i,e]of E.entries())for(let v of e){let u=e[0]^e[1]^v;if((f[i]>>v&1)&&B[u]===6){let key=v+','+u;mp.set(key,(mp.get(key)??0)+1)}} 
function pack(i,t,C,D,J,Y){if(i===bad.length){if(t===target){
let rf=f.slice(), nums=Y.slice(), pp=parts.map((o,v)=>o.flag?100:B[v]);
function rota(pos){if(pos===E.length){for(let j=0;j<bad.length;j++)if(nums[j]&&solve(N,E,bad[j].e,rf,pp,bad[j].bf))return true;for(let i=0;i<E.length;i++)if(rf[i]!==f[i]&&solve(N,E,E[i],rf,pp,f[i]))return true;return false}
if(rota(pos+1))return true;for(let j=0;j<bad.length;j++)if(nums[j]&&bad[j].bf!==f[pos]&&String(bad[j].e)===String(E[pos])){rf[pos]=bad[j].bf;nums[j]--;if(rota(pos+1)){rf[pos]=f[pos];nums[j]++;return true}rf[pos]=f[pos];nums[j]++}return false}
if(E.length===N-1&&rota(0))return;
allres.push(Y.slice());}if(t>maxX){maxX=t;example=Y.slice()}return}let {e,bf}=bad[i];let kmax=Math.min(C[e[0]],C[e[1]],target-t);for(let v of e)if(bf>>v&1){kmax=Math.min(kmax,D[v]);let u=e[0]^e[1]^v;if(B[u]===6&&parts[v].flag===0){kmax=Math.min(kmax,parts[v].leaf-(J.get(v+','+u)??0));}}for(let k=0;k<=kmax;k++){let T=C.slice(),U=D.slice(),L=new Map(J);for(let v of e){T[v]-=k;if(bf>>v&1){U[v]-=k;let u=e[0]^e[1]^v;let z=v+','+u;L.set(z,(L.get(z)??0)+k)}} pack(i+1,t+k,T,U,L,[...Y,k]);}}
pack(0,0,cap,rb,mp,[]);
if(allres.length){max=target;maxN+=allres.length;if(examples.length<30)examples.push({E:E.slice(),flags:f.slice(),bad,packs:allres,leafRemaining:rb.slice()})}}
goV(0);}return {B,total,C,max,maxN,examples};}
const rows=[{"label":"taint6-with-669","B":[6,6,9],"T":[1,0,0],"count":53,"case":0},{"label":"taint9-with-669","B":[6,6,9],"T":[0,0,2],"count":4,"case":1},{"label":"taint6-with-678","B":[6,7,8],"T":[1,0,0],"count":108,"case":2}];
const eq=(x,y)=>JSON.stringify(x)===JSON.stringify(y);
for(const q of rows){
 const r=run(q.B,2,q.T,7);
 if(r.maxN!==q.count)throw Error(q.label+' count');
 let checked=0;
 for(const z of r.examples){
  if(!eq(z.E,[[0,2],[1,2]]))throw Error(q.label+' topology');
  for(const pack of z.packs){
   checked++;
   const used=pack.flatMap((k,i)=>k?[{k,...z.bad[i]}]:[]);
   if(q.case<2&&used.some(b=>eq(b.e,[0,1])))throw Error(q.label+' unreported remote');
   if(q.case===0&&!((z.flags[1]&4)&&used.filter(b=>eq(b.e,[1,2])).every(b=>(b.bf&4))))throw Error(q.label+' clean class has usable port');
   if(q.case===2){const remote=used.filter(b=>eq(b.e,[0,1]));if(remote.length!==1||remote[0].k!==1||!(remote[0].bf&2))throw Error(q.label+' remote');}
  }
 }
 if(checked!==r.maxN)throw Error(q.label+' incomplete receipts');
 console.log(q.label+' residual='+checked+' topology=02,12 verified');
}
