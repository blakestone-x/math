"use strict";
const need=(c,msg)=>{if(!c)throw Error(msg);};
const rows=[[1,3],[1,4],[1,5],[2,4],[2,5]];
const physical=[];
for(let j=1;j<=6;j++)for(let k=j+2;k<=6;k++){
  if(j===1&&k===6)continue;
  const a=7-k,b=7-j;
  if(j<a || (j===a && k<=b))physical.push([j,k]);
}
need(JSON.stringify(physical)===JSON.stringify(rows),"reflection roster");
console.log("nonadjacent, non-terminal-pair rows:",JSON.stringify(rows));
// Formal angles are [coefficient of x/2, coefficient of d, coefficient of e].
// sin z is represented by exp(iz)-exp(-iz), omitting common 2i.
const add=(a,b)=>a.map((v,i)=>v+b[i]), sub=(a,b)=>a.map((v,i)=>v-b[i]);
const neg=a=>a.map(v=>-v);
const twiceSinCos=(a,b)=>[[1,add(a,b)],[1,sub(a,b)]];
const sinOnCosX=a=>twiceSinCos(a,[2,0,0]);
const C2=(a)=>[...sinOnCosX(a),[-1,a]];
const inverse=terms=>terms.map(([c,a])=>[-c,a]);
function normal(terms){
  let s={};
  for(let [c,a]of terms){
    const k=a.join(","),l=neg(a).join(",");
    s[k]=(s[k]||0)+c;s[l]=(s[l]||0)-c;
  }
  return JSON.stringify(Object.entries(s).filter(([,c])=>c).sort());
}
const rhs=[
  [...twiceSinCos([1,0,0],[3,-1,1]),...inverse(C2([2,1,1]))],
  [...C2([2,-1,1]),...inverse(twiceSinCos([1,0,0],[3,1,1]))],
  [...sinOnCosX([2,-1,1]),...sinOnCosX([0,1,-1]),[-1,[4,1,1]]],
  [[1,[2,1,1]],...inverse(twiceSinCos([1,0,0],[1,-1,1]))],
  C2([0,1,-1]),
];
for(let k=0;k<rows.length;k++){
  const [j,l]=rows[k], lhs=[];
  for(let i=1;i<=5;i++)lhs.push([(-1)**i,[2*(i-3),i>=j?1:-1,i>=l?1:-1]]);
  need(normal(lhs)===normal(rhs[k]),"sine row");
  console.log("exact centered sine row "+j+","+l+": PASS");
}
need(3n*576n**2n>(20n*49n)**2n,"rho>.28 via D bound");
need(2828n**2n<8n*1000n**2n,"2sqrt2>2.828");
need(7n*(4000n*588n+2828n*280n)>22n*1000000n,"theta below .588");
need(588n<600n,"theta below pi/5 using pi>3");
console.log("strict scale guards: PASS");
