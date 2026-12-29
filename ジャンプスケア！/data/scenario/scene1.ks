;ティラノスクリプトサンプルゲーム

*start

[cm  ]
[clearfix]
[start_keyconfig]


[bg storage="classroom_1.jpg" time="100"]
[playbgm storage=default.mp3]
;OpenTracks

;メニューボタンの表示
;@showmenubutton
[button name="role_button" role="quicksave" graphic="button/qsave.png" enterimg="button/qsave2.png" x="40" y="690"]
[button name="role_button" role="quickload" graphic="button/qload.png" enterimg="button/qload2.png" x="140" y="690"]
[button name="role_button" role="save" graphic="button/save.png" enterimg="button/save2.png" x="240" y="690"]
[button name="role_button" role="load" graphic="button/load.png" enterimg="button/load2.png" x="340" y="690"]
[button name="role_button" role="auto" graphic="button/auto.png" enterimg="button/auto2.png" x="440" y="690"]
[button name="role_button" role="skip" graphic="button/skip.png" enterimg="button/skip2.png" x="540" y="690"]
[button name="role_button" role="backlog" graphic="button/log.png" enterimg="button/log2.png" x="640" y="690"]
[button name="role_button" role="fullscreen" graphic="button/screen.png" enterimg="button/screen2.png" x="740" y="690"]
[button name="role_button" role="sleepgame" graphic="button/sleep.png" enterimg="button/sleep2.png" storage="config.ks" x="840" y="690"]
[button name="role_button" role="menu" graphic="button/menu.png" enterimg="button/menu2.png" x="940" y="690"]
[button name="role_button" role="window" graphic="button/close.png" enterimg="button/close2.png" x="1040" y="690"]
[button name="role_button" role="title" graphic="button/title.png" enterimg="button/title2.png" x="1140" y="690"]

;[position layer="message0" left=20 top=480 width=1240 height=260 page=fore visible=true]
[position layer="message0" left=80 top=480 width=1100 height=200 page=fore visible=true]
[position layer=message0 page=fore margint="45" marginl="50" marginr="70" marginb="60"]

;メッセージウィンドウの表示
@layopt layer=message0 visible=true

;キャラクターの名前が表示される文字領域
[ptext name="chara_name_area" layer="message0" color="white" size=32 bold=true x=150 y=490]

;上記で定義した領域がキャラクターの名前表示であることを宣言（これがないと#の部分でエラーになります）
[chara_config ptext="chara_name_area"]

;hiroin_　すてあ
[chara_new name="sutea" storage="chara/sutea/normal.png" jname="すてあ"]
[chara_face name="sutea" face="angry" storage="chara/sutea/angry.png"]
[chara_face name="sutea" face="fukigen" storage="chara/sutea/fukigen.png"]
[chara_face name="sutea" face="niko" storage="chara/sutea/niko.png"]
[chara_face name="sutea" face="odoroki" storage="chara/sutea/odoroki.png"]
[chara_face name="sutea" face="question" storage="chara/sutea/question.png"]
[chara_face name="sutea" face="sad" storage="chara/sutea/sad.png"]
[chara_face name="sutea" face="yobi" storage="chara/sutea/yobi.png"]
[chara_face name="sutea" face="still_1_1" storage="chara/sutea/still_1_1.png"]
[chara_face name="sutea" face="still_1_2" storage="chara/sutea/still_1_2.png"]
[chara_face name="sutea" face="still_2_1" storage="chara/sutea/still_2_1.png"]

;hiroin_　すてあ 弓道ver
[chara_new name="suteak" storage="chara/suteak/normal.png" jname="すてあ"]
[chara_face name="suteak" face="angry" storage="chara/suteak/angry.png"]
[chara_face name="suteak" face="fukigen" storage="chara/suteak/fukigen.png"]
[chara_face name="suteak" face="niko" storage="chara/suteak/niko.png"]
[chara_face name="suteak" face="odoroki" storage="chara/suteak/odoroki.png"]
[chara_face name="suteak" face="question" storage="chara/suteak/question.png"]
[chara_face name="suteak" face="sad" storage="chara/suteak/sad.png"]
[chara_face name="suteak" face="yobi" storage="chara/suteak/yobi.png"]

;sub_　みやの
[chara_new name="miyano" storage="chara/miyano/normal.png" jname="みやの"]
[chara_face name="miyano" face="angry" storage="chara/miyano/angry.png"]
[chara_face name="miyano" face="mu" storage="chara/miyano/mu.png"]
[chara_face name="miyano" face="yobi" storage="chara/miyano/yobi.png"]
[chara_face name="miyano" face="still_1" storage="chara/miyano/still_1.png"]

