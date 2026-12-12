"use strict";
const assert=require("node:assert/strict");
const CAP=693;
const sq=n=>{const r=Math.round(Math.sqrt(n));return r*r===n;};
const possible=d=>d>=7&&d!==10;
const low=Array.from({length:CAP+1},(_,d)=>{let t=d-2;while(t>0&&2*t*t>d*d)t-=2;return t+2;});
function finish(A,y){
 if(!(y>A&&A>0))return null;
 const n2=y*y-A*A;
 if(!(A*A>n2&&n2>0&&sq(n2)))return null;
 const n=Math.round(Math.sqrt(n2));return [n,A-n];
}
function primary(d,e,t,u){
 const den=2*(d*u-e*t);
 const num=e*(t*t-d*d)-d*(u*u-e*e);
 if(num%den)return null;
 const y=num/den, a2=2*t*y+t*t-d*d;
 if(a2%(2*d))return null;
 return finish(a2/(2*d),y);
}
function secondary(d,e,t,u){
 const g=d-t,h=e-u,delta=d*u-e*t;
 const den=2*delta,m=g*h*(e+u-d-t);
 if(m%den)return null;
 const B=m/den,num=2*t*B-g*(d+t);
 if(num%(2*g))return null;
 const A=num/(2*g),n2=B*(2*A+B);
 if(!(B>0&&A>0&&n2>0&&A*A>n2&&sq(n2)))return null;
 const n=Math.round(Math.sqrt(n2));return [n,A-n];
}
function exact(solver,adjacent){
 const all=[],multiplicity=Array(13).fill(null),ties=Array(13).fill(0);
 let triples=0;
 for(let e=14;e<=CAP;e++){
  const intervals=new Map();
  for(let d=7;d<=e-7;d++){
   const f=e-d;if(!possible(d)||!possible(f))continue;
   for(let t=d-2;t>=low[d];t-=2){
    let w0=Math.max(low[f],Math.floor(f*t/d)+1);if((f-w0)%2)w0++;
    for(let v=adjacent?w0:low[e];v<(adjacent?f:e);v+=2){
     const u=adjacent?t+v:v,w=u-t;
     if(!adjacent&&(w<low[f]||w>=f||d*w<=f*t))continue;
     const z=solver(d,e,t,u);if(!z)continue;
     const [n,k]=z;
     assert(n>0&&k>0&&n<e**3/16&&k<e**3/16);
     assert([k,k+d,k+e].every(j=>sq(n*n+(n+j)**2)));
     triples++;
     intervals.set(n+","+k,z);
    }
   }
  }
  for(const [n,k] of intervals.values()){
   const shifts=[];
   if(adjacent){
    for(let i=k;i<=k+e;i++)if(sq(n*n+(n+i)**2))shifts.push(i);
   }else{
    const M=n%2?n:n/2;
    for(let v=1;v<=M;v++){
     if(M*M-v*v<=2*M*v)break;
     if(M*M%v)continue;
     const i=(M*M/v-v)/(n%2?2:1)-n;
     if(k<=i&&i<=k+e)shifts.push(i);
    }
    shifts.reverse();
   }
   assert(shifts.length>=3&&shifts[0]===k&&shifts.at(-1)===k+e);
   all.push([e,n,k,shifts]);
   for(let r=3;r<=shifts.length&&r<multiplicity.length;r++){
    if(!multiplicity[r])multiplicity[r]={e,n,shifts};
    if(multiplicity[r].e===e)ties[r]++;
   }
  }
 }
 all.sort((a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2]);
 return {all,triples,multiplicity,ties};
}
const a=exact(primary,true),b=exact(secondary,false);
assert.deepEqual(a.all,b.all);assert.equal(a.triples,b.triples);
const minima=a.multiplicity.slice(3);
assert.deepEqual(minima.map(x=>x.e),[28,65,99,158,224,265,316,468,589,693]);
assert.deepEqual(a.ties.slice(3),Array(10).fill(1));
assert.equal(a.triples,6120);assert.equal(a.all.length,3529);
console.log(JSON.stringify({CAP,triples:a.triples,intervals:a.all.length,minima,ties:a.ties.slice(3)}));
