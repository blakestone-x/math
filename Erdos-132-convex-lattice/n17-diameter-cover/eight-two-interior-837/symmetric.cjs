'use strict';
const Q=1n<<40n,pt=n=>[BigInt(n)*Q,BigInt(n)*Q],sub=(x,y)=>[x[0]-y[1],x[1]-y[0]],add=(x,y)=>[x[0]+y[0],x[1]+y[1]],mn=a=>a.reduce((s,x)=>s<x?s:x),mx=a=>a.reduce((s,x)=>s>x?s:x),flo=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b),cei=(a,b)=>-flo(-a,b),mul=(x,y)=>{let a=x.flatMap(v=>y.map(w=>v*w));return [flo(mn(a),Q),cei(mx(a),Q)]},sq=x=>{let a=x.map(v=>v*v);return [x[0]<=0n&&x[1]>=0n?0n:flo(mn(a),Q),cei(mx(a),Q)]},div=(x,y)=>{if(y[0]<=0n)throw Error('denom');let lo=x.flatMap(v=>y.map(w=>flo(v*Q,w))),hi=x.flatMap(v=>y.map(w=>cei(v*Q,w)));return [mn(lo),mx(hi)]},ir=n=>{if(n<0n)throw Error();if(!n)return 0n;let x=1n<<BigInt((n.toString(2).length+1)>>1);for(;;){let k=(x+n/x)>>1n;if(k>=x)return x;x=k;}},root=x=>x[1]<0n?null:[ir((x[0]>0n?x[0]:0n)*Q),ir(x[1]*Q)+1n],ov=(x,y)=>x[0]<=y[1]&&y[0]<=x[1],half=x=>[flo(x[0],2n),cei(x[1],2n)],C=pt(1),O=pt(0);
const dist=(P,R)=>add(sq(sub(P[0],R[0])),sq(sub(P[1],R[1])));
function possible(a,u){
 if(u[1]<=a[0])return false;
 let a2=sq(a),u2=sq(u),t2=sub(C,a2),h=root(t2),s2=sub(C,mul(a,u));if(!h||u[0]>h[1])return false;
 let si=half(add(a,u)),c=root(sub(C,sq(si)));if(!c)return false;let p2=add(sq(sub(h,c)),sq(half(sub(u,a)))),rho2=add(p2,mul(a,u)),L=sub(add(c,c),h),L2=sq(L);
 if(a2[0]>p2[1]||![L2,s2,t2].some(v=>ov(u2,v)))return false;
 let labels=[p2,rho2,L2,s2,t2,C],chi=x=>x[0]<=p2[1]||labels.some(y=>ov(x,y));let a0=half(a),ma0=sub(O,a0),E=[[O,a0],[h,a0],[O,ma0],[h,ma0]],A=[];
 for(let [r,k] of [[C,rho2],[t2,L2],[s2,s2],[L2,t2],[rho2,C]]){
 let x=div(add(sub(r,k),t2),add(h,h)),y=root(sub(r,sq(x)));if(!y)return false;let P=[x,sub(y,a0)];if([...E,...A].some(R=>!chi(dist(R,P))))return false;A.push(P);}
 return true;
}
let bins=0,md=0,rem=[];function rec(a,u,k){bins++;md=Math.max(md,k);if(!possible(a,u))return;if(k===32){rem.push([a,u]);return;}let d=a[1]-a[0]>u[1]-u[0]?a:u,m=(d[0]+d[1])>>1n;for(let z of [[d[0],m],[m,d[1]]])if(d===a)rec(z,u,k+1);else rec(a,z,k+1);}
rec([Q/32n,3n*Q/4n],[3n*Q/8n,Q],0);console.log(bins,md,rem.length);if(rem.length)console.log(rem.slice(0,3).map(b=>b.map(I=>I.map(x=>Number(x)/Number(Q)))));
if(rem.length||bins!==167||md!==11)throw Error('unexpected cover');
