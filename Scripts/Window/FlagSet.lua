local FlagSet = CS.Wnd_Simple.CreateWindow("FlagSet");
ModifierMain:AddWindow("FlagSet",FlagSet);
function FlagSet:OnInit()
self.WorldLuaHelper = CS.WorldLuaHelper();
self.choseObj = nil;
self.Fu_btn = nil;
self.worldFlagId = nil;
self.worldFlagValue = nil;
self.sx = 680;
self.sy = 600;
self:SetTitle(XT("标志修改"));
self:SetSize(self.sx,self.sy);
QFWDModifierMainUI:AddLable2(self,"WorldFlagSet",XT("世界标志修改"),self.sx/10,self.sy/10*1.5,200,35);
self.showWorldFlagLable = QFWDModifierMainUI:AddLable2(self,"WorldFlagShow",XT("请输入后点击查询按钮"),self.sy/10*4,self.sy/10,self.sy/10*6,35);
QFWDModifierMainUI:AddButton2(self,"bntWorldFlagSearch",XT("查询"),self.sx/10*4,self.sy/10*2);
QFWDModifierMainUI:AddLable2(self,"WorldFlagSetLable",XT("WorldFlag"),self.sx/10,self.sy/10*2,200,35);
self.input1 = QFWDModifierMainUI:AddInput2(self,"input1","1",self.sx/10*2.5,self.sy/10*2);
self.input1:SetSize(100, 25, false);
self.input1.m_title.restrict = "[0-9]";
self.input1.m_title.maxLength = 6;
QFWDModifierMainUI:AddButton2(self,"bntWorldFlagSet",XT("修改"),self.sx/10*4,self.sy/10*2.5);
QFWDModifierMainUI:AddLable2(self,"WorldFlagSetLable2",XT("Value"),self.sx/10,self.sy/10*2.5,200,35);
self.input2 = QFWDModifierMainUI:AddInput2(self,"input2","0",self.sx/10*2.5,self.sy/10*2.5);
self.input2:SetSize(100, 25, false);
self.input2.m_title.restrict = "[0-9]";
self.input2.m_title.maxLength = 6;
self.FlagCOP = self:AddCOP("FlagCOP",self.sx/10*10,self.sy/10*0.7);
QFWDModifierMainUI:AddButton2(self,"bntUpdateLIst",XT("刷新列表"),self.sx/10*11.5,self.sy/10*9);

FlagSet:SetARandomSeed();
self.window:Center();
end

function FlagSet:OnShowUpdate()

end

function FlagSet:OnShown()
FlagSet.isShowing = true
end

function FlagSet:OnUpdate()

end

function FlagSet:OnHide()
FlagSet.isShowing = false;
ModifierMain.showWindow=0;
end

function FlagSet:OnObjectEvent(t,obj,context)
print(t,obj,obj.name)
if t == "onClick" then
if obj.name == "bntWorldFlagSearch" then
if FlagSet.input1.m_title.text ~= nil then
FlagSet.worldFlagId = FlagSet.input1.m_title.text;
FlagSet.worldFlagValue = FlagSet:SearchWorldFlag(tonumber(FlagSet.input1.m_title.text));
FlagSet.input2.m_title.text = tostring(FlagSet.worldFlagValue);
FlagSet.showWorldFlagLable.text = XT("刷新列表")..":"..FlagSet.worldFlagId.."  -->  "..tostring(FlagSet.worldFlagValue);
else
self.WorldLuaHelper:ShowMsgBox(XT("你还没有输入待查找的值!"),XT("警告"));
end
return;
end
if obj.name == "bntWorldFlagSet" then
if FlagSet.worldFlagId == nil then
self.WorldLuaHelper:ShowMsgBox(XT("你还没有查询你要查找的WorldFlag!"),XT("警告"));
end
if FlagSet.input2.m_title.text ~= nil then
FlagSet:SetWorldFlag(tonumber(FlagSet.input2.m_title.text));
FlagSet.showWorldFlagLable.text = XT("修改WorldFlag")..":"..FlagSet.worldFlagId.."  -->  "..tostring(FlagSet:SearchWorldFlag(tonumber(FlagSet.worldFlagId)));
else
self.WorldLuaHelper:ShowMsgBox(XT("你还没有输入待修改的值!"),XT("警告"));
end
return;
end
if obj.name == "bntUpdateLIst" then
if FlagSet:SetARandomSeed() then
FlagSet.showWorldFlagLable.text = XT("更新世界标志列表成功!");
else
FlagSet.showWorldFlagLable.text = XT("更新世界标志列表失败!");
end
return;
end
end
end
function FlagSet:SearchWorldFlag(t)
print(XT("MOD版修改器")..":"..XT("正在搜索世界Flag")..":"..tostring(t))
local worldflags = World:GetFlag(t);
return worldflags;
end
function FlagSet:SetWorldFlag(t)
print(XT("MOD版修改器")..":"..XT("正在设置世界Flag")..":"..tostring(t))
local worldflags = World:SetFlag(tonumber(FlagSet.worldFlagId),t);
return worldflags;
end

function FlagSet:SetARandomSeed(obj)
if obj==nil then
obj=FlagSet.FlagCOP;
end
obj.m_list:RemoveChildrenToPool();
local list=World.WorldFlags;
if list==nil or list=={} then
return false;
end
local localKey,localValue=nil,nil;
local la,lb=XT("Flag"),XT("Value");
for localKey, localValue in pairs(list) do
if localValue~=nil then
FlagSet:AddChildToList(obj,tostring(localKey),la..":  "..tostring(localKey));
FlagSet:AddChildToList(obj,"0"..tostring(localKey),lb..":"..tostring(localValue));
end
end
return true;
end
function FlagSet:AddCOP(name,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7m8j0ovnz",x,y);
obj.name = name;
obj.m_list.onClickItem:Add(FlagSet.ListChildOnClick);
obj.m_title.text = XT("标志列表");
obj:SetSize(self.sx/10*4.2, self.sy/10*9, false);
obj.m_list:SetSize(self.sx/10*4, self.sy/10*7.4, false);
obj.m_dele.text="无";
obj.m_dele:SetSize(0, 0, false);
obj.m_upload.text="无";
obj.m_upload:SetSize(0, 0, false);
obj.m_save.text="无";
obj.m_save:SetSize(0, 0, false);
return obj;
end
function FlagSet:AddChildToList(tobj,name,value)
local obj = tobj.m_list:AddItemFromPool("ui://0xrxw6g77xrwaf");
obj.name = name;
obj:SetSize(self.sx/10*4.1, 20, false);
obj.m_title.text = value;
return obj;
end
function FlagSet.ListChildOnClick(Eventss)
local str=Eventss.data.name;
FlagSet.TheClickBnt = tonumber(str);
FlagSet.input1.m_title.text=tostring(FlagSet.TheClickBnt);
FlagSet.worldFlagId = tostring(FlagSet.TheClickBnt);
FlagSet.input2.m_title.text= tostring(World:GetFlag(FlagSet.TheClickBnt));
end
function FlagSet:AddInput(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1c",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
function FlagSet:AddCheckBox(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1a",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
