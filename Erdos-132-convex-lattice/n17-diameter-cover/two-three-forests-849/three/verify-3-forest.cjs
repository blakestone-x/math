'use strict';const assert=require('node:assert/strict');
function trees(){


const h=15, edges=Array.from({length:30},(_,k)=>[k%15,(k%15+(k<15?6:7))%15]);
function between(x,a,b){return (x-a+h)%h>0 && (x-a+h)%h<(b-a+h)%h;}
function can(e,f){
 const [a,b]=e,[c,d]=f;
 return a===c||a===d||b===c||b===d||between(c,a,b)!==between(d,a,b);
}
function crossing(e,f){return e.every(x=>!f.includes(x))&&can(e,f);}
const ok=edges.map(e=>edges.reduce((m,f,k)=>can(e,f)?m|(1<<k):m,0));
const force=Array.from({length:15},(_,i)=>(1<<(15+i))|(1<<(15+(i+h-1)%h)));
const full=(1<<30)-1,short=(1<<15)-1;
const maps=Array.from({length:30},(_,t)=>edges.map(([a,b])=>{
 const image=x=>(t%15+(t<15?x:h-x))%h;
 const A=image(a),B=image(b);
 return edges.findIndex(([c,d])=>(A===c&&B===d)||(A===d&&B===c));
}));
assert(maps.every(m=>new Set(m).size===30&&m.every(x=>x>=0)));
function info(mask){const deg=Array(15).fill(0),rep=Array.from({length:15},(_,i)=>i);function root(i){while(i!=rep[i])i=rep[i];return i;}for(let p=mask;p;p&=p-1){let e=edges[31-Math.clz32(p&-p)],a=root(e[0]),b=root(e[1]);if(a==b)return;rep[a]=b;deg[e[0]]++;deg[e[1]]++;}if(Math.max(...deg)>3)return;return deg.filter(v=>v).length-10;}
function canon(mask){
 return Math.min(...maps.map(m=>{
  let ans=0;for(let p=mask;p;p&=p-1)ans|=1<<m[31-Math.clz32(p&-p)];
  return ans;
 }));
}
const byType=new Map();let labelled=0;
function record(mask){let k=info(mask);if(!(k>=2))return;let q=canon(mask);if(!byType.has(q))byType.set(q,{k,U:edges.filter((e,i)=>q>>i&1).map(e=>e.slice().sort((a,b)=>a-b)),orbit:0});byType.get(q).orbit++;}
function size(m){let n=0;for(;m;m&=m-1)++n;return n;}
function choose(m,allowed,k){
 if(k===0){record(m);return;}
 while(size(allowed)>=k){
  const b=allowed&-allowed,i=31-Math.clz32(b);
  allowed^=b;
  choose(m|b,allowed&ok[i],k-1);
 }
}
for(let s=0;s<=short;++s){
 let needed=s, allowed=full;
 for(let p=s;p;p&=p-1){
  const i=31-Math.clz32(p&-p);needed|=force[i];allowed&=ok[i];
 }
 if((allowed&needed)!==needed)continue;
 const left=10-size(needed);if(left<0)continue;
 for(let p=needed&~short;p;p&=p-1)allowed&=ok[31-Math.clz32(p&-p)];
 if((allowed&needed)!==needed)continue;
 choose(needed,allowed&~short&~needed,left);
}

return [...byType.values()];}
let n=15, idx=x=>(7*x+150)%15,canon=(a,b)=>a<b?[a,b]:[b,a],key=(a,b)=>canon(a,b).join(','),seq=n=>Array.from({length:n},(_,i)=>i), pairs=seq(n).flatMap(a=>seq(n).slice(a+1).map(b=>[a,b])),cross=([a,b],[c,d])=>((a<c&&c<b)!=(a<d&&d<b))&&!([a,b].includes(c)||[a,b].includes(d)), dis=(e,f)=>!e.some(x=>f.includes(x)), diag=(e,f)=>{let [a,b,c,d]=[...e,...f].sort((a,b)=>a-b);return [[a,c],[b,d]];}, all=[];
function nbs(r){return seq(n).map(i=>r.U.reduce((m,e)=>e.includes(i)?m|(1<<(e[0]+e[1]-i)):m,0));}function pc(x){let s=0;for(;x;x&=x-1)s++;return s;}function feasible(r){let N=nbs(r), hs=new Set();for(let i=0;i<n;i++){let u=N[i]|N[(i+1)%n];for(let v=u;;v=(v-1)&u){if(N.every(f=>pc(f&v)<=2))hs.add(v);if(!v)break;}}return [...hs];}function wedge(A,U){let rot=v=>(v-A+15)%15, es=U.filter(e=>!e.includes(A)).map(e=>e.map(rot).sort((a,b)=>a-b));let l=Math.max(...es.map(e=>e[0])),r=Math.min(...es.map(e=>e[1]));return {A,l:(A+l)%15,r:(A+r)%15,span:r-l};}function lineProof(r) {const N=nbs(r);const Aset=seq(n).filter(i=>N[i]);const sign=(a,b,c)=>c==a||c==b?0:((b-a+15)%15<(c-a+15)%15?1:-1),bit=s=>s<0?1:s==0?2:4;let possibles={};for(let a of Aset){let m=N[a],q=seq(n).find(i=>(m>>i&1)&&!(m>>((i+14)%15)&1)),e=q;while(m>>((e+1)%15)&1)e=(e+1)%15;let ep=(q+14)%15,eq=(e+1)%15,ear=[ep];for(let x=q;x!=eq;x=(x+1)%15)ear.push(x);ear.push(eq);let w=wedge(a,r.U),ws=[a];for(let x=w.l;;x=(x+1)%15){ws.push(x);if(x==w.r)break;}possibles[a]=pairs.map(([i,j])=>{let u=7;for(let block of [ws,ear]){let v=block.map(k=>sign(i,j,k)),t=0;if(v.includes(1))t|=4;if(v.includes(-1))t|=1;if((t==5)||v.filter(x=>!x).length>=2)t|=2;u&=t;}if(key(i,j)==key(ep,eq))u&=bit(sign(i,j,q));return u;});}let joint=[],fail=[];for(let i of Aset)for(let j of Aset)if(i<j){let ind=pairs.findIndex((e,k)=>!(possibles[i][k]&possibles[j][k]));if(ind<0){joint.push([i,j]);if(!(N[i]&N[j]))fail.push([i,j]);}}return {joint,fail}}function patterns(r,p){let N=nbs(r),v=seq(15).filter(i=>N[i]),ai=[],edges=p.joint;function run(k,S){if(k>=v.length){ai.push(S);return;}run(k+1,S);let a=v[k];if(!N.some(s=>pc(s&(S|1<<a))>2)&&v.filter(b=>S>>b&1).every(b=>edges.some(e=>key(...e)==key(a,b))))run(k+1,S|1<<a);}run(0,0);return ai;}function hull(r,fullcaps=true,actual=false){
 let U=r.U,um=new Set(U.map(e=>key(...e))),isU=(a,b)=>um.has(key(a,b)),N=nbs(r);
 let possible=pairs.filter(e=>!isU(...e)&&U.every(f=>!dis(e,f)||cross(e,f)||diag(e,f).every(g=>isU(...g))));
 let must=new Set();for(let [a,b] of U){let re=(b-a+15)%15;if(re>7)[a,b]=[b,a];if((b-a+15)%15==7){must.add(key(a,(b+1)%15));must.add(key((a+14)%15,b));}else {if((b-a+15)%15!=6)throw 'short';must.add(key((a+14)%15,(b+1)%15));}}
 for(let k of um)must.delete(k);
 let dset=new Set(possible.map(e=>key(...e)));if([...must].some(s=>!dset.has(s)))return[];
 for(let e of possible){if(!N[e[0]]&&!N[e[1]]){let [a,b]=e;if((b-a+15)%15>7)[a,b]=[b,a];if((b-a+15)%15!=7){dset.delete(key(a,b));continue;}if(must.has(key(a,b))){must.add(key(a,(b+1)%15));must.add(key((a+14)%15,b));}}}
 if([...must].some(s=>!dset.has(s)))return[];
 let q=possible.filter(e=>dset.has(key(...e)));if(q.length>=30)throw 'lim';
 let forbidden=new Set(),F=(e,f)=>[key(...e),key(...f)].sort().join('/'),tip=(u,v,e)=>seq(15).some(x=>(x-u+15)%15>0&&(x-u+15)%15<(v-u+15)%15&&e.every(y=>!isU(x,y)));
 if(fullcaps)for(let i=0;i<U.length;i++)for(let j=0;j<i;j++){if(!dis(U[i],U[j]))continue;let [a,b,c,d]=[...U[i],...U[j]].sort((a,b)=>a-b);
 if(tip(a,b,[c,d])&&tip(c,d,[a,b]))forbidden.add(F([a,d],[b,c]));
 if(tip(b,c,[a,d])&&tip(d,a,[b,c]))forbidden.add(F([a,b],[c,d]));}
 let conflict=(e,f)=>(dis(e,f)&&!cross(e,f)&&!diag(e,f).some(ab=>isU(...ab)))||forbidden.has(F(e,f)), cm=q.map(e=>q.reduce((a,f,i)=>a|(conflict(e,f)?1<<i:0),0)),M=q.reduce((a,e,i)=>a|(must.has(key(...e))?1<<i:0),0);let active=(1<<q.length)-1;
 for(let i=0;i<q.length;i++)if(M>>i&1){if(cm[i]&M)return[];active&=~cm[i];}
 let out=[];function walk(pool,selected){if(pc(pool)+pc(selected)<14)return;if(!pool){out.push(q.filter((_,i)=>selected>>i&1));return;}let b=pool&-pool;walk((pool^b)&~cm[31-Math.clz32(b)],selected|b);walk(pool^b,selected);}walk(active&~M,M);return out;}function signs(n,cb){let total=0;for(let k=1;k<=n;k++){let pos=Array(n).fill(0),neg=Array(n).fill(0);function rec(a,b,c){if(a==k&&b==n){let t=pos.slice(0,k).concat(neg.slice(k).map(v=>v+c));let gap=t.some((v,i)=>(i+1==n?2*c:t[i+1])-v>c);if(!gap){total++;cb(t,c)}return;}if(a<k){pos[a]=c;rec(a+1,b,c+1);}if(b<n){neg[b]=c;rec(a,b+1,c+1);}if(a<k&&b<n){pos[a]=neg[b]=c;rec(a+1,b+1,c+1);}}pos[0]=0;rec(1,k,1);if(k<n){neg[k]=0;rec(1,k+1,1);}}return total;}function ars(t,C,i,j){return(t[j]-t[i]+2*C)%(2*C);}
