// Exact finite algebraic checks for Mantovani candidate; not proof.
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a||1n};
const Q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const Z=Q(0),O=Q(1),add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],ge=(a,b)=>sub(a,b)[0]>=0n;
const sum=a=>a.reduce(add,Z),eye=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?O:Z)),tr=A=>sum(A.map((r,i)=>r[i])),transpose=A=>A[0].map((_,j)=>A.map(r=>r[j])),mm=(A,B)=>A.map(r=>transpose(B).map(c=>sum(r.map((x,k)=>mul(x,c[k]))))),ma=(A,B)=>A.map((r,i)=>r.map((x,j)=>add(x,B[i][j]))),scale=(a,A)=>A.map(r=>r.map(x=>mul(a,x))),sym=A=>scale(Q(1,2),ma(A,transpose(A))),equalM=(A,B)=>A.every((r,i)=>r.every((x,j)=>eq(x,B[i][j])));
const inv=A=>{let n=A.length,B=A.map((r,i)=>[...r,...eye(n)[i]]);for(let i=0;i<n;i++){let k=B.findIndex((r,j)=>j>=i&&r[i][0]);if(k<0)return null;[B[i],B[k]]=[B[k],B[i]];let d=B[i][i];B[i]=B[i].map(x=>div(x,d));for(let j=0;j<n;j++)if(j!==i){let a=B[j][i];B[j]=B[j].map((x,k)=>sub(x,mul(a,B[i][k])));}}return B.map(r=>r.slice(n))};
const dot=(x,y)=>sum(x.map((a,i)=>mul(a,y[i]))),mv=(A,x)=>A.map(r=>dot(r,x)),outer=(x,y)=>x.map(a=>y.map(b=>mul(a,b))),diag=xs=>xs.map((x,i)=>xs.map((_,j)=>i===j?x:Z));
let seed=1729,rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;},small=()=>Q((rand()%9)-4);
let general=0,quad=0,angular=0,spd=0,skew=0,shear=0;
for(let n=2;n<=5;n++)for(let t=0;t<250;t++){
 const K=Array.from({length:n},()=>Array.from({length:n},small)),J=inv(K);
 if(!J)continue;
 const S=sym(K),C=sym(J),D=mm(mm(transpose(J),S),J);
 if(!equalM(C,D))throw Error("congruence");
 general++;
 const x=Array.from({length:n},small),eta=mv(K,x);
 if(!eq(dot(x,mv(S,x)),dot(eta,mv(C,eta))))throw Error("quadratic");
 quad++;
 // Independent finite angular contraction algebra, rational unit vector.
 const e=[Q(3,5),Q(4,5),...Array(n-2).fill(Z)],s=Q(11,8);
 const M=scale(div(O,add(Q(n),s)),ma(eye(n),scale(s,outer(e,e))));
 const qInt=sub(mul(add(Q(n),s),tr(mm(C,M))),tr(C));
 if(!eq(qInt,mul(s,dot(e,mv(C,e)))))throw Error("angular contraction");
 angular++;
}
for(let n=2;n<=6;n++){
 const scan=w=>{if(w.length<n){for(let k=1;k<=4;k++)scan([...w,k]);return}
 const hi=Math.max(...w),lo=Math.min(...w),kappa=Q(hi,lo);
 const val=sum(w.map(k=>Q(hi,k))),lower=add(Q(n-1),kappa),upper=add(O,mul(Q(n-1),kappa));
 if(!ge(val,lower)||!ge(upper,val))throw Error("SPD extrema");
 for(let si=9;si<=15;si++){let s=Q(si,8),crit=ge(add(Q(n),s),val),all=ge(add(O,div(s,Q(n-1))),kappa),none=!ge(add(O,s),kappa);if(all&&!crit||none&&crit)throw Error("SPD threshold");spd++}
 };scan([]);
}
for(let n=3;n<=12;n++)for(let ai=0;ai<=40;ai++)for(let si=9;si<=15;si++){
 const a=Q(ai,8),s=Q(si,8),lambda=div(O,add(O,mul(a,a))),trace=add(mul(Q(2),lambda),Q(n-2));
 const direct=ge(mul(add(Q(n),s),lambda),trace),closed=ge(div(s,Q(n-2)),mul(a,a));
 if(direct!==closed)throw Error("skew threshold");skew++;
 const m=sub(O,div(a,Q(2))),directShear=ge(mul(add(Q(n),s),m),Q(n)),closedShear=ge(div(mul(Q(2),s),add(Q(n),s)),a);
 if(directShear!==closedShear)throw Error("shear threshold");shear++;
}
console.log(JSON.stringify({general,quad,angular,spd,skew,shear,status:"PASS"}));

