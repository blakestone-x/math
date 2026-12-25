// Independent finite checks of PQ conflict geometry, maximum inversion and grid capacity.
let seed=82743;const rand=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
const assert=(x,msg)=>{if(!x)throw Error(msg)};
function geom(E,n){
 let m=E.length,B=2*m+1,L=[],R=[],Y=[];
 for(let v=0;v<n;v++){
  let ends=[],starts=[];E.forEach(([l,r,w],i)=>{if(r===v)ends.push(i);if(l===v)starts.push(i)});
  ends.sort((i,j)=>E[i][2]-E[j][2]||i-j);starts.sort((i,j)=>i-j);
  ends.forEach((i,j)=>R[i]=v*B+j); starts.forEach((i,j)=>L[i]=v*B+ends.length+j);
 }
 let rr=Array.from({length:m},(_,i)=>i).sort((i,j)=>E[i][2]-E[j][2]||R[i]-R[j]);rr.forEach((i,j)=>Y[i]=j+1);return {L,R,Y}
}
let pairs=0,cliqs=0;
for(let trial=0;trial<1000;trial++){
 let n=2+rand(8),E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(3)===0&&E.length<18)E.push([i,j,rand(5)]);
 let m=E.length,{L,R,Y}=geom(E,n),A=Array.from({length:m},()=>Array(m).fill(false));
 for(let i=0;i<m;i++)for(let j=i+1;j<m;j++){
  let [l,r,w]=E[i],[a,b,c]=E[j];
  let f=(a<r&&r<b&&w>c)||(l<b&&b<r&&c>w);
  let g=(L[j]<R[i]&&R[i]<R[j]&&Y[i]>Y[j])||(L[i]<R[j]&&R[j]<R[i]&&Y[j]>Y[i]);
  assert(f===g,'geometric conflict mismatch');A[i][j]=A[j][i]=f;pairs++;
 }
 let best=0;function bk(S,x){if(x+S.length<=best)return;if(x>best)best=x;while(S.length){let i=S.pop();bk(S.filter(j=>A[i][j]),x+1)}}bk(Array.from({length:m},(_,i)=>i),0);
 let cut=0;for(let c=0;c<n-1;c++){
  let S=E.filter(([l,r])=>l<=c&&r>c).sort((x,y)=>x[1]-y[1]||x[2]-y[2]);
  let dp=[];S.forEach((e,i)=>{dp[i]=1;for(let j=0;j<i;j++)if(S[j][1]<e[1]&&S[j][2]>e[2])dp[i]=Math.max(dp[i],dp[j]+1)});
  cut=Math.max(cut,...dp);
 }assert(cut===best,'clique DP mismatch');cliqs++;
}
let grids=0;for(let r=1;r<=50;r++)for(let s=1;s<=r;s++)for(let k=1;k<=s;k++){
 let d=Array(r+s-1).fill(0);for(let i=0;i<s;i++)for(let j=0;j<r;j++)d[i+j]++;
 assert(d.reduce((a,x)=>a+Math.min(k,x),0)===k*(r+s-k),'diagonal capacity formula');grids++;
}
console.log('PASS',pairs,'conflict pair checks;',cliqs,'maximum clique checks;',grids,'grid formula checks');
