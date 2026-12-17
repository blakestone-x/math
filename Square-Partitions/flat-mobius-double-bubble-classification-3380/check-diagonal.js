// Exact rational guards for the four diagonal examples in theorem.md.
// Run: node check-diagonal.js
const S = 10n ** 18n;
const q = (n,d=1n) => [n*S/d, (n*S+d-1n)/d];
const add = ([a,b],[c,d]) => [a+c,b+d];
const sub = ([a,b],[c,d]) => [a-d,b-c];
const mul = ([a,b],[c,d]) => {
  if (a<0n || c<0n) throw Error("negative factor");
  return [a*c/S,(b*d+S-1n)/S];
};
const floorSqrt = n => {
  let a=0n,b=n+1n;
  while (b-a>1n) {const z=(a+b)/2n; if(z*z<=n)a=z;else b=z;}
  return a;
};
const sqrt = ([a,b]) => [floorSqrt(a*S),floorSqrt(b*S)+1n];
const lt = ([a,b],[c,d],what) => {if(b>=c) throw Error(what);};
const pi = [q(314159n,100000n)[0],q(314160n,100000n)[1]];
const r3 = [q(173205n,100000n)[0],q(173206n,100000n)[1]];
const thirdPi=mul(pi,q(1n,3n));
const c=sqrt(sub(mul(thirdPi,q(8n)),mul(r3,q(2n))));
const k=mul(q(4n),sqrt(add(mul(thirdPi,q(2n)),mul(r3,q(1n,4n)))));
const h=add(thirdPi,mul(q(1n,2n),r3));
const M=sub(thirdPi,mul(q(1n,2n),r3));
const test=(n,d,winner)=>{
  const t=q(BigInt(n),BigInt(d)), F=mul(k,sqrt(t)), L=add(q(2n),mul(c,sqrt(t)));
  const x=sub(mul(q(2n),t),mul(q(1n,2n),M)), C=add(h,mul(q(4n),t)), B=q(4n);
  const scores={F,L,B};
  if(x[0]>0n&&x[1]<S)scores.C=C;
  else if(!(x[1]<0n||x[0]>S))throw Error("open chart boundary");
  if(!scores[winner])throw Error("missing witness");
  for(const [label,score] of Object.entries(scores))if(label!==winner)lt(scores[winner],score,winner+" vs "+label);
  if(n===2&&d===3){lt(q(3n),F,"cylinder plane");lt(q(3n),L,"cylinder lens");lt(q(1n,2n),x,"cylinder chain");}
};
test(1,100,"F");
test(1,5,"C");
test(2,3,"L");
test(1,1,"B");
globalThis.console?.log("PASS: four strict Möbius winners and cylinder contrast.");
"PASS";
