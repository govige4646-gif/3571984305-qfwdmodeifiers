ModifierMain = GameMain:GetMod("ModifierMain")
local Adapter = GameMain:GetMod("Jai_HotkeyAdapter")
local MyName = "QFWDModeifiers"
local Key, MyPath
local Me = CS.ModsMgr.Instance:FindMod(MyName, nil, true)
if Me ~= nil then
MyPath = Me.Path
end
if HelpUserIn then
HelpUser()
end

function ModifierMain:OnInit()
if (MultiLanguage ~= nil) then
	MultiLanguage:Load("QFWDModeifiers")
end
if FileWRManager ~= nil then
FileWRManager:SetPaths(MyPath)
ModifierMain.FileWRManagerIn = true
end
if WebHelper ~= nil then
WebHelper:SetPaths(MyPath)
end
ModifierMain.showWindow = 0
QFWDlib.OnInit()
local System = CS.System
if System ~= nil and System.DateTime ~= nil and System.DateTime.Now ~= nil then
Key = string.sub(tostring(System.DateTime.Now.Ticks), -7, -1)
end
if (Adapter.register ~= nil) then
	Adapter:register(XT("MOD版修改器"), XT("打开面板"),
	function()
			 ModifierMain:OnHotKey("ModifierMain","down")
	end
)
end
QFWDModifierMainUI:SetKey(Key)
if QFForeInte ~= nil then
QFForeInte.SetKey(Key)
QFForeInte.OnInte()
end
if ModifierMain.AutoStart then
QFWDModifierMainUI:Show()
end
end

function ModifierMain:GetMyName(key)
if key == Key then
return MyName
else
return "Key cann't be used!"
end
end

function ModifierMain:GetMyPath(key)
if key == Key then
return MyPath
else
return "Key cann't be used!"
end
end

function ModifierMain:OnEnter()
ModifierMain.AllWindows[0] = "QFWDModifierMainUI"
ModifierMain.AllWindowsLink[0] = QFWDModifierMainUI
ModifierMain.KEY = ModifierMain:GetKey("QFWDModifierMainUI")
if QFForeInte ~= nil then
QFForeInte.OnEnter()
else
ModifierMain.SpeedHadInt = true
end
ModifierMain.Check()
end

function ModifierMain:OnStep(dt)
end

function ModifierMain:OnRender()
--if ModifierMain.SpeedHadInt then
--return
--end
--if ModifierMain.SpeedOpen then
--TimeSetSpeed.SpeedInte()
--end
--if TimeSetSpeed.HadInt then
--ModifierMain.SpeedHadInt = true
--end
end

function ModifierMain:Add2MainMenu()
local mainWindow = CS.Wnd_GameMain.Instance
local uiInfo = mainWindow and mainWindow.UIInfo
	local mainMenu = uiInfo and uiInfo.m_MainMenu
		if (mainMenu ~= nil and mainMenu:GetChild("MODifier") == nil) then
			-- mainMenu:AddObjectFromUrl("ui://0xrxw6g7gtsug4")
			
		end
end

function ModifierMain:OnSave()
local save = "2"
if ModifierMain.AutoStart then
save = "1"
end
local tbSave = {save}
return tbSave
end

function ModifierMain:OnLoad(tbLoad)
local save = tbLoad[1]
if save == "1" then
ModifierMain.AutoStart = true
else
ModifierMain.AutoStart = false
end
end

function ModifierMain:OnLeave()
if HelpUserIn then
HelpUser(2)
end
end

function ModifierMain:OnSetHotKey()
local HotKey = {
{
ID = "ModifierMain",
Name = "MOD\231\137\136\228\191\174\230\148\185\229\153\168",
Type = "Mod",
InitialKey1 = "End",
InitialKey2 = "LeftControl+LeftShift"
}
}
print("MOD\231\137\136\228\191\174\230\148\185\229\153\168:\228\184\187\229\191\171\230\141\183\233\148\174\230\179\168\229\134\140\230\136\144\229\138\159\239\188\129")
return HotKey
end

function ModifierMain:OnHotKey(ID, state)
local logicBool = false
logicBool = ID == "ModifierMain" and state == "down" or ID == "ModifierMains" and state == "down"
if logicBool then
local num = 0
local bool = false
for num = 1, #ModifierMain.AllWindows do
if ModifierMain.AllWindowsLink[num] ~= nil and ModifierMain.AllWindowsLink[num].isShowing then
ModifierMain.AllWindowsLink[num]:Hide()
QFWDModifierMainUI:Hide()
ModifierMain.showWindow = num
bool = true
break
end
end
if bool then
return
end
if 0 < ModifierMain.showWindow then
QFWDModifierMainUI:Hide()
ModifierMain.AllWindowsLink[ModifierMain.showWindow]:Show()
else
QFWDModifierMainUI:Show()
end
end
end

function ModifierMain.SetAutoStart(bool)
ModifierMain.AutoStart = bool
end