;教室
[label name="s1-classroom"]

#ハルト
俺はハルト。ごく普通の男子高校生だ。[p]
成績も普通。スポーツも普通。他の人と比べて特に目立つようなところはない。[r][p]
ある一点を除いて……。[r]それは……。[p]

#？？？
お～い？[r]ハルトく～ん？[p]

#ハルト
ん？[p]
#

;廊下に向く
[mask time="1000"]
[bg time="100" storage="kaimaku/back.png"]
[layopt layer="1" visible="true"]
[image name="waku" storage="still/waku.png" layer="1" x=0 y=-100]
[chara_show name="miyano" wait=false]
[chara_mod name="miyano" face="still_1" wait=false]
[chara_show name="sutea" wait=false]
[chara_mod name="sutea" face="still_1_1" wait=false]
[chara_move name="miyano" left=0 top=0 wait=false]
[chara_move name="sutea" left=0 top=600]

[mask_off time="400"]
#？？？
どうも～[r]
元気～？[p]

#ハルト
やあ、みやのちゃん。俺は元気だよ。[r][p]
あれ？今日はすてあは学校に来てないの？[p]

#みやの
あ～それがね～。[p]

;すてあが下から勢いよく登場
[stopbgm]
[anim name="sutea" time=200 top=-40]
#すてあ
[font size="60"]わっ！！！！[p][resetfont]

#ハルト
[font size="50"]おわ！？！？！？！？[resetfont]

[quake time=300 vmax=0 hmax=10 count=4]

[p]
[playbgm storage=default.mp3]
#すてあ
[chara_mod name="sutea" face="still_1_2" cross=false]
えへへ～[r][p]
びっくりした～？[p]

#ハルト
そりゃいきなり現れたらびっくりするよ……。[p]
[anim name="miyano" left=-300]
#みやの
ごめんねー。すてあちゃんに頼まれてハルト君を驚かす手伝いをしてほしいって言われてさ～[p]

#すてあ
[chara_mod name="sutea" face="still_1_1" cross=false]
え～みやのちゃんもノリノリだったじゃ～ん。[p]

#ハルト
くっそ……[p]
(ご覧の通り俺は超絶のビビりなのである。)[r][p]
(しかも、幼馴染のすてあは俺がビビりなことをからかって毎日驚かしに来るのである。)[p]
(おかげで驚かされる度にクラスメイトから注目されてしまう……。)[p]

#ハルト
いつも驚かせに来るけど、そろそろやめてくれない……？[r][p]

#すてあ
えー？やめてって言われても、ハルトの反応が面白いもーん。[p]
絶対やめな～い。[p]

#みやの
あはは……。[r]それじゃあ私は委員会の仕事があるからまた明日ね。[p]

#すてあ
バイバイ、みやのちゃん！[p]

#ハルト
バイバイ。[p]
#

;スチル終了
[mask time="500"]
[chara_hide name="miyano" wait=false]
[chara_hide name="sutea" pos_mode=false]
[layopt layer="1" visible=false]
[bg time="100" storage="rouka.jpg"]
[mask_off time="1000"]
[chara_show name="sutea"]
#sutea:default
ハルト君はこの後どうする？[r]このまま部室に来る？[p]

#ハルト
いや、図書館に本を返しに行ってから部活に行こうかな。[p]

#すてあ
そう？じゃあ私も付いていこうかな。[p]

#ハルト
じゃあ図書館に行くか。[p]

;----scene1終了-----
;図書館へシーン遷移
[label name="s2-library"]
;みんちりえ（ https://min-chi.material.jp/ ）
[bg time="1500" storage="library.jpg"]

#sutea:niko
そういえば何の本を借りてたの？[p]

#ハルト
気になった小説とかかな。[p]
付いてきたのはいいけど、図書館だから流石に静かにしろよ。[p]

#sutea:fukigen
そんぐらい分かってるよぅ～[l][r]
5分で戻ってきてー。[p]

#ハルト
すぐ終わらせるから待ってろ。[p]

#sutea:default
はーい。[p]

;#ハルト
;(絶対驚かしに来るんだろうな……)[p]
[chara_hide name="sutea"]

;図書館内に移動

#ハルト
借りてた本を返す前に次に借りる本を探すか。[p]
どの本を借りようかな……[l][r][r]

;本を選ぶイベント発生 今週のおすすめの本のコーナーにて
;話題の人気小説1,2(どっちかがみやののおすすめ)・推理系・エッセイ・難しそうな本・謎の本
;時間制限ですてあが驚かしに来るイベントを作ろうかな

