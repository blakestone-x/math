const tally=[];
function test(n){
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);let N=E.length;
 let cuts=[];for(let s=1;s<(1<<(n-1));s++){let c=0;for(let e=0;e<N;e++){let [i,j]=E[e];if(((s>>i)^(s>>j))&1)c|=1<<e;}cuts.push(c)}
 function pop(x){let t=0;while(x){x&=x-1;t++}return t}
 let by={};for(let m=Math.ceil(3*n/2);2*m<4*n;m++)by[m]={total:0,connectedMin3:0,singleFatal:0,bestReg:Infinity,bestNonreg:Infinity,regExample:null,nonregExample:null};
 for(let mask=0;mask<(1<<N);mask++){
 let m=pop(mask),o=by[m];if(!o)continue;o.total++;
 let stars=Array.from({length:n},()=>[]);for(let e=0;e<N;e++)if(mask&(1<<e)){let [i,j]=E[e];stars[i].push(1<<e);stars[j].push(1<<e)}
 let deg=stars.map(x=>x.length);if(Math.min(...deg)<3)continue;
 let C=cuts.map(c=>c&mask);if(C.includes(0))continue;o.connectedMin3++;
 C=C.filter(c=>pop(c)<=4);
 let P=[];for(let s of stars)for(let i=0;i<s.length;i++)for(let j=i+1;j<s.length;j++)P.push(s[i]|s[j]);
 if(P.some(s=>C.some(c=>(s&c)===c))){o.singleFatal++;continue;}
 let count=0;for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){let S=P[i]|P[j];if(C.some(c=>(S&c)===c))count++}
 let reg=Math.max(...deg)<=4;
 if(reg&&count<o.bestReg){o.bestReg=count;o.regExample=mask}if(!reg&&count<o.bestNonreg){o.bestNonreg=count;o.nonregExample=mask}
 }
 tally.push({n,by});
}
for(let n=4;n<=7;n++)test(n);console.log(tally);