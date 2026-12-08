# A245212 p47 fixed/negative173 remainder: guarded deterministic sequential runner and collector.
import argparse,hashlib,json,os,pathlib,resource,subprocess,sys,tempfile,time
WORKER_SHA='387f8fdee8e7c89bc158e0d26ca2a1e48a091f0fd800c675863acc288672a09c'
SPECS={
 'fixed':(2301,405,103,5255680,170440,'4329fe7d3d592dd7c278a9344fb8988d1a096b515365e3cdc787e7e7f2904bdf','60cd7d4e49797ee2aeb226e8d362c5b996c3cb9c0cd3fd7419df56eacbd7d4a8'),
 'negative173':(1238,1036,81,3976100,82410,'41a4c62081247ec6e1ff0b797b26f80b79f2a2cc2167274d185d9e9a450807ff','20d09c4fa1648311e9761c0962423e522a10935f2b9597bcc7fb9b48e25db0eb')}
MODEL_PINS={"fixed":["b98637b25829aa2289e61262df170bd210f8b2bb107d2d05522ac123498d11d6","8ab9b7aeb36b73d6c9c4d332ddcaa1de607fc0d87601abdc675f8a9b4ca2635a","253a731753c407ecb58cb1cacd92205c3bc65ffd50f20d4699c22209691667b6","8df5e557e4ac3e12043485e6803e6e8c633fbcf7752ee19e339bc908b2ca539b","50377dd2cb12c2f8683d13f3a3b6a7ebd2801b7732f0312b83d6015eafe1e6e9","4fb642c3d7df8b5ed42c252e14f7d0f65c49e94b9b4c981532a9a168c8d65617","c9c5b4edede393cf09645a83857e15abd7ce9c87e3be8a026138f6a5669c56da","262411a0106518a6a8cd2720ba59c32cf725b10a3afdbb156ca3ae3fad04c598","2167739160ea893e542bcdf2bad764b1dcc5e1d91b56e3e07df0b381888436a5","48b55eec86371baece199f40516e9e00654827ae3479296603e794e68dac9210","3337ee82c983dd04327e2cb92e4157ab8b8f60ea000a5152c4216732683df0c4","4c9cd25446cbe1690fdd3231e1704e6915041e56578d2a809439a162c4cfc04b","094f8a21d55b7ed238cb73f259a1e2cec3610b98680cd618e7578d640a1e19e8","48e7f8dcd89a1ee5c83360692422cec8b8fd1e1ffcba0d3e151b7372d9daeee7","3fe990643e061f595d7d86dddf336bbfabe7cee4f0c6951b27842c95900651e4","054a347edf6ffaef1a815126bdeaca6f43d8d7666d2466ed3fed5884333e4056","ecbb043d460e7d7d95842beadbd04834176d3da4c1a673e1e4a139a96f206bbd","c70aae6fe8761c15f1df080865e40d071f4e140096646c304760794718609c85","edd021df112c48edf31a5df9d7215041c57a6e3bfe8cb22c57ae1cc2f729934f","0d7bd8e6610e15b00b32946ede9a1d9c743eee86bd431169bfc7f5f42c1277c7","e2902d3b6d00137bd60fb25e8d07e499b37ff784fd8944708daf0cd695c4cda8","5c7c2abcd08f40f7102fef8cff3752efa0ab1e20c0df58c5f3f86e1786f124d1","0e0dbe7bbe58a61b4d8a1869d4b5e8c3fa987a0447547275d6376f1e5ae95e6a","48abadbfde69fa0a0ff5c1b49cbe375209605e33254709a7304afd63959b3e9f","9ba81314273feacaf264ba2dc25599cc7b4437e121b6552dbcf96e311c38020a","bd2bf93742ddcb519a919d6f2a5b7a5bb9c64f936861aec01c742d32e1b1bc9d","cf5ffe8bf8b9b25c16c6f28e73df219cc9210c3f9035d1fe50de3db3f76ebb58","80d64c12cdf28b3afdf298b75497fb7a45d4e483c47f3ee788577962bf9bdbce","486b7d7afdfeb6632bebd1e9c904f6955f28e73fef67cb722bfd0c3d2551fd96","dcbe3c4b084029d7d8419244650d890c5e82450d0d37892808c25b5c5eb45e38","cde5ec4e9fefa69d87ad87415c77f5f1666800681bef03d572479b4ce6f5294d","43ed1bae891529c77c97f02631b36a39119eec0d454aca762d1f2cbda249cab6","2025d54aee77e239036db96ca9179bebd2c88bd53a98e7a319f3786307921233","b78290cc7d059b8cd6d74f1c805af3441ad44363379b794d785c7dce27393b86","1d1fe75e6c668c4a6eddbf6494b6622dac27b7e17e33a792deef664c4fe16892","7a391a892b40bc8dec30f5ee2e1eafa2415f809d53449321a4b1cf99fc4a978f","416d7d1e2afae89fd4642a84073864e193cc158dbe9c5b7b4ff1e5c5dd2489e1","b625a955c723913c6dae533fe7bb86001e1186f1c7f14aea9c7cc790cb601ff7","51858a50b83d0fb17be6b8f9db3db001def1fbc6a6f0f973e4f38e0617394586","84f607ef9582fbbd1588505c1e58b5c41f9ae8cc25c6d757af3c0c6ccd831867","f73971bff2b3934d9ddc8c952c094ba6e0ef389c6989b8569291f8264f78e068","5df44ad525ae03923bf831bb963e42e688dc66c57177d359caacb534346a5136","a29d15d3d9db1549b81a7f10b2dc0f8da238caeac338c0dacbf1f3924546220d","1ea944044be2df207a1f02115717b7e97101e6215bfeb8466b8dfa9df49a88b6","333210a1a53f35f556908e8193762beb08183e0cdcf3fe39e2e1a2f5670066ae","05f4d2e89172b6fca29f2b5645cca50bb1c0cc5020e3f4614aebea17effb8da0","3de182674412205e6b695c6a9e81608d1967a4dda6647c512834ac3cea4a599e","f88a47616d17cc87e8cb411ec1bc5d2264e0b4135789bdd205c77291446959a5","1a76e55d30ca4f2b417af9922d566ba9b5b29c6fbe523d3d1f16997cb7649603","c2710c237f56795c34d2892bbe38e991cf4f8c21120443fa3216904b95dd7124","9e60086107c33e8f23a4a25de1dc57b1772c1b4f8dc3d5f3822ef14b43982817","54b693bb97dd511131e05b9ea3d45dd511499ac8a84dfc3814e9b1ab61f56f46","e2e51fa10b8a96226e6859c8142b3c52669c6710be4d40720bfe8979eaf8cf5d","ac356556712d52da96afa5db5d86d9c091e6edd357a5479ac17d8fa6ed290771","595d67f5d8860e8b1b3935c0e9b5438a95e8efdf1d6758315d15987e311ff619","39edd66553231cb9525f5581aa05be5fd2c9e8c8e7bbc5a8d76f1773531f94fa","403a664ccfb189e8709e7f56e6b64bf954faa094db383bcb54a71b3d1f08a641","69fd53ebe3d39355f724760431d91bce2d4d75343493b392483abb89ec94f57f","cbe205132e965a18982b866f0d8c4a5e8d7b0b82876c2b159fe9122636f381f3","6b6d3bc7d00f8c5fb4ea519366a82e4338f16efa6cff2c17df1b830d3deca8fa","c75ac1ff04a68e57ea97aaed3b4b872089ab2fafbb22675c3de8d21ebd1be9b2","7e3b28222bd75a2d5c38fc74b826a0c38da64cfb9d023cf8770be518f9425d36","366fc0e6ef78765fe44f664ab5e7fda09ac990bd8ff92a483f7cf8a835b0f25d","0d18b2a9a901aea8279d56c59aa0b07ded16a4300c32d2fb0a757f7924bebf01","6c7634914c0f52c56061bad6bff822ce614920b85e3666b619696d467e63e28e","9c10a915e4a6bf7a1844c211e338d274cf9f4ca1ce5b1fa1543ef7f40f60e531","94e4f418c1027453ab6d156865b3030f7cb1fddba16f9ce302b71ef861a0e2dd","b0134d7bae3e94d4826edca0f351e8292b9c183e536a0a8dafca4d32df519d49","8ce6065e56cf052d21907275ff03faa12c12c0d6540b66b98cf816f25471809a","6ceb71a9237faefce17f4e338d92cbafd78fa4f884ef2095d3217b4ab031e2f7","28c138e0ae0ae1f699b8417ef81c4531f58a08d865d74b9cce74e5c49ec753d8","e4e197d1f092538038ca2bb281d3a4bee2f852287e06d5a10508eefa3adb9e29","626dce79f11c29c8520679b393e52c7604b3175576dd4b3c5ee6e9cde25c38d6","84254bca485839878396611d8bf9124e797954dd22cdbb3ab97d498ebf00f7b6","1391b9555d71ce9b961e12eab012b51a12720bbfd5a333b464bef59235c0c135","165723405188129244ce2f4139e62aff86338e851fbb7a19cfb4cddcd9ce9568","f22bf260dfd809d93a50e7c6aa0014e167663ad0991f85299870d7a826eab5a7","456255444c46817ac36b18b45aa5ba39eb73c7b304513448ca59ca7735e061c4","ef2eba71a576b807ec9c726ad056ba22a919898bfb5c9cbcf9031bd846ee7225","27da69790427bdc4aed006aef2b8b70c75566a00f450eccbed329a83304ac6cd","0a620bfd6f9b1b1dc74f41fd1404cc8c34f27c37be375052c1dfbdff6589f836","fedf770c31276f4d8d3796a6e6670da7bb98b0228abca8066baab81c74b9ba3b","077ba62620960396701c1dc7d5d28365157b5f678ceac14f5fa649a1a5ab055c","74f6f826582a65f3edccc72704d4a9821a897cd1a2f688d5ff19c2f19590cd0c","486b142756a96c0e8af5a148ea7f3b722d545f1f0d1f8ddb3cfdfe8f0124fe42","5f3689e8f84671a191b50d808efc5bcb2f1635b018b2aea3f845f2988492b62b","49eb339da0b0ceb6d24f1f0523f217ef8a20095bec8f34996e7a92601c3b3c4b","1d62b776c6c4b1f738f26f88d026fb89ac9941ef6695179268075abe5cb1f28c","77fa8e3afdfaadfbedd76043de80ab6870c6eb216fac54bb203fdb67126b79c2","e06826a71610eedb1d289c06fa51af2b3812918960480eac48172a56760bd6bb","a465eac237d2f9be5c3d3f0182d0edea3dd0ca8dd8e06e6c2e5f5e9b8b9175ce","2d772ddc80c938cbe966fe765ce5c49366a08b91a95d75d493229dc61700ac8a","09025a95cae24ec06ac04e768bd170ba0f8dec9b50960c8857f1db5924c1db0e","c8a95562f67b50df0f8de2be9bd4783859be3a819206f5429e561e343a2195f9","95fe6738ddf55b54962f26ff28103d803df83b278d9a0ea99046482aa0495f40","d511c13b3f7d78e3c4e4c5af0e07fd893d9b9a6b29eea4500ed33fd704b8b228","dca534c951cf4a8bcb8d221ec0c373d4a955149e6385daba84bb73f3be1dd0bb","4474d8b71019c7b07da4103b938d2a9cf6c373d03ce6ca79e75ea475ac723798","1bde94e0646c1b78623f66b99bc0f33383458939b00ba4a78ceb6963de5b20c2","7e1b3929fea67d3a7cd42e1c2c20c8f82dc2f8648933aa62e6dd9e2b22f6e7c5","8dffff494303c4849bc18bd37ec0a9560225534646b7e58a478e62bff3024f2b","c6c393d873eb8207b390f4ccd155f2e04e6d9bf5ad7b812962a773e5ce677c5d","b4ff0978297177699f56a0193618594d528d5aef24ee8c90b14b238d8290559c"],"negative173":["7193a35238cb99ec249f248fe07888307ac3d74449d498ea7ddda4a1109e0341","70c841a87d1e2bfb7c562fb24d04a95ab4f3fd90f07ee6a46b2dff33b7604494","7df1e75476c28d5eda9b24d94337e899c2112451522c365b5109f8071f38e733","cf57f700a9abd3c433bee529f0f8e08ab9516e14e94c7b2022de0303d8704b07","606830af6d321d739669e3e341f1b34c4d2aaafe8cbd57d0a68127e4a78eb250","e53bd9e3d54b3b9aa60f7ebba7abc9296a1b54a82caba56c140c91b89c5a4ca9","994fa35a37351590118174a93cc99cf0199825c33d7a11df7120b6d4ede1ee84","5c55adae440b75816a5c219e76021fde9b2030f04194309f87354ecf818fc70a","31246a0c92a37ffa9c4c766aba02fbaa8000d1e5650a48e31e1c3f9b93e0e966","715426f0b6b7f1672f2a1a06004c95eafd05f060d31dfafdd47119632362327d","afe821abad1761ac548e7808b562675ea55299e66aea721f9ce270d03f0f6f2c","1a088323ff69cf8ab968e9b95191e11247299c50de3170ccb5f933399e51c657","bff9c41fba850011d9f88961530033db2aa8105c886fb2e462dcbc69d84c024a","d55ff5aefedb31afc5eb818d59e1c3b3cdc8c8c049a195e9212f7b65af309a8d","05cb6f80fbb5bbf0c94b0173b13fef2d67a7d280959a3dd5febbaec0cb30e59c","09ed195189e7a6dbf44b5beede6260e46c6594b787cbc5b9e5f92188b7755a17","2f07cd67c6e914f5c8229b18ff4f055e8e942f09803811921c62a5a0ebcda171","8983248d9c5f7a6bffd36a5ca2ba95d05491ddd53bb4479ecfa2bd580463fe2f","ac557ff9885cb3336002b09e1027e67784aca63761d874cf4ebb19fb804a9aad","d61658e412a1de74cb4edc92bf118668bf1ce518bf0d40f5dbe03bfdd8225c5b","abedf14a7b505264c883cc3505c2e761c4be2fd3ab34ea0ffcec72e28d294ded","dd32d0091858c770bc36c7c5b8183c31875f2cc28b21bcc5de9d3f50c4bccac5","3190c2306bc6383e6253e3f8b67de3a3f88043b1946bbf269ca39f6268256c46","4f95c1af7ad6ea1ecf0481496ade1d349375a608cdc8be116872d5a132df0a1f","773b438ff2a944eb38df455c93c054c34337eb460473414ec02269209b27199d","d025cf0b4146f6895f87f16f3c8a8480580ed403fef817bc991bd9fda27a1a10","d97aa2049739cc55246cdf399e5dd18266f064e13e12ca3231ac9ad566b51447","39c7dbc751bf22e03a3771ae583a3c8ce68cd582a85f2c94264fa1e3c7ec004d","de51131ab1529db6c55fa93ef1c09cb912d0e0e43fc9a2cecc334015d1098887","6ae4449d5224301dda6d3bb46c9bbcca9472493a8f2a6cda96c2b6053183ace1","fbf8876f7bfc110cd59ed5f64323d3d685e230d6a49f9af2b5d90000afea4be6","8b111f497cb24672b3457749e5c281820b225cab51e5f671e7381e9aa7a7bece","c0980954b235963045b46971c54346769cd88219a0981aa6dd4484700633ab04","1340c36e7d58f3523c18dedc5df2cb8bc420bc52196b940ed018af5120976b14","327c7a0cc856a90b0eb7b8f3e96c9cc03aed2f839cb174c409051f3286125083","d5aa82f7e547fac01d5e78c335098b6925d0311b21c0a50b97a291fc731e3dc9","9b46a06a2d36136ba930c6426d49597f3269428827c0eaf39e02a3c19285615b","c60f5501caf1a3cf9433170c5dbc4cb3bef2dee9b4d048b2499af354df052387","f8e4ee919c9b8bdb5b7e45ad28cce8edaf8aa92c3ba3f863da27e18056227a16","d570ee9d68bd17e92dce7b0d798c3c432613b67fbd7cb67a2c8724f7a59223c4","9babe3ad6740d6e612c24476d3e9b1a06a30eb9027782807262f5d92bc96e606","f767f7652f76777a5dee64299447b54612fc0898fe67728169633fdf10d457c1","42e9203ce8e6d87bee41e79231d223b3c091003d32a2a4bd3d25b5945f2f12de","b2588fc43297d90832a07ac084251a32e8732ed969dcc414de08b94e0c58447b","3021d0d4c50578365fb6bfce000493e5c7d3c719a1208493cac3df6fee33260e","707800be18d55cacf7812fe26cd3fbbd1513d8cfaaaf63a1f1b94235d77e8e01","700ce56151588a63494123f743d42cca6115d0c452db191101447b42bbdf42d2","1c37ff5f2120b32e00704bc21a7f83334037f865e4b07da868e3f37d61b28057","865ddbf385bb86faef1c21681b1c2b13e5213cb4eed67543b7842363e282e816","1e8cce61d4fec556fe2aa2b4a58672b7951173229741778970e782c546dc114e","d6b7b4de2e283853af7ec0b66edb701556e88fd29259504e16c73f0614ad2639","a0224ff535ae35f543fb0d847cce35317a5368e66df765981a020482b11b91cb","c5f7d464c6feca4368232330949a2272fd4d7bb5baca51e8be3190577abdf33e","c97c03d1fd7d3b2d3c83de00a98728193dd828f0fe4ffa08cfa5b6fd109e2fa6","87915ec8cac427aa9d2be12579ed8681986ad6e4300078e36a35031effad8ec8","fd8bebb84563634227b82f1a330bf1fefb673a703d5c336d482379705ab749a9","e999d0694b43f81929a56c413a7733836a73777121ddfb3b4dd440de77add77b","5b03bf403404381ff44c2f1bf936d0cf53f5a5b29610a237d5f3183bead38fb8","0f6798d958fa5573902c86c636c0f475939ae83e8456c4b16b38c434e23be764","c22696a2d69436ae401ff606f98ed58c94db997baf327dbfba853361f8545d8f","16fd83b081bca93347cf4d97682240a35b95ba902a5710bc41c51f56a09e62a4","68938e4b4ca94fe73eb466a2fe724dd68b3f6ee62aea71005d1567f6386fc717","21565ba0fcd8b402dada6cdcadb6d5286aa79bc55fb0d03a816ced2846b5f359","efd1c031cf93f13287aa7754201f75913265d4c8bbdd29937918e4f038ef4ca6","3e88119a30200cf24766dac475a4da5d50f9ff6f7622a3b34bb9c8df3c979ad3","fc9b52b7acb7077bcbb77a17814ad68ead44274d38def15ea28543a253541a05","432fe1d16632a06da0a6e4e11dd6de3bc5044bf79616653db689160985b51e24","aeb06e9c657a8d8bedeeb621429577c344daa008af0499b3d8a8f40b0e766db0","8a8521df835e7b0aec8e5d73578e31008c3760187abc019607b19f6833304cc6","fffee432ecf02a7ee621b698a00fe475014f320cb38971b82192cce99a8f4166","93a3858f7c4840c10be7906fcfdb686b56987ce8299a5d27d5f887bb8df9fdfd","1b119f8106b45997cc49b88847aac802000d6936839c78914ef1aa2b101268b9","0e2c54dc1f442943da263ffac56407bcfe11de5c5e8eab8b227ab3e01f09d74c","8cde66dcadaca686b6cdfef23b936386acbf15f824ff8d25fbc14f1aa2d6b134","bbec18be0846c2667ca19ccf659c2b0486bd43a395d0ed7180b9c8809d69e13d","68855f7b824952b5b0a719c5695326b52ac0d7d612deecd60410acd356934132","0f28e8074f6cf90a154787acedf29d8a556722c6932b1fd2d4ccda305d896070","f7be1f9205963c16ee2d123c367ed5c588abb7e53204a0b8cbdec95a9ccc6970","d7f0da6cb7c7f07d4715d8e1c9b37fe5fb5611b1c4d964f3567aae51cc656cb9","572cab19559f8e94f304e56256f4edaba271ed522c1d5aefc8f1fd730ca3995d","ca6e6a817c8631c76e7a2b57b1445aa480d7ffedd70da92207c5cd9bb6aabd66"]}
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(40000)
def pack(x):return (json.dumps(x,separators=(',',':'))+'\n').encode('ascii')
def h(x):return hashlib.sha256(x).hexdigest()
def fromfile(p,cap,pin):
    assert p.stat().st_size<=cap
    data=p.read_bytes()
    assert len(data)<=cap and h(data)==pin
    return data
