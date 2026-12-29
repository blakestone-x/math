console.log((function(){
let seed=123456789;
function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return BigInt((seed>>>16)%7-3)}
function det(cols){let n=cols.length, a=Array.from({length:n},(_,i)=>cols.map(c=>c[i])), prev=1n, sign=1n;
for(let i=0;i<n-1;i++){let k=i;while(k<n&&a[k][i]===0n)k++;if(k===n)return 0n;if(k!==i){[a[i],a[k]]=[a[k],a[i]];sign=-sign}let p=a[i][i];
for(let j=i+1;j<n;j++)for(let l=i+1;l<n;l++){let u=a[j][l]*p-a[j][i]*a[i][l];if(u%prev)throw Error("nonexact");a[j][l]=u/prev;}for(let j=i+1;j<n;j++)a[j][i]=0n;prev=p;}return sign*a[n-1][n-1]}
const sub=(a,b)=>a.map((v,i)=>v-b[i]);
let fixtures=0,facetDets=0,comparisons=0;
for(let sizes of [[2,2,2,2,2],[3,2,2,2,2],[2,3,2,4,2],[3,3,3,3,3],[4,3,4,3,4],[4,4,4,4,4]]){
 let d=sizes.reduce((s,t)=>s+t,0)-3;
 for(let rep=0;rep<5;rep++){
 let q=sizes.map(m=>Array.from({length:m},()=>Array.from({length:d},rand)));
 let sums=q.map(g=>Array.from({length:d},(_,j)=>g.reduce((s,c)=>s+c[j],0n)));
 let diffs=q.flatMap(g=>g.slice(1).map(v=>sub(v,g[0])));
 for(let i=0;i<5;i++){
 let j=(i+1)%5, partial=[0,1,2,3,4].filter(k=>k!==i&&k!==j);
 let tokens=[];for(let k=0;k<5;k++){if(k===i||k===j)tokens.push("c"+k);for(let z=1;z<sizes[k];z++)tokens.push("d"+k+":"+z)}
 let target=["c"+i,"c"+j,...tokens.filter(t=>t[0]==="d")];
 let pos=tokens.map(t=>target.indexOf(t)), parity=0;for(let a=0;a<pos.length;a++)for(let b=a+1;b<pos.length;b++)parity^=Number(pos[a]>pos[b]);
 let total=0n;
 for(let a=0;a<sizes[partial[0]];a++)for(let b=0;b<sizes[partial[1]];b++)for(let c=0;c<sizes[partial[2]];c++){
 let omit=[a,b,c];let cols=q.flatMap((g,k)=>partial.includes(k)?g.filter((_,l)=>l!==omit[partial.indexOf(k)]):g);
 total+=((a+b+c+parity)%2?-1n:1n)*det(cols);facetDets++;
 }
 let rhs=det([sums[i],sums[j],...diffs]);if(total*BigInt(sizes[i]*sizes[j])!==rhs)throw Error("identity "+sizes+","+i);
 comparisons++;
 }
 fixtures++;
 }
}
return {fixtures,facetDets,comparisons};
})());