function ModifierMain.Check()
local numnumnum = World:GetFlag(77777)
if numnumnum == nil then
numnumnum = 1
World:SetFlag(77777, numnumnum)
else
numnumnum = numnumnum + 1
World:SetFlag(77777, numnumnum)
if numnumnum % 15 ~= 0 then
return false
end
end
local mods = CS.ModsMgr.Instance.AllMods
local uid
if mods ~= nil then
local localKey, localValue
for localKey, localValue in pairs(mods) do
if localValue ~= nil and localValue.Name == MyName then
ModifierMain.Path = localValue.Path .. "\\QFWDModifiersSave\\"
uid = localValue.uID
end
end
end
if uid ~= nil and CS.GameWatch.Instance.gmod == CS.GameWatch.GMode.ST then
CS.SteamWorkShopDown.Instance:SetUserItemVote(uid, true, nil)
end
end

function ModifierMain:AddWindow(name, TheWindow)
if ModifierMain.AllWindows == nil or ModifierMain.AllWindows == {} then
ModifierMain.AllWindows = {}
ModifierMain.AllWindowsLink = {}
ModifierMain.AllWindows[1] = name
ModifierMain.AllWindowsLink[1] = TheWindow
return 1
end
local num = 1
local haveFind = false
local localKey = 0
for num = 1, #ModifierMain.AllWindows do
if ModifierMain.AllWindows[num] == name then
haveFind = true
localKey = num
break
end
end
if haveFind then
return localKey
else
localKey = #ModifierMain.AllWindows + 1
ModifierMain.AllWindows[localKey] = name
ModifierMain.AllWindowsLink[localKey] = TheWindow
return localKey
end
end

function ModifierMain:FindWindow(name)
local num = 1
local haveFind = false
local localKey
for num = 1, #ModifierMain.AllWindows do
if ModifierMain.AllWindows[num] == name then
haveFind = true
localKey = ModifierMain.AllWindowsLink[num]
break
end
end
if haveFind then
return localKey
else
return nil
end
end

function ModifierMain:GetKey(name)
local num = 1
local haveFind = false
local localKey
for num = 1, #ModifierMain.AllWindows do
if ModifierMain.AllWindows[num] == name then
haveFind = true
localKey = num
break
end
end
if haveFind then
return localKey
else
return nil
end
end

function ModifierMain:AddInput2(objs, name, value, x, y, w, h, topText)
local obj = objs:AddObjectFromUrl("ui://0xrxw6g7hdhl1c", x, y)
obj.m_title.text = value
obj.m_title.singleLine = true
obj.name = name
obj.m_title.textFormat.size = 16
if w == nil then
w = 80
end
if h == nil then 
h = 30
end
obj:SetSize(w, h)
if tostring(topText) ~= nil and tostring(topText) ~= "nil" then
obj.tooltips = topText
end
return obj
end

function ModifierMain:AddLable3(objs, name, value, x, y, w, h, topText)
-- ui://0xrxw6g7m54i52ow21 黑字经典框自适应  ui://0xrxw6g791k552ow6c  ui://0xrxw6g7lfk7a8 0xrxw6g7y74252ow5t 黑背景白字居中自适应
-- 0xrxw6g7iqn052ow6d 三选对话框 0xrxw6g7yfwmbt棕色背景黑色字
local obj = objs:AddObjectFromUrl("ui://0xrxw6g7m54i52ow21", x, y)
obj.m_title.text = value
obj.m_title.singleLine = true
obj.name = name
obj.m_title.textFormat.size = 16
if tostring(topText) ~= nil and tostring(topText) ~= "nil" then
obj.tooltips = topText
end
if w == nil then
w = 150
end
if h == nil then 
h = 30
end
obj:SetSize(w, h)
return obj
end

function ModifierMain:AddLable2(objs, name, value, x, y, w, h, topText)
--ui://0xrxw6g7snk12s 
local obj = objs:AddObjectFromUrl("ui://0xrxw6g7snk12s", x, y)
obj.m_title.text = value
obj.m_title.singleLine = true
obj.name = name
obj.m_icon.visible = false
obj.m_icon.width = 0
obj.m_title.textFormat.size = 16
obj.m_title.align = CS.FairyGUI.AlignType.Left
obj.m_title.x = 0
if tostring(topText) ~= nil and tostring(topText) ~= "nil" then
obj.tooltips = topText
end
if w == nil then
w = 100
end
if h == nil then 
h = 30
end
obj:SetSize(w, h)
return obj
end

function ModifierMain:AddButton2(objs, name, value, x, y, w, h, topText)
local obj = objs:AddObjectFromUrl("ui://0xrxw6g7hdhl18", x, y)
if w == nil then
w = 80
end
if h == nil then 
h = 29
end
obj:SetSize(w, h)
obj.m_title.singleLine = true
obj.m_title.textFormat.bold = false
obj.m_title.textFormat.size = 16
obj.m_title.autoSize = CS.FairyGUI.AutoSizeType.Both
obj.m_title.text = value
if tostring(topText) ~= nil and tostring(topText) ~= "nil" then
obj.tooltips = topText
end
obj.name = name
return obj
end
