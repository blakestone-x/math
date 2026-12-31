"use strict";
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){let c=a%b;a=b;b=c}return a};
function Q(n,d=1n){n=BigInt(n);d=BigInt(d);if(d===0n)throw Error("zero");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),pow=(a,n)=>[a[0]**BigInt(n),a[1]**BigInt(n)],cmp=(a,b)=>a[0]*b[1]-b[0]*a[1],zero=Q(0),one=Q(1);
const fi=[1n];for(let i=1;i<=100;i++)fi.push(fi.at(-1)*BigInt(i));
function series(x,odd,alternating){let y=zero;for(let i=0;i<40;i++){let k=2*i+odd;let term=div(pow(x,k),Q(fi[k]));y=add(y,alternating&&i%2?neg(term):term)}
 let k=80+odd, next=div(pow(x,k),Q(fi[k]));
 if(alternating)return[sub(y,next),add(y,next)];
 if(cmp(div(pow(x,2),Q((k+1)*(k+2))),Q(1,2))>=0n)throw Error("tail");
 return[y,add(y,mul(Q(2),next))];
}
const assert=(c)=>{if(!c)throw Error("failed exact rational certificate")};
function test(c,vLo,vHi,uLo,uHi,positive){
 for(let [v,sgn] of [[vLo,-1],[vHi,1]]){let sh=series(v,1,false),ch=series(v,0,false);
 let lo=sub(mul(v,ch[0]),mul(c,sh[1])),hi=sub(mul(v,ch[1]),mul(c,sh[0]));
 assert(sgn<0?cmp(hi,zero)<0n:cmp(lo,zero)>0n);}
 for(let [u,sgn] of [[uLo,1],[uHi,-1]]){let si=series(u,1,true),co=series(u,0,true);
 assert(cmp(co[1],zero)<0n);
 let lo=add(mul(u,si[0]),mul(c,co[0])),hi=add(mul(u,si[1]),mul(c,co[1]));
 assert(sgn<0?cmp(hi,zero)<0n:cmp(lo,zero)>0n);}
 let v=positive?vLo:vHi,u=positive?uHi:uLo;
 let sh=series(v,1,false),co=series(u,0,true);
 let shb=positive?sh[0]:sh[1],cob=positive?neg(co[0]):neg(co[1]);
 let ratio=pow(div(shb,cob),2),uv=positive?div(uLo,vHi):div(uHi,vLo);
 let p=pow(ratio,c[1]),q=pow(uv,2n*c[0]),certificate=[p[0]*q[0],p[1]*q[1]];
 assert(positive?cmp(certificate,one)>0n:cmp(certificate,one)<0n);
 console.log("PASS exact sign A-B at "+c[0]+"/"+c[1]+": "+(positive?"+":"-"));
}
test(Q(279,50),Q(557984,100000),Q(557985,100000),Q(189879,100000),Q(189880,100000),true);
test(Q(559,100),Q(558984,100000),Q(558985,100000),Q(189814,100000),Q(189815,100000),false);