const earcache=new Map();
function near(t,C,mm){if(!earcache.has(mm)){let pts=seq(n).filter(i=>!(mm>>i&1));assert(pts.length>=2);
earcache.set(mm,pts.map((v,i)=>[v,pts[(i+1)%pts.length]]).filter(([v,w])=>(w-v+15)%15>1));}
return earcache.get(mm).some(([v,w])=>ars(t,C,v,w)>C);}
const signatures=[];signs(15,(t,c)=>{if(t.some((v,i)=>ars(t,c,i,(i+4)%15)>c))signatures.push([t,c]);});
const visit=(n,f)=>{for(let [t,c] of signatures)f(t,c);};function config(r,D){const U=r.U,N=nbs(r),MU=new Set(U.map(e=>key(...e))),MD=new Set(D.map(e=>key(...e))),rank=e=>MU.has(key(...e))?8:MD.has(key(...e))?7:6,nd=seq(n).map(i=>D.reduce((s,e)=>e.includes(i)?s|(1<<(e[0]+e[1]-i)):s,0)),tz=[],sigs=new Set();
const tpool=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let r=diag(e,f).map(rank);return rank(f)==8?Math.min(...r)>=7:Math.max(...r)==8||Math.min(...r)>=7;}));
visit(n,(t,c)=>{if(!t.some((v,i)=>ars(t,c,i,(i+4)%15)>c))return;const bad=(A,B,F)=>{let a=(B-A+15)%15,b=(F-A+15)%15,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};let ds=seq(n).filter(A=>near(t,c,N[A])&&U.every(([B,F])=>A==B||A==F||!bad(A,B,F)&&!bad(A,F,B))&&D.every(([B,F])=>A==B||A==F||(!bad(A,B,F)||MU.has(key(A,B)))&&(!bad(A,F,B)||MU.has(key(A,F)))));
for(let A of ds)for(let B of ds)if(A<B||A==B&&D.length>=15){let ss=1<<A|1<<B,ts=0;for(let H=0;H<n;H++){if(ss>>H&1||!near(t,c,N[H]|nd[H]))continue;
if([ ...U,...D].some(e=>{if(e.includes(H))return false;for(let k=0;k<2;k++){let a=e[k],b=e[1-k];if(!bad(H,a,b))continue;let l=rank([H,a]), rr=(ss>>b&1)?7:6;if(rank(e)==8&&(l<7||rr<7)||rank(e)==7&&l!=8&&(l<7||rr<7))return true;}return false;}))continue;
ts|=1<<H;}tz.push({ds:ss,ts});sigs.add(ss+'/'+ts);}
});return[tpool,[...sigs].map(e=>e.split('/').map(Number))];}function strong(r,D,T){const U=r.U,N=nbs(r),MU=new Set(U.map(e=>key(...e))),MD=new Set(D.map(e=>key(...e))),rank=e=>MU.has(key(...e))?8:MD.has(key(...e))?7:6,nd=seq(n).map(i=>D.reduce((s,e)=>e.includes(i)?s|(1<<(e[0]+e[1]-i)):s,0)),tz=[],sigs=new Set();
const tpool=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let r=diag(e,f).map(rank);return rank(f)==8?Math.min(...r)>=7:Math.max(...r)==8||Math.min(...r)>=7;}));
visit(n,(t,c)=>{if(!t.some((v,i)=>ars(t,c,i,(i+4)%15)>c))return;const bad=(A,B,F)=>{let a=(B-A+15)%15,b=(F-A+15)%15,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};let ds=seq(n).filter(A=>near(t,c,N[A])&&U.every(([B,F])=>A==B||A==F||!bad(A,B,F)&&!bad(A,F,B))&&D.every(([B,F])=>A==B||A==F||(!bad(A,B,F)||MU.has(key(A,B)))&&(!bad(A,F,B)||MU.has(key(A,F)))));
for(let A of ds)for(let B of ds)if(A<B||A==B&&D.length>=15){let ss=1<<A|1<<B,ts=0;for(let H=0;H<n;H++){if(ss>>H&1||!near(t,c,N[H]|nd[H]))continue;
if([ ...U,...D].some(e=>{if(e.includes(H))return false;for(let k=0;k<2;k++){let a=e[k],b=e[1-k];if(!bad(H,a,b))continue;let l=rank([H,a]), rr=(ss>>b&1)?7:6;if(rank(e)==8&&(l<7||rr<7)||rank(e)==7&&l!=8&&(l<7||rr<7))return true;}return false;}))continue;
ts|=1<<H;}let choices=[0];for(let st=ts;st;st=(st-1)&ts)choices.push(st);for(let st of choices){let HH=[...U.map(e=>[e,8]),...D.map(e=>[e,7]),...T.map(e=>[e,6])];let rk=(a,b)=>MU.has(key(a,b))?8:MD.has(key(a,b))?7:T.some(e=>key(...e)==key(a,b))?6:5;
 let good=true;for(let a=0;a<15&&good;a++){let ar=(ss>>a&1)?7:(st>>a&1)?6:5;if(ar<6)continue;for(let [edge,ef] of HH){if(edge.includes(a))continue;for(let z=0;z<2;z++){let b=edge[z],f=edge[1-z];if(!bad(a,b,f))continue;let A=rk(a,b),B=ss>>f&1?7:st>>f&1?6:5;if(!(Math.min(A,B)>Math.min(ar,ef)||Math.max(A,B)>Math.max(ar,ef))){good=false;break;}}if(!good)break;}}
 if(good)sigs.add(ss+'/'+st);
 }}
});return[tpool,[...sigs].map(e=>e.split('/').map(Number))];}function rank3(r,D){let U=r.U,R=new Map([...D.map(e=>[key(...e),7]),...U.map(e=>[key(...e),8])]),rank=e=>R.get(key(...e))||6;let candidates=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let v=diag(e,f).map(rank);return rank(f)==8?Math.min(...v)>=7:Math.max(...v)==8||Math.min(...v)>=7;}));
let force=new Set();for(let e of [...U,...D])for(let [u,v] of [e,[...e].reverse()]){let H=[];for(let i=u;;i=(i+1)%15){H.push(i);if(i==v)break;}if(H.some((a,i)=>H.slice(i+1).some(b=>rank([a,b])>rank(e))))continue;
for(let i=0;i<H.length;i++)for(let j=i+1;j<H.length;j++){if(i==0&&j==H.length-1)continue;let f=[H[i],H[j]];if(j-i>rank(f))return [];if(j-i==6&&rank(f)==6)force.add(key(...f));}}
let pipe=new Set(),tip=(u,v,e)=>seq(15).some(x=>(x-u+15)%15>0&&(x-u+15)%15<(v-u+15)%15&&e.every(y=>rank([x,y])<=6)),F=(e,f)=>[key(...e),key(...f)].sort().join('/');
for(let E of [D,U])for(let i=0;i<E.length;i++)for(let j=0;j<i;j++){if(!cross(E[i],E[j]))continue;let [a,b,c,d]=[...E[i],...E[j]].sort((a,b)=>a-b);
 if(tip(a,b,[c,d])&&tip(c,d,[a,b]))pipe.add(F([a,d],[b,c]));
 if(tip(b,c,[a,d])&&tip(d,a,[b,c]))pipe.add(F([a,b],[c,d]));}
