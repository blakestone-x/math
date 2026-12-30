// Exact finite k=3 case of the Ohba blocker endpoint.
let count=0,fail=[],stats={},nodes=0;
const comb=(a,k)=>{let o=[];function rec(s,i){if(s.length===k){o.push(s);return}for(let j=i;j<=a.length-k+s.length;j++)rec([...s,a[j]],j+1)}rec([],0);return o};
for(let a=0;a<=3;a++)for(let b=0;b<=3;b++)for(let c=0;c<=3;c++){if(a+b>3||a+c>3||b+c>3)continue;
let next=0,make=n=>Array.from({length:n},()=>next++), A=make(a),B=make(b),C=make(c),P=make(3-a-c),Q=make(3-a-b),R=make(3-b-c),X=[...A,...C,...P],Y=[...A,...B,...Q],Z=[...B,...C,...R],N=next;
for(let l=0;l<=3;l++)for(const S of comb(Array.from({length:N},(_,i)=>i),3-l)){let J=[...S,...Array.from({length:l},(_,i)=>N+i)],U=new Set,R4=new Set;for(const j of J)for(const x of X)for(const y of Y)for(const z of Z){if(j===x||j===y||j===z)continue;let u=[...new Set([j,x,y,z])].sort((a,b)=>a-b),mask=u.reduce((s,i)=>s|(1<<i),0);if(u.length===3)U.add(mask);else if(u.length===4)R4.add(mask);else throw Error("unexpected range size");}
count++;let residual=[...R4].filter(r=>![...U].some(u=>(r&u)===u));stats[U.size]=(stats[U.size]||0)+1;if(U.size>6)continue;
const covers=new Map;for(let j=0;j<residual.length;j++){let r=residual[j];for(let i=0;i<N+l;i++)if(r&(1<<i)){let b=r^(1<<i);covers.set(b,(covers.get(b)||0n)|(1n<<BigInt(j)));}}
const all=(1n<<BigInt(residual.length))-1n;function search(left,budget){nodes++;if(!left)return true;if(!budget)return false;let lo=left&(-left),opts=[...covers.values()].filter(c=>c&lo);return opts.some(c=>search(left&~c,budget-1));}
if(search(all,6-U.size))fail.push({a,b,c,J,U:U.size,residual:residual.length});}}
console.log(JSON.stringify({count,stats,nodes,nfail:fail.length}));
if(count!==1291 || nodes!==711256 || fail.length) throw Error("verification failure");