// Exact integer diagnostics for mixed Newton-edge nilpotence.
// Run with Node or ordinary JS engine. No dependencies. Deterministic seed.
const assert=(x,m)=>{if(!x)throw Error(m)};
const sum=a=>a.reduce((s,x)=>s+x,0);
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const key=a=>a.join(",");
function frontier(P){
  let S=[...new Map(P.map(p=>[key(p),p])).values()].sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
  let m=Infinity,out=[];for(const p of S)if(p[1]<m){out.push(p);m=p[1]}return out;
}
const cross=(a,b,c)=>(b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0]);
function hull(I){
  let H=[];for(let p of I){while(H.length>=2&&cross(H.at(-2),H.at(-1),p)<=0)H.pop();H.push(p)}return H
}
function add(P,Q){return frontier(P.flatMap(p=>Q.map(q=>[p[0]+q[0],p[1]+q[1]])))}
function family(Is){
 Is=Is.map(frontier);let hs=Is.map(hull), mins=hs.map(H=>H.reduce((a,b)=>sum(a)<=sum(b)?a:b)),R=sum(mins.map(sum)),S=sum(hs.map(H=>H.length-1));
 let W=new Map();
 for(let H of hs)for(let j=1;j<H.length;j++){let dx=H[j][0]-H[j-1][0],dy=H[j-1][1]-H[j][1],g=gcd(dx,dy),w=[dy/g,dx/g];W.set(key(w),w)}
 let supports=[...W.values()].map(w=>{
   let c=w[0]>w[1]?0:1;
   let faces=Is.map(I=>{
    let val=Math.min(...I.map(p=>dot(w,p))),V=I.filter(p=>dot(w,p)===val).sort((a,b)=>a[c]-b[c]);
    return{lo:V[0],hi:V.at(-1),L:V.at(-1)[c]-V[0][c],val}
   });
   return{w,c,faces}
 });
 let lengths=supports.flatMap(s=>s.faces.map(f=>f.L).filter(L=>L));
 assert(sum(lengths)===R&&lengths.length===S,"label length accounting");
 let cache=new Map([[key(Is.map(()=>0)),[[0,0]]]]);
 function power(b){
  let k=key(b);if(cache.has(k))return cache.get(k);
  let i=b.findIndex(x=>x>0),prev=b.slice();prev[i]--;
  let P=add(power(prev),Is[i]);cache.set(k,P);return P;
 }
 function minimum(w,b){return sum(b.map((n,i)=>n*Math.min(...Is[i].map(p=>dot(w,p)))))}
 function nil(p,b){return [...W.values(),[1,1]].every(w=>dot(w,p)>minimum(w,b))}
 function enumerate(b){return power(b).filter(p=>nil(p,b)).map(p=>label(p,b))}
 function label(p,b){
  let U=sum(b.map((n,i)=>n*mins[i][0])),V=sum(b.map((n,i)=>n*mins[i][1]));
  assert(p[0]<U||p[1]<V,"survivor not beyond min vertex");
  let c=p[0]<U?0:1;
  let s=supports.find(s=>s.c===c&&sum(b.map((n,i)=>n*s.faces[i].L))>0&&p[c]>=sum(b.map((n,i)=>n*s.faces[i].lo[c]))&&p[c]<=sum(b.map((n,i)=>n*s.faces[i].hi[c])));
  assert(s,"edge assignment");
  let full=b.map(()=>0),lo=[0,0];for(let i=0;i<b.length;i++){lo[0]+=b[i]*s.faces[i].lo[0];lo[1]+=b[i]*s.faces[i].lo[1]}
  let rem=p[c]-lo[c];
  for(let i=0;i<b.length;i++)if(s.faces[i].L){
   let L=s.faces[i].L;
   for(let j=0;j<b[i];j++){
    assert(rem!==0,"endpoint match must be killed");
    if(rem<L)return {p,b,s,i,L,q:rem,full};
    rem-=L;full[i]++
   }
  }
  throw Error("unassigned residual");
 }
 return{Is,hs,mins,R,S,supports,power,enumerate}
}
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1];
function verify(F,items){
 let groups=new Map(),witness=null;
 for(let z of items){let k=key([...z.s.w,z.i]),G=groups.get(k)||[];G.push(z);groups.set(k,G);
   if(G.length>=z.L&&!witness){
    let seen=new Map([[0,0]]),a=0;for(let j=0;j<G.length;j++){a=(a+G[j].q)%z.L;if(seen.has(a)){witness=G.slice(seen.get(a),j+1);break}seen.set(a,j+1)}
   }
 }
 assert(witness,"pigeonhole missing");
 let {s,i,L}=witness[0],q=sum(witness.map(z=>z.q));assert(q%L===0,"residual sum");
 let turn=q/L,b=F.Is.map(()=>0),p=[0,0],alt=[0,0];
 for(let j=0;j<witness.length;j++){
  let z=witness[j];assert(key(z.s.w)===key(s.w)&&z.i===i,"common label");
  for(let k=0;k<b.length;k++){
   b[k]+=z.b[k];let f=s.faces[k],n=z.full[k]+(k===i&&j<turn?1:0);
   assert(n>=0&&n<=z.b[k],"endpoint copy counts");
   for(let c=0;c<2;c++)alt[c]+=(z.b[k]-n)*f.lo[c]+n*f.hi[c];
  }
  for(let c=0;c<2;c++)p[c]+=z.p[c]
 }
 assert(p[s.c]===alt[s.c]&&p[1-s.c]>alt[1-s.c],"strict divisor");
 assert(!F.power(b).some(x=>key(x)===key(p)),"frontier contradiction");
 let totalB=F.Is.map(()=>0),totalP=[0,0];for(let z of items){for(let i=0;i<totalB.length;i++)totalB[i]+=z.b[i];totalP[0]+=z.p[0];totalP[1]+=z.p[1]}
 assert(!F.power(totalB).some(x=>key(x)===key(totalP)),"product survives");
 return witness.length;
}
function subs(n,k){if(k===0)return [[]];let out=[];for(let i=k;i<=n;i++)for(let s of subs(i-1,k-1))out.push([...s,i]);return out}
let seed=0x51f132a9;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let count={singleIdeals:0,singleClasses:0,mixedFamilies:0,mixedClasses:0,nonemptySystems:0,sharedSlopeSystems:0,multiEdgeSystems:0,productCertificates:0,selectedSubproductFactors:0,sharpCases:0,sharpPowers:0};
function exercise(F,bs,iterations,single=false){
 let Z=bs.flatMap(b=>F.enumerate(b));count[single?"singleClasses":"mixedClasses"]+=Z.length;if(!Z.length)return;
 count.nonemptySystems++;
 let K=F.R-F.S+1;assert(K>=2,"nonzero nil at K=1");
 let trial=[...Z.slice(0,Math.min(iterations,Z.length)).map(z=>Array(K).fill(z))];
 for(let t=0;t<iterations;t++)trial.push(Array.from({length:K},()=>Z[rnd(Z.length)]));
 for(let zs of trial){count.selectedSubproductFactors+=verify(F,zs);count.productCertificates++}
}
for(let a=1;a<=6;a++)for(let b=1;b<=6;b++)for(let k=0;k<Math.min(a,b);k++)for(let X of subs(a-1,k))for(let Y of subs(b-1,k)){
 let I=[[0,b],...X.map((x,j)=>[x,Y[k-1-j]]),[a,0]],F=family([I]);count.singleIdeals++;exercise(F,[[1],[2],[3]],4,true)
}
function randomIdeal(){
 let a=2+rnd(8),b=2+rnd(8),k=rnd(Math.min(a,b));
 let X=subs(a-1,k)[rnd(subs(a-1,k).length)],Y=subs(b-1,k)[rnd(subs(b-1,k).length)];
 return [[0,b],...X.map((x,j)=>[x,Y[k-1-j]]),[a,0]]
}
function grids(h){let a=[[]];for(let i=0;i<h;i++)a=a.flatMap(b=>[0,1,2].map(n=>[...b,n]));return a.filter(b=>sum(b)>0)}
for(let n=0;n<300;n++){
 let h=2+rnd(2),Is=Array.from({length:h},randomIdeal);if(n%5===0)Is[1]=Is[0];
 let F=family(Is);count.mixedFamilies++;if(F.supports.length<F.S)count.sharedSlopeSystems++;if(F.hs.some(H=>H.length>2))count.multiEdgeSystems++;exercise(F,grids(h),8)
}
for(let N=2;N<=9;N++)for(let g=1;g<=5;g++)for(let d=1;d<=3;d++){
 let r=N*g,c=g+d,b=r*c-g,I=[[0,b],[r-1,c],[r,0]],F=family([I]);assert(F.R===r&&F.S===1&&F.supports[0].w[1]===N,"sharp parameter");
 for(let n=1;n<=r;n++){let p=[n*(r-1),n*c],surv=F.power([n]).some(z=>key(z)===key(p));assert(surv===(n<r),"sharp power");count.sharpPowers++}
 count.sharpCases++;
}
console.log(JSON.stringify(count,null,2));

