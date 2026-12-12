"use strict";
// Exact integer checks in a bounded range (all integers here are < 2^53).
function countSplit(n,h) {
  const N=(n+h)**2+h*h;
  let x=N,D=1;
  for(let p=2;p*p<=x;p++) {
    let e=0;
    while(x%p===0){x/=p;e++;}
    if(p%4===1)D*=e+1;
  }
  if(x>1&&x%4===1)D*=2;
  let E=0;
  for(let c=1;c<h;c++) if(Number.isInteger(Math.sqrt(N-c*c)))E++;
  const count=D-Number(Number.isInteger(Math.sqrt(N)))-2-2*E;
  return {count,E};
}
let checks=0;
for(let h=1;h<=20;h++){
  const b=Math.max(0,h%2?(h*h-2*h-5)/2:(h*h-2*h-2)/2);
  let last=0;
  for(let n=1;n<=Math.max(100,b+2);n++){
    const {count,E}=countSplit(n,h);
    if(E)last=n;
    if(n<=100){
      let actual=0;
      for(let a=1;a<n;a++)for(let b=1;b<n;b++)if(a*(a+2*h)+b*(b+2*h)===n*(n+2*h))actual++;
      if(actual!==count)throw Error(JSON.stringify({h,n,actual,count}));
      checks++;
    }
  }
  if(last!==b)throw Error(JSON.stringify({h,last,b}));
}
console.log({checks,sharpCutoffs:20});
