const P=[[0,0,0],[84,0,0],[6,38,0],[-7,0,38],[-5,-10,49],[-6,51,-8],[59,-2,2],[16,10,-2]].map(p=>p.map(BigInt));
function det(A){if(A.length===0)return 1n;return A[0].reduce((s,x,i)=>s+(i%2?-1n:1n)*x*det(A.slice(1).map(r=>r.filter((_,j)=>i!==j))),0n)}
function comb(n,k,start=0){if(!k)return [[]];let out=[];for(let i=start;i<=n-k;i++)for(const t of comb(n,k-1,i+1))out.push([i,...t]);return out}
const norm=p=>p.reduce((s,x)=>s+x*x,0n);
const orient=I=>det(I.map(i=>[1n,...P[i]]));
const sphere=I=>det(I.map(i=>[1n,...P[i],norm(P[i])]));
const F=comb(8,3).filter(I=>{const d=Array.from({length:8},(_,i)=>i).filter(i=>!I.includes(i)).map(i=>orient([...I,i]));return d.every(x=>x>0n)||d.every(x=>x<0n)});
const T=comb(8,4).filter(I=>{const o=orient(I);if(!o)return false;return Array.from({length:8},(_,i)=>i).filter(i=>!I.includes(i)).every(i=>sphere([...I,i])*o>0n)});
console.log({facet:F.map(I=>I.join('')),tetra:T.map(I=>[I.join(''),I.filter(i=>F.some(f=>f.join('')===I.filter(j=>j!==i).join('')))]),affineZero:comb(8,4).filter(I=>!orient(I)).length,sphereZero:comb(8,5).filter(I=>!sphere(I)).length})
