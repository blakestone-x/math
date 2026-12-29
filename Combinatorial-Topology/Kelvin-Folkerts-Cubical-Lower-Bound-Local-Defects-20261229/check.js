// Exact combinatorial check, Node.js.
let stats={complexes:0,vertices:0,pairChecks:0,localBounds:0,simultaneous:0,overlap:0,nonfacial4:0};
function build(dim,lens,torus){
 let vs=[],map=new Map(),idx=v=>map.get(v.join(","));
 function rec(v){if(v.length===dim){if(torus||v.some((x,i)=>x===0||x===lens[i])){map.set(v.join(","),vs.length);vs.push(v)}return}let i=v.length;for(let j=0;j<=(torus?lens[i]-1:lens[i]);j++)rec([...v,j])}rec([]);
 const shift=(v,i)=>{let w=v.slice();w[i]++;if(torus)w[i]%=lens[i];return w};
 const A=vs.map(()=>new Set()),opp=vs.map(()=>new Set()),f2=vs.map(()=>0);
 for(let v of vs){let a=idx(v);for(let i=0;i<dim;i++){if(!torus&&(v[i]===lens[i]||!v.some((x,j)=>j!==i&&(x===0||x===lens[j]))))continue;let b=idx(shift(v,i));if(b===undefined)throw Error("edge");A[a].add(b);A[b].add(a)}
 for(let i=0;i<dim;i++)for(let j=i+1;j<dim;j++){if(!torus&&(v[i]===lens[i]||v[j]===lens[j]||!v.some((x,k)=>k!==i&&k!==j&&(x===0||x===lens[k]))))continue;let b=idx(shift(v,i)),c=idx(shift(v,j)),d=idx(shift(shift(v,i),j));if([b,c,d].some(x=>x===undefined))throw Error("square");if(opp[a].has(d)||opp[b].has(c))throw Error("double square");opp[a].add(d);opp[d].add(a);opp[b].add(c);opp[c].add(b);for(let q of [a,b,c,d])f2[q]++}}
 let D=torus?dim+1:dim;let bi=!torus||lens.every(x=>x%2===0);let B=0,W=0,par=vs.map(v=>v.reduce((s,x)=>s+x,0)%2);for(let p of par)p?W++:B++;
 let E=A.reduce((s,x)=>s+x.size,0)/2;let base=2**(D-1);
 let Db=E-D*B-W+base,Dw=E-D*W-B+base,Dnb=2*E-(D+1)*vs.length+base;
 let defects=[];
 for(let a=0;a<vs.length;a++){
 let common=new Map();for(let b of A[a])for(let z of A[b])if(z!==a)common.set(z,(common.get(z)||0)+1);
 let q=0,C=0;for(let [z,r] of common){stats.pairChecks++;let e=opp[a].has(z)?1:0;let t=Math.max(0,r-1)-e;if(t<0)throw Error("negative q term");q+=t;C+=r*(r-1)/2-e}
 let g=f2[a]-(D-1)*A[a].size+D*(D-1)/2;if(g<0||q<0||g+q>(bi?(par[a]?Db:Dw):Dnb)||C>q*(q+3)/2)throw Error("local defect");
 stats.localBounds++;stats.nonfacial4+=C;defects.push(g+q);
 }
 if(bi){
 for(let v of vs){let choices=torus?[Array.from({length:dim},(_,i)=>i)]:Array.from({length:dim},(_,j)=>j).filter(j=>v[j]===0||v[j]===lens[j]).map(j=>Array.from({length:dim},(_,i)=>i).filter(i=>i!==j));
 for(let axes of choices){if(axes.some(i=>!torus&&v[i]===lens[i]))continue;let F=new Set();for(let m=0;m<1<<axes.length;m++){let w=v.slice();for(let i=0;i<axes.length;i++)if(m>>i&1)w=shift(w,axes[i]);F.add(idx(w))}
 let ws=[...F].filter(z=>par[z]===1);for(let i=0;i<ws.length;i++)for(let j=0;j<i;j++){let x=ws[i],y=ws[j];if([...A[x]].some(z=>A[y].has(z)))continue;function Z(w){let out=new Set();for(let b of A[w])if(F.has(b))for(let z of A[b])if(F.has(z))out.add(z);return out}let X=Z(x),Y=Z(y),over=[...X].filter(z=>Y.has(z)).length;if(defects[x]+defects[y]>Db+over)throw Error("simultaneous");stats.simultaneous++;if(over)stats.overlap++}
 }}}
 stats.complexes++;stats.vertices+=vs.length;
}
for(let d=4;d<=7;d++){build(d,Array(d).fill(1),false);let l=Array(d).fill(1);l[0]=2;build(d,l,false);l[1]=2;build(d,l,false);}
for(let d=3;d<=5;d++)for(let a of [3,4,5,6])for(let b of [3,4,5,6]){let lens=Array(d).fill(3);lens[0]=a;lens[1]=b;if(d===3||a===b)build(d,lens,true)}
for(let d=3;d<=5;d++)build(d,Array(d).fill(4),true);
const expected={complexes:39,vertices:6552,pairChecks:233840,localBounds:6552,simultaneous:67712,overlap:66304,nonfacial4:7924};
if(JSON.stringify(stats)!==JSON.stringify(expected))throw Error("count mismatch");
console.log(stats);

