-- PalletStudio (LocalScript): StarterPlayer > StarterPlayerScripts に入れる (これ1個だけで動く)
-- 検出: Workspace の「<自分の@ID(ユーザー名)>SpawnedInToys」フォルダの直下にある PalletLightBrown だけを「板1, 板2…」として出す。
--       他のフォルダ・他プレイヤーのフォルダの板は見ない。フォルダの自動作成はしない (サーバー側も同じ条件の板しか受け付けない)。
-- 起動時に必ず、サーバー用コードを CodeLoader (ServerScriptService) へ送る。サーバー側が無ければ、この画面だけに直接反映する。
-- タブ: ホーム / 色(単色・2〜3色グラデ・流れるグラデ) / 素材(152種・名前検索・お気に入り・最近・ツートン16種) / プリセット(105種・入れ方3種・色違い・前へ/次へ・ランダム・全部の板に同時に反映・他の板へコピー) / 質感(質感セット38種・ツヤ20種・映り込む空14種・光が走る・角の輝き・経年劣化12種) / 光(光のレシピ45種・色の動き7種・明滅18種・深さ/波・夜だけ・スポット幅・縁取り・オーラ・影) / 効果(効果18種・効果のレシピ18種・炎/煙/紙吹雪の色・全体の量/大きさ/速さ/色・レインボー) / 背景(空のシェーダー50種[銀河・オーロラ・キャンディ王国・フルティガーエアロなど。空の色と、空にうかぶ星・雲・山・お菓子などの飾りをひとまとめで変える]・時刻・細かい時間帯12種・夕焼けと星空・背景スタイル24種・好きな色合い・空のこまかい調整・GitHubの画像/GIF) / シェーダー(Workspace の Map の BaseGround の中にある Grass をすべて見つけて、色の変更・シェーダー10種[つるつる・ミラー(空・まわりの物・プレイヤーをうつす)・水たまり・雨あがり・氷のリンク・ガラスの床・大理石・ネオンの床・雪原・朝つゆ]・模様(素材)15種[芝・草むら・土・砂・泥・石畳・レンガ・岩・玄武岩・大理石・タイル・木の床・雪・氷・溶岩]。Workspace に新しい物は増やさない) / その他(視野・軽量化・高画質化・UI設定)
-- 検索バー: 右の画面の上に、文字を入れる欄がある。いま開いているページの中の機能だけをさがし、名前がぴったりでなくても(言いかえ・打ちまちがい・ひらがな/カタカナ/英語)近いものを必ず出す。「その他」は、中の4ページをまとめてさがす。
-- 左のページ一覧は、10個ならんでいてスクロールできる。「その他」の中は、視野 / 軽量化 / 高画質化 / UI設定 を、横にスクロールして切り替える。
-- 高画質化: Roblox本体のグラフィック設定が 1〜3 でも、ほとんど重くならずに、色の深みや質感をきれいにする(軽量化と重ねがけもできる)。
-- 反射・ツヤは、素材やテクスチャを変えずに、光の帯と空の映り込みを重ねて出す。明滅・色の動き・光の走り・レインボー・グラデの流れは、この画面で毎フレームなめらかに動く(この画面を入れていない人には、止まった見た目で出る)。
-- 📌 永久保存: 押すと保存、もう一度押すと解除。保存中は、これから出す板に自動でまとめて反映する。
--       板が出た同じ瞬間に、色・素材・反射などの軽い設定が付く。グラデ/ツヤの重ね貼りは、数を絞って1フレームに少しずつ作る(数フレーム=約0.05秒で出来あがる)ので、出現がカクつかない。
--       ※サーバー側のコードは1回だけ読み込まれるので、更新した時は Studio の Play をやり直して(サーバーを作り直して)ください。
-- 板を切り替えた時は、スライダー/トグルの表示だけを初期位置へ戻す(板そのものは「元に戻す」ボタンの時だけ戻る)。
-- ホーム: 「ヘルプ」= 別の窓が開いて、各ページ→各機能の説明を読める(閉じると元の画面にもどる) / 「プレビュー」= 左に小さな窓が開いて、ふつうの見た目の板の3Dモデルが回る。
--   本体で色や素材を変えると、プレビューの板だけが変わる(本物の板・サーバーには送らない)。ドラッグで360度まわせる(さわっている間と10秒は自動回転を止める)。
--   プレビューを閉じると、本体のスライダー/ボタンは初期の位置にもどる。「💾 メイン保存」で、左の「その他」の下に「プリセットN」が出て、押すと一瞬でその見た目になる。
-- 起動時、右下に make by aino の演出が出て、終わると開閉ボタンが現れる (画面の部品は、1フレームに数ミリ秒ずつ作るので、起動のあとに画面が固まらない。作り終わるまで、開閉ボタンは出ない)。

