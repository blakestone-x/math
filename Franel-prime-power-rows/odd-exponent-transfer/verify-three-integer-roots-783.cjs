"use strict";
const assert=(b,m)=>{if(!b)throw Error(m);};
function gcd(a,b){a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a;}
function rat(n,d=1n){const g=gcd(n,d);return [n/g,d/g];}
function add([a,b],[c,d]){const g=gcd(b,d);return rat(a*(d/g)+c*(b/g),b/g*d);}
function mul([a,b],[c,d]){return rat(a*c,b*d);}
function neg([a,b]){return [-a,b];}
function ab([a,b]){return [a<0n?-a:a,b];}
function cmp([a,b],[c,d]){return a*d-c*b;}
function bin(n){const b=[1n];for(let k=1;k<=n;k++)b.push(b.at(-1)*BigInt(n-k+1)/BigInt(k));return b;}
function powers(q,m){return q.map(a=>m>=0?[a**BigInt(m),1n]:[1n,a**BigInt(-m)]);}
function sum(q,alt){return q.reduce((a,x,i)=>add(a,alt&&i%2?neg(x):x),[0n,1n]);}
function powmod(a,n,p){n=(n%(p-1)+(p-1))%(p-1);let z=1;while(n--){z=z*a%p;}return z;}
let tested=0,flip=0,flipZero=0,negative=0;
for(const p of [5,7,11,13,17,19,23,29]){
 for(let P=p;P<=90;P*=p){
 const U=P/p, X=bin(3*P-1),Y=bin(3*U-1),R=2n**BigInt(3*(P-U));
 for(let m=-3;m<=10;m++){
  const xx=powers(X,m), yy=powers(Y,m), rr=m>=0?[R**BigInt(m),1n]:[1n,R**BigInt(-m)];
  for(let e=0;e<p-1;e++){
   const s=(e-m+1000)%2,eta=powmod(2,e-m,p),standard=s?p-1:1;
   const A=add(sum(xx.slice(0,P),s),neg(mul(rr,sum(yy.slice(0,U),s))));
   const B=add(sum(xx.slice(P,2*P),s),neg(mul(rr,sum(yy.slice(U,2*U),s))));
   const zero=eta===1||eta===p-1
      ? add(mul([2n,1n],A),eta===1?B:neg(B))[0]===0n
      : A[0]===0n&&B[0]===0n;
   if(m>=2&&eta===p-standard){flip++;if(zero)flipZero++;}
   else assert(zero===(m===0&&e%2===1||m===1&&eta===standard),[p,P,m,e,eta].join(","));
   tested++;
  }
 }
 }
}
for(const p of [3,5,7,11,13,17,19]){
 for(let P=p;P<=50;P*=p){
 const U=P/p;
 for(let a=2;a<p;a++){
  const X=bin(a*P-1),Y=bin(a*U-1),R=2n**BigInt(a*(P-U));
  for(let m=-1;m>=-3;m--){
   const xx=powers(X,m),yy=powers(Y,m), rr=[1n,R**BigInt(-m)];
   const internal=sum(xx.slice(P,(a-1)*P),false),parent=mul(rr,sum(yy,false));
   for(const alt of [0,1]){
    const lower=add(mul([2n,1n],ab(sum(xx.slice(0,P),alt))),neg(internal));
    assert(cmp(lower,[1n,1n])>0n&&cmp(parent,[1n,1n])<0n,"triangle estimate");
    negative++;
   }
  }
 }
 }
}
console.log(JSON.stringify({tested,flip,flipZero,negative}));
