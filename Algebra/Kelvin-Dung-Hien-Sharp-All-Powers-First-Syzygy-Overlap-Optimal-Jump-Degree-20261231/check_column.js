// Independent exact check of coordinate budget and single-column all-row coverage.
function assert(c,m){if(!c)throw Error(m)}
let pairs=0,comparisons=0,budgetChecks=0,singleUnitChecks=0;
for(let r=2;r<=6;r++){
 let V=[];for(let n=0;n<3**r;n++){let x=n,v=[];for(let j=0;j<r;j++){v.push(x%3);x=Math.floor(x/3)}V.push(v)}
 for(let a of V){let A=a.reduce((x,y)=>x+y,0);for(let b of V){let B=b.reduce((x,y)=>x+y,0),c=Math.max(0,B-A),eff=b.map(x=>A===0?0:Math.max(0,x-c));assert(eff.reduce((x,y)=>x+y,0)<=Math.min(A,B),"budget");budgetChecks++;
 for(let l=0;l<r;l++){let bad=0;for(let j=0;j<r;j++){let direct=b[l]-a[j]>c,via=eff[l]>a[j];assert(direct===via,"equivalence");bad+=+via;comparisons++}
 if(eff[l]===0)assert(bad===0,"zero budget");if(eff[l]===1){assert(bad<r,"unit cannot cover all rows");singleUnitChecks++}}
 pairs++}}
}
console.log(JSON.stringify({pairs,comparisons,budgetChecks,singleUnitChecks,pass:true}));
