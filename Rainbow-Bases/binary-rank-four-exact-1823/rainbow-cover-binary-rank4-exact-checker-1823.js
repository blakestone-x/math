// Exact exhaustive binary rank-four Conj40 bound 3.
// Every loopless rank-four binary 2-base matroid on eight elements
// is represented by a sorted multiset of eight nonzero 4-bit columns,
// with multiplicity at most two. All pair partitions are tested.
const n=4,N=1<<n,all=(1<<(2*n))-1,mask=N-1;
let stats={matroids:0,pairings:0,max:0};
function rank(a){let b=Array(n).fill(0),r=0;for(let x of a)for(let i=n-1;i>=0&&x;i--)if(x>>i&1){if(b[i])x^=b[i];else{b[i]=x;r++;break}}return r}
function pairings(a){if(!a.length)return [[]];let x=a[0],res=[];for(let j=1;j<a.length;j++)for(let p of pairings(a.filter((_,i)=>i&&i!==j)))res.push([[x,a[j]],...p]);return res}
let P=pairings(Array.from({length:2*n},(_,i)=>i)),bmasks=[];for(let s=0;s<=all;s++){let ids=Array.from({length:2*n},(_,i)=>i).filter(i=>s>>i&1);if(ids.length===n)bmasks.push([s,ids])}
let pt=P.map(p=>Array.from({length:N},(_,t)=>p.reduce((m,a,i)=>m|(1<<a[t>>i&1]),0)));
function test(E){let bas=new Set(bmasks.filter(([s,ids])=>rank(ids.map(i=>E[i]))===n).map(a=>a[0]));if(![...bas].some(s=>bas.has(all^s)))return;stats.matroids++;for(let l=0;l<P.length;l++){stats.pairings++;let F=[];for(let t=0;t<N;t++)if(bas.has(pt[l][t]))F.push(t);let fa=new Set(F),c=2;if(!F.some(a=>fa.has(a^mask))){c=3;let yes=false;outer:for(let a of F)for(let b of F)for(let d of F)if((a&b&d)===0&&(a|b|d)===mask){yes=true;break outer}if(!yes)throw new Error(JSON.stringify({E,P:P[l],F}))}stats.max=Math.max(stats.max,c)}}
function go(E,x,rep){if(E.length===2*n){test(E);return}if(x>=N)return;for(let i=x;i<N;i++){let count=i===x?rep:0;if(count<2)go([...E,i],i,count+1)}}
go([],1,0);console.log(stats);if(stats.matroids!==100395||stats.pairings!==10541475||stats.max!==3)throw new Error("unexpected count");