def atomic(path,data):
    buf=None
    try:
        with tempfile.NamedTemporaryFile(prefix='.p47-',dir=path.parent,delete=False) as f:
            buf=f.name;f.write(data);f.flush();os.fsync(f.fileno())
        os.link(buf,path)
    finally:
        if buf is not None:os.unlink(buf)
def log(x):
    sys.stdout.buffer.write(pack(x));sys.stdout.buffer.flush()
def local(x,e):
    assert 1<=e<20000 and x>=2
    xk=h0=s0=1
    for k in range(1,e+1):
        xk*=x;s0+=xk;h0+=(k+1)*xk
    return h0,s0,(e+1)*xk
def audit_residual(x):
    p,q,rr,b,c,d,a0,b0,v=x['residual']
    assert p==47 and p<q<rr and (q==173)==(a.branch=='negative173') and (p,q,rr) not in ((47,179,3163),(47,173,8647)) and v in (p,q,rr)
    assert 1<=b<20000 and 1<=c<20000 and 1<=d<20000
    D,H,S=2,1,1
    for base,exp in ((2,36),(p,b),(q,c),(rr,d)):
        k,t,u=local(base,exp);D*=u;H*=k;S*=t
    direct=H+S-D
    assert direct==int(a0) and direct*(v-1)**2==int(b0)
    return direct==0
