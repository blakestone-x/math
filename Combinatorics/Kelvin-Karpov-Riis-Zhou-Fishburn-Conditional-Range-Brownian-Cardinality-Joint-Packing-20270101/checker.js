function domains(n){
 const L=n-2,N=1<<L,c=Array(N).fill(0);
 let a=Array.from({length:n},(_,i)=>i);
 function rec(i){if(i<n){for(let j=i;j<n;j++){[a[i],a[j]]=[a[j],a[i]];rec(i+1);[a[i],a[j]]=[a[j],a[i]];}return;}
 let allowed=1, fixed=0, free=0;
 for(let p=0;p<n;p++){
 let v=a[p];if(v===0||v===n-1)continue;
 let preLess=false,preMore=false,postLess=false,postMore=false;
 for(let q=0;q<p;q++){if(a[q]<v)preLess=true;else preMore=true;}
 for(let q=p+1;q<n;q++){if(a[q]<v)postLess=true;else postMore=true;}
 let peak=!(postLess&&postMore),pit=!(preLess&&preMore); // peak = never first, pit = never last
 if(!peak&&!pit){allowed=0;break;}
 let bit=1<<(v-1);if(peak&&pit)free|=bit;else if(peak)fixed|=bit;
 }
 if(!allowed)return;
 let b=free;for(;;){c[fixed|b]++;if(b===0)break;b=(b-1)&free;}
 }
 rec(0);return c;
}
let cases=0,pairs=0,perms=0;
for(let n=3;n<=9;n++){
 let L=n-2,N=1<<L,c=domains(n);
 let fact=1;for(let i=1;i<=n;i++)fact*=i;perms+=fact;
 for(let a=0;a<N;a++){
 let sum=0;
 for(let b=0;b<N;b++){let h=0,lo=0,hi=0;for(let i=0;i<L;i++){h+=((b>>i&1)-(a>>i&1));lo=Math.min(lo,h);hi=Math.max(hi,h);}sum+=hi-lo;pairs++;}
 if(2*c[a]!==N*(n+2)-2*sum)throw Error('n '+n+' a '+a+' expected '+(N*(n+2)/2-sum)+' got '+c[a]);cases++;
 }
}
console.log(JSON.stringify({cases,pairs,perms}));