function comb(xs,k){if(k===0)return [[]];return xs.flatMap((v,i)=>comb(xs.slice(i+1),k-1).map(t=>[v,...t]))}
function match(xs){if(!xs.length)return [[]];return xs.slice(1).flatMap((b,i)=>match(xs.slice(1).filter(x=>x!==b)).map(m=>[10*xs[0]+b,...m]))}
let M=match([1,2,3,4,5,6]);let inter=(a,b)=>a.filter(x=>b.includes(x));let triples=0,linear=true,commonStars=0,loose=0,hammer=0,p5=0,sets=0;
for(let [a,b] of comb(M,2))if(inter(a,b).length>1)linear=false;
for(let [a,b,c] of comb(M,3)){triples++;if(inter(a,b).length&&inter(b,c).length&&inter(a,c).length){if(inter(inter(a,b),c).length)commonStars++;else loose++}}
for(let E of comb(M,5)){sets++;let A=E.map((a,i)=>E.map((b,j)=>i!==j&&inter(a,b).length>0));let deg=A.map(row=>row.filter(Boolean).length);let tris=comb([0,1,2,3,4],3).filter(([i,j,k])=>A[i][j]&&A[i][k]&&A[j][k]).length;if(deg.slice().sort().join()==='1,2,2,2,3'&&tris===1)hammer++;if(deg.slice().sort().join()==='1,1,2,2,2'&&tris===0)p5++;}
console.log(JSON.stringify({points:new Set(M.flat()).size,edges:M.length,linear,triples,commonStars,loose,sets,hammer,p5}));if(!linear||loose||hammer)throw Error('failure')

