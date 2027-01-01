/* Exact bounded angular cover for the six-center minimum-perimeter theorem.
   All box coordinates are integer multiples of 1/Q.
   Trigonometric lookup bounds are computed from rational alternating series.
   No floating transcendental calls or tolerance comparisons are used. */
"use strict";
const Q=8192, M=512, S=1048576, Q2=Q*Q;
const T=1n<<64n, SB=BigInt(S), MB=BigInt(M);
const ceil=(a,b)=>(a+b-1n)/b; // a>=0, b>0
const floorSigned=(a,b)=>a>=0n?a/b:-ceil(-a,b);
const ceilSigned=(a,b)=>-floorSigned(-a,b);
function fact(n){let r=1n;for(let k=2n;k<=BigInt(n);k++)r*=k;return r}
function atanInv(k){
  let lo=0n,hi=0n;
  for(let j=0;j<32;j++){
    const den=BigInt(2*j+1)*k**BigInt(2*j+1);
    const a=T/den,b=ceil(T,den);
    if(j%2===0){lo+=a;hi+=b}else{lo-=b;hi-=a}
  }
  hi+=ceil(T,65n*k**65n); // first omitted positive term
  return [lo,hi];
}
const [a,b]=atanInv(5n), [c,d]=atanInv(239n);
const piLo=16n*a-4n*d,piHi=16n*b-4n*c;
if(!(3n*T<piLo&&piHi<4n*T))throw Error("Machin bounds");
if(!(4n**41n*T<fact(41)&&4n**42n*T<fact(42)))throw Error("Taylor remainder");
function prodPositive(a,b){return [a[0]*b[0]/T,ceil(a[1]*b[1],T)]}
function trig(k,odd){
  if(k===0)return odd?[0,0]:[S,S];
  if(k===M)return odd?[0,0]:[-S,-S];
  if(k===M/2)return odd?[S,S]:[0,0];
  const x=[piLo*BigInt(k)/MB,ceil(piHi*BigInt(k),MB)];
  let p=[T,T],lo=0n,hi=0n;
  for(let n=0;n<=40;n++){
    if(n%2===(odd?1:0)){
      const j=(n-(odd?1:0))/2;
      const r=p[0]/fact(n),s=ceil(p[1],fact(n));
      if(j%2===0){lo+=r;hi+=s}else{lo-=s;hi-=r}
    }
    p=prodPositive(p,x);
  }
  lo-=1n;hi+=1n; // first omitted term has magnitude <1/T
  return [Number(floorSigned(lo*SB,T)),Number(ceilSigned(hi*SB,T))];
}
const sn=Array.from({length:M+1},(_,k)=>trig(k,true));
const cs=Array.from({length:M+1},(_,k)=>trig(k,false));
const maxsq=(a,b)=>Math.max(a*a,b*b);
const minsq=(a,b)=>a<=0&&b>=0?0:Math.min(a*a,b*b);
function outside(h0,h1,x0,x1,y0,y1){
 return maxsq(x0+h0,x1+h1)+y1*y1<Q2||
        maxsq(x0-h1,x1-h0)+y1*y1<Q2;
}
function boundAngle(h0,h1,x0,x1,y0,y1){
  const D=Math.max(minsq(x0,x1)+y0*y0-h1*h1,Q2-2*h1*h1);
  const C0=2*h0*y0,C1=2*h1*y1;
  let lo=0,hi=M;
  while(hi-lo>1){
    const k=Math.floor((lo+hi)/2);
    const s=D>=0?sn[k][0]:sn[k][1];
    const C=k<=M/2?C1:C0;
    const test=s*D-cs[k][1]*C;
    if(!Number.isSafeInteger(test))throw Error("integer range");
    if(test>=0)hi=k;else lo=k;
  }
  // hi=M is unconditional; every smaller accepted hi has passed an exact inequality.
  return hi;
}
const stack=[[Q/2,Number(ceil(49n*BigInt(Q),40n)),-3*Q,0,0,3*Q,-3*Q,3*Q,0,3*Q,0]];
let nodes=0,ex=0,ang=0,splits=0,depth=0;
while(stack.length){
  const box=stack.pop();nodes++;depth=Math.max(depth,box[10]);
  const [h0,h1,x0,x1,y0,y1,X0,X1,Y0,Y1]=box;
  if(y0>Y1 || outside(h0,h1,x0,x1,y0,y1) || outside(h0,h1,X0,X1,Y0,Y1)
      || maxsq(x0-X1,x1-X0)+maxsq(y0-Y1,y1-Y0)<Q2){ex++;continue}
  const ap=boundAngle(h0,h1,x0,x1,y0,y1),aq=boundAngle(h0,h1,X0,X1,Y0,Y1);
  if(20*Q*(ap+aq)<=M*(40*h0-9*Q)){ang++;continue}
  let k=0,width=0;
  for(let i=0;i<10;i+=2){const w=(box[i+1]-box[i])*(i===0?3:1);if(w>width){width=w;k=i}}
  const mid=Math.floor((box[k]+box[k+1])/2);
  if(!(box[k]<mid&&mid<box[k+1]))throw Error("unresolved box "+JSON.stringify(box));
  const right=box.slice();box[k+1]=mid;right[k]=mid;box[10]++;right[10]++;
  stack.push(box,right);splits++;
}
if(nodes!==2*splits+1||ex+ang!==splits+1)throw Error("cover accounting");
const report={nodes,excluded:ex,angleLeaves:ang,splits,maxDepth:depth,remaining:stack.length};
if(typeof console!=="undefined")console.log(JSON.stringify(report));
