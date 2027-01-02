// Exact prescribed quotas in strong tournaments on 4,5,6 vertices.
// Node.js, no dependencies; deterministic canonical orbit enumeration and lexicographic color witness search.
const assert=(b)=>{if(!b)throw Error("failed")};
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
function test(n,quotas){let E=[],idx=Array.from({length:n},()=>new Int32Array(n));for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){idx[i][j]=idx[j][i]=E.length;E.push([i,j])}let m=E.length,N=1<<m,k=quotas.length,perms=[];function perm(p,left){if(!left.length){perms.push(E.map(([i,j])=>[idx[p[i]][p[j]],p[i]>p[j]]));return}for(let a of left)perm([...p,a],left.filter(b=>a!==b))}perm([],Array.from({length:n},(_,i)=>i));let seen=new Uint8Array(N),orbits=0,strong=0,attempts=0,maxTrials=0;
function isStrong(x){for(let rev of [0,1]){let S=1;for(let i=0;i<n;i++)for(let a=0;a<n;a++)if(S>>a&1)for(let b=0;b<n;b++)if(a!==b&&(((x>>idx[a][b]&1)^(a>b)^rev)===1))S|=1<<b;if(S!==(1<<n)-1)return false}return true}
for(let x=0;x<N;x++){if(seen[x])continue;orbits++;for(let p of perms){let y=0;for(let i=0;i<m;i++)if((x>>i&1)^p[i][1])y|=1<<p[i][0];seen[y]=1}if(!isStrong(x))continue;strong++;
let T=[];for(let i=1;i<n;i++)for(let j=i+1;j<n;j++)T.push([[idx[0][i],(x>>idx[0][i]&1)?1:-1],[idx[i][j],(x>>idx[i][j]&1)?1:-1],[idx[0][j],(x>>idx[0][j]&1)?-1:1]]);
let colors=new Int32Array(m),left=quotas.slice(),tries=0;function works(){tries++;let A=T.map(row=>{let a=new Int32Array(k);for(let [i,s] of row)a[colors[i]]+=s;return a});let g=0;for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++){let a=A[i],b=A[j];if(k===2){g=gcd(g,a[0]*b[1]-a[1]*b[0]);if(g===1)return true}else for(let l=j+1;l<A.length;l++){let c=A[l];g=gcd(g,a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));if(g===1)return true}}return false}
function dfs(i){if(i===m)return works();for(let c=0;c<k;c++)if(left[c]){colors[i]=c;left[c]--;if(dfs(i+1))return true;left[c]++}return false}
assert(dfs(0));attempts+=tries;maxTrials=Math.max(maxTrials,tries);
}assert(seen.every(a=>a===1));return {n,quotas,orbits,strong,attempts,maxTrials}}
for(let [n,q] of [[4,[3,3]],[4,[1,2,3]],[4,[2,2,2]],[5,[2,4,4]],[5,[3,3,4]],[6,[5,5,5]]])console.log(test(n,q));
