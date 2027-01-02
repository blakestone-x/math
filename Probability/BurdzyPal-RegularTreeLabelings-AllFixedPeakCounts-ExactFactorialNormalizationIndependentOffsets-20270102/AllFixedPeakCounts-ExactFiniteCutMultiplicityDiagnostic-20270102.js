// Exact finite all-peak cut identity for small trees; no asymptotic inference.
const trees=[
  [[0,1],[1,2],[2,3],[3,4],[4,5]],
  [[0,1],[0,2],[0,3],[0,4],[0,5]],
  [[0,1],[0,2],[1,3],[1,4],[2,5],[2,6]],
  [[0,1],[0,2],[0,3],[1,4],[1,5],[2,6],[2,7],[3,8],[3,9]]
];
let labelings=0, checks=0;let examples=0;
for(const E of trees){
 const n=E.length+1, deg=new Uint8Array(n), lab=new Uint8Array(n), used=new Uint8Array(n), out=Array.from({length:n},()=>[]);
 // Includes 10! labelings, but each orientation only once; all orderings giving same orientation need not be repeated.
 if(E.length>8){ // all edge orientations on the 10-vertex ball, each realizable by some total order on a tree.
  for(let o=0;o<2**E.length;o++){const tails=E.map(([a,b],j)=>o>>j&1?a:b);test(tails);++examples}
 }else{
  function perm(k){if(k===n){const tails=E.map(([a,b])=>lab[a]<lab[b]?a:b);test(tails);labelings++;return}
   for(let z=0;z<n;z++)if(!used[z]){used[z]=1;lab[k]=z;perm(k+1);used[z]=0}}
  perm(0)
 }
 function test(tails){deg.fill(0);for(const v of tails)deg[v]++;let q=0,B=1;for(const d of deg){if(!d)q++;else B*=d}
  const exact=Array(n+1).fill(0), predicted=Array(n+1).fill(0);
  // Product over v of (b_v + z) for nonpeaks; coefficient of z^j equals B e_j(1/b_v).
  predicted[q]=1;let top=q;
  for(const d of deg)if(d){for(let i=top+1;i>=q;i--)predicted[i]=d*predicted[i]+(i>q?predicted[i-1]:0);top++}
  for(let mask=0;mask<2**E.length;mask++){const r=Array(n).fill(0);let cuts=0;for(let j=0;j<E.length;j++){if(mask>>j&1)cuts++;else r[tails[j]]++}
   if(r.some(d=>d>1))continue;exact[cuts+1]++;
   if(cuts+1===q&&deg.some(d=>d>2)){let adjacent=false;for(let j=0;j<E.length;j++)if(mask>>j&1)for(let h=j+1;h<E.length;h++)if(mask>>h&1&&E[j].some(v=>E[h].includes(v)))adjacent=true;if(!adjacent)throw Error('adjacent')}
  }
  for(let i=0;i<=n;i++){checks++;if(exact[i]!==predicted[i])throw Error('cut coefficient')}
  if(exact[q]!==B)throw Error('B')
 }
}
console.log({labelings,orientations:examples,checks,result:'PASS'});
