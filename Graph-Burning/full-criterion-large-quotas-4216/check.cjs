'use strict';
const A=(b)=>{if(!b)throw Error('assert')};
const S=x=>x.reduce((s,v)=>s+v,0), tri=n=>n*(n+1)/2;
let seed=192328,N=0,tiny=0,geometry=0,depth=0;
const R=n=>((seed=Math.imul(seed,1664525)+1013904223|0)>>>8)%n;
function sums(v,k){let arr=Array.from({length:k+1},()=>new Set());arr[0].add(0);let j=0;
 for(const v0 of v){for(let p=Math.min(++j,k);p>=1;p--)for(const s of arr[p-1])arr[p].add(s+v0);}return arr[k];
}
// All tiny-defect decisions on randomly holey intervals against exact global DP.
for(let trial=0;trial<300;trial++){
 let n=12+R(56),v=Array.from({length:n},(_,i)=>i+1);for(let h=0,L=R(6);h<L;h++)v.splice(R(v.length),1);
 let k=2+R(v.length-3),l=S(v.slice(0,k)),global=sums(v,k);
 for(let d=0;d<=12;d++){
  let w=Math.min(k,d),f=v.slice(0,k-w),win=v.slice(k-w,k+d);A(global.has(l+d)===sums(win,w).has(l+d-S(f)));tiny++;
 }
}
// Several independent rank windows, arbitrary holes and sorted-block tests.
// Actual edited pools give layer sums; verifier does not replay 4213.
for(let trial=0;trial<220;trial++){
 let r=2+R(4),w=2+R(12),len=6*w+3,n=r*len+R(20),v=Array.from({length:n},(_,i)=>i+1);
 for(let h=0,L=R(9);h<L;h++)v.splice(R(v.length),1);
 let k=[0,...Array.from({length:r-1},(_,i)=>len*(i+1)),v.length];
 let blocks=k.slice(1).map((a,j)=>v.slice(k[j],a)),delta=Array(r+1).fill(0);
 for(let j=1;j<r;j++){
  const lo=blocks[j-1].splice(-w),hi=blocks[j].splice(0,w),U=lo.concat(hi);
  for(let i=U.length-1;i>0;i--){let p=R(i+1);[U[i],U[p]]=[U[p],U[i]]}
  delta[j]=S(U.slice(0,w))-S(lo);A(delta[j]>=0);
  blocks[j-1].push(...U.slice(0,w));blocks[j].unshift(...U.slice(w));
 }
 let total=0,all=[];
 blocks.forEach((b,j)=>{
  b.sort((x,y)=>x-y);total+=S(b);A(total===S(v.slice(0,k[j+1]))+delta[j+1]);all.push(...b);
  A(b.length===k[j+1]-k[j]&&b.at(-1)-b[0]+1-b.length<=2*w+n-v.length);
  let acc=0,pr=0;for(let i=0;i<b.length;i++){acc+=b[i];pr+=v[k[j]+i];A(acc-pr<=delta[j+1]);geometry++}
 });
 A(all.sort((x,y)=>x-y).every((x,i)=>x===v[i]));N++;
}
// Consecutive window central-fill when no holes, all deficits 0..w².
for(let w=2;w<=53;w++){let Q=sums(Array.from({length:2*w},(_,i)=>i+1),w);
 for(let d=0;d<=w*w;d++){A(Q.has(tri(w)+d));depth++}}
// A family with zero limiting slack and positive linear actual slack.
for(let n=24;n<24000;n+=24){
 let p=[n/6,n/6,n/6+1,n/2-1],s=n*(n+1)/8;
 for(let i=1;i<4;i++){let q=S(p.slice(0,i));A(q*(2*n-q+1)/2>=i*s);}
 A(s-tri(p[3])===3*n/8);
}
console.log({N,tiny,geometry,depth});
