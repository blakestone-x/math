function autom(m){
 const S=[[]];function match(xs){if(!xs.length)return [[]];let out=[];for(let i=1;i<xs.length;i+=2)for(let a of match(xs.slice(1,i)))for(let b of match(xs.slice(i+1)))out.push([[xs[0],xs[i]],...a,...b]);return out}for(let mask=1;mask<(1<<m);mask++){let xs=[];for(let i=0;i<m;i++)if(mask&(1<<i))xs.push(i);if(xs.length%2===0)S.push(...match(xs))}
 const DONE=S.length,N=DONE+1, key=p=>p.slice().sort((a,b)=>a[0]-b[0]).map(x=>x.join(',')).join(';'),index=new Map(S.map((s,i)=>[key(s),i]));
 let trans=[];
 for(let mask=0;mask<(1<<m);mask++){let T=Array.from({length:N},()=>Array(N).fill(0));T[DONE][DONE]=mask===0?1:0;for(let s=0;s<DONE;s++){let P=S[s],I=0;for(let[a,b]of P)I|=(1<<a)|(1<<b);if(I&~mask)continue;
 if(!mask){if(s===0)T[s][0]=1;continue}
 for(let V=0;V<(1<<(m-1));V++){let O=0,ok=true;for(let i=0;i<m;i++){let x=((I>>i)&1)+(i>0?((V>>(i-1))&1):0)+(i<m-1?((V>>i)&1):0);let o=2*((mask>>i)&1)-x;if(o<0||o>1||(!(mask&(1<<i))&&o)){ok=false;break}O|=o<<i}if(!ok)continue;
 let p=Array.from({length:m},(_,i)=>i),find=i=>{while(p[i]!==i)i=p[i];return i},cycles=0,unite=(a,b)=>{let x=find(a),y=find(b);if(x===y)cycles++;else p[x]=y};
 for(let[a,b]of P)unite(a,b);
 for(let i=0;i<m-1;i++)if(V&(1<<i))unite(i,i+1);
 let comp=new Map();for(let i=0;i<m;i++)if(mask&(1<<i)){let r=find(i);if(!comp.has(r))comp.set(r,[]);if(O&(1<<i))comp.get(r).push(i)}
 if(cycles){if(cycles===1&&comp.size===1&&O===0)T[s][DONE]++;continue}
 let pairs=[...comp.values()];if(pairs.some(c=>c.length!==2))continue;let q=index.get(key(pairs));if(q===undefined)throw Error('state');T[s][q]++;
 }}trans.push(T)}
 return trans
}
function machine(m){const T=autom(m),N=T[0].length,init=Array(N).fill(0);init[0]=1;let vecs=[init],index=new Map([[init.join(''),0]]),rows=[];for(let i=0;i<vecs.length;i++){let a=vecs[i], row=[];for(let mask=0;mask<(1<<m);mask++){let b=Array(N).fill(0);for(let k=0;k<N;k++)for(let j=0;j<N;j++)b[j]=Math.min(2,b[j]+a[k]*T[mask][k][j]);let key=b.join('');if(!index.has(key)){index.set(key,vecs.length);vecs.push(b)}let pop=mask.toString(2).replace(/0/g,'').length;row.push([index.get(key),m-pop,mask])}rows.push(row)}return {T,vecs,rows}}
function solve(n,m){const {vecs,rows}=machine(m);let a=vecs.map((_,i)=>i?1e9:0),hist=[];for(let t=1;t<=n;t++){let b=vecs.map(()=>1e9);for(let i=0;i<a.length;i++)for(let [j,w]of rows[i])b[j]=Math.min(b[j],a[i]+w);a=b;hist.push(Math.min(...a.filter((_,i)=>vecs[i].at(-1)===1)))}return {hist,vecs,rows}}
function certificate(m,p,q,n0){
 let {vecs,rows}=machine(m),N=vecs.length,good=new Set(vecs.flatMap((v,i)=>v.at(-1)===1?[i]:[]));
 for(let k=0;k<N;k++){let n=good.size;for(let i=0;i<N;i++)if(rows[i].some(([j])=>good.has(j)))good.add(i);if(good.size===n)break}
 let A=Array(N).fill(Infinity);A[0]=0;let histories=[A],parents=[];
 for(let n=1;n<n0+p;n++){let B=Array(N).fill(Infinity),P=Array(N).fill(null);for(let i of good)if(A[i]<Infinity)for(let[j,w,mask]of rows[i])if(good.has(j)&&A[i]+w<B[j]){B[j]=A[i]+w;P[j]=[i,mask]}A=B;histories.push(A);parents.push(P)}
 const accept=[...good].filter(i=>vecs[i].at(-1)===1),base=Array.from({length:p},(_,r)=>Math.min(...accept.map(i=>histories[n0+r][i])));
 let D=Array.from({length:p},()=>Array(N).fill(Infinity));for(let i of good)D[0][i]=p*histories[n0][i];
 let sweeps=0;for(;sweeps<p*good.size;sweeps++){let changed=false;for(let r=0;r<p;r++)for(let i of good)if(D[r][i]<Infinity)for(let[j,w]of rows[i])if(good.has(j)){let v=D[r][i]+p*w-q;if(v<D[(r+1)%p][j]){D[(r+1)%p][j]=v;changed=true}}if(!changed)break}
 if(sweeps===p*good.size)throw Error("negative cycle");
 for(let i of good){if(D[0][i]>p*histories[n0][i])throw Error("initial potential");for(let r=0;r<p;r++)for(let[j,w]of rows[i])if(good.has(j)&&D[(r+1)%p][j]>D[r][i]+p*w-q)throw Error("potential edge");}
 let lower=Array.from({length:p},(_,r)=>Math.min(...accept.map(i=>D[r][i]))),expected=base.map((x,r)=>p*x-q*r);
 // Find length-p cost-q cycles, reconstruct concrete mask word.
 let cycle=new Map();for(let s of good){let Z=new Map([[s,[0,[]]]]);for(let t=0;t<p;t++){let Q=new Map();for(let[i,[c,path]]of Z)for(let[j,w,mask]of rows[i])if(good.has(j)&&c+w<=q&&(!Q.has(j)||Q.get(j)[0]>c+w))Q.set(j,[c+w,[...path,mask]]);Z=Q}if(Z.has(s)&&Z.get(s)[0]===q)cycle.set(s,Z.get(s)[1]);}
 // DP on flag has visited a pumping state, retaining concrete word.
 let Z=new Map([[0,[0,[],cycle.has(0)?0:-1]]]),witness=[];
 for(let t=1;t<n0+p;t++){let Q=new Map();for(let [code,[c,path,pos]]of Z){let i=code%N;for(let[j,w,mask]of rows[i])if(good.has(j)){let flag=pos>=0||cycle.has(j),k=j+(flag?N:0),newpos=pos>=0?pos:cycle.has(j)?t:-1;if(!Q.has(k)||Q.get(k)[0]>c+w)Q.set(k,[c+w,[...path,mask],newpos]);}}Z=Q;if(t>=n0){let best=null;for(let i of accept){let a=Z.get(i+N);if(a&&(!best||a[0]<best[0]))best=a}if(!best){witness.push(null);continue}let state=0;for(let j=0;j<best[2];j++)state=rows[state].find(x=>x[2]===best[1][j])[0];witness.push({cost:best[0],word:best[1],pos:best[2],cycle:cycle.get(state)})}}
 if(lower.some((x,i)=>x!==expected[i]))throw Error("lower mismatch");
 for(let r=0;r<p;r++){let w=witness[r];if(!w||w.cost!==base[r]||w.word.length!==n0+r||w.cycle.length!==p)throw Error("witness size/cost");function replay(start,word){let i=start,c=0;for(let mask of word){let [j,v]=rows[i].find(x=>x[2]===mask);i=j;c+=v}return [i,c]}
 let [end,cost]=replay(0,w.word),[s]=replay(0,w.word.slice(0,w.pos)),[s2,cc]=replay(s,w.cycle);if(!accept.includes(end)||cost!==base[r]||s!==s2||cc!==q)throw Error("pump validation");}
 return {m,p,q,n0,N,good:good.size,sweeps,base,lower,expected,pumpStates:cycle.size,witness,initial:histories.slice(1,n0).map(a=>Math.min(...accept.map(i=>a[i])))}
}
function brute(m,n,maxD){
 const N=m*n, adj=Array.from({length:N},(_,v)=>{let r=v%m,c=Math.floor(v/m),a=[];if(r)a.push(v-1);if(r+1<m)a.push(v+1);if(c)a.push(v-m);if(c+1<n)a.push(v+m);return a});
 let keep=Array(N).fill(1),checked=0,unique=0;
 function count(){let start=keep.indexOf(1),K=keep.reduce((s,x)=>s+x,0);if(K<4||K%2)return 0;for(let i=0;i<N;i++)if(keep[i]&&adj[i].filter(j=>keep[j]).length<2)return 0;
 let used=Array(N).fill(0),cycles=0;used[start]=1;
 function dfs(v,k,first){if(cycles>=2)return;if(k===K){if(adj[v].includes(start)&&first<v)cycles++;return}for(let w of adj[v])if(keep[w]&&!used[w]){used[w]=1;dfs(w,k+1,k===1?w:first);used[w]=0}}
 dfs(start,1,-1);return cycles
 }
 for(let d=0;d<=maxD;d++){unique=0;function go(i,k){if(!k){checked++;if(count()===1)unique++;return}for(let j=i;j+k<=N;j++){keep[j]=0;go(j+1,k-1);keep[j]=1}}go(0,d);if(unique)return {m,n,d,checked,unique}}
 return {m,n,d:null,checked}
}
let results=[certificate(3,3,1,3),certificate(4,2,0,3),certificate(5,14,6,20),certificate(6,10,4,30)];
console.log(JSON.stringify(results,null,2));
console.log(JSON.stringify(([[3,2,0],[3,3,1],[3,4,2],[3,5,1],[3,6,2],[3,7,3],[3,8,2],[4,2,0],[4,3,2],[4,4,2],[4,5,2],[5,2,0],[5,3,1],[5,4,2],[6,2,0],[6,3,2]]).map(x=>brute(...x))));
