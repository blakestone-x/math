const F=(d,k)=>d===2?k:d===3?Math.floor(k/2):d===4?2*Math.floor(k/2):d===5?2*Math.floor(k/3):d===6?3*Math.floor(k/5)+[0,0,0,1,2][k%5]:d===7?3*Math.floor(k/13)+[0,0,0,0,0,0,0,1,1,1,2,2,2][k%13]:0;
const g=(d,k)=>d===2?1:d===3?k===1?0:1:d===4?k>=2?2:-1:d===5?k===2?0:k>=3?2:-1:d===6?k===3?1:k===4?2:k>=5?3:-1:d===7?k<5?-1:k<7?0:k<10?1:k<13?2:3:-1;
let report=[], tested=0, eq=0, uchecks=0;
for(let n=1;n<=6;n++){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);let all=(1<<n)-1;
for(let mask=0;mask<(1<<pairs.length);mask++){let a=Array(n).fill(0),edges=0;
pairs.forEach(([i,j],b)=>{if(mask>>b&1){a[i]|=1<<j;a[j]|=1<<i;edges++}});
let pop=x=>{let n=0;while(x){x&=x-1;n++}return n}, deg=a.map(pop), D=Math.max(...deg), memo=new Map([[0,0]]);
let match=m=>{if(memo.has(m))return memo.get(m);let v=31-Math.clz32(m&-m),rest=m^(1<<v),best=match(rest);for(let j=0;j<n;j++)if(rest&a[v]&(1<<j))best=Math.max(best,1+match(rest^(1<<j)));memo.set(m,best);return best};
let K=match(all);
for(let d=Math.max(1,D);d<=9;d++){tested++;let expected=edges===d*K+F(d,K),found=false;if(expected)eq++;
for(let U=0;U<=all&&!found;U++){uchecks++;let valid=true;for(let i=0;i<n;i++)if(U>>i&1&&(deg[i]!==d||a[i]&U)){valid=false;break}if(!valid)continue;
let left=all^U, cost=pop(U),surplus=0;
while(left&&valid){let C=left&-left,old=0;while(C!==old){old=C;for(let i=0;i<n;i++)if(C>>i&1)C|=a[i]&left}left^=C;let sz=pop(C);if(sz===1)continue;if(d===1||d>=8||sz%2===0){valid=false;break}let k=(sz-1)/2, gg=g(d,k),e=0;for(let i=0;i<n;i++)if(C>>i&1)e+=pop(a[i]&C);e/=2;if(gg<0||e!==d*k+gg){valid=false;break}cost+=k;surplus+=gg;
}found=valid&&cost===K&&surplus===F(d,K)}
if(d===1)found=edges===K; // all max-degree-one graphs
if(found!==expected)throw Error(JSON.stringify({n,mask,d,K,edges,expected,found}));
}
}report.push({n,tested,eq,uchecks})}
let arithmetic=0;for(let d=2;d<=7;d++){let best=[0];for(let k=1;k<=3000;k++){let v=best[k-1];for(let j=1;j<=k;j++)if(g(d,j)>=0)v=Math.max(v,best[k-j]+g(d,j));best.push(v);if(v!==F(d,k))throw Error("arithmetic "+[d,k,v,F(d,k)]);arithmetic++}}
console.log(JSON.stringify({report,arithmetic}));