[glink  color="white"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="150"  text="新着のエッセイ"  target="*select1"]
[glink  color="white"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="250"  text="話題の人気小説"  target="*select2"]
[glink  color="white"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="350"  text="気になる推理小説"  target="*select3"]
[glink  color="white"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="450"  text="哲学の学術本"  target="*select4"]
[s]

*select1
[cm]
[eval exp="f.book = 1"]
新着のエッセイを選んだ[l]
@jump target=*common

*select2
[cm]
[eval exp="f.book = 2"]
話題の人気小説を選んだ[l]
@jump target=*common

*select3
[cm]
[eval exp="f.book = 3"]
気になる推理小説を選んだ[l]
@jump target=*common

*select4
[cm]
[eval exp="f.book = 4"]
哲学の学術本を選んだ[l]
@jump target=*common

*common
[cm]

;選択後
この本にするか。[p]

;受付前に移動
[chara_show name="miyano"]
#みやの
あっハルト君。今日も本を借りに来たの？[p]

#ハルト
そうだよ。先に前に借りた本を返してからだけどね。[p]

#みやの
じゃあ返却ってことだねー。[r][l]
[delay speed=120]
こ・れ・で・よし。[l] 
[resetdelay]
返却できたよー。[p]
;テキストスピードを落とす

#ハルト
ありがとう。[r]
じゃあこれが借りる本ね[p]


;新着のエッセイ
[if exp="f.book==1"]
#みやの
さんきゅー。[l]
あっこの本って新着コーナーにあったやつ？[p]

#ハルト
そう。ちょっと前にニュースになってたから見たくなっちゃったんだ。[p]

#みやの
へー。私も気になるから今度感想聞かせてねー。[p]

#ハルト
わかった。部活行ってるね。[p]

#みやの
バイバーイ。また明日ー。[p]
@jump target=*borrowed-book

[endif]

;話題の人気小説
[if exp="f.book==2"]
#みやの
さんきゅー。[l]
おっこの本ってクラスで話題になってた本じゃん。[p]

#ハルト
そうそう。たまたま見つけたから読んでみたくなって。[p]

#みやの
あのね。今その本かなり人気で[r]
返されたらその日に借りられちゃんだよ？[p]

#ハルト
えっ？じゃあめっちゃラッキーじゃん！[p]

#みやの
そう。まだ借りようとしてる人はけっこう居ると思うから[r]
なる早で返してね。[p]

#ハルト
そ、そうするよ……。[p]
じゃあ部活に行くよ。バイバイ。[p]

#みやの
じゃあねー。[p]
@jump target=*borrowed-book

[endif]

;気になる推理小説
[if exp="f.book==3"]
#みやの
さんきゅー。[l]
ってこれ私のおすすめの本じゃん！[p]

#ハルト
えっこの本ってみやのちゃんがおすすめしてた本だったの？[p]

#みやの
そーだよ。[r]
君もこの本のこと気になったの？[p]

#ハルト
うん、そう。この作者さんの推理小説が好きで何回も読み直したりもしてるんだ。[p]

#みやの
えっ！そうなの？私もだよ！[p]
私と君ってけっこう趣味合うんだねー。[p]
かなりいい本だから、返すときに感想聞かせてね。[p]

#ハルト
分かったよ。じゃあ部活行ってくる。[p]

#みやの
部活がんばってねー。[p]
@jump target=*borrowed-book

[endif]

;哲学の学術本
[if exp="f.book==4"]
#みやの
ハルトくんってこんな難しそうな本も読むんだね……。[l][r]
初めて知ったかも。[p]

#ハルト
たまにはこういう本も読んでみよっかなって。[p]

#みやの
勉強熱心だねー。部活もがんばってねー。[p]

#ハルト
じゃあまた明日ね。[p]
@jump target=*borrowed-book
[endif]

*borrowed-book
[chara_hide name="miyano"]

;廊下
[bg time="1500" storage="rouka.jpg"]
[chara_show name="sutea"]
#sutea:fukigen
ちょっとー遅いよー[r][l]
ケッコー待ってたんだけど～。[p]

#ハルト
ごめん。ちょっと借りる本に迷っちゃって。[p]

#sutea:niko
すぐ部活に行こう！[l][r]
部室まで競争だ！！[p]
[chara_hide name="sutea"]

#ハルト
あっ！ちょっとスタートダッシュずるい！[p]

;場面変更
;----シーン２終了----
[label name="s3-club"]
;[skipstop]

[chara_show name="sutea" left=1000 width=900]
;昇降口
[bg time="1500" storage="gym_back.jpg"]