local RS_ = game:GetService("ReplicatedStorage")
local SERVER_CODE = [=====[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
-- この Roblox に存在しない素材名は黙って飛ばす (新しい素材は古い版に無いことがあるため)
local function hasMat(n) return (pcall(function() return Enum.Material[n] end)) end
local MATERIAL_SET = {}
for _, n in ipairs({ "Plastic", "SmoothPlastic", "Wood", "WoodPlanks", "Metal", "DiamondPlate", "Foil", "Neon", "Glass", "Ice", "Marble", "Granite", "Slate", "Concrete", "Brick", "Cobblestone", "Sand", "Fabric", "ForceField",
	"Glacier", "Snow", "Mud", "Rubber", "Leather", "Plaster", "CeramicTiles", "Carpet", "Cardboard", "Basalt", "Pebble", "Limestone", "Sandstone", "CorrodedMetal", "CrackedLava",
	"Grass", "LeafyGrass", "Ground", "Asphalt", "Pavement", "Rock", "Salt", "ClayRoofTiles", "RoofShingles" }) do
	if hasMat(n) then MATERIAL_SET[n] = true end
end

local PRESETS = {
	NeonBlue = { Color = Color3.fromRGB(56, 189, 248), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2, Range = 14 },
	NeonPink = { Color = Color3.fromRGB(255, 70, 190), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2, Range = 14 },
	NeonGreen = { Color = Color3.fromRGB(60, 255, 130), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2, Range = 14 },
	Sunset = { Color = Color3.fromRGB(255, 120, 40), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 1.5, Range = 12 },
	Gold = { Color = Color3.fromRGB(255, 200, 60), Material = "Metal", Reflectance = 0.35, Transparency = 0, Glow = 0, Range = 10 },
	Silver = { Color = Color3.fromRGB(200, 205, 215), Material = "Metal", Reflectance = 0.45, Transparency = 0, Glow = 0, Range = 10 },
	Ice = { Color = Color3.fromRGB(175, 225, 255), Material = "Ice", Reflectance = 0.2, Transparency = 0.3, Glow = 0, Range = 10 },
	Glass = { Color = Color3.fromRGB(200, 235, 255), Material = "Glass", Reflectance = 0.1, Transparency = 0.5, Glow = 0, Range = 10 },
	Marble = { Color = Color3.fromRGB(235, 235, 240), Material = "Marble", Reflectance = 0.15, Transparency = 0, Glow = 0, Range = 10 },
	Lava = { Color = Color3.fromRGB(255, 90, 20), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2.5, Range = 16 },
	Obsidian = { Color = Color3.fromRGB(20, 18, 28), Material = "Glass", Reflectance = 0.3, Transparency = 0, Glow = 0, Range = 10 },
	Candy = { Color = Color3.fromRGB(255, 150, 200), Material = "SmoothPlastic", Reflectance = 0.1, Transparency = 0, Glow = 0, Range = 10 },
	Forest = { Color = Color3.fromRGB(50, 130, 60), Material = "Fabric", Reflectance = 0, Transparency = 0, Glow = 0, Range = 10 },
	Ghost = { Color = Color3.fromRGB(230, 240, 255), Material = "ForceField", Reflectance = 0, Transparency = 0.2, Glow = 1, Range = 12 },
	Sakura = { Color = Color3.fromRGB(255, 183, 205), Material = "SmoothPlastic", Reflectance = 0.05, Transparency = 0, Glow = 0.6, Range = 10 },
	Toxic = { Color = Color3.fromRGB(170, 255, 0), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2, Range = 14 },
	Royal = { Color = Color3.fromRGB(88, 60, 200), Material = "Glass", Reflectance = 0.25, Transparency = 0.15, Glow = 1, Range = 12 },
	RoseGold = { Color = Color3.fromRGB(236, 160, 150), Material = "Metal", Reflectance = 0.4, Transparency = 0, Glow = 0, Range = 10 },
}

-- ===== 素材 (LOOKS) =====
-- LOOKS[名前] = { 色, 素材名, 反射, 透明度, 発光 }。名前が素材名と同じものは、その素材そのもの。
-- 名前が素材名と違うもの (Gold・Ruby・Oak など) は、色と質感をあわせた「素材ライブラリ」。
local LOOKS = {}
do
	local function look(id, mat, r, g, b, refl, tr, glow)
		if hasMat(mat) then LOOKS[id] = { Color3.fromRGB(r, g, b), mat, refl or 0, tr or 0, glow or 0 } end
	end
	for _, e in ipairs({
		-- 基本の素材 (Roblox の素材そのもの)
		{ "Plastic", "Plastic", 70, 130, 230 }, { "SmoothPlastic", "SmoothPlastic", 245, 245, 250, 0.05 }, { "Wood", "Wood", 150, 100, 60 }, { "WoodPlanks", "WoodPlanks", 190, 140, 85 },
		{ "Metal", "Metal", 150, 158, 170, 0.32 }, { "DiamondPlate", "DiamondPlate", 120, 125, 135, 0.2 }, { "Foil", "Foil", 215, 220, 230, 0.5 }, { "Neon", "Neon", 60, 255, 200, 0, 0, 1.5 },
		{ "Glass", "Glass", 190, 225, 240, 0.1, 0.45 }, { "Ice", "Ice", 170, 220, 255, 0.15, 0.25 }, { "Marble", "Marble", 236, 236, 240, 0.12 }, { "Granite", "Granite", 125, 120, 118 },
		{ "Slate", "Slate", 75, 82, 95 }, { "Concrete", "Concrete", 160, 160, 158 }, { "Brick", "Brick", 170, 70, 55 }, { "Cobblestone", "Cobblestone", 130, 125, 120 },
		{ "Sand", "Sand", 225, 200, 140 }, { "Fabric", "Fabric", 90, 120, 200 }, { "ForceField", "ForceField", 120, 200, 255, 0, 0.2, 1 },
		{ "Glacier", "Glacier", 190, 230, 245, 0.1 }, { "Snow", "Snow", 245, 248, 252 }, { "Mud", "Mud", 95, 70, 50 }, { "Rubber", "Rubber", 40, 40, 46 }, { "Leather", "Leather", 125, 72, 46 },
		{ "Plaster", "Plaster", 232, 225, 212 }, { "CeramicTiles", "CeramicTiles", 236, 240, 242, 0.08 }, { "Carpet", "Carpet", 150, 60, 72 }, { "Cardboard", "Cardboard", 192, 152, 102 },
		{ "Basalt", "Basalt", 62, 64, 70 }, { "Pebble", "Pebble", 150, 140, 130 }, { "Limestone", "Limestone", 222, 214, 192 }, { "Sandstone", "Sandstone", 202, 162, 112 },
		{ "CorrodedMetal", "CorrodedMetal", 132, 100, 80 }, { "CrackedLava", "CrackedLava", 255, 120, 40, 0, 0, 0.8 },
		{ "Grass", "Grass", 82, 140, 62 }, { "LeafyGrass", "LeafyGrass", 72, 150, 72 }, { "Ground", "Ground", 122, 96, 70 }, { "Asphalt", "Asphalt", 62, 64, 68 },
		{ "Pavement", "Pavement", 128, 128, 130 }, { "Rock", "Rock", 112, 106, 100 }, { "Salt", "Salt", 240, 238, 232 }, { "ClayRoofTiles", "ClayRoofTiles", 176, 84, 52 },
		{ "RoofShingles", "RoofShingles", 92, 82, 78 },
		-- 金属
		{ "Gold", "Metal", 255, 200, 70, 0.45 }, { "Silver", "Metal", 214, 218, 226, 0.5 }, { "Bronze", "Metal", 176, 122, 62, 0.35 }, { "Copper", "Metal", 200, 112, 72, 0.4 },
		{ "Brass", "Metal", 204, 172, 82, 0.38 }, { "Platinum", "Foil", 232, 235, 242, 0.55 }, { "Titanium", "Metal", 128, 140, 156, 0.4 }, { "Gunmetal", "Metal", 62, 68, 80, 0.35 },
		{ "Iron", "DiamondPlate", 98, 100, 108, 0.25 }, { "RoseGold", "Metal", 236, 160, 150, 0.42 }, { "BlackChrome", "Foil", 28, 30, 36, 0.75 }, { "Mirror", "Foil", 244, 247, 252, 0.92 },
		{ "Stainless", "Metal", 202, 206, 212, 0.5 }, { "Mithril", "Metal", 160, 232, 238, 0.5, 0, 0.5 }, { "Orichalcum", "Metal", 255, 140, 90, 0.45, 0, 0.5 },
		-- 宝石・ガラス
		{ "Ruby", "Glass", 224, 30, 64, 0.2, 0.35 }, { "Sapphire", "Glass", 30, 72, 226, 0.2, 0.35 }, { "Emerald", "Glass", 30, 196, 112, 0.2, 0.35 }, { "Amethyst", "Glass", 154, 72, 226, 0.2, 0.35 },
		{ "Topaz", "Glass", 255, 192, 52, 0.2, 0.35 }, { "Aquamarine", "Glass", 112, 224, 234, 0.2, 0.4 }, { "Diamond", "Glass", 226, 246, 255, 0.4, 0.25 }, { "Amber", "Glass", 255, 172, 44, 0.15, 0.3 },
		{ "Jade", "Marble", 104, 194, 144, 0.18, 0.08 }, { "Obsidian", "Glass", 26, 22, 32, 0.32 }, { "Pearl", "SmoothPlastic", 246, 240, 236, 0.3 }, { "Crystal", "Glass", 214, 236, 255, 0.3, 0.3, 0.3 },
		{ "BlueGlass", "Glass", 120, 170, 232, 0.15, 0.4 }, { "SmokeGlass", "Glass", 62, 66, 72, 0.1, 0.45 }, { "FrostGlass", "SmoothPlastic", 236, 246, 250, 0, 0.4 }, { "Opal", "SmoothPlastic", 236, 238, 250, 0.35 },
		-- 木
		{ "Oak", "Wood", 172, 128, 78 }, { "Cherry", "Wood", 152, 72, 52, 0.05 }, { "Walnut", "Wood", 96, 66, 46 }, { "Birch", "WoodPlanks", 236, 216, 176 }, { "Bamboo", "WoodPlanks", 192, 202, 112 },
		{ "Ebony", "Wood", 36, 30, 28, 0.06 }, { "Pine", "WoodPlanks", 218, 172, 106 }, { "Mahogany", "Wood", 122, 52, 42, 0.05 }, { "Driftwood", "Wood", 172, 162, 146 }, { "Charred", "Wood", 46, 40, 36 },
		-- 石・土
		{ "BlackMarble", "Marble", 30, 30, 36, 0.22 }, { "PinkMarble", "Marble", 236, 202, 208, 0.15 }, { "GreenMarble", "Marble", 72, 122, 102, 0.15 }, { "Quartz", "Marble", 242, 238, 238, 0.22 },
		{ "Lapis", "Marble", 42, 72, 164, 0.2 }, { "WhiteBrick", "Brick", 226, 220, 212 }, { "MossyStone", "Cobblestone", 110, 128, 96 }, { "Gravel", "Pebble", 152, 150, 142 },
		{ "RedSand", "Sand", 208, 122, 82 }, { "Clay", "Mud", 192, 122, 88 }, { "Coal", "Basalt", 30, 30, 34, 0.08 }, { "Terracotta", "ClayRoofTiles", 206, 112, 76 },
		-- 自然
		{ "Moss", "LeafyGrass", 74, 128, 56 }, { "Autumn", "LeafyGrass", 196, 112, 42 }, { "Water", "Glass", 92, 172, 232, 0.25, 0.5 }, { "DeepSea", "Glass", 20, 62, 142, 0.2, 0.35 },
		{ "Swamp", "Mud", 72, 92, 52 }, { "Cloud", "SmoothPlastic", 248, 250, 255, 0.1, 0.2 }, { "BlueIce", "Ice", 132, 192, 255, 0.2, 0.25 }, { "Frost", "Glacier", 226, 242, 252, 0.12, 0.05 },
		{ "SakuraPetal", "SmoothPlastic", 255, 208, 222, 0.05 }, { "Lawn", "Grass", 96, 172, 70 },
		-- 日用品
		{ "Ceramic", "SmoothPlastic", 246, 242, 232, 0.25 }, { "Porcelain", "CeramicTiles", 250, 250, 253, 0.15 }, { "RedLacquer", "SmoothPlastic", 132, 26, 32, 0.5 }, { "BlackLacquer", "SmoothPlastic", 24, 20, 22, 0.55 },
		{ "Paper", "Plaster", 248, 246, 240 }, { "Cork", "Cardboard", 206, 164, 114 }, { "Chalkboard", "Slate", 38, 62, 52 }, { "Carbon", "DiamondPlate", 28, 30, 36, 0.28 }, { "Milk", "SmoothPlastic", 252, 250, 246, 0.2 },
		-- 布・革
		{ "Denim", "Fabric", 70, 100, 162 }, { "Velvet", "Carpet", 94, 26, 84 }, { "Silk", "Fabric", 236, 222, 240, 0.15 }, { "Wool", "Carpet", 232, 202, 182 }, { "Canvas", "Fabric", 226, 216, 192 },
		{ "BlackLeather", "Leather", 30, 28, 30, 0.1 }, { "WhiteLeather", "Leather", 242, 240, 234, 0.1 }, { "RedLeather", "Leather", 150, 36, 40, 0.1 }, { "Linen", "Fabric", 220, 208, 184 },
		-- ポップ
		{ "Candy", "SmoothPlastic", 255, 150, 205, 0.3 }, { "Jelly", "SmoothPlastic", 255, 120, 160, 0.2, 0.35 }, { "Gummy", "SmoothPlastic", 120, 222, 92, 0.15, 0.3 }, { "Slime", "SmoothPlastic", 112, 232, 92, 0.25, 0.3, 0.3 },
		{ "Chocolate", "SmoothPlastic", 82, 46, 32, 0.1 }, { "Marshmallow", "Plaster", 255, 246, 250 }, { "Cheese", "SmoothPlastic", 255, 206, 72, 0.05 }, { "Bubblegum", "SmoothPlastic", 255, 122, 190, 0.2 },
		{ "Balloon", "SmoothPlastic", 238, 70, 70, 0.35 }, { "Lemon", "SmoothPlastic", 255, 236, 80, 0.15 }, { "Mint", "SmoothPlastic", 150, 240, 200, 0.1 }, { "Grape", "SmoothPlastic", 130, 70, 190, 0.25, 0.15 },
		{ "Peach", "SmoothPlastic", 255, 190, 160, 0.1 },
		-- 光る
		{ "NeonPink", "Neon", 255, 70, 190, 0, 0, 1.8 }, { "NeonBlue", "Neon", 56, 189, 248, 0, 0, 1.8 }, { "NeonGreen", "Neon", 60, 255, 130, 0, 0, 1.8 }, { "NeonOrange", "Neon", 255, 140, 40, 0, 0, 1.8 },
		{ "NeonPurple", "Neon", 170, 90, 255, 0, 0, 1.8 }, { "NeonRed", "Neon", 255, 50, 60, 0, 0, 1.8 }, { "NeonYellow", "Neon", 255, 240, 70, 0, 0, 1.8 }, { "NeonWhite", "Neon", 245, 250, 255, 0, 0, 1.6 },
		{ "Plasma", "Neon", 176, 124, 255, 0, 0, 2.4 }, { "Magma", "CrackedLava", 255, 64, 22, 0, 0, 1.6 }, { "Radioactive", "Neon", 170, 255, 0, 0, 0, 2 }, { "Hologram", "ForceField", 100, 220, 255, 0, 0.3, 1 },
		{ "Aura", "ForceField", 255, 200, 255, 0, 0.25, 1 }, { "Moonlight", "ForceField", 220, 235, 255, 0, 0.2, 1.2 }, { "Sunbeam", "Neon", 255, 220, 120, 0, 0, 2 },
	}) do
		look(table.unpack(e))
	end
end

-- ===== プリセット (見た目一式) =====
-- Full = 今ついている光・動き・効果を先に消してから反映する
-- 色・素材: Color / Material / Transparency / Reflectance / GlossStyle(1〜20) / Sky(映り込む空 1〜14) / Sheen・SheenCol(光の走り) / Edge・EdgeCol(角の輝き)
--   Grad = {a, c, b, axis, flow, stripes} / Rainbow = {速さ, 鮮やかさ, 波} / Wk = {経年の種類, 量} / Var = 色ムラ
-- 光: Glow / Range / GlowColor / GCol2 (2つ目の色) / GMode / GSpeed / Night / Shape / Spot / Pulse = {速さ, 型, 板も, 深さ, 波}
--   OutlineHue / OutlineCol / OFill / OThru (縁取り)
-- 効果: Fx = 出す効果の名前 / Sparkle = {量, 大きさ} / FireSize / FireColor / SmokeCol / ConfCol / FxMul / FxSize / FxSpeed / FxTint
do
	local function C(r, g, b) return Color3.fromRGB(r, g, b) end
	local function add(name, t)
		if not hasMat(t.Material) then t.Material = "SmoothPlastic" end
		t.Full = true
		t.Range = t.Range or 12
		t.Transparency = t.Transparency or 0
		t.Glow = t.Glow or 0
		t.Reflectance = t.Reflectance or 0
		PRESETS[name] = t
	end
	local function basic(name, mat, r, g, b, refl, tr, glow)
		if not hasMat(mat) then mat = "SmoothPlastic" end
		PRESETS[name] = { Color = C(r, g, b), Material = mat, Reflectance = refl or 0, Transparency = tr or 0, Glow = glow or 0, Range = 12 }
	end
	-- はじめの12種
	add("Aurora", { Color = C(60, 230, 180), Material = "SmoothPlastic", Reflectance = 0.55, GlossStyle = 2, Glow = 1.2,
		Grad = { a = C(40, 235, 160), c = C(70, 130, 255), b = C(190, 80, 255), axis = "X", flow = 0.12 }, Pulse = { 0.25, "Sine" } })
	add("Galaxy", { Color = C(60, 40, 140), Material = "SmoothPlastic", Reflectance = 0.3, GlossStyle = 3, Glow = 1,
		Grad = { a = C(15, 10, 60), c = C(110, 50, 190), b = C(20, 60, 140), axis = "X", flow = 0.06 }, Sparkle = { 40, 0.3 }, Pulse = { 0.35, "Sine" } })
	add("Chrome", { Color = C(214, 220, 232), Material = "Metal", Reflectance = 1, GlossStyle = 1 })
	add("Hologram", { Color = C(120, 220, 255), Material = "Glass", Reflectance = 0.8, GlossStyle = 3, Transparency = 0.3, Glow = 1.2,
		Rainbow = { 0.08, 0.55, 1 }, Pulse = { 0.3, "Sine" } })
	add("LavaFlow", { Color = C(255, 110, 20), Material = "Neon", Reflectance = 0, Glow = 2.2, Range = 16,
		Grad = { a = C(255, 40, 0), c = C(255, 140, 20), b = C(255, 230, 70), axis = "X", flow = 0.3 }, Pulse = { 0.8, "Flicker" },
		Fx = { "fire", "embers" }, FireSize = 4 })
	add("Frozen", { Color = C(170, 225, 255), Material = "Ice", Reflectance = 0.75, GlossStyle = 3, Transparency = 0.2, Glow = 0.8,
		GlowColor = C(210, 240, 255), Fx = { "snow" } })
	add("SakuraStorm", { Color = C(255, 170, 200), Material = "SmoothPlastic", Reflectance = 0.45, GlossStyle = 2, Glow = 0.8,
		GlowColor = C(255, 170, 205), Fx = { "sakura" } })
	add("Cyber", { Color = C(20, 24, 40), Material = "Metal", Reflectance = 0.7, GlossStyle = 4, Glow = 1.4, GlowColor = C(0, 255, 230),
		OutlineHue = 0.5, Pulse = { 1.2, "Beat" } })
	add("Fireflies", { Color = C(20, 50, 36), Material = "SmoothPlastic", Reflectance = 0.2, Glow = 0.8, GlowColor = C(190, 255, 120),
		Fx = { "firefly" }, Pulse = { 0.35, "Flicker" } })
	add("CandyGloss", { Color = C(255, 150, 205), Material = "SmoothPlastic", Reflectance = 0.9, GlossStyle = 1,
		Grad = { a = C(255, 150, 205), b = C(255, 245, 250), axis = "Y" }, Sparkle = { 30, 0.3 } })
	add("SunsetSky", { Color = C(255, 110, 70), Material = "SmoothPlastic", Reflectance = 0.5, GlossStyle = 2, Glow = 0.8, GlowColor = C(255, 160, 90),
		Grad = { a = C(255, 110, 40), c = C(255, 90, 150), b = C(110, 60, 200), axis = "Y" } })
	add("Ocean", { Color = C(20, 130, 200), Material = "SmoothPlastic", Reflectance = 0.7, GlossStyle = 3, Glow = 0.6, GlowColor = C(80, 200, 255),
		Grad = { a = C(10, 40, 120), c = C(20, 130, 200), b = C(90, 230, 230), axis = "X", flow = 0.1 }, Fx = { "bubbles" } })

	-- 幻想
	add("Fairy", { Color = C(150, 230, 140), Material = "SmoothPlastic", Reflectance = 0.5, GlossStyle = 6, Sky = 9, Glow = 1.3, GlowColor = C(190, 255, 160), GCol2 = C(255, 240, 150), GMode = "Blend", GSpeed = 0.25,
		Grad = { a = C(120, 230, 140), b = C(255, 240, 170), axis = "Y" }, Sparkle = { 26, 0.3 }, Fx = { "firefly", "magic" }, Pulse = { 0.4, "Drift" } })
	add("MagicCircle", { Color = C(110, 60, 200), Material = "Glass", Reflectance = 0.6, Transparency = 0.25, GlossStyle = 15, Glow = 1.8, GlowColor = C(190, 120, 255), GCol2 = C(90, 200, 255), GMode = "Blend", GSpeed = 0.3,
		Pulse = { 0.7, "Breath" }, Fx = { "magic", "halo" }, OutlineCol = C(200, 140, 255), OFill = 0.15, Edge = 0.6, EdgeCol = 4 })
	add("Dragon", { Color = C(36, 70, 48), Material = "Metal", Reflectance = 0.5, GlossStyle = 14, Sky = 13, Glow = 1.2, GlowColor = C(255, 110, 40), Var = 0.25,
		Fx = { "embers", "smoke" }, FireSize = 4, Pulse = { 0.5, "Fire" }, SmokeCol = 2 })
	add("CrystalCave", { Color = C(140, 90, 230), Material = "Glass", Reflectance = 0.7, Transparency = 0.2, GlossStyle = 20, Sky = 11, Glow = 1.4, GlowColor = C(190, 140, 255),
		Sparkle = { 36, 0.35 }, Sheen = 0.5, SheenCol = 8, Edge = 0.7, EdgeCol = 4 })
	add("Phoenix", { Color = C(255, 120, 30), Material = "Neon", Glow = 2.6, Range = 18, Grad = { a = C(255, 60, 20), c = C(255, 160, 30), b = C(255, 240, 120), axis = "Y", flow = 0.25 },
		Fx = { "fire", "embers" }, FireSize = 7, Pulse = { 0.9, "Fire" }, Sparkle = { 20, 0.3 } })
	add("Unicorn", { Color = C(255, 220, 245), Material = "SmoothPlastic", Reflectance = 0.7, GlossStyle = 15, Glow = 0.6, GlowColor = C(255, 210, 245), Sheen = 0.5, SheenCol = 3, Edge = 0.4, EdgeCol = 6,
		Grad = { a = C(255, 190, 230), c = C(200, 200, 255), b = C(190, 255, 235), axis = "X", flow = 0.06 }, Sparkle = { 34, 0.3 } })
	add("Celestial", { Color = C(245, 240, 225), Material = "Marble", Reflectance = 0.5, GlossStyle = 16, Sky = 8, Glow = 1.6, GlowColor = C(255, 235, 170), Fx = { "halo", "stardust" },
		Pulse = { 0.3, "Breath" }, Sheen = 0.4, SheenCol = 2, Edge = 0.5, EdgeCol = 2 })
	-- 自然
	add("Meadow", { Color = C(110, 190, 80), Material = "Grass", Sky = 1, Var = 0.2, Fx = { "leaves" }, FxTint = C(120, 210, 80), FxMul = 0.7 })
	add("Autumn", { Color = C(235, 130, 40), Material = "Wood", Var = 0.3, Sky = 2, Grad = { a = C(255, 200, 60), c = C(235, 110, 30), b = C(160, 50, 25), axis = "Y" }, Fx = { "leaves" } })
	add("MossyRuins", { Color = C(110, 130, 100), Material = "Cobblestone", Wk = { 3, 0.8 }, Var = 0.35, Fx = { "mist" }, FxTint = C(200, 230, 200), FxMul = 0.7 })
	add("Desert", { Color = C(222, 184, 120), Material = "Sand", Sky = 10, Wk = { 6, 0.5 }, Fx = { "mist" }, FxTint = C(235, 205, 150), FxMul = 0.5 })
	add("Rainforest", { Color = C(50, 140, 70), Material = "LeafyGrass", Reflectance = 0.1, GlossStyle = 5, Sky = 9, Glow = 0.5, GlowColor = C(150, 255, 170), Fx = { "droplets", "mist" }, FxTint = C(190, 255, 200) })
	add("Volcano", { Color = C(50, 40, 40), Material = "Basalt", Grad = { a = C(40, 30, 30), c = C(160, 50, 20), b = C(255, 110, 20), axis = "Y" }, Glow = 2, GlowColor = C(255, 110, 30),
		Fx = { "fire", "embers", "smoke" }, FireSize = 4, Pulse = { 0.6, "Fire" }, Wk = { 10, 0.4 }, SmokeCol = 2 })
	-- 炎・光
	add("Campfire", { Color = C(90, 60, 40), Material = "Wood", Glow = 2.4, Range = 18, GlowColor = C(255, 150, 60), GCol2 = C(255, 200, 90), GMode = "Blend", GSpeed = 0.5, Pulse = { 1.4, "Fire" },
		Fx = { "fire", "embers", "smoke" }, FireSize = 5, Wk = { 5, 0.5 } })
	add("Torch", { Color = C(110, 70, 45), Material = "Wood", Glow = 2.2, GlowColor = C(255, 160, 60), Pulse = { 1.2, "Flicker" }, Fx = { "fire" }, FireSize = 4 })
	add("Sun", { Color = C(255, 220, 90), Material = "Neon", Glow = 3.2, Range = 24, GlowColor = C(255, 230, 140), Pulse = { 0.25, "Breath" }, Fx = { "halo" }, Sparkle = { 40, 0.4 } })
	add("Thunder", { Color = C(170, 200, 255), Material = "Neon", Glow = 3.5, Range = 26, GlowColor = C(190, 210, 255), Pulse = { 1.1, "Lightning", true }, Fx = { "electric" }, Sparkle = { 30, 0.3 }, OutlineCol = C(200, 220, 255) })
	add("Furnace", { Color = C(120, 70, 50), Material = "Metal", Reflectance = 0.2, Wk = { 5, 0.6 }, Grad = { a = C(60, 40, 40), b = C(255, 100, 30), axis = "Y" }, Glow = 2.6, GlowColor = C(255, 120, 40),
		Pulse = { 0.7, "Fire", true }, Fx = { "embers" } })
	add("NeonTube", { Color = C(255, 60, 190), Material = "Neon", Glow = 3, Range = 16, GlowColor = C(255, 80, 200), Pulse = { 0.9, "Neon" }, OutlineCol = C(255, 120, 220), OFill = 0.35, Fx = { "halo" } })
	-- 水・氷
	add("DeepSea", { Color = C(10, 90, 150), Material = "Glass", Transparency = 0.25, Reflectance = 0.6, GlossStyle = 10, Sky = 12, Glow = 1, GlowColor = C(80, 220, 255),
		Grad = { a = C(5, 20, 70), c = C(10, 90, 150), b = C(60, 210, 230), axis = "Y", flow = 0.08 }, Pulse = { 0.3, "Drift" }, Fx = { "bubbles", "droplets" } })
	add("GlacierBlue", { Color = C(170, 225, 245), Material = "Glacier", Reflectance = 0.5, GlossStyle = 3, Sky = 14, Wk = { 8, 0.6 }, Glow = 0.8, GlowColor = C(200, 240, 255), Fx = { "snow", "mist" } })
	add("RainyDay", { Color = C(70, 86, 104), Material = "Slate", Reflectance = 0.55, GlossStyle = 5, Sky = 8, Fx = { "rain", "mist" }, FxTint = C(170, 200, 230) })
	add("Coral", { Color = C(255, 140, 120), Material = "SmoothPlastic", Reflectance = 0.4, GlossStyle = 6, Sky = 12, Grad = { a = C(255, 120, 140), c = C(255, 170, 90), b = C(255, 230, 150), axis = "X" },
		Fx = { "bubbles" }, Sparkle = { 16, 0.25 }, Glow = 0.5, GlowColor = C(255, 170, 140) })
	add("Waterfall", { Color = C(170, 225, 255), Material = "Glass", Transparency = 0.15, Reflectance = 0.6, GlossStyle = 10, Grad = { a = C(255, 255, 255), c = C(170, 225, 255), b = C(60, 150, 220), axis = "Y", flow = 0.35 },
		Fx = { "mist", "droplets" } })
	-- SF
	add("DigitalRain", { Color = C(6, 20, 10), Material = "Metal", Reflectance = 0.4, GlossStyle = 4, Glow = 2, GlowColor = C(60, 255, 120), Pulse = { 2.5, "Glitch" }, Fx = { "rain" }, FxTint = C(60, 255, 120), OutlineCol = C(60, 255, 120) })
	add("Spaceship", { Color = C(150, 165, 185), Material = "Metal", Reflectance = 0.6, GlossStyle = 4, Sky = 11, Glow = 1.4, GlowColor = C(110, 190, 255), OutlineCol = C(110, 190, 255), OFill = 0.1, Sheen = 0.35, Edge = 0.6, EdgeCol = 3, Pulse = { 0.4, "Sine" } })
	add("PlasmaBall", { Color = C(130, 60, 230), Material = "Neon", Glow = 3, Range = 20, GlowColor = C(170, 110, 255), GCol2 = C(90, 200, 255), GMode = "Blend", GSpeed = 0.6, Pulse = { 1.6, "Neon" }, Fx = { "electric" } })
	add("LaserRed", { Color = C(255, 30, 40), Material = "Neon", Glow = 3, Range = 16, GlowColor = C(255, 50, 50), Pulse = { 2, "Strobe" }, Fx = { "halo" } })
	add("Stealth", { Color = C(18, 20, 24), Material = "SmoothPlastic", Reflectance = 0.2, GlossStyle = 2, Edge = 0.8, Glow = 0.5, GlowColor = C(0, 255, 200), Night = true, Pulse = { 0.2, "Drift" }, OutlineCol = C(0, 255, 200) })
	add("Android", { Color = C(240, 244, 248), Material = "CeramicTiles", Reflectance = 0.4, GlossStyle = 7, Glow = 1.2, GlowColor = C(0, 230, 255), OutlineCol = C(0, 230, 255), OFill = 0.08, Pulse = { 0.6, "Beat" }, Edge = 0.5, EdgeCol = 3 })
	-- ポップ
	add("Bubblegum", { Color = C(255, 120, 190), Material = "SmoothPlastic", Reflectance = 0.85, GlossStyle = 1, Grad = { a = C(255, 110, 190), b = C(255, 200, 230), axis = "Y" }, Sparkle = { 20, 0.3 }, Fx = { "bubbles" }, FxTint = C(255, 170, 220) })
	add("RainbowPop", { Color = C(255, 150, 200), Material = "SmoothPlastic", Reflectance = 0.8, GlossStyle = 1, Rainbow = { 0.18, 0.85, 0.6 }, Fx = { "confetti" }, Sparkle = { 30, 0.3 } })
	add("LemonSoda", { Color = C(255, 240, 90), Material = "SmoothPlastic", Transparency = 0.3, Reflectance = 0.5, GlossStyle = 5, Glow = 0.6, GlowColor = C(255, 245, 120), Fx = { "bubbles" }, FxTint = C(255, 250, 150) })
	add("PuruJelly", { Color = C(255, 100, 170), Material = "SmoothPlastic", Transparency = 0.3, Reflectance = 0.6, GlossStyle = 12, Glow = 0.8, GlowColor = C(255, 120, 190), Pulse = { 0.9, "Wobble", true, 0.5 }, Sparkle = { 10, 0.25 } })
	add("CottonCandy", { Color = C(255, 190, 230), Material = "Fabric", Reflectance = 0.1, Grad = { a = C(255, 170, 220), c = C(255, 255, 255), b = C(150, 200, 255), axis = "X", flow = 0.08 }, Fx = { "mist" }, FxTint = C(255, 200, 240), Sparkle = { 18, 0.3 } })
	add("Party", { Color = C(255, 90, 200), Material = "SmoothPlastic", Reflectance = 0.6, GlossStyle = 1, Glow = 2.6, GlowColor = C(255, 90, 200), GMode = "Rand", GSpeed = 0.8, Pulse = { 2, "Beat", true, 0.6 }, Fx = { "confetti" }, Sparkle = { 40, 0.35 } })
	-- 豪華
	add("GoldKing", { Color = C(255, 200, 60), Material = "Metal", Reflectance = 0.95, GlossStyle = 11, Glow = 0.6, GlowColor = C(255, 210, 100), Sheen = 0.5, SheenCol = 2, Edge = 0.7, EdgeCol = 2, Sparkle = { 20, 0.3 } })
	add("DiamondKing", { Color = C(225, 245, 255), Material = "Glass", Transparency = 0.15, Reflectance = 0.9, GlossStyle = 8, Sky = 14, Glow = 0.8, GlowColor = C(220, 240, 255), Sheen = 0.6, SheenCol = 3, Edge = 0.9, EdgeCol = 6, Sparkle = { 50, 0.35 } })
	add("RubyRed", { Color = C(230, 20, 60), Material = "Glass", Transparency = 0.2, Reflectance = 0.6, GlossStyle = 8, Glow = 1.4, GlowColor = C(255, 40, 80), Sparkle = { 26, 0.3 }, Sheen = 0.4, SheenCol = 7, Edge = 0.6 })
	add("EmeraldGreen", { Color = C(20, 190, 100), Material = "Glass", Transparency = 0.2, Reflectance = 0.6, GlossStyle = 8, Glow = 1.4, GlowColor = C(60, 255, 140), Sparkle = { 26, 0.3 }, Sheen = 0.4, SheenCol = 6, Edge = 0.6, EdgeCol = 5 })
	add("PlatinumMirror", { Color = C(230, 234, 240), Material = "Foil", Reflectance = 1, GlossStyle = 13, Edge = 0.8, Sheen = 0.3, SheenCol = 4 })
	add("BlackGold", { Color = C(40, 34, 20), Material = "Metal", Reflectance = 0.7, GlossStyle = 11, Grad = { a = C(15, 14, 18), c = C(60, 48, 20), b = C(255, 200, 60), axis = "X" }, Sheen = 0.5, SheenCol = 2, Edge = 0.8, EdgeCol = 2 })
	-- 夜・ダーク
	add("Moonlight", { Color = C(190, 205, 235), Material = "SmoothPlastic", Reflectance = 0.5, GlossStyle = 6, Sky = 3, Glow = 1.3, GlowColor = C(190, 215, 255), Night = true, Fx = { "halo", "mist" }, FxTint = C(190, 210, 255), Pulse = { 0.2, "Breath" } })
	add("Ghost2", { Color = C(225, 250, 240), Material = "ForceField", Transparency = 0.3, Glow = 1.4, GlowColor = C(160, 255, 210), Fx = { "mist", "firefly" }, FxTint = C(170, 255, 220), Pulse = { 0.35, "Drift" } })
	add("DarkKnight", { Color = C(24, 26, 34), Material = "Metal", Reflectance = 0.6, GlossStyle = 4, Sky = 3, Glow = 1.2, GlowColor = C(150, 90, 255), OutlineCol = C(150, 90, 255), OFill = 0.1, Edge = 0.8, EdgeCol = 3 })
	add("Haunted", { Color = C(60, 30, 80), Material = "Slate", Wk = { 10, 0.6 }, Var = 0.3, Glow = 1.5, GlowColor = C(120, 255, 120), Pulse = { 0.8, "Neon" }, Fx = { "mist", "firefly" }, FxTint = C(130, 255, 150) })
	add("Shadow", { Color = C(12, 10, 16), Material = "SmoothPlastic", Reflectance = 0.3, GlossStyle = 11, Sky = 3, Glow = 1, GlowColor = C(255, 40, 80), Pulse = { 0.25, "Breath" }, Fx = { "mist" }, FxTint = C(90, 40, 110) })
	-- 季節・イベント
	add("Christmas", { Color = C(200, 30, 40), Material = "SmoothPlastic", Reflectance = 0.6, GlossStyle = 1, Grad = { a = C(200, 30, 40), c = C(255, 255, 255), b = C(30, 140, 70), axis = "X", stripes = 6 },
		Glow = 1, GlowColor = C(255, 230, 170), Fx = { "snow" }, Sparkle = { 30, 0.3 } })
	add("Halloween", { Color = C(255, 120, 20), Material = "SmoothPlastic", Reflectance = 0.3, Grad = { a = C(255, 120, 20), b = C(90, 30, 140), axis = "Y" }, Glow = 2, GlowColor = C(255, 130, 30),
		Pulse = { 0.9, "Flicker" }, Fx = { "mist", "firefly" }, FxTint = C(255, 150, 50) })
	add("Festival", { Color = C(210, 40, 40), Material = "Fabric", Glow = 2.2, GlowColor = C(255, 170, 80), Pulse = { 1, "Flicker" }, Sparkle = { 22, 0.3 }, Fx = { "embers" } })
	add("NewYear", { Color = C(190, 20, 30), Material = "Metal", Reflectance = 0.5, GlossStyle = 11, Grad = { a = C(190, 20, 30), b = C(255, 200, 60), axis = "Y" }, Sheen = 0.4, SheenCol = 2, Fx = { "confetti" }, ConfCol = 2, Sparkle = { 30, 0.3 } })
	add("Valentine", { Color = C(255, 100, 150), Material = "SmoothPlastic", Reflectance = 0.6, GlossStyle = 7, Glow = 1.4, GlowColor = C(255, 90, 150), Pulse = { 1.1, "Beat", true }, Sparkle = { 26, 0.3 }, Fx = { "sakura" }, FxTint = C(255, 120, 170) })

	-- 基本のプリセット (追加)
	basic("Copper", "Metal", 200, 112, 72, 0.4)
	basic("Bronze", "Metal", 176, 122, 62, 0.35)
	basic("Steel", "Metal", 130, 140, 156, 0.45)
	basic("Pearl", "SmoothPlastic", 246, 240, 236, 0.35)
	basic("Emerald", "Glass", 30, 190, 110, 0.2, 0.3)
	basic("Ruby", "Glass", 224, 30, 64, 0.2, 0.3)
	basic("Sapphire", "Glass", 40, 80, 230, 0.2, 0.3)
	basic("Amethyst", "Glass", 154, 72, 226, 0.2, 0.3)
	basic("Topaz", "Glass", 255, 192, 52, 0.2, 0.3)
	basic("Mint", "SmoothPlastic", 150, 240, 200, 0.1)
	basic("Peach", "SmoothPlastic", 255, 190, 160, 0.1)
	basic("Lavender", "SmoothPlastic", 190, 170, 240, 0.1)
	basic("Cocoa", "SmoothPlastic", 110, 70, 50, 0.05)
	basic("Midnight", "SmoothPlastic", 20, 24, 60, 0.2, 0, 0.3)
	basic("Coral2", "SmoothPlastic", 255, 120, 120, 0.1)
	basic("Lemon", "SmoothPlastic", 255, 236, 80, 0.1)
	basic("SkyBlue", "SmoothPlastic", 130, 200, 255, 0.1)
	basic("NeonPurple", "Neon", 170, 90, 255, 0, 0, 2)
	basic("NeonOrange", "Neon", 255, 140, 40, 0, 0, 2)
	basic("NeonRed", "Neon", 255, 50, 60, 0, 0, 2)
	basic("NeonYellow", "Neon", 255, 240, 70, 0, 0, 2)
	basic("NeonWhite", "Neon", 245, 250, 255, 0, 0, 1.8)
	basic("Sunflower", "Neon", 255, 210, 40, 0, 0, 1.5)
end

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local ANIM_TAG = "PalletStudioAnim"   -- 動きのある板に付ける目印 (この画面のアニメ担当が見つける)
local GLOW_TAG = "PalletStudioGlow"   -- 発光(光)がある板に付ける目印 (速く動く板の光を、この画面で見守る担当が見つける)

local orig = setmetatable({}, { __mode = "k" })
local stateOf = setmetatable({}, { __mode = "k" })

-- ===== 板の「元の姿」の見本 =====
-- 板を最初にさわる直前の姿を、1つだけ控えておく (見た目に関係ない物は外す)。プレビューが「ふつうの板」を見せるのに使う。
-- サーバーで動いている時は ReplicatedStorage に置く (各自の画面から読めるように)。この画面だけで動いている時は、この中に持つ。
local TPL_NAME = "PalletStudioTemplate"
local tplRef = nil   -- nil = まだ / false = 試したが出来なかった / 板 = 控えた見本
local function stripClone(model)
	local ok, c = pcall(function() return model:Clone() end)
	if not ok or not c then return nil end
	local drop = {}
	for _, d in ipairs(c:GetDescendants()) do
		if not (d:IsA("BasePart") or d:IsA("DataModelMesh") or d:IsA("SurfaceAppearance") or d:IsA("Decal") or d:IsA("Model") or d:IsA("Folder")) then
			drop[#drop + 1] = d   -- スクリプト・音・ライト・粒・拘束・GUI など、見た目に関係ない物
		end
	end
	for _, d in ipairs(drop) do pcall(function() d:Destroy() end) end
	return c
end
local function captureTemplate(model)
	if tplRef ~= nil then return end
	tplRef = false   -- 失敗しても、試すのは1回だけ
	pcall(function()
		if model:GetAttribute("PS_Preview") == true then return end   -- プレビュー用の複製は見本にしない
		local RS = game:GetService("ReplicatedStorage")
		if RS:FindFirstChild(TPL_NAME) then return end
		local c = stripClone(model)
		if not c then return end
		c.Name = TPL_NAME
		if RunService:IsServer() then c.Parent = RS end
		tplRef = c
	end)
end

local function st(model)
	local s = stateOf[model]
	if not s then
		s = {}
		stateOf[model] = s
		captureTemplate(model)   -- まだ何も変えていない今のうちに、元の姿を控える
	end
	return s
end

local function isNum(v)
	return typeof(v) == "number" and v == v and v > -math.huge and v < math.huge
end

local function partsOf(model)
	local parts = {}
	for _, p in ipairs(model:GetChildren()) do
		if p:IsA("BasePart") and p.Name ~= "Main" and p.Name ~= "SoundPart" then
			parts[#parts + 1] = p
		end
	end
	return parts
end

local function remember(p)
	if not orig[p] then orig[p] = { p.Color, p.Material, p.Reflectance, p.Transparency, p.CastShadow } end
	return orig[p]
end

local function glowHost(model)
	return model:FindFirstChild("SoundPart") or model.PrimaryPart
end

-- パーツの色を変える。「動きを止めた時にここへ戻す」ための基準色も属性に残す
local function setCol(p, c)
	p.Color = c
	p:SetAttribute("PS_Col", c)
end

local function lerpC(a, b, t)
	return Color3.new(a.R + (b.R - a.R) * t, a.G + (b.G - a.G) * t, a.B + (b.B - a.B) * t)
end

-- 経年劣化の種類 (1 = 汚れ: 下の式でくすませる)。{ 近づける色, 強さ, 高さの効き(+1=上ほど / -1=下ほど / 0=一様), 暗くする量 }
local WEATHER_KINDS = {
	false,
	{ Color3.fromRGB(160, 74, 30), 0.85, 0, 0.1 },     -- 2 さび
	{ Color3.fromRGB(66, 112, 40), 0.8, -1, 0.08 },    -- 3 こけ (下ほど濃い)
	{ Color3.fromRGB(246, 250, 255), 0.95, 1, 0 },     -- 4 雪 (上ほど濃い)
	{ Color3.fromRGB(24, 18, 14), 0.9, 0, 0 },         -- 5 焦げ
	{ Color3.fromRGB(200, 175, 130), 0.75, -1, 0.04 }, -- 6 砂ぼこり (下ほど濃い)
	{ Color3.fromRGB(70, 160, 140), 0.8, 0, 0.05 },    -- 7 緑青 (銅のさび)
	{ Color3.fromRGB(215, 235, 250), 0.85, 1, 0 },     -- 8 霜 (上ほど濃い)
	{ Color3.fromRGB(92, 68, 46), 0.85, -1, 0.1 },     -- 9 泥はね (下ほど濃い)
	{ Color3.fromRGB(34, 30, 28), 0.8, 1, 0.1 },       -- 10 すす (上ほど濃い)
	{ Color3.fromRGB(200, 196, 190), 0.7, 0, 0 },      -- 11 色あせ
	{ Color3.fromRGB(255, 215, 110), 0.6, 1, 0 },      -- 12 金粉 (上ほど濃い)
}
local WEATHER_N = #WEATHER_KINDS

-- 1枚ごとの色。色ムラ(variance)と経年劣化(weather)をここでまとめて掛ける
local function tint(s, i, c)
	local amt, wt = s.variance or 0, s.weather or 0
	if amt <= 0 and wt <= 0 then return c end
	local h, sa, v = c:ToHSV()
	if amt > 0 then
		v = v + (((i * 37) % 17) / 16 - 0.5) * amt * 0.6
	end
	local wk = wt > 0 and WEATHER_KINDS[s.wkind or 1] or false
	local d = 0.35 + 0.65 * (((i * 53 + 7) % 13) / 12)   -- 板ごとに汚れ方を変える
	if wt > 0 and not wk then
		v = v * (1 - 0.5 * wt * d)
		sa = sa * (1 - 0.4 * wt * d)
	end
	local out = Color3.fromHSV(h, math.clamp(sa, 0, 1), math.clamp(v, 0, 1))
	if wk then   -- さび / こけ / 雪 / 焦げ: 色を目的の色へ近づける (板ごとにムラ。高さに応じて濃さも変わる)
		local hw = s.wh and s.wh[i] or 0.5
		local hk = (wk[3] == 0) and 1 or (wk[3] > 0 and (0.2 + 0.8 * hw) or (0.2 + 0.8 * (1 - hw)))
		out = lerpC(out, wk[1], math.clamp(wt * d * wk[2] * hk, 0, 1))
		if wk[4] > 0 then
			local k = 1 - wk[4] * wt * d
			out = Color3.new(out.R * k, out.G * k, out.B * k)
		end
	end
	return out
end

-- 板の一部だけ別の素材にする「ツートン」: s.two = { set = {パーツ = true}, prev = {パーツ = 元の素材}, col = 色 or nil }
local function paint(model, parts, c)
	local s = st(model)
	s.base = c
	local two = s.two
	for i, p in ipairs(parts) do
		remember(p)
		local cc = c
		if two and two.col and two.set[p] then cc = two.col end
		setCol(p, tint(s, i, cc))
	end
end

-- 動き(レインボー / 明滅 / グラデーションの流れ)の設定を、板の「属性」に書く。
-- 動かすのは各自の画面側 (なめらかに動くように)。サーバーは設定を書くだけで、毎フレーム更新はしない。
local ANIM_ATTRS = { "PS_Rb", "PS_RbSpeed", "PS_RbSat", "PS_RbSpread", "PS_Pulse", "PS_PulseStyle", "PS_PulseBody", "PS_Flow",
	"PS_GA", "PS_GB", "PS_GC", "PS_GRev", "PS_GMid", "PS_GStripes", "PS_GlowB", "PS_GlowCol",
	"PS_PulseDepth", "PS_PulseWave", "PS_GMode", "PS_GlowCol2", "PS_GlowCol3", "PS_GSpeed", "PS_Night", "PS_Sheen", "PS_FId" }
local function syncAnim(model)
	local s = st(model)
	local g = s.grad
	local flow = g and (g.flow or 0) or 0
	local gm = s.gmode or "Solid"
	-- 動かすものが1つでもあれば、動かす担当(各自の画面)に見つけてもらう目印を付ける
	local on = (s.rainbow == true) or (s.pulse or 0) > 0 or flow > 0 or (s.sheen or 0) > 0 or s.night == true
		or (gm ~= "Solid" and (s.glowB or 0) > 0)
	model:SetAttribute("PS_Rb", s.rainbow == true)
	model:SetAttribute("PS_RbSpeed", s.rbSpeed or 0.15)
	model:SetAttribute("PS_RbSat", s.rbSat or 0.85)
	model:SetAttribute("PS_RbSpread", s.rbSpread or 0)
	model:SetAttribute("PS_Pulse", s.pulse or 0)
	model:SetAttribute("PS_PulseStyle", s.pulseStyle or "Sine")
	model:SetAttribute("PS_PulseBody", s.pulseBody == true)
	model:SetAttribute("PS_Flow", flow)
	model:SetAttribute("PS_GA", g and g.a or nil)
	model:SetAttribute("PS_GB", g and g.b or nil)
	model:SetAttribute("PS_GC", g and g.c or nil)
	model:SetAttribute("PS_GRev", g and g.rev or nil)
	model:SetAttribute("PS_GMid", g and g.mid or nil)
	model:SetAttribute("PS_GStripes", g and g.stripes or nil)
	model:SetAttribute("PS_FId", (g and flow > 0) and g.id or nil)   -- 流れの色の「識別番号」(変わったら、各自の画面が色の表を作り直す)
	model:SetAttribute("PS_PulseDepth", s.pdepth or 1)
	model:SetAttribute("PS_PulseWave", s.pwave or 0)
	model:SetAttribute("PS_GMode", gm)
	model:SetAttribute("PS_GlowCol2", s.gcol2)
	model:SetAttribute("PS_GlowCol3", s.gcol3)
	model:SetAttribute("PS_GSpeed", s.gspeed or 0.3)
	model:SetAttribute("PS_Night", s.night == true)
	model:SetAttribute("PS_Sheen", s.sheen or 0)
	if on then
		CollectionService:AddTag(model, ANIM_TAG)
	else
		CollectionService:RemoveTag(model, ANIM_TAG)
	end
end

-- 光の形: Point=全方向 / Down=下向きスポット / Up=上向きスポット
local LIGHT_CLASS = { Point = "PointLight", Down = "SpotLight", Up = "SpotLight" }
local function setGlow(model, color, brightness, range)
	local h = glowHost(model)
	if not h then return end
	local s = st(model)
	local l = h:FindFirstChild("SkinGlow")
	if brightness <= 0 then
		s.glowB = 0
		model:SetAttribute("PS_GlowB", 0)
		if l then l:Destroy() end
		CollectionService:RemoveTag(model, GLOW_TAG)
		syncAnim(model)   -- 光の色の動き / 夜だけ光る は、光がある間だけ動かす
		return
	end
	s.glowB = brightness
	local shape = s.lightShape or "Point"
	local cls = LIGHT_CLASS[shape]
	if l and l.ClassName ~= cls then
		l:Destroy()
		l = nil
	end
	if not l then
		l = Instance.new(cls)
		l.Name = "SkinGlow"
		l.Shadows = false
		l.Parent = h
	end
	pcall(function() l.Shadows = (s.lshadow == true) end)   -- 光が影を作る (重いので、初期はOFF)
	if cls == "SpotLight" then
		l.Face = (shape == "Up") and Enum.NormalId.Top or Enum.NormalId.Bottom
		l.Angle = s.spot or 120
	end
	l.Color = color
	l.Brightness = brightness
	l.Range = range or l.Range
	model:SetAttribute("PS_GlowB", brightness)
	model:SetAttribute("PS_GlowCol", color)
	CollectionService:AddTag(model, GLOW_TAG)   -- 速く動かした時の光のおくれを、各自の画面で見守る目印
	syncAnim(model)
end

local function setOutline(model, on, color)
	local o = model:FindFirstChild("SkinOutline")
	if not on then
		if o then o:Destroy() end
		return
	end
	if not o then
		o = Instance.new("Highlight")
		o.Name = "SkinOutline"
		o.FillTransparency = 1
		o.OutlineColor = Color3.fromRGB(56, 189, 248)
		o.OutlineTransparency = 0
		o.Parent = model
	end
	if color then o.OutlineColor = color end
	pcall(function() o.DepthMode = st(model).othru and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded end)   -- 壁の向こうでも見える縁取り
	local f = st(model).ofill or 0   -- 縁取りの内側を光らせる量 (オーラ)
	o.FillColor = o.OutlineColor
	o.FillTransparency = f > 0 and (1 - 0.7 * f) or 1
end

local function setTexture(parts, show)
	for _, p in ipairs(parts) do
		local o = remember(p)
		if not show then
			if p:IsA("MeshPart") and p.TextureID ~= "" then
				o.tex = o.tex or p.TextureID
				p.TextureID = ""
			end
			for _, c in ipairs(p:GetChildren()) do
				if c:IsA("SurfaceAppearance") or c:IsA("Texture") or c:IsA("Decal") then
					o.hold = o.hold or {}
					o.hold[#o.hold + 1] = c
					c.Parent = nil
				end
			end
		else
			if o.tex then p.TextureID = o.tex o.tex = nil end
			if o.hold then
				for _, c in ipairs(o.hold) do c.Parent = p end
				o.hold = nil
			end
		end
	end
end

-- ツートンを解除する: 別の素材にしていた部分を元の素材に戻す。recolor=true なら、色も板の基準色へ戻す
local function twoOff(model, parts, recolor)
	local s = st(model)
	local two = s.two
	if not two then return end
	s.two = nil
	local back = {}
	for i, p in ipairs(parts) do
		if two.set[p] then
			local pm = two.prev[p]
			if pm then p.Material = pm end
			back[#back + 1] = p
			if recolor then
				local c = s.base or (orig[p] and orig[p][1])
				if c then setCol(p, tint(s, i, c)) end
			end
		end
	end
	if s.texUser ~= false then setTexture(back, true) end   -- 板全体の木目を外していなければ、この部分の木目も戻す
end

---------------------------------------------------------------------
-- 反射(ツヤ) / グラデーション / ネオン / 明滅 / 効果
---------------------------------------------------------------------
local SK = {}
SK.stripClone = stripClone   -- (a2_base) 見た目に関係ない物を外した複製
function SK.template()       -- 控えておいた「元の姿」の板 (無ければ nil)
	if tplRef then return tplRef end
	local ok, t = pcall(function() return game:GetService("ReplicatedStorage"):FindFirstChild(TPL_NAME) end)
	return ok and t or nil
end
-- 控えがまだ無い時に、まだ何もさわっていない板から、今のうちに控える (さわったことのある板からは控えない)
function SK.capture(model)
	if SK.template() then return SK.template() end
	if typeof(model) == "Instance" and model.Parent and stateOf[model] == nil then captureTemplate(model) end
	return SK.template()
end
do
	local AXIS = { X = 1, Y = 2, Z = 3 }
	local function comp(v, ax) return ax == 1 and v.X or (ax == 2 and v.Y or v.Z) end
	local function mix(a, b, t)   -- 暗く沈まないよう、光の強さ(リニア)の空間で混ぜる
		local function m(x, y) return (x ^ 2.2 * (1 - t) + y ^ 2.2 * t) ^ (1 / 2.2) end
		return Color3.new(m(a.R, b.R), m(a.G, b.G), m(a.B, b.B))
	end
	-- 2色 (cfg.c があれば3色: 真ん中の色が mid の位置に来る)。t は 0〜1
	local function gradAt(cfg, t)
		t = math.clamp(t, 0, 1)
		if cfg.rev then t = 1 - t end
		if cfg.stripes > 1 then
			local k = math.min(math.floor(t * cfg.stripes), cfg.stripes - 1)
			if cfg.c then
				local m = k % 3
				return (m == 0 and cfg.a) or (m == 1 and cfg.c) or cfg.b
			end
			return (k % 2 == 0) and cfg.a or cfg.b
		end
		if cfg.c then
			if t <= cfg.mid then return mix(cfg.a, cfg.c, t / cfg.mid) end
			return mix(cfg.c, cfg.b, (t - cfg.mid) / (1 - cfg.mid))
		end
		return mix(cfg.a, cfg.b, t ^ (math.log(0.5) / math.log(cfg.mid)))   -- mid の位置でちょうど半分の色になる
	end
	SK.gradAt = gradAt

	-- ===== 流れるグラデーション用の「ぐるっと回るパレット」 =====
	-- A→C→B→A… とつなぎ目なく回る (Cが無ければ A→B→A)。区間ごとにゆるやかに混ぜるので、色の変わり目も角が立たない。
	-- x は 0〜1 で1周。rev なら逆まわり。
	local function ease(x) return x * x * (3 - 2 * x) end
	local function cycAt(cfg, x)
		x = x % 1
		if cfg.rev then x = 1 - x end
		local a, b, c = cfg.a, cfg.b, cfg.c
		if c then
			local pc, pb = cfg.mid * (2 / 3), 2 / 3   -- C の位置は「中間の位置」で動く
			if x < pc then return mix(a, c, ease(x / pc)) end
			if x < pb then return mix(c, b, ease((x - pc) / (pb - pc))) end
			return mix(b, a, ease((x - pb) / (1 - pb)))
		end
		local pb = cfg.mid
		if x < pb then return mix(a, b, ease(x / pb)) end
		return mix(b, a, ease((x - pb) / (1 - pb)))
	end
	SK.cycAt = cycAt
	-- 1周ぶんを先に256個の色にしておく (毎フレームの色は、ここから選んで混ぜるだけ。重い計算をしない)
	local LUTN = 256
	function SK.cycLUT(cfg)
		local lut = {}
		for i = 0, LUTN - 1 do lut[i + 1] = cycAt(cfg, i / LUTN) end
		lut[LUTN + 1] = lut[1]
		lut[LUTN + 2] = lut[1]   -- (x が -1e-17 のような時、x % 1 が 1.0 ちょうどになることがあるので、もう1つ余分に)
		-- 色の変わり目 (A・C・B がちょうど出る位置とその色)。面の色の並びにここへ必ず点を打つ (打たないと、流れるたびに頂点の色が丸まって、鮮やかさが脈打つ)
		local kn
		if cfg.c then
			kn = { { 0, cfg.a }, { cfg.mid * (2 / 3), cfg.c }, { 2 / 3, cfg.b } }
		else
			kn = { { 0, cfg.a }, { cfg.mid, cfg.b } }
		end
		if cfg.rev then
			for _, k in ipairs(kn) do k[1] = (1 - k[1]) % 1 end
		end
		lut.knots = kn
		return lut
	end
	-- 位置 x (0〜1で1周) の色。となりの2色をなめらかに混ぜるので、遅い流れでも階段にならない
	function SK.lutAt(lut, x)
		local f = (x % 1) * LUTN
		if f ~= f then f = 0 end
		local i = math.floor(f)
		local k = f - i
		local c1, c2 = lut[i + 1], lut[i + 2]
		return Color3.new(c1.R + (c2.R - c1.R) * k, c1.G + (c2.G - c1.G) * k, c1.B + (c2.B - c1.B) * k)
	end
	-- 1つの面に等間隔で打つ点の数 (面が周期の何割を占めるかで決める。多いほど滑らか。最大14。このほか、色の変わり目(A・C・Bの位置)にも点を足す)
	function SK.flowKeys(ts)
		return math.clamp(math.ceil(math.abs(ts) * 12) + 4, 5, 14)
	end
	-- 向き(角度, 度)から、板の座標系での単位ベクトル。上から見て斜めも含めて、どの向きにも流せる
	function SK.flowVec(ang)
		local r = math.rad(ang or 0)
		return Vector3.new(math.cos(r), 0, math.sin(r))
	end
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end

	-- 流れの色。stripes があれば くっきり帯 (境目で急に切り替わる)、なければ ぐるっと回るなめらかなパレット (lut)
	function SK.flowCol(cfg, lut, x)
		if cfg.stripes > 1 then
			x = x % 1
			if cfg.rev then x = 1 - x end
			local k = math.min(math.floor(x * cfg.stripes), cfg.stripes - 1)
			if cfg.c then
				local m = k % 3
				return (m == 0 and cfg.a) or (m == 1 and cfg.c) or cfg.b
			end
			return (k % 2 == 0) and cfg.a or cfg.b
		end
		if lut then return SK.lutAt(lut, x) end
		return cycAt(cfg, x)
	end
	-- 1つの面の色の並び (ColorSequence)。面の中の位置 u(0〜1) は、板全体の位置 tc + (u-0.5)*ts にあたる。phase は、流れが進んだ量 (1 = 1周)
	-- なめらかな時は点を多めに打ち、くっきり帯の時は境目の前後に点を打つ。ts=0 (この向きでは色が変わらない面) は1色
	-- (毎フレーム・面ごとに呼ばれるので、作業用の表は使い回して、ごみを出さない)
	local KU, KC = {}, {}   -- 作業用: 点の位置 / 色 (cnt 個だけ有効)
	function SK.flowSeq(cfg, lut, tc, ts, phase)
		if ts < 0.004 then
			return ColorSequence.new(SK.flowCol(cfg, lut, tc - phase))
		end
		local keys = {}
		if cfg.stripes > 1 then
			local n = cfg.stripes
			local x0, x1 = tc - 0.5 * ts - phase, tc + 0.5 * ts - phase
			keys[1] = ColorSequenceKeypoint.new(0, SK.flowCol(cfg, lut, x0 + 1e-5))
			for m = math.ceil(x0 * n), math.floor(x1 * n) do
				local u = (m / n - x0) / ts
				if u > 0.004 and u < 0.996 and #keys < 18 then
					keys[#keys + 1] = ColorSequenceKeypoint.new(u - 0.002, SK.flowCol(cfg, lut, m / n - 1e-5))
					keys[#keys + 1] = ColorSequenceKeypoint.new(u + 0.002, SK.flowCol(cfg, lut, m / n + 1e-5))
				end
			end
			keys[#keys + 1] = ColorSequenceKeypoint.new(1, SK.flowCol(cfg, lut, x1 - 1e-5))
		else
			local n = SK.flowKeys(ts)
			local x0 = tc - 0.5 * ts - phase   -- 面の左(上)はしの、パレット上の位置
			local cnt = 0                      -- (色の変わり目は、色が分かっているのでそのまま入れる)
			local kn = lut and lut.knots
			if kn then
				for q = 1, #kn do
					local k = kn[q]
					for j = math.floor(x0 - k[1]), math.ceil(x0 + ts - k[1]) do
						local u = (k[1] + j - x0) / ts
						if u > 0.003 and u < 0.997 then
							cnt = cnt + 1
							KU[cnt], KC[cnt] = u, k[2]
						end
					end
				end
			end
			local nk = cnt
			KU[cnt + 1], KC[cnt + 1] = 0, SK.flowCol(cfg, lut, x0)
			KU[cnt + 2], KC[cnt + 2] = 1, SK.flowCol(cfg, lut, x0 + ts)
			cnt = cnt + 2
			for i = 1, n - 2 do
				local u = i / (n - 1)
				local near = false
				for q = 1, nk do
					if math.abs(KU[q] - u) < 0.012 then near = true break end
				end
				if not near then
					cnt = cnt + 1
					KU[cnt], KC[cnt] = u, SK.flowCol(cfg, lut, x0 + u * ts)
				end
			end
			-- 位置の小さい順に並べる (最大でも20個ほどで、ほぼ順番に並んでいるので、挿入ソートがいちばん軽い)
			for i = 2, cnt do
				local u, c = KU[i], KC[i]
				local j = i - 1
				while j >= 1 and KU[j] > u do
					KU[j + 1], KC[j + 1] = KU[j], KC[j]
					j = j - 1
				end
				KU[j + 1], KC[j + 1] = u, c
			end
			local last = -1
			for i = 1, cnt do
				if KU[i] > last + 1e-4 and #keys < 20 then
					keys[#keys + 1] = ColorSequenceKeypoint.new(KU[i], KC[i])
					last = KU[i]
				end
			end
			if keys[#keys].Time < 1 then keys[#keys] = ColorSequenceKeypoint.new(1, keys[#keys].Value) end
		end
		return ColorSequence.new(keys)
	end
	-- 「色を流す」を選んだ時に1回だけ決める向き (度)。7割は斜め寄り、3割は完全にランダム。途中で変わることはない
	local function pickFlowAngle()
		if math.random() < 0.7 then
			return (45 + 90 * math.random(0, 3) + math.random(-26, 26)) % 360
		end
		return math.random() * 360
	end
	SK.pickFlowAngle = pickFlowAngle
	-- 流れの進み具合 (1 = 1周)。サーバー時刻で決まるので、見ている人どうしでそろう
	function SK.flowPhase(speed)
		local ok, t = pcall(function() return workspace:GetServerTimeNow() end)
		if not ok or type(t) ~= "number" then t = os.clock() end
		return (t * speed) % 1
	end

	-- 面ごとの GUI の向き (外から見て 右 / 上 が、パーツのどの向きか)
	local FACES = {
		{ "Front", Vector3.new(-1, 0, 0), Vector3.new(0, 1, 0) },
		{ "Back", Vector3.new(1, 0, 0), Vector3.new(0, 1, 0) },
		{ "Left", Vector3.new(0, 0, 1), Vector3.new(0, 1, 0) },
		{ "Right", Vector3.new(0, 0, -1), Vector3.new(0, 1, 0) },
		{ "Top", Vector3.new(0, 0, -1), Vector3.new(-1, 0, 0) },
	}
	-- 作る順番: 上 → 前後 → 左右。上から見ることが多いので、見える所から先に出来上がる
	local FORDER = { FACES[5], FACES[1], FACES[2], FACES[3], FACES[4] }
	SK.FACES = FACES   -- (プレビューが、面の向きを同じ決まりで読むため)

	-- 板全体を軸 ax に沿って 0〜1 に見たとき、各パーツが占める範囲 (ta〜tb)
	local function axisInfo(model, parts, ax)
		local pv = model:GetPivot()
		local ex, lo, hi = {}, math.huge, -math.huge
		for i, p in ipairs(parts) do
			local rel = pv:ToObjectSpace(p.CFrame)
			local sz = p.Size
			local h = 0.5 * (math.abs(comp(rel.RightVector, ax)) * sz.X + math.abs(comp(rel.UpVector, ax)) * sz.Y + math.abs(comp(rel.LookVector, ax)) * sz.Z)
			local c = comp(rel.Position, ax)
			ex[i] = { rel = rel, c = c, h = h }
			if c - h < lo then lo = c - h end
			if c + h > hi then hi = c + h end
		end
		local span = hi - lo
		for _, e in ipairs(ex) do
			if span > 1e-3 then
				e.ta, e.tb = (e.c - e.h - lo) / span, (e.c + e.h - lo) / span
			else
				e.ta, e.tb = 0.5, 0.5
			end
		end
		return ex, span
	end
	-- 面 f の「左(上)→右(下)」が軸のどこからどこまでか。軸に沿わない面は nil
	local function faceWindow(e, f, ax, topFlip)
		local fr, fu = f[2], f[3]
		if f[1] == "Top" and topFlip then fr, fu = -fr, -fu end   -- 上面だけ向きが逆に見える時の保険
		local dr = comp(e.rel:VectorToWorldSpace(fr), ax)
		local du = comp(e.rel:VectorToWorldSpace(fu), ax)
		if math.abs(dr) > 0.9 then
			if dr > 0 then return e.ta, e.tb, false end
			return e.tb, e.ta, false
		elseif math.abs(du) > 0.9 then
			if du > 0 then return e.tb, e.ta, true end
			return e.ta, e.tb, true
		end
		return nil
	end

	-- ----- 斜めの向き用 (axisInfo / faceWindow の「好きな向き」版) -----
	local function dot(a, b) return a.X * b.X + a.Y * b.Y + a.Z * b.Z end
	-- 板全体を向き D (板の座標系の単位ベクトル) に沿って 0〜1 に見たとき、各パーツが占める範囲 ta〜tb。lo/hi は板の端
	local function dirInfo(model, parts, D)
		local pv = model:GetPivot()
		local ex, lo, hi = {}, math.huge, -math.huge
		for i, p in ipairs(parts) do
			local rel = pv:ToObjectSpace(p.CFrame)
			local sz = p.Size
			local h = 0.5 * (math.abs(dot(D, rel.RightVector)) * sz.X + math.abs(dot(D, rel.UpVector)) * sz.Y + math.abs(dot(D, rel.LookVector)) * sz.Z)
			local c = dot(D, rel.Position)
			ex[i] = { rel = rel, c = c, h = h }
			if c - h < lo then lo = c - h end
			if c + h > hi then hi = c + h end
		end
		local span = hi - lo
		for _, e in ipairs(ex) do
			if span > 1e-3 then
				e.ta, e.tb = (e.c - e.h - lo) / span, (e.c + e.h - lo) / span
			else
				e.ta, e.tb = 0.5, 0.5
			end
		end
		return ex, span, lo
	end
	-- 面 f (パーツ p) の上で、向き D の「位置」がどう変わるか。
	-- 戻り値: 角度(度。UIGradient.Rotation) / 面の真ん中の位置 tc / 面のはしからはしまでで変わる量 ts (どれも板全体=1 の単位)。向きが面と直角なら ts=0
	local function faceDir(e, f, p, D, span, lo, topFlip)
		local fr, fu = f[2], f[3]
		if f[1] == "Top" and topFlip then fr, fu = -fr, -fu end   -- 上面だけ向きが逆に見える時の保険 (axisInfo版と同じ)
		local z = p.Size
		local w = math.abs(fr.X) * z.X + math.abs(fr.Y) * z.Y + math.abs(fr.Z) * z.Z
		local h = math.abs(fu.X) * z.X + math.abs(fu.Y) * z.Y + math.abs(fu.Z) * z.Z
		local R = e.rel:VectorToWorldSpace(fr)
		local U = e.rel:VectorToWorldSpace(fu)
		local a, b = dot(D, R), dot(D, U)
		-- 面の外向きの向き = 右 × 上。面の中心は、パーツの中心から厚みの半分だけ外へ
		local n = Vector3.new(fr.Y * fu.Z - fr.Z * fu.Y, fr.Z * fu.X - fr.X * fu.Z, fr.X * fu.Y - fr.Y * fu.X)
		local half = 0.5 * (math.abs(n.X) * z.X + math.abs(n.Y) * z.Y + math.abs(n.Z) * z.Z)
		local tc = (e.c + dot(D, e.rel:VectorToWorldSpace(n)) * half - lo) / span
		local len = math.sqrt(a * a + b * b)
		if len < 0.03 then return 0, tc, 0 end
		local ang = math.deg(atan2(-b, a))   -- 画面は下が +y なので、上向き成分(b)は符号を反転
		local rad = math.rad(ang)
		local ext = w * math.abs(math.cos(rad)) + h * math.abs(math.sin(rad))
		return ang, tc, len * ext / span
	end

	-- ===== 反射 / ツヤ =====
	-- 板の素材やテクスチャには一切さわらない。
	--  (1) Part.Reflectance をそのまま変える (空を映す。プラスチック/つるつる/ガラスで特によく見える)
	--  (2) 面の上に「光の帯(ハイライト)」と「空の映り込み」を薄く重ねる → どの素材でも、100%でツルツルテカテカに見える
	local GLOSS_STYLES = {
		{ bands = { { 0.26, 0.10, 0.95 }, { 0.43, 0.03, 0.90 }, { 0.70, 0.17, 0.42 } }, sky = 0.38 },                                 -- 1 くっきり(鏡) ← 標準
		{ bands = { { 0.30, 0.20, 0.60 }, { 0.62, 0.09, 0.32 } }, sky = 0.26 },                                                       -- 2 やわらか
		{ bands = { { 0.18, 0.035, 0.90 }, { 0.24, 0.014, 0.95 }, { 0.60, 0.05, 0.55 }, { 0.66, 0.02, 0.6 } }, sky = 0.2 },            -- 3 ガラス
		{ bands = { { 0.10, 0.11, 0.55 }, { 0.30, 0.11, 0.55 }, { 0.50, 0.11, 0.55 }, { 0.70, 0.11, 0.55 }, { 0.90, 0.11, 0.55 } }, sky = 0.28 }, -- 4 メタル
		{ bands = { { 0.16, 0.05, 0.92 }, { 0.30, 0.025, 0.8 }, { 0.50, 0.07, 0.72 }, { 0.72, 0.03, 0.88 }, { 0.88, 0.05, 0.6 } }, sky = 0.5 },    -- 5 ウェット (濡れたように、小さな光がたくさん)
		{ bands = { { 0.20, 0.17, 0.5 }, { 0.54, 0.2, 0.46 }, { 0.86, 0.15, 0.5 } }, sky = 0.3, irid = 1.7 },                                      -- 6 パール (虹色のやさしい光沢)
		{ bands = { { 0.30, 0.012, 1 }, { 0.345, 0.05, 0.34 }, { 0.72, 0.015, 0.92 } }, sky = 0.12 },                                               -- 7 ニス (細くて鋭い光 + うすい映り込み)
		{ bands = { { 0.14, 0.07, 0.95 }, { 0.32, 0.045, 0.7 }, { 0.5, 0.09, 0.95 }, { 0.68, 0.045, 0.7 }, { 0.86, 0.07, 0.95 } }, sky = 0.22, irid = 0.9 }, -- 8 ダイヤ (虹色にきらめく面)
	}
	-- 9〜20: 細い帯をたくさん並べる型は thin = true (帯1本につき点を3つだけ使う。20点の上限の中で、帯を6本まで置ける)
	for _, st_ in ipairs({
		{ bands = { { 0.08, 0.04, 0.4 }, { 0.2, 0.04, 0.35 }, { 0.34, 0.04, 0.45 }, { 0.5, 0.04, 0.35 }, { 0.66, 0.04, 0.45 }, { 0.82, 0.04, 0.35 } }, sky = 0.2, thin = true },    -- 9 ブラッシュ (ヘアライン)
		{ bands = { { 0.18, 0.12, 0.5 }, { 0.5, 0.2, 0.36 }, { 0.82, 0.12, 0.55 } }, sky = 0.58 },                                                                           -- 10 水面 (やわらかな波)
		{ bands = { { 0.28, 0.02, 1 }, { 0.3, 0.2, 0.3 } }, sky = 0.15 },                                                                                                    -- 11 漆 (するどい1本 + 広いつや)
		{ bands = { { 0.35, 0.3, 0.55 }, { 0.78, 0.14, 0.3 } }, sky = 0.36 },                                                                                                -- 12 琥珀 (あめ色の、とろんとしたツヤ)
		{ bands = { { 0.2, 0.05, 1 }, { 0.8, 0.05, 1 } }, sky = 0.1 },                                                                                                       -- 13 蛍光灯 (2本の長い光)
		{ bands = { { 0.07, 0.016, 0.9 }, { 0.2, 0.014, 0.8 }, { 0.36, 0.018, 0.95 }, { 0.52, 0.014, 0.75 }, { 0.68, 0.016, 0.9 }, { 0.86, 0.016, 0.85 } }, sky = 0.26, irid = 0.6, thin = true }, -- 14 スパークル (小さな光がちらばる)
		{ bands = { { 0.2, 0.2, 0.55 }, { 0.62, 0.22, 0.5 } }, sky = 0.35, irid = 3.2 },                                                                                     -- 15 マジョーラ (角度で色がかわる)
		{ bands = { { 0.5, 0.45, 0.4 } }, sky = 0.3 },                                                                                                                       -- 16 サテン (広くてやさしい光沢)
		{ bands = { { 0.125, 0.07, 0.75 }, { 0.375, 0.07, 0.75 }, { 0.625, 0.07, 0.75 }, { 0.875, 0.07, 0.75 } }, sky = 0.2, thin = true },                                    -- 17 しま (はっきりした縞)
		{ bands = { { 0.4, 0.018, 1 }, { 0.47, 0.018, 1 } }, sky = 0.18 },                                                                                                   -- 18 ダブルライン (細い2本)
		{ bands = { { 0.5, 0.3, 0.9 } }, sky = 0.4 },                                                                                                                        -- 19 ドーム (まるいツヤ)
		{ bands = { { 0.12, 0.012, 0.9 }, { 0.27, 0.01, 0.7 }, { 0.41, 0.013, 0.95 }, { 0.54, 0.01, 0.6 }, { 0.68, 0.012, 0.9 }, { 0.82, 0.01, 0.7 }, { 0.94, 0.013, 0.85 } }, sky = 0.3, irid = 0.3, thin = true }, -- 20 ひび氷
	}) do
		GLOSS_STYLES[#GLOSS_STYLES + 1] = st_
	end
	SK.GLOSS_STYLES = #GLOSS_STYLES
	-- 映り込む空 (環境)。sky=空の色 / hi=光の帯の色 / a=映り込みの濃さの倍率
	local SKIES = {
		{ sky = Color3.fromRGB(205, 228, 255), hi = Color3.new(1, 1, 1), a = 1 },                 -- 1 昼の空
		{ sky = Color3.fromRGB(255, 186, 140), hi = Color3.fromRGB(255, 236, 205), a = 1.15 },    -- 2 夕焼け
		{ sky = Color3.fromRGB(70, 92, 196), hi = Color3.fromRGB(205, 220, 255), a = 1.3 },       -- 3 夜
		{ sky = Color3.fromRGB(255, 96, 214), hi = Color3.fromRGB(255, 214, 250), a = 1.15 },     -- 4 ネオン
		{ sky = Color3.fromRGB(86, 236, 192), hi = Color3.fromRGB(218, 255, 240), a = 1.15 },     -- 5 オーロラ
		{ sky = Color3.new(1, 1, 1), hi = Color3.new(1, 1, 1), a = 0.7 },                         -- 6 スタジオ (白)
	}
	for _, sk_ in ipairs({
		{ sky = Color3.fromRGB(250, 214, 190), hi = Color3.fromRGB(255, 245, 225), a = 1.05 },    -- 7 朝焼け
		{ sky = Color3.fromRGB(190, 198, 210), hi = Color3.fromRGB(240, 244, 250), a = 0.85 },    -- 8 くもり
		{ sky = Color3.fromRGB(120, 190, 130), hi = Color3.fromRGB(230, 255, 225), a = 1 },       -- 9 森
		{ sky = Color3.fromRGB(255, 214, 140), hi = Color3.fromRGB(255, 246, 210), a = 1.1 },     -- 10 砂漠
		{ sky = Color3.fromRGB(40, 30, 90), hi = Color3.fromRGB(200, 190, 255), a = 1.4 },        -- 11 宇宙
		{ sky = Color3.fromRGB(80, 200, 230), hi = Color3.fromRGB(225, 250, 255), a = 1.1 },      -- 12 海
		{ sky = Color3.fromRGB(255, 90, 40), hi = Color3.fromRGB(255, 200, 120), a = 1.2 },       -- 13 火山
		{ sky = Color3.fromRGB(225, 240, 255), hi = Color3.fromRGB(255, 255, 255), a = 0.95 },    -- 14 雪原
	}) do
		SKIES[#SKIES + 1] = sk_
	end
	SK.SKIES = #SKIES
	local function bandAlpha(bands, t)
		local a = 0
		for _, b in ipairs(bands) do
			local d = math.abs(t - b[1]) / b[2]
			if d < 1 then
				local k = 1 - d
				k = k * k * (3 - 2 * k)
				a = 1 - (1 - a) * (1 - b[3] * k)
			end
		end
		return a
	end
	local function glossK(v) return math.clamp((v - 0.12) / 0.88, 0, 1) ^ 0.85 end
	SK.glossK = glossK

	-- 光の帯の「点を打つ位置」(0〜1)。帯のふちと真ん中に点を置く。20点を超えたら、間を1つおきに間引く
	local function bandKeys(style, t0, t1)
		local us = { 0, 1 }
		if math.abs(t1 - t0) > 1e-6 then
			for _, b in ipairs(style.bands) do
				for _, d in ipairs(style.thin and { -1, 0, 1 } or { -1, -0.5, 0, 0.5, 1 }) do
					local u = (b[1] + d * b[2] - t0) / (t1 - t0)
					if u > 0.003 and u < 0.997 then us[#us + 1] = u end
				end
			end
		end
		table.sort(us)
		local keys, last = {}, -1
		for _, u in ipairs(us) do
			if u > last + 1e-4 then
				keys[#keys + 1] = u
				last = u
			end
		end
		while #keys > 20 do
			local nk = {}
			for i, u in ipairs(keys) do
				if i == 1 or i == #keys or i % 2 == 1 then nk[#nk + 1] = u end
			end
			keys = nk
		end
		return keys
	end

	-- ツヤの層は1枚だけ: 「空の映り込み」の上に「光の帯」を重ねた結果を、色と透明度の1本ずつにまとめる。
	-- (同じ見た目を、Frame と UIGradient 各1個で出せるので、2枚重ねるより軽い)
	-- env = 映り込む空 (SKIES の1つ)。style.irid があるスタイルは、帯が虹色にうつろう
	local function glossSeqs(style, k, t0, t1, top, env)
		local sky, hi = env.sky, env.hi
		local sa = math.min(0.95, style.sky * env.a * k * (top and 0.8 or 0.5))   -- 空の映り込みの濃さ (上の面は一様に少し濃く)
		local cks, nks = {}, {}
		for _, u in ipairs(bandKeys(style, t0, t1)) do
			local tt = t0 + (t1 - t0) * u
			local b = bandAlpha(style.bands, tt) * k   -- 光の帯の濃さ
			local a = 1 - (1 - b) * (1 - sa)           -- 2つを重ねた全体の濃さ
			local col = Color3.new(1, 1, 1)
			if a > 1e-4 then
				local wb, ws = b / a, (1 - b) * sa / a   -- 帯の色と空色の割合 (足すと1)
				local hc = hi
				if style.irid then
					local ic = Color3.fromHSV((tt * style.irid) % 1, 0.5, 1)
					hc = Color3.new((hi.R + ic.R) / 2, (hi.G + ic.G) / 2, (hi.B + ic.B) / 2)
				end
				col = Color3.new(wb * hc.R + ws * sky.R, wb * hc.G + ws * sky.G, wb * hc.B + ws * sky.B)
			end
			cks[#cks + 1] = ColorSequenceKeypoint.new(u, col)
			nks[#nks + 1] = NumberSequenceKeypoint.new(u, 1 - a)
		end
		return ColorSequence.new(cks), NumberSequence.new(nks)
	end

	-- 光が走る帯 (Sheen) と、角のハイライト (Edge) の見た目
	-- 帯は真ん中だけ不透明で、ふちはなめらかに消える。動かすのは各自の画面(アニメ担当)で、ここでは「画面の外」に置いておく
	local SHEEN_TILT = 24
	local SHEEN_HIDE = -1.3
	SK.SHEEN_COLS = 8
	local function sheenSeqs(id)
		local nks = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.33, 1), NumberSequenceKeypoint.new(0.44, 0.55),
			NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(0.56, 0.55), NumberSequenceKeypoint.new(0.67, 1),
			NumberSequenceKeypoint.new(1, 1),
		})
		local cs
		if id == 2 then
			cs = ColorSequence.new(Color3.fromRGB(255, 224, 140))
		elseif id == 3 then
			cs = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 120, 220)),
				ColorSequenceKeypoint.new(0.42, Color3.fromRGB(120, 205, 255)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(0.58, Color3.fromRGB(255, 236, 120)), ColorSequenceKeypoint.new(0.67, Color3.fromRGB(150, 255, 170)),
				ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
			})
		elseif id >= 4 and id <= 8 then   -- 4 青 / 5 ピンク / 6 緑 / 7 赤 / 8 紫
			local sc = ({ Color3.fromRGB(150, 205, 255), Color3.fromRGB(255, 170, 215), Color3.fromRGB(160, 255, 190), Color3.fromRGB(255, 130, 130), Color3.fromRGB(205, 160, 255) })[id - 3]
			cs = ColorSequence.new(sc)
		else
			cs = ColorSequence.new(Color3.new(1, 1, 1))
		end
		return cs, nks
	end
	local function edgeCol(a, b, c, d)
		return ColorSequence.new({ ColorSequenceKeypoint.new(0, a), ColorSequenceKeypoint.new(0.4, b), ColorSequenceKeypoint.new(0.6, c), ColorSequenceKeypoint.new(1, d) })
	end
	local EDGE_COLS = {
		edgeCol(Color3.new(1, 1, 1), Color3.fromRGB(236, 241, 255), Color3.fromRGB(150, 154, 170), Color3.fromRGB(34, 36, 48)),     -- 1 白 (ふつう)
		edgeCol(Color3.fromRGB(255, 244, 190), Color3.fromRGB(255, 214, 110), Color3.fromRGB(176, 124, 40), Color3.fromRGB(50, 32, 8)),  -- 2 金
		edgeCol(Color3.fromRGB(215, 240, 255), Color3.fromRGB(120, 190, 255), Color3.fromRGB(50, 100, 200), Color3.fromRGB(10, 20, 60)),  -- 3 青
		edgeCol(Color3.fromRGB(255, 225, 240), Color3.fromRGB(255, 140, 200), Color3.fromRGB(190, 60, 130), Color3.fromRGB(50, 10, 40)),  -- 4 ピンク
		edgeCol(Color3.fromRGB(225, 255, 235), Color3.fromRGB(110, 235, 160), Color3.fromRGB(40, 150, 90), Color3.fromRGB(8, 40, 24)),   -- 5 緑
		ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 120)), ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 230, 110)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(110, 255, 170)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(110, 170, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 120, 255)),
		}),                                                                                                                              -- 6 虹
	}
	SK.EDGE_COLS = #EDGE_COLS

	-- t0(左/上) → t1(右/下) の ColorSequence を作る。ストライプの時は境目を急に切り替える
	local function buildSeq(cfg, t0, t1, tf)
		local us = {}
		if cfg.stripes > 1 then
			us[#us + 1] = 0
			for k = 1, cfg.stripes - 1 do
				local u = (k / cfg.stripes - t0) / ((t1 - t0 == 0) and 1e-9 or (t1 - t0))
				if u > 0.004 and u < 0.996 then
					us[#us + 1] = u - 0.002
					us[#us + 1] = u + 0.002
				end
			end
			us[#us + 1] = 1
			table.sort(us)
		else
			for i = 0, 10 do us[#us + 1] = i / 10 end
			if cfg.c and t1 ~= t0 then   -- 3色の時は、真ん中の色の位置にも必ず点を置く (角が丸まらないように)
				local tm = cfg.rev and (1 - cfg.mid) or cfg.mid
				local um = (tm - t0) / (t1 - t0)
				if um > 0.004 and um < 0.996 then us[#us + 1] = um end
			end
			table.sort(us)
		end
		local keys, last = {}, -1
		for _, u in ipairs(us) do
			if u > last + 1e-4 then
				keys[#keys + 1] = ColorSequenceKeypoint.new(u, tf(gradAt(cfg, t0 + (t1 - t0) * u)))
				last = u
			end
		end
		return ColorSequence.new(keys)
	end

	-- ===== 重ね貼り (SurfaceGui) のしくみ =====
	-- ・色 / 素材 / 反射の数値などの「軽い設定」は、呼ばれたその場(同じフレーム)で反映する。
	-- ・重ね貼りは数が多くて重いので、Heartbeat で「1フレームに数ミリ秒ぶん」ずつ作る。
	--   板はそれまでに平均色になっているので、できあがるまでの数フレームも色が付いて見える。板が出る瞬間にカクつかない。
	-- ・1面につき SurfaceGui は1枚。中の層(Frame)は G=グラデーション(下) と Gloss=ツヤ(上) の最大2枚。
	-- ・小さな面・小さな部品には重ねない (見た目にほとんど出ないのに、数だけ増えるため)。
	-- ・SurfaceGui の下絵(CanvasSize)は小さくする。色の帯だけなので十分きれいで、画像のメモリが約30分の1になる。
	-- ・できた面は作り直さず、中身(Color / Transparency)だけ書き換える → 設定を動かしてもちらつかない。
	-- ・「いまの設定」から毎回やることを決め直す方式なので、途中で設定が変わっても、リセットしても、必ず最新の見た目に落ち着く。
	local OVC = { budget = 0.004, maxJobs = 60, areaMin = 0.12, partMin = 0.01, maxFaces = 220, canvas = 128, maxSheen = 24, edgeMin = 20 }
	SK.OVC = OVC
	local OV = { list = {}, conn = nil }
	local FSIG = setmetatable({}, { __mode = "k" })   -- 面ごとに「層の中身を、どの設定で作ったか」を覚える (同じなら書き換えない)

	local function findFace(p, name)
		local want = Enum.NormalId[name]
		for _, c in ipairs(p:GetChildren()) do
			if c.Name == "SkinFace" and c.Face == want then return c end
		end
		return nil
	end
	-- 面の下絵の大きさ: 面の縦横の比に合わせる (長い辺が canvas px)。縁取りの線や光の帯が、面のどこでも同じ太さ・同じ角度に見える。小さいのでメモリも軽い
	local FACE_BY = {}
	for _, f in ipairs(FACES) do FACE_BY[f[1]] = f end
	local function faceCanvas(p, name)
		local f = FACE_BY[name]
		local z, r, u = p.Size, f[2], f[3]
		local w = math.abs(r.X) * z.X + math.abs(r.Y) * z.Y + math.abs(r.Z) * z.Z
		local h = math.abs(u.X) * z.X + math.abs(u.Y) * z.Y + math.abs(u.Z) * z.Z
		local m = math.max(w, h, 1e-3)
		local c = OVC.canvas
		return math.max(8, math.floor(c * w / m + 0.5)), math.max(8, math.floor(c * h / m + 0.5))
	end
	local function newFaceGui(name, cw, ch)
		local sg = Instance.new("SurfaceGui")
		sg.Name = "SkinFace"
		sg.Face = Enum.NormalId[name]
		sg.LightInfluence = 1
		sg.AlwaysOnTop = false
		pcall(function() sg.Active = false end)
		pcall(function() sg.MaxDistance = 250 end)
		pcall(function() sg.CanvasSize = Vector2.new(cw or OVC.canvas, ch or OVC.canvas) end)
		return sg
	end
	local function makeLayer(name, z)
		local f = Instance.new("Frame")
		f.Name = name
		f.Size = UDim2.fromScale(1, 1)
		f.BackgroundColor3 = Color3.new(1, 1, 1)
		f.BorderSizePixel = 0
		f.ZIndex = z
		local g = Instance.new("UIGradient")
		g.Parent = f
		return f, g
	end

	-- グラデの重ね貼りの透け具合 = 板の透明度。ただし「木目テクスチャ」をONにしている時は、木目が見えるよう 0.55 以上に透かす。
	-- さらに「素材を選んだ板」は、素材の模様(石目・木目・レンガなど)が重ね貼りの下から見えるよう、素材ごとに少し透かす
	-- (透かさないと、上や横の面はグラデが覆って模様が見えず、重ねていない下の面にだけ模様が出てしまう)
	local WOOD_SEE = 0.55
	local MAT_SEE = {   -- 素材 → 重ね貼りを透かす量 (模様がはっきりした素材ほど多め。つるつる・光る・透明系は 0)
		Plastic = 0, SmoothPlastic = 0, Neon = 0, Glass = 0, ForceField = 0, Foil = 0.18, Metal = 0.28, Rubber = 0.2,
		Wood = 0.44, WoodPlanks = 0.44, Marble = 0.4, Granite = 0.42, Slate = 0.4, Concrete = 0.38, Brick = 0.46, Cobblestone = 0.46,
		Basalt = 0.42, Pebble = 0.42, Limestone = 0.4, Sandstone = 0.4, Plaster = 0.3, CeramicTiles = 0.36, Sand = 0.4, Mud = 0.4,
		Snow = 0.3, Ice = 0.28, Glacier = 0.28, Fabric = 0.36, Carpet = 0.4, Leather = 0.38, Cardboard = 0.4, DiamondPlate = 0.46,
		CorrodedMetal = 0.46, CrackedLava = 0.44, Grass = 0.4, Ground = 0.4, Rock = 0.42, Asphalt = 0.4, Pavement = 0.4, Salt = 0.34,
		LeafyGrass = 0.4,
	}
	local MAT_SEE_DEFAULT = 0.3
	local function effGTr(s, p)
		local tr = p.Transparency
		if s.texUser == true and tr < WOOD_SEE then tr = WOOD_SEE end
		local sm = s.seeMat
		if sm == true or (type(sm) == "table" and sm[p]) then   -- 素材を選んだ板(部品)だけ (何も選んでいない板は、今までどおり色がくっきり)
			local ok, nm = pcall(function() return p.Material.Name end)
			local see = MAT_SEE[ok and nm or ""]
			if see == nil then see = MAT_SEE_DEFAULT end
			if tr < see then tr = see end
		end
		return tr
	end
	-- 光る素材 (ネオン・フォースフィールド) の上の重ね貼りは、明るさを環境光に左右されないようにする (素材が暗い場所で沈まないように)
	local function effLI(p)
		local ok, nm = pcall(function() return p.Material.Name end)
		if ok and (nm == "Neon" or nm == "ForceField") then return 0 end
		return 1
	end

	-- いまの設定から「どの面に、何を作る/更新するか」の作業表を作る
	local function ovPlan(model, s, ov)
		local parts = partsOf(model)
		local plan = {}
		local g = s.grad
		if g and g.smooth then
			if g.flow > 0 and g.ang then   -- 流れる時: 面ごとに「いまの色の並び」を作る。動かすのは各自の画面 (anim.lua) が、毎フレーム色の並びを書き換える
				local D = SK.flowVec(g.ang)
				local ex, span, lo = dirInfo(model, parts, D)
				if span > 1e-3 then plan.g = { cfg = g, flow = true, D = D, ex = ex, span = span, lo = lo, lut = SK.cycLUT(g) } end
			elseif g.flow <= 0 then
				local ex, span = axisInfo(model, parts, AXIS[g.axis])
				if span > 1e-3 then plan.g = { cfg = g, ax = AXIS[g.axis], ex = ex } end
			end
		end
		local k = glossK(s.refl or 0)
		if k > 0 then
			local trMax = 0   -- 板が透けているほど、ツヤの帯も薄くする (透けた板に不透明な白い帯が浮かないように)
			for _, p in ipairs(parts) do
				if p.Transparency > trMax then trMax = p.Transparency end
			end
			local id = GLOSS_STYLES[s.glossStyle or 1] and (s.glossStyle or 1) or 1
			local ax = AXIS[s.glossAxis or "X"] or 1
			local ex = axisInfo(model, parts, ax)
			local sid = SKIES[s.sky or 1] and (s.sky or 1) or 1
			plan.gl = { k = k * (1 - 0.6 * trMax), id = id, style = GLOSS_STYLES[id], ax = ax, ex = ex, flip = (g and g.topFlip) == true, sky = sid, env = SKIES[sid] }
		end
		if (s.sheen or 0) > 0 then plan.sh = { col = math.clamp(math.floor(s.sheenCol or 1), 1, SK.SHEEN_COLS) } end    -- 光が走る帯
		if (s.edge or 0) > 0 then plan.ed = { k = math.clamp(s.edge, 0, 1), col = math.clamp(math.floor(s.edgeCol or 1), 1, SK.EDGE_COLS) } end   -- 角のハイライト
		-- 部品ごとの面の大きさ。大きな面だけに重ねる
		local areas, amax = {}, 0
		for i, p in ipairs(parts) do
			local z = p.Size
			local xy, zy, xz = z.X * z.Y, z.Z * z.Y, z.X * z.Z
			areas[i] = { Front = xy, Back = xy, Left = zy, Right = zy, Top = xz, max = math.max(xy, zy, xz) }
			if areas[i].max > amax then amax = areas[i].max end
		end
		local jobs, wanted, count, nSheen = {}, {}, 0, 0
		if plan.g or plan.gl or plan.sh or plan.ed then
			for _, f in ipairs(FORDER) do
				for i, p in ipairs(parts) do
					local a = areas[i]
					if count < OVC.maxFaces and a.max >= OVC.partMin * amax and a[f[1]] >= OVC.areaMin * a.max then
						local jg, jgl, jsh, jed
						local cw, ch = faceCanvas(p, f[1])
						if plan.g then
							if plan.g.flow then
								local ang, tc, ts = faceDir(plan.g.ex[i], f, p, plan.g.D, plan.g.span, plan.g.lo, plan.g.cfg.topFlip)
								jg = { flow = true, ang = ang, tc = tc, ts = ts }
							else
								local t0, t1, vert = faceWindow(plan.g.ex[i], f, plan.g.ax, plan.g.cfg.topFlip)
								if t0 then jg = { t0 = t0, t1 = t1, vert = vert } end
							end
						end
						if plan.gl then
							local e = plan.gl.ex[i]
							local t0, t1, vert = faceWindow(e, f, plan.gl.ax, plan.gl.flip)
							if not t0 then
								t0 = (e.ta + e.tb) / 2   -- 軸に沿わない面は、一定の濃さ
								t1, vert = t0, false
							end
							jgl = { t0 = t0, t1 = t1, vert = vert }
						end
						if plan.sh and f[1] == "Top" and nSheen < OVC.maxSheen and math.min(cw, ch) >= 8 then   -- 光が走るのは上の面だけ (動かす数を抑える)
							jsh = true
							nSheen = nSheen + 1
						end
						if plan.ed and cw >= OVC.edgeMin and ch >= OVC.edgeMin then jed = true end   -- 細すぎる面には線を引かない
						if jg or jgl or jsh or jed then
							count = count + 1
							jobs[#jobs + 1] = { p = p, face = f[1], i = i, g = jg, gl = jgl, sh = jsh, ed = jed, cw = cw, ch = ch }
							wanted[p] = wanted[p] or {}
							wanted[p][f[1]] = true
						end
					end
				end
			end
		end
		-- いらなくなった面は先に片づける (軽い仕事。古い見た目が残らないように)
		local work = {}
		for i, p in ipairs(parts) do
			for _, c in ipairs(p:GetChildren()) do
				if c.Name == "SkinFace" then
					local fname = c.Face and c.Face.Name
					if not (fname and wanted[p] and wanted[p][fname]) then
						work[#work + 1] = { p = p, face = fname, i = i, sg = c }
					end
				end
			end
		end
		for _, j in ipairs(jobs) do work[#work + 1] = j end
		ov.plan, ov.jobs, ov.i = plan, work, 1
	end

	-- 1つの面を、作業表のとおりにする (なければ作る / あれば中身だけ書き換える / いらなければ消す)
	-- 層 (下から): G=グラデーション / Gloss=ツヤ / Sheen=光が走る帯 / Edge=角のハイライト。いらない層はその面から消す
	local function ovFace(model, s, plan, job)
		local p = job.p
		if p.Parent ~= model then return end
		local jg, jgl, jsh, jed = job.g, job.gl, job.sh, job.ed
		local sg = job.sg or findFace(p, job.face)
		if not jg and not jgl and not jsh and not jed then
			if sg then sg:Destroy() end
			return
		end
		local fresh = false
		if not sg then
			sg = newFaceGui(job.face, job.cw, job.ch)
			fresh = true
		end
		local rec = FSIG[sg]
		if not rec then rec = {} FSIG[sg] = rec end
		local cvs = job.cw .. "x" .. job.ch   -- 面の形が変わっていたら、下絵の大きさも合わせる (ふつうは変わらない)
		if fresh then
			rec.cv = cvs
		elseif rec.cv ~= cvs then
			pcall(function() sg.CanvasSize = Vector2.new(job.cw, job.ch) end)
			rec.cv = cvs
			rec.sh, rec.ed = nil, nil
		end

		-- G: グラデーション (下の層)
		local fG = sg:FindFirstChild("G")
		if jg then
			local gg
			if fG then
				gg = fG:FindFirstChildOfClass("UIGradient")
			else
				fG, gg = makeLayer("G", 1)
				rec.g = nil
			end
			if not gg then
				gg = Instance.new("UIGradient")
				gg.Parent = fG
				rec.g = nil
			end
			local cfg = plan.g.cfg
			if jg.flow then
				-- 流れる面: ここでは「いまの時刻の色の並び」を1回だけ書く (動かさない人にも、止まった状態で正しく見える)。
				-- 位置(tc)と幅(ts)は属性に残し、各自の画面 (anim.lua) が毎フレーム色の並びを書き換えて流す。速さが変わっても、ここは作り直さない
				local sig = string.format("F%d|%.5f|%.5f|%.2f", cfg.id, jg.tc, jg.ts, jg.ang)
				if rec.g ~= sig then
					gg.Rotation = jg.ang
					gg.Color = SK.flowSeq(cfg, plan.g.lut, jg.tc, jg.ts, SK.flowPhase(cfg.flow))
					fG:SetAttribute("PS_tc", jg.tc)
					fG:SetAttribute("PS_ts", jg.ts)
					rec.g = sig
				end
			else
				local sig = string.format("%d|%d|%.3f|%.3f|%d|%.5f|%.5f|%d", cfg.id, job.i, s.variance or 0, s.weather or 0, s.wkind or 1, jg.t0, jg.t1, jg.vert and 1 or 0)
				if rec.g ~= sig then
					local i = job.i
					gg.Color = buildSeq(cfg, jg.t0, jg.t1, function(c) return tint(s, i, c) end)
					gg.Rotation = jg.vert and 90 or 0
					if fG:GetAttribute("PS_tc") ~= nil then   -- 流れていた面が、止まった面になった
						fG:SetAttribute("PS_tc", nil)
						fG:SetAttribute("PS_ts", nil)
					end
					rec.g = sig
				end
			end
			local tr = effGTr(s, p)   -- 板の透明度に合わせる (重ね貼りだけ不透明に残らないように)
			if fG.BackgroundTransparency ~= tr then fG.BackgroundTransparency = tr end
			local li = effLI(p)
			if sg.LightInfluence ~= li then sg.LightInfluence = li end
			if fG.Parent ~= sg then fG.Parent = sg end
		elseif fG then
			fG:Destroy()
			rec.g = nil
		end

		-- Gloss: ツヤ
		local fL = sg:FindFirstChild("Gloss")
		if jgl then
			local gl = plan.gl
			local top = (job.face == "Top")
			local lg
			if fL then
				lg = fL:FindFirstChildOfClass("UIGradient")
			else
				fL, lg = makeLayer("Gloss", 2)
				rec.gl = nil
			end
			if not lg then
				lg = Instance.new("UIGradient")
				lg.Parent = fL
				rec.gl = nil
			end
			local sig = string.format("%d|%d|%d|%.5f|%.5f|%.5f|%d", gl.id, gl.sky, top and 1 or 0, gl.k, jgl.t0, jgl.t1, jgl.vert and 1 or 0)
			if rec.gl ~= sig then
				lg.Color, lg.Transparency = glossSeqs(gl.style, gl.k, jgl.t0, jgl.t1, top, gl.env)
				lg.Rotation = jgl.vert and 90 or 0
				rec.gl = sig
			end
			if fL.Parent ~= sg then fL.Parent = sg end
			s.hasGloss = true
		elseif fL then
			fL:Destroy()
			rec.gl = nil
		end

		-- Sheen: 光が走る帯。ふだんは面の外に置いておき、動かすのは各自の画面 (anim.lua)。長い辺に沿って走る
		local fS = sg:FindFirstChild("Sheen")
		if jsh then
			local sgd
			if fS then
				sgd = fS:FindFirstChildOfClass("UIGradient")
			else
				fS, sgd = makeLayer("Sheen", 3)
				rec.sh = nil
			end
			if not sgd then
				sgd = Instance.new("UIGradient")
				sgd.Parent = fS
				rec.sh = nil
			end
			local vert = job.ch > job.cw * 1.2
			local sig = string.format("%d|%d", plan.sh.col, vert and 1 or 0)
			if rec.sh ~= sig then
				sgd.Color, sgd.Transparency = sheenSeqs(plan.sh.col)
				sgd.Rotation = vert and (90 - SHEEN_TILT) or SHEEN_TILT
				sgd.Offset = vert and Vector2.new(0, SHEEN_HIDE) or Vector2.new(SHEEN_HIDE, 0)
				rec.sh = sig
			end
			if fS.Parent ~= sg then fS.Parent = sg end
			s.hasSheen = true
		elseif fS then
			fS:Destroy()
			rec.sh = nil
		end

		-- Edge: 角のハイライト。面のふちから少し内側に、左上は白く・右下は暗い細い線を引く (ふちが立体的に見える)
		local fE = sg:FindFirstChild("Edge")
		if jed then
			local k = plan.ed.k
			local es, eg
			if fE then
				es = fE:FindFirstChildOfClass("UIStroke")
			else
				fE = Instance.new("Frame")
				fE.Name = "Edge"
				fE.BackgroundTransparency = 1
				fE.BorderSizePixel = 0
				fE.ZIndex = 4
				rec.ed = nil
			end
			if not es then
				es = Instance.new("UIStroke")
				pcall(function() es.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end)
				es.Parent = fE
				eg = Instance.new("UIGradient")
				eg.Rotation = 45
				eg.Parent = es
				rec.ed = nil
			end
			local sig = string.format("%.3f|%s|%d", k, cvs, plan.ed.col)
			if rec.ed ~= sig then
				eg = eg or es:FindFirstChildOfClass("UIGradient")
				if eg then eg.Color = EDGE_COLS[plan.ed.col] or EDGE_COLS[1] end
				local inset = 2 + 1.5 * k
				fE.Position = UDim2.fromOffset(inset, inset)
				fE.Size = UDim2.new(1, -2 * inset, 1, -2 * inset)
				es.Thickness = 1 + 1.6 * k
				es.Transparency = 1 - 0.85 * k
				rec.ed = sig
			end
			if fE.Parent ~= sg then fE.Parent = sg end
			s.hasEdge = true
		elseif fE then
			fE:Destroy()
			rec.ed = nil
		end

		if fresh then sg.Parent = p end   -- 中身を全部つくってから、最後に板へ付ける (1面ぶんが1回でまとまって届く)
	end

	-- 1フレームぶんの作業。noLimit=true なら時間を気にせず全部終わらせる (テスト・確認用)
	local function ovStep(noLimit)
		local list = OV.list
		local t0, n = os.clock(), 0
		while #list > 0 do
			local ov = list[1]
			local model, s = ov.model, ov.s
			if stateOf[model] ~= s or not model.Parent then   -- リセットされた / 消えた板の分は、やめる
				ov.queued, ov.model, ov.plan, ov.jobs = false, nil, nil, nil
				table.remove(list, 1)
			else
				if not ov.jobs then
					local ok, err = pcall(ovPlan, model, s, ov)
					if not ok then
						ov.plan, ov.jobs, ov.i = {}, {}, 1
						if not ov.warned then ov.warned = true pcall(warn, "PalletStudio plan: " .. tostring(err)) end
					end
				end
				local job = ov.jobs[ov.i]
				if not job then
					ov.queued, ov.model, ov.plan, ov.jobs = false, nil, nil, nil
					table.remove(list, 1)
				else
					ov.i = ov.i + 1
					local ok, err = pcall(ovFace, model, s, ov.plan, job)
					if not ok and not ov.warned then ov.warned = true pcall(warn, "PalletStudio face: " .. tostring(err)) end
					n = n + 1
					if not ov.jobs[ov.i] then   -- いまのが最後の1つだった → その場で終わりにする (次のフレームまで待たない)
						ov.queued, ov.model, ov.plan, ov.jobs = false, nil, nil, nil
						table.remove(list, 1)
					end
					if not noLimit and (n >= OVC.maxJobs or os.clock() - t0 >= OVC.budget) then break end
				end
			end
		end
		if #list == 0 and OV.conn then
			OV.conn:Disconnect()
			OV.conn = nil
		end
	end
	function SK.ovFlush()   -- 作業待ちを全部、いますぐ終わらせる (テスト・確認用)
		local guard = 0
		while #OV.list > 0 and guard < 100000 do
			guard = guard + 1
			ovStep(true)
		end
	end
	function SK.ovPending() return #OV.list end

	-- 重ね貼りの中身が変わる設定をした時に呼ぶ: 次のフレームから、最新の設定で作り直し/更新する
	local function ovTouch(model)
		local s = st(model)
		local ov = s.ov
		if not ov then
			ov = { s = s, i = 1 }   -- (板そのものは、作業待ちの間だけ持つ。ずっと持つと、消えた板がメモリに残ってしまう)
			s.ov = ov
		end
		ov.jobs = nil
		ov.i = 1
		if not ov.queued then
			ov.queued = true
			ov.model = model
			OV.list[#OV.list + 1] = ov
			if not OV.conn then
				OV.conn = RunService.Heartbeat:Connect(function()
					local ok, err = pcall(ovStep, false)
					if not ok then   -- 想定外のエラーでも、毎フレーム止まり続けないように、先頭の1件を捨てて先へ進む
						pcall(warn, "PalletStudio overlay: " .. tostring(err))
						local bad = table.remove(OV.list, 1)
						if bad then bad.queued, bad.model, bad.plan, bad.jobs = false, nil, nil, nil end
					end
				end)
			end
		end
	end
	-- 消す側の操作の後に呼ぶ: 作りかけの古い作業表を捨てる (消したものを、あとから作ってしまわないように)
	local function ovInvalidate(model)
		local ov = st(model).ov
		if ov and ov.queued then
			ov.jobs = nil
			ov.i = 1
		end
	end

	-- 重ね貼りの層を、板の全パーツから消す (すぐ消える。消すのは軽い)
	local function dropLayers(model, names)
		for _, p in ipairs(partsOf(model)) do
			for _, c in ipairs(p:GetChildren()) do
				if c.Name == "SkinFace" then
					for _, n in ipairs(names) do
						local f = c:FindFirstChild(n)
						if f then f:Destroy() end
					end
					if #c:GetChildren() == 0 then c:Destroy() end
				end
			end
		end
	end

	function SK.clearGloss(model)
		local s = st(model)
		if s.hasGloss then
			dropLayers(model, { "Gloss", "Sky", "Band" })   -- 古い版の Sky / Band も片づける
			s.hasGloss = nil
		end
		ovInvalidate(model)
	end

	-- ツヤの重ね貼りを、いまの反射の強さ(s.refl)に合わせる (作る/更新は次のフレームから少しずつ)
	function SK.gloss(model, parts)
		local s = st(model)
		if glossK(s.refl or 0) <= 0 then
			SK.clearGloss(model)
		else
			ovTouch(model)
		end
	end

	function SK.reflect(model, parts, v)
		local s = st(model)
		v = math.clamp(v, 0, 1)
		s.refl = v
		for _, p in ipairs(parts) do
			remember(p)
			p.Reflectance = v
		end
		SK.gloss(model, parts)
	end

	-- いま流れているグラデーションの向き (度)。流れていなければ nil (プリセットに向きまで保存するため)
	function SK.flowAng(model)
		local s = stateOf[model]
		local g = s and s.grad
		if g and (g.flow or 0) > 0 then return g.ang end
		return nil
	end

	function SK.clearGrad(model)
		local s = st(model)
		local old = s.grad
		if not old then return end
		s.grad = nil
		dropLayers(model, { "G" })
		if old.topFlip and glossK(s.refl or 0) > 0 then
			ovTouch(model)   -- 上面の向きの反転がなくなるので、ツヤの向きも元に戻す
		else
			ovInvalidate(model)
		end
		syncAnim(model)
	end

	-- 板についている重ね貼りを全部消す (元に戻す時用。古い版の SkinGrad も消す)
	function SK.dropAll(model)
		for _, p in ipairs(partsOf(model)) do
			for _, c in ipairs(p:GetChildren()) do
				if c.Name == "SkinFace" or c.Name == "SkinGrad" then c:Destroy() end
			end
		end
		ovInvalidate(model)
	end

	function SK.refreshGradTr(model, parts)
		local s = st(model)
		for _, p in ipairs(parts) do
			local tr = effGTr(s, p)
			local li = effLI(p)
			for _, c in ipairs(p:GetChildren()) do
				if c.Name == "SkinFace" then
					local fr = c:FindFirstChild("G")
					if fr and fr.BackgroundTransparency ~= tr then fr.BackgroundTransparency = tr end
					if c.LightInfluence ~= li then c.LightInfluence = li end
				end
			end
		end
	end

	-- ===== グラデーション (2色/3色を混ぜる。cfg.flow > 0 なら色が流れる) =====
	-- v = { a, b, c(なくても可), axis, rev, mid=0.1~0.9, smooth, stripes=0~8, topFlip, flow=0~2 }
	-- 流れる時 (flow > 0): 向きは「流すを選んだ時に1回だけ」ランダムに決まり (cfg.ang, 度)、流している間は変わらない。
	--   色の変え方・速さを動かしても、向きはそのまま。いったんOFFにして、もう一度ONにすると、新しい向きになる。
	--   向きは板の上から見た水平の向きなので、斜めにも流れる (X/Y/Z の「混ぜる向き」は、流れない時だけ効く)。
	local gradSerial = 0
	local function cfgSig(c)
		local function col(x) return x and string.format("%.4f,%.4f,%.4f", x.R, x.G, x.B) or "-" end
		return table.concat({ col(c.a), col(c.b), col(c.c), c.axis, c.rev and 1 or 0, string.format("%.3f", c.mid), c.stripes,
			c.smooth and 1 or 0, c.topFlip and 1 or 0, c.flow > 0 and string.format("%.2f", c.ang or 0) or "s" }, "|")
	end
	function SK.gradient(model, parts, v, keepTex)
		if typeof(v) ~= "table" or typeof(v.a) ~= "Color3" or typeof(v.b) ~= "Color3" or not AXIS[v.axis] then return false end
		local s = st(model)
		local old = s.grad
		local cfg = {
			a = v.a, b = v.b, c = (typeof(v.c) == "Color3") and v.c or nil, axis = v.axis, rev = v.rev == true,
			smooth = v.smooth ~= false, topFlip = v.topFlip == true,
			mid = isNum(v.mid) and math.clamp(v.mid, 0.1, 0.9) or 0.5,
			stripes = isNum(v.stripes) and math.clamp(math.floor(v.stripes), 0, 8) or 0,
			flow = isNum(v.flow) and math.clamp(v.flow, 0, 2) or 0,
		}
		if cfg.flow > 0 then
			if old and (old.flow or 0) > 0 and old.ang then
				cfg.ang = old.ang   -- すでに流れている: 向きはそのまま
			elseif isNum(v.ang) then
				cfg.ang = v.ang % 360   -- 保存したプリセットから呼ばれた時: その時の向きをそのまま使う
			else
				cfg.ang = pickFlowAngle()   -- 流し始め: ここで1回だけ決める
			end
		end
		cfg.sig = cfgSig(cfg)
		if old and old.sig == cfg.sig then
			cfg.id = old.id   -- 見た目が同じなら、面の作り直しはしない
		else
			gradSerial = gradSerial + 1
			cfg.id = gradSerial
		end
		s.rainbow = nil
		s.userCol = true   -- 自分で選んだ色 (このあと素材を選んでも、色は残す)
		if not keepTex then
			s.texUser = false
			setTexture(parts, false)   -- 木目が上に残ると色が見えないので、外す
		end
		s.grad = cfg
		s.base = gradAt(cfg, 0.5)
		-- 板そのものの色 (軽い設定): まず部品ごとの平均色にして、その場で反映する。重ね貼りができるまでの間も、色が付いて見える
		local span
		if cfg.flow > 0 then
			local ex, sp = dirInfo(model, parts, SK.flowVec(cfg.ang))
			span = sp
			local lut = SK.cycLUT(cfg)
			for i, p in ipairs(parts) do
				remember(p)
				local e = ex[i]
				local tc = (e.ta + e.tb) / 2
				setCol(p, tint(s, i, SK.flowCol(cfg, lut, tc)))   -- 流れない人の画面・重ね貼りしない面・流れの元の色は、この平均色
				p:SetAttribute("PS_T", tc)
			end
		else
			local ex, sp = axisInfo(model, parts, AXIS[cfg.axis])
			span = sp
			for i, p in ipairs(parts) do
				remember(p)
				local e = ex[i]
				local tc = (e.ta + e.tb) / 2
				setCol(p, tint(s, i, gradAt(cfg, tc)))   -- 重ね貼りしない面(裏・端)の色は、この平均色
				p:SetAttribute("PS_T", tc)
			end
		end
		syncAnim(model)
		if cfg.smooth and span > 1e-3 then
			ovTouch(model)   -- なめらかな重ね貼りは、次のフレームから少しずつ作る / 更新する (すでにあれば、作り直さず色だけ変える)
		else
			dropLayers(model, { "G" })   -- 重ね貼りしない設定 (くっきり): いまある分は、すぐ消す
			ovInvalidate(model)
		end
		if keepTex and s.texUser then SK.refreshGradTr(model, parts) end   -- 木目を見せたままの時は、重ね貼りを透かす
		SK.gloss(model, parts)   -- 上面の向きを反転した時は、ツヤの向きも合わせる
		return true
	end

	-- レインボーの「波」用: 板の長い方向 (X か Z) での位置を、パーツごとに 0〜1 で属性に書く
	function SK.assignT(model, parts)
		local exX, spX = axisInfo(model, parts, 1)
		local exZ, spZ = axisInfo(model, parts, 3)
		local ex = (spX >= spZ) and exX or exZ
		for i, p in ipairs(parts) do
			p:SetAttribute("PS_T", (ex[i].ta + ex[i].tb) / 2)
		end
	end

	-- 「光の波」「光が走る帯」の時間差用: 板の長い方向での位置を、パーツごとに 0〜1 で属性 PS_W に書く (PS_T とは別。グラデの向きに左右されない)
	function SK.assignW(model, parts)
		local exX, spX = axisInfo(model, parts, 1)
		local exZ, spZ = axisInfo(model, parts, 3)
		local ex = (spX >= spZ) and exX or exZ
		for i, p in ipairs(parts) do
			p:SetAttribute("PS_W", (ex[i].ta + ex[i].tb) / 2)
		end
	end

	-- 経年劣化の「雪(上ほど)」「こけ(下ほど)」用: パーツごとの高さ 0(下)〜1(上) を、設定に覚えておく
	function SK.setHeights(model, parts)
		local s = st(model)
		local ex, span = axisInfo(model, parts, 2)
		local wh = {}
		for i = 1, #parts do
			wh[i] = (span > 1e-3) and (ex[i].ta + ex[i].tb) / 2 or 0.5
		end
		s.wh = wh
	end

	-- ツートン: 板の一部を選ぶ。mode = Top 上の段 / Bottom 下の段 / Half1 前半 / Half2 後半 / Stripe しましま / Outer 外側 / Random ランダム
	-- 戻り値: { [パーツ] = true }。パーツが2つ以上あれば、必ず「一部だけ」(すべて・ゼロにならない)。不正な mode は nil
	local TWO_MODE = { Top = true, Bottom = true, Half1 = true, Half2 = true, Stripe = true, Outer = true, Random = true,
		Ends = true, Center = true, Third1 = true, Third2 = true, Third3 = true, Every3 = true, Diag = true, Inner = true, Checker = true }
	function SK.groupParts(model, parts, mode)
		if not TWO_MODE[mode] then return nil end
		local n = #parts
		local exY, spY = axisInfo(model, parts, 2)
		local exX, spX = axisInfo(model, parts, 1)
		local exZ, spZ = axisInfo(model, parts, 3)
		local long = (spX >= spZ) and exX or exZ
		local function cen(e) return (e.ta + e.tb) / 2 end
		local score = {}   -- 大きいものから順に選ぶ (同点はパーツの順番)
		local sel = {}     -- 基準で直接決まる時は、ここに true を入れる
		local direct = false
		if mode == "Top" or mode == "Bottom" then
			local ex = (spY > 1e-3) and exY or long   -- 高さに差がない板は、長い方向で分ける
			local top = (mode == "Top")
			for i = 1, n do
				local t = cen(ex[i])
				sel[i] = top and t >= 0.66 or (not top and t <= 0.34)
				score[i] = top and t or -t
			end
			direct = true
		elseif mode == "Half1" or mode == "Half2" then
			for i = 1, n do
				local t = cen(long[i])
				sel[i] = (mode == "Half1") and t < 0.5 or (mode == "Half2" and t >= 0.5)
				score[i] = (mode == "Half2") and t or -t
			end
			direct = true
		elseif mode == "Stripe" then
			local order = {}
			for i = 1, n do order[i] = i end
			table.sort(order, function(a, b)
				local ca, cb = cen(long[a]), cen(long[b])
				if ca ~= cb then return ca < cb end
				return a < b
			end)
			for r, i in ipairs(order) do
				sel[i] = (r % 2 == 0)
				score[i] = sel[i] and 1 or 0
			end
			direct = true
		elseif mode == "Ends" or mode == "Center" then   -- 両はし / まんなか (長い方向)
			for i = 1, n do
				local d = math.abs(cen(long[i]) - 0.5)
				sel[i] = (mode == "Ends") and d >= 0.3 or (mode == "Center" and d <= 0.2)
				score[i] = (mode == "Ends") and d or -d
			end
			direct = true
		elseif mode == "Third1" or mode == "Third2" or mode == "Third3" then   -- 前1/3 / 中1/3 / 後ろ1/3
			local k = (mode == "Third1") and 1 or (mode == "Third2" and 2 or 3)
			for i = 1, n do
				local t = cen(long[i])
				sel[i] = math.min(2, math.floor(t * 3)) + 1 == k
				score[i] = -math.abs(t - (k * 2 - 1) / 6)
			end
			direct = true
		elseif mode == "Every3" then   -- 3本に1本
			local order = {}
			for i = 1, n do order[i] = i end
			table.sort(order, function(a, b)
				local ca, cb = cen(long[a]), cen(long[b])
				if ca ~= cb then return ca < cb end
				return a < b
			end)
			for r, i in ipairs(order) do
				sel[i] = (r % 3 == 0)
				score[i] = sel[i] and 1 or 0
			end
			direct = true
		elseif mode == "Diag" then   -- ななめ半分
			local other = (long == exX) and exZ or exX
			for i = 1, n do
				local a, b = cen(long[i]), cen(other[i])
				sel[i] = (a + b) >= 1
				score[i] = a + b
			end
			
