// Finite exact regressions for 0304's oscillator and mobile countdown primitives.
// Does not replace the all-stage symbolic machine construction or hierarchy proof.
function assert(c,m){if(!c)throw Error(m);}
let oscillatorSteps=0,oscillatorCells=0,blockCases=0;
for(let k=2;k<=250;k++){
 let x=Array(k).fill(0);x[0]=1;let seen=new Set(),pulses=0;
 // Token state +1 right, -1 left, 0 absent. End labels are immutable.
 for(let t=0;t<2*k;t++){
  let sig=x.join();assert(!seen.has(sig),"premature oscillator return");seen.add(sig);if(x[0]===1)pulses++;
  let y=Array(k).fill(0);
  for(let j=0;j<k;j++){
   // inward reflected token or nearest neighbor that is permitted to move.
   let z=[j===k-1&&x[j]===1?-1:0,j===0&&x[j]===-1?1:0,j>0&&x[j-1]===1?1:0,j+1<k&&x[j+1]===-1?-1:0].filter(a=>a!==0);
   assert(z.length<=1,"oscillator collision");if(z.length)y[j]=z[0];
  }
  assert(y.filter(a=>a!==0).length===1,"token lost");
  x=y;oscillatorSteps++;oscillatorCells+=k;
 }
 assert(x[0]===1&&x.slice(1).every(a=>a===0)&&pulses===1,"not period 2k");blockCases++;
}
let countdownCases=0,mobileSteps=0,mobileWrites=0;
for(let f=2;f<=256;f++){
 for(let target of [1,Math.ceil(f/2),f-1]){
  let c=f,u=f-target,A=new Map(),stationary=new Map([[f,"frontier"]]),leftmost=f;
  function write(i,x){leftmost=Math.min(leftmost,i);mobileWrites++;if(x===null)A.delete(i);else A.set(i,x);}
  write(c,"L");for(let j=1;j<=u;j++)write(c+j,"X");write(c+u+1,"R");
  for(let step=0;step<f-target;step++){
   assert(A.size===u+2&&A.get(c)==="L"&&A.get(c+u+1)==="R","bad countdown invariant");
   for(let j=1;j<=u;j++)assert(A.get(c+j)==="X","bad tally");
   if(u===1){write(c-1,"L");write(c,"R");write(c+1,null);write(c+2,null);}
   else{write(c-1,"L");write(c,"X");write(c+u-1,"R");write(c+u,null);write(c+u+1,null);}
   c--;u--;mobileSteps++;
  }
  assert(c===target&&u===0&&A.size===2&&A.get(c)==="L"&&A.get(c+1)==="R","wrong final cursor");
  write(c,null);write(c+1,null);
  assert(A.size===0&&leftmost===target&&stationary.get(f)==="frontier","cleanup or bound");
  countdownCases++;
 }
}
console.log({blockCases,oscillatorSteps,oscillatorCells,countdownCases,mobileSteps,mobileWrites});
