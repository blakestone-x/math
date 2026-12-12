"use strict";
const limit=100000, spf=new Uint32Array(limit+1);
for(let p=2;p<=limit;p++)if(!spf[p])for(let n=p;n<=limit;n+=p)if(!spf[n])spf[n]=p;
const inWindow=(d,m)=>d<=m && (d+m)**2n>=2n*m*m;
function countWindow(f){
  let m=1n, D=1n, s=0;
  for(const [p,a] of f){m*=p**BigInt(a);D*=BigInt(2*a+1);if(p>2n)s++;}
  let W=0n;
  function visit(i,d){
    if(d>m)return;
    if(i===f.length){if(inWindow(d,m))W++;return;}
    const [p,a]=f[i];
    for(let j=0;j<=2*a;j++,d*=p)visit(i+1,d);
  }
  visit(0,1n);
  if(BigInt(s+1)*W*W>3n*D*D)throw Error("window envelope at "+m);
  const T=(D+1n)/2n-W;
  if(6n*(1n+T)<D||1n+T>D)throw Error("positive comparison at "+m);
  return [m,W,D];
}
for(let n=1;n<=limit;n++){
  const f=[];let z=n;
  while(z>1){let p=spf[z],a=0;do{z/=p;a++;}while(z%p===0);f.push([BigInt(p),a]);}
  countWindow(f);
}
const P=[3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n];
let fixtures=0, boxes=0;
for(let s=1;s<=P.length;s++){
  countWindow(P.slice(0,s).map(p=>[p,1]));fixtures++;
  countWindow(P.slice(0,s).map((p,i)=>[p,i<3?2:1]).concat([[2n,3]]));fixtures++;
}
function choose(n,k){let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n+1-j)/BigInt(j);return c;}
for(let s=1;s<=7;s++){
  const ms=P.slice(0,s), exponents=ms.map((p,i)=>1+i%3);
  const m=ms.reduce((v,p,i)=>v*p**BigInt(exponents[i]),1n);
  function cells(i,d,live){
    if(i===s){
      let hits=0n;
      function cube(j,x){
        if(j===live.length){if(inWindow(x,m))hits++;return;}
        cube(j+1,x);cube(j+1,x*live[j]);
      }
      cube(0,d);const j=live.length;
      if(hits>choose(j,Math.floor(j/2)))throw Error("box antichain");
      boxes++;return;
    }
    const p=ms[i],a=exponents[i];
    cells(i+1,d*p**BigInt(2*a),live);
    for(let j=0;j<a;j++)cells(i+1,d*p**BigInt(2*j),[...live,p]);
  }
  cells(0,1n,[]);
}
for(let j=0;j<=160;j++){
  const c=choose(j,Math.floor(j/2));
  if(BigInt(j+1)*c*c>2n*(4n**BigInt(j)))throw Error("binomial bound");
}
console.log("PASS: "+limit+" exact window envelopes, "+fixtures+" additional BigInt large-prime-support fixtures, "+boxes+" Boolean boxes, 161 central-binomial bounds.");