def verify_exact(lines,model,meta,model_digest):
    r=lines[-1];rawrows=lines[:-1]
    assert r['model']==model and r['modelDigest']==model_digest
    assert r['slots']==meta['slots'] and r['comparisons']==len(rawrows)==r['gates']['different']
    assert r['peakZ']<=meta['maxZBits'] and r['peakPow']<=meta['maxPowerBits']
    assert sum(r['gates'].values())==meta['slots'] and r['actualExponent']<20000
    stable={k:v for k,v in r.items() if k not in ('rssKiB','elapsedMs','receiptDigest')}
    assert h(pack(stable))==r['receiptDigest']
    start=time.monotonic();hh=hashlib.sha256()
    for x in rawrows:
        hh.update(pack(x['residual']))
        assert audit_residual(x)==False
        assert time.monotonic()-start<44
    assert hh.hexdigest()==r['exactResidualDigest']
    return {k:v for k,v in r.items() if k not in ('rssKiB','elapsedMs')}
def captured(raw):
    assert len(raw)<=2000000 and raw.endswith(b'\n')
    result=[json.loads(z) for z in raw.splitlines()]
    a=result[-1]
    assert a['elapsedMs']<44000 and a['rssKiB']<=150*1024
    return result
p=argparse.ArgumentParser()
p.add_argument('--branch',choices=('fixed','negative173'),required=True)
p.add_argument('--catalog',type=pathlib.Path,required=True);p.add_argument('--manifest',type=pathlib.Path,required=True)
p.add_argument('--worker',type=pathlib.Path);p.add_argument('--out',type=pathlib.Path)
p.add_argument('--mode',choices=('model','exact'),default='model')
p.add_argument('--lo',type=int,required=True);p.add_argument('--hi',type=int,required=True)
p.add_argument('--exact-scope',default='');p.add_argument('--verbose',action='store_true')
a=p.parse_args()
SIZE,OMIT,CNT,WIDTH,WINS,CAT_SHA,SEL_SHA=SPECS[a.branch]
assert 1<=a.lo<=a.hi<=CNT
assert a.exact_scope==(f'p47-{a.branch}:{a.lo}-{a.hi}' if a.mode=='exact' else '')
if a.mode=='exact':assert isinstance(MODEL_PINS,dict) and all(len(MODEL_PINS[k])==v[2] for k,v in SPECS.items())
catalog=fromfile(a.catalog,1000000,CAT_SHA).splitlines(keepends=True)
manifest=fromfile(a.manifest,40000,SEL_SHA).splitlines()
assert len(catalog)==SIZE and len(manifest)==CNT
rows=[json.loads(x) for x in manifest]
assert [j for x in rows for j in range(*x['range']) if j not in x['omitted']]==[j for j in range(SIZE) if j!=OMIT]
assert sum(x['slots'] for x in rows)==WIDTH and sum(x['windows'] for x in rows)==WINS
assert all(x['id']==i and x['rows']<=80 and x['slots']<=55000 for i,x in enumerate(rows,1))
if a.worker:
    worker=fromfile(a.worker,40000,WORKER_SHA)
    base=['node','--max-old-space-size=64',str(a.worker.resolve())]
    env=os.environ.copy()
