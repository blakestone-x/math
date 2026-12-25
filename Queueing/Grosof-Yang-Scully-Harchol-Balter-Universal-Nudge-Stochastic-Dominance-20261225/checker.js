// Exact integer-grid regression of Nudge pair indicator identity and gain/loss shifts.
// This checks finite piecewise interval algebra only, not workload level-crossing proof.
let indicators=0, shifts=0;
for(let L=2;L<=20;L++) for(let s=1;s<L;s++) for(let d=0;d<s;d++) for(let W=d+1;W<=30;W++) for(let t=0;t<=70;t++){
  const fc=+(W+L>t)+ +(W+L+s-d>t);
  const sw=+(W+L+s>t)+ +(W+s-d>t);
  const g=+(W+s-d<=t&&t<W+L), b=+(W+L+s-d<=t&&t<W+L+s);
  if(fc-sw!==g-b)throw Error([L,s,d,W,t]);
  indicators++;
}
for(let l1=4;l1<=24;l1++)for(let cap=2;cap<l1;cap+=2){
  const g=(l1-cap)/2;
  if(!Number.isInteger(g))continue;
  for(let L=l1;L<=l1+3;L++)for(let s=1;s<=cap;s++)for(let d=0;d<s;d++)for(let t=0;t<=50;t++){
    for(let w=Math.max(d+1,t-L-s+1);w<=t-L-s+d;w++)for(let y=t-L+1;y<=t-L+g;y++){
      if(!(y>d&&t-L<y&&y<=t-s+d&&y-w>0&&y-w<=cap+g&&cap+g<l1-g/2))throw Error([l1,cap,L,s,d,t,w,y]);
      shifts++;
    }
  }
}
console.log(JSON.stringify({indicators,shifts,status:"PASS"}));