#ハルト
はぁはぁ……。[l][r]
本をカバンにしまってたら完全に置いてかれてしまった……。[p]

;ダッシュをするミニゲームでもいい
;横から登場
#すてあ 
[anim name="sutea" left=100 top=0 width=1200 time="300"]
[stopbgm]
[font size="60"]わっ！！！！[p][resetfont]

#ハルト
うぇっっっっっ！？！？！？[p]

[playbgm storage=default.mp3]
#sutea:niko
あはははははっあはははっはっ[r]
やっぱりハルトの反応おもしろい～～～。[p]

#ハルト
このやろぉ……。[r]
俺をダッシュで置いていったのは驚かすためだったのか……。[p]


#sutea:niko
ほんとーはそんな気はなかったたんだけど、思いついちゃったんだよね～。[p]

#ハルト
こいつ……。[p]

#sutea:default
ちなみにレースはまだ終わってないよ～。[p]
[chara_move anim=true name="sutea" left="1200" time=500]
;[chara_move name="sutea" width=614 top=30]
;hiorinがダッシュで逃げる

#ハルト
あっ！ちょっと待て！！[p]

[chara_hide name="sutea" pos_mode=false]

[bg time="2000" storage="kyudo.jpg"]
;弓道場に移動、弓道着に着替えて登場
[chara_show name="suteak"]

#suteak:default
わたしの勝ち～。[l][r]
ハルト君、遅かったね～。[p]

#ハルト
お前が「驚かす」っていう卑怯な手を使ってくるからだろ……。[p]

#suteak:fukigen
途中で物陰から現れただけだし～。[p]

#ハルト
それが「驚かす」っていうんだろ……。[r][l]
とにかく今回のレースに関してはノーカンでしょ！[p]

#suteak:fukigen
え～～～[r][l]
#suteak:niko
じゃあ的中率で勝負しようよ！！[p]
わたし、今日の朝練ですっごく調子よかったんだよね～。[p]

#ハルト
的中率の勝負なら望むところだ！[r]
卑怯な手は絶対使うなよ？[p]

#suteak:niko
負けたほうがコンビニでアイスおごるってことで良いよね！[p]
#ハルト
真剣勝負だ！！[r]
絶対負けないからな！！[p]

;----一時暗転----
[mask time=2000]
[wait time=300]
[playse storage=kyudou_hit.mp3]
[wait time=600]
[playse storage=kyudou_anhit.mp3]
[wait time=500]
[playse storage=kyudou_hit.mp3]
[wait time=600]
[playse storage=kyudou_hit.mp3]
[wait time=200]
[mask_off time=2000]

#suteak:niko
3発！3発も当たったよ！！[r][l]
すごいでしょ！！[p]

#ハルト
見てたから知ってるよ……。[p]

#suteak:niko
メチャクチャ上手くいったよ！[r][l]
これで君は全部的中させなきゃ勝てないね～。(ニヤニヤ)[p]

#ハルト
これはかなり勝つのが厳しいな……。[p]
全部当ててやるからな！[l]見とけよ！！[p]

#suteak:default
やれるもんならやってみてよ～[p]
君が全部的中しているところ見たことないけど～？[p]

#ハルト
くそ……。[p]

[font color="red"]
#☆☆☆システム☆☆☆
次に進むとミニゲームが起動します。ここでセーブすることをオススメします。[p]
[resetfont]

;シーン転換・ゲームスタート
[mask time="1000"]
[stopbgm]
[mask_off time=100]
[call storage="kyudo_minigame.ks"]
;驚かしはなし……かも　皆中しているときの4発目に何かのイベントを作ろうかな
[playbgm storage=default.mp3]

[if exp="f.kyudo_result=='success'"]
;-----勝ったとき-----
#ハルト
っしゃあ！！！[p]
見てたか！すてあ！！[p]

#suteak:sad
そんなぁ……[r]
絶対勝ったと思ってたのに……。[p]

#ハルト
それじゃあアイスはお前のおごりな[p]

#suteak:sad
......。[p]
ぅわ～ん……。[r]
ハルト君に脅されてるよぉ～……。[p]

#女子弓道部員A
ハルト君？またすてあちゃんを泣かせてるの？[r][l]
すてあちゃんが可哀そうだよー。[p]

#ハルト
ちょっと！？泣かせてはないよ！？[p]
っていうか全部的中したことを褒めてくれてもいいじゃないの！？[p]
[chara_hide name="suteak" pos_mode=false]
@jump target=*convini_success

[elsif exp="f.kyudo_result=='draw'"]
;-----引き分け-----
#ハルト
引き分けかぁ……[p]

