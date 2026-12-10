"use strict";
const ok=(x,m)=>{if(!x)throw Error(m);};
function row(n){let b=1n,a=[b];for(let j=1;j<=n;j++){b=b*BigInt(n-j+1)/BigInt(j);a.push(b);}return a;}
function isprime(n){for(let d=2;d*d<=n;d++)if(n%d===0)return false;return n>1;}
function sufficient(U,B,m){
 const c=B[U-1],x=B[(B.length-1)/2],M=BigInt(m);
 return 8n*BigInt(U)*BigInt(3*U+1)**2n*c**M<x**M;
}
function difference(A,B,P,U,m){
 const M=BigInt(m);
 const W=(a,T)=>a.reduce((r,x,i)=>r+(i<T||i>=2*T?1n:-1n)*x**M,0n);
 return W(A,P)-W(B,U)*(2n**BigInt(3*(P-U)*m));
}
ok(5n**25n>128n*100n**3n*2n**25n,"analytic threshold");
let sufficientRows=0,direct=0,bottom=[];
for(let U=5;U<100;U+=2){ok(sufficient(U,row(3*U-1),8),"exponent cutoff "+U);sufficientRows++;}
for(let p=5;p<100;p++)if(isprime(p))for(let U=p;U<100;U*=p){
 const B=row(3*U-1), P=p*U;let A;
 for(let m=2;m<=7;m++)if(!sufficient(U,B,m)){
  A??=row(3*P-1);ok(difference(A,B,P,U,m)>0n,[P,U,m].join(","));direct++;
 }
}
for(const [P,D] of [[5,4],[15,8]]){const n=3*P-1,B=row(n);ok(BigInt(D)*B[n/2]<2n**BigInt(n),"bottom peak");}
for(const P of [5,7,11,13]){
 const v=difference(row(3*P-1),row(2),P,1,2);ok(P===5?v===-1990268n:v>0n,"bottom sign");
 bottom.push([P,v.toString()]);
}
ok(sufficientRows===48&&direct===31&&bottom.length===4,"coverage counts");
console.log(JSON.stringify({sufficientRows,direct,bottom}));
