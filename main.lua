-- Project: Afternight (After Engine v1.9.1) UI Autoplayer + Sakitomo Hub (Multi-Language)
-- Press [F1] to Toggle Autoplay | Press [RightShift] to Hide/Show UI

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local lp = Players.LocalPlayer
local pGui = lp:WaitForChild("PlayerGui")
local mainGui = pGui:WaitForChild("Main")
local gameFrame = mainGui:WaitForChild("Game")

-- Main Configuration
local Config = {
    Enabled = true,
    HitWindow = 18,
    YOffset = -2,
    ReleaseMs = 12,
    Lang = "EN"
}

-- Language Dictionary
local Locales = {
    EN = {
        TabAuto = "Autoplay",
        TabSet = "Settings",
        HeadAuto = "Autoplay Configuration",
        HeadSet = "Settings & Language",
        ToggleAuto = "Autoplay (Hotkey: F1)",
        SliderOffset = "Extra Y Offset",
        SliderWindow = "Hit Window",
        SliderRelease = "Tap Release Delay",
        StatusDisabled = "Status: Disabled (Press F1 to Enable)",
        StatusLobby = "Status: Active (Waiting in Lobby...)",
        StatusPlaying = "Status: Playing | Window: %dpx | Offset: %dpx",
        LangTitle = "Select Language (เลือกภาษา):",
        InfoText = "  Controls & Keybinds:\n  • [F1] : Toggle Autoplay ON / OFF\n  • [RightShift] : Hide / Show UI\n  • Set in-game 4K keybinds to D, F, J, K",
        UnloadText = "Unload Script"
    },
    TH = {
        TabAuto = "เล่นอัตโนมัติ",
        TabSet = "ตั้งค่า / ภาษา",
        HeadAuto = "ตั้งค่าระบบ Autoplay",
        HeadSet = "ตั้งค่าและเปลี่ยนภาษา",
        ToggleAuto = "เปิดใช้งาน Autoplay (ปุ่ม F1)",
        SliderOffset = "Extra Y Offset (ชดเชยความลึก)",
        SliderWindow = "Hit Window (ระยะจับโน้ต)",
        SliderRelease = "Tap Release Delay (เวลาดีดนิ้ว)",
        StatusDisabled = "สถานะ: ปิดชั่วคราว (กด F1 เพื่อเปิด)",
        StatusLobby = "สถานะ: พร้อมทำงาน (รอเข้าเพลง...)",
        StatusPlaying = "สถานะ: กำลังเล่น | ระยะ: %dpx | ชดเชย: %dpx",
        LangTitle = "เลือกภาษา (Select Language):",
        InfoText = "  คีย์ลัดควบคุม:\n  • [F1] : เปิด / ปิด Autoplay\n  • [RightShift] : ซ่อน / แสดง หน้าต่างเมนู\n  • ตั้งค่าปุ่ม 4K ในเกมเป็น D, F, J, K",
        UnloadText = "ปิดสคริปต์ถาวร (Unload)"
    },
    JP = {
        TabAuto = "オートプレイ",
        TabSet = "設定 / 言語",
        HeadAuto = "オートプレイ設定",
        HeadSet = "設定と言語選択",
        ToggleAuto = "オートプレイ (キー: F1)",
        SliderOffset = "Y軸オフセット (深さ調整)",
        SliderWindow = "ヒット判定範囲",
        SliderRelease = "キー離し遅延",
        StatusDisabled = "状態: 停止中 (F1で有効化)",
        StatusLobby = "状態: 待機中 (ロビー)",
        StatusPlaying = "状態: プレイ中 | 範囲: %dpx | 調整: %dpx",
        LangTitle = "言語を選択 (Language):",
        InfoText = "  ショートカットキー:\n  • [F1] : オートプレイ ON / OFF\n  • [RightShift] : UIの表示 / 非表示\n  • ゲーム内キー設定: D, F, J, K",
        UnloadText = "スクリプトを終了"
    },
    KR = {
        TabAuto = "자동 플레이",
        TabSet = "설정 / 언어",
        HeadAuto = "자동 플레이 설정",
        HeadSet = "설정 및 언어 선택",
        ToggleAuto = "자동 플레이 (단축키: F1)",
        SliderOffset = "Y축 오프셋 (깊이 보정)",
        SliderWindow = "노트 인식 범위",
        SliderRelease = "키 떼기 지연 시간",
        StatusDisabled = "상태: 비활성화 (F1 눌러서 켜기)",
        StatusLobby = "상태: 대기 중 (로비)",
        StatusPlaying = "상태: 플레이 중 | 범위: %dpx | 보정: %dpx",
        LangTitle = "언어 선택 (Language):",
        InfoText = "  단축키 안내:\n  • [F1] : 자동 플레이 ON / OFF\n  • [RightShift] : UI 숨기기 / 보이기\n  • 인게임 4K 키 설정: D, F, J, K",
        UnloadText = "스크립트 종료"
    },
    CN = {
        TabAuto = "自动打歌",
        TabSet = "设置 / 语言",
        HeadAuto = "自动打歌配置",
        HeadSet = "设置与语言切换",
        ToggleAuto = "自动打歌 (快捷键: F1)",
        SliderOffset = "Y轴偏移 (深度微调)",
        SliderWindow = "判定窗口范围",
        SliderRelease = "按键释放延迟",
        StatusDisabled = "状态: 已暂停 (按 F1 开启)",
        StatusLobby = "状态: 待机中 (等待开始...)",
        StatusPlaying = "状态: 游玩中 | 范围: %dpx | 偏移: %dpx",
        LangTitle = "选择语言 (Language):",
        InfoText = "  快捷键说明:\n  • [F1] : 开启 / 关闭 自动打歌\n  • [RightShift] : 隐藏 / 显示 界面\n  • 游戏内 4K 按键请设为 D, F, J, K",
        UnloadText = "卸载脚本"
    }
}

