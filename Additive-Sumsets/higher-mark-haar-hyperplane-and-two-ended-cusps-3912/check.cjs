// Exact algebra guard: node check.cjs
function det(A){A=A.map(r=>r.slice()); let ds=1n, sign=1n, n=A.length;
 for(let k=0;k<n-1;k++){let i=k;while(i<n&&!A[i][k])i++;if(i===n)return 0n;
 if(i!==k){[A[i],A[k]]=[A[k],A[i]];sign=-sign}
 const pv=A[k][k];for(i=k+1;i<n;i++)for(let j=k+1;j<n;j++)A[i][j]=(pv*A[i][j]-A[i][k]*A[k][j])/ds;
 ds=pv;}return sign*A[n-1][n-1];}
function assert(b,s){if(!b)throw Error(s)}
let seed=11457761n;function r(n){seed=(1664525n*seed+1013904223n)%4294967296n;return seed%BigInt(n)}
const sub=(A,I)=>I.map(i=>I.map(j=>A[i][j]));
let complementary=0, projectedRanks=0, signSplits=0;
for(let d=4;d<=9;d++)for(let replay=0;replay<160;replay++){
 const k=d+2,w=[0n],abs=a=>a<0n?-a:a;while(w.length<k)w.push(w[w.length-1]+1n+r(100));
 const I=w.map((_,i)=>i),p=Number(r(k)),t=1n+r(500),den=w.map(x=>t+abs(x-w[p])),l=den.reduce((a,b)=>a*b,1n);
 function projector(A){let x=0n,y=0n,z=0n;for(const [a,b] of A){x+=a*a;y+=a*b;z+=b*b}
 const D=x*z-y*y,P=A.map(([a,b],i)=>A.map(([c,e],j)=>(i===j?D:0n)-(a*z*c-a*y*e-b*y*c+b*x*e)));return [D,P];}
 const A=w.map((x,i)=>[t*l/den[i],(x-w[p])*l/den[i]]),[D,P]=projector(A);
 for(let j=0;j<7;j++){
   let J=[...I].sort((i,j)=>i-j);
   for(let i=J.length-1;i>0;i--){let h=Number(r(i+1));[J[i],J[h]]=[J[h],J[i]]}
   J=J.slice(0,3);let K=I.filter(i=>!J.includes(i)),s=0n;
   for(let a=0;a<3;a++)for(let b=a+1;b<3;b++)s+=(A[J[a]][0]*A[J[b]][1]-A[J[a]][1]*A[J[b]][0])**2n;
   assert(det(sub(P,K))===s*D**BigInt(K.length-1),"complementary minors");complementary++;
 }
 const [D0,P0]=projector(w.map(x=>[1n,x]));
 for(let a=2;a<=d;a++){
   const J=[0,...I.slice(1,a-1),k-1],K=I.filter(i=>!J.includes(i));
   const Z=P0.map(row=>K.reduce((acc,i)=>acc+row[i],0n)),z2=K.reduce((acc,i)=>acc+Z[i],0n);
   assert(z2>0n,"nonzero normal");
   assert(Z.every((v,i)=>v===-J.reduce((acc,j)=>acc+P0[i][j],0n)),"common normal");
   // Gram of V-restrictions scaled by D0*z2.
   const Q=P0.map((row,i)=>row.map((v,j)=>v*z2-Z[i]*Z[j]));
   for(const S of [J,K]){
     assert(det(sub(Q,S))===0n,"exactly one dependence, first half");
     for(const i of S){assert(det(sub(Q,S.filter(j=>j!==i)))>0n,"exactly one dependence, second half");projectedRanks++}
   }
   // Each positive support can realize the same strict midpoint of K's weight interval.
   const tw=w[K[0]]+w[K[K.length-1]],mass=1000n*BigInt(k)*w[k-1];
   for(const S of [J,K]){
     const left=w[S[0]],right=w[S[S.length-1]],inter=S.slice(1,-1),sum=inter.reduce((acc,i)=>acc+w[i],0n),m=2n*BigInt(inter.length);
     const bw=mass*tw-2n*sum, bm=2n*mass-m;
     assert(bw>left*bm&&bw<right*bm,"strict common weighted mean");signSplits++;
   }
 }
}
console.log(JSON.stringify({complementary,projectedRanks,signSplits}));