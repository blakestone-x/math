"use strict";
// Standalone bounded integer certificate: node check.cjs.

const model=[
 [1,[[0,0,0]]],
 [2,[[0,0,0],[1,1,0]]],
 [2,[[0,0,0],[1,0,1]]],
 [2,[[0,0,0],[1,1,1]]],
 [3,[[0,0,0],[1,1,1],[2,2,2]]],
 [4,[[0,0,0],[2,1,1],[0,2,2],[2,3,3]]],
 [4,[[0,0,0],[1,1,2],[2,2,0],[3,3,2]]],
 [4,[[0,0,0],[0,2,2],[2,0,2],[2,2,0]]]
];
const mod=(a,b)=>(a%b+b)%b;
function scan(S,cap,depth){
 const stats=[];
 for(const [k,Q] of model){
   let levels=[],unresolved=0,worst=null;
   function verify(a,b,c,d,E,l){
     levels[l]=(levels[l]||0)+1;
     const D=cap*k*E, vv=[a,b,c];
     for(let m=1;m*k<cap;m++)for(const q of Q){
       const f=vv.map((z,i)=>{const x=mod(m*z*cap*k+q[i]*cap*E,D);return Math.min(D,2*Math.min(x,D-x)+2*m*cap*k)});
       if(Math.max(f[0],m*k*k*(E-d+1))+Math.max(f[1],m*k*k*(d+1))+Math.max(f[2],m*k*k*E)<2*D)return;
     }
     if(l===depth){unresolved++;if(!worst)worst=[a,b,c,d,E];return;}
     for(const p of [-1,1])for(const q of [-1,1])for(const r of [-1,1])for(const w of [-1,1])verify(2*a+p,2*b+q,2*c+r,2*d+w,2*E,l+1);
   }
   for(let a=0;a<S;a++)for(let b=0;b<S;b++)for(let c=0;c<S;c++)for(let d=0;d<S;d++)verify(2*a+1,2*b+1,2*c+1,2*d+1,2*S,0);
   stats.push([k,Q,levels,unresolved,worst]);
 }
 return stats;
}

const result=scan(4,7,4);
if(result.some(([, , , unresolved])=>unresolved!==0))throw Error("Uncovered boxes: "+JSON.stringify(result));
console.log(JSON.stringify(result));
