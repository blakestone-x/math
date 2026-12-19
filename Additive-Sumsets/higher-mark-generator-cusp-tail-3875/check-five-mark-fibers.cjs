"use strict";
// Exact calculations: b, p_i and exponents stay < 2^53.
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
function check(){
let curves=0, fibers=0, candidates=0;
for(let m=2;m<=20;m++)for(let j=0;j<=2;j++){
  const L=4*m+1+2*m*j,b=2*m*L,p=[0,L,b-L,b-2*m,b];
  if(!(p[1]<p[2]&&p[2]<p[3]&&p.reduce(gcd)===1))throw Error("marks");
  const cols=[[1,1,0],[m,-m,0],[0,0,-L]];
  // det(cols)=b and each column satisfies the congruence: these generate the kernel.
  if(cols.some(z=>z.reduce((s,t,i)=>s+t*p[i+1],0)%b))throw Error("congruence");
  const degrees=new Set();
  for(let n=-(m-2);n<=m-2;n++){
    const U=[-(m-1)-n,m+n,-m+n,0,m-1-n];
    const pos=U.map(t=>Math.max(t,0)),neg=U.map(t=>Math.max(-t,0));
    const H=pos.reduce((s,t)=>s+t,0),w=pos.reduce((s,t,i)=>s+t*p[i],0);
    if(neg.reduce((s,t)=>s+t,0)!==H || neg.reduce((s,t,i)=>s+t*p[i],0)!==w ||
      pos.some((t,i)=>t&&neg[i]))throw Error("endpoints");
    if(degrees.has(H+","+w))throw Error("duplicate fiber");
    degrees.add(H+","+w);
    const members=[];
    for(let x1=0;x1<=H;x1++)for(let x2=0;x1+x2<=H;x2++)
      for(let x3=0;x1+x2+x3<=H;x3++){
        candidates++;
        const rest=w-p[1]*x1-p[2]*x2-p[3]*x3;
        if(rest<0||rest%b)continue;
        const x4=rest/b,x0=H-x1-x2-x3-x4;
        if(x0>=0)members.push([x0,x1,x2,x3,x4].join());
      }
    if(members.length!==2||!members.includes(pos.join())||!members.includes(neg.join()))
      throw Error(JSON.stringify({m,L,n,members}));
    fibers++;
  }
  curves++;
}
return {curves,fibers,candidates};
}
console.log(check());