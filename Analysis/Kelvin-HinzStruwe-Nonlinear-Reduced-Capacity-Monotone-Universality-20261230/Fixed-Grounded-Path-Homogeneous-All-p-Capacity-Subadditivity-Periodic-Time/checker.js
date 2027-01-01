// Exact rational certificate for p=4,t=1/5 on unweighted grounded path A-C-D-B.
// Coordinate order A,B,C,D; all free vertices have one grounded edge.
// Every z represents z/M. Integer residual = 5*M^3*(v+t L_4 v).
const M=1000000n;
const W=[[0n,0n,1n,0n],[0n,0n,0n,1n],[1n,0n,0n,1n],[0n,1n,1n,0n]];
const h=[2000000n,1000000n,2000000n,1000000n];
function F(x,i){return 5n*x[i]*M*M+x[i]**3n+W[i].reduce((s,w,j)=>s+w*(x[i]-x[j])**3n,0n)}
function check(test,msg){if(!test)throw Error(msg)}
const phi=h.map((_,i)=>F(h,i));
check(phi.every(x=>x>0n),"positive phi");
const denom=5n*M**4n;
const anchors=[[1,[2000000n,5n,549251n,28272n]],[2,[0n,1000000n,441n,130560n]],[3,[2000000n,1000000n,555007n,140615n]]];
function capacityNumer(z){return z.reduce((s,x,i)=>s+x*phi[i],0n)}
const rows=anchors.map(([mask,anchor])=>{
  const lo=anchor.map((x,i)=>(mask>>i&1)?x:x-2n);
  const hi=anchor.map((x,i)=>(mask>>i&1)?x:x+2n);
  const flo=lo.map((_,i)=>(mask>>i&1)?null:F(lo,i));
  const fhi=hi.map((_,i)=>(mask>>i&1)?null:F(hi,i));
  for(let i=0;i<4;i++){
    if(mask>>i&1){check(lo[i]===h[i]&&hi[i]===h[i],"obstacle exact");}
    else{check(flo[i]<=0n,"lower residual");check(fhi[i]>=0n,"upper residual");}
  }
  return {mask,lo,hi,flo,fhi,capacityLower:capacityNumer(lo),capacityUpper:capacityNumer(hi)};
});
const gap=rows[2].capacityLower-rows[0].capacityUpper-rows[1].capacityUpper;
check(gap>0n,"strict positive union excess");
check(gap*10000000n>=19356n*denom,"certified decimal lower bound");
const output=JSON.stringify({phiNumerator:phi,phiDenominator:5n*M**3n,rows,capacityDenominator:denom,gapNumerator:gap,gapLower:"0.0019356",result:"PASS"},(_,v)=>typeof v==="bigint"?v.toString():v,2);
if(typeof text==="function")text(output);else console.log(output);