else:
    worker=os.environ['P47_WORKER'].encode('ascii')
    assert len(worker)<=40000 and h(worker)==WORKER_SHA
    base=['node','--max-old-space-size=64','-e','process.argv.splice(1,0,"worker.js");eval(process.env.P47_WORKER)']
    env=os.environ.copy()
if a.out:a.out.mkdir(parents=True,exist_ok=True)
union=hashlib.sha256(); aggregate={};slots=0; comparisons=0
def run(id,stage,x,payload,md=''):
    file=a.out/f'{a.branch}-{id:03d}-{stage}.raw.ndjson' if a.out else None
    if file and file.exists():
        assert file.stat().st_size<=2000000
        return file.read_bytes()
    cmd=['timeout','-k','1','45']+base+[a.branch,stage,str(id),str(a.manifest.resolve())]+([md] if stage=='exact' else [])
    y=subprocess.run(cmd,input=payload,stdout=subprocess.PIPE,stderr=subprocess.PIPE,env=env,check=False)
    if y.returncode or y.stderr:
        if a.out:
            tag=a.out/f'{a.branch}-{id:03d}-{stage}.fail-{time.time_ns()}'
            atomic(pathlib.Path(str(tag)+'.stdout'),y.stdout);atomic(pathlib.Path(str(tag)+'.stderr'),y.stderr)
        log({'selector':id,'stage':stage,'exit':y.returncode,'stdout':y.stdout.decode('ascii','replace'),'stderr':y.stderr.decode('ascii','replace')})
        if stage=='exact':
            audit_start=time.monotonic()
            for line in y.stdout.splitlines():
                evidence=json.loads(line)
                if 'residual' in evidence:
                    zero=audit_residual(evidence)
                    log({'selector':id,'failedSignedRowIndependent':evidence['residual'],'independentZero':zero})
                    assert time.monotonic()-audit_start<44
        raise RuntimeError('stopped without running later selectors')
    if file:atomic(file,y.stdout)
    if a.verbose:log({'selector':id,'stage':stage,'raw':y.stdout.decode('ascii')})
    return y.stdout