#suteak:fukigen
これじゃあ勝負つかないじゃん……。[p]
もう勝ち負け関係なくアイス奢ってよ！[p]

#ハルト
はぁ？それは約束が違うだろ！[p]
引き分けならアイスを義務は無いだろ。[p]

#suteak:yobi
うーん……。[p]
#suteak:default
じゃあさ、私がアイス奢るからハルトもアイス奢って？[p]

#ハルト
？[l][r]
どういうことだよ……？[p]

#suteak:default
引き分けたってことは、両方が勝って、両方が負けたってことでしょ？[p]
だったらこれでいいんじゃない？[p]

#ハルト
なんでそんな無駄なことを……？[l][r]
自分でアイスを買えばいいだけだろ。[p]

#suteak:fukigen
やだ！奢ってもらうことが大事なの！[p]

#ハルト
分かったよ……。[l][r]
部活終わったらコンビニ行くぞ。[p]

#suteak:niko
はーい♪[p]

#ハルト
(なんなんだコイツ……)[p]
[chara_hide name="suteak" pos_mode=false]

@jump target=*convini_draw
[elsif exp="f.kyudo_result=='failed'"]
;-----負け-----
#ハルト
ま、負けてしまった……。[p]

#suteak:niko
イェーイ！私の勝ち〜！[l][r]
ちゃんとアイス奢ってね〜。[p]

#ハルト
くそっ……。[p]

#suteak:niko
どんなアイスにするか楽しみだな〜。[p]
高いやつにしちゃおうかな〜。[p]

#ハルト
……。[p]
…帰りにそこのコンビニでアイス奢ってやるから、[r]
着替えたら待っとけよ…。[p]

#suteak:odoroki
！[p]
#suteak:niko
わーい！ハルトがアイス奢ってくれるって〜。[p]

#女子部員A
え〜いいな〜。私の分も奢ってよ〜。[p]

#ハルト
さすがに一人が限界だ……。勘弁してくれ……。[p]
[chara_hide name="suteak" pos_mode=false]
@jump target=*convini_failed
[endif]
;----コンビニに移動----
[label name="s4-konbini"]

