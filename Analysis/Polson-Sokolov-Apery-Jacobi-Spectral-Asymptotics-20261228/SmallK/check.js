const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};const F=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]};const add=(x,y)=>F(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);const sub=(x,y)=>F(x[0]*y[1]-y[0]*x[1],x[1]*y[1]);const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]);const div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);const abs=x=>F(x[0]<0n?-x[0]:x[0],x[1]);const lt=(x,y)=>x[0]*y[1]<y[0]*x[1];const min=(x,y)=>lt(x,y)?x:y;const sq=x=>mul(x,x);const a=n=>BigInt(n)**3n,b=n=>34n*BigInt(n)**3n+51n*BigInt(n)**2n+27n*BigInt(n)+5n,r=n=>a(n)+a(n+1),B=(n,k)=>F(b(k)-b(n));const up=x=>F((1000000n*x[0]+x[1]-1n)/x[1],1000000n);
const bounds=[];
for(let k=0;k<=9;k++){
 let dl=k?b(k)-b(k-1)-r(k-1):null,dr=b(k+1)-r(k+1)-b(k),d=dl!==null&&dl<dr?dl:dr,q2=a(k)**2n+a(k+1)**2n;
 if(!(d>2n*r(k)))throw Error("isolation "+k);
 let D=F(q2,d-r(k)),S=sub(k?F(a(k)**2n,b(k)-b(k-1)):F(0),F(a(k+1)**2n,b(k+1)-b(k)));
 const e=D=>{
   const term=(adj,out,gap,sep)=>{
    let G=F(gap),gD=sub(G,D),dD=sub(F(sep),D);
    return mul(F(adj**2n),add(div(D,mul(G,gD)),div(F(out**2n),mul(gD,sq(dD)))));
   };
   const right=term(a(k+1),a(k+2),b(k+1)-b(k),dr);
   return k?add(right,term(a(k),a(k-1),b(k)-b(k-1),dl)):right;
 };
 for(let j=0;j<3;j++)D=min(D,up(add(abs(S),e(D))));
 let A=F(0),tr=F(0);
 for(let j=0;j<k;j++){
  A=add(A,div(D,sub(B(j,k),D)));
  if(j>0)tr=add(tr,div(F(2n*a(j)**2n),mul(sub(B(j,k),D),sub(B(j-1,k),D))));
 }
 let N=k?div(F(r(k-1)),sub(B(k-1,k),D)):F(0);
 let L=add(mul(F(2),A),div(F(q2),sq(sub(F(d),D))));
 let U=add(mul(F(2),A),div(tr,sub(F(1),sq(N))));
 let E=div(e(D),abs(S));
 const ceilmill=x=>Number((1000n*x[0]+x[1]-1n)/x[1]);
 if(!lt(N,F(1)))throw Error("norm");
 bounds.push([k,ceilmill(E),ceilmill(L),ceilmill(U)]);
}
console.log(JSON.stringify(bounds));