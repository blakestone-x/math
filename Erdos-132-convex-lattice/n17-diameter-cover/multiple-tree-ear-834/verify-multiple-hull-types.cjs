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
 let dset=new Set(possible.map(e=>key(...e)));if([...must].some(s=>!dset.has(s)))return[-1];
 for(let e of possible){if(!N[e[0]]&&!N[e[1]]){let [a,b]=e;if((b-a+15)%15>7)[a,b]=[b,a];if((b-a+15)%15!=7){dset.delete(key(a,b));continue;}if(must.has(key(a,b))){must.add(key(a,(b+1)%15));must.add(key((a+14)%15,b));}}}
 if([...must].some(s=>!dset.has(s)))return[-1];
 let q=possible.filter(e=>dset.has(key(...e)));if(q.length>=30)throw 'lim';
 let forbidden=new Set(),F=(e,f)=>[key(...e),key(...f)].sort().join('/'),tip=(u,v,e)=>seq(15).some(x=>(x-u+15)%15>0&&(x-u+15)%15<(v-u+15)%15&&e.every(y=>!isU(x,y)));
 if(fullcaps)for(let i=0;i<U.length;i++)for(let j=0;j<i;j++){if(!dis(U[i],U[j]))continue;let [a,b,c,d]=[...U[i],...U[j]].sort((a,b)=>a-b);
 if(tip(a,b,[c,d])&&tip(c,d,[a,b]))forbidden.add(F([a,d],[b,c]));
 if(tip(b,c,[a,d])&&tip(d,a,[b,c]))forbidden.add(F([a,b],[c,d]));}
 let conflict=(e,f)=>(dis(e,f)&&!cross(e,f)&&!diag(e,f).some(ab=>isU(...ab)))||forbidden.has(F(e,f)), cm=q.map(e=>q.reduce((a,f,i)=>a|(conflict(e,f)?1<<i:0),0)),M=q.reduce((a,e,i)=>a|(must.has(key(...e))?1<<i:0),0);let active=(1<<q.length)-1;
 for(let i=0;i<q.length;i++)if(M>>i&1){if(cm[i]&M)return[-1];active&=~cm[i];}
 let mx=0;function walk(pool,s){if(pc(pool)+s<=mx)return;if(!pool){mx=s;return;}let b=pool&-pool;walk((pool^b)&~cm[31-Math.clz32(b)],s+1);walk(pool^b,s);}walk(active&~M,pc(M));return[mx,pc(M),q.length];}
let T=trees(),summary={};for(let r of T){
 let N=nbs(r);for(let q of N)if(q)assert.equal(seq(15).filter(i=>(q>>i&1)&&!(q>>((i+14)%15)&1)).length,1);
 let L=lineProof(r),pat=patterns(r,L);assert(Math.max(...pat.map(pc))<=2);
 let k=r.k,upper=hull(r)[0];if(!summary[k])summary[k]={types:0,labelled:0,upper:{},left:0};let j=summary[k];j.types++;j.labelled+=r.orbit;j.upper[upper]=(j.upper[upper]||0)+1;if(upper>=14){j.left++;if(k==5){console.log("k5",JSON.stringify(r.U));}}
}for(let k of [2,3,4,5])console.log(k,JSON.stringify(summary[k]));
assert.deepEqual([2,3,4,5].map(k=>summary[k].left),[70,146,46,1]);