// Exact finite balanced double-star boundary certificate, n=2..29.
// All bounds use 48-bit fixed-point BigInt outward rounding; no floats in inequalities.
// Run node double-star-boundary-cert.js .
"use strict";

const F=48n,S=1n<<F,MASK=S-1n;
const up=(a,b)=>(a*b+MASK)>>F, dn=(a,b)=>(a*b)>>F;
const divU=(a,b)=>(a*S+b-1n)/b,divD=(a,b)=>(a*S)/b;
function power(a,n,round){let res=S;while(n){if(n&1)res=round(res,a);n>>=1;if(n)a=round(a,a)}return res}
function geom(a,n,round){let val=S,pow=S;for(let i=1;i<n;i++){pow=round(pow,a);val+=pow}return val}
function rootLo(n){let lo=0n,hi=S;let target=S**BigInt(n),fac=BigInt(2*(n+1));while(hi-lo>1n){let m=(lo+hi)>>1n;if(fac*m**BigInt(n)<=target)lo=m;else hi=m}return lo}
function Sums(y,z,k){let v=S,yp=S,a=0n;for(let i=1;i<=k;i++){if(i===1)v=S;else{yp=up(yp,y);v=up(v,z)+yp}a=v}return a}
function bound(n,rl,rh,yl,yh){
 let z=S-dn(power(rl,n,dn),S-yh);
 let k=n>>1, cross;
 if(n%2===0)cross=2n*up(yh,Sums(yh,z,k));
 else {let L=(BigInt(n)*Sums(yh,z,k)+BigInt(2*k)-1n)/BigInt(2*k),R=(BigInt(n)*Sums(yh,z,k+1)+BigInt(2*(k+1))-1n)/BigInt(2*(k+1));cross=up(yh,L+R)}
 let U=up(divU(S-yl,S+yl),cross+power(z,n,up));
 let zstar=divD(geom(rh,n,dn),geom(rh,n+1,up));
 let L=power(zstar,n,dn);
 return [U,L];
}
function prove(n,maxboxes=10000000){
let stack=[[rootLo(n),S,0n,S,0]],tested=0,accepted=0,depth=0,mingap=S,fail;
while(stack.length){let [rl,rh,yl,yh,d]=stack.pop();tested++;depth=Math.max(depth,d);let [U,L]=bound(n,rl,rh,yl,yh);if(U<L){accepted++;if(L-U<mingap)mingap=L-U;continue}
if(tested>=maxboxes||d>70){fail={rl:String(rl),rh:String(rh),yl:String(yl),yh:String(yh),U:String(U),L:String(L),d};break}
if((rh-rl)>=(yh-yl)){let m=(rl+rh)>>1n;stack.push([rl,m,yl,yh,d+1],[m,rh,yl,yh,d+1])}
else {let m=(yl+yh)>>1n;stack.push([rl,rh,yl,m,d+1],[rl,rh,m,yh,d+1])}
}
return {n,tested,accepted,depth,mingap:String(mingap),fail,remaining:stack.length,rootLo:String(rootLo(n))}
}

const results=Array.from({length:28},(_,i)=>prove(i+2));
if(!results.every(r=>!r.fail&&r.remaining===0)) throw Error("Uncertified domain");
const summary={domains:results.length,tested:results.reduce((s,r)=>s+r.tested,0),accepted:results.reduce((s,r)=>s+r.accepted,0),maxDepth:Math.max(...results.map(r=>r.depth)),minGap:String(results.map(r=>BigInt(r.mingap)).reduce((a,b)=>a<b?a:b)),allPassed:true};
console.log(JSON.stringify({summary,results},null,2));
