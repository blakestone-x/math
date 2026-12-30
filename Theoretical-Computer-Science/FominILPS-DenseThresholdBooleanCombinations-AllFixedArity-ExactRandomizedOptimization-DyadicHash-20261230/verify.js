"use strict";
const assert=require("assert");
let seed=20261230;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let cases=0,tuples=0,collisionFree=0,overcounts=0,exactTrials=0;
const prod=lists=>lists.reduce((A,B)=>A.flatMap(a=>B.map(b=>a.concat([b]))),[[]]);
function pieces(vals,L){
  const set=new Set(vals),out=[];
  function rec(lo,len,depth,prefix){
    let all=true,any=false;
    for(let x=lo;x<lo+len;x++){const ok=set.has(x);all&&=ok;any||=ok;}
    if(!any)return;
    if(all){out.push([depth,prefix,lo,len]);return;}
    rec(lo,len/2,depth+1,prefix*2);rec(lo+len/2,len/2,depth+1,prefix*2+1);
  }
  rec(0,1<<L,0,0);
  return out;
}
for(let it=0;it<600;it++){
  const r=1+rnd(3),L=2+rnd(3),s=1<<L,B=2+rnd(9);
  // ternary block status: true=1 false=0 unknown=2
  const tables=Array.from({length:r},()=>Array.from({length:s},()=>rnd(3)));
  const truth=Array.from({length:1<<r},()=>!!rnd(2));
  const cost=xs=>xs.includes(2)||truth[xs.reduce((a,x,i)=>a+(x<<i),0)];
  const blocks=[];
  const statusSets=tables.map(row=>[0,1,2].map(z=>pieces(Array.from({length:s},(_,i)=>i).filter(i=>row[i]===z),L)));
  for(const status of prod(Array.from({length:r},()=>[0,1,2])))if(cost(status))
    for(const ps of prod(status.map((z,i)=>statusSets[i][z])))
      blocks.push({lambda:ps.map(p=>p[0]),prefix:ps.map(p=>p[1]),ps});
  const hash=new Map();
  function H(lambda,prefix){
    const k=lambda.join(",")+"/"+prefix.join(",");
    if(!hash.has(k))hash.set(k,rnd(B));return hash.get(k);
  }
  const marked=new Map(),byLambda=new Map();
  for(const box of blocks){
    const k=box.lambda.join(",");
    if(!marked.has(k)){marked.set(k,new Set());byLambda.set(k,[]);}
    byLambda.get(k).push(box);
    marked.get(k).add(H(box.lambda,box.prefix));
  }
  const lambdas=prod(Array.from({length:r},()=>Array.from({length:L+1},(_,i)=>i)));
  const data=Array.from({length:Math.min(s**r,150)},()=>Array.from({length:r},()=>rnd(s)));
  for(const x of data){
    const direct=Number(cost(x.map((v,i)=>tables[i][v])));
    const contains=blocks.filter(box=>box.ps.every(([d,p,lo,len],i)=>lo<=x[i]&&x[i]<lo+len));
    assert.equal(contains.length,direct);
    let hashed=0,wrong=false;
    for(const lambda of lambdas){
       const prefix=x.map((v,i)=>v>>(L-lambda[i]));
       const k=lambda.join(",");
       if(marked.get(k)?.has(H(lambda,prefix)))hashed++;
       if(byLambda.get(k)?.some(box=>box.prefix.some((p,i)=>p!==prefix[i])&&H(lambda,box.prefix)===H(lambda,prefix)))wrong=true;
    }
    assert(hashed>=direct);
    if(!wrong){assert.equal(hashed,direct);collisionFree++;}
    if(hashed>direct)overcounts++;
    tuples++;
  }
  cases++;
}
console.log("PASS disjoint forbidden-box cases:",cases);
console.log("PASS exact and one-sided hashed tuple comparisons:",tuples);
console.log("PASS collision-free tuple equalities:",collisionFree);
console.log("Observed conservative overcounts:",overcounts);
