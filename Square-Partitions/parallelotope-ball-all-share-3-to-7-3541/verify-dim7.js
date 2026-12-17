// Exact rational check of all d=7 guards. Run with Node.js, no dependencies.
const gcd=(x,y)=>{x=x<0n?-x:x;while(y){[x,y]=[y,x%y]}return x};
const q=(n,d=1)=>{let a=BigInt(n),b=BigInt(d);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g]};
const add=(a,b)=>q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),neg=a=>q(-a[0],a[1]),sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>q(a[0]*b[1],a[1]*b[0]),pw=(a,n)=>n===0?q(1):mul(a,pw(a,n-1)),S=(...a)=>a.reduce(add,q(0)),P=(...a)=>a.reduce(mul,q(1)),pos=a=>a[0]>0n;
const PI0=q(31415926,10000000),PI1=q(31415927,10000000);
const H=u=>S(q(16,35),neg(u),pw(u,3),neg(P(q(3,5),pw(u,5))),P(q(1,7),pw(u,7))),J=u=>S(q(8,15),neg(u),P(q(2,3),pw(u,3)),neg(P(q(1,5),pw(u,5))));
const ns=[624,626,628,630,632,634,636,639,642,645,648,652,658,667,680,707],
 U=[132734,134313,135901,137497,139102,140716,142338,144786,147254,149739,152243,155610,160718,168508,180019,204816].map(v=>q(v,1000000)),
 V=[776091,781857,787613,793357,799090,804812,810520,819059,827567,836043,844486,855687,872363,897071,932043,1001539].map(v=>q(v,1000000));
const ks=[7,6,6,5,5,5,5,5,5,5,5,4,4,4,3,3],rho=q(999,1000);
const K={3:P(q(9,2),PI1),4:P(q(8),pw(PI1,2)),5:P(q(625,12),pw(PI1,2)),6:P(q(243,2),pw(PI1,3)),7:P(q(7**7,840),pw(PI1,3))};
let count=0;
const requireGuard=(flag,label)=>{if(!flag)throw Error(label);count++;};
for(let i=0;i<ns.length;i++){
 const t=q(ns[i],1000),x=div(sub(q(1),pw(t,2)),add(q(1),pw(t,2))),z=div(P(q(2),t),add(q(1),pw(t,2))),R=div(z,x);
 const C=P(q(35,32),S(H(x),P(pw(R,7),H(z))));
 const B=P(div(pw(q(105),6),pw(q(16),6)),pw(PI0,3),pw(R,42),pw(J(z),7));
 requireGuard(pos(sub(U[i],C)),"cap share "+(i+1));
 requireGuard(pos(sub(B,pw(V[i],7))),"cap perimeter "+(i+1));
 requireGuard(pos(sub(pw(P(rho,V[i===0?0:i-1]),7),P(K[ks[i]],pw(U[i],ks[i]-1)))),"envelope "+(i+1));
}
requireGuard(pos(sub(P(rho,V.at(-1)),q(1))),"median tail");
console.log("All "+count+" exact d=7 guards passed");