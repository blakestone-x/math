let cases=0, targets=0,mixed=0,diags=0,entries=0;
for(let weights of [[1,1],[1,2],[2,3],[1,5],[3,4],[1,2,3]]) {
 let d=weights.length, ww=[];
 function rec(s,W){if(s.length)ww.push([s,W]);if(s.length===7)return;for(let a=0;a<d;a++)rec(s.concat(a),W+weights[a]);}rec([],0);
 let groups=new Map();for(let [s,W] of ww){if(!groups.has(W))groups.set(W,[]);groups.get(W).push(s)}
 for(let [W,words] of groups) { // cap targets for ternary, still every word in each group is tested
  const stride=d===3?13:1;
  for(let k=0;k<words.length;k+=stride){let v=words[k],n=v.length;targets++;
   let mat=Array.from({length:d},()=>Array(n).fill(0));for(let i=0;i<n;i++)mat[v[i]][i]=1<<((i+1)%n);
   for(let u of words){cases++;if(u.length!==n)mixed++;let p=Array.from({length:n},(_,i)=>1<<i);
    for(let a of u) {p=p.map(mask=>{let r=0;for(let j=0;j<n;j++)if(mask&(1<<j))r|=mat[a][j];return r})}
    for(let j=0;j<n;j++){entries++;let e=Array.from({length:n},(_,i)=>v[(i+j)%n]);let same=u.length===n&&u.every((x,i)=>x===e[i]);if(p[j]!== (same?1<<j:0))throw Error("cyclic witness failed");if(same)diags++}
   }
  }
 }
}
console.log(JSON.stringify({cases,targets,mixed,diags,entries}));