local KEYS = {Enum.KeyCode.D, Enum.KeyCode.F, Enum.KeyCode.J, Enum.KeyCode.K}
local held = {false, false, false, false}
local tapReleaseTime = {0, 0, 0, 0}
local hitNotes = {}

local uiParent = (gethui and gethui()) or CoreGui
if uiParent:FindFirstChild("SakitomoHub") then
    uiParent.SakitomoHub:Destroy()
end

-- ==========================================
-- Create Dark-Purple UI (Sakitomo Hub)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SakitomoHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = uiParent

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 530, 0, 345)
MainFrame.Position = UDim2.new(0.5, -265, 0.5, -172)
MainFrame.BackgroundColor3 = Color3.fromRGB(17, 17, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(45, 45, 58)
MainStroke.Thickness = 1

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 145, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(22, 22, 29)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -20, 0, 45)
TitleLabel.Position = UDim2.new(0, 15, 0, 5)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "⚡ Sakitomo Hub"
TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 250)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Sidebar

local function createTabBtn(text, posY, active)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 34)
    btn.Position = UDim2.new(0, 10, 0, posY)
    btn.BackgroundColor3 = active and Color3.fromRGB(124, 58, 237) or Color3.fromRGB(30, 30, 39)
    btn.Text = "  " .. text
    btn.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(170, 170, 185)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local TabAutoplayBtn = createTabBtn(Locales.EN.TabAuto, 55, true)
local TabSettingsBtn = createTabBtn(Locales.EN.TabSet, 95, false)

-- Header
local HeaderLabel = Instance.new("TextLabel")
HeaderLabel.Size = UDim2.new(0, 240, 0, 40)
HeaderLabel.Position = UDim2.new(0, 160, 0, 5)
HeaderLabel.BackgroundTransparency = 1
HeaderLabel.Text = Locales.EN.HeadAuto
HeaderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
HeaderLabel.Font = Enum.Font.GothamBold
HeaderLabel.TextSize = 15
HeaderLabel.TextXAlignment = Enum.TextXAlignment.Left
HeaderLabel.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.Parent = MainFrame
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -70, 0, 10)
MinBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 13
MinBtn.Parent = MainFrame
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

-- Pages
local PageAutoplay = Instance.new("Frame")
PageAutoplay.Size = UDim2.new(1, -160, 1, -55)
PageAutoplay.Position = UDim2.new(0, 152, 0, 48)
PageAutoplay.BackgroundTransparency = 1
PageAutoplay.Parent = MainFrame

local PageSettings = Instance.new("Frame")
PageSettings.Size = UDim2.new(1, -160, 1, -55)
PageSettings.Position = UDim2.new(0, 152, 0, 48)
PageSettings.BackgroundTransparency = 1
PageSettings.Visible = false
PageSettings.Parent = MainFrame

-- Toggle Card
local ToggleCard = Instance.new("Frame")
ToggleCard.Size = UDim2.new(1, -8, 0, 46)
ToggleCard.Position = UDim2.new(0, 4, 0, 0)
ToggleCard.BackgroundColor3 = Color3.fromRGB(25, 25, 33)
ToggleCard.Parent = PageAutoplay
Instance.new("UICorner", ToggleCard).CornerRadius = UDim.new(0, 8)