for id in range(a.lo,a.hi+1):
    x=rows[id-1]
    payload=b''.join(catalog[j] for j in range(*x['range']) if j!=OMIT)
    assert len(payload)==x['bytes'] and h(payload)==x['packetSHA']
    model_raw=run(id,'model',x,payload)
    only,=captured(model_raw);model=only['model'];md=only['modelDigest']
    assert md==h(pack(model)) and only['terminalTests']==0 and model['maxFixedExponent']<20000
    if MODEL_PINS is not None:assert md==MODEL_PINS[a.branch][id-1]
    assert model['branch']==a.branch and model['selector']==id and model['packetPlan']==x
    assert model['ownSlots']==x['slots'] and model['ownWindows']==x['windows']
    if a.mode=='model':
        commit={'id':id,'packetSHA':x['packetSHA'],'modelDigest':md,'slots':x['slots'],'windows':x['windows'],
            'ownerDigest':model['ownerDigest'],'supportOwnerDigest':model['supportOwnerDigest'],'maxFixedExponent':model['maxFixedExponent']}
    elif x['slots']==0:
        assert a.branch=='negative173' and id in (79,80,81) and x['windows']==0 and x['maxZBits']==0
        assert model['ownerDigest']==h(b'') and model['ownSlots']==0
        commit={'id':id,'packetSHA':x['packetSHA'],'modelDigest':md,'slots':0,'windows':0,'analyticOnly':True,
             'ownerDigest':model['ownerDigest'],'supportOwnerDigest':model['supportOwnerDigest'],'supports':x['rows']}
    else:
        exact_raw=run(id,'exact',x,payload,md)
        result=captured(exact_raw)
        b=verify_exact(result,model,x,md)
        full=b''.join(pack(y) for y in result[:-1])+pack(b)
        if a.out:
            can=a.out/f'{a.branch}-{id:03d}-exact.receipt.ndjson'
            if can.exists():assert can.read_bytes()==full
            else:atomic(can,full)
        commit={'id':id,'packetSHA':x['packetSHA'],'modelDigest':md,'slots':x['slots'],'windows':x['windows'],'gates':b['gates'],
            'receiptDigest':b['receiptDigest'],'fullReceiptSHA':h(full),'rayDigest':b['rayDigest'],
            'nonemptySupportRayDigest':b['nonemptySupportRayDigest'],'exactResidualDigest':b['exactResidualDigest'],'comparisons':b['comparisons'],
            'verifiedResiduals':len(result)-1}
        for k,z in b['gates'].items():aggregate[k]=aggregate.get(k,0)+z
        comparisons+=b['comparisons']
    slots+=x['slots'];union.update(pack(commit));log(commit)
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
assert slots==sum(x['slots'] for x in rows[a.lo-1:a.hi])
if a.mode=='exact':assert sum(aggregate.values())==slots and comparisons==aggregate.get('different',0)
log({'aggregate':{'branch':a.branch,'mode':a.mode,'lo':a.lo,'hi':a.hi,'selectors':a.hi-a.lo+1,'slots':slots,
 'windows':sum(x['windows'] for x in rows[a.lo-1:a.hi]),'gates':aggregate,'comparisons':comparisons,'unionDigest':union.hexdigest()}})