let q=candidates;assert(q.length<31);let ids=new Set(q.map(e=>key(...e)));if([...force].some(s=>!ids.has(s)))return[];
let cf=(e,f)=>(dis(e,f)&&!cross(e,f)&&!diag(e,f).some(g=>rank(g)>6))||pipe.has(F(e,f));
let C=q.map(e=>q.reduce((s,f,i)=>s|(cf(e,f)?1<<i:0),0)),M=q.reduce((s,e,i)=>s|(force.has(key(...e))?1<<i:0),0),p=(1<<q.length)-1;for(let i=0;i<q.length;i++)if(M>>i&1){if(C[i]&M)return[];p&=~C[i];}return [q,C,M,p&~M];}function triple(U,D,T){
 let ds=new Set(D.map(e=>key(...e))),ts=new Set(T.map(e=>key(...e))),both=(u,v,ss)=>ss.has(key(u[0],v[1]))&&ss.has(key(u[1],v[0]));
 for(let e of U)for(let f of U)for(let g of U){if(!dis(e,f)||!dis(e,g)||!dis(f,g))continue;for(let b=0;b<8;b++){let X=[e,f,g].map((v,i)=>b>>i&1?[v[1],v[0]]:v),Q=X.map(v=>v[0]).concat(X.map(v=>v[1])),R=Q.map(v=>(v-Q[0]+15)%15);
 if(!R.every((v,i)=>i==0||v>R[i-1]))continue;if(both(X[0],X[1],ds)&&both(X[1],X[2],ds)&&both(X[0],X[2],ts))return true;}}return false;}
