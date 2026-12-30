
function perms(a){return a.length===0?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));}
const w=[5,2,9,7,4,1,11,3,12,6,14,15,8,13],S=new Set([1,3,6,8]);
let intervals=[],base=[3,2,5,6,1,4];
for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){let x=base.slice(i,j+1);if(Math.max(...x)-Math.min(...x)===j-i)intervals.push([i,j]);}
if(JSON.stringify(intervals)!==JSON.stringify([[0,1],[0,5],[2,3]]))throw Error("intervals");
for(let i=0;i<w.length;i++)if(S.has(w[i])&&!w.slice(i+1).every(x=>x>w[i]))throw Error("rtl");
let nodes=0,tests=0,instances=0,gaps=0,internal=0,larger=0;
function occurs(p,s){let a=[],k=s.length;
function dfs(j,start){nodes++;if(j===k)return true;for(let i=start;i<=p.length-(k-j);i++){let good=true;for(let h=0;h<j;h++)if((s[h]<s[j])!==(p[a[h]]<p[i])){good=false;break;}if(good){a.push(i);if(dfs(j+1,i+1))return true;a.pop();}}return false;}
tests++;return dfs(0,0);}
for(let t=1;t<=7;t++)for(let tau of (t<=5?perms(Array.from({length:t},(_,i)=>i+1)):t===6?[[3,2,5,6,1,4],[1,2,3,4,5,6],[6,5,4,3,2,1]]:[[3,2,5,6,1,4,7],[4,3,6,7,2,5,1]])){
let B=new Map(),next=1;for(let v=1;v<=15;v++){let b=S.has(v)?tau.map(z=>next+z-1):[next];B.set(v,b);next+=b.length;}
let W=w.flatMap(v=>B.get(v)),j=B.get(10)[0],s=[t+2,t+1,t+4,t+5,...tau,t+3];
instances++;if(occurs(W,s))throw Error("avoider "+tau);
for(let i=0;i<=W.length;i++){gaps++;if(i>0&&i<W.length&&w.some(v=>S.has(v)&&B.get(v).includes(W[i-1])&&B.get(v).includes(W[i])))internal++;
let z=[...W.slice(0,i),j,...W.slice(i)];if(!occurs(z,s))throw Error("unblocked "+tau+" "+i);}
for(let extra of [1,3]){let W2=W.map(x=>x>j?x+extra:x);if(occurs(W2,s))throw Error("larger avoid");for(let z=j;z<=j+extra;z++){for(let i of [0,Math.floor(W2.length/2),W2.length]){larger++;if(!occurs([...W2.slice(0,i),z,...W2.slice(i)],s))throw Error("larger");}}}
}
text({intervals,instances,gaps,internal,larger,tests,nodes});
