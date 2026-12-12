"use strict";
// Two algebraic fixtures for the square with two side-parallel diameters.
const check=(b,m)=>{if(!b)throw Error(m)};
for(const sign of [1n,-1n]){
  const zero=[0n,0n,0n,0n], scalar=n=>[BigInt(n),0n,0n,0n];
  const r=[0n,1n,0n,0n], t=[0n,0n,1n,0n];
  const add=(a,b)=>a.map((x,i)=>x+b[i]), neg=a=>a.map(x=>-x), sub=(a,b)=>add(a,neg(b));
  const scale=(a,m)=>a.map(x=>x*BigInt(m));
  const bb=(a,b)=>[a[0]*b[0]+2n*a[1]*b[1],a[0]*b[1]+a[1]*b[0]];
  const ab=(a,b)=>[a[0]+b[0],a[1]+b[1]];
  const mul=(a,b)=>{
    const a0=a.slice(0,2),a1=a.slice(2),b0=b.slice(0,2),b1=b.slice(2);
    const h=bb(a1,b1);
    return [
       ...ab(bb(a0,b0),bb(h,[0n,2n*sign])),
       ...ab(ab(bb(a0,b1),bb(a1,b0)),bb(h,[-2n*sign,-4n*sign]))
    ];
  };
  const eq=(a,b)=>a.every((x,i)=>x===b[i]);
  const d=(a,b)=>{let x=sub(a[0],b[0]),y=sub(a[1],b[1]);return add(mul(x,x),mul(y,y));};
  const sq=[[1,1],[1,-1],[-1,1],[-1,-1]].map(q=>q.map(scalar));
  const sent=[[r,t],[neg(r),t],[t,r],[t,neg(r)]];
  const pts=[...sq,...sent];
  check(eq(mul(r,r),scalar(2)),"r relation");
  check(eq(mul(t,t),sub(scale(r,2n*sign),mul(scale(add(scale(r,4),scalar(2)),sign),t))),"t relation");
  const old=new Map();
  for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){
    const z=d(pts[i],pts[j]);check(!eq(z,zero),"distinct fixed vertices");
    old.set(z.join(","),z);
  }
  check(old.size===8&&old.has(scalar(8).join(","))&&old.has(scalar(4).join(",")),"exact 8-level palette");
  const palette=[...old.values()], admissible=palette.filter(z=>!eq(z,scalar(8)));
  const A=pts.map(p=>p.map(z=>scale(z,8)));
  const extras=new Map();
  let area=0;
  for(const a of admissible)for(const b of admissible)for(const c of admissible)for(const e of admissible){
    const u=sub(e,a),v=sub(c,b),P=[add(u,v),sub(u,v)]; // P=8(x,y).
    const q=[a,b,c,e];
    if(!q.every((z,i)=>eq(d(P,A[i]),scale(z,64))))continue;
    area++;
    if(A.some(Q=>Q.every((z,i)=>eq(z,P[i]))))continue;
    if(!A.slice(4).every(Q=>admissible.some(z=>eq(d(P,Q),scale(z,64)))))continue;
    extras.set(P.map(z=>z.join(",")).join(";"),P);
  }
  console.log("fixture",String(sign),"palette",old.size,"square-compatible assignments",area,
              "additional points compatible with all eight endpoints",extras.size);
  check(extras.size===0,"unexpected additional point");
}
