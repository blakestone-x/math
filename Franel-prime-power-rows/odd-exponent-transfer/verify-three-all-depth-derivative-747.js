function mod(x,m){return(x%m+m)%m}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
function compute(q){
 const powers=[1n];for(let i=1;i<4*q+6;i++)powers.push(3n*powers[i-1]);
 const prec=3*q+1,M=powers[prec],S=powers[prec-2],P=3**q,U=P/3,E=powers[prec+q];
 const invs=new Map();
 function unitInv(d){let a=invs.get(d);if(a===undefined){a=inv(BigInt(d),E);if(d<U)invs.set(d,a)}return a}
 const li=[null];
 for(let j=1;j<=prec+q+4;j++){let d=j,v=0;while(d%3===0){d/=3;v++}li.push([v,powers[v],inv(BigInt(d),M)])}
 function log(y,v0){let s=0n,yp=1n;for(let j=1;j<li.length&&j*v0<prec+q+4;j++){let [v,d,c]=li[j];yp=yp*y%E;if(j*v0-v>=prec)continue;s+=BigInt(j%2?1:-1)*(yp/d%M)*c}return mod(s,M)}
 function calc(q){
  if(!q)return 0n;
  let C=1n,L=0n,s=0n;
  for(let k=1;k<3**q;k++){
   let d=k,v=q;while(d%3===0){d/=3;v--}
   const y=mod(-powers[v]*unitInv(d),E);
   C=C*(1n+y)%M;L=mod(L+log(y,v),M);
   s=(s+BigInt(k%2?-1:1)*C*L)%M;
  }
  return s
 }
 function pow(x,e){let y=1n;while(e){if(e&1)y=y*x%M;x=x*x%M;e>>=1}return y}
 const R=pow(2n,P-U),D=mod(calc(q)-R*calc(q-1)-pow(2n,P-1)*BigInt(P-U)*log(E-3n,1),M);
 if(D%S)throw Error("divisibility");return Number(D/S)
}
for(let q=1;q<=12;q++) {
 const d=compute(q);
 if(d!==(q===1?2:q===2?3:6))throw Error('normalized derivative digit');
 console.log(q,d);
}


function literal(q) {
 const P=3**q,U=P/3, a=3*q+1, M=3n**BigInt(a),E=M*3n**BigInt(q),S=M/9n;
 const terms=Array.from({length:a+q+4},(_,i)=>i).slice(1).map(j=>{
  let d=j,t=1n,v=0;
  while(d%3===0){d/=3;t*=3n;v++}
  return [j,v,t,inv(BigInt(d),M)];
 });
 function ln(c) {
   let sum=0n, product=1n, y=mod(c-1n,E);
   for(const [j,v,t,i] of terms) {
     product=product*y%E;
     if(j-v<a)sum+=BigInt(j%2?1:-1)*(product/t)*i;
   }
   return mod(sum,M);
 }
 function h(n){
   let B=1n,sum=0n;
   for(let k=1;k<n;k++){
     B=B*BigInt(n-k)/BigInt(k);
     sum=mod(sum+B*ln(k%2?-B:B),M);
   }
   return sum;
 }
 let D=mod(h(P)-(2n**BigInt(P-U)%M)*h(U)-(2n**BigInt(P-1)%M)*BigInt(P-U)*ln(-2n),M);
 if(D%S)throw Error("literal divisibility");
 return Number(D/S);
}
for(let q=1;q<=8;q++){
 const d=literal(q);
 if(d!==[2,3,6,6,6,6,6,6][q-1])throw Error("literal digit");
 console.log("literal",q,d);
}
