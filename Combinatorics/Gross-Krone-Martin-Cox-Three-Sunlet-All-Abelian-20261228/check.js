// Exact modular rank of reduced ordinary 3-sunlet Jacobian.
const P=1009, mod=x=>((x%P)+P)%P;
function pow(x,k){let z=1;while(k){if(k&1)z=mod(z*x);x=mod(x*x);k>>=1}return z}
function rank(R,N){let d=0;for(let c=0;c<N&&d<R.length;c++){let i=d;while(i<R.length&&!R[i][c])i++;if(i==R.length)continue;[R[i],R[d]]=[R[d],R[i]];let r=R[d],z=pow(r[c],P-2);for(let j=c;j<N;j++)r[j]=mod(r[j]*z);for(let i=d+1;i<R.length;i++){let v=R[i][c];if(v)for(let j=c;j<N;j++)R[i][j]=mod(R[i][j]-v*r[j])}d++}return d}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function test(ds){
 let m=ds.reduce((a,b)=>a*b,1),rad=ds.map((_,i)=>ds.slice(0,i).reduce((a,b)=>a*b,1));
 let coord=a=>ds.map((d,i)=>Math.floor(a/rad[i])%d);
 let plus=(a,b)=>coord(a).reduce((s,x,i)=>s+((x+coord(b)[i])%ds[i])*rad[i],0);
 let S=[],T=[];
 if(ds.length==1){let u=[];for(let a=1;a<m;a++)if(gcd(a,m)==1&&a<m-a)u.push(a);S=[u[0],m-u[0]];T=m==6?[2,3]:[u[1],m-u[1]]}
 else{
  // Input factors nondecreasing, put a factor of order≥3 in e2 position if available.
  let e=[...rad];let j=ds.findIndex(d=>d>=3);if(j>=0){[e[j],e[1]]=[e[1],e[j]];S=e;T=[plus(e[0],e[1]),plus(e[0],plus(e[1],e[1])),...e.slice(2).map(v=>plus(e[0],v))]}
  else{S=e;T=[plus(e[0],e[1]),plus(e[1],e[2]),plus(plus(e[0],e[1]),e[2]),...e.slice(3).map(v=>plus(e[0],v))]}
 }
 let t=new Set(T);if(S.some(a=>t.has(a)))throw Error("bad partition");
 let max=0;
 for(let trial=1;trial<=4;trial++){let seed=trial*97+17;let D=Array.from({length:m},()=>{seed=(seed*137+31)%1000003;return 1+seed%(P-1)});
 let R=[];for(let a=0;a<m;a++)for(let b=0;b<m;b++){let c=plus(a,b),e=t.has(a)?0:1,f=1-e;let r=Array(5*m).fill(0),z=mod(e*D[c]+f*D[b]);
 r[b]=z;r[m+c]=z; r[2*m+c]=mod(r[2*m+c]+e*D[c]); r[2*m+b]=mod(r[2*m+b]+f*D[b]); r[3*m+a]=D[c];r[4*m+a]=D[b];R.push(r)}
 max=Math.max(max,rank(R,5*m));if(max==5*m-4)break}
 if(max!=5*m-4)throw Error("rank defect "+ds+" "+max);return {ds,S,T,rank:max}
}
for(let ds of [[5],[6],[7],[8],[9],[10],[12],[16],[2,4],[2,6],[3,3],[3,6],[2,2,2],[2,2,4],[2,2,2,2],[4,4],[2,8],[5,5],[2,2,2,3]]) console.log(JSON.stringify(test(ds)));