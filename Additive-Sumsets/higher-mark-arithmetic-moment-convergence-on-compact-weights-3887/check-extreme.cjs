"use strict";
// Exact arithmetic and integer perturbation regression, not a proof of the tail estimate.
const gcd=(x,y)=>{x=Math.abs(x);y=Math.abs(y);while(y)[x,y]=[y,x%y];return x};
const mod=(x,b)=>((x%b)+b)%b;
function req(x,m){if(!x)throw new Error(m)}
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
function* cube(d,A,v=[]){if(v.length===d)yield v;else for(let x=-A;x<=A;x++)yield* cube(d,A,[...v,x]);}
const det=(a,b,c)=>a[0]*(b[1]*c[2]-b[2]*c[1])-b[0]*(a[1]*c[2]-a[2]*c[1])+c[0]*(a[1]*b[2]-a[2]*b[1]);
let witnesses=0,composite=0,relations=0,zeroLayer=0,nonzeroLayer=0;
for(let b=5;b<=21;b++) for(let p1=1;p1<b;p1++)for(let p2=p1+1;p2<b;p2++)for(let p3=p2+1;p3<b;p3++){
 const p=[p1,p2,p3];if(p.reduce(gcd,b)!==1)continue;
 for(let scalar=1;scalar<b;scalar++){
  const a=p.map(x=>mod(scalar*x+Math.floor(b/2),b)-Math.floor(b/2));
  if(Math.max(...a.map(Math.abs))>3)continue;
  const g=a.reduce(gcd,b),l=b/g,y=a.map(x=>x/g);
  let h=-1;for(let j=0;j<l;j++)if(gcd(j,l)===1&&p.every((x,i)=>mod(x-j*y[i],l)===0)){req(h<0,"two h");h=j}
  req(h>=0,"missing h"); const k=p.map((x,i)=>(x-h*y[i])/l);
  req(k.every(Number.isInteger),"nonintegral lifts"); witnesses++; if(g>1)composite++;
  for(const z of cube(3,2)){
   const aDot=dot(y,z),pDot=dot(p,z);
   const isRelation=pDot%b===0;
   if(!isRelation)continue;
   req(aDot%l===0,"layer");
   const m=aDot/l, u3=-pDot/b,u0=-z.reduce((s,x)=>s+x,0)-u3;
   req(g*u3===-(h*m+dot(k,z)),"endpoint slope");
   if(m===0){req(u0+z.reduce((s,x)=>s+x,0)+u3===0&&dot(y,z)===0&&dot(k,z)+g*u3===0,"zero layer");zeroLayer++}
   else nonzeroLayer++;
   relations++;
  }
 }
}
let solves=0,singular=0;
for(const a of cube(2,2))for(const b of cube(2,2))for(const c of cube(2,2)){
 const cols=[a,b,c].map(v=>[1,...v]), [x,y,z]=cols,D=det(x,y,z);
 if(D===0){singular++;continue}
 const rhs=[2,5,-3],eps=Math.sign(D),v=[det(rhs,y,z),det(x,rhs,z),det(x,y,rhs)].map(t=>-eps*t);
 for(let j=0;j<3;j++)req(x[j]*v[0]+y[j]*v[1]+z[j]*v[2]+Math.abs(D)*rhs[j]===0,"integer pivot");
 solves++;
}
console.log({witnesses,composite,relations,zeroLayer,nonzeroLayer,solves,singular});
