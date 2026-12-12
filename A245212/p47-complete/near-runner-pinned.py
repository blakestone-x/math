# P47 q163/q167 authenticated complement runner and scalar gate replay.
import argparse,hashlib,json,os,pathlib,resource,subprocess,sys,tempfile,time
from functools import lru_cache
WORKER_SHA='dedc642b8b152aec41ef60eacd7ddc8213017860a7f9918b798932993dc207f7'
CAT_SHA='e524906fe0f6cf24e1aeea9e3822bdcbf9f9e686c6ec9b903fc8a8dabc93b241'
SPEC={163:(22,16663,1141358,167,'744aaff418f9041e785325d6529b3f0ae5d838b65bee608906915c3c856faa2c',(47,3)),
      167:(209,81406,11389562,173,'a0e4d72328cc7c4fbb2597cdf70528aa8bedeab1759199b84f65badb5b5ff149',(167,161))}
MODEL_PINS={"163":["f8fcd16693bc21090a3a3472403310cd8905d8e16db7eec7c10078e9c1bc0a9c","7e3a06d71f4618c097566198a2ac3658eb40f791d11ac69c3efc6133057c1cec","e74157705b83c8dce4410a4cbaac79ae814af536946da2ee4cf6ec971b7587c8","3c7babe0216a191f6c6bad77f8cffd954eeb30d0f8938ea4bdab008b938d4076","0f88808fd8c2224f1cc8b7b914e5d4760367ae422e325c1e69edfb77482f945b","8442f761d6131702dbfbd825b34d80154bc607f8109ce48067c2dfddd9ba757c","d68ef6dbdcdb63e35ecda63e26c314a8ccc2cd9a5847f1a63baa83cf9aba2c23","96b62bbbd1cd0f57778787ef0e2fa08d49d2fc4f91f25aa4f4793e6aa1910d20","3724eaae69386102e121703b5337e6cf84c0ad554934cdc1c0158a74ce29b03c","dcdee3a94c5e9dba9babf015ca0cb06ec73d8089985e00d9ebd26058e3514085","ebf8918a5c257e9e9c9585d96ee6bd1805239aae4e2d166e2c409d55ee7be997","491afd82a8a5997200ef20ca397a4d73674bfc7376ceea0cdf80b6a36b47e912","66f3d08c58c082cc51838585516e21f7e2daba736a0ed19dee4e0a0c6af42d87","c9f96341a485592a8680adc9c811ee277f623e6a37d55c3835f054ea65b1e321","346a84b365aa121277bfced3cba1363fa748ec0cc5d63e862294ae5793df3558","77c8ea0183849a55639385562566d417a2b3c515b426a8201d6ce88be58ea3b9","a6d72d1f088dcb70a8a9bc77509d17d664d61c8a933dd86ebe3cd4a540a8c05b","25db534d9817a42118ea456b31d4a30596149ad2e4179f65649b7d7d74bc29f5","fbb915a49d2e76bdfd47dde01246f177844b2c70680786e15aee6006f4c7e936","9deb1802021950941b07bdff265bde35b95249fc778e8f29cd2ae7ea71a30e3e","8ab3281586fe530f86d05d7154c6ff52a5cb8a870ae83af2bf8451ab9f2561c2"],"167":["1019dde5705a088795ee681a09ea04011dc444a64bf8161ac4b61f91555effd4","a9abed48536418425e979e768c12143b619d5eab806820f9145a8951890a7d7e","22f8ac1daf3de7f110c5196c36004827a758e9f01fdf4ceddfb644e8886f55a5","30f7b6c55feba4d86e688af1af3658a4d393578a205a27de8cbf9668f2c2a0a3","ecffd01c8573f8fbcee6680a557dcf9b347a4373d7dfc6e7bf6e9ae7478df18f","34121a58c8e11b7fa7ebb6836c9ae70981944a488498e87cb5e9953914599baf","53d96be5b71b995676358f20e8cef9bcd566981d3186b54bee1d54cd7399c33a","746f9dae09e1fdce20124645bffb590f668ae30b8bca50bb76150cd3bca5a1b4","004bdd32e2950023490fd56aaed6b9370f09e49758b4c469369134d69c788937","d409fc88ee5bb5ed6e3e433c68a15de5475db2534a9ea3f1f21f41b415376d2d","590844a93fb48b4facdf8a9d73489d40881d539e0dc0e0e947d85a7c31f3167e","aba80d3d45a3edaf00f6545a61ed9af4528d86aa7423272fb5d2e4be60047ef0","6a6fbd608b9d77e3fc8f64f57bbbae90f0bf58653d4b80718d673ab43142979f","aa1ff13db843468df2bde6c76a00f0d5ccc7d3efde12c997f6313214b6eeaadd","12a1101b56518a447fe2130029bfa60a1f8cba71202125cd16da2f1ab1defbd6","d13a78466748006226dcd7bd411c9f070cb7c58bfd3f6228d62d4d5ddf5ce1a5","b25fb88192686f28abb5c8753164cee96a90562d6b58bf168f33df1f8ac33756","73c54d52dc4747c3aecc2ae0fa5347d4ec79ead37320d06a79db8718cc0f4cb2","08b08ddc5248f8bb43dc788415d8ce4c337a6f42076247505b96913c7f9ddc64","6a7bb4b506e63c395dbf1ddd2dbcee49aad4085c1b0d8d58cd8cbd43ec9deccd","7ed243502c303754c988ab7e8a67b6259a06508822ede1d0094a16083f6c0241","6b2f445a1c0448c845639202a53baabef9b725bdaa8d5c89f81d13d535f27b7a","be0eb531bf8fd36def64e8d66dd886d300f6ce16ad31c01c766a20c1fd9aed9d","16afd64c496509695c11ea94d18b4392abec695e49f5bff9b8d73613695fc1e6","86f0dec1b0811b4da1cb0bc0cd2485c999918f3daf4f02bc61c742d25e8ffab7","b6dcadd66255b2b5f4c66e76a79b1e8d3c32c5f6411a81e23e59424e535b4bb6","dd785decc89e727c0944935bb0d5144cefb54a07ac2e1352601e5df61be60257","05ee16d8b707c218aadb6491eedb33abb9e956e2af28b9cde7ca8edca0d298cd","6ad4c27c2b158c15a97ffe832bf264f70fb2f1c7df515a8eb7c0d4c7bb021073","a4af649f077ddbfae78f125d13a128d226f569f420dc48158d142b29c13551ca","60bbeae429d0c60302792df647dc723fdd3e13992b9a84b96e6eb4e21e2899dc","aab675bff4ba28105542a443f03357c193738b924af614e897729189c5450c5a","547041a14fa12e87396d2762e1c7f0c7844864ff7a0aee5be7565402545be8ca","6dad15b5548d26ebbc6c2b2a578fdfaf9bd9d6e735d52f35bbd2e4e57f0384f1","05640181293d480041c57af5183780c40dcad1814eec625dc05767a0fa25caee","2ee1a3e1e412d397a2ad292c187dbc9cce35005dbdbe5c3533956be713fe2b29","775154081b57aeba11c20b018f7fe58df8fe0f1ccb6f6986ee2eb5ae29b17f71","a78b2ffac81a766f1eef12c89eebb09b0c2c75caf1ad0fe7d53529339d69a9ac","3c191dccce57c26d6ada407fc60de624356f5fff12b69f7b9902c4f63c537b70","4d20e6401e5b7d0e81189225f9f95c092e8fe1543be453bf22dddfbb6c0b2be3","c441aba8c30ea2ba30db4e228bb21921daee38dd741cac1fef1e0a5d1c9ee25f","ca4596ba5f5bd3ba86fe22bde536b631fbba2ad908ae5a9d9bc1c6e7298524e2","a56936aecfe3dd0e56575904e670e7a000d1ebcdebbff5683d68e4aa055f3c73","4f4a89c791ba8673caa7626a6ee7d3f0f777d37035e8ae0c1887f803b2cb5c8d","5854556a7aed00bbe9efe772573409d00536f2673042a8be4f6451c5366a8820","ba335cb67770d0c42d8a27835f8a974163288022cac80b2f46b725b8b23e153f","f8e418b4d7093b595e70cc11147c8c8ac70638c734e99cc20bddccdba117880e","307dd40adc813a0422ce89f973230a8133a4321bea614b7b84c9edbeb34bd7ab","0b5bb0f58f9d77b96a6f205d0cb6d2ddf59c3eb7cf5a8529af488211362793ad","9435a1957c792731176d11712e5d7f8280970400def9806d2560fc6eed49e013","9c5aa159e494856ec171e45161cf86721d92925a5e87e99bbea50c2950ebb1e4","c9746cdd36c2ac30d45f84350e7799d306d360ea28a59c1b20d63c2fc159dcc8","219545168195c00345579e2729ff2e98caacc56fc68d5205f4b0cf130bab86cc","37eb25f5b0035899cdb56adf15f5edb93ef9b4f8da46206a108bbc9bc7f3dcb8","43cafd82464424917f621d6b48d3bbd1006a73725a0ec4caee847bcd73eddf08","a1286b748c7c6c65e0573edeacfac50c1994b4e2092ce744254eec1b1cdaac8f","adf525df07108777f6fcb7b28cfc32dc6a25ec766f5984af2b21d18b72cc0fb0","a2cb263f4e7ec67bad088902bd7fb8f8465b2efc379d3acaa2d8fb994d51fad0","bfff2d70b1e851cdeb5929025285f5a6f6c2bf0219caeebbbecee14fde9edc0b","2dddf2d06937475850f009092125b782b4a99dabffde18d60df14b4b74609328","65abacc75cd4beb92e8f893f8b818b2b2e8991b6e8de62ba6912768117a310b5","e1b3412126c76889a9d358c88318b07695f1b88439ad3c9acffdaf5365f6b437","5317a2692be43f1f8f7f40f693023bd0d004577b49c9039237a43f41777c581f","b9eb39d66db33f1d23ed254f371bd80c1f76730d0ff95d944b3467ed03189d3a","8eed8319801ca8e822d4f9cca19b185817966b3f28ab6f2842ed90d0f420d64d","c2131edeb94a41326632895f7fbd1e3d1fedbffa806c6ded32a83649003926e1","9e3bc905678765bffc651b7e8458d731c306bac29b5b06fbf30a66149bc509a6","b8ddb8b2c0ccff3188e725354094df425cfdafbaa1e0f6bc179dd6dd76ed6471","5fdd3678f15859451bf6413ffcea3a2995dff8c9960affa29a41730916a6ace8","bad51ad4aba8a30c88579dd1d915b274a3a7d400a17b284e34d2327dcc096c87","1a25b497c66998f42f1c8ebb5fba7d3c9796eced773bbaaa84757aafa9ba7503","1a7c25135c576b89497499df8e017b4fe4c65b46df477baf2a2b47ef7157c9f3","963173091be420895546445e2594695bf9337d373e5aa728344f694ff3f0eb71","e3b07bf8127c2a066370867404b67af81e3bbb1c83e52db1745aea19e2caf4ba","810fc101c2b1fe5985c416f7446bff2e0d9be59d0cfc1a0277d389d09bd27e72","f0bdf991ecd7594f3b1eb7fcf582a2b81446bca5d7a0b79be23f071ddc40b354","f0e25404b21fa56edf74ec84a1c36d6e8a95c8b63769c6abe4b9e78fcead71cd","bb03429a25f6b45bad0fd7b8234b58438a8e28cc39972bf3836a2b13f13e168d","b106e04f330990f239393bd5001f4c1cb3263cb8a852b4c170ac576a6f92ab88","a40b438705c5d548d59de00c0aa9156933978a5cad921789b2c5e81be03094c5","65775477b7c0c5a9450c1b6979ca077ffb8d69bd016fdeaa90d288e919eee112","f51b7a30c5a2aa432f161592d16c690ab2662dd6cc31fd123f9023ef5eb9dce1","8859ea23c67a027ab222ed94d6960f8f713166ee2429a1dd748536ecfa3ceaeb","2ec84682ea44264ad1c53c6ee94691ea8145f5deb06bfd45c9a868ca51cd7eda","dc0b69d3c9fa28280c7b27d3f24bb1888b93a6244af09d6523cf32ac235b6e21","deb8e7310208868d467f9840efc9549fb4f6ff9121efec7950dcf0649c4d8dfe","f431b4a9bb4eff1c0e68ff10bd4e6095c27fb55393eceda0678664009cb08f26","d3c4c7eb9963a8c1959378b70b38a4fc0ee9642164362dd39f34432741bc515f","d6cbedafb5a42af42d5d6ff393118f327c483943b7c8da4962ee3ebf51c1ed27","6984931baf4fbeb27be0045371926f62a2f195242135769737e03f4d9ed6ea82","c818aae6ce7bae96e98ba449f6005efc67b0e78cf0691357105c61381420d324","2876cd9a22a013ff2e60085f106fef3bbbcd7bf6a140ea1dc1cdc6eae5fe9fbf","b81e0c581ae5a4c8230949f10d3e3a0ddc1e494b55965dbfd8fc672dd0301668","28abb7fcdb03465f190b0d482331f827e1ba1b2d47ef6665e6a675ed182ff5d0","f34dbdec20a11a8c8b3e0e104f718d3257eaab30ee828795404dfb2c63df5e04","47f21633a424f3e49b56b9db8f230d37683590313c833f1bced66fbff6dbae91","672b7caaa0ab553856310ea5fabb2487f0443eda20f0683f940586f51419cb96","9dc1ec8608e028c0611834a47bfa0edb499493d7689e030b50df77d2f595f9ff","d1c609b0f88e718b4eb42b9f5d55843812e3ceb5d665a254eaea62b82ce5dd1f","71c45da25b63e7924dd42931154e27b733775d9be5dd7d77a2cd7c156695a816","074dabc5125cb88c69339610949262749947a9443ae63610edf9367af0d698f9","78e037825fda3ba08cb961fedc709689aa6d28ff0e932562122642cd8635d472","43d42309754b6c1b6f26d6aaa2d5345bf1ba0ec00969066a8c31cd7d6a421aef","5b9c986ed87349a09d2f17f13d9ea2a2ac33f44aed9e2a47bcebfdfe7a35066c","8598df6897570401465bce17690779c663e1e67a285f3d880e20d278dd1980e7","4baed89a5de93219749c32fb644cb318682fd564b48715a91ba93c01c485b77d","46bfd650ac8cef54c457014fb320a0ea48fec45b15452921a2fef9a5c7725ee5","c2d251b069c5852b54aef723175956cb0066094ee9cdbf90866ce4cee86eff5c","eeffd556426ccd2d5dc380b93bbdd49cd6fa70cca4ab7f4584cd32815565f4b9","7c102dc24825befeeadcc2bdb5d0901290376dd07b6cf9f8b0a3a2741e4db8cf","d565daea4133884d6b510d701df36a5a0232100c1c2d2ed63902a8c6cc62b563","b9a6ed4be86cc59b03c0f14fa22765c133958c42757ef893828cfe8dc04aad23","bd0d46ca0ef20214be99ba7cf69524b67719b304edc9d4775e49c424642832de","4f6988f89a3c1e9b1a9b3a92c1bee4ea4b5f0d6f371ee848899bd75c6b2301fe","97187a3c743c9a734da7d2938aa113ad495b1e7d6d643f47cc5b2725eaab54d2","af48a4957d1f57c7c2d4e091da6843eadddd4ce2b8e95c596f5262419ef5a3a4","744f48aa5bb364d51ea004a6f1301205e77f05035237bd5f57a28040f6ec812a","a8dd196cbf61cc713d579e48b4568d35d6f8ba777e57eedeec3c179877709a15","bece06cdfc212965a39951d7fc819f1be09c782770681c48721b5ab11ce94bd5","a924c853aea55d39bd133e10ff69c19d2a22e6da0e76d3bedcae60bf6bc2d369","a308598156221862ab2b81f5c214a23ee52c436d67040371fb413526536bbc00","85f32966a49fb073df45b7eb86c318a4665cba37ba689b9ce71c5c2c3e1f57bd","699c5c9c1e81bc89d3a2ba4932c1137f1832d2772c6e1776253d268d9ecc37be","2205bdd8071b50a59f7ff344b4318e5dd16944240c677723677d7f9239430287","5f8749452ea196e0c89522f5aab0291b4dd8d955a01479c02ea541752974b15c","3a6287215995693eb03eb2680e953668b3d4e507cff03a23ec2a60c7faad9b30","913e0a820659ff9c73fe81890a82efae5322050bda907467861b8a5e4efde449","c352c2b3c5de805c25f02cabebbbf8607f45178a055fcf2891e16073e9fe96de","8a40cbcd2c701defe01fe1da5de00a05ad22227e0cbb0ffd4e3f82bed56433fa","2c67c968283336b5df3c03168a8a824e5e83ab872ed94df63b5ff6f28bf8020d","cea55b3a9dc551c7861aa429f10309e1d6338ae5840696acce399d0f41170835","1e0e8b93822b1f111c5842655c9d22f35259fef9d6eef6e36c14fa1a1cf48bed","bfa56b0d743351152b0191375c56b470ee21b12d359a247aded7523979f7dee8","ff4ed0b0ae063ce1eb2f0b39e54d7075bbf9a7f249bf730f473d6661b518a778","9cf1fe31a3f699fd652c1cf5afce67a04d5142eae313e000e9b85c6fdd1a8846","08dbd70ea98b5d8888f3db4828dfc7e8afb3de623d410520352f2c0722436e3c","ae337c3925f6edc9a6c1435db83119084b6ea2d1e2d2c4a21ce16b6e461e2b88","a028282e94c5c453a466fc2e5be20c3383c0b76faf2c330c3495581a46689d06","b3f7529d9263bc5feff85beadfc110d78cb345cb5ee991aea1b13095f1b966d7","13c1a2a22af6f744521f3fdb23febfb4df3615dbe64d3265886828db81a859e5","a07ab8dde7bd14453e36dc4859e489c5c8a018027b343b848be6a64b5ede7a6d","00002a9f639eb7ac2087bc130c92610f992f7e34dc42f9242ed50efbd1a30c21","4183fb0f9e6c73f21f5bf25339e8ed823f71672eee0235982d0f55668cb65a80","d872078c8f5ff8ea988dac98a6ed6a2c19dfcd756e65297885376d6425e9ff30","1a9a58d9b08be010cb5df8df570d0ec02193efb47d9f8de5ad4711b650a54d42","7e3371323d7d8d29c9690ff63698f4c15fc34d3d73ff47db869d530e94d37594","e7078df50e41bd8dde2506bd9bfdf0ed8773129d8ecdd490306bb2d687b0aa6d","b2bb305a263c347ec706c30e47bc1b5ca85bf6afe64f227fbab0fb7bf81f9e7b","9b7c8daf140c62a7b104b2eaefc5cf1961d355c69be4e6b9c11767ebc5500c46","0f27182f81b387c033010992df7205abaf868c0e78f287a53e2b843218f16a2d","0a5c44a19c2389034c29a97c1b6c25fa10bafe3f0de10871b8219d56cc1429ee","ec8778fce2853adbda260c6b4f774e36fdefb9219f0f9ed369973d7d46d45f8a","0b012c6ceccaaddb407b64ae3915a900e2e9522f1de563d95fac5310bf0ce641","de2472e50e8b45777125cd9e28c37895c9b93074d46dd56ca31cd91b8e4a17de","2f0a9a2349f0b2abbb9fb3bae1886316512f66cae8d838a209e9cc72c5cd1c85","dcf852e127c47bef26f60be5a1d6b159f2c6ec00a2a81e909022400b8840d155","a9eae6cfea27a227a2da797f495e204d22759d2c316a526800421477e4f33f1d","7d01578dbce1875aeabc8c36c88665298ede9c9580552df25f184824466e6df6","9ccf7dcfc91987c0e99db82d9a0e99f242553ae2c0820e959398a4f79deddb79","88a813afc3c15951ec4590aa5407604456c7d31e8b7667539c48dc4b635a23ef","fc8262b214a59bade450d00fb89d26fc89774f34620e144280f8eb7639f590b8","1762b4671adcaa36b43f1a50cf3d6f0ea72581ef5e04105f7fa2fcc39aeeb1c0","032ffe5337c8d1b9e48ad19c5b46f6547397fd6b7127d682b278d73bb220aa2c","76acc5294f44ba3df8d9a79811acb1537f8d0f19b7f7542b3bdcd4b0ccc82f7a","10ba9d75a0de2fc7418d62453a3ee938a4bf9711a7918af8ef3f9e216b5f87b7","87dea073fb9c771986211dbf3d28306eb753ae66c1f2fef5f43ca8a4961fb5ec","e3caa14d49fcc5a668d3c457458414ab0906d302c8e96055d5884d173ed78b40","2e63774a2d81794c6806bb2fff642fb2508996257503ba584a746a7756154773","916a9d41cf074601608a5ace70b2098fa20266d1c9575ecddbce0e7d549a7445","7d0687b396b1acdc77f2b127b1969f55cc167872ed2c9d8b14dccfcef4bf83bb","ed2a84a783a2934934c4f2021da18d5fa05897285fcc194a3ad85a6fafcdfdaa","bbe6859e49b20357ccbd678df611133b3044a050c301f8b0f9cc6e8fb46f95d3","b7324d324c6315fcf457cf4a91738ee7848beadb2496594a040d6e7812b3ba51","c2d41de716f6e3a0c80c50e2b1748111107b57c6cee2cd919d5281d8ad99a652","b59c377dff528353388ba4a038afe4d550bc6a52eac45920127a4af89d6ac7da","5be6c240079f29523acb73d32bc64160f50ccaad5ae4a85344cc05062ffad40f","e3feaa1191099d02bc3b70e91ce2f85ac2a67a6087e86183e3be64e38196c087","4dc9dd556ae77cab52ca4d8afd030b45306cf82561c12232625fa53df95017ac","ae47d48f04f6b2d65e22739d4a07d367f1e5d7fc88bd2e8a10cc98add109fd1f","dd78b5baf7cb4ad8c490bf48aac35fe48752368dc4c8b6c7900cb9f8eb17fb98","5207922b3fa039e6447f3b38e9c640e6a6518f9994871f00c7e59e6fb63086ec","75e0e9aac99d58f479f816684d8e2d61dc7fee2caef79b4a8aab9f1aeb57d6dd","183133696b6e33adb78f9a2551230b94720ed1863a71833150314803022db5ec","15b365f4564cf00c6c9c602c47822332eeffc2d8175295b9e304b0faeea5c782","3b090be8d634959c65dea110653897fc9b7d2e2c1303cc19aff57edaa1168ae8","a4e64a3a94c5951c15f51619e7715fab87a225dc554b7f18edd6efc7a1fefcae","12495c4703ba0c1a1c59b62080f15d746fed54e5af1e58749d0f14b944d4004c","3c07abd8b4a05b2dcd78788b523d2d0f17e1b283b8e579010409f860f574079f","688eb1b652cc8f0b94675a9f507dfa5ea9e3307ca649c13426beede0a4adb8a5","f35e4ddaa52bbfddf55991bb72e89e6c0126b339ec4f6e21760f5f4626a1f44e","81b09dfc8ff347179db3714805ad537664ef55b115642f3d9ee82d8f51b0cce2","20c1ea010101726dab69df2499a43aa449250a5d76d39b302fcfb9b8eab1c316","e5c444b45095ce02ca347ccd17d7b9fa9d1c058c361765d6e4fe801a828f316b","78d0193ad95da9fc727866b75e2743bdb2bccd5ded3fa096f7e0365bc424f521","1e6507660855eca52c817748e257d154569aae54f9780f4988bbefd9655cb16d","3e9118fb68793db2e3aff03700d73619edde778f78f669bd2a11f3bd46fa6f0f","a0da4023f78e61c393a9b0241d780e642e3caf384c476d5fa27cb9ac07ac33ba","83985d78a58d77dfc1d07b712e47612013679061b84a6292b0096c4b081c852c","260a6e9c6f595c54c88ca7890c03a5210fac31c9fedf1cee2c506f63db2357aa","12ddd276d18cc9a9af2e42b51808ff8487399f8cd5cfa46b53b3414fd7f7ac0f","0919fab8da943bd7f5df47e969112c14de4925eb5bbc0d519f3342c772216cdc","5a485895cb5eecc48f9cdd78a2cdd164b54e5f3f6ffff9e56fc39e03d0c9aa50","fe18fd20f954702e15cd42526ac8941cdd04625c1ba3c76594571e075529264d","095e4013c314f9a3c9bc5274224f66f2a89edca2d470ee479f8dd546ddddf94d","638c8292c3b5219dfe581eaae2b4a3ff43cec47b5ab0e5c55948c553dd5b9963","ed8ca51059410c9bdbfe46c9027f19c5caa1d710d2717a509955e420c936149a","46b059c9b9faeffd051c5697aad9798d52b938af1135652e7bb5e39651158fe4","e76f74b60eea89de6880df18aa5a11855b38a56e12552136651043ffbb39b7dc"]}
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(20000)
def pack(x):return (json.dumps(x,separators=(',',':'))+'\n').encode('ascii')
def h(x):return hashlib.sha256(x).hexdigest()
def read(p,cap,sha):
    assert p.stat().st_size<=cap
    b=p.read_bytes()
    assert len(b)<=cap and h(b)==sha
    return b