;-----勝ち-----
*convini_success
[bg time=2000 storage="convini.jpg]
[chara_show name="sutea" width=614]
#sutea:fukigen
も～勝てると思ってたのに～[p]
くやしいくやしいくやしいくやしい～～～～～[p]

#ハルト
残念だったな。ははっ。[p]
約束だぞ。アイスを奢ってもらおう。[p]

#sutea:fukigen
も～～～。[r]
ハルトくんのケチ！！[p]

#ハルト
うるさいなぁー。[r][l]
さっさとこのアイスを買ってくれ。[p]

#sutea:fukigen
ハルトくんさあ……。こんなかわいい幼馴染に奢らせるとかありえないんだけど～～。[p]
これは借りだからね～～。[p]

;現金決済

#ハルト
勝負だったのになんで借りになるんだよ。[p]
言っとくけど、借りだったとしても返すつもりはないからな[p]

#sutea:fukigen
ふーん。まあいいや。[p]
[chara_mod name="sutea" face="default"]
せっかくだし近くの公園で食べようよ！[p]

#ハルト
そうだな。[r]
公園まで行こうか。[p]
@jump target=*bought_ice

;-----引き分け-----
*convini_draw
[bg time=2000 storage="convini.jpg]
[chara_show name="sutea" width=614]
#sutea:question
どのアイスにしようかな〜。[p]

#ハルト
言っとくけど、あまり高いやつにするなよ。[l][r]
今月かなり厳しいんだ。[p]

#sutea:fukigen
わかってるよ〜。[l][r]
ハルトは決まったー？[p]

#ハルト
これにしようかな。[l][r]
もう決まったのか？[p]

#sutea:question
うーん……。[p]
#sutea:default
じゃあこれ！[p]

#ハルト
決まったな。レジ行くぞ。[p]

;現金決済×2
#ハルト
(あぶねーあとちょっとしかお金が残ってないし……)[p]

#sutea:question
ん？どうしたの？[p]

#ハルト
いや、なんでもない。[l][r]
アイスは近くの公園で食べようか。[p]

#sutea:default
わかった！行こう！[p]
@jump target=*bought_ice

;-----負け-----
*convini_failed
[bg time=2000 storage="convini.jpg]
[chara_show name="sutea" width=614]
#sutea:question
うーん、どのアイスにしようかなぁ〜。[p]

#ハルト
(頼む、できるだけ安いやつにしてくれ……!)[p]

#sutea:default
この期間限定のやつが気になるなぁ〜。[p]
誰か奢ってくれる優しい人はいないかな〜。[p]

#ハルト
…アイスは決まったか？[p]

#sutea:odoroki
えっ！もしかして奢ってくれるの！？[l][r]
#sutea:niko
ありがと〜！[p]

#ハルト
元々そう言う約束だっただろ……。[l][r]
レジに持ってくから渡せ。[p]

#sutea:niko
はい、どーぞ。[p]
ハルトって優しいんだねー。[p]

#ハルト
(何を考えているんだコイツは……)[p]
;現金決済

#ハルト
アイスも買えたし近くの公園で食べるぞ。[p]

#sutea:default
はーい。[p]
@jump target=*bought_ice

*bought_ice
;----公園に移動----
[label name="s5-park"]

[bg time=2000 storage="park.jpg"]

#ハルト
この辺でアイス食べるか。[p]

[chara_mod name="sutea" face="default"]
#すてあ
ちょっとトイレに行きたいからアイス持ってて。[p]

#ハルト
あっちのベンチで先に食べてるぞー。[p]
[chara_hide name="sutea"]
;（なにか思うところがある）[p]

;ベンチに移動
#ハルト
(いつもあいつは何を考えているのか分からないな……)[p]
(モグモグ)[p]
……。[p]
(昨日も急に俺の教室まで驚かしに来たし……)[p]
(その前も登校中にいきなり現れたし……)[p]
(そういや昨日あいつに貸したボールペンを返してもらってないな)[p]
(あとで言っておくか)[p]
[chara_show name="sutea" face="fukigen" left=2000 width=2000]
……。[p]
あいつ、ちょっと遅くないか？[p]
早くしないとこの手に持ってるアイスが溶けてしまうぞ。[p]
食べないなら俺が食べ
[cm]
;ここら辺でいきなり登場
[chara_move name="sutea" left=-400 top=0 width=2000 anim=true time=400]
[stopbgm]
#sutea:fukigen
[font size=50]
だーーーーーれの話をしてたの〜〜〜〜？[p]
[resetfont]


#ハルト
うわああああああ！！！！！[p]

[playbgm storage=default.mp3]
#sutea:niko
あははははっ。[r]
ハルト君いつも油断しすぎだよ～。[p]

#ハルト
アイス食ってるときに人を驚かせるな！！[p]

;[chara_move name="sutea" left=500 top=0 width=614]
[chara_hide name="sutea" pos_mode="false"]
[chara_show name="sutea" width=614]
#sutea:default
ごめんごめん。ハルト君が何かに集中しているところを見ると[r]
ついイタズラしたくなっちゃうんだよ～。[p]

#ハルト
このっ……。[p]
アイスが服についちゃったじゃねえかよ……。[p]

#sutea:yobi
（……。ピコーン！）[p] 
;これはハルトに近づくチャンスだと思っている
#sutea:odoroki
あっほんとだ！[r]
ごめんね、拭いてあげるね～。[p]
[chara_move name="sutea" top=200]

#
（ポケットティッシュを取り出してごしごししようとする。）[p]

#ハルト
別にこれくらい自分でやるよ。[p]

#sutea:angry
ダメ！これはわたしの仕事なの！[r]
ハルトくんは座って待ってて！[p]
（ごしごし。ごしごし……。）[p]

#ハルト
（なんでコイツはこんなに怒ってるんだ……？）[p]
（それにしても近いな……。）[p]

#sutea:yobi
[font size=9]
……ｽﾝｽﾝ。[p] 
;めっちゃ小さい文字で「スンスン。」と服の匂いを嗅ぐ
[resetfont]
#sutea:default
よし、これでいいでしょ！[p]
[chara_hide name="sutea" pos_mode="false"]
[chara_show name="sutea"]

#ハルト
まあちょっとシミは残ってるけどな……。[r]
やらないよりマシか……。[p]

#sutea:default
はい、わたしのアイス返してー。[p]

#ハルト
かなり溶けてると思うぞ。[r][l]
買いなおした方がいいんじゃないか？[p]


#sutea:default
別にいーよ。[r]
ほとんどわたしが悪いし。[p]

#ハルト
それもそうか。[r][l]
じゃあこのまま食べるか。[p]
[chara_hide name="sutea"]

;背景変化 エモいスチル
;セミの声など公園っぽい環境音＆BGMに
;この後の驚かしポイントは袋破裂による爆音とか？

[mask time="500"]
[bg time=10 storage="still/park_ice.jpg"]
[chara_show name="sutea"]
[chara_move name="sutea" left=0 top=0 width=1280]
[stopbgm]
[playbgm storage=still.mp3]
#sutea:still_2_1
[mask_off time="500"]
やっぱり夏に公園でアイスを食べるのっていいよねー。[p]

#ハルト
そうだなー。特別なことをしてる感じがするな。[p]

#すてあ
……。[l][r]
…ハルト君はさ、今のクラスどう？[p]

#ハルト
なんだよいきなり。[p]

#すてあ
なんか、聞いてみたくなっちゃって……。[p]

#ハルト
そーだなぁ……[l][r]
普通に楽しいし特に変わりはないぞ。[p]

#すてあ
そ、そっかあ、やっぱりそんなに変わらないよね！[p]

#ハルト
強いて言うなら、お前が別のクラスになって、[r]
俺の周りが静かになったことくらいだな。[p]
お前、いつも俺の近くに居たもんな。[p]

#すてあ
そ、そお？あれぐらいふつうだと思うけど……。[p]

#ハルト
いまでも一緒に昼休みに弁当食べたりするくらいだし、[r]
かなり近い距離にいるとは思うぞ。[p]

#すてあ
そ、そうかな……。[r]
あれくらいふつうだと思ってたけど……。[p]

#ハルト
一緒に弁当を食べる男女ってなかなかいないぞ……。[p]

[stopbgm]
#すてあ
あれ？ちょっと待って。[p]
（かばんの中を探し出す。）[p]

[mask time="200"]
[bg time=20 storage="park.jpg"]
[chara_hide name="sutea" pos_mode="false"]
;[chara_move name="sutea" width=614]
[chara_show name="sutea"]
[chara_mod name="sutea" face="odoroki"]
[mask_off time="200"]
#ハルト
どうした？忘れ物か？[p]

#すてあ
……。[l]…………。[l]………………。[l]
弁当箱がない……。[p]

#ハルト
[quake time=300 vmax=0 hmax=10 count=4]
えっ！？[l][r]
;衝撃による振動

[playbgm storage=default.mp3]
こんな暑い日に学校に置きっぱなしにしたら確実に腐っちゃうじゃん！[p]

#sutea:sad
そうだよ……。どうしよう……。[p]

#ハルト
俺も一緒に行くから学校まで戻ろう。[r]
まだ18時だしギリギリ空いてるはずだよ！[p]

#sutea:angry
……。よし戻ろう！[p]
[chara_hide name="sutea"]

;全力ダッシュ 場面転換
;----学校に移動----
[label name="s6-lookfor"]

[bg time=2000 storage="gym_back_2.jpg"]
[chara_show name="sutea" width=614]
[chara_mod name="sutea" face="default"]

#ハルト
どこに置いてきたか覚えてるか？[p]

#すてあ
分かんない！教室か弓道場だと思う！[p]

#ハルト
じゃあ二手に分かれよう！[l][r]
俺は教室に行くよ。[p]

#すてあ
分かった。わたしは弓道場を見てくる！[p]

[chara_hide name="sutea"]
[bg time=2000 storage="classroom_2.jpg"]
;たぶん教室に移動

#ハルト
あいつのクラスは確かこっちだったはず……。[p]
席はどこだ……？[p]
あった！これがあいつの弁当箱だろ。[p]
よし、見つけたし弓道場まで行って帰るか。[p]
;謎のチャイムが鳴る

[bg time=2000 storage="rouka_3.jpg"]
[chara_show name="miyano" left=1500 top=50 width=1200]
#ハルト
……。[p]
そういえばすでに暗い時間だな……。[p]
[stopbgm]
ちょっと外も暗くて怖い気がしてきた……。[p]
いや、大丈夫だ。こんな学校で何か起こることなんて絶対にないからな。[p]
#

;あまりホラー感のない歩くだけの場面
;必要かな……。
;すこししたところでみやのちゃんがいきなり登場

[wait time=1357]
[chara_move name="miyano" left=200 anim=true time=500]
#みやの
わ～[p]

#ハルト
わあああああぁぁああぁぁぁあぁあああぁぁ！？！？！？[p]

[playbgm storage=default.mp3]
#みやの
あははっ。ハルト君がビビりだって噂、ほんとうだったんだねー。[p]

#ハルト
もー……。あまりビックリさせないでくれ……。[p]

#みやの
ごめんごめん。一人で歩いてるハルト君を見かけたらやってみたくなっちゃって、[p]
ハルト君はなんで学校に残ってたの？[p]

#ハルト
すてあの弁当箱を取りに来てたんだよ。[p]
あいつは弓道場に行ってるからそっちまで行くか。[p]

#みやの
そうなんだ……。ちょっと邪魔しちゃったね。[p]

#ハルト
いいよ。弓道場まで一緒に来る？[p]

#みやの
！[l][r]
じゃあ一緒に行こうかな。[p]

#ハルト
それじゃあ行くか。[p]
[chara_hide name="miyano"]

;外に移動
[bg time=2000 storage="gym_back_2.jpg"]
[stopbgm]
[playbgm storage=ending.mp3]
[chara_show name="miyano" width=614]
#みやの
……ハルト君はさ、すてあちゃんのことどう思ってる？[p]

#ハルト
……？[l][r]
それはどういう質問？[p]

#みやの
うーーん。[r]
あんまり深い意味はないんだけどね、[p]
大切に思ってたらいいなって思って、[p]

#ハルト
まぁ……。あいつはいつも近くにいてウザいときもあるけど、[p]
かわいいところもあるし、一人で居るよりもあいつと居るほうが[r]楽しいからな。[p]
そんな意味では大切だとは思っているが…そんなこと聞いてどうするんだ？[p]

#みやの
…、[l]…………うん、ありがとう。[p]
聞かせてくれてありがとね。[p]
……。[r][l]
…そういえばこの後すぐに予定があるんだった。[p]
そろそろ帰るね、応援してるからねっ。[p]

#ハルト
あ、ああ……。[p]

#みやの
じゃあバイバイ！また明日っ！！[p]

[chara_move name="miyano" anim=true left=1200 time=800]
[chara_hide name="miyano"]
;逃げるように去る
#ハルト
？[r][l]
なんだったんだろう……？[p]
[chara_show name="sutea" face="sad"]

#sutea:sad
あっハルト～。弁当箱見つかったー？[p]

#ハルト
お前の席に残ってたぞ。もう忘れんなよ。[p]

#sutea:odoroki
#sutea:niko
ありがとね、ハルト君。[p]

#ハルト
じゃあ帰ろうか。早くしないと暗くなっちゃう。[p]

#sutea:default
帰ろう！[p]

;帰り道に移動
[bg time=2000 storage="road.jpg"]
#sutea:yobi
そうえいばさっき誰かと話してなかった？[p]

#ハルト
そうなんだよ、さっきまでみやのちゃんがいたんだけど先に帰った。[p]
なんか急用を思い出したとかで……。[p]

#sutea:question
そーなんだ。なんか変だねー。[p]

#ハルト
変だよな。[p]

[if exp="f.kyudo_result=='success'"]
;{
#ハルト
……。[l]
……ちょっと水飲んでもいいか？[r]
走りまくったせいで喉が渇いた。[p]

#sutea:niko
いいよー。[r]
私はもう飲み干しちゃったんだよね。[p]

#ハルト
お金は持ってないのか？そこに自販機あるけど。[p]

#sutea:yobi
アイス買ったときに無くなっちゃった。[l][r]
もう買える分は残ってないよ。[p]

#ハルト
……じゃあ買ってあげようか？[l][r]
奢ってもらった分の余裕があるし。[p]

#sutea:odoroki
えっ？ほんとにいいの？[p]

#ハルト
いいよ。これこそ貸しだからな。[p]
ピッ・ガコン[p]
はい、これ。[p]

#sutea:odoroki
……ありがとう。[l][r]
ほんとうにハルト君はやさしいね。[p]

#ハルト
別にたいしたことないぞ。[p]
;}
[endif]

#ハルト
……そろそろ分かれ道だね。[p]

#sutea:yobi
……。[p]

#ハルト
じゃあバイバイ。また明日。[p]

[chara_hide name="sutea" time=1400]

;画面を急に振り向かせる
[chara_show name="sutea" time=300]
[font size=56]
#sutea:default
……あの！[l][r]
今日はほんとにありがとう！[p]
お礼は、……またいつか返すから！[p]
そのときに！！[p]
……じゃあ、またね！バイバイ！！[p]
[resetfont]

;ぴゅーんっと逃げる
[chara_move name="sutea" left=1200 anim=true time=600]
[chara_hide name="sutea" pos_mode=false]
#ハルト
……？[l][r]
あいつもなんだったんだ……？[p]

[font size=70]
終わり[p]
[resetfont]

クレジット：背景 -みんちりえ（ https://min-chi.material.jp/ ）様[p]

[stopbgm]

ここまで読んでくれてありがとうございます。[p]
@layopt layer=fix visible=false
@layopt layer=message0 visible=false
@jump storage="title.ks"
[p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p][p]

その時、昔言われたことを思い出した。シャウエッセンの一番おいしい食べ方は公式が宣伝している「黄金の３分間ボイル」なのだ、と……。[p]

[s]
