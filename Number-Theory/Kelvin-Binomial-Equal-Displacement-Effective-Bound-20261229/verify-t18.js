let rows=0,tests=0,zeros=[];
function sign(n,k,t){tests++;let a=1n,b=1n;for(let i=0;i<t;i++)a*=BigInt(n-i)*BigInt(k+i+1);for(let i=0;i<2*t;i++)b*=BigInt(n-k-i);return a<b?-1:a>b?1:0}
for(let t=2;t<=18;t++)for(let n=2*t+1;n<49*t*t;n++){
 rows++;let lo=1,hi=n-2*t;
 while(lo<=hi){const k=(lo+hi)>>1,s=sign(n,k,t);if(!s){zeros.push([n,k,t]);break}if(s<0)lo=k+1;else hi=k-1;}
}
console.log(JSON.stringify({rows,tests,zeros}));
