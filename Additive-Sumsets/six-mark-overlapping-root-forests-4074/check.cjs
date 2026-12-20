"use strict";
// Exact bounded-integer dyadic cover. Node.js: node check.cjs

const mod=(a,b)=>(a%b+b)%b;
function fold(z,D){
 const T=z.reduce((a,b)=>a+b,0);
 const f=z.map(x=>mod(x,D)).sort((a,b)=>b-a);
 const M=(f.reduce((s,x)=>s+x,0)-T)/D;
 if(!Number.isInteger(M))throw Error("bad");
 return M<=0||M>=z.length?Math.abs(T):2*f.slice(M).reduce((s,x)=>s+x,0)-T;
}
function scan(start,cap,depth){
 let stats=[],maxbad=[];
 for(const [k,sign] of [[1,1],[2,1],[3,1],[3,-1]]){
  let here=[],tbd=0,worst;
  function verify(a,b,c,d,E,l){
   here[l]=(here[l]||0)+1;
   const D=6*cap*E;
   for(let m=1;m*k<cap;m++)for(let h=0;h<k;h++){
    const T=m*k*6*(E-d),Y=m*k*6*d, Z=m*k*6*E;
    let u0=6*cap*m*a,u1=6*cap*m*b,u2=-T-u0-u1,
        v0=6*cap*m*c,v1=-Y-v0;
    if(k===2){u1+=h*D/2;u2-=h*D/2;v0+=h*D/2;v1-=h*D/2;}
    if(k===3){u0+=sign*h*D/3;u1+=sign*h*D/3;u2-=sign*2*h*D/3;v0+=h*D/3;v1-=h*D/3;}
    const bound=fold([u0,u1,u2],D)+fold([v0,v1],D)+Z+6*m*(6*cap+2*k);
    if(bound<2*D)return;
   }
   if(l===depth){tbd++;if(!worst)worst=[a,b,c,d,E];return;}
   for(const p of [-1,1])for(const q of [-1,1])for(const r of [-1,1])for(const s of [-1,1])verify(2*a+p,2*b+q,2*c+r,2*d+s,2*E,l+1);
  }
  for(let a=0;a<start;a++)for(let b=0;b<start;b++)for(let c=0;c<start;c++)for(let d=0;d<start;d++)verify(2*a+1,2*b+1,2*c+1,2*d+1,2*start,0);
  stats.push([k,sign,here,tbd,worst]);
 }
 return stats;
}
const result=scan(4,7,4);
if(result.some(([, , , unresolved])=>unresolved!==0)) throw Error("Uncovered boxes: "+JSON.stringify(result));
console.log(JSON.stringify(result));
