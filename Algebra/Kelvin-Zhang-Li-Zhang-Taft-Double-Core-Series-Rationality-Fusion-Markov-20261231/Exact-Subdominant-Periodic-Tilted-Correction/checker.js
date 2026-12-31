// Exact finite corroboration of the phase congruence and deterministic parity.
let count=0, good=0, bad=0, checks=0;
function gcd(a,b){return b?gcd(b,a%b):Math.abs(a)}
function mod(a,b){return ((a%b)+b)%b}
const types=[];
for(let a=-3;a<=3;a++)for(let e=0;e<2;e++)types.push([a,e]);
for(let mask=1;mask<1<<types.length;mask++){
  const U=types.filter((_,i)=>mask>>i&1);
  if(!U.some(([a])=>a<0)||!U.some(([a])=>a>0))continue;
  const [a0,e0]=U[0];
  let h=0;
  for(const [a,e] of U)h=gcd(h,a-a0);
  const eta=[0,1].filter(q=>U.every(([a,e])=>mod(e-e0-q*(a-a0)/h,2)===0));
  if(eta.length>1)throw Error("duplicate parity");
  const phases=[];
  for(let r=0;r<2*h;r++)
    if(U.every(([a,e])=>mod((a-a0)*r-(e-e0)*h,2*h)===0))phases.push(r);
  const expected=eta.length?Array.from({length:h},(_,i)=>2*i+eta[0]):[];
  if(phases.join()!=expected.join())throw Error("phase");
  count++;
  if(eta.length)good++;else bad++;
  if(eta.length){
    const q=eta[0];
    let cur=new Set(["0,0"]);
    for(let m=1;m<=5;m++){
      const next=new Set();
      for(const ap of cur){
        const [a,p]=ap.split(",").map(Number);
        for(const [b,e]of U)next.add([a+b,(p+e)%2].join(","));
      }
      for(const ap of next){
        const [a,p]=ap.split(",").map(Number);
        if(mod(a-m*a0,h)||mod(p-m*e0-q*(a-m*a0)/h,2))throw Error("parity");
        checks++;
      }
      cur=next;
    }
  }
}
console.log(JSON.stringify({count,good,bad,checks}));
