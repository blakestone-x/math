"use strict";
const eq=(x,y,s)=>{if(x!==y)throw Error(s+" "+x+" "+y);};
function combos(n,r,visit,p=[],i=0){if(!r)return visit(p);for(let z=i;z+r<=n;z++){p.push(z);combos(n,r-1,visit,p,z+1);p.pop();}}
function pattern(values){const ord=[...values].sort((x,y)=>x-y);return values.map(x=>ord.indexOf(x)+1).join("");}
function add(M,k,c=1){M.set(k,(M.get(k)||0)+c);}
let records=0,signatures=0,identity=0,rare=0;
const cache=new Map();
function signaturesOf(tokens,R){
 const key=tokens.join(",")+":"+R;
 if(cache.has(key))return cache.get(key);
 const out=new Map(),x=[];
 function go(b,need){
  if(b===tokens.length){
   if(need)return;
   const y=x.map((obj,r)=>({...obj,r:r+1})).sort((u,v)=>u.stage-v.stage||u.b-v.b||v.offset-u.offset);
   add(out,y.map(obj=>obj.r).join(""));signatures++;return;
  }
  for(let z=1;z<=Math.min(tokens[b].length,need-(tokens.length-b-1));z++)combos(tokens[b].length,z,I=>{
   for(const offset of I)x.push({stage:+tokens[b][offset],b,offset});
   go(b+1,need-z);x.length-=z;
  });
 }
 go(0,R);cache.set(key,out);return out;
}
function picture(tok,k){
 const stages=Array.from({length:k},()=>[]);let n=0;
 for(const part of tok){
  const a=Array.from({length:k},()=>[]);
  for(const c of part)a[+c-1].push(++n);
  for(let i=0;i<k;i++)stages[i].push(...a[i].reverse());
 }
 return stages.flat();
}
function test(tok,k,example){
 const pi=picture(tok,k);records++;
 for(let r=2;r<=Math.min(5,pi.length);r++){
  const truth=new Map(),model=new Map();
  combos(pi.length,r,I=>add(truth,pattern(I.map(i=>pi[i]))));
  for(let d=1;d<=Math.min(r,tok.length);d++)combos(tok.length,d,I=>{
   for(const [w,c] of signaturesOf(I.map(i=>tok[i]),r))add(model,w,c);
  });
  for(const w of new Set([...truth.keys(),...model.keys()])){eq(truth.get(w)||0,model.get(w)||0,"exact signature expansion");identity++;}
  if(example&&r===3){
   let x=0;
   for(let i=0;i<tok.length;i++)if(tok[i]==="2")for(let j=i+1;j<tok.length;j++)if(tok[j]==="11")x++;
   eq(truth.get("321")||0,x,"rare example");rare++;
  }
 }
}
for(const [k,alphabet] of [[2,["1","2","11"]],[2,["1","2","1212","1121","221"]],[3,["1","2","3","13231","21312","322"]]]){
 const example=alphabet.length===3;
 function visit(tok=[],n=0){test(tok,k,example);if(tok.length===5)return;
  for(const p of alphabet)if(n+p.length<=10){tok.push(p);visit(tok,n+p.length);tok.pop();}
 }
 visit();
}
console.log({records,signatures,identity,rare});