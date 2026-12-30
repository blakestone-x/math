// Independent exact small-m diagnostic for Panse's sharp centered bound.
// Enumerates all Kunz coordinate vectors with k_i in [1,4] for m=2..10.
// Numbers are small safe integers; no optimization or floating-point approximations.
let checked=0,eq=0,counts=[];
for(let m=2;m<=10;m++){
  const k=Array(m).fill(0);let total=0,tight=0;
  function rec(i){
    if(i<m){for(let a=1;a<=4;a++){k[i]=a;rec(i+1)}return}
    const w=k.map((a,j)=>a*m+j),c=Math.max(...w)-m+1;
    if(c<=3*m||c>4*m)return;
    for(let a=1;a<m;a++)for(let b=1;b<m;b++)if(w[a]+w[b]<w[(a+b)%m])return;
    const isS=x=>x>=0&&x>=w[x%m];
    const decomp=x=>{for(let a=m;a<=x-m;a++)if(isS(a)&&isS(x-a))return true;return false};
    let L=0,P=[],D=0;
    for(let x=0;x<c;x++)if(isS(x)){L++;if(x&&!decomp(x))P.push(x)}
    for(let x=c;x<c+m;x++)if(decomp(x))D++;
    const e=P.length,val=e*L-4*D,low=-e*(e-1)*(e-2)/6-e*(e-1),s=c-3*m,B=P.map(x=>x-m),sums=new Set;
    let cyc=true;
    for(let a=0;a<e;a++)for(let b=a;b<e;b++)for(let d=b;d<e;d++){
      const y=(B[a]+B[b]+B[d])%m;if(sums.has(y))cyc=false;sums.add(y)
    }
    const cond=e===1?true:(s>=2&&s<=m&&B[0]===0&&B[1]>=s&&3*B[e-1]<m+s&&cyc);
    if(val<low||(val===low)!==cond)throw Error(JSON.stringify({m,w,c,P,e,val,low,s,B,cyc,cond}));
    total++;if(val===low)tight++;
  }
  rec(1);checked+=total;eq+=tight;counts.push([m,total,tight]);
}
console.log(JSON.stringify({checked,eq,counts}));
