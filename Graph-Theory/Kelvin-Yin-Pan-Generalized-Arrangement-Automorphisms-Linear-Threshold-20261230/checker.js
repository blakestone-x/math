function choose(n,k){if(k<0||k>n)return 0n;let p=1n;for(let i=1;i<=k;i++)p=p*BigInt(n-i+1)/BigInt(i);return p}
function fall(n,k){let p=1n;for(let i=0;i<k;i++)p*=BigInt(n-i);return p}
function all(n,k,fn,arr=[],used=0){if(arr.length===k){fn(arr);return;}for(let a=0;a<n;a++)if(!(used&(1<<a)))all(n,k,fn,[...arr,a],used|(1<<a))}
function orbit(n,k,fn,arr=[],used=0,next=k){if(arr.length===k){fn(arr);return;}for(let a=0;a<k;a++)if(!(used&(1<<a)))orbit(n,k,fn,[...arr,a],used|(1<<a),next);if(next<n)orbit(n,k,fn,[...arr,next],used,next+1)}
function dist(x,y){return x.reduce((s,a,i)=>s+(a!==y[i]),0)}
let counts={parameters:0,pairOrbits:0,commonNeighborChecks:0,directComparisons:0,binomialChecks:0};for(let k=3;k<=4;k++){for(let n=2*k+1;n<=2*k+2;n++){let x=Array.from({length:k},(_,i)=>i),Y=[],Z=[];orbit(n,k,y=>{if(dist(x,y))Y.push(y)});all(n,k,z=>Z.push(z));for(let r=2;r<k;r++){let N=n-k+r,D=0n;
for(let j=0;j<=r;j++)D+=BigInt(j%2?-1:1)*(choose(r-1,j)+2n*choose(r-1,j-1))*fall(N-j,r-j);let C0=choose(k-1,k-r),baseline=C0*D;let X=Z.filter(z=>dist(x,z)===r);counts.parameters++;
for(let y of Y){let d=dist(x,y),c=0n;for(let z of X){counts.commonNeighborChecks++;if(dist(y,z)===r)c++}counts.pairOrbits++;if(d===1?c!==baseline:c>=baseline)throw Error('direct failure');counts.directComparisons++;}}}}
for(let k=3;k<=80;k++)for(let r=2;r<k;r++)for(let d=2;d<=Math.min(k,2*r);d++)for(let a=1;a<=Math.min(Math.floor(d/2),k-r);a++){let n=2*k+1,N=n-k+r;if(choose(d,a)*choose(d-a,a)*BigInt(N)>choose(d-1,a)*fall(N,a)*BigInt(d))throw Error('coefficient bound');counts.binomialChecks++;}console.log(JSON.stringify(counts));
