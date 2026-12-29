function det(M){let n=M.length;if(!n)return 1n;if(n===1)return M[0][0];let s=0n;for(let i=0;i<n;i++)s+=(i%2?-1n:1n)*M[0][i]*det(M.slice(1).map(row=>row.filter((_,j)=>j!==i)));return s}
function subsets(n,k,cb,arr=[],start=0){if(arr.length===k){cb(arr);return}for(let i=start;i<=n-k+arr.length;i++)subsets(n,k,cb,[...arr,i],i+1)}
function vertices(cols,b){let k=b.length,N=cols.length,out=[];for(let l=1;l<=Math.min(k,N);l++)subsets(N,l,S=>{let sol=null;subsets(k,l,rows=>{if(sol)return;let M=rows.map(i=>S.map(j=>cols[j][i])),D=det(M);if(!D)return;let Ns=S.map((_,j)=>det(M.map((row,t)=>row.map((x,i)=>i===j?b[rows[t]]:x))));if(D<0n){D=-D;Ns=Ns.map(x=>-x)}if(Ns.some(x=>x<=0n))return;for(let i=0;i<k;i++){let s=Ns.reduce((v,x,j)=>v+x*cols[S[j]][i],0n);if(s!==D*b[i])return}sol={S,D,Ns}});if(sol)out.push(S)});return out}
function bin(n,k){if(k<0||k>n)return 0n;k=Math.min(k,n-k);let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
function U(k,x){let l=Math.floor(x/2);if(x%2)return 2n*bin(k+l,l);return bin(k+l,l)+bin(k+l-1,l-1)}
let seed=123456789;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let fixtures=0,faces=0,counts=0,boundary=0,empty=0,weighted=0;
for(let k=1;k<=4;k++)for(let r=0;r<=5;r++)for(let it=0;it<12;it++){
 let anchors=Array.from({length:k},(_,i)=>[1n,...Array.from({length:k-1},(_,j)=>i===j+1?8n:0n)]);
 let extra=Array.from({length:r},()=>{let parts=Array.from({length:k},()=>0);for(let z=0;z<8;z++)parts[rnd(k)]++;return [1n,...parts.slice(1).map(BigInt)]});
 let cols=[...anchors,...extra],w=cols.map(()=>BigInt(1+rnd(3))),b=Array.from({length:k},(_,i)=>cols.reduce((s,col,j)=>s+col[i]*w[j],0n));
 let vv=vertices(cols,b),num=vv.reduce((s,S)=>s+(1n<<BigInt(S.filter(j=>j<k).length)),0n),W=vv.reduce((s,S)=>s+(1n<<BigInt(r-S.filter(j=>j>=k).length)),0n);
 let direct=vertices([...anchors,...anchors,...extra],b).length;if(BigInt(direct)!==num)throw Error("fibre");
 let total=0n;
 for(let mask=0;mask<(1<<r);mask++){let rem=extra.filter((_,i)=>mask&(1<<i)),x=rem.length,v=vertices([...anchors,...rem],b),n=BigInt(v.length),pred=vv.filter(S=>S.every(j=>j<k||(mask&(1<<(j-k))))).length;if(n!==BigInt(pred))throw Error("face");if(n>U(k,x))throw Error("UBT");if(!n)empty++;else if(v.some(S=>S.length<k))boundary++;total+=n;faces++;counts+=Number(n)}
 if(total!==W)throw Error("expected");if((num<<BigInt(r))>(W<<BigInt(k)))throw Error("weighted");fixtures++;weighted+=vv.length;
}
let coeff=[2n],genchecks=0,rootchecks=0;for(let d=1;d<=100;d++){let b=0n;for(let k=0;k<=d;k++){let r=d-k;for(let x=0;x<=r;x++){// 2^d times the rational bound, integer
 b+=2n*bin(r,x)*bin(k+Math.floor(x/2),Math.floor(x/2))*(1n<<BigInt(2*k));
 }}// compare B_d rational scaled by 2^d; recurrence scaling gives integer coefficients A_d=2^d B_d.
 let A=6n*coeff[d-1]-(d>=2?8n*coeff[d-2]:0n)+(d>=3?4n*coeff[d-3]:0n);
 if(A!==b)throw Error("GF "+d);coeff.push(A);genchecks++;
 if(A*125n**BigInt(d)>4n*2n**BigInt(d)*274n**BigInt(d))throw Error("rate "+d);rootchecks++;
}
console.log({fixtures,faces,faceVertexCounts:counts,degenerateSupportFaces:boundary,emptyFaces:empty,compressedVertices:weighted,genchecks,rootchecks});
