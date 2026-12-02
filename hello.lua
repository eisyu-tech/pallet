-- PalletStudio v3.4 (LocalScript): StarterPlayer > StarterPlayerScripts に入れる (これ1個だけで動く)
-- 検出: Workspace の「<自分の@ID(ユーザー名)>SpawnedInToys」フォルダの直下にある PalletLightBrown だけを「板1, 板2…」として出す。
--       他のフォルダ・他プレイヤーのフォルダの板は見ない。フォルダの自動作成はしない。
-- サーバー側のコードは使わない (この LocalScript 1個だけで動く)。変えた見た目は、この画面だけに反映する (ほかの人には見えない)。
-- タブ: ホーム / 色(単色・2〜3色グラデ・流れるグラデ) / 素材(152種・名前検索・お気に入り・最近・ツートン16種) / プリセット(105種・入れ方3種・色違い・前へ/次へ・ランダム・全部の板に同時に反映・他の板へコピー) / 質感(質感セット38種・ツヤ20種・映り込む空14種・光が走る・角の輝き・経年劣化12種) / 光(光のレシピ45種・色の動き7種・明滅18種・深さ/波・夜だけ・スポット幅・縁取り・オーラ・影) / 効果(効果18種・効果のレシピ18種・炎/煙/紙吹雪の色・全体の量/大きさ/速さ/色・レインボー) / 背景(空のシェーダー50種[銀河・オーロラ・キャンディ王国・フルティガーエアロなど。空の色と、空にうかぶ星・雲・山・お菓子などの飾りをひとまとめで変える]・時刻・細かい時間帯12種・夕焼けと星空・背景スタイル24種・好きな色合い・空のこまかい調整・GitHubの画像/GIF) / シェーダー(Workspace の Map の BaseGround の中にある Grass をすべて見つけて、色の変更・シェーダー10種[つるつる・ミラー(空・まわりの物・プレイヤーをうつす)・水たまり・雨あがり・氷のリンク・ガラスの床・大理石・ネオンの床・雪原・朝つゆ]・模様(素材)15種[芝・草むら・土・砂・泥・石畳・レンガ・岩・玄武岩・大理石・タイル・木の床・雪・氷・溶岩]。Workspace に新しい物は増やさない) / その他(視野・軽量化・高画質化・UI設定)
-- 検索バー: 右の画面の上に、文字を入れる欄がある。いま開いているページの中の機能だけをさがし、名前がぴったりでなくても(言いかえ・打ちまちがい・ひらがな/カタカナ/英語)近いものを必ず出す。「その他」は、中の4ページをまとめてさがす。
-- 左のページ一覧は、10個ならんでいてスクロールできる。「その他」の中は、視野 / 軽量化 / 高画質化 / UI設定 を、横にスクロールして切り替える。
-- 高画質化: Roblox本体のグラフィック設定が 1〜3 でも、ほとんど重くならずに、色の深みや質感をきれいにする(軽量化と重ねがけもできる)。
-- 反射・ツヤは、素材やテクスチャを変えずに、光の帯と空の映り込みを重ねて出す。明滅・色の動き・光の走り・レインボー・グラデの流れは、この画面で毎フレームなめらかに動く(この画面を入れていない人には、止まった見た目で出る)。
-- 📌 永久保存: 押すと保存、もう一度押すと解除。保存中は、これから出す板に自動でまとめて反映する。
--       板が出た同じ瞬間に、色・素材・反射などの軽い設定が付く。グラデ/ツヤの重ね貼りは、数を絞って1フレームに少しずつ作る(数フレーム=約0.05秒で出来あがる)ので、出現がカクつかない。
-- 板を切り替えた時は、スライダー/トグルの表示だけを初期位置へ戻す(板そのものは「元に戻す」ボタンの時だけ戻る)。
-- ホーム: 「ヘルプ」= 別の窓が開いて、各ページ→各機能の説明を読める(閉じると元の画面にもどる) / 「プレビュー」= 左に小さな窓が開いて、ふつうの見た目の板の3Dモデルが回る。
--   本体で色や素材を変えると、プレビューの板だけが変わる(本物の板には送らない)。ドラッグで360度まわせる(さわっている間と10秒は自動回転を止める)。
--   プレビューを閉じると、本体のスライダー/ボタンは初期の位置にもどる。「💾 メイン保存」で、左の「その他」の下に「プリセットN」が出て、押すと一瞬でその見た目になる。
-- 起動時、右下に make by aino の演出が出て、終わると開閉ボタンが現れる (画面の部品は、1フレームに数ミリ秒ずつ作るので、起動のあとに画面が固まらない。作り終わるまで、開閉ボタンは出ない)。

-- ===== 背景ページ: GitHubの画像・GIFの背景カタログ =====
--   「背景」タブの「画像・GIFの背景 (GitHub)」は、GitHubに置いた JSON (背景カタログ) を読んで、画像つきのボタンを並べる。
--   ① GitHubに、公開(Public)のリポジトリを作り、サンプルの pallet-backgrounds.json を置く (画像のIDを自分のものに書きかえる)。
--   ② 下の repo を「ユーザー名/リポジトリ名」にする (画面の欄に入れて「読みこむ」でも試せる)。ファイル名・ブランチも下で変えられる。
--   ③ 読みこみには、実行ツールの HttpGet を使う (HttpGet が使えない環境では、カタログは読めない)。読むだけ・何も保存しない。
local PALLET_BG = {
	repo = "eisyu-tech/pallet",             -- 例: "aino/pallet-bg"  (空のままなら、この画面の欄に入れた時だけ読む)
	branch = "main",
	file = "pallet-backgrounds.json",
}

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local lp = Players.LocalPlayer
local function toyFolderName() return lp.Name .. "SpawnedInToys" end
local isMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled

local Lib = (function()
	local M = {}

	M.FONT = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	M.ACCENT = Color3.fromRGB(96, 165, 250)
	M.ACCENT2 = Color3.fromRGB(192, 132, 252)
	M.GRAY = Color3.fromRGB(181, 181, 181)
	local WHITE = Color3.new(1, 1, 1)

	local themeFns = {}
	function M.onTheme(fn) themeFns[#themeFns + 1] = fn end
	function M.setAccent(a, b)
		M.ACCENT, M.ACCENT2 = a, b
		for _, fn in ipairs(themeFns) do pcall(fn, a, b) end
	end
	M.juiceOn = true   -- ボタンのぽよぽよ拡大 (UI設定でON/OFF)

	local PACE = { on = true, co = coroutine.running(), t0 = os.clock(), budget = isMobile and 0.006 or 0.008, max = isMobile and 0.006 or 0.008, waits = 0 }
	M.PACE = PACE
	local function pace()
		local now = os.clock()
		if now - PACE.t0 < PACE.budget then return end
		if coroutine.running() ~= PACE.co then return end   -- 別の流れ (起動演出・ボタンの処理など) は、待たない
		if not PACE.on or not coroutine.isyieldable() then   -- 待てない場所 (sort の中など): 待たずに、時間の数え直しだけする
			PACE.t0 = now
			return
		end
		local dt = task.wait()   -- 次のフレームまで待つ (そのあいだに、画面の描画・ゲームの処理が進む)
		PACE.waits += 1
		if type(dt) == "number" then
			if dt > 0.05 then PACE.budget = math.max(0.002, PACE.budget * 0.7)
			elseif dt < 0.03 then PACE.budget = math.min(PACE.max, PACE.budget * 1.15) end
		end
		PACE.t0 = os.clock()
	end
	function M.paceDone() PACE.on = false end

	local function mk(class, props, parent)
		if PACE.on then pace() end   -- (部品を作る前だけ待つ。作りかけの部品は、外から見えない)
		local i = Instance.new(class)
		for k, v in pairs(props) do i[k] = v end
		i.Parent = parent
		return i
	end
	M.mk = mk

	function M.corner(p, r) return mk("UICorner", { CornerRadius = UDim.new(0, r) }, p) end
	function M.stroke(p, tr, color, th)
		return mk("UIStroke", { Color = color or M.GRAY, Transparency = tr or 0.58, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, p)
	end
	function M.glass(f, tr, r)
		f.BackgroundColor3 = WHITE
		f.BackgroundTransparency = tr or 0.88
		f.BorderSizePixel = 0
		M.corner(f, r or 10)
		M.stroke(f, 0.64)
		return f
	end

	function M.tween(i, p, d)
		local t = TweenService:Create(i, TweenInfo.new(d or 1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), p)
		t:Play()
		return t
	end

	function M.snap(v, s)
		return math.floor(v / s + 0.5) * s
	end

	local function clampOffset(target, sx, sy, ox, oy)
		local ok, nx, ny = pcall(function()
			local par = target.Parent
			local ps, sz, ap = par.AbsoluteSize, target.AbsoluteSize, target.AnchorPoint
			if ps.X <= 0 or ps.Y <= 0 or sz.X <= 0 or sz.Y <= 0 then return ox, oy end
			local mx, my = math.min(60, sz.X), math.min(40, sz.Y)
			local ax = sx * ps.X + ox - ap.X * sz.X   -- 左上の位置(px)
			local ay = sy * ps.Y + oy - ap.Y * sz.Y
			local lo, hi = mx - sz.X, math.max(mx - sz.X, ps.X - mx)
			local cx = math.clamp(ax, lo, hi)
			local cy = math.clamp(ay, 0, math.max(0, ps.Y - my))
			return ox + (cx - ax), oy + (cy - ay)
		end)
		if ok and type(nx) == "number" and type(ny) == "number" then return nx, ny end
		return ox, oy
	end

	function M.drag(handle, target, onClick)
		local active, moved = nil, false
		local startPos, startUI
		local THRESH = onClick and 5 or 0
		handle.InputBegan:Connect(function(i)
			if active then return end
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				active, moved = i, false
				startPos, startUI = i.Position, target.Position
			end
		end)
		UIS.InputChanged:Connect(function(i)
			if not active then return end
			local isMove = i.UserInputType == Enum.UserInputType.MouseMovement
				or (i.UserInputType == Enum.UserInputType.Touch and i == active)
			if not isMove then return end
			local dx, dy = i.Position.X - startPos.X, i.Position.Y - startPos.Y
			if not moved then
				if dx * dx + dy * dy < THRESH * THRESH then return end
				moved = true
			end
			local ox, oy = clampOffset(target, startUI.X.Scale, startUI.Y.Scale, startUI.X.Offset + dx, startUI.Y.Offset + dy)
			target.Position = UDim2.new(startUI.X.Scale, ox, startUI.Y.Scale, oy)
		end)
		UIS.InputEnded:Connect(function(i)
			if not active then return end
			local isEnd = (i == active)
				or (active.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseButton1)
			if not isEnd then return end
			local wasClick = not moved
			active = nil
			if wasClick and onClick then pcall(onClick) end
		end)
	end

	function M.juice(btn)
		if not btn:IsA("GuiButton") then return end
		local sc = btn:FindFirstChildOfClass("UIScale") or mk("UIScale", {}, btn)
		btn.MouseEnter:Connect(function() if M.juiceOn then M.tween(sc, { Scale = 1.04 }, 0.25) end end)
		btn.MouseLeave:Connect(function() M.tween(sc, { Scale = 1 }, 0.25) end)
		btn.MouseButton1Down:Connect(function() if M.juiceOn then M.tween(sc, { Scale = 0.96 }, 0.1) end end)
		btn.MouseButton1Up:Connect(function() M.tween(sc, { Scale = M.juiceOn and 1.04 or 1 }, 0.1) end)
	end

	local function noteSize(text, ts, maxW)
		local units = 0
		local ok = pcall(function()
			for _, cp in utf8.codes(text) do units = units + ((cp < 0x80) and 0.55 or 1) end
		end)
		if not ok then units = #text * 0.5 end
		local padX, padY = 18, 11
		local lineW = units * ts * 1.08   -- (折り返しで少し余る分)
		local inner = math.max(maxW - padX * 2, 40)
		local lines = math.max(1, math.ceil(lineW / inner))
		local w = (lines == 1) and math.clamp(lineW + padX * 2, 180, maxW) or maxW
		local h = lines * math.floor(ts * 1.3) + padY * 2
		return w, h
	end
	M.noteSize = noteSize

	local currentNotif
	function M.notif(gui, text, d)
		task.spawn(function()
			if currentNotif then currentNotif:Destroy() end
			local ts = isMobile and 15 or 16
			local vw = 0
			pcall(function() vw = gui.AbsoluteSize.X end)
			local maxW = (type(vw) == "number" and vw > 0) and math.clamp(vw - 24, 220, 460) or 380
			local w, h = noteSize(text, ts, maxW)
			local n = mk("Frame", {
				AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 16), Size = UDim2.fromOffset(0, 0),
				BackgroundColor3 = Color3.fromRGB(30, 27, 75), BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 50,
			}, gui)
			currentNotif = n
			M.corner(n, 14)
			M.stroke(n, 0.3, M.ACCENT, 1.5)
			mk("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0), Text = text, TextSize = ts, FontFace = M.FONT, TextColor3 = WHITE,
				TextWrapped = true, ZIndex = 51,
			}, n)
			M.tween(n, { Size = UDim2.fromOffset(w, h) }, 0.3)
			task.wait(d or 2)
			if n.Parent then
				M.tween(n, { Position = UDim2.new(0.5, 0, 0, -(h + 20)) }, 0.5)
				task.wait(0.5)
			end
			if n.Parent then n:Destroy() end
			if currentNotif == n then currentNotif = nil end
		end)
	end

	local function fmt(v) return tostring(math.floor(v * 100 + 0.5) / 100) end

	local function estLines(text, ts, width)
		local units = 0
		local ok = pcall(function()
			for _, cp in utf8.codes(text) do units = units + ((cp < 0x80) and 0.55 or 1) end
		end)
		if not ok then units = #text * 0.5 end
		return math.max(1, math.ceil(units * ts * 1.06 / math.max(width, 40)))
	end
	M.estLines = estLines
	function M.textW(text, ts)
		local units = 0
		local ok = pcall(function()
			for _, cp in utf8.codes(text) do units = units + ((cp < 0x80) and 0.55 or 1) end
		end)
		if not ok then units = #text * 0.5 end
		return units * ts
	end

	M.PAGE_W = 500
	M.meta = setmetatable({}, { __mode = "k" })
	M.SOFT = Color3.fromRGB(221, 214, 254)
	M.ON = Color3.fromRGB(52, 211, 153)
	M.OFF = Color3.fromRGB(112, 108, 152)

	function M.element(parent)
		if not parent:FindFirstChildOfClass("UIListLayout") then
			mk("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }, parent)
		end
		local order = 0
		local b = {}

		local function newRow(h)
			order += 1
			return mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = order, Size = UDim2.new(1, 0, 0, h) }, parent)
		end
		local function glassRow(h)
			local f = newRow(h)
			M.glass(f, 0.88, 12)
			return f
		end

		function b:row(h) return newRow(h) end
		function b:glass(h) return glassRow(h) end

		function b:title(n)
			local first = (order == 0)
			local TS = isMobile and 15 or 16
			local two = estLines(n, TS, M.PAGE_W - 13) > 1   -- 名前が1行に入らない時は、2行にする
			local th = two and 40 or 24
			local f = newRow((first and 0 or 8) + th + 2)
			M.meta[f] = { k = "title", t = n }
			local y0 = first and 0 or 8
			local bar = mk("Frame", { BorderSizePixel = 0, BackgroundColor3 = M.ACCENT, Position = UDim2.fromOffset(1, y0 + 5), Size = UDim2.fromOffset(4, th - 10) }, f)
			M.corner(bar, 2)
			M.onTheme(function(a) bar.BackgroundColor3 = a end)
			local t = mk("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(13, y0), Size = UDim2.new(1, -13, 0, th), Text = n, TextSize = TS,
				FontFace = M.FONT, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
			}, f)
			mk("Frame", { BorderSizePixel = 0, BackgroundColor3 = WHITE, BackgroundTransparency = 0.84, Position = UDim2.new(0, 0, 0, y0 + th + 1), Size = UDim2.new(1, 0, 0, 1) }, f)
			return t
		end

		function b:note(t, color)
			order += 1
			local l = mk("TextLabel", {
				BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = order, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), Text = t,
				TextSize = 13, FontFace = M.FONT, TextColor3 = color or M.SOFT, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
			}, parent)
			mk("UIPadding", { PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3), PaddingTop = UDim.new(0, 1), PaddingBottom = UDim.new(0, 1) }, l)
			M.meta[l] = { k = "note" }
			return l
		end

		function b:info(t, minH)
			order += 1
			local l = mk("TextLabel", {
				LayoutOrder = order, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), Text = t, TextSize = 13, FontFace = M.FONT, TextColor3 = M.SOFT,
				TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
			}, parent)
			M.glass(l, 0.9, 10)
			mk("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7) }, l)
			if minH then mk("UISizeConstraint", { MinSize = Vector2.new(0, minH) }, l) end
			M.meta[l] = { k = "info" }
			return l
		end

		function b:button(n, cb, accent)
			local f = glassRow(isMobile and 44 or 40)
			M.meta[f] = { k = "button", t = n }
			if accent then
				f.BackgroundColor3 = accent
				f.BackgroundTransparency = 0.35
			end
			local t = mk("TextButton", { AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = n, TextSize = isMobile and 15 or 16, FontFace = M.FONT, TextColor3 = WHITE, TextWrapped = true }, f)
			M.juice(t)
			t.MouseButton1Click:Connect(function()
				if cb then pcall(cb) end
			end)
		end

		function b:toggle(n, cb, state)
			local s = state or false
			local SW_W, SW_H, KN = (isMobile and 64 or 56), (isMobile and 30 or 26), (isMobile and 24 or 20)
			local TS = isMobile and 14 or 15
			local lblW = M.PAGE_W - 12 - SW_W - 24
			local lines = math.min(3, estLines(n, TS, lblW))
			local f = glassRow(math.max(isMobile and 48 or 42, lines * (TS + 4) + 16))
			M.meta[f] = { k = "toggle", t = n }
			local hit = mk("TextButton", { AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) }, f)
			mk("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -(12 + SW_W + 24), 1, 0), Text = n, TextSize = TS, FontFace = M.FONT,
				TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
			}, f)
			local bg = mk("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(SW_W, SW_H), BackgroundColor3 = M.OFF }, f)
			M.corner(bg, SW_H / 2)
			local pad = (SW_H - KN) / 2
			local KN_ON = SW_W - pad - KN
			local word = mk("TextLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "OFF", TextSize = 11, FontFace = M.FONT, TextColor3 = WHITE, TextTransparency = 0.15 }, bg)
			local h = mk("Frame", { BorderSizePixel = 0, BackgroundColor3 = WHITE, Size = UDim2.fromOffset(KN, KN), Position = UDim2.fromOffset(pad, pad) }, bg)
			M.corner(h, KN / 2)
			local function render()
				M.tween(bg, { BackgroundColor3 = s and M.ON or M.OFF }, 0.25)
				M.tween(h, { Position = s and UDim2.fromOffset(KN_ON, pad) or UDim2.fromOffset(pad, pad) }, 0.25)
				word.Text = s and "ON" or "OFF"
				word.Position = s and UDim2.fromOffset(-(KN / 2) - 1, 0) or UDim2.fromOffset(KN / 2 + 1, 0)
			end
			render()
			hit.MouseButton1Click:Connect(function()
				s = not s
				render()
				if cb then pcall(cb, s) end
			end)
			local u = {}
			function u:set(v) s = v render() end
			return u
		end

		function b:slider(n, minV, maxV, cb, startV, gA, gB, rainbowTrack)
			local KN, TH = (isMobile and 26 or 20), (isMobile and 12 or 8)
			local LS = isMobile and 14 or 15
			local NUM_W = 58
			local lblW = M.PAGE_W - 12 - NUM_W - 22
			local lines = math.min(2, estLines(n, LS, lblW))
			local top = 7 + lines * (LS + 4)
			local hitH = isMobile and 36 or 26
			local f = glassRow(top + hitH + 5)
			M.meta[f] = { k = "slider", t = n }
			mk("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 5), Size = UDim2.new(1, -(12 + NUM_W + 22), 0, lines * (LS + 4)), Text = n, TextSize = LS, FontFace = M.FONT,
				TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
			}, f)
			local num = mk("TextBox", {
				BorderSizePixel = 0, BackgroundColor3 = WHITE, BackgroundTransparency = 0.82, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 4),
				Size = UDim2.fromOffset(NUM_W, 24), Text = "", TextSize = 13, FontFace = M.FONT, TextColor3 = WHITE, ClearTextOnFocus = false,
			}, f)
			M.corner(num, 8)
			M.stroke(num, 0.78)
			local hit = mk("TextButton", {
				AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(12, top), Size = UDim2.new(1, -24, 0, hitH),
			}, f)
			local track = mk("Frame", {
				BorderSizePixel = 0, BackgroundColor3 = WHITE, BackgroundTransparency = 0.75, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, KN / 2, 0.5, 0), Size = UDim2.new(1, -KN, 0, TH),
			}, hit)
			M.corner(track, TH / 2)
			local fill = mk("Frame", { BorderSizePixel = 0, BackgroundColor3 = WHITE, Size = UDim2.fromScale(0, 1) }, track)
			M.corner(fill, TH / 2)
			if rainbowTrack then
				track.BackgroundTransparency = 0
				fill.BackgroundTransparency = 1
				mk("UIGradient", { Color = rainbowTrack }, track)
			else
				local fillGrad = mk("UIGradient", { Color = ColorSequence.new(gA or M.ACCENT, gB or M.ACCENT2) }, fill)
				if not gA and not gB then
					M.onTheme(function(a, b) fillGrad.Color = ColorSequence.new(a, b) end)
				end
			end
			local knob = mk("Frame", { BorderSizePixel = 0, BackgroundColor3 = WHITE, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(KN, KN), ZIndex = 3 }, track)
			M.corner(knob, KN / 2)
			local knobStroke = M.stroke(knob, 0.1, M.ACCENT, 2)
			M.onTheme(function(a) knobStroke.Color = a end)

			local current = startV or minV
			local function show(v)
				local a = math.clamp((v - minV) / (maxV - minV), 0, 1)
				fill.Size = UDim2.fromScale(a, 1)
				knob.Position = UDim2.fromScale(a, 0.5)
				num.Text = fmt(v)
			end
			show(current)

			local dragging = false
			local function update(x)
				local w = math.max(track.AbsoluteSize.X, 1)
				local a = M.snap(math.clamp((x - track.AbsolutePosition.X) / w, 0, 1), 0.02)
				current = math.floor((minV + (maxV - minV) * a) * 100 + 0.5) / 100
				show(current)
				if cb then pcall(cb, current, false) end
			end
			local moveConn, endConn
			hit.InputBegan:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					knobStroke.Thickness = 3.5
					update(i.Position.X)
					if moveConn then return end
					moveConn = UIS.InputChanged:Connect(function(m)
						if m.UserInputType == Enum.UserInputType.MouseMovement or m.UserInputType == Enum.UserInputType.Touch then
							update(m.Position.X)
						end
					end)
					endConn = UIS.InputEnded:Connect(function(e)
						if e.UserInputType == Enum.UserInputType.MouseButton1 or e.UserInputType == Enum.UserInputType.Touch then
							dragging = false
							knobStroke.Thickness = 2
							if moveConn then moveConn:Disconnect() moveConn = nil end
							if endConn then endConn:Disconnect() endConn = nil end
							if cb then pcall(cb, current, true) end
						end
					end)
				end
			end)
			num.FocusLost:Connect(function()
				local v = tonumber(num.Text)
				if v then
					current = math.clamp(v, minV, maxV)
					show(current)
					if cb then pcall(cb, current, true) end
				else
					show(current)
				end
			end)
			local u = {}
			function u:set(v) current = v show(v) end
			return u
		end

		return b
	end

	return M
end)()
Lib.Search = (function()
	local M = {}
	local find, max, min, floor, abs = string.find, math.max, math.min, math.floor, math.abs

	local HKT = {}
	do
		local HK = "をぁぃぅぇぉゃゅょっーあいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわん"
		local i = 0
		for _, cc in utf8.codes(HK) do
			HKT[0xFF66 + i] = cc
			i = i + 1
		end
	end
	local function fold(c)
		if c >= 0xFF01 and c <= 0xFF5E then c = c - 0xFEE0 end                -- 全角の英数字・記号 → 半角
		if c >= 65 and c <= 90 then c = c + 32 end                           -- 大文字 → 小文字
		if c >= 0x30A1 and c <= 0x30F6 then c = c - 0x60 end                 -- カタカナ → ひらがな
		if c == 0x30FD or c == 0x30FE then c = c - 0x60 end                  -- ヽ ヾ
		return HKT[c] or c
	end
	local function isSep(c)
		if c <= 32 or c == 127 or c == 0xA0 or c == 0x3000 then return true end
		if c < 128 then
			return (c >= 33 and c <= 47) or (c >= 58 and c <= 64) or (c >= 91 and c <= 96) or (c >= 123 and c <= 126)
		end
		if c == 0x30FB or c == 0xFF65 or c == 0x301C or c == 0xFF5E or c == 0xFF9E or c == 0xFF9F then return true end   -- ・ ･ 〜 ～ ﾞ ﾟ
		if c >= 0x2000 and c <= 0x206F then return true end                  -- 空白・句読点・ゼロ幅
		if c >= 0x2190 and c <= 0x2BFF then return true end                  -- 矢印・記号 (✨ ★ ☆ ✔ ☀ など)
		if c >= 0x3001 and c <= 0x3003 then return true end                  -- 、。々の前
		if c >= 0x3008 and c <= 0x3011 then return true end                  -- かっこ
		if c >= 0xFE00 and c <= 0xFE0F then return true end                  -- 絵文字の付属
		if c >= 0x1F000 then return true end                                 -- 絵文字
		return false
	end

	local DAK = {}
	do
		for _, grp in ipairs({ "かが", "きぎ", "くぐ", "けげ", "こご", "さざ", "しじ", "すず", "せぜ", "そぞ", "ただ", "ちぢ", "つづ", "てで", "とど", "はばぱ", "ひびぴ", "ふぶぷ", "へべぺ", "ほぼぽ", "うゔ" }) do
			local base
			for _, cc in utf8.codes(grp) do
				if not base then base = cc else DAK[cc] = base end
			end
		end
	end

	local cache, cacheN = {}, 0
	local function prepare(text)
		text = tostring(text or "")
		local hit = cache[text]
		if hit then return hit end
		local cps, words, cur = {}, {}, {}
		local ok = pcall(function()
			for _, c in utf8.codes(text) do
				c = fold(c)
				if isSep(c) then
					if #cur > 0 then words[#words + 1] = cur cur = {} end
				else
					cps[#cps + 1] = c
					cur[#cur + 1] = c
				end
			end
		end)
		if not ok then   -- 読めない文字がまざっている時は、読めたところまでで進める
			cps, words, cur = {}, {}, {}
		end
		if #cur > 0 then words[#words + 1] = cur end
		local parts, fparts = {}, {}
		for i, c in ipairs(cps) do
			parts[i] = utf8.char(c)
			fparts[i] = utf8.char(DAK[c] or c)
		end
		local p = { str = table.concat(parts), fstr = table.concat(fparts), cps = cps, n = #cps, words = words, bi = {}, nb = 0, uni = {}, nu = 0 }
		for i, c in ipairs(cps) do
			if not p.uni[c] then p.uni[c] = true p.nu = p.nu + 1 end
			local d = cps[i + 1]
			if d then
				local k = c * 2097152 + d
				if not p.bi[k] then p.bi[k] = true p.nb = p.nb + 1 end
			end
		end
		if cacheN > 6000 then cache, cacheN = {}, 0 end
		cache[text] = p
		cacheN = cacheN + 1
		return p
	end
	M.prepare = prepare
	function M.norm(s) return prepare(s).str end

	local GROUPS = {
		"光 ひかり ひかる ライト light 発光 はっこう glow グロー ネオン neon 輝く かがやく ぴかぴか 点灯 てんとう",
		"色 いろ カラー color colour 彩色 着色 塗る ぬる 色を変える",
		"単色 たんしょく ワンカラー 一色 ひとつの色",
		"グラデ グラデーション gradient 2色 3色 二色 三色 色の変化 ふたつの色",
		"虹 にじ レインボー rainbow 七色 なないろ ゲーミング gaming",
		"速さ はやさ スピード speed 速度 そくど 速い はやい 遅い おそい ゆっくり",
		"流れ ながれ 流れる ながれる フロー flow アニメ アニメーション animation 動き うごき 動く うごく",
		"明るさ あかるさ 明度 めいど brightness 暗さ くらさ 暗い くらい 明るい あかるい",
		"彩度 さいど あざやか 鮮やか 鮮やかさ saturation 鮮明 せんめい くすみ",
		"色相 しきそう hue 色合い いろあい",
		"透明 とうめい 透け すけすけ transparent transparency alpha 半透明 はんとうめい 透過 とうか",
		"反射 はんしゃ 映り込み うつりこみ 映る うつる 鏡 かがみ ミラー mirror reflect reflection リフレクション 水面 すいめん",
		"ツヤ つや 艶 光沢 こうたく gloss glossy shiny shine シャイン てかてか つるつる smooth なめらか 滑らか",
		"きらきら キラキラ ラメ glitter sparkle スパークル きらめき 輝き 星屑 ほしくず パウダー",
		"影 かげ シャドウ shadow 陰 日陰 ひかげ 暗がり",
		"水 みず ウォーター water 水たまり みずたまり puddle 池 いけ 海 うみ 川 かわ 雨 あめ レイン rain",
		"草 くさ グラス grass 芝 しば 芝生 しばふ 植物 しょくぶつ 緑 みどり green",
		"空 そら スカイ sky 背景 はいけい background 天気 てんき 天空 てんくう",
		"星 ほし スター star 星空 ほしぞら 銀河 ぎんが galaxy 宇宙 うちゅう スペース space 夜空 よぞら",
		"夜 よる ナイト night 夜景 やけい 夜だけ",
		"朝 あさ 朝焼け あさやけ 日の出 ひので サンライズ sunrise dawn 夕焼け ゆうやけ 夕方 ゆうがた サンセット sunset dusk 黄昏 たそがれ",
		"雲 くも クラウド cloud 曇り くもり",
		"雪 ゆき スノー snow 氷 こおり アイス ice 冷たい つめたい 凍る こおる フロスト frost 冬 ふゆ",
		"火 炎 ほのお ファイア fire 燃える もえる フレイム flame 熱い あつい",
		"煙 けむり スモーク smoke 霧 きり ミスト mist fog もや",
		"紙吹雪 かみふぶき コンフェッティ confetti パーティ party お祝い おいわい 花火 はなび firework",
		"雷 かみなり 稲妻 いなずま サンダー thunder lightning 電気 でんき 電撃 でんげき スパーク spark",
		"金 きん ゴールド gold 黄金 おうごん 金色 きんいろ",
		"銀 ぎん シルバー silver 銀色 ぎんいろ",
		"銅 どう コッパー copper ブロンズ bronze",
		"宝石 ほうせき ジェム gem ジュエル jewel ルビー ruby エメラルド emerald サファイア sapphire ダイヤ ダイヤモンド diamond 水晶 すいしょう クリスタル crystal アメジスト amethyst",
		"ガラス glass 硝子 ステンドグラス",
		"金属 きんぞく メタル metal 鉄 てつ iron スチール steel 鋼 はがね アルミ aluminum チタン titanium",
		"木 ウッド wood 木材 もくざい 木目 もくめ 丸太 まるた oak 樫",
		"石 ストーン stone 岩 いわ rock 大理石 だいりせき marble レンガ brick コンクリート concrete 砂利 じゃり",
		"砂 すな サンド sand 砂漠 さばく 土 つち ダート dirt 泥 どろ mud",
		"布 ぬの ファブリック fabric cloth 生地 きじ レザー leather 革 かわ デニム denim 毛糸 けいと",
		"プラスチック plastic ゴム rubber ビニール vinyl",
		"元に戻す もとにもどす 戻す もどす リセット reset 初期 しょき 初期化 しょきか クリア clear やめる 解除 かいじょ 取り消し とりけし 消す けす",
		"保存 ほぞん セーブ save 永久 えいきゅう 記録 きろく 固定 こてい ピン pin",
		"お気に入り おきにいり favorite fav ブックマーク bookmark",
		"最近 さいきん 履歴 りれき recent history 最近使った",
		"大きさ おおきさ サイズ size 拡大 かくだい 縮小 しゅくしょう 大きい おおきい 小さい ちいさい スケール scale 倍率 ばいりつ",
		"透明度 とうめいど 不透明 ふとうめい 透過度",
		"軽量化 けいりょうか 軽い かるい 軽く 最適化 さいてきか lag ラグ 重い おもい fps フレームレート 負荷 ふか 高速 こうそく 快適 かいてき 低スペ ていすぺ 軽量 けいりょう",
		"高画質化 こうがしつか 高画質 こうがしつ 高量化 こうりょうか 高量 画質 がしつ きれい 綺麗 キレイ クオリティ quality hd 美しい うつくしい graphics グラフィック 画質アップ 高品質 こうひんしつ 質感アップ",
		"視野 しや fov 画角 がかく 視点 してん ズーム zoom カメラ camera 広角 こうかく",
		"プレビュー preview 見本 みほん 3d 3dモデル モデル 試す ためす 試着 しちゃく",
		"ヘルプ help 説明 せつめい 使い方 つかいかた 説明書 せつめいしょ マニュアル manual 質問 しつもん 困った こまった",
		"テーマ theme テーマ色 アクセント accent スタイル style デザイン ui 見た目 みため 外観 がいかん 背景色 ぼかし blur",
		"回転 かいてん 回る まわる スピン spin ローテーション rotate ぐるぐる",
		"波 なみ ウェーブ wave 揺れ ゆれ 揺らぐ ゆらぐ パルス pulse 脈動 みゃくどう 明滅 めいめつ 点滅 てんめつ ブリンク blink フラッシュ flash ちかちか",
		"オーラ aura 縁取り ふちどり 輪郭 りんかく アウトライン outline 枠 わく 縁 ふち エッジ edge 角 かど 角の輝き",
		"深さ ふかさ 深み 立体 りったい 奥行き おくゆき 厚み あつみ depth",
		"スポット spot スポットライト 照明 しょうめい ランプ lamp 懐中電灯 かいちゅうでんとう 光源 こうげん",
		"経年劣化 けいねんれっか 古い ふるい さび 錆 汚れ よごれ ぼろぼろ 傷 きず ダメージ damage 劣化 れっか アンティーク antique ヴィンテージ vintage 風化 ふうか",
		"桜 さくら 花 はな フラワー flower 花びら はなびら blossom cherry 春 はる",
		"夏 なつ summer 真夏 まなつ",
		"秋 あき autumn fall 紅葉 もみじ 落ち葉 おちば 秋色 あきいろ",
		"季節 きせつ season 春夏秋冬 しゅんかしゅうとう",
		"お菓子 おかし キャンディ candy スイーツ sweets ケーキ cake チョコ chocolate 甘い あまい クッキー cookie ドーナツ donut",
		"ネオン neon サイバー cyber 蛍光 けいこう ブラックライト",
		"太陽 たいよう サン sun 日光 にっこう 日差し ひざし 昼 ひる 朝日 あさひ 光線 こうせん レイ ray rays 筋 すじ 光芒 こうぼう 太陽光",
		"ブルーム bloom にじみ 滲み ふんわり ソフト soft ぼやけ ボケ",
		"ふち ビネット vignette 周辺減光 しゅうへんげんこう 暗く くらく",
		"足もと あしもと 足元 接地 せっち 丸影 まるかげ ブロブ blob",
		"補正 ほせい 色補正 しきほせい カラコレ コントラスト contrast くっきり シャープ sharp",
		"時間 じかん 時刻 じこく タイム time 昼夜 ちゅうや 時間帯 じかんたい 日時 にちじ",
		"画面 がめん ウィンドウ window 窓 まど 表示 ひょうじ ボタン button 閉じる とじる 開く ひらく 位置 いち",
		"板 いた ボード board パレット pallet 選択 せんたく 全部の板 ぜんぶのいた 全板",
		"同時 どうじ 全部 ぜんぶ すべて 全て まとめて 一括 いっかつ all",
		"コピー copy 複製 ふくせい 他の板 ほかのいた 貼り付け はりつけ ペースト paste",
		"色違い いろちがい バリエーション variation 別の色 べつのいろ 配色 はいしょく palette カラーパレット",
		"ツートン 2トーン twotone 重ね かさね 上下 うえした 半分 はんぶん",
		"赤 あか レッド red 赤い あかい 紅 べに くれない 朱 あけ 赤色 あかいろ",
		"青 あお ブルー blue 青い あおい 藍 あい 紺 こん 青色 あおいろ",
		"緑 みどり グリーン green 緑色 みどりいろ 深緑 ふかみどり 若草 わかくさ",
		"黄 黄色 きいろ イエロー yellow 黄色い きいろい 黄金色",
		"橙 だいだい オレンジ orange 橙色 だいだいいろ 蜜柑色 みかんいろ",
		"紫 むらさき パープル purple バイオレット violet 紫色 むらさきいろ",
		"桃 もも ピンク pink 桃色 ももいろ 薄紅 うすべに",
		"白 しろ ホワイト white 白い しろい 白色 はくしょく 純白 じゅんぱく",
		"黒 くろ ブラック black 黒い くろい 黒色 こくしょく 漆黒 しっこく",
		"灰 はい グレー gray grey 灰色 はいいろ 鼠色 ねずみいろ",
		"茶 ちゃ ブラウン brown 茶色 ちゃいろ 焦げ茶 こげちゃ",
		"水色 みずいろ シアン cyan アクア aqua ターコイズ turquoise 空色 そらいろ 青緑 あおみどり",
		"シェーダー shader シェーダ 描画 びょうが 見た目の仕組み",
		"模様 もよう パターン pattern 柄 がら 縞 しま ストライプ stripe 水玉 みずたま ドット dot 格子 こうし チェック check 市松 いちまつ 柄物",
		"素材 そざい マテリアル material テクスチャ texture 質感 しつかん 生地 きじ",
	}
	local gWords = {}   -- gWords[組番号] = { そろえた言葉, ... }
	local gLen = {}     -- gLen[組番号][i] = その言葉の文字数
	local byWord = {}   -- byWord[そろえた言葉] = { 組番号, ... }
	for gi, line in ipairs(GROUPS) do
		local list = {}
		for w in string.gmatch(line, "%S+") do
			local s = prepare(w).str
			local c1 = utf8.codepoint(s, 1)
			if s ~= "" and not (utf8.len(s) == 1 and c1 >= 0x3041 and c1 <= 0x3096) then
				list[#list + 1] = s
				byWord[s] = byWord[s] or {}
				table.insert(byWord[s], gi)
			end
		end
		gWords[gi] = list
		local lens = {}
		for i, w in ipairs(list) do lens[i] = utf8.len(w) or 0 end
		gLen[gi] = lens
	end

	local function synonyms(qs, qn)
		local trig = {}   -- 組番号 → 重み
		local eq = byWord[qs]
		if eq then
			for _, gi in ipairs(eq) do trig[gi] = 1 end
		end
		for gi, list in ipairs(gWords) do
			if not trig[gi] then
				local lens = gLen[gi]
				for wi, w in ipairs(list) do
					local wl = lens[wi]
					if qn >= 2 and wl > qn and string.sub(w, 1, #qs) == qs then   -- 打っている途中 (ひか → ひかり)
						trig[gi] = 0.9
						break
					elseif wl >= 2 and wl < qn and find(qs, w, 1, true) then      -- 言葉の中に入っている (ネオンの光 → ネオン)
						trig[gi] = 0.8
						break
					end
				end
			end
		end
		local out, seen = {}, { [qs] = true }
		for gi, wt in pairs(trig) do
			for _, w in ipairs(gWords[gi]) do
				if not seen[w] then
					seen[w] = true
					out[#out + 1] = { w, 0.92 * wt }   -- 同じ意味 = ほぼ「ぴったり」(0.9をこえる)。打っている途中・言葉の中に入っている時は、少し下げる
				end
			end
		end
		return out
	end

	local function editDist(a, b, cap)
		local na, nb = #a, #b
		if abs(na - nb) > cap then return cap + 1 end
		local p2, p1, cur = {}, {}, {}
		for j = 0, nb do p1[j] = j end
		for i = 1, na do
			cur[0] = i
			local rowMin = i
			for j = 1, nb do
				local v = min(p1[j] + 1, cur[j - 1] + 1, p1[j - 1] + ((a[i] == b[j]) and 0 or 1))
				if i > 1 and j > 1 and a[i] == b[j - 1] and a[i - 1] == b[j] then v = min(v, p2[j - 2] + 1) end   -- 2文字の入れちがい
				cur[j] = v
				if v < rowMin then rowMin = v end
			end
			if rowMin > cap then return cap + 1 end
			p2, p1, cur = p1, cur, p2
		end
		return p1[nb]
	end

	local function plain(q, t)
		if q.n == 0 or t.n == 0 then return 0 end
		if t.str == q.str then return 1 end
		local p = find(t.str, q.str, 1, true)
		if p == 1 then return 0.97 end
		if p then return 0.9 end
		local best = 0
		if q.n >= 2 and (q.fstr ~= q.str or t.fstr ~= t.str) then   -- 濁点・半濁点のちがいだけなら、近い (るひー → ルビー)
			local fp = find(t.fstr, q.fstr, 1, true)
			if fp then best = (fp == 1) and 0.8 or 0.76 end
		end
		if q.n >= 2 and t.n >= 2 and q.nb > 0 then   -- 2文字のつながり (「ルビ」「ビー」など) がどれだけ同じか
			local common = 0
			for k in pairs(q.bi) do
				if t.bi[k] then common = common + 1 end
			end
			if common > 0 then
				local cover = common / q.nb
				local dice = 2 * common / (q.nb + t.nb)
				best = max(best, 0.86 * (0.7 * cover + 0.3 * dice))
			end
		end
		local uc = 0   -- 1文字ずつ見て、同じ文字がどれだけあるか (いちばん弱い手がかり)
		for c in pairs(q.uni) do
			if t.uni[c] then uc = uc + 1 end
		end
		if q.nu > 0 then best = max(best, 0.42 * uc / q.nu) end
		if q.n >= 3 and best < 0.74 then
			local ascii = q.ascii
			if ascii == nil then
				ascii = true
				for _, c in ipairs(q.cps) do
					if c >= 128 then ascii = false break end
				end
				q.ascii = ascii
			end
			if ascii or q.n >= 4 then
				for _, w in ipairs(t.words) do
					local d = editDist(q.cps, w, 2)
					if d == 1 then best = max(best, ascii and 0.74 or 0.62)
					elseif d == 2 and q.n >= 5 then best = max(best, 0.56) end
				end
			end
		end
		return best
	end

	function M.query(text)
		local raw = tostring(text or "")
		local Q = { raw = raw, tokens = {}, empty = true }
		local toks, cur = {}, {}
		pcall(function()
			for _, c in utf8.codes(raw) do
				if c <= 32 or c == 0x3000 or c == 0xA0 or c == 0x2C or c == 0xFF0C or c == 0x3001 then
					if #cur > 0 then toks[#toks + 1] = table.concat(cur) cur = {} end
				else
					cur[#cur + 1] = utf8.char(c)
				end
			end
		end)
		if #cur > 0 then toks[#toks + 1] = table.concat(cur) end
		local n = 0
		for _, tok in ipairs(toks) do
			local p = prepare(tok)
			if p.n > 0 and n < 4 then
				n = n + 1
				Q.tokens[n] = { p = p, syn = synonyms(p.str, p.n) }
			end
		end
		Q.empty = (n == 0)
		Q.joined = prepare(raw).str
		return Q
	end

	local function tokenScore(tk, t)
		local s = plain(tk.p, t)
		if s < 0.85 then
			for _, a in ipairs(tk.syn) do
				local w = a[2]
				if w > s then
					local pos = find(t.str, a[1], 1, true)
					if pos then
						local v = (t.str == a[1]) and w or w * 0.98
						if v > s then s = v end
					end
				end
			end
		end
		return s
	end

	local function bestOf(tk, x)
		if type(x) == "table" then
			local b = 0
			for _, el in ipairs(x) do
				local v = tokenScore(tk, prepare(el))
				if v > b then b = v end
			end
			return b
		end
		return tokenScore(tk, prepare(x))
	end
	local MORE_CAP = 0.89   -- 説明・英語名・IDだけに当たったものは、名前に当たったもの (0.9〜1) より下にする

	function M.score(Q, text, extra, more)
		if Q.empty then return 0 end
		local n = #Q.tokens
		local sum = 0
		for i = 1, n do
			local tk = Q.tokens[i]
			local v = bestOf(tk, text)
			if more and v < MORE_CAP then
				local m = bestOf(tk, more)
				if m > MORE_CAP then m = MORE_CAP end
				if m > v then v = m end
			end
			sum = sum + v
		end
		local s = sum / n
		if n > 1 and s >= 0.9 then s = 1 end
		if extra and extra ~= "" and s < 0.5 then
			local e = prepare(extra)
			local es = 0
			for i = 1, n do es = es + tokenScore(Q.tokens[i], e) end
			es = 0.45 * es / n   -- 見出しにだけ当たったものは、「近いもの」としてだけ使う (ぴったりにはしない)
			if es > s then s = es end
		end
		return s
	end

	local EXACT = 0.88   -- これ以上 = 「見つかった」(名前にふくまれる・同じ意味の言葉・説明にある)
	function M.pick(scores, maxShow)
		local n = #scores
		maxShow = maxShow or 150
		local order = {}
		local best, exact, good = 0, 0, 0
		for i = 1, n do
			order[i] = i
			local s = scores[i]
			if s > best then best = s end
			if s >= EXACT then exact = exact + 1 end
			if s >= 0.5 then good = good + 1 end
		end
		table.sort(order, function(a, b)
			if scores[a] ~= scores[b] then return scores[a] > scores[b] end
			return a < b
		end)
		local need, low
		if best >= EXACT then need, low = 3, 0.3 else need, low = 6, 0 end
		local shown = {}
		local count = 0
		for _, i in ipairs(order) do
			local s = scores[i]
			if count >= maxShow then break end
			if s >= 0.5 or (count < need and s >= low) then
				shown[i] = true
				count = count + 1
			else
				break
			end
		end
		local mode = (best >= EXACT) and "exact" or ((best >= 0.5) and "near" or ((best > 0) and "weak" or "none"))
		return shown, { best = best, exact = exact, good = good, shown = count, mode = mode }
	end

	return M
end)()
local applySkin, LOOKS, ANIMCFG, ENG = (function()
local function hasMat(n) return (pcall(function() return Enum.Material[n] end)) end
local MATERIAL_SET = {}
for _, n in ipairs({ "Plastic", "SmoothPlastic", "Wood", "WoodPlanks", "Metal", "DiamondPlate", "Foil", "Neon", "Glass", "Ice", "Marble", "Granite", "Slate", "Concrete", "Brick", "Cobblestone", "Sand", "Fabric", "ForceField",
	"Glacier", "Snow", "Mud", "Rubber", "Leather", "Plaster", "CeramicTiles", "Carpet", "Cardboard", "Basalt", "Pebble", "Limestone", "Sandstone", "CorrodedMetal", "CrackedLava",
	"Grass", "LeafyGrass", "Ground", "Asphalt", "Pavement", "Rock", "Salt", "ClayRoofTiles", "RoofShingles" }) do
	if hasMat(n) then MATERIAL_SET[n] = true end
end

local PRESETS = {
	Sunset = { Color = Color3.fromRGB(255, 120, 40), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 1.5, Range = 12 },
	Lava = { Color = Color3.fromRGB(255, 90, 20), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2.5, Range = 16 },
	Forest = { Color = Color3.fromRGB(50, 130, 60), Material = "Fabric", Reflectance = 0, Transparency = 0, Glow = 0, Range = 10 },
	Ghost = { Color = Color3.fromRGB(230, 240, 255), Material = "ForceField", Reflectance = 0, Transparency = 0.2, Glow = 1, Range = 12 },
	Sakura = { Color = Color3.fromRGB(255, 183, 205), Material = "SmoothPlastic", Reflectance = 0.05, Transparency = 0, Glow = 0.6, Range = 10 },
	Toxic = { Color = Color3.fromRGB(170, 255, 0), Material = "Neon", Reflectance = 0, Transparency = 0, Glow = 2, Range = 14 },
	Royal = { Color = Color3.fromRGB(88, 60, 200), Material = "Glass", Reflectance = 0.25, Transparency = 0.15, Glow = 1, Range = 12 },
}

local LOOKS = {}
do
	local function look(id, mat, r, g, b, refl, tr, glow)
		if hasMat(mat) then LOOKS[id] = { Color3.fromRGB(r, g, b), mat, refl or 0, tr or 0, glow or 0 } end
	end
	for _, e in ipairs({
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
		{ "Gold", "Metal", 255, 200, 70, 0.45 }, { "Silver", "Metal", 214, 218, 226, 0.5 }, { "Bronze", "Metal", 176, 122, 62, 0.35 }, { "Copper", "Metal", 200, 112, 72, 0.4 },
		{ "Brass", "Metal", 204, 172, 82, 0.38 }, { "Platinum", "Foil", 232, 235, 242, 0.55 }, { "Titanium", "Metal", 128, 140, 156, 0.4 }, { "Gunmetal", "Metal", 62, 68, 80, 0.35 },
		{ "Iron", "DiamondPlate", 98, 100, 108, 0.25 }, { "RoseGold", "Metal", 236, 160, 150, 0.42 }, { "BlackChrome", "Foil", 28, 30, 36, 0.75 }, { "Mirror", "Foil", 244, 247, 252, 0.92 },
		{ "Stainless", "Metal", 202, 206, 212, 0.5 }, { "Mithril", "Metal", 160, 232, 238, 0.5, 0, 0.5 }, { "Orichalcum", "Metal", 255, 140, 90, 0.45, 0, 0.5 },
		{ "Ruby", "Glass", 224, 30, 64, 0.2, 0.35 }, { "Sapphire", "Glass", 30, 72, 226, 0.2, 0.35 }, { "Emerald", "Glass", 30, 196, 112, 0.2, 0.35 }, { "Amethyst", "Glass", 154, 72, 226, 0.2, 0.35 },
		{ "Topaz", "Glass", 255, 192, 52, 0.2, 0.35 }, { "Aquamarine", "Glass", 112, 224, 234, 0.2, 0.4 }, { "Diamond", "Glass", 226, 246, 255, 0.4, 0.25 }, { "Amber", "Glass", 255, 172, 44, 0.15, 0.3 },
		{ "Jade", "Marble", 104, 194, 144, 0.18, 0.08 }, { "Obsidian", "Glass", 26, 22, 32, 0.32 }, { "Pearl", "SmoothPlastic", 246, 240, 236, 0.3 }, { "Crystal", "Glass", 214, 236, 255, 0.3, 0.3, 0.3 },
		{ "BlueGlass", "Glass", 120, 170, 232, 0.15, 0.4 }, { "SmokeGlass", "Glass", 62, 66, 72, 0.1, 0.45 }, { "FrostGlass", "SmoothPlastic", 236, 246, 250, 0, 0.4 }, { "Opal", "SmoothPlastic", 236, 238, 250, 0.35 },
		{ "Oak", "Wood", 172, 128, 78 }, { "Cherry", "Wood", 152, 72, 52, 0.05 }, { "Walnut", "Wood", 96, 66, 46 }, { "Birch", "WoodPlanks", 236, 216, 176 }, { "Bamboo", "WoodPlanks", 192, 202, 112 },
		{ "Ebony", "Wood", 36, 30, 28, 0.06 }, { "Pine", "WoodPlanks", 218, 172, 106 }, { "Mahogany", "Wood", 122, 52, 42, 0.05 }, { "Driftwood", "Wood", 172, 162, 146 }, { "Charred", "Wood", 46, 40, 36 },
		{ "BlackMarble", "Marble", 30, 30, 36, 0.22 }, { "PinkMarble", "Marble", 236, 202, 208, 0.15 }, { "GreenMarble", "Marble", 72, 122, 102, 0.15 }, { "Quartz", "Marble", 242, 238, 238, 0.22 },
		{ "Lapis", "Marble", 42, 72, 164, 0.2 }, { "WhiteBrick", "Brick", 226, 220, 212 }, { "MossyStone", "Cobblestone", 110, 128, 96 }, { "Gravel", "Pebble", 152, 150, 142 },
		{ "RedSand", "Sand", 208, 122, 82 }, { "Clay", "Mud", 192, 122, 88 }, { "Coal", "Basalt", 30, 30, 34, 0.08 }, { "Terracotta", "ClayRoofTiles", 206, 112, 76 },
		{ "Moss", "LeafyGrass", 74, 128, 56 }, { "Autumn", "LeafyGrass", 196, 112, 42 }, { "Water", "Glass", 92, 172, 232, 0.25, 0.5 }, { "DeepSea", "Glass", 20, 62, 142, 0.2, 0.35 },
		{ "Swamp", "Mud", 72, 92, 52 }, { "Cloud", "SmoothPlastic", 248, 250, 255, 0.1, 0.2 }, { "BlueIce", "Ice", 132, 192, 255, 0.2, 0.25 }, { "Frost", "Glacier", 226, 242, 252, 0.12, 0.05 },
		{ "SakuraPetal", "SmoothPlastic", 255, 208, 222, 0.05 }, { "Lawn", "Grass", 96, 172, 70 },
		{ "Ceramic", "SmoothPlastic", 246, 242, 232, 0.25 }, { "Porcelain", "CeramicTiles", 250, 250, 253, 0.15 }, { "RedLacquer", "SmoothPlastic", 132, 26, 32, 0.5 }, { "BlackLacquer", "SmoothPlastic", 24, 20, 22, 0.55 },
		{ "Paper", "Plaster", 248, 246, 240 }, { "Cork", "Cardboard", 206, 164, 114 }, { "Chalkboard", "Slate", 38, 62, 52 }, { "Carbon", "DiamondPlate", 28, 30, 36, 0.28 }, { "Milk", "SmoothPlastic", 252, 250, 246, 0.2 },
		{ "Denim", "Fabric", 70, 100, 162 }, { "Velvet", "Carpet", 94, 26, 84 }, { "Silk", "Fabric", 236, 222, 240, 0.15 }, { "Wool", "Carpet", 232, 202, 182 }, { "Canvas", "Fabric", 226, 216, 192 },
		{ "BlackLeather", "Leather", 30, 28, 30, 0.1 }, { "WhiteLeather", "Leather", 242, 240, 234, 0.1 }, { "RedLeather", "Leather", 150, 36, 40, 0.1 }, { "Linen", "Fabric", 220, 208, 184 },
		{ "Candy", "SmoothPlastic", 255, 150, 205, 0.3 }, { "Jelly", "SmoothPlastic", 255, 120, 160, 0.2, 0.35 }, { "Gummy", "SmoothPlastic", 120, 222, 92, 0.15, 0.3 }, { "Slime", "SmoothPlastic", 112, 232, 92, 0.25, 0.3, 0.3 },
		{ "Chocolate", "SmoothPlastic", 82, 46, 32, 0.1 }, { "Marshmallow", "Plaster", 255, 246, 250 }, { "Cheese", "SmoothPlastic", 255, 206, 72, 0.05 }, { "Bubblegum", "SmoothPlastic", 255, 122, 190, 0.2 },
		{ "Balloon", "SmoothPlastic", 238, 70, 70, 0.35 }, { "Lemon", "SmoothPlastic", 255, 236, 80, 0.15 }, { "Mint", "SmoothPlastic", 150, 240, 200, 0.1 }, { "Grape", "SmoothPlastic", 130, 70, 190, 0.25, 0.15 },
		{ "Peach", "SmoothPlastic", 255, 190, 160, 0.1 },
		{ "NeonPink", "Neon", 255, 70, 190, 0, 0, 1.8 }, { "NeonBlue", "Neon", 56, 189, 248, 0, 0, 1.8 }, { "NeonGreen", "Neon", 60, 255, 130, 0, 0, 1.8 }, { "NeonOrange", "Neon", 255, 140, 40, 0, 0, 1.8 },
		{ "NeonPurple", "Neon", 170, 90, 255, 0, 0, 1.8 }, { "NeonRed", "Neon", 255, 50, 60, 0, 0, 1.8 }, { "NeonYellow", "Neon", 255, 240, 70, 0, 0, 1.8 }, { "NeonWhite", "Neon", 245, 250, 255, 0, 0, 1.6 },
		{ "Plasma", "Neon", 176, 124, 255, 0, 0, 2.4 }, { "Magma", "CrackedLava", 255, 64, 22, 0, 0, 1.6 }, { "Radioactive", "Neon", 170, 255, 0, 0, 0, 2 }, { "Hologram", "ForceField", 100, 220, 255, 0, 0.3, 1 },
		{ "Aura", "ForceField", 255, 200, 255, 0, 0.25, 1 }, { "Moonlight", "ForceField", 220, 235, 255, 0, 0.2, 1.2 }, { "Sunbeam", "Neon", 255, 220, 120, 0, 0, 2 },
	}) do
		look(table.unpack(e))
	end
end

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
	add("Meadow", { Color = C(110, 190, 80), Material = "Grass", Sky = 1, Var = 0.2, Fx = { "leaves" }, FxTint = C(120, 210, 80), FxMul = 0.7 })
	add("Autumn", { Color = C(235, 130, 40), Material = "Wood", Var = 0.3, Sky = 2, Grad = { a = C(255, 200, 60), c = C(235, 110, 30), b = C(160, 50, 25), axis = "Y" }, Fx = { "leaves" } })
	add("MossyRuins", { Color = C(110, 130, 100), Material = "Cobblestone", Wk = { 3, 0.8 }, Var = 0.35, Fx = { "mist" }, FxTint = C(200, 230, 200), FxMul = 0.7 })
	add("Desert", { Color = C(222, 184, 120), Material = "Sand", Sky = 10, Wk = { 6, 0.5 }, Fx = { "mist" }, FxTint = C(235, 205, 150), FxMul = 0.5 })
	add("Rainforest", { Color = C(50, 140, 70), Material = "LeafyGrass", Reflectance = 0.1, GlossStyle = 5, Sky = 9, Glow = 0.5, GlowColor = C(150, 255, 170), Fx = { "droplets", "mist" }, FxTint = C(190, 255, 200) })
	add("Volcano", { Color = C(50, 40, 40), Material = "Basalt", Grad = { a = C(40, 30, 30), c = C(160, 50, 20), b = C(255, 110, 20), axis = "Y" }, Glow = 2, GlowColor = C(255, 110, 30),
		Fx = { "fire", "embers", "smoke" }, FireSize = 4, Pulse = { 0.6, "Fire" }, Wk = { 10, 0.4 }, SmokeCol = 2 })
	add("Campfire", { Color = C(90, 60, 40), Material = "Wood", Glow = 2.4, Range = 18, GlowColor = C(255, 150, 60), GCol2 = C(255, 200, 90), GMode = "Blend", GSpeed = 0.5, Pulse = { 1.4, "Fire" },
		Fx = { "fire", "embers", "smoke" }, FireSize = 5, Wk = { 5, 0.5 } })
	add("Torch", { Color = C(110, 70, 45), Material = "Wood", Glow = 2.2, GlowColor = C(255, 160, 60), Pulse = { 1.2, "Flicker" }, Fx = { "fire" }, FireSize = 4 })
	add("Sun", { Color = C(255, 220, 90), Material = "Neon", Glow = 3.2, Range = 24, GlowColor = C(255, 230, 140), Pulse = { 0.25, "Breath" }, Fx = { "halo" }, Sparkle = { 40, 0.4 } })
	add("Thunder", { Color = C(170, 200, 255), Material = "Neon", Glow = 3.5, Range = 26, GlowColor = C(190, 210, 255), Pulse = { 1.1, "Lightning", true }, Fx = { "electric" }, Sparkle = { 30, 0.3 }, OutlineCol = C(200, 220, 255) })
	add("Furnace", { Color = C(120, 70, 50), Material = "Metal", Reflectance = 0.2, Wk = { 5, 0.6 }, Grad = { a = C(60, 40, 40), b = C(255, 100, 30), axis = "Y" }, Glow = 2.6, GlowColor = C(255, 120, 40),
		Pulse = { 0.7, "Fire", true }, Fx = { "embers" } })
	add("NeonTube", { Color = C(255, 60, 190), Material = "Neon", Glow = 3, Range = 16, GlowColor = C(255, 80, 200), Pulse = { 0.9, "Neon" }, OutlineCol = C(255, 120, 220), OFill = 0.35, Fx = { "halo" } })
	add("DeepSea", { Color = C(10, 90, 150), Material = "Glass", Transparency = 0.25, Reflectance = 0.6, GlossStyle = 10, Sky = 12, Glow = 1, GlowColor = C(80, 220, 255),
		Grad = { a = C(5, 20, 70), c = C(10, 90, 150), b = C(60, 210, 230), axis = "Y", flow = 0.08 }, Pulse = { 0.3, "Drift" }, Fx = { "bubbles", "droplets" } })
	add("GlacierBlue", { Color = C(170, 225, 245), Material = "Glacier", Reflectance = 0.5, GlossStyle = 3, Sky = 14, Wk = { 8, 0.6 }, Glow = 0.8, GlowColor = C(200, 240, 255), Fx = { "snow", "mist" } })
	add("RainyDay", { Color = C(70, 86, 104), Material = "Slate", Reflectance = 0.55, GlossStyle = 5, Sky = 8, Fx = { "rain", "mist" }, FxTint = C(170, 200, 230) })
	add("Coral", { Color = C(255, 140, 120), Material = "SmoothPlastic", Reflectance = 0.4, GlossStyle = 6, Sky = 12, Grad = { a = C(255, 120, 140), c = C(255, 170, 90), b = C(255, 230, 150), axis = "X" },
		Fx = { "bubbles" }, Sparkle = { 16, 0.25 }, Glow = 0.5, GlowColor = C(255, 170, 140) })
	add("Waterfall", { Color = C(170, 225, 255), Material = "Glass", Transparency = 0.15, Reflectance = 0.6, GlossStyle = 10, Grad = { a = C(255, 255, 255), c = C(170, 225, 255), b = C(60, 150, 220), axis = "Y", flow = 0.35 },
		Fx = { "mist", "droplets" } })
	add("DigitalRain", { Color = C(6, 20, 10), Material = "Metal", Reflectance = 0.4, GlossStyle = 4, Glow = 2, GlowColor = C(60, 255, 120), Pulse = { 2.5, "Glitch" }, Fx = { "rain" }, FxTint = C(60, 255, 120), OutlineCol = C(60, 255, 120) })
	add("Spaceship", { Color = C(150, 165, 185), Material = "Metal", Reflectance = 0.6, GlossStyle = 4, Sky = 11, Glow = 1.4, GlowColor = C(110, 190, 255), OutlineCol = C(110, 190, 255), OFill = 0.1, Sheen = 0.35, Edge = 0.6, EdgeCol = 3, Pulse = { 0.4, "Sine" } })
	add("PlasmaBall", { Color = C(130, 60, 230), Material = "Neon", Glow = 3, Range = 20, GlowColor = C(170, 110, 255), GCol2 = C(90, 200, 255), GMode = "Blend", GSpeed = 0.6, Pulse = { 1.6, "Neon" }, Fx = { "electric" } })
	add("LaserRed", { Color = C(255, 30, 40), Material = "Neon", Glow = 3, Range = 16, GlowColor = C(255, 50, 50), Pulse = { 2, "Strobe" }, Fx = { "halo" } })
	add("Stealth", { Color = C(18, 20, 24), Material = "SmoothPlastic", Reflectance = 0.2, GlossStyle = 2, Edge = 0.8, Glow = 0.5, GlowColor = C(0, 255, 200), Night = true, Pulse = { 0.2, "Drift" }, OutlineCol = C(0, 255, 200) })
	add("Android", { Color = C(240, 244, 248), Material = "CeramicTiles", Reflectance = 0.4, GlossStyle = 7, Glow = 1.2, GlowColor = C(0, 230, 255), OutlineCol = C(0, 230, 255), OFill = 0.08, Pulse = { 0.6, "Beat" }, Edge = 0.5, EdgeCol = 3 })
	add("Bubblegum", { Color = C(255, 120, 190), Material = "SmoothPlastic", Reflectance = 0.85, GlossStyle = 1, Grad = { a = C(255, 110, 190), b = C(255, 200, 230), axis = "Y" }, Sparkle = { 20, 0.3 }, Fx = { "bubbles" }, FxTint = C(255, 170, 220) })
	add("RainbowPop", { Color = C(255, 150, 200), Material = "SmoothPlastic", Reflectance = 0.8, GlossStyle = 1, Rainbow = { 0.18, 0.85, 0.6 }, Fx = { "confetti" }, Sparkle = { 30, 0.3 } })
	add("LemonSoda", { Color = C(255, 240, 90), Material = "SmoothPlastic", Transparency = 0.3, Reflectance = 0.5, GlossStyle = 5, Glow = 0.6, GlowColor = C(255, 245, 120), Fx = { "bubbles" }, FxTint = C(255, 250, 150) })
	add("PuruJelly", { Color = C(255, 100, 170), Material = "SmoothPlastic", Transparency = 0.3, Reflectance = 0.6, GlossStyle = 12, Glow = 0.8, GlowColor = C(255, 120, 190), Pulse = { 0.9, "Wobble", true, 0.5 }, Sparkle = { 10, 0.25 } })
	add("CottonCandy", { Color = C(255, 190, 230), Material = "Fabric", Reflectance = 0.1, Grad = { a = C(255, 170, 220), c = C(255, 255, 255), b = C(150, 200, 255), axis = "X", flow = 0.08 }, Fx = { "mist" }, FxTint = C(255, 200, 240), Sparkle = { 18, 0.3 } })
	add("Party", { Color = C(255, 90, 200), Material = "SmoothPlastic", Reflectance = 0.6, GlossStyle = 1, Glow = 2.6, GlowColor = C(255, 90, 200), GMode = "Hue", GSpeed = 0.8, Pulse = { 2, "Beat", true, 0.6 }, Fx = { "confetti" }, Sparkle = { 40, 0.35 } })
	add("GoldKing", { Color = C(255, 200, 60), Material = "Metal", Reflectance = 0.95, GlossStyle = 11, Glow = 0.6, GlowColor = C(255, 210, 100), Sheen = 0.5, SheenCol = 2, Edge = 0.7, EdgeCol = 2, Sparkle = { 20, 0.3 } })
	add("DiamondKing", { Color = C(225, 245, 255), Material = "Glass", Transparency = 0.15, Reflectance = 0.9, GlossStyle = 8, Sky = 14, Glow = 0.8, GlowColor = C(220, 240, 255), Sheen = 0.6, SheenCol = 3, Edge = 0.9, EdgeCol = 6, Sparkle = { 50, 0.35 } })
	add("RubyRed", { Color = C(230, 20, 60), Material = "Glass", Transparency = 0.2, Reflectance = 0.6, GlossStyle = 8, Glow = 1.4, GlowColor = C(255, 40, 80), Sparkle = { 26, 0.3 }, Sheen = 0.4, SheenCol = 7, Edge = 0.6 })
	add("EmeraldGreen", { Color = C(20, 190, 100), Material = "Glass", Transparency = 0.2, Reflectance = 0.6, GlossStyle = 8, Glow = 1.4, GlowColor = C(60, 255, 140), Sparkle = { 26, 0.3 }, Sheen = 0.4, SheenCol = 6, Edge = 0.6, EdgeCol = 5 })
	add("PlatinumMirror", { Color = C(230, 234, 240), Material = "Foil", Reflectance = 1, GlossStyle = 13, Edge = 0.8, Sheen = 0.3, SheenCol = 4 })
	add("BlackGold", { Color = C(40, 34, 20), Material = "Metal", Reflectance = 0.7, GlossStyle = 11, Grad = { a = C(15, 14, 18), c = C(60, 48, 20), b = C(255, 200, 60), axis = "X" }, Sheen = 0.5, SheenCol = 2, Edge = 0.8, EdgeCol = 2 })
	add("Moonlight", { Color = C(190, 205, 235), Material = "SmoothPlastic", Reflectance = 0.5, GlossStyle = 6, Sky = 3, Glow = 1.3, GlowColor = C(190, 215, 255), Night = true, Fx = { "halo", "mist" }, FxTint = C(190, 210, 255), Pulse = { 0.2, "Breath" } })
	add("Ghost2", { Color = C(225, 250, 240), Material = "ForceField", Transparency = 0.3, Glow = 1.4, GlowColor = C(160, 255, 210), Fx = { "mist", "firefly" }, FxTint = C(170, 255, 220), Pulse = { 0.35, "Drift" } })
	add("DarkKnight", { Color = C(24, 26, 34), Material = "Metal", Reflectance = 0.6, GlossStyle = 4, Sky = 3, Glow = 1.2, GlowColor = C(150, 90, 255), OutlineCol = C(150, 90, 255), OFill = 0.1, Edge = 0.8, EdgeCol = 3 })
	add("Haunted", { Color = C(60, 30, 80), Material = "Slate", Wk = { 10, 0.6 }, Var = 0.3, Glow = 1.5, GlowColor = C(120, 255, 120), Pulse = { 0.8, "Neon" }, Fx = { "mist", "firefly" }, FxTint = C(130, 255, 150) })
	add("Shadow", { Color = C(12, 10, 16), Material = "SmoothPlastic", Reflectance = 0.3, GlossStyle = 11, Sky = 3, Glow = 1, GlowColor = C(255, 40, 80), Pulse = { 0.25, "Breath" }, Fx = { "mist" }, FxTint = C(90, 40, 110) })
	add("Christmas", { Color = C(200, 30, 40), Material = "SmoothPlastic", Reflectance = 0.6, GlossStyle = 1, Grad = { a = C(200, 30, 40), c = C(255, 255, 255), b = C(30, 140, 70), axis = "X", stripes = 6 },
		Glow = 1, GlowColor = C(255, 230, 170), Fx = { "snow" }, Sparkle = { 30, 0.3 } })
	add("Halloween", { Color = C(255, 120, 20), Material = "SmoothPlastic", Reflectance = 0.3, Grad = { a = C(255, 120, 20), b = C(90, 30, 140), axis = "Y" }, Glow = 2, GlowColor = C(255, 130, 30),
		Pulse = { 0.9, "Flicker" }, Fx = { "mist", "firefly" }, FxTint = C(255, 150, 50) })
	add("Festival", { Color = C(210, 40, 40), Material = "Fabric", Glow = 2.2, GlowColor = C(255, 170, 80), Pulse = { 1, "Flicker" }, Sparkle = { 22, 0.3 }, Fx = { "embers" } })
	add("NewYear", { Color = C(190, 20, 30), Material = "Metal", Reflectance = 0.5, GlossStyle = 11, Grad = { a = C(190, 20, 30), b = C(255, 200, 60), axis = "Y" }, Sheen = 0.4, SheenCol = 2, Fx = { "confetti" }, ConfCol = 2, Sparkle = { 30, 0.3 } })
	add("Valentine", { Color = C(255, 100, 150), Material = "SmoothPlastic", Reflectance = 0.6, GlossStyle = 7, Glow = 1.4, GlowColor = C(255, 90, 150), Pulse = { 1.1, "Beat", true }, Sparkle = { 26, 0.3 }, Fx = { "sakura" }, FxTint = C(255, 120, 170) })

	basic("Steel", "Metal", 130, 140, 156, 0.45)
	basic("Lavender", "SmoothPlastic", 190, 170, 240, 0.1)
	basic("Cocoa", "SmoothPlastic", 110, 70, 50, 0.05)
	basic("Midnight", "SmoothPlastic", 20, 24, 60, 0.2, 0, 0.3)
	basic("Coral2", "SmoothPlastic", 255, 120, 120, 0.1)
	basic("SkyBlue", "SmoothPlastic", 130, 200, 255, 0.1)
	basic("Sunflower", "Neon", 255, 210, 40, 0, 0, 1.5)
end

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local ANIM_TAG = "PalletStudioAnim"   -- 動きのある板に付ける目印 (この画面のアニメ担当が見つける)
local GLOW_TAG = "PalletStudioGlow"   -- 発光(光)がある板に付ける目印 (速く動く板の光を、この画面で見守る担当が見つける)

local orig = setmetatable({}, { __mode = "k" })
local stateOf = setmetatable({}, { __mode = "k" })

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

local function setCol(p, c)
	p.Color = c
	p:SetAttribute("PS_Col", c)
end

local function lerpC(a, b, t)
	return Color3.new(a.R + (b.R - a.R) * t, a.G + (b.G - a.G) * t, a.B + (b.B - a.B) * t)
end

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

local ANIM_ATTRS = { "PS_Rb", "PS_RbSpeed", "PS_RbSat", "PS_RbSpread", "PS_Pulse", "PS_PulseStyle", "PS_PulseBody", "PS_Flow",
	"PS_GA", "PS_GB", "PS_GC", "PS_GRev", "PS_GMid", "PS_GStripes", "PS_GlowB", "PS_GlowCol",
	"PS_PulseDepth", "PS_PulseWave", "PS_GMode", "PS_GlowCol2", "PS_GlowCol3", "PS_GSpeed", "PS_Night", "PS_Sheen", "PS_FId" }
local function syncAnim(model)
	local s = st(model)
	local g = s.grad
	local flow = g and (g.flow or 0) or 0
	local gm = s.gmode or "Solid"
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

local SK = {}
SK.stripClone = stripClone   -- (a2_base) 見た目に関係ない物を外した複製
function SK.template()       -- 控えておいた「元の姿」の板 (無ければ nil)
	if tplRef then return tplRef end
	local ok, t = pcall(function() return game:GetService("ReplicatedStorage"):FindFirstChild(TPL_NAME) end)
	return ok and t or nil
end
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
	local LUTN = 256
	function SK.cycLUT(cfg)
		local lut = {}
		for i = 0, LUTN - 1 do lut[i + 1] = cycAt(cfg, i / LUTN) end
		lut[LUTN + 1] = lut[1]
		lut[LUTN + 2] = lut[1]   -- (x が -1e-17 のような時、x % 1 が 1.0 ちょうどになることがあるので、もう1つ余分に)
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
	function SK.lutAt(lut, x)
		local f = (x % 1) * LUTN
		if f ~= f then f = 0 end
		local i = math.floor(f)
		local k = f - i
		local c1, c2 = lut[i + 1], lut[i + 2]
		return Color3.new(c1.R + (c2.R - c1.R) * k, c1.G + (c2.G - c1.G) * k, c1.B + (c2.B - c1.B) * k)
	end
	function SK.flowKeys(ts)
		return math.clamp(math.ceil(math.abs(ts) * 12) + 4, 5, 14)
	end
	function SK.flowVec(ang)
		local r = math.rad(ang or 0)
		return Vector3.new(math.cos(r), 0, math.sin(r))
	end
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end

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
	local function pickFlowAngle()
		if math.random() < 0.7 then
			return (45 + 90 * math.random(0, 3) + math.random(-26, 26)) % 360
		end
		return math.random() * 360
	end
	SK.pickFlowAngle = pickFlowAngle
	function SK.flowPhase(speed)
		local ok, t = pcall(function() return workspace:GetServerTimeNow() end)
		if not ok or type(t) ~= "number" then t = os.clock() end
		return (t * speed) % 1
	end

	local FACES = {
		{ "Front", Vector3.new(-1, 0, 0), Vector3.new(0, 1, 0) },
		{ "Back", Vector3.new(1, 0, 0), Vector3.new(0, 1, 0) },
		{ "Left", Vector3.new(0, 0, 1), Vector3.new(0, 1, 0) },
		{ "Right", Vector3.new(0, 0, -1), Vector3.new(0, 1, 0) },
		{ "Top", Vector3.new(0, 0, -1), Vector3.new(-1, 0, 0) },
	}
	local FORDER = { FACES[5], FACES[1], FACES[2], FACES[3], FACES[4] }
	SK.FACES = FACES   -- (プレビューが、面の向きを同じ決まりで読むため)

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

	local function dot(a, b) return a.X * b.X + a.Y * b.Y + a.Z * b.Z end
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
	local function faceDir(e, f, p, D, span, lo, topFlip)
		local fr, fu = f[2], f[3]
		if f[1] == "Top" and topFlip then fr, fu = -fr, -fu end   -- 上面だけ向きが逆に見える時の保険 (axisInfo版と同じ)
		local z = p.Size
		local w = math.abs(fr.X) * z.X + math.abs(fr.Y) * z.Y + math.abs(fr.Z) * z.Z
		local h = math.abs(fu.X) * z.X + math.abs(fu.Y) * z.Y + math.abs(fu.Z) * z.Z
		local R = e.rel:VectorToWorldSpace(fr)
		local U = e.rel:VectorToWorldSpace(fu)
		local a, b = dot(D, R), dot(D, U)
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
	local function effLI(p)
		local ok, nm = pcall(function() return p.Material.Name end)
		if ok and (nm == "Neon" or nm == "ForceField") then return 0 end
		return 1
	end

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
	local function ovInvalidate(model)
		local ov = st(model).ov
		if ov and ov.queued then
			ov.jobs = nil
			ov.i = 1
		end
	end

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

	function SK.assignT(model, parts)
		local exX, spX = axisInfo(model, parts, 1)
		local exZ, spZ = axisInfo(model, parts, 3)
		local ex = (spX >= spZ) and exX or exZ
		for i, p in ipairs(parts) do
			p:SetAttribute("PS_T", (ex[i].ta + ex[i].tb) / 2)
		end
	end

	function SK.assignW(model, parts)
		local exX, spX = axisInfo(model, parts, 1)
		local exZ, spZ = axisInfo(model, parts, 3)
		local ex = (spX >= spZ) and exX or exZ
		for i, p in ipairs(parts) do
			p:SetAttribute("PS_W", (ex[i].ta + ex[i].tb) / 2)
		end
	end

	function SK.setHeights(model, parts)
		local s = st(model)
		local ex, span = axisInfo(model, parts, 2)
		local wh = {}
		for i = 1, #parts do
			wh[i] = (span > 1e-3) and (ex[i].ta + ex[i].tb) / 2 or 0.5
		end
		s.wh = wh
	end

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
			direct = true
		elseif mode == "Checker" then   -- ちどりがけ (市松)
			local other = (long == exX) and exZ or exX
			for i = 1, n do
				local a, b = cen(long[i]), cen(other[i])
				sel[i] = (math.floor(a * 4 - 1e-6) + math.floor(b * 2 - 1e-6)) % 2 == 0
				score[i] = sel[i] and 1 or 0
			end
			direct = true
		elseif mode == "Inner" then   -- まんなかの半分 (Outer の反対)
			for i = 1, n do
				local dx = (spX > 1e-3) and math.abs(cen(exX[i]) - 0.5) or 0
				local dz = (spZ > 1e-3) and math.abs(cen(exZ[i]) - 0.5) or 0
				score[i] = -math.max(dx, dz) + i * 1e-6
			end
		elseif mode == "Outer" then
			for i = 1, n do
				local dx = (spX > 1e-3) and math.abs(cen(exX[i]) - 0.5) or 0
				local dz = (spZ > 1e-3) and math.abs(cen(exZ[i]) - 0.5) or 0
				score[i] = math.max(dx, dz) + i * 1e-6
			end
		else   -- Random: パーツの番号から決める (毎回同じ結果になる)
			for i = 1, n do score[i] = ((i * 7919 + 13) % 101) / 101 end
		end
		local set, c = {}, 0
		if direct then
			for i = 1, n do
				if sel[i] then set[parts[i]] = true c = c + 1 end
			end
		end
		if (not direct or c == 0 or c >= n) and n >= 2 then   -- 基準だけでは決まらない / 全部・ゼロになった時は、点数の上から半分
			set, c = {}, 0
			local order = {}
			for i = 1, n do order[i] = i end
			table.sort(order, function(a, b)
				if score[a] ~= score[b] then return score[a] > score[b] end
				return a < b
			end)
			for r = 1, math.max(1, math.floor(n / 2)) do set[parts[order[r]]] = true end
		end
		return set
	end

	function SK.sheen(model, parts, speed)
		local s = st(model)
		local was = (s.sheen or 0) > 0
		if speed > 0 then
			s.sheen = speed
			SK.assignW(model, parts)
			if not was then ovTouch(model) end   -- 付けたばかりの時だけ、層を作る (速さだけ変える時は作り直さない)
		else
			s.sheen = nil
			if s.hasSheen then
				dropLayers(model, { "Sheen" })
				s.hasSheen = nil
			end
			ovInvalidate(model)
		end
		syncAnim(model)
	end
	function SK.edge(model, parts, v)
		local s = st(model)
		if v > 0 then
			s.edge = v
			ovTouch(model)
		else
			s.edge = nil
			if s.hasEdge then
				dropLayers(model, { "Edge" })
				s.hasEdge = nil
			end
			ovInvalidate(model)
		end
	end
	function SK.relayer(model) ovTouch(model) end   -- 重ね貼りの設定を変えた時に、作り直し/更新を頼む
end

do
	function SK.neon(model, parts, on)
		local s = st(model)
		if on then
			s.neonSaved = s.neonSaved or {}
			for _, p in ipairs(parts) do
				remember(p)
				if s.neonSaved[p] == nil then s.neonSaved[p] = p.Material end
				p.Material = Enum.Material.Neon
			end
			s.neon = true
		else
			if s.neonSaved then
				for _, p in ipairs(parts) do
					local m = s.neonSaved[p]
					if m ~= nil and p.Material == Enum.Material.Neon then p.Material = m end
				end
			end
			s.neonSaved = nil
			s.neon = nil
		end
		SK.refreshGradTr(model, parts)   -- 素材が変わると、重ね貼りの透け具合の決まりも変わる (ネオンは透かさない)
	end

	function SK.rainbow(model, parts, on)
		local s = st(model)
		if on then
			SK.clearGrad(model)
			for _, p in ipairs(parts) do
				remember(p)
				if p:GetAttribute("PS_Col") == nil then p:SetAttribute("PS_Col", p.Color) end   -- 止めた時に戻す色
			end
			SK.assignT(model, parts)
			s.rainbow = true
		else
			s.rainbow = nil
		end
		syncAnim(model)
	end
end

local FX = {}
local FX_NAMES = { "fire", "smoke", "sparkle", "confetti", "snow", "sakura", "firefly", "bubbles", "embers", "electric", "stardust", "leaves", "droplets", "magic", "mist", "halo", "rain", "trail" }
local FX_TEX = {
	fire = "rbxasset://textures/particles/fire_main.dds",
	smoke = "rbxasset://textures/particles/smoke_main.dds",
	spark = "rbxasset://textures/particles/sparkles_main.dds",
}
local FIRE_COLORS = {
	{ Color3.fromRGB(255, 240, 170), Color3.fromRGB(255, 150, 40), Color3.fromRGB(225, 60, 20), Color3.fromRGB(50, 20, 15) },      -- 1 通常
	{ Color3.fromRGB(200, 235, 255), Color3.fromRGB(70, 150, 255), Color3.fromRGB(30, 70, 220), Color3.fromRGB(10, 15, 50) },      -- 2 青
	{ Color3.fromRGB(220, 255, 200), Color3.fromRGB(80, 255, 120), Color3.fromRGB(20, 170, 70), Color3.fromRGB(5, 40, 20) },       -- 3 緑
	{ Color3.fromRGB(240, 215, 255), Color3.fromRGB(180, 100, 255), Color3.fromRGB(110, 40, 200), Color3.fromRGB(25, 10, 50) },    -- 4 紫
	{ Color3.fromRGB(255, 225, 240), Color3.fromRGB(255, 110, 190), Color3.fromRGB(210, 40, 130), Color3.fromRGB(50, 10, 35) },    -- 5 ピンク
	{ Color3.fromRGB(255, 250, 200), Color3.fromRGB(255, 215, 90), Color3.fromRGB(230, 160, 30), Color3.fromRGB(60, 40, 10) },     -- 6 金
	{ Color3.fromRGB(255, 255, 255), Color3.fromRGB(235, 240, 255), Color3.fromRGB(190, 200, 225), Color3.fromRGB(40, 45, 60) },   -- 7 白
	{ Color3.fromRGB(255, 170, 150), Color3.fromRGB(230, 40, 30), Color3.fromRGB(120, 10, 20), Color3.fromRGB(15, 0, 5) },         -- 8 地獄 (赤黒)
	{ Color3.fromRGB(210, 190, 255), Color3.fromRGB(110, 70, 170), Color3.fromRGB(45, 20, 80), Color3.fromRGB(8, 4, 16) },         -- 9 闇 (黒紫)
	{ Color3.fromRGB(255, 120, 120), Color3.fromRGB(255, 230, 90), Color3.fromRGB(90, 230, 255), Color3.fromRGB(200, 100, 255) },  -- 10 虹
}
local SMOKE_COLORS = {
	{ Color3.fromRGB(120, 120, 126), Color3.fromRGB(205, 205, 212) },   -- 1 グレー
	{ Color3.fromRGB(20, 20, 24), Color3.fromRGB(80, 80, 88) },         -- 2 黒
	{ Color3.fromRGB(235, 235, 240), Color3.fromRGB(255, 255, 255) },   -- 3 白
	{ Color3.fromRGB(90, 50, 140), Color3.fromRGB(190, 140, 230) },     -- 4 紫
	{ Color3.fromRGB(230, 120, 170), Color3.fromRGB(255, 200, 225) },   -- 5 ピンク
	{ Color3.fromRGB(70, 110, 190), Color3.fromRGB(170, 200, 245) },    -- 6 青
	{ Color3.fromRGB(60, 130, 70), Color3.fromRGB(160, 220, 150) },     -- 7 緑
}
local CONF_COLORS = {
	false,   -- 1 にじ色 (下で作る)
	{ Color3.fromRGB(255, 215, 90), Color3.fromRGB(235, 235, 245), Color3.fromRGB(255, 240, 190), Color3.fromRGB(200, 205, 220) },       -- 2 金と銀
	{ Color3.fromRGB(255, 190, 215), Color3.fromRGB(190, 225, 255), Color3.fromRGB(255, 245, 190), Color3.fromRGB(205, 255, 220) },      -- 3 パステル
	{ Color3.fromRGB(230, 40, 50), Color3.fromRGB(40, 170, 80), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 205, 70) },          -- 4 赤と緑
	{ Color3.fromRGB(235, 245, 255), Color3.fromRGB(150, 200, 255), Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 220, 250) },      -- 5 雪の色
	{ Color3.fromRGB(255, 120, 170), Color3.fromRGB(255, 190, 215), Color3.fromRGB(255, 80, 130), Color3.fromRGB(255, 225, 235) },      -- 6 ピンク
}
local function lumOf(c) return 0.3 * c.R + 0.59 * c.G + 0.11 * c.B end
local function tc(s, c)
	local t = s.fxTint
	if not t then return c end
	local l = lumOf(c)
	return Color3.new(t.R * l, t.G * l, t.B * l)
end
local function seqN(list, zs)
	local k = {}
	for _, a in ipairs(list) do k[#k + 1] = NumberSequenceKeypoint.new(a[1], a[2] * (zs or 1)) end
	return NumberSequence.new(k)
end
local function seqC(list, s)
	local k = {}
	for _, a in ipairs(list) do k[#k + 1] = ColorSequenceKeypoint.new(a[1], s and tc(s, a[2]) or a[2]) end
	return ColorSequence.new(k)
end
local function oneC(s, c) return seqC({ { 0, c }, { 1, c } }, s) end
local function trySet(o, k, v) pcall(function() o[k] = v end) end
local function mul(s) return s.fxMul or 1 end
local function zoom(s) return s.fxSize or 1 end
local function bigSide(p)
	if not p then return 4 end
	local z = p.Size
	return math.max(z.X, z.Y, z.Z)
end

FX.fire = function(e, s, n)
	local sc = (s.fireSize or 6) / 6
	local pal = FIRE_COLORS[s.fireColor or 1] or FIRE_COLORS[1]
	e.Texture = FX_TEX.fire
	e.Color = seqC({ { 0, pal[1] }, { 0.25, pal[2] }, { 0.65, pal[3] }, { 1, pal[4] } }, (s.fireColor or 1) == 1 and s or nil)
	e.LightEmission = 1
	trySet(e, "LightInfluence", 0)
	e.Size = seqN({ { 0, 0.5 * sc }, { 0.2, 1.6 * sc }, { 1, 0.1 * sc } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.12, 0.25 }, { 0.7, 0.55 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(0.7, 1.3)
	e.Speed = NumberRange.new(0, 0.8)
	e.Acceleration = Vector3.new(0, 4 + 1.2 * sc, 0)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-45, 45)
	e.Rate = (28 + 10 * sc) * mul(s) / n
end
FX.smoke = function(e, s, n)
	local sc = (s.fireSize or 6) / 6
	local pal = SMOKE_COLORS[s.smokeColor or 1] or SMOKE_COLORS[1]
	e.Texture = FX_TEX.smoke
	e.Color = seqC({ { 0, pal[1] }, { 1, pal[2] } }, (s.smokeColor or 1) == 1 and s or nil)
	e.LightEmission = 0
	trySet(e, "LightInfluence", 0.6)
	e.Size = seqN({ { 0, 0.8 * sc }, { 1, 3.2 * sc } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.15, 0.55 }, { 0.7, 0.8 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(2.2, 3.8)
	e.Speed = NumberRange.new(0, 0.6)
	e.Acceleration = Vector3.new(0, 1.2 + 0.35 * sc, 0)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-25, 25)
	e.Rate = (7 + 3 * sc) * mul(s) / n
end
FX.embers = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = seqC({ { 0, Color3.fromRGB(255, 220, 140) }, { 0.5, Color3.fromRGB(255, 120, 30) }, { 1, Color3.fromRGB(120, 30, 10) } }, s)
	e.LightEmission = 1
	e.Size = seqN({ { 0, 0.28 }, { 0.3, 0.2 }, { 1, 0 } }, zoom(s))
	e.Transparency = seqN({ { 0, 0.1 }, { 0.8, 0.3 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(1.4, 3)
	e.Speed = NumberRange.new(0.5, 2.5)
	e.Acceleration = Vector3.new(0, 3.2, 0)
	trySet(e, "Drag", 0.8)
	e.RotSpeed = NumberRange.new(-90, 90)
	e.Rate = 14 * mul(s) / n
end
FX.sparkle = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Lifetime = NumberRange.new(1, 2)
	e.Speed = NumberRange.new(1, 3)
	e.Acceleration = Vector3.new(0, 0.6, 0)
	e.Transparency = seqN({ { 0, 0 }, { 1, 1 } })
	e.LightEmission = 1
	e.Color = oneC(s, Color3.new(1, 1, 1))
	e.Size = seqN({ { 0, s.sparkSize or 0.35 }, { 1, 0 } }, zoom(s))
	e.Rate = (s.sparkRate or 25) * mul(s) / n
end
FX.confetti = function(e, s, n)
	e.Rate = 40 * mul(s) / n
	e.Lifetime = NumberRange.new(1.6, 2.6)
	e.Speed = NumberRange.new(8, 16)
	e.SpreadAngle = Vector2.new(60, 60)
	e.EmissionDirection = Enum.NormalId.Top
	e.Acceleration = Vector3.new(0, -22, 0)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-240, 240)
	e.LightEmission = 0.2
	e.Size = seqN({ { 0, 0.35 }, { 1, 0.35 } }, zoom(s))
	e.Transparency = seqN({ { 0, 0 }, { 0.8, 0 }, { 1, 1 } })
	local keys = {}
	local pal = CONF_COLORS[s.confColor or 1]
	if pal then
		for i = 0, 6 do keys[#keys + 1] = { i / 6, pal[i % #pal + 1] } end
	else
		for i = 0, 6 do keys[#keys + 1] = { i / 6, Color3.fromHSV(i / 6, 0.85, 1) } end
	end
	e.Color = seqC(keys, s)
end
FX.snow = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = oneC(s, Color3.new(1, 1, 1))
	e.LightEmission = 0.5
	e.Size = seqN({ { 0, 0.22 }, { 1, 0.16 } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.1, 0.1 }, { 0.85, 0.2 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(3, 5)
	e.Speed = NumberRange.new(1, 3)
	e.Acceleration = Vector3.new(0, -1.6, 0)
	trySet(e, "Drag", 0.9)
	e.RotSpeed = NumberRange.new(-60, 60)
	e.Rate = 18 * mul(s) / n
end
FX.sakura = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = oneC(s, Color3.fromRGB(255, 170, 200))
	e.LightEmission = 0.1
	e.Size = seqN({ { 0, 0.4 }, { 1, 0.3 } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.1, 0.1 }, { 0.85, 0.2 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(3, 5)
	e.Speed = NumberRange.new(1, 3)
	e.Acceleration = Vector3.new(0, -0.9, 0)
	trySet(e, "Drag", 0.8)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-120, 120)
	e.Rate = 12 * mul(s) / n
end
FX.firefly = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = oneC(s, Color3.fromRGB(210, 255, 120))
	e.LightEmission = 1
	e.Size = seqN({ { 0, 0 }, { 0.2, 0.4 }, { 0.8, 0.4 }, { 1, 0 } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.2, 0.15 }, { 0.8, 0.15 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(3, 5)
	e.Speed = NumberRange.new(0.4, 1.2)
	e.Acceleration = Vector3.new(0, 0.3, 0)
	trySet(e, "Drag", 1.2)
	e.Rate = 5 * mul(s) / n
end
FX.bubbles = function(e, s, n)
	e.Texture = FX_TEX.smoke
	e.Color = oneC(s, Color3.fromRGB(190, 235, 255))
	e.LightEmission = 0.3
	e.Size = seqN({ { 0, 0.2 }, { 1, 0.6 } }, zoom(s))
	e.Transparency = seqN({ { 0, 0.55 }, { 0.8, 0.65 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(2, 3.5)
	e.Speed = NumberRange.new(0.3, 1.2)
	e.Acceleration = Vector3.new(0, 1.8, 0)
	trySet(e, "Drag", 0.6)
	e.Rate = 7 * mul(s) / n
end
FX.electric = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = seqC({ { 0, Color3.fromRGB(255, 255, 255) }, { 0.4, Color3.fromRGB(150, 205, 255) }, { 1, Color3.fromRGB(70, 110, 255) } }, s)
	e.LightEmission = 1
	e.Size = seqN({ { 0, 0.5 }, { 0.5, 0.28 }, { 1, 0 } }, zoom(s))
	e.Transparency = seqN({ { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(0.12, 0.34)
	e.Speed = NumberRange.new(7, 16)
	e.SpreadAngle = Vector2.new(180, 180)
	e.Acceleration = Vector3.new(0, 0, 0)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-400, 400)
	e.Rate = 34 * mul(s) / n
end
FX.stardust = function(e, s, n)
	e.Texture = FX_TEX.spark
	local keys = {}
	for i = 0, 5 do keys[#keys + 1] = { i / 5, Color3.fromHSV((i * 0.17) % 1, 0.5, 1) } end
	e.Color = seqC(keys, s)
	e.LightEmission = 1
	e.Size = seqN({ { 0, 0 }, { 0.2, 0.42 }, { 1, 0.08 } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.15, 0.1 }, { 0.8, 0.25 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(2, 3.6)
	e.Speed = NumberRange.new(0.6, 2.4)
	e.Acceleration = Vector3.new(0, 0.5, 0)
	trySet(e, "Drag", 0.6)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-120, 120)
	e.Rate = 14 * mul(s) / n
end
FX.leaves = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = seqC({ { 0, Color3.fromRGB(255, 205, 70) }, { 0.5, Color3.fromRGB(230, 120, 35) }, { 1, Color3.fromRGB(140, 70, 25) } }, s)
	e.LightEmission = 0
	e.Size = seqN({ { 0, 0.55 }, { 1, 0.45 } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.1, 0.05 }, { 0.85, 0.1 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(3.5, 5.5)
	e.Speed = NumberRange.new(1, 3)
	e.Acceleration = Vector3.new(0, -1.8, 0)
	trySet(e, "Drag", 0.7)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-180, 180)
	e.Rate = 9 * mul(s) / n
end
FX.droplets = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = seqC({ { 0, Color3.fromRGB(215, 240, 255) }, { 1, Color3.fromRGB(110, 175, 255) } }, s)
	e.LightEmission = 0.4
	e.Size = seqN({ { 0, 0.2 }, { 1, 0.1 } }, zoom(s))
	e.Transparency = seqN({ { 0, 0.1 }, { 0.8, 0.3 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(0.8, 1.4)
	e.Speed = NumberRange.new(3, 8)
	e.SpreadAngle = Vector2.new(50, 50)
	e.EmissionDirection = Enum.NormalId.Top
	e.Acceleration = Vector3.new(0, -26, 0)
	e.Rate = 22 * mul(s) / n
end
FX.magic = function(e, s, n)
	e.Texture = FX_TEX.spark
	e.Color = seqC({ { 0, Color3.fromRGB(130, 70, 255) }, { 0.5, Color3.fromRGB(255, 110, 230) }, { 1, Color3.fromRGB(255, 255, 255) } }, s)
	e.LightEmission = 1
	e.Size = seqN({ { 0, 0.2 }, { 0.3, 0.55 }, { 1, 0 } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.15, 0.1 }, { 0.8, 0.3 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(1.6, 2.8)
	e.Speed = NumberRange.new(0.5, 1.8)
	e.Acceleration = Vector3.new(0, 1.8, 0)
	trySet(e, "Drag", 0.5)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-200, 200)
	e.Rate = 18 * mul(s) / n
end
FX.mist = function(e, s, n, p)
	local d = bigSide(p)
	e.Texture = FX_TEX.smoke
	e.Color = seqC({ { 0, Color3.fromRGB(215, 225, 235) }, { 1, Color3.fromRGB(240, 245, 250) } }, s)
	e.LightEmission = 0
	trySet(e, "LightInfluence", 0.8)
	e.Size = seqN({ { 0, 0.5 * d }, { 1, 1.1 * d } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.25, 0.74 }, { 0.7, 0.84 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(3.5, 5.5)
	e.Speed = NumberRange.new(0.2, 0.8)
	e.Acceleration = Vector3.new(0, 0.3, 0)
	e.Rotation = NumberRange.new(0, 360)
	e.RotSpeed = NumberRange.new(-15, 15)
	e.Rate = 3.5 * mul(s) / n
end
FX.halo = function(e, s, n, p)
	local d = bigSide(p)
	e.Texture = FX_TEX.smoke
	local base = s.glowColor or Color3.fromRGB(255, 235, 190)
	e.Color = seqC({ { 0, base }, { 1, base } }, s and s.fxTint and s or nil)
	e.LightEmission = 1
	trySet(e, "LightInfluence", 0)
	e.Size = seqN({ { 0, 1.1 * d }, { 1, 1.8 * d } }, zoom(s))
	e.Transparency = seqN({ { 0, 1 }, { 0.2, 0.8 }, { 0.8, 0.88 }, { 1, 1 } })
	e.Lifetime = NumberRange.new(2.2, 3)
	e.Speed = NumberRange.new(0, 0)
	e.Acceleration = Vector3.new(0, 0, 0)
	trySet(e, "LockedToPart", true)
	e.Rate = 2.4 * mul(s) / n
end
FX.rain = function(e, s, n, p)
	local d = bigSide(p)
	e.Texture = FX_TEX.spark
	e.Color = seqC({ { 0, Color3.fromRGB(230, 242, 255) }, { 1, Color3.fromRGB(150, 190, 255) } }, s)
	e.LightEmission = 0.5
	e.Size = seqN({ { 0, 0.16 }, { 1, 0.12 } }, zoom(s))
	e.Transparency = seqN({ { 0, 0.3 }, { 0.8, 0.45 }, { 1, 1 } })
	local h = math.clamp(d * 0.6, 5, 14)
	e.Lifetime = NumberRange.new(h / 34 + 0.05, h / 34 + 0.25)
	e.Speed = NumberRange.new(26, 34)
	local ang = math.clamp(math.deg(math.atan((d * 0.5) / h)) + 6, 12, 55)
	e.SpreadAngle = Vector2.new(ang, ang)
	e.Acceleration = Vector3.new(0, -24, 0)
	e.Rate = 60 * mul(s) / n
end

local function trailOn(model, s, hosts)
	local p = hosts[1]
	if not p then return end
	local tr = p:FindFirstChild("SkinFx_trail")
	local a0, a1 = p:FindFirstChild("SkinFxAtt_trail0"), p:FindFirstChild("SkinFxAtt_trail1")
	if not a0 then
		a0 = Instance.new("Attachment")
		a0.Name = "SkinFxAtt_trail0"
		a0.Parent = p
	end
	if not a1 then
		a1 = Instance.new("Attachment")
		a1.Name = "SkinFxAtt_trail1"
		a1.Parent = p
	end
	local z = p.Size
	local ax = Vector3.new(0, 1, 0)   -- いちばん長い辺の向きに、帯の幅をとる
	local len = z.Y
	if z.X >= len and z.X >= z.Z then ax, len = Vector3.new(1, 0, 0), z.X elseif z.Z >= len then ax, len = Vector3.new(0, 0, 1), z.Z end
	pcall(function()
		a0.Position = ax * (len * 0.45)
		a1.Position = ax * (-len * 0.45)
	end)
	if not tr then
		tr = Instance.new("Trail")
		tr.Name = "SkinFx_trail"
		tr.Attachment0, tr.Attachment1 = a0, a1
		tr.Parent = p
	end
	trySet(tr, "Lifetime", 0.9 * (1 + 0.5 * ((s.fxMul or 1) - 1)))
	trySet(tr, "MinLength", 0.05)
	trySet(tr, "FaceCamera", true)
	trySet(tr, "LightEmission", 0.6)
	trySet(tr, "Color", seqC({ { 0, Color3.fromRGB(90, 220, 255) }, { 0.5, Color3.fromRGB(190, 110, 255) }, { 1, Color3.fromRGB(255, 110, 200) } }, s))
	trySet(tr, "Transparency", seqN({ { 0, 0.15 }, { 1, 1 } }))
	trySet(tr, "WidthScale", seqN({ { 0, 1 }, { 1, 0.1 } }, zoom(s)))
end

local function fxHosts(model, n)
	local list = partsOf(model)
	table.sort(list, function(a, b)
		local va, vb = a.Size.X * a.Size.Y * a.Size.Z, b.Size.X * b.Size.Y * b.Size.Z
		if va ~= vb then return va > vb end
		return a.Name < b.Name
	end)
	local out = {}
	for i = 1, math.min(n, #list) do out[i] = list[i] end
	return out
end

local function downFace(a)
	local ok, v = pcall(function() return a.WorldCFrame:VectorToObjectSpace(Vector3.new(0, -1, 0)) end)
	if not ok or not v then return Enum.NormalId.Bottom end
	local ax, ay, az = math.abs(v.X), math.abs(v.Y), math.abs(v.Z)
	if ay >= ax and ay >= az then return v.Y > 0 and Enum.NormalId.Top or Enum.NormalId.Bottom end
	if ax >= az then return v.X > 0 and Enum.NormalId.Right or Enum.NormalId.Left end
	return v.Z > 0 and Enum.NormalId.Back or Enum.NormalId.Front
end
local function skyAttach(p, name)
	local a = p:FindFirstChild("SkinFxAtt_" .. name)
	if not a then
		a = Instance.new("Attachment")
		a.Name = "SkinFxAtt_" .. name
		a.Parent = p
	end
	local h = math.clamp(bigSide(p) * 0.6, 5, 14)
	pcall(function() a.Position = p.CFrame:VectorToObjectSpace(Vector3.new(0, h + p.Size.Y * 0.5, 0)) end)
	return a
end

local function removeFx(model, name)
	for _, p in ipairs(partsOf(model)) do
		for _, nm in ipairs({ "SkinFx_" .. name, "SkinFxAtt_" .. name, "SkinFxAtt_" .. name .. "0", "SkinFxAtt_" .. name .. "1" }) do
			local o = p:FindFirstChild(nm)
			if o then o:Destroy() end
		end
	end
end

local function setFx(model, name, on)
	local s = st(model)
	s.fx = s.fx or {}
	local en = "SkinFx_" .. name
	if not on then
		s.fx[name] = nil
		removeFx(model, name)
		return
	end
	s.fx[name] = true
	if name == "trail" then
		trailOn(model, s, fxHosts(model, 1))
		return
	end
	local sky = (name == "rain")
	local hosts = fxHosts(model, sky and 1 or 3)
	local keep = {}
	for _, p in ipairs(hosts) do
		keep[p] = true
		local e = p:FindFirstChild(en)
		local att = sky and skyAttach(p, name) or nil
		if sky and not e and att then e = att:FindFirstChild(en) end
		if e then
			FX[name](e, s, #hosts, p)
		else
			e = Instance.new("ParticleEmitter")
			e.Name = en
			FX[name](e, s, #hosts, p)
			e.Parent = att or p
		end
		if att then
			e.EmissionDirection = downFace(att)
			e.Parent = att
		end
		trySet(e, "TimeScale", s.fxSpeed or 1)
	end
	for _, p in ipairs(partsOf(model)) do   -- パーツが増減した時に、付ける先から外れたものを片づける
		if not keep[p] then
			for _, nm in ipairs({ en, "SkinFxAtt_" .. name }) do
				local o = p:FindFirstChild(nm)
				if o then o:Destroy() end
			end
		end
	end
end
local function refreshFx(model)
	local s = st(model)
	if not s.fx then return end
	local names = {}
	for name in pairs(s.fx) do names[#names + 1] = name end
	for _, name in ipairs(names) do setFx(model, name, true) end
end
local function clearFx(model)
	for _, n in ipairs(FX_NAMES) do setFx(model, n, false) end
	local h = glowHost(model)
	if h then
		for _, n in ipairs({ "SkinFire", "SkinSmoke", "SkinConfetti", "SkinSparkle" }) do
			local o = h:FindFirstChild(n)
			if o then o:Destroy() end
		end
	end
end

function SK.resetExtras(model, parts, which)
	local s = st(model)
	if which ~= "look" then
		clearFx(model)
		s.sparkRate, s.sparkSize, s.fireSize, s.fireColor, s.fxMul = nil, nil, nil, nil, nil
		s.fxSize, s.fxSpeed, s.fxTint, s.smokeColor, s.confColor = nil, nil, nil, nil, nil
		s.pulse, s.pulseStyle, s.pulseBody = nil, nil, nil
		s.glowColor = nil
		s.pdepth, s.pwave, s.gmode, s.gcol2, s.gcol3, s.gspeed, s.night, s.spot, s.ofill, s.lightShape = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
		s.lshadow, s.othru, s.glowSat = nil, nil, nil
		setOutline(model, false)
	end
	if which ~= "fx" then
		s.rainbow, s.rbSpread = nil, nil
		s.sky, s.wkind, s.wh, s.glossAxis, s.variance, s.weather = nil, nil, nil, nil, nil, nil
		s.sheenCol, s.edgeCol = nil, nil
		twoOff(model, parts, false)
		SK.sheen(model, parts, 0)
		SK.edge(model, parts, 0)
		SK.clearGrad(model)
	end
	syncAnim(model)
end

local function hueShift(c, h)
	if typeof(c) ~= "Color3" or not h or h == 0 then return c end
	local hh, ss, vv = c:ToHSV()
	return Color3.fromHSV((hh + h) % 1, ss, vv)
end
local function applyPreset(model, parts, pr, opt)
	local s = st(model)
	local part = opt and opt.part or "all"
	local hu = opt and isNum(opt.hue) and (opt.hue % 1) or nil
	local function H(c) return hueShift(c, hu) end
	if pr.Full then SK.resetExtras(model, parts, part ~= "all" and part or nil) end
	if part ~= "fx" then
		if pr.Full then
			s.texUser = false
			setTexture(parts, false)
		end
		s.rainbow = nil
		s.neon, s.neonSaved = nil, nil
		s.userCol = true     -- プリセットの色は、自分で選んだ色として扱う (このあと素材を選んでも色は残る)
		s.seeMat = true      -- 素材の模様が、グラデの下から見える
		s.glowLook = nil
		if pr.Var then s.variance = pr.Var end
		if pr.Wk then
			s.wkind, s.weather = pr.Wk[1], pr.Wk[2]
			SK.setHeights(model, parts)
		end
		paint(model, parts, H(pr.Color))
		for _, p in ipairs(parts) do
			remember(p)
			p.Material = Enum.Material[pr.Material]
			p.Transparency = pr.Transparency
		end
		s.glossStyle = pr.GlossStyle or (pr.Full and 1 or s.glossStyle)
		if pr.Sky then s.sky = pr.Sky end
		if pr.SheenCol then s.sheenCol = pr.SheenCol end
		if pr.EdgeCol then s.edgeCol = pr.EdgeCol end
		SK.reflect(model, parts, pr.Reflectance)
		if pr.Grad then
			local g = pr.Grad
			SK.gradient(model, parts, { a = H(g.a), b = H(g.b), c = H(g.c), axis = g.axis, mid = g.mid, stripes = g.stripes, flow = g.flow, smooth = true })
		end
		if pr.Rainbow then
			s.rbSpeed, s.rbSat, s.rbSpread = pr.Rainbow[1], pr.Rainbow[2], pr.Rainbow[3]
			SK.rainbow(model, parts, true)
		end
		if pr.Sheen then SK.sheen(model, parts, pr.Sheen) end
		if pr.Edge then SK.edge(model, parts, pr.Edge) end
	end
	if part ~= "look" then
		if pr.FxMul then s.fxMul = pr.FxMul end
		if pr.FxSize then s.fxSize = pr.FxSize end
		if pr.FxSpeed then s.fxSpeed = pr.FxSpeed end
		if pr.FxTint then s.fxTint = H(pr.FxTint) end
		if pr.SmokeCol then s.smokeColor = pr.SmokeCol end
		if pr.ConfCol then s.confColor = pr.ConfCol end
		s.glowColor = H(pr.GlowColor)
		if pr.Shape then s.lightShape = pr.Shape end
		if pr.Spot then s.spot = pr.Spot end
		if pr.GCol2 then s.gcol2 = H(pr.GCol2) end
		if pr.GMode then s.gmode = pr.GMode end
		if pr.GSpeed then s.gspeed = pr.GSpeed end
		if pr.Night ~= nil then s.night = pr.Night end
		setGlow(model, s.glowColor or H(pr.Color), pr.Glow, pr.Range)
		if pr.Pulse then
			s.pulse, s.pulseStyle, s.pulseBody = pr.Pulse[1], pr.Pulse[2], pr.Pulse[3] == true
			if pr.Pulse[4] then s.pdepth = pr.Pulse[4] end
			if pr.Pulse[5] then
				s.pwave = pr.Pulse[5]
				SK.assignW(model, parts)
			end
		end
		if pr.FireSize then s.fireSize = pr.FireSize end
		if pr.FireColor then s.fireColor = pr.FireColor end
		if pr.Sparkle then
			s.sparkRate, s.sparkSize = pr.Sparkle[1], pr.Sparkle[2]
			setFx(model, "sparkle", true)
		end
		if pr.Fx then
			for _, n in ipairs(pr.Fx) do setFx(model, n, true) end
		end
		if pr.OutlineHue or pr.OutlineCol then
			s.ofill = pr.OFill
			s.othru = pr.OThru
			setOutline(model, true, pr.OutlineCol and H(pr.OutlineCol) or Color3.fromHSV((pr.OutlineHue + (hu or 0)) % 1, 0.75, 1))
		end
		if s.fx and not pr.Fx and not pr.Sparkle and (pr.FxMul or pr.FxSize or pr.FxSpeed or pr.FxTint) then refreshFx(model) end
	end
	syncAnim(model)
end

local PULSE_STYLES = { Sine = true, Beat = true, Flicker = true, Strobe = true, Breath = true, Lightning = true, Neon = true, Saw = true, Steps = true, SOS = true,
	Twinkle = true, Police = true, Fire = true, Glitch = true, Pop = true, Wobble = true, Drift = true, Triple = true }
local GLOW_MODES = { Solid = true, Blend = true, Alt = true, Hue = true, Tri = true, Rand = true, Flame = true }
local FX_KIND = { Snow = "snow", Sakura = "sakura", Firefly = "firefly", Bubbles = "bubbles", Embers = "embers", Electric = "electric", Stardust = "stardust", Leaves = "leaves",
	Droplets = "droplets", Magic = "magic", Mist = "mist", Halo = "halo", Rain = "rain", Trail = "trail" }
local MAX_BATCH = 200
local applySkin
function applySkin(model, kind, value)
	local parts = partsOf(model)
	if #parts == 0 then return "板の部品が見つかりません" end
	local s = st(model)
	local smart = (kind == "Look" and s.userCol == true)
	local presetPart = (kind == "Preset" and typeof(value) == "table") and value.part or "all"   -- プリセットを「光と効果だけ」入れる時は、色・素材にさわらない
	local presetLook = (kind == "Preset" and presetPart ~= "fx")
	if s.two and (kind == "Look" or kind == "LookKeep" or kind == "LookRaw" or kind == "Material" or presetLook) then s.two = nil end   -- 素材を丸ごと入れ替える操作は、ツートンをやめる
	local recolor = kind == "Color" or kind == "HSV" or kind == "RGB" or kind == "LookRaw" or (kind == "Look" and not smart) or presetLook
	if recolor or (kind == "Rainbow" and value == true) then
		SK.clearGrad(model)
	end
	if recolor then
		if s.rainbow then
			s.rainbow = nil
			syncAnim(model)
		end
	end

	if kind == "Batch" then   -- 複数の操作を1回の通信でまとめて反映 (永久保存・コピー・おまかせ用)
		if typeof(value) ~= "table" then return "値が不正です" end
		local n = 0
		for i, op in ipairs(value) do
			if i > MAX_BATCH then break end
			if typeof(op) == "table" and typeof(op[1]) == "string" and op[1] ~= "Batch" then
				local ok, res = pcall(applySkin, model, op[1], op[2])
				if ok and typeof(res) == "string" and not (res:find("不正") or res:find("不明") or res:find("見つかりません")) then n = n + 1 end
			end
		end
		return n .. "件の設定を反映しました"
	elseif kind == "Color" then
		if typeof(value) ~= "Color3" then return "色が不正です" end
		s.userCol = true
		paint(model, parts, value)
		return "色を変えました"
	elseif kind == "HSV" then
		if typeof(value) ~= "table" or not isNum(value[1]) or not isNum(value[2]) or not isNum(value[3]) then return "値が不正です" end
		s.userCol = true
		paint(model, parts, Color3.fromHSV(math.clamp(value[1], 0, 1), math.clamp(value[2], 0, 1), math.clamp(value[3], 0, 1)))
		return "色を調整しました"
	elseif kind == "RGB" then
		if typeof(value) ~= "table" or not isNum(value[1]) or not isNum(value[2]) or not isNum(value[3]) then return "値が不正です" end
		s.userCol = true
		paint(model, parts, Color3.new(math.clamp(value[1], 0, 1), math.clamp(value[2], 0, 1), math.clamp(value[3], 0, 1)))
		return "色を調整しました"
	elseif kind == "Material" then
		if typeof(value) ~= "string" or not MATERIAL_SET[value] then return "素材が不正です" end
		for _, p in ipairs(parts) do remember(p) p.Material = Enum.Material[value] end
		s.seeMat = true
		SK.refreshGradTr(model, parts)   -- 素材の模様が、グラデの下から見えるように
		return "素材を「" .. value .. "」にしました"
	elseif kind == "Look" or kind == "LookRaw" then
		local lk = typeof(value) == "string" and LOOKS[value] or nil
		if not lk then return "素材が不正です" end
		s.neon, s.neonSaved = nil, nil
		s.texUser = false
		setTexture(parts, false)
		if smart then   -- 自分で選んだ色は残して、素材とその質感(反射・透け)だけ変える。光は、素材で付いた光なら入れ替え、自分で決めた光なら残す
			for _, p in ipairs(parts) do
				remember(p)
				p.Material = Enum.Material[lk[2]]
				p.Transparency = lk[4]
			end
			SK.reflect(model, parts, lk[3])
			s.seeMat = true
			SK.refreshGradTr(model, parts)
			if s.glowLook or (s.glowB or 0) <= 0 then
				setGlow(model, s.glowColor or s.base or lk[1], lk[5], 10)
				s.glowLook = lk[5] > 0 or nil
			end
			return "素材「" .. value .. "」にしました (色はそのまま)"
		end
		s.glowColor = nil
		s.userCol = false
		s.seeMat = true
		paint(model, parts, lk[1])
		for _, p in ipairs(parts) do
			p.Material = Enum.Material[lk[2]]
			p.Transparency = lk[4]
		end
		SK.reflect(model, parts, lk[3])
		setGlow(model, lk[1], lk[5], 10)
		s.glowLook = lk[5] > 0 or nil
		return "素材「" .. value .. "」にしました"
	elseif kind == "LookKeep" then   -- 色・光はそのままで、素材とその質感(反射・透け)だけ変える
		local lk = typeof(value) == "string" and LOOKS[value] or nil
		if not lk then return "素材が不正です" end
		s.neon, s.neonSaved = nil, nil
		s.texUser = false
		setTexture(parts, false)
		for _, p in ipairs(parts) do
			remember(p)
			p.Material = Enum.Material[lk[2]]
			p.Transparency = lk[4]
		end
		SK.reflect(model, parts, lk[3])
		s.seeMat = true
		SK.refreshGradTr(model, parts)
		return "素材「" .. value .. "」だけ変えました"
	elseif kind == "LookClear" then   -- 素材ボタンをもう一度押した時: 素材・質感を元の板に戻す (自分で選んだ色は残す。素材の色だった時は、元の色へ)
		local oc
		for i, p in ipairs(parts) do
			local o = orig[p]
			if o then
				p.Material, p.Reflectance, p.Transparency = o[2], o[3], o[4]
				if not s.userCol then setCol(p, tint(s, i, o[1])) end
				oc = oc or o[1]
			end
		end
		if not s.userCol and oc then s.base = oc end
		s.refl = 0
		for _, p in ipairs(parts) do
			if p.Reflectance > s.refl then s.refl = p.Reflectance end
		end
		SK.gloss(model, parts)
		s.seeMat = nil
		s.neon, s.neonSaved = nil, nil
		if not s.grad then
			s.texUser = nil
			setTexture(parts, true)
		end
		if s.glowLook then
			s.glowLook = nil
			setGlow(model, Color3.new(1, 1, 1), 0, nil)
		end
		SK.refreshGradTr(model, parts)
		return "素材を元に戻しました"
	elseif kind == "TwoTone" then   -- 板の一部だけ別の素材 (と色) にする
		local tlk = typeof(value) == "table" and typeof(value.mat) == "string" and LOOKS[value.mat] or nil   -- 素材ライブラリの名前でも、素材名でもよい
		local tmat = tlk and tlk[2] or (typeof(value) == "table" and value.mat or nil)
		if typeof(tmat) ~= "string" or not MATERIAL_SET[tmat] then return "素材が不正です" end
		local set = SK.groupParts(model, parts, value.mode)
		if not set then return "分け方が不正です" end
		local plain = not s.grad and not s.rainbow   -- グラデ・レインボー中は、色はそちらに従う
		twoOff(model, parts, plain)   -- 前のツートンの素材と色は元に戻してから、新しく分ける
		local prev, back = {}, {}
		for _, p in ipairs(parts) do
			if set[p] then
				remember(p)
				prev[p] = p.Material
				p.Material = Enum.Material[tmat]
				back[#back + 1] = p
			end
		end
		setTexture(back, false)   -- 木目が残ると、新しい素材が見えない
		local col
		if value.same ~= true then
			col = (typeof(value.col) == "Color3") and value.col or (tlk and tlk[1]) or nil
		end
		s.two = { set = set, prev = prev, col = col }
		if s.seeMat ~= true then   -- 別の素材にした部分だけ、模様をグラデの下から見せる
			local sm = type(s.seeMat) == "table" and s.seeMat or {}
			for _, p in ipairs(parts) do sm[p] = set[p] or nil end
			s.seeMat = sm
		end
		SK.refreshGradTr(model, parts)
		if plain then
			for i, p in ipairs(parts) do
				if set[p] then
					local c = col or s.base
					if c then setCol(p, tint(s, i, c)) end
				end
			end
		end
		return "一部を「" .. value.mat .. "」にしました"
	elseif kind == "TwoToneClear" then
		if s.two then
			twoOff(model, parts, not s.grad and not s.rainbow)
		end
		if type(s.seeMat) == "table" then s.seeMat = nil end
		SK.refreshGradTr(model, parts)
		return "ツートンをやめました"
	elseif kind == "Preset" then   -- 値は プリセット名 か { id = 名前, hue = 色相のずらし, part = "all" | "look" | "fx" }
		local id, opt = value, nil
		if typeof(value) == "table" then id, opt = value.id, value end
		local pr = typeof(id) == "string" and PRESETS[id] or nil
		if not pr then return "プリセットが不正です" end
		if opt and opt.part ~= nil and opt.part ~= "all" and opt.part ~= "look" and opt.part ~= "fx" then return "値が不正です" end
		applyPreset(model, parts, pr, opt)
		return "プリセット「" .. id .. "」を適用しました"
	elseif kind == "Reflectance" then
		if not isNum(value) then return "値が不正です" end
		SK.reflect(model, parts, value)   -- 素材やテクスチャは変えない
		return "反射を変えました"
	elseif kind == "GlossStyle" then
		if not isNum(value) then return "値が不正です" end
		s.glossStyle = math.clamp(math.floor(value + 0.5), 1, SK.GLOSS_STYLES)
		SK.gloss(model, parts)
		return "ツヤの種類を変えました"
	elseif kind == "GlossAxis" then
		if value ~= "X" and value ~= "Y" and value ~= "Z" then return "値が不正です" end
		s.glossAxis = value
		SK.gloss(model, parts)
		return "ハイライトの向きを変えました"
	elseif kind == "Transparency" then
		if not isNum(value) then return "値が不正です" end
		for _, p in ipairs(parts) do remember(p) p.Transparency = math.clamp(value, 0, 0.9) end
		SK.refreshGradTr(model, parts)
		SK.gloss(model, parts)   -- 透け具合に合わせて、ツヤの濃さも更新する
		return "透明度を変えました"
	elseif kind == "Variance" then
		if not isNum(value) then return "値が不正です" end
		s.variance = math.clamp(value, 0, 1)
		if s.grad then SK.gradient(model, parts, s.grad, true) else paint(model, parts, s.base or parts[1].Color) end
		return "色ムラを変えました"
	elseif kind == "Weather" then
		if not isNum(value) then return "値が不正です" end
		s.weather = math.clamp(value, 0, 1)
		if s.grad then SK.gradient(model, parts, s.grad, true) else paint(model, parts, s.base or parts[1].Color) end
		return "経年劣化を変えました"
	elseif kind == "WeatherKind" then   -- 経年劣化の種類: 1 汚れ / 2 さび / 3 こけ / 4 雪 / 5 焦げ
		if not isNum(value) then return "値が不正です" end
		s.wkind = math.clamp(math.floor(value + 0.5), 1, WEATHER_N)
		SK.setHeights(model, parts)
		if s.grad then SK.gradient(model, parts, s.grad, true) else paint(model, parts, s.base or parts[1].Color) end
		return "経年劣化の種類を変えました"
	elseif kind == "GlossSky" then   -- 映り込む空: 1 昼 / 2 夕焼け / 3 夜 / 4 ネオン / 5 オーロラ / 6 スタジオ
		if not isNum(value) then return "値が不正です" end
		s.sky = math.clamp(math.floor(value + 0.5), 1, SK.SKIES)
		SK.gloss(model, parts)
		return "映り込む空を変えました"
	elseif kind == "Sheen" then   -- 光が走る帯 (0 で止める)
		if not isNum(value) then return "値が不正です" end
		SK.sheen(model, parts, math.clamp(value, 0, 1))
		return value > 0 and "光が走ります" or "光の走りを止めました"
	elseif kind == "SheenColor" then
		if not isNum(value) then return "値が不正です" end
		s.sheenCol = math.clamp(math.floor(value + 0.5), 1, SK.SHEEN_COLS)
		if (s.sheen or 0) > 0 then SK.relayer(model) end
		return "光の色を変えました"
	elseif kind == "Edge" then   -- 角のハイライト
		if not isNum(value) then return "値が不正です" end
		SK.edge(model, parts, math.clamp(value, 0, 1))
		return "角のハイライトを変えました"
	elseif kind == "Texture" then
		s.texUser = (value == true)
		setTexture(parts, value == true)
		if s.grad then SK.refreshGradTr(model, parts) end   -- グラデが木目を隠さないよう、透け具合を合わせる
		return value == true and "テクスチャON" or "テクスチャOFF"
	elseif kind == "Glow" then
		if not isNum(value) then return "値が不正です" end
		s.glowLook = nil   -- 自分で決めた光
		setGlow(model, s.glowColor or s.base or parts[1].Color, math.clamp(value, 0, 5), nil)
		return "発光を変えました"
	elseif kind == "GlowRange" then
		if not isNum(value) then return "値が不正です" end
		local h = glowHost(model)
		local l = h and h:FindFirstChild("SkinGlow")
		setGlow(model, s.glowColor or s.base or parts[1].Color, l and (s.glowB or l.Brightness) or 1, math.clamp(value, 4, 30))
		return "発光の範囲を変えました"
	elseif kind == "GlowHue" then
		if not isNum(value) then return "値が不正です" end
		s.glowLook = nil
		s.glowColor = Color3.fromHSV(math.clamp(value, 0, 1), s.glowSat or 0.8, 1)
		local h = glowHost(model)
		local l = h and h:FindFirstChild("SkinGlow")
		if l then l.Color = s.glowColor end
		model:SetAttribute("PS_GlowCol", s.glowColor)
		return "発光の色を変えました"
	elseif kind == "Rainbow" then
		if value == true then s.userCol = true end
		SK.rainbow(model, parts, value == true)
		return value == true and "レインボーON" or "レインボーOFF"
	elseif kind == "RainbowSpeed" then
		if not isNum(value) then return "値が不正です" end
		s.rbSpeed = math.clamp(value, 0.02, 1)
		SK.rainbow(model, parts, true)
		return "レインボーの速さを変えました"
	elseif kind == "RainbowSat" then
		if not isNum(value) then return "値が不正です" end
		s.rbSat = math.clamp(value, 0, 1)
		syncAnim(model)
		return "レインボーの鮮やかさを変えました"
	elseif kind == "RainbowSpread" then
		if not isNum(value) then return "値が不正です" end
		s.rbSpread = math.clamp(value, 0, 1)
		SK.rainbow(model, parts, true)
		return "虹の波の幅を変えました"
	elseif kind == "Sparkle" then
		setFx(model, "sparkle", value == true)
		return value == true and "キラキラON" or "キラキラOFF"
	elseif kind == "SparkleRate" then
		if not isNum(value) then return "値が不正です" end
		s.sparkRate = math.clamp(value, 1, 120)
		setFx(model, "sparkle", true)
		return "キラキラの量を変えました"
	elseif kind == "SparkleSize" then
		if not isNum(value) then return "値が不正です" end
		s.sparkSize = math.clamp(value, 0.05, 2)
		setFx(model, "sparkle", true)
		return "キラキラの大きさを変えました"
	elseif kind == "Outline" then
		setOutline(model, value == true)
		return value == true and "縁取りON" or "縁取りOFF"
	elseif kind == "OutlineHue" then
		if not isNum(value) then return "値が不正です" end
		setOutline(model, true, Color3.fromHSV(math.clamp(value, 0, 1), 0.75, 1))
		return "縁取りの色を変えました"
	elseif kind == "Gradient" then
		if not SK.gradient(model, parts, value) then return "グラデーションの値が不正です" end
		return "グラデーションを適用しました"
	elseif kind == "GradientClear" then
		SK.clearGrad(model)
		paint(model, parts, s.base or parts[1].Color)
		return "グラデーションを外しました"
	elseif kind == "Neon" then
		SK.neon(model, parts, value == true)
		return value == true and "ネオン発光ON" or "ネオン発光OFF"
	elseif kind == "Pulse" then
		if not isNum(value) then return "値が不正です" end
		s.pulse = math.clamp(value, 0, 4)
		syncAnim(model)
		return value > 0 and "明滅の速さを変えました" or "明滅OFF"
	elseif kind == "PulseStyle" then
		if typeof(value) ~= "string" or not PULSE_STYLES[value] then return "値が不正です" end
		s.pulseStyle = value
		syncAnim(model)
		return "明滅のしかたを変えました"
	elseif kind == "PulseBody" then
		s.pulseBody = (value == true)
		syncAnim(model)
		return value == true and "板も一緒に明滅" or "光だけ明滅"
	elseif kind == "PulseDepth" then   -- 明滅の深さ: 1 = 完全に暗くなる / 0 = ほとんど変わらない
		if not isNum(value) then return "値が不正です" end
		s.pdepth = math.clamp(value, 0, 1)
		syncAnim(model)
		return "明滅の深さを変えました"
	elseif kind == "PulseWave" then   -- 板の端から端へ、明滅がずれて走る (板も一緒に明滅している時)
		if not isNum(value) then return "値が不正です" end
		s.pwave = math.clamp(value, 0, 1)
		if s.pwave > 0 then SK.assignW(model, parts) end
		syncAnim(model)
		return "光の波を変えました"
	elseif kind == "GlowMode" then   -- 光の色の動き: Solid 単色 / Blend 2色を往復 / Alt 2色を交互 / Hue 虹色
		if typeof(value) ~= "string" or not GLOW_MODES[value] then return "値が不正です" end
		s.gmode = value
		syncAnim(model)
		return "光の色の動きを変えました"
	elseif kind == "GlowHue2" then
		if not isNum(value) then return "値が不正です" end
		s.gcol2 = Color3.fromHSV(math.clamp(value, 0, 1), s.glowSat or 0.8, 1)
		syncAnim(model)
		return "2つ目の光の色を変えました"
	elseif kind == "GlowSpeed" then
		if not isNum(value) then return "値が不正です" end
		s.gspeed = math.clamp(value, 0.05, 1.5)
		syncAnim(model)
		return "色が変わる速さを変えました"
	elseif kind == "NightGlow" then
		s.night = (value == true)
		syncAnim(model)
		return value == true and "夜だけ光ります" or "いつでも光ります"
	elseif kind == "SpotAngle" then
		if not isNum(value) then return "値が不正です" end
		s.spot = math.clamp(value, 10, 120)
		local h = glowHost(model)
		local l = h and h:FindFirstChild("SkinGlow")
		if l and l.ClassName == "SpotLight" then l.Angle = s.spot end
		return "スポットの広さを変えました"
	elseif kind == "OutlineFill" then   -- 縁取りの内側を光らせる (オーラ)
		if not isNum(value) then return "値が不正です" end
		s.ofill = math.clamp(value, 0, 1)
		if s.ofill > 0 or model:FindFirstChild("SkinOutline") then setOutline(model, true) end
		return "オーラの強さを変えました"
	elseif kind == "LightShape" then
		if value ~= "Point" and value ~= "Down" and value ~= "Up" then return "値が不正です" end
		s.lightShape = value
		local h = glowHost(model)
		local l = h and h:FindFirstChild("SkinGlow")
		if l then setGlow(model, l.Color, s.glowB or l.Brightness, l.Range) end
		return "光の向きを変えました"
	elseif kind == "Shadow" then
		for _, p in ipairs(parts) do remember(p) p.CastShadow = (value == true) end
		return value == true and "影を落とす" or "影を落とさない"
	elseif kind == "Fire" then
		setFx(model, "fire", value == true)
		return value == true and "炎ON" or "炎OFF"
	elseif kind == "FireSize" then
		if not isNum(value) then return "値が不正です" end
		s.fireSize = math.clamp(value, 2, 30)
		setFx(model, "fire", true)
		refreshFx(model)   -- 煙も炎の大きさに合わせる
		return "炎の大きさを変えました"
	elseif kind == "FireColor" then
		if not isNum(value) then return "値が不正です" end
		s.fireColor = math.clamp(math.floor(value + 0.5), 1, #FIRE_COLORS)
		setFx(model, "fire", true)
		return "炎の色を変えました"
	elseif kind == "Smoke" then
		setFx(model, "smoke", value == true)
		return value == true and "煙ON" or "煙OFF"
	elseif kind == "Confetti" then
		setFx(model, "confetti", value == true)
		return value == true and "紙吹雪ON" or "紙吹雪OFF"
	elseif FX_KIND[kind] then
		setFx(model, FX_KIND[kind], value == true)
		return value == true and (kind .. "ON") or (kind .. "OFF")
	elseif kind == "FxAmount" then
		if not isNum(value) then return "値が不正です" end
		s.fxMul = math.clamp(value, 0.2, 3)
		refreshFx(model)
		return "効果の量を変えました"
	elseif kind == "FxClear" then   -- 出ている効果を、ぜんぶ消す (量・大きさ・色の設定はそのまま)
		clearFx(model)
		return "効果を消しました"
	elseif kind == "EdgeColor" then   -- 角の輝きの色 (1 白 / 2 金 / 3 青 / 4 ピンク / 5 緑 / 6 虹)
		if not isNum(value) then return "値が不正です" end
		s.edgeCol = math.clamp(math.floor(value + 0.5), 1, SK.EDGE_COLS)
		if (s.edge or 0) > 0 then SK.relayer(model) end
		return "角の輝きの色を変えました"
	elseif kind == "GlowColor" or kind == "GlowColor2" or kind == "GlowColor3" then   -- 光の色を、色そのもので決める (白や電球色もここから)
		if typeof(value) ~= "Color3" then return "色が不正です" end
		if kind == "GlowColor" then
			s.glowLook = nil
			s.glowColor = value
			local h = glowHost(model)
			local l = h and h:FindFirstChild("SkinGlow")
			if l then l.Color = value end
			model:SetAttribute("PS_GlowCol", value)
		elseif kind == "GlowColor2" then
			s.gcol2 = value
		else
			s.gcol3 = value
		end
		syncAnim(model)
		return "光の色を変えました"
	elseif kind == "GlowSat" then   -- 光の色のこさ (0 = 白 / 1 = こい色)。いまの色の色あいはそのまま
		if not isNum(value) then return "値が不正です" end
		s.glowSat = math.clamp(value, 0, 1)
		local function resat(c)
			local hh = c:ToHSV()
			return Color3.fromHSV(hh, s.glowSat, 1)
		end
		s.glowLook = nil
		s.glowColor = resat(s.glowColor or Color3.fromHSV(0.58, 0.8, 1))
		if s.gcol2 then s.gcol2 = resat(s.gcol2) end
		if s.gcol3 then s.gcol3 = resat(s.gcol3) end
		local h = glowHost(model)
		local l = h and h:FindFirstChild("SkinGlow")
		if l then l.Color = s.glowColor end
		model:SetAttribute("PS_GlowCol", s.glowColor)
		syncAnim(model)
		return "光の色のこさを変えました"
	elseif kind == "OutlineColor" then
		if typeof(value) ~= "Color3" then return "色が不正です" end
		setOutline(model, true, value)
		return "縁取りの色を変えました"
	elseif kind == "OutlineThru" then   -- 壁の向こうでも、縁取りが見える
		s.othru = (value == true)
		if model:FindFirstChild("SkinOutline") then setOutline(model, true) end
		return value == true and "縁取りが壁の向こうでも見えます" or "縁取りは壁にかくれます"
	elseif kind == "LightShadows" then   -- 光が影を作る
		s.lshadow = (value == true)
		local h = glowHost(model)
		local l = h and h:FindFirstChild("SkinGlow")
		if l then pcall(function() l.Shadows = s.lshadow end) end
		return value == true and "光が影を作ります" or "光は影を作りません"
	elseif kind == "FxSize" then
		if not isNum(value) then return "値が不正です" end
		s.fxSize = math.clamp(value, 0.3, 3)
		refreshFx(model)
		return "効果の大きさを変えました"
	elseif kind == "FxSpeed" then
		if not isNum(value) then return "値が不正です" end
		s.fxSpeed = math.clamp(value, 0.3, 3)
		refreshFx(model)
		return "効果の速さを変えました"
	elseif kind == "FxColor" then
		if typeof(value) ~= "Color3" then return "色が不正です" end
		s.fxTint = value
		refreshFx(model)
		return "効果の色を変えました"
	elseif kind == "FxColorClear" then
		s.fxTint = nil
		refreshFx(model)
		return "効果の色を元に戻しました"
	elseif kind == "SmokeColor" then
		if not isNum(value) then return "値が不正です" end
		s.smokeColor = math.clamp(math.floor(value + 0.5), 1, #SMOKE_COLORS)
		setFx(model, "smoke", true)
		return "煙の色を変えました"
	elseif kind == "ConfettiColor" then
		if not isNum(value) then return "値が不正です" end
		s.confColor = math.clamp(math.floor(value + 0.5), 1, #CONF_COLORS)
		setFx(model, "confetti", true)
		return "紙吹雪の色を変えました"
	elseif kind == "Reset" then
		clearFx(model)
		SK.dropAll(model)
		stateOf[model] = nil
		setGlow(model, Color3.new(1, 1, 1), 0, nil)
		setOutline(model, false)
		setTexture(parts, true)
		for _, p in ipairs(parts) do
			local o = orig[p]
			if o then
				p.Color, p.Material, p.Reflectance, p.Transparency = o[1], o[2], o[3], o[4]
				if o[5] ~= nil then p.CastShadow = o[5] end
				p:SetAttribute("PS_Col", o[1])
			end
			p:SetAttribute("PS_T", nil)
			p:SetAttribute("PS_W", nil)
		end
		CollectionService:RemoveTag(model, ANIM_TAG)   -- 動かす担当には、最後に伝える (色は上で元に戻し済み)
		CollectionService:RemoveTag(model, GLOW_TAG)
		for _, n in ipairs(ANIM_ATTRS) do model:SetAttribute(n, nil) end
		return "元に戻しました"
	end
	return "不明な操作です"
end

SK.PRESETS = PRESETS   -- 画面側が、プリセットの中身 (色・分類・表示) を読むため
SK.FX_COUNT = #FX_NAMES
local ANIMCFG = { flowMul = 1, flowFar = 300, flowFace = true, sheenFar = 160, nearN = 6, glowGuard = true }
local GATE = setmetatable({}, { __mode = "k" })
local LBW = setmetatable({}, { __mode = "k" })
do
	local RunService = game:GetService("RunService")
	local CS = game:GetService("CollectionService")
	local Lighting = game:GetService("Lighting")
	local active = {}   -- 板 -> 状態

	local function smooth(x)
		x = math.clamp(x, 0, 1)
		return x * x * (3 - 2 * x)
	end
	local noise = math.noise or function(x, y, z) return math.sin(x * 12.9898 + (y or 0) * 78.233 + (z or 0) * 37.719) * 0.5 end
	local function hash(n)   -- 0〜1 の、番号から決まる疑似乱数 (同じ番号なら、みんな同じ値)
		local v = math.sin(n * 127.1 + 311.7) * 43758.5453
		return v - math.floor(v)
	end
	local function lerpC(a, b, k)
		return Color3.new(a.R + (b.R - a.R) * k, a.G + (b.G - a.G) * k, a.B + (b.B - a.B) * k)
	end
	local SOS_ON = { { 0, 1 }, { 2, 3 }, { 4, 5 }, { 8, 11 }, { 12, 15 }, { 16, 19 }, { 22, 23 }, { 24, 25 }, { 26, 27 } }
	local PULSE = {
		Sine = function(t, sp) return 0.15 + 0.85 * (0.5 + 0.5 * math.sin(t * sp * 6.2832)) end,
		Beat = function(t, sp)   -- ドクン、ドクン
			local ph = (t * sp) % 1
			local function bump(c, w)
				local d = (ph - c) / w
				return math.exp(-d * d)
			end
			return 0.12 + 0.88 * math.min(1, bump(0.08, 0.07) + 0.75 * bump(0.28, 0.07))
		end,
		Flicker = function(t, sp)   -- ろうそくのゆらぎ
			local n = noise(t * sp * 2.2, 3.7, 0.5) * 1.6 + noise(t * sp * 7.1, 1.3, 0.2) * 0.5
			return math.clamp(0.62 + n * 0.5, 0.18, 1)
		end,
		Strobe = function(t, sp)   -- ピカッ、ピカッ (角はなめらか)
			return 0.08 + 0.92 * smooth(0.5 + 2.2 * math.sin(t * sp * 6.2832))
		end,
		Breath = function(t, sp)   -- すぅっと明るくなって、ゆっくり暗くなる (呼吸)
			local ph = (t * sp) % 1
			local v = (ph < 0.4) and smooth(ph / 0.4) or smooth(1 - (ph - 0.4) / 0.6)
			return 0.08 + 0.92 * v
		end,
		Lightning = function(t, sp)   -- 雷: ふだんは暗く、ときどきバリッと2〜3回光る (光る位置は毎回ちがう)
			local x = t * sp
			local d = (x % 1) - (0.12 + 0.5 * hash(math.floor(x)))
			local v = 0
			if d >= 0 then
				v = math.exp(-(d / 0.012) ^ 2) + 0.7 * math.exp(-((d - 0.07) / 0.02) ^ 2) + 0.45 * math.exp(-((d - 0.17) / 0.03) ^ 2) + 0.18 * math.exp(-d / 0.09)
			end
			return 0.05 + 0.95 * math.min(1, v)
		end,
		Neon = function(t, sp)   -- 切れかけのネオン: ジジッと暗くなったり戻ったりする
			local n1 = noise(t * sp * 2.4, 1.9, 0.3)
			local n2 = noise(t * sp * 9.7, 4.1, 0.8)
			local off = smooth((n1 - 0.12) / 0.2)
			local buzz = 0.86 + 0.14 * math.clamp(n2 * 2, -1, 1)
			local low = 0.1 + 0.2 * math.clamp(n2 * 2 + 0.5, 0, 1)
			return buzz + (low - buzz) * off
		end,
		Saw = function(t, sp)   -- だんだん明るくなって、パッと消える (警報)
			local ph = (t * sp) % 1
			return 0.08 + 0.92 * ph ^ 1.6
		end,
		Steps = function(t, sp)   -- 4段階で明るくなっていく (階段)
			local x = ((t * sp) % 1) * 4
			local k = math.floor(x)
			local e = smooth((x - k) / 0.12)
			local prev, cur = ((k + 3) % 4) / 3, k / 3
			return 0.1 + 0.9 * (prev + (cur - prev) * e)
		end,
		SOS = function(t, sp)   -- ・・・ーーー・・・ (SOS)
			local u = (t * sp / 0.12) % 34
			local v = 0
			for _, iv in ipairs(SOS_ON) do
				local k = smooth((u - iv[1]) / 0.2) * smooth((iv[2] - u) / 0.2)
				if k > v then v = k end
			end
			return 0.06 + 0.94 * v
		end,
		Twinkle = function(t, sp)   -- 星のまたたき: 明るいまま、こまかくチラチラする
			local n = noise(t * sp * 5.3, 2.2, 0.7) * 1.4 + noise(t * sp * 13.1, 5.1, 0.2) * 0.6
			return math.clamp(0.7 + 0.5 * n, 0.25, 1)
		end,
		Police = function(t, sp)   -- パトライト: 2回パパッと光って、ひと休み
			local ph = (t * sp) % 1
			local v = math.max(smooth(ph / 0.03) * smooth((0.1 - ph) / 0.03), smooth((ph - 0.18) / 0.03) * smooth((0.28 - ph) / 0.03))
			return 0.06 + 0.94 * v
		end,
		Fire = function(t, sp)   -- 炎のゆらぎ: 大きくゆれて、こまかくも揺れる
			local n = noise(t * sp * 3.1, 0.4, 1.1) * 1.2 + noise(t * sp * 8.7, 2.2, 0.9) * 0.7 + noise(t * sp * 17, 5, 3) * 0.35
			return math.clamp(0.7 + 0.55 * n, 0.2, 1)
		end,
		Glitch = function(t, sp)   -- バグったような点滅: ふだんは明るく、ときどき一瞬ガクッと落ちる
			local k = math.floor(t * sp * 9)
			local r = hash(k)
			if r > 0.82 then return 0.1 + 0.5 * hash(k + 7) end
			if r < 0.1 then return 1 end
			return 0.88
		end,
		Pop = function(t, sp)   -- ポン、ポンと光って、すっと消える
			local ph = (t * sp) % 1
			return 0.06 + 0.94 * math.exp(-ph * 5)
		end,
		Wobble = function(t, sp)   -- ゆらゆら: 2つの波がまざる
			local x = t * sp * 6.2832
			return 0.15 + 0.85 * (0.5 + 0.25 * math.sin(x) + 0.25 * math.sin(x * 2.7 + 1.3))
		end,
		Drift = function(t, sp)   -- ふわふわ: ゆっくり、不規則に明るさが漂う
			return math.clamp(0.55 + 0.75 * noise(t * sp * 0.8, 9.1, 0.4), 0.12, 1)
		end,
		Triple = function(t, sp)   -- ドクドクドク: 3回つづけて光って、ひと休み
			local ph = (t * sp) % 1
			local v = 0
			for _, c in ipairs({ 0.05, 0.15, 0.25 }) do
				local d = (ph - c) / 0.04
				v = math.max(v, math.exp(-d * d))
			end
			return 0.1 + 0.9 * v
		end,
	}
	local function tri(x)
		x = x % 1
		return 1 - math.abs(2 * x - 1)
	end
	local function lightOf(m)
		local h = m:FindFirstChild("SoundPart") or m.PrimaryPart
		return h and h:FindFirstChild("SkinGlow") or nil
	end
	local function nightK()
		local ok, c = pcall(function() return Lighting.ClockTime end)
		if not ok or typeof(c) ~= "number" then return 0 end
		local d = math.min(math.abs(c), math.abs(24 - c))
		return smooth((7 - d) / 2)
	end

	local function restoreColors(a)
		if not a.colored then return end
		a.colored = false
		for _, p in ipairs(a.parts or {}) do
			local c = p.Parent and p:GetAttribute("PS_Col")
			if c then p.Color = c end
		end
	end
	local function restoreLight(m, a, what)
		local l = lightOf(m)
		if what == "B" then
			a.litB = false
			local b = m:GetAttribute("PS_GlowB")
			if l and b and b > 0 then l.Brightness = b end
		else
			a.litC = false
			local c = m:GetAttribute("PS_GlowCol")
			if l and c then l.Color = c end
		end
	end

	local function camDist(m, a, t)
		if a.pv then return 0 end   -- プレビューの板は、いつも「いちばん近い」あつかい (小さな窓の中なので、遠くても止めない)
		if a.dT and t - a.dT < 0.3 then return a.dist or 0 end
		a.dT = t
		local d = 0
		local cam = workspace.CurrentCamera
		if cam then
			local ok, v = pcall(function() return (cam.CFrame.Position - m:GetPivot().Position).Magnitude end)
			if ok and type(v) == "number" then d = v end
		end
		a.dist = d
		return d
	end

	local FACE_N = { Front = Vector3.new(0, 0, -1), Back = Vector3.new(0, 0, 1), Left = Vector3.new(-1, 0, 0), Right = Vector3.new(1, 0, 0), Top = Vector3.new(0, 1, 0) }
	local FACE_AX = { Front = "Z", Back = "Z", Left = "X", Right = "X", Top = "Y" }
	local VIS_EVERY, VIS_MARGIN = 0.12, 1.5
	local PHASE_MIN = 1 / 1000   -- 流れの位置がこれ(1周の割合)より進んでいない間は、面の色を書き換えない
	local function faceSee(p, sg, cp)
		local ok, res = pcall(function()
			local fname = sg.Face.Name
			local n = FACE_N[fname]
			if not n then return true end
			local cf, sz = p.CFrame, p.Size
			local nw = cf:VectorToWorldSpace(n)
			local c = cf.Position + nw * (sz[FACE_AX[fname]] * 0.5)
			return nw:Dot(cp - c) > -VIS_MARGIN
		end)
		return (not ok) or res
	end
	local function refreshVis(a, t)
		a.visT = t
		local cp
		if not a.pv then
			local cam = workspace.CurrentCamera
			if cam then
				local ok, v = pcall(function() return cam.CFrame.Position end)
				if ok and typeof(v) == "Vector3" then cp = v end
			end
		end
		local newlyShown = false
		for _, list in ipairs({ a.fl or {}, a.sh or {} }) do
			for _, e in ipairs(list) do
				local v = (cp == nil) or faceSee(e.p, e.sg, cp)
				if v and e.vis == false then newlyShown = true end
				e.vis = v
			end
		end
		if newlyShown then a.lastPh = nil end   -- 見えるようになった面は、すぐに今の色へ (流れの位置が同じでも書き直す)
	end

	local function scanSheen(m, a, t)
		local list = {}
		for _, p in ipairs(a.parts) do
			for _, c in ipairs(p:GetChildren()) do
				if c.Name == "SkinFace" then
					local f = c:FindFirstChild("Sheen")
					local g = f and f:FindFirstChildOfClass("UIGradient")
					if g then list[#list + 1] = { g = g, w = p:GetAttribute("PS_W") or 0, vert = g.Rotation > 45, x = nil, p = p, sg = c } end
				end
			end
		end
		a.sh = list
		a.shT = t
		a.visT = nil   -- 探し直したら、見えるかも測り直す
	end
	local function stepSheen(m, a, t, sp)
		if not a.sh or t - (a.shT or -9) > 0.5 then scanSheen(m, a, t) end
		if not a.pv and t - (a.visT or -9) > VIS_EVERY then refreshVis(a, t) end
		local f = 0.12 + 0.5 * sp   -- 1秒あたりに走る回数
		for _, e in ipairs(a.sh) do
			if e.g.Parent and e.vis ~= false then
				local u = (t * f - e.w * 0.3) % 1   -- 板の端から端へ、少しずつ遅れて光る
				local x = (u < 0.45) and (-1.2 + 2.4 * (u / 0.45)) or -1.3
				if e.x ~= x then
					e.x = x
					e.g.Offset = e.vert and Vector2.new(0, x) or Vector2.new(x, 0)
				end
			end
		end
	end

	local function scanFlow(m, a, t)
		local list, pt = {}, {}
		for i, p in ipairs(a.parts) do
			pt[i] = p:GetAttribute("PS_T") or 0
			for _, c in ipairs(p:GetChildren()) do
				if c.Name == "SkinFace" then
					local f = c:FindFirstChild("G")
					local tc = f and f:GetAttribute("PS_tc")
					if tc then
						local g = f:FindFirstChildOfClass("UIGradient")
						if g then list[#list + 1] = { g = g, tc = tc, ts = f:GetAttribute("PS_ts") or 0, p = p, sg = c } end
					end
				end
			end
		end
		a.fl, a.pt, a.flT, a.flId = list, pt, t, a.fid
		a.visT = nil     -- 探し直したら、見えるかも測り直す
		a.lastPh = nil   -- 新しく出来た面にも、すぐ今の色を書く
	end
	local function flowLod(a)
		local r = a.rank or 1
		local lod
		if a.pv then
			lod = 1
		elseif (a.dist or 0) > ANIMCFG.flowFar then
			lod = 0
		elseif r <= ANIMCFG.nearN then
			lod = 1
		elseif r <= ANIMCFG.nearN * 2 then
			lod = 2
		elseif r <= ANIMCFG.nearN * 5 then
			lod = 3
		else
			lod = 5   -- 数が多い時の、いちばん後ろの板は 5フレームに1回 (止めると、近くで固まって見えるので止めない)
		end
		if lod > 0 then lod = lod * ANIMCFG.flowMul end
		return lod
	end

	local frameNo, nightNo, nightV = 0, -1, 0
	local function nightNow()   -- 夜の度合い。夜だけ光る板がある時だけ、1フレームに1回だけ測る
		if nightNo ~= frameNo then
			nightNo = frameNo
			nightV = nightK()
		end
		return nightV
	end
	local function step(m, a, t)
		local rb = m:GetAttribute("PS_Rb") == true
		local pul = m:GetAttribute("PS_Pulse") or 0
		local flow = m:GetAttribute("PS_Flow") or 0
		local body = m:GetAttribute("PS_PulseBody") == true
		local speed = m:GetAttribute("PS_RbSpeed") or 0.15
		local sat = m:GetAttribute("PS_RbSat") or 0.85
		local depth = m:GetAttribute("PS_PulseDepth") or 1
		local wave = m:GetAttribute("PS_PulseWave") or 0
		local gmode = m:GetAttribute("PS_GMode") or "Solid"
		local onlyNight = m:GetAttribute("PS_Night") == true
		if not a.parts then a.parts = partsOf(m) end
		local fn, pm = nil, 1
		if pul > 0 then
			fn = PULSE[m:GetAttribute("PS_PulseStyle") or "Sine"] or PULSE.Sine
			pm = 1 - depth * (1 - fn(t, pul))
		end

		local cfg
		if flow > 0 and not rb then
			local ga, gb = m:GetAttribute("PS_GA"), m:GetAttribute("PS_GB")
			if ga and gb then
				cfg = a.cfg or {}
				a.cfg = cfg
				cfg.a, cfg.b, cfg.c = ga, gb, m:GetAttribute("PS_GC")
				cfg.rev = m:GetAttribute("PS_GRev") == true
				cfg.mid = m:GetAttribute("PS_GMid") or 0.5
				cfg.stripes = m:GetAttribute("PS_GStripes") or 0
				local fid = m:GetAttribute("PS_FId") or 0
				if a.fid ~= fid or not a.lut then
					a.fid = fid
					a.lut = SK.cycLUT(cfg)
					a.pt = nil
				end
				if not a.pt or a.flId ~= a.fid then scanFlow(m, a, t) end
			end
		end
		local bodyPulse = fn ~= nil and body
		local doFlow, phase = false, 0
		if cfg then
			if a.ffSeen ~= ANIMCFG.flowFace then   -- 「面も書き換える」の設定が変わった直後は、すぐ今の色に合わせる
				a.ffSeen = ANIMCFG.flowFace
				a.lastPh = nil
			end
			a.fc = (a.fc or 0) + 1
			local lod = flowLod(a)
			doFlow = lod > 0 and (a.fc % lod == 0)
			phase = (t * flow) % 1
			if doFlow then
				local lp = a.lastPh
				if lp then
					local d = math.abs(phase - lp)
					if d > 0.5 then d = 1 - d end
					if d < PHASE_MIN then doFlow = false end
				end
				if doFlow then a.lastPh = phase end
			end
		end
		if rb or bodyPulse or doFlow then
			local spread = m:GetAttribute("PS_RbSpread") or 0
			local bm = bodyPulse and (0.4 + 0.6 * pm) or 1
			local lut = a.lut
			for i, p in ipairs(a.parts) do
				if p.Parent then
					local c
					if rb then
						local T = p:GetAttribute("PS_T") or 0
						c = Color3.fromHSV((t * speed + spread * T) % 1, sat, 1)
					elseif cfg then
						c = SK.flowCol(cfg, lut, (a.pt[i] or 0) - phase)
					else
						c = p:GetAttribute("PS_Col")
					end
					if c then
						local k = bm
						if bodyPulse and wave > 0 then
							local W = p:GetAttribute("PS_W") or 0
							k = 0.4 + 0.6 * (1 - depth * (1 - fn(t - wave * W / pul, pul)))
						end
						if k ~= 1 then c = Color3.new(c.R * k, c.G * k, c.B * k) end
						p.Color = c
					end
				end
			end
			a.colored = true
		elseif not cfg then
			restoreColors(a)
		end
		if doFlow and ANIMCFG.flowFace then
			if not a.fl or t - (a.flT or -9) > 0.35 then scanFlow(m, a, t) end
			if not a.pv and t - (a.visT or -9) > VIS_EVERY then refreshVis(a, t) end
			for _, e in ipairs(a.fl) do
				if e.g.Parent and e.vis ~= false then e.g.Color = SK.flowSeq(cfg, a.lut, e.tc, e.ts, phase) end
			end
		end

		local l = lightOf(m)
		if l then
			local gb = m:GetAttribute("PS_GlowB") or 0
			if gb > 0 and (fn ~= nil or onlyNight) then
				l.Brightness = gb * pm * (onlyNight and nightNow() or 1) * (GATE[m] or 1)
				LBW[m] = os.clock()
				a.litB = true
			elseif a.litB then
				restoreLight(m, a, "B")
			end
			if rb then
				l.Color = Color3.fromHSV((t * speed) % 1, sat, 1)
				a.litC = true
			elseif gmode ~= "Solid" and gb > 0 then
				local ca = m:GetAttribute("PS_GlowCol")
				if ca then
					local sp = m:GetAttribute("PS_GSpeed") or 0.3
					local c
					if gmode == "Hue" then
						local h, sa = ca:ToHSV()
						c = Color3.fromHSV((h + t * sp) % 1, math.max(sa, 0.6), 1)
					elseif gmode == "Tri" then   -- 3つの色を順ぐりに
						local h, sa, va = ca:ToHSV()
						local cb = m:GetAttribute("PS_GlowCol2") or Color3.fromHSV((h + 0.333) % 1, sa, va)
						local cc = m:GetAttribute("PS_GlowCol3") or Color3.fromHSV((h + 0.667) % 1, sa, va)
						local x = (t * sp) % 3
						local k = math.floor(x)
						local from = (k == 0 and ca) or (k == 1 and cb) or cc
						local to = (k == 0 and cb) or (k == 1 and cc) or ca
						c = lerpC(from, to, smooth(x - k))
					elseif gmode == "Rand" then   -- ランダムな色へ、つぎつぎ変わる (見ている人どうしで同じ色)
						local _, sa = ca:ToHSV()
						sa = math.max(sa, 0.6)
						local x = t * sp * 1.2
						local k = math.floor(x)
						c = lerpC(Color3.fromHSV(hash(k), sa, 1), Color3.fromHSV(hash(k + 1), sa, 1), smooth(x - k))
					elseif gmode == "Flame" then   -- 2つの色のあいだを、炎のようにゆらゆら
						local cb = m:GetAttribute("PS_GlowCol2")
						if not cb then
							local h, sa, va = ca:ToHSV()
							cb = Color3.fromHSV((h + 0.08) % 1, sa, va)
						end
						local f = math.clamp(0.5 + 0.9 * noise(t * sp * 5, 3.3, 1.1) + 0.35 * noise(t * sp * 13, 1.1, 4.4), 0, 1)
						c = lerpC(ca, cb, f)
					else
						local cb = m:GetAttribute("PS_GlowCol2")
						if not cb then
							local h, sa, v = ca:ToHSV()
							cb = Color3.fromHSV((h + 0.5) % 1, sa, v)   -- 2つ目の色を決めていなければ、反対の色
						end
						if gmode == "Blend" then
							c = lerpC(ca, cb, 0.5 - 0.5 * math.cos(t * sp * 6.2832))
						else
							c = lerpC(ca, cb, smooth(0.5 + 2.5 * math.sin(t * sp * 6.2832)))
						end
					end
					l.Color = c
					a.litC = true
				end
			elseif a.litC then
				restoreLight(m, a, "C")
			end
		end

		local sh = m:GetAttribute("PS_Sheen") or 0
		if sh > 0 then
			if (a.dist or 0) < ANIMCFG.sheenFar then
				a.shRest = nil
				stepSheen(m, a, t, sh)
			elseif not a.shRest and a.sh then
				a.shRest = true
				for _, e in ipairs(a.sh) do
					if e.g.Parent and e.x ~= -1.3 then
						e.x = -1.3
						e.g.Offset = e.vert and Vector2.new(0, -1.3) or Vector2.new(-1.3, 0)
					end
				end
			end
		elseif a.sh then
			a.sh = nil
			a.shRest = nil
		end
	end

	local remove   -- (下で定義。毎フレームの処理から呼ぶので、先に宣言しておく)
	local addNo = 0
	local conn = nil
	local lastRank = -9
	local function rankFlow(t)
		lastRank = t
		local list = {}
		for m, a in pairs(active) do
			camDist(m, a, t)
			if not a.pv and (m:GetAttribute("PS_Flow") or 0) > 0 then list[#list + 1] = a end
		end
		table.sort(list, function(x, y)
			local dx, dy = x.dist or 0, y.dist or 0
			if dx ~= dy then return dx < dy end
			return (x.n or 0) < (y.n or 0)   -- 同じ距離の時は、出てきた順 (順位が毎回入れ替わって、細かさがちらつかないように)
		end)
		for i, a in ipairs(list) do a.rank = i end
	end
	local function onFrame()
		local ok, t = pcall(function() return workspace:GetServerTimeNow() end)
		if not ok then t = os.clock() end
		local clk = os.clock()
		frameNo = frameNo + 1
		if clk - lastRank > 0.3 then rankFlow(clk) end
		for m, a in pairs(active) do
			if m.Parent then
				camDist(m, a, clk)
				if not pcall(step, m, a, t) then remove(m) end   -- 何かで失敗した板は外す (エラーが毎フレーム出続けないように)
			else
				remove(m)
			end
		end
	end
	local function sync()
		if next(active) ~= nil then
			if not conn then conn = RunService.RenderStepped:Connect(onFrame) end
		elseif conn then
			conn:Disconnect()
			conn = nil
		end
	end
	local function add(m)
		if active[m] or typeof(m) ~= "Instance" or not m:IsA("Model") then return end
		local a = {}
		active[m] = a
		addNo = addNo + 1
		a.n = addNo
		a.pv = (m:GetAttribute("PS_Preview") == true)
		a.c1 = m.ChildAdded:Connect(function() a.parts = nil a.sh = nil a.pt = nil end)
		a.c2 = m.ChildRemoved:Connect(function() a.parts = nil a.sh = nil a.pt = nil end)
		sync()
	end
	function remove(m)
		local a = active[m]
		if not a then return end
		active[m] = nil
		if a.c1 then a.c1:Disconnect() end
		if a.c2 then a.c2:Disconnect() end
		pcall(function()
			if a.parts == nil then a.parts = partsOf(m) end
			restoreColors(a)
			if a.litB then restoreLight(m, a, "B") end
			if a.litC then restoreLight(m, a, "C") end
		end)
		sync()
	end

	for _, m in ipairs(CS:GetTagged(ANIM_TAG)) do add(m) end
	CS:GetInstanceAddedSignal(ANIM_TAG):Connect(add)
	CS:GetInstanceRemovedSignal(ANIM_TAG):Connect(remove)
end


do
	local RunService = game:GetService("RunService")
	local CS = game:GetService("CollectionService")
	local Lighting = game:GetService("Lighting")
	local HALO_TEX = "rbxasset://textures/particles/smoke_main.dds"
	local LO, HI = 14, 46     -- この速さ (studs/秒) から効きはじめ、HI でいちばん強い
	local DIM = 0.5           -- いちばん強い時に、光をうすくする割合
	local RATE = 11           -- いちばん強い時の、ふくらみの粒の数 (1秒あたり)
	local FAR = 220           -- これより遠い板は見守らない (studs)
	local guarded = {}        -- 板 -> 状態
	local conn = nil
	local sync

	local function smooth01(x)
		x = math.clamp(x, 0, 1)
		return x * x * (3 - 2 * x)
	end
	local function hostOf(m)
		return m:FindFirstChild("SoundPart") or m.PrimaryPart
	end
	local function nightF()
		local ok, c = pcall(function() return Lighting.ClockTime end)
		if not ok or typeof(c) ~= "number" then return 0 end
		local d = math.min(math.abs(c), math.abs(24 - c))
		return smooth01((7 - d) / 2)
	end
	local function makeHalo(h)
		local e = Instance.new("ParticleEmitter")
		e.Name = "SkinGlowSoft"
		e.Texture = HALO_TEX
		e.LightEmission = 1
		e.Lifetime = NumberRange.new(0.32, 0.42)
		e.Speed = NumberRange.new(0, 0)
		e.Acceleration = Vector3.new(0, 0, 0)
		e.Rotation = NumberRange.new(0, 360)
		e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.84), NumberSequenceKeypoint.new(0.75, 0.88), NumberSequenceKeypoint.new(1, 1) })
		e.Rate = 0
		pcall(function() e.LightInfluence = 0 end)
		pcall(function() e.LockedToPart = true end)   -- 板といっしょに動く (置き去りにならない)
		e.Parent = h
		return e
	end

	local function stepOne(m, g, dt, now)
		local h = g.h
		if not h or h.Parent ~= m then
			h = hostOf(m)
			g.h, g.lp, g.l, g.e = h, nil, nil, nil
			if not h then return end
		end
		local l = g.l
		if not l or l.Parent ~= h then
			l = h:FindFirstChild("SkinGlow")
			g.l = l
			g.e = h:FindFirstChild("SkinGlowSoft")
		end
		local pos = h.Position
		local sp = 0
		local lp = g.lp
		g.lp = pos
		if lp then
			local d = (pos - lp).Magnitude
			if d < 40 then sp = d / dt end   -- 1フレームで 40 studs 以上とんだ時は、ワープなので速さに数えない
		end
		g.sp = g.sp + (sp - g.sp) * 0.4
		if now - g.dT > 0.4 then   -- 遠い板は見守らない (0.4秒ごとに距離を測る)
			g.dT = now
			local cam = workspace.CurrentCamera
			if cam then
				local ok, v = pcall(function() return (cam.CFrame.Position - pos).Magnitude end)
				if ok and type(v) == "number" then g.far = v > FAR end
			end
		end
		local tgt = 0
		if l and ANIMCFG.glowGuard and not g.far then tgt = smooth01((g.sp - LO) / (HI - LO)) end
		local k = (tgt > g.f) and (1 - math.exp(-dt * 18)) or (1 - math.exp(-dt * 3.2))
		g.f = g.f + (tgt - g.f) * k
		if g.f < 0.004 then g.f = 0 end
		if g.f == 0 and not g.on then return end   -- 止まっていて、何も書いていない間は、位置を見るだけ
		local f = g.f
		local on = f > 0
		g.on = on
		if not l then   -- 光が消えた (なくなった) なら、ふくらみも止める
			if g.e and g.e.Rate ~= 0 then g.e.Rate = 0 end
			return
		end
		local gb = m:GetAttribute("PS_GlowB") or 0
		local gate = 1 - DIM * f
		GATE[m] = (gate < 0.999) and gate or nil
		if now - (LBW[m] or -9) > 0.25 and gb > 0 then
			local want = gb * gate
			if math.abs(l.Brightness - want) > 0.002 then l.Brightness = want end
		end
		local rate = 0
		if f > 0.02 and gb > 0 then
			local night = (m:GetAttribute("PS_Night") == true) and nightF() or 1
			rate = RATE * f * math.clamp(0.35 + gb * 0.25, 0.35, 1.4) * night
		end
		if rate > 0.05 then
			local e = g.e
			if not e or e.Parent ~= h then
				e = makeHalo(h)
				g.e = e
				g.szT = nil
			end
			if not g.szT or now - g.szT > 2 then   -- 大きさは、板ぜんたいの大きさに合わせる (ときどき測りなおす)
				g.szT = now
				local ok, v = pcall(function() return m:GetExtentsSize() end)
				local d = (ok and typeof(v) == "Vector3") and math.max(v.X, v.Y, v.Z) or 5
				d = math.clamp(d, 3, 22)
				e.Size = NumberSequence.new(0.9 * d, 1.5 * d)
			end
			if now - (g.colT or -9) > 0.1 then   -- 色は、光の色 (レインボーなどの動きにも合わせる) を少し白くしたもの
				g.colT = now
				local c = l.Color
				e.Color = ColorSequence.new(Color3.new(c.R + (1 - c.R) * 0.25, c.G + (1 - c.G) * 0.25, c.B + (1 - c.B) * 0.25))
			end
			if math.abs(e.Rate - rate) > 0.1 then e.Rate = rate end
		elseif g.e and g.e.Rate ~= 0 then
			g.e.Rate = 0
		end
	end

	local function drop(m)
		local g = guarded[m]
		if not g then return end
		guarded[m] = nil
		GATE[m] = nil
		pcall(function()
			if g.e then g.e:Destroy() end
			if g.on and g.l and g.l.Parent then   -- うすくしたまま外れないよう、もとの明るさにもどす
				local gb = m:GetAttribute("PS_GlowB") or 0
				if gb > 0 then g.l.Brightness = gb end
			end
		end)
		sync()
	end

	local function onFrame(dt)
		if type(dt) ~= "number" or dt <= 0 then return end
		if dt > 0.1 then dt = 0.1 end   -- 画面が止まった直後の1フレームは、大きな値になるので、おさえる
		local now = os.clock()
		for m, g in pairs(guarded) do
			if m.Parent then
				if pcall(stepOne, m, g, dt, now) then
					g.err = 0
				else
					g.err = (g.err or 0) + 1
					if g.err > 30 then drop(m) end   -- 続けて失敗する板は外す (エラーが出つづけないように)
				end
			else
				drop(m)
			end
		end
	end
	function sync()
		if next(guarded) ~= nil then
			if not conn then conn = RunService.RenderStepped:Connect(onFrame) end
		elseif conn then
			conn:Disconnect()
			conn = nil
		end
	end
	local function add(m)
		if guarded[m] or typeof(m) ~= "Instance" or not m:IsA("Model") then return end
		if m:GetAttribute("PS_Preview") == true then return end   -- 小さな窓の中のプレビューは、動かないので見守らない
		guarded[m] = { sp = 0, f = 0, dT = -9, err = 0 }
		sync()
	end

	for _, m in ipairs(CS:GetTagged(GLOW_TAG)) do add(m) end
	CS:GetInstanceAddedSignal(GLOW_TAG):Connect(add)
	CS:GetInstanceRemovedSignal(GLOW_TAG):Connect(drop)
end
	return applySkin, LOOKS, ANIMCFG, SK
end)()
ENG.CAT = (function()
local C = Color3.fromRGB
local CAT = {}

local function parse(src)
	local list = {}
	for line in string.gmatch(src, "[^\n]+") do
		local a, b, c, d = string.match(line, "^([^|]*)|([^|]*)|([^|]*)|(.*)$")
		if a then list[#list + 1] = { id = a, label = b, cats = c, desc = d } end
	end
	return list
end

CAT.MAT_CATS = {
	{ "b", "🧱 基本" }, { "m", "⚙️ 金属" }, { "g", "💎 宝石・ガラス" }, { "w", "🪵 木" }, { "s", "🪨 石・土" },
	{ "n", "🌿 自然" }, { "d", "🏠 日用品" }, { "c", "🧵 布・革" }, { "p", "🍬 ポップ" }, { "l", "💡 光る" },
}
CAT.MATS = parse([==[
Plastic|🧴 プラスチック|bd|ふつうのプラスチック。ほどよい質感の青い板になります。
SmoothPlastic|🫧 つるつる|bd|表面がなめらかで、少しだけツヤのある白い板です。
Wood|🪵 木|bw|木目のある茶色い板です。
WoodPlanks|📏 板木|bw|板を並べたような木目の、明るい茶色の板です。
Metal|⚙️ 金属|bm|グレーの金属で、反射があります。
DiamondPlate|🔷 ダイヤ板|bm|ひし形の凹凸がある、鉄板のような素材です。
Foil|🪞 ホイル|bm|アルミホイルのような、ピカピカした銀色です。
Neon|💡 ネオン|bl|自分で光る素材です。水色に光ります。
Glass|🔮 ガラス|bg|透明感のあるガラスで、反射があります。
Ice|🧊 氷|bgn|青白くて半透明の氷です。
Marble|🏛 大理石|bs|白くて、石の模様と少しのツヤがあります。
Granite|🪨 花崗岩|bs|ざらざらした、グレーの石です。
Slate|⬛ スレート|bs|暗い灰色の、平らな石板です。
Concrete|🏗 コンクリ|bs|コンクリートの灰色です。
Brick|🧱 レンガ|bs|赤茶色のレンガの模様です。
Cobblestone|🛣 石畳|bs|丸い石を敷き詰めたような模様です。
Sand|🏖 砂|bsn|さらさらした砂の色と質感です。
Fabric|🧵 布|bc|布のあらい織り目の質感です。
ForceField|🛡 フォース|blg|フォースフィールド。うすく光る、バリアのような素材です。
Glacier|🏔 氷河|bgn|青みのある、厚い氷のような素材です。
Snow|☃️ 雪|bn|ふわっとした白い雪です。
Mud|🟤 泥|bsn|こげ茶色の泥です。
Rubber|⚫ ゴム|bd|黒くてマットな、ゴムの質感です。
Leather|👜 革|bc|茶色い革の質感です。
Plaster|🧱 しっくい|bsd|かべのような、ざらっとしたクリーム色です。
CeramicTiles|🚿 タイル|bds|つるっとした白いタイルです。
Carpet|🟥 カーペット|bcd|赤いカーペットの毛足の質感です。
Cardboard|📦 段ボール|bd|段ボールの紙の質感です。
Basalt|🌋 玄武岩|bs|黒っぽい、火山の石です。
Pebble|⚪ 小石|bs|小さな石が集まったような質感です。
Limestone|🦴 石灰岩|bs|うすいクリーム色の、やわらかな石です。
Sandstone|🏜 砂岩|bs|黄土色の、砂が固まった石です。
CorrodedMetal|🦀 さび金属|bm|さびて、茶色くなった金属です。
CrackedLava|🔥 溶岩|blns|ひび割れから、オレンジ色の光がもれる岩です。
Grass|🌱 草|bn|短い草の地面です。
LeafyGrass|🍃 葉の草|bn|葉のしげった、こい緑の草です。
Ground|🟫 地面|bsn|土の地面です。
Asphalt|🚧 アスファルト|bs|道路の、黒っぽい灰色です。
Pavement|🚶 舗装|bs|歩道のような、明るい灰色の石です。
Rock|⛰ 岩|bsn|ごつごつした、灰色の岩です。
Salt|🧂 塩|bn|白くてざらっとした、塩の結晶です。
ClayRoofTiles|🏠 瓦|bs|赤茶色の、焼き物の屋根瓦です。
RoofShingles|🏚 屋根板|bs|うすい板を重ねた、灰色の屋根です。
Gold|🥇 ゴールド|m|金色で、反射の強い金属です。
Silver|🥈 シルバー|m|銀色で、反射の強い金属です。
Bronze|🥉 ブロンズ|m|少し暗い、青銅色の金属です。
Copper|🔶 銅|m|赤みのあるオレンジ色の金属です。
Brass|🎺 真ちゅう|m|黄色みのある、くすんだ金色の金属です。
Platinum|💍 プラチナ|m|白く上品に光る、高級な金属です。
Titanium|🔩 チタン|m|青みがかった、かたい灰色の金属です。
Gunmetal|⚙️ ガンメタル|m|黒に近い、こい灰色の金属です。
Iron|🧲 鉄|m|ごつごつした、重い鉄の板です。
RoseGold|🌹 ローズゴールド|m|ピンクがかった金色の金属です。
BlackChrome|🖤 ブラッククローム|m|黒いのに、鏡のように映る金属です。
Mirror|🪞 ミラー|m|ほぼ鏡。まわりがくっきり映ります。
Stainless|🍴 ステンレス|m|台所の道具のような、明るい銀色です。
Mithril|🧝 ミスリル|m|うす青く光る、ゲームに出てくる銀です。
Orichalcum|🔱 オリハルコン|m|オレンジ色に光る、伝説の金属です。
Ruby|❤️ ルビー|g|赤い宝石です。透けて、光を通します。
Sapphire|💙 サファイア|g|深い青の宝石です。
Emerald|💚 エメラルド|g|緑の宝石です。
Amethyst|💜 アメジスト|g|紫の宝石です。
Topaz|💛 トパーズ|g|黄色の宝石です。
Aquamarine|🩵 アクアマリン|g|うすい水色の宝石です。
Diamond|💎 ダイヤモンド|g|ほぼ透明で、強く反射する宝石です。
Amber|🟠 琥珀|g|あめ色の、透きとおった樹脂です。
Jade|🟢 翡翠|g|しっとりした、緑の石です。
Obsidian|🖤 黒曜石|g|黒くてツルツルした、ガラスの石です。
Pearl|🦪 パール|g|白くやわらかく光る、真珠の色です。
Crystal|✨ クリスタル|g|澄んだ水晶。ほんのり光ります。
BlueGlass|🔵 青ガラス|g|青い色つきガラスです。
SmokeGlass|🕶 スモークガラス|g|黒っぽく透ける、車の窓のようなガラスです。
FrostGlass|🪟 すりガラス|g|表面がくもった、半透明のガラスです。
Opal|🌈 オパール|g|白地に、やさしく光る宝石です。
Oak|🌳 オーク|w|明るい茶色の、がっしりした木です。
Cherry|🍒 チェリー|w|赤みのある、つやのある木です。
Walnut|🥜 ウォールナット|w|こげ茶色の、落ち着いた木です。
Birch|🪵 白樺|w|白っぽくて明るい、うすい木です。
Bamboo|🎋 竹|w|黄緑がかった、竹の板です。
Ebony|⬛ 黒檀|w|ほとんど黒の、高級な木です。
Pine|🌲 松|w|黄色みのある、明るい木材です。
Mahogany|🟥 マホガニー|w|赤茶色の、重みのある木です。
Driftwood|🌊 流木|w|海で色がぬけた、灰色の木です。
Charred|🔥 焦げ木|w|表面が焦げた、黒い木です。
BlackMarble|⬛ 黒大理石|s|黒い大理石。つやがあります。
PinkMarble|🌸 ピンク大理石|s|うすいピンクの大理石です。
GreenMarble|🟩 緑大理石|s|深い緑の大理石です。
Quartz|🤍 石英|s|白くてつるっとした、明るい石です。
Lapis|🔷 ラピス|s|濃い青の、宝石のような石です。
WhiteBrick|⬜ 白レンガ|s|白くぬったレンガです。
MossyStone|🌿 苔むす石|s|こけの生えた、緑がかった石畳です。
Gravel|🪨 砂利|s|小さな石の、灰色の砂利道です。
RedSand|🟧 赤砂|s|赤みのある、乾いた砂です。
Clay|🏺 粘土|s|やわらかい、赤茶色の粘土です。
Coal|⚫ 石炭|s|真っ黒な石炭です。
Terracotta|🧱 テラコッタ|s|オレンジ色の、素焼きの色です。
Moss|🌿 こけ|n|しっとり濃い緑の、こけです。
Autumn|🍂 秋の葉|n|オレンジ色に染まった、落ち葉の色です。
Water|💧 水|n|透きとおった、水の青です。
DeepSea|🌊 深海|n|暗くて深い、海の青です。
Swamp|🐸 沼|n|にごった、緑茶色の泥です。
Cloud|☁️ 雲|n|ふわっと白い、雲の色です。
BlueIce|🧊 青い氷|n|青みが強い、分厚い氷です。
Frost|❄️ 霜|n|うっすら白い、霜の色です。
SakuraPetal|🌸 桜の花びら|n|うすいピンクの、花びらの色です。
Lawn|🌾 芝生|n|明るい緑の、手入れされた芝です。
Ceramic|🍵 陶器|d|つるっと白い、陶器の食器の色です。
Porcelain|🍽 磁器|d|白くてなめらかな、磁器です。
RedLacquer|🔴 赤漆|d|つやのある、赤い漆です。
BlackLacquer|⚫ 黒漆|d|つやのある、黒い漆です。
Paper|📄 紙|d|白くて、ざらっとした紙の色です。
Cork|🍾 コルク|d|うす茶色の、コルクの質感です。
Chalkboard|🖍 黒板|d|深い緑の、黒板の色です。
Carbon|🏎 カーボン|d|編み目のある、黒いカーボンです。
Milk|🥛 ミルク|d|やさしい白で、少しツヤがあります。
Denim|👖 デニム|c|青い、ジーンズの布です。
Velvet|🎭 ベルベット|c|深い紫の、なめらかな布です。
Silk|🧣 シルク|c|うすく光る、やわらかな布です。
Wool|🧶 ウール|c|ふわっとした、ベージュの毛糸です。
Canvas|🎨 キャンバス|c|あらい、生成り色の厚い布です。
BlackLeather|🧥 黒革|c|黒くて、少しツヤのある革です。
WhiteLeather|🥼 白革|c|白くて、少しツヤのある革です。
RedLeather|👞 赤革|c|赤くて、少しツヤのある革です。
Linen|🧺 リネン|c|麻の、ざっくりした布です。
Candy|🍬 キャンディ|p|ピンクの、つやつやのあめです。
Jelly|🍮 ゼリー|p|ぷるんと透ける、ピンクのゼリーです。
Gummy|🐻 グミ|p|黄緑の、半透明のグミです。
Slime|🦠 スライム|p|ぬるっと光る、緑のスライムです。
Chocolate|🍫 チョコ|p|こげ茶色の、チョコレートです。
Marshmallow|🍡 マシュマロ|p|ふわふわの、白いお菓子です。
Cheese|🧀 チーズ|p|黄色い、なめらかなチーズです。
Bubblegum|🎀 ガム|p|ピンクの、風船ガムです。
Balloon|🎈 風船|p|赤くて、ピカッとツヤのある風船です。
Lemon|🍋 レモン|p|明るい黄色の、レモンです。
Mint|🥬 ミント|p|さわやかな、うすい緑です。
Grape|🍇 ぶどう|p|紫の、少し透けたぶどうです。
Peach|🍑 もも|p|やわらかい、桃色です。
NeonPink|🩷 ネオンピンク|l|ピンクに強く光るネオンです。
NeonBlue|🩵 ネオンブルー|l|水色に強く光るネオンです。
NeonGreen|💚 ネオングリーン|l|緑に強く光るネオンです。
NeonOrange|🧡 ネオンオレンジ|l|オレンジに強く光るネオンです。
NeonPurple|💜 ネオンパープル|l|紫に強く光るネオンです。
NeonRed|❤️ ネオンレッド|l|赤に強く光るネオンです。
NeonYellow|💛 ネオンイエロー|l|黄色に強く光るネオンです。
NeonWhite|🤍 ネオンホワイト|l|白く光る、まぶしいネオンです。
Plasma|⚡ プラズマ|l|紫に、とても強く光ります。
Magma|🌋 マグマ|l|赤くひび割れて光る、溶岩です。
Radioactive|☢️ 放射能|l|蛍光の黄緑に、強く光ります。
Hologram|📡 ホログラム|l|うす水色の、半透明に光る板です。
Aura|🌟 オーラ|l|ピンクがかった、やわらかい光のバリアです。
Moonlight|🌙 月あかり|l|青白く、やさしく光ります。
Sunbeam|🌞 日の光|l|あたたかい金色に、強く光ります。
]==])

CAT.TWO_MATS = {
	"Metal", "Glass", "Neon", "Marble", "Foil", "Ice", "Rubber", "Leather", "Brick", "Granite", "DiamondPlate", "CrackedLava",
	"Gold", "Silver", "Copper", "Bronze", "Mirror", "Gunmetal", "Ruby", "Sapphire", "Emerald", "Diamond", "Obsidian", "Oak", "Ebony",
	"BlackMarble", "Carbon", "RedLacquer", "BlackLacquer", "Velvet", "Candy", "Jelly", "NeonPink", "NeonBlue", "Plasma", "Water", "Cloud", "Chocolate",
}
CAT.TWO_MODES = {
	{ "Top", "⬆ 上", "板の上がわのパーツだけを、別の素材にします。" },
	{ "Bottom", "⬇ 下", "板の下がわのパーツだけを、別の素材にします。" },
	{ "Half1", "◀ 前半", "板の前半分のパーツだけを、別の素材にします。" },
	{ "Half2", "▶ 後半", "板の後ろ半分のパーツだけを、別の素材にします。" },
	{ "Stripe", "▥ 1本おき", "パーツを1本おきに、別の素材にします。縞模様のようになります。" },
	{ "Outer", "▣ まわり", "板のまわり (ふち) のパーツだけを、別の素材にします。" },
	{ "Ends", "↔ 両はし", "板の長い方向の、両はしのパーツだけを、別の素材にします。" },
	{ "Center", "◎ まんなか", "板の長い方向の、まんなかのパーツだけを、別の素材にします。" },
	{ "Third1", "① 3分割の前", "板を3つに分けた、いちばん前だけを別の素材にします。" },
	{ "Third2", "② 3分割の中", "板を3つに分けた、まんなかだけを別の素材にします。" },
	{ "Third3", "③ 3分割の後", "板を3つに分けた、いちばん後ろだけを別の素材にします。" },
	{ "Every3", "▦ 3本おき", "パーツを3本に1本、別の素材にします。" },
	{ "Diag", "◢ ななめ", "板をななめに分けて、片がわだけを別の素材にします。" },
	{ "Inner", "▢ 内がわ", "板の内がわのパーツだけを、別の素材にします。(まわりの反対)" },
	{ "Checker", "♟ 市松", "市松模様のように、パーツを交互に別の素材にします。" },
}

CAT.PRESET_CATS = {
	{ "f", "🧚 幻想" }, { "n", "🌿 自然" }, { "h", "🔥 炎・光" }, { "w", "💧 水・氷" }, { "s", "🤖 SF" },
	{ "p", "🍭 ポップ" }, { "r", "👑 豪華" }, { "d", "🌙 夜" }, { "e", "🎉 イベント" },
}
CAT.PRESETS = parse([==[
Aurora|オーロラ|nf|緑・青・紫の3色が、ゆっくり流れます。ツヤと、やさしい光つきです。
Galaxy|ギャラクシー|sfd|濃い紺から紫へ、ゆっくり流れる宇宙の色です。キラキラと、ゆっくりした明滅つきです。
Chrome|クローム|sr|鏡のようにピカピカの、銀色の金属です。
Hologram|ホログラム|s|半透明で、虹色にゆっくり変わる色です。ツヤと、やさしい明滅つきです。
LavaFlow|溶岩フロー|h|赤から黄色へ流れる、燃える溶岩です。炎・火の粉・ゆらぐ光つきです。
Frozen|氷結|w|つめたい色の氷です。雪が舞います。
SakuraStorm|桜吹雪|ne|うすいピンクの板に、桜の花びらが舞います。
Cyber|サイバー|sd|黒い金属に、水色の光と縁取りがあります。ドクンと明滅します。
Fireflies|ほたるの夜|nd|暗い緑の板に、黄緑のほたるが飛びます。ゆらぐ光つきです。
CandyGloss|キャンディツヤ|p|ピンクから白へのグラデーションに、強いツヤとキラキラがつきます。
SunsetSky|夕焼け空|n|オレンジ・ピンク・紫が、上から下へ重なる夕焼けです。
Ocean|海|wn|深い青から水色へ流れる色です。あわが上がります。
Fairy|妖精|f|ほのかに光る、緑と黄色の板です。ほたると魔法の光がふわふわ飛びます。
MagicCircle|魔法陣|f|紫に光るガラスです。魔法の粒と後光、光る縁取りつきです。
Dragon|ドラゴン|fh|緑のうろこ色の金属です。火の粉と黒い煙が上がります。
CrystalCave|水晶の洞窟|f|紫の水晶です。ひび割れたようなツヤと、キラキラが重なります。
Phoenix|不死鳥|fh|赤から金色へ流れる、炎の板です。炎と火の粉が舞います。
Unicorn|ユニコーン|fp|パステルの虹色です。角が虹色に輝いて、キラキラします。
Celestial|天界|fr|白い大理石に、金の光です。後光と星くずがただよいます。
Meadow|草原|n|草の板に、緑の葉がひらひら舞います。
Autumn|紅葉|ne|黄色から赤茶へ変わる板に、落ち葉が舞い落ちます。
MossyRuins|苔の遺跡|n|こけむした石畳です。うす緑のもやがかかります。
Desert|砂漠|n|砂色の板に、砂ぼこりとうすいもやがかかります。
Rainforest|熱帯雨林|nw|濃い緑で、しっとりした板です。しずくともやが出ます。
Volcano|火山|hn|黒い岩の割れ目が燃えます。炎・火の粉・黒い煙つきです。
Campfire|たき火|h|焦げた木に、ゆれる炎です。炎・火の粉・煙つきです。
Torch|たいまつ|h|木のたいまつです。チラチラ揺れる炎つきです。
Sun|太陽|h|まぶしい黄色です。ゆっくり息をする光と、後光つきです。
Thunder|雷|hs|青白く光る板です。雷のように光り、電気の火花が飛びます。
Furnace|溶鉱炉|h|熱した金属です。下から赤く光り、火の粉が舞います。
NeonTube|ネオン管|hs|ピンクのネオン管です。パチパチ光る縁取りと、後光つきです。
DeepSea|深海|w|暗い青から水色へ変わる板です。ゆらめく光と、あわ・しずくつきです。
GlacierBlue|氷河|w|青白い氷です。雪ともやがただよいます。
RainyDay|雨の日|w|暗いスレートの板に、雨とうす霧が出ます。
Coral|サンゴ礁|wp|サンゴ色のグラデーションです。あわとキラキラつきです。
Waterfall|滝|wn|白から青へ流れる水です。しぶきともやがあがります。
DigitalRain|デジタルレイン|s|黒い板に緑の光です。バグったように点滅し、緑の雨が降ります。
Spaceship|宇宙船|s|銀色の船体です。青い光の縁取りと、走る光つきです。
PlasmaBall|プラズマ球|sh|紫に光る球です。色がゆれて、電気の火花が走ります。
LaserRed|赤レーザー|s|真っ赤に光り、ピカピカ点滅します。
Stealth|ステルス|sd|黒い板です。夜だけ緑の線が光ります。
Android|アンドロイド|s|白いボディに水色の光です。ドクドクと光ります。
Bubblegum|バブルガム|p|ピンクの強いツヤです。あわとキラキラつきです。
RainbowPop|レインボーポップ|p|ゆっくり虹色に変わる板です。紙吹雪つきです。
LemonSoda|レモンソーダ|pw|黄色い透明の板です。シュワシュワとあわが出ます。
PuruJelly|ぷるぷるゼリー|p|ピンクのゼリーです。ぷるぷると光がゆれます。
CottonCandy|わたあめ|p|ピンク・白・水色のふわふわです。もやとキラキラつきです。
Party|パーティー|pe|虹色にめぐりながら、ドクドク光ります。紙吹雪つきです。
GoldKing|黄金王|r|ピカピカの金です。光が走り、角が金色に輝きます。
DiamondKing|ダイヤ王|r|透明なダイヤです。虹色の光が走り、強くキラキラします。
RubyRed|紅玉|r|赤い宝石です。赤い光が走って、キラキラします。
EmeraldGreen|翠玉|r|緑の宝石です。緑の光が走って、キラキラします。
PlatinumMirror|白金ミラー|r|ほぼ鏡のプラチナです。角がするどく光ります。
BlackGold|黒と金|rd|黒から金色へのグラデーションです。金色に輝きます。
Moonlight|月光|d|夜だけ青白く光ります。後光ともやつきです。
Ghost2|幽霊|d|半透明で、ゆらゆら光ります。ほたると霧つきです。
DarkKnight|暗黒騎士|d|黒い鎧です。紫の光の縁取りと、青い角の輝きつきです。
Haunted|お化け屋敷|de|古くて焦げた、紫の板です。緑の光がチカチカして、霧が出ます。
Shadow|影|d|真っ黒な板です。赤い光がゆっくり息をします。
Christmas|クリスマス|e|赤・白・緑のしましまです。雪とキラキラつきです。
Halloween|ハロウィン|e|オレンジから紫へ変わる板です。チラチラ光り、霧とほたるが出ます。
Festival|お祭り|e|赤い布の、ちょうちんです。揺れる光と火の粉つきです。
NewYear|お正月|er|赤と金の板です。金銀の紙吹雪がふります。
Valentine|バレンタイン|ep|ピンクのハート色です。ドクンと光り、花びらが舞います。
Sunset|サンセット|b|オレンジに光るネオンです。
Lava|ラバ|b|オレンジ色に強く光る、溶岩のネオンです。
Forest|森|b|緑の布の素材です。
Ghost|ゴースト|b|うす白くて半透明の、ふわっと光るバリアです。
Sakura|さくら|b|うすいピンクで、ほんのり光ります。
Toxic|トキシック|b|毒のような黄緑に光るネオンです。
Royal|ロイヤル|b|濃い紫の、ガラスのような素材です。
Steel|鋼|b|青みのある、かたい鋼の金属です。
Lavender|ラベンダー|b|うすい紫の、やさしい色です。
Cocoa|ココア|b|こげ茶色の、あたたかい色です。
Midnight|真夜中|b|濃い紺色で、ほんのり光ります。
Coral2|コーラル|b|サンゴのような、明るいオレンジピンクです。
SkyBlue|スカイブルー|b|晴れた空の、うす青です。
Sunflower|ひまわり|b|ひまわりの、あざやかな黄色に光ります。
]==])

CAT.GLOSS = { "くっきり", "やわらか", "ガラス", "メタル", "ウェット", "パール", "ニス", "ダイヤ", "ブラッシュ", "水面", "漆", "琥珀", "蛍光灯", "スパークル", "マジョーラ", "サテン", "しま", "ダブルライン", "ドーム", "ひび氷" }
CAT.GLOSS_DESC = {
	"光の帯がはっきり出る、鏡のようなツヤです。(標準)", "広くやわらかい、おだやかなツヤです。", "細くするどい光が2本走る、ガラスのツヤです。", "細かい光の帯が5本ならぶ、金属のツヤです。",
	"小さな光がたくさん散る、濡れたようなツヤです。", "虹色にうつろう、やさしい真珠のツヤです。", "細くて鋭い光の線が1本走る、ニスのツヤです。", "虹色にきらめく面が、5つならぶダイヤのツヤです。",
	"細い線が6本ならぶ、ヘアラインの金属のツヤです。", "やわらかな波のような、水面のツヤです。", "するどい1本の光と、広いツヤが重なる漆のツヤです。", "あめ色の、とろんとしたツヤです。",
	"2本の長い光が走る、蛍光灯が映ったようなツヤです。", "小さな光が6つちらばる、スパークルのツヤです。", "見る角度で色がかわる、マジョーラのツヤです。", "広くてやさしい、サテンの光沢です。",
	"はっきりした縞が4本ならぶ、ツヤです。", "細い光が2本ならぶ、ツヤです。", "まるくふくらんだ、ドーム状のツヤです。", "細かい光が7本ならぶ、ひび割れた氷のツヤです。",
}
CAT.SKIES = { "☀️ 昼", "🌇 夕焼け", "🌙 夜", "🌃 ネオン街", "🌌 オーロラ", "💡 スタジオ", "🌄 朝焼け", "☁️ くもり", "🌲 森", "🏜 砂漠", "🪐 宇宙", "🌊 海", "🌋 火山", "🏔 雪原" }
CAT.SHEEN_COLS = { "白い光", "金色の光", "虹色の光", "青い光", "ピンクの光", "緑の光", "赤い光", "紫の光" }
CAT.EDGE_COLS = { "白", "金", "青", "ピンク", "緑", "虹" }
CAT.WEATHER = { "汚れ", "さび", "こけ", "雪", "焦げ", "砂ぼこり", "緑青", "霜", "泥はね", "すす", "色あせ", "金粉" }
CAT.WEATHER_DESC = {
	"全体に、うす茶色のよごれがつきます。", "オレンジ色のさびが、下の方に出ます。", "緑のこけが、下の方に出ます。", "白い雪が、上の方につもります。", "黒いこげが、全体につきます。",
	"黄土色の砂ぼこりが、全体にかかります。", "緑青 (ろくしょう) の青緑色が、全体に出ます。", "白い霜が、上の方につきます。", "茶色い泥はねが、下の方につきます。", "黒いすすが、上の方につきます。",
	"色がぬけて、白っぽくあせます。", "金色の粉が、上の方にかかります。",
}

CAT.TEX_SETS = {
	{ "🪞 鏡面ミラー", C(235, 240, 250), C(120, 140, 170), { refl = 1, gs = 1, sky = 1, edge = 0.3 }, "鏡のようにツルツルにします。" },
	{ "💧 ウェット", C(150, 210, 255), C(40, 90, 150), { refl = 0.7, gs = 5, sky = 1 }, "濡れたように、小さな光が散ります。" },
	{ "🍬 あめ玉", C(255, 150, 205), C(255, 230, 245), { refl = 0.55, gs = 7, sky = 6, sheen = 0.3, edge = 0.25 }, "あめ玉のような、つやつやの甘い光です。" },
	{ "🫧 パール", C(245, 240, 255), C(190, 170, 230), { refl = 0.6, gs = 6, sky = 1, sheen = 0.35, edge = 0.35 }, "真珠のように、虹色にやさしく光ります。" },
	{ "💎 ダイヤ", C(200, 240, 255), C(255, 200, 250), { refl = 0.85, gs = 8, sky = 6, sheen = 0.6, sc = 3, edge = 0.9 }, "虹色に強くきらめく、ダイヤのツヤです。" },
	{ "🌃 ネオンナイト", C(255, 90, 210), C(40, 30, 110), { refl = 0.7, gs = 1, sky = 4, sheen = 0.5, sc = 3, edge = 0.8 }, "ネオン街が映り込む、夜のツヤです。" },
	{ "🌅 夕焼けミラー", C(255, 170, 110), C(120, 80, 170), { refl = 0.8, gs = 2, sky = 2, sheen = 0.2, sc = 2 }, "夕焼け空が映り込む、金色のツヤです。" },
	{ "🔩 ブラッシュ金属", C(200, 205, 215), C(100, 106, 120), { refl = 0.55, gs = 4, sky = 6, edge = 0.4 }, "金属の、細かい筋の入ったツヤです。" },
	{ "🧽 つや消し", C(170, 170, 175), C(90, 90, 100), { refl = 0, gs = 2 }, "ツヤを消して、しっとりさせます。" },
	{ "🧪 さびてボロボロ", C(190, 110, 60), C(80, 50, 35), { var = 0.4, wea = 0.8, wk = 2 }, "さびて、古びた感じにします。" },
	{ "🌿 こけむす", C(110, 170, 70), C(40, 80, 40), { var = 0.3, wea = 0.7, wk = 3 }, "下の方から、こけがむします。" },
	{ "❄️ 雪化粧", C(250, 252, 255), C(170, 200, 235), { refl = 0.1, gs = 2, var = 0.1, wea = 0.7, wk = 4 }, "上の方に、雪がつもります。" },
	{ "🥄 ヘアライン", C(220, 224, 232), C(110, 118, 132), { refl = 0.6, gs = 9, sky = 6, edge = 0.3 }, "細い筋が入った、高級な金属のツヤです。" },
	{ "🌊 水面", C(120, 210, 255), C(30, 110, 200), { refl = 0.7, gs = 10, sky = 12, sheen = 0.25, sc = 4 }, "海の空が映る、波のようなツヤです。" },
	{ "🏮 漆塗り", C(200, 40, 40), C(40, 10, 14), { refl = 0.8, gs = 11, sky = 3, edge = 0.2 }, "するどい1本の光が走る、漆のツヤです。" },
	{ "🍯 あめ色", C(255, 190, 70), C(150, 80, 20), { refl = 0.6, gs = 12, sky = 10, edge = 0.2 }, "とろんとした、琥珀色のツヤです。" },
	{ "💡 蛍光灯の部屋", C(240, 248, 255), C(150, 170, 200), { refl = 0.75, gs = 13, sky = 6 }, "長い2本の光が映る、明るい部屋のツヤです。" },
	{ "✨ スパークル", C(255, 245, 190), C(150, 120, 255), { refl = 0.6, gs = 14, sky = 3, sheen = 0.4, sc = 3, edge = 0.5, ec = 6 }, "小さな光がちらばる、きらびやかなツヤです。" },
	{ "🦋 マジョーラ", C(120, 220, 255), C(255, 120, 230), { refl = 0.7, gs = 15, sky = 4, sheen = 0.3, sc = 3, edge = 0.4, ec = 6 }, "見る角度で色がかわる、不思議なツヤです。" },
	{ "🎀 サテン", C(255, 200, 220), C(190, 120, 160), { refl = 0.45, gs = 16, sky = 1 }, "広くてやさしい、絹のようなツヤです。" },
	{ "🦓 しまのツヤ", C(240, 240, 245), C(60, 60, 70), { refl = 0.6, gs = 17, sky = 6 }, "はっきりした縞の光が走ります。" },
	{ "🔱 ダブルライン", C(200, 220, 255), C(70, 90, 140), { refl = 0.7, gs = 18, sky = 6, edge = 0.3 }, "細い2本の光が走る、シャープなツヤです。" },
	{ "🔮 ドーム", C(200, 190, 255), C(80, 70, 160), { refl = 0.6, gs = 19, sky = 1 }, "まるくふくらんだ、ドーム状のツヤです。" },
	{ "🧊 ひび氷", C(210, 240, 255), C(90, 150, 220), { refl = 0.6, gs = 20, sky = 14, sheen = 0.3, sc = 4, edge = 0.5, ec = 3 }, "ひび割れた氷のような、細かい光です。" },
	{ "🌋 火山岩", C(130, 60, 40), C(30, 20, 20), { refl = 0.15, gs = 2, sky = 13, var = 0.35, wea = 0.5, wk = 10 }, "すすけた、火山の岩のような質感です。" },
	{ "🏜 砂ぼこり", C(225, 195, 140), C(150, 110, 70), { gs = 2, var = 0.2, wea = 0.7, wk = 6 }, "黄土色の砂ぼこりをかぶせます。" },
	{ "🗿 緑青 (古い銅)", C(110, 190, 160), C(50, 100, 90), { refl = 0.2, gs = 2, var = 0.3, wea = 0.8, wk = 7 }, "古い銅像のような、青緑のさびです。" },
	{ "🥶 霜つき", C(225, 240, 255), C(130, 180, 230), { refl = 0.3, gs = 3, sky = 14, var = 0.1, wea = 0.6, wk = 8 }, "上の方に、白い霜がつきます。" },
	{ "🐾 泥はね", C(150, 110, 70), C(70, 50, 30), { gs = 2, var = 0.3, wea = 0.7, wk = 9 }, "下の方に、泥がはねたようになります。" },
	{ "🕯 すすけた", C(110, 100, 95), C(30, 28, 28), { refl = 0.1, gs = 2, var = 0.35, wea = 0.75, wk = 10 }, "黒いすすで、くすんだ感じにします。" },
	{ "🎞 色あせた", C(200, 190, 180), C(140, 130, 120), { gs = 2, var = 0.2, wea = 0.7, wk = 11 }, "日に焼けたように、色があせます。" },
	{ "👑 金粉", C(255, 220, 120), C(180, 120, 30), { refl = 0.5, gs = 14, sky = 10, sheen = 0.5, sc = 2, edge = 0.6, ec = 2, wea = 0.5, wk = 12 }, "金色の粉をまぶしたような、豪華なツヤです。" },
	{ "🌌 宇宙のツヤ", C(120, 90, 230), C(20, 14, 70), { refl = 0.75, gs = 3, sky = 11, sheen = 0.5, sc = 8, edge = 0.6, ec = 4 }, "宇宙が映る、紫の光のツヤです。" },
	{ "🌈 レインボーエッジ", C(255, 200, 240), C(120, 200, 255), { refl = 0.5, gs = 1, sky = 6, sheen = 0.4, sc = 3, edge = 0.9, ec = 6 }, "角が虹色に輝きます。" },
	{ "🔥 熱した鉄", C(255, 140, 60), C(80, 30, 20), { refl = 0.4, gs = 4, sky = 13, sheen = 0.4, sc = 7, edge = 0.5, ec = 2, var = 0.2 }, "赤く熱した金属のような光です。" },
	{ "🌸 桜のツヤ", C(255, 190, 215), C(220, 120, 160), { refl = 0.5, gs = 16, sky = 7, sheen = 0.35, sc = 5, edge = 0.4, ec = 4 }, "朝焼けが映る、ピンクのやさしいツヤです。" },
	{ "🌲 森の朝つゆ", C(150, 220, 150), C(40, 110, 70), { refl = 0.55, gs = 5, sky = 9, var = 0.15, wea = 0.3, wk = 3 }, "朝つゆにぬれた、森の緑のツヤです。" },
	{ "🥂 シャンパン", C(255, 235, 170), C(200, 150, 60), { refl = 0.7, gs = 14, sky = 7, sheen = 0.35, sc = 2, edge = 0.5, ec = 2 }, "金色の泡が散るような、上品なツヤです。" },
}

CAT.LIGHT_CATS = { { "f", "🔥 火" }, { "l", "💡 ライト" }, { "c", "🌈 カラフル" }, { "n", "🌌 自然" }, { "s", "🤖 SF" }, { "e", "🎉 イベント" } }
CAT.LIGHT_RECIPES = {
	{ "🕯 キャンドル", "f", C(255, 200, 90), C(255, 120, 30), { g = 1.6, rg = 11, h = 0.09, p = 1.4, ps = 3, pd = 0.4 }, "小さな炎のように、ゆらゆら光ります。" },
	{ "🏕 たき火", "f", C(255, 160, 60), C(255, 90, 30), { g = 3, rg = 18, h = 0.08, h2 = 0.13, gm = 6, gs = 0.8, p = 1.6, ps = 13, pd = 0.6 }, "炎のようにゆらぐ、大きなたき火の光です。" },
	{ "🔦 スポットライト", "l", C(255, 236, 170), C(255, 200, 80), { g = 3.6, rg = 24, h = 0.14, sh = 2, sp = 40 }, "下を、せまく強く照らします。" },
	{ "💡 電球色", "l", C(255, 214, 150), C(255, 180, 90), { g = 2.2, rg = 14, c = C(255, 214, 150) }, "あたたかい、ふつうの電球の光です。" },
	{ "🌙 月明かり", "l", C(190, 215, 255), C(120, 150, 220), { g = 1.8, rg = 18, c = C(190, 215, 255), p = 0.25, ps = 5, pd = 0.2, n = true }, "夜だけ、青白くやさしく光ります。" },
	{ "🌃 ネオンサイン", "c", C(255, 80, 220), C(60, 230, 255), { g = 3, rg = 14, h = 0.88, h2 = 0.5, gm = 2, gs = 0.45, p = 0.8, ps = 7, pd = 0.8, oc = C(255, 80, 220), of = 0.25 }, "ピンクと水色がゆれる、ネオン管の光です。縁取りつき。" },
	{ "🌈 レインボー", "c", C(255, 90, 90), C(90, 140, 255), { g = 2.4, rg = 14, gm = 4, gs = 0.35 }, "光の色が、虹色にめぐります。" },
	{ "🪩 ディスコ", "c", C(255, 120, 230), C(120, 255, 255), { g = 3.4, rg = 16, gm = 4, gs = 1.1, p = 2.4, ps = 9, pd = 0.7, pb = true, pw = 1 }, "虹色がはやく変わり、板ごとピカピカします。" },
	{ "🌌 オーロラ", "n", C(90, 255, 180), C(170, 90, 255), { g = 2.2, rg = 20, h = 0.42, h2 = 0.78, gm = 2, gs = 0.22, p = 0.35, ps = 5, pd = 0.5 }, "緑と紫が、ゆっくり入れかわります。" },
	{ "⚡ 雷雲", "n", C(200, 220, 255), C(90, 100, 200), { g = 4.2, rg = 26, h = 0.6, p = 0.9, ps = 6 }, "ときどき、雷のように強く光ります。" },
	{ "🚨 パトランプ", "s", C(255, 60, 60), C(60, 110, 255), { g = 3.4, rg = 18, h = 0, h2 = 0.62, gm = 3, gs = 1.2 }, "赤と青が、パッと入れかわります。" },
	{ "🛸 UFO", "s", C(90, 255, 170), C(200, 120, 255), { g = 3, rg = 18, c = C(90, 255, 170), c2 = C(120, 160, 255), c3 = C(200, 120, 255), gm = 5, gs = 0.5, p = 0.6, ps = 16, pd = 0.4, sh = 2 }, "下を、3色の光でゆっくり照らします。" },
	{ "💻 ハッカー", "s", C(60, 255, 120), C(10, 80, 40), { g = 2.6, rg = 14, c = C(60, 255, 120), p = 2.4, ps = 14, pd = 0.7, oc = C(60, 255, 120), of = 0.1 }, "緑の光が、バグったように点滅します。縁取りつき。" },
	{ "❤️ ハートビート", "e", C(255, 90, 140), C(190, 20, 70), { g = 2.4, rg = 12, h = 0.97, p = 1.1, ps = 2, pd = 0.85, pb = true }, "心臓のように、ドクンと光ります。板も一緒です。" },
	{ "🎄 クリスマス", "e", C(255, 60, 60), C(60, 220, 90), { g = 2.6, rg = 14, c = C(255, 60, 60), c2 = C(60, 220, 90), gm = 3, gs = 0.8, p = 1.2, ps = 11, pd = 0.5 }, "赤と緑が、交互に光ります。" },
}
CAT.PULSE_IDS = { "Sine", "Beat", "Flicker", "Strobe", "Breath", "Lightning", "Neon", "Saw", "Steps", "SOS", "Twinkle", "Police", "Fire", "Glitch", "Pop", "Wobble", "Drift", "Triple" }
CAT.PULSE_NAMES = { "なめらか", "ドクン", "ゆらぎ", "ピカピカ", "呼吸", "雷", "ネオン管", "のこぎり", "階段", "SOS", "星のまたたき", "パトライト", "炎のゆらぎ", "バグ点滅", "ポン", "ゆらゆら", "ふわふわ", "ドクドクドク" }
CAT.PULSE_DESC = {
	"明るさが、波のようになめらかに変わります。", "ドクン、ドクンと、心臓のように光ります。", "不規則に、ゆらゆらゆれます。", "とても強く、ピカピカ点滅します。", "ゆっくり、息をするように明るさが変わります。",
	"ときどき、雷のように強く光ります。", "ネオン管のように、ときどきパチッと切れます。", "ゆっくり明るくなって、パッと消えます。", "明るさが、階段のように段々に変わります。", "・・・ーーー・・・ (SOS) の点滅です。",
	"星のように、明るいままチラチラします。", "パトライトのように、2回パパッと光って休みます。", "炎のように、大きく小さくゆれます。", "バグったように、ときどきガクッと暗くなります。", "ポンと光って、すっと消えます。",
	"2つの波がまざった、ゆらゆらした明滅です。", "ゆっくり、ふわふわと明るさがただよいます。", "ドクドクドクと3回光って、休みます。",
}
CAT.MODE_IDS = { "Solid", "Blend", "Alt", "Hue", "Tri", "Flame" }
CAT.MODE_NAMES = { "単色", "2色ゆっくり", "2色パッと", "虹色", "3色めぐる", "炎ゆらぎ" }
CAT.MODE_DESC = {
	"1色のまま光ります。", "1つ目と2つ目の色を、ゆっくり行き来します。", "1つ目と2つ目の色を、パッと入れかえます。", "色が、虹のようにめぐります。",
	"1つ目・2つ目・3つ目の色を、順番にめぐります。", "1つ目と2つ目の色のあいだを、炎のようにゆらゆらします。",
}

CAT.FX_LIST = {
	{ "fire", "Fire", "🔥 炎", "板の向きに関係なく、必ず上へ昇る炎です。" },
	{ "smoke", "Smoke", "💨 煙", "上へ昇る、もくもくした煙です。" },
	{ "sparkle", "Sparkle", "✨ キラキラ", "板のまわりに、キラキラした光が舞います。" },
	{ "confetti", "Confetti", "🎊 紙吹雪", "色とりどりの紙が、ひらひら降ります。" },
	{ "snow", "Snow", "❄️ 雪", "白い雪が、ふわふわ降ります。" },
	{ "sakura", "Sakura", "🌸 桜", "ピンクの花びらが、ひらひら舞います。" },
	{ "firefly", "Firefly", "🪲 ほたる", "黄緑の光が、ゆっくり明滅しながら飛びます。" },
	{ "bubbles", "Bubbles", "🫧 あわ", "青いあわが、ふわっと昇ります。" },
	{ "embers", "Embers", "🧨 火の粉", "オレンジの火の粉が、パチパチ昇ります。" },
	{ "electric", "Electric", "⚡ 電気", "青白い火花が、パチパチと四方へ飛びます。" },
	{ "stardust", "Stardust", "🌠 星くず", "カラフルな小さな星が、ふわふわ昇ります。" },
	{ "leaves", "Leaves", "🍂 落ち葉", "黄色から茶色へ、くるくる回りながら落ちます。" },
	{ "droplets", "Droplets", "💧 しずく", "水しぶきが跳ねて、また落ちます。" },
	{ "magic", "Magic", "🔮 魔法", "紫からピンクへ、きらめきながら昇ります。" },
	{ "mist", "Mist", "🌫 もや", "板のまわりを、うすい霧がただよいます。" },
	{ "halo", "Halo", "🔆 後光", "板のまわりに、大きくやわらかい光のかたまりが出ます。" },
	{ "rain", "Rain", "🌧 雨", "板の上から、真下へ雨がふりそそぎます。" },
	{ "trail", "Trail", "💫 軌跡", "板が動くと、うしろに光の帯がのびます。(止まっていると見えません)" },
}
CAT.FIRE_COLORS = { "通常", "青", "緑", "紫", "ピンク", "金", "白", "地獄", "闇", "虹" }
CAT.SMOKE_COLORS = { "グレー", "黒", "白", "紫", "ピンク", "青", "緑" }
CAT.CONF_COLORS = { "にじ色", "金と銀", "パステル", "赤と緑", "雪の色", "ピンク" }
CAT.FX_TINTS = {
	{ "🔴 赤", C(255, 70, 70) }, { "🟠 オレンジ", C(255, 150, 50) }, { "🟡 黄", C(255, 225, 70) }, { "🟢 緑", C(80, 230, 110) },
	{ "🩵 水色", C(90, 215, 255) }, { "🔵 青", C(80, 120, 255) }, { "🟣 紫", C(170, 100, 255) }, { "🩷 ピンク", C(255, 120, 190) },
	{ "⚪ 白", C(255, 255, 255) }, { "🟤 金", C(255, 205, 90) },
}

return CAT
end)()
local Opt = (function()
	local M = {}
	local Lighting = game:GetService("Lighting")
	local SMOOTH = Enum.Material.SmoothPlastic
	local NEON, FFIELD = Enum.Material.Neon, Enum.Material.ForceField

	M.ORDER = { "shadow", "light", "fx", "decal", "glass", "post", "bloom", "sky", "terrain", "deco", "gui", "sound", "pbr", "mesh", "material", "quality" }
	M.LABEL = {
		shadow = "影を消す", light = "ライトを切る", fx = "粒・炎・軌跡を止める", decal = "デカール消し",
		glass = "半透明の物を消す", post = "ぼかし系を切る", bloom = "ブルーム・色補正を切る", sky = "雲・大気・星を消す", terrain = "水・草を軽く",
		deco = "草・地形の飾りを消す", gui = "看板・名札(3D表示)を消す", sound = "ループ音(BGM)を止める", pbr = "高画質テクスチャを外す",
		mesh = "メッシュを簡単に", material = "素材を単純化", quality = "画質を最低にする",
	}
	M.onStatus = nil   -- function(text, 0~1) 進行状況をUIに出すための窓口

	local FX_CLASS = { ParticleEmitter = true, Fire = true, Smoke = true, Sparkles = true, Trail = true, Beam = true, Highlight = true }
	local POST_CLASS = { BlurEffect = true, DepthOfFieldEffect = true, SunRaysEffect = true }   -- ブルームは板のネオンのために残す (「ブルーム・色補正を切る」を選んだ時だけ切る)
	local BLOOM_CLASS = { BloomEffect = true, ColorCorrectionEffect = true }

	local function weak() return setmetatable({}, { __mode = "k" }) end
	local store = { shadow = weak(), light = weak(), fx = weak(), decal = weak(), post = weak(), mat = weak(), refl = weak(), gui = weak(), sound = weak(),
		glass = weak(), bloom = weak(), mesh = weak() }
	local held = {}    -- 外したSurfaceAppearance → 元の親 (親が無いとGCで消えるので、こちらだけ強参照で持つ)
	local saves = {}   -- 単発の元の値

	local slowFrames = 0
	local function budget()
		if slowFrames > 0 then return 0.0012 end
		return isMobile and 0.0025 or 0.004
	end
	local function nextFrame()
		local dt = RunService.Heartbeat:Wait()
		if type(dt) == "number" and dt > 0.05 then slowFrames = 30 elseif slowFrames > 0 then slowFrames = slowFrames - 1 end
		return os.clock()
	end

	local totalCount, doneCount, lastReport = 0, 0, 0
	local function report(text, force)
		local f = M.onStatus
		if not f then return end
		local now = os.clock()
		if not force and now - lastReport < 0.15 then return end
		lastReport = now
		local frac = totalCount > 0 and (doneCount / totalCount) or 1
		pcall(f, text, frac)
	end

	local function topExcluded(c)
		if c == workspace.CurrentCamera or c:IsA("Terrain") then return true end
		local n = c.Name
		if n == "PalletLightBrown" or n:find("SpawnedInToys$") then return true end
		if Players:GetPlayerFromCharacter(c) then return true end
		return false
	end
	local function excludedDeep(inst)
		local a = inst
		while a and a ~= workspace and a ~= Lighting do
			if a.Name == "PalletLightBrown" then return true end
			local par = a.Parent
			if par == workspace and topExcluded(a) then return true end
			a = par
		end
		return false
	end

	local function walk(visit, label)
		local stack = {}
		for _, c in ipairs(workspace:GetChildren()) do
			if not topExcluded(c) then stack[#stack + 1] = c end
		end
		local n = 0
		local t0 = os.clock()
		while #stack > 0 do
			local inst = stack[#stack]
			stack[#stack] = nil
			n = n + 1
			pcall(visit, inst)
			for _, ch in ipairs(inst:GetChildren()) do
				if ch.Name ~= "PalletLightBrown" then stack[#stack + 1] = ch end
			end
			if n % 48 == 0 and os.clock() - t0 > budget() then
				report("(" .. (doneCount + 1) .. "/" .. totalCount .. ") " .. label .. " " .. n .. "個")
				t0 = nextFrame()
			end
		end
		return n
	end

	local function restore(tbl, fn)
		local n = 0
		local t0 = os.clock()
		local k, v = next(tbl)
		while k ~= nil do
			local nk, nv = next(tbl, k)
			pcall(fn, k, v)
			tbl[k] = nil
			k, v = nk, nv
			n = n + 1
			if n % 48 == 0 and os.clock() - t0 > budget() then t0 = nextFrame() end
		end
	end

	local function setp(obj, prop, val) pcall(function() obj[prop] = val end) end
	local function grassOwned(inst) return inst:GetAttribute("PS_Grass") == true end
	local function ownFx(inst) return inst:GetAttribute("PS_Own") == true end

	local ITEMS = {}

	ITEMS.shadow = {
		one = function(inst)
			if inst:IsA("BasePart") and inst.CastShadow then
				store.shadow[inst] = true
				inst.CastShadow = false
			end
		end,
		apply = function(label)
			if saves.globalShadows == nil then saves.globalShadows = Lighting.GlobalShadows end
			Lighting.GlobalShadows = false
			walk(ITEMS.shadow.one, label)
		end,
		revert = function()
			if saves.globalShadows ~= nil then
				Lighting.GlobalShadows = saves.globalShadows
				saves.globalShadows = nil
			end
			restore(store.shadow, function(inst) inst.CastShadow = true end)
		end,
	}

	ITEMS.light = {
		one = function(inst)
			if inst:IsA("Light") and inst.Enabled then
				store.light[inst] = true
				inst.Enabled = false
			end
		end,
		apply = function(label) walk(ITEMS.light.one, label) end,
		revert = function() restore(store.light, function(inst) inst.Enabled = true end) end,
	}

	ITEMS.fx = {
		one = function(inst)
			if FX_CLASS[inst.ClassName] and inst.Enabled then
				store.fx[inst] = true
				inst.Enabled = false
			end
		end,
		apply = function(label) walk(ITEMS.fx.one, label) end,
		revert = function() restore(store.fx, function(inst) inst.Enabled = true end) end,
	}

	ITEMS.decal = {
		one = function(inst)
			if inst:IsA("Decal") then   -- Texture も Decal の仲間
				local t = inst.Transparency
				if t < 1 then
					store.decal[inst] = t
					inst.Transparency = 1
				end
			end
		end,
		apply = function(label) walk(ITEMS.decal.one, label) end,
		revert = function() restore(store.decal, function(inst, t) inst.Transparency = t end) end,
	}

	ITEMS.post = {
		one = function(inst)
			if POST_CLASS[inst.ClassName] and inst.Enabled and not ownFx(inst) then
				store.post[inst] = true
				inst.Enabled = false
			end
		end,
		apply = function()
			for _, c in ipairs(Lighting:GetChildren()) do pcall(ITEMS.post.one, c) end
			local cam = workspace.CurrentCamera
			if cam then
				for _, c in ipairs(cam:GetChildren()) do pcall(ITEMS.post.one, c) end
			end
		end,
		revert = function() restore(store.post, function(inst) inst.Enabled = true end) end,
	}

	ITEMS.bloom = {
		one = function(inst)
			if BLOOM_CLASS[inst.ClassName] and inst.Enabled and not ownFx(inst) then
				store.bloom[inst] = true
				inst.Enabled = false
			end
		end,
		apply = function()
			for _, c in ipairs(Lighting:GetChildren()) do pcall(ITEMS.bloom.one, c) end
			local cam = workspace.CurrentCamera
			if cam then
				for _, c in ipairs(cam:GetChildren()) do pcall(ITEMS.bloom.one, c) end
			end
		end,
		revert = function() restore(store.bloom, function(inst) inst.Enabled = true end) end,
	}

	ITEMS.glass = {
		one = function(inst)
			if inst:IsA("BasePart") and not grassOwned(inst) then
				local t = inst.Transparency
				if type(t) == "number" and t > 0 and t < 1 then
					store.glass[inst] = t
					inst.Transparency = 1
				end
			end
		end,
		apply = function(label) walk(ITEMS.glass.one, label) end,
		revert = function() restore(store.glass, function(inst, t) inst.Transparency = t end) end,
	}

	ITEMS.sky = {
		apply = function()
			saves.atmos = saves.atmos or {}
			for _, c in ipairs(Lighting:GetChildren()) do
				if c:IsA("Atmosphere") and not saves.atmos[c] then
					saves.atmos[c] = { c.Density, c.Haze, c.Glare }
					setp(c, "Density", 0)
					setp(c, "Haze", 0)
					setp(c, "Glare", 0)
				end
			end
			local cl = workspace.Terrain:FindFirstChildOfClass("Clouds")
			if cl and saves.clouds == nil then
				saves.clouds = { cl, cl.Enabled }
				setp(cl, "Enabled", false)
			end
			local sk = Lighting:FindFirstChildOfClass("Sky")
			if sk and saves.sky == nil then
				saves.sky = { sk, sk.StarCount, sk.CelestialBodiesShown }
				setp(sk, "StarCount", 0)
				setp(sk, "CelestialBodiesShown", false)
			end
		end,
		revert = function()
			if saves.atmos then
				for c, v in pairs(saves.atmos) do
					setp(c, "Density", v[1])
					setp(c, "Haze", v[2])
					setp(c, "Glare", v[3])
				end
				saves.atmos = nil
			end
			if saves.clouds then
				setp(saves.clouds[1], "Enabled", saves.clouds[2])
				saves.clouds = nil
			end
			if saves.sky then
				setp(saves.sky[1], "StarCount", saves.sky[2])
				setp(saves.sky[1], "CelestialBodiesShown", saves.sky[3])
				saves.sky = nil
			end
		end,
	}

	ITEMS.terrain = {
		apply = function()
			local T = workspace.Terrain
			if saves.terrain == nil then
				local okG, gl = pcall(function() return T.GrassLength end)
				saves.terrain = { T.WaterWaveSize, T.WaterWaveSpeed, T.WaterReflectance, okG and gl or nil }
			end
			setp(T, "WaterWaveSize", 0)
			setp(T, "WaterWaveSpeed", 0)
			setp(T, "WaterReflectance", 0)
			setp(T, "GrassLength", 0.01)   -- 草(地形の飾り)を短くして描く量を減らす
		end,
		revert = function()
			local s = saves.terrain
			if not s then return end
			local T = workspace.Terrain
			setp(T, "WaterWaveSize", s[1])
			setp(T, "WaterWaveSpeed", s[2])
			setp(T, "WaterReflectance", s[3])
			if s[4] ~= nil then setp(T, "GrassLength", s[4]) end
			saves.terrain = nil
		end,
	}

	ITEMS.deco = {
		apply = function()
			local T = workspace.Terrain
			if saves.deco == nil then
				local ok, v = pcall(function() return T.Decoration end)
				if ok then saves.deco = { v } end
			end
			setp(T, "Decoration", false)
		end,
		revert = function()
			if saves.deco then
				setp(workspace.Terrain, "Decoration", saves.deco[1])
				saves.deco = nil
			end
		end,
	}

	ITEMS.gui = {
		one = function(inst)
			if (inst:IsA("BillboardGui") or inst:IsA("SurfaceGui")) and inst.Enabled then
				store.gui[inst] = true
				inst.Enabled = false
			end
		end,
		apply = function(label) walk(ITEMS.gui.one, label) end,
		revert = function() restore(store.gui, function(inst) inst.Enabled = true end) end,
	}

	ITEMS.sound = {
		one = function(inst)
			if inst:IsA("Sound") and inst.Looped and inst.Playing then
				store.sound[inst] = true
				inst.Playing = false
			end
		end,
		apply = function(label) walk(ITEMS.sound.one, label) end,
		revert = function() restore(store.sound, function(inst) inst.Playing = true end) end,
	}

	ITEMS.pbr = {
		one = function(inst)
			if inst:IsA("SurfaceAppearance") and inst.Parent then
				held[inst] = inst.Parent
				inst.Parent = nil
			end
		end,
		apply = function(label) walk(ITEMS.pbr.one, label) end,
		revert = function()
			restore(held, function(inst, par)
				if par and par.Parent then inst.Parent = par end
			end)
		end,
	}

	ITEMS.mesh = {
		one = function(inst)
			if inst:IsA("MeshPart") then
				local ok, rf = pcall(function() return inst.RenderFidelity end)
				if ok and rf ~= Enum.RenderFidelity.Performance then
					store.mesh[inst] = rf
					inst.RenderFidelity = Enum.RenderFidelity.Performance
				end
			end
		end,
		apply = function(label) walk(ITEMS.mesh.one, label) end,
		revert = function() restore(store.mesh, function(inst, rf) inst.RenderFidelity = rf end) end,
	}

	ITEMS.material = {
		one = function(inst)
			if inst:IsA("BasePart") and not grassOwned(inst) then
				local m = inst.Material
				if m ~= SMOOTH and m ~= NEON and m ~= FFIELD then
					store.mat[inst] = m
					inst.Material = SMOOTH
				end
				local r = inst.Reflectance
				if r > 0 then
					store.refl[inst] = r
					inst.Reflectance = 0
				end
			end
		end,
		apply = function(label) walk(ITEMS.material.one, label) end,
		revert = function()
			restore(store.mat, function(inst, m) inst.Material = m end)
			restore(store.refl, function(inst, r) inst.Reflectance = r end)
		end,
	}

	ITEMS.quality = {
		apply = function()
			local ok0, cur = pcall(function() return settings().Rendering.QualityLevel end)
			if not ok0 then
				report("この端末では画質を変えられませんでした", true)
				return
			end
			if saves.quality == nil then saves.quality = { cur } end
			local ok1 = pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
			if not ok1 then
				saves.quality = nil
				report("この端末では画質を変えられませんでした", true)
			end
		end,
		revert = function()
			if saves.quality then
				local q = saves.quality[1]
				saves.quality = nil
				pcall(function() settings().Rendering.QualityLevel = q end)
			end
		end,
	}

	local on = {}          -- on[key] = 適用中/適用済み
	local liveConns = {}
	local pending = {}
	local liveRunning = false

	local function anyOn()
		for _, k in ipairs(M.ORDER) do
			if on[k] then return true end
		end
		return false
	end

	local function liveStart()
		if #liveConns > 0 then return end
		local function onAdded(inst) pending[#pending + 1] = inst end
		liveConns[1] = workspace.DescendantAdded:Connect(onAdded)
		liveConns[2] = Lighting.DescendantAdded:Connect(onAdded)
		if liveRunning then return end
		liveRunning = true
		task.spawn(function()
			while #liveConns > 0 do
				local t0 = os.clock()
				while #pending > 0 and os.clock() - t0 < budget() do
					local inst = pending[#pending]
					pending[#pending] = nil
					if inst.Parent and not excludedDeep(inst) then
						for _, k in ipairs(M.ORDER) do
							local it = ITEMS[k]
							if on[k] and it.one then pcall(it.one, inst) end
						end
					end
				end
				RunService.Heartbeat:Wait()
			end
			liveRunning = false
		end)
	end
	local function liveStop()
		for _, c in ipairs(liveConns) do c:Disconnect() end
		liveConns = {}
		pending = {}
	end

	local desired, queued = {}, {}
	local order = {}
	local running = false

	local function process(k)
		local it = ITEMS[k]
		local label = M.LABEL[k]
		local want = desired[k] == true
		if want and not on[k] then
			on[k] = true
			liveStart()
			report("(" .. (doneCount + 1) .. "/" .. totalCount .. ") " .. label .. " を実行中…", true)
			local ok, err = pcall(it.apply, label)
			if not ok then warn("[PalletStudio] 軽量化 " .. k .. ": " .. tostring(err)) end
		elseif not want and on[k] then
			on[k] = false
			report("(" .. (doneCount + 1) .. "/" .. totalCount .. ") " .. label .. " を元に戻し中…", true)
			local ok, err = pcall(it.revert)
			if not ok then warn("[PalletStudio] 軽量化(戻す) " .. k .. ": " .. tostring(err)) end
			if not anyOn() then liveStop() end
		end
	end

	local function worker()
		running = true
		while #order > 0 do
			local k = table.remove(order, 1)
			queued[k] = nil
			local okP, errP = pcall(process, k)
			if not okP then warn("[PalletStudio] 軽量化: " .. tostring(errP)) end
			doneCount = doneCount + 1
			if (desired[k] == true) ~= (on[k] == true) and not queued[k] then
				queued[k] = true
				order[#order + 1] = k
				totalCount = totalCount + 1
			end
			report(#order > 0 and "次へ…" or "完了 ✔", true)
			if #order > 0 then task.wait(0.2) end   -- 1項目終わるごとに一息おく
		end
		running = false
		totalCount, doneCount = 0, 0
	end

	function M.set(key, wantOn)
		if not ITEMS[key] then return end
		desired[key] = wantOn and true or false
		if (desired[key] == true) ~= (on[key] == true) and not queued[key] then
			queued[key] = true
			order[#order + 1] = key
			totalCount = totalCount + 1
		end
		if not running and #order > 0 then
			running = true
			task.defer(worker)
		end
	end
	function M.isWanted(key) return desired[key] == true end
	function M.isBusy() return running end

	function M.take(inst)
		local m, r, g = store.mat[inst], store.refl[inst], store.glass[inst]
		if m == nil and r == nil and g == nil then return nil end
		store.mat[inst], store.refl[inst], store.glass[inst] = nil, nil, nil
		return { Material = m, Reflectance = r, Transparency = g }
	end
	function M.reapply(inst)
		for _, k in ipairs({ "glass", "material" }) do
			if on[k] then pcall(ITEMS[k].one, inst) end
		end
	end

	return M
end)()
local UIFX = (function()
	local M = {}
	local rng = Random.new()
	local layer, AW, AH = nil, 700, 470
	local pool = {}            -- 粒の入れ物 { f = Frame, id = 番号, ...動きの値 }
	local style = "none"
	local amount, speed = 0.6, 1
	local activeN = 0          -- 実際に動かす粒の数 (量スライダーで変わる)
	local conn = nil
	local clock, frameN = 0, 0
	local shoot, nextShoot = nil, 0
	local MAXN = isMobile and 34 or 64

	local function newDot(color)
		local f = Instance.new("Frame")
		f.BorderSizePixel = 0
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.BackgroundColor3 = color
		f.Size = UDim2.fromOffset(4, 4)
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0.5, 0)
		c.Parent = f
		f.Parent = layer
		return f
	end

	local S = {}

	S.snow = {
		count = 46,
		spawn = function(p, first)
			local s = rng:NextNumber(2.2, 6.4)
			p.base = rng:NextNumber(0, AW)
			p.x = p.base
			p.y = first and rng:NextNumber(0, AH) or -8
			p.vy = rng:NextNumber(16, 40) * (0.6 + s / 8)
			p.amp = rng:NextNumber(5, 20)
			p.fr = rng:NextNumber(0.5, 1.3)
			p.ph = rng:NextNumber(0, 6.28)
			p.f.Size = UDim2.fromOffset(s, s)
			p.f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			p.f.BackgroundTransparency = rng:NextNumber(0.15, 0.6)
		end,
		step = function(p, dt, t)
			p.y = p.y + p.vy * dt
			p.x = p.base + math.sin(t * p.fr + p.ph) * p.amp
			if p.y > AH + 8 then S.snow.spawn(p, false) end
			p.f.Position = UDim2.fromOffset(p.x, p.y)
		end,
	}

	S.space = {
		count = 54,
		spawn = function(p, first)
			local s = (rng:NextNumber() > 0.92) and rng:NextNumber(2.4, 3.4) or rng:NextNumber(1, 2.1)
			p.x = first and rng:NextNumber(0, AW) or (AW + 6)
			p.y = rng:NextNumber(0, AH)
			p.vx = -(2.5 + s * 3.2)
			p.tw = rng:NextNumber(0.8, 2.4)
			p.ph = rng:NextNumber(0, 6.28)
			p.b = rng:NextNumber(0.05, 0.4)
			local c = rng:NextInteger(1, 4)
			p.f.BackgroundColor3 = (c == 1) and Color3.fromRGB(190, 215, 255) or ((c == 2) and Color3.fromRGB(255, 236, 200) or Color3.fromRGB(255, 255, 255))
			p.f.Size = UDim2.fromOffset(s, s)
		end,
		step = function(p, dt, t)
			p.x = p.x + p.vx * dt
			if p.x < -6 then S.space.spawn(p, false) end
			p.f.Position = UDim2.fromOffset(p.x, p.y)
			if (frameN + p.id) % 3 == 0 then
				p.f.BackgroundTransparency = math.clamp(p.b + 0.55 * (0.5 + 0.5 * math.sin(t * p.tw + p.ph)), 0, 0.95)
			end
		end,
	}

	S.sakura = {
		count = 26,
		spawn = function(p, first)
			local s = rng:NextNumber(6, 10)
			p.x = first and rng:NextNumber(0, AW) or rng:NextNumber(AW * 0.2, AW + 50)
			p.y = first and rng:NextNumber(0, AH) or -12
			p.vy = rng:NextNumber(18, 40)
			p.vx = -rng:NextNumber(8, 24)
			p.ph = rng:NextNumber(0, 6.28)
			p.rot = rng:NextNumber(0, 360)
			p.rv = rng:NextNumber(-80, 80)
			local c = rng:NextInteger(1, 3)
			p.f.BackgroundColor3 = (c == 1) and Color3.fromRGB(255, 183, 205) or ((c == 2) and Color3.fromRGB(255, 214, 226) or Color3.fromRGB(255, 160, 190))
			p.f.BackgroundTransparency = rng:NextNumber(0.1, 0.5)
			p.f.Size = UDim2.fromOffset(s, s * 0.62)
		end,
		step = function(p, dt, t)
			p.y = p.y + p.vy * dt
			p.x = p.x + (p.vx + math.sin(t * 1.3 + p.ph) * 14) * dt
			p.rot = p.rot + p.rv * dt
			if p.y > AH + 12 or p.x < -14 then S.sakura.spawn(p, false) end
			p.f.Position = UDim2.fromOffset(p.x, p.y)
			p.f.Rotation = p.rot
		end,
	}

	S.rain = {
		count = 40,
		spawn = function(p, first)
			p.x = rng:NextNumber(-20, AW + 30)
			p.y = first and rng:NextNumber(0, AH) or rng:NextNumber(-60, -10)
			p.vy = rng:NextNumber(440, 760)
			p.vx = -p.vy * 0.12
			p.f.Size = UDim2.fromOffset(1.5, rng:NextNumber(9, 17))
			p.f.Rotation = 7
			p.f.BackgroundColor3 = Color3.fromRGB(176, 205, 255)
			p.f.BackgroundTransparency = rng:NextNumber(0.45, 0.8)
		end,
		step = function(p, dt, t)
			p.y = p.y + p.vy * dt
			p.x = p.x + p.vx * dt
			if p.y > AH + 20 then S.rain.spawn(p, false) end
			p.f.Position = UDim2.fromOffset(p.x, p.y)
		end,
	}

	S.firefly = {
		count = 22,
		spawn = function(p, first)
			local s = rng:NextNumber(3, 6)
			p.x = rng:NextNumber(0, AW)
			p.y = rng:NextNumber(0, AH)
			p.ang = rng:NextNumber(0, 6.28)
			p.sp = rng:NextNumber(8, 22)
			p.ph = rng:NextNumber(0, 6.28)
			p.pf = rng:NextNumber(0.8, 1.8)
			p.f.Size = UDim2.fromOffset(s, s)
			p.f.BackgroundColor3 = (rng:NextInteger(1, 2) == 1) and Color3.fromRGB(224, 255, 140) or Color3.fromRGB(255, 240, 150)
		end,
		step = function(p, dt, t)
			p.ang = p.ang + rng:NextNumber(-2.2, 2.2) * dt
			p.x = p.x + math.cos(p.ang) * p.sp * dt
			p.y = p.y + math.sin(p.ang) * p.sp * dt
			if p.x < -6 then p.x = AW + 6 elseif p.x > AW + 6 then p.x = -6 end
			if p.y < -6 then p.y = AH + 6 elseif p.y > AH + 6 then p.y = -6 end
			p.f.Position = UDim2.fromOffset(p.x, p.y)
			if (frameN + p.id) % 3 == 0 then
				p.f.BackgroundTransparency = 0.1 + 0.8 * (0.5 - 0.5 * math.sin(t * p.pf + p.ph))
			end
		end,
	}

	local function makeShoot()
		local f = Instance.new("Frame")
		f.BorderSizePixel = 0
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		f.Size = UDim2.fromOffset(86, 2)
		f.Visible = false
		local g = Instance.new("UIGradient")
		g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
		g.Parent = f
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0.5, 0)
		c.Parent = f
		f.Parent = layer
		return { f = f, on = false, x = 0, y = 0, vx = 0, vy = 0, life = 0, total = 1 }
	end

	local function clear()
		for _, p in ipairs(pool) do p.f:Destroy() end
		pool = {}
		if shoot then
			shoot.f:Destroy()
			shoot = nil
		end
	end

	local function applyAmount()
		activeN = math.floor(#pool * amount + 0.5)
		for i, p in ipairs(pool) do p.f.Visible = (i <= activeN) end
	end

	local function build()
		clear()
		local spec = S[style]
		if not spec or not layer then return end
		local n = math.min(spec.count, MAXN)
		for i = 1, n do
			local p = { f = newDot(Color3.new(1, 1, 1)), id = i }
			pool[i] = p
			spec.spawn(p, true)
		end
		if style == "space" then
			shoot = makeShoot()
			nextShoot = clock + rng:NextNumber(1.2, 3)
		end
		applyAmount()
	end

	local function step(dt)
		if type(dt) ~= "number" then return end
		dt = math.min(dt, 0.1) * speed
		clock = clock + dt
		frameN = frameN + 1
		local spec = S[style]
		if not spec then return end
		for i = 1, activeN do
			spec.step(pool[i], dt, clock)
		end
		local s = shoot
		if s then
			if s.on then
				s.life = s.life - dt
				s.x = s.x + s.vx * dt
				s.y = s.y + s.vy * dt
				if s.life <= 0 then
					s.on = false
					s.f.Visible = false
					nextShoot = clock + rng:NextNumber(2.2, 5.5)
				else
					s.f.Position = UDim2.fromOffset(s.x, s.y)
					local a = s.life / s.total
					s.f.BackgroundTransparency = (a < 0.3) and (1 - a / 0.3) or 0
				end
			elseif clock >= nextShoot and activeN > 0 then
				local ang = math.rad(rng:NextNumber(20, 38))
				local sp = rng:NextNumber(380, 520)
				s.vx, s.vy = -math.cos(ang) * sp, math.sin(ang) * sp
				s.x, s.y = rng:NextNumber(AW * 0.4, AW * 1.05), rng:NextNumber(-10, AH * 0.4)
				s.total = rng:NextNumber(0.9, 1.35)
				s.life = s.total
				s.f.Rotation = math.deg(math.atan2(s.vy, s.vx))
				s.f.BackgroundTransparency = 0
				s.f.Position = UDim2.fromOffset(s.x, s.y)
				s.f.Visible = true
				s.on = true
			end
		end
	end

	local wantRun = false
	local function sync()
		local need = wantRun and layer ~= nil and #pool > 0
		if need and not conn then
			conn = RunService.Heartbeat:Connect(step)
		elseif not need and conn then
			conn:Disconnect()
			conn = nil
		end
	end

	function M.init(parent, w, h)
		layer, AW, AH = parent, w, h
	end
	function M.setStyle(name)   -- "none" / "snow" / "space" / "sakura" / "rain" / "firefly"
		style = name
		build()
		sync()
	end
	function M.setAmount(a)     -- 0~1
		amount = a
		applyAmount()
	end
	function M.setSpeed(s) speed = s end
	function M.start()
		wantRun = true
		sync()
	end
	function M.stop()
		wantRun = false
		sync()
	end
	return M
end)()
local Grass = (function()
	local M = {}
	local clamp, floor, sin, cos, pi, max, min = math.clamp, math.floor, math.sin, math.cos, math.pi, math.max, math.min
	local FX_NAME = "PalletGrassFX"
	local MOBILE = isMobile
	local PUDDLE_TEX = "rbxasset://textures/particles/smoke_main.dds"
	local SPARK_TEX = "rbxasset://textures/particles/sparkles_main.dds"

	local function C(r, g, b) return Color3.fromRGB(r, g, b) end
	local function sstepG(a, b, x)
		local t = clamp((x - a) / (b - a), 0, 1)
		return t * t * (3 - 2 * t)
	end
	local function lerp(a, b, t) return a + (b - a) * t end
	local abs, sqrt = math.abs, math.sqrt
	M.SHADERS = {
		{ id = "smooth", name = "つるつる", icon = "✨", c1 = C(190, 215, 200), c2 = C(90, 130, 105), mat = "SmoothPlastic", refl = 0.22, bright = 1.06,
			desc = "なめらかで、つるっつるの床。すこしだけ、まわりの光をうつします。" },
		{ id = "mirror", name = "ミラー", icon = "🔮", c1 = C(225, 240, 255), c2 = C(120, 160, 210), mat = "SmoothPlastic", refl = 0.85, tint = C(225, 240, 255), amt = 0.22, bright = 1.04,
			desc = "空を、鏡のようにうつす床です。透けないので、重なって見えることはありません。" },
		{ id = "puddle", name = "水たまり", icon = "💧", c1 = C(150, 200, 235), c2 = C(55, 95, 140), refl = 0.06, tint = C(70, 85, 70), amt = 0.16, puddle = 1,
			desc = "ところどころに水たまりができて、空をうつします。" },
		{ id = "ice", name = "氷のリンク", icon = "⛸️", c1 = C(225, 245, 255), c2 = C(120, 175, 230), mat = "Ice", refl = 0.4, tint = C(195, 230, 255), amt = 0.5, spark = 0.5,
			desc = "氷のスケートリンク。青白くて、つるつる光ります。" },
		{ id = "dew", name = "朝つゆ", icon = "🌅", c1 = C(210, 255, 220), c2 = C(70, 150, 95), refl = 0.1, tint = C(200, 255, 210), amt = 0.12, bright = 1.1, spark = 0.6,
			desc = "朝つゆにぬれた草。まわりがきらきら光ります。" },
		{ id = "colorful", name = "カラフル", icon = "🌈", c1 = C(255, 80, 200), c2 = C(60, 220, 255), mat = "SmoothPlastic", refl = 0.05, pulse = true,
			desc = "虹色が、地面ぜんたいをなめらかに流れます。となりどうしは、近い色になります。" },
	}
	local PT = {
		petal = { col = { C(255, 190, 212), C(255, 226, 236), C(250, 160, 190) }, size = { 0.9, 1.7 }, v = 4.2, n = 520, wind = Vector3.new(0.4, 0, 0.18), spin = 170, light = 0.2, sq = 0.45 },
		leaf = { col = { C(255, 150, 40), C(222, 72, 30), C(250, 200, 60) }, size = { 1.0, 1.9 }, v = 4.8, n = 460, wind = Vector3.new(0.55, 0, 0.22), spin = 210, light = 0.1, sq = 0.4 },
		snow = { col = { C(255, 255, 255) }, size = { 0.5, 1.1 }, v = 5.5, n = 900, wind = Vector3.new(0.16, 0, 0.05), spin = 40, light = 0.25 },
	}
	M.SEASONS = {
		{ id = "spring", name = "春", icon = "🌸", c1 = C(255, 205, 222), c2 = C(238, 140, 176), g = C(255, 183, 205), l = C(238, 140, 176), s = C(255, 226, 236), vary = 0.04, pt = "petal", garden = "tree",
			desc = "草がさくら色に。濃い草は、すこし濃いピンクに。砂はうすいピンクに。桜の花びらが降って、桜の木が15〜30本、生えます。" },
		{ id = "summer", name = "夏", icon = "🌻", c1 = C(246, 226, 150), c2 = C(214, 172, 84), g = C(226, 198, 104), l = C(204, 166, 82), s = C(240, 214, 138), vary = 0.05, mat = "Sand", garden = "flower",
			desc = "地面ぜんたいが、黄色い砂 (Sand) になります。草も、濃い草も、砂も、みんな黄色よりの砂の色です (緑ではありません)。砂の上に、ヒマワリが咲きます。(粒は降りません)" },
		{ id = "autumn", name = "秋", icon = "🍁", c1 = C(246, 188, 90), c2 = C(190, 90, 35), g = C(232, 150, 52), l = C(196, 98, 38), s = C(246, 210, 152), vary = 0.07, pt = "leaf", garden = "tree",
			desc = "草が秋色に。濃い草は、赤茶に。砂はうすい秋色に。落ち葉が降って、紅葉の木が15〜30本、生えます。" },
		{ id = "winter", name = "冬", icon = "❄️", c1 = C(255, 255, 255), c2 = C(196, 216, 240), g = C(244, 249, 255), l = C(226, 238, 250), s = C(255, 255, 255), vary = 0.02, mat = "Snow", pt = "snow",
			desc = "地面がまっ白な雪に。濃い草は、すこし青みのある白に。砂は、まっ白に。雪が降ります。(木や花は生えません)" },
	}
	local SH, SE = {}, {}
	for _, s in ipairs(M.SHADERS) do SH[s.id] = s end
	for _, m in ipairs(M.SEASONS) do SE[m.id] = m end
	M.SH, M.SE, M.PT = SH, SE, PT

	local enumCache = {}
	local function matEnum(name)   -- この Roblox に無い素材は nil (黙って飛ばす)
		if enumCache[name] == nil then
			local ok, v = pcall(function() return Enum.Material[name] end)
			enumCache[name] = (ok and v) or false
		end
		return enumCache[name] or nil
	end

	local function newCfg()
		return { colorOn = false, h = 0.33, s = 0.55, v = 0.62, keep = 0, var = 0, rainbow = false, rspeed = 0.3,
			shader = nil, power = 1, puddleAmt = 1, spark = true, season = nil, wide = false, garden = true,
			seaSize = 1, seaAmount = 1, seaSpeed = 1, sway = true }
	end
	local cfg = newCfg()
	M.cfg = cfg
	local ver = 1
	local function shaderDef() return cfg.shader and SH[cfg.shader] or nil end
	local function isActive() return cfg.colorOn or cfg.rainbow or cfg.shader ~= nil or cfg.season ~= nil end
	local function isAnim()
		local sh = shaderDef()
		return cfg.rainbow or (sh ~= nil and sh.pulse == true)
	end
	M.active, M.animated = isActive, isAnim

	local NAMES = { Grass = "g", LushGrass = "l", Sand = "s" }   -- 部品 (か、その入れ物) の名前 → 種類
	local TARGETS = {   -- Map からの道すじ。道すじのとおりに無い時は、最後の名前で Map の中をさがす
		{ "BaseGround" },
		{ "BarnHillArea", "Mountain3Grass" },
		{ "TrainTunnel", "TrainTunnel", "TrainTunnelTop1" },
		{ "TrainTunnel", "TrainTunnel", "TrainTunnelTop2" },
		{ "TrainTunnel", "TrainTunnel", "TrainTunnelTop3" },
	}
	M.PLACES = #TARGETS
	local roots, rootSet = {}, {}        -- roots[i] = { inst, conns } (見つけた場所) / rootSet[inst] = true
	local restorePart                    -- (下で作る)
	local wake                           -- (下で作る)
	local cursor, dcursor = 1, 1         -- 毎フレームの見まわりの位置
	local list, set, holes = {}, {}, 0   -- 草のパーツ (list = 順番 / set[p] = true)
	local kind = setmetatable({}, { __mode = "k" })     -- 部品 → "g" 草 / "l" 濃い草 / "s" 砂
	local owner = setmetatable({}, { __mode = "k" })    -- 部品 → 見つけた場所の番号
	local cnt = { g = 0, l = 0, s = 0 }
	local jobs = {}                      -- 場所の中をしらべる仕事 { 番号, 子孫の一覧, 次の位置, 場所 } (1フレームに少しずつ)
	local orig = setmetatable({}, { __mode = "k" })    -- 元の値
	local held = setmetatable({}, { __mode = "k" })    -- 外した SurfaceAppearance (元の持ち主 -> SurfaceAppearance)
	local verSeen = setmetatable({}, { __mode = "k" })
	local hv = setmetatable({}, { __mode = "k" })
	local origCount = 0
	local statusAt, statusDirty = 0, false
	M.onStatus = nil

	local function notifyStatus()
		statusDirty = true
	end
	local function flushStatus(now)
		if statusDirty and now - statusAt > 0.4 then
			statusDirty = false
			statusAt = now
			local f = M.onStatus
			if f then pcall(f, M.status()) end
		end
	end

	local function kindOf(p)
		local a, n = p, 0
		while a and not rootSet[a] and n < 60 do
			local k = NAMES[a.Name]
			if k then return k end
			a = a.Parent
			n = n + 1
		end
		return nil
	end
	local function addPart(p, k, i)
		if set[p] then return end
		set[p] = true
		kind[p], owner[p] = k, i
		cnt[k] = cnt[k] + 1
		list[#list + 1] = p
		notifyStatus()
	end
	local function dropPart(p)
		if not set[p] then return end
		set[p] = nil
		holes = holes + 1
		local k = kind[p]
		if k then cnt[k] = cnt[k] - 1 end
		kind[p], owner[p] = nil, nil
		local o = orig[p]
		if o then   -- 消える草は、元にもどす必要がない (ただ数を合わせる)
			orig[p] = nil
			origCount = origCount - 1
		end
		held[p] = nil
		notifyStatus()
	end
	local function rootLost(r)   -- 場所が Map の中から外れたか (入れ物ごと外された時も、気づく)
		local ok, lost = pcall(function()
			local map = workspace:FindFirstChild("Map")
			return map == nil or not r.inst:IsDescendantOf(map)
		end)
		return not ok or lost
	end
	local function pathFind(map, path)
		local cur = map
		for _, nm in ipairs(path) do
			cur = cur:FindFirstChild(nm) or cur:FindFirstChild(nm, true)
			if not cur then break end
		end
		return cur or map:FindFirstChild(path[#path], true)
	end
	local function forgetRoot(i)   -- 場所がなくなった/変わった: つないだ物を外して、その場所の草は元にもどしてから忘れる
		local r = roots[i]
		if not r then return end
		for _, c in ipairs(r.conns) do pcall(function() c:Disconnect() end) end
		rootSet[r.inst] = nil
		roots[i] = nil
		for _, p in ipairs(list) do
			if set[p] and owner[p] == i then
				if orig[p] then pcall(restorePart, p) end
				dropPart(p)
			end
		end
	end
	local function connectRoot(i, inst)
		local r = { inst = inst, conns = {} }
		roots[i], rootSet[inst] = r, true
		local okA, a = pcall(function() return inst.DescendantAdded:Connect(function(d)
			if d:IsA("BasePart") then
				local k = kindOf(d)
				if k then addPart(d, k, i) end
			end
		end) end)
		if okA and a then r.conns[#r.conns + 1] = a end
		local okB, b = pcall(function() return inst.DescendantRemoving:Connect(function(d)
			if set[d] then dropPart(d) end
		end) end)
		if okB and b then r.conns[#r.conns + 1] = b end
	end
	local function enqueue(i, inst)   -- 場所の中の部品を、ぜんぶしらべる仕事を入れる (同じ場所の前の仕事は捨てる)
		for n = #jobs, 1, -1 do
			if jobs[n][1] == i then table.remove(jobs, n) end
		end
		local ok, ds = pcall(function() return inst:GetDescendants() end)
		if ok and ds then jobs[#jobs + 1] = { i, ds, 1, inst } end
	end
	local function pump(budget)
		local t0 = os.clock()
		while #jobs > 0 do
			local j = jobs[1]
			local r = roots[j[1]]
			if not r or r.inst ~= j[4] then
				table.remove(jobs, 1)
			else
				local ds, idx, n = j[2], j[3], #j[2]
				local stop = false
				while idx <= n do
					local d = ds[idx]
					idx = idx + 1
					if not set[d] and d:IsA("BasePart") then
						local k = kindOf(d)
						if k then addPart(d, k, j[1]) end
					end
					if idx % 64 == 0 and os.clock() - t0 > budget then
						stop = true
						break
					end
				end
				j[3] = idx
				if idx > n then table.remove(jobs, 1) end
				if stop then return end
			end
		end
	end
	function M.scan(full)
		local okM, map = pcall(function() return workspace:FindFirstChild("Map") end)
		if not okM then map = nil end
		for i, path in ipairs(TARGETS) do
			local inst = nil
			if map then
				local ok, r = pcall(pathFind, map, path)
				if ok then inst = r end
			end
			local cur = roots[i]
			if cur and (cur.inst ~= inst or rootLost(cur)) then
				forgetRoot(i)
				cur = nil
			end
			if inst and not cur then
				connectRoot(i, inst)
				enqueue(i, inst)
			elseif cur and full then
				enqueue(i, cur.inst)
			end
		end
		pcall(pump, 0.004)
		if #jobs > 0 and wake then wake() end
		notifyStatus()
		return #list - holes
	end
	function M.count() return #list - holes end
	function M.status()
		local n = 0
		for i = 1, #TARGETS do
			if roots[i] then n = n + 1 end
		end
		return { found = n > 0, places = n, total = #TARGETS, n = #list - holes, g = cnt.g, l = cnt.l, s = cnt.s,
			busy = #jobs > 0, active = isActive(), puddles = M.puddleCount and M.puddleCount() or 0 }
	end

	local function posKey(p)   -- 部品の場所 (x, z)。いちど読んだら覚えておく
		local key = hv[p]
		if not key then
			local x, z = 0, 0
			local ok, pos = pcall(function() return p.Position end)
			if ok and pos then x, z = pos.X, pos.Z end
			key = { x, z }
			hv[p] = key
		end
		return key
	end
	local function hashPart(p, salt)
		local key = posKey(p)
		local n = sin(key[1] * 12.9898 + key[2] * 78.233 + (salt or 0) * 37.719) * 43758.5453
		return n - floor(n)
	end
	local W3 = Color3.new(1, 1, 1)
	local function kindTone(c, kd)   -- 濃い草は、すこし暗く / 砂は、白に近く (うすく)
		if kd == "l" then return Color3.new(c.R * 0.8, c.G * 0.8, c.B * 0.8) end
		if kd == "s" then return c:Lerp(W3, 0.45) end
		return c
	end
	local function wantColor(p, o, sh, now)
		local kd = kind[p] or "g"
		local k = cfg
		local c = o.Color
		local se = k.season and SE[k.season]
		if se then   -- 季節: 草・濃い草・砂それぞれの色 (砂の色が無い季節 = 夏は、砂のまま)
			local base = (kd == "s") and se.s or ((kd == "l") and se.l or se.g)
			if base then
				local f = 1
				if kd ~= "s" then f = 1 + (hashPart(p, 4) - 0.5) * 2 * (se.vary or 0.05) end
				c = Color3.new(clamp(base.R * f, 0, 1), clamp(base.G * f, 0, 1), clamp(base.B * f, 0, 1))
			end
		end
		if k.colorOn or k.rainbow then   -- ①の色は、季節より先
			local h, s, v = k.h, k.s, k.v
			if k.rainbow then h = (h + now * k.rspeed * 0.12) % 1 end
			if k.var > 0.001 then
				v = clamp(v * (1 + (hashPart(p, 1) - 0.5) * k.var * 0.9), 0, 1)
				h = (h + (hashPart(p, 2) - 0.5) * k.var * 0.12) % 1
			end
			local tgt = kindTone(Color3.fromHSV(h, s, v), kd)
			c = (k.keep > 0.001) and tgt:Lerp(o.Color, k.keep) or tgt
		end
		if sh then
			if sh.pulse then   -- カラフル: 場所で色が決まる虹色の波 (となりどうしは近い色) が、ゆっくり流れる
				local key = posKey(p)
				local rb = kindTone(Color3.fromHSV((now * 0.05 + (key[1] + key[2]) * 0.004) % 1, 0.7, 0.95), kd)
				c = c:Lerp(rb, clamp(0.9 * k.power, 0, 1))
			elseif sh.tint then
				c = c:Lerp(sh.tint, clamp((sh.amt or 0.3) * k.power, 0, 1))
			end
			if sh.bright and sh.bright ~= 1 then
				local b = 1 + (sh.bright - 1) * k.power
				c = Color3.new(clamp(c.R * b, 0, 1), clamp(c.G * b, 0, 1), clamp(c.B * b, 0, 1))
			end
		end
		return c
	end
	local function diff3(a, b) return math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B) end
	local function record(p)
		local o = orig[p]
		if o then return o end
		local ok, o2 = pcall(function() return { Color = p.Color, Material = p.Material, Reflectance = p.Reflectance, Transparency = p.Transparency } end)
		if not ok or not o2 then return nil end
		pcall(function() o2.Variant = p.MaterialVariant end)
		if Opt and Opt.take then   -- 「軽量化」が先に変えていたら、その前の本当の値を元の値にする (軽量化はその部品を忘れる)
			local okT, pr = pcall(Opt.take, p)
			if okT and pr then
				if pr.Material ~= nil then o2.Material = pr.Material end
				if pr.Reflectance ~= nil then o2.Reflectance = pr.Reflectance end
				if pr.Transparency ~= nil then o2.Transparency = pr.Transparency end
			end
		end
		pcall(function() p:SetAttribute("PS_Grass", true) end)   -- 「軽量化」の素材・半透明の項目が、この部品をさわらないための目印
		orig[p] = o2
		origCount = origCount + 1
		return o2
	end
	restorePart = function(p)
		local o = orig[p]
		if not o then return end
		pcall(function()
			p.Color, p.Material, p.Reflectance, p.Transparency = o.Color, o.Material, o.Reflectance, o.Transparency
			if o.Variant ~= nil and p.MaterialVariant ~= o.Variant then p.MaterialVariant = o.Variant end
		end)
		local sa = held[p]
		if sa then
			pcall(function() sa.Parent = p end)
			held[p] = nil
		end
		pcall(function() p:SetAttribute("PS_Grass", nil) end)
		orig[p] = nil
		origCount = origCount - 1
		if Opt and Opt.reapply then pcall(Opt.reapply, p) end   -- 「軽量化」がONなら、その状態にそろえなおす
	end
	local function partActive(p)   -- この部品を、いま変えるか (季節で、砂が「そのまま」の時 = 夏は、さわらない)
		if cfg.colorOn or cfg.rainbow or cfg.shader ~= nil then return true end
		local se = cfg.season and SE[cfg.season]
		if not se then return false end
		return not (kind[p] == "s" and se.s == nil and se.mat == nil)
	end
	local function sync(p, now)
		if not set[p] then return false end
		local okParent = pcall(function() return p.Parent end)
		if not okParent or p.Parent == nil then
			dropPart(p)
			return false
		end
		if not partActive(p) then
			if orig[p] then restorePart(p) return true end
			return false
		end
		local o = record(p)
		if not o then return false end
		local sh = shaderDef()
		local se = cfg.season and SE[cfg.season]
		local wrote = false
		local c = wantColor(p, o, sh, now)
		local mat = o.Material
		if sh and sh.mat then
			mat = matEnum(sh.mat) or mat
		elseif se and se.mat then
			mat = matEnum(se.mat) or mat
		end
		local needDetach = cfg.colorOn or cfg.rainbow or se ~= nil or (sh ~= nil and (sh.mat ~= nil or sh.pulse == true))
		local refl = o.Reflectance
		if sh and sh.refl then refl = max(refl, clamp(sh.refl * cfg.power, 0, 1)) end
		pcall(function()
			if diff3(p.Color, c) > 0.003 then p.Color = c wrote = true end
			if p.Material ~= mat then
				p.Material = mat
				wrote = true
				if o.Variant and o.Variant ~= "" then p.MaterialVariant = "" end   -- (MaterialVariant があると、素材を変えても見た目が変わらない)
			end
			if math.abs(p.Reflectance - refl) > 0.004 then p.Reflectance = refl wrote = true end
			if needDetach and not held[p] then   -- SurfaceAppearance (画像の模様) があると、色・素材が見えない。変えている間だけ外す
				local sa = p:FindFirstChildOfClass("SurfaceAppearance")
				if sa then held[p] = sa sa.Parent = nil wrote = true end
			end
		end)
		return wrote
	end
	M._sync = sync

	local RunService = game:GetService("RunService")
	local conn = nil
	local function compact()
		if holes < 48 and holes * 4 < #list then return end
		local nl = {}
		for _, p in ipairs(list) do
			if set[p] then nl[#nl + 1] = p end
		end
		list, holes = nl, 0
		cursor, dcursor = 1, 1
	end
	local function burstN() return MOBILE and 90 or 220 end
	local function animN() return MOBILE and 50 or 110 end
	local fx   -- 補助物 (水たまり・きらきら・季節の粒)。下で作る
	local garden   -- 季節の木・花を生やす係 (春 = 桜 / 夏 = ヒマワリ / 秋 = 紅葉)。下で作る
	local rescanAt = 0
	local errCount, errShown = 0, false
	local function oops(where, err)   -- 1つ失敗しても、画面全体が止まらない。最初の1回だけ知らせる (毎フレームは出さない)
		errCount = errCount + 1
		if not errShown then
			errShown = true
			warn("[PalletStudio] 草(" .. where .. "): " .. tostring(err))
		end
	end
	local function tick(dt)
		local now = os.clock()
		if now >= rescanAt then
			rescanAt = now + 6
			local need = false
			for i = 1, #TARGETS do
				local r = roots[i]
				if not r or rootLost(r) then need = true break end
			end
			if need then
				local okS, errS = pcall(M.scan)
				if not okS then oops("さがす", errS) end
			end
		end
		if #jobs > 0 then   -- 場所の中の草を、すこしずつ数える
			local okJ, errJ = pcall(pump, 0.003)
			if not okJ then
				jobs = {}
				oops("数える", errJ)
			end
		end
		local okMain, errMain = pcall(function()
		local L = #list
		if L > 0 then
			local anim = isAnim()
			local budget = anim and animN() or burstN()
			local done, scanned, cap = 0, 0, L * 2 + 8
			while done < budget and scanned < cap do
				if cursor > #list then
					cursor = 1
					compact()
					if not isActive() then   -- 元にもどす仕事の残りを数えなおす (消えた草の数のずれで、止まらなくならないように)
						local n = 0
						for _, q in ipairs(list) do
							if set[q] and orig[q] then n = n + 1 end
						end
						origCount = n
					end
					if #list == 0 then break end
				end
				local p = list[cursor]
				cursor = cursor + 1
				scanned = scanned + 1
				if p and set[p] and (anim or verSeen[p] ~= ver) then
					local ok = pcall(sync, p, now)
					if ok then verSeen[p] = ver end
					done = done + 1
				end
			end
			if not anim and isActive() then
				for _ = 1, 8 do
					if dcursor > #list then dcursor = 1 end
					local p = list[dcursor]
					dcursor = dcursor + 1
					if p and set[p] and verSeen[p] == ver then pcall(sync, p, now) end
				end
			end
		end
		end)
		if not okMain then oops("そろえる", errMain) end
		if fx and errCount < 20 then
			local okFx, errFx = pcall(fx.tick, now, dt)
			if not okFx then
				oops("補助物", errFx)
				if errCount >= 20 then pcall(fx.clear) end   -- 何度も失敗する時は、補助物 (水たまり・鏡・きらきら) だけ、あきらめる
			end
		end
		if garden and garden.busy() then   -- 木・花を、すこしずつ作る
			local okG, errG = pcall(garden.step, now)
			if not okG then
				oops("木・花", errG)
				pcall(garden.stop)
			end
		end
		if garden and garden.swaying() then   -- 風で、葉がゆれる
			local okW, errW = pcall(garden.sway, now)
			if not okW then
				oops("葉のゆれ", errW)
				pcall(garden.stop)
			end
		end
		flushStatus(now)
		local busy = garden and (garden.busy() or garden.swaying()) or false
		if fx then
			local okB, bb = pcall(fx.busy)
			busy = busy or (okB and bb or false)
		end
		if not isActive() and origCount <= 0 and not busy and #jobs == 0 then
			if conn then conn:Disconnect() conn = nil end
		end
	end
	wake = function()
		if next(roots) == nil then M.scan() end
		if not conn then conn = RunService.Heartbeat:Connect(tick) end
	end
	local function changed()
		ver = ver + 1   -- (見まわりの位置はもどさない: スライダーを動かし続けても、草が順番に新しい値へ変わっていく)
		wake()
		if fx then fx.dirty() end
		notifyStatus()
	end
	function M.running() return conn ~= nil end

	function M.setColorOn(v) cfg.colorOn = v and true or false changed() end
	function M.setHSV(h, s, v)
		if h then cfg.h = h end
		if s then cfg.s = s end
		if v then cfg.v = v end
		changed()
	end
	function M.setKeep(x) cfg.keep = clamp(x, 0, 1) changed() end
	function M.setVar(x) cfg.var = clamp(x, 0, 1) changed() end
	function M.setRainbow(on, speed)
		cfg.rainbow = on and true or false
		if speed then cfg.rspeed = clamp(speed, 0, 2) end
		changed()
	end
	function M.setShader(id)
		if id ~= nil and not SH[id] then return false end
		cfg.shader = id
		changed()
		return true
	end
	function M.setPower(x) cfg.power = clamp(x, 0, 1.5) changed() end
	function M.setPuddleAmt(x) cfg.puddleAmt = clamp(x, 0, 2) changed() end
	function M.setSpark(on) cfg.spark = on and true or false changed() end
	function M.setSeason(id)
		if id ~= nil and not SE[id] then return false end
		local was = cfg.season
		cfg.season = id
		changed()
		if garden and id ~= was then garden.start(id) end   -- 木・花は、季節を変えた時に、作りなおす (冬・やめる = 消す)
		return true
	end
	function M.regrow()   -- いまの季節の木・花を、ぜんぶ消して、いまの場所のまわりに生やしなおす
		if garden and cfg.garden and cfg.season then garden.start(cfg.season) end
	end
	function M.setGarden(on)   -- 木・花を生やす / やめる (春 = 桜 / 夏 = ヒマワリ / 秋 = 紅葉)
		cfg.garden = on and true or false
		if garden then
			if cfg.garden and cfg.season then garden.start(cfg.season) else garden.stop() end
		end
	end
	function M.setWide(on) cfg.wide = on and true or false changed() end
	local function fxChanged()
		cfg.seaAt = os.clock()
		wake()
		if fx then fx.dirty() end
	end
	function M.setSeaSize(x) cfg.seaSize = clamp(x, 0.3, 3) fxChanged() end
	function M.setSeaAmount(x) cfg.seaAmount = clamp(x, 0.1, 3) fxChanged() end
	function M.setSeaSpeed(x) cfg.seaSpeed = clamp(x, 0.4, 2.5) fxChanged() end
	function M.setSway(on) cfg.sway = on and true or false fxChanged() end
	function M.resetColor()
		cfg.colorOn, cfg.rainbow, cfg.keep, cfg.var = false, false, 0, 0
		changed()
	end
	function M.resetShader() cfg.shader = nil changed() end
	function M.resetSeason() cfg.season = nil changed() if garden then garden.stop() end end
	function M.resetAll()
		for k, v in pairs(newCfg()) do cfg[k] = v end
		cfg.shader, cfg.season = nil, nil
		changed()
		if garden then garden.stop() end
	end
	function M.restoreNow()
		for _, p in ipairs(list) do
			if set[p] and orig[p] then restorePart(p) end
		end
		if fx then fx.clear() end
	end

	local PD = (function()
		local P = {}
		local sin, cos, sqrt, exp, abs, atan2 = math.sin, math.cos, math.sqrt, math.exp, math.abs, math.atan2 or function(y, x) return math.atan(y, x) end
		local function lerp(a, b, t) return a + (b - a) * t end
		local function sstep(a, b, x)
			local t = clamp((x - a) / (b - a), 0, 1)
			return t * t * (3 - 2 * t)
		end
		local LAT = {}   -- 64x64 の乱数の表 (くり返して使う)
		for i = 1, 4096 do
			local n = sin(i * 12.9898) * 43758.5453
			LAT[i] = n - floor(n)
		end
		local function vnoise(x, y, sd)
			local ix, iy = floor(x), floor(y)
			local fx, fy = x - ix, y - iy
			local ux, uy = fx * fx * (3 - 2 * fx), fy * fy * (3 - 2 * fy)
			local sx, sy = sd * 11, sd * 23
			local x0, x1 = (ix + sx) % 64, (ix + 1 + sx) % 64
			local y0, y1 = ((iy + sy) % 64) * 64, ((iy + 1 + sy) % 64) * 64
			local a, b, c, d = LAT[y0 + x0 + 1], LAT[y0 + x1 + 1], LAT[y1 + x0 + 1], LAT[y1 + x1 + 1]
			return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy
		end
		local function fbm3(x, y, sd)
			return vnoise(x, y, sd) * 0.571 + vnoise(x * 2.03 + 7.1, y * 2.03 + 3.7, sd + 1) * 0.286 + vnoise(x * 4.1 + 1.3, y * 4.1 + 9.2, sd + 2) * 0.143
		end
		local function smin(a, b, k)
			local h = clamp(0.5 + 0.5 * (b - a) / k, 0, 1)
			return b * (1 - h) + a * h - k * h * (1 - h)
		end
		local function rnd(sd, i)
			local n = sin(sd * 91.7 + i * 17.3) * 43758.5453
			return n - floor(n)
		end
		local function shape(sd)
			local nb = 3 + floor(rnd(sd, 1) * 2.99)
			local bl = {}
			local a0 = rnd(sd, 2) * 2 * pi
			for i = 1, nb do
				local ang = a0 + (i - 1) / nb * 2 * pi + (rnd(sd, 10 + i) - 0.5) * 1.2
				local dist = (i == 1) and 0 or (0.14 + rnd(sd, 20 + i) * 0.17)
				local b = { cx = cos(ang) * dist, cy = sin(ang) * dist, rx = 0.20 + rnd(sd, 30 + i) * 0.17, ry = 0.13 + rnd(sd, 40 + i) * 0.14, rot = rnd(sd, 50 + i) * pi }
				if i == 1 then b.rx, b.ry = b.rx * 1.15, b.ry * 1.15 end
				b.cr, b.sr, b.m = cos(b.rot), sin(b.rot), min(b.rx, b.ry)
				bl[i] = b
			end
			return bl
		end
		local function sdf(bl, u, v)
			local d = 1e9
			for i = 1, #bl do
				local b = bl[i]
				local x, y = u - b.cx, v - b.cy
				local xr, yr = (x * b.cr + y * b.sr) / b.rx, (-x * b.sr + y * b.cr) / b.ry
				local di = (sqrt(xr * xr + yr * yr) - 1) * b.m
				if i == 1 then d = di else d = smin(d, di, 0.10) end
			end
			return d
		end
		local function pack(r, g, b, a)
			return floor(r + 0.5) + floor(g + 0.5) * 256 + floor(b + 0.5) * 65536 + floor(a * 255 + 0.5) * 16777216
		end

		function P.job(seed, N)
			local bl = shape(seed)
			local j = { N = N, A = buffer.create(N * N * 4), B = buffer.create(N * N * 4), row = 0, done = false }
			local aa = 1.35 / (N * 0.5)
			local ox, oy = rnd(seed, 70) * 50, rnd(seed, 71) * 50
			function j.step(budget)
				local t0 = os.clock()
				local A, B = j.A, j.B
				while j.row < N do
					local py = j.row
					local v = ((py + 0.5) / N) * 2 - 1
					for px = 0, N - 1 do
						local u = ((px + 0.5) / N) * 2 - 1
						local s = sdf(bl, u, v) + (fbm3(u * 2.4 + ox, v * 2.4 + oy, seed) - 0.5) * 0.10 + (vnoise(u * 9 + oy, v * 9 + ox, seed + 5) - 0.5) * 0.012
						local ins = sstep(aa, -aa, s)
						local dp = clamp(-s / 0.26, 0, 1)
						dp = clamp(dp * (0.7 + 0.6 * fbm3(u * 3.1 + oy, v * 3.1 + ox, seed + 9)), 0, 1)
						local ink = dp ^ 0.6
						local rI, gI, bI = lerp(64, 10, ink), lerp(66, 19, ink), lerp(50, 26, ink)
						local aI = 0.55 + 0.42 * dp ^ 0.55
						local men = exp(-((s + 0.010) / 0.012) ^ 2)
						aI = min(1, aI + 0.18 * men)
						local dk = 1 - 0.3 * men
						rI, gI, bI = rI * dk, gI * dk, bI * dk
						local so = max(s, 0)
						local hn = 0.45 + 0.95 * fbm3(u * 6 + ox, v * 6 + oy, seed + 13)
						local aO = 0.62 * exp(-so / 0.07) * min(1, hn) * (1 - sstep(0.12, 0.30, so))
						local wi, wo = ins * aI, (1 - ins) * aO
						local aw = wi + wo
						local r, g, b = 0, 0, 0
						if aw > 0.0005 then
							r, g, b = (wi * rI + wo * 26) / aw, (wi * gI + wo * 24) / aw, (wi * bI + wo * 18) / aw
						end
						local k = (py * N + px) * 4
						buffer.writeu32(A, k, pack(r, g, b, clamp(aw, 0, 1)))
						local cl = fbm3(u * 2.2 + ox + 3, v * 2.2 + oy + 8, seed + 21)
						local lum = clamp(0.80 + 0.60 * (cl - 0.5) + 0.05 * (vnoise(u * 38 + ox, v * 38 + oy, seed + 31) - 0.5), 0.45, 1)
						local rim = exp(-((s + 0.004) / 0.011) ^ 2)
						local ab = ins * (0.30 + 0.70 * dp ^ 0.55) + 0.55 * rim * ins
						ab = clamp(ab * (0.80 + 0.40 * cl), 0, 1)
						local l8 = clamp(lum + 0.25 * rim, 0, 1) * 255
						buffer.writeu32(B, k, pack(l8, l8, l8, ab))
					end
					j.row = py + 1
					if os.clock() - t0 > budget then return false end
				end
				j.done = true
				return true
			end
			return j
		end
		function P.ring(N)
			local buf = buffer.create(N * N * 4)
			for py = 0, N - 1 do
				local v = ((py + 0.5) / N) * 2 - 1
				for px = 0, N - 1 do
					local u = ((px + 0.5) / N) * 2 - 1
					local r = sqrt(u * u + v * v)
					local a = exp(-((r - 0.80) / 0.075) ^ 2) + 0.45 * exp(-((r - 0.56) / 0.06) ^ 2) + 0.2 * exp(-((r - 0.33) / 0.05) ^ 2)
					a = clamp(a, 0, 1) * (1 - sstep(0.92, 1, r))
					buffer.writeu32(buf, (py * N + px) * 4, pack(255, 255, 255, a))
				end
			end
			return buf
		end
		function P.glint(N)
			local buf = buffer.create(N * N * 4)
			for py = 0, N - 1 do
				local v = ((py + 0.5) / N) * 2 - 1
				for px = 0, N - 1 do
					local u = ((px + 0.5) / N) * 2 - 1
					local a = exp(-((u / 0.62) ^ 2 + (v / 0.20) ^ 2) * 1.6) * 0.75 + exp(-((u / 0.22) ^ 2 + (v / 0.09) ^ 2)) * 0.6
					a = clamp(a, 0, 1) * (1 - sstep(0.85, 1, sqrt(u * u + v * v)))
					buffer.writeu32(buf, (py * N + px) * 4, pack(255, 255, 255, a))
				end
			end
			return buf
		end
		return P
	end)()
	M._pd = PD

	fx = (function()
		local F = {}
		local folder = nil
		local nextAt = 0
		local cells, active, pool, ppool = {}, {}, {}, {}
		local ground = nil       -- 草の地面の高さ (プレイヤーの足もと)
		local center = nil
		local rayParams = nil
		local spark = nil
		local sea = nil          -- 季節の粒 { near = {part, em}, far = {part, em}, pt = 粒の種類 }
		local CELL = 16
		local function R() return MOBILE and 56 or 96 end
		local function maxPuddles() return MOBILE and 16 or 34 end

		local function ensureFolder()
			local cam = workspace.CurrentCamera
			if folder and cam and folder.Parent == cam then return folder end
			if folder then pcall(function() folder:Destroy() end) end   -- カメラが入れかわった時は、前のカメラの下の物を片づける
			folder = nil
			if not cam then return nil end
			local old = cam:FindFirstChild(FX_NAME)
			if old then pcall(function() old:Destroy() end) end
			folder = Instance.new("Folder")
			folder.Name = FX_NAME
			folder.Parent = cam
			pool, ppool, active, cells = {}, {}, {}, {}
			spark, sea = nil, nil
			return folder
		end
		local function wantPuddle()
			local sh = shaderDef()
			return sh ~= nil and (sh.puddle or 0) > 0 and cfg.puddleAmt > 0.01
		end
		local function wantSpark()
			local sh = shaderDef()
			return sh ~= nil and (sh.spark or 0) > 0 and cfg.spark
		end
		local function wantSeason()
			local se = cfg.season and SE[cfg.season]
			return se ~= nil and se.pt ~= nil
		end
		function F.busy() return folder ~= nil and (#folder:GetChildren() > 0) end
		function F.dirty() nextAt = 0 end

		local function focusPos()
			local ch = lp and lp.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hrp then return hrp.Position end
			local cam = workspace.CurrentCamera
			if cam then return cam.CFrame.Position end
			return nil
		end
		local function rayDown(x, y, z, len)
			if not rayParams then
				local ok, rp = pcall(function()
					local p = RaycastParams.new()
					p.FilterType = Enum.RaycastFilterType.Include
					return p
				end)
				if not ok then return nil end
				rayParams = rp
			end
			local inc = {}
			for i = 1, #TARGETS do
				local r = roots[i]
				if r then inc[#inc + 1] = r.inst end
			end
			if #inc == 0 then return nil end
			pcall(function() rayParams.FilterDescendantsInstances = inc end)
			local ok, hit = pcall(function() return workspace:Raycast(Vector3.new(x, y, z), Vector3.new(0, -(len or 160), 0), rayParams) end)
			if ok and hit and hit.Instance and set[hit.Instance] and hit.Normal.Y > 0.88 then return hit.Position.Y, hit.Instance end
			return nil
		end

		local TEXN = MOBILE and 96 or 144       -- 水たまりの絵の大きさ (1まい)
		local TEXC = MOBILE and 5 or 8          -- 形の種類
		local tex = { able = nil, vars = {}, imgs = {}, ring = nil, glint = nil, job = nil, made = 0, warned = false }
		local function texProbe()
			if tex.able ~= nil then return tex.able end
			tex.able = pcall(function()
				local img = game:GetService("AssetService"):CreateEditableImage({ Size = Vector2.new(4, 4) })
				local l = Instance.new("ImageLabel")
				l.ImageContent = Content.fromObject(img)
				l:Destroy()
				Instance.new("SurfaceGui"):Destroy()
				img:Destroy()
			end)
			return tex.able
		end
		local function texImage(buf, n)
			local img = game:GetService("AssetService"):CreateEditableImage({ Size = Vector2.new(n, n) })
			tex.imgs[#tex.imgs + 1] = img
			img:WritePixelsBuffer(Vector2.new(0, 0), Vector2.new(n, n), buf)
			return Content.fromObject(img)
		end
		local function texClear()
			for _, im in ipairs(tex.imgs) do pcall(function() im:Destroy() end) end
			tex.vars, tex.imgs, tex.ring, tex.glint, tex.job, tex.made = {}, {}, nil, nil, nil, 0
		end
		local onTexFail = nil   -- (下で入れる) 絵の水たまりを、ぜんぶ片づける
		local function texFail(err)
			tex.able = false
			if not tex.warned then
				tex.warned = true
				warn("[PalletStudio] 水たまりの絵が作れないので、かんたんな水たまりにします: " .. tostring(err))
			end
			if onTexFail then pcall(onTexFail) end   -- 画像を消す前に、絵の水たまりを外す (消えた画像を、はったままにしない)
			texClear()
		end
		local function texStep()
			if tex.able == nil then texProbe() end
			if not tex.able or tex.made >= TEXC then return end
			local ok, err = pcall(function()
				if not tex.ring then
					tex.ring = texImage(PD.ring(64), 64)
					tex.glint = texImage(PD.glint(48), 48)
					return
				end
				if not tex.job then tex.job = PD.job(tex.made * 7 + 3, TEXN) end
				if tex.job.step(MOBILE and 0.0025 or 0.004) then
					local j = tex.job
					tex.job = nil
					tex.vars[#tex.vars + 1] = { a = texImage(j.A, TEXN), b = texImage(j.B, TEXN) }
					tex.made = tex.made + 1
				end
			end)
			if not ok then texFail(err) end
		end
		local function texReady() return tex.able == true and tex.ring ~= nil and #tex.vars > 0 end

		local skyFn, sunFn = nil, nil
		function M.setSkyHooks(a, b) skyFn, sunFn = a, b end
		local function num(x) return type(x) == "number" end
		local function defaultSky(dx, dy, dz)
			local ok, t = pcall(function() return game:GetService("Lighting").ClockTime end)
			if not ok or not num(t) then t = 14 end
			local sh = sin((t - 6) / 12 * pi)
			local day = sstepG(-0.10, 0.30, sh)
			local warm = clamp(1 - abs(sh) / 0.32, 0, 1) * ((sh > -0.2) and 1 or 0) * 0.7
			local hr, hg, hb = lerp(0.07, 0.72, day), lerp(0.09, 0.82, day), lerp(0.17, 0.95, day)
			hr, hg, hb = lerp(hr, 1.0, warm), lerp(hg, 0.58, warm), lerp(hb, 0.36, warm)
			local zr, zg, zb = lerp(0.02, 0.28, day), lerp(0.03, 0.52, day), lerp(0.08, 0.90, day)
			local e = clamp(dy, 0, 1) ^ 0.6
			return lerp(hr, zr, e), lerp(hg, zg, e), lerp(hb, zb, e)
		end
		local function skyRGB(dx, dy, dz)
			if skyFn then
				local ok, r, g, b = pcall(skyFn, dx, dy, dz)
				if ok and num(r) and num(g) and num(b) then return r, g, b end
			end
			return defaultSky(dx, dy, dz)
		end
		local function sunNow()
			if sunFn then
				local ok, x, y, z = pcall(sunFn)
				if ok and num(x) and num(y) and num(z) then return x, y, z end
			end
			local ok, v = pcall(function() return game:GetService("Lighting"):GetSunDirection() end)
			if ok and type(v) ~= "number" and v ~= nil then
				local okx, x, y, z = pcall(function() return v.X, v.Y, v.Z end)
				if okx and num(x) and num(y) and num(z) then return x, y, z end
			end
			return nil
		end

		local function newDisc(name)
			local p = Instance.new("Part")
			p.Name = name
			p.Shape = Enum.PartType.Cylinder
			p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow, p.Massless = true, false, false, false, false, true
			p.Material = Enum.Material.Glass
			return p
		end
		local function newPaint()
			local fld = ensureFolder()
			if not fld then return nil end
			local part = Instance.new("Part")
			part.Name = "Puddle"
			part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch, part.CastShadow, part.Massless = true, false, false, false, false, true
			part.Transparency = 1
			part.Size = Vector3.new(4, 0.05, 4)
			local g = Instance.new("SurfaceGui")
			g.Name = "G"
			g.Face = Enum.NormalId.Top
			pcall(function() g.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize end)
			pcall(function() g.CanvasSize = Vector2.new(TEXN, TEXN) end)
			pcall(function() g.LightInfluence = 0 end)
			pcall(function() g.AlwaysOnTop = false end)
			pcall(function() g.MaxDistance = R() end)
			g.Parent = part
			local function lab(name, z, content)
				local l = Instance.new("ImageLabel")
				l.Name = name
				l.BackgroundTransparency, l.BorderSizePixel = 1, 0
				l.AnchorPoint = Vector2.new(0.5, 0.5)
				l.Position = UDim2.fromScale(0.5, 0.5)
				l.Size = UDim2.fromScale(1, 1)
				l.ZIndex = z
				l.ImageTransparency = 1
				if content then l.ImageContent = content end
				l.Parent = g
				return l
			end
			local pd = { paint = true, part = part, gui = g, A = lab("A", 1), B = lab("B", 2), S = lab("S", 3, tex.glint), rg = {}, x = 0, y = 0, z = 0, ang = 0, sx = 4, sz = 4, nextRip = 0, lastStep = 0, tn = 0 }
			pd.S.Size = UDim2.fromScale(0.62, 0.62)
			part.Parent = fld
			return pd
		end
		local function ringLabel(pd, i)
			local rg = pd.rg[i]
			if rg then return rg end
			local l = Instance.new("ImageLabel")
			l.Name = "R" .. i
			l.BackgroundTransparency, l.BorderSizePixel = 1, 0
			l.AnchorPoint = Vector2.new(0.5, 0.5)
			l.Size = UDim2.fromScale(0.1, 0.1)
			l.ZIndex = 4
			l.ImageTransparency = 1
			l.ImageContent = tex.ring
			l.Parent = pd.gui
			rg = { lab = l, t0 = 0, t1 = 0, size = 0.2, st = 0.6 }
			pd.rg[i] = rg
			return rg
		end
		local release
		local function acquire()
			if texReady() then
				local pd = table.remove(ppool)
				if pd then return pd end
				local ok, pd2 = pcall(newPaint)
				if ok and pd2 then return pd2 end
				if not ok then texFail(pd2) end
			end
			if tex.able == false then
				local pd = table.remove(pool)
				if pd then return pd end
				local fld = ensureFolder()
				if not fld then return nil end
				pd = { main = newDisc("Puddle"), edge = newDisc("PuddleEdge") }
				pd.main.Parent, pd.edge.Parent = fld, fld
				return pd
			end
			return nil   -- 絵を作っている途中 (できたぶんから出る)
		end
		function release(key)
			local pd = active[key]
			if not pd then return end
			active[key] = nil
			if pd.paint then
				pd.part.CFrame = CFrame.new(0, -5000, 0)
				pd.A.ImageTransparency, pd.B.ImageTransparency, pd.S.ImageTransparency = 1, 1, 1
				for _, rg in pairs(pd.rg) do rg.lab.ImageTransparency, rg.t1 = 1, 0 end
				pd.var = nil
				ppool[#ppool + 1] = pd
				return
			end
			pd.main.Transparency, pd.edge.Transparency = 1, 1
			pd.main.CFrame = CFrame.new(0, -5000, 0)
			pd.edge.CFrame = CFrame.new(0, -5000, 0)
			pool[#pool + 1] = pd
		end
		onTexFail = function()
			for k, q in pairs(active) do
				if q.paint then release(k) end
			end
			ppool = {}
		end
		local function h2(ix, iz, salt)
			local n = sin(ix * 127.1 + iz * 311.7 + salt * 74.7) * 43758.5453
			return n - floor(n)
		end
		local function place(pd, x, y, z, rad, rat, ang, dark, vi)
			if pd.paint then
				local w = rad * 5          -- 絵の中で、水たまりは 半径 0.4 ぶんくらい
				pd.sx, pd.sz, pd.x, pd.y, pd.z, pd.ang = w, w * rat, x, y + 0.04, z, ang
				pd.part.Size = Vector3.new(w, 0.05, w * rat)
				pd.part.CFrame = CFrame.new(x, y + 0.04, z) * CFrame.Angles(0, ang, 0)
				local v = tex.vars[(vi % #tex.vars) + 1]
				if pd.var ~= v then
					pd.var = v
					pd.A.ImageContent, pd.B.ImageContent = v.a, v.b
				end
				pd.A.ImageTransparency = 0
				pd.lk = nil
				pd.t0 = h2(x, z, 9) * 6.28
				pd.nextRip = 0
				return
			end
			local wide, deep = rad * 2, rad * 2 * rat
			local cf = CFrame.new(x, y + 0.03, z) * CFrame.Angles(0, ang, 0) * CFrame.Angles(0, 0, pi / 2)
			pd.main.Size = Vector3.new(0.05, wide, deep)
			pd.main.CFrame = cf
			pd.main.Color = dark
			pd.main.Reflectance = 0.7
			pd.main.Transparency = 0.34
			pd.edge.Size = Vector3.new(0.04, wide * 1.3, deep * 1.3)
			pd.edge.CFrame = CFrame.new(x, y + 0.02, z) * CFrame.Angles(0, ang, 0) * CFrame.Angles(0, 0, pi / 2)
			pd.edge.Color = dark:Lerp(Color3.new(0.3, 0.3, 0.3), 0.35)
			pd.edge.Reflectance = 0.3
			pd.edge.Transparency = 0.82
			pd.t0 = h2(x, z, 9) * 6.28
		end
		local function updatePuddles(now)
			local sh = shaderDef()
			local amt = (sh and sh.puddle or 0) * cfg.puddleAmt
			local c = center
			if not c or amt <= 0.01 then
				for k in pairs(active) do release(k) end
				return
			end
			local rr = R()
			local cx, cz = floor(c.X / CELL), floor(c.Z / CELL)
			local rc = math.ceil(rr / CELL)
			local prob = clamp(0.2 * amt, 0, 0.8)
			local rays = 0
			local want = {}
			for ix = cx - rc, cx + rc do
				for iz = cz - rc, cz + rc do
					local mx, mz = (ix + 0.5) * CELL, (iz + 0.5) * CELL
					local dx, dz = mx - c.X, mz - c.Z
					if dx * dx + dz * dz <= rr * rr and h2(ix, iz, 1) < prob then
						local key = ix .. "," .. iz
						want[key] = { ix, iz, mx, mz }
					end
				end
			end
			for key in pairs(active) do
				if not want[key] then release(key) end
			end
			local cnt = 0
			for _ in pairs(active) do cnt = cnt + 1 end
			local cap = maxPuddles()
			for key, w in pairs(want) do
				if not active[key] and cnt < cap and rays < 8 then
					local info = cells[key]
					if info == nil then
						rays = rays + 1
						local jx = (h2(w[1], w[2], 2) - 0.5) * (CELL - 8)
						local jz = (h2(w[1], w[2], 3) - 0.5) * (CELL - 8)
						local y = rayDown(w[3] + jx, (ground or c.Y) + 40, w[4] + jz)
						info = y and { ok = true, x = w[3] + jx, y = y, z = w[4] + jz } or { ok = false }
						cells[key] = info
					end
					if info.ok then
						local pd = acquire()
						if pd then
							local rad = 1.3 + h2(w[1], w[2], 4) ^ 2 * 3.7    -- 小さいものが多く、大きいものは、ときどき
							local dark = Color3.fromRGB(52, 92, 132)
							place(pd, info.x, info.y, info.z, rad, 0.6 + 0.4 * h2(w[1], w[2], 5), h2(w[1], w[2], 6) * pi, dark, floor(h2(w[1], w[2], 7) * 97))
							active[key] = pd
							cnt = cnt + 1
						end
					end
				end
			end
		end
		local function spawnRing(pd, now, cx, cy, size, life, st)
			for i = 1, 3 do
				local rg = ringLabel(pd, i)
				if rg.t1 <= now then
					rg.t0, rg.t1, rg.size, rg.st = now, now + life, size, st
					rg.lab.Position = UDim2.fromScale(cx, cy)
					rg.lab.Size = UDim2.fromScale(size * 0.18, size * 0.18)
					rg.lab.ImageTransparency = 1 - st
					return true
				end
			end
			return false
		end
		local function stepRings(pd, now)
			for _, rg in pairs(pd.rg) do
				if rg.t1 > now then
					local u = (now - rg.t0) / (rg.t1 - rg.t0)
					local sz = rg.size * (0.18 + 0.82 * (1 - (1 - u) ^ 2))
					rg.lab.Size = UDim2.fromScale(sz, sz)
					rg.lab.ImageTransparency = 1 - rg.st * (1 - u) ^ 1.4
				elseif rg.lab.ImageTransparency < 1 then
					rg.lab.ImageTransparency = 1
				end
			end
		end
		local pulseAt, ringAt = 0, 0
		local function pulsePuddles(now)
			local cam = workspace.CurrentCamera
			local cpos = cam and cam.CFrame.Position
			if not cpos or not num(cpos.X) then return end
			local doLook = now >= pulseAt
			if doLook then pulseAt = now + 0.2 end      -- 水面のうつりこみは、1秒に5回で十分 (かえるたびに、その水たまりの板がかきなおされる)
			local doRing = now >= ringAt
			if doRing then ringAt = now + 0.08 end      -- さざ波は、1秒に12回ぐらい
			if not (doLook or doRing) then return end
			local gloss = 0.92
			local sx, sy, sz
			if doLook then sx, sy, sz = sunNow() end
			local hrp
			if doRing then
				local ch = lp and lp.Character
				hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			end
			for _, pd in pairs(active) do
				if pd.paint then
					local dx, dz = pd.x - cpos.X, pd.z - cpos.Z
					local d = sqrt(dx * dx + dz * dz)
					if doLook then
						local h = max(cpos.Y - pd.y, 0.3)
						local dist = sqrt(d * d + h * h)
						local cosT = h / dist
						local k = clamp(0.30 + 0.88 * (1 - cosT) ^ 1.6, 0.26, 1) * gloss
						local hx, hz = 0, 1
						if d > 0.01 then hx, hz = dx / d, dz / d end
						local el = math.atan2 and math.atan2(h, d) or math.atan(h, d)
						local ce, se = cos(el), sin(el)
						local r, g, b = skyRGB(hx * ce, se, hz * ce)
						local lk = pd.lk
						if not lk or abs(lk[1] - k) > 0.02 or abs(lk[2] - r) > 0.02 or abs(lk[3] - g) > 0.02 or abs(lk[4] - b) > 0.02 then
							pd.lk = { k, r, g, b }
							pd.B.ImageTransparency = 1 - k
							pd.B.ImageColor3 = Color3.new(min(1, r * 1.12), min(1, g * 1.12), min(1, b * 1.12))
						end
						local gl = 0
						if sx and sy > 0.02 then
							local c = sx * hx * ce + sy * se + sz * hz * ce
							gl = clamp((c - 0.93) / 0.07, 0, 1) ^ 2 * clamp(sy * 8, 0, 1) * k
						end
						if gl > 0.02 then
							local lx = hx * cos(pd.ang) - hz * sin(pd.ang)
							local lz = hx * sin(pd.ang) + hz * cos(pd.ang)
							pd.S.Rotation = math.deg(math.atan2 and math.atan2(lz, lx) or math.atan(lz, lx))
							pd.S.ImageColor3 = Color3.new(1, min(1, 0.92 + 0.08 * se), min(1, 0.78 + 0.2 * se))
							pd.S.ImageTransparency = 1 - 0.9 * gl
						elseif pd.S.ImageTransparency < 1 then
							pd.S.ImageTransparency = 1
						end
					end
					if doRing and d < 46 then
						if now >= pd.nextRip then
							pd.nextRip = now + 1.2 + math.random() * 2.4
							spawnRing(pd, now, 0.5 + (math.random() - 0.5) * 0.28, 0.5 + (math.random() - 0.5) * 0.28, 0.2 + math.random() * 0.14, 1.1 + math.random() * 0.7, 0.6)
						end
						if hrp and now - pd.lastStep > 0.28 then
							local okp, hp = pcall(function() return hrp.Position end)
							if okp and hp and num(hp.X) then
								local ex, ez = hp.X - pd.x, hp.Z - pd.z
								local lx = ex * cos(pd.ang) - ez * sin(pd.ang)
								local lz = ex * sin(pd.ang) + ez * cos(pd.ang)
								local cx, cy = 0.5 + lx / pd.sx, 0.5 + lz / pd.sz
								if (cx - 0.5) ^ 2 + (cy - 0.5) ^ 2 < 0.22 ^ 2 and abs(hp.Y - 3 - pd.y) < 4 then
									local okv, vel = pcall(function() return hrp.AssemblyLinearVelocity end)
									local sp = (okv and vel and num(vel.X)) and sqrt(vel.X * vel.X + vel.Z * vel.Z) or 0
									if sp > 3 then
										pd.lastStep = now
										spawnRing(pd, now, cx, cy, 0.16 + math.random() * 0.08, 0.9, 0.8)
									end
								end
							end
						end
					end
					if doRing then stepRings(pd, now) end
				else
					local sn = sin(now * 1.6 + pd.t0)
					pd.main.Transparency = 0.34 + 0.05 * sn
					pd.main.Reflectance = 0.7 + 0.1 * sn
				end
			end
		end

		local function updateSpark(now)
			local sh = shaderDef()
			local amt = wantSpark() and sh.spark or 0
			if amt <= 0 or not center then
				if spark then spark.em.Rate = 0 end
				return
			end
			local fld = ensureFolder()
			if not fld then return end
			if not spark or not spark.part.Parent then
				local p = Instance.new("Part")
				p.Name = "Sparkle"
				p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow, p.Massless = true, false, false, false, false, true
				p.Transparency = 1
				p.Size = Vector3.new(2 * R() * 0.7, 0.2, 2 * R() * 0.7)
				local em = Instance.new("ParticleEmitter")
				em.Texture = SPARK_TEX
				em.LightEmission = 1
				em.Lifetime = NumberRange.new(0.5, 1.2)
				em.Speed = NumberRange.new(0, 0)
				em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0.45), NumberSequenceKeypoint.new(1, 0) })
				em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.15), NumberSequenceKeypoint.new(1, 1) })
				em.Rotation = NumberRange.new(0, 360)
				em.Rate = 0
				pcall(function() em.Shape = Enum.ParticleEmitterShape.Box end)
				pcall(function() em.LightInfluence = 0 end)
				em.Parent = p
				p.Parent = fld
				spark = { part = p, em = em }
			end
			local y = (ground or center.Y - 3) + 0.25
			spark.part.CFrame = CFrame.new(center.X, y, center.Z)
			local col = (sh.id == "ice") and Color3.fromRGB(215, 240, 255) or ((sh.id == "dew") and Color3.fromRGB(235, 255, 240) or Color3.new(1, 1, 1))
			spark.em.Color = ColorSequence.new(col)
			spark.em.Rate = floor((MOBILE and 40 or 110) * amt * clamp(cfg.power, 0.2, 1.5))
		end

		local SEA_W = MOBILE and 100 or 150     -- いちばん小さい輪の、よこのはば (studs)
		local SEA_H = MOBILE and 60 or 90       -- その高さ (studs)
		local SEA_K = { 1, 3.6, 7.5, 13.3 }     -- 輪の大きさの倍率 (4つめは、はば 2000 studs)
		local SEA_HMAX = 560                    -- 板の高さの上限 (studs。カメラから 1000 studs より近く)
		local SEA_N = MOBILE and 3 or 4         -- 「マップ全体」の時に使う輪の数
		local SEA_NAMES = { "SeasonNear", "SeasonFar", "SeasonFar2", "SeasonFar3" }
		local SEA_NB = 5                        -- 「はじめから空にある粒」の帯の数
		local SEA_RMAX = MOBILE and 260 or 800  -- 1つの輪が 1秒に出す粒の上限
		local warm = {}                         -- 季節をえらんだ直後の、空から地面までを満たす 一時の板 { part, dieAt }
		local function seaHH(i) return min(SEA_H * SEA_K[i], SEA_HMAX) end
		local function seaV(pt, i) return pt.v * SEA_K[i] * cfg.seaSpeed end             -- 粒の落ちる速さ (studs/秒)
		local function seaLife(pt, i) return seaHH(i) / seaV(pt, i) end                  -- 板から地面まで落ちる時間 (秒)
		local function seaCnt(pt) return pt.n * (MOBILE and 0.45 or 1) * cfg.seaAmount end -- 1つの輪が、空に持つ粒の数
		local function seaEmitter(fld, name)
			local p = Instance.new("Part")
			p.Name = name
			p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow, p.Massless = true, false, false, false, false, true
			p.Transparency = 1
			p.Size = Vector3.new(4, 1, 4)
			local em = Instance.new("ParticleEmitter")
			em.Name = "E"
			em.Texture = PUDDLE_TEX
			em.Rate = 0   -- (自動では出さない。F.tick が Emit する)
			em.Rotation = NumberRange.new(0, 360)
			pcall(function() em.Shape = Enum.ParticleEmitterShape.Box end)
			pcall(function() em.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
			pcall(function() em.EmissionDirection = Enum.NormalId.Bottom end)
			pcall(function() em.LockedToPart = false end)
			pcall(function() em.LightInfluence = 0 end)
			em.Parent = p
			p.Parent = fld
			return { part = p, em = em, acc = 0, rate = 0 }
		end
		local function seaStyle(em, pt, i)   -- 粒の見た目 (i = 輪の番号。遠い輪の粒は、大きく・速く)
			local k, z = SEA_K[i], cfg.seaSize
			local cols, n = pt.col, #pt.col
			if n == 1 then
				em.Color = ColorSequence.new(cols[1])
			else
				local kps = {}
				for j, c in ipairs(cols) do kps[j] = ColorSequenceKeypoint.new((j - 1) / (n - 1), c) end
				em.Color = ColorSequence.new(kps)
			end
			local s1, s2 = pt.size[1] * k * z, pt.size[2] * k * z
			em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, s1), NumberSequenceKeypoint.new(0.5, s2), NumberSequenceKeypoint.new(1, s1) })
			local t0 = (i >= 3) and 0.08 or 0.2   -- (遠い粒は、Roblox がうすく見せるので、すこし濃くする)
			em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.06, t0), NumberSequenceKeypoint.new(0.9, t0 + 0.1), NumberSequenceKeypoint.new(1, 1) })
			local life, v = seaLife(pt, i), seaV(pt, i)
			em.Lifetime = NumberRange.new(life * 0.92, life * 1.08)
			em.Speed = NumberRange.new(v * 0.88, v * 1.12)
			em.SpreadAngle = Vector2.new(14, 14)
			em.Acceleration = pt.wind * k * cfg.seaSpeed * cfg.seaSpeed
			em.RotSpeed = NumberRange.new(-pt.spin, pt.spin)
			em.LightEmission = pt.light
			if pt.sq then pcall(function() em.Squash = NumberSequence.new(pt.sq) end) end
		end
		local function seaWarm(i, pt, now, frac)
			local fld = ensureFolder()
			if not fld or not center then return end
			local wf = fld:FindFirstChild("Warm")
			if not wf then
				wf = Instance.new("Folder")
				wf.Name = "Warm"
				wf.Parent = fld
			end
			local k = SEA_K[i]
			local w, H = SEA_W * k, seaHH(i)
			local per = floor(seaCnt(pt) * (frac or 1) / SEA_NB + 0.5)
			local gy = ground or (center.Y - 3)
			local v = seaV(pt, i)
			local rg = sea and sea.rings[i]
			if rg then rg.wx, rg.wz, rg.wt = center.X, center.Z, now end   -- (いつ・どこで、足したか)
			for b = 1, SEA_NB do
				local h = H * (b - 0.5) / SEA_NB
				local life = h / v
				local r = seaEmitter(wf, "W" .. i .. "_" .. b)
				seaStyle(r.em, pt, i)
				r.em.Lifetime = NumberRange.new(life * 0.92, life * 1.08)
				r.part.Size = Vector3.new(w, H / SEA_NB, w)
				r.part.CFrame = CFrame.new(center.X, gy + h, center.Z)
				pcall(function() r.em:Emit(per) end)
				warm[#warm + 1] = { part = r.part, dieAt = now + life * 1.08 + 1 }
			end
		end
		local function seaOff()
			if sea then
				for _, r in ipairs(sea.rings) do r.rate = 0 r.em.Rate = 0 end
			end
		end
		local function seaPump(dt)
			if not sea then return end
			dt = min(dt or 0.016, 0.1)
			for _, r in ipairs(sea.rings) do
				if r.rate > 0 then
					r.acc = r.acc + r.rate * dt
					local m = floor(r.acc)
					if m >= 1 then
						r.acc = r.acc - m
						pcall(function() r.em:Emit(min(m, 150)) end)
					end
				else
					r.acc = 0
				end
			end
		end
		local function updateSeason(now)
			local se = cfg.season and SE[cfg.season]
			local pt = se and se.pt and PT[se.pt]
			if not pt or not center then
				seaOff()
				return
			end
			local fld = ensureFolder()
			if not fld then return end
			local n = cfg.wide and SEA_N or 1
			if not sea or not sea.rings[1] or not sea.rings[1].part.Parent then sea = { rings = {} } end
			for i = 1, n do   -- 足りない輪は、ここで作る
				local r = sea.rings[i]
				if not r or not r.part.Parent then
					sea.rings[i] = seaEmitter(fld, SEA_NAMES[i])
				end
			end
			local settled = now - (cfg.seaAt or 0) > 0.8   -- スライダーを動かしている間は、足す粒を出さない
			for i = 1, #sea.rings do   -- 粒の種類・大きさ・速さが変わった時・新しい輪だけ、見た目を作りなおす
				local r = sea.rings[i]
				if r.styled ~= se.pt or r.zs ~= cfg.seaSize or r.sp ~= cfg.seaSpeed then
					local fresh = r.styled ~= se.pt
					r.styled, r.zs, r.sp = se.pt, cfg.seaSize, cfg.seaSpeed
					if fresh then r.on = false end
					seaStyle(r.em, pt, i)
				end
			end
			local gy = ground or (center.Y - 3)
			local cnt = seaCnt(pt)
			for i = 1, #sea.rings do
				local r = sea.rings[i]
				if i <= n then
					local w = SEA_W * SEA_K[i]
					r.part.Size = Vector3.new(w, 1, w)
					r.part.CFrame = CFrame.new(center.X, gy + seaHH(i), center.Z)
					r.rate = min(floor(cnt / seaLife(pt, i) + 0.5), SEA_RMAX)
					if not r.on then
						r.on = true
						r.warmAmt = cfg.seaAmount
						seaWarm(i, pt, now)
					elseif settled and cfg.seaAmount > (r.warmAmt or 1) * 1.15 then   -- 多さをふやした: ふえた分だけ、空にも すぐ足す
						seaWarm(i, pt, now, 1 - (r.warmAmt or 1) / cfg.seaAmount)
						r.warmAmt = cfg.seaAmount
					elseif settled and cfg.seaAmount < (r.warmAmt or 1) then
						r.warmAmt = cfg.seaAmount
					elseif now - (r.wt or 0) > 2 then
						local mx, mz = center.X - (r.wx or center.X), center.Z - (r.wz or center.Z)
						local md = sqrt(mx * mx + mz * mz)
						if md > 0.3 * w then seaWarm(i, pt, now, clamp(md / w, 0.3, 1)) end
					end
				else
					r.rate = 0
					r.on = false
				end
			end
		end
		function M.puddleCount() local n = 0 for _ in pairs(active) do n = n + 1 end return n end
		function M.seasonRate()
			local t = 0
			if sea then
				for _, r in ipairs(sea.rings) do t = t + (r.rate or 0) end
			end
			return t
		end

		function F.clear()
			for k in pairs(active) do release(k) end
			if folder then pcall(function() folder:Destroy() end) end
			folder, spark, sea, pool, ppool, active, cells, warm = nil, nil, nil, {}, {}, {}, {}, {}
			texClear()
			tex.able = nil
		end
		function F.tick(now, dt)
			local needP, needS, needE = wantPuddle(), wantSpark(), wantSeason()
			if not (needP or needS or needE) then
				if folder then F.clear() end
				return
			end
			if #warm > 0 then   -- はじめの粒の板は、粒が降りきったら かたづける
				local keep = {}
				for _, wp in ipairs(warm) do
					if now >= wp.dieAt then pcall(function() wp.part:Destroy() end) else keep[#keep + 1] = wp end
				end
				warm = keep
			end
			if needE and sea then seaPump(dt) end   -- 季節の粒: 毎フレーム、すこしずつ出す
			if now >= nextAt then
				nextAt = now + 0.3
				center = focusPos()
				if center then
					local gy = rayDown(center.X, center.Y + 6, center.Z)
					if gy then ground = gy end
				end
				if needP then updatePuddles(now) else for k in pairs(active) do release(k) end end
				if needS then updateSpark(now) elseif spark then spark.em.Rate = 0 end
				if needE then updateSeason(now) elseif sea then seaOff() end
			end
			if needP then
				texStep()
				pulsePuddles(now)
			end
		end
		F.rayDown, F.focus = rayDown, focusPos   -- (木・花を生やす係が使う)
		return F
	end)()
	M._fx = fx

	garden = (function()
		local Gd = {}
		local V3, CF, ANG, LOOK = Vector3.new, CFrame.new, CFrame.Angles, CFrame.lookAt
		local rnd, sin, cos = math.random, math.sin, math.cos
		local GNAME = "PalletGardenFX"
		local ZERO = Vector3.new(0, 0, 0)
		local TAU = math.pi * 2
		local folder, job, wakeAt, t0, nParts, cur = nil, nil, 0, 0, 0, nil
		local info = { season = nil, kind = nil, want = 0, made = 0, parts = 0, done = false, solid = 0, leaves = 0 }
		local spots = {}
		local PER_FRAME = MOBILE and 16 or 40            -- 1フレームに作る部品の数の上限
		local TIME_FRAME = MOBILE and 0.0015 or 0.003    -- 1フレームに、作ることに使う時間の上限 (秒)
		local R_NEAR = MOBILE and 280 or 420             -- 生やすはんい: 自分から (studs)
		local R_MIN = 14                                 -- 自分のすぐそばには、生やさない (近くの草が無い時は、R をひろげる)
		local GRASS_K, SAND_K = { g = true, l = true }, { s = true }
		local function shapeEnum(name)
			local ok, v = pcall(function() return Enum.PartType[name] end)
			return ok and v or nil
		end
		local BALL, CYL = shapeEnum("Ball"), shapeEnum("Cylinder")

		local function pace()   -- 数か時間が上限をこえたら、つづきは次のフレームへ
			if nParts >= PER_FRAME or os.clock() - t0 > TIME_FRAME then coroutine.yield() end
		end
		local function pause(sec)
			wakeAt = os.clock() + sec
			coroutine.yield()
		end
		local function mk(cls, name, size, cf, col, material, shape, shadow, solid)
			local p = Instance.new(cls)
			p.Name = name
			p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow, p.Massless = true, solid == true, solid == true, false, shadow == true, true
			if solid == true then info.solid = info.solid + 1 end
			if shape then pcall(function() p.Shape = shape end) end
			p.Size = V3(max(size.X, 0.05), max(size.Y, 0.05), max(size.Z, 0.05))
			p.Color = col
			local m = material and matEnum(material)
			if m then p.Material = m end
			p.CFrame = cf
			p.Parent = cur or folder
			info.parts = info.parts + 1
			nParts = nParts + 1
			pace()
			return p
		end
		local function ramp(pal, t)   -- 色の並び (暗い → 明るい) の、t (0〜1) の所の色
			local x = clamp(t, 0, 1) * (#pal - 1)
			local i = min(floor(x) + 1, #pal - 1)
			return pal[i]:Lerp(pal[i + 1], x - (i - 1))
		end
		local function unitDir()   -- ランダムな向き (まるく)
			for _ = 1, 12 do
				local x, y, z = rnd() * 2 - 1, rnd() * 2 - 1, rnd() * 2 - 1
				local l = sqrt(x * x + y * y + z * z)
				if l > 0.1 and l <= 1 then return x / l, y / l, z / l end
			end
			return 0, 1, 0
		end

		local TREES = {
			spring = { name = "Sakura", bark = C(84, 58, 48), bark2 = C(62, 42, 36), kmin = 0.85, kmax = 1.3, tall = 1.0, el = { 20, 40 }, limb = { 5.6, 7.2 }, lobe = 1.0, tb = 0.12, th = 0.5, tn = 0.36,
				leaf = { C(238, 138, 178), C(248, 172, 202), C(255, 204, 221), C(255, 230, 239), C(255, 246, 249) },
				carpet = { C(255, 205, 224), C(255, 228, 238), C(246, 168, 198) }, fall = { C(255, 190, 212), C(255, 226, 236), C(250, 160, 190) } },
			autumn = { name = "Momiji", bark = C(70, 48, 38), bark2 = C(50, 34, 28), kmin = 0.85, kmax = 1.25, tall = 1.2, el = { 36, 58 }, limb = { 4.4, 5.8 }, lobe = 0.92, tb = 0.12, th = 0.25, tn = 1.0,
				leaf = { C(140, 28, 30), C(200, 42, 30), C(232, 96, 30), C(244, 150, 40), C(250, 196, 60) },
				carpet = { C(222, 98, 34), C(240, 150, 50), C(190, 52, 34) }, fall = { C(255, 150, 40), C(222, 72, 30), C(250, 200, 60) } },
		}
		local function frustum(cf, h, a, b, col)
			mk("Part", "Trunk", V3(2 * b, h, 2 * b), cf * CF(0, h / 2, 0), col, "Wood", nil, true, true)
			local leg, ext = a - b, a + b
			for i = 0, 3 do
				local ang = i * math.pi / 2
				local dx, dz = sin(ang), -cos(ang)
				local r = b + leg / 2
				mk("WedgePart", "TrunkW", V3(ext, h, leg), cf * CF(dx * r, h / 2, dz * r) * LOOK(ZERO, V3(dx, 0, dz)), col, "Wood", nil, false, true)
			end
		end
		local function roots4(cf, a, k, col)
			local nr = MOBILE and 4 or 5
			for i = 0, nr - 1 do
				local ang = i * TAU / nr + math.pi / 5 + (rnd() - 0.5) * 0.5
				local dx, dz = sin(ang), -cos(ang)
				local len = (1.6 + rnd() * 0.9) * k
				local r = a + len * 0.25
				mk("WedgePart", "Root", V3(0.85 * k, 1.1 * k, len), cf * CF(dx * r, 0.5 * k, dz * r) * LOOK(ZERO, V3(dx, 0, dz)), col, "Wood", nil, false, true)
			end
		end
		local function branch(p0, p1, th, wd, col)
			local v = p1 - p0
			local len = v.Magnitude
			if len < 0.3 then return end
			local m = (p0 + p1) / 2
			local cf = LOOK(m, p1)
			local h2 = th / 2
			mk("WedgePart", "Branch", V3(wd, h2, len), cf * CF(0, h2 / 2, 0), col, "Wood")
			mk("WedgePart", "Branch", V3(wd, h2, len), cf * ANG(0, 0, math.pi) * CF(0, h2 / 2, 0), col, "Wood")
		end
		local curLeaves, curBase, curK = nil, 0, 1
		local function ball(pos, dia, col)
			local p = mk("Part", "Leaf", V3(dia, dia, dia), CF(pos), col, "SmoothPlastic", BALL)
			if curLeaves then
				local hgt = clamp((pos.Y - curBase) / (15 * curK), 0, 1)
				curLeaves[#curLeaves + 1] = { p = p, x = pos.X, y = pos.Y, z = pos.Z, ph = rnd() * TAU, a = (0.12 + 0.62 * hgt) * curK }
			end
			return p
		end
		local trees = {}   -- 生やした木 { x, z, ph, leaves = { {p, x, y, z, ph, a} ... }, last }
		local swN, swDirty = 0, false   -- (風でゆらした数 / 1回でもゆらしたか)
		local windAng = 0.35
		local function buildTree(key, gp)
			local T = TREES[key]
			local k = T.kmin + rnd() * (T.kmax - T.kmin)
			local fol = Instance.new("Folder")
			fol.Name = T.name
			fol.Parent = folder
			cur = fol
			local leaves = {}
			curLeaves, curBase, curK = leaves, gp.Y, k
			local base = CF(gp) * ANG(0, rnd() * TAU, 0)
			local function dirOf(az, el)   -- 木の向き (base の中) の、(方位, 高さの角度) → 世界の向き
				return base:VectorToWorldSpace(V3(sin(az) * cos(el), sin(el), -cos(az) * cos(el)))
			end
			local hs = { 3.2 * k, 2.9 * k, 2.4 * k }
			local aw = { 1.3 * k, 1.0 * k, 0.76 * k, 0.55 * k }
			roots4(base, aw[1], k, T.bark2)
			local c = base
			for i = 1, 3 do
				frustum(c, hs[i] + 0.2 * k, aw[i], aw[i + 1], (i == 1) and T.bark2 or T.bark)
				c = c * CF(0, hs[i], 0) * ANG((rnd() - 0.5) * 0.24, (rnd() - 0.5) * 0.4, (rnd() - 0.5) * 0.24)
			end
			local top = c.Position
			local nLimb, nSec = MOBILE and 3 or 5, MOBILE and 1 or 2
			local lobes = {}
			local az0 = rnd() * TAU
			for i = 1, nLimb do
				local az = az0 + (i - 1) / nLimb * TAU + (rnd() - 0.5) * 0.6
				local el = math.rad(T.el[1] + rnd() * (T.el[2] - T.el[1]))
				local len = (T.limb[1] + rnd() * (T.limb[2] - T.limb[1])) * k
				local p0 = top + V3(0, -rnd() * 1.8 * k, 0)
				local p1 = p0 + dirOf(az, el) * len
				branch(p0, p1, 1.3 * k, 1.05 * k, T.bark)
				lobes[#lobes + 1] = p1
				for j = 1, nSec do
					local sg = (j == 1) and -1 or 1
					local az2 = az + sg * (0.45 + rnd() * 0.55)
					local el2 = el + math.rad(-8 + rnd() * 26)
					local q0 = p0 + (p1 - p0) * (0.5 + rnd() * 0.2)
					local q1 = q0 + dirOf(az2, el2) * (len * (0.5 + rnd() * 0.3))
					branch(q0, q1, 0.72 * k, 0.62 * k, T.bark)
					lobes[#lobes + 1] = q1
					if not MOBILE then
						local r0 = q0 + (q1 - q0) * (0.55 + rnd() * 0.25)
						local r1 = r0 + dirOf(az2 + sg * (0.3 + rnd() * 0.4), el2 + math.rad(rnd() * 20)) * (len * 0.42)
						branch(r0, r1, 0.42 * k, 0.4 * k, T.bark)
						lobes[#lobes + 1] = r1
					end
				end
			end
			local lead = top + V3(0.06 * k, 3.0 * k * T.tall, 0.04 * k)
			branch(top - V3(0, 0.3 * k, 0), lead, 0.8 * k, 0.7 * k, T.bark)
			lobes[#lobes + 1] = lead + V3(0, 0.8 * k, 0)
			local nSmall = MOBILE and 2 or 3
			local function leafT(y) return clamp(T.tb + T.th * clamp((y - top.Y) / (7.5 * k), 0, 1) + (rnd() - 0.5) * T.tn, 0, 1) end
			local crown = nil
			for i = 1, #lobes do
				local P = lobes[i]
				local big = (4.4 + rnd() * 2.4) * k * T.lobe
				local bp = ball(P + V3(0, 0.3 * big, 0), big, ramp(T.leaf, leafT(P.Y + 0.3 * big)))
				if not crown or P.Y > crown.pos.Y then crown = { pos = P, part = bp } end
				for m = 1, nSmall do
					local dx, dy, dz = unitDir()
					local off = big * (0.48 + rnd() * 0.2)
					local q = P + V3(dx * off, 0.3 * big + dy * off * 0.65, dz * off)
					ball(q, big * (0.5 + rnd() * 0.28), ramp(T.leaf, leafT(q.Y)))
				end
			end
			for i = 1, (MOBILE and 2 or 4) do
				local dx, _, dz = unitDir()
				ball(top + V3(dx * 2.2 * k, (3.6 + rnd() * 2.6) * k, dz * 2.2 * k), (4.4 + rnd() * 1.4) * k * T.lobe, ramp(T.leaf, 0.04 + rnd() * 0.16))
			end
			curLeaves = nil
			for i = 1, (MOBILE and 3 or 8) do
				local ang = rnd() * TAU
				local rr = (1.5 + rnd() * 6.5) * k
				local dia = (2.6 + rnd() * 3.8) * k
				local pc = mk("Part", "Fallen", V3(0.1, dia, dia), CF(gp + V3(sin(ang) * rr, 0.07 + i * 0.012, -cos(ang) * rr)) * ANG(0, 0, math.pi / 2), T.carpet[(i % #T.carpet) + 1], "SmoothPlastic", CYL)
				pc.Transparency = 0.15
			end
			local sh1 = mk("Part", "Shade", V3(0.06, 15 * k, 15 * k), CF(gp + V3(0, 0.05, 0)) * ANG(0, 0, math.pi / 2), C(30, 26, 20), "SmoothPlastic", CYL)
			sh1.Transparency = 0.86
			if not MOBILE then
				local sh2 = mk("Part", "Shade", V3(0.06, 7 * k, 7 * k), CF(gp + V3(0, 0.06, 0)) * ANG(0, 0, math.pi / 2), C(24, 20, 16), "SmoothPlastic", CYL)
				sh2.Transparency = 0.8
			end
			if crown then
				local hold = mk("Part", "Fall", V3(9 * k, 3 * k, 9 * k), CF(top + V3(0, 5.2 * k, 0)), C(255, 255, 255))
				hold.Transparency = 1
				local em = Instance.new("ParticleEmitter")
				em.Name = "Fall"
				em.Texture = PUDDLE_TEX
				local cols, n = T.fall, #T.fall
				local kps = {}
				for j, cc in ipairs(cols) do kps[j] = ColorSequenceKeypoint.new((j - 1) / (n - 1), cc) end
				em.Color = ColorSequence.new(kps)
				em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5 * k), NumberSequenceKeypoint.new(0.5, 0.95 * k), NumberSequenceKeypoint.new(1, 0.4 * k) })
				em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.15), NumberSequenceKeypoint.new(0.85, 0.25), NumberSequenceKeypoint.new(1, 1) })
				em.Lifetime = NumberRange.new(6, 10)
				em.Speed = NumberRange.new(0.3, 1.2)
				em.SpreadAngle = Vector2.new(70, 70)
				em.Rotation = NumberRange.new(0, 360)
				em.RotSpeed = NumberRange.new(-140, 140)
				em.Acceleration = V3(cos(windAng) * 1.4, -2.2, sin(windAng) * 1.4)
				em.LightEmission = 0.1
				pcall(function() em.Drag = 1.2 end)
				pcall(function() em.Squash = NumberSequence.new(0.4) end)
				pcall(function() em.LightInfluence = 0.6 end)
				pcall(function() em.LockedToPart = false end)
				pcall(function() em.Shape = Enum.ParticleEmitterShape.Box end)
				pcall(function() em.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
				pcall(function() em.EmissionDirection = Enum.NormalId.Bottom end)
				em.Rate = MOBILE and 1.5 or 4
				em.Parent = hold
			end
			trees[#trees + 1] = { x = gp.X, z = gp.Z, ph = rnd() * TAU, leaves = leaves, last = 0 }
			info.leaves = info.leaves + #leaves
			cur = nil
		end

		local function buildSunflower(gp, sx, sy, sz)   -- (sx, sy, sz) = 太陽の向き
			local k = 0.85 + rnd() * 0.5
			local fol = Instance.new("Folder")
			fol.Name = "Sunflower"
			fol.Parent = folder
			cur = fol
			local H = (5.2 + rnd() * 2.2) * k
			local hl = sqrt(sx * sx + sz * sz)
			local hx, hz = 0, 1
			if hl > 0.05 then hx, hz = sx / hl, sz / hl else local a = rnd() * TAU hx, hz = sin(a), cos(a) end
			local el = clamp(math.asin(clamp(sy, -1, 1)), 0.3, 0.95)
			local f = V3(cos(el) * hx, sin(el), cos(el) * hz)            -- 花が むいている向き (太陽)
			local green, dgreen = C(70, 150, 50), C(52, 118, 40)
			local p1 = gp + V3(0.12 * k * hx, H * 0.68, 0.12 * k * hz)   -- (まっすぐ上だと向きが決まらないので、ほんのすこし ななめ)
			local hc = gp + V3(hx * 0.9 * k, H, hz * 0.9 * k)             -- 花の中心 (すこし おじぎ)
			local function stem(a, b, th)   -- まるい棒 (Cylinder は X 軸がのびる)
				local m = (a + b) / 2
				return mk("Part", "Stem", V3((b - a).Magnitude, th, th), LOOK(m, b) * ANG(0, math.rad(90), 0), green, "Grass", CYL)
			end
			stem(gp - V3(0, 0.2, 0), p1, 0.38 * k)
			stem(p1, hc, 0.34 * k)
			for i = 1, 2 do   -- 葉 (ななめの楔を ねかせて、三角の葉に)
				local ang = rnd() * TAU
				local dx, dz = sin(ang), -cos(ang)
				local y = H * (0.28 + 0.22 * i)
				local len = (2.3 + rnd() * 0.9) * k
				mk("WedgePart", "Leaf", V3(0.12, 1.7 * k, len), CF(gp + V3(dx * len * 0.55, y, dz * len * 0.55)) * LOOK(ZERO, V3(dx, 0, dz)) * ANG(0, 0, math.rad(90) + (rnd() - 0.5) * 0.5), i == 1 and green or dgreen, "Grass")
			end
			local hf = LOOK(hc, hc + f)     -- 花の座標 (前 = 太陽のほう)
			local function disc(z, dia, th, col, material)
				return mk("Part", "Head", V3(th, dia, dia), hf * CF(0, 0, z) * ANG(0, math.rad(90), 0), col, material or "SmoothPlastic", CYL)
			end
			disc(0.35 * k, 2.9 * k, 0.3 * k, dgreen)
			local nP = MOBILE and 8 or 12
			if not MOBILE then   -- うしろに、もう1まわり (花びらのすきまを うめる。すこし濃い色)
				for i = 1, nP do
					local th = (i - 0.5) / nP * TAU
					mk("Part", "Petal", V3(0.7 * k, 1.6 * k, 0.1 * k), hf * ANG(0, 0, th) * CF(0, 1.6 * k, -0.02 * k), C(246, 160, 8), "SmoothPlastic")
				end
			end
			for i = 1, nP do
				local th = (i - 1) / nP * TAU
				local yel = (i % 2 == 0) and C(255, 200, 20) or C(255, 176, 10)
				mk("Part", "Petal", V3(0.66 * k, 1.5 * k, 0.1 * k), hf * ANG(0, 0, th) * CF(0, 1.55 * k, 0.08 * k), yel, "SmoothPlastic")
			end
			disc(0.02 * k, 2.2 * k, 0.3 * k, C(138, 88, 22))
			disc(-0.12 * k, 1.7 * k, 0.4 * k, C(78, 46, 22))
			cur = nil
		end

		local function collect(kinds, focus, R)
			local arr, tot = {}, 0
			for i = 1, #list do
				local p = list[i]
				if p and set[p] and kinds[kind[p]] then
					local ok, cf, sz = pcall(function() return p.CFrame, p.Size end)
					if ok and cf and sz then
						local x0, x1, z0, z1 = -sz.X / 2, sz.X / 2, -sz.Z / 2, sz.Z / 2
						local keep = true
						if focus and R then
							local lp2 = cf:PointToObjectSpace(V3(focus.X, cf.Position.Y, focus.Z))
							x0, x1 = max(x0, lp2.X - R), min(x1, lp2.X + R)
							z0, z1 = max(z0, lp2.Z - R), min(z1, lp2.Z + R)
							keep = x1 > x0 and z1 > z0
						end
						if keep then
							tot = tot + max(1, (x1 - x0) * (z1 - z0))
							arr[#arr + 1] = { cf = cf, x0 = x0, x1 = x1, z0 = z0, z1 = z1, top = cf.Position.Y + sz.Y / 2 + 40, len = sz.Y + 100, w = tot }
						end
					end
				end
			end
			return arr, tot
		end
		local function gather(kinds, focus)
			local R = R_NEAR
			if focus then
				for _ = 1, 4 do
					local arr, tot = collect(kinds, focus, R)
					if tot > 0 then return arr, tot, R end
					R = R * 2.5
				end
			end
			local arr, tot = collect(kinds, nil, nil)
			return arr, tot, nil
		end
		local function spotFree(x, z, gap)
			for i = 1, #spots do
				local q = spots[i]
				local dx, dz = q[1] - x, q[2] - z
				if dx * dx + dz * dz < gap * gap then return false end
			end
			return true
		end
		local ovp = nil
		local function clearAt(pos, r)
			local ok, hit = pcall(function()
				if not workspace.GetPartBoundsInRadius then return nil end
				if not ovp then
					ovp = OverlapParams.new()
					ovp.FilterType = Enum.RaycastFilterType.Exclude
					ovp.MaxParts = 4
				end
				local ex = {}
				local cam = workspace.CurrentCamera
				if cam then ex[#ex + 1] = cam end
				for _, pl in ipairs(Players:GetPlayers()) do
					if pl.Character then ex[#ex + 1] = pl.Character end
				end
				ovp.FilterDescendantsInstances = ex
				return workspace:GetPartBoundsInRadius(pos, r, ovp)
			end)
			if not ok or not hit then return true end
			return #hit == 0
		end
		local function pick(arr, tot, kinds, gap, focus, R, up, rad)
			for _ = 1, 24 do
				local r = rnd() * tot
				local e
				for i = 1, #arr do
					if arr[i].w >= r then e = arr[i] break end
				end
				if e then
					local wp = e.cf:PointToWorldSpace(V3(e.x0 + rnd() * (e.x1 - e.x0), 0, e.z0 + rnd() * (e.z1 - e.z0)))
					local okd = true
					if focus and R then
						local dx, dz = wp.X - focus.X, wp.Z - focus.Z
						local d2 = dx * dx + dz * dz
						okd = d2 >= R_MIN * R_MIN and d2 <= R * R
					end
					if okd and spotFree(wp.X, wp.Z, gap) then
						local gy, inst = fx.rayDown(wp.X, e.top, wp.Z, e.len)
						if gy and inst and kinds[kind[inst]] then
							local gp = V3(wp.X, gy, wp.Z)
							if clearAt(gp + V3(0, up, 0), rad) then return gp end
						end
					end
				end
			end
			return nil
		end
		local function sunDir()
			local ok, v = pcall(function() return game:GetService("Lighting"):GetSunDirection() end)
			if ok and v and v.Magnitude > 0.1 then return v.X, v.Y, v.Z end
			return 0.4, 0.6, 0.3
		end

		local function waitForGround(kinds)   -- 草が まだ見つかっていない時 (まだ読みこみ中など) は、すこし待つ
			local focus = fx.focus()
			local arr, tot, R = gather(kinds, focus)
			local tries = 0
			while tot <= 0 and tries < 5 do
				tries = tries + 1
				pause(1)
				focus = fx.focus()
				arr, tot, R = gather(kinds, focus)
			end
			return arr, tot, focus, R
		end
		local function nearPlayer(x, z, r)   -- 人の すぐそば (幹がうまってしまう所) か
			for _, pl in ipairs(Players:GetPlayers()) do
				local ch = pl.Character
				local hr = ch and ch:FindFirstChild("HumanoidRootPart")
				if hr then
					local ok, ps = pcall(function() return hr.Position end)
					if ok and ps and (ps.X - x) ^ 2 + (ps.Z - z) ^ 2 < r * r then return true end
				end
			end
			return false
		end
		local function treeJob(key, n)
			local gap = MOBILE and 13 or 17
			return coroutine.create(function()
				local arr, tot, focus, R = waitForGround(GRASS_K)
				for _ = 1, n do
					local gp = tot > 0 and pick(arr, tot, GRASS_K, gap, focus, R, 4, 3) or nil
					if gp and not clearAt(gp + V3(0, 15, 0), 6.5) then gp = nil end   -- 葉のあたりにも、ぶつかる物がない
					if gp and nearPlayer(gp.X, gp.Z, 9) then gp = nil end            -- 人の足もとには、生やさない (幹にうまらないように)
					if gp then
						spots[#spots + 1] = { gp.X, gp.Z }
						buildTree(key, gp)
						info.made = info.made + 1
					end
					pause(0.25)
				end
			end)
		end
		local function flowerJob()
			return coroutine.create(function()
				local arr, tot, focus, R = waitForGround(SAND_K)
				local n = 0
				if tot > 0 then n = clamp(floor(tot / 110 + 0.5), 8, MOBILE and 30 or 72) end
				info.want = n
				local sx, sy, sz = sunDir()
				for _ = 1, n do
					local gp = pick(arr, tot, SAND_K, 5.5, focus, R, 3, 1.8)
					if gp then
						spots[#spots + 1] = { gp.X, gp.Z }
						buildSunflower(gp, sx, sy, sz)
						info.made = info.made + 1
					end
					pause(0.04)
				end
			end)
		end

		local SW_R = MOBILE and 150 or 240
		local SW_BUDGET = MOBILE and 240 or 700
		local swPs, swCfs = {}, {}
		swN, swDirty = 0, false
		local function swFlush(n)
			for j = n + 1, swN do swPs[j] = nil swCfs[j] = nil end
			swN = n
			if n <= 0 then return end
			local ok = pcall(function() workspace:BulkMoveTo(swPs, swCfs, Enum.BulkMoveMode.FireCFrameChanged) end)
			if not ok then
				for j = 1, n do pcall(function() swPs[j].CFrame = swCfs[j] end) end
			end
		end
		function Gd.swaying() return #trees > 0 and (cfg.sway or swDirty) end
		function Gd.sway(now)
			local nT = #trees
			if nT == 0 then return 0 end
			if not cfg.sway then
				if swDirty then   -- ゆれをやめた: ゆれていた木の葉を、もとの場所へもどす (1フレームに もどす数には、上限がある)
					local n, left = 0, false
					for i = 1, nT do
						local tr = trees[i]
						if tr.dirty then
							if n >= SW_BUDGET then left = true break end
							local lv = tr.leaves
							for j = 1, #lv do
								local lf = lv[j]
								n = n + 1
								swPs[n], swCfs[n] = lf.p, CF(lf.x, lf.y, lf.z)
							end
							tr.dirty = false
						end
					end
					swFlush(n)
					if not left then swDirty = false end
				end
				return 0
			end
			local cam = workspace.CurrentCamera
			if not cam then return 0 end
			local cp = cam.CFrame.Position
			local wa = windAng + sin(now * 0.07) * 0.5     -- 風のむきも、ゆっくり かわる
			local wx, wz = cos(wa), sin(wa)
			local n, spent = 0, 0
			for i = 1, nT do
				local tr = trees[i]
				local dx, dz = tr.x - cp.X, tr.z - cp.Z
				local d = sqrt(dx * dx + dz * dz)
				if d < SW_R and spent < SW_BUDGET then
					local iv = (d < SW_R * 0.35) and 0.033 or ((d < SW_R * 0.65) and 0.066 or 0.12)
					if now - tr.last >= iv then
						tr.last, tr.dirty = now, true
						local g = sin(now * 0.7 + tr.ph) * 0.65 + sin(now * 1.9 + tr.ph * 2) * 0.35   -- 木ぜんたいの、ゆっくりした ゆれ
						local lv = tr.leaves
						spent = spent + #lv
						for j = 1, #lv do
							local lf = lv[j]
							local fl = sin(now * 2.6 + lf.ph)                  -- 葉1つ1つの、こまかい ゆれ
							local sw = (g * 0.75 + fl * 0.25) * lf.a
							n = n + 1
							swPs[n] = lf.p
							swCfs[n] = CF(lf.x + wx * sw, lf.y + fl * lf.a * 0.12, lf.z + wz * sw)
						end
					end
				end
			end
			if n > 0 then swDirty = true end
			swFlush(n)
			return n
		end

		local function ensureFolder()
			local cam = workspace.CurrentCamera
			if not cam then return nil end
			if folder and folder.Parent == cam then return folder end
			if folder then pcall(function() folder:Destroy() end) end
			local old = cam:FindFirstChild(GNAME)
			if old then pcall(function() old:Destroy() end) end
			folder = Instance.new("Folder")
			folder.Name = GNAME
			folder.Parent = cam
			return folder
		end
		function Gd.stop()
			job, cur = nil, nil
			if folder then pcall(function() folder:Destroy() end) end
			folder = nil
			spots = {}
			for j = 1, swN do swPs[j] = nil swCfs[j] = nil end
			trees, swN, swDirty = {}, 0, false
			info = { season = nil, kind = nil, want = 0, made = 0, parts = 0, done = false, solid = 0, leaves = 0 }
		end
		function Gd.start(id)
			Gd.stop()
			local se = id and SE[id]
			local g = se and se.garden
			if not g or not cfg.garden or not ensureFolder() then return end
			info.season = id
			if g == "tree" then
				info.want = MOBILE and rnd(10, 20) or rnd(15, 30)
				info.kind = (id == "spring") and "sakura" or "momiji"
				job = treeJob(id, info.want)
			else
				info.kind = "sunflower"
				job = flowerJob()
			end
			wakeAt = 0
			if wake then wake() end
		end
		function Gd.busy() return job ~= nil end
		function Gd.info() return info end
		function Gd.step(now)
			if not job or now < wakeAt then return end
			local cam = workspace.CurrentCamera
			if not cam then return end
			if not folder or folder.Parent ~= cam then
				local id, tries = info.season, (info.restarts or 0) + 1
				if tries > 3 then Gd.stop() return end
				Gd.start(id)
				info.restarts = tries
				return
			end
			nParts, t0 = 0, os.clock()
			local ok, err = coroutine.resume(job)
			if not ok then
				job = nil
				error(err, 0)
			end
			if job and coroutine.status(job) == "dead" then
				job = nil
				info.done = true
			end
		end
		return Gd
	end)()
	M._garden = garden


	function M._tick(dt) tick(dt or 1 / 60) end
	function M._reset() M.resetAll() end
	return M
end)()
local HQ = (function()
	local M = {}
	local clamp, floor, max, min, sin, cos, pi = math.clamp, math.floor, math.max, math.min, math.sin, math.cos, math.pi
	local Lighting = game:GetService("Lighting")
	local RunService = game:GetService("RunService")
	local MOBILE = isMobile
	local WHITE = Color3.new(1, 1, 1)
	local function RGB(r, g, b) return Color3.fromRGB(r, g, b) end

	M.LOOKS = {
		{ id = "natural", name = "自然", icon = "🌿", b = 0.00, c = 0.07, s = 0.10, tint = RGB(255, 252, 246), exp = 0.00, desc = "見たままの色で、すこしだけくっきり。" },
		{ id = "vivid", name = "あざやか", icon = "🌈", b = 0.00, c = 0.12, s = 0.30, tint = RGB(255, 255, 255), exp = 0.10, desc = "色をこく、あざやかに。" },
		{ id = "warm", name = "あたたかい", icon = "🌇", b = 0.01, c = 0.09, s = 0.16, tint = RGB(255, 232, 205), exp = 0.10, desc = "夕方のような、あたたかい色あい。" },
		{ id = "cool", name = "すずしい", icon = "❄️", b = 0.00, c = 0.09, s = 0.12, tint = RGB(214, 234, 255), exp = 0.00, desc = "すずしげな、青みのある色あい。" },
		{ id = "cinema", name = "シネマ", icon = "🎬", b = -0.01, c = 0.20, s = 0.06, tint = RGB(255, 243, 228), exp = 0.00, desc = "映画のように、しっとり、くっきり。" },
		{ id = "reshade", name = "ReShade風", icon = "🎞️", b = 0.00, c = 0.17, s = 0.24, tint = RGB(255, 245, 233), exp = 0.14, bl = 1.5, ry = 1.4, desc = "ReShade を入れたような、こい色・くっきり・光がふんわりにじむ見た目。" },
		{ id = "extravi", name = "Extravi風", icon = "🌅", b = -0.01, c = 0.24, s = 0.32, tint = RGB(255, 238, 220), exp = 0.20, bl = 1.9, ry = 1.8, desc = "Extravi のプリセットのような、シネマ調の こい色・強い光のにじみ・やわらかい光の筋。" },
	}
	M.ITEMS = {
		{ id = "color", name = "色をくっきり・あざやかに", desc = "画面の色の濃さ・くっきりさを上げます。どの画質でも効いて、ほとんど重くなりません。" },
		{ id = "shine", name = "つや・反射を強く", desc = "空の映り込みと、ぜんたいの明るさを少し上げて、金属やつるつるの物をきれいに見せます。" },
		{ id = "bloom", name = "光のにじみ (ブルーム)", desc = "明るい所がふんわり光ります。ロブロックス本体の画質が高い時だけ出ます。" },
		{ id = "rays", name = "太陽の光の筋", desc = "太陽のまわりに光の筋が出ます。画質が高いPCだけで出ます。" },
		{ id = "vignette", name = "ふちを少し暗く", desc = "画面のまわりをうすく暗くして、真ん中を目立たせます。どの画質でも出て、とても軽いです。" },
		{ id = "shadow", name = "足もとのやわらかい影", desc = "キャラクターと板の足もとに、まるい影をつけます。本物の影が出ない低画質で、特に効きます。" },
		{ id = "mats", name = "新しい素材の見た目 (2022)", desc = "ロブロックスの新しい素材の見た目にします。板の見た目も、すこし変わることがあります。" },
		{ id = "dof", name = "遠くをふんわりぼかす (ピント)", desc = "近くにピントを合わせて、遠くをやわらかくぼかします。カメラで撮ったような奥行きが出ます。ロブロックス本体の画質が高い時だけ出ます。" },
		{ id = "soft", name = "影のやわらかさ・かげの青み", desc = "影のふちをやわらかくして、かげの部分をすこし青くします。ReShade のような、しっとりした光になります。画質が高い時に、よく効きます。" },
	}
	M.PRESETS = {
		{ id = "light", name = "かるい", level = 0.8, color = true, shine = true, bloom = false, rays = false, vignette = false, shadow = false },
		{ id = "normal", name = "ふつう", level = 1, color = true, shine = true, bloom = true, rays = true, vignette = false, shadow = true },
		{ id = "best", name = "ばっちり", level = 1.2, color = true, shine = true, bloom = true, rays = true, vignette = true, shadow = true },
		{ id = "ultra", name = "めちゃくちゃ高画質", level = 1.4, look = "extravi", color = true, shine = true, bloom = true, rays = true, vignette = true, shadow = true, dof = true, soft = true },
	}
	local LOOK = {}
	for _, l in ipairs(M.LOOKS) do LOOK[l.id] = l end
	local ITEM = {}
	for _, it in ipairs(M.ITEMS) do ITEM[it.id] = it end
	M.ITEM = ITEM
	local HEAVY = { "bloom", "rays", "vignette", "shadow", "dof", "soft" }   -- FPS を見て、落ちすぎたら自動でOFFにする項目 (この順に1つずつ足して測る)

	local function newCfg()
		return { on = false, level = 1, look = "natural", color = true, shine = true, bloom = true, rays = true, vignette = false, shadow = true, mats = false, dof = false, soft = false, auto = true }
	end
	local cfg = newCfg()
	M.cfg = cfg
	local autoOff = {}      -- 自動でOFFにした項目 { bloom = true }
	local hold = {}         -- 測っている間だけ、まだ足していない項目
	local fx = {}           -- 作った効果 { color = ColorCorrectionEffect, bloom = ..., rays = ... }
	local saves = {}        -- 元の値
	local shown = {}        -- 最後に書いた値 (同じ値は書かない)
	M.onStatus = nil
	local statusAt, statusDirty = 0, false
	local function flushStatus(force)
		if not statusDirty then return end
		local now = os.clock()
		if not force and now - statusAt < 0.3 then return end
		statusDirty = false
		statusAt = now
		local f = M.onStatus
		if f then pcall(f, M.status()) end
	end
	local function notify() statusDirty = true flushStatus(false) end

	local function active(id)   -- 項目 id が、いま実際に効いているか
		return cfg.on and cfg[id] == true and not autoOff[id] and not hold[id]
	end
	M.active = active

	local function cam()
		local ok, c = pcall(function() return workspace.CurrentCamera end)
		if ok and c then return c end
		return nil
	end
	local function setp(o, p, v)
		pcall(function()
			local old = o[p]
			if typeof(v) == "Color3" then
				if typeof(old) ~= "Color3" or math.abs(old.R - v.R) + math.abs(old.G - v.G) + math.abs(old.B - v.B) > 0.002 then o[p] = v end
			elseif type(v) == "number" then
				if type(old) ~= "number" or math.abs(old - v) > 0.0005 then o[p] = v end
			elseif old ~= v then
				o[p] = v
			end
		end)
	end

	function M.qualityLevel()
		local ok, v = pcall(function() return settings().Rendering.QualityLevel.Value end)
		if ok and type(v) == "number" and v >= 1 then return v end
		return nil
	end

	local function ensureFx(key, class, name)
		local c = cam()
		local o = fx[key]
		if o and c then
			local okP, par = pcall(function() return o.Parent end)
			if okP and par == c then return o end
		end
		if o then pcall(function() o:Destroy() end) end
		fx[key] = nil
		if not c then return nil end
		local ok, n = pcall(function()
			local x = Instance.new(class)
			x.Name = name
			x:SetAttribute("PS_Own", true)   -- 「軽量化」の「ぼかし系・ブルーム・色補正を切る」に切られないための目印
			x.Parent = c
			return x
		end)
		if ok and n then
			fx[key] = n
			return n
		end
		return nil
	end
	local function dropFx(key)
		local o = fx[key]
		if o then pcall(function() o:Destroy() end) end
		fx[key] = nil
	end

	local function applyColor()
		if active("color") then
			local o = ensureFx("color", "ColorCorrectionEffect", "PalletHQ_Color")
			if o then
				local L, k = LOOK[cfg.look] or M.LOOKS[1], cfg.level
				setp(o, "Enabled", true)
				setp(o, "Brightness", clamp(L.b * k, -0.2, 0.2))
				setp(o, "Contrast", clamp(L.c * k, -0.3, 0.45))
				setp(o, "Saturation", clamp(L.s * k, -0.3, 0.65))
				setp(o, "TintColor", WHITE:Lerp(L.tint, clamp(k, 0, 1)))
			end
		else
			dropFx("color")
		end
	end
	local function applyBloom()
		if active("bloom") then
			local o = ensureFx("bloom", "BloomEffect", "PalletHQ_Bloom")
			if o then
				local bk = (LOOK[cfg.look] or M.LOOKS[1]).bl or 1
				setp(o, "Enabled", true)
				setp(o, "Intensity", clamp(0.30 * cfg.level * bk, 0, 1.0))
				setp(o, "Size", MOBILE and 18 or floor(24 + 12 * (bk - 1) + 0.5))
				setp(o, "Threshold", bk > 1 and 0.9 or 1.0)
			end
		else
			dropFx("bloom")
		end
	end
	local function applyRays()
		if active("rays") then
			local o = ensureFx("rays", "SunRaysEffect", "PalletHQ_Rays")
			if o then
				local rk = (LOOK[cfg.look] or M.LOOKS[1]).ry or 1
				setp(o, "Enabled", true)
				setp(o, "Intensity", clamp(0.07 * cfg.level * rk, 0, 0.3))
				setp(o, "Spread", rk > 1 and 0.85 or 0.6)
			end
		else
			dropFx("rays")
		end
	end

	local function applyDof()
		if active("dof") then
			local o = ensureFx("dof", "DepthOfFieldEffect", "PalletHQ_DoF")
			if o then
				local k = clamp(cfg.level, 0, 1.5)
				setp(o, "Enabled", true)
				setp(o, "FarIntensity", clamp(0.2 * k, 0, 0.32))
				setp(o, "NearIntensity", 0)
				setp(o, "FocusDistance", 100)
				setp(o, "InFocusRadius", 80)
			end
		else
			dropFx("dof")
		end
	end

	local SHINE_P = { "ExposureCompensation", "EnvironmentSpecularScale", "EnvironmentDiffuseScale" }
	local function restoreShine()
		local s = saves.shine
		if not s then return end
		saves.shine = nil
		for p, v in pairs(s) do pcall(function() Lighting[p] = v end) end
	end
	local function applyShine()
		if active("shine") then
			if not saves.shine then
				local s = {}
				for _, p in ipairs(SHINE_P) do
					local ok, v = pcall(function() return Lighting[p] end)
					if ok and type(v) == "number" then s[p] = v end
				end
				saves.shine = s
			end
			local s, L, k = saves.shine, LOOK[cfg.look] or M.LOOKS[1], cfg.level
			if s.ExposureCompensation ~= nil then setp(Lighting, "ExposureCompensation", clamp(s.ExposureCompensation + L.exp * k, -3, 3)) end
			if s.EnvironmentSpecularScale ~= nil then setp(Lighting, "EnvironmentSpecularScale", clamp(max(s.EnvironmentSpecularScale, 0.85 * min(k, 1)), 0, 1)) end
			if s.EnvironmentDiffuseScale ~= nil then setp(Lighting, "EnvironmentDiffuseScale", clamp(max(s.EnvironmentDiffuseScale, 0.5 * min(k, 1)), 0, 1)) end
		else
			restoreShine()
		end
	end

	local SOFT_P = { "ShadowSoftness", "ColorShift_Bottom" }
	local function restoreSoft()
		local o = saves.soft
		if not o then return end
		saves.soft = nil
		for p, v in pairs(o) do pcall(function() Lighting[p] = v end) end
	end
	local function applySoft()
		if active("soft") then
			if not saves.soft then
				local o = {}
				for _, p in ipairs(SOFT_P) do
					local ok, v = pcall(function() return Lighting[p] end)
					if ok and v ~= nil then o[p] = v end
				end
				saves.soft = o
			end
			local o, k = saves.soft, clamp(cfg.level, 0, 1.5)
			if type(o.ShadowSoftness) == "number" then setp(Lighting, "ShadowSoftness", clamp(max(o.ShadowSoftness, 0.4 * min(k, 1.2)), 0, 1)) end
			if typeof(o.ColorShift_Bottom) == "Color3" then setp(Lighting, "ColorShift_Bottom", o.ColorShift_Bottom:Lerp(RGB(60, 90, 150), clamp(0.35 * k, 0, 0.55))) end
		else
			restoreSoft()
		end
	end

	local matsFail = false
	local function restoreMats()
		local s = saves.mats
		if s == nil then return end
		saves.mats = nil
		if s then pcall(function() game:GetService("MaterialService").Use2022Materials = s[1] end) end
	end
	local function applyMats()
		if active("mats") then
			if saves.mats == nil then
				local ok, v = pcall(function() return game:GetService("MaterialService").Use2022Materials end)
				if ok and type(v) == "boolean" then saves.mats = { v } else saves.mats = false end
			end
			if saves.mats then
				local ok = pcall(function() game:GetService("MaterialService").Use2022Materials = true end)
				matsFail = not ok
			else
				matsFail = true   -- この環境では、この設定が読めない
			end
		else
			matsFail = false
			restoreMats()
		end
	end
	function M.matsUnsupported() return matsFail end

	local vig = nil
	local function dropVignette()
		if vig then pcall(function() vig.gui:Destroy() end) end
		vig = nil
	end
	local function applyVignette()
		if not active("vignette") then
			dropVignette()
			return
		end
		if vig then
			local okP, par = pcall(function() return vig.gui.Parent end)
			if not (okP and par) then vig = nil end
		end
		if not vig then
			local ok, res = pcall(function()
				local pg = lp:FindFirstChild("PlayerGui")
				if not pg then return nil end
				local g = Instance.new("ScreenGui")
				g.Name = "PalletHQ_Vignette"
				g.IgnoreGuiInset = true
				g.ResetOnSpawn = false
				g.DisplayOrder = 1
				g:SetAttribute("PS_Own", true)
				local grads = {}
				local defs = {
					{ UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0.3, 0), 90 },
					{ UDim2.new(0, 0, 0.7, 0), UDim2.new(1, 0, 0.3, 0), 270 },
					{ UDim2.new(0, 0, 0, 0), UDim2.new(0.24, 0, 1, 0), 0 },
					{ UDim2.new(0.76, 0, 0, 0), UDim2.new(0.24, 0, 1, 0), 180 },
				}
				for _, d in ipairs(defs) do
					local f = Instance.new("Frame")
					f.BackgroundColor3 = Color3.new(0, 0, 0)
					f.BorderSizePixel = 0
					f.Active = false
					f.Position, f.Size = d[1], d[2]
					local gr = Instance.new("UIGradient")
					gr.Rotation = d[3]
					gr.Parent = f
					f.Parent = g
					grads[#grads + 1] = gr
				end
				g.Parent = pg
				return { gui = g, grads = grads }
			end)
			if ok and res then vig = res end
		end
		if vig then
			local a = clamp(0.45 * cfg.level, 0, 0.75)   -- ふちの暗さ
			local seq = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - a), NumberSequenceKeypoint.new(1, 1) })
			for _, gr in ipairs(vig.grads) do pcall(function() gr.Transparency = seq end) end
		end
	end

	local sh = { folder = nil, pool = {}, act = {}, nextAt = 0, rp = nil, ext = setmetatable({}, { __mode = "k" }), n = 0 }
	local function shFolder()
		local c = cam()
		if sh.folder and c then
			local okP, par = pcall(function() return sh.folder.Parent end)
			if okP and par == c then return sh.folder end
		end
		if sh.folder then pcall(function() sh.folder:Destroy() end) end
		sh.folder, sh.pool, sh.act, sh.n = nil, {}, {}, 0
		if not c then return nil end
		local ok, f = pcall(function()
			local x = Instance.new("Folder")
			x.Name = "PalletHQ_Shadows"
			x:SetAttribute("PS_Own", true)
			x.Parent = c
			return x
		end)
		if ok and f then sh.folder = f return f end
		return nil
	end
	local function newDisc()
		local p = Instance.new("Part")
		p.Name = "BlobShadow"
		p.Shape = Enum.PartType.Cylinder
		p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow, p.Massless = true, false, false, false, false, true
		p.Material = Enum.Material.SmoothPlastic
		p.Color = Color3.new(0, 0, 0)
		p.Transparency = 1
		p.Size = Vector3.new(0.04, 1, 1)
		return p
	end
	local function hideDisc(d)
		pcall(function()
			d.Transparency = 1
			d.CFrame = CFrame.new(0, -5000, 0)
		end)
	end
	local function clearShadows()
		if sh.folder then pcall(function() sh.folder:Destroy() end) end
		sh.folder, sh.pool, sh.act, sh.n = nil, {}, {}, 0
	end
	local function maxShadows() return MOBILE and 5 or 8 end
	local function extentsOf(m)
		local e = sh.ext[m]
		if not e then
			local ok, sz = pcall(function() return m:GetExtentsSize() end)
			e = (ok and sz) and max(sz.X, sz.Z) * 0.5 or 2.5
			sh.ext[m] = e
		end
		return e
	end
	local function gather(origin)   -- 影をつける物の一覧 { key, pos, r }
		local list = {}
		local ch = lp.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hrp then list[#list + 1] = { key = ch, pos = hrp.Position, r = 1.5 } end
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl ~= lp then
				local c2 = pl.Character
				local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
				if h2 and origin and (h2.Position - origin).Magnitude < 90 then list[#list + 1] = { key = c2, pos = h2.Position, r = 1.5 } end
			end
		end
		local okF, folder = pcall(function() return workspace:FindFirstChild(toyFolderName()) end)
		if okF and folder then
			for _, m in ipairs(folder:GetChildren()) do
				if m.Name == "PalletLightBrown" and m:IsA("Model") then
					local okP, cf = pcall(function() return m:GetPivot() end)
					if okP and cf and (not origin or (cf.Position - origin).Magnitude < 90) then list[#list + 1] = { key = m, pos = cf.Position, r = extentsOf(m) } end
				end
			end
		end
		if origin then table.sort(list, function(a, b) return (a.pos - origin).Magnitude < (b.pos - origin).Magnitude end) end
		return list
	end
	local function updateShadows(now)
		local fld = shFolder()
		if not fld then return end
		local c = cam()
		local origin = c and c.CFrame.Position or nil
		local list = gather(origin)
		local cap = maxShadows()
		local skip = { fld }
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl.Character then skip[#skip + 1] = pl.Character end
		end
		local okF, folder = pcall(function() return workspace:FindFirstChild(toyFolderName()) end)
		if okF and folder then skip[#skip + 1] = folder end
		if not sh.rp then
			local ok, rp = pcall(function()
				local p = RaycastParams.new()
				p.FilterType = Enum.RaycastFilterType.Exclude
				return p
			end)
			if not ok then return end
			sh.rp = rp
		end
		pcall(function() sh.rp.FilterDescendantsInstances = skip end)
		local want = {}
		local n = 0
		for _, t in ipairs(list) do
			if n >= cap then break end
			local ok, hit = pcall(function() return workspace:Raycast(t.pos + Vector3.new(0, 1.5, 0), Vector3.new(0, -70, 0), sh.rp) end)
			if ok and hit and hit.Normal.Y > 0.85 then
				n = n + 1
				want[t.key] = true
				local d = sh.act[t.key]
				if not d then
					d = table.remove(sh.pool) or newDisc()
					d.Parent = fld
					sh.act[t.key] = d
				end
				local height = max(0, t.pos.Y - hit.Position.Y)
				local rad = t.r * (1.15 + min(height, 12) * 0.03)
				pcall(function()
					d.Size = Vector3.new(0.04, rad * 2, rad * 2)
					d.CFrame = CFrame.new(hit.Position.X, hit.Position.Y + 0.06, hit.Position.Z) * CFrame.Angles(0, 0, pi / 2)
					d.Transparency = clamp(0.62 + min(height, 14) / 14 * 0.33, 0, 0.97)
				end)
			end
		end
		for key, d in pairs(sh.act) do
			if not want[key] then
				sh.act[key] = nil
				hideDisc(d)
				sh.pool[#sh.pool + 1] = d
			end
		end
		sh.n = n
	end
	function M.shadowCount() return sh.n end

	local gov = nil
	local fpsNow = nil
	local WIN = 2.0   -- 1回に測る長さ (秒)
	local refresh
	local function govStart()
		gov = nil
		hold = {}
		if not (cfg.on and cfg.auto) then return end
		local q = {}
		for _, id in ipairs(HEAVY) do
			if cfg[id] and not autoOff[id] then
				q[#q + 1] = id
				hold[id] = true
			end
		end
		if #q == 0 then return end
		gov = { queue = q, cur = nil, base = nil, t0 = nil, frames = 0, phase = "base", prevFps = nil }
	end
	local function govStep(now, dt)
		local g = gov
		if not g then return end
		if not g.t0 then g.t0 = now g.frames = 0 end
		g.frames = g.frames + 1
		if now - g.t0 < WIN then return end
		local fps = g.frames / max(now - g.t0, 1e-3)
		fpsNow = fps
		g.t0, g.frames = nil, 0
		if g.phase == "base" then
			g.prevFps = fps
			g.phase = "trial"
		else
			local id = g.cur
			if id then
				local ok = (fps >= g.prevFps * 0.85) or (fps >= 55)
				if not ok then
					autoOff[id] = true
					hold[id] = nil
				else
					g.prevFps = min(g.prevFps, fps)
				end
				hold[id] = nil
			end
		end
		g.cur = table.remove(g.queue, 1)
		if g.cur then
			hold[g.cur] = nil
		else
			gov = nil
			hold = {}
		end
		refresh()
		notify()
	end

	local conn, camConn = nil, nil
	local function needTick() return gov ~= nil or active("shadow") end
	local function tick(dt)
		local now = os.clock()
		if gov then pcall(govStep, now, dt) end
		if active("shadow") and now >= sh.nextAt then
			sh.nextAt = now + (MOBILE and 0.2 or 0.12)
			local ok, err = pcall(updateShadows, now)
			if not ok then warn("[PalletStudio] 影: " .. tostring(err)) end
		end
		if not needTick() and conn then
			conn:Disconnect()
			conn = nil
			flushStatus(true)   -- 止まる前に、さいごの状態を知らせる
		else
			flushStatus(false)
		end
	end
	local function wake()
		if needTick() and not conn then conn = RunService.Heartbeat:Connect(tick) end
	end
	local function teardown()
		dropFx("color") dropFx("bloom") dropFx("rays") dropFx("dof")
		restoreShine() restoreSoft() restoreMats()
		dropVignette()
		clearShadows()
		gov, hold = nil, {}
		if conn then conn:Disconnect() conn = nil end
		if camConn then camConn:Disconnect() camConn = nil end
	end
	refresh = function()
		if not cfg.on then
			teardown()
			notify()
			return
		end
		if not camConn then
			local okS, sig = pcall(function() return workspace:GetPropertyChangedSignal("CurrentCamera") end)
			if okS and sig then
				camConn = sig:Connect(function()   -- カメラが入れかわった: 前のカメラの下の部品を片づけて、新しいカメラの下に作りなおす
					for _, o in pairs(fx) do pcall(function() o:Destroy() end) end
					fx = {}
					clearShadows()
					refresh()
				end)
			end
		end
		applyColor() applyShine() applyBloom() applyRays() applyDof() applySoft() applyVignette() applyMats()
		if active("shadow") then
			sh.nextAt = 0
			wake()
		else
			clearShadows()
		end
		wake()
		notify()
	end

	function M.setOn(v)
		v = v and true or false
		if cfg.on == v then return end
		cfg.on = v
		if v then
			autoOff = {}
			govStart()
		else
			autoOff, gov, hold = {}, nil, {}
		end
		refresh()
	end
	function M.setLevel(x) cfg.level = clamp(x, 0, 1.5) refresh() end
	function M.setLook(id)
		if not LOOK[id] then return false end
		cfg.look = id
		refresh()
		return true
	end
	function M.setItem(id, v)
		if not ITEM[id] then return false end
		cfg[id] = v and true or false
		if v then autoOff[id] = nil end   -- 自分で入れ直した項目は、自動OFFをやめる (自分の判断を優先)
		hold[id] = nil
		refresh()
		return true
	end
	function M.setAuto(v)
		cfg.auto = v and true or false
		if not cfg.auto then
			gov, hold, autoOff = nil, {}, {}   -- 自動調整をやめたら、止めていた項目も、もどす
		end
		refresh()
	end
	function M.preset(id)
		for _, p in ipairs(M.PRESETS) do
			if p.id == id then
				cfg.level = p.level
				if p.look and LOOK[p.look] then cfg.look = p.look end   -- おまかせによっては、しあがりのタイプも入れかわる
				for _, it in ipairs(M.ITEMS) do
					if it.id ~= "mats" then cfg[it.id] = p[it.id] == true end
				end
				autoOff = {}
				if cfg.on then govStart() end
				refresh()
				return true
			end
		end
		return false
	end
	function M.retry()
		autoOff = {}
		if cfg.on then govStart() end
		refresh()
	end
	function M.resetAll()
		local fresh = newCfg()
		for k, v in pairs(fresh) do cfg[k] = v end
		autoOff, gov, hold = {}, nil, {}
		refresh()
	end
	function M.restoreNow() teardown() end
	function M.status()
		local q = M.qualityLevel()
		local off = {}
		for _, id in ipairs(HEAVY) do
			if autoOff[id] then off[#off + 1] = id end
		end
		return { on = cfg.on, quality = q, autoOff = off, measuring = (gov ~= nil), fps = fpsNow, shadows = sh.n, matsFail = matsFail, running = (conn ~= nil) }
	end
	function M.running() return conn ~= nil end
	function M._tick(dt) tick(dt or 1 / 60) end
	return M
end)()
local mk, corner, stroke = Lib.mk, Lib.corner, Lib.stroke
local FONT = Lib.FONT
local WHITE = Color3.new(1, 1, 1)
local ACCENT = Lib.ACCENT
local PINK = Color3.fromRGB(244, 114, 182)
local CYAN = Color3.fromRGB(125, 211, 252)
local SOFT = Color3.fromRGB(221, 214, 254)
local VPX, VPY = 1280, 720
pcall(function()
	local v = workspace.CurrentCamera.ViewportSize
	if v.X > 200 and v.Y > 200 then VPX, VPY = v.X, v.Y end
end)
local W, H
if isMobile and VPY > VPX then
	W, H = math.clamp(VPX - 16, 320, 400), math.clamp(VPY - 110, 520, 700)
elseif isMobile then   -- 横持ちのスマホ: 右上の丸い開閉ボタン (72px) とぶつからないように、その分をあける
	W, H = math.clamp(VPX - 112, 520, 760), math.clamp(VPY - 24, 300, 520)
else
	W, H = math.clamp(VPX - 48, 520, 760), math.clamp(VPY - 40, 300, 520)
end
local SIDE_W
local LAY = { NARROW = W < 480, SHORT = H < 420, MX = 10, TAB_H = 37 }
do
	local L = LAY
	if L.SHORT then L.MX = 8 end
	L.TOP_H = L.SHORT and 42 or (L.NARROW and 46 or 50)
	L.GAP = L.SHORT and 4 or 6
	L.BOT_H = L.NARROW and 94 or (L.SHORT and 40 or 48)
	L.BODY_Y = L.MX + L.TOP_H + L.GAP
	L.BODY_H = H - L.BODY_Y - L.BOT_H - L.MX - L.GAP
	SIDE_W = L.SHORT and 0 or (L.NARROW and 72 or 150)
	L.BODY_X = L.MX + (L.SHORT and 0 or SIDE_W + 6)
	L.BODY_W = W - L.MX - L.BODY_X
	L.PAGE_W = L.BODY_W - 22                       -- ページの中身の幅 (左の余白10 + 右の余白12 を引く)
	L.BTN_H = L.NARROW and 38 or (isMobile and 34 or 32)
	if L.NARROW then L.TAB_H = 50 end
	L.RESET_W, L.PERM_W, L.SAVE_W = 104, 132, 92
	if L.NARROW then
		L.RESET_W = math.floor((W - L.MX * 2 - 16 - 6) / 2)
		L.PERM_W = L.RESET_W
	end
	L.CHIP_H = L.NARROW and 36 or 32
	L.CARD_H = L.NARROW and 72 or 48                       -- 色つきカード (質感・光・効果・素材) の高さ
	L.swCols = L.NARROW and 4 or (L.SHORT and 12 or 8)   -- 色のボタンの1行の数
	function L.cols(minW, gap)
		gap = gap or 8
		return math.max(1, math.floor((L.PAGE_W + gap) / (minW + gap)))
	end
	function L.cw(cols, gap)
		gap = gap or 8
		return math.floor((L.PAGE_W - 1 - gap * (cols - 1)) / cols)   -- (右端がぴったりだと、小数の誤差で折り返すことがあるので、1px あける)
	end
end
Lib.PAGE_W = LAY.PAGE_W

local UIs = { set = {}, pv = {}, mk = {}, pageShown = {}, gridInfo = setmetatable({}, { __mode = "k" }), hid = setmetatable({}, { __mode = "k" }) }   -- pageShown[ページ番号] = そのページを開くたびにする作業
local gui = mk("ScreenGui", { Name = "PalletStudio", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 2147483647, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, lp:WaitForChild("PlayerGui"))

local function text(parent, t, size, pos, sz, align, color)
	return mk("TextLabel", {
		BackgroundTransparency = 1, Text = t, TextSize = size, FontFace = FONT, TextColor3 = color or WHITE,
		TextXAlignment = align or Enum.TextXAlignment.Left, Position = pos, Size = sz,
	}, parent)
end
local function hueSeq()
	local k = {}
	for i = 0, 6 do k[#k + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 0.9, 1)) end
	return ColorSequence.new(k)
end

local TOGGLE_SIZE = isMobile and 72 or 64
local toggle = mk("TextButton", { Name = "Toggle", AutoButtonColor = false, Text = "", BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = isMobile and Vector2.new(1, 0) or Vector2.new(0, 1), Position = isMobile and UDim2.new(1, -16, 0, 16) or UDim2.new(0, 190, 1, -24), Size = UDim2.fromOffset(TOGGLE_SIZE, TOGGLE_SIZE), ZIndex = 5, Visible = false }, gui)
corner(toggle, TOGGLE_SIZE / 2)
local toggleGrad = mk("UIGradient", { Rotation = 45, Color = ColorSequence.new(Color3.fromRGB(99, 102, 241), Color3.fromRGB(217, 70, 239)) }, toggle)
local ring = stroke(toggle, 0, WHITE, 3)
local ringGrad = mk("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, CYAN), ColorSequenceKeypoint.new(0.5, PINK), ColorSequenceKeypoint.new(1, CYAN) }) }, ring)
local toggleIcon = mk("TextLabel", { Name = "Icon", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "🎨", TextSize = isMobile and 36 or 32, ZIndex = 6 }, toggle)
Lib.juice(toggle)

local toggleRevealed = false
local function revealToggle(force)
	if toggleRevealed then return end
	if not UIs.ready and not force then UIs.wantReveal = true return end   -- 画面をまだ作っている途中: 作り終わってから出す (いちばん最後の行で出す)
	toggleRevealed = true
	local uiSc = toggle:FindFirstChildOfClass("UIScale")   -- Lib.juice が付けた拡大縮小
	toggle.BackgroundTransparency = 1
	ring.Transparency = 1
	toggleIcon.TextTransparency = 1
	if uiSc then uiSc.Scale = 0.3 end
	toggle.Visible = true
	Lib.tween(toggle, { BackgroundTransparency = 0 }, 0.8)
	Lib.tween(ring, { Transparency = 0 }, 0.8)
	Lib.tween(toggleIcon, { TextTransparency = 0 }, 0.8)
	if uiSc then
		TweenService:Create(uiSc, TweenInfo.new(0.9, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
	end
end
task.spawn(function()
	task.wait(9)
	while not toggleRevealed do
		local dead = false
		pcall(function() dead = coroutine.status(Lib.PACE.co) == "dead" end)
		if UIs.ready or dead then revealToggle(true) break end
		task.wait(1)
	end
end)
local function playCredit()
	local TextService = game:GetService("TextService")
	local EXP, QUINT, SINE, LINEAR = Enum.EasingStyle.Exponential, Enum.EasingStyle.Quint, Enum.EasingStyle.Sine, Enum.EasingStyle.Linear
	local OUT, IN, INOUT = Enum.EasingDirection.Out, Enum.EasingDirection.In, Enum.EasingDirection.InOut
	local function tw(o, t, props, style, dir)
		local x = TweenService:Create(o, TweenInfo.new(t, style or QUINT, dir or OUT), props)
		x:Play()
		return x
	end

	local cg = mk("ScreenGui", { Name = "PalletStudioCredit", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 2147483646, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, lp:WaitForChild("PlayerGui"))
	local creditY = isMobile and -110 or -28   -- スマホはジャンプボタンと重ならない高さ
	local MARGIN = 28
	local PH, EMB, FS = 56, 56, 22             -- ピルの高さ / 右端のエンブレム領域 / 文字サイズ
	local str = "make by aino"

	local widths, textW = {}, 0
	for i = 1, #str do
		local ch = str:sub(i, i)
		local w = 7
		if ch ~= " " then
			local ok, sz = pcall(function() return TextService:GetTextSize(ch, FS, Enum.Font.FredokaOne, Vector2.new(200, 30)) end)
			w = (ok and sz) and (math.ceil(sz.X) + 1) or 13
		end
		widths[i] = w
		textW = textW + w
	end
	local PW = 22 + textW + 4 + EMB

	local pill = mk("CanvasGroup", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 50, 1, creditY + 8), Size = UDim2.fromOffset(PH, PH), BackgroundTransparency = 1, GroupTransparency = 1, BorderSizePixel = 0 }, cg)
	corner(pill, PH / 2)
	local edge = stroke(pill, 0.15, WHITE, 1.6)
	local edgeGrad = mk("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, WHITE), ColorSequenceKeypoint.new(0.35, PINK), ColorSequenceKeypoint.new(0.7, CYAN), ColorSequenceKeypoint.new(1, WHITE) }) }, edge)
	local sc = mk("UIScale", { Scale = 0.7 }, pill)
	local bgf = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) }, pill)
	local bgGrad = mk("UIGradient", { Rotation = 20, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 27, 90)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(101, 31, 190)), ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 100, 180)) }) }, bgf)

	local emb = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -EMB / 2, 0.5, 0), Size = UDim2.fromOffset(38, 38), BackgroundColor3 = WHITE, BackgroundTransparency = 0.82, BorderSizePixel = 0 }, pill)
	corner(emb, 19)
	stroke(emb, 0.55, WHITE, 1)
	local star = mk("TextLabel", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "✦", TextSize = 24, FontFace = FONT, TextColor3 = WHITE, Rotation = -180 }, emb)
	mk("UIGradient", { Color = ColorSequence.new(PINK, CYAN), Rotation = 45 }, star)

	local holder = mk("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(EMB + 2), 0.5, 0), Size = UDim2.fromOffset(textW, 30) }, pill)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, holder)
	local letters = {}
	local nAino = 4   -- "aino" の4文字だけ色グラデーション
	for i = 1, #str do
		local ch = str:sub(i, i)
		local wrap = mk("Frame", { BackgroundTransparency = 1, LayoutOrder = i, Size = UDim2.fromOffset(widths[i], 30), ClipsDescendants = true }, holder)
		local lb = mk("TextLabel", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 30), Size = UDim2.fromScale(1, 1), Text = ch, TextSize = FS, FontFace = FONT, TextColor3 = SOFT, TextTransparency = 0.6 }, wrap)
		local k = i - (#str - nAino)
		if k >= 1 then
			lb.TextColor3 = WHITE
			mk("UIGradient", { Color = ColorSequence.new(PINK:Lerp(CYAN, (k - 1) / nAino), PINK:Lerp(CYAN, k / nAino)), Rotation = 0 }, lb)
		end
		letters[i] = lb
	end

	local shine = mk("Frame", { BackgroundColor3 = WHITE, BackgroundTransparency = 0.8, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(-0.2, 0, 0.5, 0), Size = UDim2.fromOffset(30, 110), Rotation = 20, ZIndex = 5 }, pill)
	mk("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, shine)
	local line = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(0, 0, 0, 3), ZIndex = 4 }, pill)
	mk("UIGradient", { Color = ColorSequence.new(PINK, CYAN) }, line)

	local function burst()
		local cx, cy = -(MARGIN + EMB / 2), creditY - PH / 2
		for i = 1, 8 do
			local ang = (i / 8) * math.pi * 2 + math.random() * 0.5
			local d = 26 + math.random() * 16
			local dot = mk("Frame", { BackgroundColor3 = (i % 2 == 0) and PINK or CYAN, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, cx, 1, cy), Size = UDim2.fromOffset(5, 5) }, cg)
			corner(dot, 3)
			tw(dot, 0.8, { Position = UDim2.new(1, cx + math.cos(ang) * d, 1, cy + math.sin(ang) * d), BackgroundTransparency = 1, Size = UDim2.fromOffset(1, 1) }, EXP, OUT)
			task.delay(0.9, function() dot:Destroy() end)
		end
	end

	tw(pill, 0.9, { Position = UDim2.new(1, -MARGIN, 1, creditY) }, EXP, OUT)
	tw(pill, 0.5, { GroupTransparency = 0 }, QUINT, OUT)
	tw(sc, 0.9, { Scale = 1 }, EXP, OUT)
	tw(star, 1.3, { Rotation = 0 }, EXP, OUT)
	TweenService:Create(edgeGrad, TweenInfo.new(2.4, LINEAR, IN, -1), { Rotation = 360 }):Play()
	TweenService:Create(bgGrad, TweenInfo.new(6, LINEAR, IN, -1), { Rotation = 380 }):Play()
	task.delay(0.35, burst)
	task.delay(0.55, function() tw(pill, 0.95, { Size = UDim2.fromOffset(PW, PH) }, QUINT, OUT) end)
	for i, lb in ipairs(letters) do
		task.delay(0.95 + i * 0.045, function()
			if lb.Parent then tw(lb, 0.7, { Position = UDim2.fromOffset(0, 0), TextTransparency = 0 }, EXP, OUT) end
		end)
	end
	task.delay(1.0, function()
		if line.Parent then tw(line, 2.2, { Size = UDim2.new(1, 0, 0, 3) }, LINEAR, OUT) end
	end)
	task.delay(1.7, function()
		if shine.Parent then tw(shine, 1.0, { Position = UDim2.new(1.2, 0, 0.5, 0) }, SINE, INOUT) end
	end)
	task.wait(3.4)

	for i = #letters, 1, -1 do
		local lb = letters[i]
		task.delay((#letters - i) * 0.02, function()
			if lb.Parent then tw(lb, 0.35, { Position = UDim2.fromOffset(0, -30), TextTransparency = 1 }, QUINT, IN) end
		end)
	end
	tw(line, 0.3, { BackgroundTransparency = 1 }, QUINT, OUT)
	task.wait(0.35)
	tw(pill, 0.55, { Size = UDim2.fromOffset(PH, PH) }, QUINT, INOUT)
	task.wait(0.45)
	tw(pill, 0.6, { Position = UDim2.new(1, 60, 1, creditY), GroupTransparency = 1 }, QUINT, IN)
	tw(sc, 0.6, { Scale = 0.75 }, QUINT, IN)
	task.wait(0.65)
	cg:Destroy()
end

task.spawn(function()
	local ok, err = pcall(playCredit)
	if not ok then warn("[PalletStudio] 起動演出でエラー: " .. tostring(err)) end
	revealToggle()
end)

local winAnchor, winPos
if not isMobile then
	winAnchor, winPos = Vector2.new(1, 0.5), UDim2.new(1, -24, 0.5, 0)
elseif LAY.NARROW then
	winAnchor, winPos = Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -8)
else
	winAnchor, winPos = Vector2.new(0, 0.5), UDim2.new(0, 8, 0.5, 0)
end
local win = mk("CanvasGroup", { Name = "Window", BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, Visible = false, AnchorPoint = winAnchor, Position = winPos, Size = UDim2.fromOffset(W, H) }, gui)
corner(win, 22)
local winStrokeGrad = mk("UIGradient", { Rotation = 90, Color = ColorSequence.new(WHITE, Color3.fromRGB(167, 139, 250)) }, stroke(win, 0.35, WHITE, 1.5))
local winScale = mk("UIScale", {}, win)
win.Active = true
mk("TextButton", { Name = "InputSink", AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0, Active = true }, win)

local bg = mk("Frame", { Name = "Bg", BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) }, win)
local bgGrad = mk("UIGradient", { Rotation = 35, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 27, 90)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(88, 28, 160)), ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 90, 160)) }) }, bg)
local blob1 = mk("Frame", { BackgroundColor3 = PINK, BackgroundTransparency = 0.78, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.9, 0.08), Size = UDim2.fromOffset(320, 320) }, bg)
corner(blob1, 160)
local blob2 = mk("Frame", { BackgroundColor3 = Color3.fromRGB(56, 189, 248), BackgroundTransparency = 0.8, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.06, 0.98), Size = UDim2.fromOffset(340, 340) }, bg)
corner(blob2, 170)
local blob3 = mk("Frame", { BackgroundColor3 = Color3.fromRGB(167, 139, 250), BackgroundTransparency = 0.86, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.55, 0.5), Size = UDim2.fromOffset(220, 220) }, bg)
corner(blob3, 110)
UIFX.init(mk("Frame", { Name = "Fx", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ClipsDescendants = true }, bg), W, H)
local blobTweens = {}
local blobEnabled = true     -- UI設定の「ふわふわ光」
local blobStyleOn = true     -- 背景スタイルが光を使うか
local function blobsOn(on)   -- on = ウィンドウが開いているか
	for _, t in ipairs(blobTweens) do t:Cancel() end
	blobTweens = {}
	local show = blobEnabled and blobStyleOn
	blob1.Visible, blob2.Visible, blob3.Visible = show, show, show
	if not on or not show then return end
	local function loop(b, to, t)
		local tw = TweenService:Create(b, TweenInfo.new(t, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = to })
		tw:Play()
		blobTweens[#blobTweens + 1] = tw
	end
	loop(blob1, UDim2.fromScale(0.74, 0.2), 7)
	loop(blob2, UDim2.fromScale(0.2, 0.82), 8)
	loop(blob3, UDim2.fromScale(0.4, 0.62), 9)
end

local topbar = mk("Frame", { Name = "TopBar", Active = true, Position = UDim2.fromOffset(LAY.MX, LAY.MX), Size = UDim2.fromOffset(W - LAY.MX * 2, LAY.TOP_H) }, win)
Lib.glass(topbar, 0.86, 16)
local title = text(topbar, "PALLET STUDIO", LAY.NARROW and 15 or 24, UDim2.fromOffset(16, LAY.NARROW and 12 or 5), UDim2.fromOffset(LAY.NARROW and 140 or 250, 30))
title.Visible = not LAY.SHORT
local titleGrad = mk("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, WHITE), ColorSequenceKeypoint.new(0.5, CYAN), ColorSequenceKeypoint.new(1, WHITE) }) }, title)
if not LAY.NARROW and not LAY.SHORT then
	text(topbar, "板をカスタマイズ", 12, UDim2.fromOffset(17, 33), UDim2.fromOffset(200, 16), nil, SOFT)
end
local closeBtn
local badge
do
	local TB = LAY.SHORT and 34 or (LAY.NARROW and 34 or 36)
	local x = -8
	local function topBtn(name, label, w, size)
		local b = mk("TextButton", { Name = name, AutoButtonColor = false, Text = label, TextSize = size or 14, FontFace = FONT, TextColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0.5, 0), Size = UDim2.fromOffset(w, TB) }, topbar)
		Lib.glass(b, 0.78, TB / 2)
		Lib.juice(b)
		x = x - w - 6
		return b
	end
	closeBtn = topBtn("Close", "✕", TB, 16)
	local compact = LAY.NARROW or LAY.SHORT
	UIs.top = {}
	if not LAY.NARROW then
		UIs.top.pv = topBtn("TopPreview", LAY.SHORT and "👁" or "👁 プレビュー", LAY.SHORT and TB or 114)
		UIs.top.pv.MouseButton1Click:Connect(function() if UIs.togglePreview then UIs.togglePreview() end end)
	end
	UIs.top.help = topBtn("TopHelp", compact and "❓" or "❓ ヘルプ", compact and TB or 96)
	UIs.top.help.MouseButton1Click:Connect(function() if UIs.openHelp then UIs.openHelp() end end)
	LAY.STRIP_W = W - LAY.MX * 2 - 6 + x   -- (横持ちスマホ: ページ一覧の帯の幅 = ヘルプボタンの左まで)
	badge = mk("TextLabel", { Name = "Badge", BackgroundTransparency = 0.7, BackgroundColor3 = WHITE, BorderSizePixel = 0, Text = "板を出してね", TextSize = LAY.NARROW and 12 or 14, FontFace = FONT, TextColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0.5, 0), Size = UDim2.fromOffset(LAY.NARROW and 92 or 132, 28), Visible = not LAY.SHORT }, topbar)
	corner(badge, 14)
	stroke(badge, 0.5, WHITE, 1)
end

local side
if LAY.SHORT then
	side = mk("ScrollingFrame", { Name = "Side", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollBarThickness = 2, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.5, ElasticBehavior = Enum.ElasticBehavior.Never, Position = UDim2.fromOffset(LAY.MX + 6, LAY.MX + 3), Size = UDim2.fromOffset(LAY.STRIP_W, LAY.TOP_H - 6) }, win)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, side)
	UIs.presetBtnSize = UDim2.fromOffset(112, 32)
	UIs.sideEnd = Vector2.new(100000, 0)
else
	side = mk("ScrollingFrame", { Name = "Side", ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.45, ElasticBehavior = Enum.ElasticBehavior.Never, Position = UDim2.fromOffset(LAY.MX, LAY.BODY_Y), Size = UDim2.fromOffset(SIDE_W, LAY.BODY_H) }, win)
	Lib.glass(side, 0.88, 16)
	local sp = LAY.NARROW and 4 or 8
	mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, sp), PaddingRight = UDim.new(0, sp) }, side)
	mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, side)
	UIs.sideEnd = Vector2.new(0, 100000)
end

local content = mk("Frame", { Name = "Content", Position = UDim2.fromOffset(LAY.BODY_X, LAY.BODY_Y), Size = UDim2.fromOffset(LAY.BODY_W, LAY.BODY_H) }, win)
Lib.glass(content, 0.9, 16)
LAY.SB_H = LAY.SHORT and 30 or (LAY.NARROW and 40 or 36)
UIs.pageHost = mk("Frame", { Name = "Pages", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, LAY.SB_H + 8), Size = UDim2.new(1, 0, 1, -(LAY.SB_H + 8)) }, content)

local bottom = mk("Frame", { Name = "Bottom", Position = UDim2.fromOffset(LAY.MX, H - LAY.MX - LAY.BOT_H), Size = UDim2.fromOffset(W - LAY.MX * 2, LAY.BOT_H) }, win)
Lib.glass(bottom, 0.85, 14)
local chipRow, emptyLbl, resetBtn, permBtn, saveBtn
do
	local L = LAY
	local BW = W - L.MX * 2
	local row1Y = L.NARROW and 24 or math.floor(L.BOT_H / 2)    -- 1段目の真ん中の高さ
	local actY = L.NARROW and 69 or row1Y                       -- ボタンの真ん中の高さ
	local chipW = BW - 16 - L.SAVE_W - 6                        -- 保存ボタンの場所は、いつも空けておく
	if not L.NARROW then chipW = chipW - (L.RESET_W + L.PERM_W + 12) end
	L.CHIP_W = chipW
	chipRow = mk("ScrollingFrame", { Name = "Chips", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 0, Position = UDim2.fromOffset(8, row1Y - L.CHIP_H / 2), Size = UDim2.fromOffset(chipW, L.CHIP_H) }, bottom)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, chipRow)
	emptyLbl = text(bottom, "板を出してね", 14, UDim2.fromOffset(14, row1Y - 10), UDim2.fromOffset(chipW, 20), Enum.TextXAlignment.Left, SOFT)
	local ts = L.NARROW and 15 or 14
	local function actBtn(name, label, w, rightX)
		local b = mk("TextButton", { Name = name, AutoButtonColor = false, Text = label, TextSize = ts, FontFace = FONT, TextColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, rightX, 0, actY), Size = UDim2.fromOffset(w, L.BTN_H) }, bottom)
		return b
	end
	resetBtn = actBtn("Reset", "↺ 元に戻す", L.RESET_W, -8)
	Lib.glass(resetBtn, 0.5, 12)
	resetBtn.BackgroundColor3 = Color3.fromRGB(244, 63, 94)
	Lib.juice(resetBtn)
	permBtn = actBtn("Perm", "📌 永久保存", L.PERM_W, -(8 + L.RESET_W + 6))
	Lib.glass(permBtn, 0.4, 12)
	permBtn.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
	Lib.juice(permBtn)
	saveBtn = mk("TextButton", { Name = "Save", AutoButtonColor = false, Text = "💾 保存", TextSize = ts, FontFace = FONT, TextColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromOffset(8 + chipW + 6 + L.SAVE_W, row1Y), Size = UDim2.fromOffset(0, L.BTN_H), Visible = false, ClipsDescendants = true, ZIndex = 4 }, bottom)
	Lib.glass(saveBtn, 0.1, 12)
	saveBtn.BackgroundColor3 = WHITE
	mk("UIGradient", { Rotation = 20, Color = ColorSequence.new(Color3.fromRGB(16, 185, 129), Color3.fromRGB(56, 189, 248)) }, saveBtn)
	Lib.juice(saveBtn)
end

local selected = nil
local uiSel = nil          -- UI(スライダー等)が今どの板用になっているか。変わったらUIだけ初期位置へ戻す
local chips = {}
local isOpen = false
local fitScale = 1
local fit   -- 開閉のところで定義する(UI設定ページからも呼ぶので先に宣言)
local homeInfo   -- ホームの表示を今の状態に更新する関数 (ホームページの所で定義。板の一覧が変わるたびに呼ぶ)
local gradLive = false   -- グラデーションを適用中か (色タブの設定を変えたら自動で付け直す)
UIs.all = false         -- 「操作を全部の板に同時に反映」(プリセットページのスイッチ。この画面だけの設定)
local dirty = {}
local resetters = {}   -- 板ごとに、UIを初期状態へ戻す関数のリスト
local function onResettable(fn) resetters[#resetters + 1] = fn end
local recipe = setmetatable({}, { __mode = "k" })   -- 板ごとの操作ログ
local permanentOps = nil                             -- 永久保存した設定 (これから出す板に自動で反映)
local flashUntil = 0
local saveShown = false
local highlight = mk("Highlight", { FillColor = ACCENT, FillTransparency = 0.88, OutlineColor = ACCENT, OutlineTransparency = 0, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Enabled = false }, gui)
Lib.onTheme(function(a) highlight.FillColor = a highlight.OutlineColor = a end)

local uiCfg = { alpha = 0, bgAlpha = 0, size = 1 }
local spinTw = {}                   -- リング/タイトルの回転アニメ (UI設定でON/OFF)
local spinOn = true
local applyAccent, applyStyle, resetUISettings   -- UI設定ページの中で定義する
local ACCENTS = {
	{ "ブルー", Color3.fromRGB(96, 165, 250), Color3.fromRGB(192, 132, 252) },
	{ "ピンク", Color3.fromRGB(244, 114, 182), Color3.fromRGB(251, 146, 60) },
	{ "グリーン", Color3.fromRGB(52, 211, 153), Color3.fromRGB(56, 189, 248) },
	{ "オレンジ", Color3.fromRGB(251, 146, 60), Color3.fromRGB(250, 204, 21) },
	{ "レッド", Color3.fromRGB(244, 63, 94), Color3.fromRGB(251, 146, 60) },
	{ "パープル", Color3.fromRGB(168, 85, 247), Color3.fromRGB(236, 72, 153) },
	{ "ゴールド", Color3.fromRGB(250, 204, 21), Color3.fromRGB(251, 146, 60) },
	{ "モノ", Color3.fromRGB(226, 232, 240), Color3.fromRGB(148, 163, 184) },
}
local STYLES = {
	{ name = "標準", icon = "🌌", fx = "none",
		bg = { Color3.fromRGB(30, 27, 90), Color3.fromRGB(88, 28, 160), Color3.fromRGB(12, 90, 160) },
		blobs = { { Color3.fromRGB(244, 114, 182), 0.78 }, { Color3.fromRGB(56, 189, 248), 0.8 }, { Color3.fromRGB(167, 139, 250), 0.86 } } },
	{ name = "宇宙", icon = "🪐", fx = "space",
		bg = { Color3.fromRGB(2, 3, 16), Color3.fromRGB(20, 10, 52), Color3.fromRGB(4, 22, 62) },
		blobs = { { Color3.fromRGB(120, 60, 220), 0.82 }, { Color3.fromRGB(40, 110, 230), 0.84 }, { Color3.fromRGB(220, 70, 170), 0.9 } } },
	{ name = "雪", icon = "❄️", fx = "snow",
		bg = { Color3.fromRGB(12, 30, 64), Color3.fromRGB(32, 72, 124), Color3.fromRGB(70, 128, 178) },
		blobs = { { Color3.fromRGB(200, 230, 255), 0.86 }, { Color3.fromRGB(150, 200, 255), 0.88 }, { Color3.fromRGB(255, 255, 255), 0.92 } } },
	{ name = "桜", icon = "🌸", fx = "sakura",
		bg = { Color3.fromRGB(58, 18, 60), Color3.fromRGB(132, 44, 108), Color3.fromRGB(214, 116, 156) },
		blobs = { { Color3.fromRGB(255, 183, 205), 0.8 }, { Color3.fromRGB(255, 140, 180), 0.84 }, { Color3.fromRGB(255, 220, 235), 0.88 } } },
	{ name = "雨", icon = "🌧️", fx = "rain",
		bg = { Color3.fromRGB(10, 16, 28), Color3.fromRGB(28, 42, 66), Color3.fromRGB(18, 30, 48) },
		blobs = { { Color3.fromRGB(90, 130, 190), 0.88 }, { Color3.fromRGB(60, 100, 160), 0.9 }, { Color3.fromRGB(120, 160, 210), 0.92 } } },
	{ name = "オーロラ", icon = "🌠", fx = "none",
		bg = { Color3.fromRGB(4, 16, 32), Color3.fromRGB(8, 44, 64), Color3.fromRGB(30, 20, 70) },
		blobs = { { Color3.fromRGB(52, 235, 160), 0.74 }, { Color3.fromRGB(56, 189, 248), 0.78 }, { Color3.fromRGB(168, 85, 247), 0.8 } } },
	{ name = "ホタル", icon = "✨", fx = "firefly",
		bg = { Color3.fromRGB(8, 20, 16), Color3.fromRGB(16, 44, 30), Color3.fromRGB(10, 30, 40) },
		blobs = { { Color3.fromRGB(190, 230, 90), 0.88 }, { Color3.fromRGB(80, 200, 140), 0.9 }, { Color3.fromRGB(230, 240, 140), 0.92 } } },
	{ name = "シンプル", icon = "▫️", fx = "none",
		bg = { Color3.fromRGB(24, 24, 34), Color3.fromRGB(34, 34, 48), Color3.fromRGB(24, 24, 34) },
		blobs = nil },
}
local curBg = STYLES[1].bg    -- 今の背景グラデ (スタイル切り替えのなめらかな補間用)
local bgFadeId = 0

local function setSave(v)
	if v == saveShown then return end
	saveShown = v
	if v then
		saveBtn.Visible = true
		saveBtn.Size = UDim2.fromOffset(0, LAY.BTN_H)
		Lib.tween(saveBtn, { Size = UDim2.fromOffset(LAY.SAVE_W, LAY.BTN_H) }, 0.5)
	else
		local t = Lib.tween(saveBtn, { Size = UDim2.fromOffset(0, LAY.BTN_H) }, 0.3)
		t.Completed:Connect(function()
			if not saveShown then saveBtn.Visible = false end
		end)
	end
end

local slotOf = setmetatable({}, { __mode = "k" })
local seenMap = {}
local function targetModel()
	local pm = UIs.pv.model
	if pm then return pm.Parent and pm or nil end
	return selected and seenMap[selected] or nil
end

local function myFolder()
	return workspace:FindFirstChild(toyFolderName())
end

local function isMyBoard(m)
	if m.Name ~= "PalletLightBrown" or not m:IsA("Model") then return false end
	local f = myFolder()
	return f ~= nil and m.Parent == f
end

local function myPallets()
	local list = {}
	local f = myFolder()
	if f then
		for _, m in ipairs(f:GetChildren()) do
			if m.Name == "PalletLightBrown" and m:IsA("Model") then
				list[#list + 1] = m
			end
		end
	end
	local used = {}
	for _, m in ipairs(list) do
		local n = slotOf[m]
		if n then used[n] = true end
	end
	for _, m in ipairs(list) do
		if not slotOf[m] then
			local n = 1
			while used[n] do n = n + 1 end
			slotOf[m] = n
			used[n] = true
		end
	end
	table.sort(list, function(a, b) return slotOf[a] < slotOf[b] end)
	return list
end

local function selVisuals()
	local selModel = selected and seenMap[selected] or nil
	local show = isOpen and selModel ~= nil and (dirty[selected] == true or os.clock() < flashUntil)
	highlight.Adornee = selModel
	highlight.Enabled = show
	setSave(isOpen and selModel ~= nil and dirty[selected] == true)
	badge.Text = (UIs.all and selected and not UIs.pv.model) and "全部の板" or (selected and ("選択中: 板" .. selected) or "板を出してね")
end

local refresh
local function makeChip(i)
	local b = mk("TextButton", { Name = "Chip" .. i, AutoButtonColor = false, Text = "板" .. i, TextSize = 15, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = i, Size = UDim2.fromOffset(LAY.NARROW and 64 or 70, LAY.CHIP_H - 4) }, chipRow)
	Lib.glass(b, 0.85, 14)
	Lib.juice(b)
	b.MouseButton1Click:Connect(function()
		selected = i
		flashUntil = os.clock() + 1.2   -- どの板か分かるように一瞬だけ枠を出す
		task.delay(1.25, selVisuals)
		refresh()
	end)
	chips[i] = { btn = b }
end

refresh = function()
	local list = myPallets()
	local seen = {}
	for _, m in ipairs(list) do
		local i = slotOf[m]
		seen[i] = m
		if chips[i] and chips[i].model ~= m then dirty[i] = nil end
		if not chips[i] then makeChip(i) end
		chips[i].model = m
	end
	for i, c in pairs(chips) do
		if not seen[i] then
			c.btn:Destroy()
			chips[i] = nil
			dirty[i] = nil
		end
	end
	if selected and not seen[selected] then selected = nil end
	if not selected and #list > 0 then selected = slotOf[list[#list]] end
	seenMap = seen
	if selected ~= uiSel then
		uiSel = selected
		if not UIs.pv.model then   -- (プレビュー中は、画面の表示はプレビューの板のものなので、そのまま)
			for _, fn in ipairs(resetters) do pcall(fn) end
		end
	end
	for i, c in pairs(chips) do
		local active = (i == selected)
		if c.active ~= active then
			c.active = active
			Lib.tween(c.btn, { BackgroundColor3 = active and Lib.ACCENT or WHITE, BackgroundTransparency = active and 0.1 or 0.85 }, 0.25)
		end
	end
	emptyLbl.Visible = (#list == 0)
	selVisuals()
	if homeInfo then pcall(homeInfo) end
end

local lastSend = 0
local function doApply(model, kind, value, quiet)
	if model == UIs.pv.model then   -- プレビューの板は、この画面の中だけで反映する
		local ok, res = pcall(applySkin, model, kind, value)
		if UIs.pv.changed then pcall(UIs.pv.changed) end
		if ok and type(res) == "string" and not quiet then Lib.notif(gui, res, 1.2) end
		return
	end
	task.spawn(function()
		local ok, res = pcall(applySkin, model, kind, value)
		local msg = ok and res or "エラーが発生しました"
		if msg and not quiet then Lib.notif(gui, msg, 1.6) end
	end)
end

local function updatePerm()
	permBtn.Text = permanentOps and "📌 永久保存中" or "📌 永久保存"
	Lib.tween(permBtn, { BackgroundColor3 = permanentOps and Color3.fromRGB(16, 185, 129) or Color3.fromRGB(99, 102, 241) }, 0.3)
end

local function record(model, kind, value)
	if kind == "Reset" then
		recipe[model] = nil   -- (永久保存は「📌 永久保存」ボタンをもう一度押した時だけ解除する)
		return
	end
	local r = recipe[model] or {}
	local slot = nil
	if kind == "Preset" then slot = (type(value) == "table" and value.part) or "all" end
	for k = #r, 1, -1 do
		if r[k][1] == kind then
			if slot == nil then
				table.remove(r, k)
			else
				local ov = r[k][2]
				local oslot = (type(ov) == "table" and ov.part) or "all"
				if slot == "all" or oslot == slot then table.remove(r, k) end
			end
		end
	end
	r[#r + 1] = { kind, value }
	recipe[model] = r
end

local function noteKind(kind, value)
	if UIs.onKind then pcall(UIs.onKind, kind, value) end   -- 「選んだボタンの印」を、いまの状態に合わせる
	local fxOnly = (kind == "Preset" and type(value) == "table" and value.part == "fx")   -- 「光と効果だけ」のプリセットは、色や素材にさわらない
	if not fxOnly and (kind == "Color" or kind == "HSV" or kind == "RGB" or kind == "Look" or kind == "Preset" or kind == "GradientClear" or kind == "Reset" or (kind == "Rainbow" and value == true)) then
		gradLive = false   -- サーバー側でグラデーションが外れる操作
		if UIs.refHint then UIs.refHint() end
	end
	if UIs.rbT and not fxOnly and (kind == "Color" or kind == "HSV" or kind == "RGB" or kind == "Look" or kind == "Preset" or kind == "Gradient") then
		UIs.rbT:set(false)   -- サーバー側でレインボーが止まるので、スイッチの表示も合わせる
	end
end
local function send(kind, value, quiet)
	local idx = selected
	local model = targetModel()
	if not model or not model.Parent then
		Lib.notif(gui, "板を選んでください", 1.8)
		return
	end
	if not UIs.pv.model then dirty[idx] = (kind ~= "Reset") or nil end
	noteKind(kind, value)
	record(model, kind, value)
	selVisuals()
	doApply(model, kind, value, quiet)
	if UIs.all and not UIs.pv.model and kind ~= "Reset" then   -- 「全部の板に同時に反映」: ほかの板にも同じ操作を送る
		for i2, m2 in pairs(seenMap) do
			if m2 ~= model and m2.Parent then
				record(m2, kind, value)
				dirty[i2] = true
				doApply(m2, kind, value, true)
			end
		end
	end
end
local function sendMany(model, ops, quiet)
	for _, op in ipairs(ops) do record(model, op[1], op[2]) end
	for i = 1, #ops, 50 do
		local chunk = {}
		for k = i, math.min(i + 49, #ops) do chunk[#chunk + 1] = { ops[k][1], ops[k][2] } end
		doApply(model, "Batch", chunk, quiet)
	end
end
local function sendThrottled(kind, value, released)
	local now = os.clock()
	if released or now - lastSend > 0.1 then
		lastSend = now
		send(kind, value, not released)
	end
end

local function newPage()
	local p = mk("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.4, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0), Size = UDim2.fromScale(1, 1), Visible = false }, UIs.pageHost)
	mk("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }, p)
	return p
end
local function grid(row, cw, ch, px, py)
	mk("UIGridLayout", { CellSize = UDim2.fromOffset(cw, ch), CellPadding = UDim2.fromOffset(px, py), SortOrder = Enum.SortOrder.LayoutOrder }, row)
	UIs.gridInfo[row] = { cw = cw, ch = ch, px = px, py = py }   -- (検索で数がへった時に、行の高さを合わせなおすのに使う)
end
local function gridHeight(n, per, ch, py)
	local rows = math.ceil(n / per)
	return rows * ch + (rows - 1) * py
end

local function markGroup(style)
	local g = { btns = {}, sel = 0 }
	function g.add(b)
		local sw = (style == "swatch")
		mk("TextLabel", {
			Name = "Check", BackgroundTransparency = 1, Text = "✔", TextSize = sw and 18 or 15, FontFace = FONT, TextColor3 = WHITE, TextTransparency = 1,
			TextStrokeTransparency = 1, TextStrokeColor3 = Color3.new(0, 0, 0), AnchorPoint = sw and Vector2.new(0.5, 0.5) or Vector2.new(1, 0),
			Position = sw and UDim2.fromScale(0.5, 0.5) or UDim2.new(1, -6, 0, 3), Size = UDim2.fromOffset(20, 20), ZIndex = 5,
		}, b)
		g.btns[#g.btns + 1] = b
		return #g.btns
	end
	local shown = {}   -- ボタンごとの「いま光っているか」。最初は不明 (1回目は全部そろえる)。2回目からは、変わったボタンだけ動かす (数十個を毎回動かさない)
	function g.mark(i)
		g.sel = i
		for j, b in ipairs(g.btns) do
			local on = (j == i)
			if shown[b] ~= on then
				shown[b] = on
				local stk = b:FindFirstChildOfClass("UIStroke")
				local ck = b:FindFirstChild("Check")
				if style == "swatch" then
					if stk then Lib.tween(stk, { Thickness = on and 3.5 or 1.5, Transparency = on and 0 or 0.3 }, 0.2) end
				else
					Lib.tween(b, { BackgroundColor3 = on and Lib.ACCENT or WHITE, BackgroundTransparency = on and 0.2 or 0.84 }, 0.2)
					if stk then Lib.tween(stk, { Thickness = on and 2.5 or 1, Transparency = on and 0 or 0.58, Color = on and WHITE or Lib.GRAY }, 0.2) end
				end
				if ck then Lib.tween(ck, { TextTransparency = on and 0 or 1, TextStrokeTransparency = (on and style == "swatch") and 0.35 or 1 }, 0.2) end
			end
		end
	end
	function g.click(i, onPick, onRelease)
		if g.sel == i and onRelease then
			g.mark(0)
			onRelease(i)
		else
			g.mark(i)
			onPick(i)
		end
	end
	if style ~= "swatch" then
		Lib.onTheme(function(a) local b = g.btns[g.sel] if b then b.BackgroundColor3 = a end end)
	end
	return g
end

local function chipsGrid(e, labels, perRow, onPick, initial, rel)
	local btns, sel = {}, initial
	local shown = {}   -- ボタンごとの「いま光っているか」。変わったボタンだけ動かす
	local function mark(i)
		sel = i
		for j, b in ipairs(btns) do
			local active = (j == i)
			if shown[b] ~= active then
				shown[b] = active
				Lib.tween(b, { BackgroundColor3 = active and Lib.ACCENT or WHITE, BackgroundTransparency = active and 0.15 or 0.88 }, 0.2)
			end
		end
	end
	local n = #labels
	local gap, ts = 6, (LAY.NARROW and 13 or 14)
	local longest = 0
	for _, l in ipairs(labels) do longest = math.max(longest, Lib.textW(l, ts)) end
	perRow = math.max(1, math.min(perRow, n, math.floor((LAY.PAGE_W + gap) / (longest + 20 + gap))))
	perRow = math.ceil(n / math.ceil(n / perRow))   -- 行ごとの数をそろえる (4つを 3+1 でなく 2+2 に)
	local rowH = LAY.NARROW and 40 or 34
	local i = 0
	for _ = 1, math.ceil(n / perRow) do
		local r = e:row(rowH)
		mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }, r)
		for _ = 1, math.min(perRow, n - i) do
			i = i + 1
			local k = i
			local b = mk("TextButton", { AutoButtonColor = false, Text = labels[k], TextSize = ts, FontFace = FONT, TextColor3 = WHITE, TextWrapped = true, LayoutOrder = k, Size = UDim2.new(1 / perRow, -gap * (perRow - 1) / perRow, 1, 0) }, r)
			Lib.glass(b, 0.88, 10)
			Lib.juice(b)
			b.MouseButton1Click:Connect(function()
				if rel ~= nil and sel == k and k ~= rel then   -- 光っているボタンをもう一度 = 解除 (初期に戻す)
					mark(rel)
					onPick(rel, true)
				else
					mark(k)
					onPick(k)
				end
			end)
			btns[k] = b
		end
	end
	mark(initial)
	Lib.onTheme(function(a) if btns[sel] then btns[sel].BackgroundColor3 = a end end)
	return mark
end
local function chipsFlow(e, labels, onPick, initial, rel, isFilter)   -- isFilter = 分類のしぼりこみ用 (検索中も、のこす)
	local btns, sel = {}, initial
	local shown = {}
	local function mark(i)
		sel = i
		for j, b in ipairs(btns) do
			local active = (j == i)
			if shown[b] ~= active then
				shown[b] = active
				Lib.tween(b, { BackgroundColor3 = active and Lib.ACCENT or WHITE, BackgroundTransparency = active and 0.15 or 0.88 }, 0.2)
			end
		end
	end
	local r = e:row(0)
	r.AutomaticSize = Enum.AutomaticSize.Y
	Lib.meta[r] = { k = isFilter and "filter" or "flow" }   -- (検索: 分類のしぼりこみは、のこす / ふつうの選びボタンは、1つずつ出し入れする)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, r)
	for k, label in ipairs(labels) do
		local b = mk("TextButton", { AutoButtonColor = false, Text = label, TextSize = LAY.NARROW and 13 or 14, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = k, Size = UDim2.fromOffset(0, LAY.NARROW and 36 or 32), AutomaticSize = Enum.AutomaticSize.X }, r)
		Lib.glass(b, 0.88, 12)
		mk("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, b)
		Lib.juice(b)
		b.MouseButton1Click:Connect(function()
			if rel ~= nil and sel == k and k ~= rel then
				mark(rel)
				onPick(rel, true)
			else
				mark(k)
				onPick(k)
			end
		end)
		btns[k] = b
	end
	mark(initial)
	Lib.onTheme(function(a) if btns[sel] then btns[sel].BackgroundColor3 = a end end)
	return mark
end
local function chipsRow(e, labels, onPick, initial, rel)
	return chipsGrid(e, labels, #labels, onPick, initial, rel)
end
local function syncUI(ops)
	for _, op in ipairs(ops) do
		local f = UIs.set[op[1]]
		if f then pcall(f, op[2]) end
	end
end
local function sendBatch(ops)
	local idx = selected
	local model = targetModel()
	if not model or not model.Parent then
		Lib.notif(gui, "板を選んでください", 1.8)
		return false
	end
	if not UIs.pv.model then dirty[idx] = true end
	for _, op in ipairs(ops) do noteKind(op[1], op[2]) end
	sendMany(model, ops, true)
	if UIs.all and not UIs.pv.model then   -- 「全部の板に同時に反映」
		local noReset = true
		for _, op in ipairs(ops) do
			if op[1] == "Reset" then noReset = false end
		end
		if noReset then
			for i2, m2 in pairs(seenMap) do
				if m2 ~= model and m2.Parent then
					sendMany(m2, ops, true)
					dirty[i2] = true
				end
			end
		end
	end
	syncUI(ops)
	selVisuals()
	return true
end
UIs.replay = function(kinds, pred)   -- pred(op) を渡すと、その種類のうち pred が true のものだけを外す
	local model = targetModel()
	if not model or not model.Parent then
		Lib.notif(gui, "板を選んでください", 1.8)
		return false
	end
	local keep = {}
	for _, op in ipairs(recipe[model] or {}) do
		if not (kinds[op[1]] and (not pred or pred(op))) then keep[#keep + 1] = { op[1], op[2] } end
	end
	for _, fn in ipairs(resetters) do pcall(fn) end   -- 画面の表示も、いったん初期へ (残った操作のぶんは、下で合わせ直す)
	local ops = { { "Reset" } }
	for _, op in ipairs(keep) do ops[#ops + 1] = op end
	local okSend = sendBatch(ops)
	if okSend and UIs.all and not UIs.pv.model then   -- 「全部の板に同時に反映」中は、ほかの板も同じ操作を外して作りなおす
		for i2, m2 in pairs(seenMap) do
			if m2 ~= model and m2.Parent then
				local ops2 = { { "Reset" } }
				for _, op in ipairs(recipe[m2] or {}) do
					if not (kinds[op[1]] and (not pred or pred(op))) then ops2[#ops2 + 1] = { op[1], op[2] } end
				end
				sendMany(m2, ops2, true)
				dirty[i2] = true
			end
		end
	end
	return okSend
end

UIs.lazy = {}                            -- ページ番号 -> そのページを初めて開いた時にする作業 (カードを少しずつ作る)
UIs.fav = { mat = {}, preset = {} }      -- お気に入り { id = true }。この画面だけのもの (保存はしない)
UIs.recent = { mat = {}, preset = {} }   -- 最近つかった { id, ... } (新しい順)
UIs.touchRecent = function(kind, id)
	local list = UIs.recent[kind]
	for i = #list, 1, -1 do
		if list[i] == id then table.remove(list, i) end
	end
	table.insert(list, 1, id)
	while #list > 14 do table.remove(list) end
end
UIs.addLazy = function(page, job)
	UIs.lazy[page] = UIs.lazy[page] or {}
	table.insert(UIs.lazy[page], job)
end
UIs.lazyBusy = {}   -- いま少しずつ作っている最中のページ (page = true)
UIs.runLazy = function(page)
	local jobs = UIs.lazy[page]
	if not jobs then return end
	UIs.lazy[page] = nil
	UIs.lazyBusy[page] = true
	task.spawn(function()
		for _, job in ipairs(jobs) do
			local ok, err = pcall(job)
			if not ok then warn("[PalletStudio] page build", err) end
		end
		UIs.lazyBusy[page] = nil
		if UIs.lazyDone then pcall(UIs.lazyDone, page) end   -- 作り終わった (検索中なら、できた部品にも検索をかける)
	end)
end
UIs.vis = function(b, why, ok)
	local h = UIs.hid[b]
	if ok then
		if h and h[why] then
			h[why] = nil
			if next(h) == nil then UIs.hid[b] = nil end
		end
	else
		if not h then
			h = {}
			UIs.hid[b] = h
		end
		h[why] = true
	end
	local want = (UIs.hid[b] == nil)
	if b.Visible ~= want then b.Visible = want end
end
UIs.gridKid = { TextButton = true, Frame = true, TextLabel = true, ImageButton = true, ImageLabel = true }
UIs.reflow = function(row)
	local gi = UIs.gridInfo[row]
	if not gi then return end
	local total, shown = 0, 0
	for _, c in ipairs(row:GetChildren()) do
		if UIs.gridKid[c.ClassName] then
			total = total + 1
			if c.Visible then shown = shown + 1 end
		end
	end
	if total == 0 then return end
	local cols = math.max(1, math.floor((LAY.PAGE_W + gi.px) / (gi.cw + gi.px)))
	local rows = math.ceil(shown / cols)
	row.Size = UDim2.new(1, 0, 0, shown > 0 and (rows * gi.ch + (rows - 1) * gi.py) or 0)
	UIs.vis(row, "grid", shown > 0)
end
UIs.words = function(str)
	local out = {}
	for w in string.gmatch(str, "%S+") do out[#out + 1] = w end
	return out
end
UIs.base = setmetatable({}, { __mode = "k" })
UIs.sortKey = setmetatable({}, { __mode = "k" })
UIs.setOrder = function(b, want)
	if want ~= nil then UIs.base[b] = want end
	local eff = UIs.sortKey[b] or UIs.base[b]
	if eff ~= nil and b.LayoutOrder ~= eff then b.LayoutOrder = eff end
end
UIs.slice = function(n, per, build)
	local i = 1
	while i <= n do
		for _ = 1, per do
			if i > n then break end
			local ok, err = pcall(build, i)
			if not ok then warn("[PalletStudio] build", err) end
			i = i + 1
		end
		task.wait()
	end
end
UIs.lazyMarks = function()
	local g = { btns = {}, sel = 0, shown = {} }
	local function paint(b, on, anim)
		local stk = b:FindFirstChildOfClass("UIStroke")
		local ck = b:FindFirstChild("Check")
		if on and not ck then
			ck = mk("TextLabel", {
				Name = "Check", BackgroundTransparency = 1, Text = "✔", TextSize = 15, FontFace = FONT, TextColor3 = WHITE, TextTransparency = 1,
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 3), Size = UDim2.fromOffset(20, 20), ZIndex = 5,
			}, b)
		end
		local bp = { BackgroundColor3 = on and Lib.ACCENT or WHITE, BackgroundTransparency = on and 0.2 or 0.84 }
		local sp = { Thickness = on and 2.5 or 1, Transparency = on and 0 or 0.58, Color = on and WHITE or Lib.GRAY }
		if anim then
			Lib.tween(b, bp, 0.2)
			if stk then Lib.tween(stk, sp, 0.2) end
			if ck then Lib.tween(ck, { TextTransparency = on and 0 or 1 }, 0.2) end
		else
			b.BackgroundColor3, b.BackgroundTransparency = bp.BackgroundColor3, bp.BackgroundTransparency
			if stk then stk.Thickness, stk.Transparency, stk.Color = sp.Thickness, sp.Transparency, sp.Color end
			if ck then ck.TextTransparency = on and 0 or 1 end
		end
	end
	function g.add(i, b)
		g.btns[i] = b
		if g.sel == i then
			g.shown[b] = true
			paint(b, true, false)
		else
			g.shown[b] = false
		end
	end
	function g.mark(i)
		local old = g.sel
		g.sel = i
		for _, j in ipairs({ old, i }) do
			local b = g.btns[j]
			if b then
				local on = (j == i)
				if g.shown[b] ~= on then
					g.shown[b] = on
					paint(b, on, true)
				end
			end
		end
	end
	Lib.onTheme(function(a) local b = g.btns[g.sel] if b then b.BackgroundColor3 = a end end)
	return g
end
UIs.card = function(parent, order, ch, label, c1, c2, tile)
	local b = mk("TextButton", { AutoButtonColor = false, Text = "", LayoutOrder = order, BackgroundColor3 = WHITE, BackgroundTransparency = 0.84, BorderSizePixel = 0 }, parent)
	corner(b, 12)
	stroke(b, 0.64)
	local slim = LAY.NARROW and not tile
	local sw = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = UDim2.fromOffset(6, 6),
		Size = slim and UDim2.new(1, -12, 0, 26) or (tile and UDim2.new(1, -12, 0, 44) or UDim2.fromOffset(ch - 12, ch - 12)) }, b)
	corner(sw, 9)
	mk("UIGradient", { Rotation = (tile or slim) and 25 or 35, Color = ColorSequence.new(c1, c2) }, sw)
	if slim then
		local lbl = text(b, label, 12, UDim2.fromOffset(4, 35), UDim2.new(1, -8, 0, 32), Enum.TextXAlignment.Center)
		lbl.TextWrapped = true
	elseif tile then
		text(b, label, LAY.NARROW and 12 or 14, UDim2.fromOffset(0, 54), UDim2.new(1, 0, 0, 24), Enum.TextXAlignment.Center)
	else
		local ts = LAY.NARROW and 12 or 14
		local gl = parent:FindFirstChildOfClass("UIGridLayout")
		local room = (gl and gl.CellSize.X.Offset or 0) - (ch + 2) - 4
		if room > 0 then
			local need = Lib.textW(label, ts)
			if need > room then ts = math.max(11, math.floor(ts * room / need)) end
		end
		local lbl = text(b, label, ts, UDim2.fromOffset(ch, 0), UDim2.new(1, -(ch + 2), 1, 0), Enum.TextXAlignment.Left)
		lbl.TextWrapped = true
	end
	return b
end
UIs.searchBox = function(e, placeholder, onChange)
	local r = e:row(isMobile and 42 or 38)
	Lib.glass(r, 0.85, 12)
	do
		local avail = LAY.PAGE_W - 54 - 6
		local ts = isMobile and 14 or 15
		local head, list = string.match(placeholder, "^(.-)%((例: .*)%)$")
		if head and Lib.textW(placeholder, ts) > avail then
			head = string.match(head, "^(.-)%s*$")
			local items = {}
			for it in string.gmatch(list, "[^/]+") do items[#items + 1] = string.match(it, "^%s*(.-)%s*$") end
			placeholder = head .. " (" .. table.remove(items, 1) .. ")"   -- 「例: 金」の部分だけ残す
			for _, it in ipairs(items) do
				local try = string.sub(placeholder, 1, -2) .. " / " .. it .. ")"
				if Lib.textW(try, ts) > avail then break end
				placeholder = try
			end
			if Lib.textW(placeholder, ts) > avail then placeholder = head end
		end
	end
	local box = mk("TextBox", {
		Text = "", PlaceholderText = placeholder, PlaceholderColor3 = Color3.fromRGB(190, 185, 225), ClearTextOnFocus = false, TextColor3 = WHITE,
		TextSize = isMobile and 14 or 15, FontFace = FONT, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
		Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -54, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd,
	}, r)
	local x = mk("TextButton", { AutoButtonColor = false, Text = "✕", TextSize = 16, FontFace = FONT, TextColor3 = WHITE, BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(36, 30) }, r)
	box:GetPropertyChangedSignal("Text"):Connect(function() onChange(string.lower(box.Text)) end)
	x.MouseButton1Click:Connect(function() box.Text = "" end)
	return box
end
UIs.btnRow = function(e, defs)
	local n, gap = #defs, 6
	local ts = LAY.NARROW and 13 or 14
	local avail = LAY.PAGE_W - gap * (n - 1)
	local want, sum = {}, 0
	for i, d in ipairs(defs) do
		want[i] = Lib.textW(d[1], ts) + 28
		sum = sum + want[i]
	end
	local share, tot = {}, 0
	for i = 1, n do
		share[i] = (sum <= avail) and 1 or math.max(want[i] / sum * n, 0.7)
		tot = tot + share[i]
	end
	local lines = 1
	for i, d in ipairs(defs) do
		share[i] = share[i] / tot
		lines = math.max(lines, Lib.estLines(d[1], ts * 1.12, share[i] * avail - 14))   -- (少し多めに見る)
	end
	local function rowH(l) return l > 1 and math.ceil(ts * 1.3 * l + 14) or (isMobile and 42 or 38) end
	local function makeBtn(i, d, parent, size)
		local b = mk("TextButton", { AutoButtonColor = false, Text = d[1], TextSize = ts, FontFace = FONT, TextColor3 = WHITE, TextWrapped = true,
			LayoutOrder = i, Size = size }, parent)
		Lib.glass(b, 0.8, 12)
		if d[3] then
			b.BackgroundColor3 = d[3]
			b.BackgroundTransparency = 0.4
		end
		Lib.juice(b)
		b.MouseButton1Click:Connect(function() pcall(d[2], b) end)
		return b
	end
	local btns = {}
	if n > 1 and lines > 2 then
		for i, d in ipairs(defs) do
			local r = e:row(rowH(Lib.estLines(d[1], ts * 1.12, LAY.PAGE_W - 14)))
			btns[i] = makeBtn(i, d, r, UDim2.fromScale(1, 1))
		end
	else
		local r = e:row(rowH(lines))
		mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }, r)
		for i, d in ipairs(defs) do
			btns[i] = makeBtn(i, d, r, UDim2.new(share[i], -gap * (n - 1) * share[i], 1, 0))
		end
	end
	return btns
end
UIs.swatches = function(e, colors, onPick, onRelease)
	local cols = LAY.NARROW and 5 or 10
	local SH = LAY.NARROW and 38 or 34
	local row = e:row(gridHeight(#colors, cols, SH, 8))
	grid(row, LAY.cw(cols, 8), SH, 8, 8)
	local grp = markGroup("swatch")
	for i, c in ipairs(colors) do
		local b = mk("TextButton", { AutoButtonColor = false, BorderSizePixel = 0, Text = "", BackgroundColor3 = c[1], LayoutOrder = i }, row)
		corner(b, 11)
		stroke(b, 0.3, WHITE, 1.5)
		Lib.juice(b)
		if type(c[2]) == "string" then Lib.meta[b] = { k = "card", t = UIs.words(c[2] .. " 色") } end   -- (色の名前で、検索できるように)
		grp.add(b)
		b.MouseButton1Click:Connect(function()
			grp.click(i, function() grp.mark(i) onPick(i) end, onRelease)
		end)
	end
	return grp
end
UIs.infoRow = function(e, h, initial)
	local lbl = e:info(initial or "", math.min(h or 0, LAY.NARROW and 60 or 44))
	return function(t) lbl.Text = t end
end

local pages = {}
for i = 1, 13 do pages[i] = newPage() end   -- 1〜6 各タブ / 7〜9・13 その他の中 / 10 ホーム / 11 背景 / 12 シェーダー(草)
for _, k in ipairs({ 7, 8, 9, 13 }) do
	pages[k].Position = UDim2.fromOffset(0, 46)
	pages[k].Size = UDim2.new(1, 0, 1, -46)
end

do
	local e = Lib.element(pages[1])
	do   -- 単色の部分 (ここのローカル変数はここで終わり)
		e:title("カラー")
		local colors = {
			{239, 68, 68}, {249, 115, 22}, {250, 204, 21}, {132, 204, 22}, {52, 211, 153}, {20, 184, 166}, {56, 189, 248}, {59, 130, 246},
			{129, 140, 248}, {168, 85, 247}, {236, 72, 153}, {244, 63, 94}, {120, 72, 40}, {244, 245, 248}, {120, 126, 140}, {20, 22, 28},
			{255, 183, 205}, {253, 224, 71}, {190, 242, 100}, {110, 231, 183}, {147, 197, 253}, {196, 181, 253}, {251, 146, 60}, {148, 163, 184},
		}
		local colCols = LAY.swCols
		local row = e:row(gridHeight(#colors, colCols, 34, 8))
		grid(row, LAY.cw(colCols), 34, 8, 8)
		local swGrp, swCols = markGroup("swatch"), {}
		UIs.mk.swatch = swGrp.mark
		local colorNames = {   -- (検索で見つけるための、色の名前)
			"赤 レッド", "オレンジ だいだい", "黄色 イエロー", "黄緑 ライム", "緑 エメラルド グリーン", "青緑 ティール ターコイズ", "水色 スカイブルー", "青 ブルー",
			"藍色 インディゴ", "紫 パープル", "ピンク", "ローズ 赤ピンク", "茶色 ブラウン", "白 ホワイト", "灰色 グレー", "黒 ブラック",
			"うすいピンク さくら", "うすい黄色 クリーム", "ライム 明るい黄緑", "ミント 明るい緑", "うすい青 ベビーブルー", "ラベンダー うすい紫", "橙 あかるいオレンジ", "スレート 青みのある灰色",
		}
		for i, c in ipairs(colors) do
			local col = Color3.fromRGB(c[1], c[2], c[3])
			swCols[i] = col
			local s = mk("TextButton", { AutoButtonColor = false, BorderSizePixel = 0, Text = "", BackgroundColor3 = col, LayoutOrder = i }, row)
			corner(s, 11)
			stroke(s, 0.3, WHITE, 1.5)
			Lib.juice(s)
			Lib.meta[s] = { k = "card", t = UIs.words((colorNames[i] or "") .. " 色") }
			swGrp.add(s)
			s.MouseButton1Click:Connect(function()
				swGrp.click(i, function() send("Color", col) swGrp.mark(i) end, function()
					UIs.replay({ Color = true })
				end)
			end)
		end
		UIs.set.Color = function(c)   -- 色が決まった時 (まとめて送った時も) 同じ色のボタンに印をつける。なければ印を消す
			local hit = 0
			if typeof(c) == "Color3" then
				for i, x in ipairs(swCols) do
					if math.abs(x.R - c.R) + math.abs(x.G - c.G) + math.abs(x.B - c.B) < 0.004 then hit = i break end
				end
			end
			swGrp.mark(hit)
		end
		onResettable(function() swGrp.mark(0) end)
		e:title("色を調整 (HSV)")
		local hsv = { 0.58, 0.7, 1 }
		local hsvDefault = { hsv[1], hsv[2], hsv[3] }
		local hS = e:slider("色相", 0, 1, function(v, r) hsv[1] = v sendThrottled("HSV", { hsv[1], hsv[2], hsv[3] }, r) end, hsv[1], nil, nil, hueSeq())
		local sS = e:slider("彩度", 0, 1, function(v, r) hsv[2] = v sendThrottled("HSV", { hsv[1], hsv[2], hsv[3] }, r) end, hsv[2], WHITE, Color3.fromRGB(99, 102, 241))
		local vS = e:slider("明度", 0, 1, function(v, r) hsv[3] = v sendThrottled("HSV", { hsv[1], hsv[2], hsv[3] }, r) end, hsv[3], Color3.fromRGB(20, 20, 30), WHITE)
		e:title("色を調整 (RGB)")
		local rgb = { 1, 1, 1 }
		local function rgbSend(r) sendThrottled("RGB", { rgb[1], rgb[2], rgb[3] }, r) end
		local rS = e:slider("赤 R", 0, 1, function(v, r) rgb[1] = v rgbSend(r) end, 1, Color3.fromRGB(60, 10, 10), Color3.fromRGB(255, 70, 70))
		local gS = e:slider("緑 G", 0, 1, function(v, r) rgb[2] = v rgbSend(r) end, 1, Color3.fromRGB(10, 50, 20), Color3.fromRGB(70, 255, 110))
		local bS = e:slider("青 B", 0, 1, function(v, r) rgb[3] = v rgbSend(r) end, 1, Color3.fromRGB(10, 20, 60), Color3.fromRGB(70, 140, 255))
		onResettable(function()
			hsv[1], hsv[2], hsv[3] = hsvDefault[1], hsvDefault[2], hsvDefault[3]
			hS:set(hsvDefault[1]) sS:set(hsvDefault[2]) vS:set(hsvDefault[3])
			rgb[1], rgb[2], rgb[3] = 1, 1, 1
			rS:set(1) gS:set(1) bS:set(1)
		end)
		e:title("16進数")
		local hr = e:row(40)
		local box = mk("TextBox", { PlaceholderText = "#RRGGBB", PlaceholderColor3 = SOFT, Text = "", TextSize = 15, FontFace = FONT, TextColor3 = WHITE, ClearTextOnFocus = false, Size = UDim2.new(1, -100, 1, 0) }, hr)
		Lib.glass(box, 0.85, 12)
		local ap = mk("TextButton", { AutoButtonColor = false, Text = "適用", TextSize = 16, FontFace = FONT, TextColor3 = WHITE, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(92, 40) }, hr)
		Lib.glass(ap, 0.3, 12)
		ap.BackgroundColor3 = ACCENT
		Lib.onTheme(function(a) ap.BackgroundColor3 = a end)
		Lib.juice(ap)
		ap.MouseButton1Click:Connect(function()
			local t = box.Text:gsub("%s", ""):gsub("^#", "")
			if #t ~= 6 or not t:match("^%x+$") then
				Lib.notif(gui, "#RRGGBB の形式で入力してください", 1.8)
				return
			end
			send("Color", Color3.fromHex(t))
		end)
	end

	e:title("🌈 グラデーション (2〜3色を混ぜる)")
	local gA, gB, gC = Color3.fromRGB(239, 68, 68), Color3.fromRGB(59, 130, 246), nil   -- 赤 → 青 (Cは無し)
	local gAxis, gRev, gMid, gStripes, gSmooth, gTopFlip = "X", false, 0.5, 0, true, false
	local gFlowOn, gFlowSpeed = false, 0.25
	local midS, stripeMark, flowT, flowS, axisMark   -- 下で作る部品 (おすすめボタンから触るので先に宣言)
	local function mixLin(a, b, t)   -- 暗く沈まないよう、光の強さ(リニア)で混ぜる (サーバーと同じ式)
		local function m(x, y) return (x ^ 2.2 * (1 - t) + y ^ 2.2 * t) ^ (1 / 2.2) end
		return Color3.new(m(a.R, b.R), m(a.G, b.G), m(a.B, b.B))
	end
	local function colAt(t)   -- 位置 t(0〜1) の色
		if gRev then t = 1 - t end
		if gC then
			if t <= gMid then return mixLin(gA, gC, t / gMid) end
			return mixLin(gC, gB, (t - gMid) / (1 - gMid))
		end
		return mixLin(gA, gB, t ^ (math.log(0.5) / math.log(gMid)))
	end
	local prevRow = e:glass(34)
	local prevBar = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 6), Size = UDim2.new(1, -16, 1, -12) }, prevRow)
	corner(prevBar, 8)
	local prevGrad = mk("UIGradient", {}, prevBar)
	local function previewSeq()
		local keys = {}
		if gStripes > 1 then
			local pal = gC and { gA, gC, gB } or { gA, gB }
			for k = 0, gStripes - 1 do
				local band = gRev and (gStripes - 1 - k) or k
				local c = pal[(band % #pal) + 1]
				keys[#keys + 1] = ColorSequenceKeypoint.new(k == 0 and 0 or (k / gStripes + 0.002), c)
				keys[#keys + 1] = ColorSequenceKeypoint.new(k == gStripes - 1 and 1 or ((k + 1) / gStripes - 0.002), c)
			end
		else
			local us = {}
			for i = 0, 10 do us[#us + 1] = i / 10 end
			if gC then us[#us + 1] = gRev and (1 - gMid) or gMid end   -- 真ん中の色の位置にも点を置く
			table.sort(us)
			local last = -1
			for _, u in ipairs(us) do
				if u > last + 1e-4 then
					keys[#keys + 1] = ColorSequenceKeypoint.new(u, colAt(u))
					last = u
				end
			end
		end
		return ColorSequence.new(keys)
	end
	local function showPreview() prevGrad.Color = previewSeq() end
	showPreview()

	local function sendGrad(final)
		gradLive = true
		local v = { a = gA, b = gB, c = gC, axis = gAxis, rev = gRev, mid = gMid, smooth = (gSmooth and final) and true or false, stripes = gStripes, topFlip = gTopFlip, flow = gFlowOn and gFlowSpeed or 0 }
		if final then send("Gradient", v) else sendThrottled("Gradient", v, false) end
		if UIs.texT then UIs.texT:set(false) end   -- グラデーションは木目を外す
	end
	local function changed(final)
		showPreview()
		if gradLive then sendGrad(final) end
	end

	do
		e:title("おすすめのグラデーション (押すとすぐ付く)")
		local GRADS = {
			{ "夕焼け", Color3.fromRGB(255, 110, 40), Color3.fromRGB(110, 60, 200), Color3.fromRGB(255, 80, 150) },
			{ "海", Color3.fromRGB(10, 40, 120), Color3.fromRGB(90, 230, 230), Color3.fromRGB(20, 130, 200) },
			{ "オーロラ", Color3.fromRGB(40, 235, 160), Color3.fromRGB(190, 80, 255), Color3.fromRGB(70, 130, 255) },
			{ "炎", Color3.fromRGB(255, 40, 0), Color3.fromRGB(255, 230, 70), Color3.fromRGB(255, 140, 20) },
			{ "桜", Color3.fromRGB(255, 190, 215), Color3.fromRGB(255, 120, 170) },
			{ "ミント", Color3.fromRGB(160, 255, 220), Color3.fromRGB(40, 180, 170) },
			{ "宇宙", Color3.fromRGB(15, 10, 60), Color3.fromRGB(20, 60, 140), Color3.fromRGB(110, 50, 190) },
			{ "信号", Color3.fromRGB(255, 60, 60), Color3.fromRGB(60, 120, 255), Color3.fromRGB(60, 255, 120) },
			{ "キャンディ", Color3.fromRGB(255, 150, 205), Color3.fromRGB(255, 245, 250) },
			{ "モノクロ", Color3.fromRGB(20, 22, 28), Color3.fromRGB(244, 245, 248) },
		}
		local gCols = LAY.cols(LAY.NARROW and 112 or 150)
		local gCW = LAY.cw(gCols)
		local grow = e:row(gridHeight(#GRADS, gCols, 44, 8))
		grid(grow, gCW, 44, 8, 8)
		local gGrp = markGroup("card")
		UIs.mk.gradp = gGrp.mark
		onResettable(function() gGrp.mark(0) end)
		UIs.gradMatch = function(v)   -- 送ったグラデーションが、おすすめのどれと同じか (同じ色の組み合わせ)
			local function same(x, y) return (x == nil and y == nil) or (x ~= nil and y ~= nil and math.abs(x.R - y.R) + math.abs(x.G - y.G) + math.abs(x.B - y.B) < 0.004) end
			for i, g in ipairs(GRADS) do
				if type(v) == "table" and same(v.a, g[2]) and same(v.b, g[3]) and same(v.c, g[4]) then return i end
			end
			return 0
		end
		for i, g in ipairs(GRADS) do
			local b = mk("TextButton", { AutoButtonColor = false, Text = "", LayoutOrder = i }, grow)
			Lib.glass(b, 0.84, 12)
			local sw = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = UDim2.fromOffset(5, 5), Size = UDim2.fromOffset(34, 34) }, b)
			corner(sw, 8)
			local ks = g[4] and { ColorSequenceKeypoint.new(0, g[2]), ColorSequenceKeypoint.new(0.5, g[4]), ColorSequenceKeypoint.new(1, g[3]) }
				or { ColorSequenceKeypoint.new(0, g[2]), ColorSequenceKeypoint.new(1, g[3]) }
			mk("UIGradient", { Rotation = 45, Color = ColorSequence.new(ks) }, sw)
			text(b, g[1], isMobile and 12 or 14, UDim2.fromOffset(44, 0), UDim2.new(1, -46, 1, 0), Enum.TextXAlignment.Left)
			Lib.juice(b)
			gGrp.add(b)
			b.MouseButton1Click:Connect(function()
				gGrp.click(i, function()
					gA, gB, gC = g[2], g[3], g[4]
					gMid = 0.5
					if midS then midS:set(0.5) end
					showPreview()
					sendGrad(true)
					gGrp.mark(i)   -- (送ると、手で調整したことになって印が消えるので、おすすめを押した時はつけ直す)
				end, function()   -- もう一度押した = やめる (グラデーションをつける前の見た目に戻る)
					gFlowOn = false
					flowT:set(false)
					gradLive = false
					UIs.replay({ Gradient = true, GradientClear = true })
				end)
			end)
		end
	end

	local pal = {
		Color3.fromRGB(239, 68, 68), Color3.fromRGB(250, 204, 21), Color3.fromRGB(52, 211, 153), Color3.fromRGB(56, 189, 248),
		Color3.fromRGB(59, 130, 246), Color3.fromRGB(168, 85, 247), Color3.fromRGB(244, 245, 248), Color3.fromRGB(20, 22, 28),
	}
	local palCols = LAY.swCols
	local function colorPicker(label, sliderName, setC, hueStart)
		e:title(label)
		local prow = e:row(gridHeight(#pal, palCols, 30, 8))
		grid(prow, LAY.cw(palCols), 30, 8, 8)
		for i, col in ipairs(pal) do
			local sw = mk("TextButton", { AutoButtonColor = false, BorderSizePixel = 0, Text = "", BackgroundColor3 = col, LayoutOrder = i }, prow)
			corner(sw, 10)
			stroke(sw, 0.3, WHITE, 1.5)
			Lib.juice(sw)
			sw.MouseButton1Click:Connect(function()
				setC(col)
				changed(true)
			end)
		end
		return e:slider(sliderName, 0, 1, function(v, r)
			setC(Color3.fromHSV(v, 0.9, 1))
			changed(r)
		end, hueStart, nil, nil, hueSeq())
	end
	local hueA = colorPicker("色A (はじまり)", "色A の色相", function(c) gA = c end, 0)
	local hueB = colorPicker("色B (おわり)", "色B の色相", function(c) gB = c end, 0.61)
	local hueC = colorPicker("色C (まんなか。なくてもOK)", "色C の色相", function(c) gC = c end, 0.33)
	e:button("色C を使わない (2色にもどす)", function()
		gC = nil
		changed(true)
	end)

	e:title("混ぜる向き (板の向きでの 横 / 高さ / 奥行)")
	axisMark = chipsRow(e, { "X方向", "Y方向 (高さ)", "Z方向" }, function(i)
		gAxis = ({ "X", "Y", "Z" })[i]
		changed(true)
	end, 1)
	local revT = e:toggle("向きを反転 (A と B を入れ替え)", function(sv)
		gRev = sv
		changed(true)
	end, false)
	midS = e:slider("中間の位置 (色C の位置)", 0.1, 0.9, function(v, r)
		gMid = v
		changed(r)
	end, 0.5, Color3.fromRGB(99, 102, 241), PINK)
	e:title("模様")
	stripeMark = chipsRow(e, { "なめらか", "2本", "3本", "4本", "6本", "8本" }, function(i)
		gStripes = ({ 0, 2, 3, 4, 6, 8 })[i]
		changed(true)
	end, 1)
	local smoothT = e:toggle("なめらかに塗る (重ね貼り)", function(sv)
		gSmooth = sv
		changed(true)
	end, true)
	local topT = e:toggle("上面の向きを反転 (上面だけ逆に見える時)", function(sv)
		gTopFlip = sv
		changed(true)
	end, false)
	e:title("流れるアニメーション")
	flowT = e:toggle("色を流す (なめらかに動く)", function(sv)
		gFlowOn = sv
		if sv then sendGrad(true) else changed(true) end
	end, false)
	flowS = e:slider("流れる速さ", 0.05, 1, function(v, r)
		gFlowSpeed = v
		gFlowOn = true
		flowT:set(true)
		sendGrad(r)
	end, 0.25, Color3.fromRGB(99, 102, 241), CYAN)
	e:button("✨ グラデーションを板に適用", function() sendGrad(true) end, ACCENT)
	e:button("単色に戻す (グラデーションを外す)", function()
		send("GradientClear", nil)
	end)
	local gnoteLbl = e:note("2〜3色が、板の向きに沿って混ざります。適用したあとに色や向きを変えると、すぐ反映されます。「色を流す」をONにすると、色がなめらかに流れます (流れる間は、板ごとの色になります)。レインボーとは同時に使えません。")
	UIs.set.Gradient = function(v)
		if type(v) ~= "table" then return end
		gA, gB, gC = v.a or gA, v.b or gB, v.c
		gAxis, gRev, gMid = v.axis or "X", v.rev == true, v.mid or 0.5
		gStripes, gTopFlip = v.stripes or 0, v.topFlip == true
		gFlowOn, gFlowSpeed = (v.flow or 0) > 0, (v.flow or 0) > 0 and v.flow or gFlowSpeed
		hueA:set((gA:ToHSV())) hueB:set((gB:ToHSV())) hueC:set(gC and (gC:ToHSV()) or 0.33)
		axisMark(({ X = 1, Y = 2, Z = 3 })[gAxis] or 1)
		revT:set(gRev) midS:set(gMid) topT:set(gTopFlip)
		stripeMark(({ [0] = 1, [2] = 2, [3] = 3, [4] = 4, [6] = 5, [8] = 6 })[gStripes] or 1)
		flowT:set(gFlowOn) flowS:set(gFlowSpeed)
		gradLive = true
		showPreview()
		if UIs.mk.gradp then UIs.mk.gradp(UIs.gradMatch and UIs.gradMatch(v) or 0) end
	end
	onResettable(function()
		gA, gB, gC = Color3.fromRGB(239, 68, 68), Color3.fromRGB(59, 130, 246), nil
		gAxis, gRev, gMid, gStripes, gSmooth, gTopFlip = "X", false, 0.5, 0, true, false
		gFlowOn, gFlowSpeed = false, 0.25
		hueA:set(0) hueB:set(0.61) hueC:set(0.33)
		axisMark(1) stripeMark(1)
		revT:set(false) smoothT:set(true) topT:set(false) midS:set(0.5)
		flowT:set(false) flowS:set(0.25)
		gradLive = false
		showPreview()
	end)
end

do
(function()
	local CAT = ENG.CAT
	local e = Lib.element(pages[2])
	local mats, idxOf = {}, {}
	for _, m in ipairs(CAT.MATS) do
		local lk = LOOKS[m.id]
		if lk then   -- この Roblox に無い素材は出さない (LOOKS に入っていない)
			local c = lk[1]
			mats[#mats + 1] = {
				id = m.id, label = m.label, cats = m.cats, desc = m.desc, c1 = c, c2 = Color3.new(c.R * 0.45, c.G * 0.45, c.B * 0.45),
				key = string.lower(m.id .. " " .. m.label .. " " .. m.desc),
			}
			idxOf[m.id] = #mats
		end
	end
	local perRow = LAY.NARROW and 3 or 5
	local CH = LAY.NARROW and LAY.CARD_H or 52   -- カードの高さ
	local matCols = LAY.cols(LAY.NARROW and 100 or 128)
	local matCW = LAY.cw(matCols)
	local lookMode = 1
	local LOOK_KIND = { "Look", "LookRaw", "LookKeep" }
	local curMat = nil    -- いま印がついている素材の名前
	local marks = UIs.lazyMarks()
	local showInfo, favBtn, countSet
	local catKey = "all"
	local cards, matRow = {}, nil
	local modeLbl, countLbl

	e:title("素材 " .. #mats .. "種 (押すとその素材の見た目になる)")

	local function updInfo()
		if not showInfo then return end
		local m = curMat and mats[idxOf[curMat] or 0]
		showInfo(m and (m.label .. " — " .. m.desc) or "素材を押すと、ここに説明が出ます。")
		if favBtn then favBtn.Text = (curMat and UIs.fav.mat[curMat]) and "★ お気に入りから外す" or "☆ お気に入りに入れる" end
	end
	local function pickLook(name)
		curMat = name
		UIs.touchRecent("mat", name)
		send(LOOK_KIND[lookMode], name)
		if UIs.afterLook then UIs.afterLook(true) end
		updInfo()
	end
	local function releaseLook()   -- 印がついた素材をもう一度押した: 素材と質感を元に戻す (自分で決めた色は残る)
		curMat = nil
		send("LookClear", nil)
		if UIs.afterLook then UIs.afterLook(false) end
		if UIs.texT and not gradLive then UIs.texT:set(true) end
		updInfo()
	end

	local MODE_TEXT = {
		"素材の入れ方 — 色は残す: いまの色はそのまま、素材と質感だけ変わります。",
		"素材の入れ方 — 素材の色に: 素材の色・質感・光になります (いまの色は消えます)。",
		"素材の入れ方 — 素材だけ: 色も光もそのまま、模様と質感だけ変わります。",
	}
	local modeMark = chipsRow(e, { "🎨 色は残す", "🧱 素材の色に", "🔒 素材だけ" }, function(i)
		lookMode = i
		modeLbl.Text = MODE_TEXT[i]
		if curMat then pickLook(curMat) end   -- もう素材を選んでいたら、新しい入れ方でやり直す
	end, 1)
	modeLbl = e:note(MODE_TEXT[1])

	local function pass(m)
		if catKey == "fav" then
			if not UIs.fav.mat[m.id] then return false end
		elseif catKey == "recent" then
			local hit = false
			for _, id in ipairs(UIs.recent.mat) do
				if id == m.id then hit = true break end
			end
			if not hit then return false end
		elseif catKey ~= "all" and not string.find(m.cats, catKey, 1, true) then
			return false
		end
		return true
	end
	local function refilter()
		local n = 0
		local rank = {}
		if catKey == "recent" then
			for k, id in ipairs(UIs.recent.mat) do rank[id] = k end
		end
		for i, m in ipairs(mats) do
			local ok = pass(m)
			if ok then n = n + 1 end
			local b = cards[i]
			if b then
				UIs.vis(b, "cat", ok)
				local want = (catKey == "recent" and rank[m.id]) or i
				UIs.setOrder(b, want)
			end
		end
		if matRow then UIs.reflow(matRow) end   -- (検索でかくれているカードも数に入れて、行の高さを合わせる)
		if countSet then
			local msg = "表示 " .. n .. " / " .. #mats .. "種"
			if n == 0 then
				if catKey == "fav" then msg = "★ まだありません。素材を選んで「☆ お気に入りに入れる」を押してね (この画面を閉じるまでの間だけ覚えます)"
				elseif catKey == "recent" then msg = "🕒 まだ素材を使っていません"
				else msg = "見つかりません。ほかの言葉でさがしてね" end
			end
			countSet(msg)
			if countLbl then UIs.vis(countLbl, "page", n ~= #mats) end   -- しぼりこんでいない時は出さない (場所をあける)
		end
	end

	local CATKEYS, catLabels = { "all", "fav", "recent" }, { "すべて", "★ お気に入り", "🕒 最近" }
	for _, c in ipairs(CAT.MAT_CATS) do
		CATKEYS[#CATKEYS + 1] = c[1]
		catLabels[#catLabels + 1] = c[2]
	end
	local catMark = chipsFlow(e, catLabels, function(i)
		catKey = CATKEYS[i]
		refilter()
	end, 1, nil, true)
	countLbl = e:note("")
	countSet = function(t) countLbl.Text = t end
	local btns = UIs.btnRow(e, {
		{ "☆ お気に入りに入れる", function()
			if not curMat then
				Lib.notif(gui, "先に素材を選んでね", 1.6)
				return
			end
			local fv = UIs.fav.mat
			fv[curMat] = (not fv[curMat]) or nil
			updInfo()
			if catKey == "fav" then refilter() end
			Lib.notif(gui, fv[curMat] and "★ お気に入りに入れました" or "お気に入りから外しました", 1.2)
		end },
	})
	favBtn = btns[1]
	showInfo = UIs.infoRow(e, 44, "素材を押すと、ここに説明が出ます。")

	matRow = e:row(gridHeight(#mats, matCols, CH, 8))
	grid(matRow, matCW, CH, 8, 8)
	UIs.addLazy(2, function()
		UIs.slice(#mats, isMobile and 5 or 8, function(i)
			local m = mats[i]
			local b = UIs.card(matRow, i, CH, m.label, m.c1, m.c2, false)
			Lib.meta[b] = { k = "card", t = { m.label, m.id }, d = m.desc }   -- (名前・英語名・説明で、検索できるように。名前に当たるものが上に来る)
			UIs.vis(b, "cat", pass(m))
			cards[i] = b
			marks.add(i, b)
			b.MouseButton1Click:Connect(function()
				if marks.sel == i then   -- 光っている素材をもう一度 = やめる
					marks.mark(0)
					releaseLook()
				else
					marks.mark(i)
					pickLook(m.id)
				end
			end)
		end)
		refilter()
	end)
	refilter()
	UIs.mk.look = function(i)
		marks.mark(i)
		if i == 0 then
			curMat = nil
			updInfo()
		end
	end
	local function setLookMark(v)   -- まとめて送った時に、素材の印を合わせる
		curMat = v
		marks.mark(idxOf[v] or 0)
		updInfo()
	end
	UIs.set.Look, UIs.set.LookRaw, UIs.set.LookKeep = setLookMark, setLookMark, setLookMark
	UIs.set.LookClear = function() curMat = nil marks.mark(0) updInfo() end

	e:title("ツートン (板の一部だけ別の素材に)")
	local TM = CAT.TWO_MODES
	local twoMode, twoSame, twoMat = 1, false, nil
	local twoInfo
	local function sendTwo()
		if not twoMat then return end
		send("TwoTone", { mat = twoMat, mode = TM[twoMode][1], same = twoSame or nil })
	end
	local modeLabels = {}
	for i, t in ipairs(TM) do modeLabels[i] = t[2] end
	local twoMark = chipsGrid(e, modeLabels, perRow, function(i)
		twoMode = i
		if twoInfo then twoInfo(TM[i][2] .. " — " .. TM[i][3]) end
		sendTwo()
	end, 1)
	twoInfo = UIs.infoRow(e, 32, TM[1][2] .. " — " .. TM[1][3])
	local twoColMark = chipsRow(e, { "その素材の色", "今の色のまま" }, function(i)
		twoSame = (i == 2)
		sendTwo()
	end, 1)
	e:title("↓ 素材を押すと、選んだ部分だけ変わります (" .. #CAT.TWO_MATS .. "種)")
	local twoList, twoIdx = {}, {}
	for _, id in ipairs(CAT.TWO_MATS) do
		local i = idxOf[id]
		if i then
			twoList[#twoList + 1] = mats[i]
			twoIdx[id] = #twoList
		end
	end
	local twoRow = e:row(gridHeight(#twoList, matCols, CH, 8))
	grid(twoRow, matCW, CH, 8, 8)
	local twoMarks = UIs.lazyMarks()
	UIs.addLazy(2, function()
		UIs.slice(#twoList, isMobile and 5 or 8, function(i)
			local m = twoList[i]
			local b = UIs.card(twoRow, i, CH, m.label, m.c1, m.c2, false)
			twoMarks.add(i, b)
			b.MouseButton1Click:Connect(function()
				if twoMarks.sel == i then   -- もう一度押した = ツートンをやめる
					twoMarks.mark(0)
					twoMat = nil
					send("TwoToneClear", nil)
				else
					twoMarks.mark(i)
					twoMat = m.id
					sendTwo()
				end
			end)
		end)
	end)
	UIs.mk.two = twoMarks.mark
	UIs.set.TwoTone = function(v)   -- まとめて送った時
		if type(v) ~= "table" then return end
		twoMat = v.mat
		twoMarks.mark(twoIdx[v.mat] or 0)
		for i, t in ipairs(TM) do
			if t[1] == v.mode then
				twoMode = i
				twoMark(i)
				if twoInfo then twoInfo(t[2] .. " — " .. t[3]) end
			end
		end
		twoSame = (v.same == true)
		twoColMark(twoSame and 2 or 1)
	end
	e:button("ツートンをやめる (ぜんぶ同じ素材に戻す)", function()
		twoMat = nil
		twoMarks.mark(0)
		send("TwoToneClear", nil)
	end)
	e:note("素材のあとに色を変えても大丈夫です (素材は残ります)。光っているボタンをもう一度押すと、その素材をやめられます。")

	UIs.set.TwoToneClear = function() twoMat = nil twoMarks.mark(0) end
	onResettable(function()
		lookMode = 1
		modeMark(1)
		modeLbl.Text = MODE_TEXT[1]
		curMat = nil
		marks.mark(0)
		twoMarks.mark(0)
		catKey = "all"
		catMark(1)
		refilter()
		updInfo()
		twoMode, twoSame, twoMat = 1, false, nil
		twoMark(1)
		twoColMark(1)
		if twoInfo then twoInfo(TM[1][2] .. " — " .. TM[1][3]) end
	end)
end)()
end

do
(function()
	local CAT = ENG.CAT
	local PR = ENG.PRESETS
	local e = Lib.element(pages[3])
	local list, idxOf = {}, {}
	for _, p in ipairs(CAT.PRESETS) do
		local pr = PR[p.id]
		if pr then
			local c1 = (pr.Grad and pr.Grad.a) or pr.Color
			local c2 = (pr.Grad and pr.Grad.b) or pr.GlowColor
			if not c2 or (math.abs(c1.R - c2.R) + math.abs(c1.G - c2.G) + math.abs(c1.B - c2.B) < 0.15) then
				c2 = Color3.new(pr.Color.R * 0.45, pr.Color.G * 0.45, pr.Color.B * 0.45)
			end
			list[#list + 1] = {
				id = p.id, name = p.label, label = (pr.Full and "✨ " or "") .. p.label, cats = p.cats, desc = p.desc, full = (pr.Full == true),
				c1 = c1, c2 = c2, key = string.lower(p.id .. " " .. p.label .. " " .. p.desc),
			}
			idxOf[p.id] = #list
		end
	end
	local presetCols = LAY.cols(LAY.NARROW and 112 or 128)
	local presetCW = LAY.cw(presetCols)
	local marks = UIs.lazyMarks()
	local cards, gridRow = {}, nil
	local curId = nil
	local partMode, hueVal = 1, 0
	local catKey = "all"
	local showInfo, favBtn, countSet

	local function hs(c, h)
		if typeof(c) ~= "Color3" or not h or h == 0 then return c end
		local hh, ss, vv = c:ToHSV()
		return Color3.fromHSV((hh + h) % 1, ss, vv)
	end
	local FXKIND = {}
	for _, f in ipairs(CAT.FX_LIST) do FXKIND[f[1]] = f[2] end
	local function uiOps(pr, part, hue)
		local ops = {}
		local function add(k, v) ops[#ops + 1] = { k, v } end
		local full = (pr.Full == true)
		if part ~= "fx" then
			add("Reflectance", pr.Reflectance or 0)
			add("Transparency", pr.Transparency or 0)
			if full or pr.GlossStyle then add("GlossStyle", pr.GlossStyle or 1) end
			if full or pr.Sky then add("GlossSky", pr.Sky or 1) end
			if full or pr.Sheen or pr.SheenCol then add("Sheen", pr.Sheen or 0) add("SheenColor", pr.SheenCol or 1) end
			if full or pr.Edge or pr.EdgeCol then add("Edge", pr.Edge or 0) add("EdgeColor", pr.EdgeCol or 1) end
			if full or pr.Var then add("Variance", pr.Var or 0) end
			if full or pr.Wk then add("Weather", pr.Wk and pr.Wk[2] or 0) add("WeatherKind", pr.Wk and pr.Wk[1] or 1) end
		end
		if part ~= "look" then
			add("Glow", pr.Glow or 0)
			add("GlowRange", pr.Range or 12)
			add("GlowColor", hs(pr.GlowColor or pr.Color, hue))
			if pr.GCol2 then add("GlowColor2", hs(pr.GCol2, hue)) elseif full then add("GlowHue2", 0.08) end
			if full or pr.GMode then add("GlowMode", pr.GMode or "Solid") end
			if full or pr.GSpeed then add("GlowSpeed", pr.GSpeed or 0.3) end
			if full or pr.Night ~= nil then add("NightGlow", pr.Night == true) end
			if full or pr.Shape then add("LightShape", pr.Shape or "Point") end
			if full or pr.Spot then add("SpotAngle", pr.Spot or 120) end
			if full or pr.Pulse then
				local p = pr.Pulse
				add("Pulse", p and p[1] or 0)
				add("PulseStyle", p and p[2] or "Sine")
				add("PulseBody", p ~= nil and p[3] == true)
				add("PulseDepth", p and p[4] or 1)
				add("PulseWave", p and p[5] or 0)
			end
			if pr.OutlineHue or pr.OutlineCol then
				add("Outline", true)
				add("OutlineColor", pr.OutlineCol and hs(pr.OutlineCol, hue) or Color3.fromHSV(((pr.OutlineHue or 0) + (hue or 0)) % 1, 0.75, 1))
				add("OutlineFill", pr.OFill or 0)
				add("OutlineThru", pr.OThru == true)
			elseif full then
				add("Outline", false)
				add("OutlineFill", 0)
				add("OutlineThru", false)
			end
			if full then
				for id, kind in pairs(FXKIND) do add(kind, false) end
				add("FireSize", pr.FireSize or 6)
				add("FireColor", pr.FireColor or 1)
				add("SmokeColor", pr.SmokeCol or 1)
				add("ConfettiColor", pr.ConfCol or 1)
				add("SparkleRate", pr.Sparkle and pr.Sparkle[1] or 25)
				add("SparkleSize", pr.Sparkle and pr.Sparkle[2] or 0.35)
				add("FxAmount", pr.FxMul or 1)
				add("FxSize", pr.FxSize or 1)
				add("FxSpeed", pr.FxSpeed or 1)
				if not pr.FxTint then add("FxColorClear", true) end
			else
				if pr.FireSize then add("FireSize", pr.FireSize) end
				if pr.FireColor then add("FireColor", pr.FireColor) end
				if pr.SmokeCol then add("SmokeColor", pr.SmokeCol) end
				if pr.ConfCol then add("ConfettiColor", pr.ConfCol) end
				if pr.FxMul then add("FxAmount", pr.FxMul) end
			end
			if pr.Sparkle then add("Sparkle", true) end
			for _, id in ipairs(pr.Fx or {}) do
				if FXKIND[id] then add(FXKIND[id], true) end
			end
			if pr.FxTint then add("FxColor", hs(pr.FxTint, hue)) end
		end
		return ops
	end

	local function updInfo()
		if not showInfo then return end
		local m = curId and list[idxOf[curId] or 0]
		showInfo(m and ((m.full and "✨ " or "") .. m.name .. " — " .. m.desc) or "プリセットを押すと、ここに説明が出ます。")
		if favBtn then favBtn.Text = (curId and UIs.fav.preset[curId]) and "★ お気に入りから外す" or "☆ お気に入りに入れる" end
	end
	local function applyPreset(id)
		local pr = PR[id]
		if not pr then return end
		local model = targetModel()
		if not model or not model.Parent then
			Lib.notif(gui, "板を選んでください", 1.8)
			marks.mark(0)
			return
		end
		local part = ({ "all", "look", "fx" })[partMode]
		local hue = hueVal > 0.004 and hueVal or nil
		local value = id
		if hue or part ~= "all" then value = { id = id, hue = hue, part = (part ~= "all") and part or nil } end
		if pr.Full and part == "all" then   -- 一式は、光・効果も入れ替わるので、画面の表示も初期位置へ戻す
			for _, fn in ipairs(resetters) do pcall(fn) end
		end
		curId = id
		UIs.touchRecent("preset", id)
		send("Preset", value)
		syncUI(uiOps(pr, part, hue))
		if UIs.afterLook then UIs.afterLook(pr.Full == true and part ~= "fx") end
		marks.mark(idxOf[id] or 0)
		updInfo()
	end
	local function releasePreset()   -- もう一度押した = そのプリセットをやめる (つける前の見た目に戻る。ほかのプリセットは残る)
		local id = curId
		curId = nil
		UIs.replay({ Preset = true }, function(op)
			local v = op[2]
			return (type(v) == "table" and v.id == id) or v == id
		end)
		updInfo()
	end

	e:title("かんたん")
	UIs.btnRow(e, {
	{ "📋 この板の見た目を、ほかの全部の板にコピー", function()
		if UIs.pv.model then
			Lib.notif(gui, "プレビュー中は使えません。プレビューを閉じてから押してね", 2)
			return
		end
		local src = selected and seenMap[selected]
		local r = src and recipe[src]
		if not r or #r == 0 then
			Lib.notif(gui, "先にこの板の色や素材を変えてね", 1.8)
			return
		end
		local n = 0
		for idx, m in pairs(seenMap) do
			if m ~= src and m.Parent then
				local ops = { { "Reset" } }
				for _, op in ipairs(r) do ops[#ops + 1] = { op[1], op[2] } end
				sendMany(m, ops, true)
				dirty[idx] = true
				n = n + 1
			end
		end
		selVisuals()
		Lib.notif(gui, n > 0 and ("ほかの " .. n .. " 枚にコピーしました 📋") or "ほかの板がありません", 2)
	end } })
	e:toggle("全部の板に同時に反映 (いまからの操作)", function(sv)
		UIs.all = sv
		selVisuals()
		Lib.notif(gui, sv and "これからの操作は、出ている全部の板に入ります" or "選んでいる板だけに入ります", 2)
	end, false)

	e:title("プリセットの入れ方")
	local PART_TEXT = {
		"🎁 ぜんぶ: 色・素材・ツヤ・光・動き・効果を、まるごと入れかえます。",
		"🎨 見た目だけ: 色・素材・ツヤ・経年だけを入れかえます。いまの光・動き・効果はそのまま残ります。",
		"💡 光と効果だけ: 光・明滅・縁取り・効果だけを入れます。いまの色・素材はそのまま残ります。",
	}
	local partLbl
	chipsRow(e, { "🎁 ぜんぶ", "🎨 見た目だけ", "💡 光と効果だけ" }, function(i)
		partMode = i
		partLbl.Text = PART_TEXT[i]
		if curId then applyPreset(curId) end   -- もうプリセットを選んでいたら、新しい入れ方でやり直す
	end, 1)
	partLbl = e:note(PART_TEXT[1])
	e:slider("色違い (色相)", 0, 1, function(v, r)
		hueVal = v
		if r and curId then applyPreset(curId) end   -- 離したところで、選んでいるプリセットを、その色相で入れなおす
	end, 0, nil, nil, hueSeq())

	e:title("プリセット " .. #list .. "種 (✨ = 見た目一式)")
	local function pass(m)
		if catKey == "fav" then
			if not UIs.fav.preset[m.id] then return false end
		elseif catKey == "recent" then
			local hit = false
			for _, id in ipairs(UIs.recent.preset) do
				if id == m.id then hit = true break end
			end
			if not hit then return false end
		elseif catKey == "full" then
			if not m.full then return false end
		elseif catKey ~= "all" and not string.find(m.cats, catKey, 1, true) then
			return false
		end
		return true
	end
	local function refilter()
		local n = 0
		local rank = {}
		if catKey == "recent" then
			for k, id in ipairs(UIs.recent.preset) do rank[id] = k end
		end
		for i, m in ipairs(list) do
			local ok = pass(m)
			if ok then n = n + 1 end
			local b = cards[i]
			if b then
				UIs.vis(b, "cat", ok)
				local want = (catKey == "recent" and rank[m.id]) or i
				UIs.setOrder(b, want)
			end
		end
		if gridRow then UIs.reflow(gridRow) end   -- (検索でかくれているカードも数に入れて、行の高さを合わせる)
		if countSet then
			local msg = "表示 " .. n .. " / " .. #list .. "種"
			if n == 0 then
				if catKey == "fav" then msg = "★ まだありません。プリセットを選んで「☆ お気に入りに入れる」を押してね (この画面を閉じるまでの間だけ覚えます)"
				elseif catKey == "recent" then msg = "🕒 まだプリセットを使っていません"
				else msg = "見つかりません。ほかの言葉でさがしてね" end
			end
			countSet(msg)
		end
	end
	local function visibleIds()   -- いま出ているもの (分類のしぼりこみと、検索の両方をとおったもの)
		local ids = {}
		for i, m in ipairs(list) do
			local b = cards[i]
			if (b and b.Visible) or (not b and pass(m)) then ids[#ids + 1] = m.id end
		end
		return ids
	end
	local CATKEYS, catLabels = { "all", "fav", "recent", "full", "b" }, { "すべて", "★ お気に入り", "🕒 最近", "✨ 一式", "🎨 基本" }
	for _, c in ipairs(CAT.PRESET_CATS) do
		CATKEYS[#CATKEYS + 1] = c[1]
		catLabels[#catLabels + 1] = c[2]
	end
	local catMark = chipsFlow(e, catLabels, function(i)
		catKey = CATKEYS[i]
		refilter()
	end, 1, nil, true)
	local countNote = e:note("")
	countSet = function(t) countNote.Text = t end
	local function step(dir)
		local ids = visibleIds()
		if #ids == 0 then return end
		local at = 0
		for i, id in ipairs(ids) do
			if id == curId then at = i end
		end
		local nxt = (at == 0) and (dir > 0 and 1 or #ids) or ((at - 1 + dir) % #ids + 1)
		applyPreset(ids[nxt])
	end
	UIs.btnRow(e, {
		{ "◀ 前へ", function() step(-1) end },
		{ "次へ ▶", function() step(1) end },
	})
	favBtn = UIs.btnRow(e, {
		{ "☆ お気に入りに入れる", function()
			if not curId then
				Lib.notif(gui, "先にプリセットを選んでね", 1.6)
				return
			end
			local fv = UIs.fav.preset
			fv[curId] = (not fv[curId]) or nil
			updInfo()
			if catKey == "fav" then refilter() end
			Lib.notif(gui, fv[curId] and "★ お気に入りに入れました" or "お気に入りから外しました", 1.2)
		end },
	})[1]
	showInfo = UIs.infoRow(e, 44, "プリセットを押すと、ここに説明が出ます。")

	gridRow = e:row(gridHeight(#list, presetCols, 84, 8))
	grid(gridRow, presetCW, 84, 8, 8)
	UIs.addLazy(3, function()
		UIs.slice(#list, LAY.NARROW and 4 or 6, function(i)
			local m = list[i]
			local b = UIs.card(gridRow, i, 84, m.label, m.c1, m.c2, true)
			Lib.meta[b] = { k = "card", t = { m.label, m.id }, d = m.desc }   -- (名前・英語名・説明で、検索できるように。名前に当たるものが上に来る)
			UIs.vis(b, "cat", pass(m))
			cards[i] = b
			marks.add(i, b)
			b.MouseButton1Click:Connect(function()
				if marks.sel == i then
					marks.mark(0)
					releasePreset()
				else
					applyPreset(m.id)
				end
			end)
		end)
		refilter()
	end)
	refilter()
	UIs.mk.preset = function(i)
		marks.mark(i)
		if i == 0 then
			curId = nil
			updInfo()
		end
	end
	UIs.set.Preset = function(v)   -- まとめて送った時 (プリセット名 か { id = ... })
		local id = type(v) == "table" and v.id or v
		curId = idxOf[id] and id or nil
		marks.mark(idxOf[id] or 0)
		updInfo()
	end
	onResettable(function()
		curId = nil
		marks.mark(0)
		updInfo()
	end)
end)()
end

do
(function()
	local CAT = ENG.CAT
	local e = Lib.element(pages[4])
	local curRefl, wthVal = 0, 0
	local refS, traS, varS, wthS, texT, quickMark, glossMark, axisMark
	local skyMark, sheenS, scMark, edgeS, ecMark, wkMark, updateHint
	local glossInfo, wkInfo, setInfo
	local envOrig = nil   -- 「空の映り込み」を強くする前の値 (この画面だけの設定)
	local function qm()
		if not quickMark then return end
		quickMark(curRefl <= 0 and 1 or (math.abs(curRefl - 0.35) < 0.005 and 2) or (curRefl >= 0.995 and 3) or 0)
	end

	local DEF = { refl = 0, gs = 1, sky = 1, sheen = 0, sc = 1, edge = 0, ec = 1, var = 0, wea = 0, wk = 1 }
	local function setOps(v)
		return {
			{ "Reflectance", v.refl }, { "GlossStyle", v.gs }, { "GlossSky", v.sky }, { "SheenColor", v.sc }, { "Sheen", v.sheen },
			{ "EdgeColor", v.ec }, { "Edge", v.edge }, { "Variance", v.var }, { "WeatherKind", v.wk }, { "Weather", v.wea },
		}
	end
	local SETS = CAT.TEX_SETS
	e:title("質感のセット " .. #SETS .. "種 (素材・色はそのまま。押すだけ)")
	local sets = UIs.lazyMarks()
	setInfo = UIs.infoRow(e, 32, "セットを押すと、ここに説明が出ます。")
	local setCols = LAY.cols(LAY.NARROW and 100 or 150)
	local setRow = e:row(gridHeight(#SETS, setCols, LAY.CARD_H, 8))
	grid(setRow, LAY.cw(setCols), LAY.CARD_H, 8, 8)
	UIs.addLazy(4, function()
		UIs.slice(#SETS, LAY.NARROW and 6 or 9, function(i)
			local st = SETS[i]
			local b = UIs.card(setRow, i, 48, st[1], st[2], st[3], false)
			sets.add(i, b)
			b.MouseButton1Click:Connect(function()
				if sets.sel == i then   -- もう一度押した = このセットをやめる (ツヤ・映り込み・光の走り・角・経年が、初期にもどる。素材・色はそのまま)
					sets.mark(0)
					setInfo("セットをやめました。")
					if sendBatch(setOps(DEF)) then Lib.notif(gui, st[1] .. " をやめました", 1.4) end
				else
					sets.mark(i)
					local v = {}
					for k, d in pairs(DEF) do v[k] = d end
					for k, x in pairs(st[4]) do v[k] = x end
					setInfo(st[1] .. " — " .. (st[5] or ""))
					if sendBatch(setOps(v)) then
						sets.mark(i)   -- (画面の表示を合わせた時に消えないよう、つけ直す)
						Lib.notif(gui, st[1] .. " にしました", 1.4)
					else
						sets.mark(0)
					end
				end
			end)
		end)
	end)
	UIs.btnRow(e, {
		{ "↺ 質感を初期に (素材・色は残す)", function()
			sets.mark(0)
			if sendBatch(setOps(DEF)) then Lib.notif(gui, "質感を初期にもどしました", 1.4) end
		end },
	})

	e:title("反射・ツヤ (素材や木目はそのまま)")
	local reflLbl = e:note("")
	updateHint = function()
		local t
		if curRefl <= 0 then
			t = "いまはマット(反射なし)。右へ動かすほど、ツルツルでテカテカになります。素材・色・木目はそのままです。"
		elseif curRefl >= 0.95 then
			t = "反射 100% ✔ 鏡みたいにツルツル。空の映り込みと光の帯を板の上に重ねています (素材・木目は変わりません)。"
		else
			t = "反射 " .. math.floor(curRefl * 100 + 0.5) .. "% ✔ 素材・木目はそのまま。光の帯と空の映り込みでツヤを出しています。"
		end
		reflLbl.Text = t
	end
	refS = e:slider("反射・ツヤ", 0, 1, function(v, r)
		curRefl = v
		qm()
		updateHint()
		sendThrottled("Reflectance", v, r)
	end, 0)
	local function setRefl(v)
		curRefl = v
		refS:set(v)
		updateHint()
		send("Reflectance", v)
	end
	quickMark = chipsRow(e, { "マット 0%", "ツヤ 35%", "ミラー 100%" }, function(i)
		setRefl(({ 0, 0.35, 1 })[i])
	end, 1, 1)
	e:title("ツヤの種類 (" .. #CAT.GLOSS .. "種類)")
	glossMark = chipsFlow(e, CAT.GLOSS, function(i)
		glossInfo(CAT.GLOSS[i] .. " — " .. CAT.GLOSS_DESC[i])
		send("GlossStyle", i)
	end, 1, 1)
	glossInfo = UIs.infoRow(e, 32, CAT.GLOSS[1] .. " — " .. CAT.GLOSS_DESC[1])
	e:title("ツヤの向き")
	axisMark = chipsRow(e, { "横 (X)", "高さ (Y)", "奥 (Z)" }, function(i)
		send("GlossAxis", ({ "X", "Y", "Z" })[i])
	end, 1, 1)
	e:title("映り込む空 (" .. #CAT.SKIES .. "種類)")
	skyMark = chipsGrid(e, CAT.SKIES, 3, function(i)
		send("GlossSky", i)
	end, 1, 1)
	local envT = e:toggle("空の映り込みを最大に (この画面だけ)", function(sv)
		local L = game:GetService("Lighting")
		if sv then
			if envOrig == nil then
				local ok, v = pcall(function() return L.EnvironmentSpecularScale end)
				envOrig = ok and v or 1
			end
			pcall(function() L.EnvironmentSpecularScale = 1 end)
		elseif envOrig ~= nil then
			pcall(function() L.EnvironmentSpecularScale = envOrig end)
			envOrig = nil
		end
	end, false)

	e:title("光が走る・角のきらめき")
	sheenS = e:slider("光の走り", 0, 1, function(v, r) sendThrottled("Sheen", v, r) end, 0, Color3.fromRGB(70, 80, 190), Color3.fromRGB(255, 255, 255))
	scMark = chipsFlow(e, CAT.SHEEN_COLS, function(i) send("SheenColor", i) end, 1, 1)
	edgeS = e:slider("角の輝き", 0, 1, function(v, r) sendThrottled("Edge", v, r) end, 0, Color3.fromRGB(70, 80, 190), Color3.fromRGB(255, 255, 255))
	ecMark = chipsFlow(e, CAT.EDGE_COLS, function(i) send("EdgeColor", i) end, 1, 1)

	e:title("見た目")
	traS = e:slider("透明度", 0, 0.9, function(v, r) sendThrottled("Transparency", v, r) end, 0)
	varS = e:slider("色ムラ", 0, 1, function(v, r) sendThrottled("Variance", v, r) end, 0, Color3.fromRGB(99, 102, 241), PINK)
	wthS = e:slider("経年劣化", 0, 1, function(v, r)
		wthVal = v
		sendThrottled("Weather", v, r)
	end, 0, Color3.fromRGB(120, 100, 70), Color3.fromRGB(60, 50, 40))
	wkMark = chipsFlow(e, CAT.WEATHER, function(i, released)
		if not released and wthVal <= 0 then   -- 経年劣化が0だと違いが見えないので、自動で少し付ける
			wthVal = 0.5
			wthS:set(0.5)
			send("Weather", 0.5, true)
		end
		wkInfo(CAT.WEATHER[i] .. " — " .. CAT.WEATHER_DESC[i])
		send("WeatherKind", i)
	end, 1, 1)
	wkInfo = UIs.infoRow(e, 32, CAT.WEATHER[1] .. " — " .. CAT.WEATHER_DESC[1])
	e:title("テクスチャ")
	texT = e:toggle("元の木目テクスチャ", function(sv) send("Texture", sv) end, true)

	local function syncFromBoard()
		local m = targetModel()
		if not m then return end
		local refl, tra = 0, 0
		for _, c in ipairs(m:GetChildren()) do
			if c:IsA("BasePart") and c.Name ~= "Main" and c.Name ~= "SoundPart" then
				refl = math.max(refl, c.Reflectance)
				tra = math.max(tra, c.Transparency)
			end
		end
		curRefl = refl
		refS:set(refl)
		traS:set(tra)
		qm()
		updateHint()
	end
	UIs.texT, UIs.refS, UIs.refHint = texT, refS, updateHint
	UIs.afterLook = function(texOff)
		if texOff then texT:set(false) end
		task.delay(0.7, function() pcall(syncFromBoard) end)
	end
	updateHint()

	local S = UIs.set
	S.Reflectance = function(v) curRefl = v refS:set(v) qm() updateHint() end
	S.GlossStyle = function(v) glossMark(v) glossInfo(CAT.GLOSS[v] and (CAT.GLOSS[v] .. " — " .. CAT.GLOSS_DESC[v]) or "") end
	S.GlossAxis = function(v) axisMark(({ X = 1, Y = 2, Z = 3 })[v] or 1) end
	S.GlossSky = function(v) skyMark(v) end
	S.Sheen = function(v) sheenS:set(v) end
	S.SheenColor = function(v) scMark(v) end
	S.Edge = function(v) edgeS:set(v) end
	S.EdgeColor = function(v) ecMark(v) end
	S.Transparency = function(v) traS:set(v) end
	S.Variance = function(v) varS:set(v) end
	S.Weather = function(v) wthVal = v wthS:set(v) end
	S.WeatherKind = function(v) wkMark(v) wkInfo(CAT.WEATHER[v] and (CAT.WEATHER[v] .. " — " .. CAT.WEATHER_DESC[v]) or "") end
	S.Texture = function(v) texT:set(v == true) end

	onResettable(function()
		curRefl, wthVal = 0, 0
		refS:set(0) traS:set(0) varS:set(0) wthS:set(0) texT:set(true)
		glossMark(1) axisMark(1) skyMark(1) scMark(1) ecMark(1) wkMark(1)
		glossInfo(CAT.GLOSS[1] .. " — " .. CAT.GLOSS_DESC[1])
		wkInfo(CAT.WEATHER[1] .. " — " .. CAT.WEATHER_DESC[1])
		sheenS:set(0) edgeS:set(0)
		sets.mark(0)
		setInfo("セットを押すと、ここに説明が出ます。")
		qm()
		updateHint()
	end)
end)()
end

do
(function()
	local CAT = ENG.CAT
	local e = Lib.element(pages[5])
	local glowVal, pulseVal, bodyOn = 0, 0, false
	local satVal = 0.8
	local c3Touched = false
	local glowS, rangeS, glowHueS, satS, hue2S, hue3S, gspS, modeMark, pulseS, tempoMark, styleMark, depthS, bodyT, waveS, nightT
	local shapeMark, spotS, neonT, ot, outHueS, auraS, shadowT, lshadowT, thruT, gcGrp, ocGrp
	local modeInfo, styleInfo, recInfo
	local PULSE_IDS, MODE_IDS = CAT.PULSE_IDS, CAT.MODE_IDS
	local SHAPE_IDS = { "Point", "Down", "Up" }
	local function idxOf(list, v)
		for i, x in ipairs(list) do
			if x == v then return i end
		end
		return 1
	end
	local function ensureGlow()
		if glowVal <= 0 then
			glowVal = 1.5
			glowS:set(1.5)
			send("Glow", 1.5, true)
		end
	end
	local function pulseTo(v, r)
		pulseVal = v
		if v > 0 then ensureGlow() end
		sendThrottled("Pulse", v, r)
	end
	local function hueOf(c)
		local h = c:ToHSV()
		return h
	end
	local function infoTxt(names, descs, i) return (names[i] or "") .. " — " .. (descs[i] or "") end

	local DEF = { g = 0, rg = 8, h = 0.58, h2 = 0.08, gm = 1, gs = 0.3, p = 0, ps = 1, pd = 1, pb = false, pw = 0, n = false, sh = 1, sp = 120 }
	local RECIPES = CAT.LIGHT_RECIPES
	local function recipeOps(v)
		local ops = {
			{ "Glow", v.g }, { "GlowRange", v.rg }, { "GlowSat", 0.8 },
			v.c and { "GlowColor", v.c } or { "GlowHue", v.h },
			v.c2 and { "GlowColor2", v.c2 } or { "GlowHue2", v.h2 },
			{ "GlowSpeed", v.gs }, { "GlowMode", MODE_IDS[v.gm] },
			{ "Pulse", v.p }, { "PulseStyle", PULSE_IDS[v.ps] }, { "PulseDepth", v.pd }, { "PulseBody", v.pb }, { "PulseWave", v.pw },
			{ "NightGlow", v.n }, { "LightShape", SHAPE_IDS[v.sh] }, { "SpotAngle", v.sp },
		}
		if v.c3 then ops[#ops + 1] = { "GlowColor3", v.c3 } end
		if v.oc then
			ops[#ops + 1] = { "Outline", true }
			ops[#ops + 1] = { "OutlineColor", v.oc }
			ops[#ops + 1] = { "OutlineFill", v.of or 0 }
			ops[#ops + 1] = { "OutlineThru", v.ot == true }
		end
		return ops
	end
	e:title("光のレシピ " .. #RECIPES .. "種 (押すだけで、光り方が一式で変わる)")
	local rcKeys, rcLabels = { "all" }, { "すべて" }
	for _, c in ipairs(CAT.LIGHT_CATS) do
		rcKeys[#rcKeys + 1] = c[1]
		rcLabels[#rcLabels + 1] = c[2]
	end
	local rcKey = "all"
	local rcCards, rcRow = {}, nil
	local rcCols = LAY.cols(LAY.NARROW and 100 or 150)
	local function rcFilter()
		local n = 0
		for i, r in ipairs(RECIPES) do
			local ok = (rcKey == "all") or (r[2] == rcKey)
			if ok then n = n + 1 end
			local b = rcCards[i]
			if b then UIs.vis(b, "cat", ok) end
		end
		if rcRow then UIs.reflow(rcRow) end   -- (検索でかくれているカードも数に入れて、行の高さを合わせる)
	end
	local rcMark = chipsFlow(e, rcLabels, function(i)
		rcKey = rcKeys[i]
		rcFilter()
	end, 1)
	recInfo = UIs.infoRow(e, 32, "レシピを押すと、ここに説明が出ます。")
	local rec = UIs.lazyMarks()
	rcRow = e:row(gridHeight(#RECIPES, rcCols, LAY.CARD_H, 8))
	grid(rcRow, LAY.cw(rcCols), LAY.CARD_H, 8, 8)
	UIs.addLazy(5, function()
		UIs.slice(#RECIPES, LAY.NARROW and 6 or 9, function(i)
			local r = RECIPES[i]
			local b = UIs.card(rcRow, i, 48, r[1], r[3], r[4], false)
			UIs.vis(b, "cat", (rcKey == "all") or (r[2] == rcKey))
			rcCards[i] = b
			rec.add(i, b)
			b.MouseButton1Click:Connect(function()
				if rec.sel == i then   -- もう一度押した = このレシピをやめる (光が消えて、光り方も初期にもどる)
					rec.mark(0)
					recInfo("レシピをやめました。")
					local ops = recipeOps(DEF)
					if r[5].oc then   -- 縁取りがあるレシピは、縁取りも消す
						ops[#ops + 1] = { "Outline", false }
						ops[#ops + 1] = { "OutlineFill", 0 }
					end
					if sendBatch(ops) then Lib.notif(gui, r[1] .. " をやめました", 1.4) end
				else
					rec.mark(i)
					local v = {}
					for k, d in pairs(DEF) do v[k] = d end
					for k, x in pairs(r[5]) do v[k] = x end
					recInfo(r[1] .. " — " .. (r[6] or ""))
					if sendBatch(recipeOps(v)) then
						rec.mark(i)
						Lib.notif(gui, r[1] .. " にしました", 1.4)
					else
						rec.mark(0)
					end
				end
			end)
		end)
		rcFilter()
	end)
	UIs.btnRow(e, {
		{ "💡 光を消す", function()
			rec.mark(0)
			recInfo("光を消しました。")
			if sendBatch(recipeOps(DEF)) then Lib.notif(gui, "光を消しました", 1.4) end
		end },
	})

	e:title("発光")
	glowS = e:slider("発光の強さ", 0, 5, function(v, r) glowVal = v sendThrottled("Glow", v, r) end, 0, Color3.fromRGB(120, 80, 20), Color3.fromRGB(255, 240, 120))
	rangeS = e:slider("発光の範囲", 4, 30, function(v, r) sendThrottled("GlowRange", v, r) end, 8)
	glowHueS = e:slider("発光の色", 0, 1, function(v, r)
		if gcGrp then gcGrp.mark(0) end
		sendThrottled("GlowHue", v, r)
	end, 0.58, nil, nil, hueSeq())
	satS = e:slider("色のこさ (0 = 白)", 0, 1, function(v, r)
		satVal = v
		if gcGrp then gcGrp.mark(0) end
		sendThrottled("GlowSat", v, r)
	end, 0.8, WHITE, Color3.fromRGB(255, 70, 70))
	local GC = {
		{ Color3.fromRGB(255, 255, 255) }, { Color3.fromRGB(255, 220, 160) }, { Color3.fromRGB(255, 70, 70) }, { Color3.fromRGB(255, 150, 50) }, { Color3.fromRGB(255, 230, 70) },
		{ Color3.fromRGB(170, 255, 60) }, { Color3.fromRGB(60, 235, 120) }, { Color3.fromRGB(70, 225, 255) }, { Color3.fromRGB(70, 120, 255) }, { Color3.fromRGB(170, 100, 255) },
		{ Color3.fromRGB(255, 110, 200) }, { Color3.fromRGB(255, 60, 160) },
	}
	gcGrp = UIs.swatches(e, GC, function(i)
		ensureGlow()
		send("GlowColor", GC[i][1])
	end)

	e:title("光の色の動き (" .. #MODE_IDS .. "種類)")
	modeMark = chipsGrid(e, CAT.MODE_NAMES, LAY.NARROW and 2 or 4, function(i)
		if i > 1 then ensureGlow() end
		if i == 5 and not c3Touched then   -- 3色めぐる: 3つ目の色が決まっていなければ、いまのスライダーの色で決める
			send("GlowColor3", Color3.fromHSV(hue3S and hue3S.get and hue3S.get() or 0.75, satVal, 1), true)
		end
		modeInfo(infoTxt(CAT.MODE_NAMES, CAT.MODE_DESC, i))
		send("GlowMode", MODE_IDS[i])
	end, 1, 1)
	modeInfo = UIs.infoRow(e, 32, infoTxt(CAT.MODE_NAMES, CAT.MODE_DESC, 1))
	hue2S = e:slider("2つ目の色", 0, 1, function(v, r) sendThrottled("GlowHue2", v, r) end, 0.08, nil, nil, hueSeq())
	local hue3Val = 0.75
	hue3S = e:slider("3つ目の色", 0, 1, function(v, r)
		hue3Val = v
		c3Touched = true
		sendThrottled("GlowColor3", Color3.fromHSV(v, satVal, 1), r)
	end, 0.75, nil, nil, hueSeq())
	hue3S.get = function() return hue3Val end
	gspS = e:slider("色の速さ", 0.05, 1.5, function(v, r) sendThrottled("GlowSpeed", v, r) end, 0.3)

	e:title("光り方 (明滅は " .. #PULSE_IDS .. "種類。なめらかに動きます)")
	pulseS = e:slider("明滅の速さ", 0, 4, pulseTo, 0, Color3.fromRGB(99, 102, 241), CYAN)
	tempoMark = chipsRow(e, { "ゆっくり", "ふつう", "はやい", "超はやい" }, function(i)
		local v = ({ 0.5, 1.2, 2.4, 4 })[i] or 0   -- (光っているボタンをもう一度押した時は i=0 → 明滅を止める)
		pulseS:set(v)
		pulseTo(v, true)
	end, 0, 0)
	styleMark = chipsGrid(e, CAT.PULSE_NAMES, LAY.NARROW and 3 or 5, function(i)
		styleInfo(infoTxt(CAT.PULSE_NAMES, CAT.PULSE_DESC, i))
		send("PulseStyle", PULSE_IDS[i])
	end, 1, 1)
	styleInfo = UIs.infoRow(e, 32, infoTxt(CAT.PULSE_NAMES, CAT.PULSE_DESC, 1))
	depthS = e:slider("明滅の深さ", 0, 1, function(v, r) sendThrottled("PulseDepth", v, r) end, 1)
	bodyT = e:toggle("板も一緒に明滅 (板の明るさも変わる)", function(sv)
		bodyOn = sv
		send("PulseBody", sv)
	end, false)
	waveS = e:slider("光の波", 0, 1, function(v, r)
		if v > 0 then   -- 波は「板も一緒に明滅」している時だけ見える。明滅も止まっていたら、ゆっくり動かす
			if not bodyOn then
				bodyOn = true
				bodyT:set(true)
				send("PulseBody", true, true)
			end
			if pulseVal <= 0 then
				pulseS:set(0.8)
				pulseTo(0.8, true)
			end
		end
		sendThrottled("PulseWave", v, r)
	end, 0, Color3.fromRGB(99, 102, 241), CYAN)
	nightT = e:toggle("夜だけ光る", function(sv)
		if sv then
			ensureGlow()
			Lib.notif(gui, "ゲームの時刻が夜の間だけ光ります (昼はなめらかに消えます)", 2.4)
		end
		send("NightGlow", sv)
	end, false)
	shapeMark = chipsRow(e, { "全方向", "下を照らす", "上を照らす" }, function(i)
		send("LightShape", SHAPE_IDS[i])
	end, 1, 1)
	spotS = e:slider("スポット幅", 10, 120, function(v, r) sendThrottled("SpotAngle", v, r) end, 120)
	neonT = e:toggle("ネオン発光 (素材をネオンに)", function(sv)
		UIs.neonOn = sv
		send("Neon", sv)
	end, false)

	e:title("縁取り・オーラ")
	ot = e:toggle("縁取り", function(sv) send("Outline", sv) end, false)
	outHueS = e:slider("縁取りの色", 0, 1, function(v, r)
		ot:set(true)
		if ocGrp then ocGrp.mark(0) end
		sendThrottled("OutlineHue", v, r)
	end, 0.55, nil, nil, hueSeq())
	ocGrp = UIs.swatches(e, GC, function(i)
		ot:set(true)
		send("OutlineColor", GC[i][1])
	end)
	auraS = e:slider("オーラ", 0, 1, function(v, r) ot:set(true) sendThrottled("OutlineFill", v, r) end, 0)
	thruT = e:toggle("壁の向こうでも縁取りが見える", function(sv)
		if sv then ot:set(true) end
		send("OutlineThru", sv)
	end, false)

	e:title("影")
	shadowT = e:toggle("板が影を落とす", function(sv) send("Shadow", sv) end, true)
	lshadowT = e:toggle("光が影を作る (まわりに影が落ちる。少し重くなります)", function(sv)
		if sv then ensureGlow() end
		send("LightShadows", sv)
	end, false)

	local S = UIs.set
	S.Glow = function(v) glowVal = v glowS:set(v) end
	S.GlowRange = function(v) rangeS:set(v) end
	S.GlowHue = function(v) glowHueS:set(v) if gcGrp then gcGrp.mark(0) end end
	S.GlowColor = function(c)
		if typeof(c) ~= "Color3" then return end
		local h, sa = c:ToHSV()
		glowHueS:set(h)
		if sa > 0.02 then satVal = sa satS:set(sa) end
		if gcGrp then
			local hit = 0
			for i, x in ipairs(GC) do
				local y = x[1]
				if math.abs(y.R - c.R) + math.abs(y.G - c.G) + math.abs(y.B - c.B) < 0.01 then hit = i break end
			end
			gcGrp.mark(hit)
		end
	end
	S.GlowSat = function(v) satVal = v satS:set(v) end
	S.GlowHue2 = function(v) hue2S:set(v) end
	S.GlowColor2 = function(c) if typeof(c) == "Color3" then hue2S:set(hueOf(c)) end end
	S.GlowColor3 = function(c)
		if typeof(c) == "Color3" then
			hue3Val = hueOf(c)
			hue3S:set(hue3Val)
			c3Touched = true
		end
	end
	S.GlowSpeed = function(v) gspS:set(v) end
	S.GlowMode = function(v)
		local i = idxOf(MODE_IDS, v)
		modeMark(i)
		modeInfo(infoTxt(CAT.MODE_NAMES, CAT.MODE_DESC, i))
	end
	S.Pulse = function(v) pulseVal = v pulseS:set(v) tempoMark(0) end
	S.PulseStyle = function(v)
		local i = idxOf(PULSE_IDS, v)
		styleMark(i)
		styleInfo(infoTxt(CAT.PULSE_NAMES, CAT.PULSE_DESC, i))
	end
	S.PulseDepth = function(v) depthS:set(v) end
	S.PulseBody = function(v) bodyOn = (v == true) bodyT:set(v == true) end
	S.PulseWave = function(v) waveS:set(v) end
	S.NightGlow = function(v) nightT:set(v == true) end
	S.LightShape = function(v) shapeMark(idxOf(SHAPE_IDS, v)) end
	S.SpotAngle = function(v) spotS:set(v) end
	S.Outline = function(v) ot:set(v == true) end
	S.OutlineHue = function(v) outHueS:set(v) if ocGrp then ocGrp.mark(0) end end
	S.OutlineColor = function(c)
		if typeof(c) ~= "Color3" then return end
		outHueS:set(hueOf(c))
		if ocGrp then
			local hit = 0
			for i, x in ipairs(GC) do
				local y = x[1]
				if math.abs(y.R - c.R) + math.abs(y.G - c.G) + math.abs(y.B - c.B) < 0.01 then hit = i break end
			end
			ocGrp.mark(hit)
		end
	end
	S.OutlineFill = function(v) auraS:set(v) end
	S.OutlineThru = function(v) thruT:set(v == true) end
	S.Neon = function(v) UIs.neonOn = (v == true) neonT:set(v == true) end
	S.Shadow = function(v) shadowT:set(v == true) end
	S.LightShadows = function(v) lshadowT:set(v == true) end

	onResettable(function()
		glowVal, pulseVal, bodyOn, satVal, c3Touched = 0, 0, false, 0.8, false
		glowS:set(0) rangeS:set(8) glowHueS:set(0.58) satS:set(0.8) ot:set(false) outHueS:set(0.55) auraS:set(0) thruT:set(false)
		if gcGrp then gcGrp.mark(0) end
		if ocGrp then ocGrp.mark(0) end
		modeMark(1) modeInfo(infoTxt(CAT.MODE_NAMES, CAT.MODE_DESC, 1))
		hue2S:set(0.08) hue3Val = 0.75 hue3S:set(0.75) gspS:set(0.3)
		pulseS:set(0) tempoMark(0) styleMark(1) styleInfo(infoTxt(CAT.PULSE_NAMES, CAT.PULSE_DESC, 1))
		depthS:set(1) bodyT:set(false) waveS:set(0) nightT:set(false)
		shapeMark(1) spotS:set(120) neonT:set(false) shadowT:set(true) lshadowT:set(false)
		rec.mark(0)
		recInfo("レシピを押すと、ここに説明が出ます。")
		UIs.neonOn = false
	end)
end)()
end

do
(function()
	local CAT = ENG.CAT
	local e = Lib.element(pages[6])
	local FXL = CAT.FX_LIST
	local kindIdx, fxLabels = {}, {}
	for i, f in ipairs(FXL) do
		kindIdx[f[2]] = i
		fxLabels[i] = f[3]
	end
	local fxState = {}
	local setChip, fxInfo, fireMark, smokeMark, confMark, tintMark
	local amountS, sizeS, speedS, fireSizeS, spRateS, spSizeS
	local rt, rbSpeedS, rbSatS, rbSpreadS

	local function multiChips(labels, per, onToggle)
		local btns, state = {}, {}
		local function paint(k, on, anim)
			local b = btns[k]
			if not b then return end
			local goal = { BackgroundColor3 = on and Lib.ACCENT or WHITE, BackgroundTransparency = on and 0.15 or 0.88 }
			if anim then
				Lib.tween(b, goal, 0.2)
			else
				b.BackgroundColor3, b.BackgroundTransparency = goal.BackgroundColor3, goal.BackgroundTransparency
			end
		end
		local n = #labels
		do
			local r = e:row(0)
			r.AutomaticSize = Enum.AutomaticSize.Y
			Lib.meta[r] = { k = "flow" }   -- (検索: 1つずつ出し入れする)
			mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, r)
			for k = 1, n do
				local b = mk("TextButton", { AutoButtonColor = false, Text = labels[k], TextSize = LAY.NARROW and 13 or 14, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = k, Size = UDim2.fromOffset(0, LAY.NARROW and 36 or 32), AutomaticSize = Enum.AutomaticSize.X }, r)
				Lib.meta[b] = { k = "chip", t = labels[k], d = FXL[k] and FXL[k][4] or nil }   -- (名前と説明で、さがせるように)
				Lib.glass(b, 0.88, 12)
				mk("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, b)
				Lib.juice(b)
				b.MouseButton1Click:Connect(function()
					local m = targetModel()
					if not m or not m.Parent then
						Lib.notif(gui, "板を選んでください", 1.8)
						return
					end
					state[k] = not state[k]
					paint(k, state[k], true)
					onToggle(k, state[k])
				end)
				btns[k] = b
			end
		end
		Lib.onTheme(function(a)
			for j, b in ipairs(btns) do
				if state[j] then b.BackgroundColor3 = a end
			end
		end)
		return function(k, on)
			if k < 1 or k > n then return end
			if (state[k] == true) ~= (on == true) then
				state[k] = (on == true)
				paint(k, state[k], true)
			end
		end, state
	end

	e:title("効果 " .. #FXL .. "種 (いくつでも同時に出せます)")
	fxInfo = UIs.infoRow(e, 32, "効果を押すと、ここに説明が出ます。")
	local fxStateRef
	setChip, fxStateRef = multiChips(fxLabels, nil, function(k, on)
		fxInfo(FXL[k][3] .. " — " .. FXL[k][4])
		send(FXL[k][2], on)
	end)
	UIs.btnRow(e, {
		{ "🚫 効果をぜんぶ消す", function()
			if sendBatch({ { "FxClear", true } }) then Lib.notif(gui, "効果を消しました", 1.4) end
		end },
	})

	e:title("全部の効果の調整")
	amountS = e:slider("効果の量", 0.2, 3, function(v, r) sendThrottled("FxAmount", v, r) end, 1, Color3.fromRGB(99, 102, 241), CYAN)
	sizeS = e:slider("効果の大きさ", 0.3, 3, function(v, r) sendThrottled("FxSize", v, r) end, 1, Color3.fromRGB(99, 102, 241), CYAN)
	speedS = e:slider("効果の速さ", 0.3, 3, function(v, r) sendThrottled("FxSpeed", v, r) end, 1, Color3.fromRGB(99, 102, 241), CYAN)
	local TINT = {}
	for i, t in ipairs(CAT.FX_TINTS) do TINT[i] = { t[2], t[1] } end
	e:note("効果の色 (全部の効果を、この色にそめます。もう一度押すと元の色)")
	tintMark = UIs.swatches(e, TINT, function(i)
		send("FxColor", TINT[i][1])
	end, function()
		send("FxColorClear", true)
	end)

	e:title("🔥 炎 (板の向きに関係なく、必ず上へ昇ります)")
	fireSizeS = e:slider("炎の大きさ", 2, 30, function(v, r) setChip(kindIdx.Fire, true) sendThrottled("FireSize", v, r) end, 6, Color3.fromRGB(120, 40, 10), Color3.fromRGB(255, 190, 60))
	fireMark = chipsGrid(e, CAT.FIRE_COLORS, 6, function(i)
		setChip(kindIdx.Fire, true)   -- (炎の色を決めると、サーバー側で炎も出るので、スイッチも合わせる)
		send("FireColor", i)
	end, 1, 1)
	e:title("💨 煙の色")
	smokeMark = chipsGrid(e, CAT.SMOKE_COLORS, 6, function(i)
		setChip(kindIdx.Smoke, true)
		send("SmokeColor", i)
	end, 1, 1)
	e:title("🎊 紙吹雪の色")
	confMark = chipsGrid(e, CAT.CONF_COLORS, 6, function(i)
		setChip(kindIdx.Confetti, true)
		send("ConfettiColor", i)
	end, 1, 1)
	e:title("✨ キラキラ")
	spRateS = e:slider("キラキラの量", 1, 120, function(v, r) setChip(kindIdx.Sparkle, true) sendThrottled("SparkleRate", v, r) end, 25, Color3.fromRGB(99, 102, 241), CYAN)
	spSizeS = e:slider("キラキラの大きさ", 0.05, 2, function(v, r) setChip(kindIdx.Sparkle, true) sendThrottled("SparkleSize", v, r) end, 0.35, Color3.fromRGB(99, 102, 241), CYAN)

	e:title("🌈 レインボー (なめらかに動きます)")
	rt = e:toggle("レインボー", function(sv) send("Rainbow", sv) end, false)
	UIs.rbT = rt
	rbSpeedS = e:slider("虹の速さ", 0.02, 1, function(v, r) rt:set(true) sendThrottled("RainbowSpeed", v, r) end, 0.15)
	rbSatS = e:slider("鮮やかさ", 0, 1, function(v, r) sendThrottled("RainbowSat", v, r) end, 0.85, WHITE, PINK)
	rbSpreadS = e:slider("虹の波", 0, 1, function(v, r) rt:set(true) sendThrottled("RainbowSpread", v, r) end, 0, Color3.fromRGB(99, 102, 241), PINK)

	local S = UIs.set
	for i, f in ipairs(FXL) do
		local k = i
		S[f[2]] = function(v) setChip(k, v == true) end
	end
	S.FxClear = function()
		for i = 1, #FXL do setChip(i, false) end
	end
	S.FxAmount = function(v) amountS:set(v) end
	S.FxSize = function(v) sizeS:set(v) end
	S.FxSpeed = function(v) speedS:set(v) end
	S.FxColor = function(c)
		if typeof(c) ~= "Color3" then return end
		local hit = 0
		for i, t in ipairs(TINT) do
			local y = t[1]
			if math.abs(y.R - c.R) + math.abs(y.G - c.G) + math.abs(y.B - c.B) < 0.01 then hit = i break end
		end
		tintMark.mark(hit)
	end
	S.FxColorClear = function() tintMark.mark(0) end
	S.FireSize = function(v) fireSizeS:set(v) end
	S.FireColor = function(v) fireMark(math.clamp(math.floor((tonumber(v) or 1) + 0.5), 1, #CAT.FIRE_COLORS)) end
	S.SmokeColor = function(v) smokeMark(math.clamp(math.floor((tonumber(v) or 1) + 0.5), 1, #CAT.SMOKE_COLORS)) end
	S.ConfettiColor = function(v) confMark(math.clamp(math.floor((tonumber(v) or 1) + 0.5), 1, #CAT.CONF_COLORS)) end
	S.SparkleRate = function(v) spRateS:set(v) end
	S.SparkleSize = function(v) spSizeS:set(v) end
	S.Rainbow = function(v) rt:set(v == true) end
	S.RainbowSpeed = function(v) rbSpeedS:set(v) end
	S.RainbowSat = function(v) rbSatS:set(v) end
	S.RainbowSpread = function(v) rbSpreadS:set(v) end

	onResettable(function()
		for i = 1, #FXL do setChip(i, false) end
		amountS:set(1) sizeS:set(1) speedS:set(1)
		tintMark.mark(0)
		fireSizeS:set(6) fireMark(1) smokeMark(1) confMark(1)
		spRateS:set(25) spSizeS:set(0.35)
		rt:set(false) rbSpeedS:set(0.15) rbSatS:set(0.85) rbSpreadS:set(0)
		fxInfo("効果を押すと、ここに説明が出ます。")
	end)
end)()
end

do
(function()
	local e = Lib.element(pages[11])
	local BG = (function()
		local M = {}
		local Lighting = game:GetService("Lighting")
		local function C(r, g, b) return Color3.fromRGB(r, g, b) end

		local KF = {
			{ h = 0, n = "真夜中", w = 1, ac = C(30, 42, 95), ad = C(6, 8, 26), dens = 0.22, off = 0, glare = 0, haze = 0, amb = C(22, 26, 50), oamb = C(58, 68, 118), brm = 0.42, top = C(120, 140, 225),
				stars = 5000, sunS = 21, moonS = 16, cc = 0.30, cd = 0.50, ccol = C(45, 55, 90), bi = 0.5, bs = 28, bt = 0.95, ri = 0, rs = 0.6, tint = C(205, 218, 255), sat = -0.05, con = 0.05, br = -0.02 },
			{ h = 2.5, n = "真夜中", w = 1, ac = C(30, 42, 95), ad = C(6, 8, 26), dens = 0.22, off = 0, glare = 0, haze = 0, amb = C(22, 26, 50), oamb = C(58, 68, 118), brm = 0.42, top = C(120, 140, 225),
				stars = 5000, sunS = 21, moonS = 16, cc = 0.30, cd = 0.50, ccol = C(45, 55, 90), bi = 0.5, bs = 28, bt = 0.95, ri = 0, rs = 0.6, tint = C(205, 218, 255), sat = -0.05, con = 0.05, br = -0.02 },
			{ h = 4.5, n = "明け方前", w = 1, ac = C(62, 64, 135), ad = C(30, 18, 52), dens = 0.27, off = 0.08, glare = 0.15, haze = 0.4, amb = C(36, 36, 70), oamb = C(76, 76, 126), brm = 0.55, top = C(150, 150, 235),
				stars = 3500, sunS = 21, moonS = 14, cc = 0.35, cd = 0.55, ccol = C(95, 85, 135), bi = 0.5, bs = 30, bt = 0.95, ri = 0, rs = 0.7, tint = C(228, 218, 255), sat = 0.05, con = 0.05, br = -0.01 },
			{ h = 5.7, n = "夜明け", w = 1, ac = C(255, 150, 125), ad = C(125, 62, 112), dens = 0.33, off = 0.15, glare = 0.6, haze = 1.2, amb = C(74, 62, 92), oamb = C(135, 112, 142), brm = 0.75, top = C(255, 170, 135),
				stars = 700, sunS = 26, moonS = 12, cc = 0.45, cd = 0.65, ccol = C(255, 192, 172), bi = 0.7, bs = 36, bt = 0.85, ri = 0.12, rs = 0.8, tint = C(255, 234, 228), sat = 0.20, con = 0.06, br = 0 },
			{ h = 6.4, n = "日の出", w = 1, ac = C(255, 172, 92), ad = C(152, 82, 60), dens = 0.35, off = 0.10, glare = 0.9, haze = 1.6, amb = C(98, 86, 96), oamb = C(162, 142, 132), brm = 0.90, top = C(255, 192, 122),
				stars = 0, sunS = 30, moonS = 10, cc = 0.50, cd = 0.70, ccol = C(255, 212, 162), bi = 0.8, bs = 40, bt = 0.8, ri = 0.22, rs = 0.9, tint = C(255, 238, 218), sat = 0.22, con = 0.08, br = 0 },
			{ h = 8, n = "朝", w = 0.7, ac = C(200, 192, 165), ad = C(112, 102, 92), dens = 0.33, off = 0.15, glare = 0.2, haze = 0.5, amb = C(112, 116, 132), oamb = C(152, 156, 168), brm = 1.0, top = C(255, 242, 218),
				stars = 0, sunS = 21, moonS = 11, cc = 0.5, cd = 0.7, ccol = C(255, 255, 255), bi = 0.4, bs = 24, bt = 1.0, ri = 0.06, rs = 0.7, tint = C(255, 251, 242), sat = 0.10, con = 0.05, br = 0 },
			{ h = 12, n = "昼", w = 0.45, ac = C(172, 192, 228), ad = C(122, 132, 152), dens = 0.30, off = 0.20, glare = 0, haze = 0.3, amb = C(132, 137, 152), oamb = C(162, 167, 182), brm = 1.05, top = C(255, 255, 255),
				stars = 0, sunS = 21, moonS = 11, cc = 0.5, cd = 0.7, ccol = C(255, 255, 255), bi = 0.3, bs = 24, bt = 1.0, ri = 0.04, rs = 0.6, tint = C(255, 255, 255), sat = 0.08, con = 0.04, br = 0 },
			{ h = 15.5, n = "午後", w = 0.6, ac = C(208, 188, 152), ad = C(132, 102, 82), dens = 0.32, off = 0.18, glare = 0.2, haze = 0.6, amb = C(126, 126, 136), oamb = C(162, 157, 162), brm = 1.0, top = C(255, 242, 212),
				stars = 0, sunS = 22, moonS = 11, cc = 0.5, cd = 0.7, ccol = C(255, 250, 240), bi = 0.4, bs = 26, bt = 1.0, ri = 0.07, rs = 0.7, tint = C(255, 247, 234), sat = 0.12, con = 0.05, br = 0 },
			{ h = 17.25, n = "夕方", w = 0.9, ac = C(255, 178, 98), ad = C(162, 96, 72), dens = 0.36, off = 0.12, glare = 0.7, haze = 1.4, amb = C(106, 92, 96), oamb = C(172, 142, 122), brm = 0.92, top = C(255, 202, 122),
				stars = 0, sunS = 27, moonS = 11, cc = 0.55, cd = 0.72, ccol = C(255, 208, 152), bi = 0.75, bs = 38, bt = 0.85, ri = 0.2, rs = 0.9, tint = C(255, 234, 208), sat = 0.28, con = 0.08, br = 0 },
			{ h = 18.3, n = "夕焼け", w = 1, ac = C(255, 122, 72), ad = C(142, 52, 92), dens = 0.38, off = 0.10, glare = 1.2, haze = 2.0, amb = C(96, 72, 96), oamb = C(172, 112, 122), brm = 0.80, top = C(255, 152, 102),
				stars = 200, sunS = 34, moonS = 10, cc = 0.6, cd = 0.75, ccol = C(255, 142, 122), bi = 0.9, bs = 42, bt = 0.8, ri = 0.3, rs = 0.95, tint = C(255, 217, 202), sat = 0.35, con = 0.10, br = 0 },
			{ h = 19.2, n = "夕暮れ", w = 1, ac = C(192, 102, 152), ad = C(72, 42, 112), dens = 0.34, off = 0.05, glare = 0.5, haze = 1.2, amb = C(56, 46, 86), oamb = C(102, 76, 126), brm = 0.62, top = C(202, 142, 192),
				stars = 1500, sunS = 22, moonS = 12, cc = 0.55, cd = 0.7, ccol = C(202, 132, 172), bi = 0.7, bs = 36, bt = 0.85, ri = 0.1, rs = 0.8, tint = C(242, 217, 242), sat = 0.25, con = 0.08, br = 0 },
			{ h = 20.5, n = "宵", w = 1, ac = C(72, 82, 162), ad = C(26, 26, 72), dens = 0.28, off = 0.05, glare = 0.1, haze = 0.6, amb = C(32, 34, 64), oamb = C(62, 70, 117), brm = 0.50, top = C(152, 162, 232),
				stars = 3500, sunS = 21, moonS = 14, cc = 0.40, cd = 0.60, ccol = C(82, 82, 132), bi = 0.55, bs = 30, bt = 0.95, ri = 0, rs = 0.6, tint = C(217, 224, 255), sat = 0.05, con = 0.06, br = -0.01 },
			{ h = 22.5, n = "夜", w = 1, ac = C(30, 42, 95), ad = C(6, 8, 26), dens = 0.22, off = 0, glare = 0, haze = 0, amb = C(22, 26, 50), oamb = C(58, 68, 118), brm = 0.42, top = C(120, 140, 225),
				stars = 5000, sunS = 21, moonS = 16, cc = 0.30, cd = 0.50, ccol = C(45, 55, 90), bi = 0.5, bs = 28, bt = 0.95, ri = 0, rs = 0.6, tint = C(205, 218, 255), sat = -0.05, con = 0.05, br = -0.02 },
		}
		M.KF = KF
		local NUM = { "w", "dens", "off", "glare", "haze", "brm", "stars", "sunS", "moonS", "cc", "cd", "bi", "bs", "bt", "ri", "rs", "sat", "con", "br" }
		local COL = { "ac", "ad", "amb", "oamb", "top", "ccol", "tint" }
		local cur = {}   -- sample の答え (毎回つくらず、使いまわす)
		function M.sample(t)
			t = t % 24
			local n = #KF
			local i = 1
			while i < n and KF[i + 1].h <= t do i = i + 1 end
			local a = KF[i]
			local b = KF[i + 1] or KF[1]
			local hb = KF[i + 1] and b.h or 24
			local u = (t - a.h) / math.max(hb - a.h, 1e-6)
			u = u * u * (3 - 2 * u)
			for _, f in ipairs(NUM) do cur[f] = a[f] + (b[f] - a[f]) * u end
			for _, f in ipairs(COL) do cur[f] = a[f]:Lerp(b[f], u) end
			cur.name = a.n
			return cur
		end
		function M.nameOf(t)
			t = t % 24
			local n = #KF
			local i = 1
			while i < n and KF[i + 1].h <= t do i = i + 1 end
			return KF[i].n
		end
		function M.clockText(t)
			t = t % 24
			local h = math.floor(t)
			local m = math.floor((t - h) * 60 + 0.5)
			if m >= 60 then m = 0 h = (h + 1) % 24 end
			return string.format("%d:%02d", h, m)
		end

		local function neutralK()
			return { stars = 1, sun = 1, moon = 1, cloud = 1, cdens = 1, air = 1, haze = 1, glare = 1, bright = 1, sat = 0, con = 0, bloom = 1, rays = 1, fin = 0 }   -- fin = ReShade風の仕上げ (0 = なし / 1 = ReShade風 / 2 = Extravi風)
		end
		M.neutralK = neutralK
		local st = {
			on = false,          -- 空を触っている間だけ true (false の間は、何も書かない)
			dress = true,        -- 時刻に合わせて空をきれいにする (スイッチ)
			styled = false,      -- 時刻をさわったら true (さわるまでは、空の表は使わない)
			nightClear = true,   -- 夜は、もとの空の画像をはずして星を見せる (自作の空の画像があるゲームだけ)
			smooth = true,       -- 押した時刻へ、なめらかに変える
			t = nil,             -- いまの時刻
			tint = nil,          -- 好きな色合い { c = 色, k = 0〜1 }
			k = neutralK(),      -- こまかい調整 (倍率など。1 / 0 がもとのまま)
			celest = nil,        -- 太陽・月・星を出すか (nil = もとのまま)
			clouds = nil,        -- 雲を出すか (nil = もとのまま / false = 消す)
			faces = nil,         -- 画像の空 { Bk =, Dn =, Ft =, Lf =, Rt =, Up = } (nil = もとのまま)
			lapse = false,       -- 時間をながす
			lapseSpeed = 0.5,    -- 1秒に進む時間
			sov = nil,           -- シェーダーの空の値の表 (あれば、時刻の表のかわりに、いつも100%で使う)
			cube = nil,          -- 作った空の絵 { c = { Ft =, Rt =, Bk =, Lf =, Up =, Dn = } (Content), sun = 太陽を絵に入れた, moon = 月を絵に入れた } (nil = なし)
		}
		M.st = st

		local PROPS = {
			Lighting = { "Ambient", "OutdoorAmbient", "Brightness", "ColorShift_Top" },
			Atmosphere = { "Color", "Decay", "Density", "Offset", "Glare", "Haze" },
			Sky = { "StarCount", "CelestialBodiesShown", "SunAngularSize", "MoonAngularSize", "SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp",
				"SkyboxFrontContent", "SkyboxRightContent", "SkyboxBackContent", "SkyboxLeftContent", "SkyboxUpContent", "SkyboxDownContent" },
			Clouds = { "Cover", "Density", "Color", "Enabled" },
			BloomEffect = { "Intensity", "Size", "Threshold", "Enabled" },
			SunRaysEffect = { "Intensity", "Spread", "Enabled" },
			ColorCorrectionEffect = { "Brightness", "Contrast", "Saturation", "TintColor", "Enabled" },
			DepthOfFieldEffect = { "FarIntensity", "NearIntensity", "FocusDistance", "InFocusRadius", "Enabled" },
		}
		local NEUTRAL = { BloomEffect = { Intensity = 0 }, SunRaysEffect = { Intensity = 0 }, DepthOfFieldEffect = { FarIntensity = 0, NearIntensity = 0 } }   -- 自分で作った時の「何もしていない」状態
		local FACE = { Bk = "SkyboxBk", Dn = "SkyboxDn", Ft = "SkyboxFt", Lf = "SkyboxLf", Rt = "SkyboxRt", Up = "SkyboxUp" }
		local FACE_C = { Bk = "SkyboxBackContent", Dn = "SkyboxDownContent", Ft = "SkyboxFrontContent", Lf = "SkyboxLeftContent", Rt = "SkyboxRightContent", Up = "SkyboxUpContent" }   -- 画像を直接わたせる版 (作った空の絵は、こちらに入れる)
		local cubeWritten = false   -- 作った空の絵を Sky に書いた (やめる時に、もとの値を書きもどす)
		local store, made, cache, last = {}, {}, {}, {}
		local skyCustom = false   -- もとの空が、ゲーム自作の画像か

		local function grab(o, class)
			local t = {}
			for _, p in ipairs(PROPS[class]) do
				local ok, v = pcall(function() return o[p] end)
				if ok and v ~= nil then t[p] = v end
			end
			store[o] = t
			if class == "Sky" then
				skyCustom = false
				for _, p in pairs(FACE) do
					local v = t[p]
					if type(v) == "string" and v ~= "" and not string.find(v, "rbxasset://textures/sky/", 1, true) then skyCustom = true end
				end
			end
		end
		local function getTerrain()
			local ok, t = pcall(function() return workspace.Terrain end)
			if ok and typeof(t) == "Instance" then return t end
			return nil
		end
		local function part(class)
			if class == "Lighting" then
				if not store[Lighting] then grab(Lighting, "Lighting") end
				return Lighting
			end
			local o = cache[class]
			if o then
				local ok, par = pcall(function() return o.Parent end)
				if ok and par then return o end
				cache[class] = nil   -- ほかのスクリプトに消された
			end
			local parent = (class == "Clouds") and getTerrain() or Lighting
			if not parent then return nil end
			local ok, f = pcall(function() return parent:FindFirstChildOfClass(class) end)
			if ok and typeof(f) == "Instance" then
				o = f
			else
				local ok2, n = pcall(function()
					local x = Instance.new(class)
					x.Name = "PalletBG_" .. class
					for p, v in pairs(NEUTRAL[class] or {}) do x[p] = v end
					x.Parent = parent
					return x
				end)
				if not ok2 or typeof(n) ~= "Instance" then return nil end
				o = n
				made[o] = true
			end
			cache[class] = o
			grab(o, class)
			return o
		end
		local function origOf(o, p, d)
			local t = store[o]
			local v = t and t[p]
			if v == nil then return d end
			return v
		end
		local function put(o, p, v)
			if not o then return end
			local l = last[o]
			if not l then l = {} last[o] = l end
			local old = l[p]
			if old ~= nil then
				local tv = typeof(v)
				if type(v) == "number" then
					if type(old) == "number" and math.abs(old - v) < 0.0005 then return end
				elseif tv == "Color3" then
					if typeof(old) == "Color3" and math.abs(old.R - v.R) + math.abs(old.G - v.G) + math.abs(old.B - v.B) < 0.002 then return end
				elseif old == v then
					return
				end
			end
			l[p] = v
			pcall(function() o[p] = v end)
		end

		local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
		local WARM = Color3.fromRGB(255, 238, 222)   -- 仕上げ (ReShade風) で、すこし寄せる あたたかい色
		local function clamp(x, a, b) if x < a then return a elseif x > b then return b end return x end
		local function mixN(a, b, w) return a + (b - a) * w end
		local function dark(c, f) return Color3.new(c.R * f, c.G * f, c.B * f) end
		local tc, tk = nil, 0   -- いまの色合い (色, つよさ)
		local function tintC(base, amt)   -- 色合いのぶんだけ、色を寄せる
			if tc and tk > 0 then return base:Lerp(tc, clamp(amt * tk, 0, 1)) end
			return base
		end
		local function tintD(base, f, amt)   -- 色合いを f 倍に暗くした色へ寄せる
			if tc and tk > 0 then return base:Lerp(dark(tc, f), clamp(amt * tk, 0, 1)) end
			return base
		end

		local function apply(t)
			if not st.on then return end
			local sov = st.sov
			local v = sov or M.sample(t)
			local dr = (sov ~= nil) or (st.dress and st.styled)
			local w = sov and 1 or (dr and v.w or 0)
			local k = st.k
			if st.tint then tc, tk = st.tint.c, st.tint.k else tc, tk = nil, 0 end
			local fin = clamp(k.fin or 0, 0, 2)   -- ReShade風の仕上げ
			local needAtm = dr or tc ~= nil or k.air ~= 1 or k.haze ~= 1 or k.glare ~= 1 or fin > 0
			local needFx = dr or tc ~= nil or k.bloom ~= 1 or k.rays ~= 1 or k.sat ~= 0 or k.con ~= 0 or k.bright ~= 1 or fin > 0
			local needCl = dr or tc ~= nil or k.cloud ~= 1 or k.cdens ~= 1 or st.clouds ~= nil
			local cube = st.cube
			local needSky = dr or st.faces ~= nil or cube ~= nil or st.celest ~= nil or k.stars ~= 1 or k.sun ~= 1 or k.moon ~= 1

			local L = part("Lighting")
			put(L, "Ambient", tintD(origOf(L, "Ambient", BLACK):Lerp(v.amb, w * 0.85), 0.6, 0.35))
			put(L, "OutdoorAmbient", tintD(origOf(L, "OutdoorAmbient", BLACK):Lerp(v.oamb, w * 0.85), 0.8, 0.45))
			put(L, "Brightness", clamp(origOf(L, "Brightness", 2) * mixN(1, v.brm, w) * k.bright, 0, 10))
			put(L, "ColorShift_Top", tintC(origOf(L, "ColorShift_Top", BLACK):Lerp(v.top, w * 0.5), 0.5))

			local A = (needAtm or st.faces ~= nil or cube ~= nil or cache.Atmosphere) and part("Atmosphere") or nil
			if A then
				local clearAir = st.faces ~= nil or cube ~= nil
				put(A, "Color", tintC(origOf(A, "Color", WHITE):Lerp(v.ac, w), 0.9))
				put(A, "Decay", tintD(origOf(A, "Decay", BLACK):Lerp(v.ad, w), 0.5, 0.8))
				put(A, "Density", clearAir and 0 or clamp(mixN(origOf(A, "Density", 0.395), v.dens, w) * k.air, 0, 1))
				put(A, "Offset", clamp(mixN(origOf(A, "Offset", 0), v.off, w), 0, 1))
				put(A, "Glare", clearAir and 0 or clamp(mixN(origOf(A, "Glare", 0), v.glare, w) * k.glare * (1 + 0.35 * fin), 0, 10))
				put(A, "Haze", clearAir and 0 or clamp(mixN(origOf(A, "Haze", 0), v.haze, w) * k.haze * (1 + 0.12 * fin), 0, 10))
			end

			local S = (needSky or cache.Sky) and part("Sky") or nil
			if S then
				local cel = st.celest
				if cel == nil then cel = origOf(S, "CelestialBodiesShown", true) end
				put(S, "CelestialBodiesShown", cel)
				local stars = dr and mixN(origOf(S, "StarCount", 3000), v.stars, w) or origOf(S, "StarCount", 3000)
				stars = clamp(stars * k.stars, 0, 5000)
				put(S, "StarCount", math.floor(stars / 250 + 0.5) * 250)
				local sunS = clamp(mixN(origOf(S, "SunAngularSize", 21), v.sunS, w) * k.sun, 0, 100)
				local moonS = clamp(mixN(origOf(S, "MoonAngularSize", 11), v.moonS, w) * k.moon, 0, 100)
				if cube and cube.sun then sunS = 0 end
				if cube and cube.moon then moonS = 0 end
				put(S, "SunAngularSize", sunS)
				put(S, "MoonAngularSize", moonS)
				if cube then
					cubeWritten = true
					for key, p in pairs(FACE_C) do put(S, p, cube.c[key]) end
				else
					if cubeWritten then   -- 作った空の絵をやめた: Content の性質を、もとの値へ (ふつうの性質は、ここで書きなおす)
						cubeWritten = false
						for _, p in pairs(FACE_C) do
							local ov = origOf(S, p, nil)
							if ov ~= nil then put(S, p, ov) end
						end
						local l = last[S]
						if l then for _, p in pairs(FACE) do l[p] = nil end end
					end
					local night = dr and st.nightClear and skyCustom and (v.stars > 1500)
					for key, p in pairs(FACE) do
						local face
						if st.faces then face = st.faces[key] or ""
						elseif night or sov then face = ""
						else face = origOf(S, p, "") end
						put(S, p, face)
					end
				end
			end

			local Cl = (needCl or cache.Clouds) and part("Clouds") or nil
			if Cl then
				put(Cl, "Enabled", (st.clouds ~= false) and (cube == nil) and (dr or origOf(Cl, "Enabled", true)) or false)   -- 作った空の絵には雲も入っているので、本物の雲は出さない
				put(Cl, "Cover", clamp(mixN(origOf(Cl, "Cover", 0.5), v.cc, w) * k.cloud, 0, 1))
				put(Cl, "Density", clamp(mixN(origOf(Cl, "Density", 0.7), v.cd, w) * k.cdens, 0, 1))
				put(Cl, "Color", tintC(origOf(Cl, "Color", WHITE):Lerp(v.ccol, w), 0.6))
			end

			if needFx or cache.BloomEffect or cache.SunRaysEffect or cache.ColorCorrectionEffect or cache.DepthOfFieldEffect then
				local B = part("BloomEffect")
				if B then
					put(B, "Enabled", true)
					put(B, "Intensity", clamp(mixN(origOf(B, "Intensity", 0), v.bi, w) * k.bloom * (1 + 0.45 * fin), 0, 5))   -- 仕上げ: にじみを強く・大きく・すこし低い明るさから
					put(B, "Size", clamp(mixN(origOf(B, "Size", 24), v.bs, w) + 6 * fin, 0, 56))
					put(B, "Threshold", clamp(mixN(origOf(B, "Threshold", 1), v.bt, w) * (1 - 0.06 * fin), 0, 4))
				end
				local R = part("SunRaysEffect")
				if R then
					put(R, "Enabled", true)
					put(R, "Intensity", clamp(mixN(origOf(R, "Intensity", 0), v.ri, w) * k.rays * (1 + 0.5 * fin), 0, 1))
					put(R, "Spread", clamp(mixN(origOf(R, "Spread", 1), v.rs, w), 0, 1))
				end
				local K = part("ColorCorrectionEffect")
				if K then
					put(K, "Enabled", true)
					put(K, "Brightness", clamp(mixN(origOf(K, "Brightness", 0), v.br, w) + (k.bright - 1) * 0.08 - 0.005 * fin, -1, 1))
					put(K, "Contrast", clamp(mixN(origOf(K, "Contrast", 0), v.con, w) + k.con + 0.07 * fin, -1, 1))
					put(K, "Saturation", clamp(mixN(origOf(K, "Saturation", 0), v.sat, w) + k.sat + 0.09 * fin, -1, 1))
					put(K, "TintColor", tintC(origOf(K, "TintColor", WHITE):Lerp(v.tint, w), 0.35):Lerp(WARM, 0.1 * fin))
				end
				local dofOn = fin > 1.0
				local Dm = (dofOn or cache.DepthOfFieldEffect) and part("DepthOfFieldEffect") or nil
				if Dm then
					put(Dm, "Enabled", dofOn and true or origOf(Dm, "Enabled", false))
					put(Dm, "FarIntensity", dofOn and clamp((fin - 1.0) * 0.28, 0, 0.28) or origOf(Dm, "FarIntensity", 0))
					put(Dm, "NearIntensity", dofOn and 0 or origOf(Dm, "NearIntensity", 0))
					put(Dm, "FocusDistance", dofOn and 110 or origOf(Dm, "FocusDistance", 0))
					put(Dm, "InFocusRadius", dofOn and 80 or origOf(Dm, "InFocusRadius", 30))
				end
			end
		end

		local origClock = nil
		local function readClock()
			local ok, c = pcall(function() return Lighting.ClockTime end)
			if ok and type(c) == "number" then return c end
			return nil
		end
		function M.setClock(v)
			if origClock == nil then origClock = readClock() or 14 end
			pcall(function() Lighting.ClockTime = v end)
		end
		function M.restoreClock()
			if M.locked() then return nil end
			if origClock ~= nil then
				pcall(function() Lighting.ClockTime = origClock end)
				local c = origClock
				origClock = nil
				st.t = c
				if st.on then apply(c) end
				return c
			end
			return nil
		end
		function M.clock() return st.t or readClock() or 14 end
		M.onTime = nil   -- 画面側が、時刻が変わった時の表示更新に使う

		function M.setTime(t, force)
			if M.locked() and not force then return end   -- 太陽・月を描きこんだ空の絵を使っている間は、時刻は動かさない
			t = t % 24
			st.t = t
			M.setClock(t)
			if st.dress and not st.sov then st.styled = true st.on = true end
			if st.on then apply(t) end
			if M.onTime then pcall(M.onTime, t) end
		end
		function M.refresh()
			if st.on then
				if st.t == nil then st.t = readClock() or 14 end
				apply(st.t)
			end
		end
		function M.begin()
			st.on = true
			M.refresh()
		end
		local clockConns = {}
		local function watchClock()
			if st.sov ~= nil then
				if #clockConns == 0 then
					local function back()
						if st.sov == nil or st.t == nil then return end
						local cur = readClock()
						if cur and math.abs(cur - st.t) > 0.002 and math.abs(cur - st.t) < 23.998 then
							pcall(function() Lighting.ClockTime = st.t end)
						end
					end
					for _, name in ipairs({ "ClockTime", "TimeOfDay" }) do
						local ok, c = pcall(function() return Lighting:GetPropertyChangedSignal(name):Connect(back) end)
						if ok and c then clockConns[#clockConns + 1] = c end
					end
				end
			elseif #clockConns > 0 then
				for _, c in ipairs(clockConns) do pcall(function() c:Disconnect() end) end
				clockConns = {}
			end
		end
		function M.setShader(look)
			st.sov = look
			st.on = true
			if not st.finSet and (st.k.fin or 0) == 0 then   -- 仕上げを自分でえらんでいなければ、シェーダーには、ReShade風の仕上げ (1) をつける
				st.k.fin, st.finAuto = 1, true
				if M.onFin then pcall(M.onFin) end
			end
			watchClock()
			M.refresh()
		end
		function M.clearShader()
			st.sov = nil
			if st.finAuto then   -- 自動でつけた仕上げは、シェーダーをやめたら、はずす
				st.finAuto = nil
				st.k.fin = 0
				if M.onFin then pcall(M.onFin) end
			end
			watchClock()
		end
		function M.setCube(info)
			st.cube = info
			if info then st.on = true end
			M.refresh()
		end
		function M.skyAt(x, y, z)
			local c = st.cube
			if c and c.sample then return c.sample(x, y, z) end
			return nil
		end
		function M.skySun()
			local c = st.cube
			if c and c.sun and c.sunV then return c.sunV[1], c.sunV[2], c.sunV[3] end
			return nil
		end
		function M.locked() return (st.cube ~= nil and (st.cube.sun or st.cube.moon)) and true or false end
		function M.sunDir()
			local ok, v = pcall(function() return Lighting:GetSunDirection() end)
			if ok and typeof(v) == "Vector3" then return v end
			return nil
		end
		function M.moonDir()
			local ok, v = pcall(function() return Lighting:GetMoonDirection() end)
			if ok and typeof(v) == "Vector3" then return v end
			return nil
		end
		M.onClear = nil   -- 画面側が、「ぜんぶ元にもどす」の時に、飾りを消すために使う

		local hb, mv = nil, nil
		local anim = nil   -- { frames =, fps =, i =, acc = }
		local function busy() return mv ~= nil or st.lapse or anim ~= nil end
		local function sync()
			if busy() then
				if not hb then hb = RunService.Heartbeat:Connect(function(dt) M.step(dt) end) end
			elseif hb then
				hb:Disconnect()
				hb = nil
			end
		end
		function M.step(dt)
			local m = mv
			if m then
				m.e = m.e + dt
				local u = math.min(m.e / m.d, 1)
				local s = u * u * (3 - 2 * u)
				if u >= 1 then mv = nil end
				M.setTime(m.from + m.delta * s)
				if u >= 1 and m.done then pcall(m.done) end
			end
			if st.lapse and not m then
				M.setTime((st.t or readClock() or 14) + dt * st.lapseSpeed)
			end
			if anim then
				anim.acc = anim.acc + dt
				local per = 1 / math.max(anim.fps, 0.5)
				if anim.acc >= per then
					anim.acc = anim.acc - per
					anim.i = anim.i % #anim.frames + 1
					st.faces = anim.frames[anim.i]
					M.refresh()
				end
			end
			sync()
		end
		function M.go(to, dur, done, force)
			if M.locked() and not force then
				if done then pcall(done) end
				return
			end
			local from = M.clock()
			local d = (to - from) % 24
			if d > 12 then d = d - 24 end
			if not dur or dur <= 0 or math.abs(d) < 0.01 then
				mv = nil
				M.setTime(to, force)
				sync()
				if done then pcall(done) end
				return
			end
			mv = { from = from, delta = d, e = 0, d = dur, done = done }
			sync()
		end
		function M.stopMove() mv = nil sync() end
		function M.setLapse(on, speed)
			if on and M.locked() then on = false end
			st.lapse = on and true or false
			if speed then st.lapseSpeed = speed end
			if st.lapse then
				mv = nil
				if st.t == nil then st.t = readClock() or 14 end
			end
			sync()
		end
		function M.setFaces(faces, frames, fps)
			anim = nil
			if frames and #frames > 1 then
				anim = { frames = frames, fps = fps or 4, i = 1, acc = 0 }
				faces = frames[1]
			end
			st.faces = faces
			if faces then st.on = true end
			M.refresh()
			sync()
		end

		function M.restoreSky()
			for o, props in pairs(store) do
				if not made[o] then
					for p, v in pairs(props) do pcall(function() o[p] = v end) end
				end
			end
			for o in pairs(made) do pcall(function() o:Destroy() end) end
			store, made, cache, last = {}, {}, {}, {}
			skyCustom = false
			cubeWritten = false
		end
		function M.restoreAll()
			mv, anim = nil, nil
			st.lapse = false
			sync()
			st.on = false
			st.dress, st.styled, st.nightClear, st.smooth = true, false, true, true
			st.tint, st.k, st.celest, st.clouds, st.faces = nil, neutralK(), nil, nil, nil
			st.finSet, st.finAuto = nil, nil
			st.sov = nil
			watchClock()
			st.cube = nil
			if M.onClear then pcall(M.onClear) end
			M.restoreSky()
			if origClock ~= nil then
				pcall(function() Lighting.ClockTime = origClock end)
				origClock = nil
			end
			st.t = nil
			sync()
		end
		function M.untouched()
			local k = st.k
			local nk = neutralK()
			for key, val in pairs(nk) do
				if k[key] ~= val then return false end
			end
			return (not (st.dress and st.styled)) and st.tint == nil and st.celest == nil and st.clouds == nil and st.faces == nil and st.sov == nil and st.cube == nil
		end
		function M.settle()
			if st.on and M.untouched() then
				M.restoreSky()
				st.on = false
			else
				M.refresh()
			end
		end
		function M.active() return st.on or busy() or origClock ~= nil end
		M.busy = busy

		return M
	end)()
	local SX = (function()
		local M = { amount = 1, speed = 1, mobile = false, look = nil, base = nil, refresh = nil, flashed = false, auto = true }
		local RunService = game:GetService("RunService")
		local Lighting = game:GetService("Lighting")
		local V3, CF, V2 = Vector3.new, CFrame.new, Vector2.new
		local NSK, CSK, NS, CS, NR = NumberSequenceKeypoint.new, ColorSequenceKeypoint.new, NumberSequence.new, ColorSequence.new, NumberRange.new
		local rad, deg, sin, cos, tan, asin, floor, max, min, abs, sqrt = math.rad, math.deg, math.sin, math.cos, math.tan, math.asin, math.floor, math.max, math.min, math.abs, math.sqrt
		local function C(r, g, b) return Color3.fromRGB(r, g, b) end
		local TEX = {
			smoke = "rbxasset://textures/particles/smoke_main.dds",    -- やわらかい丸いかたまり
			spark = "rbxasset://textures/particles/sparkles_main.dds", -- きらっと光る星
			moon = "rbxasset://sky/moon.jpg",                          -- Roblox の月 (クレーターのある丸い月)
			sun = "rbxasset://sky/sun.jpg",                            -- Roblox の太陽 (まるくやわらかい光)
		}
		local DMIN, DMAX = 760, 2600   -- 飾りまでの遠さの下限・上限 (studs)
		local D = DMIN                 -- いまの遠さ (まわりの壁より遠くなるよう、自動で決まる)
		local PCAP = 1500              -- 1つの発生源が、同時に出していい粒の数のめやす
		local BIND = "PalletSkyFX"
		local ZERO, IDENT, WHITE = V3(0, 0, 0), CF(), Color3.new(1, 1, 1)

		local root, O                          -- 置き場 (Folder) / 原点の目印 (ビームの取りつけ先)
		local statics, dyns, ticks, emitters = {}, {}, {}, {}   -- カメラについてくる物 / 動く物 / 時間で動く処理 / 粒の発生源
		local bound, conn, cur = nil, nil, nil
		local clock, lastPos, lookAcc = 0, nil, 0
		local Qv, RCAP = 1, 400                -- 粒の量 (スマホは減らす) / 1つの発生源の、1秒あたりの上限
		local rebuilds = {}
		local stat = { parts = 0, emitters = 0, beams = 0, sprites = 0, atts = 0, load = 0 }

		local function try(o, k, v) pcall(function() o[k] = v end) end   -- 古い版に無い性質は、読みとばす
		local function new(class, props, parent)
			local o = Instance.new(class)
			for k, v in pairs(props) do try(o, k, v) end
			if parent then o.Parent = parent end
			return o
		end
		local function enum(en, name)
			local ok, v = pcall(function() return Enum[en][name] end)
			if ok then return v end
			return nil
		end
		local function lerp(a, b, t) return a + (b - a) * t end
		local function dir(az, el)
			local a, e = rad(az), rad(el)
			return V3(sin(a) * cos(e), sin(e), -cos(a) * cos(e))
		end
		local function U(deg_, d)
			return 2 * (d or D) * tan(rad(min(max(deg_, 0), 170)) / 2)
		end
		local function ns(list)   -- { {時間, 値, ゆらぎ}, ... } → NumberSequence
			local keys = {}
			for i, k in ipairs(list) do keys[i] = NSK(k[1], k[2], k[3] or 0) end
			return NS(keys)
		end
		local function cs(list)   -- 色の並び (等間隔) → ColorSequence
			local ty = typeof(list)
			if ty == "Color3" then return CS(list) end
			if ty ~= "table" then return list end   -- ColorSequence は、そのまま
			local n = #list
			if n == 0 then return CS(Color3.new(1, 1, 1)) end
			if n == 1 then return CS(list[1]) end
			local keys = {}
			for i, c in ipairs(list) do keys[i] = CSK((i - 1) / (n - 1), c) end
			return CS(keys)
		end
		local function pick(rnd, r)   -- {小, 大} から選ぶ (数ならそのまま)
			if type(r) == "table" then return lerp(r[1], r[2], rnd:NextNumber()) end
			return r
		end
		local function faceRot(d)   -- 原点 (カメラ) のほうを向く回転だけの CFrame。d = 原点から見た、その物の方角
			return CFrame.lookAt(ZERO, ZERO - d)
		end
		local function alive(o)
			if not o then return false end
			local ok, r = pcall(function() return o.Parent ~= nil and o:IsDescendantOf(workspace) end)
			return ok and r
		end
		pcall(function() RunService:UnbindFromRenderStep(BIND) end)
		pcall(function()
			local cam = workspace.CurrentCamera
			local old = cam and cam:FindFirstChild("PalletSkyFX")
			if old then old:Destroy() end
		end)
		local function ensureRoot()
			if root and alive(root) then return root end
			if root then pcall(function() root:Destroy() end) end
			root = Instance.new("Folder")
			root.Name = "PalletSkyFX"
			root.Parent = workspace.CurrentCamera or workspace
			return root
		end
		local function anchor(size, props)
			local p = Instance.new("Part")
			p.Name = "A"
			p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow, p.Massless = true, false, false, false, false, true
			p.Transparency = 1
			try(p, "Material", enum("Material", "SmoothPlastic"))
			p.Size = size or V3(1, 1, 1)
			if props then for k, v in pairs(props) do try(p, k, v) end end
			p.Parent = ensureRoot()
			stat.parts = stat.parts + 1
			return p
		end
		local function guard(f)   -- 動く処理が失敗しても、画面を止めない (続けて失敗するものは、はずす)
			local bad = 0
			return function(a, b, c)
				local ok, err = pcall(f, a, b, c)
				if not ok then
					bad = bad + 1
					if bad == 1 then warn("[PalletStudio] sky: " .. tostring(err)) end
					if bad > 5 then return true end
				end
			end
		end
		local function reg(p, off, fn, rot)   -- カメラからの位置 off に置く。fn があれば、毎フレーム動かす (it.cull = true の飾りは、遠い壁のうしろでは隠す。cullPass)
			local it = { p = p, off = off, rot = rot }
			if fn then
				it.fn = guard(fn)
				dyns[#dyns + 1] = it
			else
				statics[#statics + 1] = it
			end
			return it
		end
		local function place(it, pos)
			local cf = CF(pos + it.off) * (it.rot or IDENT)
			it.p.CFrame = cf
			local kids = it.kids   -- 枠の中の部品 { {p=部品, lcf=枠の中の位置と向き}, ... }
			if kids then
				for i = 1, #kids do
					local k = kids[i]
					k.p.CFrame = cf * k.lcf
				end
			end
		end
		local function tick(f) ticks[#ticks + 1] = guard(f) end
		local function getO()
			if not O or not alive(O) then
				O = anchor(V3(1, 1, 1))
				O.Name = "Origin"
				reg(O, ZERO)
			end
			return O
		end

		local rayParams
		local PROBE = {}   -- { 出発点のずれ, 向き, 高さの段 (1〜5), 方角の番号 (1〜24) }。段と番号があるのは、まわりへ飛ばす120本だけ
		local RING_EL = { 1, 9, 20, 34, 52 }
		for r, el in ipairs(RING_EL) do   -- カメラから、まわりへ (壁・建物・山)
			for i = 0, 23 do
				local az = i * 15 + (el % 3) * 5
				PROBE[#PROBE + 1] = { V3(0, 0, 0), dir(az, el), r, (floor(az / 15 + 0.5) % 24) + 1 }
			end
		end
		local SEC = nil   -- SEC[段][方角] = その向きに飛ばした光線が、最初に当たった物までの遠さ (当たらなければ 0)。はかれていない間は nil
		for k, el in ipairs({ -63, -50, -37, -25, -17, -10.6, -6.8 }) do   -- 上空から、ななめ下へ (地面・屋根が、どこまで広がっているか)
			for i = 0, 11 do PROBE[#PROBE + 1] = { V3(0, 300, 0), dir(i * 30 + (k % 3) * 9, el) } end
		end
		local function getRayParams()
			if rayParams then return rayParams end
			local ok, rp = pcall(function() return RaycastParams.new() end)
			if not ok or not rp then return nil end
			pcall(function() rp.FilterType = Enum.RaycastFilterType.Exclude end)
			pcall(function() rp.IgnoreWater = true end)
			rayParams = rp
			return rp
		end
		local function reach(pos)   -- いちばん遠い所 (studs)。はかれなければ nil、何にも当たらなければ 0
			local rp = getRayParams()
			if not rp then return nil end
			local skip = {}
			if root then skip[#skip + 1] = root end
			local okc, ch = pcall(function() return game:GetService("Players").LocalPlayer.Character end)
			if okc and ch then skip[#skip + 1] = ch end
			local okm, cm = pcall(function() return workspace.CurrentCamera end)
			if okm and cm then
				for _, nm in ipairs({ "PalletGardenFX", "PalletGrassFX" }) do
					local okf, fo = pcall(function() return cm:FindFirstChild(nm) end)
					if okf and fo then skip[#skip + 1] = fo end
				end
			end
			pcall(function() rp.FilterDescendantsInstances = skip end)
			local far, any = 0, false
			local sec = {}
			for r = 1, #RING_EL do
				sec[r] = {}
				for b = 1, 24 do sec[r][b] = 0 end
			end
			for i = 1, #PROBE do
				local pr = PROBE[i]
				local ok, hit = pcall(function() return workspace:Raycast(pos + pr[1], pr[2] * 7000, rp) end)
				if not ok then
					if i == 1 then return nil end
				else
					any = true
					if hit and hit.Position then
						local dd = (hit.Position - pos).Magnitude
						if dd > far then far = dd end
						if pr[3] and dd > sec[pr[3]][pr[4]] then sec[pr[3]][pr[4]] = dd end
					end
				end
			end
			if not any then return nil end
			SEC = sec
			return far
		end
		local function distFor(far)
			if not far or far <= 0 then return DMIN end
			return min(DMAX, max(DMIN, far * 1.3 + 90))
		end

		local function azOf(x, z)   -- 方角 (度)。0 = 北 (-Z)、90 = 東 (+X)
			local e, n = x, -z
			if n == 0 then return (e >= 0) and 90 or 270 end
			local a = deg(math.atan(e / n))
			if n < 0 then a = a + 180 end
			return a % 360
		end
		local function bandOf(el)   -- 高さ (度) → 光線の段 (1〜5。段の高さは RING_EL)
			if el < 5 then return 1 elseif el < 14.5 then return 2 elseif el < 27 then return 3 elseif el < 43 then return 4 end
			return 5
		end
		local function setHidden(it, hide)
			it.hidden = hide or nil
			local par = nil
			if not hide then par = ensureRoot() end
			pcall(function() it.p.Parent = par end)
			local kids = it.kids
			if kids then
				for i = 1, #kids do
					local q = kids[i].p
					pcall(function() q.Parent = par end)
				end
			end
		end
		local SMIN = 0.3
		local BOFF = { 5, 0 }   -- 光線の方角の ずれ (RING_EL の 1・2 だん目: (el % 3) * 5)
		local function wallAt(a)   -- 方角 a (度) に、壁がありうる いちばん遠い所 (光線の まわりの2本・2だん ぶんの うち、遠いほう。0 = ひらけている)
			local W = 0
			for bd = 1, 2 do
				local x = (a - BOFF[bd]) / 15
				local i0 = floor(x)
				local sb = SEC[bd]
				local w0, w1 = sb[(i0 % 24) + 1], sb[((i0 + 1) % 24) + 1]
				if w0 > W then W = w0 end
				if w1 > W then W = w1 end
			end
			return W
		end
		local function ballFit(b, sc)
			local bx, bz = b.base.X, b.base.Z
			local mh = sqrt(bx * bx + bz * bz)
			if mh < 60 then return true end
			local az = azOf(bx, bz)
			local bw = b.bw * sc
			local half = deg(math.atan(bw / mh))
			local k = 0
			local n = max(2, math.ceil(half * 2 / 3))
			for i = 0, n do
				local da = -half + (half * 2) * i / n
				local W = wallAt(az + da)
				if W > 0 then
					local phi = rad(da)
					local lat = mh * sin(phi)
					if abs(lat) < bw then
						local tn = mh * cos(phi) - sqrt(bw * bw - lat * lat)   -- この向きで、玉のいちばん手前のはしまで
						if W > tn then return false end
					end
				end
			end
			return true
		end
		local function ballScale(b, wasHidden)   -- 入れられる いちばん大きい倍率 (1 = そのまま)。どこまで小さくしても入らなければ nil
			if ballFit(b, 1) then return 1 end
			local lo = wasHidden and (SMIN * 1.25) or SMIN
			if not ballFit(b, lo) then return nil end
			local hi = 1
			for _ = 1, 7 do
				local mid = (lo + hi) / 2
				if ballFit(b, mid) then lo = mid else hi = mid end
			end
			return lo * 0.97
		end
		local function applyBall(it, sc)
			local b = it.ball
			b.s = sc
			it.off = b.base + V3(0, (b.h - b.R) * sc, 0)
			local d = 2 * b.R * sc
			pcall(function() it.p.Size = V3(d, d, d) end)
		end
		local function cullPass(pos)
			if not SEC then return 0 end
			local n = 0
			for pass = 1, 2 do
				local lst = (pass == 1) and statics or dyns
				for i = 1, #lst do
					local it = lst[i]
					if it.ball then
						local sc = ballScale(it.ball, it.hidden)
						local hide = (sc == nil)
						if hide ~= (it.hidden == true) then
							setHidden(it, hide)
							n = n + 1
							if not hide then applyBall(it, sc) place(it, pos) end
						elseif sc and abs(sc - it.ball.s) > 0.04 then   -- (わずかなちがいでは、うごかさない: ちらつかない)
							applyBall(it, sc)
							place(it, pos)
							n = n + 1
						end
					elseif it.cull then
						local off = it.off
						local m = off.Magnitude
						local hide = false
						if m > 100 then
							local r = bandOf(deg(asin(min(1, max(-1, off.Y / m)))))
							local far = SEC[r][(floor(azOf(off.X, off.Z) / 15 + 0.5) % 24) + 1]
							if it.hidden then hide = far > m * 0.88 else hide = far > m * 0.95 end   -- (行ったり来たりしないよう、出す時は、すこし余裕をみる)
						end
						if hide ~= (it.hidden == true) then
							setHidden(it, hide)
							if not hide then place(it, pos) end
							n = n + 1
						end
					end
				end
			end
			return n
		end

		local texState, texWait = {}, {}
		local function texCheck(tex, onOk, onBad)
			local st = texState[tex]
			if st == "ok" then onOk() return end
			if st == "bad" then
				if onBad then onBad() end
				return
			end
			if st == "wait" then
				texWait[tex][#texWait[tex] + 1] = { onOk, onBad }
				return
			end
			local CP
			pcall(function() CP = game:GetService("ContentProvider") end)
			local spawn = (type(task) == "table" and task.spawn) or nil
			if not (CP and CP.PreloadAsync and spawn) then   -- 確かめられない時は、使う
				texState[tex] = "ok"
				onOk()
				return
			end
			texState[tex] = "wait"
			texWait[tex] = { { onOk, onBad } }
			spawn(function()
				local good = true
				local ok2 = pcall(function()
					CP:PreloadAsync({ tex }, function(_, status)
						if status ~= Enum.AssetFetchStatus.Success then good = false end
					end)
				end)
				if not ok2 then good = true end
				texState[tex] = good and "ok" or "bad"
				local list = texWait[tex] or {}
				texWait[tex] = nil
				if not good then warn("[PalletStudio] sky: 絵が読めませんでした " .. tex) end
				for _, f in ipairs(list) do
					local fn = good and f[1] or f[2]
					if fn then pcall(fn) end
				end
			end)
		end

		local function emit(parent, c)
			local e = Instance.new("ParticleEmitter")
			e.Name = c.name or "E"
			local life = c.life or 8
			local l1, l2 = life, life
			if type(life) == "table" then l1, l2 = life[1], life[2] or life[1] end
			l2 = min(l2, 120)   -- 粒の寿命は、120秒まで
			l1 = min(l1, l2)
			local rate = (c.rate or 10) * Qv
			rate = min(rate, RCAP, PCAP / max(l2, 0.1))
			e.Texture = c.tex or TEX.smoke
			e.Rate = rate
			e.Lifetime = NR(l1, l2)
			local sp = c.speed or 0
			if type(sp) == "table" then e.Speed = NR(sp[1], sp[2] or sp[1]) else e.Speed = NR(sp, sp) end
			e.Size = c.size and ns(c.size) or ns({ { 0, 4 }, { 1, 4 } })
			e.Transparency = c.tr and ns(c.tr) or ns({ { 0, 1 }, { 0.2, 0.5 }, { 0.8, 0.5 }, { 1, 1 } })
			e.Color = cs(c.col or WHITE)
			e.LightEmission = c.light or 0
			e.Acceleration = c.acc or ZERO
			e.Rotation = NR(0, 360)
			local rs = c.rs or 0
			if type(rs) == "table" then e.RotSpeed = NR(rs[1], rs[2]) else e.RotSpeed = NR(-rs, rs) end
			local spr = c.spread or 0
			e.SpreadAngle = V2(spr, spr)
			try(e, "LightInfluence", c.influence or 0)
			try(e, "LockedToPart", c.lock ~= false)
			try(e, "TimeScale", M.speed)
			if c.drag then try(e, "Drag", c.drag) end
			if c.squash then try(e, "Squash", ns(c.squash)) end
			if c.orient then try(e, "Orientation", enum("ParticleOrientation", c.orient)) end
			if c.shape then
				try(e, "Shape", enum("ParticleEmitterShape", c.shape))
				try(e, "ShapeStyle", enum("ParticleEmitterShapeStyle", c.style or "Volume"))
				try(e, "ShapeInOut", enum("ParticleEmitterShapeInOut", c.inout or "Outward"))
			end
			e.Enabled = true
			e.Parent = parent
			stat.emitters = stat.emitters + 1
			stat.load = stat.load + rate * (l1 + l2) / 2
			emitters[#emitters + 1] = e
			return e
		end

		local function att(parent, pos, axis, up)   -- axis があれば、その向きが取りつけ点の +X (ビームの曲がる向き)
			local a = Instance.new("Attachment")
			if axis then
				local u = up or V3(0, 0, 1)
				local ax = axis.Unit
				if abs(ax:Dot(u.Unit)) > 0.98 then u = V3(1, 0, 0) end
				local y = u - ax * u:Dot(ax)
				a.CFrame = CFrame.fromMatrix(pos, ax, y.Unit)
			else
				a.Position = pos
			end
			a.Parent = parent
			stat.atts = stat.atts + 1
			return a
		end
		local function beam(parent, a0, a1, c)
			local b = Instance.new("Beam")
			b.Attachment0, b.Attachment1 = a0, a1
			b.Width0, b.Width1 = c.w0 or c.w or 4, c.w1 or c.w or 4
			b.Color = cs(c.col or WHITE)
			b.Transparency = ns(c.tr or { { 0, 0.4 }, { 1, 0.4 } })
			b.LightEmission = c.light or 1
			try(b, "LightInfluence", 0)
			try(b, "TextureSpeed", 0)   -- 初期値は 1: 絵が 1秒に1回、ビームの上をながれる (惑星・月・星の光が行き来して見える)。いつも止める
			b.FaceCamera = c.face ~= false
			b.Segments = c.seg or 1
			if c.c0 then b.CurveSize0 = c.c0 end
			if c.c1 then b.CurveSize1 = c.c1 end
			if c.tex then
				b.Texture = c.tex
				try(b, "TextureMode", enum("TextureMode", "Stretch"))
				try(b, "TextureLength", 1)
			end
			b.Parent = parent
			stat.beams = stat.beams + 1
			return b
		end
		local function sprite(parent, off, size, tex, col, tr, light, up)
			local w, h = size, size
			if type(size) == "table" then w, h = size[1], size[2] end
			local u = (up or V3(0, 1, 0)).Unit * (h * 0.5)
			local a0, a1 = att(parent, off + u), att(parent, off - u)
			local b = beam(parent, a0, a1, { w = w, col = col or WHITE, tr = { { 0, tr or 0 }, { 1, tr or 0 } }, light = light or 1, tex = tex })
			b.Enabled = false
			texCheck(tex, function() pcall(function() b.Enabled = true end) end)
			stat.sprites = stat.sprites + 1
			return b, a0, a1
		end

		local LAYER = {}
		local BLACK = Color3.new(0, 0, 0)

		local STAR_COLS = { C(160, 185, 255), C(205, 222, 255), C(245, 248, 255), C(255, 247, 228), C(255, 226, 180), C(255, 190, 150) }
		LAYER.stars = function(P, rnd)
			local n = floor((P.n or 40) * (0.35 + 0.65 * Qv) + 0.5)
			local cols = P.col or STAR_COLS
			local sz = P.size or { 0.22, 0.8 }
			local a = P.a or 0.55
			local d = D * 0.998
			local base = anchor(V3(1, 1, 1))
			local list = {}
			for i = 1, n do
				local el = deg(asin(lerp(0.03, 1, rnd:NextNumber())))    -- 地平線の少し上から天頂まで (面積が同じになるように)
				local v = dir(rnd:NextNumber() * 360, el)
				local mag = rnd:NextNumber() ^ 2.2                       -- 明るい星ほど少ない
				local up = V3(0, 1, 0) - v * v.Y
				if up.Magnitude < 0.2 then up = V3(1, 0, 0) - v * v.X end
				local tr0 = max(0.05, min(0.95, lerp(a + 0.2, a - 0.4, mag)))
				local c = cols[floor(rnd:NextNumber() * #cols) + 1]
				local b = sprite(base, v * d, U(lerp(sz[1], sz[2], mag), d), TEX.spark, c, tr0, 1, up)
				list[i] = { b = b, tr = tr0, ph = rnd:NextNumber() * 6.28, sp = lerp(1.2, 3.4, rnd:NextNumber()) }
			end
			local nextT, k0 = 0, 0
			tick(function(t)
				if t < nextT then return end
				nextT = t + 0.15
				local m = #list
				if m == 0 then return end
				for _ = 1, max(1, floor(m / 6)) do
					k0 = k0 % m + 1
					local s = list[k0]
					local f = 0.5 + 0.5 * sin(t * s.sp + s.ph)
					try(s.b, "Transparency", NS(min(0.97, s.tr + (1 - s.tr) * 0.5 * (1 - f))))
				end
			end)
			if P.spin and P.spin ~= 0 then
				local tilt = rad(P.tilt or 30)
				reg(base, ZERO, function(self, t) self.rot = CFrame.Angles(tilt, 0, 0) * CFrame.Angles(0, rad(t * P.spin), 0) end)
			else
				reg(base, ZERO)
			end
		end

		local function puffs(P, dv, rot, name)
			local d = D * (P.d or 0.985) * (P.dark and 0.995 or 1)
			local sz = P.size or { 2.2, 5 }
			local life = P.life or 50
			local count = (P.n or 150) * 1.25 * Qv
			local a = P.a or 0.9
			local Ws, Hs = min(U(P.w or 40, d), 1990), min(U(P.h or 16, d), 1990)
			local p = anchor(V3(Ws, Hs, max(d * 0.03, 8)))
			local s1, s2 = U(sz[1], d), U(sz[2], d)
			local sm = (s1 + s2) / 2
			local em = P.dark and 0 or (P.em or 0.85)
			local e = emit(p, {
				name = name or "Neb", tex = TEX.smoke, shape = "Sphere", style = "Volume", rate = count / life, life = { life * 0.8, life * 1.2 },
				size = { { 0, sm * 0.7, sm * 0.3 }, { 0.5, sm * 1.15, sm * 0.7 }, { 1, sm * 0.75, sm * 0.3 } },   -- 大きいぼかしと、小さい粒が、まざる
				tr = { { 0, 1 }, { 0.1, a }, { 0.88, a }, { 1, 1 } },
				col = P.col or { WHITE }, light = em, rs = P.rs or 2, influence = P.infl,
			})
			pcall(function() e:Emit(floor(count * 0.7)) end)   -- 出した直後から見えるように、さいしょに多めに出しておく
			if not P.dark and P.under ~= false then   -- 雲の下に、ぼんやりした大きな光をしく (粒のあいだが、すかすかに見えないように)
				local c1 = P.col and P.col[1] or WHITE
				if typeof(c1) ~= "Color3" then c1 = WHITE end
				local ua = P.ua or 0.9
				sprite(p, ZERO, { Hs * 1.25, Ws * 1.15 }, TEX.smoke, c1, min(0.97, 1 - (1 - a) * ua * 0.8), em, V3(1, 0, 0))
				sprite(p, ZERO, { Hs * 0.7, Ws * 0.62 }, TEX.smoke, c1, min(0.97, 1 - (1 - a) * ua * 1.1), em, V3(1, 0, 0))   -- まんなかは、すこし明るく
			end
			reg(p, dv * d, nil, rot)
			return p
		end

		LAYER.nebula = function(P, rnd)
			local dv = P.v and P.v.Unit or dir(P.az or 0, P.el or 25)
			local rot0 = faceRot(dv)
			local lobes = P.lobes or 3
			local W, H = P.w or 40, P.h or 16
			for i = 1, lobes do
				local Q = {}
				for k, v in pairs(P) do Q[k] = v end
				local f = (i == 1) and 1 or lerp(0.5, 0.82, rnd:NextNumber())
				Q.w, Q.h = W * f, H * f
				Q.n = (P.n or 150) / lobes * ((i == 1) and 1.4 or 0.8)
				local v2 = dv
				if i > 1 then
					local off = rot0:VectorToWorldSpace(V3((rnd:NextNumber() - 0.5) * W * 0.5 * rad(1), (rnd:NextNumber() - 0.5) * H * 0.6 * rad(1), 0))
					v2 = (dv + off).Unit
				end
				local roll = rad((P.roll or 0) + (rnd:NextNumber() - 0.5) * (P.jit or 50))
				puffs(Q, v2, faceRot(v2) * CFrame.Angles(0, 0, roll), "Neb")
			end
		end

		LAYER.band = function(P, rnd)
			local az0, tilt = P.az or 30, rad(P.tilt or 55)
			local u = dir(az0, 0)
			local w = dir(az0 + 90, 0) * cos(tilt) + V3(0, sin(tilt), 0)
			local segs = P.segs or 8
			local width = P.width or 14
			local col = P.col or { C(200, 215, 255), C(255, 236, 205) }
			local totalN = P.n or 520
			local seg = math.pi / segs
			do   -- なめらかな光の帯: 大円ぞいに、ぼんやりしたビームの弧を重ねる (粒だけだと、点々に見えるので)
				local dd = D * 0.9865
				local function arcBeam(th0, th1, wdeg, c1, c2, tr)
					local a0, a1 = u * cos(th0) + w * sin(th0), u * cos(th1) + w * sin(th1)
					local t0, t1 = u * -sin(th0) + w * cos(th0), u * -sin(th1) + w * cos(th1)
					local part = anchor(V3(1, 1, 1))
					local A0, A1 = att(part, a0 * dd, t0, a0), att(part, a1 * dd, t1, a1)
					local kk = dd * (4 / 3) * tan((th1 - th0) / 4)
					beam(part, A0, A1, { w = U(wdeg, dd), col = cs({ c1, c2 }), tr = { { 0, tr }, { 0.5, tr }, { 1, tr } }, light = 1, seg = 24, c0 = kk, c1 = kk, tex = TEX.smoke })
					reg(part, ZERO, nil, IDENT)
				end
				local bw = P.width or 14
				local aGl = P.glow or 0.1       -- 帯のぼんやりした光の濃さ
				for _, r in ipairs({ { 0.02, math.pi / 2 + 0.02 }, { math.pi / 2 - 0.02, math.pi - 0.02 } }) do
					arcBeam(r[1], r[2], bw * 2.2, col[1], col[#col], 1 - aGl * 0.6)
					arcBeam(r[1], r[2], bw * 1.2, col[#col], col[1], 1 - aGl)
					if P.core then
						local cc = P.core
						arcBeam(r[1], r[2], bw * 0.55, cc[1], cc[#cc], 1 - aGl * 1.15)
					end
				end
			end
			for k = 1, segs do
				local th = (k - 0.5) / segs * math.pi
				local c = u * cos(th) + w * sin(th)
				if c.Y > 0.03 then
					local tg = (u * -sin(th) + w * cos(th)).Unit
					local nrm = c:Cross(tg)
					local rot = CFrame.fromMatrix(ZERO, tg, nrm, c)
					puffs({ w = deg(seg) * 1.4, h = width, n = totalN / segs, size = P.size or { 1.6, 3.6 }, col = { col[((k - 1) % #col) + 1], col[(k % #col) + 1] }, a = P.a or 0.9, em = P.em or 0.9, d = 0.985 }, c, rot, "Band")
					if P.dust ~= false then
						local c2 = (c + nrm * ((rnd:NextNumber() - 0.5) * 0.06)).Unit
						puffs({ w = deg(seg) * 1.3, h = width * 0.32, n = totalN / segs * 0.5, size = { 1.1, 2.6 }, col = { C(3, 4, 10) }, a = 0.88, dark = true, d = 0.985 }, c2, rot, "Dust")
					end
				end
			end
			if P.core then
				local rot = CFrame.fromMatrix(ZERO, u, w:Cross(u), w)
				puffs({ w = P.coreW or 36, h = width * 1.5, n = totalN * 0.35, size = { 2.2, 5 }, col = P.core, a = 0.9, em = 1, d = 0.984 }, w, rot, "Core")
			end
		end

		LAYER.spiral = function(P, rnd)
			local dv = P.v and P.v.Unit or dir(P.az or 0, P.el or 30)
			local rot0 = faceRot(dv) * CFrame.Angles(0, 0, rad(P.roll or 0))
			local R = P.r or 12
			local arms, segs = P.arms or 2, P.segs or 7
			local useDust = P.dust ~= false
			if M.mobile then segs, useDust = max(3, floor(segs * 0.6 + 0.5)), false end   -- スマホは、うでの分けかたを へらし、ちりの筋は出さない
			local turns, tilt = P.turns or 0.85, P.tilt or 0.62
			local cols = P.col or { C(150, 182, 255), C(255, 170, 222) }
			local core = P.core or C(255, 232, 190)
			local totalN = P.n or 420
			local function xy(u, a)   -- うで a の、中心から u (0〜1) の所の 見かけの位置 (度)
				local r = R * (0.14 + 0.86 * u)
				local th = a * 6.2832 / arms + turns * 6.2832 * u
				return r * cos(th), r * sin(th) * tilt
			end
			local function at(x, y)
				local off = rot0:VectorToWorldSpace(V3(x * rad(1), y * rad(1), 0))
				return (dv + off).Unit
			end
			local sz = { max(R * 0.07, 0.4), max(R * 0.19, 1) }
			puffs({ w = R * 2.5, h = R * 2.5 * tilt, n = totalN * 0.22, size = { sz[2], sz[2] * 2.2 }, col = { cols[1], core:Lerp(cols[1], 0.5) }, a = 0.95, em = 0.45, d = 0.9835, under = false }, dv, rot0, "Disc")
			for a = 0, arms - 1 do
				for j = 1, segs do
					local u0, u1 = (j - 1) / segs, j / segs
					local um = (u0 + u1) / 2
					local x0, y0 = xy(u0, a)
					local x1, y1 = xy(u1, a)
					local xm, ym = xy(um, a)
					local segLen = sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
					local ang = math.atan2(y1 - y0, x1 - x0)
					local armW = R * (0.13 + 0.13 * um) * (0.6 + 0.4 * tilt)
					local v = at(xm, ym)
					local rot = faceRot(v) * CFrame.Angles(0, 0, ang + rad(P.roll or 0))
					local c1 = core:Lerp(cols[(a % #cols) + 1], min(1, um * 1.5))
					local c2 = core:Lerp(cols[((a + 1) % #cols) + 1], min(1, um * 1.2 + 0.1))
					local nArm = totalN / (arms * segs) * (1.5 - 0.9 * um)
					puffs({ w = segLen * 1.7, h = armW, n = nArm, size = sz, col = { c1, c2 }, a = 0.84, em = 0.95, d = 0.984, under = false }, v, rot, "Arm")
					if useDust then   -- うでの内がわに、暗いちりの筋
						local nx, ny = -(y1 - y0), (x1 - x0)
						local nl = max(sqrt(nx * nx + ny * ny), 1e-4)
						local off = armW * 0.55
						local v2 = at(xm + nx / nl * off, ym + ny / nl * off)
						puffs({ w = segLen * 1.5, h = armW * 0.38, n = nArm * 0.4, size = { sz[1], sz[2] * 0.8 }, col = { C(4, 4, 12) }, a = 0.9, dark = true, d = 0.9835 }, v2, rot, "Dust")
					end
				end
			end
			puffs({ w = R * 0.62, h = R * 0.62 * (0.55 + 0.45 * tilt), n = totalN * 0.3, size = { sz[2] * 0.7, sz[2] * 1.5 }, col = { core, core:Lerp(WHITE, 0.55) }, a = 0.78, em = 1, d = 0.983 }, dv, rot0, "Bulge")
		end

		local AUR = {   -- 色の見本 (下→上)
			green = { C(205, 255, 215), C(70, 255, 150), C(40, 215, 175), C(110, 70, 215) },
			teal = { C(190, 255, 235), C(60, 245, 205), C(50, 170, 235), C(120, 80, 230) },
			violet = { C(235, 200, 255), C(170, 100, 255), C(110, 80, 240), C(255, 90, 170) },
			crimson = { C(255, 230, 200), C(255, 90, 90), C(210, 40, 130), C(90, 30, 150) },
			ice = { C(225, 250, 255), C(110, 220, 255), C(90, 140, 255), C(170, 110, 255) },
		}
		M.AUR = AUR
		local function rayfield(cfg, rnd)
			local o = getO()
			local d = D * (cfg.d or 0.99)
			local n = max(6, floor(cfg.n * (0.4 + 0.6 * Qv) * (M.mobile and 0.7 or 1) + 0.5))
			local span = cfg.span
			local spacing = span / n
			local wid = cfg.wid or { 1.4, 2.8 }
			local cols = type(cfg.col) == "string" and AUR[cfg.col] or cfg.col or AUR.green
			local colSeq = (not cfg.cycle) and cs(cols) or nil
			local cols2 = cfg.col2 and (type(cfg.col2) == "string" and AUR[cfg.col2] or cfg.col2) or nil
			local colSeq2 = cols2 and cs(cols2) or nil   -- 3本に1本は、ちがう色あいにする (単色にならない)
			local pulse, pf, ps = cfg.pulse or 0.8, cfg.pf or 1.6, cfg.ps or 0.7   -- 光の波: カーテンの上を、明るい所が すべっていく
			local a = cfg.a or 0.34
			local taper = cfg.taper or 0.7
			local rays = {}
			local ph1, ph2, ph3 = rnd:NextNumber() * 6.28, rnd:NextNumber() * 6.28, rnd:NextNumber() * 6.28
			for i = 1, n do
				local s = (i - 0.5) / n
				local w = U(cfg.wdeg and pick(rnd, cfg.wdeg) or spacing * pick(rnd, wid), d)
				local tr0 = 1 - a * lerp(0.45, 1, rnd:NextNumber())
				local a0, a1 = att(o, ZERO), att(o, ZERO)
				local cseq = ((colSeq2 and i % 3 == 0) and colSeq2) or colSeq or CS(cols[((i - 1) % #cols) + 1])
				local trs = ns({ { 0, tr0 + (1 - tr0) * 0.55 }, { 0.05, tr0 }, { 0.3, tr0 + (1 - tr0) * 0.35 }, { 0.65, tr0 + (1 - tr0) * 0.78 }, { 1, 1 } })
				local b = beam(o, a0, a1, { w0 = w, w1 = w * taper, col = cseq, light = 1, tr = nil })
				try(b, "Transparency", trs)
				local hb
				if cfg.halo ~= false then
					hb = beam(o, a0, a1, { w0 = w * 2.8, w1 = w * 2.8 * taper, col = cseq, light = 1, tr = nil })
					try(hb, "Transparency", ns({ { 0, 1 - (1 - tr0) * 0.28 }, { 0.05, 1 - (1 - tr0) * 0.3 }, { 0.5, 1 - (1 - tr0) * 0.1 }, { 1, 1 } }))
				end
				rays[i] = { a0 = a0, a1 = a1, b = b, hb = hb, s = s, w = w, ph = rnd:NextNumber() * 6.28, hv = lerp(0.8, 1.15, rnd:NextNumber()), lean = (rnd:NextNumber() - 0.5) * 2 }
			end
			local spd, wave, folds = cfg.speed or 0.35, cfg.wave or 0, cfg.folds or 2
			local el0, hgt, lean = cfg.el or 10, cfg.hgt or 24, cfg.lean or 0
			local az0 = cfg.az or 0
			local nextT = 0
			local function update(t)
				for i = 1, n do
					local r = rays[i]
					local s = r.s
					local f1 = sin(folds * s * 6.283 + t * spd + ph1)
					local f2 = sin(folds * 2.1 * s * 6.283 - t * spd * 0.8 + ph2)
					local e0 = el0 + wave * (0.62 * f1 + 0.38 * f2)
					local pr = 0.5 + 0.5 * sin(pf * s * 6.283 - t * ps + ph3)
					local pk = 1 - pulse * (1 - pr)   -- 1 = 波の山 (明るく・高く・太く) / 小さいほど、波の谷
					local hh = hgt * r.hv * (0.86 + 0.14 * sin(t * 0.5 + r.ph) + 0.1 * f1) * (0.72 + 0.28 * pk)
					local az = az0 + (s - 0.5) * span + wave * 0.25 * f2
					r.a0.Position = dir(az, e0) * d
					r.a1.Position = dir(az + lean + r.lean * 2.5 + wave * 0.35 * f1, min(89, e0 + hh)) * d
					local sw = r.w * (0.86 + 0.2 * sin(t * (0.9 + 0.5 * r.hv) + r.ph)) * (0.5 + 0.5 * pk)
					r.b.Width0, r.b.Width1 = sw, sw * taper
					if r.hb then r.hb.Width0, r.hb.Width1 = sw * 2.8, sw * 2.8 * taper end
				end
			end
			update(0)
			tick(function(t)
				if t < nextT then return end
				nextT = t + (M.mobile and 0.07 or 0.04)   -- 1秒に20回ぐらい動かす
				update(t)
			end)
		end

		LAYER.curtain = function(P, rnd)
			rayfield({ az = P.az or 0, span = P.span or 110, n = P.n or 90, el = P.el or 12, hgt = P.hgt or 24, wave = P.wave or 4, folds = P.folds or 2.2,
				speed = P.speed or 0.35, col = P.col, col2 = P.col2, a = P.a or 0.34, d = P.d or 0.99, wid = P.wid, lean = P.lean or 0, taper = P.taper or 0.7, halo = P.halo,
				pulse = P.pulse, pf = P.pf, ps = P.ps }, rnd)
		end

		LAYER.arc = function(P)
			local d = D * (P.d or 0.99)
			local az = (P.at and P.at[1]) or 0
			local dv = dir(az, 0)
			local u = V3(cos(rad(az)), 0, sin(rad(az)))    -- 横向き (その方角に直角)
			local v = V3(0, 1, 0)
			local R = d * tan(rad(min(P.R or 38, 80)))
			local s = P.s or 0.85
			local base = dv * d + V3(0, d * tan(rad(P.y or -2)), 0)
			local o = getO()
			local bands = P.bands or { C(255, 60, 60), C(255, 160, 40), C(255, 235, 60), C(90, 220, 90), C(60, 170, 255), C(110, 90, 240), C(190, 90, 230) }
			local bw = U(P.bw or 1.2, d)
			local a = P.a or 0.35
			for i, col in ipairs(bands) do
				local rr = R - (i - 1) * bw * 0.95
				local h = rr * s * 1.3333
				local a0 = att(o, base - u * rr, v, u)
				local a1 = att(o, base + u * rr, v, u)
				beam(o, a0, a1, { w = bw, col = col, tr = { { 0, 1 }, { 0.07, a }, { 0.93, a }, { 1, 1 } }, light = P.light or 0.8, seg = 140, c0 = h, c1 = -h })   -- seg = 曲線をなんこの直線で描くか (多いほど なめらか。少ないと カクカクに見える)
			end
		end

		LAYER.glow = function(P)
			local d = D * (P.d or 0.99)
			local at = P.at or { 0, 10 }
			local getDir
			if at == "sun" then getDir = function() return Lighting:GetSunDirection() end
			elseif at == "moon" then getDir = function() return Lighting:GetMoonDirection() end end
			local dv = getDir and getDir() or dir(at[1], at[2])
			if dv.Magnitude < 0.5 then dv = dir(0, 20) end
			local W, H = P.w or 40, P.h or P.w or 40
			local k = max(1, math.ceil(W / 50))   -- 広いものは、横に何枚かならべる (1枚は、50度ぐらいまで)
			local ww = W / k
			local hh = min(H, 70)
			for i = 1, k do
				local da = rad((i - (k + 1) / 2) * ww)
				local frame = anchor(V3(1, 1, 1))
				sprite(frame, ZERO, { U(ww * (k > 1 and 1.12 or 1), d), U(hh, d) }, TEX.sun, P.col or WHITE, 1 - min(max((P.a or 0.5) * (k > 1 and 0.8 or 1), 0), 1), 1)
				local function turn(v)   -- 横にずらす (まっすぐ上や下の時は、ずらさない)
					if k == 1 or da == 0 then return v end
					local c, sn = cos(da), sin(da)
					return V3(v.X * c + v.Z * sn, v.Y, -v.X * sn + v.Z * c)
				end
				if getDir then
					reg(frame, turn(dv) * d, function(self)
						local v = getDir()
						if v.Magnitude < 0.5 then return end
						v = turn(v)
						self.off, self.rot = v * d, faceRot(v)
					end, faceRot(turn(dv)))
				else
					reg(frame, turn(dv) * d, nil, faceRot(turn(dv)))
				end
			end
		end

		LAYER.haze = function(P, rnd)
			local segs = 12
			for k = 1, segs do
				local az = (k - 0.5) / segs * 360
				local dv = dir(az, P.y or 1)
				puffs({ w = 360 / segs * 1.4, h = P.h or 5, n = (P.n or 180) / segs, size = P.size or { 3.5, 8 }, col = P.col or { C(200, 210, 230) }, a = P.a or 0.93,
					em = P.em or 0.12, d = P.d or 0.95, life = 40, rs = 1, dark = (P.em or 0.12) <= 0 }, dv, faceRot(dv), "Haze")
			end
		end

		local SQ2L = sqrt(2)
		LAYER.orb = function(P, rnd)
			local d = D * (P.d or 0.97)
			local at = P.at
			local getDir
			if at == "sun" then getDir = function() return Lighting:GetSunDirection() end
			elseif at == "moon" then getDir = function() return Lighting:GetMoonDirection() end
			else
				local az0, el = (at and at[1]) or 0, (at and at[2]) or 30
				if P.orbit then
					getDir = function(t) return dir(az0 + t * P.orbit, el) end
				else
					local fixed = dir(az0, el)
					getDir = function() return fixed end
				end
			end
			local dv = getDir(0)
			if dv.Magnitude < 0.5 then dv = dir(0, 30) end
			local kind = P.kind or "planet"
			local size = min(U(P.deg or 6, d), 1900)      -- 直径 (studs)
			local R = size / 2
			local col = P.col or WHITE
						local frame = anchor(V3(1, 1, 1))              -- カメラのほうを向く枠 (中の部品は、これといっしょに動く)
			local ringMotes, ringGeom = nil, nil           -- 輪の上を回る、光の粒 (輪が うごいて見える)
			local kids = {}
			local function vo(x, y, z) return V3(-x, y, -z) end   -- 見る人から見た (右, 上, 手前) → 枠の中の向き
			local function disc(x, y, z, dia, c, tr, mat)         -- 平らな円ばん
				local part = anchor(V3(1, max(dia, 0.5), max(dia, 0.5)), { Shape = enum("PartType", "Cylinder"), Color = c, Material = enum("Material", mat or "Neon"), Transparency = tr or 0 })
				kids[#kids + 1] = { p = part, lcf = CF(vo(x, y, z)) * CFrame.Angles(0, rad(90), 0) }
				return part
			end
			local function bar(y, w, h, z, c)                      -- 平らな横長の板 (しま模様)
				local part = anchor(V3(max(w, 0.5), max(h, 0.5), 1), { Color = c, Material = enum("Material", "Neon"), Transparency = 0 })
				kids[#kids + 1] = { p = part, lcf = CF(vo(0, y, z)) }
				return part
			end
			local hl = P.halo
			local function halo(zk)
				if not hl then return end
				sprite(frame, vo(0, 0, R * zk), size * (hl[2] or 2.6), TEX.sun, hl[1] or col, 1 - min(max(hl[3] or 0.6, 0), 1), 1)
			end
			if kind == "moon" then
				halo(-0.2)
				sprite(frame, ZERO, size * 1.1, TEX.moon, col, P.tr or 0, 1)
			elseif kind == "sun" then
				halo(0.3)
				sprite(frame, vo(0, 0, R * 0.25), size * 4.2, TEX.sun, col, 0.6, 1)
				sprite(frame, vo(0, 0, R * 0.2), size * 2.3, TEX.sun, P.lit or WHITE, 0.3, 1)
				disc(0, 0, 0, size, col, 0)
				disc(0, 0, R * 0.02, size * 0.84, col:Lerp(WHITE, 0.45), 0.35)
				disc(0, 0, R * 0.04, size * 0.62, (P.lit or WHITE), 0.45)
				disc(0, 0, R * 0.06, size * 0.38, WHITE, 0.55)
			elseif kind == "bubble" then   -- しゃぼん玉: うすい光のからだ + ふちの円 + きらっとした光
				local ec = col:Lerp(WHITE, 0.55)
				sprite(frame, vo(0, 0, R * 0.1), size * 1.04, TEX.sun, col, 0.8, 1)
				for _, side in ipairs({ 1, -1 }) do
					local ax, up = vo(0, side, 0), vo(1, 0, 0)
					local a0 = att(frame, vo(-R, 0, 0), ax, up)
					local a1 = att(frame, vo(R, 0, 0), ax, up)
					beam(frame, a0, a1, { w = max(size * 0.03, 1), col = ec, tr = { { 0, 0.3 }, { 1, 0.3 } }, light = 1, seg = 72, c0 = R * 1.3333, c1 = -R * 1.3333 })
				end
				sprite(frame, vo(-R * 0.38, R * 0.4, -1), size * 0.3, TEX.spark, WHITE, 0.1, 1)
				sprite(frame, vo(R * 0.3, -R * 0.45, -1), size * 0.14, TEX.spark, ec, 0.3, 1)
			elseif kind == "heart" then   -- ハート: ひし形 + 上の2つの円 (ほんのり光る)
				halo(0.3)
				local s = size / 1.707
				local function heart(k, c, tr, dz)
					local q = s * k
					local o2 = q / (2 * SQ2L)
					local part = anchor(V3(q, q, 1), { Color = c, Material = enum("Material", "Neon"), Transparency = tr })
					kids[#kids + 1] = { p = part, lcf = CF(vo(0, 0, dz)) * CFrame.Angles(0, 0, rad(45)) }
					disc(-o2, o2, dz, q, c, tr)
					disc(o2, o2, dz, q, c, tr)
				end
				heart(1, col, 0, 0)
				heart(0.66, col:Lerp(WHITE, 0.45), 0.35, R * 0.03)
				sprite(frame, vo(-R * 0.34, R * 0.42, R * 0.1), size * 0.22, TEX.spark, WHITE, 0.15, 1)
			elseif kind == "star" then
				halo(0.3)
				sprite(frame, vo(0, 0, R * 0.1), size * 2.6, TEX.sun, col, 0.35, 1)
				sprite(frame, vo(0, 0, R * 0.05), size * 1.3, TEX.sun, col:Lerp(WHITE, 0.4), 0.2, 1)
				disc(0, 0, 0, size * 0.3, WHITE, 0.1)
			else   -- planet
				local lit = P.lit or col:Lerp(WHITE, 0.42)
				local dark = P.dark or col:Lerp(BLACK, 0.7)
				local L = P.light or { -0.6, 0.55 }
				local ln = sqrt(L[1] * L[1] + L[2] * L[2])
				if ln < 0.01 then ln = 1 end
				local lx, ly = L[1] / ln, L[2] / ln
				halo(-0.6)
				if P.rim then disc(0, 0, -R * 0.05, size * (1 + P.rim[2]), P.rim[1], 0.05) end   -- 後ろのふち取り (ブラックホールのふち)
				disc(0, 0, 0, size, col, 0)                                   -- 本体
				local vg = P.vgrad
				if vg and #vg > 1 then                                        -- 下から上へ、色がかわる (レトロな太陽)
					local nb = P.nb or 16
					local th = size / nb
					for i = 1, nb do
						local f = (i - 0.5) / nb
						local sg = f * (#vg - 1)
						local i0 = min(floor(sg) + 1, #vg - 1)
						local c = vg[i0]:Lerp(vg[i0 + 1], sg - (i0 - 1))
						local y = -R + (i - 0.5) * th
						local ye = min(R * 0.995, abs(y) + th * 0.5)
						local half = sqrt(max(R * R - ye * ye, 1))
						bar(y, 2 * half * 0.99, th * 1.02, R * 0.008, c)
					end
				end
				local bands = P.bands
				if bands and #bands > 0 then                                  -- しま模様 (ガスの惑星)
					local nb = #bands * 2 + 1
					local th = size / nb
					for i = 1, nb do
						local y = -R + (i - 0.5) * th
						local ye = min(R * 0.995, abs(y) + th * 0.5)
						local half = sqrt(max(R * R - ye * ye, 1))
						bar(y, 2 * half * 0.99, th * 1.02, R * 0.008, bands[((i - 1) % #bands) + 1])
					end
				end
				if not P.flat then
					disc(0, 0, R * 0.02, size, dark, 0.4)                     -- 夜がわのかげ
					local steps = P.steps or 7
					local sk = 0.875 / steps
					for i = 1, steps do                                       -- 光が当たる側を、少しずつ明るくする
						local r = R * (1 - sk * i)
						local off = (R - r) * 0.92
						disc(lx * off, ly * off, R * (0.03 + 0.006 * i), r * 2, lit, 1 - 0.13 * 7 / steps * 1.0)
					end
				end
				local rg = P.ring
				if rg then
					local Rr = R * (rg[2] or 1.9)
					local tilt = rad(rg[3] or -16)
					local k = rg[5] or 0.26
					local u = V3(cos(tilt), sin(tilt), 0)
					local w = V3(-sin(tilt), cos(tilt), 0)
					local nb = rg[4] or 3
					local wd = max(R * 0.15, 1)
					for b = 1, nb do
						local rr = Rr * (1 - (b - 1) * 0.1)
						local c = rg[1]
						if typeof(c) == "table" and #c > 0 then c = c[((b - 1) % #c) + 1] end
						local tr = min(0.1 + 0.1 * b, 0.7)
						local bb = rr * k * 1.3333
						for _, side in ipairs({ 1, -1 }) do                  -- 1 = 奥がわ (上の弧) / -1 = 手前がわ (下の弧)
							local z = (side == 1) and -(R * 0.5) or (R * 0.7)
							local ax = vo(w.X * side, w.Y * side, 0)
							local up = vo(u.X, u.Y, 0)
							local a0 = att(frame, vo(-rr * u.X, -rr * u.Y, z), ax, up)
							local a1 = att(frame, vo(rr * u.X, rr * u.Y, z), ax, up)
							beam(frame, a0, a1, { w = wd * (1.1 - 0.12 * b), col = c or WHITE, tr = { { 0, tr }, { 0.5, tr }, { 1, tr } }, light = 0.5, seg = 110, c0 = bb, c1 = -bb })
						end
					end
					local nM = floor((P.rn or 30) * (0.4 + 0.6 * Qv) + 0.5)
					if nM > 0 and P.rspin ~= false then
						ringMotes, ringGeom = {}, { u = u, w = w, k = k }
						local spin0 = P.rspin or 0.16
						for j = 1, nM do
							local band = ((j - 1) % nb) + 1
							local rr = Rr * (1 - (band - 1) * 0.1) * (0.95 + 0.1 * rnd:NextNumber())
							local c = rg[1]
							if typeof(c) == "table" and #c > 0 then c = c[((band - 1) % #c) + 1] end
							local sz = max(R * (0.035 + 0.05 * rnd:NextNumber()), 3)
							local _, a0, a1 = sprite(frame, ZERO, sz, TEX.spark, (c or WHITE):Lerp(WHITE, 0.5), 0.1 + 0.35 * rnd:NextNumber(), 1)
							ringMotes[#ringMotes + 1] = { rr = rr, th = rnd:NextNumber() * 6.2832, w = spin0 * (Rr / rr) ^ 1.5 * (0.85 + 0.3 * rnd:NextNumber()), a0 = a0, a1 = a1, hs = sz * 0.5 }
						end
					end
				end
			end
			local moving = (at == "sun" or at == "moon" or P.orbit ~= nil or P.bob ~= nil)
			local dynamic = moving or ringMotes ~= nil
			local it
			if dynamic then
				local bob = d * tan(rad(P.bob or 0))
				local ph = P.ph or 0
				it = reg(frame, dv * d, function(self, t)
					if moving then
						local v = getDir(t)
						if v.Magnitude < 0.5 then v = dir(0, 30) end
						self.off = v * d + V3(0, bob * sin(t * 0.5 + ph), 0)
						self.rot = faceRot(v)
					end
					if ringMotes then   -- 輪の粒を、楕円にそって まわす (奥 = 惑星のうしろ / 手前 = 惑星の前)
						local g = ringGeom
						for j = 1, #ringMotes do
							local m = ringMotes[j]
							local th = m.th + m.w * t
							local cs, sn = cos(th), sin(th)
							local x = m.rr * (cs * g.u.X + g.k * sn * g.w.X)
							local y = m.rr * (cs * g.u.Y + g.k * sn * g.w.Y)
							local z = (sn > 0) and (-(R * 0.5) - 1) or (R * 0.7 + 1)
							local pp = vo(x, y, z)
							m.a0.Position = pp + V3(0, m.hs, 0)
							m.a1.Position = pp - V3(0, m.hs, 0)
						end
					end
				end, (not moving) and faceRot(dv) or nil)
			else
				it = reg(frame, dv * d, nil, faceRot(dv))
			end
			it.kids = kids
			it.cull = true
		end

		local DRIFT = {
			snow = { tex = "smoke", size = { 0.35, 0.8 }, life = { 6, 9 }, acc = V3(0, -2.2, 0), speed = { 0, 2 }, col = { C(255, 255, 255) }, tr = { { 0, 1 }, { 0.1, 0.1 }, { 0.9, 0.2 }, { 1, 1 } }, light = 0.2, rate = 80, up = 1 },
			rain = { tex = "smoke", size = { 0.2, 0.4 }, life = { 0.8, 1.1 }, acc = V3(0, -120, 0), speed = { 40, 55 }, col = { C(200, 225, 255) }, tr = { { 0, 0.4 }, { 1, 0.7 } }, light = 0.5, rate = 240, up = 1, squash = { { 0, 0.85 }, { 1, 0.85 } }, orient = "FacingCameraWorldUp" },
			embers = { tex = "spark", size = { 0.35, 0.8 }, life = { 3, 5 }, acc = V3(0, 3, 0), speed = { 1, 6 }, col = { C(255, 240, 160), C(255, 120, 30), C(120, 30, 10) }, tr = { { 0, 1 }, { 0.15, 0.05 }, { 0.8, 0.3 }, { 1, 1 } }, light = 1, rate = 50, up = 0, spread = 180 },
			fireflies = { tex = "smoke", size = { 0.5, 1.0 }, life = { 5, 8 }, acc = V3(0, 0.3, 0), speed = { 0.5, 2.5 }, col = { C(230, 255, 130), C(190, 255, 90) }, tr = { { 0, 1 }, { 0.2, 0.15 }, { 0.5, 0.6 }, { 0.8, 0.15 }, { 1, 1 } }, light = 1, rate = 14, up = 0, spread = 180 },
			bubbles = { tex = "smoke", size = { 0.5, 1.8 }, life = { 6, 10 }, acc = V3(0, 1.8, 0), speed = { 0.5, 2 }, col = { C(190, 240, 255) }, tr = { { 0, 1 }, { 0.12, 0.55 }, { 0.8, 0.7 }, { 1, 1 } }, light = 0.6, rate = 28, up = 0, spread = 180 },
			dust = { tex = "smoke", size = { 0.35, 1.0 }, life = { 6, 10 }, acc = ZERO, speed = { 0.5, 3 }, col = { C(255, 230, 170) }, tr = { { 0, 1 }, { 0.2, 0.7 }, { 0.8, 0.8 }, { 1, 1 } }, light = 0.5, rate = 40, up = 0, spread = 180 },
			spores = { tex = "smoke", size = { 0.5, 1.2 }, life = { 6, 10 }, acc = V3(0, 0.6, 0), speed = { 0.5, 2.5 }, col = { C(150, 255, 190), C(200, 160, 255) }, tr = { { 0, 1 }, { 0.2, 0.3 }, { 0.8, 0.5 }, { 1, 1 } }, light = 1, rate = 24, up = 0, spread = 180 },
			confetti = { tex = "spark", size = { 0.5, 0.9 }, life = { 5, 8 }, acc = V3(0, -3.5, 0), speed = { 1, 5 }, col = { C(255, 90, 140), C(255, 220, 70), C(90, 210, 255), C(160, 120, 255) }, tr = { { 0, 1 }, { 0.1, 0.05 }, { 0.9, 0.1 }, { 1, 1 } }, light = 0.6, rate = 40, up = 1, spread = 180, rs = 200 },
			sparkle = { tex = "spark", size = { 0.5, 1.4 }, life = { 2, 4 }, acc = ZERO, speed = { 0, 1 }, col = { C(255, 255, 255), C(255, 230, 255) }, tr = { { 0, 1 }, { 0.2, 0.1 }, { 0.8, 0.3 }, { 1, 1 } }, light = 1, rate = 36, up = 0, spread = 180, rs = 60 },
			ash = { tex = "smoke", size = { 0.4, 1.0 }, life = { 6, 9 }, acc = V3(0, -1.2, 0), speed = { 0, 2 }, col = { C(120, 110, 110), C(70, 65, 65) }, tr = { { 0, 1 }, { 0.15, 0.4 }, { 0.85, 0.5 }, { 1, 1 } }, light = 0, rate = 45, up = 1, influence = 1 },
			petals = { tex = "smoke", size = { 0.4, 0.9 }, life = { 9, 13 }, acc = V3(0, -1.0, 0), speed = { 0.5, 3 }, col = { C(255, 190, 210), C(255, 225, 235), C(250, 160, 190) }, tr = { { 0, 1 }, { 0.1, 0.25 }, { 0.9, 0.3 }, { 1, 1 } }, light = 0.15, rate = 45, up = 1, spread = 180, rs = 120 },
			leaves = { tex = "smoke", size = { 0.5, 1.0 }, life = { 8, 12 }, acc = V3(0, -1.6, 0), speed = { 0.5, 3 }, col = { C(255, 150, 40), C(220, 70, 30), C(250, 200, 60) }, tr = { { 0, 1 }, { 0.1, 0.2 }, { 0.9, 0.3 }, { 1, 1 } }, light = 0.1, rate = 32, up = 1, spread = 180, rs = 150 },
			bokeh = { tex = "smoke", size = { 1.5, 4 }, life = { 8, 12 }, acc = V3(0, 0.5, 0), speed = { 0.3, 1.5 }, col = { C(255, 190, 215), C(255, 235, 245) }, tr = { { 0, 1 }, { 0.25, 0.8 }, { 0.75, 0.85 }, { 1, 1 } }, light = 0.9, rate = 8, up = 0, spread = 180, rs = 0 },
			mist = { tex = "smoke", size = { 14, 26 }, life = { 8, 12 }, acc = ZERO, speed = { 0.5, 2 }, col = { C(235, 240, 250) }, tr = { { 0, 1 }, { 0.3, 0.9 }, { 0.7, 0.92 }, { 1, 1 } }, light = 0.2, rate = 5, up = 0, spread = 180, influence = 0.6, rs = 5 },
		}
		M.DRIFT = DRIFT
		LAYER.drift = function(P)
			local kind = DRIFT[P.kind or "snow"] or DRIFT.snow
			local area = P.area or 90
			local hh = P.h or 45
			local yy = (kind.up == 1) and hh or 2
			local p = anchor(V3(area, (kind.up == 1) and 2 or hh, area))
			local sz = kind.size
			emit(p, {
				name = "Drift", tex = TEX[kind.tex], shape = "Box", style = "Volume", rate = kind.rate * (P.k or 1), life = kind.life,
				size = { { 0, sz[1] }, { 0.5, sz[2], (sz[2] - sz[1]) * 0.4 }, { 1, sz[1] } },
				tr = kind.tr, col = P.col or kind.col, light = kind.light, acc = kind.acc, speed = kind.speed, spread = kind.spread or 20, lock = false,
				influence = kind.influence, rs = kind.rs or 20, squash = kind.squash, orient = kind.orient,
			})
			reg(p, V3(0, yy, 0))
		end

		LAYER.ridge = function(P, rnd)
			local kind = P.kind or "hill"
			local rows = max(1, P.rows or 1)
			local cols = P.col or { C(14, 18, 34) }
			local cFar, cNear = cols[1], cols[2] or cols[1]
			local az0, az1 = P.az0 or 0, P.az1 or 360
			local span = az1 - az0
			local H = P.h or { 1.2, 4 }
			local yb = P.y or -2
			local smooth, neon = enum("Material", "SmoothPlastic"), enum("Material", "Neon")
			local ballT = enum("PartType", "Ball")
			local function solid(off, size, rot, c, extra)
				local pr = { Color = c, Material = smooth, Transparency = 0 }
				if extra then for k, v in pairs(extra) do pr[k] = v end end
				local p = anchor(V3(min(size.X, 2040), min(size.Y, 2040), min(size.Z, 2040)), pr)
				reg(p, off, nil, rot).cull = true
				return p
			end
			for row = 1, rows do
				local t = (rows == 1) and 1 or (row - 1) / (rows - 1)   -- 0 = いちばん奥 / 1 = いちばん手前
				local d = D * (P.d or 0.92) * lerp(1.035, 1.0, t)
				local hk = lerp(1.0, 0.6, t)
				local function Y(g) return d * tan(rad(g)) end
				local col1 = cFar:Lerp(cNear, t)
				local n = max(3, floor((P.n or floor(span / 9)) * (0.6 + 0.4 * Qv) + 0.5))
				local sw = d * rad(span / n)                               -- 1つぶんの、横の長さ
				local function diamond(base, rot, cx, cy, half, thick, c, extra)   -- 45度かたむけた四角 (先が上を向く)。half = 中心から先までの高さ
					local s = half * SQ2L
					return solid(base + rot:VectorToWorldSpace(V3(cx, cy, 0)), V3(s, s, thick), rot * CFrame.Angles(0, 0, rad(45)), c, extra)
				end
				if kind == "castle" then
					if row == rows then
						local dv = dir(P.at or 200, 0)
						local rot = faceRot(dv)
						local base = dv * d + V3(0, Y(yb), 0)
						local s = Y(H[2]) / 110 * (P.scale or 1)
						local H0 = 110
						local function put(lx, ly, lz, sx, sy, sz, c, rr, extra)
							return solid(base + rot:VectorToWorldSpace(V3(lx, ly, lz)), V3(sx, sy, sz), rot * (rr or IDENT), c, extra)
						end
						local c1, c2 = cNear, cNear:Lerp(WHITE, 0.12)
						put(0, (H0 * 0.5 - 20) * s, 0, 130 * s, (H0 + 40) * s, 60 * s, c1)
						put(0, (H0 + 28) * s, 0, 70 * s, 70 * s, 70 * s, c2, CFrame.Angles(0, 0, rad(45)))
						for _, sx in ipairs({ -1, 1 }) do
							put(sx * 110 * s, (H0 * 0.4) * s, 0, 40 * s, (H0 * 0.8 + 40) * s, 40 * s, c1)
							put(sx * 110 * s, (H0 * 0.8 + 34) * s, 0, 44 * s, 44 * s, 44 * s, c2, CFrame.Angles(0, 0, rad(45)))
							put(sx * 190 * s, (H0 * 0.18) * s, 0, 120 * s, (H0 * 0.36 + 40) * s, 40 * s, c1)
						end
						if P.glow then
							for i = 1, 5 do
								put(lerp(-60, 60, (i - 1) / 4) * s, (H0 * 0.55) * s, -31 * s, 9 * s, 14 * s, 1, P.glow[((i - 1) % #P.glow) + 1], nil, { Material = neon })
							end
						end
					end
				else
					for i = 1, n do
						local az = az0 + (i - 0.5) / n * span + (rnd:NextNumber() - 0.5) * (span / n) * 0.7
						local dv = dir(az, 0)
						local dd = d + (rnd:NextNumber() - 0.5) * d * 0.03
						local rot = faceRot(dv)
						local c = col1:Lerp(BLACK, rnd:NextNumber() * 0.1)
						local base = dv * dd + V3(0, Y(yb), 0)
						local hh = lerp(H[1], H[2], rnd:NextNumber()) * hk
						local h = Y(hh)
						if kind == "hill" or kind == "dune" then
							local bw = h * lerp(2.0, 3.6, rnd:NextNumber()) * (kind == "dune" and 1.7 or 1)    -- 底の半分の幅
							local Rb = (bw * bw + h * h) / (2 * h)
							if Rb > 1000 then
								Rb = 1000
								bw = sqrt(max(2 * Rb * h - h * h, 1))
							end
							solid(base + V3(0, h - Rb, 0), V3(2 * Rb, 2 * Rb, 2 * Rb), IDENT, c, { Shape = ballT })
							statics[#statics].ball = { base = base, R = Rb, h = h, bw = bw, s = 1 }
						elseif kind == "peak" then
							local th = 30
							diamond(base, rot, 0, 0, h, th, c)
							for _, sx in ipairs({ -1, 1 }) do                   -- 肩 (小さい山) を左右にかさねる
								local hs = h * lerp(0.35, 0.65, rnd:NextNumber())
								diamond(base, rot, sx * h * lerp(0.6, 0.95, rnd:NextNumber()), 0, hs, th, c:Lerp(WHITE, 0.03))
							end
							if P.cap then
								local hs = h * 0.3
								local pc = diamond(base, rot, 0, h - hs, hs, th, P.cap[1], { Material = P.cap[2] and neon or smooth })
								local last = statics[#statics]
								last.off = last.off + rot:VectorToWorldSpace(V3(0, 0, -4))
							end
						elseif kind == "pine" then
							local th = 20
							local tiers = { { 0.24, 0.24 }, { 0.5, 0.2 }, { 0.76, 0.17 } }   -- {中心の高さ, 半分の高さ} (h にかける)
							for _, tr in ipairs(tiers) do
								diamond(base, rot, 0, h * tr[1], h * tr[2], th, c)
							end
						elseif kind == "crystal" then   -- 水晶の柱 (まんなかが高く、左右に小さいのがよりそう)
							local mat = { Material = neon, Transparency = 0.28 }
							local function shard(ox, hs, lean_)
								local ln = rad(lean_)
								local w = hs * 0.2
								local up = V3(-sin(ln), cos(ln), 0)
								local rl = rot * CFrame.Angles(0, 0, ln)
								local pcol = c:Lerp(WHITE, rnd:NextNumber() * 0.25)
								solid(base + rot:VectorToWorldSpace(V3(ox, 0, 0) + up * (hs / 2)), V3(w, hs, 18), rl, pcol, mat)
								solid(base + rot:VectorToWorldSpace(V3(ox, 0, 0) + up * (hs + w * 0.25)), V3(w, w, 18), rl * CFrame.Angles(0, 0, rad(45)), pcol, mat)
							end
							shard(0, h, (rnd:NextNumber() - 0.5) * 14)
							shard(-h * 0.22, h * 0.6, -14 - rnd:NextNumber() * 8)
							shard(h * 0.2, h * 0.45, 12 + rnd:NextNumber() * 8)
						elseif kind == "city" then
							local bw = sw * lerp(0.55, 1.0, rnd:NextNumber())
							local bd = lerp(26, 50, rnd:NextNumber())
							solid(base + rot:VectorToWorldSpace(V3(0, (h - Y(4)) / 2, 0)), V3(bw, h + Y(4), bd), rot, c)
							if P.glow and rnd:NextNumber() < 0.65 then
								local gc = P.glow[floor(rnd:NextNumber() * #P.glow) + 1]
								local ly = lerp(0.2, 0.9, rnd:NextNumber()) * h
								solid(base + rot:VectorToWorldSpace(V3(0, ly - 5, -(bd / 2 + 0.6))), V3(bw * 0.8, max(h * 0.025, 1.2), 1), rot, gc, { Material = neon })
							end
						end
					end
					local nseg = max(2, math.ceil(span / 30))
					for i = 1, nseg do
						local az = az0 + (i - 0.5) / nseg * span
						local dv = dir(az, 0)
						local rot = faceRot(dv)
						local w = 2 * d * tan(rad(span / nseg / 2)) * 1.08
						local hgt = Y(9)
						solid(dv * d + V3(0, Y(yb) - hgt / 2 + Y(0.15), 0) + rot:VectorToWorldSpace(V3(0, 0, 8)), V3(w, hgt, 30), rot, col1)
					end
				end
			end
		end

		LAYER.bars = function(P)
			local d = D * (P.d or 0.97) * 0.998
			local dv = dir(P.at[1], P.at[2])
			local rot = faceRot(dv)
			local r = min(U(P.deg or 12, d), 1900) / 2
			local n = P.n or 5
			for i = 1, n do
				local f = i / (n + 1)
				local y = -r * (0.08 + 0.84 * f)
				local th = r * (0.03 + 0.07 * f)
				local half = sqrt(max(r * r - y * y, 1))
				local p = anchor(V3(2 * half, th, 1), { Color = P.col or Color3.new(0, 0, 0), Material = enum("Material", "Neon"), Transparency = 0 })
				reg(p, dv * d + rot:VectorToWorldSpace(V3(0, y, -r * 0.08)), nil, rot)
			end
		end

		LAYER.streak = function(P, rnd)
			local o = getO()
			local d = D * 0.992
			local pool = {}
			local tcol = P.col or C(255, 226, 190)
			local wd = U(P.w or 0.32, d)
			local rv = P.radiant and dir(P.radiant[1], P.radiant[2]) or nil
			local useTrain = P.train ~= false
			local seq = cs({ tcol:Lerp(C(255, 110, 50), 0.55), tcol, WHITE })   -- しっぽ (橙) → 金色 → 頭 (白)
			for i = 1, (P.pool or 2) do
				local a0, a1, a2, g0, g1 = att(o, ZERO), att(o, ZERO), att(o, ZERO), att(o, ZERO), att(o, ZERO)
				local b = beam(o, a0, a1, { w0 = 0.3, w1 = wd, col = seq, light = 1, tr = { { 0, 1 }, { 0.7, 0.35 }, { 1, 0 } } })
				local ob = beam(o, a0, a1, { w0 = 0.3, w1 = wd * 3.6, col = tcol, light = 1, tr = { { 0, 1 }, { 0.6, 0.9 }, { 1, 0.62 } }, tex = TEX.smoke })   -- まわりの、ぼんやりした光
				local hb = beam(o, a2, a1, { w0 = wd * 1.6, w1 = wd * 1.6, col = C(255, 255, 255), light = 1, tr = { { 0, 0.45 }, { 1, 0.1 } } })
				local tb = useTrain and beam(o, g0, g1, { w = wd * 2, col = P.trainCol or C(190, 232, 214), light = 1, tr = { { 0, 1 }, { 0.5, 0.8 }, { 1, 1 } }, tex = TEX.smoke }) or nil
				b.Enabled, ob.Enabled, hb.Enabled = false, false, false
				if tb then tb.Enabled = false end
				local fl, f0, f1 = sprite(o, ZERO, wd * 10, TEX.spark, WHITE, 0.12, 1)   -- 頭の、きらっとした光 (使わない間は、はばを 0 にして、見えなくする)
				fl.Width0, fl.Width1 = 0, 0
				pool[i] = { a0 = a0, a1 = a1, a2 = a2, g0 = g0, g1 = g1, b = b, ob = ob, hb = hb, tb = tb, fl = fl, f0 = f0, f1 = f1, on = false, tOn = false, k = 1 }
			end
			local nextT = (P.first or 2) + rnd:NextNumber() * 3
			local ev = P.every or { 4, 9 }
			local len, spd = rad(P.len or 12), P.speed or 38
			local trainLife = 1.4
			local function pt(s, th) return (s.v0 * cos(th) + s.tg * sin(th)) * d end   -- 空の上の大円にそった点 (th = 走った角度)
			local function stop(s, t, th)
				s.on = false
				s.b.Enabled, s.ob.Enabled, s.hb.Enabled = false, false, false
				s.fl.Width0, s.fl.Width1 = 0, 0
				if s.tb and s.tOn then s.tEnd, s.thEnd = t, th end   -- 筋は、このあと すこしだけ のこる
				if s.tb and not s.tOn then s.tb.Enabled = false end
			end
			tick(function(t)
				if t >= nextT then
					nextT = t + lerp(ev[1], ev[2], rnd:NextNumber()) / max(M.amount, 0.3)
					for _, s in ipairs(pool) do
						if not s.on and not s.tEnd then
							local v0, tg
							for _ = 1, 8 do   -- 出発点を えらぶ (地平線より、じゅうぶん上)
								if rv then
									local ang, rho = rnd:NextNumber() * 6.2832, rad(lerp(10, 62, rnd:NextNumber()))
									local e1 = rv:Cross(abs(rv.Y) > 0.9 and V3(1, 0, 0) or V3(0, 1, 0)).Unit
									local e2 = rv:Cross(e1)
									v0 = rv * cos(rho) + (e1 * cos(ang) + e2 * sin(ang)) * sin(rho)
									tg = (v0 - rv * v0:Dot(rv)).Unit   -- 放射点から、とおざかる向き
								else
									v0 = dir(rnd:NextNumber() * 360, lerp(18, 62, rnd:NextNumber()))
									local r = V3(rnd:NextNumber() - 0.5, -rnd:NextNumber() - 0.1, rnd:NextNumber() - 0.5)
									tg = (r - v0 * r:Dot(v0)).Unit
								end
								if v0.Y > 0.16 and (rv or tg.Y < 0.35) then break end
							end
							s.v0, s.tg, s.t0 = v0, tg, t
							s.big = rnd:NextNumber() < (P.big or 0.08)
							s.k = s.big and 1.8 or 1
							s.dur = lerp(0.55, 0.9, rnd:NextNumber()) * (s.big and 1.5 or 1)
							s.rate = rad(spd * lerp(0.85, 1.15, rnd:NextNumber()) * (s.big and 0.7 or 1))
							s.on, s.tOn = true, false
							s.b.Enabled, s.ob.Enabled, s.hb.Enabled = true, true, true
							break
						end
					end
				end
				for _, s in ipairs(pool) do
					if s.on then
						local k = t - s.t0
						local fade = 1 - (k / s.dur) ^ 3
						local th = s.rate * k
						local hv = pt(s, th)
						if k > s.dur or hv.Y < d * 0.03 then
							stop(s, t, th)
						else
							local L = len * s.k * min(1, k * 6) * (0.5 + 0.5 * fade)
							local w = wd * s.k
							s.a1.Position = hv
							s.a0.Position = pt(s, th - L)
							s.a2.Position = pt(s, th - L * 0.09)
							s.b.Width1 = w * fade
							s.ob.Width1 = w * 3.6 * fade
							s.hb.Width0, s.hb.Width1 = w * 1.6 * fade, w * 1.6 * fade
							local fs = w * 10 * fade * (0.8 + 0.2 * sin(k * 60))
							s.f0.Position, s.f1.Position = hv + V3(0, fs * 0.5, 0), hv - V3(0, fs * 0.5, 0)
							s.fl.Width0, s.fl.Width1 = fs, fs
							if s.tb and th - L > 0.02 then   -- しっぽが 出発点からはなれたら、そのあいだに、筋がのこる
								s.tOn = true
								s.g0.Position, s.g1.Position = pt(s, 0), pt(s, th - L)
								s.tb.Enabled = true
								s.tb.Width0, s.tb.Width1 = w * 2 * fade, w * 2 * fade
							end
						end
					end
					if s.tEnd then   -- のこった筋が、ゆっくり消える
						local u = (t - s.tEnd) / trainLife
						if u >= 1 then
							s.tb.Enabled, s.tEnd, s.tOn = false, nil, false
						else
							s.g1.Position = pt(s, s.thEnd)
							local ww = wd * s.k * 2 * (1 - u) ^ 2
							s.tb.Width0, s.tb.Width1 = ww, ww
						end
					end
				end
			end)
		end

		LAYER.fire = function(P, rnd)
			local cols = P.cols or { C(255, 90, 90), C(255, 220, 90), C(110, 200, 255), C(190, 120, 255), C(120, 255, 170) }
			local d = D * 0.965
			local rdeg = P.r or 7
			local sz = U(P.size or 0.55, d)
			local v0 = d * tan(rad(rdeg)) / 0.41       -- ブレーキ (drag 2.4) で、ひらく半径が rdeg になる速さ
			local shells = {}
			for i = 1, (P.shells or 3) do
				local p = anchor(V3(4, 4, 4))
				local e = emit(p, {
					name = "Firework", tex = TEX.spark, shape = "Sphere", style = "Surface", rate = 0, life = { 1.5, 2.1 }, speed = { v0 * 0.78, v0 }, drag = 2.4,
					size = { { 0, sz }, { 0.4, sz * 0.7 }, { 1, 0 } }, tr = { { 0, 0 }, { 0.6, 0.25 }, { 1, 1 } }, col = { cols[1] }, light = 1, acc = V3(0, -d * 0.0045, 0), lock = false,
				})
				local g = emit(p, {
					name = "FireGlow", tex = TEX.smoke, rate = 0, life = { 0.45, 0.6 }, speed = 0,
					size = { { 0, sz * 2 }, { 1, U(rdeg * 0.9, d) } }, tr = { { 0, 0.55 }, { 1, 1 } }, col = { cols[1] }, light = 1, lock = false,
				})
				shells[i] = { e = e, g = g, it = reg(p, ZERO), t0 = -99 }
			end
			local nextT = (P.first or 1) + rnd:NextNumber()
			local ev = P.every or { 0.8, 1.9 }
			local nPart = floor((P.n or 90) * Qv + 0.5)
			local k = 0
			tick(function(t, dt, pos)
				if t >= nextT then
					nextT = t + lerp(ev[1], ev[2], rnd:NextNumber()) / max(M.amount, 0.3)
					k = k % #shells + 1
					local s = shells[k]
					if t - s.t0 > 2.4 then
						s.t0 = t
						local az = P.az and (P.az + (rnd:NextNumber() - 0.5) * (P.spread or 140)) or rnd:NextNumber() * 360
						s.it.off = dir(az, lerp(24, 54, rnd:NextNumber())) * d
						place(s.it, pos)
						local c = cols[floor(rnd:NextNumber() * #cols) + 1]
						s.e.Color = CS({ CSK(0, WHITE), CSK(0.2, c), CSK(1, c:Lerp(BLACK, 0.5)) })
						s.g.Color = CS(c)
						s.g:Emit(1)
						s.e:Emit(nPart)
					end
				end
			end)
		end

		LAYER.flash = function(P, rnd)
			local o = getO()
			local d = D * 0.96
			local ev = P.every or { 5, 12 }
			local nextT = (P.first or 3) + rnd:NextNumber() * 3
			local N = 8
			local seg = {}
			local col = P.col or C(235, 230, 255)
			for i = 1, N do
				local a0, a1 = att(o, ZERO), att(o, ZERO)
				local core = beam(o, a0, a1, { w0 = U(0.22, d), w1 = U(0.16, d), col = WHITE, light = 1, tr = { { 0, 0 }, { 1, 0 } } })
				local gl = beam(o, a0, a1, { w0 = U(1.3, d), w1 = U(1.0, d), col = col, light = 1, tr = { { 0, 0.62 }, { 1, 0.7 } } })
				core.Enabled, gl.Enabled = false, false
				seg[i] = { a0 = a0, a1 = a1, core = core, gl = gl }
			end
			local t0, dur, kk = -9, 0.5, P.k or 1
			local function setLook(f)
				local L, B = M.look, M.base
				if not (L and B) then return end
				if f > 0 then
					L.brm = (B.brm or 1) + 0.9 * f * kk
					L.br = (B.br or 0) + 0.12 * f * kk
					L.bi = (B.bi or 0.4) + 1.2 * f * kk
				else
					L.brm, L.br, L.bi = B.brm, B.br, B.bi
				end
				if M.refresh then M.refresh() end
			end
			local function show(on)
				for _, s in ipairs(seg) do s.core.Enabled, s.gl.Enabled = on, on end
			end
			tick(function(t)
				if t >= nextT then
					nextT = t + lerp(ev[1], ev[2], rnd:NextNumber()) / max(M.amount, 0.3)
					t0 = t
					local az, el = rnd:NextNumber() * 360, lerp(44, 58, rnd:NextNumber())
					local prev = dir(az, el) * d
					for i = 1, N do
						local nx = dir(az + (rnd:NextNumber() - 0.5) * 6, lerp(el, 2, i / N)) * d
						seg[i].a0.Position, seg[i].a1.Position = prev, nx
						prev = nx
					end
				end
				local k = t - t0
				if k >= 0 and k < dur then
					local f = (k < 0.09) and 1 or (k < 0.16 and 0.2 or (k < 0.26 and 0.8 or max(0, 1 - (k - 0.26) / 0.24)))
					show(f > 0.15)
					M.flashed = true
					setLook(f)
				elseif M.flashed then
					M.flashed = false
					show(false)
					setLook(0)
				end
			end)
		end

		local function smoothstep(x, a, b)
			local u = (x - a) / (b - a)
			if u <= 0 then return 0 elseif u >= 1 then return 1 end
			return u * u * (3 - 2 * u)
		end
		LAYER.liveAurora = function(P, rnd)
			local A = P.asset
			local R = min(D * 0.96, 2000 / max(A.tnTop - A.tnBot, 0.2))   -- 板は 2048 studs までなので、遠すぎる時は、すこし手前へ
			local m = 24                                      -- 絵の左右のよゆう (横へゆれる分) (画素)
			local useW = A.W - 2 * m
			local spanUse = A.span * useW / A.W               -- 板がカバーする方位 (度)
			local nF = max(1, math.ceil(spanUse / 20))   -- 板の数 (すくないほど軽い。20度ぐらいなら、つなぎ目は見えない)
			local dAz = spanUse / nF
			local wS = 2 * R * tan(rad(dAz) / 2)
			local hBot, hTop = R * A.tnBot, R * A.tnTop
			local hS = hTop - hBot
			local K = A.K
			local winW = useW / nF
			local facets = {}
			for i = 1, nF do
				local azc = A.az - spanUse / 2 + (i - 0.5) * dAz
				local dh = dir(azc, 0)
				local p = anchor(V3(wS, hS, 0.2))
				reg(p, dh * R + V3(0, (hBot + hTop) / 2, 0), nil, faceRot(dh))
				local g = Instance.new("SurfaceGui")
				try(g, "Face", enum("NormalId", "Front"))
				try(g, "SizingMode", enum("SurfaceGuiSizingMode", "FixedSize"))
				try(g, "CanvasSize", V2(winW, A.H))
				try(g, "LightInfluence", 0)
				try(g, "AlwaysOnTop", false)
				try(g, "Brightness", 1.15)
				try(g, "MaxDistance", 1000000)
				g.Parent = p
				local labels, last = {}, {}
				for k = 1, K do
					local l = Instance.new("ImageLabel")
					l.BackgroundTransparency = 1
					l.BorderSizePixel = 0
					l.Size = UDim2.fromScale(1, 1)
					l.ImageTransparency = 1
					try(l, "ImageContent", A.contents[k])
					try(l, "ImageRectSize", V2(winW, A.H))
					try(l, "ImageRectOffset", V2(m + (i - 1) * winW, 0))
					l.ZIndex = k
					l.Parent = g
					labels[k], last[k] = l, 1
				end
				facets[i] = { labels = labels, last = last, x0 = m + (i - 1) * winW }
			end
			local ph = rnd:NextNumber() * 50
			local swayLast = 1e9
			local nextT, dirs, first = 0, {}, true
			for i = 1, nF do dirs[i] = dir(A.az - spanUse / 2 + (i - 0.5) * dAz, 0) end
			tick(function(t)
				if t < nextT then return end
				nextT = t + (M.mobile and 0.1 or 0.07)   -- 1秒に10〜14回だけ動かす (これより多いと、板が毎回かきなおされて、重くなる)
				local cam = workspace.CurrentCamera
				local look = cam and cam.CFrame.LookVector
				local per = 2 * (K - 1)
				local u = (t * 0.30 + ph) % per          -- 絵の番号の位置: 0〜K-1 を行ったりきたり
				if u > K - 1 then u = per - u end
				local sway = floor(sin(t * 0.21 + ph) * (m - 4) * 2 + 0.5) / 2   -- 横へのゆれ (画素)
				local moved = (sway ~= swayLast)
				swayLast = sway
				local pulse = 0.88 + 0.12 * sin(t * 0.37 + ph * 1.3)
				for i = 1, nF do
					if first or not look or look:Dot(dirs[i]) > 0 then   -- 見ている側の板だけ動かす (うしろの板は、そのまま)。さいしょの1回は、ぜんぶ
						local F = facets[i]
						local fl = 0.86 + 0.14 * sin(t * (0.9 + 0.13 * i) + i * 1.9 + ph)   -- 板ごとの ちらつき
						for k = 1, K do
							local w = 1 - abs(u - (k - 1))
							local tr = 1
							if w > 0 then tr = 1 - min(1, w * fl * pulse) end
							local l = F.labels[k]
							if abs(F.last[k] - tr) > 0.004 then
								F.last[k] = tr
								l.ImageTransparency = tr
							end
							if moved and w > 0 then l.ImageRectOffset = V2(F.x0 + sway, 0) end
						end
					end
				end
				first = false
			end)
		end

		LAYER.livePlanet = function(P, rnd)
			local A = P.asset
			local kit, sp = A.kit, A.p
			local o = getO()
			local d = D * 0.985
			local diam = U(sp.size or 10, d)
			local Rb, Rd = kit.Rb, kit.Rd
			local a = att(o, ZERO)
			local g = Instance.new("BillboardGui")
			g.Name = "Planet"
			local bsz = min(Rb * diam, 3600)
			g.Size = UDim2.new(bsz, 0, bsz, 0)
			try(g, "AlwaysOnTop", false)
			try(g, "LightInfluence", 0)
			try(g, "Adornee", a)
			g.Parent = a
			local function img(content, frac, z)
				local l = Instance.new("ImageLabel")
				l.BackgroundTransparency = 1
				l.BorderSizePixel = 0
				l.AnchorPoint = V2(0.5, 0.5)
				l.Position = UDim2.fromScale(0.5, 0.5)
				l.Size = UDim2.fromScale(frac, frac)
				try(l, "ImageContent", content)
				l.ZIndex = z
				l.Parent = g
				return l
			end
			local labels = { img(A.back, 1, 1), img(A.disc, Rd / Rb, 2) }
			if A.front then labels[3] = img(A.front, 1, 3) end
			local motes = nil
			local rgs = sp.ring
			if rgs and A.front then
				local nM = floor(26 * (0.4 + 0.6 * Qv) + 0.5)
				local rtilt, rrot = rad(rgs.tilt or 18), rad(rgs.rot or 12)
				local erat, crot, srot = sin(rtilt), cos(rrot), sin(rrot)
				local rin, rout = rgs.inner or 1.35, rgs.outer or 2.3
				local rc = rgs.col or { 215, 190, 150 }
				local base = Color3.fromRGB(rc[1], rc[2], rc[3]):Lerp(WHITE, 0.5)
				motes = {}
				for j = 1, nM do
					local f = Instance.new("Frame")
					f.BorderSizePixel = 0
					f.AnchorPoint = V2(0.5, 0.5)
					f.BackgroundColor3 = base
					local uc = Instance.new("UICorner")
					uc.CornerRadius = UDim.new(0.5, 0)
					uc.Parent = f
					local rho = rin + (rout - rin) * (0.06 + 0.88 * rnd:NextNumber())
					local dia = (0.035 + 0.05 * rnd:NextNumber()) / (2 * Rb)
					f.Size = UDim2.fromScale(dia, dia)
					f.Parent = g
					motes[#motes + 1] = { f = f, rho = rho, th = rnd:NextNumber() * 6.2832, w = 0.12 * (rout / rho) ^ 1.5 * (0.85 + 0.3 * rnd:NextNumber()), tr = 0.15 + 0.4 * rnd:NextNumber(), z = 0 }
				end
				local function moveMotes(t)
					for j = 1, #motes do
						local m = motes[j]
						local th = m.th + m.w * t
						local u0 = m.rho * cos(th)
						local v0 = erat * m.rho * sin(th)
						local X, Y = u0 * crot - v0 * srot, u0 * srot + v0 * crot
						m.f.Position = UDim2.fromScale(0.5 + X / (2 * Rb), 0.5 - Y / (2 * Rb))
						local z = (sin(th) < 0) and 4 or 1   -- 手前がわ (下) の粒は 惑星の前 / うしろがわ (上) の粒は 惑星のうしろ
						if z ~= m.z then
							m.z = z
							m.f.ZIndex = z
						end
					end
				end
				motes.move = moveMotes
			end
			local AX = dir(0, 41.7)    -- 天の北極 (北の空の、緯度ぶんの高さ)
			local function turn(v, th)
				local c, s = cos(th), sin(th)
				return v * c + AX:Cross(v) * s + AX * (AX:Dot(v) * (1 - c))
			end
			local dir0 = V3(kit.cx, kit.cy, kit.cz)
			local drift = sp.drift or 0.25      -- 空を動く速さ (度/秒)
			local spinRate = sp.rot or 6        -- 自転の速さ (度/秒)
			local T0 = A.T or 0                 -- 作りなおしても、続きから動く
			local period, bud = (M.mobile and 0.9 or 0.5), (M.mobile and 0.0015 or 0.002)   -- 円盤の描きなおしは、ゆっくり・少しずつ (自転はゆっくりなので、これで十分)
			local acc, running, shift, lastVis = 1, false, 0, -1
			local posT, curVis, inView = 0, 0, true
			tick(function(t, dt)
				local T = T0 + t
				A.T = T
				if t >= posT then   -- 位置・うすさは、1秒に10回で十分 (空をすすむのは、とてもゆっくり)
					posT = t + 0.1
					local v = turn(dir0, -rad(drift * T))   -- 東からのぼって、西へしずむ向き
					a.Position = v * d
					curVis = smoothstep(deg(asin(max(-1, min(1, v.Y)))), 1.5, 8)
					if abs(curVis - lastVis) > 0.01 then
						lastVis = curVis
						g.Enabled = curVis > 0.01
						for i = 1, #labels do labels[i].ImageTransparency = 1 - curVis end
						if motes then for j = 1, #motes do motes[j].f.BackgroundTransparency = 1 - curVis * (1 - motes[j].tr) end end
					end
					local cam = workspace.CurrentCamera
					inView = (not cam) or cam.CFrame.LookVector:Dot(v) > 0.3   -- 見ていない時は、円盤を描きなおさない
				end
				if curVis <= 0.01 or not inView then return end
				if motes then motes.move(T) end
				acc = acc + dt
				if not running and acc >= period and not M.planetBusy then   -- (惑星の絵の描きなおしは、いちどに 1つだけ: 惑星が何個あっても、重くならない)
					acc, running = 0, true
					M.planetBusy = true
					shift = -(spinRate * T / 360) * kit.TW   -- 絵の列の ずれ (自転)
				end
				if running and kit:render(shift, bud) then
					running = false
					M.planetBusy = false
					pcall(function() A.discImg:WritePixelsBuffer(V2(0, 0), V2(kit.disc.N, kit.disc.N), kit.disc.buf) end)
				end
			end)
		end

		local function live(t)
			local lv = cur and cur.live
			local L = M.look
			if not lv or not L then return end
			for _, a in ipairs(lv) do
				if a.kind == "hue" then
					L[a.key] = Color3.fromHSV((a.h0 + t * a.speed) % 1, a.s, a.v)
				elseif a.kind == "mix" then
					L[a.key] = a.c1:Lerp(a.c2, 0.5 + 0.5 * sin(t * a.speed))
				elseif a.kind == "pulse" then
					L[a.key] = lerp(a.a, a.b, 0.5 + 0.5 * sin(t * a.speed))
				end
			end
			if M.refresh then M.refresh() end
		end
		local function recover()   -- 置き場を消された時は、作りなおす (消され続ける時は、あきらめる)
			local now = os.clock()
			local n = 0
			for i = #rebuilds, 1, -1 do
				if now - rebuilds[i] > 10 then table.remove(rebuilds, i) else n = n + 1 end
			end
			if n >= 3 then
				warn("[PalletStudio] sky: 飾りが何度も消されたので、やめます。")
				M.clear()
				return
			end
			rebuilds[#rebuilds + 1] = now
			M.build(cur, M.look, M.base, true)
		end
		local probeAcc, shrinkAcc, lastBuild = 0, 0, -99
		local function frame(dt)
			if not cur then return end
			if dt > 0.1 then dt = 0.1 end
			clock = clock + dt * M.speed
			local cam = workspace.CurrentCamera
			if not cam then return end
			if not (root and alive(root)) then
				recover()
				return
			end
			if root.Parent ~= cam then pcall(function() root.Parent = cam end) end
			local pos = cam.CFrame.Position
			if M.auto then
				probeAcc = probeAcc + dt
				if probeAcc >= 2.5 then
					probeAcc = 0
					local far = reach(pos)
					if far then
						local want = distFor(far)
						local now = os.clock()
						if want > D * 1.12 and now - lastBuild > 3 then
							D, shrinkAcc = want, 0
							M.build(cur, M.look, M.base, true)
							return
						elseif want < D * 0.6 then
							shrinkAcc = shrinkAcc + 2.5
							if shrinkAcc >= 25 and now - lastBuild > 25 then
								D, shrinkAcc = want, 0
								M.build(cur, M.look, M.base, true)
								return
							end
						else
							shrinkAcc = 0
						end
						cullPass(pos)   -- 遠い壁のうしろになる飾りを、隠す / また出す
					end
				end
			end
			if (not lastPos) or (pos - lastPos).Magnitude > 0.6 then   -- 飾りは遠いので、0.6 studs ずれても、見た目は同じ
				lastPos = pos
				for i = 1, #statics do place(statics[i], pos) end
			end
			for i = #dyns, 1, -1 do
				local it = dyns[i]
				if it.fn(it, clock, dt) then
					table.remove(dyns, i)
				else
					place(it, pos)
				end
			end
			for i = #ticks, 1, -1 do
				if ticks[i](clock, dt, pos) then table.remove(ticks, i) end
			end
			if cur and cur.live then
				lookAcc = lookAcc + dt
				if lookAcc > 0.1 then
					lookAcc = 0
					live(clock)
				end
			end
		end
		local function sync()
			if cur and not bound then
				local ok = pcall(function() RunService:BindToRenderStep(BIND, Enum.RenderPriority.Camera.Value + 1, frame) end)   -- カメラが動いたあとに動かす
				if ok then
					bound = "bind"
				else
					local ok2, c = pcall(function() return RunService.RenderStepped:Connect(frame) end)
					if ok2 then
						conn = c
						bound = "conn"
					end
				end
			elseif not cur and bound then
				if bound == "bind" then
					pcall(function() RunService:UnbindFromRenderStep(BIND) end)
				elseif conn then
					conn:Disconnect()
					conn = nil
				end
				bound = nil
			end
		end
		local function wipe()
			M.planetBusy = false   -- (描きなおしの途中で消えた時も、つぎの惑星が描けるように)
			for pass = 1, 2 do   -- 隠してあった部品 (置き場から外してある) も、いっしょに消す
				local lst = (pass == 1) and statics or dyns
				for i = 1, #lst do
					local it = lst[i]
					if it.hidden then
						pcall(function() it.p:Destroy() end)
						if it.kids then
							for j = 1, #it.kids do local q = it.kids[j].p pcall(function() q:Destroy() end) end
						end
					end
				end
			end
			if root then pcall(function() root:Destroy() end) end
			root, O = nil, nil
			statics, dyns, ticks, emitters = {}, {}, {}, {}
			lastPos = nil
			stat = { parts = 0, emitters = 0, beams = 0, sprites = 0, atts = 0, load = 0 }
		end
		local function restoreLook()   -- 空の値を、飾りが動かす前にもどす (光った途中・色が動いた途中でやめた時)
			local L, B = M.look, M.base
			if L and B and (M.flashed or (cur and cur.live)) then
				for k, v in pairs(B) do L[k] = v end
				M.flashed = false
				if M.refresh then M.refresh() end
			end
		end

		function M.clear()
			restoreLook()
			cur = nil
			wipe()
			M.look, M.base, M.flashed = nil, nil, false
			sync()
		end
		function M.build(def, ov, base, keepD)
			wipe()
			cur = def
			M.look, M.base, M.flashed = ov, base, false
			Qv = (M.mobile and 0.55 or 1) * M.amount
			RCAP = M.mobile and 100 or 400
			clock, lookAcc, probeAcc, shrinkAcc = 0, 0, 0, 0
			local cam = workspace.CurrentCamera
			local pos = cam and cam.CFrame.Position or ZERO
			if not keepD then
				if M.auto then
					D = distFor(reach(pos))
				else
					D = min(DMAX, max(DMIN, M.fixedD or DMIN))
				end
			end
			lastBuild = os.clock()
			ensureRoot()
			for i, L in ipairs(def.layers or {}) do
				local fn = LAYER[L[1]]
				if fn then
					local ok, err = pcall(fn, L[2] or {}, Random.new((def.seed or 1) * 131 + i))
					if not ok then warn("[PalletStudio] sky layer " .. tostring(L[1]) .. ": " .. tostring(err)) end
				end
			end
			for i = 1, #statics do place(statics[i], pos) end
			lastPos = pos
			for i = #dyns, 1, -1 do
				local it = dyns[i]
				if it.fn(it, 0, 0) then table.remove(dyns, i) else place(it, pos) end
			end
			if M.auto then cullPass(pos) else SEC = nil end   -- (遠さを決めうちの時は、壁をはかっていないので、隠さない)
			sync()
		end
		function M.rebuild() if cur then M.build(cur, M.look, M.base) end end
		function M.setSpeed(v)
			M.speed = v
			for _, e in ipairs(emitters) do try(e, "TimeScale", v) end
		end
		function M.setDist(v) M.auto, M.fixedD = false, v end   -- 遠さを決めうちにする (しらべる時・テスト用)。M.auto = true で、自動にもどる
		function M.dist() return D end
		function M.active() return cur ~= nil end
		function M.stats() return stat end
		function M.root() return root end
		function M.counts() return { statics = #statics, dyns = #dyns, ticks = #ticks, emitters = #emitters } end
		M.LAYER = LAYER
		return M
	end)()
	local SG = (function()
local SG = (function()
	local M = {}
	local floor, sqrt, sin, cos, exp, abs, min, max, acos, asin = math.floor, math.sqrt, math.sin, math.cos, math.exp, math.abs, math.min, math.max, math.acos, math.asin
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
	local PI = math.pi
	local RAD = PI / 180

	local function clamp(x, a, b) if x < a then return a elseif x > b then return b end return x end
	local function sstep(a, b, x)
		if b == a then return x >= b and 1 or 0 end
		local t = (x - a) / (b - a)
		if t <= 0 then return 0 elseif t >= 1 then return 1 end
		return t * t * (3 - 2 * t)
	end
	local function mix(a, b, t) return a + (b - a) * t end
	M.clamp, M.sstep, M.mix = clamp, sstep, mix
	local function dirOf(az, el)
		local a, e = az * RAD, el * RAD
		local ce = cos(e)
		return sin(a) * ce, sin(e), -cos(a) * ce
	end
	M.dirOf = dirOf
	local function norm(x, y, z)
		local l = sqrt(x * x + y * y + z * z)
		if l < 1e-12 then return 0, 1, 0 end
		return x / l, y / l, z / l
	end
	M.norm = norm
	local function cross(ax, ay, az, bx, by, bz) return ay * bz - az * by, az * bx - ax * bz, ax * by - ay * bx end
	M.cross = cross
	local function frame(cx, cy, cz)
		local rx, ry, rz = cross(0, 1, 0, cx, cy, cz)
		if rx * rx + rz * rz < 1e-8 then rx, ry, rz = 1, 0, 0 end
		rx, ry, rz = norm(rx, ry, rz)
		local ux, uy, uz = cross(cx, cy, cz, rx, ry, rz)
		return rx, ry, rz, ux, uy, uz
	end
	M.frame = frame

	local function rng(seed)
		local s = (seed * 2654435 + 12345) % 4294967296
		return function()
			s = (s * 1664525 + 1013904223) % 4294967296
			return s / 4294967296
		end
	end
	M.rng = rng

	local P = {}
	do
		local r = rng(7)
		local t = {}
		for i = 0, 255 do t[i] = i end
		for i = 255, 1, -1 do
			local j = floor(r() * (i + 1))
			t[i], t[j] = t[j], t[i]
		end
		for i = 0, 511 do P[i] = t[i % 256] end
	end
	local GX = { 1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0, 1, -1, 0, 0 }
	local GY = { 1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1, 1, -1, 1, -1 }
	local GZ = { 0, 0, 0, 0, 1, 1, -1, -1, 1, 1, -1, -1, 0, 0, -1, 1 }
	local function noise3(x, y, z)
		local xf0, yf0, zf0 = floor(x), floor(y), floor(z)
		local xf, yf, zf = x - xf0, y - yf0, z - zf0
		local X, Y, Z = xf0 % 256, yf0 % 256, zf0 % 256
		local u = xf * xf * xf * (xf * (xf * 6 - 15) + 10)
		local v = yf * yf * yf * (yf * (yf * 6 - 15) + 10)
		local w = zf * zf * zf * (zf * (zf * 6 - 15) + 10)
		local A = P[X] + Y
		local AA, AB = P[A] + Z, P[A + 1] + Z
		local B = P[X + 1] + Y
		local BA, BB = P[B] + Z, P[B + 1] + Z
		local g1, g2, g3, g4, g5, g6, g7, g8 = P[AA] % 16 + 1, P[BA] % 16 + 1, P[AB] % 16 + 1, P[BB] % 16 + 1, P[AA + 1] % 16 + 1, P[BA + 1] % 16 + 1, P[AB + 1] % 16 + 1, P[BB + 1] % 16 + 1
		local xm, ym, zm = xf - 1, yf - 1, zf - 1
		local n1 = GX[g1] * xf + GY[g1] * yf + GZ[g1] * zf
		local n2 = GX[g2] * xm + GY[g2] * yf + GZ[g2] * zf
		local n3 = GX[g3] * xf + GY[g3] * ym + GZ[g3] * zf
		local n4 = GX[g4] * xm + GY[g4] * ym + GZ[g4] * zf
		local n5 = GX[g5] * xf + GY[g5] * yf + GZ[g5] * zm
		local n6 = GX[g6] * xm + GY[g6] * yf + GZ[g6] * zm
		local n7 = GX[g7] * xf + GY[g7] * ym + GZ[g7] * zm
		local n8 = GX[g8] * xm + GY[g8] * ym + GZ[g8] * zm
		local a1 = n1 + (n2 - n1) * u
		local a2 = n3 + (n4 - n3) * u
		local a3 = n5 + (n6 - n5) * u
		local a4 = n7 + (n8 - n7) * u
		local b1 = a1 + (a2 - a1) * v
		local b2 = a3 + (a4 - a3) * v
		return (b1 + (b2 - b1) * w) * 0.9    -- およそ -1〜1
	end
	M.noise3 = noise3
	local function fbm3(x, y, z, oct, gain)
		local s, a, f, tot = 0, 1, 1, 0
		gain = gain or 0.5
		for _ = 1, oct do
			s = s + a * noise3(x * f, y * f, z * f)
			tot = tot + a
			a = a * gain
			f = f * 2.03
			x, y, z = x + 17.1, y + 9.3, z + 5.7
		end
		return s / tot * 0.5 + 0.5
	end
	M.fbm3 = fbm3
	local function ridged3(x, y, z, oct)
		local s, a, f, tot = 0, 1, 1, 0
		for _ = 1, oct do
			local n = 1 - abs(noise3(x * f, y * f, z * f))
			s = s + a * n * n
			tot = tot + a
			a = a * 0.5
			f = f * 2.1
			x, y, z = x + 11.3, y + 3.1, z + 7.9
		end
		return s / tot
	end
	M.ridged3 = ridged3
	local function n1(x, seed) return noise3(x, seed * 13.7 + 0.31, 0.77) end
	M.n1 = n1
	local function hi(a, b)
		a, b = a % 251, b % 241
		local u = P[(P[a] + b) % 256]
		return (P[(u + a * 3 + 1) % 256] * 256 + P[(u + b * 5 + 2) % 256]) / 65536
	end
	M.hi = hi

	local function lin(c) return (c / 255) ^ 2.2 end
	local function rgb(c) return lin(c[1]), lin(c[2]), lin(c[3]) end
	M.rgb = rgb
	local function ramp(stops, t)
		local n = #stops
		local a = stops[1]
		if t <= a[1] then return rgb(a[2]) end
		for i = 2, n do
			local b = stops[i]
			if t <= b[1] then
				local u = (t - a[1]) / (b[1] - a[1])
				local r1, g1, b1 = rgb(a[2])
				local r2, g2, b2 = rgb(b[2])
				return r1 + (r2 - r1) * u, g1 + (g2 - g1) * u, b1 + (b2 - b1) * u
			end
			a = b
		end
		return rgb(stops[n][2])
	end
	M.ramp = ramp
	function M.rampLUT(stops, size)
		size = size or 2048
		local R, G, B = {}, {}, {}
		for i = 0, size do
			local y = i / size * 2 - 1
			local el = asin(y) / RAD
			R[i], G[i], B[i] = ramp(stops, el)
		end
		return R, G, B, size
	end

	local function faceDir(f, u, v)
		local x, y, z
		if f == 1 then x, y, z = u, -v, -1
		elseif f == 2 then x, y, z = 1, -v, u
		elseif f == 3 then x, y, z = -u, -v, 1
		elseif f == 4 then x, y, z = -1, -v, -u
		elseif f == 5 then x, y, z = -v, 1, -u
		else x, y, z = v, -1, -u end
		local il = 1 / sqrt(x * x + y * y + z * z)
		return x * il, y * il, z * il
	end
	M.faceDir = faceDir
	local function toFace(f, x, y, z)
		if f == 1 then if z < -1e-6 then return -x / z, y / z end
		elseif f == 2 then if x > 1e-6 then return z / x, -y / x end
		elseif f == 3 then if z > 1e-6 then return -x / z, -y / z end
		elseif f == 4 then if x < -1e-6 then return z / x, y / x end
		elseif f == 5 then if y > 1e-6 then return -z / y, -x / y end
		else if y < -1e-6 then return z / y, -x / y end end
		return nil
	end
	M.toFace = toFace
	M.FACE_PROP = { "SkyboxFrontContent", "SkyboxRightContent", "SkyboxBackContent", "SkyboxLeftContent", "SkyboxUpContent", "SkyboxDownContent" }
	M.FACE_NAME = { "Ft", "Rt", "Bk", "Lf", "Up", "Dn" }

	local function aces(x)
		local v = (x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14)
		if v < 0 then return 0 elseif v > 1 then return 1 end
		return v
	end
	M.aces = aces

	local DITH = {}
	do
		local r = rng(99)
		for i = 0, 4095 do DITH[i] = (r() + r() - 1) * 0.6 end
	end

	function M.newJob(scene, N)
		local job = { N = N, f = 1, j = 0, faces = {}, done = false, scene = scene }
		local shade = scene.shade
		local ex = scene.exposure or 1
		local splat = scene.splat   -- function(job, f, buf) 点・線を足す (任意)
		local inv = 2 / N
		function job:progress()
			if self.done then return 1 end
			return ((self.f - 1) + self.j / N) / 6
		end
		function job:step(budget)
			local t0 = os.clock()
			local writeu32 = buffer.writeu32
			while self.f <= 6 do
				local f = self.f
				local buf = self.faces[f]
				if not buf then buf = buffer.create(N * N * 4); self.faces[f] = buf end
				local j = self.j
				while j < N do
					local v = (j + 0.5) * inv - 1
					local k = j * N
					local dj = (j % 64) * 64
					for i = 0, N - 1 do
						local u = (i + 0.5) * inv - 1
						local x, y, z
						if f == 1 then x, y, z = u, -v, -1
						elseif f == 2 then x, y, z = 1, -v, u
						elseif f == 3 then x, y, z = -u, -v, 1
						elseif f == 4 then x, y, z = -1, -v, -u
						elseif f == 5 then x, y, z = -v, 1, -u
						else x, y, z = v, -1, -u end
						local il = 1 / sqrt(x * x + y * y + z * z)
						local r, g, b = shade(x * il, y * il, z * il)
						local n = DITH[dj + (i % 64)]
						r = aces(r * ex) ^ 0.4545 * 255 + n
						g = aces(g * ex) ^ 0.4545 * 255 + n
						b = aces(b * ex) ^ 0.4545 * 255 + n
						if r < 0 then r = 0 elseif r > 255 then r = 255 end
						if g < 0 then g = 0 elseif g > 255 then g = 255 end
						if b < 0 then b = 0 elseif b > 255 then b = 255 end
						writeu32(buf, (k + i) * 4, floor(r + 0.5) + floor(g + 0.5) * 256 + floor(b + 0.5) * 65536 + 4278190080)
					end
					j = j + 1
					self.j = j
					if budget and os.clock() - t0 > budget then return false end
				end
				if splat then splat(self, f, buf) end
				self.f = f + 1
				self.j = 0
				if budget and os.clock() - t0 > budget and self.f <= 6 then return false end
			end
			self.done = true
			return true
		end
		return job
	end

	function M.addPx(buf, N, i, j, r, g, b)
		if i < 0 or j < 0 or i >= N or j >= N then return end
		local off = (j * N + i) * 4
		local v = buffer.readu32(buf, off)
		local R, G, B = v % 256, floor(v / 256) % 256, floor(v / 65536) % 256
		R, G, B = R + r, G + g, B + b
		if R > 255 then R = 255 end
		if G > 255 then G = 255 end
		if B > 255 then B = 255 end
		buffer.writeu32(buf, off, floor(R + 0.5) + floor(G + 0.5) * 256 + floor(B + 0.5) * 65536 + 4278190080)
	end
	function M.splatDot(buf, N, f, x, y, z, sig, r, g, b, reach)
		local u, v = toFace(f, x, y, z)
		if not u then return end
		local fx, fy = (u + 1) * 0.5 * N - 0.5, (v + 1) * 0.5 * N - 0.5
		local R = reach or math.ceil(sig * 3)
		if fx < -R or fy < -R or fx > N + R or fy > N + R then return end
		local i0, j0 = floor(fx + 0.5), floor(fy + 0.5)
		local k = -0.5 / (sig * sig)
		local addPx = M.addPx
		for dj = -R, R do
			for di = -R, R do
				local dx, dy = i0 + di - fx, j0 + dj - fy
				local w = exp(k * (dx * dx + dy * dy))
				if w > 0.004 then addPx(buf, N, i0 + di, j0 + dj, r * w, g * w, b * w) end
			end
		end
	end
	return M
end)()
local LAYERS = {}
do
	local floor, sqrt, sin, cos, exp, abs, min, max, acos, asin, log = math.floor, math.sqrt, math.sin, math.cos, math.exp, math.abs, math.min, math.max, math.acos, math.asin, math.log
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
	local PI = math.pi
	local RAD = PI / 180
	local clamp, sstep, mix, noise3, fbm3, ridged3, rgb, dirOf, norm, cross, frame, hi = SG.clamp, SG.sstep, SG.mix, SG.noise3, SG.fbm3, SG.ridged3, SG.rgb, SG.dirOf, SG.norm, SG.cross, SG.frame, SG.hi

	local function at(env, a)
		if a == nil or a == "sun" then local s = env.sun return s[1], s[2], s[3] end
		if a == "moon" then local s = env.moon return s[1], s[2], s[3] end
		if a[1] == "sun" or a[1] == "moon" then
			local s = (a[1] == "sun") and env.sun or env.moon
			local az = atan2(s[1], -s[3]) / RAD + (a[2] or 0)
			local el = asin(clamp(s[2], -1, 1)) / RAD + (a[3] or 0)
			return dirOf(az, el)
		end
		return dirOf(a[1], a[2])
	end
	LAYERS.__at = at

	LAYERS.grad = function(p, env)
		local R, G, B, size = SG.rampLUT(p.stops)
		local k = (p.a or 1) * 0.5 * size
		local half = 0.5 * size
		return function(x, y, z, r, g, b)
			local i = floor((y + 1) * half + 0.5)
			return r + R[i] * (p.a or 1), g + G[i] * (p.a or 1), b + B[i] * (p.a or 1)
		end
	end

	LAYERS.glow = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local cr, cg, cb = rgb(p.col or { 255, 255, 255 })
		local a = p.a or 1
		local w = (p.w or 20) * RAD
		local w2 = w * w * 0.5
		local pw = p.p or 1.5
		local lim = w2 * 80
		local y0 = p.ymin
		local sx = p.sx   -- よこ長 (地平線にそって広げる): 1より大きいと、よこに広がる
		return function(x, y, z, r, g, b)
			local s
			if sx then
				local dx, dy, dz = x - cx, y - cy, z - cz
				s = 0.5 * (dx * dx + dz * dz + dy * dy * sx * sx)
			else
				s = 1 - (cx * x + cy * y + cz * z)
			end
			if s > lim then return r, g, b end
			local k = a * (1 + s / w2) ^ (-pw)
			if y0 then k = k * sstep(y0 - 0.06, y0 + 0.03, y) end
			return r + cr * k, g + cg * k, b + cb * k
		end
	end

	LAYERS.sun = function(p, env)
		local cx, cy, cz = at(env, p.at or "sun")
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local cr, cg, cb = rgb(p.col or { 255, 244, 224 })
		local c2r, c2g, c2b = cr, cg, cb
		if p.col2 then c2r, c2g, c2b = rgb(p.col2) end
		local stripes = p.stripes
		local rr = (p.size or 3) * 0.5 * RAD
		local aa = env.pxdeg * RAD * 0.9
		local cosOuter = cos(rr + aa * 2)
		local kk = p.k or 40
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < cosOuter then return r, g, b end
			local ang = acos(d > 1 and 1 or d)
			local cov = sstep(rr + aa, rr - aa, ang)
			if cov <= 0 then return r, g, b end
			local limb = 1 - 0.35 * (ang / rr) ^ 2   -- ふちが少し暗い
			local k = kk * limb
			local R, G, B = cr, cg, cb
			if p.col2 or stripes then
				local yy = (bx * x + by * y + bz * z) / rr       -- 円の上(+1)〜下(-1)
				local t = clamp(0.5 - yy * 0.5, 0, 1)
				R, G, B = cr + (c2r - cr) * t, cg + (c2g - cg) * t, cb + (c2b - cb) * t
				if stripes and yy < 0.05 then
					local q = (-yy + 0.05) / 1.05 * (stripes.n or 6)
					local fq = q % 1
					local w = 0.08 + 0.5 * clamp(q / (stripes.n or 6), 0, 1)
					if fq < w then cov = cov * clamp((w - fq) / 0.06, 0, 1) end
				end
			end
			return r * (1 - cov) + R * k * cov, g * (1 - cov) + G * k * cov, b * (1 - cov) + B * k * cov
		end
	end

	local function worley(x, y, z, seed)
		local ix, iy, iz = floor(x), floor(y), floor(z)
		local best, best2 = 9, 9
		local bx, by, bz = 0, 0, 0
		for dz = -1, 1 do
			for dy = -1, 1 do
				for dx = -1, 1 do
					local cx, cy, cz = ix + dx, iy + dy, iz + dz
					local h = cx * 7 + cy * 13 + cz * 29 + seed
					local fx = cx + hi(h, 1)
					local fy = cy + hi(h, 2)
					local fz = cz + hi(h, 3)
					local ddx, ddy, ddz = fx - x, fy - y, fz - z
					local d2 = ddx * ddx + ddy * ddy + ddz * ddz
					if d2 < best then best2 = best; best = d2; bx, by, bz = hi(h, 4), 0, 0
					elseif d2 < best2 then best2 = d2 end
				end
			end
		end
		return sqrt(best), sqrt(best2), bx
	end

	local MARIA = {
		{ -16, 33, 20, 15, 1.0 },  -- 雨の海
		{ 18, 28, 12, 10, 1.0 },   -- 晴れの海
		{ 31, 9, 15, 11, 0.95 },   -- 静かの海
		{ 59, 17, 7, 5.5, 1.0 },   -- 危難の海
		{ 51, -8, 12, 9, 0.8 },    -- 豊かの海
		{ 34, -15, 6, 5, 0.75 },   -- 神酒の海
		{ -16, -21, 13, 9, 0.85 }, -- 雲の海
		{ -39, -24, 7, 6, 0.9 },   -- 湿りの海
		{ -50, 24, 16, 12, 0.9 },  -- 嵐の大洋
		{ -58, 4, 12, 10, 0.85 },  -- 嵐の大洋 (南)
		{ -44, -6, 10, 8, 0.7 },   -- 嵐の大洋 (南東)
		{ 3, 13, 5, 4, 0.8 },      -- 蒸気の海
		{ 0, 0, 4, 3.5, 0.6 },     -- 中央の入り江
		{ -6, 56, 40, 4, 0.7 },    -- 寒の海
		{ 66, -2, 5, 5, 0.6 },     -- 縁の海
	}
	local BRIGHT = { { -11, -43, 1.5, 1.0 }, { -20, 10, 1.1, 0.8 }, { -47, 23, 0.9, 0.9 }, { -38, 8, 0.9, 0.7 }, { 10, 26, 0.9, 0.4 } }
	LAYERS.moon = function(p, env)
		local cx, cy, cz = at(env, p.at or "moon")
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local rr = (p.size or 5) * 0.5 * RAD
		local tanr = math.tan(rr)
		local cr, cg, cb = rgb(p.col or { 238, 234, 224 })
		local kk = p.k or 1.05
		local ph = (1 - (p.phase or 1)) * PI              -- 満月=0 (正面から照らす) 新月=PI
		local tl = (p.tilt or 20) * RAD
		local lx, ly, lz = sin(ph) * cos(tl), sin(ph) * sin(tl), cos(ph)
		local rot = (p.rot or 12) * RAD
		local cro, sro = cos(rot), sin(rot)
		local seed = p.seed or 3
		local earth = p.earth or 0.035
		local aa = env.pxdeg * RAD / tanr * 1.8          -- ふちの ぼかし (約1.5画素ぶん)
		local mare = p.mare or 1
		local nm = #MARIA
		local rl = 1 / RAD
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.5 then return r, g, b end
			local X = (ax * x + ay * y + az * z) / d / tanr
			local Y = (bx * x + by * y + bz * z) / d / tanr
			local q2 = X * X + Y * Y
			if q2 > (1 + aa * 2) ^ 2 then return r, g, b end
			local rad = sqrt(q2)
			local cov = sstep(1 + aa, 1 - aa, rad)
			if cov <= 0 then return r, g, b end
			local Z = sqrt(max(0, 1 - min(q2, 1)))
			local sx, sy = X * cro + Y * sro, -X * sro + Y * cro
			local lat = asin(clamp(sy, -1, 1)) * rl
			local lon = atan2(sx, Z) * rl
			local w1 = (noise3(sx * 4.1 + seed, sy * 4.1, Z * 4.1) + 0.5 * noise3(sx * 9 + 3, sy * 9, Z * 9)) * 3.2
			local w2 = (noise3(sx * 4.3 + 8, sy * 4.3 + seed, Z * 4.3) + 0.5 * noise3(sx * 9 + 7, sy * 9, Z * 9)) * 3.2
			local ln, lt = lon + w1, lat + w2
			local m = 0
			for i = 1, nm do
				local e = MARIA[i]
				local dx = (ln - e[1]) * cos(e[2] * RAD) / e[3]
				local dy = (lt - e[2]) / e[4]
				local dd = sqrt(dx * dx + dy * dy)
				local v = sstep(1.28, 0.62, dd) * e[5]
				if v > m then m = v end
			end
			m = m * mare
			local hl = 0.84 + 0.30 * fbm3(sx * 3.3 + seed, sy * 3.3, Z * 3.3, 4)
			local mv = 0.86 + 0.14 * fbm3(sx * 7 + 5, sy * 7, Z * 7, 3)
			local alb = hl * (1 - 0.50 * m * mv)
			local mr, mg, mb = 1 - 0.04 * m, 1 - 0.02 * m, 1 + 0.02 * m
			local cr1 = 0
			for o = 1, 3 do
				local sc = (o == 1) and 6.5 or (o == 2 and 14 or 30)
				local f1 = worley(sx * sc, sy * sc, Z * sc, seed * 10 + o)
				local bowl = sstep(0.40, 0.08, f1) * 0.10
				local rim = sstep(0.12, 0.02, abs(f1 - 0.42)) * 0.14
				cr1 = cr1 + (rim - bowl) * (o == 1 and 1 or (o == 2 and 0.7 or 0.5)) * (1 - 0.55 * m)
			end
			alb = alb * (1 + cr1)
			for i = 1, #BRIGHT do
				local e = BRIGHT[i]
				local dlat, dlon = (lat - e[2]) * RAD, (lon - e[1]) * RAD * cos(e[2] * RAD)
				local dist = sqrt(dlat * dlat + dlon * dlon) * rl
				if dist < 36 then
					local core = sstep(e[3], e[3] * 0.4, dist)
					local ang = atan2(dlat, dlon)
					local ray = (noise3(cos(ang) * 6 + i * 3, sin(ang) * 6, 0.5 + i) * 0.5 + 0.5) ^ 2 * sstep(36, 4, dist) * 0.5
					alb = alb * (1 + (core * 0.55 + ray * 0.45) * e[4])
				end
			end
			alb = alb * (0.95 + 0.10 * noise3(sx * 30, sy * 30, Z * 30))
			local mu0 = X * lx + Y * ly + Z * lz
			local lit = 0
			if mu0 > 0 then lit = mu0 / (mu0 + Z + 0.001) * 2 * sstep(0, 0.10, mu0) end
			local v = alb * (lit + earth)
			v = v * (0.93 + 0.07 * Z)
			v = v * kk
			return r * (1 - cov) + cr * mr * v * cov, g * (1 - cov) + cg * mg * v * cov, b * (1 - cov) + cb * mb * v * cov
		end
	end

	LAYERS.stars = function(p, env)
		local rnd = SG.rng((p.seed or 1) * 31 + 5)
		local n = p.n or 300
		local cols = p.cols or { { 190, 205, 255 }, { 255, 255, 255 }, { 255, 238, 210 }, { 255, 205, 170 } }
		local wts = p.wts or { 0.22, 0.5, 0.2, 0.08 }
		local bmin, bmax = (p.bright and p.bright[1]) or 30, (p.bright and p.bright[2]) or 255
		local ymin = p.ymin or 0.0
		local gal = p.gal or 0
		local list = {}
		local tries = 0
		while #list < n and tries < n * 12 do
			tries = tries + 1
			local z = rnd() * 2 - 1
			local a = rnd() * 2 * PI
			local rr = sqrt(1 - z * z)
			local x, y, zz = rr * cos(a), z, rr * sin(a)
			local ok = y > ymin
			if ok and gal > 0 and env.gal then
				local sb = env.gal[1] * x + env.gal[2] * y + env.gal[3] * zz
				local bdeg = asin(sb) / RAD
				ok = rnd() < (1 - gal) + gal * exp(-(bdeg / 18) ^ 2)
			end
			if ok then
				local u = rnd()
				local br = bmin * (1 / (1 - u * 0.985)) ^ 0.85
				if br > bmax then br = bmax end
				local ci, acc, t = 1, 0, rnd()
				for i, w in ipairs(wts) do acc = acc + w; if t <= acc then ci = i break end ci = i end
				local c = cols[ci]
				local sig = (p.sig and (p.sig[1] + (p.sig[2] - p.sig[1]) * (br - bmin) / max(1, bmax - bmin))) or (0.5 + 0.5 * (br - bmin) / max(1, bmax - bmin))
				list[#list + 1] = { x, y, zz, sig, c[1] / 255 * br, c[2] / 255 * br, c[3] / 255 * br, br }
			end
		end
		local lens = env.lensStar
		local spikes = p.spikes or 0
		env.addSplat(function(job, f, buf)
			local N = job.N
			for i = 1, #list do
				local s = list[i]
				local x, y, z = s[1], s[2], s[3]
				if lens then x, y, z = lens(x, y, z) end
				SG.splatDot(buf, N, f, x, y, z, s[4], s[5], s[6], s[7])
				if s[8] > 150 then
					SG.splatDot(buf, N, f, x, y, z, s[4] * 3.6, s[5] * 0.10, s[6] * 0.10, s[7] * 0.10, floor(s[4] * 11))
				end
			end
		end)
		return nil
	end

	LAYERS.milky = function(p, env)
		local cx, cy, cz = dirOf(p.az or 0, p.el or 20)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local tl = (p.tilt or 30) * RAD
		local tx, ty, tz = ax * cos(tl) + bx * sin(tl), ay * cos(tl) + by * sin(tl), az * cos(tl) + bz * sin(tl)
		local nx, ny, nz = cross(cx, cy, cz, tx, ty, tz)
		env.gal = { nx, ny, nz, cx, cy, cz, tx, ty, tz }
		local er, eg, eb = rgb(p.col or { 172, 194, 255 })
		local kr, kg, kb = rgb(p.core or { 255, 222, 176 })
		local hr, hg, hb = rgb(p.hii or { 255, 96, 120 })
		local A = p.a or 0.07
		local W = p.w or 1
		local dust = p.dust or 1
		local seed = p.seed or 4
		return function(x, y, z, r, g, b)
			local sb = nx * x + ny * y + nz * z
			if sb > 0.6 or sb < -0.6 then return r, g, b end
			local bd = asin(sb) / RAD
			if bd > 36 or bd < -36 then return r, g, b end
			local cl, tl2 = cx * x + cy * y + cz * z, tx * x + ty * y + tz * z
			local lr = atan2(tl2, cl)
			local l = lr / RAD
			local cu, su = cos(lr), sin(lr)
			local bulge = exp(-(l / 34) ^ 2)
			local halo = exp(-0.5 * (bd / (13 * W)) ^ 2)
			local band = exp(-0.5 * (bd / ((3.4 + 2.0 * bulge) * W)) ^ 2)
			local bul = exp(-0.5 * ((l / 22) ^ 2 + (bd / (8.5 * W)) ^ 2))
			local m1 = fbm3(cu * 2.4 + seed, su * 2.4, bd / 6.5, 5)
			local m2 = fbm3(cu * 7.0 + seed * 2, su * 7.0, bd / 2.2, 3)
			local clump = clamp((m1 - 0.28) * 2.1, 0, 1.7) * (0.65 + 0.7 * m2)
			local wob = (fbm3(cu * 1.0 + seed * 3, su * 1.0, 0.7, 3) - 0.5) * 7
			local db = bd - wob
			local prof = exp(-0.5 * (db / ((1.6 + 1.6 * bulge) * W)) ^ 2)
			local dn = fbm3(cu * 2.3 + seed * 5, su * 2.3, db / 2.4, 5)
			local tau = prof * sstep(0.36, 0.64, dn) * 3.0 * dust
			local rn = ridged3(cu * 2.6 + 11, su * 2.6, bd / 3.4, 3)
			tau = tau + sstep(0.84, 0.97, rn) * exp(-0.5 * (bd / (6 * W)) ^ 2) * 0.55 * dust
			local I = (0.62 * halo * (0.7 + 0.6 * m1) + 0.95 * band * clump + 1.15 * bul * (0.5 + 0.5 * clump)) * A
			I = I * (0.80 + 0.40 * (noise3(x * 540 + seed, y * 540, z * 540) * 0.5 + 0.5))
			local tR, tG, tB = exp(-0.80 * tau), exp(-tau), exp(-1.30 * tau)
			local t = clamp(bul * 1.25, 0, 1)
			local R, G, B = er + (kr - er) * t, eg + (kg - eg) * t, eb + (kb - eb) * t
			local em = sstep(0.62, 0.82, fbm3(cu * 3.0 + 9, su * 3.0, bd / 2.8, 3)) * band * 0.30 * A
			return r + R * I * tR + hr * em * 1.2, g + G * I * tG + hg * em * 0.55, b + B * I * tB + hb * em * 0.7
		end
	end

	LAYERS.cloud = function(p, env)
		local kind = p.kind or "cumu"
		local cover = p.cover or 0.5
		local scale = p.scale or 1
		local litR, litG, litB = rgb(p.lit or { 255, 255, 255 })
		local shR, shG, shB = rgb(p.shade or { 120, 135, 170 })
		local rimR, rimG, rimB = rgb(p.rim or p.lit or { 255, 250, 235 })
		local A = p.a or 1
		local seed = (p.seed or 1) * 17.31
		local y0 = p.ymin or 0.035
		local dr = (p.dir or 30) * RAD
		local ox, oz = cos(dr) * seed, sin(dr) * seed
		local sun = env.sun
		local shx, shz = sun[1], sun[3]
		local hl = sqrt(shx * shx + shz * shz)
		if hl < 1e-3 then shx, shz = 1, 0 else shx, shz = shx / hl, shz / hl end
		local sunUp = clamp(sun[2], 0, 1)
		local sunx, suny, sunz = sun[1], sun[2], sun[3]
		local rimk = p.rimk or 0.8
		local ca, sa = cos(dr), sin(dr)
		local contrast = p.contrast or 1
		local flat = p.flat or 0
		local det = p.detail or 1
		local puffy = p.puff or 1
		local kinds = { cumu = 1, strato = 2, storm = 3, puff = 4, cirrus = 5 }
		local K = kinds[kind] or 1
		local function density(qx, qz, oct)
			if K == 5 then
				local u = (qx * ca + qz * sa)
				local v = (-qx * sa + qz * ca)
				local n = fbm3(u * 0.35, 3.3, v * 1.9, 4)
				local f = noise3(u * 1.2, 9.1, v * 7.5) * 0.5 + 0.5
				local c = sstep(0.62 - cover * 0.26, 0.80 - cover * 0.2, n)
				return clamp(c * (0.35 + 0.9 * f * f), 0, 1)
			end
			local base = fbm3(qx * 0.30, 5.7, qz * 0.30, 3)
			local lo, hi2
			if K == 2 then lo, hi2 = 0.40 - cover * 0.30, 0.72 - cover * 0.2
			elseif K == 3 then lo, hi2 = 0.34 - cover * 0.30, 0.66 - cover * 0.2
			else lo, hi2 = 0.66 - cover * 0.30, 0.80 - cover * 0.18 end
			local sh = sstep(lo, hi2, base)
			if sh <= 0 then return 0 end
			local wx = noise3(qx * 0.8 + 1.3, 2.2, qz * 0.8) * 0.55
			local wz = noise3(qx * 0.8, 6.1, qz * 0.8 + 4.4) * 0.55
			local ux, uz = qx + wx, qz + wz
			local p1 = abs(noise3(ux * 1.25, 1.1, uz * 1.25))
			local p2 = oct > 3 and abs(noise3(ux * 2.7 + 5.1, 4.4, uz * 2.7)) or p1
			local p3 = oct > 4 and abs(noise3(ux * 6.0 + 2.3, 7.4, uz * 6.0 + 1.7)) or p2
			local pf = (p1 * 0.55 + p2 * 0.30 + p3 * 0.15) / 0.62
			if K == 2 then pf = 0.5 + (pf - 0.5) * 0.5 end
			local d = sh * (0.30 + 0.95 * pf * puffy) + (sh - 0.5) * 0.25
			return clamp(d, 0, 1.2)
		end
		local a0, a1 = 0.16, 0.50
		if K == 2 then a0, a1 = 0.10, 0.45 elseif K == 3 then a0, a1 = 0.12, 0.42 end
		return function(x, y, z, r, g, b)
			if y < y0 then return r, g, b end
			local s = 1 / (y + 0.06 * (1 - flat))
			local qx = (x * s * scale + ox)
			local qz = (z * s * scale + oz)
			local oct = s > 6 and 3 or (s > 3.2 and 4 or 5)
			local dd = density(qx, qz, oct)
			if dd <= 0.02 then return r, g, b end
			local hf = sstep(y0, y0 + 0.10, y)
			local al
			if K == 5 then al = dd * 0.85 * A * hf
			else al = sstep(a0, a1, dd) * A * hf end
			if al <= 0.003 then return r, g, b end
			if K == 5 then
				local lit = 0.55 + 0.45 * sunUp
				local cr = shR + (litR - shR) * lit
				local cg = shG + (litG - shG) * lit
				local cb = shB + (litB - shB) * lit
				return r + (cr - r) * al, g + (cg - g) * al, b + (cb - b) * al
			end
			local off = 0.30
			local d2 = density(qx + shx * off, qz + shz * off, 3)
			local diff = (dd - d2) * 3.0 * contrast       -- 太陽がわが うすい → 明るい (むこうが透ける)
			local core = clamp((dd - 0.25) * 1.6, 0, 1)    -- あつい中心は暗く (かげ)
			local sunAng = x * sunx + y * suny + z * sunz
			local lit = clamp(0.62 - diff + 0.0, 0, 1) -- 太陽がわが薄いと +
			lit = clamp(0.5 + (d2 - dd) * 2.6 * contrast, 0, 1)
			local shade = clamp(lit * (1 - 0.62 * core * (1 - 0.5 * sunUp)) + 0.12 * (1 - core), 0, 1)
			local rim = (1 - sstep(0.15, 0.7, dd)) * (0.25 + 0.75 * max(0, sunAng) ^ 3) * rimk
			local cr = shR + (litR - shR) * shade + rimR * rim
			local cg = shG + (litG - shG) * shade + rimG * rim
			local cb = shB + (litB - shB) * shade + rimB * rim
			return r + (cr - r) * al, g + (cg - g) * al, b + (cb - b) * al
		end
	end
end
do
	local floor, sqrt, sin, cos, exp, abs, min, max, acos, asin = math.floor, math.sqrt, math.sin, math.cos, math.exp, math.abs, math.min, math.max, math.acos, math.asin
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
	local PI = math.pi
	local RAD = PI / 180
	local clamp, sstep, mix, noise3, fbm3, rgb, dirOf = SG.clamp, SG.sstep, SG.mix, SG.noise3, SG.fbm3, SG.rgb, SG.dirOf

	LAYERS.cumulus = function(p, env)
		local rnd = SG.rng((p.seed or 1) * 53 + 11)
		local base = 1.0
		local litR, litG, litB = rgb(p.lit or { 255, 255, 255 })
		litR, litG, litB = litR * (p.hdr or 1.25), litG * (p.hdr or 1.25), litB * (p.hdr or 1.25)
		local shR, shG, shB = rgb(p.shade or { 125, 140, 178 })
		local rimR, rimG, rimB = rgb(p.rim or p.lit or { 255, 252, 240 })
		local fgR, fgG, fgB = rgb(p.fog or { 190, 210, 235 })
		local fogD = p.fogd or 14
		local tau = p.tau or 2.4
		local rimk = p.rimk or 0.9
		local sun = env.sun
		local Lx, Ly, Lz = sun[1], sun[2], sun[3]
		local ymin = p.ymin or 0.0
		local detail = p.detail or 1
		local spheres = {}
		local function addCluster(az, rh, size, tall)
			local a = az * RAD
			local cx0, cz0 = sin(a) * rh, -cos(a) * rh
			local topH = base + size * (1.2 + 2.4 * tall)
			local list = {}
			local nb = floor(4 + size * 4 * (p.puffs or 1))
			for i = 1, nb do
				local r = size * (0.45 + 0.4 * rnd())
				local ang = rnd() * 2 * PI
				local rad = rnd() * size * 1.2
				list[#list + 1] = { cx0 + cos(ang) * rad * 1.3, base + r * 0.5, cz0 + sin(ang) * rad * 0.7, r, 0.8 }
			end
			local grow = floor((26 + 70 * tall) * (p.puffs or 1))
			for i = 1, grow do
				local par = list[1 + floor(rnd() ^ 0.7 * #list)]
				local r = par[4] * (0.55 + 0.32 * rnd())
				if r > size * 0.075 then
					local ang = rnd() * 2 * PI
					local up = par[4] * (0.15 + 0.75 * rnd())
					local side = par[4] * (0.35 + 0.65 * rnd())
					local ny = par[2] + up
					if ny + r * 0.5 < topH + size * 0.3 then
						list[#list + 1] = { par[1] + cos(ang) * side, ny, par[3] + sin(ang) * side * 0.85, r, 0.9 + 0.1 * rnd() }
					end
				end
			end
			if p.anvil and tall > 0.7 then
				local top = 0
				for _, s in ipairs(list) do if s[2] > top then top = s[2] end end
				for i = 1, 9 do
					local ang = rnd() * 2 * PI
					local rr = size * (0.9 + 1.1 * rnd())
					list[#list + 1] = { cx0 + cos(ang) * rr * 1.2, top - size * 0.1 + rnd() * size * 0.2, cz0 + sin(ang) * rr, size * (0.55 + 0.35 * rnd()), 0.42 }
				end
			end
			for _, s in ipairs(list) do
				local dist = sqrt(s[1] * s[1] + s[2] * s[2] + s[3] * s[3])
				spheres[#spheres + 1] = { s[1], s[2], s[3], s[4], s[5], topH, rh, dist, 0.88 + 0.24 * rnd() }
			end
		end
		if p.list then
			for _, c in ipairs(p.list) do addCluster(c[1], c[2], c[3], c[4] or 0.5) end
		else
			local n = p.n or 8
			local az0, az1 = (p.az and p.az[1]) or 0, (p.az and p.az[2]) or 360
			local r0, r1 = (p.rh and p.rh[1]) or 5, (p.rh and p.rh[2]) or 16
			local s0, s1 = (p.size and p.size[1]) or 0.5, (p.size and p.size[2]) or 1.1
			local t0, t1 = (p.tall and p.tall[1]) or 0.2, (p.tall and p.tall[2]) or 0.8
			for i = 1, n do
				local az = az0 + (az1 - az0) * ((i - 0.5 + (rnd() - 0.5) * 0.7) / n)
				addCluster(az, r0 + (r1 - r0) * rnd(), s0 + (s1 - s0) * rnd(), t0 + (t1 - t0) * rnd())
			end
		end
		local AZC, ELC, EL0 = 4, 2.5, -6
		local NA, NE = floor(360 / AZC), floor(100 / ELC)
		local grid = {}
		for si, s in ipairs(spheres) do
			local d = s[8]
			local rmax = s[4] * max(1, 1 / s[5]) * 1.02
			local rho = asin(min(0.999, rmax / d)) / RAD
			local el = asin(s[2] / d) / RAD
			local az = atan2(s[1], -s[3]) / RAD
			local e0, e1 = floor((el - rho - EL0) / ELC), floor((el + rho - EL0) / ELC)
			local ce = max(0.15, cos(max(abs(el - rho), abs(el + rho)) * RAD))
			local da = rho / ce
			local a0, a1 = floor((az - da) / AZC), floor((az + da) / AZC)
			if a1 - a0 > NA then a0, a1 = 0, NA - 1 end
			for ai = a0, a1 do
				local ac = ai % NA
				for ei = max(0, e0), min(NE - 1, e1) do
					local key = ac * NE + ei
					local g = grid[key]
					if not g then g = {}; grid[key] = g end
					g[#g + 1] = si
				end
			end
		end
		local cT, cA, cR, cG, cB = {}, {}, {}, {}, {}
		local invNoise = 1.5 * detail
		return function(x, y, z, r, g, b)
			if y < ymin then return r, g, b end
			local el = asin(y) / RAD
			local ei = floor((el - EL0) / ELC)
			if ei < 0 or ei >= NE then return r, g, b end
			local az = atan2(x, -z) / RAD
			local ai = floor(az / AZC) % NA
			local lst = grid[ai * NE + ei]
			if not lst then return r, g, b end
			local cnt = 0
			for q = 1, #lst do
				local s = spheres[lst[q]]
				local sy = s[5]
				local cx, cy, cz = s[1], s[2] / sy, s[3]
				local dy = y / sy
				local a = x * x + dy * dy + z * z
				local bq = x * cx + dy * cy + z * cz
				local rr = s[4]
				local cc = cx * cx + cy * cy + cz * cz - rr * rr
				local disc = bq * bq - a * cc
				if disc > 0 and bq > 0 then
					local sq = sqrt(disc)
					local t0 = (bq - sq) / a
					local chord = 2 * sq / a
					local w = chord / (2 * rr)
					if w > 0.01 then
						local px, py, pz = x * t0, y * t0, z * t0
						local nz = noise3(px * invNoise + 3.1, py * invNoise * 1.2, pz * invNoise) * 0.5 + 0.5
						local nz2 = noise3(px * invNoise * 2.7, py * invNoise * 3.0 + 7, pz * invNoise * 2.7) * 0.5 + 0.5
						local nz3 = noise3(px * invNoise * 7 + 1.7, py * invNoise * 7, pz * invNoise * 7 + 5.3) * 0.5 + 0.5
						local wn = w + (nz - 0.5) * 0.95 + (nz2 - 0.5) * 0.55 + (nz3 - 0.5) * 0.30
						local al = sstep(0.04, 0.62, wn)
						local ym = (py + y * (t0 + chord)) * 0.5
						al = al * sstep(base - 0.03, base + 0.10, ym)
						if al > 0.004 then
							local nx, ny, nzz = (px - s[1]) / rr, (py / sy - s[2] / sy) / rr, (pz - s[3]) / rr
							local ny2 = ny / sy
							local nl = sqrt(nx * nx + ny2 * ny2 + nzz * nzz)
							if nl < 1e-6 then nl = 1 end
							nx, ny2, nzz = nx / nl, ny2 / nl, nzz / nl
							local dl = clamp(0.5 + 0.62 * (nx * Lx + ny2 * Ly + nzz * Lz), 0, 1)
							dl = dl ^ 1.7
							local hf = clamp((py - base) / max(0.2, s[6] - base), 0, 1)
							local ao = 0.50 + 0.50 * hf ^ 0.55
							local sunDot = x * Lx + y * Ly + z * Lz
							local rim = (sunDot > 0 and sunDot ^ 7 or 0) * (1 - clamp(w * 1.3, 0, 1)) ^ 1.3 * rimk
							local sh = clamp(dl * ao * 1.15 * s[9] + (nz2 - 0.5) * 0.18, 0, 1)
							local cr = shR + (litR - shR) * sh + rimR * rim
							local cg = shG + (litG - shG) * sh + rimG * rim
							local cb = shB + (litB - shB) * sh + rimB * rim
							local fg = 1 - exp(-s[7] / fogD)
							cr, cg, cb = cr + (fgR - cr) * fg, cg + (fgG - cg) * fg, cb + (fgB - cb) * fg
							local dens = al * (1 - exp(-tau * (0.35 + w)))
							if dens > 0.004 then
								local k = cnt + 1
								while k > 1 and cT[k - 1] > t0 do
									cT[k], cA[k], cR[k], cG[k], cB[k] = cT[k - 1], cA[k - 1], cR[k - 1], cG[k - 1], cB[k - 1]
									k = k - 1
								end
								cT[k], cA[k], cR[k], cG[k], cB[k] = t0, dens, cr, cg, cb
								cnt = cnt + 1
								if cnt >= 20 then break end
							end
						end
					end
				end
			end
			if cnt == 0 then return r, g, b end
			local T = 1
			local ar, ag, ab = 0, 0, 0
			for k = 1, cnt do
				local a2 = cA[k]
				ar, ag, ab = ar + T * a2 * cR[k], ag + T * a2 * cG[k], ab + T * a2 * cB[k]
				T = T * (1 - a2)
				if T < 0.01 then break end
			end
			return r * T + ar, g * T + ag, b * T + ab
		end
	end
end
do
	local floor, sqrt, sin, cos, exp, abs, min, max, acos, asin, log = math.floor, math.sqrt, math.sin, math.cos, math.exp, math.abs, math.min, math.max, math.acos, math.asin, math.log
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
	local PI = math.pi
	local RAD = PI / 180
	local clamp, sstep, mix, noise3, fbm3, ridged3, rgb, dirOf, frame, hi = SG.clamp, SG.sstep, SG.mix, SG.noise3, SG.fbm3, SG.ridged3, SG.rgb, SG.dirOf, SG.frame, SG.hi
	local at = LAYERS.__at
	local function col3(c, d) local t = c or d return rgb(t) end

	function SG.planetSurf(p, kind, seed, c1r, c1g, c1b, c2r, c2g, c2b, c3r, c3g, c3b)
		return function(lon, lat)
			local cr, cg, cb
			local emit = 0
			if kind == "gas" then
				local warp = fbm3(lon * 1.6 + seed, lat * 6, 1.3, 4)
				local t = lat * 5.5 + (warp - 0.5) * 2.4
				local band = 0.5 + 0.5 * sin(t * 3.0)
				local band2 = 0.5 + 0.5 * sin(t * 9.0 + 2.0)
				local m = clamp(band * 0.8 + band2 * 0.25 + (fbm3(lon * 5 + seed, lat * 16, 4.4, 3) - 0.5) * 0.35, 0, 1)
				cr, cg, cb = c2r + (c1r - c2r) * m, c2g + (c1g - c2g) * m, c2b + (c1b - c2b) * m
				local hi3 = sstep(0.62, 0.8, fbm3(lon * 3 + seed * 2, lat * 11, 8.8, 3))
				cr, cg, cb = cr + (c3r - cr) * hi3 * 0.5, cg + (c3g - cg) * hi3 * 0.5, cb + (c3b - cb) * hi3 * 0.5
				if p.spot then
					local sx, sy = (lon - (p.spot[1] or 0.6)) * 1.0, (lat - (p.spot[2] or -0.35)) * 2.0
					local sr = sx * sx + sy * sy
					local sw = exp(-sr * 14)
					local sp = 0.5 + 0.5 * sin(atan2(sy, sx) * 2 + sqrt(sr) * 22 + 1.5)
					cr, cg, cb = cr + (c3r * 0.7 - cr) * sw * (0.55 + 0.3 * sp), cg + (c3g * 0.3 - cg) * sw * (0.55 + 0.3 * sp), cb + (c3b * 0.3 - cb) * sw * (0.55 + 0.3 * sp)
				end
			elseif kind == "earth" then
				local land = fbm3(lon * 1.2 + seed, lat * 2.2, 2.2, 5)
				local ice = sstep(1.0, 1.28, abs(lat) + (fbm3(lon * 3, lat * 3, 5.5, 3) - 0.5) * 0.25)
				local isLand = sstep(0.50, 0.545, land)
				local lr, lg, lb = c3r * 0.62, c3g * 0.7, c3b * 0.4
				local hgt = fbm3(lon * 6 + 3, lat * 6, 1.7, 3)
				lr, lg, lb = lr + (0.5 - lr) * sstep(0.55, 0.8, hgt) * 0.5, lg + (0.45 - lg) * sstep(0.55, 0.8, hgt) * 0.5, lb + (0.3 - lb) * sstep(0.55, 0.8, hgt) * 0.5
				cr, cg, cb = c1r + (lr - c1r) * isLand, c1g + (lg - c1g) * isLand, c1b + (lb - c1b) * isLand
				cr, cg, cb = cr + (0.9 - cr) * ice, cg + (0.93 - cg) * ice, cb + (0.97 - cb) * ice
				local cl = sstep(0.52, 0.72, fbm3(lon * 2.4 + 9 + seed, lat * 4.5, 7.7, 5))
				cr, cg, cb = cr + (0.95 - cr) * cl * 0.8, cg + (0.95 - cg) * cl * 0.8, cb + (0.96 - cb) * cl * 0.8
			elseif kind == "lava" then
				local crust = fbm3(lon * 3 + seed, lat * 3, 3.3, 5)
				local crack = sstep(0.72, 0.9, ridged3(lon * 2.5 + seed, lat * 2.5, 6.1, 4))
				cr, cg, cb = c2r * (0.4 + crust * 0.8), c2g * (0.4 + crust * 0.8), c2b * (0.4 + crust * 0.8)
				emit = crack
				cr, cg, cb = cr + (c1r * 4 - cr) * crack, cg + (c1g * 4 - cg) * crack, cb + (c1b * 4 - cb) * crack
			elseif kind == "ice" then
				local n1 = fbm3(lon * 2 + seed, lat * 3, 1.1, 5)
				local crack = sstep(0.7, 0.88, ridged3(lon * 3 + seed, lat * 3, 2.2, 3))
				cr, cg, cb = c1r + (c2r - c1r) * n1, c1g + (c2g - c1g) * n1, c1b + (c2b - c1b) * n1
				cr, cg, cb = cr * (1 - 0.35 * crack), cg * (1 - 0.35 * crack), cb * (1 - 0.3 * crack)
			else -- "rock"
				local n1 = fbm3(lon * 2.5 + seed, lat * 3.5, 4.1, 5)
				local n2 = fbm3(lon * 9 + seed, lat * 9, 8.1, 3)
				local m = clamp(n1 * 1.2 + (n2 - 0.5) * 0.4 - 0.1, 0, 1)
				cr, cg, cb = c2r + (c1r - c2r) * m, c2g + (c1g - c2g) * m, c2b + (c1b - c2b) * m
				local crat = sstep(0.62, 0.75, fbm3(lon * 12 + 2.2, lat * 12, 1.9, 2))
				cr, cg, cb = cr * (1 - 0.3 * crat), cg * (1 - 0.3 * crat), cb * (1 - 0.3 * crat)
			end
			return cr, cg, cb, emit
		end
	end

	LAYERS.planet = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local rr = (p.size or 10) * 0.5 * RAD
		local tanr = math.tan(rr)
		local kind = p.kind or "gas"
		local c1r, c1g, c1b = col3(p.c1, { 210, 170, 120 })
		local c2r, c2g, c2b = col3(p.c2, { 150, 100, 70 })
		local c3r, c3g, c3b = col3(p.c3, { 240, 225, 200 })
		local lx0, ly0, lz0
		if p.light and p.light ~= "sun" then lx0, ly0, lz0 = dirOf(p.light[1], p.light[2]) else lx0, ly0, lz0 = env.sun[1], env.sun[2], env.sun[3] end
		local lx, ly, lz = lx0 * ax + ly0 * ay + lz0 * az, lx0 * bx + ly0 * by + lz0 * bz, lx0 * cx + ly0 * cy + lz0 * cz
		local tl = (p.tilt or 20) * RAD
		local ct, st = cos(tl), sin(tl)
		local spin = p.spin or 0
		local seed = (p.seed or 1) * 3.7
		local kk = p.k or 1.6
		local atR, atG, atB = col3(p.atmos, { 140, 180, 255 })
		local atmA = p.atmA or 0.8
		local ring = p.ring
		local rtilt, rrot, rin, rout, ra, rcol
		if ring then
			rtilt = (ring.tilt or 18) * RAD
			rrot = (ring.rot or 12) * RAD
			rin, rout = ring.inner or 1.35, ring.outer or 2.3
			ra = ring.a or 0.9
			rcol = ring.col or { 215, 190, 150 }
		end
		local rcr, rcg, rcb
		if ring then rcr, rcg, rcb = rgb(rcol) end
		local erat = ring and sin(rtilt) or 1
		local crot, srot = cos(rrot or 0), sin(rrot or 0)
		local aa = env.pxdeg * RAD / tanr * 0.6
		local outerR = ring and rout or 1
		local reach = (1 + (atmA > 0 and 0.35 or 0.05)) * max(1, outerR)
		local function ringShade(u, v)
			local rad = sqrt(u * u + v * v)
			if rad < rin or rad > rout then return 0, 0, 0, 0 end
			local t = (rad - rin) / (rout - rin)
			local cC = sstep(0.0, 0.05, t) * sstep(0.20, 0.15, t) * 0.26
			local cB = sstep(0.15, 0.21, t) * sstep(0.575, 0.54, t)
			local cA = sstep(0.605, 0.635, t) * sstep(0.935, 0.90, t) * 0.74
			local dens = max(cC, cB, cA)
			dens = dens * (1 - 0.8 * sstep(0.014, 0.0, abs(t - 0.845)))
			local rip = 0.90 + 0.10 * sin(t * 52 + noise3(t * 7, seed, 1.1) * 5) * (0.5 + 0.5 * noise3(t * 17, seed, 5.5))
			local tone = (0.62 + 0.55 * cB + 0.18 * cA) * rip
			return rcr * tone, rcg * tone, rcb * tone, ra * dens
		end
		local surf = SG.planetSurf(p, kind, seed, c1r, c1g, c1b, c2r, c2g, c2b, c3r, c3g, c3b)
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.3 then return r, g, b end
			local X = (ax * x + ay * y + az * z) / d / tanr
			local Y = (bx * x + by * y + bz * z) / d / tanr
			local q2 = X * X + Y * Y
			if q2 > reach * reach then return r, g, b end
			local ru, rv, ringA, ringR, ringG, ringB, nearSide
			if ring then
				local u0, v0 = X * crot + Y * srot, -X * srot + Y * crot
				ru, rv = u0, v0 / erat
				ringR, ringG, ringB, ringA = ringShade(ru, rv)
				nearSide = rv < 0
			end
			local rad = sqrt(q2)
			if ring and ringA > 0 and not nearSide then
				local sh = (rad < 1 and 0) or 1
				if rad >= 1 then
					r, g, b = r + (ringR * kk - r) * ringA * sh, g + (ringG * kk - g) * ringA * sh, b + (ringB * kk - b) * ringA * sh
				end
			end
			if rad > 1 and atmA > 0 then
				local f = exp(-(rad - 1) * 14) * 0.5 * atmA
				local lit = clamp(0.5 + 0.5 * (X * lx + Y * ly) / max(rad, 1e-3), 0, 1) * (0.35 + 0.65 * clamp(lz * 0.5 + 0.6, 0, 1))
				r, g, b = r + atR * f * lit, g + atG * f * lit, b + atB * f * lit
			end
			local cov = sstep(1 + aa, 1 - aa, rad)
			if cov > 0 then
				local Z = sqrt(max(0, 1 - q2))
				local nx, ny = X * ct - Y * st, X * st + Y * ct
				local lat = asin(clamp(ny, -1, 1))
				local lon = atan2(nx, Z) + spin * RAD
				local cr, cg, cb, emit = surf(lon, lat)
				local mu0 = X * lx + Y * ly + Z * lz
				local lit = sstep(-0.06, 0.32, mu0) * (0.25 + 0.75 * clamp(mu0 * 1.2, 0, 1) ^ 0.7 + 0.0)
				lit = clamp(lit, 0, 1)
				local amb = 0.025
				local R, G, B = cr * (lit + amb) * kk, cg * (lit + amb) * kk, cb * (lit + amb) * kk
				if kind == "earth" and mu0 < 0.1 then
					local city = sstep(0.62, 0.8, fbm3(lon * 14 + seed, lat * 14, 3.3, 3)) * sstep(0.53, 0.55, fbm3(lon * 1.2 + seed, lat * 2.2, 2.2, 5)) * sstep(0.1, -0.05, mu0)
					R, G, B = R + 0.9 * city, G + 0.6 * city, B + 0.25 * city
				end
				if kind == "lava" then R, G, B = R + cr * emit * 0.9, G + cg * emit * 0.9, B + cb * emit * 0.9 end
				if atmA > 0 then
					local fr = (1 - Z) ^ 3.2
					local sunSide = clamp(0.25 + 0.75 * mu0 * 1.4, 0, 1)
					R, G, B = R + atR * fr * atmA * 1.1 * sunSide * kk * 0.55, G + atG * fr * atmA * 1.1 * sunSide * kk * 0.55, B + atB * fr * atmA * 1.1 * sunSide * kk * 0.55
				end
				r, g, b = r * (1 - cov) + R * cov, g * (1 - cov) + G * cov, b * (1 - cov) + B * cov
			end
			if ring and ringA > 0 and nearSide then
				local lightK = 1
				r, g, b = r + (ringR * kk - r) * ringA * lightK, g + (ringG * kk - g) * ringA * lightK, b + (ringB * kk - b) * ringA * lightK
			end
			return r, g, b
		end
	end

	function SG.auroraCols(pal)
		local cols
		if pal == "violet" then
			cols = { { 0.0, { 255, 90, 200 } }, { 0.12, { 170, 90, 255 } }, { 0.45, { 110, 110, 255 } }, { 1.0, { 90, 80, 230 } } }
		elseif pal == "teal" then
			cols = { { 0.0, { 120, 255, 220 } }, { 0.2, { 50, 255, 210 } }, { 0.6, { 60, 190, 255 } }, { 1.0, { 130, 100, 255 } } }
		elseif pal == "red" then
			cols = { { 0.0, { 255, 80, 90 } }, { 0.4, { 255, 60, 80 } }, { 1.0, { 200, 40, 120 } } }
		else
			cols = { { 0.0, { 255, 80, 190 } }, { 0.07, { 110, 255, 170 } }, { 0.35, { 60, 255, 130 } }, { 0.7, { 150, 255, 100 } }, { 1.0, { 255, 90, 90 } } }
		end
		return cols
	end

	LAYERS.aurora = function(p, env)
		local az0 = (p.az or 0)
		local span = p.span or 120
		local R0 = p.d or 4.0
		local A = p.a or 1
		local wave = p.wave or 1.0
		local folds = p.folds or 1.0
		local seed = (p.seed or 1) * 7.3
		local pal = p.pal or "green"
		local H0, H1 = p.h0 or 1.0, p.h1 or 3.2
		local cols = SG.auroraCols(pal)
		local CR, CG, CB = {}, {}, {}
		for i = 0, 64 do CR[i], CG[i], CB[i] = SG.ramp(cols, i / 64) end
		local ymin = p.ymin or 0.04
		local function Rof(a)   -- 方位 a (度) でのカーテンまでの とおさ
			return R0 + wave * (noise3(a * 0.020 * folds + seed, 0.7, 0.2) * 1.0 + 0.45 * noise3(a * 0.055 * folds + seed * 2, 1.3, 0.8)) * R0 * 0.35
		end
		return function(x, y, z, r, g, b)
			if y < ymin then return r, g, b end
			local a = atan2(x, -z) / RAD - az0
			a = (a + 180) % 360 - 180
			local aa = abs(a)
			if aa > span * 0.5 + 8 then return r, g, b end
			local R = Rof(a)
			local tn = y / sqrt(1 - y * y)          -- tan(高さ)
			local h = R * tn                         -- カーテンに あたる高さ
			local hn = (h - H0) / (H1 - H0)
			if hn < -0.08 or hn > 1.7 then return r, g, b end
			local dR = (Rof(a + 0.8) - Rof(a - 0.8)) / 1.6
			local fold = 1 + clamp(abs(dR) * 5, 0, 1.2)
			local ray = 0.5 + 0.5 * noise3(a * 0.65 + seed, 2.2, 0.4)
			local fine = 0.55 + 0.45 * noise3(a * 2.4 + seed * 3, 5.1, 1.9)
			local rayLen = 0.55 + 0.9 * (noise3(a * 0.30 + seed * 5, 3.3, 7.1) * 0.5 + 0.5)
			local big = 0.45 + 0.95 * (noise3(a * 0.07 + seed * 7, 9.3, 2.1) * 0.5 + 0.5)
			local top = exp(-clamp(hn, 0, 2) * (2.4 / rayLen))
			local bot = sstep(-0.06, 0.05, hn)
			local I = ray * ray * fine * big * top * bot * fold * sstep(1.7, 1.0, hn)
			I = I * sstep(span * 0.5 + 8, span * 0.5 - 14, aa)
			local ci = clamp(floor(clamp(hn, 0, 1) * 64 + 0.5), 0, 64)
			local f = A * I * 0.85
			return r + CR[ci] * f, g + CG[ci] * f, b + CB[ci] * f
		end
	end

	LAYERS.rainbow = function(p, env)
		local sx, sy, sz = -env.sun[1], -env.sun[2], -env.sun[3]
		if p.el then
			sx, sy, sz = dirOf(atan2(env.sun[1], -env.sun[3]) / RAD + 180 + (p.daz or 0), -p.el)
		end
		local A = p.a or 0.5
		local W = p.w or 1.7
		local sec = p.sec or 0.35
		local seed = (p.seed or 1) * 3.3
		local az = atan2(sx, -sz) / RAD
		local stops = { { 0, { 150, 60, 255 } }, { 0.18, { 70, 90, 255 } }, { 0.36, { 40, 230, 255 } }, { 0.52, { 80, 255, 90 } }, { 0.68, { 255, 250, 60 } }, { 0.84, { 255, 150, 40 } }, { 1, { 255, 50, 40 } } }
		local LR, LG, LB = {}, {}, {}
		for i = 0, 64 do LR[i], LG[i], LB[i] = SG.ramp(stops, i / 64) end
		return function(x, y, z, r, g, b)
			if y < -0.03 then return r, g, b end
			local d = x * sx + y * sy + z * sz
			if d < 0.55 then return r, g, b end
			local ang = acos(d > 1 and 1 or d) / RAD
			if ang < 36 or ang > 55 then return r, g, b end
			local mask = 0.55 + 0.45 * noise3(atan2(x, -z) * 2.2 + seed, 1.1, 0.3)
			mask = mask * sstep(-0.02, 0.12, y)
			local out_r, out_g, out_b = r, g, b
			local t = (ang - (42 - W * 0.55)) / (W * 1.1)
			if t > -0.1 and t < 1.1 then
				local k = sstep(-0.08, 0.14, t) * sstep(1.08, 0.86, t) * A * mask
				local ci = clamp(floor(t * 64 + 0.5), 0, 64)
				out_r, out_g, out_b = out_r + LR[ci] * k, out_g + LG[ci] * k, out_b + LB[ci] * k
			end
			local inner = sstep(42 - W * 1.6, 42 - W * 0.4, ang) * sstep(42 + W * 0.2, 42 - W * 0.3, ang) * 0.06 * A * mask
			out_r, out_g, out_b = out_r + inner, out_g + inner, out_b + inner
			local t2 = (ang - (51.5 - W * 0.8)) / (W * 1.6)
			if t2 > -0.1 and t2 < 1.1 then
				local k = sstep(-0.08, 0.14, t2) * sstep(1.08, 0.86, t2) * A * sec * mask
				local ci = clamp(floor((1 - t2) * 64 + 0.5), 0, 64)
				out_r, out_g, out_b = out_r + LR[ci] * k, out_g + LG[ci] * k, out_b + LB[ci] * k
			end
			return out_r, out_g, out_b
		end
	end

	LAYERS.ridge = function(p, env)
		local kind = p.kind or "mountain"
		local h0, h1 = (p.h and p.h[1]) or 2, (p.h and p.h[2]) or 6
		local cr, cg, cb = rgb(p.col or { 20, 24, 40 })
		local dr, dg, db = cr, cg, cb
		if p.col2 then dr, dg, db = rgb(p.col2) end
		local base = p.base or -6
		local seed = p.seed or 1
		local n = p.n or 24
		local fogc = p.fog
		local fr, fg, fb, fa
		if fogc then fr, fg, fb = rgb(fogc[1]); fa = fogc[2] or 0.5 end
		local rimc = p.rim
		local rmr, rmg, rmb
		if rimc then rmr, rmg, rmb = rgb(rimc) end
		local litc = p.lit
		local ltr, ltg, ltb
		local litaz = p.litaz or (atan2(env.sun[1], -env.sun[3]) / RAD)
		if litc then ltr, ltg, ltb = rgb(litc) end
		local lights = p.lights
		local lcols = {}
		if lights then for i, c in ipairs(lights) do local a1, a2, a3 = rgb(c); lcols[i] = { a1, a2, a3 } end end
		local atc = (p.at or 0)
		local aa = env.pxdeg
		local rng = SG.rng(seed * 101 + 7)
		local LUT = {}
		local STEPS = 7200
		local cell = 360 / n
		local cellH = {}
		for i = 0, n + 1 do cellH[i] = rng() end
		local cellW = {}
		for i = 0, n + 1 do cellW[i] = 0.5 + rng() end
		local function hfun(azd)
			local t = (azd % 360)
			if kind == "mountain" or kind == "ice" then
				local ua = t / 360 * 2 * PI
				local cu, su = cos(ua), sin(ua)
				local K1, K2, K3 = n * 0.5 / (2 * PI) * 1.0, n * 1.3 / (2 * PI), n * 3.4 / (2 * PI)
				local r1 = 1 - abs(noise3(cu * K1 + seed, su * K1, 0.3))
				local r2 = 1 - abs(noise3(cu * K2 + seed * 2, su * K2, 0.9))
				local r3 = 1 - abs(noise3(cu * K3 + seed * 3, su * K3, 1.9))
				local m = (r1 * r1 * 0.62 + r2 * r2 * 0.28 + r3 * r3 * 0.10)
				local env2 = 0.55 + 0.45 * noise3(cu * 0.5 + seed, su * 0.5, 5.5)
				if kind == "ice" then
					return h0 + (h1 - h0) * clamp(m * 1.7 * (0.35 + env2 * 0.9) - 0.34, 0, 1) ^ 1.15
				end
				return h0 + (h1 - h0) * clamp(m * 1.25 * (0.5 + env2 * 0.7) - 0.1, 0, 1)
			elseif kind == "hill" or kind == "dunes" then
				local u = t / 360 * PI * 2
				local m = 0.5 + 0.28 * sin(u * 3 + seed) + 0.18 * sin(u * 7 + seed * 2.1) + 0.08 * sin(u * 13 + seed * 3.3)
				if kind == "dunes" then m = 0.5 + 0.35 * sin(u * 4 + seed) + 0.15 * sin(u * 9 + seed * 2) end
				return h0 + (h1 - h0) * clamp(m, 0, 1)
			elseif kind == "pine" or kind == "forest" then
				local tw = p.tw or ((kind == "pine") and 1.1 or 2.0)
				local ua = t / 360 * 2 * PI
				local K = n * 0.10 / (2 * PI) * 6
				local envl = 0.5 + 0.5 * noise3(cos(ua) * K + seed, sin(ua) * K, 2.3)
				local ground = h0 * 0.55
				local top = h0 + (h1 - h0) * (0.25 + 0.75 * envl)
				local u = t / tw
				local ci = floor(u)
				local best = ground
				for j = -2, 2 do
					local c2 = ci + j
					local h1r = hi((c2 * 7 + 3) % 4099, (seed * 13 + 5) % 977)
					local h2r = hi((c2 * 11 + 1) % 4099, (seed * 7 + 9) % 977)
					local center = c2 + 0.5 + (h1r - 0.5) * 0.7
					local dist = abs(u - center)
					local hw = (kind == "pine") and (0.50 + 0.30 * h2r) or (0.85 + 0.50 * h2r)
					if dist < hw then
						local tree = top * (0.52 + 0.48 * h1r)
						local sp
						if kind == "pine" then
							sp = 1 - dist / hw
							sp = sp * (0.90 + 0.10 * (0.5 + 0.5 * sin(sp * 19 + h2r * 6)))
						else
							local q = dist / hw
							sp = sqrt(max(0, 1 - q * q)) * (0.8 + 0.2 * (0.5 + 0.5 * sin(u * 9 + h1r * 5)))
						end
						local v = ground + (tree - ground) * sp
						if v > best then best = v end
					end
				end
				return best
			elseif kind == "crystal" then
				local ci = floor(t / cell)
				local fx = t / cell - ci
				local hv = h0 + (h1 - h0) * cellH[ci % (n + 1)] ^ 1.3
				local xs = (fx - 0.5 - (cellW[ci % (n + 1)] - 1) * 0.2) * 2
				local sl = 1.8 + cellW[ci % (n + 1)]
				local tip = hv * (1 - abs(xs) * sl * 0.5)
				return max(h0 * 0.5, tip)
			elseif kind == "city" then
				local u = t / cell
				local ci = floor(u)
				local hv = h0 + (h1 - h0) * (cellH[ci % (n + 1)] ^ 1.6)
				local fx = u - ci
				local wdt = 0.55 + cellW[ci % (n + 1)] * 0.4
				if fx > wdt then return h0 * 0.55 end
				local ant = (cellH[(ci * 7) % (n + 1)] > 0.84 and abs(fx - wdt * 0.5) < 0.04 * wdt) and (h1 - h0) * 0.22 or 0
				return hv + ant
			elseif kind == "castle" then
				local dx = (t - atc + 540) % 360 - 180
				local ax2 = abs(dx)
				local wallH = h0 * 0.8
				local hgt = 0
				local towers = { { 0, 0.34, 1.0 }, { -6.5, 0.9, 0.62 }, { 6.5, 0.9, 0.62 }, { -12, 0.7, 0.5 }, { 12, 0.7, 0.5 }, { -3.2, 0.5, 0.78 }, { 3.2, 0.5, 0.78 } }
				if ax2 < 15 then hgt = wallH end
				for _, tw in ipairs(towers) do
					local c = tw[1]
					local hw = tw[2]
					local th = h0 + (h1 - h0) * tw[3]
					local dd = abs(dx - c)
					if dd < hw then hgt = max(hgt, th * 0.62) end
					local roofH = th * 0.5
					if dd < hw * 1.25 then hgt = max(hgt, th * 0.62 + roofH * (1 - dd / (hw * 1.25))) end
				end
				return hgt
			elseif kind == "volcano" then
				local dx = (t - atc + 540) % 360 - 180
				local ax2 = abs(dx)
				local W = p.w or 26
				local cone = h1 * max(0, 1 - ax2 / W) ^ 1.15
				local crater = (ax2 < W * 0.1) and (-(1 - ax2 / (W * 0.1)) * h1 * 0.07) or 0
				local rough = (noise3(t * 0.4 + seed, 1.1, 0.7)) * h1 * 0.04
				local far = h0 * (0.55 + 0.45 * (0.5 + 0.5 * noise3(t / 40 + seed, 3.3, 1.1)))
				return max(far, cone + crater + rough)
			end
			return h0
		end
		for i = 0, STEPS - 1 do LUT[i] = hfun(i * 360 / STEPS) end
		LUT[STEPS] = LUT[0]
		local winSz = p.win or 0.16
		return function(x, y, z, r, g, b)
			local el = asin(y) / RAD
			if el > h1 + (kind == "city" and (h1 - h0) * 0.3 or 0) + 3 then return r, g, b end
			local azd = atan2(x, -z) / RAD
			if azd < 0 then azd = azd + 360 end
			local fi = azd / 360 * STEPS
			local i0 = floor(fi)
			local tt = fi - i0
			local H = LUT[i0] * (1 - tt) + LUT[i0 + 1] * tt
			if kind == "mountain" or kind == "ice" then H = H + (noise3(cos(azd * RAD) * 126 + seed, sin(azd * RAD) * 126, 1.3) * 0.5) * (h1 - h0) * 0.06 end
			local cov
			if kind == "city" or kind == "castle" or kind == "crystal" then
				cov = sstep(H + aa * 0.5, H - aa * 0.5, el)
			else
				cov = sstep(H + aa, H - aa, el)
			end
			if cov <= 0 then return r, g, b end
			local depth = clamp((H - el) / max(0.3, H - base), 0, 1)
			local R, G, B = cr + (dr - cr) * depth, cg + (dg - cg) * depth, cb + (db - cb) * depth
			if litc then
				local i1, i2 = (i0 - 10) % STEPS, (i0 + 10) % STEPS
				local slope = (LUT[i2] - LUT[i1]) / 1.0           -- 1度あたりの高さの変化
				local sgn = sin((litaz - azd) * RAD)
				local face = clamp(0.5 - slope * (sgn >= 0 and 1 or -1) * 0.55, 0, 1)
				local dh = H - el
				local tex = noise3(azd * 0.85 + dh * 0.75 + seed, dh * 1.5, 3.7) * 0.5 + 0.5
				local tex2 = noise3(azd * 2.1 - dh * 1.2, dh * 3.1, 8.1) * 0.5 + 0.5
				local snow = sstep(0.62, 0.05, depth)
				local L = clamp(face * 0.8 + (tex - 0.5) * 0.7 + (tex2 - 0.5) * 0.25, 0, 1) * (0.25 + 0.75 * snow)
				R, G, B = R + (ltr - R) * L, G + (ltg - G) * L, B + (ltb - B) * L
			end
			if fogc then
				local fk = fa * (0.35 + 0.65 * (1 - depth))
				R, G, B = R + (fr - R) * fk, G + (fg - G) * fk, B + (fb - B) * fk
			end
			if rimc then
				local rim = exp(-(H - el) / 0.35) * (p.rimk or 0.8)
				R, G, B = R + rmr * rim, G + rmg * rim, B + rmb * rim
			end
			if lights and (kind == "city" or kind == "castle") then
				local tcell = azd / (kind == "city" and (360 / n) or 360 * winSz / 360)
				local wcol = floor(azd / (winSz * 1.0))
				local wrow = floor((H - el) / (winSz * 1.6))
				local fxw = (azd / winSz) % 1
				local fyw = ((H - el) / (winSz * 1.6)) % 1
				if kind == "city" and el > h0 * 0.15 and (H - el) > winSz * 0.9 then
					local hsh = hi(wcol * 17 + 3, wrow * 29 + floor(azd / (360 / n)) * 7)
					if hsh > 0.42 and fxw > 0.22 and fxw < 0.78 and fyw > 0.2 and fyw < 0.8 then
						local lc = lcols[1 + floor(hsh * 997) % #lcols]
						local gl = (p.lk or 1.4)
						R, G, B = R + lc[1] * gl, G + lc[2] * gl, B + lc[3] * gl
					end
				elseif kind == "castle" and (H - el) > 0.4 then
					local hsh = hi(wcol * 13, wrow * 5)
					if hsh > 0.7 and fxw > 0.3 and fxw < 0.7 and fyw > 0.25 and fyw < 0.75 then
						local lc = lcols[1 + floor(hsh * 997) % #lcols]
						R, G, B = R + lc[1] * 1.6, G + lc[2] * 1.6, B + lc[3] * 1.6
					end
				end
			end
			return r + (R - r) * cov, g + (G - g) * cov, b + (B - b) * cov
		end
	end

	LAYERS.haze = function(p, env)
		local e0 = p.el or 0
		local hh = p.h or 6
		local cr, cg, cb = rgb(p.col or { 200, 210, 230 })
		local A = p.a or 0.5
		local nz = p.n or 0
		local seed = (p.seed or 1) * 5.1
		local sx = p.sun
		return function(x, y, z, r, g, b)
			local el = asin(y) / RAD
			local t = (el - e0) / hh
			if t > 3 or t < -3 then return r, g, b end
			local k = exp(-t * t) * A
			if nz > 0 then k = k * (1 - nz + nz * (fbm3(atan2(x, -z) * 3 + seed, el * 0.3, 1.7, 3))) end
			if sx then
				local d = x * env.sun[1] + y * env.sun[2] + z * env.sun[3]
				k = k * (1 + sx * clamp(d, 0, 1) ^ 3)
			end
			return r + (cr - r) * k, g + (cg - g) * k, b + (cb - b) * k
		end
	end

	LAYERS.rays = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local cr, cg, cb = rgb(p.col or { 255, 240, 200 })
		local A = p.a or 0.3
		local w = (p.w or 60) * RAD
		local K = p.k or 9
		local pw = p.p or 2
		local seed = (p.seed or 1) * 2.7
		local ymin = p.ymin
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.2 then return r, g, b end
			local u = (ax * x + ay * y + az * z)
			local v = (bx * x + by * y + bz * z)
			local ang = atan2(v, u)
			local th = acos(d > 1 and 1 or d)
			local fall = exp(-th / w)
			if fall < 0.02 then return r, g, b end
			local s = noise3(cos(ang) * K * 0.5 + seed, sin(ang) * K * 0.5, 0.6) * 0.5 + 0.5
			local s2 = noise3(cos(ang) * K * 1.7 + seed, sin(ang) * K * 1.7, 4.4) * 0.5 + 0.5
			local m = clamp(s * 0.7 + s2 * 0.5 - 0.25, 0, 1) ^ pw
			local k = A * fall * m * 2.2
			if ymin then k = k * sstep(ymin - 0.05, ymin + 0.05, y) end
			return r + cr * k, g + cg * k, b + cb * k
		end
	end

	LAYERS.halo = function(p, env)
		local cx, cy, cz = at(env, p.at or "sun")
		local A = p.a or 0.25
		local R = p.rad or 22
		local W = p.w or 1.6
		local dogs = p.dogs
		local el = asin(clamp(cy, -1, 1)) / RAD
		local azs = atan2(cx, -cz) / RAD
		local dax = R / max(0.3, cos(el * RAD))
		local dx1, dy1, dz1 = dirOf(azs + dax, el)
		local dx2, dy2, dz2 = dirOf(azs - dax, el)
		local y0 = p.ymin or -0.05
		return function(x, y, z, r, g, b)
			if y < y0 then return r, g, b end
			local d = cx * x + cy * y + cz * z
			if d < 0.8 then return r, g, b end
			local ang = acos(d > 1 and 1 or d) / RAD
			local R2, G2, B2 = 0, 0, 0
			if ang > R - 5 and ang < R + 6 then
				local kr = exp(-((ang - (R - 0.5)) / W) ^ 2)
				local kg = exp(-((ang - R) / (W * 1.1)) ^ 2)
				local kb = exp(-((ang - (R + 0.6)) / (W * 1.3)) ^ 2)
				R2, G2, B2 = kr * 1.0, kg * 0.9, kb * 1.0
				local f = 0.78 + 0.22 * noise3(atan2(x, -z) * 6, 1.3, 0.9)
				R2, G2, B2 = R2 * f * A, G2 * f * A, B2 * f * A
			end
			if dogs then
				for _, q in ipairs({ { dx1, dy1, dz1 }, { dx2, dy2, dz2 } }) do
					local d2 = q[1] * x + q[2] * y + q[3] * z
					if d2 > 0.995 then
						local a2 = acos(d2 > 1 and 1 or d2) / RAD
						local k = exp(-(a2 / 1.2) ^ 2) * A * 3
						R2, G2, B2 = R2 + k * 1.0, G2 + k * 0.85, B2 + k * 0.7
					end
				end
			end
			return r + R2, g + G2, b + B2
		end
	end

	LAYERS.nebula = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local rr = (p.size or 20) * RAD
		local tanr = math.tan(rr)
		local c1r, c1g, c1b = rgb(p.c1 or { 255, 90, 160 })
		local c2r, c2g, c2b = rgb(p.c2 or { 120, 90, 255 })
		local c3r, c3g, c3b = rgb(p.c3 or { 255, 200, 140 })
		local A = p.a or 0.5
		local seed = (p.seed or 1) * 6.1
		local dark = p.dark
		local rot = (p.rot or 0) * RAD
		local cro, sro = cos(rot), sin(rot)
		local sq = p.squash or 1
		local wp = p.warp or 1.2
		local sc = p.scale or 2.4
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.3 then return r, g, b end
			local X = (ax * x + ay * y + az * z) / d / tanr
			local Y = (bx * x + by * y + bz * z) / d / tanr
			local q2 = X * X + Y * Y
			if q2 > 1.5 then return r, g, b end
			local win = sstep(1.5, 0.7, q2)
			local X2, Y2 = (X * cro - Y * sro), (X * sro + Y * cro) / sq
			local rad2 = X2 * X2 + Y2 * Y2
			local env2 = exp(-rad2 * 2.6) * win
			if env2 < 0.01 then return r, g, b end
			local wx = fbm3(X2 * sc + seed, Y2 * sc, 1.3, 3) - 0.5
			local wy = fbm3(X2 * sc + seed + 7, Y2 * sc + 3, 4.1, 3) - 0.5
			local n1 = fbm3(X2 * sc * 1.3 + wx * wp * 2 + seed, Y2 * sc * 1.3 + wy * wp * 2, 2.2, 5)
			local dens = clamp((n1 - 0.32) * 1.9, 0, 1) * env2
			if dark then
				local k = dens * A
				return r * (1 - k), g * (1 - k), b * (1 - k)
			end
			local m2 = fbm3(X2 * sc * 0.9 - wx * 1.5 + 11, Y2 * sc * 0.9 - wy * 1.5, 6.6, 3)
			local R = c1r + (c2r - c1r) * m2
			local G = c1g + (c2g - c1g) * m2
			local B = c1b + (c2b - c1b) * m2
			local core = exp(-rad2 * 7) * sstep(0.45, 0.75, n1)
			R, G, B = R + (c3r - R) * core, G + (c3g - G) * core, B + (c3b - B) * core
			local lane = sstep(0.70, 0.92, ridged3(X2 * sc * 1.1 + seed, Y2 * sc * 1.1, 9.1, 3)) * 0.4
			local k = dens * A * (1 - lane)
			return r + R * k, g + G * k, b + B * k
		end
	end
end
do
	local floor, sqrt, sin, cos, exp, abs, min, max, acos, asin, log = math.floor, math.sqrt, math.sin, math.cos, math.exp, math.abs, math.min, math.max, math.acos, math.asin, math.log
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
	local PI = math.pi
	local RAD = PI / 180
	local clamp, sstep, mix, noise3, fbm3, ridged3, rgb, dirOf, frame, hi, toFace, faceDir = SG.clamp, SG.sstep, SG.mix, SG.noise3, SG.fbm3, SG.ridged3, SG.rgb, SG.dirOf, SG.frame, SG.hi, SG.toFace, SG.faceDir
	local at = LAYERS.__at

	LAYERS.galaxy = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local rr = (p.size or 14) * RAD
		local tanr = math.tan(rr)
		local A = p.a or 1
		local ci = cos((p.incl or 55) * RAD)
		local rot = (p.rot or 20) * RAD
		local cro, sro = cos(rot), sin(rot)
		local arms = p.arms or 2
		local seed = (p.seed or 1) * 3.3
		local twist = p.twist or 3.2
		local c1r, c1g, c1b = rgb(p.core or { 255, 225, 170 })
		local c2r, c2g, c2b = rgb(p.arm or { 140, 170, 255 })
		local c3r, c3g, c3b = rgb(p.hii or { 255, 110, 170 })
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.3 then return r, g, b end
			local X = (ax * x + ay * y + az * z) / d / tanr
			local Y = (bx * x + by * y + bz * z) / d / tanr
			if X * X + Y * Y > 1.7 then return r, g, b end
			local u0, v0 = X * cro - Y * sro, (X * sro + Y * cro) / ci
			local rad = sqrt(u0 * u0 + v0 * v0)
			if rad > 1.35 then return r, g, b end
			local ang = atan2(v0, u0)
			local disk = exp(-rad * 3.2) * (rad < 1.2 and sstep(1.25, 0.95, rad) or 0)
			local bulge = exp(-rad * rad * 26)
			local ph = ang - twist * log(rad + 0.05) * 1.0
			local arm = (0.5 + 0.5 * cos(arms * ph)) ^ 2.2
			local nz = fbm3(u0 * 5 + seed, v0 * 5, 2.2, 4)
			local a_ = disk * (0.18 + 0.95 * arm * (0.45 + nz * 0.9))
			local dust = sstep(0.55, 0.9, 0.5 + 0.5 * cos(arms * ph - 0.9)) * sstep(0.1, 0.35, rad) * sstep(0.85, 0.4, rad) * (0.4 + nz * 0.8)
			local gr = fbm3(u0 * 22 + seed, v0 * 22, 5.5, 3)
			local hii = sstep(0.64, 0.8, gr) * arm * disk * 2.0
			local ck = clamp(bulge * 1.5, 0, 1)
			local R, G, B = c2r + (c1r - c2r) * ck, c2g + (c1g - c2g) * ck, c2b + (c1b - c2b) * ck
			local I = (a_ * (1 - 0.7 * dust) + bulge * 1.6) * A
			return r + R * I + c3r * hii * A * 0.6, g + G * I + c3g * hii * A * 0.6, b + B * I + c3b * hii * A * 0.6
		end
	end

	LAYERS.eclipse = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local R = (p.size or 4) * 0.5 * RAD
		local A = p.a or 1
		local eq = (p.eq or 10) * RAD
		local seed = (p.seed or 1) * 4.1
		local aa = env.pxdeg * RAD * 0.9
		local bead = (p.bead or 80) * RAD
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.9 then return r, g, b end
			local th = acos(d > 1 and 1 or d)
			local rho = th / R
			local u = (ax * x + ay * y + az * z)
			local v = (bx * x + by * y + bz * z)
			local ph = atan2(v, u)
			local k = 0
			if rho > 0.98 then
				local s1 = 0.5 + 0.5 * noise3(cos(ph) * 2.2 + seed, sin(ph) * 2.2, 0.7)
				local s2 = 0.5 + 0.5 * noise3(cos(ph) * 7 + seed, sin(ph) * 7, 3.3)
				local e1 = exp(-(sin(ph - eq)) ^ 2 * 5.5)
				local inner = 2.2 * rho ^ -4.6
				local outer = 0.62 * rho ^ -2.0 * (0.30 + 1.9 * e1) * (0.40 + 1.0 * s1) * (0.7 + 0.6 * s2)
				k = (inner + outer) * A
			end
			local cr, cg, cb = 1.0, 0.97, 0.9
			local R2, G2, B2 = r + cr * k, g + cg * k, b + cb * k
			local chrom = sstep(1.0, 1.012, rho) * sstep(1.06, 1.015, rho) * 0.9
			R2, G2, B2 = R2 + 2.5 * chrom * 0.9, G2 + 0.35 * chrom, B2 + 0.7 * chrom
			local bd = exp(-((rho - 1.0) * 30) ^ 2) * exp(-((ph - bead + PI) % (2 * PI) - PI) ^ 2 * 55) * 30
			R2, G2, B2 = R2 + bd, G2 + bd * 0.97, B2 + bd * 0.9
			local cov = sstep(1 + aa / R, 1 - aa / R, rho)
			return R2 * (1 - cov) + 0.0015 * cov, G2 * (1 - cov) + 0.0015 * cov, B2 * (1 - cov) + 0.002 * cov
		end
	end

	LAYERS.lens = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local rs = (p.size or 3) * RAD
		local rE = (p.ring or 1.9) * rs            -- アインシュタインリング
		local cr, cg, cb = rgb(p.col or { 255, 170, 80 })
		local A = p.disk or 1
		local tl = (p.tilt or 9) * RAD
		local ct, st = cos(tl), sin(tl)
		local ecc = 0.11
		local aa = env.pxdeg * RAD
		env.warp = function(x, y, z)
			local d = cx * x + cy * y + cz * z
			if d < 0.7 then return x, y, z end
			local th = acos(d > 1 and 1 or d)
			if th < 1e-5 then return x, y, z end
			local th2 = th - rE * rE / th * 0.55
			local u = ax * x + ay * y + az * z
			local v = bx * x + by * y + bz * z
			local l = sqrt(u * u + v * v)
			if l < 1e-9 then return x, y, z end
			local nu, nv = u / l, v / l
			local s, c = sin(th2), cos(th2)
			local px = cx * c + (ax * nu + bx * nv) * s
			local py = cy * c + (ay * nu + by * nv) * s
			local pz = cz * c + (az * nu + bz * nv) * s
			return px, py, pz
		end
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.9 then return r, g, b end
			local th = acos(d > 1 and 1 or d)
			local u = (ax * x + ay * y + az * z)
			local v = (bx * x + by * y + bz * z)
			local U, V = u * ct + v * st, -u * st + v * ct
			local rho = th / rs
			local R2 = 0
			local ring = exp(-((rho - 1.05) * 9) ^ 2) * 3.0
			local band = exp(-(V / (rs * (ecc + 0.02 * abs(U) / rs))) ^ 2) * sstep(1.0, 1.25, abs(U) / rs) * sstep(4.2, 2.4, abs(U) / rs)
			local doppler = 0.55 + 0.45 * clamp(-U / rs / 2.5, -1, 1)
			local arcs = exp(-((rho - 1.9) * 1.6) ^ 2) * (clamp(abs(V) / max(th, 1e-5), 0, 1) ^ 1.6) * sstep(3.2, 1.3, rho) * 0.9
			local lensed = sstep(1.1, 1.5, rho) * arcs * (0.6 + 0.6 * noise3(atan2(V, U) * 3, rho * 2, 1.1))
			local I = (band * doppler * (1.1 + 0.8 * exp(-(abs(U) / rs - 1.2)))) * A * 2.2 + lensed * A * 1.5 + ring * A * 0.8
			local sk = r + cr * I * 1.2
			local sg = g + cg * I * 1.2 * (0.8 + 0.3 * band)
			local sb = b + cb * I * 1.2 * (0.45 + 0.5 * band) + 0.15 * I
			local cov = sstep(1 + aa / rs, 1 - aa / rs, rho)
			return sk * (1 - cov), sg * (1 - cov), sb * (1 - cov)
		end
	end

	LAYERS.comet = function(p, env)
		local cx, cy, cz = at(env, p.at)
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local L = (p.tail or 22) * RAD
		local dir = (p.dir or 200) * RAD
		local td, ts = cos(dir), sin(dir)
		local A = p.a or 1
		local s0 = (p.size or 0.9) * RAD
		local seed = (p.seed or 1) * 2.2
		local cu, cv = -ts, td        -- しっぽに直角
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			if d < 0.7 then return r, g, b end
			local u = (ax * x + ay * y + az * z)
			local v = (bx * x + by * y + bz * z)
			local th = sqrt(u * u + v * v)
			local k1 = A * (0.5 / (1 + (th / s0) ^ 2.2) + 0.9 * exp(-(th / (s0 * 0.22)) ^ 2))
			local t = u * td + v * ts            -- しっぽの向きの距離
			local s = u * cu + v * cv
			local R, G, B = k1 * 1.0, k1 * 0.95, k1 * 0.85
			if t > -s0 then
				local tt = max(t, 0)
				local curve = tt * tt * 0.5 / L
				local w1 = s0 * 0.7 + tt * 0.20
				local f1 = exp(-tt / (L * 0.55)) * exp(-((s - curve) / w1) ^ 2)
				local st1 = 0.55 + 0.45 * noise3(s / w1 * 2.0 + seed, tt / L * 7, 0.9)
				local w2 = s0 * 0.22 + tt * 0.025
				local f2 = exp(-tt / (L * 0.6)) * exp(-(s / w2) ^ 2)
				local st2 = 0.5 + 0.5 * noise3(tt / L * 22 + seed, s / w2, 2.7)
				local ka, kb = f1 * st1 * 0.55 * A, f2 * st2 * st2 * 0.42 * A
				R, G, B = R + ka * 1.0 + kb * 0.45, G + ka * 0.88 + kb * 0.7, B + ka * 0.65 + kb * 1.0
			end
			return r + R, g + G, b + B
		end
	end

	LAYERS.snell = function(p, env)
		local A = p.a or 1
		local win = (p.win or 48.6) * RAD
		local seed = (p.seed or 1) * 3.1
		local cr, cg, cb = rgb(p.col or { 120, 225, 245 })
		local sun = env.sun
		return function(x, y, z, r, g, b)
			if y < 0.0 then return r, g, b end
			local th = acos(y)
			local edge = sstep(win + 0.06, win - 0.05, th)
			if edge <= 0 then return r, g, b end
			local sx, sz = x / (y + 0.35), z / (y + 0.35)
			local w1 = noise3(sx * 1.3 + seed, sz * 1.3, 0.7) * 0.5
			local c1 = noise3(sx * 2.6 + seed + w1, sz * 2.6 + w1, 1.7) * 0.5 + 0.5
			local c2 = noise3(sx * 5.4 + seed * 2, sz * 5.4 - w1, 4.1) * 0.5 + 0.5
			local caust = clamp(1 - abs(c1 - 0.5) * 3.4, 0, 1) ^ 2.6
			local caust2 = clamp(1 - abs(c2 - 0.5) * 3.8, 0, 1) ^ 2.4
			local rim = 1 - sstep(win * 0.55, win, th) * 0.7
			local k = (0.05 + 0.34 * caust + 0.16 * caust2) * rim * A
			local sd = x * sun[1] + y * sun[2] + z * sun[3]
			local sunk = (sd > 0 and sd ^ 60 or 0) * 1.1 * A
			local fr = exp(-((th - win) / 0.045) ^ 2) * 0.12 * A
			local T = (k + sunk + fr) * edge
			return r + cr * T, g + cg * T, b + cb * T
		end
	end

	local function stamp(buf, N, f, cx, cy, cz, rad, fn, mode)
		local u0, v0 = toFace(f, cx, cy, cz)
		if not u0 then return end
		local ext = rad * (1.4 + u0 * u0 + v0 * v0) * 0.9 + 0.01
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local tanr = math.tan(rad)
		local i0, i1 = floor((u0 - ext + 1) * 0.5 * N), math.ceil((u0 + ext + 1) * 0.5 * N)
		local j0, j1 = floor((v0 - ext + 1) * 0.5 * N), math.ceil((v0 + ext + 1) * 0.5 * N)
		if i1 < 0 or j1 < 0 or i0 >= N or j0 >= N then return end
		i0, j0, i1, j1 = max(i0, 0), max(j0, 0), min(i1, N - 1), min(j1, N - 1)
		local inv = 2 / N
		local readu32, writeu32 = buffer.readu32, buffer.writeu32
		for j = j0, j1 do
			local v = (j + 0.5) * inv - 1
			for i = i0, i1 do
				local u = (i + 0.5) * inv - 1
				local x, y, z = faceDir(f, u, v)
				local d = cx * x + cy * y + cz * z
				if d > 0.2 then
					local X = (ax * x + ay * y + az * z) / d / tanr
					local Y = (bx * x + by * y + bz * z) / d / tanr
					if X >= -1.05 and X <= 1.05 and Y >= -1.05 and Y <= 1.05 then
						local r, g, b, a = fn(X, Y)
						if a and a > 0.002 then
							local off = (j * N + i) * 4
							local old = readu32(buf, off)
							local R, G, B = old % 256, floor(old / 256) % 256, floor(old / 65536) % 256
							if mode == "add" then
								R, G, B = R + r * a, G + g * a, B + b * a
							else
								R, G, B = R + (r - R) * a, G + (g - G) * a, B + (b - B) * a
							end
							if R > 255 then R = 255 elseif R < 0 then R = 0 end
							if G > 255 then G = 255 elseif G < 0 then G = 0 end
							if B > 255 then B = 255 elseif B < 0 then B = 0 end
							writeu32(buf, off, floor(R + 0.5) + floor(G + 0.5) * 256 + floor(B + 0.5) * 65536 + 4278190080)
						end
					end
				end
			end
		end
	end
	SG.stamp = stamp

	local function aaStep(v, w) -- v<0 の内がわ → 1
		if v <= -w then return 1 elseif v >= w then return 0 end
		return 0.5 - 0.5 * v / w
	end
	local SHAPES = {}
	SHAPES.heart = function(c, X, Y)
		local x, y = X * 1.22, Y * 1.22 + 0.12
		local v = (x * x + y * y - 1) ^ 3 - x * x * y ^ 3
		local a = aaStep(v, 0.06)
		if a <= 0 then return nil end
		local sh = 0.75 + 0.25 * clamp(-Y * 0.5 + 0.5, 0, 1)
		local hl = exp(-((X + 0.38) ^ 2 + (Y - 0.28) ^ 2) * 14) * 0.55
		return c[1] * sh + 255 * hl, c[2] * sh + 255 * hl, c[3] * sh + 255 * hl, a * (c[4] or 0.95)
	end
	SHAPES.star4 = function(c, X, Y)
		local v = sqrt(abs(X)) + sqrt(abs(Y))
		local a = clamp((1.0 - v) * 2.2, 0, 1)
		local gl = exp(-(X * X + Y * Y) * 14) * 0.9
		local k = clamp(a + gl, 0, 1.3)
		return c[1], c[2], c[3], k * (c[4] or 1)
	end
	SHAPES.bubble = function(c, X, Y)
		local rad = sqrt(X * X + Y * Y)
		if rad > 1.02 then return nil end
		local rim = sstep(0.72, 0.97, rad) * sstep(1.02, 0.97, rad)
		local hl = exp(-((X + 0.38) ^ 2 + (Y - 0.4) ^ 2) * 22) * 0.9
		local hl2 = exp(-((X - 0.36) ^ 2 + (Y + 0.42) ^ 2) * 40) * 0.35
		local hue = atan2(Y, X)
		local ir, ig, ib = 0.5 + 0.5 * sin(hue), 0.5 + 0.5 * sin(hue + 2.1), 0.5 + 0.5 * sin(hue + 4.2)
		local a = clamp(rim * 0.55 + 0.07 + hl + hl2, 0, 1) * (c[4] or 1)
		return c[1] * (0.7 + 0.3 * ir) + 255 * hl, c[2] * (0.7 + 0.3 * ig) + 255 * hl, c[3] * (0.7 + 0.3 * ib) + 255 * hl, a
	end
	SHAPES.balloon = function(c, X, Y)
		local ex, ey = X / 0.62, (Y - 0.3) / 0.7
		local v = sqrt(ex * ex + ey * ey) - 1
		local a = aaStep(v, 0.05)
		local R, G, B = c[1], c[2], c[3]
		if a > 0 then
			local sh = 0.6 + 0.5 * clamp(0.6 - (ex * 0.5 - ey * 0.6) * 0.5, 0, 1)
			local hl = exp(-((ex + 0.35) ^ 2 + (ey - 0.45) ^ 2) * 9) * 0.7
			return R * sh + 255 * hl, G * sh + 255 * hl, B * sh + 255 * hl, a * (c[4] or 1)
		end
		if Y < -0.43 and Y > -0.55 and abs(X) < (Y + 0.55) * 0.6 then return R * 0.7, G * 0.7, B * 0.7, 1 end
		local sx = 0.06 * sin(Y * 9)
		if Y < -0.55 and abs(X - sx) < 0.02 then return 235, 235, 235, 0.8 end
		return nil
	end
	SHAPES.lolli = function(c, X, Y)
		local cyy = Y - 0.35
		local rad = sqrt(X * X + cyy * cyy)
		if rad < 0.62 then
			local ph = atan2(cyy, X) + rad * 9
			local st = 0.5 + 0.5 * sin(ph * 2.2)
			local k = st > 0.5 and 1 or 0
			local rim = sstep(0.55, 0.62, rad)
			local hl = exp(-((X + 0.28) ^ 2 + (cyy - 0.26) ^ 2) * 14) * 0.45
			local R, G, B = k == 1 and c[1] or 255, k == 1 and c[2] or 255, k == 1 and c[3] or 255
			return R * (1 - 0.15 * rim) + 255 * hl, G * (1 - 0.15 * rim) + 255 * hl, B * (1 - 0.15 * rim) + 255 * hl, 1
		end
		if Y < -0.28 and abs(X) < 0.045 then return 245, 245, 245, 1 end
		return nil
	end
	SHAPES.bat = function(c, X, Y)
		local ax = abs(X)
		local body = (ax / 0.12) ^ 2 + ((Y + 0.05) / 0.3) ^ 2 < 1
		local ear = ax > 0.03 and ax < 0.13 and Y > 0.2 and Y < 0.2 + (0.13 - ax) * 2.2 + 0.05
		local wing = false
		if ax > 0.1 and ax < 1.0 then
			local top = 0.30 + 0.38 * (1 - ((ax - 0.34) / 0.66) ^ 2) - 0.12 * ax
			local bot = -0.02 - 0.50 * ax + 0.10 * sin(ax * 17 + 0.5) * (ax > 0.3 and 1 or 0)
			wing = Y < top and Y > bot
		end
		if body or ear or wing then return c[1], c[2], c[3], (c[4] or 1) end
		return nil
	end
	SHAPES.palm = function(c, X, Y)
		local a = 0
		local tx = 0.10 + 0.07 * (Y + 1)           -- みきは、すこしそる
		local trunk = abs(X - (0.06 * ((Y + 1) ^ 1.4) - 0.1)) < (0.045 - 0.012 * (Y + 1) * 0.5) and Y < 0.38 and Y > -1.0
		if trunk then return c[1], c[2], c[3], c[4] or 1 end
		local topx, topy = 0.06 * (1.38 ^ 1.4) - 0.1, 0.38
		for k = 0, 8 do
			local th = (k / 9) * PI * 1.25 - 0.1 * PI + (k % 2) * 0.05
			local cx0, cy0 = cos(th), sin(th)
			for s = 1, 12 do
				local t = s / 12
				local px = topx + cx0 * t * 0.95 * (k % 2 == 0 and 1 or 0.85)
				local py = topy + cy0 * t * 0.5 - 0.62 * t * t
				local dd = sqrt((X - px) ^ 2 + (Y - py) ^ 2)
				if dd < 0.075 * (1.05 - t * 0.8) then return c[1], c[2], c[3], c[4] or 1 end
			end
		end
		return nil
	end
	SHAPES.cd = function(c, X, Y)
		local rad = sqrt(X * X + Y * Y)
		if rad > 1 or rad < 0.2 then return nil end
		local ang = atan2(Y, X)
		local ph = ang * 2 + rad * 5
		local R, G, B = 190 + 65 * sin(ph), 190 + 65 * sin(ph + 2.1), 190 + 65 * sin(ph + 4.2)
		local sh = 0.75 + 0.25 * sin(ang * 3 + 0.5) ^ 2
		local edge = sstep(1.0, 0.94, rad) * sstep(0.2, 0.26, rad)
		return R * sh, G * sh, B * sh, edge * (c[4] or 0.9)
	end
	SHAPES.orb = function(c, X, Y)
		local r2 = X * X + Y * Y
		local k = exp(-r2 * 7) + 0.4 * exp(-r2 * 1.6)
		return c[1], c[2], c[3], clamp(k, 0, 1) * (c[4] or 1)
	end
	SHAPES.moon = function(c, X, Y)     -- 三日月
		local a1 = sqrt(X * X + Y * Y) - 0.9
		local a2 = sqrt((X - 0.42) ^ 2 + (Y - 0.1) ^ 2) - 0.78
		local v = max(a1, -a2)
		local a = aaStep(v, 0.04)
		if a <= 0 then return nil end
		return c[1], c[2], c[3], a * (c[4] or 1)
	end
	SHAPES.star5 = function(c, X, Y)
		local ang = atan2(Y, X) + PI / 2
		local k = (ang % (2 * PI / 5)) / (2 * PI / 5)
		local rr = 0.42 + 0.58 * (1 - abs(k * 2 - 1))
		local rad = sqrt(X * X + Y * Y)
		local a = aaStep(rad - rr * 0.98, 0.05)
		if a <= 0 then return nil end
		return c[1], c[2], c[3], a * (c[4] or 1)
	end

	LAYERS.shapes = function(p, env)
		local rnd = SG.rng((p.seed or 1) * 77 + 13)
		local kind = p.kind or "heart"
		local shape = SHAPES[kind]
		assert(shape, "shape " .. tostring(kind))
		local cols = p.cols or { { 255, 120, 170, 0.95 } }
		local items = {}
		if p.list then
			for _, it in ipairs(p.list) do
				if type(it[1]) == "string" then
					local bx, by, bz = at(env, it[1])
					items[#items + 1] = { atan2(bx, -bz) / RAD + it[2], asin(clamp(by, -1, 1)) / RAD + it[3], it[4], it[5] }
				else
					items[#items + 1] = { it[1], it[2], it[3], it[4] }
				end
			end
		elseif p.around then
			local bx, by, bz = at(env, p.around)
			local baz, bel = atan2(bx, -bz) / RAD, asin(clamp(by, -1, 1)) / RAD
			local sp = p.spread or 25
			local s0, s1 = (p.size and p.size[1]) or 2, (p.size and p.size[2]) or 5
			for i = 1, (p.n or 10) do
				items[#items + 1] = { baz + (rnd() * 2 - 1) * sp * 1.2, max(4, bel + (rnd() * 2 - 1) * sp * 0.7), s0 + (s1 - s0) * rnd() ^ 1.4, nil }
			end
		else
			local n = p.n or 20
			local a0, a1 = (p.az and p.az[1]) or 0, (p.az and p.az[2]) or 360
			local e0, e1 = (p.el and p.el[1]) or 5, (p.el and p.el[2]) or 60
			local s0, s1 = (p.size and p.size[1]) or 2, (p.size and p.size[2]) or 5
			for i = 1, n do
				items[#items + 1] = { a0 + (a1 - a0) * rnd(), e0 + (e1 - e0) * rnd(), s0 + (s1 - s0) * rnd() ^ 1.4, nil }
			end
		end
		for i, it in ipairs(items) do
			local c = it[4] or cols[1 + floor(rnd() * 997) % #cols]
			it[4] = c
		end
		local mode = p.mode or "over"
		env.addSplat(function(job, f, buf)
			local N = job.N
			for _, it in ipairs(items) do
				local cx, cy, cz = dirOf(it[1], it[2])
				local rad = it[3] * 0.5 * RAD
				local c = it[4]
				stamp(buf, N, f, cx, cy, cz, rad, function(X, Y) return shape(c, X, Y) end, mode)
			end
		end)
		return nil
	end

	LAYERS.meteors = function(p, env)
		local rnd = SG.rng((p.seed or 1) * 91 + 3)
		local n = p.n or 20
		local rx, ry, rz = dirOf((p.from and p.from[1]) or 40, (p.from and p.from[2]) or 55)
		local l0, l1 = (p.len and p.len[1]) or 3, (p.len and p.len[2]) or 11
		local a0, a1 = (p.az and p.az[1]) or 0, (p.az and p.az[2]) or 360
		local e0, e1 = (p.el and p.el[1]) or 8, (p.el and p.el[2]) or 70
		local A = p.a or 1
		local list = {}
		for i = 1, n do
			local px, py, pz = dirOf(a0 + (a1 - a0) * rnd(), e0 + (e1 - e0) * rnd())
			local dp = px * rx + py * ry + pz * rz
			local tx, ty, tz = px - dp * rx, py - dp * ry, pz - dp * rz
			local tl = sqrt(tx * tx + ty * ty + tz * tz)
			if tl > 0.05 then
				tx, ty, tz = tx / tl, ty / tl, tz / tl
				list[#list + 1] = { px, py, pz, tx, ty, tz, (l0 + (l1 - l0) * rnd()) * RAD, (0.45 + 0.55 * rnd()) * A, rnd() }
			end
		end
		env.addSplat(function(job, f, buf)
			local N = job.N
			local px_per_rad = N / 2
			for _, m in ipairs(list) do
				local len = m[7]
				local stepPx = 0.5
				local steps = max(6, floor(len * px_per_rad / stepPx))
				for k = 0, steps do
					local s = k / steps
					local ang = s * len
					local c, sn = cos(ang), sin(ang)
					local x, y, z = m[1] * c + m[4] * sn, m[2] * c + m[5] * sn, m[3] * c + m[6] * sn
					local sig = 0.5 + 0.35 * (1 - s)
					local br = m[8] * (1 - s) ^ 1.8 * stepPx / (sig * 2.507) * 1.1
					SG.splatDot(buf, N, f, x, y, z, sig, 255 * br, 245 * br, 225 * br, 2)
				end
			end
		end)
		return nil
	end

	LAYERS.bolt = function(p, env)
		local rnd = SG.rng((p.seed or 1) * 61 + 9)
		local A = p.a or 1
		local pts = {}
		local function build(x0, y0, x1, y1, off, depth, out)
			if depth == 0 then out[#out + 1] = { x1, y1 } return end
			local mx, my = (x0 + x1) * 0.5, (y0 + y1) * 0.5
			local dx, dy = x1 - x0, y1 - y0
			local l = sqrt(dx * dx + dy * dy)
			local nx, ny = -dy / max(l, 1e-6), dx / max(l, 1e-6)
			local o = (rnd() - 0.5) * off
			mx, my = mx + nx * o, my + ny * o
			build(x0, y0, mx, my, off * 0.55, depth - 1, out)
			build(mx, my, x1, y1, off * 0.55, depth - 1, out)
		end
		local main = { { p.from[1], p.from[2] } }
		local len = sqrt((p.to[1] - p.from[1]) ^ 2 + (p.to[2] - p.from[2]) ^ 2)
		build(p.from[1], p.from[2], p.to[1], p.to[2], len * 0.45, 6, main)
		local branches = {}
		for i = 3, #main - 2, 4 do
			if rnd() < 0.55 then
				local b0 = main[i]
				local ang = (rnd() - 0.5) * 1.6
				local bl = len * (0.15 + 0.25 * rnd())
				local dx, dy = main[#main][1] - main[1][1], main[#main][2] - main[1][2]
				local l0 = sqrt(dx * dx + dy * dy)
				local ux, uy = dx / l0, dy / l0
				local ca, sa = cos(ang), sin(ang)
				local bx, by = ux * ca - uy * sa, ux * sa + uy * ca
				local br = { { b0[1], b0[2] } }
				build(b0[1], b0[2], b0[1] + bx * bl, b0[2] + by * bl, bl * 0.4, 4, br)
				branches[#branches + 1] = br
			end
		end
		local function draw(buf, N, f, line, sigma, k)
			local w = k * 0.4 / (sigma * 2.507)        -- 点のかさなりで 濃くなりすぎないように
			for i = 1, #line - 1 do
				local a, b = line[i], line[i + 1]
				local seg = sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2)
				local steps = max(2, floor(seg / (env.pxdeg * 0.4)))
				for s = 0, steps - 1 do
					local t = s / steps
					local x, y, z = dirOf(a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t)
					SG.splatDot(buf, N, f, x, y, z, sigma, 255 * w * 0.75, 245 * w * 0.8, 255 * w, 2)
				end
			end
		end
		env.addSplat(function(job, f, buf)
			local N = job.N
			draw(buf, N, f, main, 8, 0.10 * A)
			draw(buf, N, f, main, 2.4, 0.38 * A)
			draw(buf, N, f, main, 0.75, 1.0 * A)
			for _, br in ipairs(branches) do
				draw(buf, N, f, br, 3, 0.10 * A)
				draw(buf, N, f, br, 0.6, 0.7 * A)
			end
		end)
		return nil
	end

	LAYERS.fireworks = function(p, env)
		local rnd = SG.rng((p.seed or 1) * 37 + 5)
		local bursts = {}
		for _, bst in ipairs(p.list or {}) do
			local cx, cy, cz = dirOf(bst[1], bst[2])
			local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
			local R = bst[3] * RAD
			local col = bst[4] or { 255, 200, 90 }
			local kind = bst[5] or "peony"
			local parts = {}
			local M = (kind == "willow") and 110 or 150
			for i = 1, M do
				local phi = rnd() * 2 * PI
				local v = (kind == "ring") and (0.92 + 0.08 * rnd()) or (0.35 + 0.65 * rnd() ^ 0.6)
				local cmix = rnd()
				local cc = { col[1] * (0.8 + 0.4 * cmix) , col[2] * (0.8 + 0.4 * cmix), col[3] * (0.8 + 0.4 * cmix) }
				if bst[6] and rnd() < 0.35 then cc = bst[6] end
				parts[i] = { phi, v, cc }
			end
			bursts[#bursts + 1] = { cx, cy, cz, ax, ay, az, bx, by, bz, R, parts, kind }
		end
		env.addSplat(function(job, f, buf)
			local N = job.N
			for _, bu in ipairs(bursts) do
				local cx, cy, cz, ax, ay, az, bx, by, bz, R = bu[1], bu[2], bu[3], bu[4], bu[5], bu[6], bu[7], bu[8], bu[9], bu[10]
				SG.splatDot(buf, N, f, cx, cy, cz, 5, 70, 60, 40, 15)
				local droop = (bu[12] == "willow") and 0.55 or 0.22
				for _, pt in ipairs(bu[11]) do
					local c1, s1 = cos(pt[1]), sin(pt[1])
					for k = 0, 6 do
						local vv = pt[2] * (1 - k * 0.045)
						local ox, oy = c1 * vv * R, s1 * vv * R - droop * R * vv * vv * (1 + k * 0.06)
						local x, y, z = cx + ax * ox + bx * oy, cy + ay * ox + by * oy, cz + az * ox + bz * oy
						local l = sqrt(x * x + y * y + z * z)
						local br = (k == 0) and 1.0 or (0.55 * (1 - k / 7) ^ 1.3)
						local cc = pt[3]
						SG.splatDot(buf, N, f, x / l, y / l, z / l, (k == 0) and 1.05 or 0.85, cc[1] * br, cc[2] * br, cc[3] * br, 3)
					end
				end
			end
		end)
		return nil
	end

	LAYERS.bands = function(p, env)
		local cx, cy, cz = dirOf((p.at and p.at[1]) or 0, (p.at and p.at[2]) or -10)
		local R = (p.rad or 40) * RAD
		local W = (p.w or 2.2) * RAD
		local cols = p.cols or { { 255, 40, 80 }, { 255, 160, 40 }, { 255, 240, 60 }, { 60, 255, 120 }, { 60, 200, 255 }, { 140, 90, 255 } }
		local A = p.a or 1
		local cl = {}
		for i, c in ipairs(cols) do local a1, a2, a3 = rgb(c); cl[i] = { a1, a2, a3 } end
		local nb = #cl
		local glow = p.glow or 0.25
		return function(x, y, z, r, g, b)
			local d = cx * x + cy * y + cz * z
			local th = acos(d > 1 and 1 or (d < -1 and -1 or d))
			local t = (th - R) / W
			if t < -0.5 or t > nb + 0.5 then return r, g, b end
			local i = floor(t) + 1
			local f = t - floor(t)
			local R2, G2, B2 = 0, 0, 0
			if i >= 1 and i <= nb then
				local c = cl[i]
				local e = sstep(0, 0.12, f) * sstep(1, 0.88, f)
				local core = 0.8 + 0.4 * (1 - abs(f - 0.5) * 2)
				R2, G2, B2 = c[1] * e * core * 2.0, c[2] * e * core * 2.0, c[3] * e * core * 2.0
			end
			local gk = glow * exp(-((t - nb * 0.5) / (nb * 0.6)) ^ 2)
			local mid = cl[1 + floor(clamp(t, 0, nb - 0.01))] or cl[1]
			return r + (R2 + mid[1] * gk) * A, g + (G2 + mid[2] * gk) * A, b + (B2 + mid[3] * gk) * A
		end
	end
end
do
	local floor, sqrt, sin, cos, exp, abs, min, max, asin, tan = math.floor, math.sqrt, math.sin, math.cos, math.exp, math.abs, math.min, math.max, math.asin, math.tan
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
	local PI = math.pi
	local RAD = PI / 180
	local clamp, sstep, noise3, fbm3, rgb, frame = SG.clamp, SG.sstep, SG.noise3, SG.fbm3, SG.rgb, SG.frame
	local at = LAYERS.__at

	local LUT = {}
	for i = 0, 1024 do LUT[i] = floor(SG.aces(i / 256) ^ 0.4545 * 255 + 0.5) end
	local LUTF = {}
	for i = 0, 513 do LUTF[i] = SG.aces(i / 8192) ^ 0.4545 * 255 end
	local function dispf(v)   -- 小数のまま (オーロラの色の割り算に使う)
		if v < 0.0625 then
			if v <= 0 then return 0 end
			local x = v * 8192
			local i = floor(x)
			return LUTF[i] + (LUTF[i + 1] - LUTF[i]) * (x - i)
		end
		local x = v * 256
		local i = floor(x)
		if i >= 1024 then return LUT[1024] end
		return LUT[i] + (LUT[i + 1] - LUT[i]) * (x - i)
	end
	local function disp(v)
		local i = floor(v * 256)
		if i < 0 then i = 0 elseif i > 1024 then i = 1024 end
		return LUT[i]
	end
	local DEC = {}
	for i = 0, 255 do DEC[i] = (i / 255) ^ 2 * 4 end
	local function enc(v)
		return floor(sqrt(clamp(v / 4, 0, 1)) * 255 + 0.5)
	end

	local function sliced(fn)
		local job = { done = false, t0 = 0, budget = nil, prog = 0 }
		local co = coroutine.create(function() fn(job) end)
		function job:step(budget)
			if self.done then return true end
			self.t0, self.budget = os.clock(), budget
			local ok, err = coroutine.resume(co)
			if not ok then error(tostring(err), 0) end
			if coroutine.status(co) == "dead" then
				self.done = true
				self.prog = 1
			end
			return self.done
		end
		function job:progress() return self.prog end
		function job:tick()
			if self.budget and os.clock() - self.t0 > self.budget then coroutine.yield() end
		end
		return job
	end
	SG.sliced = sliced

	SG.LIVE_KINDS = { aurora = true, planet = true, meteors = true, fireworks = true, bolt = true }
	function SG.liveSpecs(id)
		local spec = SG.SCENES[id]
		local out = {}
		if spec then
			for _, L in ipairs(spec.layers) do
				if L[1] == "aurora" or L[1] == "planet" then out[#out + 1] = L end
			end
		end
		return out
	end

	function SG.auroraJob(p, opt)
		opt = opt or {}
		local pspan = p.span or 120
		local span = pspan + 16
		local W = opt.W or clamp(floor(span * 6.4), 256, 1024)
		local H = opt.H or 224
		local K = opt.frames or 4
		local elLo, elHi = opt.elLo or 5, opt.elHi or 52
		local R0 = p.d or 4.0
		local A = p.a or 1
		local wave = p.wave or 1.0
		local folds = p.folds or 1.0
		local seed = (p.seed or 1) * 7.3
		local H0, H1 = p.h0 or 1.0, p.h1 or 3.2
		local cols = SG.auroraCols(p.pal or "green")
		local CR, CG, CB = {}, {}, {}
		for i = 0, 64 do CR[i], CG[i], CB[i] = SG.ramp(cols, i / 64) end
		local tnTop, tnBot = tan(elHi * RAD), tan(elLo * RAD)
		local rowTn, rowFade = {}, {}
		for y = 0, H - 1 do
			local tn = tnTop + (tnBot - tnTop) * (y + 0.5) / H
			rowTn[y] = tn
			local el = math.atan(tn) / RAD
			rowFade[y] = sstep(elLo, elLo + 6, el) * sstep(elHi, elHi - 8, el)
		end
		local function Rof(a, tau)
			return R0 + wave * (noise3(a * 0.020 * folds + seed + tau * 0.12, 0.7, 0.2) * 1.0 + 0.45 * noise3(a * 0.055 * folds + seed * 2 + tau * 0.2, 1.3, 0.8)) * R0 * 0.35
		end
		local job
		job = sliced(function(j)
			local writeu32 = buffer.writeu32
			for f = 1, K do
				local buf = buffer.create(W * H * 4)
				job.frames[f] = buf
				local sh = (f - 1) * 0.35   -- フレームごとの ずれ (すじが、すこしずつ横へ動く)
				for x = 0, W - 1 do
					local a = (x + 0.5) / W * span - span * 0.5
					local edge = sstep(pspan * 0.5 + 8, pspan * 0.5 - 14, abs(a))
					if edge > 0.001 then
						local R = Rof(a, sh)
						local dR = (Rof(a + 0.8, sh) - Rof(a - 0.8, sh)) / 1.6
						local fold = 1 + clamp(abs(dR) * 5, 0, 1.2)
						local ray = 0.5 + 0.5 * noise3(a * 0.65 + seed + sh * 1.1, 2.2, 0.4)
						local fine = 0.55 + 0.45 * noise3(a * 2.4 + seed * 3 + sh * 2.6, 5.1, 1.9)
						local rayLen = 0.55 + 0.9 * (noise3(a * 0.30 + seed * 5 + sh * 0.2, 3.3, 7.1) * 0.5 + 0.5)
						local big = 0.45 + 0.95 * (noise3(a * 0.07 + seed * 7 + sh * 0.1, 9.3, 2.1) * 0.5 + 0.5)
						local base = ray * ray * fine * big * fold * edge * A * 0.85
						local kTop = 2.4 / rayLen
						for y = 0, H - 1 do
							local hn = (R * rowTn[y] - H0) / (H1 - H0)
							if hn >= -0.08 and hn <= 1.7 then
								local I = exp(-clamp(hn, 0, 2) * kTop) * sstep(-0.06, 0.05, hn) * sstep(1.7, 1.0, hn)
								local fv = base * I * rowFade[y]
								if fv > 0.00004 then   -- ごく うすい所まで描く (しきい値が高いと、うすいもやの はしが、縦のすじに見える)
									local ci = floor(clamp(hn, 0, 1) * 64 + 0.5)
									local Dr, Dg, Db = dispf(CR[ci] * fv), dispf(CG[ci] * fv), dispf(CB[ci] * fv)
									local al = max(Dr, Dg, Db)
									local a8 = floor(al + 0.5)
									if a8 >= 1 then
										local k8 = 255 / al
										writeu32(buf, (y * W + x) * 4, min(255, floor(Dr * k8 + 0.5)) + min(255, floor(Dg * k8 + 0.5)) * 256 + min(255, floor(Db * k8 + 0.5)) * 65536 + a8 * 16777216)
									end
								end
							end
						end
					end
					if x % 8 == 7 then
						j.prog = ((f - 1) + x / W) / K
						j:tick()
					end
				end
			end
		end)
		job.frames = {}
		job.W, job.H, job.K, job.span, job.elLo, job.elHi = W, H, K, span, elLo, elHi
		job.tnTop, job.tnBot = tnTop, tnBot
		return job
	end

	function SG.planetKit(p, env, Npx)
		Npx = clamp(floor((Npx or 128) / 8 + 0.5) * 8, 40, 256)
		local kit = { p = p, N = Npx, rk = 1, rshift = 0, n = 0 }
		local cx, cy, cz = at(env, p.at)
		kit.cx, kit.cy, kit.cz = cx, cy, cz
		local ax, ay, az, bx, by, bz = frame(cx, cy, cz)
		local kind = p.kind or "gas"
		local c1r, c1g, c1b = rgb(p.c1 or { 210, 170, 120 })
		local c2r, c2g, c2b = rgb(p.c2 or { 150, 100, 70 })
		local c3r, c3g, c3b = rgb(p.c3 or { 240, 225, 200 })
		local lx0, ly0, lz0
		if p.light and p.light ~= "sun" then lx0, ly0, lz0 = SG.dirOf(p.light[1], p.light[2]) else lx0, ly0, lz0 = env.sun[1], env.sun[2], env.sun[3] end
		local lx, ly, lz = lx0 * ax + ly0 * ay + lz0 * az, lx0 * bx + ly0 * by + lz0 * bz, lx0 * cx + ly0 * cy + lz0 * cz
		local tl = (p.tilt or 20) * RAD
		local ct, st = cos(tl), sin(tl)
		local spin0 = p.spin or 0
		local seed = (p.seed or 1) * 3.7
		local kk = p.k or 1.6
		local atR, atG, atB = rgb(p.atmos or { 140, 180, 255 })
		local atmA = p.atmA or 0.8
		local ring = p.ring
		local rtilt, rrot, rin, rout, ra, rcr, rcg, rcb
		if ring then
			rtilt = (ring.tilt or 18) * RAD
			rrot = (ring.rot or 12) * RAD
			rin, rout = ring.inner or 1.35, ring.outer or 2.3
			ra = ring.a or 0.9
			rcr, rcg, rcb = rgb(ring.col or { 215, 190, 150 })
		end
		local erat = ring and sin(rtilt) or 1
		local crot, srot = cos(rrot or 0), sin(rrot or 0)
		local function ringShade(u, v)
			local rad = sqrt(u * u + v * v)
			if rad < rin or rad > rout then return 0, 0, 0, 0 end
			local t = (rad - rin) / (rout - rin)
			local cC = sstep(0.0, 0.05, t) * sstep(0.20, 0.15, t) * 0.26
			local cB = sstep(0.15, 0.21, t) * sstep(0.575, 0.54, t)
			local cA = sstep(0.605, 0.635, t) * sstep(0.935, 0.90, t) * 0.74
			local dens = max(cC, cB, cA)
			dens = dens * (1 - 0.8 * sstep(0.014, 0.0, abs(t - 0.845)))
			local rip = 0.90 + 0.10 * sin(t * 52 + noise3(t * 7, seed, 1.1) * 5) * (0.5 + 0.5 * noise3(t * 17, seed, 5.5))
			local tone = (0.62 + 0.55 * cB + 0.18 * cA) * rip
			return rcr * tone, rcg * tone, rcb * tone, ra * dens
		end
		local Rd = 1.04                                                        -- 円盤の絵の はば (惑星の半径 = 1)
		local Rb = max(1 + (atmA > 0 and 0.35 or 0.05), ring and rout * 1.04 or 0)  -- 止まった絵の はば
		kit.Rd, kit.Rb = Rd, Rb
		local TW, TH = Npx * 2, Npx
		kit.TW, kit.TH = TW, TH
		local ekind = (kind == "lava" and 1) or (kind == "earth" and 2) or 0
		kit.ekind = ekind
		local surf = SG.planetSurf(p, kind, seed, c1r, c1g, c1b, c2r, c2g, c2b, c3r, c3g, c3b)

		local job
		job = sliced(function(j)
			local tex = buffer.create(TW * TH * 4)
			kit.tex = tex
			local B = 0.14
			local writeu8 = buffer.writeu8
			local function cell(lon, lat)
				local cr, cg, cb, em = surf(lon, lat)
				if ekind == 2 then
					em = sstep(0.62, 0.8, fbm3(lon * 14 + seed, lat * 14, 3.3, 3)) * sstep(0.53, 0.55, fbm3(lon * 1.2 + seed, lat * 2.2, 2.2, 5))
				end
				return cr, cg, cb, em
			end
			for row = 0, TH - 1 do
				local lat = (0.5 - (row + 0.5) / TH) * PI
				for col = 0, TW - 1 do
					local u = (col + 0.5) / TW
					local lon = (u - 0.5) * 2 * PI
					local cr, cg, cb, em = cell(lon, lat)
					if u > 1 - B then
						local w = (u - (1 - B)) / B * 0.5
						local r2, g2, b2, e2 = cell(lon - 2 * PI, lat)
						cr, cg, cb, em = cr + (r2 - cr) * w, cg + (g2 - cg) * w, cb + (b2 - cb) * w, em + (e2 - em) * w
					elseif u < B then
						local w = (B - u) / B * 0.5
						local r2, g2, b2, e2 = cell(lon + 2 * PI, lat)
						cr, cg, cb, em = cr + (r2 - cr) * w, cg + (g2 - cg) * w, cb + (b2 - cb) * w, em + (e2 - em) * w
					end
					local o = (row * TW + col) * 4
					writeu8(tex, o, enc(cr))
					writeu8(tex, o + 1, enc(cg))
					writeu8(tex, o + 2, enc(cb))
					writeu8(tex, o + 3, floor(clamp(em, 0, 1) * 255 + 0.5))
				end
				j.prog = 0.7 * row / TH
				j:tick()
			end
			local Nd = Npx
			local aaD = 1.8 * Rd / Nd
			local c0, row0, mr, ar, ag, ab, po, al32, nf = {}, {}, {}, {}, {}, {}, {}, {}, {}
			local n = 0
			local disc = buffer.create(Nd * Nd * 4)
			for jj = 0, Nd - 1 do
				local Y = (1 - (jj + 0.5) / Nd * 2) * Rd
				for ii = 0, Nd - 1 do
					local X = ((ii + 0.5) / Nd * 2 - 1) * Rd
					local q2 = X * X + Y * Y
					local rad = sqrt(q2)
					local cov = sstep(1 + aaD, 1 - aaD, rad)
					if cov > 0.003 then
						local Z = sqrt(max(0, 1 - q2))
						local nx, ny = X * ct - Y * st, X * st + Y * ct
						local lat = asin(clamp(ny, -1, 1))
						local lon = atan2(nx, Z) + spin0 * RAD
						local u = lon / (2 * PI) + 0.5
						u = u - floor(u)
						n = n + 1
						c0[n] = floor(u * TW) % TW
						row0[n] = clamp(floor((0.5 - lat / PI) * TH), 0, TH - 1) * TW * 4
						local mu0 = X * lx + Y * ly + Z * lz
						local lit = clamp(sstep(-0.06, 0.32, mu0) * (0.25 + 0.75 * clamp(mu0 * 1.2, 0, 1) ^ 0.7), 0, 1)
						mr[n] = (lit + 0.025) * kk
						local rk = 0
						if atmA > 0 then
							local fr = (1 - Z) ^ 3.2
							local sunSide = clamp(0.25 + 0.75 * mu0 * 1.4, 0, 1)
							rk = fr * atmA * 1.1 * sunSide * kk * 0.55
						end
						ar[n], ag[n], ab[n] = atR * rk, atG * rk, atB * rk
						nf[n] = sstep(0.1, -0.05, mu0)
						po[n] = (jj * Nd + ii) * 4
						al32[n] = floor(cov * 255 + 0.5) * 16777216
					end
				end
				j.prog = 0.7 + 0.1 * jj / Nd
				j:tick()
			end
			kit.n, kit.c0, kit.row0, kit.mr, kit.ar, kit.ag, kit.ab, kit.po, kit.al32, kit.nf = n, c0, row0, mr, ar, ag, ab, po, al32, nf
			kit.disc = { N = Nd, buf = disc }
			local Ns = clamp(floor(Npx / (2 * Rd) * 2 * Rb + 0.5), 32, 640)
			local back = buffer.create(Ns * Ns * 4)
			local front = ring and buffer.create(Ns * Ns * 4) or nil
			local writeu32 = buffer.writeu32
			for jj = 0, Ns - 1 do
				local Y = (1 - (jj + 0.5) / Ns * 2) * Rb
				for ii = 0, Ns - 1 do
					local X = ((ii + 0.5) / Ns * 2 - 1) * Rb
					local rad = sqrt(X * X + Y * Y)
					local o = (jj * Ns + ii) * 4
					local hr, hg, hb = 0, 0, 0
					if rad > 1 and atmA > 0 then
						local f = exp(-(rad - 1) * 14) * 0.5 * atmA
						local lit = clamp(0.5 + 0.5 * (X * lx + Y * ly) / max(rad, 1e-3), 0, 1) * (0.35 + 0.65 * clamp(lz * 0.5 + 0.6, 0, 1))
						hr, hg, hb = atR * f * lit, atG * f * lit, atB * f * lit
					end
					local Hr, Hg, Hb = disp(hr), disp(hg), disp(hb)
					local ha = max(Hr, Hg, Hb)
					local ca, cr1, cg1, cb1 = 0, 0, 0, 0   -- 合成した α(0〜1) と 色(0〜255)
					if ha > 1 then
						ca = ha / 255
						cr1, cg1, cb1 = Hr / ha * 255, Hg / ha * 255, Hb / ha * 255
					end
					if ring then
						local u0, v0 = X * crot + Y * srot, -X * srot + Y * crot
						local rv = v0 / erat
						local RR, RG, RB, RA = ringShade(u0, rv)
						if RA > 0.002 then
							local Dr, Dg, Db = disp(RR * kk), disp(RG * kk), disp(RB * kk)
							if rv < 0 then
								writeu32(front, o, min(255, Dr) + min(255, Dg) * 256 + min(255, Db) * 65536 + floor(clamp(RA, 0, 1) * 255 + 0.5) * 16777216)
							elseif rad >= 1 then
								local na = RA + ca * (1 - RA)
								cr1 = (Dr * RA + cr1 * ca * (1 - RA)) / na
								cg1 = (Dg * RA + cg1 * ca * (1 - RA)) / na
								cb1 = (Db * RA + cb1 * ca * (1 - RA)) / na
								ca = na
							end
						end
					end
					if ca > 0.004 then
						writeu32(back, o, min(255, floor(cr1 + 0.5)) + min(255, floor(cg1 + 0.5)) * 256 + min(255, floor(cb1 + 0.5)) * 65536 + floor(clamp(ca, 0, 1) * 255 + 0.5) * 16777216)
					end
				end
				j.prog = 0.8 + 0.2 * jj / Ns
				j:tick()
			end
			kit.back = { N = Ns, buf = back }
			if front then kit.front = { N = Ns, buf = front } end
			kit.rk = 1
			kit:render(0, nil)
		end)
		kit.job = job

		function kit:render(shiftCols, budget)
			local t0 = os.clock()
			local tex, TW2, n = self.tex, self.TW, self.n
			local k = self.rk
			if k == 1 then self.rshift = floor(shiftCols) % TW2 end
			local sh = self.rshift
			local c0, row0, mr, ar, ag, ab, po, al32, nf = self.c0, self.row0, self.mr, self.ar, self.ag, self.ab, self.po, self.al32, self.nf
			local buf = self.disc.buf
			local rd8, wr32 = buffer.readu8, buffer.writeu32
			local ek = self.ekind
			while k <= n do
				local stop = min(n, k + 511)
				if ek == 0 then
					for q = k, stop do
						local c = c0[q] - sh
						if c < 0 then c = c + TW2 end
						local o = row0[q] + c * 4
						local m = mr[q]
						local ir, ig, ib = floor((DEC[rd8(tex, o)] * m + ar[q]) * 256), floor((DEC[rd8(tex, o + 1)] * m + ag[q]) * 256), floor((DEC[rd8(tex, o + 2)] * m + ab[q]) * 256)
						if ir > 1024 then ir = 1024 elseif ir < 0 then ir = 0 end
						if ig > 1024 then ig = 1024 elseif ig < 0 then ig = 0 end
						if ib > 1024 then ib = 1024 elseif ib < 0 then ib = 0 end
						wr32(buf, po[q], LUT[ir] + LUT[ig] * 256 + LUT[ib] * 65536 + al32[q])
					end
				else
					for q = k, stop do
						local c = c0[q] - sh
						if c < 0 then c = c + TW2 end
						local o = row0[q] + c * 4
						local m = mr[q]
						local e = rd8(tex, o + 3) / 255
						local cr, cg, cb = DEC[rd8(tex, o)], DEC[rd8(tex, o + 1)], DEC[rd8(tex, o + 2)]
						local R, G, B
						if ek == 1 then   -- とけた岩: ひびわれが光る
							local mm = m + 0.9 * e
							R, G, B = cr * mm + ar[q], cg * mm + ag[q], cb * mm + ab[q]
						else              -- 地球: よるがわに 街のあかり
							local cl = e * nf[q]
							R, G, B = cr * m + ar[q] + 0.9 * cl, cg * m + ag[q] + 0.6 * cl, cb * m + ab[q] + 0.25 * cl
						end
						local ir, ig, ib = floor(R * 256), floor(G * 256), floor(B * 256)
						if ir > 1024 then ir = 1024 elseif ir < 0 then ir = 0 end
						if ig > 1024 then ig = 1024 elseif ig < 0 then ig = 0 end
						if ib > 1024 then ib = 1024 elseif ib < 0 then ib = 0 end
						wr32(buf, po[q], LUT[ir] + LUT[ig] * 256 + LUT[ib] * 65536 + al32[q])
					end
				end
				k = stop + 1
				if budget and k <= n and os.clock() - t0 > budget then
					self.rk = k
					return false
				end
			end
			self.rk = 1
			return true
		end
		return kit
	end
end
SG.SCENES = (function()
	local S = {}
	local floor, exp, sin, cos, asin, atan = math.floor, math.exp, math.sin, math.cos, math.asin, math.atan
	local RAD = math.pi / 180
	local function lerpc(a, b, t) return { a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, a[3] + (b[3] - a[3]) * t } end
	local function solar(t)
		local h = (t - 12) * 15 * RAD
		local lat = 41.7 * RAD
		local el = asin(cos(lat) * cos(h))
		local az = 180 + atan(sin(h), cos(h) * sin(lat)) / RAD
		return { az % 360, el / RAD }
	end
	local function lunar(t)
		local s = solar(t)
		return { (s[1] + 180) % 360, -s[2] }
	end
	local function RAMP(zen, hor, below, k)
		k = k or 24
		local st = { { -90, below or lerpc(hor, { 0, 0, 0 }, 0.4) }, { -5, lerpc(hor, below or { 0, 0, 0 }, 0.3) }, { 0, hor } }
		for _, e in ipairs({ 2, 5, 10, 18, 30, 45, 65, 90 }) do
			st[#st + 1] = { e, lerpc(hor, zen, 1 - exp(-e / k)) }
		end
		return st
	end
	local function G(zen, hor, below, k) return { "grad", { stops = RAMP(zen, hor, below, k) } } end
	local function GS(stops) return { "grad", { stops = stops } } end
	local function add(id, t, spec)
		spec.id = id
		spec.sun = spec.sun or solar(t)
		spec.moon = spec.moon or lunar(t)
		S[id] = spec
	end
	local WHITE = { 255, 255, 255 }
	local STARCOL = { { 190, 205, 255 }, { 255, 255, 255 }, { 255, 238, 210 }, { 255, 205, 170 } }

	add("galaxy", 1.5, { layers = {
		G({ 6, 4, 30 }, { 70, 30, 100 }, { 12, 6, 28 }, 30),
		{ "milky", { az = 40, el = 42, tilt = 58, a = 0.15, w = 1.25, col = { 200, 150, 255 }, core = { 255, 170, 220 }, seed = 5 } },
		{ "nebula", { at = { 205, 26 }, size = 26, c1 = { 255, 80, 160 }, c2 = { 160, 80, 255 }, c3 = { 255, 200, 230 }, a = 0.55, seed = 3 } },
		{ "nebula", { at = { 305, 40 }, size = 24, c1 = { 60, 200, 255 }, c2 = { 110, 110, 255 }, c3 = { 220, 240, 255 }, a = 0.5, seed = 6 } },
		{ "stars", { n = 170, seed = 11, gal = 0.6, bright = { 40, 255 } } },
		{ "haze", { el = 2, h = 9, col = { 150, 70, 190 }, a = 0.35, n = 0.4 } },
	} })
	add("milkyway", 0.5, { layers = {
		G({ 2, 3, 14 }, { 26, 40, 84 }, { 4, 6, 14 }, 26),
		{ "milky", { az = 150, el = 32, tilt = 54, a = 0.07 } },
		{ "stars", { n = 150, seed = 3, gal = 0.7, bright = { 40, 255 } } },
		{ "haze", { el = 1.5, h = 6, col = { 70, 100, 170 }, a = 0.4, n = 0.35 } },
		{ "ridge", { kind = "pine", h = { 1.3, 3.6 }, n = 46, col = { 5, 9, 16 }, base = -8, seed = 2, rim = { 40, 60, 100 }, rimk = 0.25 } },
		{ "ridge", { kind = "mountain", h = { 2, 7 }, n = 18, col = { 7, 11, 22 }, base = -8, seed = 5, fog = { { 30, 44, 84 }, 0.5 } } },
	} })
	add("nebula", 2, { layers = {
		G({ 6, 3, 28 }, { 70, 30, 80 }, { 8, 4, 24 }, 28),
		{ "nebula", { at = { 20, 28 }, size = 36, c1 = { 255, 70, 140 }, c2 = { 255, 140, 90 }, c3 = { 255, 235, 200 }, a = 0.55, seed = 2 } },
		{ "nebula", { at = { 125, 38 }, size = 34, c1 = { 40, 220, 200 }, c2 = { 70, 140, 255 }, c3 = { 220, 255, 255 }, a = 0.5, seed = 5, rot = 40 } },
		{ "nebula", { at = { 210, 24 }, size = 30, c1 = { 255, 150, 70 }, c2 = { 255, 80, 60 }, c3 = { 255, 230, 170 }, a = 0.5, seed = 8, rot = 80 } },
		{ "nebula", { at = { 210, 24 }, size = 14, dark = true, a = 0.75, seed = 9, rot = 70 } },
		{ "nebula", { at = { 295, 46 }, size = 34, c1 = { 160, 100, 255 }, c2 = { 230, 90, 220 }, c3 = { 255, 220, 250 }, a = 0.5, seed = 11, rot = -20 } },
		{ "stars", { n = 200, seed = 7, bright = { 40, 255 } } },
	} })
	add("aurora", 0, { layers = {
		G({ 3, 9, 30 }, { 14, 40, 56 }, { 3, 8, 14 }, 26),
		{ "milky", { az = 200, el = 30, tilt = 50, a = 0.07 } },
		{ "stars", { n = 90, seed = 5, bright = { 40, 220 } } },
		{ "aurora", { az = 0, span = 150, d = 4.4, a = 1.0, wave = 1.0, seed = 3 } },
		{ "aurora", { az = 70, span = 100, d = 6.2, a = 0.65, pal = "violet", wave = 0.8, seed = 7 } },
		{ "aurora", { az = 320, span = 90, d = 7.0, a = 0.55, pal = "teal", wave = 0.8, seed = 9 } },
		{ "glow", { at = { 0, 9 }, col = { 40, 255, 150 }, a = 0.03, w = 45, p = 1.2, sx = 0.8 } },
		{ "ridge", { kind = "pine", h = { 1.4, 3.8 }, n = 44, col = { 3, 7, 10 }, base = -8, seed = 2 } },
		{ "ridge", { kind = "mountain", h = { 2, 6 }, n = 16, col = { 5, 12, 18 }, base = -8, seed = 4, fog = { { 20, 60, 70 }, 0.4 } } },
	} })
	add("meteors", 0, { layers = {
		G({ 2, 4, 22 }, { 22, 36, 90 }, { 4, 6, 16 }, 26),
		{ "milky", { az = 120, el = 35, tilt = 60, a = 0.07 } },
		{ "stars", { n = 160, seed = 13, gal = 0.5, bright = { 40, 255 } } },
		{ "meteors", { n = 30, from = { 40, 58 }, len = { 4, 14 }, seed = 5, a = 1.0 } },
		{ "haze", { el = 1.5, h = 6, col = { 50, 70, 130 }, a = 0.35, n = 0.3 } },
		{ "ridge", { kind = "mountain", h = { 2.5, 8 }, n = 14, col = { 4, 7, 16 }, base = -8, seed = 6, fog = { { 30, 44, 100 }, 0.45 } } },
	} })
	add("comet", 1, { layers = {
		G({ 3, 5, 28 }, { 36, 40, 100 }, { 6, 8, 22 }, 26),
		{ "milky", { az = 210, el = 25, tilt = 45, a = 0.08 } },
		{ "stars", { n = 170, seed = 8, gal = 0.4, bright = { 40, 255 } } },
		{ "comet", { at = { 335, 36 }, tail = 30, dir = 205, a = 1.4, size = 1.3 } },
		{ "haze", { el = 1.5, h = 5, col = { 70, 80, 150 }, a = 0.3, n = 0.3 } },
		{ "ridge", { kind = "hill", h = { 0.8, 3.0 }, n = 10, col = { 5, 8, 18 }, base = -8, seed = 3 } },
	} })
	add("planets", 23, { layers = {
		G({ 2, 3, 18 }, { 24, 28, 78 }, { 4, 5, 20 }, 30),
		{ "milky", { az = 210, el = 30, tilt = 40, a = 0.09, col = { 150, 170, 255 } } },
		{ "stars", { n = 150, seed = 4, gal = 0.5, bright = { 40, 255 } } },
		{ "planet", { at = { 30, 30 }, size = 24, kind = "gas", c1 = { 236, 202, 150 }, c2 = { 140, 90, 60 }, c3 = { 255, 245, 230 }, light = { 110, 15 }, spot = { 0.5, -0.4 }, atmos = { 255, 200, 150 }, atmA = 0.5, ring = { tilt = 16, rot = 14, inner = 1.45, outer = 2.5 } } },
		{ "planet", { at = { 98, 14 }, size = 8, kind = "earth", c1 = { 16, 56, 130 }, c3 = { 76, 136, 66 }, light = { 140, 12 }, seed = 2 } },
		{ "planet", { at = { 350, 44 }, size = 4.5, kind = "lava", c1 = { 255, 130, 30 }, c2 = { 56, 22, 16 }, light = { 20, 5 }, seed = 5 } },
		{ "planet", { at = { 160, 52 }, size = 3.2, kind = "ice", c1 = { 200, 225, 255 }, c2 = { 140, 170, 220 }, light = { 110, 20 }, seed = 7, atmA = 0.3 } },
		{ "planet", { at = { 200, 24 }, size = 9, kind = "gas", c1 = { 196, 110, 78 }, c2 = { 120, 62, 50 }, c3 = { 240, 204, 176 }, light = { 320, 12 }, seed = 9, atmos = { 255, 150, 110 }, atmA = 0.35 } },
		{ "planet", { at = { 300, 22 }, size = 7, kind = "ice", c1 = { 110, 150, 255 }, c2 = { 60, 90, 200 }, light = { 60, 16 }, seed = 11, atmA = 0.6 } },
		{ "planet", { at = { 250, 56 }, size = 5.5, kind = "gas", c1 = { 150, 110, 214 }, c2 = { 96, 64, 170 }, c3 = { 226, 206, 252 }, light = { 120, 18 }, seed = 13, atmos = { 190, 150, 255 }, atmA = 0.45, ring = { tilt = 24, rot = -8, inner = 1.4, outer = 2.1 } } },
		{ "planet", { at = { 62, 46 }, size = 3.6, kind = "lava", c1 = { 255, 110, 40 }, c2 = { 60, 20, 16 }, light = { 170, 6 }, seed = 15 } },
		{ "planet", { at = { 18, 18 }, size = 2.6, kind = "ice", c1 = { 220, 235, 250 }, c2 = { 170, 195, 230 }, light = { 120, 12 }, seed = 17, atmA = 0.2 } },
		{ "planet", { at = { 130, 6 }, size = 2.2, kind = "gas", c1 = { 240, 200, 120 }, c2 = { 190, 140, 80 }, c3 = { 255, 236, 190 }, light = { 80, 20 }, seed = 19, atmA = 0.2 } },
	} })
	add("eclipse", 14.5, { layers = {
		GS({ { -90, { 30, 16, 20 } }, { -2, { 120, 60, 50 } }, { 0, { 250, 130, 70 } }, { 4, { 200, 100, 90 } }, { 12, { 100, 70, 120 } }, { 30, { 34, 34, 86 } }, { 60, { 12, 14, 46 } }, { 90, { 6, 7, 28 } } }),
		{ "glow", { at = "sun", col = { 255, 210, 160 }, a = 0.05, w = 30, p = 1.2 } },
		{ "eclipse", { at = "sun", size = 5.2, a = 1.1, eq = 14, seed = 3 } },
		{ "glow", { at = { "sun", 14, -3 }, col = { 255, 250, 235 }, a = 0.5, w = 0.7, p = 2.0 } },
		{ "ridge", { kind = "mountain", h = { 1, 5 }, n = 18, col = { 6, 4, 10 }, base = -8, seed = 3, fog = { { 120, 60, 60 }, 0.35 } } },
	} })
	add("blackhole", 2, { layers = {
		{ "lens", { at = { 30, 24 }, size = 3.2, ring = 1.9, disk = 1.2, tilt = 10 } },
		G({ 2, 3, 12 }, { 22, 16, 40 }, { 3, 3, 10 }, 28),
		{ "milky", { az = 30, el = 20, tilt = 25, a = 0.12, lens = true } },
		{ "nebula", { at = { 120, 32 }, size = 30, c1 = { 255, 120, 70 }, c2 = { 120, 80, 255 }, a = 0.3, seed = 4, lens = true } },
		{ "stars", { n = 200, seed = 5, bright = { 40, 255 } } },
	} })
	add("redmoon", 0, { layers = {
		G({ 18, 3, 8 }, { 100, 20, 28 }, { 14, 3, 6 }, 24),
		{ "glow", { at = "moon", col = { 255, 70, 50 }, a = 0.55, w = 14, p = 1.2 } },
		{ "glow", { at = "moon", col = { 255, 90, 60 }, a = 0.12, w = 50, p = 1.1 } },
		{ "moon", { at = "moon", size = 11, phase = 1, col = { 255, 110, 80 }, k = 1.35, seed = 5, mare = 0.8 } },
		{ "cloud", { kind = "strato", cover = 0.35, scale = 0.8, lit = { 150, 40, 40 }, shade = { 20, 4, 8 }, a = 0.8, seed = 4, ymin = 0.06 } },
		{ "haze", { el = 2, h = 7, col = { 170, 40, 40 }, a = 0.4, n = 0.35 } },
		{ "ridge", { kind = "hill", h = { 0.6, 2.6 }, n = 9, col = { 8, 2, 4 }, base = -8, seed = 3 } },
	} })
	add("twinmoons", 22, { layers = {
		G({ 6, 8, 40 }, { 40, 56, 120 }, { 6, 8, 24 }, 26),
		{ "milky", { az = 210, el = 30, tilt = 40, a = 0.09 } },
		{ "stars", { n = 160, seed = 6, gal = 0.5, bright = { 40, 255 } } },
		{ "glow", { at = "moon", col = { 190, 205, 255 }, a = 0.22, w = 16, p = 1.2 } },
		{ "moon", { at = "moon", size = 9, phase = 0.95, tilt = 20, seed = 3 } },
		{ "glow", { at = { "moon", 62, -6 }, col = { 130, 190, 255 }, a = 0.3, w = 7, p = 1.3 } },
		{ "moon", { at = { "moon", 62, -6 }, size = 4.6, phase = 0.55, tilt = 140, col = { 190, 215, 255 }, k = 1.0, seed = 8, mare = 0.6 } },
		{ "haze", { el = 1.5, h = 6, col = { 70, 100, 190 }, a = 0.3, n = 0.3 } },
		{ "ridge", { kind = "mountain", h = { 2, 7 }, n = 16, col = { 6, 9, 24 }, base = -8, seed = 6, fog = { { 40, 60, 130 }, 0.4 } } },
	} })
	add("starfall", 1, { layers = {
		G({ 4, 6, 38 }, { 56, 66, 150 }, { 8, 10, 28 }, 26),
		{ "milky", { az = 160, el = 34, tilt = 52, a = 0.11 } },
		{ "stars", { n = 380, seed = 9, gal = 0.5, bright = { 50, 255 } } },
		{ "meteors", { n = 22, from = { 60, 60 }, len = { 4, 15 }, seed = 8, a = 1.0 } },
		{ "meteors", { n = 10, from = { 250, 50 }, len = { 3, 9 }, seed = 12, a = 0.8 } },
		{ "haze", { el = 1.5, h = 6, col = { 80, 90, 190 }, a = 0.35, n = 0.3 } },
		{ "ridge", { kind = "hill", h = { 0.8, 3.2 }, n = 12, col = { 5, 7, 20 }, base = -8, seed = 5, rim = { 50, 60, 130 }, rimk = 0.2 } },
	} })
	add("deepspace", 2, { layers = {
		G({ 0, 0, 8 }, { 10, 6, 30 }, { 2, 2, 8 }, 40),
		{ "nebula", { at = { 60, 30 }, size = 40, c1 = { 90, 60, 220 }, c2 = { 255, 80, 150 }, a = 0.3, seed = 3 } },
		{ "galaxy", { at = { 20, 28 }, size = 24, incl = 58, rot = 25, a = 0.85, seed = 2 } },
		{ "galaxy", { at = { 200, 40 }, size = 7, incl = 72, rot = -40, a = 0.7, seed = 5, core = { 255, 235, 200 }, arm = { 255, 190, 180 } } },
		{ "galaxy", { at = { 290, 20 }, size = 4.5, incl = 30, rot = 60, a = 0.6, seed = 7 } },
		{ "milky", { az = 130, el = 20, tilt = 35, a = 0.10 } },
		{ "stars", { n = 260, seed = 2, gal = 0.4, bright = { 40, 255 } } },
	} })

	add("goldensunset", 18.2, { layers = {
		GS({ { -90, { 70, 40, 40 } }, { -3, { 150, 90, 70 } }, { 0, { 255, 190, 100 } }, { 4, { 255, 150, 80 } }, { 10, { 240, 130, 110 } }, { 22, { 200, 125, 150 } }, { 40, { 120, 110, 185 } }, { 65, { 60, 80, 160 } }, { 90, { 38, 58, 135 } } }),
		{ "glow", { at = "sun", col = { 255, 170, 70 }, a = 0.9, w = 26, p = 1.2, ymin = -0.1 } },
		{ "glow", { at = "sun", col = { 255, 215, 140 }, a = 3.5, w = 4, p = 1.5, ymin = -0.1 } },
		{ "rays", { at = "sun", col = { 255, 200, 120 }, a = 0.22, w = 40, k = 8, p = 1.8, seed = 3, ymin = 0.0 } },
		{ "cloud", { kind = "cirrus", cover = 0.5, scale = 0.5, lit = { 255, 190, 140 }, shade = { 150, 110, 150 }, a = 0.55, dir = 70, seed = 4 } },
		{ "cumulus", { n = 11, rh = { 6, 18 }, size = { 0.7, 1.5 }, tall = { 0.2, 0.8 }, seed = 6, lit = { 255, 185, 120 }, shade = { 105, 80, 125 }, fog = { 250, 160, 110 }, rim = { 255, 220, 160 }, rimk = 1.4, fogd = 18 } },
		{ "sun", { size = 3.2, col = { 255, 230, 180 }, k = 50 } },
		{ "ridge", { kind = "hill", h = { 0.4, 2.2 }, n = 12, col = { 24, 14, 22 }, base = -8, seed = 3, fog = { { 200, 120, 90 }, 0.3 }, rim = { 255, 150, 70 }, rimk = 0.5 } },
	} })
	add("sunrise", 5.8, { layers = {
		GS({ { -90, { 90, 70, 90 } }, { -3, { 170, 130, 130 } }, { 0, { 255, 190, 140 } }, { 4, { 255, 165, 150 } }, { 10, { 240, 160, 175 } }, { 24, { 190, 160, 210 } }, { 45, { 120, 140, 205 } }, { 90, { 70, 100, 185 } } }),
		{ "glow", { at = "sun", col = { 255, 200, 140 }, a = 0.8, w = 24, p = 1.2, ymin = -0.1 } },
		{ "glow", { at = "sun", col = { 255, 235, 190 }, a = 3.0, w = 4, p = 1.5, ymin = -0.1 } },
		{ "cloud", { kind = "cirrus", cover = 0.55, scale = 0.55, lit = { 255, 200, 170 }, shade = { 190, 150, 190 }, a = 0.5, dir = 20, seed = 2 } },
		{ "cloud", { kind = "strato", cover = 0.3, scale = 0.9, lit = { 255, 195, 170 }, shade = { 150, 120, 165 }, a = 0.7, seed = 3, ymin = 0.05, flat = 0.3 } },
		{ "sun", { size = 3.0, col = { 255, 240, 205 }, k = 45 } },
		{ "ridge", { kind = "mountain", h = { 3, 11 }, n = 12, col = { 150, 130, 170 }, col2 = { 120, 105, 150 }, base = -8, seed = 4, fog = { { 255, 190, 170 }, 0.62 } } },
		{ "ridge", { kind = "mountain", h = { 2, 8 }, n = 16, col = { 110, 95, 135 }, col2 = { 85, 75, 115 }, base = -8, seed = 7, fog = { { 255, 185, 170 }, 0.4 } } },
		{ "ridge", { kind = "mountain", h = { 1.4, 5 }, n = 22, col = { 62, 55, 90 }, col2 = { 40, 36, 66 }, base = -8, seed = 9, fog = { { 255, 180, 170 }, 0.2 }, rim = { 255, 190, 150 }, rimk = 0.35 } },
	} })
	add("rainbow", 16.6, { layers = {
		G({ 52, 120, 220 }, { 178, 212, 245 }, { 120, 150, 180 }, 22),
		{ "glow", { at = "sun", col = { 255, 238, 205 }, a = 0.8, w = 18, p = 1.2, ymin = -0.1 } },
		{ "cloud", { kind = "cirrus", cover = 0.4, scale = 0.6, lit = { 255, 245, 235 }, shade = { 200, 215, 245 }, a = 0.4, dir = 50, seed = 6 } },
		{ "cumulus", { list = { { 55, 9, 2.4, 1.0 }, { 88, 12, 2.8, 1.0 }, { 122, 9, 2.2, 0.9 }, { 22, 8, 1.8, 0.8 }, { 150, 7, 1.5, 0.6 } }, seed = 7, lit = { 205, 212, 228 }, shade = { 58, 68, 98 }, fog = { 120, 140, 180 }, anvil = true } },
		{ "cumulus", { n = 6, rh = { 6, 16 }, size = { 0.8, 1.5 }, tall = { 0.3, 0.8 }, seed = 9, lit = { 255, 240, 225 }, shade = { 150, 150, 185 }, fog = { 215, 220, 240 } } },
		{ "haze", { el = 3, h = 7, col = { 170, 185, 210 }, a = 0.4, n = 0.5 } },
		{ "rainbow", { a = 1.5, w = 2.4, seed = 3 } },
		{ "ridge", { kind = "hill", h = { 0.5, 2.6 }, n = 9, col = { 64, 128, 64 }, col2 = { 36, 86, 46 }, base = -8, seed = 3, fog = { { 175, 200, 225 }, 0.4 } } },
		{ "sun", { size = 2.8, k = 50 } },
	} })
	add("storm", 15, { exposure = 0.9, layers = {
		G({ 18, 22, 34 }, { 90, 98, 112 }, { 50, 55, 66 }, 22),
		{ "cloud", { kind = "storm", cover = 0.85, scale = 0.7, lit = { 120, 126, 142 }, shade = { 26, 30, 42 }, a = 1.0, seed = 3, ymin = 0.03, contrast = 1.2 } },
		{ "cloud", { kind = "strato", cover = 0.6, scale = 1.2, lit = { 98, 104, 120 }, shade = { 30, 34, 48 }, a = 0.8, seed = 9, ymin = 0.03 } },
		{ "cumulus", { n = 8, rh = { 6, 14 }, size = { 1.2, 2.2 }, tall = { 0.6, 1.0 }, seed = 4, lit = { 150, 156, 172 }, shade = { 22, 26, 38 }, fog = { 80, 88, 104 }, anvil = true, hdr = 1.1 } },
		{ "bolt", { from = { 120, 46 }, to = { 128, 2 }, a = 1.0, seed = 3 } },
		{ "glow", { at = { 124, 30 }, col = { 170, 190, 255 }, a = 0.5, w = 14, p = 1.3 } },
		{ "haze", { el = 3, h = 7, col = { 70, 80, 98 }, a = 0.7, n = 0.6 } },
		{ "ridge", { kind = "hill", h = { 0.5, 2.4 }, n = 10, col = { 10, 14, 18 }, base = -8, seed = 5, fog = { { 70, 78, 92 }, 0.4 } } },
	} })
	add("blizzard", 10, { layers = {
		G({ 168, 180, 200 }, { 228, 235, 244 }, { 200, 210, 224 }, 40),
		{ "cloud", { kind = "strato", cover = 1.0, scale = 0.9, lit = { 238, 243, 250 }, shade = { 170, 182, 204 }, a = 0.85, seed = 4, ymin = 0.0 } },
		{ "glow", { at = "sun", col = { 255, 255, 255 }, a = 0.3, w = 16, p = 1.4, ymin = -0.1 } },
		{ "haze", { el = 3, h = 12, col = { 240, 245, 252 }, a = 0.85, n = 0.5 } },
		{ "ridge", { kind = "pine", h = { 1.2, 3.4 }, n = 40, col = { 150, 165, 185 }, col2 = { 190, 200, 214 }, base = -8, seed = 4, fog = { { 232, 238, 246 }, 0.62 } } },
	} })
	add("sakura", 16, { layers = {
		G({ 244, 122, 182 }, { 255, 212, 230 }, { 236, 164, 198 }, 26),
		{ "glow", { at = "sun", col = { 255, 235, 215 }, a = 0.55, w = 20, p = 1.2, ymin = -0.1 } },
		{ "cloud", { kind = "cirrus", cover = 0.4, scale = 0.6, lit = { 255, 240, 245 }, shade = { 240, 200, 225 }, a = 0.5, dir = 30, seed = 4 } },
		{ "cumulus", { n = 9, rh = { 5, 15 }, size = { 0.8, 1.5 }, tall = { 0.2, 0.7 }, seed = 5, lit = { 255, 244, 248 }, shade = { 225, 160, 200 }, fog = { 255, 215, 230 }, rim = { 255, 230, 240 } } },
		{ "sun", { size = 2.8, col = { 255, 245, 230 }, k = 40 } },
		{ "ridge", { kind = "forest", h = { 1.4, 4.4 }, n = 34, tw = 3.2, col = { 238, 146, 184 }, col2 = { 190, 100, 140 }, base = -8, seed = 6, fog = { { 255, 220, 232 }, 0.5 } } },
		{ "ridge", { kind = "forest", h = { 1.0, 3.6 }, n = 40, tw = 2.4, col = { 224, 120, 164 }, col2 = { 150, 70, 110 }, base = -8, seed = 8, fog = { { 255, 215, 228 }, 0.2 }, rim = { 255, 215, 230 }, rimk = 0.3 } },
	} })
	add("autumn", 17, { layers = {
		GS({ { -90, { 90, 50, 40 } }, { -3, { 160, 90, 60 } }, { 0, { 255, 175, 90 } }, { 5, { 245, 140, 90 } }, { 14, { 215, 120, 120 } }, { 30, { 170, 100, 130 } }, { 60, { 110, 80, 130 } }, { 90, { 80, 66, 120 } } }),
		{ "glow", { at = "sun", col = { 255, 170, 80 }, a = 0.8, w = 24, p = 1.2, ymin = -0.1 } },
		{ "glow", { at = "sun", col = { 255, 215, 150 }, a = 2.5, w = 4, p = 1.5, ymin = -0.1 } },
		{ "cloud", { kind = "cirrus", cover = 0.5, scale = 0.55, lit = { 255, 190, 130 }, shade = { 160, 110, 140 }, a = 0.5, dir = 60, seed = 3 } },
		{ "cumulus", { n = 9, rh = { 6, 16 }, size = { 0.7, 1.4 }, tall = { 0.2, 0.7 }, seed = 8, lit = { 255, 180, 110 }, shade = { 120, 80, 110 }, fog = { 240, 150, 100 }, rim = { 255, 210, 150 }, rimk = 1.3 } },
		{ "sun", { size = 3.0, col = { 255, 225, 170 }, k = 45 } },
		{ "ridge", { kind = "forest", h = { 1.6, 4.6 }, n = 30, col = { 150, 70, 30 }, col2 = { 96, 40, 24 }, base = -8, seed = 4, fog = { { 230, 140, 90 }, 0.42 } } },
		{ "ridge", { kind = "forest", h = { 1.0, 3.4 }, n = 40, col = { 110, 46, 24 }, col2 = { 50, 22, 16 }, base = -8, seed = 6, fog = { { 230, 130, 80 }, 0.15 }, rim = { 255, 160, 80 }, rimk = 0.4 } },
	} })
	add("summer", 12.5, { layers = {
		G({ 2, 86, 232 }, { 120, 198, 255 }, { 96, 140, 196 }, 24),
		{ "glow", { at = "sun", col = { 255, 244, 205 }, a = 0.8, w = 20, p = 1.2, ymin = -0.1 } },
		{ "cloud", { kind = "cirrus", cover = 0.3, scale = 0.6, lit = WHITE, shade = { 205, 224, 250 }, a = 0.4, dir = 40, seed = 5 } },
		{ "cumulus", { n = 9, rh = { 4, 16 }, size = { 1.0, 2.0 }, tall = { 0.6, 1.0 }, seed = 6, lit = { 255, 255, 255 }, shade = { 150, 176, 214 }, fog = { 214, 230, 250 }, rim = { 255, 250, 235 } } },
		{ "haze", { el = 2, h = 6, col = { 200, 226, 250 }, a = 0.4, n = 0.5 } },
		{ "ridge", { kind = "dunes", h = { 0.5, 2.0 }, n = 9, col = { 232, 206, 140 }, col2 = { 196, 164, 96 }, base = -8, seed = 4, fog = { { 200, 224, 248 }, 0.4 } } },
		{ "sun", { size = 3.0, col = { 255, 250, 225 }, k = 50 } },
	} })
	add("winter", 10.5, { layers = {
		G({ 98, 128, 180 }, { 216, 230, 248 }, { 176, 194, 222 }, 30),
		{ "glow", { at = "sun", col = { 245, 250, 255 }, a = 0.4, w = 16, p = 1.4, ymin = -0.1 } },
		{ "cloud", { kind = "strato", cover = 0.85, scale = 0.9, lit = { 236, 242, 250 }, shade = { 164, 180, 206 }, a = 0.78, seed = 6, ymin = 0.0 } },
		{ "haze", { el = 3, h = 9, col = { 232, 242, 252 }, a = 0.7, n = 0.5 } },
		{ "ridge", { kind = "ice", h = { 2, 9 }, n = 28, col = { 120, 150, 196 }, col2 = { 190, 210, 236 }, lit = { 255, 255, 255 }, base = -8, seed = 7, fog = { { 226, 238, 252 }, 0.45 }, rim = { 255, 255, 255 }, rimk = 0.3 } },
		{ "sun", { size = 2.4, col = { 250, 252, 255 }, k = 20 } },
	} })
	add("sandstorm", 14, { layers = {
		G({ 190, 140, 82 }, { 232, 190, 126 }, { 170, 126, 80 }, 30),
		{ "glow", { at = "sun", col = { 255, 200, 130 }, a = 0.35, w = 18, p = 1.3, ymin = -0.1 } },
		{ "cloud", { kind = "strato", cover = 0.95, scale = 1.1, lit = { 225, 180, 120 }, shade = { 140, 96, 56 }, a = 0.82, seed = 5, ymin = 0.0 } },
		{ "sun", { size = 3.4, col = { 255, 225, 170 }, k = 6 } },
		{ "haze", { el = 4, h = 12, col = { 215, 170, 110 }, a = 0.8, n = 0.7 } },
		{ "ridge", { kind = "dunes", h = { 0.6, 2.8 }, n = 8, col = { 170, 120, 70 }, col2 = { 130, 90, 54 }, base = -8, seed = 4, fog = { { 220, 175, 118 }, 0.55 } } },
		{ "ridge", { kind = "dunes", h = { 0.3, 1.8 }, n = 11, col = { 140, 98, 58 }, col2 = { 100, 70, 44 }, base = -8, seed = 7, fog = { { 215, 168, 110 }, 0.35 } } },
	} })
	add("foggyforest", 7, { layers = {
		G({ 110, 138, 128 }, { 196, 214, 204 }, { 140, 160, 150 }, 34),
		{ "glow", { at = "sun", col = { 255, 250, 225 }, a = 0.6, w = 14, p = 1.3, ymin = -0.1 } },
		{ "rays", { at = "sun", col = { 255, 245, 210 }, a = 0.3, w = 38, k = 9, p = 1.6, seed = 4, ymin = 0.0 } },
		{ "cloud", { kind = "strato", cover = 0.7, scale = 1.0, lit = { 220, 232, 224 }, shade = { 150, 172, 164 }, a = 0.7, seed = 3, ymin = 0.0 } },
		{ "haze", { el = 3, h = 10, col = { 210, 224, 214 }, a = 0.7, n = 0.5 } },
		{ "ridge", { kind = "pine", h = { 3, 9 }, n = 30, tw = 2.4, col = { 120, 150, 134 }, col2 = { 150, 176, 160 }, base = -8, seed = 3, fog = { { 205, 220, 210 }, 0.7 } } },
		{ "ridge", { kind = "pine", h = { 2.4, 7 }, n = 36, tw = 1.9, col = { 80, 112, 98 }, col2 = { 110, 142, 126 }, base = -8, seed = 5, fog = { { 200, 216, 206 }, 0.5 } } },
		{ "ridge", { kind = "pine", h = { 1.6, 5 }, n = 44, tw = 1.5, col = { 40, 70, 60 }, col2 = { 60, 92, 80 }, base = -8, seed = 7, fog = { { 195, 212, 202 }, 0.28 } } },
		{ "ridge", { kind = "pine", h = { 1.2, 3.4 }, n = 50, tw = 1.1, col = { 16, 34, 30 }, col2 = { 26, 50, 44 }, base = -8, seed = 9, fog = { { 190, 208, 198 }, 0.1 } } },
	} })
	add("underwater", 12, { layers = {
		GS({ { -90, { 2, 20, 46 } }, { -20, { 4, 44, 80 } }, { -4, { 14, 96, 130 } }, { 0, { 30, 140, 170 } }, { 10, { 20, 120, 160 } }, { 40, { 10, 88, 130 } }, { 90, { 6, 66, 108 } } }),
		{ "snell", { a = 0.9, seed = 3 } },
		{ "rays", { at = { 0, 90 }, col = { 150, 240, 255 }, a = 0.22, w = 70, k = 11, p = 1.6, seed = 5 } },
		{ "haze", { el = 0, h = 16, col = { 40, 170, 200 }, a = 0.3, n = 0.4 } },
		{ "shapes", { kind = "bubble", n = 26, el = { -2, 80 }, size = { 1.2, 4.5 }, cols = { { 225, 250, 255, 0.9 } }, seed = 3 } },
	} })
	add("volcano", 19.5, { layers = {
		GS({ { -90, { 20, 6, 8 } }, { -3, { 70, 16, 12 } }, { 0, { 220, 70, 24 } }, { 4, { 170, 44, 24 } }, { 12, { 90, 22, 22 } }, { 30, { 44, 12, 18 } }, { 90, { 20, 6, 12 } } }),
		{ "glow", { at = { 90, 8 }, col = { 255, 110, 30 }, a = 0.75, w = 20, p = 1.2, sx = 0.9 } },
		{ "cloud", { kind = "storm", cover = 0.7, scale = 0.8, lit = { 150, 60, 36 }, shade = { 26, 12, 14 }, a = 0.92, seed = 5, ymin = 0.04, contrast = 1.1 } },
		{ "cumulus", { list = { { 90, 9, 1.6, 1.0 }, { 70, 11, 1.2, 0.8 }, { 112, 11, 1.2, 0.7 } }, seed = 5, lit = { 255, 120, 50 }, shade = { 28, 14, 16 }, fog = { 120, 40, 24 }, anvil = true, hdr = 1.1 } },
		{ "haze", { el = 2, h = 8, col = { 160, 50, 24 }, a = 0.55, n = 0.5 } },
		{ "ridge", { kind = "volcano", h = { 1.2, 12 }, at = 90, w = 30, col = { 14, 6, 8 }, base = -8, seed = 5, rim = { 255, 100, 30 }, rimk = 0.9 } },
		{ "glow", { at = { 90, 11.2 }, col = { 255, 130, 40 }, a = 1.6, w = 1.8, p = 1.4 } },
	} })
	add("firefly", 22, { layers = {
		G({ 4, 16, 28 }, { 24, 66, 66 }, { 3, 8, 12 }, 26),
		{ "milky", { az = 200, el = 32, tilt = 45, a = 0.07, col = { 160, 220, 230 } } },
		{ "stars", { n = 120, seed = 4, bright = { 40, 230 } } },
		{ "glow", { at = "moon", col = { 190, 240, 220 }, a = 0.20, w = 16, p = 1.2 } },
		{ "moon", { at = "moon", size = 6, phase = 0.9, col = { 235, 245, 230 } } },
		{ "haze", { el = 2, h = 9, col = { 40, 110, 100 }, a = 0.5, n = 0.5 } },
		{ "ridge", { kind = "forest", h = { 2.4, 7 }, n = 28, col = { 8, 24, 24 }, base = -8, seed = 3, fog = { { 30, 90, 84 }, 0.45 } } },
		{ "ridge", { kind = "pine", h = { 1.4, 4.4 }, n = 40, col = { 2, 8, 10 }, base = -8, seed = 6, fog = { { 20, 60, 56 }, 0.15 } } },
	} })
	add("icepeaks", 10, { layers = {
		G({ 84, 170, 255 }, { 214, 242, 255 }, { 190, 225, 245 }, 22),
		{ "glow", { at = "sun", col = { 255, 255, 255 }, a = 0.7, w = 14, p = 1.3, ymin = -0.1 } },
		{ "halo", { a = 0.42, rad = 22, w = 1.6, dogs = true } },
		{ "cloud", { kind = "cirrus", cover = 0.55, scale = 0.5, lit = WHITE, shade = { 205, 228, 252 }, a = 0.6, dir = 20, seed = 5 } },
		{ "haze", { el = 2, h = 7, col = { 225, 245, 255 }, a = 0.45, n = 0.4 } },
		{ "ridge", { kind = "ice", h = { 3, 16 }, n = 30, col = { 74, 104, 168 }, col2 = { 120, 152, 206 }, lit = { 255, 255, 255 }, base = -8, seed = 3, fog = { { 214, 238, 255 }, 0.42 }, rim = { 255, 255, 255 }, rimk = 0.35 } },
		{ "ridge", { kind = "ice", h = { 2, 10 }, n = 44, col = { 60, 90, 158 }, col2 = { 104, 140, 198 }, lit = { 250, 252, 255 }, base = -8, seed = 6, fog = { { 220, 242, 255 }, 0.2 }, rim = { 255, 255, 255 }, rimk = 0.4 } },
		{ "sun", { size = 2.6, k = 50 } },
	} })

	add("candy", 14, { layers = {
		G({ 255, 150, 212 }, { 160, 228, 255 }, { 230, 190, 235 }, 26),
		{ "glow", { at = "sun", col = { 255, 245, 225 }, a = 0.5, w = 16, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 9, rh = { 5, 14 }, size = { 0.8, 1.6 }, tall = { 0.2, 0.7 }, seed = 5, lit = { 255, 225, 242 }, shade = { 206, 160, 228 }, fog = { 220, 235, 255 }, tau = 1.9 } },
		{ "shapes", { kind = "lolli", n = 7, el = { 7, 40 }, size = { 6, 11 }, cols = { { 255, 90, 150, 1 }, { 90, 210, 255, 1 }, { 255, 210, 80, 1 }, { 170, 120, 255, 1 } }, seed = 4 } },
		{ "shapes", { kind = "star4", n = 22, el = { 15, 70 }, size = { 2, 5 }, cols = { { 255, 245, 210, 1 }, { 255, 210, 240, 1 } }, mode = "add", seed = 7 } },
		{ "ridge", { kind = "hill", h = { 0.8, 3.2 }, n = 9, col = { 255, 170, 205 }, col2 = { 230, 120, 180 }, base = -8, seed = 3, fog = { { 220, 235, 255 }, 0.35 } } },
		{ "ridge", { kind = "hill", h = { 0.4, 2.0 }, n = 13, col = { 150, 232, 208 }, col2 = { 100, 190, 170 }, base = -8, seed = 6, fog = { { 220, 235, 255 }, 0.15 } } },
	} })
	add("cottoncandy", 15, { layers = {
		G({ 230, 130, 232 }, { 255, 188, 214 }, { 235, 190, 228 }, 26),
		{ "glow", { at = "sun", col = { 255, 235, 225 }, a = 0.5, w = 18, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 7, rh = { 4, 11 }, size = { 1.1, 1.9 }, tall = { 0.2, 0.7 }, seed = 3, lit = { 255, 205, 232 }, shade = { 196, 108, 200 }, fog = { 255, 205, 228 }, tau = 1.6, puffs = 1.3 } },
		{ "cumulus", { n = 6, rh = { 5, 12 }, size = { 1.0, 1.7 }, tall = { 0.2, 0.6 }, seed = 8, lit = { 205, 228, 255 }, shade = { 134, 148, 232 }, fog = { 225, 225, 255 }, tau = 1.6, puffs = 1.3 } },
		{ "shapes", { kind = "star4", n = 26, el = { 12, 75 }, size = { 2, 5 }, cols = { { 255, 250, 225, 1 }, { 255, 215, 245, 1 } }, mode = "add", seed = 5 } },
		{ "haze", { el = 2, h = 8, col = { 255, 205, 228 }, a = 0.45, n = 0.4 } },
	} })
	add("magiccastle", 20, { layers = {
		GS({ { -90, { 30, 14, 50 } }, { -3, { 90, 40, 100 } }, { 0, { 220, 120, 190 } }, { 4, { 190, 100, 190 } }, { 12, { 120, 70, 170 } }, { 30, { 64, 36, 130 } }, { 90, { 24, 14, 80 } } }),
		{ "stars", { n = 120, seed = 6, bright = { 40, 240 } } },
		{ "glow", { at = { 100, 8 }, col = { 255, 150, 220 }, a = 0.45, w = 18, p = 1.2, sx = 0.9 } },
		{ "shapes", { kind = "moon", list = { { 40, 40, 8, { 255, 245, 215, 1 } } }, seed = 3 } },
		{ "cumulus", { n = 6, rh = { 7, 16 }, size = { 0.7, 1.3 }, tall = { 0.2, 0.5 }, seed = 6, lit = { 245, 170, 220 }, shade = { 82, 48, 130 }, fog = { 200, 110, 190 } } },
		{ "shapes", { kind = "star4", n = 26, el = { 10, 70 }, size = { 2, 5 }, cols = { { 255, 240, 200, 1 }, { 255, 190, 240, 1 } }, mode = "add", seed = 9 } },
		{ "ridge", { kind = "mountain", h = { 2, 8 }, n = 14, col = { 70, 40, 110 }, col2 = { 40, 24, 80 }, base = -8, seed = 4, fog = { { 190, 100, 180 }, 0.5 } } },
		{ "ridge", { kind = "castle", h = { 2.4, 11 }, at = 100, col = { 16, 8, 34 }, base = -8, rim = { 255, 160, 210 }, rimk = 0.4, lights = { { 255, 210, 120 }, { 255, 170, 90 } } } },
	} })
	add("dreamland", 21, { layers = {
		G({ 70, 56, 140 }, { 205, 175, 232 }, { 110, 90, 170 }, 28),
		{ "stars", { n = 150, seed = 7, bright = { 40, 240 } } },
		{ "shapes", { kind = "moon", list = { { 320, 36, 16, { 255, 246, 220, 1 } } }, seed = 3 } },
		{ "glow", { at = { 320, 36 }, col = { 255, 235, 250 }, a = 0.3, w = 14, p = 1.2 } },
		{ "cumulus", { n = 9, rh = { 5, 14 }, size = { 0.8, 1.6 }, tall = { 0.2, 0.6 }, seed = 4, lit = { 255, 215, 245 }, shade = { 140, 110, 200 }, fog = { 215, 185, 240 }, tau = 1.8 } },
		{ "shapes", { kind = "star4", n = 28, el = { 10, 75 }, size = { 2, 6 }, cols = { { 255, 245, 215, 1 }, { 235, 215, 255, 1 } }, mode = "add", seed = 11 } },
		{ "meteors", { n = 6, from = { 200, 60 }, len = { 4, 10 }, seed = 4, a = 0.9 } },
		{ "haze", { el = 2, h = 8, col = { 220, 190, 240 }, a = 0.5, n = 0.4 } },
	} })
	add("toybox", 13, { layers = {
		G({ 70, 150, 255 }, { 200, 235, 255 }, { 160, 200, 240 }, 22),
		{ "glow", { at = "sun", col = { 255, 245, 215 }, a = 0.5, w = 16, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 9, rh = { 5, 13 }, size = { 0.8, 1.5 }, tall = { 0.2, 0.7 }, seed = 5, lit = WHITE, shade = { 150, 175, 225 }, fog = { 205, 232, 255 }, tau = 1.9 } },
		{ "shapes", { kind = "balloon", n = 14, el = { 10, 60 }, size = { 5, 9 }, cols = { { 255, 80, 80, 1 }, { 80, 170, 255, 1 }, { 255, 210, 60, 1 }, { 90, 220, 120, 1 }, { 255, 130, 200, 1 }, { 180, 110, 255, 1 } }, seed = 4 } },
		{ "shapes", { kind = "star5", n = 8, el = { 25, 70 }, size = { 3, 6 }, cols = { { 255, 220, 70, 1 } }, seed = 9 } },
		{ "ridge", { kind = "hill", h = { 0.8, 3.0 }, n = 8, col = { 110, 210, 90 }, col2 = { 60, 160, 70 }, base = -8, seed = 3, fog = { { 205, 232, 250 }, 0.3 }, rim = { 220, 255, 180 }, rimk = 0.3 } },
		{ "ridge", { kind = "hill", h = { 0.3, 1.8 }, n = 12, col = { 80, 190, 80 }, col2 = { 40, 130, 60 }, base = -8, seed = 6 } },
	} })
	add("fairyforest", 21.5, { layers = {
		G({ 8, 38, 58 }, { 52, 190, 150 }, { 4, 16, 22 }, 26),
		{ "stars", { n = 120, seed = 5, bright = { 40, 230 } } },
		{ "glow", { at = "moon", col = { 190, 255, 230 }, a = 0.2, w = 16, p = 1.2 } },
		{ "moon", { at = "moon", size = 6, phase = 0.9, col = { 235, 255, 240 } } },
		{ "haze", { el = 3, h = 10, col = { 60, 210, 160 }, a = 0.5, n = 0.5 } },
		{ "ridge", { kind = "forest", h = { 3, 9 }, n = 22, col = { 10, 44, 46 }, base = -8, seed = 3, fog = { { 40, 150, 120 }, 0.5 } } },
		{ "shapes", { kind = "orb", n = 40, el = { 2, 40 }, size = { 0.8, 2.6 }, cols = { { 120, 255, 200, 1 }, { 255, 150, 230, 1 }, { 255, 240, 140, 1 }, { 150, 190, 255, 1 } }, mode = "add", seed = 6 } },
		{ "ridge", { kind = "forest", h = { 1.6, 5 }, n = 34, col = { 2, 14, 18 }, base = -8, seed = 7, fog = { { 30, 120, 100 }, 0.15 } } },
	} })
	add("pearl", 15, { layers = {
		GS({ { -90, { 180, 190, 240 } }, { -3, { 196, 220, 244 } }, { 0, { 150, 248, 226 } }, { 6, { 186, 226, 250 } }, { 20, { 204, 160, 250 } }, { 45, { 164, 130, 252 } }, { 90, { 140, 120, 248 } } }),
		{ "glow", { at = "sun", col = { 255, 240, 250 }, a = 0.8, w = 20, p = 1.2, ymin = -0.1 } },
		{ "glow", { at = { 60, 14 }, col = { 255, 130, 210 }, a = 0.5, w = 40, p = 1.2, sx = 0.8 } },
		{ "glow", { at = { 230, 22 }, col = { 110, 255, 215 }, a = 0.5, w = 40, p = 1.2, sx = 0.8 } },
		{ "glow", { at = { 150, 50 }, col = { 170, 130, 255 }, a = 0.4, w = 36, p = 1.2 } },
		{ "cumulus", { n = 9, rh = { 4, 12 }, size = { 0.9, 1.7 }, tall = { 0.2, 0.7 }, seed = 5, lit = { 255, 236, 255 }, shade = { 160, 130, 240 }, fog = { 206, 226, 250 }, rim = { 255, 190, 235 }, tau = 1.7 } },
		{ "shapes", { kind = "bubble", n = 22, el = { 5, 70 }, size = { 1.5, 5 }, cols = { { 255, 250, 255, 0.9 } }, seed = 4 } },
		{ "haze", { el = 1.5, h = 8, col = { 190, 245, 240 }, a = 0.5, n = 0.4 } },
	} })
	add("heaven", 15.5, { layers = {
		G({ 255, 196, 100 }, { 255, 244, 205 }, { 255, 236, 190 }, 30),
		{ "glow", { at = "sun", col = { 255, 226, 150 }, a = 1.3, w = 24, p = 1.15, ymin = -0.2 } },
		{ "rays", { at = "sun", col = { 255, 232, 150 }, a = 0.9, w = 75, k = 10, p = 1.4, seed = 6, ymin = -0.1 } },
		{ "halo", { a = 0.3, rad = 22, w = 1.8, dogs = false } },
		{ "cumulus", { n = 12, rh = { 4, 16 }, size = { 1.0, 2.0 }, tall = { 0.15, 0.7 }, seed = 3, lit = { 255, 255, 255 }, shade = { 255, 214, 150 }, fog = { 255, 230, 180 }, rim = { 255, 248, 200 }, rimk = 1.8, tau = 2.0 } },
		{ "sun", { size = 3.6, col = { 255, 250, 225 }, k = 40 } },
		{ "haze", { el = 1.5, h = 9, col = { 255, 232, 180 }, a = 0.5, n = 0.4 } },
	} })
	add("halloween", 0.5, { layers = {
		G({ 22, 6, 40 }, { 150, 56, 22 }, { 10, 4, 16 }, 22),
		{ "stars", { n = 70, seed = 4, bright = { 40, 200 } } },
		{ "glow", { at = "moon", col = { 255, 130, 40 }, a = 0.45, w = 12, p = 1.2 } },
		{ "glow", { at = "moon", col = { 255, 120, 40 }, a = 0.10, w = 50, p = 1.1 } },
		{ "moon", { at = "moon", size = 12, phase = 1, col = { 255, 170, 70 }, k = 1.45, seed = 6, mare = 0.7 } },
		{ "cloud", { kind = "strato", cover = 0.35, scale = 0.8, lit = { 170, 70, 40 }, shade = { 24, 8, 26 }, a = 0.85, seed = 3, ymin = 0.05 } },
		{ "shapes", { kind = "bat", n = 9, around = "moon", spread = 26, size = { 3, 7 }, cols = { { 8, 3, 14, 1 } }, seed = 6 } },
		{ "haze", { el = 2, h = 8, col = { 190, 70, 20 }, a = 0.55, n = 0.4 } },
		{ "ridge", { kind = "pine", h = { 1.6, 5 }, n = 28, col = { 6, 2, 8 }, base = -8, seed = 4, fog = { { 120, 40, 18 }, 0.25 } } },
	} })
	add("hearts", 17.5, { layers = {
		G({ 255, 120, 175 }, { 255, 205, 205 }, { 240, 170, 190 }, 26),
		{ "glow", { at = "sun", col = { 255, 220, 200 }, a = 0.6, w = 18, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 9, rh = { 5, 14 }, size = { 0.8, 1.5 }, tall = { 0.2, 0.6 }, seed = 4, lit = { 255, 235, 238 }, shade = { 230, 140, 180 }, fog = { 255, 200, 215 }, tau = 1.8 } },
		{ "shapes", { kind = "heart", n = 22, el = { 6, 65 }, size = { 3, 11 }, cols = { { 255, 80, 140, 0.95 }, { 255, 130, 180, 0.95 }, { 255, 190, 215, 0.95 }, { 255, 60, 110, 0.95 } }, seed = 6 } },
		{ "shapes", { kind = "star4", n = 20, el = { 12, 75 }, size = { 2, 5 }, cols = { { 255, 240, 230, 1 } }, mode = "add", seed = 7 } },
		{ "sun", { size = 3, col = { 255, 235, 215 }, k = 40 } },
		{ "ridge", { kind = "hill", h = { 0.6, 2.4 }, n = 10, col = { 235, 110, 150 }, col2 = { 190, 70, 120 }, base = -8, seed = 3, fog = { { 255, 200, 210 }, 0.35 } } },
	} })
	add("fireworks", 20, { layers = {
		G({ 4, 5, 28 }, { 56, 40, 100 }, { 6, 6, 20 }, 22),
		{ "stars", { n = 90, seed = 4, bright = { 40, 220 } } },
		{ "haze", { el = 2, h = 8, col = { 90, 60, 140 }, a = 0.5, n = 0.4 } },
		{ "fireworks", { list = { { 15, 34, 9, { 255, 90, 90 }, "peony" }, { 52, 46, 7, { 255, 210, 80 }, "willow" }, { 345, 28, 8, { 90, 200, 255 }, "ring" }, { 110, 38, 8, { 120, 255, 150 }, "peony" }, { 150, 30, 9, { 255, 140, 220 }, "willow" }, { 200, 44, 7, { 255, 255, 200 }, "peony" }, { 250, 32, 8, { 150, 150, 255 }, "ring" }, { 295, 40, 9, { 255, 160, 80 }, "peony" } }, seed = 5 } },
		{ "ridge", { kind = "city", h = { 1.2, 5.5 }, n = 56, col = { 6, 6, 14 }, base = -8, seed = 3, lights = { { 255, 200, 120 }, { 255, 235, 190 }, { 140, 200, 255 } } } },
	} })
	add("christmas", 22.5, { layers = {
		G({ 6, 16, 58 }, { 36, 84, 148 }, { 6, 12, 30 }, 24),
		{ "milky", { az = 200, el = 32, tilt = 45, a = 0.08 } },
		{ "stars", { n = 160, seed = 3, gal = 0.4, bright = { 40, 255 } } },
		{ "aurora", { az = 20, span = 110, d = 6.4, a = 0.4, pal = "teal", wave = 0.8, seed = 4 } },
		{ "glow", { at = "moon", col = { 200, 220, 255 }, a = 0.22, w = 16, p = 1.2 } },
		{ "moon", { at = "moon", size = 7, phase = 0.95, col = { 238, 240, 250 } } },
		{ "shapes", { kind = "star4", list = { { 330, 36, 7, { 255, 245, 210, 1 } } }, mode = "add", seed = 3 } },
		{ "haze", { el = 1.5, h = 8, col = { 130, 170, 230 }, a = 0.45, n = 0.4 } },
		{ "ridge", { kind = "pine", h = { 2.4, 7 }, n = 32, tw = 1.3, col = { 6, 14, 34 }, base = -8, seed = 4, fog = { { 60, 100, 170 }, 0.3 }, rim = { 200, 225, 255 }, rimk = 0.6 } },
		{ "ridge", { kind = "hill", h = { 0.5, 1.6 }, n = 9, col = { 190, 210, 240 }, col2 = { 130, 160, 210 }, base = -8, seed = 6 } },
	} })

	add("frutigeraero", 13, { layers = {
		G({ 10, 130, 232 }, { 156, 240, 255 }, { 120, 200, 230 }, 20),
		{ "glow", { at = "sun", col = { 255, 255, 235 }, a = 0.9, w = 18, p = 1.2, ymin = -0.1 } },
		{ "rays", { at = "sun", col = { 255, 255, 240 }, a = 0.3, w = 50, k = 12, p = 1.6, seed = 3, ymin = 0.0 } },
		{ "cumulus", { n = 9, rh = { 5, 13 }, size = { 0.9, 1.6 }, tall = { 0.2, 0.7 }, seed = 5, lit = WHITE, shade = { 120, 185, 240 }, fog = { 170, 235, 255 }, tau = 1.8, rim = { 255, 255, 255 }, rimk = 1.2 } },
		{ "shapes", { kind = "bubble", n = 30, el = { 4, 75 }, size = { 2, 8 }, cols = { { 235, 252, 255, 0.95 } }, seed = 6 } },
		{ "shapes", { kind = "orb", list = { { "sun", 26, 10, 5.5, { 120, 255, 220, 0.5 } }, { "sun", -34, 16, 3.5, { 255, 240, 150, 0.5 } }, { "sun", 14, 26, 7, { 120, 200, 255, 0.4 } } }, mode = "add", seed = 3 } },
		{ "ridge", { kind = "hill", h = { 0.6, 3.0 }, n = 8, col = { 70, 200, 90 }, col2 = { 30, 150, 70 }, base = -8, seed = 3, fog = { { 160, 235, 255 }, 0.25 }, rim = { 220, 255, 170 }, rimk = 0.5 } },
		{ "sun", { size = 2.8, k = 50 } },
	} })
	add("vaporwave", 18.5, { layers = {
		GS({ { -90, { 90, 40, 140 } }, { -3, { 190, 90, 190 } }, { 0, { 255, 150, 210 } }, { 5, { 255, 120, 190 } }, { 14, { 200, 90, 210 } }, { 32, { 130, 70, 210 } }, { 60, { 80, 60, 190 } }, { 90, { 50, 50, 160 } } }),
		{ "stars", { n = 60, seed = 5, ymin = 0.3, bright = { 40, 200 } } },
		{ "sun", { at = { "sun", 0, 12 }, size = 22, col = { 255, 245, 120 }, col2 = { 255, 80, 190 }, k = 3.0, stripes = { n = 7 } } },
		{ "glow", { at = { "sun", 0, 12 }, col = { 255, 130, 210 }, a = 0.7, w = 22, p = 1.3 } },
		{ "cloud", { kind = "strato", cover = 0.3, scale = 1.0, lit = { 255, 180, 230 }, shade = { 150, 90, 210 }, a = 0.5, seed = 4, ymin = 0.05 } },
		{ "haze", { el = 1, h = 6, col = { 120, 240, 255 }, a = 0.4, n = 0.3 } },
		{ "ridge", { kind = "hill", h = { 0.5, 1.8 }, n = 8, col = { 40, 14, 80 }, base = -8, seed = 4, rim = { 120, 240, 255 }, rimk = 0.6 } },
		{ "shapes", { kind = "palm", list = { { 60, 7.5, 14, { 24, 8, 50, 1 } }, { 72, 5.5, 10, { 24, 8, 50, 1 } }, { 300, 7, 13, { 24, 8, 50, 1 } }, { 288, 5, 9, { 24, 8, 50, 1 } }, { 190, 6, 12, { 24, 8, 50, 1 } } }, seed = 2 } },
	} })
	add("cybercity", 21, { layers = {
		G({ 8, 6, 34 }, { 40, 24, 120 }, { 6, 4, 22 }, 22),
		{ "stars", { n = 40, seed = 5, ymin = 0.3, bright = { 40, 180 } } },
		{ "cloud", { kind = "strato", cover = 0.4, scale = 1.0, lit = { 150, 60, 200 }, shade = { 20, 12, 60 }, a = 0.6, seed = 3, ymin = 0.04 } },
		{ "haze", { el = 3, h = 9, col = { 200, 50, 220 }, a = 0.55, n = 0.4 } },
		{ "haze", { el = 1, h = 4, col = { 40, 220, 255 }, a = 0.45, n = 0.3, seed = 3 } },
		{ "ridge", { kind = "city", h = { 2, 9 }, n = 44, col = { 22, 14, 56 }, col2 = { 40, 24, 90 }, base = -8, seed = 4, fog = { { 90, 50, 180 }, 0.55 }, lights = { { 255, 80, 220 }, { 60, 230, 255 } }, lk = 1.1 } },
		{ "ridge", { kind = "city", h = { 1.4, 14 }, n = 60, col = { 4, 3, 14 }, base = -8, seed = 7, fog = { { 90, 50, 180 }, 0.15 }, lights = { { 255, 80, 220 }, { 60, 230, 255 }, { 255, 235, 150 }, { 120, 255, 170 } }, lk = 1.6, rim = { 60, 200, 255 }, rimk = 0.45 } },
	} })
	add("synthwave", 19, { layers = {
		GS({ { -90, { 70, 10, 110 } }, { -3, { 160, 30, 150 } }, { 0, { 255, 70, 150 } }, { 4, { 235, 50, 160 } }, { 12, { 170, 40, 170 } }, { 28, { 90, 20, 150 } }, { 60, { 44, 8, 100 } }, { 90, { 26, 4, 80 } } }),
		{ "stars", { n = 130, seed = 4, ymin = 0.15, bright = { 40, 220 } } },
		{ "sun", { at = { "sun", 0, 8 }, size = 20, col = { 255, 240, 90 }, col2 = { 255, 40, 150 }, k = 3.2, stripes = { n = 8 } } },
		{ "glow", { at = { "sun", 0, 8 }, col = { 255, 80, 170 }, a = 0.9, w = 24, p = 1.3 } },
		{ "haze", { el = 1, h = 6, col = { 255, 120, 220 }, a = 0.4, n = 0.2 } },
		{ "ridge", { kind = "mountain", h = { 1.6, 7 }, n = 14, col = { 24, 4, 56 }, col2 = { 12, 2, 36 }, base = -8, seed = 5, rim = { 255, 60, 200 }, rimk = 1.1 } },
	} })
	add("y2k", 14, { layers = {
		G({ 140, 180, 255 }, { 255, 192, 236 }, { 232, 205, 250 }, 26),
		{ "glow", { at = "sun", col = { 255, 250, 255 }, a = 0.6, w = 18, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 8, rh = { 5, 13 }, size = { 0.8, 1.5 }, tall = { 0.2, 0.6 }, seed = 4, lit = { 255, 252, 255 }, shade = { 160, 150, 236 }, fog = { 235, 215, 250 }, rim = { 200, 255, 255 }, rimk = 1.3, tau = 1.8 } },
		{ "shapes", { kind = "cd", n = 4, el = { 15, 50 }, size = { 9, 14 }, cols = { { 255, 255, 255, 0.95 } }, seed = 3 } },
		{ "shapes", { kind = "bubble", n = 18, el = { 6, 70 }, size = { 2, 6 }, cols = { { 255, 245, 255, 0.95 } }, seed = 5 } },
		{ "shapes", { kind = "star4", n = 34, el = { 10, 78 }, size = { 3, 8 }, cols = { { 255, 255, 255, 1 }, { 190, 245, 255, 1 }, { 255, 205, 245, 1 } }, mode = "add", seed = 8 } },
	} })
	add("bliss", 11, { layers = {
		G({ 30, 108, 232 }, { 160, 214, 255 }, { 120, 170, 210 }, 22),
		{ "glow", { at = "sun", col = { 255, 245, 220 }, a = 0.4, w = 16, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 11, rh = { 4, 15 }, size = { 0.8, 1.7 }, tall = { 0.2, 0.8 }, seed = 7, lit = WHITE, shade = { 128, 150, 205 }, fog = { 175, 218, 255 } } },
		{ "ridge", { kind = "hill", h = { 0.8, 4.0 }, n = 5, col = { 112, 190, 52 }, col2 = { 52, 130, 36 }, base = -8, seed = 2, fog = { { 190, 225, 250 }, 0.15 }, rim = { 190, 240, 100 }, rimk = 0.6 } },
		{ "sun", { size = 2.8, k = 50 } },
	} })
	add("neonrainbow", 22, { layers = {
		G({ 10, 4, 36 }, { 90, 34, 170 }, { 6, 3, 24 }, 24),
		{ "stars", { n = 90, seed = 5, bright = { 40, 220 } } },
		{ "bands", { at = { 40, -8 }, rad = 38, w = 1.7, a = 1.0, glow = 0.3 } },
		{ "bands", { at = { 40, -8 }, rad = 52, w = 1.2, a = 0.6, glow = 0.2 } },
		{ "bands", { at = { 230, -12 }, rad = 46, w = 1.4, a = 0.8, glow = 0.25, cols = { { 255, 60, 200 }, { 255, 120, 255 }, { 150, 100, 255 }, { 60, 160, 255 }, { 60, 240, 255 } } } },
		{ "haze", { el = 2, h = 8, col = { 160, 60, 230 }, a = 0.45, n = 0.4 } },
		{ "ridge", { kind = "city", h = { 1.0, 4 }, n = 56, col = { 4, 2, 12 }, base = -8, seed = 4, lights = { { 255, 80, 220 }, { 60, 230, 255 } }, lk = 1.3 } },
	} })
	add("arcade", 22, { pixel = 0.9, levels = 7, layers = {
		G({ 10, 4, 50 }, { 80, 44, 170 }, { 8, 3, 36 }, 24),
		{ "stars", { n = 90, seed = 3, bright = { 120, 255 }, sig = { 1.2, 1.8 } } },
		{ "shapes", { kind = "moon", list = { { 40, 40, 12, { 255, 245, 160, 1 } } }, seed = 3 } },
		{ "cumulus", { n = 6, rh = { 6, 14 }, size = { 0.8, 1.4 }, tall = { 0.2, 0.4 }, seed = 5, lit = { 170, 140, 255 }, shade = { 60, 40, 140 }, fog = { 110, 70, 200 }, puffs = 0.5 } },
		{ "ridge", { kind = "crystal", h = { 1.5, 7 }, n = 18, col = { 20, 10, 60 }, col2 = { 10, 5, 40 }, base = -8, seed = 4, rim = { 80, 240, 200 }, rimk = 0.8 } },
	} })
	add("tropical", 18, { layers = {
		GS({ { -90, { 90, 30, 80 } }, { -3, { 190, 70, 90 } }, { 0, { 255, 150, 70 } }, { 4, { 255, 110, 90 } }, { 12, { 235, 90, 140 } }, { 28, { 170, 70, 170 } }, { 55, { 110, 56, 160 } }, { 90, { 70, 44, 140 } } }),
		{ "glow", { at = "sun", col = { 255, 140, 60 }, a = 0.9, w = 24, p = 1.2, ymin = -0.1 } },
		{ "glow", { at = "sun", col = { 255, 210, 140 }, a = 3.0, w = 4, p = 1.5, ymin = -0.1 } },
		{ "cloud", { kind = "cirrus", cover = 0.5, scale = 0.55, lit = { 255, 170, 120 }, shade = { 170, 100, 160 }, a = 0.5, dir = 70, seed = 4 } },
		{ "cumulus", { n = 9, rh = { 6, 16 }, size = { 0.7, 1.4 }, tall = { 0.2, 0.7 }, seed = 6, lit = { 255, 170, 110 }, shade = { 120, 60, 140 }, fog = { 250, 130, 100 }, rim = { 255, 210, 150 }, rimk = 1.3 } },
		{ "sun", { size = 3.6, col = { 255, 225, 160 }, k = 45 } },
		{ "ridge", { kind = "hill", h = { 0.3, 1.2 }, n = 12, col = { 30, 12, 30 }, base = -8, seed = 3, rim = { 255, 140, 70 }, rimk = 0.5 } },
		{ "shapes", { kind = "palm", list = { { 80, 8, 15, { 20, 8, 26, 1 } }, { 68, 6, 11, { 20, 8, 26, 1 } }, { 96, 5.5, 10, { 20, 8, 26, 1 } }, { 262, 8, 14, { 20, 8, 26, 1 } }, { 275, 6, 11, { 20, 8, 26, 1 } }, { 180, 5.5, 10, { 20, 8, 26, 1 } } }, seed = 2 } },
	} })
	add("sepia", 16, { layers = {
		G({ 188, 158, 118 }, { 240, 214, 170 }, { 200, 170, 130 }, 28),
		{ "glow", { at = "sun", col = { 255, 232, 180 }, a = 0.55, w = 20, p = 1.2, ymin = -0.1 } },
		{ "rays", { at = "sun", col = { 255, 220, 160 }, a = 0.18, w = 45, k = 8, p = 1.8, seed = 5, ymin = 0.0 } },
		{ "cloud", { kind = "cirrus", cover = 0.45, scale = 0.55, lit = { 252, 232, 196 }, shade = { 200, 170, 130 }, a = 0.5, dir = 30, seed = 4 } },
		{ "cumulus", { n = 8, rh = { 5, 14 }, size = { 0.8, 1.5 }, tall = { 0.2, 0.6 }, seed = 6, lit = { 250, 232, 200 }, shade = { 150, 124, 92 }, fog = { 232, 208, 165 }, tau = 1.9 } },
		{ "sun", { size = 2.8, col = { 255, 238, 200 }, k = 35 } },
		{ "ridge", { kind = "hill", h = { 0.6, 2.6 }, n = 9, col = { 120, 92, 62 }, col2 = { 84, 62, 42 }, base = -8, seed = 3, fog = { { 225, 200, 160 }, 0.4 } } },
	} })
	add("crystal", 18, { layers = {
		G({ 80, 40, 170 }, { 120, 230, 230 }, { 70, 50, 150 }, 24),
		{ "glow", { at = "sun", col = { 255, 200, 250 }, a = 0.6, w = 20, p = 1.2, ymin = -0.1 } },
		{ "cumulus", { n = 8, rh = { 6, 14 }, size = { 0.8, 1.5 }, tall = { 0.2, 0.6 }, seed = 4, lit = { 255, 215, 250 }, shade = { 110, 90, 200 }, fog = { 170, 200, 245 }, rim = { 200, 255, 245 }, rimk = 1.2 } },
		{ "rays", { at = { 90, 55 }, col = { 255, 190, 240 }, a = 0.18, w = 60, k = 9, p = 1.5, seed = 4, ymin = 0.0 } },
		{ "shapes", { kind = "star4", n = 32, el = { 8, 78 }, size = { 2, 7 }, cols = { { 255, 255, 255, 1 }, { 190, 255, 240, 1 }, { 255, 200, 250, 1 } }, mode = "add", seed = 6 } },
		{ "ridge", { kind = "crystal", h = { 3, 12 }, n = 20, col = { 150, 110, 235 }, col2 = { 70, 220, 215 }, base = -8, seed = 4, fog = { { 140, 210, 235 }, 0.3 }, rim = { 255, 255, 255 }, rimk = 0.7 } },
		{ "ridge", { kind = "crystal", h = { 2, 7 }, n = 26, col = { 90, 60, 190 }, col2 = { 40, 150, 190 }, base = -8, seed = 8, rim = { 255, 220, 255 }, rimk = 0.8 } },
	} })

	return S
end)()
do
	local floor, asin, max, min = math.floor, math.asin, math.max, math.min
	local RAD = math.pi / 180
	local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end

	function SG.compile(spec, ctx)
		local N = ctx.N
		local env = { N = N, pxdeg = 90 / N, splats = {} }
		local sa = spec.sun or { 200, 20 }
		env.sun = ctx.sun or { SG.dirOf(sa[1], sa[2]) }
		local ma = spec.moon or { 60, 40 }
		env.moon = ctx.moon or { SG.dirOf(ma[1], ma[2]) }
		function env.addSplat(fn) env.splats[#env.splats + 1] = fn end
		local skip = ctx.skip
		local fs, far = {}, {}
		for _, L in ipairs(spec.layers) do
			local mk = LAYERS[L[1]]
			if mk and not (skip and skip[L[1]]) then
				local fn = mk(L[2] or {}, env)
				if fn then
					fs[#fs + 1] = fn
					far[#fs] = (L[2] and L[2].lens) and true or false
				end
			end
		end
		local n = #fs
		local warp = env.warp
		local function shade(x, y, z)
			local r, g, b = 0, 0, 0
			for i = 1, n do
				if warp and far[i] then
					local wx, wy, wz = warp(x, y, z)
					r, g, b = fs[i](wx, wy, wz, r, g, b)
				else
					r, g, b = fs[i](x, y, z, r, g, b)
				end
			end
			return r, g, b
		end
		if spec.pixel then
			local deg, inner, lv = spec.pixel, shade, spec.levels
			shade = function(x, y, z)
				local el = asin(y) / RAD
				local az = atan2(x, -z) / RAD
				el = (floor(el / deg) + 0.5) * deg
				az = (floor(az / deg) + 0.5) * deg
				local qx, qy, qz = SG.dirOf(az, el)
				local r, g, b = inner(qx, qy, qz)
				if lv then
					r = (floor((r ^ 0.5) * lv + 0.5) / lv) ^ 2
					g = (floor((g ^ 0.5) * lv + 0.5) / lv) ^ 2
					b = (floor((b ^ 0.5) * lv + 0.5) / lv) ^ 2
				end
				return r, g, b
			end
		end
		return {
			shade = shade,
			exposure = spec.exposure or 1,
			env = env,
			splat = function(job, f, buf)
				for i = 1, #env.splats do env.splats[i](job, f, buf) end
			end,
		}
	end

	function SG.bodies(id)
		local spec = SG.SCENES[id]
		local sun, moon = false, false
		if spec then
			for _, L in ipairs(spec.layers) do
				local k = L[1]
				if k == "sun" or k == "eclipse" then sun = true end
				if k == "moon" or k == "eclipse" then moon = true end
			end
		end
		return sun, moon
	end

	local KN = {
		stars = "星", milky = "天の川", nebula = "星雲", galaxy = "銀河", aurora = "オーロラ", moon = "月", planet = "惑星", sun = "太陽", cumulus = "雲", cloud = "雲",
		rainbow = "にじ", halo = "日がさ", rays = "光の筋", meteors = "流れ星", comet = "すい星", eclipse = "日食", lens = "ブラックホール", snell = "水面の光",
		bolt = "かみなり", fireworks = "花火", bands = "ネオンのにじ",
	}
	local RK = { hill = "丘", mountain = "山", pine = "森", forest = "森", city = "街", castle = "お城", crystal = "水晶", dunes = "砂丘", volcano = "火山", ice = "氷の山" }
	local SK = { heart = "ハート", star4 = "きらきら", bubble = "しゃぼん玉", balloon = "風船", lolli = "キャンディ", bat = "コウモリ", palm = "ヤシの木", cd = "CD", orb = "光の玉", moon = "月", star5 = "星" }
	function SG.describe(id)
		local spec = SG.SCENES[id]
		if not spec then return "" end
		local seen, out = {}, {}
		for _, L in ipairs(spec.layers) do
			local k, P = L[1], L[2] or {}
			local s
			if k == "ridge" then s = RK[P.kind or "hill"]
			elseif k == "shapes" then s = SK[P.kind or "star4"]
			else s = KN[k] end
			if s and not seen[s] and #out < 8 then
				seen[s] = true
				out[#out + 1] = s
			end
		end
		return table.concat(out, "・")
	end

	function SG.rotate(buf, N, k)
		k = k % 4
		if k == 0 then return buf end
		local cur = buf
		local rd, wr = buffer.readu32, buffer.writeu32
		for _ = 1, k do
			local out = buffer.create(N * N * 4)
			for ry = 0, N - 1 do
				for cx = 0, N - 1 do
					wr(out, (ry * N + cx) * 4, rd(cur, ((N - 1 - cx) * N + ry) * 4))
				end
			end
			cur = out
		end
		return cur
	end

	function SG.makeImage(buf, w, h)
		local okA, AssetService = pcall(function() return game:GetService("AssetService") end)
		if not okA then return nil, "AssetService がありません" end
		local okI, img = pcall(function() return AssetService:CreateEditableImage({ Size = Vector2.new(w, h) }) end)
		if not okI or img == nil then return nil, "EditableImage を作れません (ゲーム設定の「Allow Mesh / Image APIs」をオンにしてください)" end
		if buf then
			local okW, errW = pcall(function() img:WritePixelsBuffer(Vector2.new(0, 0), Vector2.new(w, h), buf) end)
			if not okW then
				pcall(function() img:Destroy() end)
				return nil, "画像への書きこみに失敗: " .. tostring(errW)
			end
		end
		return img
	end
	function SG.skyContent(img)
		local AssetService = game:GetService("AssetService")
		local okC, a, b = pcall(function() return AssetService:CreateDataModelContentAsync(Content.fromObject(img)) end)
		if not okC then return nil, "Content への変換に失敗: " .. tostring(a) end
		local content
		if typeof(b) == "Content" then content = b elseif typeof(a) == "Content" then content = a end
		if content == nil then return nil, "Content への変換の結果が空でした" end
		if typeof(a) == "EnumItem" then
			local okE, succ = pcall(function() return Enum.CreateContentResult.Success end)
			if okE and a ~= succ then return nil, "Content への変換が許可されませんでした (" .. tostring(a) .. ")" end
		end
		return content
	end

	local probed
	function SG.probe(force)
		if probed and not force then return probed end
		local out = { cube = false, live = false }
		local ok, err = pcall(function()
			local AssetService = game:GetService("AssetService")
			local img = AssetService:CreateEditableImage({ Size = Vector2.new(4, 4) })
			local okS, errS = pcall(function()
				local sky = Instance.new("Sky")
				local _ = sky.SkyboxFrontContent
				local c, why = SG.skyContent(img)       -- 画像 → Content にできるか
				if not c then
					sky:Destroy()
					error(why or "Content にできません")
				end
				local okSet, errSet = pcall(function() sky.SkyboxFrontContent = c end)   -- Sky が、その Content を受けとるか
				sky:Destroy()
				if not okSet then error(tostring(errSet)) end
			end)
			out.cube = okS
			if not okS then out.why = "この Roblox では、空の画像を Sky に入れられません (" .. tostring(errS) .. ")" end
			out.live = pcall(function()
				local l = Instance.new("ImageLabel")
				l.ImageContent = Content.fromObject(img)
				l:Destroy()
				Instance.new("BillboardGui"):Destroy()
				Instance.new("SurfaceGui"):Destroy()
			end)
			img:Destroy()
		end)
		if not ok then out.why = "EditableImage を作れません (ゲーム設定の「Allow Mesh / Image APIs」をオンにしてください)" end
		probed = out
		return out
	end
	function SG.available()
		local p = SG.probe()
		return p.cube, p.why
	end

	function SG.bake(id, opt)
		local h = { cancelled = false }
		function h.cancel() h.cancelled = true end
		task.spawn(function()
			local RunService = game:GetService("RunService")
			local result
			local imgs, limgs = {}, {}   -- 空の6面の EditableImage / 動く飾りの EditableImage
			local ok, err = pcall(function()
				local spec = SG.SCENES[id]
				if not spec then error("no scene " .. tostring(id)) end
				local N = opt.N or 512
				local report = opt.onProgress or function() end
				local function vec(v)
					if not v then return nil end
					local m = v.Magnitude
					if m < 0.001 then return nil end
					return { v.X / m, v.Y / m, v.Z / m }
				end
				local sun, moon = vec(opt.sun), vec(opt.moon)
				local useLive = opt.live and true or false
				local scene = SG.compile(spec, { N = N, sun = sun, moon = moon, skip = useLive and SG.LIVE_KINDS or nil })
				local job = SG.newJob(scene, N)
				local budget = opt.budget or 0.011
				local live
				local pend = {}
				if useLive then
					do
						live = { aurora = {}, planets = {} }
						local env = scene.env
						for _, L in ipairs(SG.liveSpecs(id)) do
							if L[1] == "aurora" then
								pend[#pend + 1] = { kind = "aurora", p = L[2], job = SG.auroraJob(L[2], { frames = opt.mobile and 3 or 4, H = opt.mobile and 160 or 224 }) }
							elseif L[1] == "planet" then
								local px = max(48, min(opt.mobile and 128 or 192, floor((L[2].size or 10) * 8 / 16 + 0.5) * 16))
								local kit = SG.planetKit(L[2], env, px)
								pend[#pend + 1] = { kind = "planet", p = L[2], kit = kit, job = kit.job }
							end
						end
					end
				end
				local wCube, wLive = 0.62, (#pend > 0) and 0.2 or 0
				while not job.done do
					if h.cancelled then return end
					job:step(budget)
					report(job:progress() * wCube, "空を描いています")
					RunService.Heartbeat:Wait()
				end
				for i, w in ipairs(pend) do
					while not w.job.done do
						if h.cancelled then return end
						w.job:step(budget)
						report(wCube + wLive * ((i - 1) + w.job:progress()) / #pend, "動く飾りの絵を作っています")
						RunService.Heartbeat:Wait()
					end
				end
				for _, w in ipairs(pend) do
					if h.cancelled then return end
					if w.kind == "aurora" then
						local j = w.job
						local A = { W = j.W, H = j.H, K = j.K, span = j.span, elLo = j.elLo, elHi = j.elHi, tnTop = j.tnTop, tnBot = j.tnBot, az = w.p.az or 0, p = w.p, contents = {}, imgs = {} }
						for k = 1, j.K do
							local img, why = SG.makeImage(j.frames[k], j.W, j.H)
							if not img then error(why) end
							limgs[#limgs + 1] = img
							A.imgs[k] = img
							A.contents[k] = Content.fromObject(img)
						end
						live.aurora[#live.aurora + 1] = A
					else
						local kit = w.kit
						local P = { kit = kit, p = w.p, dir = { kit.cx, kit.cy, kit.cz } }
						local function mk(b)
							local img, why = SG.makeImage(b.buf, b.N, b.N)
							if not img then error(why) end
							limgs[#limgs + 1] = img
							return img, Content.fromObject(img)
						end
						P.backImg, P.back = mk(kit.back)
						P.discImg, P.disc = mk(kit.disc)
						if kit.front then P.frontImg, P.front = mk(kit.front) end
						live.planets[#live.planets + 1] = P
					end
					RunService.Heartbeat:Wait()
				end
				local contents = {}
				local cubeImgs = {}
				for f = 1, 6 do
					if h.cancelled then return end
					local img, why = SG.makeImage(job.faces[f], N, N)
					if not img then error(why) end
					imgs[#imgs + 1] = img
					cubeImgs[f] = img
					local c, why2 = SG.skyContent(img)
					if not c then error(why2) end
					contents[f] = c
					report(wCube + wLive + (1 - wCube - wLive) * f / 6, "空に入れています")
					RunService.Heartbeat:Wait()
				end
				result = { ok = true, N = N, contents = contents, imgs = imgs, liveImgs = limgs, live = live, sun = sun, moon = moon, id = id, rot = { Up = 0, Dn = 0 },
					sky = SG.skyTable(job.faces, N) }
			end)
			if h.cancelled then
				for _, im in ipairs(imgs) do pcall(function() im:Destroy() end) end
				for _, im in ipairs(limgs) do pcall(function() im:Destroy() end) end
				return
			end
			if not ok then
				for _, im in ipairs(imgs) do pcall(function() im:Destroy() end) end
				for _, im in ipairs(limgs) do pcall(function() im:Destroy() end) end
				result = { ok = false, err = tostring(err) }
			end
			if opt.onDone then
				local ok2, e2 = pcall(opt.onDone, result)
				if not ok2 then warn("[PalletStudio] sky onDone " .. tostring(e2)) end
			end
		end)
		return h
	end

	local SKY_M = 24
	function SG.skyTable(faces, N)
		local tb = { M = SKY_M }
		local M = SKY_M
		for f = 1, 6 do
			local buf, t = faces[f], {}
			if buf then
				for j = 0, M - 1 do
					local py = math.floor((j + 0.5) / M * N)
					for i = 0, M - 1 do
						local px = math.floor((i + 0.5) / M * N)
						local v = buffer.readu32(buf, (py * N + px) * 4)
						local k = (j * M + i) * 3
						t[k + 1] = (v % 256) / 255
						t[k + 2] = (math.floor(v / 256) % 256) / 255
						t[k + 3] = (math.floor(v / 65536) % 256) / 255
					end
				end
			end
			tb[f] = t
		end
		return tb
	end
	function SG.skyAt(res, x, y, z)
		local tb = res and res.sky
		if not tb then return nil end
		local ax, ay, az = math.abs(x), math.abs(y), math.abs(z)
		local f
		if ay >= ax and ay >= az then f = (y > 0) and 5 or 6
		elseif ax >= az then f = (x > 0) and 2 or 4
		else f = (z < 0) and 1 or 3 end
		local u, v = SG.toFace(f, x, y, z)
		local t = tb[f]
		if not u or not t then return nil end
		local M = tb.M
		local i = math.max(0, math.min(M - 1, math.floor((u * 0.5 + 0.5) * M)))
		local j = math.max(0, math.min(M - 1, math.floor((v * 0.5 + 0.5) * M)))
		local k = (j * M + i) * 3
		return t[k + 1], t[k + 2], t[k + 3]
	end

	function SG.turnFace(res, key, k)
		local f = (key == "Up") and 5 or 6
		local img = res.imgs and res.imgs[f]
		if not img then return false end
		local N = res.N
		local okR, buf = pcall(function() return img:ReadPixelsBuffer(Vector2.new(0, 0), Vector2.new(N, N)) end)
		if not okR or buf == nil then return false end
		local nb = SG.rotate(buf, N, k)
		local okW = pcall(function() img:WritePixelsBuffer(Vector2.new(0, 0), Vector2.new(N, N), nb) end)
		if not okW then return false end
		local c = SG.skyContent(img)
		if not c then return false end
		res.contents[f] = c
		return true
	end

	function SG.destroy(res, which)
		if not res then return end
		local function kill(list)
			for _, im in ipairs(list or {}) do pcall(function() im:Destroy() end) end
		end
		if which ~= "live" then
			kill(res.imgs)
			res.imgs = nil
		end
		if which ~= "cube" then
			kill(res.liveImgs)
			res.liveImgs = nil
		end
	end

	local cache, order = {}, {}
	function SG.cacheKey(id, N, sun)
		return id .. "|" .. N .. "|" .. floor(sun.X * 100 + 0.5) .. "," .. floor(sun.Y * 100 + 0.5) .. "," .. floor(sun.Z * 100 + 0.5)
	end
	function SG.cacheGet(key) return cache[key] end
	function SG.cachePut(key, res, keep)
		if cache[key] == nil then order[#order + 1] = key end
		cache[key] = res
		keep = keep or 2
		while #order > keep do
			local old = table.remove(order, 1)
			local r = cache[old]
			cache[old] = nil
			if r and r.evict then pcall(r.evict) end
		end
	end
	function SG.cacheClear()
		for _, k in ipairs(order) do
			local r = cache[k]
			if r and r.evict then pcall(r.evict) end
		end
		cache, order = {}, {}
	end
end
	return SG
	end)()

	local SH = (function()
		local V3 = Vector3.new
		local rad, sin, cos, min = math.rad, math.sin, math.cos, math.min
		local function C(r, g, b) return Color3.fromRGB(r, g, b) end
		local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
		local function M2(a, b)
			local r = {}
			for k, v in pairs(a) do r[k] = v end
			for k, v in pairs(b) do r[k] = v end
			return r
		end
		local function LK(zen, hor, o)
			o = o or {}
			local lum = o.lum or 0.8
			local mid = zen:Lerp(hor, 0.5)
			local v = {
				ac = hor, ad = zen, dens = 0.30, off = 0.10, glare = 0, haze = 0.5,
				amb = mid:Lerp(BLACK, 1 - (0.30 + 0.45 * lum)),
				oamb = mid:Lerp(WHITE, 0.2):Lerp(BLACK, 1 - (0.35 + 0.5 * lum)),
				brm = 0.5 + 0.55 * lum, top = hor:Lerp(WHITE, 0.4),
				stars = 0, sunS = 21, moonS = 0, cc = 0.3, cd = 0.6, ccol = hor:Lerp(WHITE, 0.5),
				bi = 0.4, bs = 26, bt = 0.95, ri = 0.05, rs = 0.7,
				tint = hor:Lerp(WHITE, 0.85), sat = 0.1, con = 0.05, br = 0,
			}
			for k, x in pairs(o) do
				if k ~= "lum" then v[k] = x end
			end
			return v
		end
		local NIGHT = { lum = 0.3, amb = C(26, 28, 58), oamb = C(62, 68, 120), brm = 0.5, stars = 4500, dens = 0.16, off = 0, haze = 0.2, sunS = 0, moonS = 0, cc = 0, cd = 0.5, bi = 0.7, bs = 30, bt = 0.95, ri = 0, sat = 0.1, con = 0.06, top = C(120, 140, 225) }
		local DAY = { lum = 0.95, stars = 0, sunS = 21, moonS = 0, cc = 0.5, cd = 0.7, ccol = WHITE, bi = 0.35, bs = 24, bt = 1, ri = 0.06, rs = 0.6, sat = 0.15, con = 0.05, dens = 0.24, off = 0.15, haze = 0.4 }

		local function L(...)
			local out = {}
			local function add(x)
				if type(x[1]) == "string" then
					out[#out + 1] = x
				else
					for _, y in ipairs(x) do add(y) end
				end
			end
			for _, x in ipairs({ ... }) do add(x) end
			return out
		end
		local function STARS(n, cols, o)
			local P = { n = n, col = cols }
			if o then for k, v in pairs(o) do P[k] = v end end
			return { "stars", P }
		end
		local function RING(n, el, cols, o)
			local out = {}
			o = o or {}
			for i = 1, n do
				local az = (i - 0.5) / n * 360 + 12 * sin(i * 12.9898)
				local e = el[1] + (el[2] - el[1]) * (0.5 + 0.5 * sin(i * 78.233))
				local top = cols[((i - 1) % #cols) + 1]
				local shade = o.shade or top:Lerp(C(96, 104, 140), 0.45)
				local w = (o.w or 36) * (0.8 + 0.4 * (0.5 + 0.5 * sin(i * 3.7)))
				local h = o.h or 11
				local a = o.a or 0.8
				local n1 = o.n or 60
				local sz = o.size or { 3, 6.5 }
				out[#out + 1] = { "nebula", { az = az, el = e - h * 0.12, w = w, h = h * 0.55, n = n1 * 0.7, size = sz, col = { shade }, a = min(a + 0.04, 0.97), em = (o.em or 0.25) * 0.5, lobes = 2, jit = 20, life = 60, d = 0.987 } }
				out[#out + 1] = { "nebula", { az = az, el = e + h * 0.15, w = w * 0.88, h = h, n = n1, size = sz, col = { top }, a = a, em = o.em or 0.25, lobes = 2, jit = 20, life = 60, d = 0.985 } }
			end
			return out
		end
		local function FAINT(az, tilt, cols)
			return { "band", { az = az, tilt = tilt, width = 12, n = 300, segs = 7, col = cols or { C(190, 205, 255), C(255, 236, 205) }, a = 0.93, em = 0.7, dust = false } }
		end

		local D = {}
		local function S(def)
			def.look = LK(def.zen, def.hor, def.o)
			def.pv = { def.zen, def.zen:Lerp(def.hor, 0.55), def.hor }
			def.seed = #D + 1
			D[#D + 1] = def
		end
		local RB = { C(255, 60, 60), C(255, 160, 40), C(255, 235, 60), C(90, 220, 90), C(60, 170, 255), C(110, 90, 240), C(190, 90, 230) }
		local RBR = {}
		for i = #RB, 1, -1 do RBR[#RBR + 1] = RB[i] end
		local STAR_W = { C(190, 205, 255), WHITE, C(255, 236, 205), C(255, 215, 235) }   -- ふつうの星の色

		S { id = "galaxy", cat = 1, name = "銀河", icon = "🌌", t = 1.5, zen = C(6, 4, 34), hor = C(120, 50, 170),
			o = M2(NIGHT, { amb = C(30, 24, 62), oamb = C(70, 58, 128), stars = 5000, bi = 0.9, bs = 34, bt = 0.9, sat = 0.25, tint = C(228, 218, 255), haze = 0.4 }),
			layers = L(
				STARS(90, STAR_W, { spin = 0.5, tilt = 35, size = { 0.25, 1.0 } }),
				{ "band", { az = 30, tilt = 55, width = 17, n = 640, col = { C(150, 100, 255), C(255, 120, 200), C(100, 190, 255) }, core = { C(255, 225, 255), C(255, 190, 230) }, coreW = 38 } },
				{ "spiral", { az = 5, el = 44, r = 13.5, roll = 20, tilt = 0.58, arms = 2, segs = 6, turns = 0.85, n = 480, col = { C(140, 175, 255), C(255, 160, 215) }, core = C(255, 236, 196) } },
				{ "spiral", { az = 250, el = 24, r = 6, roll = -40, tilt = 0.42, arms = 2, segs = 4, dust = false, turns = 0.7, n = 220, col = { C(255, 190, 150), C(170, 190, 255) }, core = C(255, 222, 172) } },
				{ "nebula", { az = 205, el = 26, w = 40, h = 20, n = 190, col = { C(255, 90, 170), C(190, 90, 255) }, a = 0.86, em = 0.9, roll = 20 } },
				{ "nebula", { az = 205, el = 26, w = 12, h = 8, n = 40, lobes = 1, size = { 1, 2.4 }, col = { WHITE, C(255, 200, 235) }, a = 0.8, em = 1, roll = 20, under = false } },
				{ "nebula", { az = 300, el = 42, w = 34, h = 18, n = 170, col = { C(70, 200, 255), C(120, 120, 255) }, a = 0.86, em = 0.9, roll = -30 } },
				{ "nebula", { az = 300, el = 42, w = 10, h = 7, n = 36, lobes = 1, size = { 1, 2.2 }, col = { WHITE, C(200, 230, 255) }, a = 0.8, em = 1, roll = -30, under = false } },
				{ "streak", { every = { 6, 12 }, pool = 2, len = 12, speed = 36, big = 0.05, first = 3 } }   -- ときどき、流れ星
			) }
		S { id = "milkyway", cat = 1, name = "天の川", icon = "✨", t = 0.5, zen = C(3, 6, 30), hor = C(44, 74, 140),
			o = M2(NIGHT, { amb = C(22, 28, 56), oamb = C(56, 70, 122), stars = 5000, tint = C(220, 230, 255), bi = 0.8 }),
			layers = L(
				STARS(80, { C(190, 215, 255), WHITE, C(255, 240, 210) }, { spin = 0.4, tilt = 60, size = { 0.2, 0.75 } }),
				{ "band", { az = 100, tilt = 68, width = 15, n = 600, col = { C(205, 222, 255), C(175, 200, 255), C(255, 236, 205) }, core = { C(255, 248, 232) }, coreW = 42, a = 0.9 } },
				{ "haze", { y = 1.5, h = 5, col = { C(70, 90, 150) }, em = 0.35, a = 0.93, n = 160 } },
				{ "ridge", { kind = "pine", rows = 2, n = 32, col = { C(14, 20, 38), C(3, 6, 14) }, h = { 1.4, 3.4 }, y = -2 } }
			) }
		S { id = "nebula", cat = 1, name = "星雲", icon = "🔮", t = 2, zen = C(8, 4, 40), hor = C(150, 60, 140),
			o = M2(NIGHT, { amb = C(30, 22, 58), oamb = C(66, 52, 112), stars = 3500, sat = 0.3, tint = C(240, 220, 255), bi = 1.0 }),
			layers = L(
				STARS(90, { WHITE, C(255, 220, 240), C(210, 230, 255) }, { spin = 0.3, tilt = 20, size = { 0.25, 1.0 } }),
				{ "nebula", { az = 20, el = 26, w = 44, h = 24, n = 200, lobes = 3, col = { C(255, 80, 150), C(255, 140, 90) }, a = 0.86, em = 0.9, roll = 15 } },
				{ "nebula", { az = 20, el = 26, w = 13, h = 8, n = 40, lobes = 1, size = { 1, 2.4 }, col = { WHITE, C(255, 210, 190) }, a = 0.8, em = 1, roll = 15, under = false } },
				{ "nebula", { az = 120, el = 36, w = 44, h = 24, n = 200, lobes = 3, col = { C(40, 220, 200), C(70, 150, 255) }, a = 0.86, em = 0.9, roll = -25 } },
				{ "nebula", { az = 120, el = 36, w = 13, h = 8, n = 40, lobes = 1, size = { 1, 2.4 }, col = { WHITE, C(200, 245, 255) }, a = 0.8, em = 1, roll = -25, under = false } },
				{ "nebula", { az = 205, el = 22, w = 44, h = 24, n = 200, lobes = 3, col = { C(255, 150, 70), C(255, 90, 60) }, a = 0.86, em = 0.9, roll = 35 } },
				{ "nebula", { az = 205, el = 22, w = 16, h = 28, n = 80, size = { 1.5, 3.5 }, col = { C(14, 4, 12) }, a = 0.84, dark = true, roll = 70 } },
				{ "nebula", { az = 290, el = 44, w = 44, h = 24, n = 200, lobes = 3, col = { C(160, 100, 255), C(230, 90, 220) }, a = 0.86, em = 0.9, roll = -10 } },
				{ "nebula", { az = 290, el = 44, w = 13, h = 8, n = 40, lobes = 1, size = { 1, 2.4 }, col = { WHITE, C(240, 205, 255) }, a = 0.8, em = 1, roll = -10, under = false } },
				{ "nebula", { az = 70, el = 58, w = 36, h = 20, n = 170, lobes = 3, col = { C(80, 140, 255), C(120, 90, 255) }, a = 0.86, em = 0.9, roll = 50 } }
			) }
		S { id = "aurora", cat = 1, name = "オーロラ", icon = "💫", t = 0, zen = C(4, 14, 40), hor = C(40, 160, 130),
			o = M2(NIGHT, { amb = C(24, 34, 56), oamb = C(60, 86, 116), stars = 3500, tint = C(220, 255, 240), sat = 0.25, bi = 0.9 }),
			layers = L(
				STARS(80, { WHITE, C(210, 255, 240), C(200, 215, 255) }, { spin = 0.3, tilt = 40, size = { 0.25, 0.95 } }),
				{ "curtain", { az = 40, span = 150, n = 40, el = 22, hgt = 24, wave = 3, folds = 1.6, speed = 0.18, col = "crimson", a = 0.15, d = 0.986, pulse = 0.5, halo = false } },   -- 高いところの、うすい赤いカーテン
				{ "curtain", { az = 10, span = 120, n = 120, el = 11, hgt = 27, wave = 5, folds = 2.3, speed = 0.33, col = "green", col2 = "teal", a = 0.38, pulse = 0.85, pf = 1.7, ps = 0.8 } },
				{ "curtain", { az = 85, span = 80, n = 80, el = 15, hgt = 20, wave = 4, folds = 3, speed = 0.27, col = "violet", col2 = "crimson", a = 0.27, d = 0.985, pulse = 0.8, pf = 2.1, ps = -0.6 } },
				{ "curtain", { az = 300, span = 70, n = 70, el = 13, hgt = 18, wave = 3.5, folds = 2.6, speed = 0.3, col = "teal", col2 = "green", a = 0.27, d = 0.987, pulse = 0.8, pf = 1.9, ps = 0.7 } },
				{ "glow", { at = { 10, 12 }, w = 110, h = 20, col = C(60, 255, 160), a = 0.2 } },
				{ "glow", { at = { 85, 15 }, w = 70, h = 14, col = C(170, 110, 255), a = 0.14 } },
				{ "streak", { every = { 9, 18 }, pool = 1, len = 10, speed = 34, first = 5, train = false } },
				{ "ridge", { kind = "pine", rows = 2, n = 34, col = { C(8, 16, 22), C(1, 4, 8) }, h = { 1.4, 3.6 }, y = -2 } }
			),
			live = {
				{ key = "ac", kind = "mix", c1 = C(40, 160, 130), c2 = C(100, 90, 200), speed = 0.25 },
				{ key = "ad", kind = "mix", c1 = C(4, 14, 40), c2 = C(26, 10, 56), speed = 0.2 },
			} }
		S { id = "meteors", cat = 1, name = "流星群", icon = "🌠", t = 0, zen = C(2, 4, 24), hor = C(30, 50, 112),
			o = M2(NIGHT, { amb = C(20, 24, 52), oamb = C(52, 62, 112), stars = 5000, tint = C(215, 225, 255) }),
			layers = L(
				STARS(100, STAR_W, { spin = 0.4, tilt = 25, size = { 0.25, 1.0 } }),
				FAINT(200, 40),
				{ "orb", { at = "moon", kind = "moon", deg = 7, col = C(235, 240, 255), halo = { C(190, 205, 255), 3.6, 0.5 } } },
				{ "streak", { radiant = { 40, 56 }, every = { 0.3, 1.0 }, pool = 7, len = 14, speed = 44, big = 0.06 } },
				{ "streak", { radiant = { 40, 56 }, every = { 2.5, 5 }, pool = 2, len = 26, speed = 30, w = 0.55, col = C(255, 235, 200), first = 1, big = 0.4 } }
			) }
		S { id = "planets", cat = 1, name = "惑星", icon = "🌏", t = 23, zen = C(4, 6, 34), hor = C(50, 56, 130),
			o = M2(NIGHT, { stars = 4000, tint = C(225, 230, 255) }),
			layers = L(
				STARS(60, STAR_W, { spin = 0.25, tilt = 30 }),
				FAINT(60, 45),
				{ "orb", { at = { 140, 26 }, kind = "planet", deg = 15, col = C(226, 170, 110), bands = { C(238, 196, 140), C(208, 150, 98), C(246, 214, 168), C(190, 130, 86) }, lit = C(255, 226, 180),
					ring = { { C(250, 226, 184), C(214, 188, 150), C(236, 210, 170) }, 2.15, -17, 3, 0.26 }, halo = { C(255, 190, 120), 2.2, 0.35 }, rspin = 0.18, rn = 36 } },
				{ "orb", { at = { 250, 34 }, kind = "planet", deg = 6, col = C(70, 130, 235), bands = { C(90, 150, 245), C(60, 110, 215) }, lit = C(160, 205, 255), halo = { C(110, 170, 255), 2.4, 0.4 } } },
				{ "orb", { at = { 205, 12 }, orbit = 0.3, kind = "moon", deg = 3, col = C(220, 220, 232), halo = { C(200, 205, 230), 3, 0.3 } } },
				{ "orb", { at = { 20, 22 }, kind = "planet", deg = 5, col = C(196, 98, 62), bands = { C(210, 120, 80), C(170, 78, 50), C(224, 150, 104) }, lit = C(255, 186, 150), halo = { C(255, 140, 90), 2.2, 0.3 }, light = { 0.7, 0.4 } } },
				{ "orb", { at = { 330, 42 }, kind = "planet", deg = 10, col = C(214, 176, 136), bands = { C(236, 206, 168), C(176, 122, 88), C(248, 228, 198), C(150, 96, 72), C(226, 190, 150) }, lit = C(255, 236, 200), halo = { C(255, 210, 150), 2.0, 0.28 }, light = { -0.3, 0.7 } } },
				{ "orb", { at = { 75, 15 }, kind = "planet", deg = 7, col = C(36, 98, 214), bands = { C(46, 120, 230), C(62, 150, 110), C(236, 246, 255), C(36, 92, 200), C(90, 160, 96), C(250, 252, 255) }, lit = C(150, 205, 255), halo = { C(110, 170, 255), 2.5, 0.45 } } },
				{ "orb", { at = { 185, 54 }, kind = "planet", deg = 5, col = C(142, 96, 206), bands = { C(166, 120, 226), C(120, 76, 186) }, lit = C(210, 180, 255),
					ring = { { C(226, 206, 252), C(186, 160, 226) }, 1.95, 24, 2, 0.3 }, halo = { C(170, 130, 255), 2.3, 0.35 }, rspin = -0.22, rn = 20 } },
				{ "orb", { at = { 290, 10 }, orbit = 0.18, kind = "planet", deg = 3.4, col = C(220, 78, 36), bands = { C(255, 150, 60), C(120, 28, 20), C(255, 110, 40) }, lit = C(255, 200, 120), halo = { C(255, 120, 50), 2.6, 0.5 } } },
				{ "orb", { at = { 110, 48 }, kind = "planet", deg = 3.8, col = C(210, 230, 248), bands = { C(236, 246, 255), C(170, 204, 236) }, lit = WHITE, halo = { C(190, 225, 255), 2.2, 0.4 } } },
				{ "orb", { at = { 45, 38 }, kind = "planet", deg = 1.8, steps = 3, col = C(120, 200, 170), lit = C(200, 255, 230), halo = { C(150, 230, 200), 2.4, 0.3 } } },
				{ "orb", { at = { 232, 62 }, kind = "planet", deg = 1.4, steps = 3, col = C(240, 200, 120), lit = C(255, 240, 190), halo = { C(255, 220, 140), 2.4, 0.3 } } },
				{ "orb", { at = { 352, 18 }, kind = "planet", deg = 2.1, steps = 3, col = C(200, 120, 170), lit = C(255, 190, 230), halo = { C(240, 150, 210), 2.4, 0.3 } } }
			) }
		S { id = "eclipse", cat = 1, name = "皆既日食", icon = "🌑", t = 14.5, zen = C(14, 12, 36), hor = C(90, 70, 110),
			o = { lum = 0.45, amb = C(40, 38, 62), oamb = C(84, 80, 120), brm = 0.62, dens = 0.2, haze = 0.6, glare = 0, stars = 1750, sunS = 0, moonS = 0, cc = 0.15, cd = 0.5, ccol = C(70, 60, 90), bi = 1.3, bs = 40, bt = 0.8, ri = 0, tint = C(205, 200, 235), sat = -0.1 },
			layers = L(
				{ "orb", { at = "sun", kind = "planet", deg = 8, col = C(3, 3, 6), dark = BLACK, lit = C(10, 10, 16), halo = { C(255, 236, 205), 5, 0.8 } } },
				{ "glow", { at = "sun", w = 26, h = 26, col = C(255, 225, 190), a = 0.45 } },
				{ "haze", { y = 1, h = 7, col = { C(255, 120, 60) }, em = 0.8, a = 0.9, n = 200 } },
				STARS(24, { WHITE, C(255, 240, 220) }, { spin = 0.2 })
			) }
		S { id = "blackhole", cat = 1, name = "ブラックホール", icon = "⚫", t = 2, zen = C(2, 2, 18), hor = C(120, 50, 40),
			o = M2(NIGHT, { amb = C(28, 24, 44), oamb = C(66, 56, 92), stars = 4500, sat = 0.2, tint = C(255, 230, 220), bi = 1.2 }),
			layers = L(
				STARS(70, { WHITE, C(255, 225, 200), C(200, 215, 255) }, { spin = 0.2, tilt = 20 }),
				{ "nebula", { az = 200, el = 30, w = 50, h = 22, n = 150, col = { C(255, 110, 50), C(255, 190, 90) }, a = 0.9, em = 0.9, roll = 8 } },
				{ "orb", { at = { 200, 30 }, kind = "planet", deg = 9, col = BLACK, dark = BLACK, lit = C(8, 6, 6), flat = true, rim = { C(255, 190, 110), 0.07 },
					ring = { { C(255, 235, 190), C(255, 170, 80), C(255, 110, 50) }, 2.7, 6, 4, 0.12 }, halo = { C(255, 140, 60), 4.2, 0.6 } } }
			) }
		S { id = "redmoon", cat = 1, name = "赤い月", icon = "🌕", t = 0, zen = C(22, 4, 12), hor = C(120, 22, 32),
			o = M2(NIGHT, { amb = C(48, 24, 36), oamb = C(96, 52, 70), stars = 1500, haze = 1, glare = 0.4, tint = C(255, 215, 205), sat = 0.2, cc = 0.4, cd = 0.7, ccol = C(90, 20, 24), brm = 0.55 }),
			layers = L(
				STARS(30, { WHITE, C(255, 200, 190) }, { spin = 0.2 }),
				{ "orb", { at = { 200, 18 }, kind = "moon", deg = 12, col = C(255, 92, 62), halo = { C(255, 70, 40), 3.2, 0.55 } } },
				{ "haze", { y = 1, h = 6, col = { C(150, 24, 30) }, em = 0.5, a = 0.9, n = 180 } },
				RING(7, { 4, 22 }, { C(120, 22, 28), C(80, 16, 24) }, { a = 0.78, em = 0.3, shade = C(40, 8, 14) }),
				{ "ridge", { kind = "pine", rows = 3, n = 26, col = { C(44, 12, 18), C(6, 1, 3) }, h = { 1.5, 4 }, y = -2 } },
				{ "drift", { kind = "ash", k = 0.5 } }
			) }
		S { id = "twinmoons", cat = 1, name = "二つの月", icon = "🌓", t = 22, zen = C(8, 10, 48), hor = C(50, 70, 140),
			o = M2(NIGHT, { stars = 4000, tint = C(225, 232, 255) }),
			layers = L(
				STARS(60, STAR_W, { spin = 0.25, tilt = 30 }),
				FAINT(150, 50),
				{ "orb", { at = { 70, 38 }, kind = "moon", deg = 9, col = C(205, 225, 255), halo = { C(150, 190, 255), 3.4, 0.5 } } },
				{ "orb", { at = { 135, 22 }, kind = "moon", deg = 5.5, col = C(255, 195, 140), halo = { C(255, 170, 100), 3.4, 0.5 } } },
				RING(5, { 6, 20 }, { C(110, 130, 190) }, { a = 0.88, em = 0.3, shade = C(40, 50, 100) })
			) }
		S { id = "deepspace", cat = 1, name = "深宇宙", icon = "🔭", t = 2, zen = C(0, 0, 10), hor = C(16, 10, 44),
			o = M2(NIGHT, { amb = C(22, 22, 44), oamb = C(52, 52, 96), stars = 5000, sat = 0.2, bi = 1.0, haze = 0, dens = 0.1 }),
			layers = L(
				STARS(90, { WHITE, C(255, 210, 200), C(190, 210, 255) }, { spin = 0.2, tilt = 25, size = { 0.22, 1.0 } }),
				{ "nebula", { az = 120, el = 30, w = 46, h = 24, n = 150, lobes = 3, col = { C(110, 70, 220), C(70, 120, 255) }, a = 0.88, em = 0.9, roll = 20 } },
				{ "nebula", { az = 300, el = 40, w = 46, h = 24, n = 150, lobes = 3, col = { C(220, 70, 130), C(255, 140, 90) }, a = 0.88, em = 0.9, roll = -30 } },
				{ "nebula", { az = 30, el = 20, w = 16, h = 6, n = 110, size = { 1.2, 2.6 }, col = { C(255, 235, 200), C(150, 170, 255) }, a = 0.82, em = 1, roll = 28, lobes = 2 } },
				{ "orb", { at = { 215, 34 }, kind = "planet", deg = 5, col = C(235, 200, 170), lit = C(255, 235, 210), ring = { C(255, 220, 190), 2.3, -24, 2, 0.24 }, halo = { C(255, 190, 150), 3, 0.4 } } }
			) }

		S { id = "goldensunset", cat = 2, name = "黄金の夕焼け", icon = "🌇", t = 18.2, zen = C(70, 56, 130), hor = C(255, 150, 60),
			o = M2(DAY, { lum = 0.7, dens = 0.3, off = 0.1, glare = 1.4, haze = 2.2, sunS = 44, cc = 0.6, cd = 0.75, ccol = C(255, 170, 110), bi = 1.0, bs = 40, bt = 0.8, ri = 0.35, rs = 0.95,
				tint = C(255, 230, 208), sat = 0.3, con = 0.08, amb = C(98, 76, 98), oamb = C(170, 122, 120), brm = 0.85, top = C(255, 190, 120) }),
			layers = L(
				{ "glow", { at = "sun", w = 70, h = 70, col = C(255, 190, 100), a = 0.55 } },
				{ "glow", { at = "sun", w = 150, h = 22, col = C(255, 150, 80), a = 0.4 } },
				RING(10, { 5, 26 }, { C(255, 190, 120), C(255, 140, 100), C(255, 214, 160) }, { a = 0.8, em = 0.55, shade = C(150, 70, 90) }),
				{ "haze", { y = 1, h = 5, col = { C(255, 150, 80) }, em = 0.6, a = 0.92 } },
				{ "ridge", { kind = "hill", rows = 3, n = 16, col = { C(130, 66, 82), C(26, 12, 22) }, h = { 1.4, 4 }, y = -2 } }
			) }
		S { id = "sunrise", cat = 2, name = "朝焼けの山", icon = "🌄", t = 5.8, zen = C(80, 90, 170), hor = C(255, 170, 130),
			o = M2(DAY, { lum = 0.7, dens = 0.26, glare = 1, haze = 1.6, sunS = 36, cc = 0.5, ccol = C(255, 196, 176), ri = 0.25, rs = 0.9, tint = C(255, 236, 228), sat = 0.25, amb = C(88, 78, 108), oamb = C(150, 124, 146), brm = 0.8, top = C(255, 190, 150) }),
			layers = L(
				{ "glow", { at = "sun", w = 60, h = 60, col = C(255, 200, 160), a = 0.5 } },
				RING(8, { 4, 20 }, { C(255, 200, 180), C(255, 226, 210), C(250, 170, 180) }, { a = 0.82, em = 0.5, shade = C(150, 110, 150) }),
				{ "ridge", { kind = "peak", rows = 3, n = 18, col = { C(150, 130, 190), C(40, 36, 80) }, h = { 3, 8 }, y = -3, cap = { C(255, 232, 232), false } } },
				{ "haze", { y = 1, h = 6, col = { C(255, 205, 190) }, em = 0.5, a = 0.9 } },
				{ "drift", { kind = "mist", k = 1.2 } }
			) }
		S { id = "rainbow", cat = 2, name = "虹の空", icon = "🌈", t = 13, zen = C(40, 120, 235), hor = C(190, 228, 255),
			o = M2(DAY, { lum = 1, dens = 0.22, cc = 0.55, cd = 0.8, sat = 0.3, tint = C(250, 252, 255), bi = 0.4 }),
			layers = L(
				{ "arc", { at = { 200 }, R = 42, s = 0.9, a = 0.42, bw = 1.9, y = -2 } },
				{ "arc", { at = { 200 }, R = 52, s = 0.9, a = 0.16, bw = 1.9, bands = RBR, y = -2 } },
				RING(9, { 6, 28 }, { WHITE, C(244, 249, 255) }, { a = 0.78, em = 0.18, shade = C(150, 168, 205), h = 13 }),
				{ "glow", { at = "sun", w = 50, h = 50, col = C(255, 250, 225), a = 0.4 } },
				{ "ridge", { kind = "hill", rows = 2, n = 14, col = { C(110, 190, 120), C(40, 130, 70) }, h = { 1.2, 3.2 }, y = -2 } }
			) }
		S { id = "storm", cat = 2, name = "雷雨", icon = "⚡", t = 15, zen = C(26, 30, 44), hor = C(88, 94, 108),
			o = { lum = 0.5, amb = C(58, 62, 78), oamb = C(98, 104, 122), brm = 0.62, dens = 0.34, off = 0.1, haze = 1.6, glare = 0, sunS = 0, moonS = 0, stars = 0, cc = 0.95, cd = 1, ccol = C(66, 70, 84), bi = 0.6, bt = 0.95, ri = 0, tint = C(214, 220, 236), sat = -0.3, con = 0.15, br = -0.02, top = C(160, 170, 200) },
			layers = L(
				RING(11, { 6, 48 }, { C(70, 74, 88), C(96, 100, 114), C(56, 60, 74) }, { a = 0.7, em = 0.04, shade = C(24, 26, 36), n = 70, h = 14, w = 42 }),
				{ "flash", { every = { 4, 10 }, k = 1 } },
				{ "drift", { kind = "rain", k = 1.3, area = 100 } },
				{ "drift", { kind = "mist", k = 1, col = { C(150, 158, 172) } } },
				{ "ridge", { kind = "hill", rows = 2, n = 14, col = { C(60, 66, 72), C(22, 26, 30) }, h = { 1, 3 }, y = -2 } }
			) }
		S { id = "blizzard", cat = 2, name = "吹雪", icon = "⛄", t = 10, zen = C(150, 165, 188), hor = C(228, 235, 244),
			o = M2(DAY, { lum = 0.85, dens = 0.42, haze = 2.4, cc = 0.9, cd = 0.9, sunS = 10, bi = 0.7, sat = -0.25, tint = C(235, 243, 255), ri = 0 }),
			layers = L(
				RING(9, { 6, 42 }, { C(235, 240, 248), C(205, 214, 226) }, { a = 0.8, em = 0.3, shade = C(150, 162, 182) }),
				{ "haze", { y = 3, h = 12, col = { C(235, 242, 250) }, em = 0.35, a = 0.88 } },
				{ "drift", { kind = "snow", k = 2.4, area = 120 } },
				{ "drift", { kind = "mist", k = 1.6, col = { WHITE } } },
				{ "drift", { kind = "sparkle", k = 0.4 } }
			) }
		S { id = "sakura", cat = 2, name = "桜吹雪", icon = "🌸", t = 16, soft = true, zen = C(246, 126, 184), hor = C(255, 214, 230),
			o = M2(DAY, { lum = 0.85, dens = 0.46, off = 0.08, haze = 2.4, cc = 0.6, cd = 0.8, ccol = C(255, 214, 232), sat = 0.32, tint = C(255, 216, 236), glare = 0.3, bi = 0.55,
				ac = C(255, 196, 222), ad = C(255, 118, 178), top = C(255, 200, 226), amb = C(150, 100, 126), oamb = C(238, 172, 204), brm = 0.9 }),
			layers = L(
				{ "haze", { y = 2, h = 18, col = { C(255, 182, 214) }, em = 0.4, a = 0.5 } },
				{ "drift", { kind = "petals", k = 1.3, area = 100 } },
				{ "drift", { kind = "sparkle", k = 0.6, col = { C(255, 200, 225), C(255, 240, 245) } } },
				RING(10, { 5, 34 }, { C(255, 190, 216), C(255, 226, 238), C(250, 164, 198) }, { a = 0.62, em = 0.45, shade = C(214, 118, 166), h = 14, w = 44 }),
				{ "glow", { at = "sun", w = 70, h = 70, col = C(255, 214, 232), a = 0.4 } },
				{ "ridge", { kind = "hill", rows = 3, n = 16, col = { C(236, 178, 204), C(172, 108, 140) }, h = { 1.2, 3.4 }, y = -2 } }
			) }
		S { id = "autumn", cat = 2, name = "紅葉の夕暮れ", icon = "🍁", t = 17.3, soft = true, zen = C(118, 52, 96), hor = C(255, 140, 50),
			o = M2(DAY, { lum = 0.62, dens = 0.48, off = 0.06, haze = 2.6, glare = 1.0, sunS = 32, cc = 0.6, ccol = C(255, 172, 100), tint = C(255, 206, 148), sat = 0.42, con = 0.1,
				ac = C(255, 138, 48), ad = C(190, 58, 58), top = C(255, 170, 90), amb = C(96, 60, 60), oamb = C(184, 112, 90), brm = 0.8 }),
			layers = L(
				{ "haze", { y = 2, h = 18, col = { C(255, 150, 70) }, em = 0.45, a = 0.5 } },
				{ "drift", { kind = "leaves", k = 1.2, area = 100 } },
				{ "glow", { at = "sun", w = 80, h = 80, col = C(255, 176, 90), a = 0.55 } },
				RING(10, { 4, 30 }, { C(255, 176, 96), C(232, 112, 66), C(255, 208, 136) }, { a = 0.64, em = 0.55, shade = C(130, 52, 56), h = 14, w = 44 }),
				{ "ridge", { kind = "pine", rows = 3, n = 28, col = { C(150, 80, 44), C(46, 22, 16) }, h = { 1.4, 3.8 }, y = -2 } },
				{ "drift", { kind = "dust", k = 0.7, col = { C(255, 210, 150) } } }
			) }
		S { id = "summer", cat = 2, name = "夏の青空", icon = "🌻", t = 12, zen = C(0, 84, 232), hor = C(118, 200, 255),
			o = M2(DAY, { lum = 1, dens = 0.18, off = 0.12, haze = 0.4, glare = 0.8, sunS = 28, cc = 0.75, cd = 0.9, ccol = WHITE, sat = 0.5, con = 0.1, tint = C(255, 247, 220), bi = 0.5,
				ac = C(108, 188, 255), ad = C(0, 88, 235), top = C(255, 244, 212), amb = C(110, 140, 190), oamb = C(190, 214, 245), brm = 1.15 }),
			layers = L(
				RING(10, { 3, 46 }, { WHITE, C(246, 250, 255), C(255, 252, 244) }, { a = 0.62, em = 0.22, shade = C(140, 170, 214), h = 22, w = 48, n = 76 }),
				{ "glow", { at = "sun", w = 80, h = 80, col = C(255, 246, 200), a = 0.55 } },
				{ "drift", { kind = "sparkle", k = 0.5, col = { C(255, 252, 220), WHITE } } },
				{ "ridge", { kind = "dune", rows = 2, n = 14, col = { C(246, 220, 140), C(214, 176, 84) }, h = { 0.9, 2.2 }, y = -2 } }
			) }
		S { id = "winter", cat = 2, name = "冬の雪空", icon = "❄️", t = 9.5, zen = C(96, 124, 176), hor = C(220, 232, 248),
			o = M2(DAY, { lum = 0.8, dens = 0.5, off = 0.05, haze = 3.0, glare = 0.05, sunS = 12, cc = 0.9, cd = 1, ccol = C(222, 232, 246), sat = -0.35, con = 0.06, tint = C(212, 230, 255), bi = 0.55, ri = 0,
				ac = C(208, 222, 244), ad = C(118, 148, 200), top = C(210, 226, 250), amb = C(120, 136, 164), oamb = C(176, 194, 224), brm = 0.85 }),
			layers = L(
				{ "haze", { y = 2, h = 20, col = { C(226, 238, 252) }, em = 0.4, a = 0.5 } },
				RING(10, { 4, 38 }, { C(232, 238, 248), C(206, 218, 236), C(242, 246, 252) }, { a = 0.66, em = 0.25, shade = C(140, 158, 190), h = 18, w = 46 }),
				{ "drift", { kind = "snow", k = 1.5, area = 100 } },
				{ "drift", { kind = "sparkle", k = 0.5, col = { C(235, 245, 255), WHITE } } },
				{ "glow", { at = "sun", w = 50, h = 50, col = C(240, 246, 255), a = 0.3 } },
				{ "ridge", { kind = "peak", rows = 3, n = 18, col = { C(214, 228, 248), C(112, 140, 188) }, h = { 1.8, 4.6 }, y = -2, cap = { WHITE, false } } }
			) }
		S { id = "sandstorm", cat = 2, name = "砂嵐", icon = "🌵", t = 14, zen = C(196, 146, 86), hor = C(238, 196, 128),
			o = M2(DAY, { lum = 0.7, dens = 0.4, haze = 3, glare = 0.4, sunS = 24, cc = 0.6, cd = 0.8, ccol = C(230, 180, 120), tint = C(255, 230, 190), con = 0.1, sat = 0.1, ri = 0.1 }),
			layers = L(
				RING(10, { 4, 36 }, { C(226, 176, 112), C(240, 200, 140), C(200, 150, 92) }, { a = 0.78, em = 0.2, shade = C(150, 100, 60), w = 46, h = 14 }),
				{ "haze", { y = 2, h = 9, col = { C(226, 186, 130) }, em = 0.3, a = 0.88 } },
				{ "drift", { kind = "dust", k = 3, area = 110 } },
				{ "drift", { kind = "mist", k = 1.5, col = { C(226, 190, 140) } } },
				{ "glow", { at = "sun", w = 40, h = 40, col = C(255, 225, 170), a = 0.5 } },
				{ "ridge", { kind = "dune", rows = 3, n = 12, col = { C(205, 150, 88), C(150, 98, 52) }, h = { 0.8, 2.4 }, y = -2 } }
			) }
		S { id = "foggyforest", cat = 2, name = "霧の森", icon = "🌲", t = 7, zen = C(100, 130, 120), hor = C(190, 210, 200),
			o = M2(DAY, { lum = 0.65, dens = 0.4, haze = 2.5, sunS = 14, cc = 0.7, ccol = C(200, 214, 208), sat = -0.05, tint = C(235, 248, 240), ri = 0.1 }),
			layers = L(
				{ "ridge", { kind = "pine", rows = 3, n = 28, col = { C(150, 176, 166), C(50, 72, 62) }, h = { 1.6, 4.4 }, y = -2 } },
				{ "haze", { y = 2, h = 8, col = { C(214, 228, 220) }, em = 0.3, a = 0.9, n = 200 } },
				{ "drift", { kind = "mist", k = 2 } },
				{ "drift", { kind = "fireflies", k = 0.5 } }
			) }
		S { id = "underwater", cat = 2, name = "海の中", icon = "🌊", t = 12, zen = C(0, 70, 130), hor = C(60, 200, 210),
			o = M2(DAY, { lum = 0.7, dens = 0.42, haze = 2, glare = 0.5, sunS = 0, cc = 0, bi = 0.8, tint = C(205, 245, 255), sat = 0.2 }),
			layers = L(
				{ "glow", { at = { 0, 80 }, w = 70, h = 70, col = C(200, 255, 255), a = 0.5 } },
				RING(8, { 8, 44 }, { C(40, 170, 190), C(20, 120, 170) }, { a = 0.84, em = 0.4, shade = C(6, 50, 90) }),
				{ "drift", { kind = "bubbles", k = 2 } },
				{ "drift", { kind = "dust", k = 1.2, col = { C(170, 240, 230) } } }
			) }
		S { id = "volcano", cat = 2, name = "火山", icon = "🌋", t = 19.5, zen = C(40, 8, 10), hor = C(230, 70, 20),
			o = { lum = 0.45, amb = C(64, 32, 30), oamb = C(120, 70, 60), brm = 0.62, dens = 0.3, off = 0.1, glare = 0.8, haze = 2, sunS = 0, moonS = 0, stars = 0, cc = 0.8, cd = 0.9, ccol = C(120, 40, 30), sat = 0.3, bi = 1.2, bs = 34, bt = 0.85, ri = 0, tint = C(255, 215, 195), top = C(255, 160, 100) },
			layers = L(
				RING(10, { 8, 44 }, { C(90, 40, 36), C(150, 60, 40), C(60, 30, 30) }, { a = 0.72, em = 0.15, shade = C(24, 10, 12), w = 44 }),
				{ "glow", { at = { 200, 14 }, w = 60, h = 36, col = C(255, 100, 30), a = 0.6 } },
				{ "ridge", { kind = "peak", rows = 2, n = 16, col = { C(44, 18, 16), C(10, 4, 4) }, h = { 3, 8 }, y = -3, cap = { C(255, 110, 30), true } } },
				{ "drift", { kind = "embers", k = 2 } },
				{ "drift", { kind = "ash", k = 1 } },
				{ "flash", { every = { 9, 18 }, k = 0.5, col = C(255, 190, 130) } }
			) }
		S { id = "firefly", cat = 2, name = "ホタルの森", icon = "🍃", t = 22, zen = C(4, 16, 26), hor = C(20, 60, 60),
			o = M2(NIGHT, { amb = C(24, 38, 46), oamb = C(56, 84, 96), stars = 3000, tint = C(220, 255, 240), sat = 0.15 }),
			layers = L(
				STARS(40, { WHITE, C(210, 255, 230), C(200, 235, 255) }, { spin = 0.2 }),
				FAINT(250, 55, { C(190, 230, 235), C(235, 245, 225) }),
				{ "orb", { at = "moon", kind = "moon", deg = 8, col = C(230, 255, 240), halo = { C(190, 255, 220), 3.6, 0.5 } } },
				{ "ridge", { kind = "pine", rows = 3, n = 26, col = { C(20, 52, 54), C(2, 8, 10) }, h = { 1.6, 4.2 }, y = -2 } },
				{ "drift", { kind = "fireflies", k = 3, area = 120 } },
				{ "drift", { kind = "mist", k = 1, col = { C(160, 200, 190) } } },
				{ "drift", { kind = "spores", k = 1 } }
			) }
		S { id = "icepeaks", cat = 2, name = "氷の世界", icon = "💎", t = 10, zen = C(96, 186, 255), hor = C(222, 248, 255),
			o = M2(DAY, { lum = 0.9, dens = 0.24, haze = 0.8, sunS = 16, cc = 0.3, ccol = C(235, 248, 255), sat = 0.3, tint = C(225, 245, 255), bi = 0.9 }),
			layers = L(
				{ "ridge", { kind = "peak", rows = 3, n = 18, col = { C(176, 224, 252), C(80, 140, 200) }, h = { 3.5, 9 }, y = -3, cap = { WHITE, false } } },
				{ "curtain", { az = 40, span = 90, n = 56, el = 24, hgt = 20, a = 0.18, col = "ice", wave = 4 } },
				RING(6, { 12, 34 }, { WHITE }, { a = 0.88, em = 0.3, shade = C(170, 200, 235) }),
				{ "glow", { at = "sun", w = 40, h = 40, col = C(230, 250, 255), a = 0.4 } },
				{ "drift", { kind = "sparkle", k = 2, col = { WHITE, C(200, 240, 255) } } }
			) }

		S { id = "candy", cat = 3, name = "キャンディ王国", icon = "🍭", t = 14, zen = C(255, 150, 210), hor = C(150, 225, 255),
			o = M2(DAY, { lum = 0.9, dens = 0.26, haze = 0.6, cc = 0.7, cd = 0.8, ccol = C(255, 200, 230), sat = 0.35, con = 0, bi = 0.7, tint = C(255, 235, 245), glare = 0.3 }),
			layers = L(
				RING(9, { 6, 30 }, { C(255, 195, 228), C(195, 228, 255), C(255, 238, 205) }, { a = 0.78, em = 0.45, shade = C(235, 150, 200) }),
				{ "arc", { at = { 20 }, R = 38, s = 0.85, a = 0.32, bw = 1.8, y = -2 } },
				{ "ridge", { kind = "castle", at = 200, col = { C(255, 150, 190), C(255, 236, 246) }, h = { 2, 6 }, y = -2.5, scale = 1.4, glow = { C(255, 230, 120), C(255, 255, 200) } } },
				{ "ridge", { kind = "hill", rows = 2, n = 14, col = { C(255, 190, 215), C(170, 240, 210) }, h = { 1, 3 }, y = -2 } },
				{ "drift", { kind = "confetti", k = 1 } },
				{ "drift", { kind = "sparkle", k = 0.8 } }
			) }
		S { id = "magiccastle", cat = 3, name = "魔法の城", icon = "🏰", t = 20, zen = C(40, 20, 100), hor = C(200, 110, 200),
			o = M2(NIGHT, { lum = 0.55, amb = C(52, 40, 96), oamb = C(104, 86, 160), brm = 0.7, stars = 2500, sat = 0.3, bi = 1.0, tint = C(240, 225, 255), haze = 0.8 }),
			layers = L(
				STARS(50, { WHITE, C(255, 220, 255), C(210, 225, 255) }, { spin = 0.3 }),
				{ "nebula", { az = 300, el = 36, w = 40, h = 20, n = 120, col = { C(160, 100, 255), C(255, 120, 220) }, a = 0.88, em = 0.8, roll = 20 } },
				{ "orb", { at = { 60, 40 }, kind = "moon", deg = 9, col = C(255, 245, 225), halo = { C(255, 225, 190), 3.4, 0.5 } } },
				{ "ridge", { kind = "castle", at = 200, col = { C(34, 22, 78), C(54, 34, 104) }, h = { 3, 8 }, y = -2.5, scale = 1.5, glow = { C(255, 230, 140), C(255, 200, 255) } } },
				{ "ridge", { kind = "hill", rows = 2, n = 14, col = { C(46, 32, 90), C(14, 10, 38) }, h = { 1, 3 }, y = -2 } },
				{ "drift", { kind = "sparkle", k = 1.5 } }
			) }
		S { id = "toybox", cat = 3, name = "おもちゃ箱の空", icon = "🎈", t = 13, zen = C(70, 150, 255), hor = C(200, 235, 255),
			o = M2(DAY, { lum = 1, dens = 0.22, cc = 0.6, sat = 0.4, con = 0.08, tint = C(255, 252, 255), bi = 0.5 }),
			layers = L(
				{ "orb", { at = { 20, 24 }, kind = "planet", steps = 4, deg = 3.6, col = C(255, 70, 80), bob = 1.2, orbit = 0.4, ph = 0 } },
				{ "orb", { at = { 75, 38 }, kind = "planet", steps = 4, deg = 4.2, col = C(255, 210, 50), bob = 1.4, orbit = 0.3, ph = 1 } },
				{ "orb", { at = { 130, 26 }, kind = "planet", steps = 4, deg = 3.4, col = C(60, 150, 255), bob = 1.2, orbit = 0.5, ph = 2 } },
				{ "orb", { at = { 190, 42 }, kind = "planet", steps = 4, deg = 4, col = C(80, 210, 110), bob = 1.4, orbit = 0.35, ph = 3 } },
				{ "orb", { at = { 250, 28 }, kind = "planet", steps = 4, deg = 3.8, col = C(255, 130, 200), bob = 1.2, orbit = 0.45, ph = 4 } },
				{ "orb", { at = { 310, 36 }, kind = "planet", steps = 4, deg = 3.2, col = C(255, 150, 50), bob = 1.2, orbit = 0.3, ph = 5 } },
				{ "arc", { at = { 330 }, R = 40, s = 0.85, a = 0.35, bw = 1.9, y = -2 } },
				RING(8, { 6, 30 }, { WHITE, C(240, 248, 255) }, { a = 0.8, em = 0.2, shade = C(150, 170, 215) }),
				{ "drift", { kind = "confetti", k = 2 } }
			) }
		S { id = "heaven", cat = 3, name = "天国", icon = "😇", t = 12.5, zen = C(255, 240, 200), hor = C(255, 255, 255),
			o = M2(DAY, { lum = 1, glare = 0.6, haze = 1.2, sunS = 30, cc = 0.7, bi = 1.3, bs = 40, bt = 0.7, ri = 0.35, rs = 0.9, sat = 0, tint = C(255, 250, 235), con = -0.02, br = 0.04, dens = 0.24 }),
			layers = L(
				{ "glow", { at = "sun", w = 90, h = 90, col = C(255, 245, 215), a = 0.55 } },
				RING(9, { 4, 22 }, { WHITE, C(255, 250, 238) }, { a = 0.76, em = 0.45, shade = C(235, 215, 170) }),
				{ "drift", { kind = "sparkle", k = 1.5, col = { C(255, 245, 200), WHITE } } }
			) }
		S { id = "hearts", cat = 3, name = "ハートの空", icon = "💖", t = 17.5, zen = C(255, 120, 170), hor = C(255, 200, 200),
			o = M2(DAY, { lum = 0.85, dens = 0.26, haze = 0.8, glare = 0.4, cc = 0.55, ccol = C(255, 210, 220), sat = 0.35, tint = C(255, 232, 238), bi = 0.9 }),
			layers = L(
				{ "orb", { at = { 30, 28 }, kind = "heart", deg = 2.8, col = C(255, 70, 130), halo = { C(255, 120, 170), 4, 0.5 }, bob = 1.4, orbit = 0.3, ph = 0 } },
				{ "orb", { at = { 100, 40 }, kind = "heart", deg = 2.2, col = C(255, 100, 160), halo = { C(255, 140, 190), 4, 0.5 }, bob = 1.6, orbit = 0.25, ph = 1.5 } },
				{ "orb", { at = { 170, 24 }, kind = "heart", deg = 3.2, col = C(250, 60, 110), halo = { C(255, 120, 160), 4, 0.5 }, bob = 1.4, orbit = 0.3, ph = 3 } },
				{ "orb", { at = { 240, 36 }, kind = "heart", deg = 2.4, col = C(255, 110, 170), halo = { C(255, 150, 200), 4, 0.5 }, bob = 1.5, orbit = 0.28, ph = 4.5 } },
				{ "orb", { at = { 300, 30 }, kind = "heart", deg = 2.6, col = C(255, 80, 140), halo = { C(255, 130, 175), 4, 0.5 }, bob = 1.4, orbit = 0.3, ph = 2 } },
				RING(9, { 6, 32 }, { C(255, 175, 205), C(255, 208, 218), C(250, 145, 185) }, { a = 0.8, em = 0.5, shade = C(210, 100, 150) }),
				{ "glow", { at = "sun", w = 70, h = 70, col = C(255, 190, 215), a = 0.45 } },
				{ "drift", { kind = "bokeh", k = 1.5 } },
				{ "drift", { kind = "sparkle", k = 1, col = { C(255, 210, 225), WHITE } } }
			) }
		S { id = "fireworks", cat = 3, name = "花火大会", icon = "🎆", t = 20, zen = C(6, 6, 30), hor = C(60, 40, 100),
			o = M2(NIGHT, { stars = 1500, amb = C(32, 30, 60), oamb = C(70, 68, 116), bi = 1.2, haze = 0.6 }),
			layers = L(
				{ "fire", { every = { 0.6, 1.4 }, shells = 4, r = 8 } },
				STARS(30, { WHITE, C(255, 235, 200) }, { spin = 0.2 }),
				{ "haze", { y = 1, h = 5, col = { C(90, 70, 140) }, em = 0.4, a = 0.9 } },
				{ "ridge", { kind = "city", rows = 2, n = 40, col = { C(30, 24, 64), C(4, 3, 12) }, h = { 0.8, 3 }, y = -2, glow = { C(255, 220, 140), C(255, 190, 120) } } },
				{ "drift", { kind = "dust", k = 0.5, col = { C(180, 170, 210) } } }
			) }
		S { id = "christmas", cat = 3, name = "雪の夜", icon = "🎄", t = 22.5, zen = C(6, 16, 60), hor = C(40, 90, 150),
			o = M2(NIGHT, { amb = C(34, 44, 76), oamb = C(76, 92, 140), stars = 3500, tint = C(225, 238, 255), bi = 0.9 }),
			layers = L(
				STARS(50, { WHITE, C(255, 245, 200), C(200, 225, 255) }, { spin = 0.3 }),
				{ "orb", { at = { 80, 40 }, kind = "moon", deg = 8, col = C(240, 248, 255), halo = { C(200, 225, 255), 3.4, 0.5 } } },
				{ "orb", { at = { 250, 60 }, kind = "star", deg = 3, col = C(255, 244, 214), halo = { C(255, 232, 180), 7, 0.55 } } },
				{ "ridge", { kind = "pine", rows = 3, n = 28, col = { C(34, 76, 70), C(4, 22, 20) }, h = { 1.6, 4.4 }, y = -2 } },
				{ "drift", { kind = "snow", k = 1.2 } }
			) }

		S { id = "frutigeraero", cat = 4, name = "フルティガーエアロ", icon = "💧", t = 13, zen = C(10, 130, 230), hor = C(150, 240, 255),
			o = M2(DAY, { lum = 1, dens = 0.22, off = 0.15, glare = 0.5, haze = 0.5, sunS = 24, cc = 0.55, cd = 0.8, bi = 1.1, bs = 36, bt = 0.8, ri = 0.25, rs = 0.9, sat = 0.45, con = 0.1, br = 0.02, tint = C(235, 252, 255) }),
			layers = L(
				{ "orb", { at = { 40, 30 }, kind = "bubble", deg = 4.6, col = C(150, 235, 255), bob = 1.5, ph = 0 } },
				{ "orb", { at = { 130, 42 }, kind = "bubble", deg = 6, col = C(170, 250, 235), bob = 2, ph = 1.5 } },
				{ "orb", { at = { 215, 26 }, kind = "bubble", deg = 3.6, col = C(160, 215, 255), bob = 1.3, ph = 3 } },
				{ "orb", { at = { 300, 36 }, kind = "bubble", deg = 5.2, col = C(150, 255, 220), bob = 1.8, ph = 4.5 } },
				RING(7, { 8, 32 }, { WHITE, C(240, 252, 255) }, { a = 0.78, em = 0.25, shade = C(140, 190, 230) }),
				{ "ridge", { kind = "hill", rows = 3, n = 12, col = { C(150, 230, 100), C(30, 150, 50) }, h = { 1.4, 4 }, y = -2 } },
				{ "drift", { kind = "bubbles", k = 2.5, area = 100 } },
				{ "drift", { kind = "sparkle", k = 1 } }
			) }
		S { id = "cybercity", cat = 4, name = "サイバーシティ", icon = "🌃", t = 21, zen = C(10, 6, 40), hor = C(30, 20, 110),
			o = M2(NIGHT, { lum = 0.4, amb = C(36, 28, 76), oamb = C(80, 66, 140), stars = 500, bi = 1.6, bs = 40, bt = 0.7, sat = 0.5, tint = C(230, 215, 255), haze = 1.4, top = C(150, 120, 255) }),
			layers = L(
				{ "orb", { at = { 300, 34 }, kind = "planet", deg = 10, col = C(130, 90, 220), bands = { C(150, 110, 240), C(110, 70, 200), C(170, 130, 250) }, ring = { C(240, 200, 255), 2, -20, 3, 0.26 }, halo = { C(180, 130, 255), 2.4, 0.45 } } },
				RING(7, { 4, 18 }, { C(255, 70, 190), C(60, 220, 255) }, { a = 0.84, em = 0.7, shade = C(60, 20, 110) }),
				{ "glow", { at = { 0, 6 }, w = 140, h = 14, col = C(255, 60, 190), a = 0.3 } },
				{ "ridge", { kind = "city", rows = 3, n = 40, col = { C(40, 30, 96), C(2, 2, 10) }, h = { 1.6, 6 }, y = -2, glow = { C(80, 240, 255), C(255, 80, 200), C(255, 230, 120) } } },
				{ "drift", { kind = "rain", k = 1, col = { C(120, 220, 255) } } }
			) }
		S { id = "synthwave", cat = 4, name = "シンセウェーブ", icon = "🎸", t = 19, zen = C(30, 0, 80), hor = C(255, 60, 140),
			o = M2(DAY, { lum = 0.55, dens = 0.2, haze = 1.8, glare = 1.2, sunS = 0, stars = 3000, cc = 0.2, ccol = C(255, 120, 190), sat = 0.5, bi = 1.6, bs = 40, bt = 0.75, tint = C(255, 215, 240), amb = C(60, 30, 100), oamb = C(120, 70, 150), brm = 0.7 }),
			layers = L(
				{ "orb", { at = { 0, 12 }, kind = "planet", flat = true, deg = 17, col = C(255, 150, 90), vgrad = { C(255, 60, 150), C(255, 130, 100), C(255, 214, 80) }, halo = { C(255, 70, 150), 2.4, 0.5 } } },
				{ "bars", { at = { 0, 12 }, deg = 17, n = 7, col = C(90, 10, 100) } },
				STARS(60, { WHITE, C(255, 180, 230), C(160, 220, 255) }, { spin = 0.25 }),
				RING(6, { 4, 16 }, { C(255, 70, 160), C(120, 60, 220) }, { a = 0.84, em = 0.7, shade = C(50, 10, 90) }),
				{ "ridge", { kind = "peak", rows = 2, n = 16, col = { C(60, 10, 110), C(14, 0, 36) }, h = { 3, 8 }, y = -3, cap = { C(255, 60, 200), true } } }
			) }
		S { id = "y2k", cat = 4, name = "Y2Kきらきら", icon = "💿", t = 14, zen = C(190, 215, 255), hor = C(255, 215, 245),
			o = M2(DAY, { lum = 0.95, sat = 0.2, bi = 1.4, bs = 40, bt = 0.75, tint = C(245, 245, 255), haze = 0.6, cc = 0.5, ccol = C(245, 235, 255), dens = 0.2 }),
			layers = L(
				{ "orb", { at = { 20, 26 }, kind = "star", deg = 2.6, col = C(255, 200, 240), halo = { C(255, 190, 235), 5, 0.4 }, bob = 1.2, ph = 0 } },
				{ "orb", { at = { 80, 40 }, kind = "star", deg = 3.2, col = C(200, 225, 255), halo = { C(190, 220, 255), 5, 0.4 }, bob = 1.4, ph = 1 } },
				{ "orb", { at = { 140, 24 }, kind = "star", deg = 2.4, col = C(225, 255, 235), halo = { C(210, 255, 225), 5, 0.4 }, bob = 1.2, ph = 2 } },
				{ "orb", { at = { 200, 46 }, kind = "star", deg = 3, col = C(255, 230, 250), halo = { C(255, 215, 245), 5, 0.4 }, bob = 1.3, ph = 3 } },
				{ "orb", { at = { 260, 30 }, kind = "star", deg = 2.8, col = C(215, 215, 255), halo = { C(205, 205, 255), 5, 0.4 }, bob = 1.3, ph = 4 } },
				{ "orb", { at = { 320, 38 }, kind = "star", deg = 2.4, col = C(255, 245, 215), halo = { C(255, 240, 200), 5, 0.4 }, bob = 1.2, ph = 5 } },
				{ "orb", { at = { 50, 14 }, kind = "bubble", deg = 4, col = C(230, 210, 255), bob = 1.4, ph = 1 } },
				{ "orb", { at = { 230, 16 }, kind = "bubble", deg = 5, col = C(210, 235, 255), bob = 1.6, ph = 3 } },
				RING(9, { 6, 30 }, { C(235, 225, 255), C(255, 225, 245), C(220, 235, 255) }, { a = 0.8, em = 0.5, shade = C(190, 170, 235) }),
				{ "arc", { at = { 60 }, R = 40, s = 0.8, a = 0.25, bw = 1.6, bands = { C(255, 190, 235), C(210, 200, 255), C(190, 235, 255), C(210, 255, 235) }, y = -2 } },
				{ "drift", { kind = "sparkle", k = 1.4, col = { WHITE, C(255, 220, 250), C(210, 235, 255) } } }
			) }
		S { id = "neonrainbow", cat = 4, name = "レインボーネオン", icon = "💠", t = 22, zen = C(10, 6, 40), hor = C(120, 40, 200),
			o = M2(NIGHT, { lum = 0.4, amb = C(34, 26, 70), oamb = C(76, 62, 130), stars = 2500, bi = 1.6, bs = 40, bt = 0.7, sat = 0.5, tint = C(235, 225, 255) }),
			layers = L(
				{ "arc", { at = { 90 }, R = 40, s = 0.9, a = 0.6, bw = 2.2, light = 1, y = -2 } },
				{ "arc", { at = { 270 }, R = 40, s = 0.9, a = 0.6, bw = 2.2, light = 1, y = -2 } },
				STARS(50, { WHITE, C(255, 180, 240), C(160, 230, 255) }, { spin = 0.3 }),
				RING(8, { 6, 28 }, { C(255, 70, 200), C(70, 220, 255), C(150, 90, 255) }, { a = 0.82, em = 0.75, shade = C(40, 10, 90) }),
				{ "drift", { kind = "sparkle", k = 1, col = { C(255, 120, 220), C(120, 230, 255), WHITE } } }
			),
			live = {
				{ key = "ac", kind = "hue", h0 = 0.75, speed = 0.02, s = 0.6, v = 0.8 },
				{ key = "ad", kind = "hue", h0 = 0.55, speed = 0.02, s = 0.8, v = 0.3 },
			} }
		S { id = "sepia", cat = 4, name = "セピアの記憶", icon = "📷", t = 16, zen = C(190, 160, 120), hor = C(240, 215, 170),
			o = M2(DAY, { lum = 0.75, sat = -0.45, con = 0.12, tint = C(255, 235, 205), haze = 1.5, bi = 0.8, cc = 0.5, ccol = C(235, 215, 180), glare = 0.4, dens = 0.24 }),
			layers = L(
				RING(8, { 6, 28 }, { C(235, 210, 170), C(250, 232, 200) }, { a = 0.82, em = 0.3, shade = C(160, 130, 100) }),
				{ "glow", { at = "sun", w = 50, h = 50, col = C(255, 225, 170), a = 0.4 } },
				{ "ridge", { kind = "hill", rows = 2, n = 14, col = { C(176, 146, 110), C(100, 76, 54) }, h = { 1.2, 3.2 }, y = -2 } },
				{ "drift", { kind = "dust", k = 2.5, col = { C(255, 235, 190) } } }
			) }
		S { id = "crystal", cat = 4, name = "水晶の空", icon = "💎", t = 18, zen = C(80, 40, 170), hor = C(120, 230, 230),
			o = M2(DAY, { lum = 0.8, sat = 0.4, bi = 1.3, bs = 38, bt = 0.75, glare = 0.5, haze = 0.8, cc = 0.2, ccol = C(220, 210, 255), tint = C(238, 235, 255), dens = 0.2 }),
			layers = L(
				STARS(40, { WHITE, C(255, 200, 240), C(190, 255, 235) }, { spin = 0.3, size = { 0.3, 1.2 } }),
				RING(8, { 6, 30 }, { C(150, 110, 230), C(110, 220, 220) }, { a = 0.8, em = 0.55, shade = C(50, 30, 120) }),
				{ "ridge", { kind = "crystal", rows = 2, n = 20, col = { C(150, 110, 235), C(70, 220, 215) }, h = { 3, 9 }, y = -2 } },
				{ "drift", { kind = "sparkle", k = 1.6 } }
			) }

		local out = { list = D, cats = { "🌌 宇宙・夜空", "🌳 自然・天気", "🍭 ファンタジー", "📡 ネオン・レトロ" }, LK = LK }
		local SOFT = { dens = 0.2, haze = 0.6, glare = 0.1, sat = 0.1, con = 0.05, bi = 0.35, ri = 0.06, brm = 1,
			tint = C(255, 250, 244), ac = C(190, 216, 246), ad = C(110, 160, 232), amb = C(112, 122, 142), oamb = C(176, 188, 206), top = C(255, 244, 226), ccol = C(250, 250, 252) }
		out.SOFT = SOFT
		function out.soften(dst, src, s)   -- src (もとの値の表) を s の濃さにして、dst に書く
			s = math.clamp(tonumber(s) or 1, 0, 1)
			for k, ref in pairs(SOFT) do
				local b = src[k]
				if b ~= nil then
					if typeof(b) == "Color3" then dst[k] = ref:Lerp(b, s) else dst[k] = ref + (b - ref) * s end
				end
			end
		end
		return out
	end)()
	local SXH = {}
	local QN = { 256, 512 }                                        -- 空の絵の大きさ (1面の画素数)。1024 は数分かかるので、なくした
	local QL = { "かるい 256", "ふつう 512" }
	local SHS = {
		cur = nil, look = nil, base = nil, decor = true, lite = (isMobile and true or false), amount = 1, speed = 1,
		soft = 0.4,                                                -- 春・秋の空の濃さ (1 = いままでの濃さ / 0 = ふつうの昼の空)
		pic = false,                                               -- 高画質の空の絵を使う (ためし。おもい)。ふだんは オフ = かるい空
		q = 1,                                                     -- 空の絵の大きさ (QN の何番目か)
		rot = { Up = 0, Dn = 0 },                                  -- 真上・真下の絵を回した回数 (90度ずつ。向きが合わない時の調整)
		token = 0, h = nil, res = nil,                             -- つくっている仕事の目印・仕事・いま使っている空の絵
	}
	local SHW = {}                                   -- 画面の部品 (説明の欄・進み具合・スライダー・スイッチ)
	local shMarks = UIs.lazyMarks()                  -- 選んだカードの印
	SX.mobile = isMobile and true or false
	SX.refresh = function() BG.refresh() end         -- 飾りが空の値を動かした時 (かみなり・色の動き) に、空へ書きなおす

	local FXK = { stars = true, drift = true, streak = true, flash = true, fire = true }   -- 動く飾りとして、SX が出す種類
	local describe = (function()
		local DK = {
			snow = "雪", rain = "雨", embers = "火の粉", fireflies = "ほたる", bubbles = "あわ", dust = "ちり", spores = "光の胞子",
			confetti = "紙ふぶき", sparkle = "きらきら", ash = "灰", mist = "もや", petals = "花びら", leaves = "落ち葉", bokeh = "光のぼかし",
		}
		local KN = { stars = "またたく星", streak = "流れ星", fire = "花火", flash = "かみなり" }
		return function(d)
			local base = SG.describe(d.id)
			local out, seen = {}, {}
			if base ~= "" then
				out[1] = base
			end
			for _, L in ipairs(d.layers) do
				local k, P = L[1], L[2] or {}
				local s
				if k == "drift" then s = DK[P.kind or "snow"] else s = KN[k] end
				if s and not seen[s] and #out < 9 then
					seen[s] = true
					out[#out + 1] = s
				end
			end
			return table.concat(out, "・")
		end
	end)()

	local function copyLook(t)
		local r = {}
		for k, v in pairs(t) do r[k] = v end
		return r
	end

	local function setProg(txt, frac)
		if not SHW.prog then return end
		if txt == "" then
			SHW.prog.Visible = false
			SHW.progLbl.Text = ""
			return
		end
		SHW.prog.Visible = true
		SHW.progLbl.Text = txt .. (frac and string.format("  %d%%", math.floor(frac * 100 + 0.5)) or "")
		if frac then SHW.barFill.Size = UDim2.fromScale(math.clamp(frac, 0, 1), 1) end
	end

	local function decorDef()
		local d = SH.list[SHS.cur]
		local layers = {}
		for _, L in ipairs(d.layers) do
			if FXK[L[1]] then layers[#layers + 1] = L end
		end
		local res = SHS.res
		if res and res.live then
			for _, A in ipairs(res.live.aurora or {}) do layers[#layers + 1] = { "liveAurora", { asset = A } } end
			for _, P in ipairs(res.live.planets or {}) do layers[#layers + 1] = { "livePlanet", { asset = P } } end
		end
		return { layers = layers, seed = d.seed, live = d.live }
	end
	local function buildDecor()
		if not SHS.cur then return end
		if SHS.decor then
			SX.mobile, SX.amount, SX.speed = SHS.lite, SHS.amount, SHS.speed
			SX.build(SHS.res and decorDef() or SH.list[SHS.cur], SHS.look, SHS.base)
		else
			SX.clear()
		end
	end

	local function cancelBake()
		SHS.token = SHS.token + 1
		if SHS.h then
			pcall(SHS.h.cancel)
			SHS.h = nil
		end
		setProg("")
	end
	local function cubeInfo(res, sunB, moonB)        -- 空 (BG) にわたす情報: 6面の Content + 色の見本 + 描きこんだ太陽の方角
		local c = {}
		for f = 1, 6 do c[SG.FACE_NAME[f]] = res.contents[f] end
		return { c = c, sun = sunB, moon = moonB, sample = function(x, y, z) return SG.skyAt(res, x, y, z) end, sunV = res.sun, moonV = res.moon }
	end
	local function useResult(i, res, sunB, moonB)   -- できた空の絵を、空に入れる
		local d = SH.list[i]
		local ok, err = pcall(function()
			for _, key in ipairs({ "Up", "Dn" }) do   -- 向きの調整 (回した回数ぶん、まだ回っていなければ回す)
				local diff = ((SHS.rot[key] or 0) - ((res.rot and res.rot[key]) or 0)) % 4
				if diff ~= 0 then
					if SG.turnFace(res, key, diff) then
						res.rot = res.rot or { Up = 0, Dn = 0 }
						res.rot[key] = SHS.rot[key]
					end
				end
			end
		end)
		if not ok then warn("[PalletStudio] sky turn", err) end
		SHS.res = res
		BG.setCube(cubeInfo(res, sunB, moonB))
		if SXH.showClock then SXH.showClock() end   -- 時刻の固定の表示
		setProg("")
		buildDecor()
		local note = ""
		if #SG.liveSpecs(d.id) > 0 and not (res.live and (#(res.live.aurora or {}) + #(res.live.planets or {}) > 0)) then
			note = " (この環境では、オーロラ・惑星は動かない絵になります)"
		end
		if SHW.info then SHW.info(d.icon .. " " .. d.name .. " — " .. describe(d) .. "。もう一度押すとやめます。" .. note .. (BG.locked() and " 時刻はこの空に合わせて固定です。" or "")) end
	end
	local function startBake(i)
		local d = SH.list[i]
		cancelBake()
		local token = SHS.token
		local probe = SG.probe()
		if not probe.cube then   -- 空の絵が使えない: かるい空のまま (月・オーロラ・惑星も、ふつうに出る)
			SHS.res = nil
			BG.setCube(nil)
			if SXH.showClock then SXH.showClock() end
			buildDecor()
			if SHW.info then SHW.info(d.icon .. " " .. d.name .. " — 空の絵が使えないので、かるい空のままにしています。" .. (probe.why or "")) end
			return
		end
		local N = QN[SHS.q] or 512
		local spec = SG.SCENES[d.id]
		local function place(v, a)
			if v and v.Y > 0.06 then return v end
			if a then
				local x, y, z = SG.dirOf(a[1], a[2])
				return Vector3.new(x, y, z)
			end
			return v
		end
		local sunV = place(BG.sunDir(), spec and spec.sun)
		local moonV = place(BG.moonDir(), spec and spec.moon)
		local sunB, moonB = SG.bodies(d.id)
		local key = SG.cacheKey(d.id, N, sunV or Vector3.new(0, 1, 0))
		local hit = SG.cacheGet(key)
		if hit and hit.ok and hit.imgs then
			useResult(i, hit, sunB, moonB)
			return
		end
		local last = 0
		SHS.h = SG.bake(d.id, {
			N = N, sun = sunV, moon = moonV, live = probe.live and true or false, mobile = SHS.lite, budget = isMobile and 0.003 or 0.005,
			onProgress = function(f, txt)
				if token ~= SHS.token then return end
				local now = os.clock()
				if now - last > 0.12 then
					last = now
					setProg("🎨 " .. d.name .. " の高画質な空を描いています (おもいです。やめるには、下のスイッチをオフ)", f)
				end
			end,
			onDone = function(res)
				if token ~= SHS.token or SHS.cur ~= i then   -- もう別の空にしている
					if res and res.ok then SG.destroy(res) end
					return
				end
				SHS.h = nil
				if not res.ok then
					warn("[PalletStudio] sky bake", res.err)
					SHS.res = nil
					BG.setCube(nil)
					if SXH.showClock then SXH.showClock() end
					setProg("")
					buildDecor()
					if SHW.info then SHW.info(d.icon .. " " .. d.name .. " — 空の絵を作れませんでした (" .. tostring(res.err) .. ")。かるい空のままにしています。") end
					return
				end
				res.evict = function() SG.destroy(res) end
				SG.cachePut(key, res, 2)
				useResult(i, res, sunB, moonB)
			end,
		})
	end

	local function leaveShader()
		if not SHS.cur then return false end
		cancelBake()
		SX.clear()
		BG.setCube(nil)
		BG.clearShader()
		SHS.cur, SHS.look, SHS.base, SHS.res = nil, nil, nil, nil
		SG.cacheClear()
		shMarks.mark(0)
		if SXH.showClock then SXH.showClock() end
		return true
	end
	SXH.leave = leaveShader
	local function dropShader()
		if not leaveShader() then return end
		BG.settle()
		if SHW.info then SHW.info("シェーダーをやめました。時刻はそのままです (「元の時刻にもどす」で戻せます)。") end
	end
	local function pickShader(i)
		local d = SH.list[i]
		if not d then return end
		local st = BG.st
		BG.stopMove()
		if SXH.stopLapse then SXH.stopLapse() end
		if SXH.dropImage then SXH.dropImage() end       -- 画像の背景は、やめる
		cancelBake()                                    -- 作っている途中の空は、やめる
		if SHS.cur then SX.clear() end                  -- 前のシェーダーの飾りを、先に片づける
		BG.setCube(nil)                                 -- 前の空の絵ははずす (時刻のロックも とける)
		if SXH.showClock then SXH.showClock() end
		SHS.cur, SHS.look, SHS.base, SHS.res = i, copyLook(d.look), copyLook(d.look), nil
		if d.soft and SHS.soft < 1 then SH.soften(SHS.look, d.look, SHS.soft) SH.soften(SHS.base, d.look, SHS.soft) end   -- 春・秋は、空の濃さを おさえる
		local keepFin = st.finSet and st.k.fin or nil   -- 自分でえらんだ「仕上げ」は、シェーダーを変えても、そのまま
		st.k, st.tint = BG.neutralK(), nil              -- 色合い・こまかい調整は、いったんなし (シェーダーの見た目そのままにする)
		if keepFin then st.k.fin = keepFin end
		BG.setShader(SHS.look)
		if d.t then BG.setTime(d.t, true) end           -- 太陽・月の位置が合う時刻へ (すぐ)
		if SXH.sync then SXH.sync() end                 -- 色合い・調整の表示と、背景スタイルのカードの印を、合わせる
		if SXH.clearMarks then SXH.clearMarks() end
		if SHS.pic then
			if SHW.info then SHW.info(d.icon .. " " .. d.name .. " — 高画質な空を描いています…(そのあいだは、かるい空を出しています)") end
			buildDecor()                                    -- 描いている間も、かるい空の飾り (月・オーロラなど) を出しておく
			startBake(i)
		else
			buildDecor()
			if SHW.info then SHW.info(d.icon .. " " .. d.name .. " — " .. describe(d) .. "。もう一度押すとやめます。") end
		end
	end

	function SXH.pickById(id)
		for i, d in ipairs(SH.list) do
			if d.id == id then
				if SHS.cur == i then return true end
				shMarks.mark(i)
				local ok, err = pcall(pickShader, i)
				if not ok then
					warn("[PalletStudio] shader", err)
					pcall(leaveShader)
					pcall(function() BG.settle() end)
					return false
				end
				return true
			end
		end
		return false
	end
	function SXH.setSoft(v)   -- 春・秋の空の濃さ。いま その空なら、すぐ書きなおす
		v = math.clamp(tonumber(v) or 0.4, 0, 1)
		SHS.soft = v
		local d = SHS.cur and SH.list[SHS.cur]
		if d and d.soft and SHS.look and SHS.base then
			SH.soften(SHS.look, d.look, v)
			SH.soften(SHS.base, d.look, v)
			BG.refresh()
		end
	end
	function SXH.currentId()
		local d = SHS.cur and SH.list[SHS.cur]
		return d and d.id or nil
	end

	e:title("空のシェーダー " .. #SH.list .. "種")
	e:note("押すと、空の色・光と、星・オーロラ・月・惑星・雲・山などの飾りが、すぐに変わります。もう一度押すとやめます。この画面だけの見た目で、ほかの人には見えません。もっときれいな空の絵がほしい時は、下の「高画質の空の絵」をオンにしてください (おもいです)。")
	SHW.info = UIs.infoRow(e, 32, "シェーダーを押すと、ここに説明が出ます。")
	do   -- 空を作っている間の進み具合
		local prog = e:glass(isMobile and 50 or 44)
		SHW.prog = prog
		SHW.progLbl = text(prog, "", isMobile and 13 or 14, UDim2.fromOffset(12, 4), UDim2.new(1, -24, 0, 20))
		SHW.progLbl.TextTruncate = Enum.TextTruncate.AtEnd
		local barBg = mk("Frame", { BackgroundColor3 = WHITE, BackgroundTransparency = 0.8, BorderSizePixel = 0, Position = UDim2.new(0, 12, 1, -14), Size = UDim2.new(1, -24, 0, 6) }, prog)
		corner(barBg, 3)
		SHW.barFill = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1) }, barBg)
		corner(SHW.barFill, 3)
		local barGrad = mk("UIGradient", { Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2) }, SHW.barFill)
		Lib.onTheme(function(a, b) barGrad.Color = ColorSequence.new(a, b) end)
		prog.Visible = false
	end
	local shCols = LAY.cols(LAY.NARROW and 100 or 150)
	for c = 1, #SH.cats do
		local idx = {}
		for i, d in ipairs(SH.list) do
			if d.cat == c then idx[#idx + 1] = i end
		end
		e:title(SH.cats[c] .. " (" .. #idx .. "種)")
		local row = e:row(gridHeight(#idx, shCols, LAY.CARD_H, 8))
		grid(row, LAY.cw(shCols), LAY.CARD_H, 8, 8)
		UIs.addLazy(11, function()
			UIs.slice(#idx, LAY.NARROW and 6 or 9, function(n)
				local i = idx[n]
				local d = SH.list[i]
				local b = UIs.card(row, n, 48, d.name, d.pv[1], d.pv[3], false)
				local sw = b:FindFirstChildOfClass("Frame")
				if sw then text(sw, d.icon, LAY.NARROW and 16 or 20, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center) end
				shMarks.add(i, b)
				b.MouseButton1Click:Connect(function()
					if shMarks.sel == i then
						dropShader()
						return
					end
					shMarks.mark(i)
					local ok, err = pcall(pickShader, i)
					if not ok then
						warn("[PalletStudio] shader", err)
						pcall(leaveShader)
						pcall(function() BG.settle() end)
					end
				end)
			end)
		end)
	end

	e:title("シェーダーの設定")
	e:note("ふだんは「かるい空」です (すぐ出て、軽い)。「高画質の空の絵」をオンにすると、空の絵をその場で作ります。作っている間 (数十秒〜数分) は、少し重くなります。そのあいだは、時刻を動かさないでください。ゲームの設定「Allow Mesh / Image APIs」がオンの時だけ使えます。使えない時や、うまくいかない時は、かるい空のままです。")
	local function applyMode()   -- 「高画質の空の絵」を切りかえた時: いま選んでいるシェーダーを、つくりなおす
		local i = SHS.cur
		if not i then return end
		cancelBake()
		if SHS.pic then
			buildDecor()
			startBake(i)
		else
			local had = SHS.res ~= nil
			SHS.res = nil
			BG.setCube(nil)
			if SXH.showClock then SXH.showClock() end
			if had then task.defer(SG.cacheClear) end   -- 空の絵をはずしたあとで、画像を消す
			buildDecor()
			local d = SH.list[i]
			if SHW.info then SHW.info(d.icon .. " " .. d.name .. " — " .. describe(d) .. "。もう一度押すとやめます。") end
		end
	end
	SHW.picT = e:toggle("高画質の空の絵 (ためし・おもい)", function(s)
		SHS.pic = s
		local ok, err = pcall(applyMode)
		if not ok then warn("[PalletStudio] shader", err) end
	end, false)
	e:note("空の絵の大きさ (高画質をオンにした時だけ): 大きいほどきれいですが、作るのに時間がかかり、メモリも使います。スマホは「かるい」がおすすめです。変えると、いまの空を作りなおします。")
	SHW.qualMark = chipsRow(e, QL, function(i)
		SHS.q = i
		if SHS.cur and SHS.pic then
			local ok, err = pcall(startBake, SHS.cur)
			if not ok then warn("[PalletStudio] shader", err) end
		end
	end, SHS.q, 0)
	SHW.decorT = e:toggle("動く飾りを出す (星・オーロラ・惑星・雪・流れ星など)", function(s)
		SHS.decor = s
		buildDecor()
	end, true)
	SHW.liteT = e:toggle("かんたん表示 (飾りの粒をへらして、軽くする)", function(s)
		SHS.lite = s
		if SHS.cur and SHS.decor then buildDecor() end
	end, SHS.lite)
	SHW.amountS = e:slider("飾りの量", 0.2, 1.5, function(v, released)
		SHS.amount = v
		if released and SHS.cur and SHS.decor then buildDecor() end
	end, 1)
	SHW.speedS = e:slider("飾りの動く速さ", 0, 2, function(v)
		SHS.speed = v
		SX.setSpeed(v)
	end, 1)
	e:title("空の向きの調整")
	e:note("真上・真下の空の絵が、まわりの絵とつながらず、線が見える時に、押してください (90度ずつ回ります)。")
	local function turnFace(key)
		SHS.rot[key] = ((SHS.rot[key] or 0) + 1) % 4
		local res = SHS.res
		if not res or not SHS.cur then return end
		local i = SHS.cur
		local d = SH.list[i]
		task.spawn(function()
			local ok, err = pcall(function()
				if SG.turnFace(res, key, 1) then
					res.rot = res.rot or { Up = 0, Dn = 0 }
					res.rot[key] = SHS.rot[key]
					if SHS.res ~= res or SHS.cur ~= i then return end
					local sunB, moonB = SG.bodies(d.id)
					BG.setCube(cubeInfo(res, sunB, moonB))
				end
			end)
			if not ok then warn("[PalletStudio] sky turn", err) end
		end)
	end
	e:button("真上の絵を90度まわす", function() turnFace("Up") end)
	e:button("真下の絵を90度まわす", function() turnFace("Dn") end)
	e:button("シェーダーをやめる", dropShader)

	pcall(Grass.setSkyHooks, BG.skyAt, BG.skySun)

	BG.onClear = function()
		cancelBake()
		SX.clear()
		SHS.cur, SHS.look, SHS.base, SHS.res = nil, nil, nil, nil
		shMarks.mark(0)
		if SHW.info then SHW.info("シェーダーをやめました。") end
		task.defer(SG.cacheClear)   -- 空の絵をはずしたあとで、画像を消す
	end
	function SXH.reset()
		SHS.decor, SHS.lite, SHS.amount, SHS.speed, SHS.pic = true, (isMobile and true or false), 1, 1, false
		SX.setSpeed(1)
		SHW.decorT:set(true)
		SHW.picT:set(false)
		SHW.liteT:set(SHS.lite)
		SHW.amountS:set(1)
		SHW.speedS:set(1)
	end

	e:title("時刻 (この画面だけ)")
	local clockLbl = e:note("ゲームの時刻を、この画面だけで変えます。「夜だけ光る」の確認に便利です。サーバーが時刻を変えた時は、そちらが優先されます。")
	local readRow = e:glass(isMobile and 40 or 36)
	local readout = text(readRow, "", isMobile and 16 or 18, UDim2.fromOffset(12, 0), UDim2.new(1, -24, 1, 0), Enum.TextXAlignment.Center)
	local clockS, lapseT, phaseMark, quickMark
	local fromSlider = false
	local lastShow = 0
	local function showClock(t, force, noSlider)
		local now = os.clock()
		if not force and now - lastShow < 0.12 then return end
		lastShow = now
		if not noSlider and clockS then clockS:set(t) end
		local lock = BG.locked()
		readout.Text = (lock and "🔒 " or "🕒 ") .. BG.clockText(t) .. "   " .. BG.nameOf(t) .. (lock and "  (この空の間は固定)" or "")
	end
	BG.onTime = function(t) showClock(t, false, fromSlider) end
	local function clearMarks()
		if quickMark then quickMark(0) end
		if phaseMark then phaseMark(0) end
	end
	local function stopLapse()
		if BG.st.lapse then
			BG.setLapse(false)
			if lapseT then lapseT:set(false) end
		end
	end
	local function goTime(v)
		stopLapse()
		BG.go(v, BG.st.smooth and 1.4 or 0, function() showClock(BG.clock(), true) end)
	end
	SXH.stopLapse, SXH.goTime, SXH.clearMarks = stopLapse, goTime, clearMarks   -- シェーダーが、時刻を合わせる時に使う
	SXH.showClock = function() showClock(BG.clock(), true) end                   -- 時刻のロックが かわった時に、表示を合わせる
	showClock(BG.clock(), true)

	clockS = e:slider("時刻", 0, 24, function(v)
		BG.stopMove()
		stopLapse()
		fromSlider = true
		BG.setTime(v)
		fromSlider = false
		showClock(BG.clock(), true, not BG.locked())   -- 固定の間は、スライダーを、いまの時刻へ戻す
		clearMarks()
	end, BG.clock())
	quickMark = chipsRow(e, { "🌅 朝", "☀️ 昼", "🌇 夕方", "🌙 夜" }, function(i)
		local v = ({ 7, 13, 18, 0 })[i] or 14
		goTime(v)
		if phaseMark then phaseMark(0) end
	end, 0, 0)
	e:button("↺ 元の時刻にもどす", function()
		BG.stopMove()
		stopLapse()
		local c = BG.restoreClock()
		if c then showClock(c, true) end
		clearMarks()
	end)

	e:title("時刻をこまかく")
	local function stepTime(d)
		BG.stopMove()
		stopLapse()
		local t = (BG.clock() + d) % 24
		BG.setTime(t)
		showClock(t, true)
		clearMarks()
	end
	UIs.btnRow(e, {
		{ "−1時間", function() stepTime(-1) end },
		{ "−10分", function() stepTime(-1 / 6) end },
		{ "+10分", function() stepTime(1 / 6) end },
		{ "+1時間", function() stepTime(1) end },
	})
	local fineLbl = e:note("スライダーの右の数字を直接入れると、17.5 = 17時30分のように細かく決められます。")
	local PH = {
		{ "🌌 真夜中 0:00", 0 }, { "🌠 明け方前 4:30", 4.5 }, { "🌄 夜明け 5:42", 5.7 }, { "🌅 日の出 6:24", 6.4 },
		{ "🌞 朝 8:00", 8 }, { "☀️ 正午 12:00", 12 }, { "🌤 午後 15:30", 15.5 }, { "🌇 夕方 17:15", 17.25 },
		{ "🌆 夕焼け 18:20", 18 + 20 / 60 }, { "🏙 夕暮れ 19:15", 19.25 }, { "🌃 宵 20:30", 20.5 }, { "🌙 深夜 22:30", 22.5 },
	}
	local phLabels = {}
	for i, p in ipairs(PH) do phLabels[i] = p[1] end
	e:title("時間帯 (くわしく)")
	phaseMark = chipsGrid(e, phLabels, isMobile and 2 or 3, function(i)
		if quickMark then quickMark(0) end
		goTime(PH[i][2])
	end, 0)

	e:title("空のととのえ方")
	local dressT = e:toggle("時刻で空をととのえる", function(s)
		BG.st.dress = s
		if s then
			BG.st.styled = true
			BG.begin()
		else
			BG.settle()
		end
	end, true)
	local smoothT = e:toggle("なめらかに変える", function(s) BG.st.smooth = s end, true)
	local nightT = e:toggle("夜は空の画像をはずす", function(s)
		BG.st.nightClear = s
		BG.refresh()
	end, true)
	local lapseLbl = e:note("夕方は赤みのある色、夜は星が出ます。「夜は空の画像をはずす」は、ゲームが自分の空の画像を使っている時に、夜だけ星を見せます。")

	e:title("時間のながれ")
	local lapseS
	lapseT = e:toggle("時間をながす", function(s)
		BG.setLapse(s, lapseS and BG.st.lapseSpeed or nil)
		if s then
			BG.stopMove()
			clearMarks()
		end
	end, false)
	lapseS = e:slider("速さ", 0.05, 3, function(v) BG.st.lapseSpeed = v end, 0.5)

	local function RGB(r, g, b) return Color3.fromRGB(r, g, b) end
	local KS = {}                      -- こまかい調整のスライダー (キー -> スライダー)
	local swGrp, hueS, tintKS, celT, cloudT, sceneGrp
	local tintK, tintHue = 0.6, 0.58   -- 色合いのつよさ・色相 (色合いを選ぶ前に動かしても覚えておく)

	local function syncTint()
		local st = BG.st
		if tintKS then tintKS:set(st.tint and st.tint.k or tintK) end
		if hueS then hueS:set(tintHue) end
		if swGrp then swGrp.mark(0) end
	end
	local function syncControls()
		local st = BG.st
		for key, s in pairs(KS) do s:set(st.k[key]) end
		if tintKS then tintKS:set(st.tint and st.tint.k or tintK) end
		if hueS then hueS:set(tintHue) end
		if swGrp then swGrp.mark(0) end
		if celT then celT:set(st.celest ~= false) end
		if cloudT then cloudT:set(st.clouds ~= false) end
	end

	local SC = {
		{ "🌅 夕焼けの空", 18.3, nil, { glare = 1.2 }, { RGB(54, 62, 140), RGB(214, 96, 120), RGB(255, 168, 80) } },
		{ "🌇 黄金の夕方", 17.25, nil, nil, { RGB(86, 120, 190), RGB(244, 170, 110), RGB(255, 205, 110) } },
		{ "🌆 紫の夕暮れ", 19.2, { 0.78, 0.5, 0.35 }, nil, { RGB(26, 24, 78), RGB(120, 62, 140), RGB(230, 120, 150) } },
		{ "🌄 朝焼け", 5.8, { 0.02, 0.5, 0.2 }, nil, { RGB(70, 80, 150), RGB(240, 140, 130), RGB(255, 200, 130) } },
		{ "☀️ 青空", 12, { 0.58, 0.6, 0.25 }, { cloud = 0.6 }, { RGB(40, 120, 230), RGB(100, 170, 245), RGB(190, 225, 255) } },
		{ "⛅ くもり空", 14, { 0.6, 0.08, 0.5 }, { cloud = 1.8, cdens = 1.5, sat = -0.35, bright = 0.85, glare = 0 }, { RGB(120, 128, 140), RGB(160, 166, 176), RGB(200, 204, 210) } },
		{ "🌫 きり", 9, { 0.58, 0.12, 0.55 }, { haze = 2, air = 1.6, cloud = 0.8, bright = 0.9, sat = -0.2 }, { RGB(160, 170, 182), RGB(196, 204, 212), RGB(225, 230, 235) } },
		{ "🌙 満月の夜", 23.5, { 0.62, 0.4, 0.2 }, { moon = 2.2 }, { RGB(8, 12, 36), RGB(24, 34, 78), RGB(50, 70, 120) } },
		{ "✨ 星空", 1.5, nil, { stars = 2, cloud = 0, moon = 1.2 }, { RGB(2, 4, 18), RGB(10, 16, 48), RGB(26, 40, 90) } },
		{ "🌌 天の川", 2, { 0.72, 0.6, 0.35 }, { stars = 2, cloud = 0, moon = 0.4 }, { RGB(6, 4, 30), RGB(42, 20, 90), RGB(96, 56, 150) } },
		{ "🌠 オーロラ風", 0, { 0.42, 0.8, 0.5 }, { stars = 1.6, cloud = 0.3 }, { RGB(4, 14, 36), RGB(14, 90, 80), RGB(60, 200, 150) } },
		{ "🌸 桜の空", 16.5, { 0.93, 0.35, 0.5 }, { sat = 0.15 }, { RGB(255, 190, 215), RGB(255, 214, 230), RGB(255, 236, 244) } },
		{ "🍃 新緑", 10, { 0.33, 0.5, 0.35 }, nil, { RGB(60, 150, 110), RGB(140, 205, 150), RGB(210, 240, 190) } },
		{ "🌊 海の青", 12.5, { 0.5, 0.75, 0.5 }, { sat = 0.2 }, { RGB(0, 90, 170), RGB(20, 160, 210), RGB(150, 230, 240) } },
		{ "🔥 燃える空", 18.1, { 0.0, 0.9, 0.55 }, { glare = 1.6, haze = 1.4, bloom = 1.3 }, { RGB(80, 12, 20), RGB(200, 50, 30), RGB(255, 150, 40) } },
		{ "❄️ 雪の朝", 8, { 0.55, 0.25, 0.5 }, { haze = 1.3, cloud = 1.5, sat = -0.2, bright = 1.1 }, { RGB(170, 195, 225), RGB(205, 222, 240), RGB(238, 246, 252) } },
		{ "🌧 雨ぐも", 15, { 0.6, 0.1, 0.6 }, { cloud = 2, cdens = 1.8, bright = 0.7, sat = -0.4, glare = 0, haze = 1.5 }, { RGB(70, 78, 92), RGB(104, 112, 126), RGB(140, 148, 160) } },
		{ "⚡ 嵐", 16, { 0.65, 0.25, 0.6 }, { cloud = 2, cdens = 2, bright = 0.55, con = 0.15, sat = -0.3 }, { RGB(30, 34, 50), RGB(62, 66, 86), RGB(96, 100, 120) } },
		{ "🍂 秋の夕方", 17.2, { 0.08, 0.7, 0.4 }, { sat = 0.1 }, { RGB(110, 90, 130), RGB(220, 130, 70), RGB(250, 190, 90) } },
		{ "🍭 パステル", 14, { 0.9, 0.3, 0.45 }, { sat = -0.1, con = -0.1, bright = 1.15 }, { RGB(190, 210, 255), RGB(255, 205, 230), RGB(255, 240, 200) } },
		{ "🌟 ネオンの夜", 22, { 0.85, 0.9, 0.5 }, { bloom = 1.8, stars = 0.5, sat = 0.35 }, { RGB(20, 4, 60), RGB(140, 20, 160), RGB(30, 200, 230) } },
		{ "🔷 ブルーアワー", 19.6, { 0.6, 0.8, 0.4 }, nil, { RGB(10, 24, 90), RGB(40, 80, 170), RGB(110, 150, 220) } },
		{ "🌃 都会の夜", 21, { 0.07, 0.5, 0.25 }, { stars = 0.3, haze = 1.5 }, { RGB(10, 12, 28), RGB(50, 40, 60), RGB(150, 100, 70) } },
		{ "🎞 モノクロ", 13, nil, { sat = -1 }, { RGB(70, 70, 70), RGB(150, 150, 150), RGB(225, 225, 225) } },
	}
	SXH.sync = function()   -- シェーダーを選んだ時: 色合い・調整の表示と、背景スタイルのカードの印を、合わせる
		syncControls()
		if sceneGrp then sceneGrp.mark(0) end
	end
	local function pickScene(i)
		local d = SC[i]
		local st = BG.st
		SXH.leave()   -- シェーダーを使っていたら、やめる (空の値は、このあと BG.begin が整える)
		BG.stopMove()
		stopLapse()
		st.k = BG.neutralK()
		for key, val in pairs(d[4] or {}) do st.k[key] = val end
		if d[3] then
			tintHue, tintK = d[3][1], d[3][3]
			st.tint = { c = Color3.fromHSV(d[3][1], d[3][2], 1), k = d[3][3] }
		else
			st.tint = nil
		end
		st.dress, st.styled = true, true
		dressT:set(true)
		BG.begin()
		goTime(d[2])
		syncControls()
		if swGrp then swGrp.mark(0) end
		clearMarks()
	end
	local function dropScene()
		local st = BG.st
		st.k = BG.neutralK()
		st.tint = nil
		BG.settle()
		syncControls()
	end

	e:title("背景スタイル")
	local scCols = LAY.cols(LAY.NARROW and 100 or 110)
	local scCW = LAY.cw(scCols)
	local scRow = e:row(gridHeight(#SC, scCols, 66, 8))
	grid(scRow, scCW, 66, 8, 8)
	sceneGrp = markGroup("card")
	for i, d in ipairs(SC) do
		local b = mk("TextButton", { AutoButtonColor = false, Text = "", LayoutOrder = i }, scRow)
		Lib.glass(b, 0.84, 14)
		local sw = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 0, 32) }, b)
		corner(sw, 8)
		mk("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, d[5][1]), ColorSequenceKeypoint.new(0.55, d[5][2]), ColorSequenceKeypoint.new(1, d[5][3]) }) }, sw)
		text(b, d[1], isMobile and 12 or 13, UDim2.fromOffset(0, 40), UDim2.new(1, 0, 0, 22), Enum.TextXAlignment.Center)
		Lib.juice(b)
		sceneGrp.add(b)
		b.MouseButton1Click:Connect(function() sceneGrp.click(i, pickScene, dropScene) end)
	end

	e:title("好きな色合い")
	local TC = {
		RGB(255, 99, 99), RGB(255, 145, 77), RGB(255, 196, 61), RGB(255, 230, 120), RGB(170, 230, 90), RGB(80, 210, 120), RGB(60, 200, 180), RGB(90, 200, 250), RGB(70, 140, 255), RGB(110, 110, 240),
		RGB(160, 100, 240), RGB(210, 100, 230), RGB(255, 110, 190), RGB(255, 170, 200), RGB(250, 120, 90), RGB(190, 140, 90), RGB(235, 235, 245), RGB(170, 175, 190), RGB(120, 130, 160), RGB(255, 214, 170),
	}
	local tcols = {}
	for i, c in ipairs(TC) do tcols[i] = { c } end
	swGrp = UIs.swatches(e, tcols, function(i)
		BG.st.tint = { c = TC[i], k = tintK }
		BG.begin()
		sceneGrp.mark(0)
	end, function()
		BG.st.tint = nil
		BG.settle()
	end)
	local lastHue = 0
	hueS = e:slider("好きな色", 0, 1, function(v, released)
		tintHue = v
		local now = os.clock()
		if released or now - lastHue > 0.06 then
			lastHue = now
			BG.st.tint = { c = Color3.fromHSV(v, 0.6, 1), k = tintK }
			BG.begin()
			swGrp.mark(0)
			sceneGrp.mark(0)
		end
	end, 0.58, nil, nil, hueSeq())
	tintKS = e:slider("つよさ", 0, 1, function(v)
		tintK = v
		if BG.st.tint then
			BG.st.tint.k = v
			BG.refresh()
		end
	end, 0.6)
	e:button("色合いをなしにする", function()
		BG.st.tint = nil
		BG.settle()
		syncControls()
		sceneGrp.mark(0)
	end)

	e:title("空のこまかい調整")
	local ADJ = {
		{ "星の量", "stars", 0, 2, 1 }, { "太陽", "sun", 0, 3, 1 }, { "月", "moon", 0, 3, 1 },
		{ "雲の量", "cloud", 0, 2, 1 }, { "雲のこさ", "cdens", 0, 2, 1 }, { "空気", "air", 0, 2, 1 },
		{ "もや", "haze", 0, 2, 1 }, { "まぶしさ", "glare", 0, 2, 1 }, { "明るさ", "bright", 0.2, 2, 1 },
		{ "彩度", "sat", -1, 1, 0 }, { "くっきり", "con", -0.5, 0.5, 0 }, { "にじみ", "bloom", 0, 2, 1 }, { "光の筋", "rays", 0, 2, 1 },
		{ "ReShade風の仕上げ", "fin", 0, 2, 0 },
	}
	for _, a in ipairs(ADJ) do
		local key = a[2]
		KS[key] = e:slider(a[1], a[3], a[4], function(v)
			BG.st.k[key] = v
			if key == "fin" then BG.st.finSet, BG.st.finAuto = true, nil end   -- 自分でえらんだ仕上げは、シェーダーを変えても、そのまま
			BG.begin()
			sceneGrp.mark(0)
		end, a[5], Color3.fromRGB(99, 102, 241), CYAN)
	end
	BG.onFin = function() if KS.fin then KS.fin:set(BG.st.k.fin or 0) end end   -- シェーダーを選んで自動でつけた時も、スライダーの表示をあわせる
	e:note("仕上げ = 1 は ReShade のような、こい色・くっきり・光のにじみ。2 は Extravi のプリセットのような、さらに強いにじみ・光の筋に、遠くのふんわりしたぼかしも入ります。シェーダーの空を選ぶと、自動で 1 になります。")
	UIs.btnRow(e, {
		{ "仕上げなし", function() BG.st.k.fin, BG.st.finSet, BG.st.finAuto = 0, true, nil KS.fin:set(0) BG.begin() sceneGrp.mark(0) end },
		{ "ReShade風", function() BG.st.k.fin, BG.st.finSet, BG.st.finAuto = 1, true, nil KS.fin:set(1) BG.begin() sceneGrp.mark(0) end },
		{ "Extravi風", function() BG.st.k.fin, BG.st.finSet, BG.st.finAuto = 1.7, true, nil KS.fin:set(1.7) BG.begin() sceneGrp.mark(0) end },
		{ "めちゃくちゃ", function() BG.st.k.fin, BG.st.finSet, BG.st.finAuto = 2, true, nil KS.fin:set(2) BG.begin() sceneGrp.mark(0) end },
	})
	celT = e:toggle("太陽・月・星を出す", function(s)
		if s then BG.st.celest = BG.st.faces and true or nil else BG.st.celest = false end
		BG.begin()
	end, true)
	cloudT = e:toggle("雲を出す", function(s)
		if s then BG.st.clouds = nil else BG.st.clouds = false end
		BG.begin()
	end, true)
	e:button("↺ 色合いと調整をもとにもどす", function()
		local st = BG.st
		st.tint, st.k, st.celest, st.clouds = nil, BG.neutralK(), nil, nil
		st.finSet, st.finAuto = nil, nil
		BG.settle()
		syncControls()
		sceneGrp.mark(0)
	end)

	e:title("画像・GIFの背景 (GitHub)")
	local HttpService = game:GetService("HttpService")
	local IMG = { items = {}, cur = nil, anims = {}, winAnim = nil, winOn = false, skyOn = true, timeOn = true, alpha = 0.35, celAuto = false, loading = false }
	local setInfo = UIs.infoRow(e, isMobile and 78 or 54, "")
	local function say(t)
		IMG.info = t
		setInfo(t)
	end
	local cardGrp, bgImg, skyT, winT, timeT2, winS

	local MSG = {
		empty = "GitHubの場所が空です。下の欄に「ユーザー名/リポジトリ名」を入れて、「読みこむ」を押してください。",
		url = "場所の書き方が違います。「ユーザー名/リポジトリ名」か、raw.githubusercontent.com のURLにしてください。",
		relay = "この環境では、GitHubから読みこめません (HttpGet が使えません)。",
		fail = "読みこめませんでした。リポジトリ名・ファイルの場所・公開設定(Public)を確かめてください。",
		json = "ファイルの中身が読めませんでした。JSONの書き方を確かめてください。",
		none = "使える背景が1つもありません。画像のIDを確かめてください。",
		wait = "読みこみ中です。",
	}
	local function cutName(s, n)
		s = tostring(s)
		local len = utf8.len(s)
		if len and len > n then
			local o = utf8.offset(s, n + 1)
			if o then s = string.sub(s, 1, o - 1) end
		end
		return s
	end
	local function clampNum(v, a, b, d)
		v = tonumber(v)
		if not v then return d end
		return math.clamp(v, a, b)
	end
	local function aid(v)
		local n
		if type(v) == "number" then
			if v > 0 and v == math.floor(v) then n = string.format("%d", v) end
		elseif type(v) == "string" then
			n = string.match(v, "^rbxassetid://(%d+)$") or string.match(v, "^(%d+)$")
		end
		if n and #n <= 19 and tonumber(n) and tonumber(n) > 0 then return "rbxassetid://" .. n end
		return nil
	end
	local FK = { { "Bk", "bk" }, { "Dn", "dn" }, { "Ft", "ft" }, { "Lf", "lf" }, { "Rt", "rt" }, { "Up", "up" } }
	local function readFaces(f)
		local one = aid(f)
		if one then return { Bk = one, Dn = one, Ft = one, Lf = one, Rt = one, Up = one } end
		if type(f) ~= "table" then return nil end
		if f.side ~= nil then
			local sd = aid(f.side)
			if not sd then return nil end
			local up, dn = aid(f.up), aid(f.dn)
			if f.up ~= nil and not up then return nil end
			if f.dn ~= nil and not dn then return nil end
			return { Bk = sd, Dn = dn or sd, Ft = sd, Lf = sd, Rt = sd, Up = up or sd }
		end
		local out = {}
		for i, p in ipairs(FK) do
			local v = f[p[2]]
			if v == nil then v = f[p[1]] end
			if v == nil and p[2] == "lf" then v = f.lt end
			if v == nil then v = f[i] end
			local id = aid(v)
			if not id then return nil end
			out[p[1]] = id
		end
		return out
	end
	local function readItem(d, n)
		if type(d) ~= "table" then return nil end
		local it = {}
		it.name = (type(d.name) == "string" and d.name ~= "") and cutName(d.name, 12) or ("背景" .. n)
		it.faces = readFaces(d.faces)
		if type(d.frames) == "table" then
			local fr = {}
			for _, f in ipairs(d.frames) do
				local x = readFaces(f)
				if x then fr[#fr + 1] = x end
				if #fr >= 12 then break end
			end
			if #fr >= 2 then it.frames, it.fps = fr, clampNum(d.fps, 1, 12, 4) end
		end
		local sh = d.sheet
		if type(sh) == "table" then
			local id = aid(sh.id)
			local cols, rows, w, h = tonumber(sh.cols), tonumber(sh.rows), tonumber(sh.w), tonumber(sh.h)
			if id and cols and rows and w and h and cols >= 1 and rows >= 1 and w >= 1 and h >= 1 then
				cols, rows = math.floor(cols), math.floor(rows)
				local fr = math.floor(tonumber(sh.frames) or (cols * rows))
				it.sheet = { id = id, cols = cols, rows = rows, w = w, h = h, frames = math.max(1, math.min(fr, cols * rows)), fps = clampNum(sh.fps, 1, 24, 10) }
			end
		end
		it.window = aid(d.window)
		it.thumb = aid(d.thumb)
		it.thumbAuto = (it.thumb == nil)
		if it.thumbAuto then it.thumb = (it.faces and it.faces.Ft) or (it.frames and it.frames[1].Ft) or it.window end
		local tt = tonumber(d.t)
		if tt then it.t = tt % 24 end
		if type(d.tint) == "table" then
			local h, s, k = tonumber(d.tint.hue), tonumber(d.tint.sat), tonumber(d.tint.amount)
			if h then it.tint = { math.clamp(h, 0, 1), math.clamp(s or 0.5, 0, 1), math.clamp(k or 0.3, 0, 1) } end
		end
		if it.faces or it.frames or it.window or it.sheet then return it end
		return nil
	end
	local function parse(body)
		local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
		if not ok or type(data) ~= "table" then return nil, "json" end
		local list = data.items or data.backgrounds or data
		if type(list) ~= "table" then return nil, "json" end
		local out = {}
		for i, d in ipairs(list) do
			local it = readItem(d, i)
			if it then out[#out + 1] = it end
			if #out >= 48 then break end
		end
		return out
	end
	local function specToUrl(s)
		s = string.gsub(tostring(s or ""), "^%s+", "")
		s = string.gsub(s, "%s+$", "")
		if s == "" then s = tostring(PALLET_BG.repo or "") end
		if s == "" then return nil, "empty" end
		if string.find(s, "://", 1, true) then
			if string.match(s, "^https://raw%.githubusercontent%.com/[%w%-%._~%%/]+$") then return s end
			return nil, "url"
		end
		local repo, br = string.match(s, "^([^@]+)@(.+)$")
		repo = repo or s
		br = br or tostring(PALLET_BG.branch or "main")
		if not string.match(repo, "^[%w%-%._]+/[%w%-%._]+$") or not string.match(br, "^[%w%-%._/]+$") then return nil, "url" end
		local file = tostring(PALLET_BG.file or "pallet-backgrounds.json")
		if not string.match(file, "^[%w%-%._/]+$") then return nil, "url" end
		return "https://raw.githubusercontent.com/" .. repo .. "/" .. br .. "/" .. file
	end
	local function fetch(url, cb)
		task.spawn(function()
			local ok, res = pcall(function() return game:HttpGet(url) end)
			if ok and type(res) == "string" and res ~= "" then
				cb(true, res)
				return
			end
			local m = tostring(res)
			cb(false, (not ok and (string.find(m, "valid member", 1, true) or string.find(m, "nil value", 1, true))) and "relay" or "fail")
		end)
	end

	local function showSheet(img, sh, f)
		local c = f % sh.cols
		local r = math.floor(f / sh.cols)
		img.ImageRectSize = Vector2.new(sh.w, sh.h)
		img.ImageRectOffset = Vector2.new(c * sh.w, r * sh.h)
	end
	local tickerOn = false
	local function ticker()
		if tickerOn then return end
		tickerOn = true
		task.spawn(function()
			while #IMG.anims > 0 or IMG.winAnim do
				task.wait(0.1)
				local vis = false
				local okv, vv = pcall(function() return win.Visible end)
				vis = okv and vv and true or false
				if vis then
					local pv = false
					local okp, pp = pcall(function() return pages[11].Visible end)
					pv = okp and pp and true or false
					if pv then
						for _, a in ipairs(IMG.anims) do
							a.acc = a.acc + 0.1
							if a.acc >= 1 / a.sh.fps then
								a.acc = 0
								a.f = (a.f + 1) % a.sh.frames
								pcall(showSheet, a.img, a.sh, a.f)
							end
						end
					end
					local w = IMG.winAnim
					if w then
						w.acc = w.acc + 0.1
						if w.acc >= 1 / w.sh.fps then
							w.acc = 0
							w.f = (w.f + 1) % w.sh.frames
							pcall(showSheet, w.img, w.sh, w.f)
						end
					end
				end
			end
			tickerOn = false
		end)
	end

	local function winImg()
		if bgImg and bgImg.Parent then return bgImg end
		bgImg = mk("ImageLabel", { Name = "BgImage", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0, ScaleType = Enum.ScaleType.Crop, ImageTransparency = 1, Visible = false }, bg)
		return bgImg
	end
	local function setWindow(it)
		IMG.winAnim = nil
		if not it then
			if bgImg and bgImg.Parent then
				Lib.tween(bgImg, { ImageTransparency = 1 }, 0.3)
				task.delay(0.35, function() if IMG.winAnim == nil and bgImg and not IMG.winShown then bgImg.Visible = false end end)
			end
			IMG.winShown = false
			return
		end
		local img = winImg()
		local sh = it.sheet
		img.Visible = true
		IMG.winShown = true
		if sh then
			img.Image = sh.id
			showSheet(img, sh, 0)
			IMG.winAnim = { img = img, sh = sh, f = 0, acc = 0 }
			ticker()
		else
			img.Image = it.window or it.thumb or ""
			img.ImageRectSize = Vector2.new(0, 0)
			img.ImageRectOffset = Vector2.new(0, 0)
		end
		Lib.tween(img, { ImageTransparency = IMG.alpha }, 0.4)
	end

	local function preload(it)
		local list = {}
		local function add(f) for _, id in pairs(f) do list[#list + 1] = id end end
		if it.faces then add(it.faces) end
		for _, f in ipairs(it.frames or {}) do add(f) end
		if #list == 0 then return end
		task.spawn(function() pcall(function() game:GetService("ContentProvider"):PreloadAsync(list) end) end)
	end
	local function revertTint()
		if IMG.autoTint then
			if BG.st.tint == IMG.autoTint then
				BG.st.tint = IMG.prevTint
				tintHue, tintK = IMG.prevHue or tintHue, IMG.prevK or tintK
				syncTint()
				if swGrp and IMG.prevSw and IMG.prevSw > 0 and BG.st.tint ~= nil then swGrp.mark(IMG.prevSw) end   -- 丸いボタンの印も、もどす
			end
			IMG.autoTint, IMG.prevTint, IMG.prevHue, IMG.prevK, IMG.prevSw = nil, nil, nil, nil, nil
		end
	end
	local function clearSky()
		BG.setFaces(nil)
		if IMG.celAuto then
			BG.st.celest = nil
			IMG.celAuto = false
			if celT then celT:set(true) end
		end
		revertTint()
		BG.settle()
	end
	local function applyItem(it)
		if IMG.skyOn and (it.faces or it.frames) then
			revertTint()   -- 前のカードの色合いは、先にもどす
			BG.setFaces(it.faces, it.frames, it.fps)
			if BG.st.celest == nil then
				BG.st.celest = false
				IMG.celAuto = true
				if celT then celT:set(false) end
				BG.refresh()
			end
			preload(it)
			if it.tint then
				IMG.prevTint, IMG.prevHue, IMG.prevK, IMG.prevSw = BG.st.tint, tintHue, tintK, swGrp and swGrp.sel or 0
				tintHue, tintK = it.tint[1], it.tint[3]
				IMG.autoTint = { c = Color3.fromHSV(it.tint[1], it.tint[2], 1), k = it.tint[3] }
				BG.st.tint = IMG.autoTint
				BG.refresh()
				syncTint()
			end
			if IMG.timeOn and it.t then
				stopLapse()
				goTime(it.t)
			end
		else
			clearSky()
		end
		if IMG.winOn then setWindow(it) end
	end
	local function useItem(i)
		local it = IMG.items[i]
		if not it then return end
		SXH.leave()   -- シェーダーを使っていたら、やめる
		IMG.cur = it
		if sceneGrp then sceneGrp.mark(0) end
		applyItem(it)
	end
	local function dropItem()
		IMG.cur = nil
		clearSky()
		setWindow(nil)
	end
	SXH.dropImage = function()   -- シェーダーを選んだ時: 画像の背景は、やめる
		if IMG.cur then dropItem() end
		if cardGrp then cardGrp.mark(0) end
	end

	local cardRow = e:row(40)
	local function buildCards()
		for _, c in ipairs(cardRow:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
		IMG.anims = {}
		IMG.cur = nil
		local n = #IMG.items
		local cols = LAY.cols(LAY.NARROW and 100 or 110)
		local cw = LAY.cw(cols)
		local ch = 98
		cardRow.Size = UDim2.new(1, 0, 0, gridHeight(math.max(n, 1), cols, ch, 8))
		if not cardRow:FindFirstChildOfClass("UIGridLayout") then grid(cardRow, cw, ch, 8, 8) end
		cardGrp = markGroup("card")
		for i, it in ipairs(IMG.items) do
			local b = mk("TextButton", { Name = "Bg" .. i, AutoButtonColor = false, Text = "", LayoutOrder = i }, cardRow)
			Lib.glass(b, 0.84, 14)
			local img = mk("ImageLabel", { BackgroundColor3 = Color3.fromRGB(20, 20, 44), BackgroundTransparency = 0.3, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 0, 62) }, b)
			corner(img, 8)
			if it.sheet and it.thumbAuto and not (it.faces or it.frames) then
				img.Image = it.sheet.id
				showSheet(img, it.sheet, 0)
				IMG.anims[#IMG.anims + 1] = { img = img, sh = it.sheet, f = 0, acc = 0 }
			else
				img.Image = it.thumb or ""
			end
			local nm = text(b, it.name, isMobile and 12 or 13, UDim2.fromOffset(0, 72), UDim2.new(1, 0, 0, 22), Enum.TextXAlignment.Center)
			nm.TextTruncate = Enum.TextTruncate.AtEnd
			Lib.juice(b)
			cardGrp.add(b)
			b.MouseButton1Click:Connect(function() cardGrp.click(i, useItem, dropItem) end)
		end
		if #IMG.anims > 0 then ticker() end
	end

	local srcRow = e:glass(isMobile and 42 or 38)
	local srcBox = mk("TextBox", {
		Text = tostring(PALLET_BG.repo or ""), PlaceholderText = "ユーザー名/リポジトリ名", PlaceholderColor3 = Color3.fromRGB(190, 185, 225), ClearTextOnFocus = false, TextColor3 = WHITE,
		TextSize = isMobile and 13 or 14, FontFace = FONT, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -100, 1, 0),
	}, srcRow)
	local loadBtn = mk("TextButton", { AutoButtonColor = false, Text = "読みこむ", TextSize = isMobile and 13 or 14, FontFace = FONT, TextColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(84, 28) }, srcRow)
	Lib.glass(loadBtn, 0.55, 10)
	Lib.juice(loadBtn)
	local function loadCatalog()
		if IMG.loading then return end
		local url, why = specToUrl(srcBox.Text)
		if not url then
			say(MSG[why] or MSG.url)
			return
		end
		IMG.loading = true
		say(MSG.wait)
		fetch(url, function(ok, body)
			IMG.loading = false
			if not ok then
				say(MSG[body] or MSG.fail)
				return
			end
			local list, err = parse(body)
			if not list then
				say(MSG[err] or MSG.json)
				return
			end
			if #list == 0 then
				say(MSG.none)
				return
			end
			if IMG.cur then dropItem() end
			IMG.items = list
			buildCards()
			say(string.format("%d 件の背景を読みこみました。押すと反映、もう一度押すと元にもどります。", #list))
		end)
	end
	loadBtn.MouseButton1Click:Connect(function() pcall(loadCatalog) end)
	say(tostring(PALLET_BG.repo or "") ~= "" and "このページを開くと、GitHubから背景の一覧を読みこみます。" or "GitHubの背景一覧がまだありません。下の欄に「ユーザー名/リポジトリ名」を入れて、「読みこむ」を押してください。")
	UIs.addLazy(11, function()
		if tostring(PALLET_BG.repo or "") ~= "" and #IMG.items == 0 then loadCatalog() end
	end)

	skyT = e:toggle("空に使う", function(s)
		IMG.skyOn = s
		if IMG.cur then applyItem(IMG.cur) end
	end, true)
	timeT2 = e:toggle("時刻もあわせる", function(s) IMG.timeOn = s end, true)
	winT = e:toggle("窓の背景にも使う", function(s)
		IMG.winOn = s
		if IMG.cur then setWindow(s and IMG.cur or nil) end
	end, false)
	winS = e:slider("透け", 0, 0.9, function(v)
		IMG.alpha = v
		if IMG.winShown and bgImg then bgImg.ImageTransparency = v end
	end, 0.35)

	e:title("もどす")
	e:button("↺ 背景をぜんぶ元にもどす", function()
		BG.restoreAll()   -- (シェーダーの飾りも、ここから BG.onClear で消える)
		SXH.reset()
		IMG.cur, IMG.celAuto = nil, false
		IMG.autoTint, IMG.prevTint, IMG.prevHue, IMG.prevK, IMG.prevSw = nil, nil, nil, nil, nil
		IMG.skyOn, IMG.timeOn, IMG.winOn, IMG.alpha = true, true, false, 0.35
		setWindow(nil)
		if cardGrp then cardGrp.mark(0) end
		dressT:set(true)
		smoothT:set(true)
		nightT:set(true)
		lapseT:set(false)
		lapseS:set(0.5)
		skyT:set(true)
		timeT2:set(true)
		winT:set(false)
		winS:set(0.35)
		tintK, tintHue = 0.6, 0.58
		syncControls()
		sceneGrp.mark(0)
		clearMarks()
		showClock(BG.clock(), true)
	end, Color3.fromRGB(244, 63, 94))

	UIs.bg = { BG = BG, SX = SX, SG = SG, SH = SH, SHS = SHS, SXH = SXH, pickShader = pickShader, dropShader = dropShader, shMarks = shMarks, describe = describe, IMG = IMG, parse = parse, specToUrl = specToUrl, load = loadCatalog, box = srcBox, cards = function() return cardRow end, readout = function() return readout.Text end, scenes = SC, pick = pickScene, phases = PH }
end)()
end
do
(function()
	local G = Grass
	local e = Lib.element(pages[12])

	e:title("🌿 地面のシェーダー")
	e:note("Workspace の Map の中の、草 (Grass)・濃い草 (LushGrass)・砂 (Sand) を、ぜんぶ見つけて変えます。見つける場所は、BaseGround・BarnHillArea の Mountain3Grass・TrainTunnel の TrainTunnelTop1〜3 です。新しい物は何も足しません。この画面だけの見た目で、ほかの人には見えません。")
	local setStatus = UIs.infoRow(e, 32, "地面をさがしています…")
	local function statusText(s)
		if not s.found then
			return "⚠ Map の中に、草のある場所が見つかりません。マップがひらいたら、「地面をさがしなおす」を押してください。"
		end
		if s.n <= 0 then
			return "⚠ 場所は見つかりましたが、中に草・濃い草・砂が見つかりません。"
		end
		local t = "✔ 見つけた場所: " .. s.places .. "/" .. s.total .. " か所 (草 " .. s.g .. " ・濃い草 " .. s.l .. " ・砂 " .. s.s .. ")"
		if s.places < s.total then t = t .. "\n見つからない場所は、マップがひらくと自動で見つけます。" end
		if s.puddles > 0 then t = t .. "\n水たまり " .. s.puddles .. " 個" end
		return t
	end
	local lastStatus
	local function showStatus(s)
		local t = statusText(s)
		if t ~= lastStatus then
			lastStatus = t
			setStatus(t)
		end
	end
	G.onStatus = showStatus
	UIs.pageShown[12] = function()   -- このページを開いた時に、地面の数を数えなおす
		pcall(function() G.scan() end)
		showStatus(G.status())
	end
	e:button("🔄 地面をさがしなおす", function()
		G.scan(true)
		showStatus(G.status())
	end)

	e:title("① 色を変える")
	e:note("まず色です。地面を好きな色にぬりかえます。濃い草は すこし暗く、砂は うすく (白に近く) なります。スライダーや色のボタンを動かすと、自動でONになります。")
	local colT, hS, sS, vS, keepS, varS, rbT, rbS, swGrp
	local function turnColorOn()
		if not G.cfg.colorOn then
			G.setColorOn(true)
			colT:set(true)
		end
	end
	colT = e:toggle("地面の色を変える", function(s)
		G.setColorOn(s)
		if not s and swGrp then swGrp.mark(0) end
	end, false)
	local GC = {
		{ Color3.fromRGB(130, 200, 70), "若草" }, { Color3.fromRGB(40, 120, 60), "深い緑" }, { Color3.fromRGB(190, 230, 80), "黄緑" },
		{ Color3.fromRGB(170, 210, 130), "うす緑" }, { Color3.fromRGB(190, 170, 90), "枯れ草" }, { Color3.fromRGB(210, 120, 50), "秋の色" },
		{ Color3.fromRGB(170, 80, 60), "赤土" }, { Color3.fromRGB(255, 183, 205), "さくら" }, { Color3.fromRGB(150, 90, 200), "むらさき" },
		{ Color3.fromRGB(70, 140, 230), "あお" }, { Color3.fromRGB(110, 210, 235), "水色" }, { Color3.fromRGB(40, 200, 170), "ターコイズ" },
		{ Color3.fromRGB(240, 248, 255), "ゆき" }, { Color3.fromRGB(230, 210, 150), "すな" }, { Color3.fromRGB(30, 32, 40), "くろ" },
		{ Color3.fromRGB(130, 135, 145), "はいいろ" }, { Color3.fromRGB(255, 60, 170), "ネオンピンク" }, { Color3.fromRGB(255, 150, 30), "オレンジ" },
		{ Color3.fromRGB(250, 220, 50), "きいろ" }, { Color3.fromRGB(255, 255, 255), "しろ" },
	}
	swGrp = UIs.swatches(e, GC, function(i)
		local h, s, v = GC[i][1]:ToHSV()
		hS:set(h) sS:set(s) vS:set(v)
		G.setHSV(h, s, v)
		turnColorOn()
	end, function()
		colT:set(false)
		G.setColorOn(false)
	end)
	hS = e:slider("色相", 0, 1, function(v) G.setHSV(v, nil, nil) turnColorOn() swGrp.mark(0) end, G.cfg.h, nil, nil, hueSeq())
	sS = e:slider("彩度 (あざやかさ)", 0, 1, function(v) G.setHSV(nil, v, nil) turnColorOn() swGrp.mark(0) end, G.cfg.s, WHITE, Color3.fromRGB(99, 102, 241))
	vS = e:slider("明るさ", 0, 1, function(v) G.setHSV(nil, nil, v) turnColorOn() swGrp.mark(0) end, G.cfg.v, Color3.fromRGB(20, 20, 30), WHITE)
	keepS = e:slider("もとの色をのこす量", 0, 1, function(v) G.setKeep(v) end, 0)
	varS = e:slider("色むら (草ごとの色のちがい)", 0, 1, function(v) G.setVar(v) if v > 0 then turnColorOn() end end, 0)
	rbT = e:toggle("虹色にゆっくり変える", function(s) G.setRainbow(s, nil) end, false)
	rbS = e:slider("虹色の速さ", 0, 2, function(v) G.setRainbow(G.cfg.rainbow, v) end, G.cfg.rspeed)
	e:button("色を元にもどす", function()
		G.resetColor()
		colT:set(false) rbT:set(false) keepS:set(0) varS:set(0)
		swGrp.mark(0)
	end)

	e:title("② シェーダー (質感) " .. #G.SHADERS .. "種")
	e:note("つるつるにしたり、鏡のように空をうつしたり、水たまりを作ったり。地面の「質感」を変えます。①の色や、③の季節と組み合わせられます。もう一度押すと、やめます。")
	local shInfo = UIs.infoRow(e, 32, "シェーダーを押すと、ここに説明が出ます。")
	local shMarks = UIs.lazyMarks()
	local powS, pudS, spkT
	local shCols = LAY.cols(LAY.NARROW and 100 or 150)
	local shRow = e:row(gridHeight(#G.SHADERS, shCols, LAY.CARD_H, 8))
	grid(shRow, LAY.cw(shCols), LAY.CARD_H, 8, 8)
	local function dropShader()
		G.setShader(nil)
		shMarks.mark(0)
		shInfo("シェーダーをやめました。")
	end
	UIs.addLazy(12, function()
		UIs.slice(#G.SHADERS, LAY.NARROW and 6 or 10, function(n)
			local d = G.SHADERS[n]
			local b = UIs.card(shRow, n, 48, d.name, d.c1, d.c2, false)
			local sw = b:FindFirstChildOfClass("Frame")
			if sw then text(sw, d.icon, LAY.NARROW and 16 or 20, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center) end
			shMarks.add(n, b)
			b.MouseButton1Click:Connect(function()
				if shMarks.sel == n then
					dropShader()
					return
				end
				shMarks.mark(n)
				G.setShader(d.id)
				shInfo(d.icon .. " " .. d.name .. " — " .. d.desc .. " もう一度押すとやめます。")
			end)
		end)
	end)
	powS = e:slider("シェーダーのつよさ", 0, 1.5, function(v) G.setPower(v) end, 1)
	pudS = e:slider("水たまりの数", 0, 2, function(v) G.setPuddleAmt(v) end, 1)
	spkT = e:toggle("きらきらを出す (氷・朝つゆ)", function(s) G.setSpark(s) end, true)
	e:note("水たまりは、近くだけを少しずつ作ります。重い時は、「水たまりの数」を下げてください。")
	e:button("シェーダーをやめる", dropShader)

	e:title("③ 季節 (春夏秋冬)")
	e:note("春・夏・秋・冬の色に、地面ぜんたいを変えます。草と濃い草と砂で、色の濃さがちがいます (濃い草は濃く、砂はうすく)。夏は、地面ぜんたいが、緑ではなく 黄色い砂 (Sand) になります。いっしょに、空も季節の空に変わり、春は桜の木・夏は砂にヒマワリ・秋は紅葉の木が、自分のまわりに生えます (冬は何も生えません)。春は花びら・秋は落ち葉・冬は雪が、空の上から降ります (夏は降りません)。もう一度押すと、やめます。")
	local seInfo = UIs.infoRow(e, 32, "季節を押すと、ここに説明が出ます。")
	local seMarks = UIs.lazyMarks()
	local seCols = LAY.cols(LAY.NARROW and 100 or 150)
	local seRow = e:row(gridHeight(#G.SEASONS, seCols, LAY.CARD_H, 8))
	grid(seRow, LAY.cw(seCols), LAY.CARD_H, 8, 8)
	local SEASON_SKY = { spring = "sakura", summer = "summer", autumn = "autumn", winter = "winter" }
	local skyOn = true
	local skyMine = nil      -- 季節がえらんだ空の名前 (あとから自分で別の空を選んだ時は、さわらない)
	local skyClean = false   -- 季節の空にする前は、背景に何もさわっていなかった (やめる時に、背景をぜんぶ元にもどす = 時刻・空の部品も)
	local function applySky(id)
		local B = UIs.bg
		local X = B and B.SXH
		local want = id and SEASON_SKY[id]
		if not (skyOn and want and X and X.pickById) then return end
		if X.currentId and X.currentId() == want then return end   -- もう、その空
		local clean = false
		if skyMine == nil then
			local okA, act = pcall(function() return B.BG.active() end)
			clean = okA and act == false
		end
		local ok, done = pcall(X.pickById, want)
		if ok and done then
			if skyMine == nil then skyClean = clean end
			skyMine = want
		end
	end
	local function leaveSky()   -- 季節がえらんだ空だけ、やめる
		local B = UIs.bg
		local X = B and B.SXH
		if skyMine and X and X.currentId and X.currentId() == skyMine and B.dropShader then
			pcall(B.dropShader)
			if skyClean then   -- 空にあわせて変わった時刻・空の部品も、もとにもどす
				pcall(function()
					B.BG.restoreAll()
					if X.showClock then X.showClock() end
				end)
			end
		end
		skyMine, skyClean = nil, false
	end
	local function dropSeason()
		G.setSeason(nil)
		seMarks.mark(0)
		leaveSky()
		seInfo("季節をやめました。")
	end
	UIs.addLazy(12, function()
		UIs.slice(#G.SEASONS, LAY.NARROW and 6 or 10, function(n)
			local d = G.SEASONS[n]
			local b = UIs.card(seRow, n, 48, d.name, d.c1, d.c2, false)
			local sw = b:FindFirstChildOfClass("Frame")
			if sw then text(sw, d.icon, LAY.NARROW and 16 or 20, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center) end
			seMarks.add(n, b)
			b.MouseButton1Click:Connect(function()
				if seMarks.sel == n then
					dropSeason()
					return
				end
				seMarks.mark(n)
				G.setSeason(d.id)
				applySky(d.id)
				seInfo(d.icon .. " " .. d.name .. " — " .. d.desc .. " もう一度押すとやめます。")
			end)
		end)
	end)
	e:button("季節をやめる", dropSeason)

	local skyT = e:toggle("空も、季節の空にする", function(s)
		skyOn = s
		if s then applySky(G.cfg.season) end
	end, true)
	e:note("春 = 桜吹雪 / 夏 = 夏の青空 / 秋 = 紅葉の夕暮れ / 冬 = 冬の雪空 に変わります。「空のシェーダー」のページで選んだ空とは、同時には使えません (あとから選んだほうになります)。OFFにすると、空は変えません。")
	local function softBG() local B = UIs.bg return B and B.SXH end
	local softS = e:slider("春と秋の空の濃さ (1 = いままでの濃さ / 0 = うすい)", 0, 1, function(v)
		local X = softBG()
		if X and X.setSoft then pcall(X.setSoft, v) end
	end, 0.4)
	e:note("春の「桜吹雪」と秋の「紅葉の夕暮れ」の空の、色・もや・まぶしさの濃さを変えます (0.4 が ふつう)。夏と冬は、変わりません。「空も、季節の空にする」がONの時に、すぐ効きます。")
	local gardenT = e:toggle("木・花を生やす (春 = 桜 / 夏 = ヒマワリ / 秋 = 紅葉)", function(s) G.setGarden(s) end, true)
	e:note("季節を選ぶと、自分のまわりの草 (砂) の上の、ランダムな場所に生やします (春・秋 = 15〜30本の木 (スマホは10〜20本) / 夏 = 砂にヒマワリ / 冬 = なし)。いきなり作ると重くなるので、すこしずつ作ります。壁・建物・岩のある場所には生やしません。幹と根には、ちゃんとぶつかります (枝と葉は、通りぬけられます)。重い時は、OFFにしてください。")
	e:button("🌳 いまの場所のまわりに、生やしなおす", function() G.regrow() end)

	e:title("粒を降らせる場所")
	e:note("春の花びら・秋の落ち葉・冬の雪を、どこに降らせるか えらびます。もう一度押す必要は ありません (すぐに変わります)。")
	local scInfo = UIs.infoRow(e, 32, "自分のまわり — 自分の頭の上の空から、地面まで降ります。軽いです。")
	local scMarks = UIs.lazyMarks()
	local scCols = LAY.cols(LAY.NARROW and 100 or 150)
	local scRow = e:row(gridHeight(2, scCols, LAY.CARD_H, 8))
	grid(scRow, LAY.cw(scCols), LAY.CARD_H, 8, 8)
	local SCOPE = {
		{ name = "自分のまわり", icon = "🧍", c1 = Color3.fromRGB(150, 220, 170), c2 = Color3.fromRGB(70, 150, 120), wide = false,
			desc = "自分の頭の上の空から、地面まで降ります。軽いです。" },
		{ name = "マップ全体", icon = "🗺️", c1 = Color3.fromRGB(130, 190, 245), c2 = Color3.fromRGB(80, 100, 200), wide = true,
			desc = "大きさのちがう輪を4つ (スマホは3つ) 重ねて、遠くの空まで、マップ全体に降らせます。粒がたくさん出るので、高性能PC向きです (重い時は「自分のまわり」に)。" },
	}
	scMarks.mark(1)
	UIs.addLazy(12, function()
		for n, d in ipairs(SCOPE) do
			local b = UIs.card(scRow, n, 48, d.name, d.c1, d.c2, false)
			local sw = b:FindFirstChildOfClass("Frame")
			if sw then text(sw, d.icon, LAY.NARROW and 16 or 20, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center) end
			scMarks.add(n, b)
			b.MouseButton1Click:Connect(function()
				scMarks.mark(n)
				G.setWide(d.wide)
				scInfo(d.icon .. " " .. d.name .. " — " .. d.desc)
			end)
		end
	end)

	e:title("粒の大きさ・多さ・速さ / 木のゆれ")
	e:note("春の花びら・秋の落ち葉・冬の雪の粒を、好みに合わせます (1 = ふつう)。多さを大きくするほど、粒がたくさん降ります (重い時は、少なく)。動かすと、すぐに変わります。")
	local seaSizeS = e:slider("粒の大きさ", 0.3, 3, function(v) G.setSeaSize(v) end, 1)
	local seaAmtS = e:slider("粒の多さ", 0.1, 3, function(v) G.setSeaAmount(v) end, 1)
	local seaSpdS = e:slider("粒の降る速さ", 0.4, 2.5, function(v) G.setSeaSpeed(v) end, 1)
	local swayT = e:toggle("木の葉を、風でゆらす", function(s) G.setSway(s) end, true)
	e:note("ONだと、近くの木の葉が風でゆれます (幹と枝は動きません)。遠い木は、ゆれません。重い時は、OFFにしてください。")

	e:title("地面をぜんぶ元にもどす")
	e:note("色・シェーダー・季節を、ぜんぶやめて、もとの地面にもどします (「軽量化」で変えた草は、軽量化の状態にもどります)。")
	e:button("🌿 地面をぜんぶ元にもどす", function()
		leaveSky()
		G.resetAll()
		colT:set(false) rbT:set(false) keepS:set(0) varS:set(0) rbS:set(G.cfg.rspeed)
		hS:set(G.cfg.h) sS:set(G.cfg.s) vS:set(G.cfg.v)
		swGrp.mark(0)
		shMarks.mark(0) seMarks.mark(0)
		powS:set(1) pudS:set(1) spkT:set(true)
		skyOn = true skyT:set(true) gardenT:set(true)
		softS:set(0.4)
		do local X = softBG() if X and X.setSoft then pcall(X.setSoft, 0.4) end end
		scMarks.mark(1) scInfo("自分のまわり — " .. SCOPE[1].desc)
		seaSizeS:set(1) seaAmtS:set(1) seaSpdS:set(1) swayT:set(true)
		shInfo("シェーダーを押すと、ここに説明が出ます。")
		seInfo("季節を押すと、ここに説明が出ます。")
		showStatus(G.status())
	end, Lib.ACCENT)
	e:note("「軽量化」の「素材を単純化」「半透明の物を消す」は、ここで変えた地面にはさわりません。ここで選んだ見た目が先です。", Color3.fromRGB(233, 228, 255))
end)()
end
do
(function()
	local H = HQ
	local e = Lib.element(pages[13])
	local SHORT = { bloom = "光のにじみ", rays = "太陽の光の筋", vignette = "ふちの暗さ", shadow = "足もとの影", dof = "遠くのぼかし", soft = "影のやわらかさ" }

	e:title("✨ 高画質化 (軽くて、きれい)")
	e:note("色・つや・ふちの暗さ・足もとの影を整えて、画面をきれいにします。ロブロックス本体の画質が低い (1〜3) 時でも効くものを中心にしてあるので、FPSをほとんど落としません。「軽量化」と同時に使えます。この画面だけの見た目で、ほかの人には見えません。")
	local setStatus = UIs.infoRow(e, 44, "いまはOFFです。")
	local lastStatus
	local togs, masterT, lvS, autoT, lookMarks, lookIndex

	local function statusText(s)
		if not s.on then
			return "いまはOFFです。下の「ONにする」か、「おまかせ」を押すと、はじまります。"
		end
		local t = "✔ ON　ロブロックスの画質: " .. (s.quality and tostring(s.quality) or "自動 (調べられません)")
		if s.measuring then
			t = t .. "\n⏱ 重くならないか、1つずつ確かめています (数秒)…"
		elseif s.fps then
			t = t .. "\n最後に測ったFPS: 約 " .. math.floor(s.fps + 0.5)
		end
		if #s.autoOff > 0 then
			local names = {}
			for _, id in ipairs(s.autoOff) do names[#names + 1] = SHORT[id] or id end
			t = t .. "\n⚠ FPSが下がったので、自動でOFFにしました: " .. table.concat(names, "・")
		end
		if s.quality and s.quality <= 3 and (H.cfg.bloom or H.cfg.rays or H.cfg.dof) then
			t = t .. "\n※ 画質が低いので、「光のにじみ」「太陽の光の筋」「遠くのぼかし」は出ないことがあります (色・つや・ふち・影は出ます)。"
		end
		if H.cfg.mats and s.matsFail then
			t = t .. "\n⚠ 新しい素材の設定は、この環境では変えられませんでした。"
		end
		return t
	end
	local function syncItems(s)
		if not togs then return end
		local off = {}
		for _, id in ipairs(s.autoOff) do off[id] = true end
		for _, it in ipairs(H.ITEMS) do
			local t = togs[it.id]
			if t then t:set(H.cfg[it.id] == true and not off[it.id]) end
		end
	end
	local function showStatus(s)
		s = s or H.status()
		local t = statusText(s)
		if t ~= lastStatus then
			lastStatus = t
			setStatus(t)
		end
		syncItems(s)
	end
	H.onStatus = showStatus
	UIs.pageShown[13] = function() showStatus(H.status()) end   -- このページを開いた時に、画質の数字を読みなおす

	local function turnOn()   -- スライダーやボタンを動かしたら、自動でONにする
		if not H.cfg.on then
			H.setOn(true)
			masterT:set(true)
		end
	end

	e:title("① ON / おまかせ")
	masterT = e:toggle("✨ 高画質化をONにする", function(s)
		H.setOn(s)
		showStatus(H.status())
	end, false)
	local function usePreset(id)
		local was = H.cfg.on
		H.preset(id)
		if not was then
			H.setOn(true)
			masterT:set(true)
		end
		lvS:set(H.cfg.level)
		showStatus(H.status())
	end
	UIs.btnRow(e, {
		{ "かるい", function() usePreset("light") end },
		{ "ふつう", function() usePreset("normal") end },
		{ "ばっちり", function() usePreset("best") end },
	})
	UIs.btnRow(e, {
		{ "🚀 めちゃくちゃ高画質 (ReShade + Extravi風)", function() usePreset("ultra") end },
	})
	e:note("かるい = 色とつやだけ (いちばん軽い) / ふつう = 光のにじみ・足もとの影も / ばっちり = ふちの暗さも入れて、ぜんぶ / めちゃくちゃ高画質 = 「Extravi風」の色に、強い光のにじみ・遠くのぼかし・やわらかい影まで、ぜんぶ入り (いちばん重い。FPSが下がる項目は、自動でOFFにします)。押すと、ここの項目が入れかわります。")
	lvS = e:slider("つよさ", 0, 1.5, function(v)
		turnOn()
		H.setLevel(v)
	end, H.cfg.level)

	e:title("② しあがりのタイプ " .. #H.LOOKS .. "種")
	e:note("色のあじつけです。押すと、自動でONになります。")
	local lookInfo = UIs.infoRow(e, 32, "タイプを押すと、ここに説明が出ます。")
	lookMarks = UIs.lazyMarks()
	lookIndex = {}
	for i, l in ipairs(H.LOOKS) do lookIndex[l.id] = i end
	local LOOK_COL = {
		natural = { Color3.fromRGB(130, 200, 110), Color3.fromRGB(250, 240, 200) },
		vivid = { Color3.fromRGB(255, 80, 160), Color3.fromRGB(80, 200, 255) },
		warm = { Color3.fromRGB(255, 180, 80), Color3.fromRGB(255, 100, 80) },
		cool = { Color3.fromRGB(120, 190, 255), Color3.fromRGB(160, 150, 255) },
		cinema = { Color3.fromRGB(50, 52, 74), Color3.fromRGB(214, 170, 110) },
		reshade = { Color3.fromRGB(255, 170, 90), Color3.fromRGB(60, 120, 200) },
		extravi = { Color3.fromRGB(255, 120, 70), Color3.fromRGB(70, 40, 110) },
	}
	local lkCols = LAY.cols(LAY.NARROW and 100 or 150)
	local lkRow = e:row(gridHeight(#H.LOOKS, lkCols, LAY.CARD_H, 8))
	grid(lkRow, LAY.cw(lkCols), LAY.CARD_H, 8, 8)
	lookMarks.mark(lookIndex[H.cfg.look] or 1)   -- 最初から「自然」を選んだ印にする (カードはあとから作る)
	UIs.addLazy(13, function()
		UIs.slice(#H.LOOKS, LAY.NARROW and 6 or 10, function(n)
			local d = H.LOOKS[n]
			local col = LOOK_COL[d.id] or { WHITE, WHITE }
			local b = UIs.card(lkRow, n, 48, d.name, col[1], col[2], false)
			local sw = b:FindFirstChildOfClass("Frame")
			if sw then text(sw, d.icon, LAY.NARROW and 16 or 20, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center) end
			lookMarks.add(n, b)
			b.MouseButton1Click:Connect(function()
				turnOn()
				H.setLook(d.id)
				lookMarks.mark(n)
				lookInfo(d.icon .. " " .. d.name .. " — " .. d.desc)
				showStatus(H.status())
			end)
		end)
	end)

	e:title("③ 入れるもの")
	e:note("ブルーム・太陽の筋・遠くのぼかしは、ロブロックス本体の画質が高い時だけ画面に出ます。それ以外は、画質が低くても出ます。")
	local itemInfo = UIs.infoRow(e, 32, "項目を押すと、ここに説明が出ます。")
	togs = {}
	for _, it in ipairs(H.ITEMS) do
		togs[it.id] = e:toggle(it.name, function(s)
			H.setItem(it.id, s)
			if s then turnOn() end   -- 先に項目を入れてからONにする (ONにした時の「重くならないか確かめる」に、この項目も入る)
			itemInfo((s and "ON　" or "OFF　") .. it.name .. " — " .. it.desc)
			showStatus(H.status())
		end, H.cfg[it.id] == true)
	end

	e:title("④ 自動の調整")
	autoT = e:toggle("FPSが下がる項目を、自動でOFFにする (おすすめ)", function(s)
		H.setAuto(s)
		showStatus(H.status())
	end, true)
	e:note("ONにした直後に、重くなりそうな項目 (光のにじみ・太陽の筋・ふちの暗さ・足もとの影・遠くのぼかし・影のやわらかさ) を1つずつ足して、FPSを見ます。下がりすぎる項目だけ、自動でOFFにします。")
	e:button("🔁 自動でOFFにした項目を、もう一度ためす", function()
		H.retry()
		showStatus(H.status())
	end)

	e:title("元にもどす")
	e:button("✨ 高画質化をぜんぶ元にもどす", function()
		H.resetAll()
		masterT:set(false)
		autoT:set(true)
		lvS:set(H.cfg.level)
		lookMarks.mark(lookIndex[H.cfg.look] or 1)
		lookInfo("タイプを押すと、ここに説明が出ます。")
		itemInfo("項目を押すと、ここに説明が出ます。")
		showStatus(H.status())
	end, Lib.ACCENT)
	e:note("ロブロックス本体の画質を、本当に上げることはできません。このスクリプトは、色の補正・つや・ふちの暗さ・足もとの影で、見た目を近づけます。本物の影・ブルーム・太陽の筋は、本体の画質が高くないと出ません (ロブロックスの仕様です)。")
	e:note("「軽量化」といっしょに使えます。「軽量化」の「ブルーム・色補正を切る」を入れても、ここで作った効果は切られません。「画質を最低にする」と組み合わせると、いちばん軽く、見た目もととのいます。空の色や雰囲気は、「背景」ページのものとは別に動きます。", Color3.fromRGB(233, 228, 255))
	showStatus(H.status())
end)()
end

do
	local userCol = false
	local function clr(...)
		for _, n in ipairs({ ... }) do
			local f = UIs.mk[n]
			if f then pcall(f, 0) end
		end
	end
	UIs.onKind = function(kind, value)
		if kind == "Reset" then
			userCol = false
			clr("swatch", "gradp", "look", "preset", "two")
		elseif kind == "Color" then
			userCol = true
			clr("gradp")
			if UIs.set.Color then UIs.set.Color(value) end   -- 同じ色のボタンに印をつける (なければ印を消す)
		elseif kind == "HSV" or kind == "RGB" or kind == "Gradient" then
			userCol = true
			clr("swatch", "gradp")
		elseif kind == "GradientClear" then
			clr("gradp")
		elseif kind == "Rainbow" then
			if value == true then
				userCol = true
				clr("swatch", "gradp")
			end
		elseif kind == "Preset" then
			if not (type(value) == "table" and value.part == "fx") then   -- 「光と効果だけ」は、色や素材にさわらない
				userCol = true
				clr("swatch", "gradp", "look")
			end
		elseif kind == "LookRaw" or (kind == "Look" and not userCol) then
			userCol = false
			clr("swatch", "gradp", "preset")
		elseif kind == "Look" or kind == "LookKeep" then
			clr("preset")
		end
	end
	onResettable(function() userCol = false end)
end

do
	local e = Lib.element(pages[7])
	e:title("視野 (FOV)")
	local cam = workspace.CurrentCamera
	local startFov = cam and math.clamp(math.floor(cam.FieldOfView + 0.5), 70, 120) or 70
	local fovS
	local function setFov(v)
		local cm = workspace.CurrentCamera
		if cm then cm.FieldOfView = v end
	end
	fovS = e:slider("視野 FOV", 70, 120, function(v) setFov(v) end, startFov, Color3.fromRGB(99, 102, 241), CYAN)
	e:button("FOVを70に戻す", function() fovS:set(70) setFov(70) end)
end

do
	local e = Lib.element(pages[8])
	e:title("マップを軽くする")
	local noteLbl = e:note("マップだけを軽くします。板・キャラにはさわりません。1個ずつ順番に実行するので重くなりにくく、OFFで元に戻ります。")
	local prog = e:glass(isMobile and 58 or 52)
	local progLbl = text(prog, "待機中", isMobile and 13 or 14, UDim2.fromOffset(12, 6), UDim2.new(1, -24, 0, 22))
	progLbl.TextTruncate = Enum.TextTruncate.AtEnd
	local barBg = mk("Frame", { BackgroundColor3 = WHITE, BackgroundTransparency = 0.8, BorderSizePixel = 0, Position = UDim2.new(0, 12, 1, -16), Size = UDim2.new(1, -24, 0, 6) }, prog)
	corner(barBg, 3)
	local barFill = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1) }, barBg)
	corner(barFill, 3)
	local barGrad = mk("UIGradient", { Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2) }, barFill)
	Lib.onTheme(function(a, b) barGrad.Color = ColorSequence.new(a, b) end)
	Opt.onStatus = function(txt, frac)
		progLbl.Text = txt
		if frac then Lib.tween(barFill, { Size = UDim2.fromScale(math.clamp(frac, 0, 1), 1) }, 0.3) end
	end

	e:title("項目 (ONにした順に1個ずつ実行)")
	local togs = {}
	for _, key in ipairs(Opt.ORDER) do
		togs[key] = e:toggle(Opt.LABEL[key], function(s) Opt.set(key, s) end, false)
	end
	e:title("まとめて")
	e:button("▶ 全部ON (順番に実行)", function()
		for _, key in ipairs(Opt.ORDER) do
			togs[key]:set(true)
			Opt.set(key, true)
		end
	end, Lib.ACCENT)
	e:button("⏹ 全部OFF (元に戻す)", function()
		for i = #Opt.ORDER, 1, -1 do
			local key = Opt.ORDER[i]
			togs[key]:set(false)
			Opt.set(key, false)
		end
	end)
	local tipLbl = e:note("「ぼかし系を切る」はブルーム(光のにじみ)を残すので、板のネオンの光り方は変わりません。「ブルーム・色補正を切る」を選ぶと、ネオンのにじみも消えます。「半透明の物を消す」「素材を単純化」「高画質テクスチャを外す」「メッシュを簡単に」「看板・名札を消す」「ループ音を止める」「画質を最低にする」は、見た目や音がだいぶ変わります。")

	e:title("板の動きを軽くする (この画面だけ)")
	local animDef = { flowMul = ANIMCFG.flowMul, flowFar = ANIMCFG.flowFar, sheenFar = ANIMCFG.sheenFar, nearN = ANIMCFG.nearN, flowFace = ANIMCFG.flowFace }
	local animOn = { eco = false, still = false, noSheen = false, noGuard = false }
	local function applyAnimCfg()
		ANIMCFG.flowMul = animOn.eco and 2 or animDef.flowMul
		ANIMCFG.nearN = animOn.eco and 3 or animDef.nearN
		ANIMCFG.flowFar = animOn.eco and 120 or animDef.flowFar
		ANIMCFG.sheenFar = animOn.noSheen and 0 or (animOn.eco and 60 or animDef.sheenFar)
		ANIMCFG.flowFace = (not animOn.still) and animDef.flowFace or false
		ANIMCFG.glowGuard = not animOn.noGuard
	end
	e:toggle("流れ・光の更新を控えめに", function(sv) animOn.eco = sv applyAnimCfg() end, false)
	e:toggle("流れる色を止める (いちばん軽い)", function(sv) animOn.still = sv applyAnimCfg() end, false)
	e:toggle("光の帯を止める", function(sv) animOn.noSheen = sv applyAnimCfg() end, false)
	e:toggle("速く動く板の光の補正を止める", function(sv) animOn.noGuard = sv applyAnimCfg() end, false)
	local tip2Lbl = e:note("「控えめに」は、遠い板や数の多い板の流れ・光の更新を減らします。「流れる色を止める」は、流れる色が止まって見えます (板は元のまま)。「光の補正」は、板を速く動かした時に光が置き去りになって見えるのを、少しおさえます。")
end

do
	local e = Lib.element(pages[9])
	e:title("透明度・大きさ")
	local alphaS = e:slider("透明度", 0, 0.6, function(v)
		uiCfg.alpha = v
		if isOpen then win.GroupTransparency = v end
	end, 0)
	local bgAlphaS = e:slider("背景透け", 0, 0.85, function(v)
		uiCfg.bgAlpha = v
		bg.BackgroundTransparency = v
	end, 0)
	local sizeS = e:slider("大きさ", 0.6, 1.4, function(v, released)
		uiCfg.size = v
		if released and isOpen then
			fit()
			Lib.tween(winScale, { Scale = fitScale }, 0.35)
		end
	end, 1)

	e:title("テーマ色")
	local accCols = LAY.swCols
	local accRow = e:row(gridHeight(#ACCENTS, accCols, 34, 8))
	grid(accRow, LAY.cw(accCols), 34, 8, 8)
	local accStrokes = {}
	for i, a in ipairs(ACCENTS) do
		local b = mk("TextButton", { AutoButtonColor = false, BorderSizePixel = 0, Text = "", BackgroundColor3 = WHITE, LayoutOrder = i }, accRow)
		corner(b, 11)
		mk("UIGradient", { Rotation = 35, Color = ColorSequence.new(a[2], a[3]) }, b)
		accStrokes[i] = stroke(b, 0.55, WHITE, 1.5)
		Lib.juice(b)
		b.MouseButton1Click:Connect(function() applyAccent(i) end)
	end
	local lastHue = 0
	local hueS = e:slider("好きな色", 0, 1, function(v, released)
		local now = os.clock()
		if released or now - lastHue > 0.08 then
			lastHue = now
			applyAccent(0, Color3.fromHSV(v, 0.55, 1), Color3.fromHSV((v + 0.12) % 1, 0.6, 1))
		end
	end, 0.58, nil, nil, hueSeq())

	e:title("背景スタイル")
	local stCols = LAY.cols(LAY.NARROW and 100 or 110)
	local stCW = LAY.cw(stCols)
	local stRow = e:row(gridHeight(#STYLES, stCols, 66, 8))
	grid(stRow, stCW, 66, 8, 8)
	local styleStrokes = {}
	for i, st in ipairs(STYLES) do
		local b = mk("TextButton", { AutoButtonColor = false, Text = "", LayoutOrder = i }, stRow)
		Lib.glass(b, 0.84, 14)
		styleStrokes[i] = b:FindFirstChildOfClass("UIStroke")
		local sw = mk("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 0, 32) }, b)
		corner(sw, 8)
		mk("UIGradient", { Rotation = 20, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, st.bg[1]), ColorSequenceKeypoint.new(0.55, st.bg[2]), ColorSequenceKeypoint.new(1, st.bg[3]) }) }, sw)
		text(b, st.icon .. " " .. st.name, isMobile and 12 or 13, UDim2.fromOffset(0, 40), UDim2.new(1, 0, 0, 22), Enum.TextXAlignment.Center)
		Lib.juice(b)
		b.MouseButton1Click:Connect(function() applyStyle(i) end)
	end
	local amountS = e:slider("量", 0, 1, function(v) UIFX.setAmount(v) end, 0.6, Color3.fromRGB(99, 102, 241), CYAN)
	local speedS = e:slider("速さ", 0.3, 2.5, function(v) UIFX.setSpeed(v) end, 1, Color3.fromRGB(99, 102, 241), CYAN)

	e:title("動き")
	local blobT = e:toggle("ふわふわ光", function(s)
		blobEnabled = s
		blobsOn(isOpen)
	end, true)
	local spinT = e:toggle("回転アニメ", function(s)
		spinOn = s
		for k, t in ipairs(spinTw) do
			if not s then t:Pause() elseif k == 1 or isOpen then t:Play() end   -- (タイトルの回転は、窓が開いている間だけ)
		end
	end, true)
	local juiceT = e:toggle("ぽよぽよ拡大", function(s) Lib.juiceOn = s end, true)

	e:button("UI設定を初期に戻す", function() resetUISettings() end)

	resetUISettings = function()
		uiCfg.alpha, uiCfg.bgAlpha, uiCfg.size = 0, 0, 1
		alphaS:set(0) bgAlphaS:set(0) sizeS:set(1)
		if isOpen then
			win.GroupTransparency = 0
			fit()
			Lib.tween(winScale, { Scale = fitScale }, 0.35)
		end
		bg.BackgroundTransparency = 0
		applyAccent(1)
		hueS:set(0.58)
		applyStyle(1)
		amountS:set(0.6) UIFX.setAmount(0.6)
		speedS:set(1) UIFX.setSpeed(1)
		blobT:set(true) blobEnabled = true
		spinT:set(true)
		spinOn = true
		for k, t in ipairs(spinTw) do
			if k == 1 or isOpen then t:Play() end
		end
		juiceT:set(true) Lib.juiceOn = true
		blobsOn(isOpen)
	end

	local accIdx, styleIdx = 1, 1
	local function mark()
		for i, st in ipairs(accStrokes) do
			st.Transparency = (i == accIdx) and 0 or 0.55
			st.Thickness = (i == accIdx) and 3 or 1.5
		end
		for i, st in ipairs(styleStrokes) do
			st.Transparency = (i == styleIdx) and 0 or 0.58
			st.Color = (i == styleIdx) and Lib.ACCENT or Lib.GRAY
			st.Thickness = (i == styleIdx) and 2.5 or 1
		end
	end
	Lib.onTheme(function() mark() end)
	applyAccent = function(i, a, b)
		accIdx = i
		if i > 0 then
			a, b = ACCENTS[i][2], ACCENTS[i][3]
		end
		Lib.setAccent(a, b)
		mark()
	end
	applyStyle = function(i)
		styleIdx = i
		local st = STYLES[i]
		bgFadeId = bgFadeId + 1
		local myId = bgFadeId
		local from = curBg
		local to = st.bg
		task.spawn(function()
			local t0 = os.clock()
			while myId == bgFadeId do
				local k = math.clamp((os.clock() - t0) / 0.8, 0, 1)
				local ease = 1 - (1 - k) ^ 3
				curBg = { from[1]:Lerp(to[1], ease), from[2]:Lerp(to[2], ease), from[3]:Lerp(to[3], ease) }
				bgGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, curBg[1]), ColorSequenceKeypoint.new(0.55, curBg[2]), ColorSequenceKeypoint.new(1, curBg[3]) })
				if k >= 1 then break end
				RunService.Heartbeat:Wait()
			end
		end)
		blobStyleOn = st.blobs ~= nil
		if st.blobs then
			local bl = { blob1, blob2, blob3 }
			for k = 1, 3 do
				Lib.tween(bl[k], { BackgroundColor3 = st.blobs[k][1], BackgroundTransparency = st.blobs[k][2] }, 0.8)
			end
		end
		blobsOn(isOpen)
		UIFX.setStyle(st.fx)
		mark()
	end
	mark()
end

local SN = {}   -- 「その他」の切り替えバーまわり (メインのローカル変数をふやさないため、1つの表にまとめる)
local tabs = { {"🏠", "ホーム", 10}, {"🎨", "色", 1}, {"🧱", "素材", 2}, {"✨", "プリセット", 3}, {"💎", "質感", 4}, {"💡", "光", 5}, {"🌈", "効果", 6}, {"🌄", "背景", 11}, {"🌿", "シェーダー", 12}, {"⚙️", "その他", 0} }
SN.OTHER = 10
SN.SUBS = { 7, 8, 13, 9 }   -- 「その他」の中のページ (視野 / 軽量化 / 高画質化 / UI設定)
SN.NAMES = { "👁 視野", "🚀 軽量化", "✨ 高画質化", "🎨 UI設定" }
local tabBtns = {}

local navBar = mk("ScrollingFrame", { Name = "SubNav", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollBarThickness = 0, ElasticBehavior = Enum.ElasticBehavior.Never, Position = UDim2.fromOffset(10, 8), Size = UDim2.new(1, -22, 0, 32), Visible = false }, UIs.pageHost)
mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, navBar)
local subBtns = {}
local curTab, curSub = 1, 1

do
	local e = Lib.element(pages[10])
	local CARD_H = LAY.NARROW and 88 or 96
	local card = e:row(CARD_H)
	Lib.glass(card, 0.82, 18)
	local AV = LAY.NARROW and 60 or 68
	local avFrame = mk("Frame", { BackgroundColor3 = WHITE, BackgroundTransparency = 0.75, BorderSizePixel = 0, Position = UDim2.fromOffset(14, (CARD_H - AV) / 2), Size = UDim2.fromOffset(AV, AV) }, card)
	corner(avFrame, AV / 2)
	local avStroke = stroke(avFrame, 0, ACCENT, 3)
	Lib.onTheme(function(a) avStroke.Color = a end)
	local initial = text(avFrame, string.upper(string.sub(lp.Name, 1, 1)), math.floor(AV * 0.45), UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.TextXAlignment.Center)
	local avImg = mk("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, ImageTransparency = 1 }, avFrame)
	corner(avImg, AV / 2)
	local nameX = 14 + AV + 14
	local nameY = LAY.NARROW and 11 or 12
	local dispLbl = text(card, lp.DisplayName, LAY.NARROW and 19 or 22, UDim2.fromOffset(nameX, nameY), UDim2.new(1, -nameX - 12, 0, 28))
	dispLbl.TextTruncate = Enum.TextTruncate.AtEnd
	local idLbl = text(card, "@" .. lp.Name, LAY.NARROW and 14 or 16, UDim2.fromOffset(nameX, nameY + 29), UDim2.new(1, -nameX - 12, 0, 20), nil, CYAN)
	idLbl.TextTruncate = Enum.TextTruncate.AtEnd
	text(card, "UserId " .. tostring(lp.UserId), 12, UDim2.fromOffset(nameX, nameY + 51), UDim2.new(1, -nameX - 12, 0, 16), nil, SOFT)
	task.spawn(function()
		for _ = 1, 6 do
			local ok, img, ready = pcall(function()
				return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
			end)
			if ok and type(img) == "string" and img ~= "" then
				avImg.Image = img
				Lib.tween(avImg, { ImageTransparency = 0 }, 0.6)
				Lib.tween(initial, { TextTransparency = 1 }, 0.4)
				if ready ~= false then break end
			end
			task.wait(1.5)
		end
	end)

	e:title("板の検出")
	local rowH = isMobile and 40 or 36
	local r = e:glass(rowH)
	text(r, "見るフォルダ", LAY.NARROW and 13 or 14, UDim2.fromOffset(12, 0), UDim2.new(0.34, 0, 1, 0), nil, SOFT)
	local vFolder = text(r, toyFolderName(), LAY.NARROW and 13 or 14, UDim2.new(0.34, 0, 0, 0), UDim2.new(0.66, -12, 1, 0), Enum.TextXAlignment.Right)
	vFolder.TextTruncate = Enum.TextTruncate.AtEnd
	local r2 = e:glass(rowH)
	text(r2, "見つかった板", LAY.NARROW and 13 or 14, UDim2.fromOffset(12, 0), UDim2.new(0.34, 0, 1, 0), nil, SOFT)
	local vBoards = text(r2, "", LAY.NARROW and 13 or 14, UDim2.new(0.34, 0, 0, 0), UDim2.new(0.66, -12, 1, 0), Enum.TextXAlignment.Right)
	vBoards.TextTruncate = Enum.TextTruncate.AtEnd
	homeInfo = function()
		vFolder.Text = toyFolderName()
		local n = 0
		for _ in pairs(seenMap) do n = n + 1 end
		vBoards.Text = n > 0 and (n .. " 枚") or "まだありません"
		vBoards.TextColor3 = n > 0 and Color3.fromRGB(110, 231, 183) or Color3.fromRGB(253, 224, 71)
	end
	homeInfo()

	e:title("つかう")
	local brow = e:row(LAY.NARROW and 120 or 88)   -- (せまい画面は、上から アイコン / 名前 / 説明 の順にならべる)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, brow)
	local function bigBtn(order, icon, name, sub, cb)
		local b = mk("TextButton", { Name = name, AutoButtonColor = false, Text = "", LayoutOrder = order, Size = UDim2.new(0.5, -5, 1, 0) }, brow)
		Lib.glass(b, 0.8, 16)
		local grad = mk("UIGradient", { Rotation = 35, Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0.82) }) }, b)
		Lib.onTheme(function(x, y) grad.Color = ColorSequence.new(x, y) end)
		local nameLbl, subLbl
		if LAY.NARROW then
			text(b, icon, 24, UDim2.fromOffset(10, 6), UDim2.fromOffset(30, 30), Enum.TextXAlignment.Center)
			nameLbl = text(b, name, 16, UDim2.fromOffset(12, 36), UDim2.new(1, -20, 0, 24))
			subLbl = text(b, sub, 12, UDim2.fromOffset(12, 62), UDim2.new(1, -24, 0, 54), nil, SOFT)
		else
			text(b, icon, 30, UDim2.fromOffset(8, 6), UDim2.fromOffset(40, 38), Enum.TextXAlignment.Center)
			nameLbl = text(b, name, 18, UDim2.fromOffset(56, 10), UDim2.new(1, -64, 0, 26))
			subLbl = text(b, sub, 12, UDim2.fromOffset(12, 46), UDim2.new(1, -24, 0, 36), nil, SOFT)
		end
		nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
		subLbl.TextWrapped = true
		subLbl.TextYAlignment = Enum.TextYAlignment.Top
		Lib.juice(b)
		b.MouseButton1Click:Connect(function() pcall(cb) end)
		return nameLbl
	end
	local pvName = bigBtn(1, "👁", "プレビュー", "板の3Dモデルで、色や素材を試せます。", function() if UIs.togglePreview then UIs.togglePreview() end end)
	bigBtn(2, "❓", "ヘルプ", "ページごとの説明と、ボタンの使い方。", function() if UIs.openHelp then UIs.openHelp() end end)
	UIs.homePreviewLabel = function(open)
		pvName.Text = open and (LAY.NARROW and "閉じる" or "プレビューを閉じる") or "プレビュー"
		if UIs.top and UIs.top.pv and not LAY.SHORT then UIs.top.pv.Text = open and "👁 閉じる" or "👁 プレビュー" end
	end

	e:title("はじめかた")
	e:note("① 下のバーで、変える板を選ぶ (板を出すと「板1」が出ます)\n② 左のページで、色・素材・光などのボタンを押す。押した瞬間に板へ反映されます\n③ 気に入ったら「📌 永久保存」。これから出す板にも自動で付きます", Color3.fromRGB(233, 228, 255))
end
SN.ts = isMobile and 13 or 15
SN.w, SN.total = {}, 0
for j, nm in ipairs(SN.NAMES) do
	SN.w[j] = math.floor(Lib.textW(nm, SN.ts)) + 24
	SN.total = SN.total + SN.w[j] + 6
end
SN.scroll = (SN.total - 6 > LAY.PAGE_W)
SN.hintR = mk("TextLabel", { Name = "SubHintR", BackgroundTransparency = 1, Text = "›", TextSize = 22, FontFace = FONT, TextColor3 = WHITE, TextTransparency = 0.2, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 8), Size = UDim2.fromOffset(16, 32), Visible = false, ZIndex = 6 }, UIs.pageHost)
SN.hintL = mk("TextLabel", { Name = "SubHintL", BackgroundTransparency = 1, Text = "‹", TextSize = 22, FontFace = FONT, TextColor3 = WHITE, TextTransparency = 0.2, Position = UDim2.fromOffset(10, 8), Size = UDim2.fromOffset(16, 32), Visible = false, ZIndex = 6 }, UIs.pageHost)
function SN.hints()   -- 見切れているほうに、矢印を出す
	local show = navBar.Visible and SN.scroll
	local x, vw, cw = navBar.CanvasPosition.X, navBar.AbsoluteSize.X, navBar.AbsoluteCanvasSize.X
	SN.hintR.Visible = show and (x + vw < cw - 2)
	SN.hintL.Visible = show and (x > 2)
end
if SN.scroll then
	navBar.ScrollBarThickness = 2
	navBar.ScrollBarImageColor3 = WHITE
	navBar.ScrollBarImageTransparency = 0.45
	navBar:GetPropertyChangedSignal("CanvasPosition"):Connect(SN.hints)
	navBar:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(SN.hints)
end
local function showSub(k)
	curSub = k
	for j, pg in ipairs(SN.SUBS) do
		local on = (curTab == SN.OTHER and j == k)
		pages[pg].Visible = on
		local active = (j == k)
		Lib.tween(subBtns[j], { BackgroundColor3 = active and Lib.ACCENT or WHITE, BackgroundTransparency = active and 0.15 or 0.88 }, 0.25)
	end
	if curTab == SN.OTHER then
		UIs.runLazy(SN.SUBS[k])
		local f = UIs.pageShown[SN.SUBS[k]]
		if f then pcall(f) end
		if SN.scroll then   -- 選んだボタンが見切れていたら、見えるところまでずらす (長さはぜんぶ「画面の部品の大きさ」で数える)
			local left = 0
			for j = 1, k - 1 do left = left + SN.w[j] + 6 end
			local right = left + SN.w[k]
			local cx, vw = navBar.CanvasPosition.X, LAY.PAGE_W
			if left < cx then
				navBar.CanvasPosition = Vector2.new(math.max(0, left - 20), 0)
			elseif right > cx + vw then
				navBar.CanvasPosition = Vector2.new(right - vw + 20, 0)
			end
		end
	end
	pcall(SN.hints)
end
for j, nm in ipairs(SN.NAMES) do
	local size = SN.scroll and UDim2.fromOffset(SN.w[j], 32) or UDim2.new(1 / #SN.NAMES, -6 * (#SN.NAMES - 1) / #SN.NAMES, 1, 0)
	local b = mk("TextButton", { Name = "Sub" .. j, AutoButtonColor = false, Text = nm, TextSize = SN.ts, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = j, Size = size }, navBar)
	Lib.glass(b, 0.88, 10)
	Lib.juice(b)
	b.MouseButton1Click:Connect(function() showSub(j) end)
	subBtns[j] = b
end

UIs.pageTabs = { 1, 2, 3, 4, 5, 6, 10, 11, 12 }
local function showTab(i)
	local changed = (curTab ~= i)
	curTab = i
	local want = tabs[i][3]
	for _, j in ipairs(UIs.pageTabs) do pages[j].Visible = (j == want) end
	if want > 0 then UIs.runLazy(want) end   -- 数の多い一覧は、そのページを初めて開いた時に少しずつ作る
	if want > 0 and UIs.pageShown[want] then pcall(UIs.pageShown[want]) end   -- ページを開くたびにする作業 (草の数を数えなおす など)
	navBar.Visible = (i == SN.OTHER)
	showSub(curSub)
	if want > 0 and changed then
		local pg = pages[want]
		pg.Position = UDim2.fromOffset(18, 0)
		Lib.tween(pg, { Position = UDim2.fromOffset(0, 0) }, 0.4)
	end
	if i == 1 and homeInfo then pcall(homeInfo) end
	if UIs.searchShown then pcall(UIs.searchShown) end   -- 検索バー: そのページで打った言葉と見本の文字にする
	for j, b in ipairs(tabBtns) do
		local active = (j == i)
		Lib.tween(b, { BackgroundColor3 = active and Lib.ACCENT or WHITE, BackgroundTransparency = active and 0.15 or 0.9 }, 0.3)
	end
	pcall(function()
		local tb = tabBtns[i]
		if not tb then return end
		if LAY.SHORT then
			local left = 0
			for j = 1, i - 1 do left = left + tabBtns[j].Size.X.Offset + 4 end
			local right = left + tb.Size.X.Offset
			local cx = side.CanvasPosition.X
			if left < cx then
				side.CanvasPosition = Vector2.new(math.max(0, left - 20), 0)
			elseif right > cx + LAY.STRIP_W then
				side.CanvasPosition = Vector2.new(right - LAY.STRIP_W + 20, 0)
			end
		else
			local top = 8 + (i - 1) * (LAY.TAB_H + 4)
			local bot = top + LAY.TAB_H
			local cy = side.CanvasPosition.Y
			if top < cy + 4 then
				side.CanvasPosition = Vector2.new(0, math.max(0, top - 8))
			elseif bot > cy + LAY.BODY_H - 8 then
				side.CanvasPosition = Vector2.new(0, bot - LAY.BODY_H + 12)
			end
		end
	end)
end

Lib.onTheme(function(a, b)
	toggleGrad.Color = ColorSequence.new(a:Lerp(Color3.new(0, 0, 0), 0.25), b:Lerp(Color3.new(0, 0, 0), 0.1))
	ringGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, a:Lerp(WHITE, 0.4)), ColorSequenceKeypoint.new(0.5, b:Lerp(WHITE, 0.2)), ColorSequenceKeypoint.new(1, a:Lerp(WHITE, 0.4)) })
	titleGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, WHITE), ColorSequenceKeypoint.new(0.5, a:Lerp(WHITE, 0.3)), ColorSequenceKeypoint.new(1, WHITE) })
	winStrokeGrad.Color = ColorSequence.new(WHITE, b)
	for j, tb in ipairs(tabBtns) do
		if j == curTab then tb.BackgroundColor3 = a end
	end
	for j, sb in ipairs(subBtns) do
		if j == curSub then sb.BackgroundColor3 = a end
	end
	for _, c in pairs(chips) do
		if c.active then c.btn.BackgroundColor3 = a end
	end
end)
for i, t in ipairs(tabs) do
	local b
	if LAY.SHORT then
		local label = t[1] .. " " .. t[2]   -- 横持ちスマホ: 帯にぜんぶ入らなくても、絵文字と名前は両方出す (入りきらない分は、よこにスクロールする)
		b = mk("TextButton", { Name = "Tab" .. i, AutoButtonColor = false, Text = label, TextSize = 13, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = i, Size = UDim2.fromOffset(math.floor(Lib.textW(label, 13)) + 26, 32) }, side)
		Lib.glass(b, 0.9, 16)
	elseif LAY.NARROW then
		b = mk("TextButton", { Name = "Tab" .. i, AutoButtonColor = false, Text = "", LayoutOrder = i, Size = UDim2.new(1, 0, 0, LAY.TAB_H) }, side)
		Lib.glass(b, 0.9, 12)
		text(b, t[1], 20, UDim2.fromOffset(0, 3), UDim2.new(1, 0, 0, 24), Enum.TextXAlignment.Center)
		text(b, t[2], 11, UDim2.fromOffset(0, 29), UDim2.new(1, 0, 0, 16), Enum.TextXAlignment.Center)
	else
		b = mk("TextButton", { Name = "Tab" .. i, AutoButtonColor = false, Text = t[1] .. "  " .. t[2], TextSize = 15, FontFace = FONT, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = i, Size = UDim2.new(1, 0, 0, LAY.TAB_H) }, side)
		Lib.glass(b, 0.9, 12)
		mk("UIPadding", { PaddingLeft = UDim.new(0, 12) }, b)
	end
	Lib.juice(b)
	b.MouseButton1Click:Connect(function() showTab(i) end)
	tabBtns[i] = b
end

do
	local Search = Lib.Search
	local SB = { q = {}, token = 0, status = {}, dirty = {}, textCache = setmetatable({}, { __mode = "k" }) }
	UIs.sb = SB

	local ROWCLASS = { Frame = true, TextLabel = true, TextButton = true, TextBox = true, ImageLabel = true, ImageButton = true, ScrollingFrame = true, CanvasGroup = true }
	local NOISE = { ["ON"] = true, ["OFF"] = true, ["✔"] = true, ["‹"] = true, ["›"] = true, ["✕"] = true }
	local SUB_SHORT = { "視野", "軽量化", "高画質化", "UI設定" }

	local HINT = {
		{ "ホームの項目", "プレビュー / ヘルプ" },
		{ "色・色の調整", "赤 / 色相 / 16進数" },
		{ "素材", "金 / ルビー / ネオン / oak" },
		{ "プリセット", "火 / ドラゴン / neon" },
		{ "質感・ツヤ・映り込み", "ツヤ / 鏡 / さび" },
		{ "光・明滅・色の動き", "ネオン / 点滅 / 速さ" },
		{ "効果", "炎 / 煙 / 紙吹雪" },
		{ "空・時刻・背景", "オーロラ / 夕焼け / 星" },
		{ "地面の色・シェーダー・季節", "水たまり / 春 / 雪" },
		{ "視野・軽量化・高画質化・UI設定", "FPS / 画質 / 透明度" },
	}

	local searchBar = mk("Frame", { Name = "SearchBar", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(10, 6), Size = UDim2.new(1, -22, 0, LAY.SB_H) }, content)
	Lib.glass(searchBar, 0.85, 12)
	local TS = LAY.SHORT and 13 or (isMobile and 15 or 14)
	local box = mk("TextBox", {
		Name = "SearchBox", Text = "", PlaceholderText = "", PlaceholderColor3 = Color3.fromRGB(190, 185, 225), ClearTextOnFocus = false, TextColor3 = WHITE,
		TextSize = TS, FontFace = FONT, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -52, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd,
	}, searchBar)
	local clr = mk("TextButton", {
		Name = "SearchClear", AutoButtonColor = false, Text = "✕", TextSize = 16, FontFace = FONT, TextColor3 = WHITE, BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -4, 0.5, 0), Size = UDim2.fromOffset(36, math.min(LAY.SB_H - 4, 32)), Visible = false,
	}, searchBar)
	UIs.sbox = box

	local function placeholderFor(i)
		local h = HINT[i] or HINT[1]
		local avail = LAY.PAGE_W - 12 - 44
		local first = string.match(h[2], "^%s*([^/]-)%s*/") or h[2]
		local cands = {
			"🔎 " .. h[1] .. "をさがす (例: " .. h[2] .. ")",
			"🔎 " .. h[1] .. "をさがす (例: " .. first .. ")",
			"🔎 " .. h[1] .. "をさがす",
			"🔎 さがす",
		}
		for _, c in ipairs(cands) do
			if Lib.textW(c, TS) <= avail then return c end
		end
		return cands[#cands]
	end

	local function textOf(inst)   -- 部品の中の文字を、ぜんぶつなげる (数・ON/OFF・印は入れない)
		local hit = SB.textCache[inst]
		if hit then return hit end
		local parts = {}
		local function add(o)
			local c = o.ClassName
			if c == "TextLabel" or c == "TextButton" then
				local t = o.Text
				if type(t) == "string" and t ~= "" and not NOISE[t] and not tonumber(t) then parts[#parts + 1] = t end
			end
		end
		add(inst)
		for _, d in ipairs(inst:GetDescendants()) do add(d) end
		local t = table.concat(parts, " ")
		SB.textCache[inst] = t
		return t
	end
	local function lo(o)
		local v = o.LayoutOrder
		return type(v) == "number" and v or 0
	end
	local function collect(P)
		local rows = {}
		for i, ch in ipairs(P:GetChildren()) do
			if ROWCLASS[ch.ClassName] then rows[#rows + 1] = { ch, i } end
		end
		table.sort(rows, function(a, b)
			local la, lb = lo(a[1]), lo(b[1])
			if la ~= lb then return la < lb end
			return a[2] < b[2]
		end)
		local secs = {}
		local sec = { title = "", units = {}, supports = {}, grids = {}, flows = {}, groups = {} }
		secs[1] = sec
		local grids = {}
		for _, rr in ipairs(rows) do
			local r = rr[1]
			local m = Lib.meta[r]
			local k = m and m.k
			if k == "searchstatus" then
			elseif k == "title" then
				sec = { title = m.t or "", titleRow = r, units = {}, supports = {}, grids = {}, flows = {}, groups = {} }
				secs[#secs + 1] = sec
			elseif k == "note" or k == "info" or k == "filter" then
				sec.supports[#sec.supports + 1] = { row = r, kind = k }
			elseif k == "toggle" or k == "slider" or k == "button" then
				sec.units[#sec.units + 1] = { row = r, text = m.t or "", more = m.d }
			elseif k == "flow" then   -- ならんだ選びボタン (ツヤの種類・効果 など): 1つずつ出し入れする (折りかえしは、部品のほうで自動)
				local fl = { row = r, units = {} }
				sec.flows[#sec.flows + 1] = fl
				sec.groups[#sec.groups + 1] = fl
				for _, c in ipairs(r:GetChildren()) do
					if ROWCLASS[c.ClassName] then
						local cm = Lib.meta[c]
						local u = { row = c, text = (cm and cm.t) or textOf(c), more = cm and cm.d }
						fl.units[#fl.units + 1] = u
						sec.units[#sec.units + 1] = u
					end
				end
			elseif UIs.gridInfo[r] then
				grids[#grids + 1] = r
				sec.grids[#sec.grids + 1] = r
				local gl = { row = r, units = {} }
				sec.groups[#sec.groups + 1] = gl
				for _, c in ipairs(r:GetChildren()) do
					if ROWCLASS[c.ClassName] then
						local cm = Lib.meta[c]
						local u = { row = c, text = (cm and cm.t) or textOf(c), more = cm and cm.d, grid = r }
						gl.units[#gl.units + 1] = u
						sec.units[#sec.units + 1] = u
					end
				end
			else
				local t = textOf(r)
				if t ~= "" then
					sec.units[#sec.units + 1] = { row = r, text = t }
				else
					sec.supports[#sec.supports + 1] = { row = r, kind = "deco" }
				end
			end
		end
		return { secs = secs, grids = grids }
	end

	local function statusLabel(pg)
		local l = SB.status[pg]
		if l then return l end
		l = mk("TextLabel", {
			Name = "SearchStatus", BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = -1000, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0),
			Text = "", TextSize = 13, FontFace = FONT, TextColor3 = CYAN, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Visible = false,
		}, pages[pg])
		mk("UIPadding", { PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3), PaddingBottom = UDim.new(0, 4) }, l)
		Lib.meta[l] = { k = "searchstatus" }
		SB.status[pg] = l
		return l
	end
	local function setStatus(pg, t)
		local l = statusLabel(pg)
		if t and t ~= "" then
			l.Text = t
			l.Visible = true
		else
			l.Text = ""
			l.Visible = false
		end
	end

	local badges = {}
	local function setBadge(j, n)
		local b = badges[j]
		if not b then
			if not n then return end
			b = mk("TextLabel", {
				Name = "SearchCount", BackgroundColor3 = Color3.fromRGB(250, 204, 21), BackgroundTransparency = 0, BorderSizePixel = 0, Text = "", TextSize = 11, FontFace = FONT,
				TextColor3 = Color3.fromRGB(30, 27, 60), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -2, 0, 1), Size = UDim2.fromOffset(22, 16), Visible = false, ZIndex = 8,
			}, subBtns[j])
			corner(b, 8)
			badges[j] = b
		end
		b.Visible = (n ~= nil and n > 0)   -- (0件のページには、印を出さない)
		if n ~= nil then b.Text = tostring(n) end
	end

	local function pagesOf(tabIndex)
		if tabIndex == SN.OTHER then return SN.SUBS end
		return { tabs[tabIndex][3] }
	end
	local function clearPage(pg)
		if not SB.dirty[pg] then return end
		SB.dirty[pg] = nil
		local sc = collect(pages[pg])
		for _, sec in ipairs(sc.secs) do
			if sec.titleRow then UIs.vis(sec.titleRow, "q", true) end
			for _, sp in ipairs(sec.supports) do UIs.vis(sp.row, "q", true) end
			for _, u in ipairs(sec.units) do UIs.vis(u.row, "q", true) end
			for _, fl in ipairs(sec.flows) do UIs.vis(fl.row, "q", true) end
			for _, g in ipairs(sec.groups) do   -- 並びを、ふだんの順番にもどす
				for _, u in ipairs(g.units) do
					if UIs.sortKey[u.row] ~= nil then
						UIs.sortKey[u.row] = nil
						UIs.setOrder(u.row, nil)
					end
				end
			end
		end
		for _, g in ipairs(sc.grids) do UIs.reflow(g) end
		setStatus(pg, nil)
	end
	local function clearTab(tabIndex)
		for _, pg in ipairs(pagesOf(tabIndex)) do clearPage(pg) end
		if tabIndex == SN.OTHER then
			for j = 1, #SN.SUBS do setBadge(j, nil) end
		end
	end

	local function statusText(raw, info, counts)
		local q = "「" .. raw .. "」"
		local t
		if info.mode == "exact" then
			t = "🔎 " .. q .. ": " .. info.exact .. " 件 見つかりました"
			if info.shown > info.exact then t = t .. " (+ 近いもの " .. (info.shown - info.exact) .. " 件)" end
		elseif info.mode == "near" then
			t = "🔎 " .. q .. " にぴったりのものは無いので、近いもの " .. info.shown .. " 件を出しています。"
		elseif info.mode == "weak" then
			t = "🔎 " .. q .. " にぴったりのものは無いので、いちばん近そうなもの " .. info.shown .. " 件を出しています。"
		else
			t = "🔎 " .. q .. " に近いものが見つからなかったので、この画面の最初のものを出しています。"
		end
		if counts then
			local parts = {}
			for j, nm in ipairs(SUB_SHORT) do parts[#parts + 1] = nm .. " " .. counts[j] end
			t = t .. "\n" .. table.concat(parts, " / ")
		end
		return t
	end

	local function applyTab(tabIndex, typed)
		local raw = SB.q[tabIndex] or ""
		local Q = Search.query(raw)
		if Q.empty then
			clearTab(tabIndex)
			return
		end
		local plist = pagesOf(tabIndex)
		local busy = false
		for _, pg in ipairs(plist) do
			UIs.runLazy(pg)
			if UIs.lazyBusy[pg] then busy = true end
		end
		if busy then
			for _, pg in ipairs(plist) do setStatus(pg, "🔎 読みこみ中です… (少しお待ちください)") end
			return
		end
		local all, infos = {}, {}
		for _, pg in ipairs(plist) do
			local sc = collect(pages[pg])
			infos[pg] = sc
			for _, sec in ipairs(sc.secs) do
				for _, u in ipairs(sec.units) do
					u.sec = sec
					u.pg = pg
					all[#all + 1] = u
					u.i = #all
				end
			end
		end
		local scores = {}
		for i, u in ipairs(all) do scores[i] = Search.score(Q, u.text, u.sec.title, u.more) end
		local shown, info = Search.pick(scores, 150)
		for i, u in ipairs(all) do UIs.vis(u.row, "q", shown[i] == true) end
		for _, pg in ipairs(plist) do
			SB.dirty[pg] = true
			local sc = infos[pg]
			for _, sec in ipairs(sc.secs) do
				local any = false
				for _, u in ipairs(sec.units) do
					if shown[u.i] then any = true break end
				end
				for _, g in ipairs(sec.groups) do   -- 出ているカード・選びボタンを、点の高い順に並べる (おなじ点なら、ふだんの順番)
					local list = {}
					for _, u in ipairs(g.units) do
						if shown[u.i] then
							list[#list + 1] = u
							if UIs.base[u.row] == nil then UIs.base[u.row] = u.row.LayoutOrder end
							u.base = UIs.base[u.row]
						elseif UIs.sortKey[u.row] ~= nil then
							UIs.sortKey[u.row] = nil
							UIs.setOrder(u.row, nil)
						end
					end
					table.sort(list, function(a, b)
						local sa, sb = scores[a.i], scores[b.i]
						if sa ~= sb then return sa > sb end
						return a.base < b.base
					end)
					for k2, u in ipairs(list) do
						UIs.sortKey[u.row] = k2
						UIs.setOrder(u.row, nil)
					end
				end
				for _, fl in ipairs(sec.flows) do
					local fany = false
					for _, u in ipairs(fl.units) do
						if shown[u.i] then fany = true break end
					end
					UIs.vis(fl.row, "q", fany)
				end
				if sec.titleRow then UIs.vis(sec.titleRow, "q", any) end
				for _, sp in ipairs(sec.supports) do UIs.vis(sp.row, "q", any and (sp.kind == "info" or sp.kind == "filter")) end   -- (説明の欄と、分類のしぼりこみだけ残す。長い説明の文は、さがしている間はかくす)
			end
			for _, g in ipairs(sc.grids) do UIs.reflow(g) end
		end
		local counts
		if tabIndex == SN.OTHER then
			counts = {}
			local bestAt, bestScore = nil, 0
			for j, pg in ipairs(SN.SUBS) do
				local n, top = 0, 0
				for i, u in ipairs(all) do
					if u.pg == pg then
						if scores[i] >= 0.5 then n = n + 1 end
						if scores[i] > top then top = scores[i] end
					end
				end
				counts[j] = n
				setBadge(j, n)
				if top > bestScore then bestAt, bestScore = j, top end
			end
			if typed and bestAt and counts[curSub] == 0 and counts[bestAt] > 0 then showSub(bestAt) end
		end
		local txt = statusText(raw, info, counts)
		for _, pg in ipairs(plist) do setStatus(pg, txt) end
		if typed then
			for _, pg in ipairs(plist) do pages[pg].CanvasPosition = Vector2.new(0, 0) end
		end
		SB.last = { tab = tabIndex, info = info, n = #all }
	end
	UIs.searchApply = function(tabIndex) applyTab(tabIndex or curTab, false) end
	SB.collect = collect   -- (テスト用)

	box:GetPropertyChangedSignal("Text"):Connect(function()
		local t = box.Text
		clr.Visible = (t ~= "")
		if t == (SB.q[curTab] or "") then return end   -- (ページを切りかえて、こちらから文字を入れなおしただけの時は、何もしない)
		SB.q[curTab] = t
		SB.token = SB.token + 1
		local my = SB.token
		if Search.query(t).empty then
			applyTab(curTab, true)   -- 空にした時は、すぐ元にもどす
			return
		end
		task.delay(0.12, function()   -- 打っている間は、少し待つ (1文字ごとに、ぜんぶやりなおさない)
			if my == SB.token then applyTab(curTab, true) end
		end)
	end)
	box.FocusLost:Connect(function(enter)
		if enter then
			SB.token = SB.token + 1
			applyTab(curTab, true)
		end
	end)
	clr.MouseButton1Click:Connect(function() box.Text = "" end)
	Lib.juice(clr)

	UIs.searchShown = function()
		local want = SB.q[curTab] or ""
		if box.Text ~= want then box.Text = want end
		box.PlaceholderText = placeholderFor(curTab)
		clr.Visible = (want ~= "")
		SB.token = SB.token + 1
		if want ~= "" then applyTab(curTab, false) end
	end
	UIs.lazyDone = function(page)
		local q = SB.q[curTab]
		if not q or q == "" then return end
		for _, pg in ipairs(pagesOf(curTab)) do
			if pg == page then
				applyTab(curTab, false)
				return
			end
		end
	end
	UIs.searchShown()
end

fit = function()
	local vp = gui.AbsoluteSize
	local mg = isMobile and 12 or 48   -- (スマホは画面がせまいので、まわりの余白を小さくして、文字を大きく保つ)
	local base = math.clamp(math.min((vp.X - mg) / W, (vp.Y - mg) / H), 0.4, 1)
	local cap = math.max(math.min((vp.X - 16) / W, (vp.Y - 16) / H), base)   -- 画面に収まる最大
	fitScale = math.clamp(base * uiCfg.size, 0.3, cap)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
	if isOpen then
		fit()
		Lib.tween(winScale, { Scale = fitScale }, 0.3)
	end
end)

local function setOpen(open)
	if open == isOpen then return end
	isOpen = open
	if open then
		fit()
		refresh()
		win.Visible = true
		winScale.Scale = 0.9 * fitScale
		blobsOn(true)
		UIFX.start()
		if spinOn and spinTw[2] then spinTw[2]:Play() end
		Lib.tween(winScale, { Scale = fitScale }, 0.6)
		Lib.tween(win, { GroupTransparency = uiCfg.alpha }, 0.4)
	else
		selVisuals()
		Lib.tween(winScale, { Scale = 0.9 * fitScale }, 0.4)
		local t = Lib.tween(win, { GroupTransparency = 1 }, 0.3)
		t.Completed:Connect(function()
			if not isOpen then
				win.Visible = false
				blobsOn(false)
				UIFX.stop()
				if spinTw[2] then spinTw[2]:Pause() end   -- 窓が閉じている間は、タイトルの回転も止める
			end
		end)
	end
end

Lib.drag(toggle, toggle, function() if UIs.helpOpen then return end setOpen(not isOpen) end)
Lib.drag(topbar, win)
closeBtn.MouseButton1Click:Connect(function() setOpen(false) end)
resetBtn.MouseButton1Click:Connect(function()
	send("Reset", nil)
	for _, fn in ipairs(resetters) do pcall(fn) end
end)
saveBtn.MouseButton1Click:Connect(function()
	local idx = selected
	if not idx then return end
	dirty[idx] = nil
	flashUntil = 0
	selVisuals()
	Lib.notif(gui, "保存しました ✔", 1.6)
end)

permBtn.MouseButton1Click:Connect(function()
	if permanentOps then   -- 保存中にもう一度押すと解除
		permanentOps = nil
		updatePerm()
		Lib.notif(gui, "永久保存を解除しました (これから出す板には反映しません)", 2.2)
		return
	end
	if UIs.pv.model then   -- プレビュー中のプレビューの板は、本物の板ではないので、永久保存にはできない
		Lib.notif(gui, "プレビュー中は永久保存できません (プレビューを閉じてから押してね)", 2.2)
		return
	end
	local model = selected and seenMap[selected]
	local r = model and recipe[model]
	if not r or #r == 0 then
		Lib.notif(gui, "先に色や素材を変えてから押してね", 1.8)
		return
	end
	local copy = {}
	for k, op in ipairs(r) do copy[k] = { op[1], op[2] } end
	permanentOps = copy
	updatePerm()
	Lib.notif(gui, "永久保存しました 📌 これから出す板に自動で反映します (もう一度押すと解除)", 2.6)
end)

ringGrad.Rotation = 0
spinTw[1] = TweenService:Create(ringGrad, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), { Rotation = 360 })
spinTw[2] = TweenService:Create(titleGrad, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), { Rotation = 360 })
spinTw[1]:Play()   -- (リングは、開閉ボタンのまわりでいつも回る。タイトルの回転は、窓を開いた時に始める)

local function onBoardAdded(m)
	if not isMyBoard(m) then return end
	if isOpen then
		task.delay(0.5, refresh)
		task.delay(1.5, refresh)
	end
	if permanentOps then
		local ops = {}
		for k, op in ipairs(permanentOps) do ops[k] = { op[1], op[2] } end
		task.spawn(function()
			local t0 = os.clock()
			while not m:FindFirstChildWhichIsA("BasePart") do
				if not m.Parent or os.clock() - t0 > 3 then return end
				RunService.Heartbeat:Wait()
			end
			task.wait(0.15)   -- 中身が出そろうのを少し待つ
			if not permanentOps or not m.Parent or not isMyBoard(m) then return end   -- 待っている間に解除された/消えた
			sendMany(m, ops, true)
		end)
	end
end
local folderConns, watchedFolder = {}, nil
local function unwatchFolder()
	for _, c in ipairs(folderConns) do pcall(function() c:Disconnect() end) end
	folderConns, watchedFolder = {}, nil
end
local function watchFolder(f)
	unwatchFolder()
	if not f then return end
	watchedFolder = f
	folderConns[1] = f.ChildAdded:Connect(onBoardAdded)
	folderConns[2] = f.ChildRemoved:Connect(function(m)
		if isOpen and m.Name == "PalletLightBrown" then task.delay(0.1, refresh) end
	end)
end
watchFolder(myFolder())
workspace.ChildAdded:Connect(function(c)
	if c.Name ~= toyFolderName() then return end
	watchFolder(c)
	for _, m in ipairs(c:GetChildren()) do onBoardAdded(m) end   -- 板が入ったままフォルダが出来た時も、取りこぼさない
	if isOpen then task.delay(0.3, refresh) end
end)
workspace.ChildRemoved:Connect(function(c)
	if c.Name ~= toyFolderName() then return end
	if c == watchedFolder then unwatchFolder() end
	if isOpen then task.delay(0.1, refresh) end
end)

showTab(1)
local HELP_DATA = (function()
local CAT = ENG.CAT
local HP = {}
local function lineOf(m, labelOf) return (labelOf and labelOf(m) or m.label) .. " — " .. m.desc end
local function lines(list, labelOf)
	local out = {}
	for _, m in ipairs(list) do out[#out + 1] = lineOf(m, labelOf) end
	return table.concat(out, "\n")
end
local function ofCat(list, key)   -- いちばん最初の分類の文字が key のもの
	local r = {}
	for _, m in ipairs(list) do
		if string.sub(m.cats, 1, 1) == key then r[#r + 1] = m end
	end
	return r
end
local function sample(list, k, labelOf)   -- 一覧のはじめの数個の名前 (グループの要約に使う)
	local out = {}
	for i = 1, math.min(k, #list) do out[i] = labelOf and labelOf(list[i]) or list[i].label end
	return table.concat(out, "・") .. (#list > k and " ほか" or "")
end
local function itemsOf(names, descs)   -- 名前の配列と説明の配列を、項目の並びにする
	local out = {}
	for i, nm in ipairs(names) do out[i] = { nm, descs[i] or "" } end
	return out
end

function HP.material()
	local mats = {}
	for _, m in ipairs(CAT.MATS) do
		if LOOKS[m.id] then mats[#mats + 1] = m end
	end
	local n = #mats
	local groups = {
		{ "素材の入れ方", {
			{ "🎨 色は残す", "自分で決めた色・グラデーションはそのままで、素材と質感だけ変わります。色をまだ決めていない板は、素材の色になります。" },
			{ "🧱 素材の色に", "素材ごとの色・質感・光にします。いまの色・グラデーションは消えます。" },
			{ "🔒 素材だけ", "色も光もそのままで、素材の模様と質感だけ変わります。" },
		} },
		{ "さがす・えらぶ", {
			{ "🔎 検索バー", "画面の右上の検索バーに文字を入れると、このページの素材が、名前・英語の名前・説明でしぼりこまれます。「ほうせき」のような言いかえや、打ちまちがいでも、近い素材が必ず出ます。文字を消す (✕) と、ぜんぶ戻ります。" },
			{ "すべて", "ぜんぶの素材を出します。" },
			{ "★ お気に入り", "「☆ お気に入りに入れる」で入れた素材だけを出します。お気に入りは、この画面を閉じるまでの間だけ覚えます。" },
			{ "🕒 最近", "最近つかった素材を、新しい順に出します。この画面を閉じるまでの間だけ覚えます。" },
			{ "表示 " .. n .. " / " .. n .. "種", "いま出ている素材の数 / ぜんぶの数です。さがすと、数が減ります。" },
			{ "☆ お気に入りに入れる", "選んでいる素材を、お気に入りに入れます。入れたあとは「★ お気に入りから外す」に変わり、押すと外せます。" },
		} },
	}
	for _, c in ipairs(CAT.MAT_CATS) do
		local list = ofCat(mats, c[1])
		if #list > 0 then
			groups[#groups + 1] = { c[2], { { "", lines(list) } }, #list, sample(list, 6) }
		end
	end
	groups[#groups + 1] = { "素材 " .. n .. "種 (押すとその素材の見た目になる)", {
		{ "分類ボタン", "上の分類 (" .. table.concat((function() local t = {} for i, c in ipairs(CAT.MAT_CATS) do t[i] = c[2] end return t end)(), "・") .. ") は、その分類の素材だけを出します。ひとつの素材が、いくつかの分類に入ることもあります (下の一覧は、いちばんの分類ごとに並べています)。光っている素材をもう一度押すと、その素材をやめます。" },
	} }
	local two = {}
	for i, t in ipairs(CAT.TWO_MODES) do two[i] = { t[2], t[3] } end
	local ntwo = 0
	for _, id in ipairs(CAT.TWO_MATS) do
		if LOOKS[id] then ntwo = ntwo + 1 end
	end
	local twoItems = {}
	for i, t in ipairs(CAT.TWO_MODES) do twoItems[i] = { t[2], t[3] } end
	twoItems[#twoItems + 1] = { "その素材の色", "別の素材にした部分を、その素材らしい色にします。" }
	twoItems[#twoItems + 1] = { "今の色のまま", "別の素材にした部分も、いまの色のままにします。" }
	twoItems[#twoItems + 1] = { "↓ 素材を押すと、選んだ部分だけ変わります (" .. #CAT.TWO_MATS .. "種)", "ツートンの素材のボタンの上に出る見出しです。部分を決めてから、下の素材を押すと、選んだ部分だけが、その素材になります。同じ素材をもう一度押すと、ツートンをやめます。" }
	twoItems[#twoItems + 1] = { "ツートンをやめる (ぜんぶ同じ素材に戻す)", "ツートンをやめて、ぜんぶ同じ素材に戻します。" }
	groups[#groups + 1] = { "ツートン (板の一部だけ別の素材に)", twoItems }
	return { id = "material", icon = "🧱", name = "素材", sum = "素材" .. n .. "種・検索・ツートン" .. #CAT.TWO_MODES .. "種",
		intro = {
			"板の素材 (木・金属・ガラス・石・宝石・布・光る素材など" .. n .. "種) を変えるページです。押すと、素材の模様・質感・反射が変わります。",
			"押した素材のボタンは光ります。もう一度押すと、その素材をやめて元に戻ります。数が多いので、右上の「🔎 検索バー」と分類で、しぼりこめます。",
			"「☆ お気に入りに入れる」と「🕒 最近」は、この画面を閉じるまでの間だけ覚えます (保存はしません)。",
		},
		groups = groups }
end

function HP.preset()
	local PR = ENG.PRESETS
	local list = {}
	for _, p in ipairs(CAT.PRESETS) do
		if PR[p.id] then list[#list + 1] = { id = p.id, label = (PR[p.id].Full and "✨ " or "") .. p.label, cats = p.cats, desc = p.desc } end
	end
	local n = #list
	local groups = {
		{ "かんたん", {
			{ "📋 この板の見た目を、ほかの全部の板にコピー", "選んでいる板の見た目を、出ているほかの板ぜんぶにコピーします。先に、この板の色や素材を変えておいてください。" },
			{ "全部の板に同時に反映 (いまからの操作)", "ONにすると、これからの操作 (色・素材・プリセット・光・効果など) が、出ている全部の板に同じように入ります。OFFで、選んでいる板だけに戻ります。" },
		} },
		{ "プリセットの入れ方", {
			{ "🎁 ぜんぶ", "色・素材・ツヤ・光・動き・効果を、まるごと入れかえます。" },
			{ "🎨 見た目だけ", "色・素材・ツヤ・経年だけを入れかえます。いまの光・動き・効果は、そのまま残ります。" },
			{ "💡 光と効果だけ", "光・明滅・縁取り・効果だけを入れます。いまの色・素材は、そのまま残ります。" },
			{ "色違い (色相)", "選んでいるプリセットの色を、ぐるっとずらした色違いにします。スライダーを離した時に、入れなおします。0に戻すと元の色です。" },
		} },
		{ "さがす・えらぶ", {
			{ "🔎 検索バー", "画面の右上の検索バーに文字を入れると、このページのプリセットが、名前・英語の名前・説明でしぼりこまれます。言いかえや、打ちまちがいでも、近いものが必ず出ます。文字を消す (✕) と、ぜんぶ戻ります。" },
			{ "すべて", "ぜんぶのプリセットを出します。" },
			{ "★ お気に入り", "「☆ お気に入りに入れる」で入れたプリセットだけを出します。この画面を閉じるまでの間だけ覚えます。" },
			{ "🕒 最近", "最近つかったプリセットを、新しい順に出します。この画面を閉じるまでの間だけ覚えます。" },
			{ "✨ 一式", "「見た目一式」のプリセットだけを出します。" },
			{ "🎨 基本", "「基本」のプリセットだけを出します。" },
			{ "表示 " .. n .. " / " .. n .. "種", "いま出ているプリセットの数 / ぜんぶの数です。" },
			{ "◀ 前へ", "出ているプリセットの、ひとつ前のものを入れます。" },
			{ "次へ ▶", "出ているプリセットの、ひとつ次のものを入れます。" },
			{ "☆ お気に入りに入れる", "選んでいるプリセットを、お気に入りに入れます。入れたあとは「★ お気に入りから外す」に変わります。" },
		} },
	}
	local nFull = 0
	for _, m in ipairs(list) do
		if string.sub(m.label, 1, 3) == "✨" then nFull = nFull + 1 end
	end
	local catItems = {}
	for _, c in ipairs(CAT.PRESET_CATS) do
		catItems[#catItems + 1] = { c[2], "この分類のプリセットだけを出します。" }
	end
	groups[#groups + 1] = { "プリセット " .. n .. "種 (✨ = 見た目一式)", {
		{ "✨ ・ 🎨", "✨ がついたものは「見た目一式」(" .. nFull .. "種) で、光・動き・効果までまとめて入ります。ついていないものは「基本」(" .. (n - nFull) .. "種) です。" },
		table.unpack(catItems),
	} }
	for _, c in ipairs(CAT.PRESET_CATS) do
		local sub = ofCat(list, c[1])
		if #sub > 0 then groups[#groups + 1] = { c[2], { { "", lines(sub) } }, #sub, sample(sub, 6) } end
	end
	local basic = ofCat(list, "b")
	if #basic > 0 then groups[#groups + 1] = { "🎨 基本のプリセット", { { "", lines(basic) } }, #basic, sample(basic, 6) } end
	return { id = "preset", icon = "✨", name = "プリセット", sum = "見た目一式" .. nFull .. "種・基本" .. (n - nFull) .. "種・色違い",
		intro = {
			"ボタンひとつで、色・素材・光などをまとめて決めるページです。押したプリセットは光ります。もう一度押すと、そのプリセットだけをやめます。",
			"✨ がついたものは「見た目一式」で、光・動き・効果までまとめて入ります。「プリセットの入れ方」で、見た目だけ / 光と効果だけ、にもできます。「色違い」で、色をずらせます。",
			"数が多いので、右上の「🔎 検索バー」と分類で、しぼりこめます。「全部の板に同時に反映」をONにすると、出ている全部の板に同じ操作が入ります。",
		},
		groups = groups }
end

function HP.texture()
	local sets = CAT.TEX_SETS
	local setLines = {}
	for i, st in ipairs(sets) do setLines[i] = st[1] .. " — " .. (st[5] or "") end
	local setGroups, per = {}, 13
	for from = 1, #sets, per do
		local chunk = {}
		for i = from, math.min(from + per - 1, #sets) do chunk[#chunk + 1] = setLines[i] end
		setGroups[#setGroups + 1] = { table.concat(chunk, "\n"), from, math.min(from + per - 1, #sets) }
	end
	local groups = {
		{ "質感のセット " .. #sets .. "種 (素材・色はそのまま。押すだけ)", {
			{ "質感のセット", "ツヤ・映り込み・光の走り・角の輝き・色ムラ・経年を、まとめて決めます。素材・色・木目・透明度にはさわりません。押したセットは光り、もう一度押すと、質感が初期に戻ります。" },
		} },
	}
	for k, g in ipairs(setGroups) do
		groups[#groups + 1] = { "質感のセット " .. g[2] .. "〜" .. g[3] .. "番", { { "", g[1] } }, g[3] - g[2] + 1, sample((function()
			local t = {}
			for i = g[2], g[3] do t[#t + 1] = { label = sets[i][1] } end
			return t
		end)(), 5) }
	end
	groups[#groups + 1] = { "初期に", {
		{ "↺ 質感を初期に (素材・色は残す)", "質感だけを初期の値に戻します。素材と色はそのままです。" },
	} }
	groups[#groups + 1] = { "反射・ツヤ (素材や木目はそのまま)", {
		{ "反射・ツヤ", "右へ動かすほど、ツルツルでテカテカになります。素材・色・木目は変わらず、光の帯と空の映り込みでツヤを出します。" },
		{ "マット 0%", "反射をなくします。" },
		{ "ツヤ 35%", "ほどよいツヤにします。" },
		{ "ミラー 100%", "鏡のようにピカピカにします。" },
	} }
	groups[#groups + 1] = { "ツヤの種類 (" .. #CAT.GLOSS .. "種類)", itemsOf(CAT.GLOSS, CAT.GLOSS_DESC) }
	groups[#groups + 1] = { "ツヤの向き", {
		{ "横 (X)", "ツヤの光の帯が、横へ走ります。" },
		{ "高さ (Y)", "ツヤの光の帯が、上下へ走ります。" },
		{ "奥 (Z)", "ツヤの光の帯が、奥の方向へ走ります。" },
	} }
	local skyItems = { { "空のボタン", "ツヤに映り込む空を選びます。昼・夕焼け・夜・ネオン街などで、映り込む色が変わります。" } }
	for _, nm in ipairs(CAT.SKIES) do skyItems[#skyItems + 1] = { nm, "ツヤに映り込む空を「" .. nm .. "」にします。" } end
	skyItems[#skyItems + 1] = { "空の映り込みを最大に (この画面だけ)", "ゲームの空の映り込みを、いちばん強くします。この画面だけの設定で、OFFで元に戻ります。" }
	groups[#groups + 1] = { "映り込む空 (" .. #CAT.SKIES .. "種類)", skyItems }
	local sheen = { { "光の走り", "板の上を、帯のような光が走ります。右へ動かすほど強くなります。" } }
	for _, nm in ipairs(CAT.SHEEN_COLS) do sheen[#sheen + 1] = { nm, "光の走りの色を「" .. nm .. "」にします。" } end
	sheen[#sheen + 1] = { "角の輝き", "板の角が、きらっと光ります。右へ動かすほど強くなります。" }
	for _, nm in ipairs(CAT.EDGE_COLS) do sheen[#sheen + 1] = { nm, "角の輝きの色を「" .. nm .. "」にします。(「虹」は、角が虹色に光ります)" } end
	groups[#groups + 1] = { "光が走る・角のきらめき", sheen }
	local look = {
		{ "透明度", "板を透けさせます。" },
		{ "色ムラ", "色にむらをつけて、自然な感じにします。" },
		{ "経年劣化", "古びた感じを足します。種類は下から選びます。種類を選んだ時に劣化が0なら、自動で少し足します。" },
	}
	for i, nm in ipairs(CAT.WEATHER) do look[#look + 1] = { nm, CAT.WEATHER_DESC[i] } end
	groups[#groups + 1] = { "見た目", look }
	groups[#groups + 1] = { "テクスチャ", {
		{ "元の木目テクスチャ", "板がもともと持っている木目を、出す / 消す。素材やプリセットを押すと、素材らしく見えるよう自動で消えます。" },
	} }
	return { id = "texture", icon = "💎", name = "質感", sum = "セット" .. #sets .. "種・ツヤ" .. #CAT.GLOSS .. "種・空" .. #CAT.SKIES .. "種・経年" .. #CAT.WEATHER .. "種",
		intro = {
			"板の「ツヤ」や「よごれ」を決めるページです。素材や色、木目はそのままで、反射・光の帯・角の輝き・経年などを重ねます。",
			"「質感のセット」は、押すだけで一式が決まります。押したセットは光り、もう一度押すと、ツヤなどが初期にもどります。ツヤの種類・空・光の色・経年は、1つずつ選べます。",
		},
		groups = groups }
end

function HP.light()
	local RC = CAT.LIGHT_RECIPES
	local groups = {}
	local head = { "光のレシピ " .. #RC .. "種 (押すだけで、光り方が一式で変わる)", {
		{ "光のレシピ", "光の強さ・範囲・色・色の動き・明滅・向きを、まとめて決めます。押したレシピは光り、もう一度押すと、光が消えます。縁取りつきのレシピは、縁取りも付きます。" },
		{ "すべて", "ぜんぶのレシピを出します。" },
	} }
	for _, c in ipairs(CAT.LIGHT_CATS) do head[2][#head[2] + 1] = { c[2], "この分類のレシピだけを出します。" } end
	head[2][#head[2] + 1] = { "💡 光を消す", "光を消して、光り方も初期に戻します。" }
	groups[1] = head
	for _, c in ipairs(CAT.LIGHT_CATS) do
		local sub = {}
		for _, r in ipairs(RC) do
			if r[2] == c[1] then sub[#sub + 1] = { label = r[1], desc = r[6] or "" } end
		end
		if #sub > 0 then groups[#groups + 1] = { c[2], { { "", lines(sub) } }, #sub, sample(sub, 6) } end
	end
	groups[#groups + 1] = { "発光", {
		{ "発光の強さ", "板が出す光の強さです。0で、光りません。" },
		{ "発光の範囲", "光がとどく広さです。" },
		{ "発光の色", "光の色合いです。下の色ボタンで、白や電球色なども選べます。" },
		{ "色のこさ (0 = 白)", "光の色のこさです。0にすると白に近づきます。" },
	} }
	groups[#groups + 1] = { "光の色の動き (" .. #CAT.MODE_NAMES .. "種類)", (function()
		local t = itemsOf(CAT.MODE_NAMES, CAT.MODE_DESC)
		t[#t + 1] = { "2つ目の色", "「2色」「炎ゆらぎ」の時の、2つ目の色です。" }
		t[#t + 1] = { "3つ目の色", "「3色めぐる」の時の、3つ目の色です。" }
		t[#t + 1] = { "色の速さ", "色が変わる速さです。" }
		return t
	end)() }
	groups[#groups + 1] = { "光り方 (明滅は " .. #CAT.PULSE_NAMES .. "種類。なめらかに動きます)", (function()
		local t = { { "明滅の速さ", "光の強さが変わる速さです。0で、明滅しません。0のままで型を選んでも、動きません。" },
			{ "ゆっくり", "明滅の速さを、ゆっくりにします。" }, { "ふつう", "明滅の速さを、ふつうにします。" },
			{ "はやい", "明滅の速さを、はやくします。" }, { "超はやい", "明滅の速さを、とてもはやくします。" } }
		for i, nm in ipairs(CAT.PULSE_NAMES) do t[#t + 1] = { nm, CAT.PULSE_DESC[i] } end
		t[#t + 1] = { "明滅の深さ", "明滅で、どれだけ暗くなるかです。右へ動かすほど、強くへこみます。" }
		t[#t + 1] = { "板も一緒に明滅 (板の明るさも変わる)", "光だけでなく、板そのものの明るさも一緒に明滅します。" }
		t[#t + 1] = { "光の波", "板の場所によって、明滅のタイミングをずらします。板も一緒に明滅している時に見えます。上げると、必要な設定が自動で入ります。" }
		t[#t + 1] = { "夜だけ光る", "ゲームの時刻が夜の間だけ光ります。昼は、なめらかに消えます。" }
		t[#t + 1] = { "全方向", "光が、まわり全部を照らします。" }
		t[#t + 1] = { "下を照らす", "光が、下だけを照らします (スポットライト)。" }
		t[#t + 1] = { "上を照らす", "光が、上だけを照らします。" }
		t[#t + 1] = { "スポット幅", "「下を照らす」「上を照らす」の時の、光の広がりです。小さいほど細くなります。" }
		t[#t + 1] = { "ネオン発光 (素材をネオンに)", "板の素材を、ネオンにします。" }
		return t
	end)() }
	groups[#groups + 1] = { "縁取り・オーラ", {
		{ "縁取り", "板のまわりに、色つきのふちどりを付けます。" },
		{ "縁取りの色", "ふちどりの色合いです。下の色ボタンで、好きな色も選べます。" },
		{ "オーラ", "ふちどりの内がわを、ぼんやり光らせます。" },
		{ "壁の向こうでも縁取りが見える", "壁のうしろにかくれても、ふちどりが見えます。" },
	} }
	groups[#groups + 1] = { "影", {
		{ "板が影を落とす", "板が、地面などに影を落とします。" },
		{ "光が影を作る (まわりに影が落ちる。少し重くなります)", "板の光が、まわりのものに影を落とします。少し重くなります。" },
	} }
	return { id = "light", icon = "💡", name = "光", sum = "レシピ" .. #RC .. "種・明滅" .. #CAT.PULSE_NAMES .. "種・色の動き" .. #CAT.MODE_NAMES .. "種",
		intro = {
			"板を光らせるページです。「光のレシピ」は、押すだけで、光の強さ・色・動き・向きが一式で決まります。押したレシピは光り、もう一度押すと、光が消えます。",
			"レシピのあとで、強さ・色・色の動き・明滅の型・向き・縁取りを、1つずつ変えられます。光が0の時に、色の動きや明滅を選ぶと、自動で光がつきます。",
		},
		groups = groups }
end

function HP.bg()
	local B = UIs.bg
	local groups = {}
	local SHL = B.SH
	groups[#groups + 1] = { "空のシェーダー " .. #SHL.list .. "種", {
		{ "空のシェーダー", "押すと、空の色・光と、空にうかぶ飾り (星・オーロラ・月・惑星・雲・山・お菓子・街あかり・花火など) が、ひとまとめですぐに変わります。ふだんは「かるい空」で、動きも軽いです。光っているカードをもう一度押すと、やめます。「背景スタイル」や画像の背景とは同時に使えません (あとから押したほうになります)。太陽や月の位置が合うように時刻も変わりますが、やめても時刻はそのままです。もっときれいな空の絵がほしい時は、下の「シェーダーの設定」の「高画質の空の絵」をオンにします (おもいです)。シェーダーの空を選ぶと、ReShade のような「仕上げ」(こい色・くっきり・光のにじみ) が自動でつきます。強さは「空のこまかい調整」の「ReShade風の仕上げ」で変えられます。「銀河」には渦まき銀河、「流星群」には1点から広がる流れ星と光の筋、「オーロラ」には光の波が入っています。「惑星」は8つ以上で、土星の輪の上を光の粒が回ります。" },
	} }
	for c = 1, #SHL.cats do
		local arr = {}
		for _, d in ipairs(SHL.list) do
			if d.cat == c then
				arr[#arr + 1] = { label = d.name, desc = d.icon .. " " .. B.describe(d) .. " の飾りが付きます。時刻は " .. B.BG.clockText(d.t) .. " ごろになります。" }
			end
		end
		groups[#groups + 1] = { SHL.cats[c] .. " (" .. #arr .. "種)", { { "", lines(arr) } }, #arr, sample(arr, 6) }
	end
	groups[#groups + 1] = { "シェーダーの設定", {
		{ "高画質の空の絵 (ためし・おもい)", "オンにすると、空の絵 (星雲・天の川・雲・山・太陽・月など) を、その場で作って空に入れます。数十秒〜数分かかり、そのあいだは動きが少し重くなります (進み具合が出ます。作っている間も、かるい空が出ています。時刻は動かさないでください)。できると、星・オーロラ・惑星は、絵の上に重ねる動く部品になります。ゲームの設定「Allow Mesh / Image APIs」がオンの時だけ使えます。使えない時や、うまくいかない時は、かるい空のままです。オフにすると、すぐ、かるい空にもどります。太陽や月が絵に入る空では、時刻は、その空に合わせて固定されます。" },
		{ "かるい 256", "空の絵の大きさを、小さくします (高画質の空の絵をオンにした時だけ)。作るのが速く、メモリも少なめです。はじめの設定です。変えると、いまの空を作りなおします。" },
		{ "ふつう 512", "空の絵の大きさを、ふつうにします (高画質の空の絵をオンにした時だけ)。きれいですが、作るのに数分かかることがあり、そのあいだ重くなります。変えると、いまの空を作りなおします。" },
		{ "動く飾りを出す (星・オーロラ・惑星・雪・流れ星など)", "OFFにすると、空にうかぶ飾り (星・オーロラ・月・惑星・雲・雪・流れ星など) が消えて、空の色だけ (高画質の空の絵なら、空の絵だけ) になります。" },
		{ "かんたん表示 (飾りの粒をへらして、軽くする)", "ONにすると、飾りの粒の数をへらして、動きを軽くします。スマホでは、はじめからONです。" },
		{ "飾りの量", "飾りの数 (星・粒・流れ星など) のかけ算です。離すと、作りなおします。" },
		{ "飾りの動く速さ", "飾りの動く速さです。0で止まります。" },
		{ "空の向きの調整", "高画質の空の絵で、真上・真下の絵が、まわりの絵とつながらず、線が見える時の調整です。" },
		{ "真上の絵を90度まわす", "高画質の空の絵の、真上の絵を、90度まわします。押すたびに、90度ずつ回ります (4回で元にもどります)。" },
		{ "真下の絵を90度まわす", "高画質の空の絵の、真下の絵を、90度まわします。押すたびに、90度ずつ回ります (4回で元にもどります)。" },
		{ "シェーダーをやめる", "いま使っているシェーダーをやめて、前の空にもどします。作った空の絵も、消します。" },
	} }
	groups[#groups + 1] = { "時刻 (この画面だけ)", {
		{ "時刻", "ゲームの時刻を、この画面だけで変えます。「夜だけ光る」の確認に便利です。動かすと、時刻に合わせて空の色・星・雲もきれいに変わります。右の数字を直接入れると、17.5 (= 17時30分) のように細かく決められます。" },
		{ "🌅 朝", "時刻を朝 (7時) にします。" }, { "☀️ 昼", "時刻を昼 (13時) にします。" }, { "🌇 夕方", "時刻を夕方 (18時) にします。" }, { "🌙 夜", "時刻を夜 (0時) にします。" },
		{ "↺ 元の時刻にもどす", "変える前の時刻に戻します。" },
		{ "🕒 いまの時刻", "上に出ている、いまの時刻と、時間帯の名前 (夕焼け・真夜中など) です。" },
	} }
	groups[#groups + 1] = { "時刻をこまかく", {
		{ "−1時間", "時刻を1時間もどします。" }, { "−10分", "時刻を10分もどします。" }, { "+10分", "時刻を10分すすめます。" }, { "+1時間", "時刻を1時間すすめます。" },
	} }
	local ph = {}
	for i, p in ipairs(B.phases) do ph[i] = { p[1], "時刻を " .. B.BG.clockText(p[2]) .. " ごろ (" .. B.BG.nameOf(p[2]) .. ") にします。なめらかに変わります。" } end
	groups[#groups + 1] = { "時間帯 (くわしく)", ph, #ph, sample(ph, 6, function(m) return m[1] end) }
	groups[#groups + 1] = { "空のととのえ方", {
		{ "時刻で空をととのえる", "ONの間は、時刻に合わせて、空の色・光・雲・星などを変えます。夕方は赤みのある夕焼けの色、夜は星がたくさん出ます。OFFにすると、時刻だけが変わります。" },
		{ "なめらかに変える", "時刻のボタンを押した時に、時計をゆっくり回して変えます。OFFだと、すぐ変わります。" },
		{ "夜は空の画像をはずす", "ゲームが自分の空の画像を使っている時に、夜だけ、その画像をはずして星を見せます。昼になると、もとの画像に戻ります。" },
	} }
	groups[#groups + 1] = { "時間のながれ", {
		{ "時間をながす", "ONの間、時刻が自動で進みます (1日が、あっという間に流れます)。OFFにすると止まります。" },
		{ "速さ", "時間のながれる速さです。1秒に何時間進むかを表します。" },
	} }
	local sc = {}
	for i, d in ipairs(B.scenes) do
		local t = "時刻を " .. B.BG.clockText(d[2]) .. " ごろにします。"
		if d[3] then t = t .. "色合いも付きます。" end
		if d[4] then t = t .. "雲・星・もやなども合わせます。" end
		sc[i] = { label = d[1], desc = t }
	end
	groups[#groups + 1] = { "背景スタイル", { { "背景スタイル", "押すと、その空になります (時刻・色合い・雲・星などが一式で変わります)。光っているカードをもう一度押すと、色合いと調整だけが戻ります。時刻はそのままです。" }, { "", lines(sc) } }, #sc, sample(sc, 6) }
	groups[#groups + 1] = { "好きな色合い", {
		{ "色のボタン", "空の色を、選んだ色に寄せます。光っているボタンをもう一度押すと、色合いがなくなります。" },
		{ "好きな色", "スライダーで、色合いの色を自由に選びます。" },
		{ "つよさ", "色合いのつよさです。0で、効きません。" },
		{ "色合いをなしにする", "色合いだけをなくします。" },
	} }
	groups[#groups + 1] = { "空のこまかい調整", {
		{ "星の量", "夜に見える星の数のかけ算です。1がもとのまま。0で、星が消えます。" },
		{ "太陽", "太陽の大きさのかけ算です。0で消えます。" },
		{ "月", "月の大きさのかけ算です。0で消えます。" },
		{ "雲の量", "雲の量のかけ算です。0で、雲が消えます。" },
		{ "雲のこさ", "雲のこさ (厚み) のかけ算です。" },
		{ "空気", "空気のこさのかけ算です。上げると遠くがかすみます。" },
		{ "もや", "もやのかけ算です。上げると、空がうるみます。" },
		{ "まぶしさ", "太陽のまわりの、まぶしさのかけ算です。" },
		{ "明るさ", "全体の明るさのかけ算です。下げると暗くなります。" },
		{ "彩度", "色のこさです。−1で白黒、右へ動かすほど鮮やかになります。0がもとのまま。" },
		{ "くっきり", "明るい所と暗い所の差です。右へ動かすと、くっきりします。" },
		{ "にじみ", "明るい所のにじみ (ブルーム) のかけ算です。" },
		{ "光の筋", "太陽から出る光の筋のかけ算です。" },
		{ "ReShade風の仕上げ", "ReShade + Extravi のプリセットのような「仕上げ」の強さです。0 = なし / 1 = ReShade風 (こい色・くっきり・光のにじみ・太陽の筋) / 2 = Extravi風 (さらに強いにじみ・光の筋と、遠くをふんわりぼかすピント)。シェーダーの空を選ぶと、自動で 1 になります (自分で動かすと、そのまま)。" },
		{ "仕上げなし", "仕上げを 0 にします。空の色・光は、表のままです。" },
		{ "ReShade風", "仕上げを 1 にします。色がこく・くっきりして、明るい所がふんわりにじみます。" },
		{ "Extravi風", "仕上げを 1.7 にします。ReShade風より強いにじみ・光の筋と、遠くのやわらかいぼかしが入ります。" },
		{ "めちゃくちゃ", "仕上げを 2 (いちばん強い) にします。ぼかしも、いちばん強く入ります。重い時は、「ReShade風」に下げてください。" },
		{ "太陽・月・星を出す", "OFFにすると、太陽・月・星が消えます。" },
		{ "雲を出す", "OFFにすると、雲が消えます。" },
		{ "↺ 色合いと調整をもとにもどす", "色合いと、上の調整を、ぜんぶもとにもどします。" },
	} }
	groups[#groups + 1] = { "画像・GIFの背景 (GitHub)", {
		{ "読みこむ", "GitHubにある背景の一覧 (JSON) を読みこんで、画像つきのボタンを並べます。左の欄に「ユーザー名/リポジトリ名」を入れます (「ユーザー名/リポジトリ名@ブランチ名」も可)。スクリプトの先頭の PALLET_BG に書いておくと、このページを開いた時に自動で読みこみます。" },
		{ "画像ボタン", "押すと、その画像が空 (6面) に反映されます。光っているボタンをもう一度押すと、元の空に戻ります。GIF (コマの並び) は、パラパラ動きます。" },
		{ "空に使う", "ONの間、押した背景を空に使います。OFFにすると、窓の背景だけに使えます。" },
		{ "時刻もあわせる", "背景に「t」(時刻) が書いてあれば、押した時に、その時刻にします。" },
		{ "窓の背景にも使う", "押した背景を、このツールの窓の後ろにも敷きます。GIFも動きます。" },
		{ "透け", "窓の背景の画像のうすさです。右へ動かすほど、うすくなります。" },
	} }
	groups[#groups + 1] = { "背景カタログ (JSON) の書きかた", {
		{ "ファイルの名前と場所", "GitHubのリポジトリ (Public) の一番上に、pallet-backgrounds.json という名前で置きます。{ \"items\": [ { 背景1 }, { 背景2 }, ... ] } の形で、背景は48個までです。" },
		{ "name", "ボタンに出る名前です (12文字まで)。" },
		{ "thumb", "ボタンに出す小さな画像のIDです。書かなければ、空の正面の画像を使います。" },
		{ "faces", "空の画像です。IDをひとつ書くと、6面ぜんぶ同じ画像になります。{ \"side\": 横4面, \"up\": 上, \"dn\": 下 } と書くと3枚で済みます。{ \"bk\":…, \"dn\":…, \"ft\":…, \"lf\":…, \"rt\":…, \"up\":… } と6枚で書くこともできます。" },
		{ "frames と fps", "パラパラ動く空 (GIFのようなもの) です。frames にコマを並べます (12コマまで)。コマひとつは faces と同じ書きかたです。fps は1秒に進むコマ数 (1〜12) です。" },
		{ "sheet", "窓の背景用のGIFです。コマを1枚の画像に並べて、{ \"id\":画像ID, \"cols\":横のコマ数, \"rows\":縦のコマ数, \"w\":1コマの幅, \"h\":1コマの高さ, \"frames\":コマ数, \"fps\":1〜24 } と書きます。" },
		{ "window", "窓の背景に使う画像のIDです。" },
		{ "t", "押した時にあわせる時刻です (0〜24。17.5 = 17時30分)。" },
		{ "tint", "押した時に入れる色合いです。{ \"hue\":色相0〜1, \"sat\":こさ0〜1, \"amount\":つよさ0〜1 } と書きます。" },
		{ "画像のID", "画像は、Robloxにアップロードして、そのIDを数字で書きます (rbxassetid://123 の形でも書けます)。ほかのサイトの画像のURLは使えません。" },
	} }
	groups[#groups + 1] = { "もどす", {
		{ "↺ 背景をぜんぶ元にもどす", "時刻・空・シェーダー (飾りも)・色合い・調整・画像・窓の背景を、ぜんぶ最初の状態に戻します。自分で作った空の部品も消えます。" },
	} }
	return { id = "bg", icon = "🌄", name = "背景", sum = "空のシェーダー" .. #SHL.list .. "種・時刻・夕焼けと星空・色合い・背景スタイル" .. #sc .. "種・GitHubの画像/GIF",
		intro = {
			"ゲームの空 (時刻・色・星・雲・光) と、背景の画像を、この画面だけで変えるページです。サーバーの値や、ほかのプレイヤーの画面は変わりません。",
			"いちばん上の「空のシェーダー」は、押すだけで、空の色と、空にうかぶ飾り (星・オーロラ・お菓子の国・街あかり・花火など) が、ひとまとめで変わります。もう一度押すと、やめます。",
			"時刻を動かすと、夕方は赤みのある夕焼けの色、夜は星が出ます。「背景スタイル」を押すと、時刻・色合い・雲などが一式で変わります。「↺ 背景をぜんぶ元にもどす」で、ぜんぶ最初の状態に戻ります。",
			"画像・GIFの背景は、GitHubに置いた JSON (背景カタログ) を読みこみます。画像は、Robloxにアップロードした画像のID (rbxassetid) で書きます。書きかたは、下の「背景カタログ (JSON) の書きかた」と、いっしょに渡す pallet-backgrounds.example.json の見本を見てください。",
			"読みこみには、実行ツールの HttpGet を使います。HttpGet が使えない環境では、GitHubのカタログは読めません (読むだけで、何も保存しません)。",
		},
		groups = groups }
end

function HP.grass()
	local G = Grass
	local groups = {}
	groups[#groups + 1] = { "地面をさがす", {
		{ "🔄 地面をさがしなおす", "Workspace の Map の中の、草 (Grass)・濃い草 (LushGrass)・砂 (Sand) を、もう一度さがします。場所は、BaseGround・BarnHillArea の Mountain3Grass・TrainTunnel の TrainTunnelTop1〜3 の5か所です。草が増えた時や、マップが入れかわった時に押します。新しい物は何も足しません。" },
		{ "見つけた数の表示", "「✔ 見つけた場所: 5/5 か所 (草 ・濃い草 ・砂)」のように、見つかった場所と数が出ます。「⚠ …が見つかりません」と出た時は、マップが読みこまれてから「地面をさがしなおす」を押してください (見つからない場所は、マップがひらくと自動でも見つけます)。" },
	} }
	groups[#groups + 1] = { "① 色を変える (まず、ここから)", {
		{ "地面の色を変える", "ONにすると、草・濃い草・砂を、下で決めた色にぬりかえます。濃い草は、すこし暗い色に。砂は、白に近い (うすい) 色になります。スライダーや色のボタンを動かすと、自動でONになります。OFFにすると、色だけ元にもどります。" },
		{ "色のボタン (20色)", "押すと、地面がその色になり、色相・彩度・明るさも、その色に合います。光っているボタンをもう一度押すと、色をやめます。" },
		{ "色相", "色あいを、赤→黄→緑→水色→青→紫→赤の順に選びます。" },
		{ "彩度 (あざやかさ)", "色の鮮やかさです。左ほど白っぽく、右ほど鮮やかです。" },
		{ "明るさ", "色の明るさです。左ほど暗く、右ほど明るいです。" },
		{ "もとの色をのこす量", "地面がもともと持っている色を、どれだけ残すかです。0で、ぜんぶ新しい色。1に近づくほど、もとの色が出ます。" },
		{ "色むら (草ごとの色のちがい)", "草1枚ごとに、色を少しずつずらします。草原のように、ばらばらの色あいになります。" },
		{ "虹色にゆっくり変える", "ONにすると、地面の色が、虹のようにゆっくり変わりつづけます。" },
		{ "虹色の速さ", "虹色に変わる速さです。" },
		{ "色を元にもどす", "色・虹色・色むらだけを、元にもどします。シェーダーと季節は、そのままです。" },
	} }
	local sh = {}
	for i, d in ipairs(G.SHADERS) do sh[i] = { label = d.icon .. " " .. d.name, desc = d.desc } end
	groups[#groups + 1] = { "② シェーダー (質感) " .. #sh .. "種", {
		{ "シェーダー", "押すと、地面の質感が変わります。つるつる・ミラー・水たまり・氷・朝つゆ・カラフル。①の色や、③の季節と組み合わせられます。光っているカードをもう一度押すと、やめます。" },
		{ "", lines(sh) },
	}, #sh, sample(sh, 6) }
	groups[#groups + 1] = { "シェーダーの調整", {
		{ "シェーダーのつよさ", "シェーダーの効き目です。0で効かなくなり、大きくするほど、はっきり出ます。" },
		{ "水たまりの数", "水たまりの多さです。0で、水たまりがなくなります。「水たまり」の時に効きます。" },
		{ "きらきらを出す (氷・朝つゆ)", "ONだと、氷・朝つゆで、きらきらの粒が出ます。OFFで、粒が消えて軽くなります。" },
		{ "シェーダーをやめる", "いま使っているシェーダーをやめます。色と季節は、そのままです。" },
	} }
	local se = {}
	for i, d in ipairs(G.SEASONS) do se[i] = { label = d.icon .. " " .. d.name, desc = d.desc } end
	groups[#groups + 1] = { "③ 季節 (春夏秋冬)", {
		{ "季節", "押すと、地面ぜんたいが、その季節の色になります。草と濃い草と砂で、色のこさがちがいます (濃い草は濃く、砂はうすく)。夏は、地面ぜんたいが、緑ではなく 黄色い砂 (Sand) になります。いっしょに、空も季節の空に変わり (春 = 桜吹雪 / 夏 = 夏の青空 / 秋 = 紅葉の夕暮れ / 冬 = 冬の雪空)、自分のまわりの草 (砂) の上に、春は桜の木・夏はヒマワリ・秋は紅葉の木が生えます (冬は何も生えません)。春は花びら・秋は落ち葉・冬は雪が、空の上から降ります (夏は降りません)。もう一度押すと、やめます。" },
		{ "", lines(se) },
		{ "季節をやめる", "いま使っている季節をやめて、粒も止め、木・花も消します。季節がえらんだ空も、やめます (空にあわせて変わった時刻も、もとにもどります)。色とシェーダーは、そのままです。" },
		{ "空も、季節の空にする", "ONだと、季節を選んだ時に、空も季節の空に変わります (春 = 桜吹雪 / 夏 = 夏の青空 / 秋 = 紅葉の夕暮れ / 冬 = 冬の雪空)。「空のシェーダー」のページで選んだ空とは、同時には使えません (あとから選んだほうになります)。OFFにすると、空は変えません。" },
		{ "木・花を生やす (春 = 桜 / 夏 = ヒマワリ / 秋 = 紅葉)", "ONだと、季節を選んだ時に、自分のまわりの草 (砂) の上の、ランダムな場所に、木・花を生やします。春と秋は 15〜30本の木 (スマホは 10〜20本。幹・枝・根は WedgePart、葉は Part の玉)、夏は砂にヒマワリ、冬は何もなし。いきなり作ると重くなるので、すこしずつ作ります。壁・建物・岩のある場所には、人の足もとにも、生やしません。幹と根には、ちゃんとぶつかります (枝・葉は、通りぬけられます)。重い時は、OFFにしてください。" },
		{ "🌳 いまの場所のまわりに、生やしなおす", "いまの季節の木・花を、いったん ぜんぶ消して、いま立っている場所のまわりに、生やしなおします。遠くへ歩いていったあとに、使います。" },
	}, #se, sample(se, 4) }
	groups[#groups + 1] = { "粒を降らせる場所", {
		{ "🧍 自分のまわり", "春の花びら・秋の落ち葉・冬の雪を、自分の頭の上の空から、地面まで降らせます。いちばん軽いです。はじめは、こちらです。" },
		{ "🗺️ マップ全体", "遠くの空まで、大きい粒を重ねて (4段。スマホは3段)、マップ全体に降らせます。遠くの粒ほど大きく・速く動くので、遠くでも同じ見えかたになります。Roblox は、カメラから 1000 studs より遠い所では粒を出さないので、輪はぜんぶ、自分の真上の、地面から 560 studs いないに置きます。粒がたくさん出るので、高性能PC向きです。重い時は「自分のまわり」にしてください。" },
	} }
	groups[#groups + 1] = { "粒の大きさ・多さ・速さ / 木のゆれ", {
		{ "粒の大きさ", "春の花びら・秋の落ち葉・冬の雪の、粒1つの大きさです (1 = ふつう)。小さくすると細かく、大きくするとふわふわした大きな粒になります。数は変わりません。" },
		{ "春と秋の空の濃さ (1 = いままでの濃さ / 0 = うすい)", "春の「桜吹雪」と秋の「紅葉の夕暮れ」の空の、色・もや・まぶしさの濃さです (1 = いままでの濃さ / 0 = ふつうの昼の空)。はじめは 0.4 (うすめ)。色が濃すぎる時は 小さく、濃くしたい時は 大きくしてください。夏と冬の空は、変わりません。「空も、季節の空にする」がONの時に、すぐ効きます。" },
		{ "粒の多さ", "空に舞う粒の数です (1 = ふつう)。大きくするほど、たくさん降ります。ふやした時は、空にも すぐ足されます。重い時は、へらしてください。" },
		{ "粒の降る速さ", "粒が降りてくる速さです (1 = ふつう)。大きくすると、はやく降り、小さくすると、ゆっくり降ります (どちらも、空から地面まで、ちょうど降りきります)。" },
		{ "木の葉を、風でゆらす", "ONだと、近くの木の葉が、風でゆれます (幹・枝・根は動きません)。上の葉ほど大きくゆれます。近い木ほどこまかく、遠い木は少なく、うんと遠い木は止めて、軽くしています。OFFにすると、葉はもとの場所にもどります。" },
	} }
	groups[#groups + 1] = { "地面をぜんぶ元にもどす", {
		{ "🌿 地面をぜんぶ元にもどす", "色・シェーダー・季節を、ぜんぶやめて、もとの地面にもどします。画面のスライダーやボタンも、はじめの位置に戻ります。「軽量化」で変えた草は、軽量化の状態にもどります。" },
	} }
	return { id = "grass", icon = "🌿", name = "シェーダー", sum = "地面の色・シェーダー" .. #sh .. "種・季節" .. #se .. "つ",
		intro = {
			"「🌿 地面のシェーダー」は、Workspace の Map の中の、草 (Grass)・濃い草 (LushGrass)・砂 (Sand) を、ぜんぶ見つけて、色・質感 (シェーダー)・季節を変えるページです。新しい物は何も足しません。この画面だけの見た目で、ほかの人には見えません。",
			"順番は、①色 → ②シェーダー → ③季節 です。3つは組み合わせられます。ボタンはもう一度押すと、やめられます。",
			"季節を選ぶと、空も季節の空に変わり、春は桜の木・夏はヒマワリ・秋は紅葉の木が、自分のまわりに生えます (木は 15〜30本。幹と根には、ぶつかります)。春・秋・冬は、花びら・落ち葉・雪が、空の上から降ります。「粒を降らせる場所」で、「自分のまわり」か「マップ全体」を選べます。粒の大きさ・多さ・速さも、変えられます。",
		},
		groups = groups }
end

function HP.fx()
	local FXL = CAT.FX_LIST
	local groups = {}
	local fxItems = {}
	for i, f in ipairs(FXL) do fxItems[i] = { f[3], f[4] } end
	groups[#groups + 1] = { "効果 " .. #FXL .. "種 (いくつでも同時に出せます)", fxItems }
	groups[#groups + 1] = { "消す", {
		{ "🚫 効果をぜんぶ消す", "出ている効果を、ぜんぶ消します。" },
	} }
	groups[#groups + 1] = { "全部の効果の調整", {
		{ "効果の量", "全部の効果の、粒の量です。" },
		{ "効果の大きさ", "全部の効果の、粒の大きさです。" },
		{ "効果の速さ", "全部の効果の、動く速さです。" },
		{ "効果の色", "下の色ボタンを押すと、全部の効果が、その色にそまります。光っているボタンをもう一度押すと、元の色に戻ります。" },
	} }
	local fire = { { "炎の大きさ", "炎の大きさです。動かすと、炎が出ます。" } }
	for i, nm in ipairs(CAT.FIRE_COLORS) do fire[#fire + 1] = { nm, "炎の色を「" .. nm .. "」にします。" } end
	groups[#groups + 1] = { "🔥 炎 (板の向きに関係なく、必ず上へ昇ります)", fire }
	local smoke = {}
	for i, nm in ipairs(CAT.SMOKE_COLORS) do smoke[#smoke + 1] = { nm, "煙の色を「" .. nm .. "」にします。" } end
	groups[#groups + 1] = { "💨 煙の色", smoke }
	local conf = {}
	for i, nm in ipairs(CAT.CONF_COLORS) do conf[#conf + 1] = { nm, "紙吹雪の色を「" .. nm .. "」にします。" } end
	groups[#groups + 1] = { "🎊 紙吹雪の色", conf }
	groups[#groups + 1] = { "✨ キラキラ", {
		{ "キラキラの量", "キラキラの粒の量です。" },
		{ "キラキラの大きさ", "キラキラの粒の大きさです。" },
	} }
	groups[#groups + 1] = { "🌈 レインボー (なめらかに動きます)", {
		{ "レインボー", "板の色が、虹のようにめぐります。色や素材を選ぶと、止まります。" },
		{ "虹の速さ", "虹がめぐる速さです。" },
		{ "鮮やかさ", "虹の色のこさです。" },
		{ "虹の波", "板の場所によって、虹の色をずらします。" },
	} }
	return { id = "fx", icon = "🌈", name = "効果", sum = "効果" .. #FXL .. "種・色と大きさ",
		intro = {
			"炎・雪・桜・雨・電気などの「粒の効果」を、板に出すページです。ボタンを押すと出て、もう一度押すと消えます。いくつでも同時に出せます。",
			"「全部の効果の調整」で、量・大きさ・速さ・色をまとめて変えられます。",
		},
		groups = groups }
end

return {
	{ id = "start", icon = "🔰", name = "はじめに", sum = "基本の使いかたと、画面の見かた",
		intro = {
			"このスクリプトは、あなたの板 (PalletLightBrown) の見た目を、ボタンやスライダーで自由に変えるためのものです。",
			"使いかたは3ステップ。①下のバーで板を選ぶ → ②ページを選ぶ (左の一覧。スマホを横に持った時は上の帯) → ③ボタンやスライダーを動かす。動かした瞬間に、板へ反映されます。",
			"ボタンを押すと、そのボタンが光ります (選んだ印)。もう一度同じボタンを押すと、その設定をやめられます。",
		},
		groups = {
			{ "画面の見かた", {
				{ "🎨 丸いボタン", "押すと、この画面が開きます。もう一度押すと閉じます。ドラッグすると、好きな場所へ動かせます。" },
				{ "上のバー (ヘルプ・プレビュー・✕)", "「ヘルプ」「プレビュー」は、ホームのボタンと同じです (どのページからでも押せます)。✕ は画面を閉じます。板の見た目は変わりません。バーをドラッグすると、画面ごと動かせます。「選択中: 板○」は、いま選んでいる板です。" },
				{ "左のページ一覧", "ホーム / 色 / 素材 / プリセット / 質感 / 光 / 効果 / 背景 / シェーダー / その他 を切り替えます。「その他」の中に、視野・軽量化・高画質化・UI設定があります。ページが多くて見切れる時は、一覧をスクロール (指でなぞる・ホイール) できます。スマホを横に持った時は、上の帯に並び、よこにスクロールできます。" },
				{ "🔎 検索バー", "画面の右の上にある、文字を入れる欄です。いま開いているページの中の機能だけを、さがします (「素材」を開いていれば、素材の中だけ)。名前がぴったりでなくても、「ほうせき」→ ルビー・ダイヤのような言いかえや、打ちまちがい、ひらがな・カタカナ・英語のちがいでも、近いものが必ず出ます。出ているものは、近い順に並びます。上に「何件見つかったか」が出ます。「その他」を開いている時は、中の4ページ (視野・軽量化・高画質化・UI設定) をまとめてさがして、見つかった数を、ページのボタンに出します。✕ を押すか、文字を消すと、ぜんぶ元にもどります。ページごとに、打った言葉をおぼえています。" },
				{ "左の「プリセット1・2…」", "プレビューの「メイン保存」で保存した見た目が、「その他」の下に並びます。押すと、選んでいる板がその見た目になります (スマホを横に持った時は、上の帯の右はしに並びます)。" },
			} },
			{ "下のバー", {
				{ "板1・板2…", "出している板が、出した順に並びます。押すと、その板が選ばれて、板のまわりに青い枠が一瞬光ります。変える前に、必ず板を選んでください。別の板を選ぶと、スライダーやボタンの表示だけ初期の位置に戻ります (板そのものは変わりません)。" },
				{ "↺ 元に戻す", "選んでいる板を、何も変えていない最初の見た目に戻します。画面のスライダーやボタンも初期の位置に戻ります。" },
				{ "📌 永久保存", "押すと「永久保存中」(緑) になり、いまの板の設定が、これから出す板にも自動で付きます。もう一度押すと解除です。先に色や素材を変えてから押してください。" },
				{ "💾 保存", "板を変えると、板のボタンの右に出るボタンです。押すと「保存しました」となり、青い枠が消えます。板の見た目は、押す前からすでに反映されています。" },
			} },
			{ "選んだボタンと、もう一度押す解除", {
				{ "光ったボタン", "素材・色・プリセット・質感のセット・光のレシピなどのボタンは、押すと光って「いま選んでいるもの」が分かります。" },
				{ "もう一度押す", "光っているボタンをもう一度押すと、その設定をやめて、つける前の見た目に戻ります。切り替えのボタン (ツヤの種類など) は、もう一度押すと初期の設定に戻ります。" },
			} },
		} },

	{ id = "home", icon = "🏠", name = "ホーム", sum = "プロフィール・プレビュー・ヘルプ",
		intro = {
			"いちばん最初に開くページです。あなたの情報と、プレビュー・ヘルプのボタンがあります。",
		},
		groups = {
			{ "プロフィール", {
				{ "アイコン・名前・@ID・UserId", "あなたの Roblox のアイコンと表示名、@ID (ユーザー名)、UserId を表示します。アイコンは、読み込めるまで頭文字が出ます。" },
			} },
			{ "板の検出", {
				{ "見るフォルダ", "このスクリプトが板を探すフォルダの名前です。Workspace の「@ID + SpawnedInToys」フォルダの直下にある PalletLightBrown だけが、「板1・板2…」として出ます。他の人のフォルダや、フォルダの外の板は見ません。" },
				{ "見つかった板", "いま見つかっている板の数です。板を出すと数が増えます。「まだありません」の時は、見るフォルダの中に板が出ているか確かめてください。" },
			} },
			{ "つかう", {
				{ "プレビュー", "押すと、画面の左に小さなウィンドウが開いて、板の3Dモデルが表示されます。本体の画面は閉じません。本体で色や素材を変えると、プレビューの板に反映されます (本物の板は変わりません)。もう一度押すと閉じます。くわしくは「プレビュー」の説明を見てください。" },
				{ "ヘルプ", "いま見ているこの画面です。押すと本体が閉じて、ヘルプが開きます。ヘルプを閉じると、本体が自動でもう一度開きます。" },
			} },
			{ "はじめかた", {
				{ "はじめかた", "①下のバーで、変える板を選ぶ ②左のページで、色・素材・光などのボタンを押す ③気に入ったら「📌 永久保存」を押す、の3ステップです。押した瞬間に板へ反映されます。" },
			} },
		} },

	{ id = "color", icon = "🎨", name = "色", sum = "単色・2〜3色のグラデーション・流れる色",
		intro = {
			"板全体の色を決めるページです。単色 (パレット・HSV・RGB・16進数) と、2〜3色を混ぜるグラデーションがあります。",
			"色を決めたあとに素材を選んでも、色は消えません (素材の入れ方が「色は残す」の時)。色のボタンも、もう一度押すと、その色をやめられます。",
		},
		groups = {
			{ "カラー", {
				{ "カラー (24色のパレット)", "押すと、板全体がその色の単色になります。押した色には✔の印が出ます。もう一度押すと、その色をやめて、つける前の見た目に戻ります。グラデーションやレインボーが付いていた時は、先に外れます。" },
			} },
			{ "色を調整 (HSV)", {
				{ "色相", "色あいを、赤→黄→緑→水色→青→紫→赤の順に選びます。" },
				{ "彩度", "色の鮮やかさです。左に動かすほど白っぽく、右ほど鮮やかになります。" },
				{ "明度", "色の明るさです。左に動かすほど暗く、右ほど明るくなります。" },
			} },
			{ "色を調整 (RGB)", {
				{ "赤 R", "赤の量です。0 から 1 まで動かせます。" },
				{ "緑 G", "緑の量です。0 から 1 まで動かせます。" },
				{ "青 B", "青の量です。0 から 1 まで動かせます。" },
			} },
			{ "16進数", {
				{ "16進数 (#RRGGBB) と 適用", "「#FF8800」のような色のコードを入れて「適用」を押すと、その色の単色になります。# は付けても付けなくても大丈夫です。形が違うと、直すようにお知らせが出ます。" },
			} },
			{ "🌈 グラデーション (2〜3色を混ぜる)", {
				{ "見本の帯", "いま設定している色の並びを見せる帯です。板に付ける前の確認用で、板は変わりません。" },
				{ "おすすめのグラデーション (押すとすぐ付く)", "夕焼け / 海 / オーロラ / 炎 / 桜 / ミント / 宇宙 / 信号 / キャンディ / モノクロ の10種類です。押すとすぐ板に付き、色A・B・C の設定も、その色に変わります。もう一度押すと、グラデーションをやめます。" },
				{ "色A (はじまり)", "グラデーションの始まりの色です。パレットを押すか「色A の色相」を動かして決めます。適用したあとなら、動かすたびに板へ反映されます。" },
				{ "色B (おわり)", "グラデーションの終わりの色です。「色B の色相」で決めます。" },
				{ "色C (まんなか。なくてもOK)", "A と B のあいだに入れる、3つめの色です。「色C の色相」で決めます。使わない時は、すぐ下の「色C を使わない (2色にもどす)」を押します。" },
				{ "色C を使わない (2色にもどす)", "色C をなくして、A と B の2色にします。" },
				{ "混ぜる向き (板の向きでの 横 / 高さ / 奥行)", "板のどの向きに色を並べるかを、「X方向」「Y方向 (高さ)」「Z方向」から選びます。X方向は横、Y方向は高さ、Z方向は奥行きです。「色を流す」がONの間は、向きは流れ用の斜めの向きになります。" },
				{ "向きを反転 (A と B を入れ替え)", "A と B の位置を入れ替えます。" },
				{ "中間の位置 (色C の位置)", "色C の位置です。3色の時は C がどこに来るか、2色の時は色の変わり目の位置を決めます。" },
				{ "模様 (なめらか / 2本 / 3本 / 4本 / 6本 / 8本)", "「なめらか」は色がじわっと変わります。「2本」〜「8本」は、色がはっきり切り替わる縞模様になります。" },
				{ "なめらかに塗る (重ね貼り)", "ONだと、板の面ごとになめらかな色の並びを重ねて、きれいに見えます。OFFだと、パーツごとに1色ずつで軽くなります。" },
				{ "上面の向きを反転 (上面だけ逆に見える時)", "板の上の面だけ、グラデーションの向きが逆に見える時に押します。" },
			} },
			{ "流れるアニメーション", {
				{ "色を流す (なめらかに動く)", "ONにすると、色が板の上をなめらかに流れます。流れる向きは、ONにした時に1回だけランダムに決まり (斜めも含みます)、流している間は変わりません。OFFにして、もう一度ONにすると、新しい向きになります。" },
				{ "流れる速さ", "色が流れる速さです。動かすと自動でONになります。速さを変えても、向きは変わりません。" },
				{ "✨ グラデーションを板に適用", "いま設定している色・向き・模様を、板に付けます。" },
				{ "単色に戻す (グラデーションを外す)", "グラデーションを外して、1色に戻します。" },
			} },
		} },

	HP.material(),
	HP.preset(),
	HP.texture(),
	HP.light(),
	HP.fx(),
	HP.bg(),
	HP.grass(),

	{ id = "preview", icon = "👁", name = "プレビュー", sum = "3Dの板で見ながら試して、保存する",
		intro = {
			"ホームの「プレビュー」を押すと、画面の左に、小さなウィンドウが開きます。何も変えていない、ふつうの板の3Dモデルが、ゆっくり左まわりに回ります。",
			"本体は開いたままです。本体で色や素材などを変えると、プレビューの板だけが変わります (本物の板は変わりません)。気に入ったら「メイン保存」で保存できます。",
		},
		groups = {
			{ "見かた・動かしかた", {
				{ "ドラッグで回す", "プレビューの板を指やマウスでドラッグすると、ぐるっと360度、好きな角度から見られます。さわっている間は、自動の回転が止まります。10秒なにもしないと、また回りはじめます。" },
				{ "＋ / －", "プレビューの板を、大きく / 小さく表示します。" },
				{ "↺ 左まわり / ↻ 右まわり", "自動で回る向きを切り替えます。" },
				{ "🎯 視点をもどす", "見る角度と大きさを、はじめの状態に戻します。" },
				{ "プレビューでの見え方", "光や炎・雪などの粒、縁取りは、近い見た目でまねして出します。ゲーム本物の見え方とは少し違うことがあります。" },
			} },
			{ "保存する", {
				{ "💾 メイン保存", "プレビューの板の、いまの見た目を保存します。左のページ一覧の「その他」の下に、「プリセット1」のようなボタンが出ます。プリセットのボタンを押すと、選んでいる板が、その見た目になります。" },
				{ "プリセット1・2…", "押すと、選んでいる板が、保存した見た目に一瞬でなります。右上の ✕ で、そのプリセットを消せます。ゲームをやめると消えます。" },
				{ "プレビューを閉じる", "✕ か、ホームの「プレビューを閉じる」を押します。閉じると、本体のスライダーやボタンが、初期の位置に戻って、ふつうに板を設定できます。" },
			} },
		} },
}
end)()
do
	local HELP = HELP_DATA
	local hOpen = false
	local view = { level = 0, sec = 0, gi = nil }   -- いま何段目の、どのページか
	local FS_BODY = isMobile and 13 or 14

	local hw = mk("CanvasGroup", { Name = "HelpWindow", BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, Visible = false, Active = true, AnchorPoint = winAnchor, Position = win.Position, Size = UDim2.fromOffset(W, H) }, gui)
	corner(hw, 22)
	local hStroke = stroke(hw, 0.35, WHITE, 1.5)
	mk("UIGradient", { Rotation = 90, Color = winStrokeGrad.Color }, hStroke)
	local hScale = mk("UIScale", {}, hw)
	mk("TextButton", { Name = "InputSink", AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0, Active = true }, hw)
	local hBg = mk("Frame", { Name = "Bg", BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) }, hw)
	local hBgGrad = mk("UIGradient", { Rotation = 35, Color = bgGrad.Color }, hBg)
	local hFx = mk("Frame", { Name = "Fx", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ClipsDescendants = true }, hBg)
	local hb1 = mk("Frame", { BackgroundColor3 = blob1.BackgroundColor3, BackgroundTransparency = 0.8, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.88, 0.1), Size = UDim2.fromOffset(300, 300) }, hFx)
	corner(hb1, 150)
	local hb2 = mk("Frame", { BackgroundColor3 = blob2.BackgroundColor3, BackgroundTransparency = 0.82, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.1, 0.95), Size = UDim2.fromOffset(320, 320) }, hFx)
	corner(hb2, 160)

	local top = mk("Frame", { Name = "TopBar", Active = true, Position = UDim2.fromOffset(12, 10), Size = UDim2.fromOffset(W - 24, 50) }, hw)
	Lib.glass(top, 0.86, 16)
	local BACK_W = isMobile and 40 or 96
	local titleW = UDim2.new(1, -(16 + 42 + 8 + BACK_W + 8), 0, 30)
	local hTitle = text(top, "❓ ヘルプ", isMobile and 18 or 24, UDim2.fromOffset(16, isMobile and 10 or 2), titleW)
	hTitle.TextTruncate = Enum.TextTruncate.AtEnd
	local hCrumb = nil
	if not isMobile then
		hCrumb = text(top, "", 12, UDim2.fromOffset(17, 31), UDim2.new(1, -(16 + 42 + 8 + BACK_W + 8), 0, 16), nil, SOFT)
		hCrumb.TextTruncate = Enum.TextTruncate.AtEnd
	end
	local closeH = mk("TextButton", { Name = "Close", AutoButtonColor = false, Text = "✕", TextSize = 16, FontFace = FONT, TextColor3 = WHITE, Position = UDim2.new(1, -42, 0.5, -16), Size = UDim2.fromOffset(32, 32) }, top)
	Lib.glass(closeH, 0.75, 16)
	Lib.juice(closeH)
	local backH = mk("TextButton", { Name = "Back", AutoButtonColor = false, Text = isMobile and "‹" or "‹ もどる", TextSize = isMobile and 22 or 15, FontFace = FONT, TextColor3 = WHITE, Position = UDim2.new(1, -(42 + 8 + BACK_W), 0.5, -16), Size = UDim2.fromOffset(BACK_W, 32), Visible = false }, top)
	Lib.glass(backH, 0.75, 16)
	Lib.juice(backH)

	local body = mk("Frame", { Name = "Body", Position = UDim2.fromOffset(12, 68), Size = UDim2.fromOffset(W - 24, H - 68 - 12) }, hw)
	Lib.glass(body, 0.9, 16)
	local scroll = mk("ScrollingFrame", { Name = "Scroll", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.4, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0), Size = UDim2.fromScale(1, 1), ClipsDescendants = true }, body)
	mk("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 14) }, scroll)
	mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)

	local function box(order, tr, asButton, parent)
		local f = mk(asButton and "TextButton" or "Frame", { BackgroundColor3 = WHITE, BackgroundTransparency = tr or 0.88, BorderSizePixel = 0, LayoutOrder = order, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, parent or scroll)
		if asButton then
			f.AutoButtonColor = false
			f.Text = ""
			Lib.juice(f)
		end
		corner(f, 10)
		mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, f)
		mk("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, f)
		return f
	end
	local function para(parent, t, size, color, order)
		return mk("TextLabel", { BackgroundTransparency = 1, Text = t, TextSize = size, FontFace = FONT, TextColor3 = color or WHITE, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, LineHeight = 1.12, LayoutOrder = order or 0, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, parent)
	end
	local function titleBar(order, t)
		local f = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = order, Size = UDim2.new(1, 0, 0, 28) }, scroll)
		Lib.glass(f, 0.7, 13)
		local l = mk("TextLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0), Text = t, TextSize = 15, FontFace = FONT, TextColor3 = WHITE, TextTruncate = Enum.TextTruncate.AtEnd }, f)
		return f
	end
	local function bigButton(order, t, cb)
		local b = mk("TextButton", { AutoButtonColor = false, Text = t, TextSize = isMobile and 15 or 16, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = order, Size = UDim2.new(1, 0, 0, isMobile and 48 or 44) }, scroll)
		Lib.glass(b, 0.3, 14)
		mk("UIGradient", { Rotation = 20, Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2) }, b)
		Lib.juice(b)
		b.MouseButton1Click:Connect(function() pcall(cb) end)
		return b
	end
	local function countOf(s)
		local n = 0
		for _, g in ipairs(s.groups) do n = n + (g[3] or #g[2]) end
		return n
	end

	local render   -- (下で定義)
	local function go(level, sec, gi)
		view.level, view.sec, view.gi = level, sec or view.sec, gi
		render(true)
	end

	local function renderRoot()
		hTitle.Text = "❓ ヘルプ"
		if hCrumb then hCrumb.Text = "知りたいページを選んでください" end
		backH.Visible = false
		local c = box(1, 0.82)
		para(c, "知りたいページを選ぶと、そのページの説明が出ます。説明の中の「❓ 機能をひとつずつ見る」を押すと、ボタンやスライダー1つずつの使いかたが見られます。ヘルプを閉じると、本体の画面が自動でもう一度開きます。", FS_BODY, SOFT, 1)
		local gridF = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, scroll)
		mk("UIGridLayout", { CellSize = isMobile and UDim2.new(1, 0, 0, 62) or UDim2.new(0.5, -4, 0, 62), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder }, gridF)
		for i, s in ipairs(HELP) do
			local b = mk("TextButton", { Name = "Sec_" .. s.id, AutoButtonColor = false, Text = "", LayoutOrder = i }, gridF)
			Lib.glass(b, 0.84, 14)
			mk("UIGradient", { Rotation = 35, Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 0.9) }) }, b)
			text(b, s.icon, 28, UDim2.fromOffset(8, 0), UDim2.fromOffset(46, 62), Enum.TextXAlignment.Center)
			local nm = text(b, s.name, isMobile and 16 or 18, UDim2.fromOffset(58, 9), UDim2.new(1, -92, 0, 24))
			nm.TextTruncate = Enum.TextTruncate.AtEnd
			local sm = text(b, s.sum, isMobile and 11 or 12, UDim2.fromOffset(58, 35), UDim2.new(1, -92, 0, 18), nil, SOFT)
			sm.TextTruncate = Enum.TextTruncate.AtEnd
			text(b, "›", 28, UDim2.new(1, -34, 0, 0), UDim2.fromOffset(26, 62), Enum.TextXAlignment.Center, SOFT)
			Lib.juice(b)
			b.MouseButton1Click:Connect(function() go(1, i) end)
		end
	end

	local function renderSection(si)
		local s = HELP[si]
		hTitle.Text = s.icon .. " " .. s.name
		if hCrumb then hCrumb.Text = "ページの説明" end
		backH.Visible = true
		local n = countOf(s)
		local head = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 68) }, scroll)
		Lib.glass(head, 0.8, 14)
		mk("UIGradient", { Rotation = 35, Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0.88) }) }, head)
		text(head, s.icon, 34, UDim2.fromOffset(8, 0), UDim2.fromOffset(54, 68), Enum.TextXAlignment.Center)
		local nm = text(head, s.name, isMobile and 19 or 22, UDim2.fromOffset(66, 8), UDim2.new(1, -78, 0, 28))
		nm.TextTruncate = Enum.TextTruncate.AtEnd
		local sm = text(head, s.sum, isMobile and 12 or 13, UDim2.fromOffset(66, 38), UDim2.new(1, -78, 0, 22), nil, SOFT)
		sm.TextTruncate = Enum.TextTruncate.AtEnd
		bigButton(2, "❓ 機能をひとつずつ見る (" .. n .. "個)", function() go(2, si) end)
		for k, t in ipairs(s.intro) do
			local c = box(10 + k, 0.88)
			para(c, t, FS_BODY, WHITE, 1)
		end
		titleBar(40, "このページの中身 (押すと、その部分の説明へ)")
		for gi, g in ipairs(s.groups) do
			local names = {}
			for _, f in ipairs(g[2]) do
				if f[1] ~= "" then names[#names + 1] = f[1] end
			end
			local c = box(40 + gi, 0.86, true)
			para(c, g[1] .. "  (" .. (g[3] or #g[2]) .. ")", 15, CYAN, 1)
			para(c, g[4] or table.concat(names, "・"), isMobile and 12 or 13, SOFT, 2)
			c.MouseButton1Click:Connect(function() go(2, si, gi) end)
		end
		bigButton(100, "❓ 機能をひとつずつ見る (" .. n .. "個)", function() go(2, si) end)
	end

	local hdrs = {}
	local function jumpTo(gi)
		local fr = hdrs[gi]
		if not fr then return end
		task.delay(0.08, function()   -- 並びが決まるのを少し待ってから、その見出しの位置までスクロール
			if not fr.Parent then return end
			local ok, y = pcall(function()
				local sc = math.max(hScale.Scale, 0.05)
				return (fr.AbsolutePosition.Y - scroll.AbsolutePosition.Y) / sc + scroll.CanvasPosition.Y - 6
			end)
			if ok and type(y) == "number" then
				Lib.tween(scroll, { CanvasPosition = Vector2.new(0, math.max(0, y)) }, 0.5)
			end
		end)
	end
	local function renderFeatures(si, gi)
		local s = HELP[si]
		hTitle.Text = s.icon .. " " .. s.name .. " ・ ひとつずつ"
		if hCrumb then hCrumb.Text = "機能 " .. countOf(s) .. " 個の説明" end
		backH.Visible = true
		hdrs = {}
		if #s.groups > 1 then   -- 見出しへ飛ぶボタン
			local row = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, scroll)
			mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, row)
			for k, g in ipairs(s.groups) do
				local chip = mk("TextButton", { AutoButtonColor = false, Text = g[1], TextSize = isMobile and 12 or 13, FontFace = FONT, TextColor3 = WHITE, LayoutOrder = k, Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X }, row)
				Lib.glass(chip, 0.82, 14)
				mk("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, chip)
				Lib.juice(chip)
				chip.MouseButton1Click:Connect(function() jumpTo(k) end)
			end
		end
		for k, g in ipairs(s.groups) do
			hdrs[k] = titleBar(k * 100, g[1] .. "  (" .. (g[3] or #g[2]) .. ")")
			for fi, f in ipairs(g[2]) do
				local c = box(k * 100 + fi, 0.88)
				if f[1] ~= "" then   -- 名前が "" の項目は、説明 (名前と説明を1行ずつ並べた一覧) だけを出す
					local nameL = para(c, f[1], 15, CYAN, 1)
					nameL.LineHeight = 1
				end
				para(c, f[2], FS_BODY, WHITE, 2)
			end
		end
		if gi then jumpTo(gi) end
	end

	local function clear()
		for _, c in ipairs(scroll:GetChildren()) do
			if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
		end
	end
	render = function(animate)
		clear()
		scroll.CanvasPosition = Vector2.new(0, 0)
		if view.level == 0 then
			renderRoot()
		elseif view.level == 1 then
			renderSection(view.sec)
		else
			renderFeatures(view.sec, view.gi)
		end
		if animate then   -- 横からふわっと入ってくる
			scroll.Position = UDim2.fromOffset(18, 0)
			Lib.tween(scroll, { Position = UDim2.fromOffset(0, 0) }, 0.4)
		end
	end

	backH.MouseButton1Click:Connect(function()
		if view.level >= 2 then go(1, view.sec) elseif view.level == 1 then go(0, 0) end
	end)

	local blobTw = {}
	local function blobsRun(on)
		for _, t in ipairs(blobTw) do t:Cancel() end
		blobTw = {}
		local show = blobEnabled and blobStyleOn
		hb1.Visible, hb2.Visible = show, show
		if not on or not show then return end
		for _, e in ipairs({ { hb1, UDim2.fromScale(0.7, 0.24), 7 }, { hb2, UDim2.fromScale(0.22, 0.8), 8 } }) do
			local tw = TweenService:Create(e[1], TweenInfo.new(e[3], Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = e[2] })
			tw:Play()
			blobTw[#blobTw + 1] = tw
		end
	end

	function UIs.openHelp()
		if hOpen then return end
		hOpen = true
		UIs.helpOpen = true
		if UIs.pv.hideForHelp then pcall(UIs.pv.hideForHelp, true) end   -- プレビューの小さな窓は、ヘルプの間だけ隠す
		toggle.Visible = false
		view.level, view.sec, view.gi = 0, 0, nil
		hBgGrad.Color = bgGrad.Color   -- 本体と同じ背景の色・光にそろえる
		hb1.BackgroundColor3 = blob1.BackgroundColor3
		hb2.BackgroundColor3 = blob2.BackgroundColor3
		hw.Position = win.Position
		fit()
		render(false)
		setOpen(false)   -- 本体は閉じる
		hw.Visible = true
		hScale.Scale = 0.9 * fitScale
		hw.GroupTransparency = 1
		Lib.tween(hScale, { Scale = fitScale }, 0.6)
		Lib.tween(hw, { GroupTransparency = uiCfg.alpha }, 0.4)
		blobsRun(true)
	end

	function UIs.closeHelp()
		if not hOpen then return end
		hOpen = false
		UIs.helpOpen = false
		blobsRun(false)
		Lib.tween(hScale, { Scale = 0.9 * fitScale }, 0.4)
		local t = Lib.tween(hw, { GroupTransparency = 1 }, 0.3)
		t.Completed:Connect(function()
			if not hOpen then hw.Visible = false end
		end)
		toggle.Visible = toggleRevealed
		setOpen(true)   -- 本体を、もう一度開く
		if UIs.pv.hideForHelp then pcall(UIs.pv.hideForHelp, false) end
	end
	closeH.MouseButton1Click:Connect(function() UIs.closeHelp() end)
	Lib.drag(top, hw)
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if hOpen then
			fit()
			Lib.tween(hScale, { Scale = fitScale }, 0.3)
		end
	end)
	UIs.helpDbg = { go = go, view = view, data = HELP, win = hw, scroll = scroll }
end
(function()
	local PVM = (function()
local PVM = {}

function PVM.num(keys, t)
	local n = #keys
	if n == 0 then return 0 end
	if t ~= t then t = 0 end
	if t <= keys[1][1] then return keys[1][2] end
	if t >= keys[n][1] then return keys[n][2] end
	for i = 2, n do
		local k1 = keys[i]
		if t <= k1[1] then
			local k0 = keys[i - 1]
			local span = k1[1] - k0[1]
			if span <= 1e-9 then return k1[2] end
			return k0[2] + (k1[2] - k0[2]) * ((t - k0[1]) / span)
		end
	end
	return keys[n][2]
end

function PVM.col(keys, t)
	local n = #keys
	if n == 0 then return 1, 1, 1 end
	if t ~= t then t = 0 end
	if t <= keys[1][1] then local k = keys[1] return k[2], k[3], k[4] end
	if t >= keys[n][1] then local k = keys[n] return k[2], k[3], k[4] end
	for i = 2, n do
		local k1 = keys[i]
		if t <= k1[1] then
			local k0 = keys[i - 1]
			local span = k1[1] - k0[1]
			if span <= 1e-9 then return k1[2], k1[3], k1[4] end
			local u = (t - k0[1]) / span
			return k0[2] + (k1[2] - k0[2]) * u, k0[3] + (k1[3] - k0[3]) * u, k0[4] + (k1[4] - k0[4]) * u
		end
	end
	local k = keys[n]
	return k[2], k[3], k[4]
end

function PVM.faceT(px, py, W, H, deg, ox, oy)
	local r = math.rad(deg or 0)
	local c, s = math.cos(r), math.sin(r)
	local L = W * math.abs(c) + H * math.abs(s)
	if L < 1e-9 then return 0.5 end
	return 0.5 + ((px - (ox or 0) * W) * c + (py - (oy or 0) * H) * s) / L
end

local function clamp(v, a, b)
	if v < a then return a end
	if v > b then return b end
	return v
end
PVM.clamp = clamp

function PVM.layout(W, H, deg, cap, maxAxis, maxCell)
	cap = math.max(1, math.floor(cap or 1))
	maxAxis = maxAxis or 40
	maxCell = maxCell or 12
	if W <= 1e-6 or H <= 1e-6 then return 1, 1 end
	local r = math.rad(deg or 0)
	local c, s = math.abs(math.cos(r)), math.abs(math.sin(r))
	if s < 0.06 then return clamp(cap, 1, maxAxis), 1 end
	if c < 0.06 then return 1, clamp(cap, 1, maxAxis) end
	local nu = clamp(math.floor(math.sqrt(cap * W / H) + 0.5), 1, maxCell)
	local nv = clamp(math.floor(cap / nu), 1, maxCell)
	while nu * nv > cap and (nu > 1 or nv > 1) do
		if nu >= nv and nu > 1 then nu = nu - 1 else nv = nv - 1 end
	end
	return nu, nv
end

function PVM.alloc(weights, total, lo, hi)
	local n = #weights
	local out = {}
	if n == 0 then return out end
	lo, hi = lo or 1, hi or 48
	if n > total then   -- 面が予算より多い: 広い面から 1マスずつだけ配って、残りは 0 (その面は出さない)
		local order = {}
		for i = 1, n do order[i] = i end
		table.sort(order, function(a, b)
			if weights[a] ~= weights[b] then return weights[a] > weights[b] end
			return a < b
		end)
		for i = 1, n do out[i] = 0 end
		for r = 1, math.max(0, math.floor(total)) do out[order[r]] = 1 end
		return out
	end
	local sum = 0
	for i = 1, n do sum = sum + math.max(weights[i], 1e-9) end
	for i = 1, n do
		local share = math.floor(total * math.max(weights[i], 1e-9) / sum + 0.5)
		out[i] = clamp(share, lo, hi)
	end
	local used = 0
	for i = 1, n do used = used + out[i] end
	local guard = 0
	while used > total and guard < 100000 do
		guard = guard + 1
		local bi, bv = nil, 0
		for i = 1, n do
			if out[i] > bv then bi, bv = i, out[i] end
		end
		if not bi or bv <= 1 then break end
		out[bi] = out[bi] - 1
		used = used - 1
	end
	return out
end

function PVM.orbit(cx, cy, cz, yaw, pitch, dist)
	local cp = math.cos(pitch)
	return cx + dist * cp * math.sin(yaw), cy + dist * math.sin(pitch), cz + dist * cp * math.cos(yaw)
end
PVM.PITCH_MAX = 1.4
function PVM.clampPitch(p) return clamp(p, -PVM.PITCH_MAX, PVM.PITCH_MAX) end
function PVM.fitDist(radius, fovDeg, margin)
	local half = math.rad((fovDeg or 40) / 2)
	return radius / math.sin(half) * (margin or 1)
end
function PVM.spin(yaw, dt, speed, dir)
	return (yaw + dt * speed * dir) % (math.pi * 2)
end
function PVM.autoSpin(now, lastTouch, idle, dragging)
	return (not dragging) and (now - lastTouch >= idle)
end

local FXK = {
	fire = { life = { 0.7, 1.3 }, s0 = 13, s1 = 3, a0 = 0.35, a1 = 1, round = true },
	smoke = { life = { 2.4, 3.6 }, s0 = 8, s1 = 26, a0 = 0.6, a1 = 1, round = true },
	sparkle = { life = { 1, 2 }, s0 = 4, s1 = 0, a0 = 0, a1 = 1, round = true },
	confetti = { life = { 1.6, 2.6 }, s0 = 6, s1 = 6, a0 = 0, a1 = 0.9, round = false },
	snow = { life = { 3.5, 5.5 }, s0 = 4, s1 = 3, a0 = 0.15, a1 = 1, round = true },
	sakura = { life = { 3.5, 5.5 }, s0 = 7, s1 = 5, a0 = 0.15, a1 = 1, round = false },
	firefly = { life = { 3, 5 }, s0 = 5, s1 = 5, a0 = 0.9, a1 = 1, round = true },
	bubbles = { life = { 2, 3.5 }, s0 = 6, s1 = 14, a0 = 0.6, a1 = 1, round = true },
	embers = { life = { 1.4, 2.8 }, s0 = 3.5, s1 = 1, a0 = 0.1, a1 = 1, round = true },
}
PVM.FXK = FXK
PVM.FX_NAMES = { "fire", "smoke", "sparkle", "confetti", "snow", "sakura", "firefly", "bubbles", "embers" }

local function rr(rnd, a, b) return a + (b - a) * rnd() end

function PVM.spawn(kind, rnd)
	local k = FXK[kind]
	if not k then return nil end
	local p = {
		kind = kind, age = 0, life = rr(rnd, k.life[1], k.life[2]), s0 = k.s0, s1 = k.s1, a0 = k.a0, a1 = k.a1, round = k.round,
		x = 0.5, y = 0.6, vx = 0, vy = 0, ax = 0, ay = 0, rot = 0, vr = 0, hue = rnd(), wob = rnd() * 6.28,
	}
	if kind == "fire" then
		p.x, p.y = rr(rnd, 0.38, 0.62), rr(rnd, 0.56, 0.64)
		p.vx, p.vy = rr(rnd, -0.03, 0.03), rr(rnd, -0.38, -0.55)
	elseif kind == "smoke" then
		p.x, p.y = rr(rnd, 0.38, 0.62), rr(rnd, 0.5, 0.58)
		p.vx, p.vy = rr(rnd, -0.02, 0.04), rr(rnd, -0.1, -0.16)
	elseif kind == "sparkle" then
		p.x, p.y = rr(rnd, 0.22, 0.78), rr(rnd, 0.3, 0.7)
		p.vx, p.vy = rr(rnd, -0.02, 0.02), rr(rnd, -0.08, -0.02)
	elseif kind == "confetti" then
		p.x, p.y = rr(rnd, 0.42, 0.58), rr(rnd, 0.52, 0.6)
		p.vx, p.vy = rr(rnd, -0.3, 0.3), rr(rnd, -0.75, -0.45)
		p.ay = 1.5
		p.rot, p.vr = rnd() * 360, rr(rnd, -300, 300)
	elseif kind == "snow" then
		p.x, p.y = rr(rnd, 0.12, 0.88), rr(rnd, 0.02, 0.1)
		p.vx, p.vy = rr(rnd, -0.02, 0.02), rr(rnd, 0.1, 0.16)
	elseif kind == "sakura" then
		p.x, p.y = rr(rnd, 0.12, 0.88), rr(rnd, 0.02, 0.1)
		p.vx, p.vy = rr(rnd, -0.03, 0.03), rr(rnd, 0.07, 0.12)
		p.rot, p.vr = rnd() * 360, rr(rnd, -120, 120)
	elseif kind == "firefly" then
		p.x, p.y = rr(rnd, 0.2, 0.8), rr(rnd, 0.3, 0.8)
		p.vx, p.vy = rr(rnd, -0.03, 0.03), rr(rnd, -0.03, 0.02)
	elseif kind == "bubbles" then
		p.x, p.y = rr(rnd, 0.28, 0.72), rr(rnd, 0.62, 0.72)
		p.vx, p.vy = rr(rnd, -0.02, 0.02), rr(rnd, -0.14, -0.2)
	elseif kind == "embers" then
		p.x, p.y = rr(rnd, 0.3, 0.7), rr(rnd, 0.58, 0.66)
		p.vx, p.vy = rr(rnd, -0.05, 0.05), rr(rnd, -0.2, -0.38)
	end
	return p
end

function PVM.step(p, dt)
	p.age = p.age + dt
	if p.age >= p.life then return false end
	p.vx = p.vx + p.ax * dt
	p.vy = p.vy + p.ay * dt
	local drift = 0
	if p.kind == "snow" or p.kind == "sakura" then
		drift = math.sin(p.age * 1.8 + p.wob) * 0.045
	elseif p.kind == "firefly" or p.kind == "bubbles" then
		drift = math.sin(p.age * 1.3 + p.wob) * 0.03
	end
	p.x = p.x + (p.vx + drift) * dt
	p.y = p.y + p.vy * dt
	p.rot = p.rot + p.vr * dt
	return true
end

function PVM.look(p)
	local u = math.min(1, math.max(0, p.age / p.life))
	local size = p.s0 + (p.s1 - p.s0) * u
	local a
	if p.kind == "firefly" then
		a = 0.15 + 0.55 * (0.5 + 0.5 * math.sin(p.age * 3.2 + p.wob))
		if u < 0.15 then a = 1 - (1 - a) * (u / 0.15) elseif u > 0.85 then a = 1 - (1 - a) * ((1 - u) / 0.15) end
	elseif p.kind == "sparkle" then
		local tw = math.sin(u * math.pi)
		a = 1 - tw
	else
		local fin = math.min(1, u / 0.12)
		local fout = u > 0.6 and (1 - (u - 0.6) / 0.4) or 1
		a = 1 - fin * fout * (1 - p.a0)
	end
	return size, math.min(1, math.max(0, a)), u
end


function PVM.faceBasis(c, size, r, u)
	local function toWorld(lx, ly, lz)
		return c[4] * lx + c[5] * ly + c[6] * lz, c[7] * lx + c[8] * ly + c[9] * lz, c[10] * lx + c[11] * ly + c[12] * lz
	end
	local nx = r[2] * u[3] - r[3] * u[2]   -- 外向き = 右 × 上 (パーツの座標系)
	local ny = r[3] * u[1] - r[1] * u[3]
	local nz = r[1] * u[2] - r[2] * u[1]
	local sx, sy, sz = size[1], size[2], size[3]
	local b = {}
	b.w = math.abs(r[1]) * sx + math.abs(r[2]) * sy + math.abs(r[3]) * sz
	b.h = math.abs(u[1]) * sx + math.abs(u[2]) * sy + math.abs(u[3]) * sz
	local half = 0.5 * (math.abs(nx) * sx + math.abs(ny) * sy + math.abs(nz) * sz)
	local ox, oy, oz = toWorld(nx * half, ny * half, nz * half)
	b.cx, b.cy, b.cz = c[1] + ox, c[2] + oy, c[3] + oz
	b.rx, b.ry, b.rz = toWorld(r[1], r[2], r[3])
	b.ux, b.uy, b.uz = toWorld(u[1], u[2], u[3])
	b.nx, b.ny, b.nz = toWorld(nx, ny, nz)
	return b
end

function PVM.cellPos(b, nu, nv, i, j)
	local px = ((i - 0.5) / nu - 0.5) * b.w
	local py = ((j - 0.5) / nv - 0.5) * b.h
	return b.cx + b.rx * px - b.ux * py, b.cy + b.ry * px - b.uy * py, b.cz + b.rz * px - b.uz * py, px, py
end

function PVM.layerAt(L, px, py, W, H)
	local t = PVM.faceT(px, py, W, H, L.rot, L.ox, L.oy)
	local r, g, b = L.r, L.g, L.b
	if L.ck then
		local cr, cg, cb = PVM.col(L.ck, t)
		r, g, b = r * cr, g * cg, b * cb
	end
	local gt = L.nk and PVM.num(L.nk, t) or 0
	return r, g, b, (1 - L.bgT) * (1 - gt)
end

function PVM.blend(layers, px, py, W, H)
	local pr, pg, pb, T = 0, 0, 0, 1
	for i = 1, #layers do
		local r, g, b, a = PVM.layerAt(layers[i], px, py, W, H)
		if a > 0.0005 then
			pr = pr * (1 - a) + r * a
			pg = pg * (1 - a) + g * a
			pb = pb * (1 - a) + b * a
			T = T * (1 - a)
		end
	end
	local A = 1 - T
	if A < 0.0005 then return 1, 1, 1, 0 end
	return pr / A, pg / A, pb / A, A
end

function PVM.haloK(brightness)
	if brightness ~= brightness or brightness <= 0.01 then return 0 end
	return clamp(brightness / 3.5, 0, 1)
end
function PVM.haloSize(range)
	if range ~= range then range = 8 end
	return clamp(0.5 + range / 40, 0.55, 1.5)
end
function PVM.haloRings(k)
	return { 1 - 0.1 * k, 1 - 0.16 * k, 1 - 0.24 * k, 1 - 0.34 * k }
end

return PVM
	end)()

	local pv = UIs.pv
	local CS_W, CS_H = 292, 410                 -- 窓の大きさ (スマホは UIScale で小さくする)
	local ST_W, ST_H = CS_W - 20, 250           -- 3D を出す部分
	local SPIN_SPEED, IDLE_SEC, FOV = 0.3, 10, 38
	local CELLS_TOTAL = isMobile and 240 or 420 -- 重ね貼りのまねに使う板の数 (全部あわせて)
	local EDGE_FACES = isMobile and 10 or 24    -- 角の輝きの線を引く面の数
	local MAX_SPRITES = isMobile and 22 or 36   -- 窓の上に出す粒の数 (全部あわせて)
	local ANIM_HZ = isMobile and 20 or 30       -- 動く重ね貼り (流れる色・光の走り) を塗り直す回数 (1秒に)
	local HOME_YAW, HOME_PITCH = 0.55, 0.42
	local FACE_AX = {}                          -- エンジンの面の表 → 数字だけの向き
	for _, f in ipairs(ENG.FACES) do
		FACE_AX[f[1]] = { { f[2].X, f[2].Y, f[2].Z }, { f[3].X, f[3].Y, f[3].Z } }
	end
	local FX_BASE = {                           -- 粒の色 (板に付いている粒の色が読めた時は、そちらを使う)
		fire = Color3.fromRGB(255, 150, 50), smoke = Color3.fromRGB(130, 130, 140), sparkle = Color3.fromRGB(255, 244, 170),
		confetti = Color3.fromRGB(255, 120, 200), snow = Color3.fromRGB(240, 248, 255), sakura = Color3.fromRGB(255, 170, 200),
		firefly = Color3.fromRGB(205, 255, 120), bubbles = Color3.fromRGB(170, 225, 255), embers = Color3.fromRGB(255, 120, 40),
	}

	local UI        -- ウィンドウの部品 (最初に開いた時に作って、あとは使いまわす)
	local P         -- 開いている間の状態 (閉じたら nil)
	local presets = {}   -- 保存したプリセット { n = 番号, ops = { {種類, 値}, ... }, btn = ボタン }
	local wireUI, savePreset, wired   -- (下で作る。ボタンの接続は、最初にプレビューを開いた時に1回だけ)

	local function touch() if P then P.lastTouch = os.clock() end end
	local SAVE_TEXT = "💾 メイン保存"

	local function buildWindow()
		local u = {}
		u.win = mk("CanvasGroup", { Name = "PreviewWindow", BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, Visible = false, Active = true, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 24, 0.5, 0), Size = UDim2.fromOffset(CS_W, CS_H) }, gui)
		corner(u.win, 20)
		local st = stroke(u.win, 0.35, WHITE, 1.5)
		mk("UIGradient", { Rotation = 90, Color = winStrokeGrad.Color }, st)
		u.scale = mk("UIScale", {}, u.win)
		mk("TextButton", { Name = "InputSink", AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0, Active = true }, u.win)
		local bg = mk("Frame", { Name = "Bg", BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) }, u.win)
		u.bgGrad = mk("UIGradient", { Rotation = 35, Color = bgGrad.Color }, bg)

		u.top = mk("Frame", { Name = "TopBar", Active = true, Position = UDim2.fromOffset(10, 8), Size = UDim2.fromOffset(CS_W - 20, 34) }, u.win)
		Lib.glass(u.top, 0.86, 14)
		text(u.top, "👁 プレビュー", 17, UDim2.fromOffset(12, 0), UDim2.new(1, -60, 1, 0))
		u.close = mk("TextButton", { Name = "Close", AutoButtonColor = false, Text = "✕", TextSize = 14, FontFace = FONT, TextColor3 = WHITE, Position = UDim2.new(1, -34, 0.5, -13), Size = UDim2.fromOffset(26, 26) }, u.top)
		Lib.glass(u.close, 0.75, 13)
		Lib.juice(u.close)

		u.stage = mk("Frame", { Name = "Stage", BackgroundColor3 = WHITE, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(10, 48), Size = UDim2.fromOffset(ST_W, ST_H) }, u.win)
		corner(u.stage, 14)
		stroke(u.stage, 0.45, WHITE, 1)
		mk("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(44, 50, 96), Color3.fromRGB(8, 10, 24)) }, u.stage)
		u.halo = {}
		for k = 1, 4 do
			local c = mk("Frame", { Name = "Halo" .. k, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromScale(0.5, 0.52), Size = UDim2.fromOffset(10, 10) }, u.stage)
			mk("UICorner", { CornerRadius = UDim.new(0.5, 0) }, c)
			u.halo[k] = c
		end
		u.vp = mk("ViewportFrame", { Name = "View", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Ambient = Color3.fromRGB(128, 132, 156), LightColor = Color3.fromRGB(255, 246, 232), LightDirection = Vector3.new(-0.45, -1, -0.6) }, u.stage)
		u.fx = mk("Frame", { Name = "Fx", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ClipsDescendants = true }, u.stage)
		u.sprites = {}
		for k = 1, MAX_SPRITES do
			local f = mk("Frame", { Name = "Sprite", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, Size = UDim2.fromOffset(6, 6) }, u.fx)
			mk("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f)
			u.sprites[k] = f
		end
		u.ring = mk("Frame", { Name = "Outline", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) }, u.stage)
		corner(u.ring, 14)
		u.ringStroke = mk("UIStroke", { Color = WHITE, Thickness = 3, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, u.ring)
		u.grab = mk("TextButton", { Name = "Grab", AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 5, Active = true }, u.stage)

		local bw = math.floor((ST_W - 4 * 6) / 5)
		local bx = 10 + math.floor((ST_W - (5 * bw + 4 * 6)) / 2)
		local function pbtn(k, name, label)
			local b = mk("TextButton", { Name = name, AutoButtonColor = false, Text = label, TextSize = 17, FontFace = FONT, TextColor3 = WHITE, Position = UDim2.fromOffset(bx + (k - 1) * (bw + 6), 306), Size = UDim2.fromOffset(bw, 30) }, u.win)
			Lib.glass(b, 0.84, 10)
			Lib.juice(b)
			return b
		end
		u.bOut, u.bIn = pbtn(1, "Zoom－", "－"), pbtn(2, "Zoom＋", "＋")
		u.bLeft, u.bRight, u.bHome = pbtn(3, "Spin↺", "↺"), pbtn(4, "Spin↻", "↻"), pbtn(5, "Home", "🎯")
		u.status = text(u.win, "", 12, UDim2.fromOffset(10, 340), UDim2.fromOffset(CS_W - 20, 16), Enum.TextXAlignment.Center, SOFT)
		u.save = mk("TextButton", { Name = "メイン保存", AutoButtonColor = false, Text = SAVE_TEXT, TextSize = 16, FontFace = FONT, TextColor3 = WHITE, Position = UDim2.fromOffset(10, 362), Size = UDim2.fromOffset(CS_W - 20, 34), ClipsDescendants = true }, u.win)
		Lib.glass(u.save, 0.1, 12)
		u.save.BackgroundColor3 = WHITE
		mk("UIGradient", { Rotation = 20, Color = ColorSequence.new(Color3.fromRGB(16, 185, 129), Color3.fromRGB(56, 189, 248)) }, u.save)
		Lib.juice(u.save)
		return u
	end

	local function place()
		local vpS = gui.AbsoluteSize
		local s
		if isMobile then   -- 左上に、画面のよこ半分までの大きさで (ドラッグで動かせる)
			s = math.clamp(math.min(vpS.X * 0.5 / CS_W, (vpS.Y - 24) / CS_H), 0.55, 0.9)
			UI.win.AnchorPoint = Vector2.new(0, 0)
			UI.win.Position = UDim2.new(0, 8, 0, 8)
		else   -- 本体は右はしに開くので、左の空いている所に出す (空きが足りなければ小さくする)
			local free = vpS.X - W * fitScale - 24 - 24 - 12
			s = math.clamp(math.min(free / CS_W, (vpS.Y - 32) / CS_H, 1), 0.6, 1)
			UI.win.AnchorPoint = Vector2.new(0, 0.5)
			UI.win.Position = UDim2.new(0, 24, 0.5, 0)
		end
		return s
	end

	local Mir = {}
	local V3 = Vector3.new
	local function readLayer(sg, name)
		local fr = sg:FindFirstChild(name)
		if not fr then return nil end
		local gr = fr:FindFirstChildOfClass("UIGradient")
		local bc = fr.BackgroundColor3
		local L = { fr = fr, gr = gr, r = bc.R, g = bc.G, b = bc.B, bgT = fr.BackgroundTransparency, rot = 0, ox = 0, oy = 0 }
		if gr then
			L.rot = gr.Rotation
			local off = gr.Offset
			L.ox, L.oy = off.X, off.Y
			local ck, nk = {}, {}
			for _, k in ipairs(gr.Color.Keypoints) do
				local v = k.Value
				ck[#ck + 1] = { k.Time, v.R, v.G, v.B }
			end
			for _, k in ipairs(gr.Transparency.Keypoints) do nk[#nk + 1] = { k.Time, k.Value } end
			L.ck, L.nk = ck, nk
		end
		return L
	end

	local function newPlate(folder)
		local p = Instance.new("Part")
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.CastShadow = false
		p.Material = Enum.Material.SmoothPlastic
		p.Transparency = 1
		p.Parent = folder
		return p
	end
	local function plateAt(p, b, fx, fy, sx, sy, th, off)   -- 面の上 (中心から 右へ fx / 上へ fy) に、大きさ sx × sy の板を置く
		p.Size = V3(math.max(sx, 1e-3), math.max(sy, 1e-3), th)
		p.CFrame = CFrame.fromMatrix(V3(b.cx + b.rx * fx + b.ux * fy + b.nx * off, b.cy + b.ry * fx + b.uy * fy + b.ny * off, b.cz + b.rz * fx + b.uz * fy + b.nz * off), V3(b.rx, b.ry, b.rz), V3(b.ux, b.uy, b.uz))
	end
	local EDGE_LIGHT, EDGE_DARK = Color3.new(0.97, 0.98, 1), Color3.new(0.36, 0.37, 0.43)

	local function buildEdge(rec, off, th)
		for _, s in ipairs(rec.strips) do s:Destroy() end
		rec.strips = {}
		local fe = rec.sg:FindFirstChild("Edge")
		local es = fe and fe:FindFirstChildOfClass("UIStroke")
		if not es or P.edgeLeft <= 0 then return end
		P.edgeLeft = P.edgeLeft - 1
		local b = rec.b
		local cv = rec.sg.CanvasSize
		local k = math.max(b.w, b.h) / math.max(cv.X, cv.Y, 1)   -- 画面の点 → 板の大きさ
		local inset, t = fe.Position.X.Offset * k, math.max(es.Thickness * k, 0.01)
		local tr = es.Transparency
		local function strip(fx, fy, sx, sy, col)
			local p = newPlate(P.folder)
			plateAt(p, b, fx, fy, sx, sy, th, off * 2)
			p.Color = col
			p.Transparency = tr
			rec.strips[#rec.strips + 1] = p
		end
		local hw, hh = b.w / 2 - inset - t / 2, b.h / 2 - inset - t / 2
		strip(0, hh, b.w - 2 * inset, t, EDGE_LIGHT)
		strip(-hw, 0, t, b.h - 2 * inset - 2 * t, EDGE_LIGHT)
		strip(0, -hh, b.w - 2 * inset, t, EDGE_DARK)
		strip(hw, 0, t, b.h - 2 * inset - 2 * t, EDGE_DARK)
	end

	local function paintRec(rec)
		local Ls, n, b = rec.layers, rec.nu * rec.nv, rec.b
		local cache = rec.cache
		for i = 1, n do
			local r, g, bl, a = PVM.blend(Ls, rec.pxs[i], rec.pys[i], b.w, b.h)
			local c = cache[i]
			if not c then
				c = { -1, -1, -1, -1 }
				cache[i] = c
			end
			if math.abs(c[1] - r) > 0.004 or math.abs(c[2] - g) > 0.004 or math.abs(c[3] - bl) > 0.004 or math.abs(c[4] - a) > 0.004 then
				c[1], c[2], c[3], c[4] = r, g, bl, a
				local pl = rec.plates[i]
				pl.Color = Color3.new(r, g, bl)
				pl.Transparency = 1 - a
			end
		end
	end

	function Mir.sync()
		local pm = P.pm
		local recs, list = {}, {}
		for _, part in ipairs(pm:GetChildren()) do
			if part:IsA("BasePart") then
				for _, sg in ipairs(part:GetChildren()) do
					if sg.Name == "SkinFace" and sg:IsA("SurfaceGui") then
						local ax = FACE_AX[sg.Face.Name]
						if ax then
							local comps = { part.CFrame:GetComponents() }
							local sz = part.Size
							local rec = P.recs[sg] or { sg = sg, plates = {}, cache = {}, pxs = {}, pys = {}, strips = {}, nu = 0, nv = 0 }
							rec.part = part
							rec.b = PVM.faceBasis(comps, { sz.X, sz.Y, sz.Z }, ax[1], ax[2])
							local Ls = {}
							rec.G, rec.Gloss, rec.Sheen = readLayer(sg, "G"), readLayer(sg, "Gloss"), readLayer(sg, "Sheen")
							for _, L in ipairs({ rec.G or false, rec.Gloss or false, rec.Sheen or false }) do
								if L then Ls[#Ls + 1] = L end
							end
							rec.layers = Ls
							recs[sg] = rec
							list[#list + 1] = rec
						end
					end
				end
			end
		end
		for sg, rec in pairs(P.recs) do
			if not recs[sg] then
				for _, pl in ipairs(rec.plates) do pl:Destroy() end
				for _, pl in ipairs(rec.strips) do pl:Destroy() end
			end
		end
		P.recs = recs
		local want, weights = {}, {}
		for _, rec in ipairs(list) do
			if #rec.layers > 0 then
				want[#want + 1] = rec
				weights[#weights + 1] = rec.b.w * rec.b.h
			end
		end
		local caps = PVM.alloc(weights, CELLS_TOTAL, 2, 48)
		local off = P.eps
		local th = P.eps * 0.4
		local isWant = {}
		for k, rec in ipairs(want) do
			isWant[rec] = true
			local L = rec.G or rec.Gloss or rec.Sheen
			local nu, nv = 0, 0
			if caps[k] > 0 then nu, nv = PVM.layout(rec.b.w, rec.b.h, L.rot, caps[k]) end
			if nu ~= rec.nu or nv ~= rec.nv then   -- 形が変わった: 板を作り直す
				for _, pl in ipairs(rec.plates) do pl:Destroy() end
				rec.plates, rec.cache, rec.pxs, rec.pys = {}, {}, {}, {}
				rec.nu, rec.nv = nu, nv
				local i = 0
				for j = 1, nv do
					for ii = 1, nu do
						i = i + 1
						local _, _, _, px, py = PVM.cellPos(rec.b, nu, nv, ii, j)
						local pl = newPlate(P.folder)
						plateAt(pl, rec.b, px, -py, rec.b.w / nu, rec.b.h / nv, th, off)
						rec.plates[i], rec.pxs[i], rec.pys[i] = pl, px, py
					end
				end
			end
			if nu > 0 then paintRec(rec) end
		end
		for _, rec in ipairs(list) do
			if not isWant[rec] and #rec.plates > 0 then   -- 重ねるものが無くなった面
				for _, pl in ipairs(rec.plates) do pl:Destroy() end
				rec.plates, rec.cache, rec.pxs, rec.pys, rec.nu, rec.nv = {}, {}, {}, {}, 0, 0
			end
		end
		P.edgeLeft = EDGE_FACES
		table.sort(list, function(x, y) return x.b.w * x.b.h > y.b.w * y.b.h end)
		for _, rec in ipairs(list) do buildEdge(rec, off, th) end
		local anim = {}
		local sheen = (pm:GetAttribute("PS_Sheen") or 0) > 0
		for _, rec in ipairs(list) do
			if rec.nu > 0 then
				local flow = rec.G and rec.G.fr:GetAttribute("PS_tc") ~= nil
				local sh = sheen and rec.Sheen ~= nil
				if flow or sh then anim[#anim + 1] = { rec = rec, flow = flow, sheen = sh } end
			end
		end
		P.anim = anim
	end

	function Mir.animate()
		for _, e in ipairs(P.anim) do
			local rec = e.rec
			if rec.sg.Parent then
				if e.flow then
					local L = readLayer(rec.sg, "G")
					if L then
						rec.G = L
						local Ls = {}
						for _, x in ipairs({ rec.G or false, rec.Gloss or false, rec.Sheen or false }) do
							if x then Ls[#Ls + 1] = x end
						end
						rec.layers = Ls
					end
				end
				if e.sheen and rec.Sheen and rec.Sheen.gr then
					local off = rec.Sheen.gr.Offset
					rec.Sheen.ox, rec.Sheen.oy = off.X, off.Y
				end
				paintRec(rec)
			end
		end
	end

	local function scanLook(pm)
		local look = { fx = {} }
		local host = pm:FindFirstChild("SoundPart") or pm.PrimaryPart
		local l = host and host:FindFirstChild("SkinGlow")
		if l then look.glow = l end
		look.outline = pm:FindFirstChild("SkinOutline")
		for _, part in ipairs(pm:GetChildren()) do
			if part:IsA("BasePart") then
				for _, c in ipairs(part:GetChildren()) do
					local nm = c.Name
					if nm:sub(1, 7) == "SkinFx_" and c:IsA("ParticleEmitter") and c.Enabled and c.Rate > 0 then
						local kind = nm:sub(8)
						local e = look.fx[kind]
						if not e then
							e = { rate = 0 }
							look.fx[kind] = e
						end
						e.rate = e.rate + c.Rate
						e.em = c
					end
				end
			end
		end
		return look
	end

	local function setHalo(col, k, size)
		local rings = PVM.haloRings(k)
		local base = math.min(ST_W, ST_H) * size
		for i, f in ipairs(UI.halo) do
			f.BackgroundColor3 = col
			f.BackgroundTransparency = rings[i]
			local d = base * (1.05 - 0.2 * (i - 1))   -- 外 → 内
			f.Size = UDim2.fromOffset(d, d)
		end
	end

	local function updateLook(dt)
		local pm = P.pm
		if P.lookAcc >= 0.1 or P.need then
			P.lookAcc = 0
			P.look = scanLook(pm)
		end
		local look = P.look
		local g = look.glow
		local gk, gc, gsz = 0, WHITE, 0.8
		if g and g.Parent and g.Enabled ~= false then
			gk, gc, gsz = PVM.haloK(g.Brightness), g.Color, PVM.haloSize(g.Range)
		end
		local o = look.outline
		local ok_, oc = 0, WHITE
		if o and o.Parent and o.Enabled ~= false then
			oc = o.OutlineColor
			UI.ringStroke.Color = oc
			UI.ringStroke.Transparency = o.OutlineTransparency
			ok_ = math.clamp(1 - o.FillTransparency, 0, 1) / 0.7   -- オーラ
		else
			UI.ringStroke.Transparency = 1
		end
		if ok_ > 0 and gk < ok_ * 0.5 then gk, gc, gsz = ok_ * 0.5, oc, 0.9 end   -- オーラは、縁取りの色のにじみで表す
		if P.hk ~= gk or P.hc ~= gc or P.hs ~= gsz then
			P.hk, P.hc, P.hs = gk, gc, gsz
			setHalo(gc, gk, gsz)
		end
		for kind, e in pairs(look.fx) do
			local s = P.fxk[kind]
			if not s then
				s = { acc = 0 }
				P.fxk[kind] = s
			end
			s.rate = math.clamp(e.rate * 0.3, 1.5, 22)
			s.on = true
			local col = FX_BASE[kind]
			local ok2, kc = pcall(function() return e.em.Color.Keypoints[1].Value end)
			if ok2 and kc then col = kc end
			s.col = col
		end
		for kind, s in pairs(P.fxk) do
			if not look.fx[kind] then s.on = false end
		end
	end

	local function updateSprites(dt)
		local list = P.sprites
		for kind, s in pairs(P.fxk) do
			if s.on then
				s.acc = s.acc + dt * s.rate
				while s.acc >= 1 do
					s.acc = s.acc - 1
					if #list < MAX_SPRITES then
						local sp = PVM.spawn(kind, math.random)
						if sp then
							sp.col = (kind == "confetti") and Color3.fromHSV(sp.hue, 0.75, 1) or s.col
							list[#list + 1] = sp
						end
					end
				end
			end
		end
		for i = #list, 1, -1 do
			if not PVM.step(list[i], dt) then table.remove(list, i) end
		end
		local pool = UI.sprites
		for i, sp in ipairs(list) do
			local f = pool[i]
			local size, tr = PVM.look(sp)
			f.Visible = true
			f.Position = UDim2.fromScale(sp.x, sp.y)
			f.Size = UDim2.fromOffset(size, sp.round and size or size * 1.5)
			f.BackgroundColor3 = sp.col or WHITE
			f.BackgroundTransparency = tr
			f.Rotation = sp.rot
		end
		for i = #list + 1, P.shown do pool[i].Visible = false end
		P.shown = #list
	end

	local function frame(dt)
		local now = os.clock()
		local spin = PVM.autoSpin(now, P.lastTouch, IDLE_SEC, P.dragging)
		if spin then
			local d = dt * SPIN_SPEED * P.dir
			P.yaw = (P.yaw + d) % (2 * math.pi)
			P.yawT = (P.yawT + d) % (2 * math.pi)
		end
		if P.spinning ~= spin then
			P.spinning = spin
			UI.status.Text = spin and "ゆっくり回っています (ドラッグで回せます)" or "観察中… 10秒さわらないと、また回ります"
		end
		local k = 1 - math.exp(-dt * 10)
		P.zoom = P.zoom + (P.zoomT - P.zoom) * k
		P.pitch = P.pitch + (P.pitchT - P.pitch) * k
		local dyaw = ((P.yawT - P.yaw + math.pi) % (2 * math.pi)) - math.pi
		P.yaw = (P.yaw + dyaw * k) % (2 * math.pi)
		local c = P.center
		local x, y, z = PVM.orbit(c.X, c.Y, c.Z, P.yaw, P.pitch, P.dist / P.zoom)
		P.cam.CFrame = CFrame.lookAt(V3(x, y, z), c)

		P.lookAcc = P.lookAcc + dt
		if P.need and (ENG.ovPending() == 0 and now - P.dirtyAt > 0.06 or now - P.firstDirty > 0.5) and now - P.lastSync > 0.12 then
			P.need = false
			P.lastSync = now
			Mir.sync()
		end
		P.animAcc = P.animAcc + dt
		if P.animAcc >= 1 / ANIM_HZ then
			P.animAcc = 0
			if #P.anim > 0 then Mir.animate() end
		end
		updateLook(dt)
		updateSprites(dt)
	end

	local closePreview
	local function setDirMarks()
		local on, off = Lib.ACCENT, WHITE
		Lib.tween(UI.bLeft, { BackgroundColor3 = P.dir == -1 and on or off, BackgroundTransparency = P.dir == -1 and 0.2 or 0.84 }, 0.2)
		Lib.tween(UI.bRight, { BackgroundColor3 = P.dir == 1 and on or off, BackgroundTransparency = P.dir == 1 and 0.2 or 0.84 }, 0.2)
	end

	local function openPreview()
		if P then return end
		if UIs.helpOpen then return end
		local tpl = ENG.template()
		if not tpl then
			local b = selected and seenMap[selected] or myPallets()[1]
			if b then tpl = ENG.capture(b) end
		end
		if not tpl then
			Lib.notif(gui, "先に板を出してね (見本にする板がありません)", 2)
			return
		end
		if not UI then UI = buildWindow() end
		if not wired then
			wired = true
			wireUI()
			UI.save.MouseButton1Click:Connect(function() savePreset() end)
		end
		local okc, pm = pcall(function() return tpl:Clone() end)
		if not okc or not pm then
			Lib.notif(gui, "プレビューを開けませんでした", 2)
			return
		end
		pm.Name = "PalletLightBrown"
		pm:SetAttribute("PS_Preview", true)   -- 見本にしない・動きは「いちばん近い」あつかいにする目印
		local state = { pm = pm, conns = {}, recs = {}, anim = {}, sprites = {}, fxk = {}, shown = 0, look = { fx = {} },
			lookAcc = 1, animAcc = 0, lastSync = 0, dirtyAt = os.clock(), firstDirty = os.clock(), need = true, edgeLeft = 0, lastTouch = -1e9, dragging = false,
			dir = -1, yaw = HOME_YAW, yawT = HOME_YAW, pitch = HOME_PITCH, pitchT = HOME_PITCH, zoom = 1, zoomT = 1 }
		local ok = pcall(function()
			pm:PivotTo(CFrame.new(0, 0, 0))
			local vp = UI.vp
			pm.Parent = vp
			local cf, size = pm:GetBoundingBox()
			state.center = cf.Position
			local radius = math.max(size.Magnitude * 0.5, 0.5)
			state.dist = PVM.fitDist(radius, FOV, 0.95)
			state.eps = math.clamp(radius * 0.0035, 0.008, 0.03)
			local cam = Instance.new("Camera")
			cam.FieldOfView = FOV
			cam.Parent = vp
			vp.CurrentCamera = cam
			state.cam = cam
			state.folder = Instance.new("Folder")
			state.folder.Name = "PvMirror"
			state.folder.Parent = vp
			local floor = Instance.new("Part")
			floor.Anchored, floor.CanCollide, floor.CanQuery, floor.CastShadow = true, false, false, false
			floor.Shape = Enum.PartType.Cylinder
			floor.Material = Enum.Material.SmoothPlastic
			floor.Color = Color3.fromRGB(34, 38, 70)
			floor.Transparency = 0.25
			floor.Size = V3(0.06, radius * 3.2, radius * 3.2)
			floor.CFrame = CFrame.new(state.center.X, cf.Position.Y - size.Y * 0.5 - 0.05, state.center.Z) * CFrame.Angles(0, 0, math.pi / 2)
			floor.Parent = state.folder
		end)
		if not ok then
			pcall(function() pm:Destroy() end)
			if state.folder then pcall(function() state.folder:Destroy() end) end
			if state.cam then pcall(function() state.cam:Destroy() end) end
			Lib.notif(gui, "プレビューを開けませんでした", 2)
			return
		end
		P = state
		pv.model = pm
		for _, fn in ipairs(resetters) do pcall(fn) end   -- 画面のスライダーやボタンは、プレビューの板 (何も変えていない板) に合わせて初期へ
		if UIs.homePreviewLabel then UIs.homePreviewLabel(true) end

		UI.bgGrad.Color = bgGrad.Color
		local s = place()
		UI.win.Visible = true
		UI.scale.Scale = 0.9 * s
		UI.win.GroupTransparency = 1
		Lib.tween(UI.scale, { Scale = s }, 0.6)
		Lib.tween(UI.win, { GroupTransparency = uiCfg.alpha }, 0.4)
		P.scaleNow = s
		setDirMarks()
		UI.status.Text = ""
		UI.save.Text = SAVE_TEXT
		P.spinning = nil
		for i = 1, #UI.sprites do UI.sprites[i].Visible = false end
		setHalo(WHITE, 0, 0.8)
		UI.ringStroke.Transparency = 1
		P.conns[#P.conns + 1] = RunService.RenderStepped:Connect(function(dt)
			if not P or P.hidden or not P.pm.Parent then return end
			local ok2, err = pcall(frame, math.min(dt, 0.1))
			if not ok2 then
				P.errs = (P.errs or 0) + 1
				if P.errs == 1 then pcall(warn, "PalletStudio preview: " .. tostring(err)) end
				if P.errs >= 5 then closePreview() end
			end
		end)
		P.conns[#P.conns + 1] = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			if P and UI.win.Visible then Lib.tween(UI.scale, { Scale = place() }, 0.3) end
		end)
		selVisuals()
	end

	closePreview = function()
		if not P then return end
		local Pc = P
		P = nil
		pv.model = nil
		for _, c in ipairs(Pc.conns) do pcall(function() c:Disconnect() end) end
		if Pc.dragConns then
			for _, c in ipairs(Pc.dragConns) do pcall(function() c:Disconnect() end) end
		end
		pcall(function() Pc.pm:Destroy() end)
		pcall(function() Pc.folder:Destroy() end)
		pcall(function() Pc.cam:Destroy() end)
		pcall(function() UI.vp.CurrentCamera = nil end)
		for i = 1, #UI.sprites do UI.sprites[i].Visible = false end
		Lib.tween(UI.scale, { Scale = 0.9 * (Pc.scaleNow or 1) }, 0.4)
		local t = Lib.tween(UI.win, { GroupTransparency = 1 }, 0.3)
		t.Completed:Connect(function()
			if not P then UI.win.Visible = false end
		end)
		for _, fn in ipairs(resetters) do pcall(fn) end   -- 本体のスライダーやボタンを、初期の位置へ戻す (ふつうに板を設定できるように)
		if UIs.homePreviewLabel then UIs.homePreviewLabel(false) end
		selVisuals()
	end

	function UIs.togglePreview()
		if P then
			closePreview()
		else
			if UIs.helpOpen then
				Lib.notif(gui, "ヘルプを閉じてから押してね", 1.8)
				return
			end
			openPreview()
		end
	end
	pv.changed = function()
		if P then
			local now = os.clock()
			if not P.need then P.firstDirty = now end
			P.need = true
			P.dirtyAt = now
		end
	end
	pv.hideForHelp = function(on)
		if not P then return end
		P.hidden = on
		UI.win.Visible = not on
	end

	wireUI = function()
		UI.close.MouseButton1Click:Connect(function() closePreview() end)
		UI.bIn.MouseButton1Click:Connect(function()
			if not P then return end
			P.zoomT = math.clamp(P.zoomT * 1.18, 0.5, 2.6)
			touch()
		end)
		UI.bOut.MouseButton1Click:Connect(function()
			if not P then return end
			P.zoomT = math.clamp(P.zoomT / 1.18, 0.5, 2.6)
			touch()
		end)
		UI.bLeft.MouseButton1Click:Connect(function()
			if not P then return end
			P.dir = -1
			setDirMarks()
			P.lastTouch = -1e9   -- 向きを選んだら、すぐ回りはじめる
		end)
		UI.bRight.MouseButton1Click:Connect(function()
			if not P then return end
			P.dir = 1
			setDirMarks()
			P.lastTouch = -1e9
		end)
		UI.bHome.MouseButton1Click:Connect(function()
			if not P then return end
			P.yawT, P.pitchT, P.zoomT = HOME_YAW, HOME_PITCH, 1
			touch()
		end)
		UI.grab.InputBegan:Connect(function(i)
			if not P or P.dragging then return end
			local t = i.UserInputType
			if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
			local d = { i = i, x = i.Position.X, y = i.Position.Y }
			P.dragging = true
			P.yawT, P.pitchT = P.yaw, P.pitch
			local Pd = P
			local function stop()
				if Pd.dragConns then
					for _, c in ipairs(Pd.dragConns) do pcall(function() c:Disconnect() end) end
					Pd.dragConns = nil
				end
				Pd.dragging = false
				Pd.lastTouch = os.clock()
			end
			Pd.dragConns = {
				UIS.InputChanged:Connect(function(m)
					local mt = m.UserInputType
					if mt == Enum.UserInputType.MouseMovement or (mt == Enum.UserInputType.Touch and m == d.i) then
						local dx, dy = m.Position.X - d.x, m.Position.Y - d.y
						d.x, d.y = m.Position.X, m.Position.Y
						Pd.yaw = (Pd.yaw - dx * 0.011) % (2 * math.pi)
						Pd.yawT = Pd.yaw
						Pd.pitch = PVM.clampPitch(Pd.pitch + dy * 0.009)
						Pd.pitchT = Pd.pitch
					end
				end),
				UIS.InputEnded:Connect(function(e)
					if e == d.i or (d.i.UserInputType == Enum.UserInputType.MouseButton1 and e.UserInputType == Enum.UserInputType.MouseButton1) then stop() end
				end),
			}
		end)
		UI.grab.MouseWheelForward:Connect(function()
			if not P then return end
			P.zoomT = math.clamp(P.zoomT * 1.1, 0.5, 2.6)
			touch()
		end)
		UI.grab.MouseWheelBackward:Connect(function()
			if not P then return end
			P.zoomT = math.clamp(P.zoomT / 1.1, 0.5, 2.6)
			touch()
		end)
		Lib.drag(UI.top, UI.win)
	end

	local function copyOp(op)
		local v = op[2]
		if type(v) == "table" then
			local c = {}
			for k, x in pairs(v) do c[k] = x end
			v = c
		end
		return { op[1], v }
	end

	local function applyPreset(pr)
		local m = targetModel()
		if not m or not m.Parent then
			Lib.notif(gui, "板を選んでください", 1.8)
			return
		end
		for _, fn in ipairs(resetters) do pcall(fn) end   -- 画面の表示も、いったん初期へ (下で、板に送った内容に合わせ直す)
		local ops = { { "Reset" } }
		for _, op in ipairs(pr.ops) do ops[#ops + 1] = copyOp(op) end
		if sendBatch(ops) then
			if UIs.afterLook then pcall(UIs.afterLook, true) end
			Lib.notif(gui, (UIs.pv.model and "プレビューの板を「" or "「") .. "プリセット" .. pr.n .. "」にしました ⭐", 1.8)
		end
	end

	local function removePreset(pr)
		for i, x in ipairs(presets) do
			if x == pr then table.remove(presets, i) break end
		end
		if pr.btn then
			local b = pr.btn
			pr.btn = nil
			local sc = b:FindFirstChildOfClass("UIScale")
			if sc then Lib.tween(sc, { Scale = 0.01 }, 0.25) end
			Lib.tween(b, { BackgroundTransparency = 1 }, 0.25)
			task.delay(0.28, function() b:Destroy() end)
		end
	end

	local function addPresetButton(pr)
		local H = LAY.NARROW and 48 or 34
		local b = mk("TextButton", { Name = "Preset" .. pr.n, AutoButtonColor = false, Text = "", LayoutOrder = 100 + pr.n, Size = UIs.presetBtnSize or UDim2.new(1, 0, 0, H) }, side)
		Lib.glass(b, 0.8, 13)
		mk("UIGradient", { Rotation = 30, Color = ColorSequence.new(Lib.ACCENT, Lib.ACCENT2), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0.85) }) }, b)
		local cmp = LAY.NARROW   -- 縦持ちスマホは、細い列に入るように「⭐1」だけにする
		local lab = text(b, cmp and ("⭐" .. pr.n) or ("⭐ プリセット" .. pr.n), cmp and 16 or 15, UDim2.fromOffset(cmp and 0 or 12, 0), UDim2.new(1, cmp and 0 or -38, 1, 0), cmp and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left)
		lab.TextTruncate = Enum.TextTruncate.AtEnd
		Lib.juice(b)
		local x = mk("TextButton", { Name = "Del", AutoButtonColor = false, Text = "✕", TextSize = isMobile and 11 or 13, FontFace = FONT, TextColor3 = WHITE, BackgroundColor3 = Color3.fromRGB(244, 63, 94), BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, isMobile and 0 or 0.5), Position = isMobile and UDim2.new(1, -1, 0, 1) or UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(isMobile and 18 or 24, isMobile and 18 or 24), ZIndex = 3 }, b)
		mk("UICorner", { CornerRadius = UDim.new(0.5, 0) }, x)
		local armed = 0
		x.TextTransparency = 0.35
		x.MouseButton1Click:Connect(function()
			if armed > 0 and os.clock() - armed < 2.5 then
				removePreset(pr)
				return
			end
			armed = os.clock()
			Lib.tween(x, { BackgroundTransparency = 0.1, TextTransparency = 0 }, 0.15)
			Lib.notif(gui, "もう一度 ✕ を押すと、プリセット" .. pr.n .. " を消します", 1.8)
			task.delay(2.5, function()
				if x.Parent and os.clock() - armed >= 2.45 then
					armed = 0
					Lib.tween(x, { BackgroundTransparency = 1, TextTransparency = 0.35 }, 0.2)
				end
			end)
		end)
		b.MouseButton1Click:Connect(function() applyPreset(pr) end)
		pr.btn = b
		local sc = b:FindFirstChildOfClass("UIScale")
		if sc then
			sc.Scale = 0.5
			TweenService:Create(sc, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
		end
		task.delay(0.1, function()   -- 新しいボタンが見えるところまで、リストを下げる
			pcall(function() side.CanvasPosition = UIs.sideEnd or Vector2.new(0, 100000) end)
		end)
	end

	savePreset = function()
		if not P then return end
		local r = recipe[P.pm]
		if not r or #r == 0 then
			Lib.notif(gui, "先に色や素材を変えてから押してね", 1.8)
			return
		end
		if #presets >= 30 then
			Lib.notif(gui, "プリセットは30個までです。いらないものを ✕ で消してね", 2.2)
			return
		end
		local n = 1
		local used = {}
		for _, x in ipairs(presets) do used[x.n] = true end
		while used[n] do n = n + 1 end
		local ops = {}
		for i, op in ipairs(r) do ops[i] = copyOp(op) end
		local ang = ENG.flowAng(P.pm)   -- 流れる色の向き (ランダムで決まった向き) も一緒に保存して、同じ向きで流す
		if ang then
			for _, op in ipairs(ops) do
				if op[1] == "Gradient" and type(op[2]) == "table" and (op[2].flow or 0) > 0 then op[2].ang = ang end
			end
		end
		local pr = { n = n, ops = ops }
		presets[#presets + 1] = pr
		table.sort(presets, function(a, b) return a.n < b.n end)
		addPresetButton(pr)
		Lib.notif(gui, "プリセット" .. n .. " に保存しました ⭐ (左の「その他」の下に出ます)", 2.4)
		UI.save.Text = "✔ プリセット" .. n .. " に保存しました"
		P.saveFlash = (P.saveFlash or 0) + 1
		local id = P.saveFlash
		task.delay(1.6, function()
			if P and P.saveFlash == id and UI and UI.save then UI.save.Text = SAVE_TEXT end
		end)
	end

	UIs.pvDbg = { presets = presets, save = function() savePreset() end, apply = applyPreset, state = function() return P end, ui = function() return UI end, math = PVM, mir = Mir }
end)()
Lib.paceDone()
UIs.ready = true
if UIs.wantReveal then revealToggle() end
