// Reproducible exact-integer sanity check, not a proof of the classified order.
// Run with node (or any JavaScript engine supporting Set). Enumerates one
// canonical path per positive edge count and integer partitions >=3 parts.
const N=24;
const spiders=[];
for(let E=1;E<=N;E++){
 spiders.push({E,path:true,arms:[E],d:[],key:'P'+E});
 function rec(rem,max,a){
  if(!rem){if(a.length>=3){const d=[];for(const x of a){let f=d.find(t=>t[0]===x);if(f)f[1]++;else d.push([x,1]);}spiders.push({E,path:false,arms:a,d,key:a.join(',')})}return}
  for(let i=Math.min(rem,max);i>=1;i--) rec(rem-i,i,[...a,i]);
 }
 rec(E,E,[]);
}
function dominates(H,J,psd){
 if(H.key===J.key)return true;
 if(H.E<J.E)return false;
 if(H.path)return J.path&&(psd||H.E%2===0);
 if(H.d.some(([a,p])=>p%2))return false;
 const D=H.d,Q=J.d;
 if(D.length===1){
  let [l,w]=D[0];
  if(J.path)return J.E<=2*l;
  if(Q.length===1)return Q[0][0]===l&&Q[0][1]<=w;
  if(Q.length===2){let a=Q.find(x=>x[0]===l),b=Q.find(x=>x[0]!==l);return !!a&&b[0]<l&&b[1]===1&&a[1]>=2&&2*a[1]<=w}
  return false;
 }
 if(D.length===2){
  let [[a,p],[b,q]]=D,r=a+b;
  if(J.path)return (psd||r%2===0)?p>=q&&J.E<=r:p===q&&J.E===r;
  let A=Q.find(x=>x[0]===a),B=Q.find(x=>x[0]===b);
  if(!A||!B)return false;
  let alpha=A[1],beta=B[1],diff=beta*p-alpha*q;
  if(Q.length===2){if(diff===0)return alpha<=p;return (psd||r%2===0)&&p>=q&&diff>0&&2*alpha+diff<=2*p;}
  if(Q.length===3){let C=Q.find(x=>x[0]!==a&&x[0]!==b);return C[1]===1&&2*C[0]<=r&&(psd||r%2===0)&&p>=q&&diff>=0&&2*alpha+diff<=p}
  return false;
 }
 if(J.path||D.length!==Q.length)return false;
 for(let i=0;i<D.length;i++)if(D[i][0]!==Q[i][0]||D[i][1]*J.E!==Q[i][1]*H.E)return false;
 return true;
}
function degrees(H){if(H.path)return [[1,2],[2,H.E-1]];return [[1,H.arms.length],[2,H.E-H.arms.length],[H.arms.length,1]]}
const deg=spiders.map(degrees);
function rankGate(i,j){
 const H=spiders[i],J=spiders[j],D=deg[i],Q=deg[j];
 for(let k=1;k<=Math.max(H.arms.length,J.arms.length,2);k++){
  let a=D.reduce((s,[d,n])=>s+n*Math.max(0,d-k),0),b=Q.reduce((s,[d,n])=>s+n*Math.max(0,d-k),0);
  if(a*J.E<b*H.E)return 'stoploss '+k;
 }
 for(let k=1;k<=Math.max(H.arms.length,J.arms.length,2);k+=2){
  let a=D.reduce((s,[d,n])=>s+(d===k?n:0),0),b=Q.reduce((s,[d,n])=>s+(d===k?n:0),0);
  if(a*J.E>b*H.E)return 'odd '+k;
 }
 return '';
}
const results={N,types:spiders.length};
for(let psd of [false,true]){
 let out=spiders.map(()=>new Set()),pairCount=0,violations=[];
 for(let i=0;i<spiders.length;i++)for(let j=0;j<spiders.length;j++){
  if(!dominates(spiders[i],spiders[j],psd))continue;
  out[i].add(j);pairCount++;
  let err=rankGate(i,j);if(err)violations.push([spiders[i].key,spiders[j].key,err]);
 }
 let triples=0,transfail=[];
 for(let i=0;i<out.length;i++)for(let j of out[i])for(let k of out[j]){
  triples++;if(!out[i].has(k))transfail.push([spiders[i].key,spiders[j].key,spiders[k].key]);
 }
 results[psd?'psd':'signed']={pairCount,violations:violations.length,triples,transfail:transfail.length};
}
console.log(JSON.stringify(results,null,2));
// Expected: types 7193, signed pairCount 8214, triples 11040;
// PSD pairCount 8682, triples 14732; all violation and transfail counts 0.
// Integers here are far below Number's exact integer bound.
