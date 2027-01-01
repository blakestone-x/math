"use strict";
const fixtures=[[2,7],[3,5],[4,4],[5,4]];
for(const [q,maxm] of fixtures){
const add=(a,b)=>q===4?a^b:(a+b)%q,neg=a=>q===4?a:(q-a)%q;
const mul=(a,b)=>{if(q!==4)return a*b%q;let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&4)a^=7;}return z;};
const iv=Array(q).fill(0);for(let a=1;a<q;a++)for(let b=1;b<q;b++)if(mul(a,b)===1)iv[a]=b;
function trim(a){while(a.length&&!a[a.length-1])a.pop();return a;}
function plus(a,b){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>add(a[i]||0,b[i]||0)));}
const minus=(a,b)=>plus(a,b.map(neg)),scale=(a,c)=>trim(a.map(x=>mul(x,c)));
function times(a,b){if(!a.length||!b.length)return [];const c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=add(c[i+j],mul(a[i],b[j]));return trim(c);}
function div(a,b){let r=a.slice(),h=Array(Math.max(0,a.length-b.length+1)).fill(0);while(r.length>=b.length){let i=r.length-b.length,c=mul(r.at(-1),iv[b.at(-1)]);h[i]=c;for(let j=0;j<b.length;j++)r[i+j]=add(r[i+j],neg(mul(c,b[j])));trim(r);}return [trim(h),r];}
function exact(a,b){let [h,r]=div(a,b);if(r.length)throw Error('not exact');return h;}
function inverse(a,p){let R=p,S=a,U=[],V=[1];while(S.length){let [h,r]=div(R,S);[R,S]=[S,r];[U,V]=[V,minus(U,times(h,V))];}if(R.length!==1)throw Error('nonunit');return div(scale(U,iv[R[0]]),p)[1];}
const mon=[[[1]]],pr=[];
for(let d=1;d<=maxm;d++){mon[d]=[];for(let k=0;k<q**d;k++){let x=k,a=[];for(let i=0;i<d;i++){a.push(x%q);x=Math.floor(x/q);}a.push(1);mon[d].push(a);if(!pr.some(p=>2*(p.length-1)<=d&&!div(a,p)[1].length))pr.push(a);}}
function basis(rows){let B=new Map();for(const row of rows){let r=row.slice();while(r.length){const d=r.length-1;if(!B.has(d)){B.set(d,scale(r,iv[r[d]]));break;}const b=B.get(d),c=r[d];for(let i=0;i<=d;i++)r[i]=add(r[i]||0,neg(mul(c,b[i]||0)));trim(r);}}return [...B.values()];}
for(let m=0;m<=maxm;m++){let L=[1],parts=[];for(let p of pr){let d=p.length-1,J=Math.floor(m/d);if(!J)continue;let pp=[1],powers=[];for(let j=1;j<=J;j++){pp=times(pp,p);powers.push(pp);}L=times(L,pp);parts.push([p,d,J,m-J*d,powers]);}
const direct=mon.slice(0,m+1).flat().map(h=>exact(L,h));
let pred=[L],D=1,nonfull=0;for(const [p,d,J,s,powers] of parts){for(let j=1;j<J;j++){let z=exact(L,powers[j-1]);for(let i=0;i<d;i++)pred.push([...Array(i).fill(0),...z]);}
const W=basis(mon.slice(0,s+1).flat().map(b=>inverse(b,p))),z=exact(L,powers[J-1]);for(let a of W)pred.push(times(z,a));D+=(J-1)*d+W.length;if(W.length<d)nonfull++;}
const A=basis(direct),B=basis(pred),C=basis([...A,...B]);if(A.length!==D||B.length!==D||C.length!==D)throw Error('subspace comparison');
console.log(JSON.stringify({q,m,columns:direct.length,lcmDegree:L.length-1,predicted:D,directRank:A.length,unionRank:C.length,nonfull,defect:L.length-D}));}
}
console.log("PASS: exact direct reciprocal-span equals predicted partial-fraction subspace");