function fullfive(U,S){
 let nb=a=>U.filter(e=>e.includes(a)).map(e=>e[0]+e[1]-a);
 function go(P){if(P.length>=4&&!S.some(e=>e.includes(P.at(-1))&&e.includes(P.at(-4))))return false;
 if(P.length==6){let bits=P.slice().sort((a,b)=>a-b).map(i=>P.indexOf(i)%2);return bits.filter((v,i)=>v!=bits[(i+1)%6]).length===2;}
 return nb(P.at(-1)).some(x=>!P.includes(x)&&go([...P,x]));}
 return seq(15).some(x=>go([x]));}function clean7(U,S){let N=a=>U.filter(e=>e.includes(a)).map(e=>e[0]+e[1]-a), ds=new Set(S.map(e=>key(...e)));function go(P){if(P.length>=4&&!ds.has(key(P.at(-1),P.at(-4))))return false;if([2,4,6].some(k=>P.length>k&&ds.has(key(P.at(-1),P[P.length-1-k]))))return false;if(P.length==8){let bits=P.slice().sort((a,b)=>a-b).map(i=>P.indexOf(i)%2);return bits.filter((v,i)=>v!=bits[(i+1)%8]).length==2;}return N(P.at(-1)).some(x=>!P.includes(x)&&go([...P,x]));}return seq(15).some(x=>go([x]));}
