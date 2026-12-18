// Exact finite check for the nested 4 by 4 template (r=2).
// Enumerate all permutations and all weak row and column cuts.
function* permutations(a,k=0) {
 if(k===a.length){yield a.slice();return;}
 for(let j=k;j<a.length;j++){[a[k],a[j]]=[a[j],a[k]];yield* permutations(a,k+1);[a[k],a[j]]=[a[j],a[k]];}
}
function strips(n,k) {
 const out=[];
 function visit(cuts,min){if(cuts.length===k-1){out.push(Array.from({length:n},(_,i)=>cuts.filter(x=>i>=x).length));return;}for(let j=min;j<=n;j++)visit([...cuts,j],j);}
 visit([],0);return out;
}
function check(n,t=[1,2,2,1]) {
 const k=t.length,ws=strips(n,k);
 let marks=0,distinct=0;
 for(const p of permutations(Array.from({length:n},(_,i)=>i))) {
  let g=0;
  for(const x of ws)for(const y of ws){
   let ok=true,last=Array(k*k).fill(-1);
   for(let j=0;j<n;j++){
    const u=x[j],v=y[p[j]],cell=k*u+v;
    if(t[u]!==t[v]||last[cell]>=p[j]){ok=false;break;}last[cell]=p[j];
   }
   if(ok)g++;
  }
  marks+=g;distinct+=Number(g>0);
 }
 return [distinct,marks];
}
const expected=[[1,1],[1,8],[2,44],[6,208],[24,912],[118,3840],[639,15808]];
const got=expected.map((_,n)=>check(n));if(JSON.stringify(got)!==JSON.stringify(expected))throw Error(JSON.stringify(got));
const compared=Array.from({length:7},(_,n)=>[check(n,[1,2,1,2])[0],check(n,[1,1])[0]]);
if(compared.some(([a,b])=>a!==b))throw Error(JSON.stringify(compared));
console.log(JSON.stringify({nested:got,alternatingVersusOneSquare:compared}));
