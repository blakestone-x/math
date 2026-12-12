"use strict";
const check=(v,msg)=>{if(!v)throw new Error(msg);};
function endUpdate(x,i=0){
  return x.filter((_,j)=>j!==i).concat(1n+x.reduce((a,b)=>a+b,0n));
}
const D=(m,n)=>{
  const a=[];for(let k=0;k<m;k++)a.push(2n**BigInt(k));
  for(let k=m;k<=n;k++)a.push(1n+a.slice(k-m,k).reduce((x,y)=>x+y,0n));
  return a;
};
const d2=D(2,90),d3=D(3,90),states=[[0n,0n,0n]];
for(let n=1;n<=90;n++)states.push(endUpdate(states[n-1]));
function bestNoncycle(n){
  let best=0n;
  for(let j=1;j<=n;j++){
    const x=states[j-1], i=x.findIndex(v=>v>x[0]);
    if(i<0)continue;
    let y=endUpdate(x,i);
    for(let r=j;r<n;r++)y=endUpdate(y);
    const total=1n+y.reduce((a,b)=>a+b,0n);
    if(total>best)best=total;
  }
  return best;
}
function penalty(n){
  let x=3n*d2[n];for(let i=0;i<=n;i++)x+=2n*d2[i]*d2[n-i];
  return x;
}
check(183n**3n<100n*183n**2n+10000n*183n+1000000n,"cubic bound");
check(162n**2n>100n*162n+10000n,"quadratic bound");
check(61n**89n>64n*(8n*89n+14n)*54n**89n,"asymptotic start");
check(61n*(8n*89n+14n)>54n*(8n*90n+14n),"asymptotic monotonicity");
for(let n=72;n<89;n++)check(d3[n]-bestNoncycle(n)>penalty(n),"finite bridge "+n);
function cycle(w){
  return new Set(w.slice(0,3)).size===Math.min(w.length,3)&&
    w.every((x,j)=>j<3||x===w[j-3]);
}
function literal(w){
  const out=new Set([""]);
  for(let m=1;m<2**w.length;m++){
    let s="";for(let i=0;i<w.length;i++)if(m&(1<<i))s+=w[i];
    out.add(s);
  }
  return BigInt(out.size);
}
let cases=0;
for(let n=2;n<=7;n++){
  let best=0n,other=0n;
  function rec(w){
    if(w.length<n){for(let i=1;i<=3;i++)rec(w.concat(i));return;}
    cases++;const c=literal(w);
    if(c>best)best=c;
    if(!cycle(w)&&c>other)other=c;
  }
  rec([]);check(best===d3[n]&&other===bestNoncycle(n),"literal subword maximum "+n);
}
console.log({literalWords:cases,bridge:"72 through 88",cutoff:72,gap72:String(d3[72]-bestNoncycle(72)),penalty72:String(penalty(72))});
