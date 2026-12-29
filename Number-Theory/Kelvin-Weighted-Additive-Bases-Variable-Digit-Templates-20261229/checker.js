
// exact collision DFA vs direct weighted integer sums. Node-compatible.
const cohorts=[[2,[1,1],10],[2,[1,2],10],[2,[1,1,2],9],[2,[1,2,5],9],[2,[1,2,4],9],[3,[1,1],5],[3,[1,2],5],[3,[1,2,5],4],[4,[1,2],4],[4,[1,1,2],3]];
let out=[];
function alphabet(B){return Array.from({length:1<<(B-1)},(_,m)=>[0,...Array.from({length:B-1},(_,i)=>i+1).filter(i=>m&(1<<(i-1)))])}
function local(D,b){let vals=[0];for(let a of b)vals=vals.flatMap(x=>D.map(d=>x+a*d));let out=new Set;for(let i=0;i<vals.length;i++)for(let j=0;j<vals.length;j++)out.add(JSON.stringify([vals[i]-vals[j],+(i!==j)]));return [...out].map(JSON.parse)}
function step(S,L,B){const N=new Set(["0:0"]);for(let s of S){let [c,f]=s.split(":").map(Number);for(let [d,g] of L){let t=c+d;if(t%B)continue;let flag=f||g;if(t===0&&flag)return null;N.add(t/B+":"+flag)}}return [...N].sort()}
function brute(A,b){let S=new Set([0]);for(let x of b){let T=new Set;for(let s of S)for(let a of A){let t=s+x*a;if(T.has(t))return false;T.add(t)}S=T}return true}
for(let [B,b,N] of cohorts){let Ds=alphabet(B),Ls=Ds.map(D=>local(D,b)),checks=0,rejected=0,accepted=0,states=new Set;
function dfs(S,A,n,prevGood){if(n===N)return;for(let i=0;i<Ds.length;i++){let D=Ds[i],AA=A.flatMap(a=>D.map(d=>a+d*B**n)),T=S===null?null:step(S,Ls[i],B);let truth=brute(AA,b);checks++;if((T!==null)!==truth)throw {B,b,n,D,S,T,A,truth};if(truth){accepted++;states.add(T.join(","));dfs(T,AA,n+1,true)}else rejected++}}
dfs(["0:0"],[0],0,true);out.push({B,b,N,checks,rejected,accepted,states:states.size})
}
console.log(JSON.stringify(out));
let checks=[];
for(let [B,b] of [[2,[1,1]],[2,[1,2]],[2,[1,1,2]],[2,[1,2,5]],[2,[1,2,4]],[3,[1,2]],[3,[1,2,5]],[4,[1,2]],[4,[1,1,2]],[4,[1,2,5]],[5,[1,2]],[6,[1,2]],[6,[1,2,5]],[3,[1,3,9]]]){
let D=alphabet(B), L=D.map(a=>local(a,b)), Q=[["0:0"]], ids=new Map([["0:0",0]]),edges=[];
for(let i=0;i<Q.length;i++){edges[i]=[];for(let j=0;j<D.length;j++){let T=step(Q[i],L[j],B);if(!T)continue;let k=T.join(",");if(!ids.has(k)){ids.set(k,Q.length);Q.push(T)}edges[i].push([ids.get(k),D[j].length])}}
let c=0,z=0,neg=0;
for(let start=0;start<Q.length;start++){let seen=new Set([start]);function traverse(v,num,den){for(let [w,m] of edges[v]){if(w<start)continue;let x=num*BigInt(m)**BigInt(b.length),y=den*BigInt(B);if(w===start){c++;if(x>y)throw {B,b,x,y};if(x===y)z++;else neg++;continue}if(seen.has(w))continue;seen.add(w);traverse(w,x,y);seen.delete(w)}}traverse(start,1n,1n)}
checks.push({B,b,states:Q.length,edges:edges.reduce((s,e)=>s+e.length,0),cycles:c,zero:z,negative:neg})
}
console.log(JSON.stringify(checks));