def atomic(path,data):
    tmp=None
    try:
        with tempfile.NamedTemporaryFile(prefix='.near-',dir=path.parent,delete=False) as f:
            tmp=f.name;f.write(data);f.flush();os.fsync(f.fileno())
        os.link(tmp,path)
    finally:
        if tmp is not None:os.unlink(tmp)
def log(x):sys.stdout.buffer.write(pack(x));sys.stdout.buffer.flush()
def local_direct(p,e):
    assert p>=2 and 1<=e<20000
    y=1;H=1;S=1
    for j in range(1,e+1):y*=p;H+=(j+1)*y;S+=y
    return H,S,(e+1)*y
@lru_cache(maxsize=2500)
def local_fixed(p,e):
    assert p in (47,163,167) and 1<=e and e+1<20000
    y=p**e;U=(e+1)*y;S=(p*y-1)//(p-1)
    return (p*U-S)//(p-1),S,U
H2,S2,U2=local_direct(2,36)
def audit_logged(row,q):
    u,e,v,f,r,d,orig,scaled=row
    assert sorted((u,v))==[47,q] and r>q and all(1<=z<20000 for z in (e,f,d))
    h1,s1,u1=local_direct(u,e);h0,s0,u0=local_direct(v,f);h3,s3,u3=local_direct(r,d)
    orig0=H2*h1*h0*h3+S2*s1*s0*s3-2*U2*u1*u0*u3
    assert orig0==int(orig) and orig0*(r-1)**2==int(scaled)
    return orig0==0