local ToggleTitle = Instance.new("TextLabel")
ToggleTitle.Size = UDim2.new(0, 240, 1, 0)
ToggleTitle.Position = UDim2.new(0, 14, 0, 0)
ToggleTitle.BackgroundTransparency = 1
ToggleTitle.Text = Locales.EN.ToggleAuto
ToggleTitle.TextColor3 = Color3.fromRGB(240, 240, 250)
ToggleTitle.Font = Enum.Font.GothamSemibold
ToggleTitle.TextSize = 13
ToggleTitle.TextXAlignment = Enum.TextXAlignment.Left
ToggleTitle.Parent = ToggleCard

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 64, 0, 26)
ToggleBtn.Position = UDim2.new(1, -76, 0.5, -13)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
ToggleBtn.Text = "ON"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 12
ToggleBtn.Parent = ToggleCard
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 6)

-- Sliders
local function createSlider(parent, name, posY, minVal, maxVal, defaultVal, unit, callback)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -8, 0, 52)
    card.Position = UDim2.new(0, 4, 0, posY)
    card.BackgroundColor3 = Color3.fromRGB(25, 25, 33)
    card.Parent = parent
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 240, 0, 24)
    lbl.Position = UDim2.new(0, 14, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Color3.fromRGB(220, 220, 230)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0, 80, 0, 24)
    valLbl.Position = UDim2.new(1, -94, 0, 4)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(defaultVal) .. unit
    valLbl.TextColor3 = Color3.fromRGB(167, 139, 250)
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 12
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = card

    local barBg = Instance.new("TextButton")
    barBg.Size = UDim2.new(1, -28, 0, 8)
    barBg.Position = UDim2.new(0, 14, 0, 34)
    barBg.BackgroundColor3 = Color3.fromRGB(45, 45, 58)
    barBg.Text = ""
    barBg.AutoButtonColor = false
    barBg.Parent = card
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local pct = (defaultVal - minVal) / (maxVal - minVal)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
    fill.BorderSizePixel = 0
    fill.Parent = barBg
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function update(input)
        local relX = math.clamp((input.Position.X - barBg.AbsolutePosition.X) / barBg.AbsoluteSize.X, 0, 1)
        fill.Size = UDim2.new(relX, 0, 1, 0)
        local val = math.floor(minVal + (maxVal - minVal) * relX + 0.5)
        valLbl.Text = tostring(val) .. unit
        callback(val)
    end

    barBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    return lbl
end

local OffsetLabel = createSlider(PageAutoplay, Locales.EN.SliderOffset, 54, -25, 25, Config.YOffset, " px", function(v) Config.YOffset = v end)
local WindowLabel = createSlider(PageAutoplay, Locales.EN.SliderWindow, 114, 8, 40, Config.HitWindow, " px", function(v) Config.HitWindow = v end)
local ReleaseLabel = createSlider(PageAutoplay, Locales.EN.SliderRelease, 174, 5, 40, Config.ReleaseMs, " ms", function(v) Config.ReleaseMs = v end)

-- Status Card
local StatusCard = Instance.new("Frame")
StatusCard.Size = UDim2.new(1, -8, 0, 34)
StatusCard.Position = UDim2.new(0, 4, 0, 234)
StatusCard.BackgroundColor3 = Color3.fromRGB(22, 22, 29)
StatusCard.Parent = PageAutoplay
Instance.new("UICorner", StatusCard).CornerRadius = UDim.new(0, 8)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 1, 0)
StatusLabel.Position = UDim2.new(0, 12, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = Locales.EN.StatusLobby
StatusLabel.TextColor3 = Color3.fromRGB(160, 160, 175)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = StatusCard

-- Settings Page: Language Selector Card
local LangCard = Instance.new("Frame")
LangCard.Size = UDim2.new(1, -8, 0, 85)
LangCard.Position = UDim2.new(0, 4, 0, 0)
LangCard.BackgroundColor3 = Color3.fromRGB(25, 25, 33)
LangCard.Parent = PageSettings
Instance.new("UICorner", LangCard).CornerRadius = UDim.new(0, 8)

local LangTitle = Instance.new("TextLabel")
LangTitle.Size = UDim2.new(1, -20, 0, 26)
LangTitle.Position = UDim2.new(0, 12, 0, 6)
LangTitle.BackgroundTransparency = 1
LangTitle.Text = Locales.EN.LangTitle
LangTitle.TextColor3 = Color3.fromRGB(230, 230, 240)
LangTitle.Font = Enum.Font.GothamSemibold
LangTitle.TextSize = 12
LangTitle.TextXAlignment = Enum.TextXAlignment.Left
LangTitle.Parent = LangCard

local langOptions = {
    {code = "EN", name = "English"},
    {code = "TH", name = "ไทย"},
    {code = "JP", name = "日本語"},
    {code = "KR", name = "한국어"},
    {code = "CN", name = "中文"}
}

local langButtons = {}
local applyLanguage

for idx, lang in ipairs(langOptions) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 64, 0, 32)
    b.Position = UDim2.new(0, 12 + (idx - 1) * 69, 0, 40)
    b.BackgroundColor3 = (lang.code == "EN") and Color3.fromRGB(124, 58, 237) or Color3.fromRGB(40, 40, 52)
    b.Text = lang.name
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = LangCard
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    langButtons[lang.code] = b

    b.MouseButton1Click:Connect(function()
        applyLanguage(lang.code)
    end)
