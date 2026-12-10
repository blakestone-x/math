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
function info(mask){const deg=Array(15).fill(0),rep=Array.from({length:15},(_,i)=>i);function root(i){while(i!=rep[i])i=rep[i];return i;}for(let p=mask;p;p&=p-1){let e=edges[31-Math.clz32(p&-p)],a=root(e[0]),b=root(e[1]);if(a==b)return;rep[a]=b;deg[e[0]]++;deg[e[1]]++;}return deg.filter(v=>v).length-8;}
function canon(mask){
 return Math.min(...maps.map(m=>{
  let ans=0;for(let p=mask;p;p&=p-1)ans|=1<<m[31-Math.clz32(p&-p)];
  return ans;
 }));
}
const byType=new Map();let labelled=0;
function record(mask){let k=info(mask);if(!(k>=1))return;let q=canon(mask);if(!byType.has(q))byType.set(q,{k,U:edges.filter((e,i)=>q>>i&1).map(e=>e.slice().sort((a,b)=>a-b)),orbit:0});byType.get(q).orbit++;}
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
 const left=8-size(needed);if(left<0)continue;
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
const signatures=[],allS=[];signs(15,(t,c)=>{allS.push([t,c]);if(t.some((v,i)=>[1,2,3,4,5].some(j=>ars(t,c,i,(i+j)%15)>c)))signatures.push([t,c]);});
const visit=(n,f,zero)=>{for(let [t,c] of zero?allS:signatures)f(t,c);};const eidx=new Map();function esigs(mask){if(!eidx.has(mask))eidx.set(mask,allS.map(([t,c],i)=>near(t,c,mask)?i:-1).filter(i=>i>=0));return eidx.get(mask);}
const geometryCache=new WeakMap();function baseByType(r){if(geometryCache.has(r))return geometryCache.get(r);
 let N=nbs(r),u=r.U,M=new Map();for(let a=0;a<n;a++)for(let i of esigs(N[a])){let [t,c]=allS[i];let bad=(A,B,F)=>{let a=(B-A+15)%15,b=(F-A+15)%15,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};if(!u.every(([B,F])=>a==B||a==F||!bad(a,B,F)&&!bad(a,F,B)))continue;if(!M.has(i))M.set(i,[]);M.get(i).push(a);}geometryCache.set(r,M);return M;}
function visited(r,D,nd,cb){let m=baseByType(r),v=new Set();for(let [i,ds] of m)if(D.length>=15||ds.length>=2)v.add(i);
 if(D.length>=16){let N=nbs(r);v.add(0);for(let i=0;i<n;i++)for(let j of esigs(N[i]|nd[i]))v.add(j);}for(let i of v){let [t,c]=allS[i];cb(t,c,m.get(i)||[]);}}