def guard(t):
    assert time.monotonic()-t<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
def replay_scalar(payload,slot,q,records):
    start=time.monotonic()
    expect={tuple(z['residual'][:6]):(int(z['residual'][6]),int(z['residual'][7])) for z in records[:-1]}
    assert len(expect)==len(records)-1
    final=records[-1];matched=set();consumed=0;runs=0
    gates={k:0 for k in ('properFactor','notDivisibleR','zeroZ','bit','aboveValuation','different')}
    ray=hashlib.sha256();lowr=SPEC[q][3]
    for rowid,line in enumerate(payload.splitlines(),slot['range'][0]):
        u,e,v,f,lo,hi,rb,pb=map(int,line.split(b','))
        assert sorted((u,v))==[47,q] and (u,e)!=SPEC[q][-1] and 1<=e+1<=slot['maxFixedExponent'] and 1<=f+1<=slot['maxFixedExponent']
        assert 2<=lo<=hi and hi-1<=slot['maxd'] and 1<=rb<=slot['maxRbits'] and pb==rb*(hi-1)<=slot['maxPowerBits']
        hu,su,uu=local_fixed(u,e);hv,sv,uv=local_fixed(v,f)
        H,S,W0=H2*hu,S2*su,2*U2*uu
        P,Q,W=H*hv,S*sv,W0*uv
        eta=W-P;gm=H*v-W0*(v-1)
        assert eta>0 and gm!=0 and max(P.bit_length(),rb+Q.bit_length())<=slot['maxZBits']
        R=1+H*v//(-gm) if gm<0 else 0
        g=lo*eta-Q;N=(lo-1)*P+Q;last=0
        for D in range(lo,hi+1):
            assert g>0 and N>(lowr-1)*g
            x,b=divmod(N,g);r=x+(b!=0);rlen=r.bit_length()
            assert r>=lowr and rlen<=rb and (r-1)*g<N<=r*g and (not R or r<=R)
            if r!=last:runs+=1;last=r
            d=D-1
            if any(r%k==0 and k<r for k in (2,3,5,7,11)):gate='properFactor'
            elif (P+Q)%r:gate='notDivisibleR'
            else:
                Z=(r-1)*Q-P
                if not Z:gate='zeroZ'
                elif d*(rlen-1)>=abs(Z).bit_length():gate='bit'
                else:
                    assert 1<=d and d+1<20000
                    Y=r**d;assert Y.bit_length()<=pb
                    if Z%Y:gate='aboveValuation'
                    else:
                        hh,ss,uu=local_direct(r,d)
                        direct=P*hh+Q*ss-W*uu
                        scaled=(r*Y-1)*Z-(r-1)*D*Y*((r-1)*W-r*P)
                        assert direct!=0 and scaled==(r-1)**2*direct
                        key=(u,e,v,f,r,d)
                        assert expect[key]==(direct,scaled)
                        matched.add(key);gate='different'
            gates[gate]+=1;consumed+=1
            ray.update(f'{rowid},{D},{r},{gate}\n'.encode('ascii'))
            g+=eta;N+=P
        guard(start)
    assert (consumed,runs,gates)==(final['slots'],final['runs'],final['gates'])
    assert matched==set(expect)
    guard(start)
    return dict(slots=consumed,runs=runs,gates=gates,signedRows=len(matched),scalarRayDigest=ray.hexdigest(),
                elapsedMs=round((time.monotonic()-start)*1000))