end

-- Settings Page: Info & Unload
local InfoLabel = Instance.new("TextLabel")
InfoLabel.Size = UDim2.new(1, -8, 0, 95)
InfoLabel.Position = UDim2.new(0, 4, 0, 95)
InfoLabel.BackgroundColor3 = Color3.fromRGB(25, 25, 33)
InfoLabel.Text = Locales.EN.InfoText
InfoLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextSize = 12
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.Parent = PageSettings
Instance.new("UICorner", InfoLabel).CornerRadius = UDim.new(0, 8)

local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Size = UDim2.new(1, -8, 0, 38)
UnloadBtn.Position = UDim2.new(0, 4, 0, 200)
UnloadBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
UnloadBtn.Text = Locales.EN.UnloadText
UnloadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.TextSize = 13
UnloadBtn.Parent = PageSettings
Instance.new("UICorner", UnloadBtn).CornerRadius = UDim.new(0, 8)

-- Function to update all UI text when language changes
applyLanguage = function(langCode)
    Config.Lang = langCode
    local L = Locales[langCode]
    TabAutoplayBtn.Text = "  " .. L.TabAuto
    TabSettingsBtn.Text = "  " .. L.TabSet
    HeaderLabel.Text = PageAutoplay.Visible and L.HeadAuto or L.HeadSet
    ToggleTitle.Text = L.ToggleAuto
    OffsetLabel.Text = L.SliderOffset
    WindowLabel.Text = L.SliderWindow
    ReleaseLabel.Text = L.SliderRelease
    LangTitle.Text = L.LangTitle
    InfoLabel.Text = L.InfoText
    UnloadBtn.Text = L.UnloadText

    for code, btn in pairs(langButtons) do
        btn.BackgroundColor3 = (code == langCode) and Color3.fromRGB(124, 58, 237) or Color3.fromRGB(40, 40, 52)
    end
end

-- ==========================================
-- UI Controls & Tab Switching
-- ==========================================
local function setAutoplayState(state)
    Config.Enabled = state
    ToggleBtn.Text = state and "ON" or "OFF"
    ToggleBtn.BackgroundColor3 = state and Color3.fromRGB(124, 58, 237) or Color3.fromRGB(60, 60, 75)
    if not state then
        for i = 1, 4 do
            if held[i] then
                VirtualInputManager:SendKeyEvent(false, KEYS[i], false, game)
                held[i] = false
            end
        end
        table.clear(hitNotes)
    end
end

ToggleBtn.MouseButton1Click:Connect(function()
    setAutoplayState(not Config.Enabled)
end)

TabAutoplayBtn.MouseButton1Click:Connect(function()
    PageAutoplay.Visible = true
    PageSettings.Visible = false
    HeaderLabel.Text = Locales[Config.Lang].HeadAuto
    TabAutoplayBtn.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
    TabAutoplayBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabSettingsBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 39)
    TabSettingsBtn.TextColor3 = Color3.fromRGB(170, 170, 185)
end)

TabSettingsBtn.MouseButton1Click:Connect(function()
    PageAutoplay.Visible = false
    PageSettings.Visible = true
    HeaderLabel.Text = Locales[Config.Lang].HeadSet
    TabSettingsBtn.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
    TabSettingsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabAutoplayBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 39)
    TabAutoplayBtn.TextColor3 = Color3.fromRGB(170, 170, 185)
end)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 530, 0, 45) or UDim2.new(0, 530, 0, 345)
    Sidebar.Visible = not minimized
    PageAutoplay.Visible = not minimized and (TabAutoplayBtn.BackgroundColor3 == Color3.fromRGB(124, 58, 237))
    PageSettings.Visible = not minimized and (TabSettingsBtn.BackgroundColor3 == Color3.fromRGB(124, 58, 237))
end)

local scriptRunning = true
local renderConn, inputConn

