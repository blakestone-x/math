// Exact finite certificate for the split-prime template extension lemma.
const assert=(b,s)=>{if(!b)throw Error(s)};
const pc=x=>{let k=0;while(x){x&=x-1;k++}return k};
const desc=x=>x.slice().sort((a,b)=>b-a);
const key=(r,c)=>r.join(",")+"|"+c.join(",");
function margins(mask,r,c){let R=Array(r).fill(0),C=Array(c).fill(0);for(let i=0;i<r;i++)for(let j=0;j<c;j++)if(mask>>(i*c+j)&1){R[i]++;C[j]++}return [R,C]}
function sorted(x){return x.every((v,i)=>!i||v<=x[i-1])}
function pentagon(z){if(z.length<5)return null;const A=z.map(x=>z.map(y=>pc(x^y)===4));for(let a=0;a<z.length;a++)for(let b=a+1;b<z.length;b++)if(A[a][b])for(let c=a+1;c<z.length;c++)if(c!==b&&A[b][c]&&!A[a][c])for(let d=a+1;d<z.length;d++)if(d!==b&&d!==c&&A[c][d]&&!A[a][d]&&!A[b][d])for(let e=a+1;e<z.length;e++)if(e!==b&&e!==c&&e!==d&&A[d][e]&&A[e][a]&&!A[e][b]&&!A[e][c]){let q=[a,b,c,d,e].map(i=>z[i]);for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)assert((pc(q[i]^q[j])===4)===(j-i===1||j-i===4),"pentagon witness");return q}return null}
let shapes=[];
for(const [r,c] of [[2,5],[3,4],[3,5],[4,4]]){let B=new Map,bad=new Set,count=0;for(let m=0;m<1<<(r*c);m++){let [R,C]=margins(m,r,c);if(!sorted(R)||!sorted(C))continue;const k=key(R,C);if(!B.has(k))B.set(k,[]);B.get(k).push(m);count++}for(const [k,z] of B){let p=pentagon(z);if(p){bad.add(k);console.log("bad",r,c,k,p.join(","))}}console.log("shape",r,c,"buckets",B.size,"sorted-masks",count,"bad-buckets",bad.size);for(const [a,b] of [[r,c],[c,r]]){if(shapes.some(s=>s.a===a&&s.b===b))continue;let table=new Uint8Array(1<<(a*b));for(let m=0;m<table.length;m++){const [R,C]=margins(m,a,b);const k=a===r?key(desc(R),desc(C)):key(desc(C),desc(R));table[m]=+bad.has(k)}shapes.push({a,b,table})}}
assert(shapes.filter(x=>x.a+x.b===7).length===4,"small shapes");
const memo=new Map;
function comb(n,k){let key=n+","+k;if(memo.has(key))return memo.get(key);let out=[];function f(a,s){if(s.length===k){out.push(s);return}for(let i=a;i<=n-k+s.length;i++)f(i+1,[...s,i])}f(0,[]);memo.set(key,out);return out}
function bad(M,r0,c0){const r=M.length,c=M[0].length;let R=M.map(row=>row.reduce((s,x,j)=>s+(x<<j),0)),C=M[0].map((_,j)=>M.reduce((s,row,i)=>s+(row[j]<<i),0));for(const A of [R,C])for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++){let a=pc(A[i]&~A[j]),b=pc(A[j]&~A[i]);if(a>=2&&b>=2&&a+b>=5)return true}for(const {a,b,table} of shapes){if(a===2||b===2||a>r||b>c)continue;for(const I of comb(r,a))for(const J of comb(c,b)){if(I[a-1]<r0&&J[b-1]<c0)continue;let m=0,k=0;for(const i of I)for(const j of J)m|=M[i][j]<<k++;if(table[m])return true}}return false}
assert(shapes.find(x=>x.a===2&&x.b===5).table[(7<<0)+(24<<5)],"2x5 counts 3,2");
function LR(M){let r=M.length,c=M[0].length,R=M.map(row=>row.reduce((a,b)=>a+b,0)),C=M[0].map((_,j)=>M.reduce((a,row)=>a+row[j],0));const L=(R,C)=>R.filter(x=>x>=2).length<=1&&C.filter(x=>x>=2).length<=1&&R.every(x=>!(x>=2&&c-x>=2))&&C.every(x=>!(x>=2&&r-x>=2));return {L:L(R,C),R:L(R.map(x=>c-x),C.map(x=>r-x)),J:(r===2&&c===4&&R.every(x=>x===2)&&C.every(x=>x===1))||(r===4&&c===2&&R.every(x=>x===1)&&C.every(x=>x===2)),P:r===c&&R.every(x=>x===1)&&C.every(x=>x===1)}}
function good(M){const q=LR(M);return q.L||q.R||q.J}
function conn(M,r0,c0){const r=M.length,c=M[0].length;for(let i=0;i<r;i++)for(let k=i+1;k<r;k++){if(r-r0===2&&(i!==r0||k!==r0+1)||r-r0===1&&k!==r0)continue;for(let j=0;j<c;j++)for(let l=j+1;l<c;l++){if(c-c0===2&&(j!==c0||l!==c0+1)||c-c0===1&&l!==c0)continue;if(M[i][j]===M[k][l]&&M[i][l]===M[k][j]&&M[i][j]!==M[i][l])return true}}return false}
function* vec(n,L){for(let k=0;k<L**n;k++){let a=[],v=k;for(let i=0;i<n;i++){a.push(v%L);v=Math.floor(v/L)}yield a}}
function* oldPairs(n,L,lo=0,cur=[]){if(cur.length===n){yield cur;return}for(let i=lo;i<L;i++)yield* oldPairs(n,L,i,[...cur,i])}
function* mults(L){for(const counts of vec(L,3)){let a=[];for(let i=0;i<L;i++)for(let j=0;j<counts[i];j++)a.push(i);yield a}}
function* aps(){for(let a=0;a<=2;a++)for(let b=0;b<=2;b++)if(a+b>0&&a+b<=3)yield [a,b]}
let totals={perm:[0,0,0],cross:[0,0,0],exception:[0,0,0]};
// Permutation bases of size 2,3,4. Independent simultaneous pair relabeling.
for(let k=2;k<=4;k++)for(const [a,b] of aps()){let n=0,g=0,gen=0;for(const types of oldPairs(k,1<<(a+b)))for(let bits=0;bits<1<<(a*b);bits++){gen++;let M=Array.from({length:k+a},(_,i)=>Array.from({length:k+b},(_,j)=>i<k&&j<k?+(i===j):i<k?((types[i]>>(a+j-k))&1):j<k?((types[j]>>(i-k))&1):((bits>>((i-k)*b+j-k))&1)));if(!conn(M,k,k))continue;n++;if(good(M)){g++;if(k>=3)assert(a===1&&b===1&&LR(M).P,"large permutation extension")}else assert(bad(M,k,k),"permutation extension obstruction")}console.log("perm",k,a,b,gen,n,g);totals.perm[0]+=gen;totals.perm[1]+=n;totals.perm[2]+=g}
// Cross bases compressed: 0,1,2 copies of each regular type, core vertices distinguished.
for(let state=0;state<=1;state++)for(const [a,b] of aps()){const core=state+1,rold=[],cold=[];let n=0,g=0,gen=0;
for(const rt of vec(core,1<<b))for(const ru of mults(1<<b))if(rt.length+ru.length>=2)rold.push(rt.concat(ru));
for(const ct of vec(core,1<<a))for(const cu of mults(1<<a))if(ct.length+cu.length>=2)cold.push(ct.concat(cu));
const base=(i,j)=>state===0?+((i===0)!==(j===0)):i===0?+(j!==1):j===0?+(i!==1):+(i===1&&j===1);
for(const rt of rold)for(const ct of cold)for(let bits=0;bits<1<<(a*b);bits++){gen++;let r0=rt.length,c0=ct.length;let M=Array.from({length:r0+a},(_,i)=>Array.from({length:c0+b},(_,j)=>i<r0&&j<c0?base(i,j):i<r0?((rt[i]>>(j-c0))&1):j<c0?((ct[j]>>(i-r0))&1):((bits>>((i-r0)*b+j-c0))&1)));if(!conn(M,r0,c0))continue;n++;if(good(M))g++;else assert(bad(M,r0,c0),"cross extension obstruction")}console.log("cross",state,a,b,gen,n,g);totals.cross[0]+=gen;totals.cross[1]+=n;totals.cross[2]+=g}
// Exceptional 2-by-4 base with row sums 2,2 and every column sum 1.
for(const [a,b] of aps()){let n=0,g=0,gen=0;const r0=2,c0=4,r=r0+a,c=c0+b;for(let m=0;m<1<<(r*c-8);m++){gen++;let k=0,M=Array.from({length:r},(_,i)=>Array.from({length:c},(_,j)=>i<r0&&j<c0?+(i===+(j>=2)):m>>k++&1));if(!conn(M,r0,c0))continue;n++;assert(!good(M)&&bad(M,r0,c0),"exception cannot extend")}console.log("exception",a,b,gen,n,g);totals.exception[0]+=gen;totals.exception[1]+=n}
console.log("totals generated,connected,good",JSON.stringify(totals));console.log("PASS");