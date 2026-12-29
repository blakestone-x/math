#!/usr/bin/env node
"use strict";
// Independent module closure; uses the supplied verifier's coefficient/Cartier
// transitions only, never its closeModule implementation.
const fs=require('fs'),vm=require('vm'),path=require('path');
const src=process.argv[2]||path.join(__dirname,'verify.js');
const source=fs.readFileSync(src,'utf8').split('function closeModule(')[0].replace('const makeLambda=','var makeLambda=');
const context={require,console};vm.createContext(context);vm.runInContext(source,context);
const {makeLambda,makeCross,verifyCF}=context;
const mod=(x,m)=>(x%m+m)%m;
function separateClosure({N,modulus,states,seeds,alphabet,step,output,accept}){
 const U=Array.from({length:states},()=>new Map()),T=Array.from({length:states},()=>new Map()),Q=[],count=Array(states).fill(0),units=Array(states).fill(0),torsion=Array(states).fill(0);
 function basis3(v,B){
  for(const p of [...B.keys()].sort((a,b)=>a-b)){const f=v[p],b=B.get(p);if(f)for(let j=p;j<N;j++)v[j]=mod(v[j]-f*b[j],3)}
  const p=v.findIndex(x=>x!==0);if(p<0)return false;
  if(v[p]===2)for(let j=p;j<N;j++)v[j]=mod(2*v[j],3);
  B.set(p,v);return true;
 }
 function queue(w,s){if(accept(s)&&output(w,s)!==0)throw Error('output failed '+s);Q.push([w,s]);count[s]++}
 function insert(v,s){
  if(modulus===3){if(basis3(v,U[s])){units[s]++;queue(v,s)}return}
  // Eliminate known free residue pivots with actual Z9 operations.
  // Earlier pivot coordinates can reacquire a multiple of 3, but no unit.
  for(const p of [...U[s].keys()].sort((a,b)=>a-b)){const f=v[p],b=U[s].get(p);if(f)for(let j=0;j<N;j++)v[j]=mod(v[j]-f*b[j],9)}
  const p=v.findIndex(x=>x%3!==0);
  if(p>=0){const f=[0,1,5,0,7,2,0,4,8][v[p]];for(let j=0;j<N;j++)v[j]=mod(v[j]*f,9);U[s].set(p,v);basis3(v.map(x=>x%3),T[s]);units[s]++;queue(v,s);}
  else {const w=v.map(x=>x/3);if(basis3(w,T[s])){torsion[s]++;queue(w.map(x=>3*x),s)}}
 }
 for(const [w,s]of seeds)insert(w,s);
 for(let i=0;i<Q.length;i++){const [v,s]=Q[i];for(const a of alphabet){const [w,t]=step(v,s,a);insert(w,t)}}
 return {count,units,torsion,transitions:Q.length*alphabet.length};
}
verifyCF();
for(let d=0;d<3;d++){
 const A=makeLambda(1),D=A.dim,N=D+1,w=new Uint8Array(N);w.set(A.transition(A.x0,d));w[D]=1;
 console.log('lambda3 alt',d,separateClosure({N,modulus:3,states:1,seeds:[[w,0]],alphabet:[0,1,2],accept:()=>true,output:w=>(A.out(w.slice(0,D))+d*w[D])%3,step:(w,s,a)=>{const y=new Uint8Array(N);y.set(A.transition(w.slice(0,D),a));y[D]=w[D];return[y,0]}}))
}
{
 const A=makeLambda(2),D=A.dim,N=D+4,w=new Uint8Array(N);w.set(A.transition(A.x0,0));w[D]=1;const tab=[[1,2,3],[1,3,2],[2,2,2],[3,3,3]];
 console.log('lambda9 alt',separateClosure({N,modulus:9,states:1,seeds:[[w,0]],alphabet:[0,1,2],accept:()=>true,output:w=>mod(A.out(w.slice(0,D))-3*w[D+2]-6*w[D+3],9),step:(w,s,a)=>{const y=new Uint8Array(N);y.set(A.transition(w.slice(0,D),a));for(let k=0;k<4;k++)y[D+tab[k][a]]=mod(y[D+tab[k][a]]+w[D+k],9);return[y,0]}}))
}
{
 const A=makeCross(),N=A.N,seeds=[],alphabet=[];for(let c=0;c<5;c++)for(let l=0;l<3;l++)seeds.push([A.transition(A.initial(c),l,0),l===0?1:2]);for(let l=0;l<3;l++)for(let k=0;k<3;k++)alphabet.push([l,k]);
 console.log('cross alt',separateClosure({N,modulus:9,states:3,seeds,alphabet,accept:s=>s===0,output:w=>A.output(w),step:(w,s,[l,k])=>[A.transition(w,l,k),l<k?0:l>k?2:s]}))
}
