let seed=20161229;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let fixtures=0,coverCases=0,projectionCases=0,productCases=0,prodCover=0;
function mkGraph(n){return {n,N:Array.from({length:n},(_,i)=>1<<i)}}
function edge(G,i,j){G.N[i]|=1<<j;G.N[j]|=1<<i}
function union(G,A){let u=0;for(let i=0;i<G.n;i++)if(A>>i&1)u|=G.N[i];return u}
function pop(a){let s=0;while(a){a&=a-1;s++}return s}
function opt(G,X){let min=G.n;for(let A=0;A<1<<G.n;A++)if((union(G,A)&X)===X)min=Math.min(min,pop(A));return min}
for(let trial=0;trial<160;trial++){
 let q=2+rnd(3),Q=mkGraph(q);for(let i=1;i<q;i++)edge(Q,i,rnd(i));for(let i=0;i<q;i++)for(let j=0;j<i;j++)if(rnd(4)==0)edge(Q,i,j);
 let mods=[],total=0;for(let i=0;i<q;i++){let sz=1+rnd(3);let m=mkGraph(sz);for(let a=0;a<sz;a++)for(let b=0;b<a;b++)if(rnd(3)==0)edge(m,a,b);mods.push({m,X:rnd(1<<sz),off:total});total+=sz}
 let G=mkGraph(total),X=0,Qn=0,groups=[];
 for(let i=0;i<q;i++){let o=mods[i].off,m=mods[i].m;X|=mods[i].X<<o;for(let a=0;a<m.n;a++)for(let b=0;b<a;b++)if(m.N[a]>>b&1)edge(G,o+a,o+b);for(let j=0;j<i;j++)if(Q.N[i]>>j&1)for(let a=0;a<m.n;a++)for(let b=0;b<mods[j].m.n;b++)edge(G,o+a,mods[j].off+b)
 let T=mods[i].X;mods[i].ct=opt(m,T)<=1?1:2;mods[i].co=Qn;Qn+=mods[i].ct;
 if(mods[i].ct===1){mods[i].color=Array(m.n).fill(0);groups.push(T<<o);continue}
 let best=-1,C=0;for(let c=0;c<1<<m.n;c++){let score=0;for(let a=0;a<m.n;a++)for(let b=0;b<a;b++)if((T>>a&1)&&(T>>b&1)&&!(m.N[a]>>b&1)&&((c>>a^c>>b)&1))score++;if(score>best){best=score;C=c}}
 let colors=[];for(let a=0;a<m.n;a++)if(T>>a&1)colors[a]=C>>a&1;else{let z=-1;for(let b=0;b<m.n;b++)if((T>>b&1)&&!(m.N[a]>>b&1)){z=b;break}if(z<0)throw Error('no nonneighbor');colors[a]=1-(C>>z&1)}mods[i].color=colors;
 for(let c=0;c<2;c++){let b=0;for(let a=0;a<m.n;a++)if((T>>a&1)&&colors[a]===c)b|=1<<(o+a);groups.push(b)}
 }let P=mkGraph(Qn);let Y=0;for(let i=0;i<q;i++)for(let a=0;a<mods[i].ct;a++){let v=mods[i].co+a;if(groups[v])Y|=1<<v;for(let j=0;j<i;j++)if(Q.N[i]>>j&1)for(let b=0;b<mods[j].ct;b++)edge(P,v,mods[j].co+b)}
 function proj(A){let R=0;for(let i=0;i<q;i++){let {m,off,ct,co,color}=mods[i];let K=(A>>off)&((1<<m.n)-1);if(!K)continue;if(ct===1)R|=1<<co;else if(pop(K)>=2)R|=3<<co;else R|=1<<(co+color[Math.log2(K)])}return R}
 if(opt(G,X)!==opt(P,Y))throw Error('gamma');fixtures++;
 for(let A=0;A<1<<G.n;A++){let B=proj(A),U=union(G,A),W=union(P,B);if(pop(B)>pop(A))throw Error('count');for(let i=0;i<P.n;i++)if(groups[i]){if((A&groups[i])&&!(B>>i&1))throw Error('touch');if((U&groups[i])===groups[i]&&!(W>>i&1))throw Error('cover')}projectionCases++;if((U&X)===X)coverCases++}
 // random layer selections on K2, all three nonempty choices of target layers
 for(let t=0;t<100;t++){let A=rnd(1<<G.n),B=rnd(1<<G.n),Z=1+rnd(3);let D=proj(A),E=proj(B);productCases++;if((!(Z&1)||((union(G,A)|B)&X)===X)&&(!(Z&2)||((union(G,B)|A)&X)===X)){prodCover++;if((Z&1)&&((union(P,D)|E)&Y)!==Y)throw Error('product1');if((Z&2)&&((union(P,E)|D)&Y)!==Y)throw Error('product2')}}
}
console.log({fixtures,projectionCases,coverCases,productCases,prodCover});