p=argparse.ArgumentParser()
p.add_argument('--q',type=int,choices=(163,167),required=True)
p.add_argument('--worker',type=pathlib.Path);p.add_argument('--out',type=pathlib.Path)
p.add_argument('--catalog',type=pathlib.Path,required=True);p.add_argument('--manifest',type=pathlib.Path,required=True)
p.add_argument('--mode',choices=('model','exact'),default='model');p.add_argument('--lo',type=int,required=True);p.add_argument('--hi',type=int,required=True)
p.add_argument('--exact-scope',default='');p.add_argument('--verbose',action='store_true')
a=p.parse_args();q=a.q
count,ncol,nslot,rm,manifestSHA,pilot=SPEC[q]
assert 2<=a.lo<=a.hi<=count
assert a.exact_scope==(f'p47-near-q{q}:{a.lo}-{a.hi}' if a.mode=='exact' else '')
if a.mode=='exact':assert isinstance(MODEL_PINS,dict) and all(len(MODEL_PINS[str(k)])==v[0]-1 for k,v in SPEC.items())
catalog={163:[],167:[]}
for line in read(a.catalog,5000000,CAT_SHA).splitlines(keepends=True):
    k,r=line.split(b',',1);catalog[int(k)].append(r)
assert (len(catalog[163]),len(catalog[167]))==(16663,81406)
catalog=catalog[q]
manifest=[json.loads(r) for r in read(a.manifest,100000,manifestSHA).splitlines()]
assert len(manifest)==count and all(x['q']==q and x['id']==i and x['pilot']==(i==1) for i,x in enumerate(manifest,1))
assert sum(x['columns'] for x in manifest)==ncol and sum(x['slots'] for x in manifest)==nslot
ordered=sorted(manifest,key=lambda x:x['range'][0])
assert ordered[0]['range'][0]==0 and ordered[-1]['range'][1]==ncol
assert all(l['range'][1]==r['range'][0] for l,r in zip(ordered,ordered[1:]))
assert manifest[0]['slots']==(11 if q==163 else 127)
if a.worker:
    read(a.worker,40000,WORKER_SHA)
    command=['node','--max-old-space-size=64',str(a.worker.resolve())]
