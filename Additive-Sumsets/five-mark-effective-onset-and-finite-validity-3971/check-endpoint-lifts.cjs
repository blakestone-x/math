"use strict";
const A1=[[6,4,1],[4,-4,-6],[2,4,-4]],A2=[[0,5,5],[8,2,-2],[-2,-4,4]];
const mult=(a,s)=>a.map((r,i)=>r.map(x=>s[i]*x));
const reps=[[A1,1],[mult(A1,[1,1,-1]),1],[mult(A1,[1,-1,1]),1],[mult(A1,[1,-1,-1]),1],
            [A2,2],[mult(A2,[1,1,-1]),2]];
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0),norm=a=>dot(a,a);
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
const det=(a,b,c)=>dot(a,cross(b,c));
const eq=(a,b)=>{const I=Array.from({length:3},(_,i)=>a.map(r=>r[i])),J=Array.from({length:3},(_,i)=>b.map(r=>r[i]));const D=det(...I);return J.every(v=>I.every((_,i)=>det(...I.map((u,j)=>i===j?v:u))%D===0));};
const list=[];
for(let x=-2;x<=2;x++)for(let y=-2;y<=2;y++)for(let z=-2;z<=2;z++)if(x||y||z)list.push([x,y,z]);
let count=0;for(let i=0;i<reps.length;i++){
const [A,cl]=reps[i], D=det(...A);
if(Math.abs(D)!==280||reps.slice(0,i).some(([B])=>eq(A,B)))throw Error("critical representatives");
const V=list.map(v=>({v,x:A.map(r=>dot(v,r))})).filter(({x})=>norm(x)<=100);
const shortest=Math.min(...V.map(({x})=>norm(x)));
const lifts=[];
for(const p of V.filter(({x})=>norm(x)===shortest))for(const q of V){
 if(2*Math.abs(dot(p.x,q.x))>shortest)continue;
 const g=norm(cross(p.x,q.x)); if(!g)continue;
 for(const u of V){
  if(D*det(p.v,q.v,u.v)!==280)continue;
  if(2*Math.abs(dot(p.x,u.x))>shortest)continue;
  const tmp=shortest*dot(q.x,u.x)-dot(p.x,q.x)*dot(p.x,u.x);
  if(2*Math.abs(tmp)>g||g>norm(cross(p.x,u.x)))continue;
  lifts.push([p.v,q.v,u.v]); // columns of V
 }
}
if(shortest!==(cl===1?48:45)||lifts.length!==(cl===1?4:8))throw Error("KZ-lift count "+lifts.length);
count+=lifts.length;
console.log(JSON.stringify({A,cl,D,shortest,KZlifts:lifts}));
}
if(count!==32)throw Error("expected 32 oriented critical lifts");
