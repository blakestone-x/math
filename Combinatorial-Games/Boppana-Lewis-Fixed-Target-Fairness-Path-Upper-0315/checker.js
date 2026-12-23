// Exact finite regressions for Boppana--Lewis parity involution and bound.
const N=12,F=Array(N+1).fill(1n);for(let i=1;i<=N;i++)F[i]=F[i-1]*BigInt(i);
const C=Array.from({length:N+1},(_,i)=>Array.from({length:i+1},(_,j)=>F[i]/F[j]/F[i-j]));
function check(c,m){if(!c)throw Error(m)}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j]*C[i+j][i];return c}
function g(h){return Array.from({length:h.length+1},(_,i)=>(h[i]||0n)-BigInt(i+1)*(i?h[i-1]:0n))}
let roots=[{s:"()",g:[1n,-2n],size:1}],rootChecks=1;
for(let n=2;n<=N;n++){let out=[];function rec(rem,start,children,h){if(!rem){let val=h.reduce((a,c,i)=>a+c*F[n]/F[i+1],0n);check(val>=0n,"negative fixed root");if(children.length===1)check(val===0n,"leaf not fair");out.push({s:"("+children.map(x=>x.s).join("")+")",g:g(h),size:n});return;}for(let i=start;i<roots.length&&roots[i].size<=rem;i++){let r=roots[i];rec(rem-r.size,i,[...children,r],mul(h,r.g));}}rec(n-1,0,[],[1n]);roots.push(...out);rootChecks+=out.length;}
function parse(s){let a=[],st=[];for(let ch of s)if(ch==="("){let i=a.length;a.push([]);if(st.length){let p=st.at(-1);a[p].push(i);a[i].push(p)}st.push(i)}else st.pop();return a}
function code(a,verts=a.map((_,i)=>i)){let allowed=new Set(verts),best="~";for(let x of verts){function rc(v,p){return "("+a[v].filter(w=>w!==p&&allowed.has(w)).map(w=>rc(w,v)).sort().join("")+")"}let s=rc(x,-1);if(s<best)best=s}return best}
function comps(a,S,u){let T=new Set(S);T.delete(u);let out=[];while(T.size){let v=T.values().next().value,q=[v];T.delete(v);for(let i=0;i<q.length;i++)for(let w of a[q[i]])if(T.has(w)){T.delete(w);q.push(w)}out.push(q)}return out}
function mid(a,S,u,v){let T=new Set(S),par=new Map([[u,-1]]),q=[u];for(let i=0;i<q.length&&!par.has(v);i++)for(let w of a[q[i]])if(T.has(w)&&!par.has(w)){par.set(w,q[i]);q.push(w)}let w=v;while(par.get(w)!==u)w=par.get(w);if(w===v)return [];return comps(a,S.filter(x=>x!==v),u).find(q=>q.includes(w))}
function game(a,ord,r){let S=a.map((_,i)=>i),k=0;while(S.length){let u=ord.find(x=>S.includes(x));k++;if(u===r)return k;S=comps(a,S,u).find(q=>q.includes(r))}throw Error("no target")}
function partner(a,ord,r){let S=a.map((_,i)=>i);for(;;){if(S.length===1)return null;let [u,v]=ord.filter(x=>S.includes(x));let T=mid(a,S,u,v);if(T.includes(r)){S=T;continue}let z=ord.slice(),i=z.indexOf(u),j=z.indexOf(v);[z[i],z[j]]=[z[j],z[i]];return z;}}
let permChecks=0,survivorChecks=0,freeChecks=1,weightedChecks=0;
function permutations(a,k=0){if(k===a.length)return [a.slice()];let out=[];for(let j=k;j<a.length;j++){[a[k],a[j]]=[a[j],a[k]];out.push(...permutations(a,k+1));[a[k],a[j]]=[a[j],a[k]];}return out}
let prev=["()"],cache=new Map([["()",[1n,1]],["",[0n,0]]]);
function rootvals(a){let n=a.length;function branch(v,p){let h=[1n];for(let w of a[v])if(w!==p)h=mul(h,branch(w,v));return g(h)}return a.map((_,v)=>{let h=[1n];for(let w of a[v])h=mul(h,branch(w,v));return h.reduce((s,x,k)=>s+x*F[n]/F[k+1],0n)})}
for(let n=2;n<=N;n++){let set=new Set();for(let s of prev){let a=parse(s);for(let v=0;v<a.length;v++){a[v].push(n-1);a.push([v]);set.add(code(a));a.pop();a[v].pop()}}prev=[...set];for(let s of prev){let a=parse(s),V=a.map((_,i)=>i),val=0n;let lcm=F[n-2]; // m<=n-2, exact common factorial
for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){let T=mid(a,V,u,v),[num,m]=cache.get(T.length?code(a,T):"");val+=num*(lcm/F[m]);}
val*=2n; // n! / (n choose 2) / (n-2)! = 2
let roots=rootvals(a),total=roots.reduce((a,b)=>a+b,0n);check(val===total,"middle recurrence mismatch");check(total>=0n&&(n===2||3n*total<=F[n]),"path upper");cache.set(s,[total,n]);freeChecks++;
// Weighted edge identity with n! common denominator; component-root probability products denominator a!b!.
let lhs=roots.reduce((s,x,i)=>s+BigInt(a[i].length+1)*x,0n),rhs=F[n];for(let u=0;u<n;u++)for(let v of a[u])if(u<v){let T=comps(a,V,u).find(q=>q.includes(v)),U=V.filter(x=>!T.includes(x));function subset(T,r){let ids=new Map(T.map((x,i)=>[x,i])),A=T.map(x=>a[x].filter(y=>ids.has(y)).map(y=>ids.get(y)));return rootvals(A)[ids.get(r)]}rhs-=subset(T,v)*subset(U,u)*(F[n]/(F[T.length]*F[U.length]));}check(lhs===rhs,"weighted edge identity");weightedChecks++;
if(n<=7)for(let ord of permutations(V.slice())){let survivors=0;for(let r of V){let p=partner(a,ord,r),k=game(a,ord,r);if(p===null){check(k%2===1,"survivor wrong parity");survivors++;}else{check(partner(a,p,r).join()===ord.join(),"not involution");check(game(a,p,r)%2!==k%2,"not sign reversing");}permChecks++;}check(survivors<=1,"multiple surviving targets");survivorChecks++;}
}}
console.log({rootChecks,freeChecks,weightedChecks,permChecks,survivorChecks});
