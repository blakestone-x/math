// Compare all finite prime-residue prefixes at cutoff 13 to independent CRT counts.
let ps=[2,3,5,7,11,13],M=ps.reduce((a,b)=>a*b,1);
function inv(a,p){a=((a%p)+p)%p;for(let i=1;i<p;i++)if(a*i%p===1)return i;throw Error("nonunit")}
let obs=new Map(),units=0;
for(let r=1;r<M;r++)if(ps.every(p=>r%p!==0)){
 units++;let Q=2,seq=[];
 for(let j=0;j<4;j++){let q=ps.find(p=>Q%p!==0&&(1+(Q%p)*(r%p))%p===0);if(!q)break;
 seq.push(q);Q*=q;let key=seq.join(",");obs.set(key,(obs.get(key)||0)+1)}
}
let tests=0,positive=0;
function check(seq){
 if(seq.length){let pred=1;
 for(let p of ps){let allowed=Array.from({length:p-1},(_,i)=>i+1),Q=2;
 for(let q of seq){if(q===p){let a=p-inv(Q,p);allowed=allowed.filter(x=>x===a)}
 else if(p<q&&Q%p!==0){let a=p-inv(Q,p);allowed=allowed.filter(x=>x!==a)} Q*=q}
 pred*=allowed.length}
 let actual=obs.get(seq.join(","))||0;if(pred!==actual)throw Error(seq+" "+pred+" "+actual);
 tests++;positive+=+(pred>0)}
 if(seq.length<4)for(let q of ps.slice(1))if(!seq.includes(q))check([...seq,q]);
}
check([]);console.log("PASS",units,"reduced residues;",tests,"distinct prefixes;",positive,"positive cylinders");