else:
    w=os.environ['NEAR_WORKER'].encode('ascii')
    assert h(w)==WORKER_SHA and len(w)<=40000
    command=['node','--max-old-space-size=64','-e','process.argv.splice(1,0,"worker.js");eval(process.env.NEAR_WORKER)']
if a.out:a.out.mkdir(parents=True,exist_ok=True)
def run(i,stage,payload,model=None):
    path=a.out/f'q{q}-{i:03d}-{stage}.raw.ndjson' if a.out else None
    if path and path.exists():
        assert path.stat().st_size<=2000000
        return path.read_bytes()
    child=['timeout','-k','1','45']+command+[stage,str(q),str(i),str(a.manifest.resolve())]
    if model:child.append(model)
    r=subprocess.run(child,input=payload,stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=False)
    if r.returncode or r.stderr:
        if a.out:
            tag=a.out/f'q{q}-{i:03d}-{stage}.failed-{time.time_ns()}'
            atomic(pathlib.Path(str(tag)+'.stdout'),r.stdout);atomic(pathlib.Path(str(tag)+'.stderr'),r.stderr)
        log({'q':q,'id':i,'stage':stage,'exit':r.returncode,'stdout':r.stdout.decode('ascii','replace'),'stderr':r.stderr.decode('ascii','replace')})
        for line in r.stdout.splitlines():
            evidence=json.loads(line)
            if 'residual' in evidence:
                zero=audit_logged(evidence['residual'],q)
                log({'q':q,'id':i,'independentZero':zero,'logged':evidence})
        raise RuntimeError('do not continue the partition')
    if path:atomic(path,r.stdout)
    if a.verbose:log({'q':q,'id':i,'stage':stage,'raw':r.stdout.decode('ascii')})
    return r.stdout
