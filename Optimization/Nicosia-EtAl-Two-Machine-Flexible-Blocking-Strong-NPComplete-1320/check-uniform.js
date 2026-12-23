function perms(a) {
  if (!a.length) return [[]];
  return a.flatMap((x,i)=>perms(a.slice(0,i).concat(a.slice(i+1))).map(p=>[x,...p]));
}
function direct(X,Y,Z,B){
  return perms(X).some(x=>perms(Y).some(y=>Z.every((z,i)=>x[i]+y[i]+z===B)));
}
function construct(X,Y,Z,B){
  if(X.concat(Y,Z).some(v=>v>=B) || X.concat(Y,Z).reduce((a,b)=>a+b,0)!==B*Z.length)return null;
  let M=Z.length+1, opsList=[];
  for(let x of X)opsList.push([M,...Array(Z.length-1).fill(1),M*(2+x)-(Z.length-1)]);
  for(let y of Y)opsList.push([M*(B+2+y)-(Z.length-1),...Array(Z.length-1).fill(1),M]);
  for(let z of Z){
    let s=[...new Set(X.filter(x=>Y.includes(B-z-x)))].sort((a,b)=>a-b);
    if(!s.length)return null;
    // Build explicit operations, then independently enumerate every split.
    let d=Z.length-s.length;
    let ops=[M*(2+s[0]),...s.slice(1).map((x,i)=>M*(x-s[i])),...Array(d).fill(1),M*(B+2+B-z-s.at(-1))-d];
    opsList.push(ops);
  }
  if(opsList.some(o=>o.length!==Z.length+1||o.some(v=>v<=0)))throw Error("bad template");
  let J=opsList.map(ops=>Array.from({length:ops.length-1},(_,i)=>[ops.slice(0,i+1).reduce((a,b)=>a+b,0),ops.slice(i+1).reduce((a,b)=>a+b,0)]));
  if(J.some(j=>j.some(([a,b])=>a<M||b<M||(a%M===0)!==(b%M===0))))throw Error("bad grid");
  let L=J.reduce((s,j)=>s+j[0][0]+j[0][1],0);
  return {J,K:L/2+M};
}
function exactScheduled(J) {
  // DP over job subsets and last selected mode; transfer time recurrence,
  // not the equality condition or balance constraints.
  let n=J.length, full=(1<<n)-1, dp=Array.from({length:full+1},()=>new Map());
  for(let i=0;i<n;i++)for(let j=0;j<J[i].length;j++)dp[1<<i].set(i+":"+j,J[i][j][0]);
  for(let mask=1;mask<=full;mask++)for(let [key,t] of dp[mask]){
    let [i,j]=key.split(":").map(Number);
    for(let l=0;l<n;l++)if(!(mask>>l&1))for(let r=0;r<J[l].length;r++){
      let v=t+Math.max(J[i][j][1],J[l][r][0]), next=l+":"+r, target=dp[mask|1<<l];
      if(v<(target.get(next)??Infinity))target.set(next,v);
    }
  }
  let ans=Infinity;
  for(let [key,t] of dp[full]) {let [i,j]=key.split(":").map(Number);ans=Math.min(ans,t+J[i][j][1]);}
  return ans;
}
let seed=572011, yes=0,no=0,constructed=0;
function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
for(let trial=0;trial<600;trial++){
  let n=1+rng(4), X=Array.from({length:n},()=>1+rng(9)), Y=Array.from({length:n},()=>1+rng(9));
  let B=10+rng(13), Z;
  if(trial%3===0) { Z=X.map((x,i)=>B-x-Y[i]); if(Z.some(v=>v<=0))continue; }
  else if(trial%3===1) { Z=Array.from({length:n},()=>1+rng(9)); let s=X.concat(Y,Z).reduce((a,b)=>a+b,0); if(s%n)continue; B=s/n; }
  else { Z=Array.from({length:n},()=>1+rng(9)); }
  let a=direct(X,Y,Z,B), inst=construct(X,Y,Z,B), b=inst?exactScheduled(inst.J)<=inst.K:false;
  if(a!==b)throw new Error(JSON.stringify({X,Y,Z,B,a,b,inst}));
  if(inst)constructed++;
  if(a)yes++; else no++;
}
console.log(JSON.stringify({yes,no,constructed,seed}));