function config(r,D){const U=r.U,N=nbs(r),MU=new Set(U.map(e=>key(...e))),MD=new Set(D.map(e=>key(...e))),rank=e=>MU.has(key(...e))?8:MD.has(key(...e))?7:6,nd=seq(n).map(i=>D.reduce((s,e)=>e.includes(i)?s|(1<<(e[0]+e[1]-i)):s,0)),tz=[],sigs=new Set();
const tpool=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let r=diag(e,f).map(rank);return rank(f)==8?Math.min(...r)>=7:Math.max(...r)==8||Math.min(...r)>=7;}));
visited(r,D,nd,(t,c,baseDs)=>{const bad=(A,B,F)=>{let a=(B-A+15)%15,b=(F-A+15)%15,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};let ds=baseDs.filter(A=>D.every(([B,F])=>A==B||A==F||(!bad(A,B,F)||MU.has(key(A,B)))&&(!bad(A,F,B)||MU.has(key(A,F)))));
let dd=D.length>=16?[0]:[];for(let A of ds)for(let B of ds)if(A<B||A==B&&D.length>=15)dd.push(1<<A|1<<B);for(let ss of dd){let ts=0;for(let H=0;H<n;H++){if(ss>>H&1||!near(t,c,N[H]|nd[H]))continue;
if([ ...U,...D].some(e=>{if(e.includes(H))return false;for(let k=0;k<2;k++){let a=e[k],b=e[1-k];if(!bad(H,a,b))continue;let l=rank([H,a]), rr=(ss>>b&1)?7:6;if(rank(e)==8&&(l<7||rr<7)||rank(e)==7&&l!=8&&(l<7||rr<7))return true;}return false;}))continue;
ts|=1<<H;}tz.push({ds:ss,ts});sigs.add(ss+'/'+ts);}
});return[tpool,[...sigs].map(e=>e.split('/').map(Number))];}function strong(r,D,T,keep=null){const U=r.U,N=nbs(r),MU=new Set(U.map(e=>key(...e))),MD=new Set(D.map(e=>key(...e))),rank=e=>MU.has(key(...e))?8:MD.has(key(...e))?7:6,nd=seq(n).map(i=>D.reduce((s,e)=>e.includes(i)?s|(1<<(e[0]+e[1]-i)):s,0)),tz=[],sigs=new Set();
const tpool=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let r=diag(e,f).map(rank);return rank(f)==8?Math.min(...r)>=7:Math.max(...r)==8||Math.min(...r)>=7;}));
visited(r,D,nd,(t,c,baseDs)=>{const bad=(A,B,F)=>{let a=(B-A+15)%15,b=(F-A+15)%15,v=ars(t,c,A,B);return v!=c&&((a<b)!=(v<c))};let ds=baseDs.filter(A=>D.every(([B,F])=>A==B||A==F||(!bad(A,B,F)||MU.has(key(A,B)))&&(!bad(A,F,B)||MU.has(key(A,F)))));
let dd=D.length>=16?[0]:[];for(let A of ds)for(let B of ds)if(A<B||A==B&&D.length>=15)dd.push(1<<A|1<<B);for(let ss of dd){let ts=0;for(let H=0;H<n;H++){if(ss>>H&1||!near(t,c,N[H]|nd[H]))continue;
if([ ...U,...D].some(e=>{if(e.includes(H))return false;for(let k=0;k<2;k++){let a=e[k],b=e[1-k];if(!bad(H,a,b))continue;let l=rank([H,a]), rr=(ss>>b&1)?7:6;if(rank(e)==8&&(l<7||rr<7)||rank(e)==7&&l!=8&&(l<7||rr<7))return true;}return false;}))continue;
ts|=1<<H;}let choices=[0];for(let st=ts;st;st=(st-1)&ts)choices.push(st);for(let st of choices){let HH=[...U.map(e=>[e,8]),...D.map(e=>[e,7]),...T.map(e=>[e,6])];let rk=(a,b)=>MU.has(key(a,b))?8:MD.has(key(a,b))?7:T.some(e=>key(...e)==key(a,b))?6:5;
 let good=true;for(let a=0;a<15&&good;a++){let ar=(ss>>a&1)?7:(st>>a&1)?6:5;if(ar<6)continue;for(let [edge,ef] of HH){if(edge.includes(a))continue;for(let z=0;z<2;z++){let b=edge[z],f=edge[1-z];if(!bad(a,b,f))continue;let A=rk(a,b),B=ss>>f&1?7:st>>f&1?6:5;if(!(Math.min(A,B)>Math.min(ar,ef)||Math.max(A,B)>Math.max(ar,ef))){good=false;break;}}if(!good)break;}}
 if(good){let key=ss+'/'+st;sigs.add(key);if(keep){if(!keep.has(key))keep.set(key,[]);keep.get(key).push([t,c]);}}
 }}
});return[tpool,[...sigs].map(e=>e.split('/').map(Number))];}function rank3(r,D){let U=r.U,R=new Map([...D.map(e=>[key(...e),7]),...U.map(e=>[key(...e),8])]),rank=e=>R.get(key(...e))||6;let candidates=pairs.filter(e=>rank(e)==6&&[...U,...D].every(f=>{if(!dis(e,f)||cross(e,f))return true;let v=diag(e,f).map(rank);return rank(f)==8?Math.min(...v)>=7:Math.max(...v)==8||Math.min(...v)>=7;}));
let force=new Set();for(let e of [...U,...D])for(let [u,v] of [e,[...e].reverse()]){let H=[];for(let i=u;;i=(i+1)%15){H.push(i);if(i==v)break;}if(H.some((a,i)=>H.slice(i+1).some(b=>rank([a,b])>rank(e))))continue;
for(let i=0;i<H.length;i++)for(let j=i+1;j<H.length;j++){if(i==0&&j==H.length-1)continue;let f=[H[i],H[j]];if(j-i>rank(f))return [];if(j-i==6&&rank(f)==6)force.add(key(...f));}}
let pipe=new Set(),tip=(u,v,e)=>seq(15).some(x=>(x-u+15)%15>0&&(x-u+15)%15<(v-u+15)%15&&e.every(y=>rank([x,y])<=6)),F=(e,f)=>[key(...e),key(...f)].sort().join('/');
for(let E of [D,U])for(let i=0;i<E.length;i++)for(let j=0;j<i;j++){if(!cross(E[i],E[j]))continue;let [a,b,c,d]=[...E[i],...E[j]].sort((a,b)=>a-b);
 if(tip(a,b,[c,d])&&tip(c,d,[a,b]))pipe.add(F([a,d],[b,c]));
 if(tip(b,c,[a,d])&&tip(d,a,[b,c]))pipe.add(F([a,b],[c,d]));}
let q=candidates;assert(q.length<30);let ids=new Set(q.map(e=>key(...e)));if([...force].some(s=>!ids.has(s)))return[];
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
function imatchK(U,count=4){function go(selected,k){if(selected.length==count)return true;for(let j=k;j<U.length;j++){let e=U[j];if(selected.every(f=>dis(e,f)&&!U.some(w=>w.some(x=>e.includes(x))&&w.some(x=>f.includes(x))))&&go([...selected,e],j+1))return true;}return false;}return go([],0);}function bis(a,b){let s=a.map((x,i)=>x>b[i]?1:x<b[i]?-1:x>=6?0:null),zz=seq(n).filter(i=>s[i]===0),nonnul=s.filter(x=>x===1||x===-1);if(zz.length>=3)return false;
if(zz.length===2){let [u,v]=zz;return [1,-1].some(sg=>s.every((d,i)=>d!==1&&d!==-1||d===((i>u&&i<v)?sg:-sg)));}
if(zz.length===1){let j=zz[0],ss=seq(n).map(i=>s[(i+j+1)%n]).filter(x=>x===1||x===-1);return ss.filter((x,i)=>i>0&&x!==ss[i-1]).length<=1;}
return nonnul.filter((x,i)=>x!==nonnul[(i+1)%nonnul.length]).length<=2;}
function goodPair(U,D,T,keep,ds1,ts1,ds2,ts2){let R=(ds,ts)=>seq(n).map(i=>ds>>i&1?7:ts>>i&1?6:5),a=R(ds1,ts1),b=R(ds2,ts2);if(!bis(a,b))return [];
let x=keep.get(ds1+'/'+ts1),y=keep.get(ds2+'/'+ts2),res=[];let ang=(t,c,i,j)=>Math.sign(c-ars(t,c,i,j));let rk=(i,j)=>U.some(e=>key(...e)==key(i,j))?8:D.some(e=>key(...e)==key(i,j))?7:T.some(e=>key(...e)==key(i,j))?6:5;
for(let m of [5,6]){if(T.length+pc(ts1)+pc(ts2)+(m==6)<18)continue;
let no= pairs.filter(([i,j])=>{let r=rk(i,j);return [[a[i],b[j]],[a[j],b[i]]].some(([l,f])=>Math.min(l,f)>=6&&Math.min(r,m)<=Math.min(l,f)&&Math.max(r,m)<=Math.max(l,f));});
let found=false;for(let [t,c] of x){if(m==6&&!near(t,c,ds2))continue;for(let [s,d] of y){if(m==6&&!near(s,d,ds1))continue;if(no.some(([i,j])=>ang(t,c,i,j)*ang(s,d,i,j)<0))continue;found=true;break;}if(found)break;}if(found)res.push(m);}return res;}const dc=new WeakMap();function directions(t,c){if(dc.has(t))return dc.get(t);let s=new Set();for(let h=0;h<4*c;h++){let u=0,v=0;for(let i=0;i<15;i++){let a=(2*t[i]-h+4*c)%(4*c);if(a>0&&a<2*c)u|=1<<i;if(a>2*c)v|=1<<i;}s.add(u+32768*v);}dc.set(t,s);return s;}
function rankfour(ori,rr){
const E=[];for(let i=0;i<17;i++)for(let j=i+1;j<17;j++)E.push([i,j]);
let cw=(a,b,c,d)=>ori(a,b,c)*ori(a,b,d)<0&&ori(c,d,a)*ori(c,d,b)<0;
let variants=(a,b,c,d)=>[[[a,c],[b,d]],[[a,d],[b,c]]];
let candidates=E.filter(([a,b])=>rr[a][b]==5&&!E.some(([c,d])=>rr[c][d]>=6&&[a,b].every(x=>x!=c&&x!=d)&&variants(a,b,c,d).some(([[i,j],[k,l]])=>cw(i,j,k,l)&&Math.min(rr[i][j],rr[k][l])<=5&&Math.max(rr[i][j],rr[k][l])<=rr[c][d])));
function lies(z,S){for(let ii=0;ii<S.length;ii++)for(let jj=ii+1;jj<S.length;jj++)for(let kk=jj+1;kk<S.length;kk++){let i=S[ii],j=S[jj],k=S[kk],v=ori(i,j,k);if(v&&ori(i,j,z)*v>=0&&ori(j,k,z)*v>=0&&ori(k,i,z)*v>=0)return true;}return false;}
candidates=candidates.filter(([a,b])=>[[a,b],[b,a]].every(([u,v])=>v<15||!lies(v,seq(17).filter(i=>i!=v&&rr[u][i]<=5))));
let conflict=(e,f)=>e.every(i=>!f.includes(i))&&variants(...e,...f).some(([[i,j],[k,l]])=>cw(i,j,k,l)&&Math.max(rr[i][j],rr[k][l])<=5);
let size=candidates.length,full=(1n<<BigInt(size))-1n,B=candidates.map((e,i)=>1n<<BigInt(i)),blk=candidates.map(e=>candidates.reduce((w,f,j)=>conflict(e,f)?w|B[j]:w,0n));
function count(p){let n=0;for(;p;p&=p-1n)n++;return n;}function rec(pool,need){if(need===0)return true;while(count(pool)>=need){let op=pool&-pool,i=B.indexOf(op);pool^=op;if(rec(pool&~blk[i],need-1))return true;}return false;}return [size,rec(full,18)];}
function paired(U,D,T,keep,da,ta,db,tb,m){let rr=Array.from({length:17},()=>Array(17).fill(5));let set=(i,j,n)=>rr[i][j]=rr[j][i]=n;for(let [n,es] of [[8,U],[7,D],[6,T]])for(let [i,j] of es)set(i,j,n);for(let [z,ds,ts] of [[15,da,ta],[16,db,tb]])for(let i=0;i<15;i++)set(z,i,ds>>i&1?7:ts>>i&1?6:5);set(15,16,m);for(let i=0;i<17;i++)set(i,i,0);
let opp=(ii,x,jj,y)=>Math.min(x,y)>=6&&Math.min(ii,jj)<=Math.min(x,y)&&Math.max(ii,jj)<=Math.max(x,y);
let tests=[];for(let [a,b] of pairs)for(let [i,j,k,l] of [[a,b,15,16],[a,15,b,16],[a,16,b,15]]){if(opp(rr[i][j],rr[i][k],rr[k][l],rr[j][l])||opp(rr[i][j],rr[i][l],rr[k][l],rr[j][k]))tests.push([i,j,k,l]);}
for(let [t,c] of keep.get(da+'/'+ta)){if(m==6&&!near(t,c,db))continue;for(let [s,e] of keep.get(db+'/'+tb)){if(m==6&&!near(s,e,da))continue;let E=directions(s,e);for(let v of directions(t,c)){let po=v%32768,ne=v>>15;if(!E.has(ne+32768*po))continue;
function orient(a,b,c0){let v=[a,b,c0],sg=1;for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)if(v[i]>v[j])sg=-sg;v.sort((a,b)=>a-b);if(v[0]==v[1]||v[1]==v[2])return 0;if(v[2]<15)return sg;if(v[1]<15){let [dt,n]=v[2]===15?[t,c]:[s,e];return sg*Math.sign(n-ars(dt,n,v[0],v[1]));}let i=v[0];return sg*((po>>i&1)-(ne>>i&1));}
if(tests.some(([i,j,k,l])=>orient(i,j,k)*orient(i,j,l)<0&&orient(k,l,i)*orient(k,l,j)<0))continue;
let fail=false;for(let z of [15,16]){let w=31-z;for(let h=0;h<17;h++){let rank=rr[z][h];if(rank<6||h===z||rr[w][h]>rank)continue;for(let [i,j] of pairs){if(rr[h][i]>rank||rr[h][j]>rank)continue;let a=orient(i,j,w);if(a&&orient(i,j,z)*a>=0&&orient(j,w,z)*a>=0&&orient(w,i,z)*a>=0){fail=true;break;}}if(fail)break;}if(fail)break;}if(!fail&&rankfour(orient,rr)[1])return true;}}}return false;}function research(k){let det={all:0,types:0,dMasks:0,seven:0,dLeft:0,tMasks:0,ladder:0,finalMasks:0,finalTypes:0,survive:0},fin=[],surv=[];let list=trees().filter(r=>r.k==k);det.all=list.length;for(let [idx,r] of list.entries()){
let NN=nbs(r);for(let u of NN)if(u)assert.equal(seq(15).filter(i=>(u>>i&1)&&!(u>>((i+14)%15)&1)).length,1);assert(Math.max(...patterns(r,lineProof(r)).map(pc))<=2);
let Dset=hull(r);if(!Dset.length)continue;det.types++;let fct=0;for(let [di,D] of Dset.entries()){det.dMasks++;if(clean7(r.U,D)){det.seven++;continue;}det.dLeft++;assert(D.length>=14&&D.length<=18);let maxshared=imatchK(r.U,3)?1:2;let A=rank3(r,D);if(!A.length)continue;let [q,C,M,act]=A,raw=config(r,D)[1],mx=0;for(let [da,ta] of raw)for(let [db,tb] of raw)if(pc(da)+pc(db)>=18-D.length&&pc(da&db)<=maxshared)mx=Math.max(mx,pc(ta)+pc(tb)+1);
let need=18-mx,g=fullfive(r.U,D)&&imatchK(r.U,4);
function visit2(pool,sel){if(pc(pool)+pc(sel)<need)return;if(pool){let b=pool&-pool;visit2((pool^b)&~C[31-Math.clz32(b)],sel|b);visit2(pool^b,sel);return;}let T=q.filter((e,i)=>sel>>i&1);det.tMasks++;if(g&&triple(r.U,D,T)){det.ladder++;return;}
 fct++;det.finalMasks++;let keep=new Map(),prof=strong(r,D,T,keep)[1],pairs=[];for(let [da,ta] of prof)for(let [db,tb] of prof)if(pc(da)+pc(db)>=18-D.length&&pc(da&db)<=maxshared&&pc(ta)+pc(tb)+1>=18-T.length){if(da>db||da===db&&ta>tb)continue;if(!(da|ta)||!(db|tb)){pairs.push([[da,ta,db,tb],["zero"]]);continue;}let vals=goodPair(r.U,D,T,keep,da,ta,db,tb).filter(m=>paired(r.U,D,T,keep,da,ta,db,tb,m));if(vals.length)pairs.push([[da,ta,db,tb],vals]);}if(pairs.length){det.survive++;surv.push([idx,di,sel,D.length,T.length,pairs]);}}
 visit2(act,M);
}if(fct){det.finalTypes++;fin.push([idx,fct]);}}
assert.deepEqual(det,[{"all":12,"types":4,"dMasks":503,"seven":227,"dLeft":276,"tMasks":4,"ladder":0,"finalMasks":4,"finalTypes":3,"survive":0},{"all":111,"types":66,"dMasks":7567,"seven":1546,"dLeft":6021,"tMasks":121,"ladder":0,"finalMasks":121,"finalTypes":34,"survive":0},{"all":285,"types":229,"dMasks":11135,"seven":0,"dLeft":11135,"tMasks":1822,"ladder":12,"finalMasks":1810,"finalTypes":143,"survive":0},{"all":270,"types":241,"dMasks":5561,"seven":0,"dLeft":5561,"tMasks":4434,"ladder":256,"finalMasks":4178,"finalTypes":124,"survive":0},{"all":102,"types":96,"dMasks":867,"seven":0,"dLeft":867,"tMasks":497,"ladder":0,"finalMasks":497,"finalTypes":84,"survive":0},{"all":15,"types":15,"dMasks":60,"seven":0,"dLeft":60,"tMasks":291,"ladder":0,"finalMasks":291,"finalTypes":6,"survive":0},{"all":1,"types":1,"dMasks":1,"seven":0,"dLeft":1,"tMasks":7,"ladder":0,"finalMasks":7,"finalTypes":1,"survive":0}][k-1]);console.log("summary",k,JSON.stringify(det));console.log("final",JSON.stringify(fin));console.log("survivors",JSON.stringify(surv));}
const batches=process.argv[2]?[Number(process.argv[2])]:[1,2,3,4,5,6,7];for(let k of batches){assert(Number.isInteger(k)&&k>=1&&k<=7);research(k);}