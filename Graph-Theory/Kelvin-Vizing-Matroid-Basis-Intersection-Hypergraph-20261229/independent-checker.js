const pop=x=>{let s=0;while(x){x&=x-1;s++}return s};
let seed=1278237;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return Math.floor(seed/4294967296*n)}
let pass=0,rows=0,prodPairs=0,prodValid=0;
for(let tr=0;tr<1000;tr++){let n=2+rnd(6),r=1+rnd(n),E=(1<<n)-1,all=[];for(let a=1;a<=E;a++)if(pop(a)===r)all.push(a);let F=all.filter(()=>rnd(5)>1);if(!F.length||F.length>15||F.reduce((a,b)=>a|b,0)!==E)continue;
let prop=true;for(let W=0;W<=E;W++){let U=0;for(let b of F)if((W&b)===b)U|=b;if(U!==0&&U!==W){prop=false;break}}if(!prop)continue;
let N=F.length,k=N,full=(1<<N)-1,Us=new Int32Array(1<<N),Ns=new Int32Array(1<<N),R=new Int32Array(1<<N);for(let i=0;i<N;i++)for(let j=0;j<N;j++)if(F[i]&F[j])R[i]|=1<<j;
for(let S=1;S<=full;S++){let x=S&-S,i=Math.log2(x),s=S^x;Us[S]=Us[s]|F[i];Ns[S]=Ns[s]|R[i];if(Ns[S]===full)k=Math.min(k,pop(S))}
for(let S=0;S<=full;S++){let U=Us[S],T=E^U;for(let B of F)if(!(B&U))T&=~B;if(k*pop(U|T)>n*pop(S))throw Error('local');rows++}
for(let z=0;z<100;z++){let S=rnd(1<<N),T=rnd(1<<N);prodPairs++;if((Ns[S]|T)===full&&(Ns[T]|S)===full){prodValid++;let miss=E&~(Us[S]|Us[T]);if(k*(pop(Us[S])+pop(miss))>n*pop(S)||k*(pop(Us[T])+pop(miss))>n*pop(T))throw Error('fiber')}}pass++;
}
console.log({pass,rows,prodPairs,prodValid});