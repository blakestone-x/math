// Exact finite diagnostic; integer weights scaled by 6; not exhaustive over real weights.
for(const xor of [false,true]){
 const n=4,add=(a,b)=>xor?a^b:(a+b)%4, neg=a=>xor?a:(4-a)%4, sum=(a,b,c)=>add(add(a,b),c);
 const V=[];
 for(let z=0;z<n;z++)for(let a of [0,2,3,4,6])for(let b of [0,2,3,4,6])for(let c of [0,2,3,4,6]){
  if(a+b+c!==6||Math.min(a,b,c)!==0)continue;
  let w=[a,b,c];w.splice(z,0,-1);V.push(w);
 }
 const E=[];for(let x=0;x<n;x++)for(let y=0;y<n;y++)E.push([x,y,neg(add(x,y))]);
 let feasible=0,integral=0,q2=0,q4=0,strict=0,strictCovered=0;
 for(const A of V)for(const B of V)for(const C of V){let W=[A,B,C];let edges=E.filter(e=>e.every((x,i)=>W[i][x]>=0));
 if(edges.some(e=>e.reduce((s,x,i)=>s+W[i][x],0)<6))continue;
 feasible++;
 const Z=W.map(v=>v.map((x,i)=>x===0?i:-1).filter(x=>x>=0)),F=W.map(v=>v.map((x,i)=>x>0&&x<6?i:-1).filter(x=>x>=0));
 const P=W.map(v=>v.map((x,i)=>x===6?i:-1).filter(x=>x>=0));
 let templateI=[];
 for(let h=1;h<n;h++)if(add(h,h)===0){
  let H=[0,h],cls=x=>H.includes(x)?0:1;
  let valid=W.every((v,i)=>Z[i].length===2&&P[i].length===1&&Z[i].every(x=>cls(x)===cls(Z[i][0]))&&cls(P[i][0])!==cls(Z[i][0]));
  if(valid&&Z.map(z=>cls(z[0])).reduce((s,x)=>s+x,0)%2===1)templateI.push(h);
 }
 if(F[0].length===0){if(!templateI.length)throw Error('I');integral++;}
 else {
  let matchesII=false;for(let h=1;h<n;h++)if(add(h,h)===0){
   let H=[0,h],cls=x=>H.includes(x)?0:1;
   if(W.every((v,i)=>Z[i].length===1&&F[i].length===2&&F[i].every(x=>v[x]===3&&cls(x)!==cls(Z[i][0])))&&sum(...Z.map(z=>z[0]))===h)matchesII=true;
  }
  if(matchesII)q2++;
  else {let al=Z.map(z=>z[0]),c=sum(...al),u=[0,1,2,3].filter(x=>x!==0&&x!==neg(c));if(c===0||!W.every((v,i)=>Z[i].length===1&&F[i].length===2&&v[add(al[i],neg(c))]===-1&&u.every(x=>v[add(al[i],x)]===A[add(al[0],x)])))throw Error('IV shape');
  for(let x of u)if(A[add(al[0],x)]+A[add(al[0],neg(add(c,x)))]!==6)throw Error('IV reflection');
  if(!xor&&add(c,c)!==0&&A[add(al[0],c)]<2)throw Error('IV triple');q4++;}
 }
 for(const e of edges)if(e.reduce((s,x,i)=>s+W[i][x],0)>6){
 strict++;
 // Reconstruct all possible integral templates on the same vertex sets.
 let covered=false;for(let h=1;h<n;h++)if(add(h,h)===0){let H=[0,h],cls=x=>H.includes(x)?0:1;
 let bits=W.map(v=>[0,1].find(i=>v.filter((w,x)=>w>=0&&cls(x)===i).length===2));
 if(bits.every(b=>b!==undefined)&&bits.reduce((s,x)=>s+x,0)%2===1&&e.every((x,i)=>cls(x)!==bits[i]))covered=true;}
 if(!covered)throw Error('support');strictCovered++;
 }
 }
 console.log(JSON.stringify({group:xor?'C2xC2':'C4',vectors:V.length,triples:V.length**3,feasible,integral,q2,q4,strict,strictCovered}));
}
