// Exact random small-instance comparison of full and compressed hierarchy.
// Node.js, no dependencies. Uses rational BigInt Gaussian elimination and
// enumerates independent active supports to check the min-norm QP and dual union.
console.log((function(){
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b===0n)throw Error("div");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
const z=Q(0),o=Q(1),add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),cmp=(a,b)=>{const x=a[0]*b[1]-b[0]*a[1];return x<0n?-1:x>0n?1:0};
const dot=(a,b)=>a.reduce((s,x,i)=>add(s,mul(x,b[i])),z);
const va=(a,b)=>a.map((x,i)=>add(x,b[i])),vs=(a,b)=>a.map((x,i)=>sub(x,b[i])),sc=(a,x)=>a.map(y=>mul(y,x)),key=a=>a.map(x=>x.join("/")).join(","),zero=a=>a.every(x=>x[0]===0n);
function solve(a,b){let n=a.length,m=a.map((r,i)=>[...r,b[i]]);for(let j=0;j<n;j++){let i=m.findIndex((r,i)=>i>=j&&r[j][0]!==0n);if(i<0)return null;[m[i],m[j]]=[m[j],m[i]];let p=m[j][j];m[j]=m[j].map(x=>div(x,p));for(let i=0;i<n;i++)if(i!==j&&m[i][j][0]){let t=m[i][j];m[i]=m[i].map((x,k)=>sub(x,mul(t,m[j][k])))}}return m.map(r=>r[n])}
const gram=V=>V.map(x=>V.map(y=>dot(x,y)));
function project(U,v){if(!U.length)return v;let c=solve(gram(U),U.map(u=>dot(u,v)));if(!c)throw Error("basis");return U.reduce((a,u,i)=>vs(a,sc(u,c[i])),v)}
function span(V){let U=[];for(let v of V)if(!zero(project(U,v)))U.push(v);return U}
function* subsets(n,k,start=0,p=[]){if(!k){yield p;return}for(let i=start;i<=n-k;i++)yield* subsets(n,k-1,i+1,[...p,i])}
function uniq(V){return [...new Map(V.map(v=>[key(v),v])).values()]}
function qp(B,d){for(let k=1;k<=Math.min(d,B.length);k++)for(let ids of subsets(B.length,k)){let C=ids.map(i=>B[i]),l=solve(gram(C),C.map(()=>o));if(!l||l.some(x=>cmp(x,z)<0))continue;let w=C.reduce((v,c,i)=>va(v,sc(c,l[i])),Array(d).fill(z));if(B.every(b=>cmp(dot(b,w),o)>=0))return w;}throw Error("no QP");}
function retained(B,w,d){let K=new Set();for(let k=1;k<=Math.min(d,B.length);k++)for(let ids of subsets(B.length,k)){let C=ids.map(i=>B[i]),l=solve(gram(C),C.map(c=>dot(c,w)));if(!l||l.some(x=>cmp(x,z)<0))continue;let ww=C.reduce((v,c,i)=>va(v,sc(c,l[i])),Array(d).fill(z));if(key(w)!==key(ww))continue;ids.forEach((id,i)=>{if(cmp(l[i],z)>0)K.add(id)})}return K;}
function hierarchy(E,V,d){let U=span(E),stages=[];V=uniq(V.map(x=>project(U,x)));while(V.length){if(V.some(zero))throw Error("zero active");let w=qp(V,d),A=V.filter(v=>cmp(dot(v,w),o)===0),K=retained(A,w,d),ks=A.filter((_,i)=>K.has(i));if(!ks.length)throw Error("no retained");stages.push([key(w),A.map(key).sort(),ks.map(key).sort()]);U=span([...U,...ks]);V=uniq(A.filter((_,i)=>!K.has(i)).map(v=>project(U,v)));if(stages.length>d)throw Error("depth");}return stages;}
let state=20270102;function rng(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
let cases=0,nontrivial=0,deep=0,nonvertex=0,repeats=0,basisLabels=0;
for(let c=0;c<300;c++){let d=2+rng(2),m=3+rng(3),r=1+rng(m-1),bases=[...subsets(m,r)];if(c%3===0&&m>3){let a=1+rng(m-1),s=Math.max(0,r-(m-a)),t=Math.min(a,r);let need=s+rng(t-s+1);bases=bases.filter(B=>B.filter(i=>i<a).length===need)}
let columns=Array.from({length:m},()=>Array.from({length:d},()=>Q(rng(7)-3))),offset=Array.from({length:d},()=>Q(rng(5)-2));let pts=bases.map(B=>B.reduce((p,i)=>va(p,columns[i]),offset));let v=Array.from({length:d},()=>Q(c%3===1?0:rng(5)-2)),h=Array.from({length:d},()=>Q(rng(5)-2));let max=pts.map(p=>dot(v,p)).reduce((a,b)=>cmp(a,b)>0?a:b),G=pts.map((p,i)=>cmp(dot(v,p),max)===0?i:-1).filter(i=>i>=0),max2=G.map(i=>dot(h,pts[i])).reduce((a,b)=>cmp(a,b)>0?a:b),F=G.filter(i=>cmp(dot(h,pts[i]),max2)===0),A=F[0],p=pts[A],Fset=new Set(F),Gset=new Set(G),E=span(F.map(i=>vs(p,pts[i]))),full=G.filter(i=>!Fset.has(i)).map(i=>vs(p,pts[i])),D0=[],D1=[];
for(let a of bases[A])for(let b=0;b<m;b++)if(!bases[A].includes(b)){let B=bases[A].filter(i=>i!==a).concat(b).sort((x,y)=>x-y);let idx=bases.findIndex(C=>C.join(",")===B.join(","));if(Gset.has(idx))(Fset.has(idx)?D0:D1).push(vs(p,pts[idx]))}
let E2=span(D0);if(E.length!==E2.length||E.some(v=>!zero(project(E2,v))))throw Error("E mismatch");let H1=hierarchy(E,full,d),H2=hierarchy(E2,D1,d);if(JSON.stringify(H1)!==JSON.stringify(H2))throw Error("hierarchy mismatch "+c);cases++;basisLabels+=bases.length;if(H1.length)nontrivial++;if(H1.length>1)deep++;if(E.length>0)nonvertex++;if(uniq(pts).length<pts.length)repeats++;
}
return {cases,basisLabels,nontrivial,deep,nonvertex,repeats,seed:20270102,status:"PASS"};})());

