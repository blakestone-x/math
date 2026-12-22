
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
const F=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]};
const A=(x,y)=>F(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),N=x=>[-x[0],x[1]],S=(x,y)=>A(x,N(y)),M=(x,y)=>F(x[0]*y[0],x[1]*y[1]),D=(x,y)=>F(x[0]*y[1],x[1]*y[0]),cmp=(x,y)=>{let z=x[0]*y[1]-y[0]*x[1];return z<0n?-1:z>0n?1:0},str=x=>x.map(String).join("/");
const alpha=F(551,500),a0=F(16,15);
for(let k of [8,9]){
 let l=D(alpha,F(k*k)),C=M(l,F((2*k-1)**2,4)),X=D(M(F(2),S(F(1),C)),l);
 let bound=r=>D(S(D(F(k*k),alpha),D(F(r*r),r<=7?a0:alpha)),F(k-r));
 let P=bound(k-1),qm=Number((P[0]+P[1]-1n)/P[1]),worst=null,cnt=0;
 for(let q=k+1;q<=qm;q++)for(let b=k;b<=q-1;b++)for(let s=1;s<=b-k+1;s++){
  let r=s===1?0:b-k+1-Math.floor(s/2),a=F(s,b),B=D(bound(r),F(b)),Pb=cmp(F(q),P)<=0?F(q):P;
  for(let x of [F(1),X,D(B,a)])if(cmp(x,F(1))>=0&&cmp(x,X)<=0){
   let ax=M(a,x),beta=cmp(ax,B)<=0?ax:B;
   let gap=S(M(M(F(2),C),S(F(1),beta)),M(M(S(Pb,F(1)),l),S(X,x)));cnt++;
   if(worst===null||cmp(gap,worst.gap)<0)worst={q,b,s,x,gap};
  }
 }
 if(cmp(worst.gap,F(0))<0)throw Error("negative gap");
 console.log({k,X:str(X),P:str(P),qm,cnt,worst:{...worst,x:str(worst.x),gap:str(worst.gap)}})
}
