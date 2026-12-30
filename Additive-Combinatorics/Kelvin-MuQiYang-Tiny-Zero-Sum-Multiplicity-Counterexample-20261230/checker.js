// Exact positional-subsequence certificate for Mu–Qi–Yang's multiplicity question.
const S=[[1,2],[1,5],[0,2],[0,2],[0,3],[1,0],[1,3]];
const ord=([x,y])=>{for(let d=1;d<=6;d++)if(d*x%2===0&&d*y%6===0)return d;throw Error('order');};
const weights=S.map(g=>6/ord(g)); let zero=[], eligible=0;
for(let mask=1;mask<2**S.length;mask++){let x=0,y=0,w=0;for(let j=0;j<S.length;j++)if(mask>>j&1){x+=S[j][0];y+=S[j][1];w+=weights[j];}if(w<=6)eligible++;if(x%2===0&&y%6===0){zero.push([mask,w]);if(w<=6)throw Error('tiny zero sum');}}
const freq=new Map();for(let g of S)if(ord(g)===6)freq.set(g.join(','),(freq.get(g.join(','))||0)+1);
if(S.length!==7||Math.max(...freq.values())!==1)throw Error('multiplicity');
console.log(JSON.stringify({weights,masks:127,eligible,zero,minimumZeroWeight:Math.min(...zero.map(x=>x[1])),maxOrderSixMultiplicity:1}));