local function unloadAll()
    scriptRunning = false
    setAutoplayState(false)
    if renderConn then renderConn:Disconnect() end
    if inputConn then inputConn:Disconnect() end
    ScreenGui:Destroy()
end

CloseBtn.MouseButton1Click:Connect(unloadAll)
UnloadBtn.MouseButton1Click:Connect(unloadAll)

inputConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.F1 then
        setAutoplayState(not Config.Enabled)
    elseif input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- ==========================================
-- Main Autoplayer Loop
-- ==========================================
renderConn = RunService.RenderStepped:Connect(function()
    if not scriptRunning then return end
    local now = os.clock()
    local L = Locales[Config.Lang]

    if not Config.Enabled then
        StatusLabel.Text = L.StatusDisabled
        return
    end

    if not gameFrame.Visible then
        StatusLabel.Text = L.StatusLobby
        for i = 1, 4 do
            if held[i] then
                VirtualInputManager:SendKeyEvent(false, KEYS[i], false, game)
                held[i] = false
            end
        end
        return
    end

    StatusLabel.Text = string.format(L.StatusPlaying, Config.HitWindow, Config.YOffset)

    local activeStrums = {}
    for i = 0, 7 do
        local s = gameFrame:FindFirstChild("Strum" .. i)
        if s and s.Visible and s.ImageTransparency < 1 then
            table.insert(activeStrums, s)
        end
    end

    if #activeStrums >= 4 then
        table.sort(activeStrums, function(a, b)
            return a.AbsolutePosition.X < b.AbsolutePosition.X
        end)

        local notes = {}
        for _, obj in ipairs(gameFrame:GetChildren()) do
            if obj:IsA("ImageLabel") and obj.Visible and obj.ImageTransparency < 0.85 then
                if not obj.Name:find("Strum") and obj.AbsoluteSize.X > 15 and obj.AbsoluteSize.Y > 15 then
                    table.insert(notes, obj)
                end
            end
        end

        local releaseSec = Config.ReleaseMs / 1000

        for i = 1, 4 do
            local strum = activeStrums[i]
            local strumCenterX = strum.AbsolutePosition.X + (strum.AbsoluteSize.X / 2)
            local strumCenterY = strum.AbsolutePosition.Y + (strum.AbsoluteSize.Y / 2)
            
            local closestTapNote = nil
            local closestDist = 9999
            local isHoldingTail = false

            for _, note in ipairs(notes) do
                local noteCenterX = note.AbsolutePosition.X + (note.AbsoluteSize.X / 2)
                if math.abs(noteCenterX - strumCenterX) < 25 then
                    local isHoldTail = (note.AbsoluteSize.X < strum.AbsoluteSize.X * 0.75) or (note.AbsoluteSize.Y > strum.AbsoluteSize.Y * 1.1)
                    
                    if not isHoldTail then
                        local noteCenterY = note.AbsolutePosition.Y + (note.AbsoluteSize.Y / 2) + Config.YOffset
                        local dist = math.abs(noteCenterY - strumCenterY)
                        
                        if hitNotes[note] and dist > 90 then
                            hitNotes[note] = nil
                        end

                        if dist <= Config.HitWindow and not hitNotes[note] then
                            if dist < closestDist then
                                closestDist = dist
                                closestTapNote = note
                            end
                        end
                    else
                        local noteTop = note.AbsolutePosition.Y - 10
                        local noteBottom = note.AbsolutePosition.Y + note.AbsoluteSize.Y + 10
                        if (strumCenterY >= noteTop) and (strumCenterY <= noteBottom) then
                            isHoldingTail = true
                        end
                    end
                end
            end

            if closestTapNote then
                hitNotes[closestTapNote] = true
                if held[i] then
                    VirtualInputManager:SendKeyEvent(false, KEYS[i], false, game)
                    held[i] = false
                    task.defer(function()
                        VirtualInputManager:SendKeyEvent(true, KEYS[i], false, game)
                        held[i] = true
                        tapReleaseTime[i] = os.clock() + releaseSec
                    end)
                else
                    VirtualInputManager:SendKeyEvent(true, KEYS[i], false, game)
                    held[i] = true
                    tapReleaseTime[i] = now + releaseSec
                end
            elseif isHoldingTail then
                if not held[i] then
                    VirtualInputManager:SendKeyEvent(true, KEYS[i], false, game)
                    held[i] = true
                end
                tapReleaseTime[i] = now + releaseSec
            else
                if held[i] and now >= tapReleaseTime[i] then
                    VirtualInputManager:SendKeyEvent(false, KEYS[i], false, game)
                    held[i] = false
                end
            end
        end
    end
end)
