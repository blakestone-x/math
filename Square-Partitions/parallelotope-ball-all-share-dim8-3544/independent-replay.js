"use strict";
const check=(table)=>{
const p0=31415926n,p1=31415927n,pD=10000000n, n=6000n,T=10n**13n;
function root(a){let d=1n;while(d*d<=a)d<<=1n;let lo=d>>1n;while(d-lo>1n){const m=(d+lo)>>1n;if(m*m<=a)lo=m;else d=m}return lo}
const F=(a,b=1n)=>[BigInt(a),BigInt(b)];const prod=(...a)=>a.reduce(([x,y],[u,v])=>[x*u,y*v],[1n,1n]);const plus=([a,b],[c,d])=>[a*d+b*c,b*d];const neg=([a,b])=>[-a,b];const diff=(a,b)=>plus(a,neg(b));const inv=([a,b])=>[b,a];const exp=([a,b],j)=>[a**BigInt(j),b**BigInt(j)];const lt=([a,b],[c,d])=>a*d<c*b;
const pi0=F(p0,pD),pi1=F(p1,pD),one=F(1),rho=F(999,1000);const C=[null,null,[1,1,1],[9,2,1],[8,1,2],[625,12,2],[243,2,3],[823543,840,3],[65536,24,4]].map(x=>x?prod(F(x[0],x[1]),exp(pi1,x[2])):null);
function int([a,b],e){const D=b*n, D2=D*D, den=D2**BigInt(e), scale=T*T;let S=0n;for(let j=0n;j<n;j++){let num=a*n+(b-a)*j,u=(D2-num*num)**BigInt(e);S+=(j===0n?1n:2n)*root(scale*u/den)}let v=prod(F(b-a,2n*b*n*T),F(S));let vmax=plus(v,F(b-a,b*T));const err=prod(F(42n,12n*n*n),exp(F(b-a,b),3));return [diff(v,err),plus(vmax,err)]}
let old=null, count=0;
for(const [i,u,v,k,j] of table){let Q=BigInt(i), x=F(100000000n-Q*Q,100000000n+Q*Q),z=F(20000n*Q,100000000n+Q*Q), R=prod(z,inv(x));
 const [,a]=int(x,7),[,b]=int(z,7),[d]=int(z,5), U=F(u,1000000),V=F(v,1000000);
 if(!lt(prod(F(128,35),inv(pi0),plus(a,prod(exp(R,8),b))),U))throw Error("share "+i);
 if(!lt(exp(V,8),prod(exp(F(16,15),8),exp(F(24),7),exp(inv(pi1),4),exp(R,56),exp(d,8))))throw Error("area "+i);
 let h=prod(rho,old??V), envelope=prod(C[k],exp(U,k-1));
 if(!j){if(!lt(envelope,exp(h,8)))throw Error("simple "+i);}
 else {let m=prod(exp(h,8),inv(envelope)),t=prod(F(1,2),pi1,diff(one,m)),l=diff(diff(one,prod(F(7,k-1),t)),prod(F(7,6),exp(t,3)));
 if(!lt(F(0),m)||!lt(m,one)||!lt(F(0),l)||!lt(exp(prod(C[j],exp(U,j-1)),2),prod(exp(h,2*j),exp(l,8-j))))throw Error("joint "+i);}
 old=V;count+=3;
}
if(!lt(one,prod(rho,old)))throw Error("last");
return [count+1, "using independently written 6000-panel trapezoid interval arithmetic with dyadic integer square-root bisection"];
};
const anchors=[[6100,103916,666441,8,0],[6166,108783,687083,8,6],[6217,112624,703037,8,6],[6257,115686,715543,8,6],[6289,118166,725541,7,6],[6316,120279,733969,7,6],[6339,122094,741142,7,5],[6359,123684,747374,7,5],[6376,125043,752667,7,5],[6391,126249,757332,7,5],[6403,127218,761062,6,5],[6415,128190,764790,6,5],[6427,129166,768514,6,5],[6439,130145,772236,6,5],[6451,131128,775955,6,5],[6463,132115,779670,6,5],[6474,133023,783073,6,5],[6485,133934,786474,6,5],[6496,134847,789871,6,5],[6507,135764,793265,6,5],[6518,136684,796656,6,5],[6529,137606,800044,6,5],[6539,138448,803121,6,5],[6549,139291,806195,6,5],[6559,140138,809266,5,5],[6570,141071,812641,5,5],[6584,142264,816930,5,5],[6600,143632,821825,5,5],[6619,145265,827627,5,5],[6641,147167,834329,5,4],[6668,149516,842531,5,4],[6700,152322,852215,5,4],[6739,155773,863962,5,4],[6795,160789,880715,4,4],[6883,168808,906741,4,4],[7022,181804,947005,3,3],[7172,196250,989128,2,0],[7250,203922,1010424,2,0]];
console.log(check(anchors));