def decode(s):
    assert s[-1:]==b'\n' and 1<=len(s)<=2000000
    a=[json.loads(x) for x in s.splitlines()]
    assert a[-1]['elapsedMs']<44000 and a[-1]['rssKiB']<=150*1024
    return a
union=hashlib.sha256();total=0;ncols=0;nruns=0;comparisons=0;gates={}
for i in range(a.lo,a.hi+1):
    meta=manifest[i-1]
    assert not meta['pilot'] and 0<meta['slots']<=55000 and meta['columns']<=2200
    lo,hi=meta['range'];p0,p1=manifest[0]['range'];assert hi<=p0 or lo>=p1
    raw=b''.join(catalog[lo:hi])
    assert len(raw)==meta['bytes'] and h(raw)==meta['packetSHA']
    m,=decode(run(i,'model',raw));mm,md=m['model'],m['modelDigest']
    assert md==h(pack(mm)) and m['terminalTests']==0 and mm['q']==q and mm['selector']==i and mm['plan']==meta
    assert mm['actualFixedExponent']==meta['maxFixedExponent']<20000 and mm['slots']==meta['slots'] and mm['maxRuns']==meta['runs']
    if MODEL_PINS is not None:assert md==MODEL_PINS[str(q)][i-2]
    commit=dict(q=q,id=i,packetSHA=meta['packetSHA'],modelDigest=md,columns=meta['columns'],slots=meta['slots'],runLimit=meta['runs'])
    if a.mode=='exact':
        r=decode(run(i,'exact',raw,md));z=r[-1]
        assert z['modelDigest']==md and z['model']==mm and z['slots']==meta['slots'] and z['actualExponent']<20000
        assert z['runs']<=meta['runs'] and z['peakZ']<=meta['maxZBits'] and z['peakPow']<=meta['maxPowerBits']
        assert z['comparisons']==len(r)-1==z['gates']['different'] and sum(z['gates'].values())==meta['slots']
        assert h(b''.join(pack(x['residual']) for x in r[:-1]))==z['residualDigest']
        assert h(pack({k:v for k,v in z.items() if k not in ('exactDigest','rssKiB','elapsedMs')}))==z['exactDigest']
        replay=replay_scalar(raw,meta,q,r)
        if a.verbose:log({'q':q,'id':i,'scalarReplay':replay})
        stable={k:v for k,v in z.items() if k not in ('rssKiB','elapsedMs')}
        full=b''.join(pack(x) for x in r[:-1])+pack(stable)
        if a.out:
            target=a.out/f'q{q}-{i:03d}-exact.receipt.ndjson'
            if target.exists():assert target.read_bytes()==full
            else:atomic(target,full)
        commit.update(runs=z['runs'],gates=z['gates'],comparisons=z['comparisons'],exactDigest=z['exactDigest'],
             fullReceiptSHA=h(full),rayDigest=z['rayDigest'],columnDigest=z['columnDigest'],scalarRayDigest=replay['scalarRayDigest'],
             verifiedSignedRows=replay['signedRows'])
        for k,y in z['gates'].items():gates[k]=gates.get(k,0)+y
        nruns+=z['runs'];comparisons+=z['comparisons']
    total+=meta['slots'];ncols+=meta['columns'];union.update(pack(commit));log(commit)
assert total==sum(y['slots'] for y in manifest[a.lo-1:a.hi])
if a.mode=='exact':assert sum(gates.values())==total and gates['different']==comparisons
log({'aggregate':dict(q=q,mode=a.mode,lo=a.lo,hi=a.hi,selectors=a.hi-a.lo+1,columns=ncols,slots=total,runs=nruns,
                     gates=gates,comparisons=comparisons,unionDigest=union.hexdigest())})
