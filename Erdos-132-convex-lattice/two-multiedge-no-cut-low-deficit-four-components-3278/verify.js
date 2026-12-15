"use strict";
// Pure integer budget. No coordinates, layouts or geometric computation.
const Z=[3,2,1],F=[2,1,1],G=[1,0,1],S=[[2,2,1],[2,2,1],[1,1,1]];
const schemes=[
  {name:"adjacent",slots:[Z,F,G,F],bares:[[1,2],[2,3]]},
  {name:"separated",slots:[F,F,F,F],bares:[[0,1],[2,3]]},
];
const expected=[[9,8,7,7,6,5],[9,8,7,6,5,4]];
schemes.forEach(({name,slots,bares},k)=>{
  const fills=Array(9).fill(0), states=Array(9).fill(0), bound=Array(9).fill(-1);
  for(let q=0;q<81;q++){
    const v=[1,3,9,27].map(m=>Math.floor(q/m)%3),j=v.reduce((a,b)=>a+b,0);
    const full=v.map((x,i)=>x===2?i:-1).filter(i=>i>=0);
    fills[j]++;
    const base=v.reduce((s,x,i)=>s+slots[i][x],0)+bares.reduce((s,[a,b])=>s+S[v[a]][v[b]],0);
    for(let mask=0;mask<2**full.length;mask++){
      const yes=new Set(full.filter((_,k)=>(mask>>k)&1));
      const saveWithin=full.length-yes.size;
      const saveCross=bares.filter(([a,b])=>yes.has(a)&&yes.has(b)).length;
      states[j]++;
      bound[j]=Math.max(bound[j],base-saveWithin-saveCross);
    }
  }
  if(fills.reduce((a,b)=>a+b)!==81||states.reduce((a,b)=>a+b)!==256)throw Error("cover");
  if(JSON.stringify(bound.slice(3))!==JSON.stringify(expected[k]))throw Error("budget");
  console.log(name+" j ordered-fill states bound target");
  for(let j=3;j<=8;j++){
    if(bound[j]>13-j)throw Error("target");
    console.log(j,fills[j],states[j],bound[j],13-j);
  }
});
