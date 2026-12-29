"use strict";
const C=(r=0n,i=0n)=>[BigInt(r),BigInt(i)],add=(x,y)=>C(x[0]+y[0],x[1]+y[1]),neg=x=>C(-x[0],-x[1]),mul=(x,y)=>C(x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]),con=x=>C(x[0],-x[1]),scale=(x,a)=>C(x[0]*a,x[1]*a),div=(x,a)=>{if(x[0]%a||x[1]%a)throw Error("fraction");return C(x[0]/a,x[1]/a)},eq=(x,y)=>x[0]===y[0]&&x[1]===y[1],sum=a=>a.reduce(add,C()),matmul=(X,Y)=>X.map((row,i)=>Y[0].map((_,j)=>sum(row.map((v,k)=>mul(v,Y[k][j]))))),norm=X=>sum(X.flat().map(v=>mul(v,con(v))));
let seed=1234567;const rand=()=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed};
let cases=0,powerCoefficients=0,singularCoefficients=0;
for(let n=2;n<=9;n++)for(let rep=0;rep<25;rep++){
 const M=7,N=BigInt(n),Z=Array.from({length:n},()=>C(rand()%9-4,rand()%9-4));
 const P=Z.map((_,i)=>Z.map((_,j)=>C(i===j?N-1n:-1n))),D=Z.map((v,i)=>Z.map((_,j)=>i===j?v:C())),A=matmul(matmul(P,D),P);let Pow;
 const R=Z.map(v=>{let a=[C(1)];for(let k=1;k<=M;k++)a.push(mul(a[k-1],scale(v,N*N)));return a}),F=Array.from({length:M+1},(_,k)=>sum(R.map(r=>r[k]))),Q=[C(1)];
 for(let k=1;k<=M;k++)Q.push(div(neg(sum(Array.from({length:k},(_,i)=>mul(F[i+1],Q[k-i-1])))),N));
 const B=Array.from({length:M+1},(_,a)=>Array.from({length:M+1},(_,b)=>sum(R.map(r=>mul(r[a],con(r[b]))))));
 for(let m=1;m<=M;m++){
  Pow=m===1?A:matmul(Pow,A);let v=scale(B[m][m],N*N);
  v=add(v,neg(scale(sum(Array.from({length:m+1},(_,a)=>mul(Q[m-a],scale(B[a][m],BigInt(a+1))))),N)));
  v=add(v,neg(scale(sum(Array.from({length:m+1},(_,b)=>mul(con(Q[m-b]),scale(B[m][b],BigInt(b+1))))),N)));
  let c=C();for(let a=0;a<=m;a++)for(let b=0;b<=m;b++){let k=C();for(let i=0;i<=a;i++)for(let j=0;j<=b;j++)k=add(k,mul(B[i][j],B[a-i][b-j]));c=add(c,mul(mul(Q[m-a],con(Q[m-b])),k))}
  v=add(v,c);if(!eq(v,scale(norm(Pow),N*N)))throw Error("power mismatch");powerCoefficients++;
 }
 // A here is n^2 times the compression. Compare its squared singular
 // determinant coefficients from Newton's identities and the scalar formula.
 const Astar=A.map((row,i)=>row.map((_,j)=>con(A[j][i]))),V=matmul(Astar,A);
 let Vpow,trace=[C()],det=[C(1)];
 for(let m=1;m<=M;m++){
  Vpow=m===1?V:matmul(Vpow,V);
  trace.push(sum(Vpow.map((row,i)=>row[i])));
  det.push(div(neg(sum(Array.from({length:m},(_,j)=>mul(trace[j+1],det[m-j-1])))),BigInt(m)));
 }
 const N4=N**4n, rad=Z.map(z=>mul(z,con(z))[0]*N4);
 const U=Array.from({length:M+1},(_,k)=>C(rad.reduce((a,x)=>a+x**BigInt(k),0n)));
 const W=Array.from({length:M+1},(_,k)=>sum(Z.map((z,i)=>scale(z,rad[i]**BigInt(k)))));
 let prod=[C(1),...Array.from({length:M},()=>C())];
 for(const x of rad)for(let k=M;k>=1;k--)prod[k]=add(prod[k],neg(scale(prod[k-1],x)));
 const T=Array.from({length:M+1},(_,m)=>{
  let g=sum(Array.from({length:m+1},(_,k)=>mul(U[k],U[m-k])));
  if(m)g=add(g,neg(scale(sum(Array.from({length:m},(_,k)=>mul(W[k],con(W[m-1-k])))),N4)));
  return g;
 });
 for(let m=0;m<=M;m++){
  let g=sum(Array.from({length:m+1},(_,k)=>mul(prod[k],T[m-k])));
  if(!eq(g,scale(det[m],N*N)))throw Error("singular mismatch");singularCoefficients++;
 }
 cases++;
}
console.log({cases,powerCoefficients,singularCoefficients});
