const N=11,all=(1<<N)-1,pc=new Uint8Array(all+1);for(let a=1;a<=all;a++)pc[a]=pc[a>>1]+(a&1);
const bits=m=>{let a=[];for(let i=0;i<N;i++)if(m>>i&1)a.push(i);return a};
const patterns=[];for(let a=0;a<=4;a++)for(let b=a;b<=4;b++)for(let c=b;c<=4;c++)for(let d=c;d<=4;d++)if(a+b+c+d===10&&a+b>=2&&a+b+c>=5)patterns.push([a,b,c,d].filter(x=>x));
const partial=new Map;for(let P of patterns)for(let u=0;u<(1<<P.length);u++){let A=P.filter((_,i)=>u>>i&1),s=A.join('');partial.set(s,0);}
for(let [p,_]of partial){let a=p.split('').filter(Boolean).map(Number),z=0;for(let x=1;x<=4;x++)if(partial.has([...a,x].sort().join('')))z|=1<<x;partial.set(p,z);}
const triples=[];for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)for(let c=b+1;c<N;c++)triples.push((1<<a)|(1<<b)|(1<<c));const tr=Array(all+1).fill(0n);for(let a=0;a<=all;a++){if(pc[a]===3||pc[a]===4)for(let t=0;t<triples.length;t++)if((a&triples[t])===triples[t])tr[a]|=1n<<BigInt(t);}
let nodes=0,leaves=0,collisions=0,options=0,cut=0,rootResults=[];
function solve(A,P,S,U){nodes++;if(nodes>1000000)throw Error('cap');let v=-1,score=Infinity;
for(let i=0;i<N;i++){if(!partial.has(P[i]))throw Error('bad pattern');let d=pc[A[i]],r=4-P[i].length;if(d===0)continue;if(d>4*r){cut++;return;}let ss=(4*r-d)*100+20*pc[partial.get(P[i])]+d;if(ss<score){v=i;score=ss;}}
if(v<0){leaves++;let support=S.map(s=>s.replace(/[01]/g,'x'));for(let i=0;i<N;i++)if(P[i].length===4){for(let j=i+1;j<N;j++)if(P[j].length===4&&support[i]===support[j]){collisions++;return;}}throw Error('witness '+JSON.stringify({P,S}));}
let w=bits(A[v]).reduce((i,j)=>{let f=t=>(4*(4-P[t].length)-pc[A[t]])*100+20*pc[partial.get(P[t])]+pc[A[t]];return f(j)<f(i)?j:i;});
let orbit=new Set();
for(let B=A[v];B;B=(B-1)&A[v]){let b=pc[B];if(!(B>>w&1)||b>4||!(partial.get(P[v])>>b&1)||(U&tr[B]))continue;
let M=all;for(let j of bits(B))M&=A[j];M&=~(1<<v);
for(let A0=M;;A0=(A0-1)&M){let C=A0|(1<<v),a=pc[C];
if(a<=4&&!(U&tr[C])&&bits(C).every(i=>partial.get(P[i])>>b&1)&&bits(B).every(i=>partial.get(P[i])>>a&1)){
let ck=bits(C).filter(i=>i!==v).map(i=>S[i]).sort().join(',')+'|'+bits(B).filter(i=>i!==w).map(i=>S[i]).sort().join(',');
if(!orbit.has(ck)){orbit.add(ck);options++;let a2=A.slice(),p2=P.slice(),s2=S.map((s,i)=>s+(C>>i&1?'0':B>>i&1?'1':'*'));
for(let i of bits(C)){a2[i]&=~B;p2[i]=[...P[i],String(b)].sort().join('')}for(let i of bits(B)){a2[i]&=~C;p2[i]=[...P[i],String(a)].sort().join('')}
solve(a2,p2,s2,U|tr[C]|tr[B]);}}
if(!A0)break;}
}}
for(let [a,b]of [[4,4],[3,4],[3,3]]){let l=(1<<a)-1,r=((1<<b)-1)<<a,A=Array.from({length:N},(_,i)=>(all^(1<<i))&~(l>>i&1?r:r>>i&1?l:0)),P=Array.from({length:N},(_,i)=>l>>i&1?String(b):r>>i&1?String(a):''),S=Array.from({length:N},(_,i)=>l>>i&1?'0':r>>i&1?'1':'*');let prev=[nodes,leaves];solve(A,P,S,tr[l]|tr[r]);rootResults.push([a,b,nodes-prev[0],leaves-prev[1]]);}
console.log({patterns,nodes,leaves,collisions,options,cut,rootResults});
