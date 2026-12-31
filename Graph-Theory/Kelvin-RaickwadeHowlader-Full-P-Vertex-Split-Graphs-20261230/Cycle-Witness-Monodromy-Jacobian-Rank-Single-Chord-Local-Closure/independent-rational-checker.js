// Exact rational-integer scaled local closure example, C5 chord 0--3.
const det=M=>{if(!M.length)return 1n;let s=0n;for(let j=0;j<M.length;j++)if(M[0][j])s+=(j%2?-1n:1n)*M[0][j]*det(M.slice(1).map(r=>r.filter((_,k)=>k!==j)));return s};
let tested=0,cofactors=0;for(let b=2n;b<=21n;b++)for(let a of [-1n,1n]){
 let A=Array.from({length:5},()=>Array(5).fill(0n));for(let i of [0,3,4])A[i][i]=b;
 for(let [i,j,w] of [[0,1,b-a],[1,2,-b],[2,3,b],[3,4,-b],[4,0,b],[0,3,a]])A[i][j]=A[j][i]=w;
 if(!det(A))throw Error("singular");
 for(let i=0;i<5;i++){if(det(A.filter((_,j)=>j!==i).map(r=>r.filter((_,j)=>j!==i))))throw Error("nonhollow cofactor");cofactors++}
 tested++;
}
console.log({tested,cofactors});