function imatchK(U,count=4){function go(selected,k){if(selected.length==count)return true;for(let j=k;j<U.length;j++){let e=U[j];if(selected.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...selected,e],j+1))return true;}return false;}return go([],0);}function research(k){let det={all:0,types:0,dMasks:0,seven:0,dLeft:0,tMasks:0,ladder:0,finalMasks:0,finalTypes:0,survive:0},fin=[],surv=[];let list=trees().filter(r=>r.k==k);det.all=list.length;for(let [idx,r] of list.entries()){
let NN=nbs(r);for(let u of NN)if(u)assert.equal(seq(15).filter(i=>(u>>i&1)&&!(u>>((i+14)%15)&1)).length,1);assert(Math.max(...patterns(r,lineProof(r)).map(pc))<=2);
let Dset=hull(r);if(!Dset.length)continue;det.types++;let fct=0;for(let [di,D] of Dset.entries()){det.dMasks++;if(clean7(r.U,D)){det.seven++;continue;}det.dLeft++;assert(D.length==14||D.length==15);assert(imatchK(r.U,3));let A=rank3(r,D);if(!A.length)continue;let [q,C,M,act]=A,raw=config(r,D)[1],mx=0;for(let [da,ta] of raw)for(let [db,tb] of raw)if(pc(da)+pc(db)>=18-D.length&&pc(da&db)<=1)mx=Math.max(mx,pc(ta)+pc(tb)+1);
let need=18-mx,g=fullfive(r.U,D)&&imatchK(r.U,4);
function visit2(pool,sel){if(pc(pool)+pc(sel)<need)return;if(pool){let b=pool&-pool;visit2((pool^b)&~C[31-Math.clz32(b)],sel|b);visit2(pool^b,sel);return;}let T=q.filter((e,i)=>sel>>i&1);det.tMasks++;if(g&&triple(r.U,D,T)){det.ladder++;return;}
 fct++;det.finalMasks++;let prof=strong(r,D,T)[1],pairs=[];for(let [da,ta] of prof)for(let [db,tb] of prof)if(pc(da)+pc(db)>=18-D.length&&pc(da&db)<=1&&pc(ta)+pc(tb)+1>=18-T.length)pairs.push([da,ta,db,tb]);if(pairs.length){det.survive++;surv.push([idx,di,sel,D.length,T.length,pairs]);}}
 visit2(act,M);
}if(fct){det.finalTypes++;fin.push([idx,fct]);}}
assert.deepEqual(det,{"all":440,"types":146,"dMasks":632,"seven":181,"dLeft":451,"tMasks":174,"ladder":64,"finalMasks":110,"finalTypes":42,"survive":0});assert.equal(surv.length,0);console.log("summary",k,JSON.stringify(det));console.log("final",JSON.stringify(fin));console.log("survivors",JSON.stringify(surv));}
research(3);