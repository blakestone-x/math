'use strict';
// Floating-point illustration only; the proof is analytic.
function sample(){
  const b0=1/(2*Math.sin(.5)), cases=[["critical gap 2",b0,1],["supercritical gap 2",1.5*b0,1],["resonant gaps 2,2",1/Math.sin(1),2]],sizes=[100000,1000000],out=[];
  for(const [name,b,arity] of cases){
    let prev,earlier,count=0,next=0;
    for(let j=1;j<=sizes.at(-1)+arity;j++){
      const val=Math.floor((j+b*Math.sin(j))*Math.log(j)/2);
      if(arity===1&&j>=2&&val-prev===1)count++;
      if(arity===2&&j>=3&&val-prev===1&&prev-earlier===1)count++;
      earlier=prev;prev=val;
      if(j-arity===sizes[next]){
        const n=sizes[next++],L=Math.log(n),weight=arity===2?L*L:name.startsWith("critical")?Math.sqrt(L):L;
        out.push([name,n,count,(count*weight/n).toFixed(9)]);
      }
    }
  }
  return out;
}
for (const row of sample()) console.log(JSON.stringify(row));
