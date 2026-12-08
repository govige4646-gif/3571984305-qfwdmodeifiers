local CallBoss = CS.Wnd_Simple.CreateWindow("CallBoss");
ModifierMain:AddWindow("CallBoss",CallBoss);
function CallBoss:OnInit()
self.WorldLuaHelper = CS.WorldLuaHelper();
self.sx = 680;
self.sy = 600;
self:SetTitle(XT("召唤界面"));
self:SetSize(self.sx,self.sy);

self.ShowLable = QFWDModifierMainUI:AddLable2(self,"ShowLable",XT("请开始你的表演!"),self.sx/10*6,self.sy/10,300,35);


QFWDModifierMainUI:AddLable2(self,"tlable1",XT("召唤Boss"),self.sx/10,self.sy/10*1.5,200,35);
QFWDModifierMainUI:AddLable2(self,"lable1",XT("名称"),self.sx/10,self.sy/10*2,200,35);
self.input3 = QFWDModifierMainUI:AddInput2(self,"input3","Boss_Long",self.sx/10*1.5,self.sy/10*2.1, 200);


QFWDModifierMainUI:AddButton2(self,"bntCallBossComming",XT("召唤!"),self.sx/10*5,self.sy/10*2.1)

QFWDModifierMainUI:AddLable2(self,"plable1",XT("召唤的坐标"),self.sx/10*7,self.sy/10*1.5,200,35);
QFWDModifierMainUI:AddLable2(self,"lablex",XT("横坐标X"),self.sx/10*7,self.sy/10*2,200,35);
self.input1 = QFWDModifierMainUI:AddInput2(self,"input1","1",self.sx/10*8,self.sy/10*2.1);

self.input1.m_title.restrict = "[0-9]";
self.input1.m_title.maxLength = 3;
QFWDModifierMainUI:AddLable2(self,"labley",XT("纵坐标Y"),self.sx/10*7,self.sy/10*2.5,200,35);
self.input2 = QFWDModifierMainUI:AddInput2(self,"input2","1",self.sx/10*8,self.sy/10*2.6);

self.input2.m_title.restrict = "[0-9]";
self.input2.m_title.maxLength = 3;
self.races =
{
"蛟龙之影（弱）","凶凤之影（弱）","蛟龙之影","凶凤之影","烛龙之影"
};
self.race =
{
"Boss_Long_Test","Boss_Feng_Test","Boss_Long","Boss_Feng","Boss_Zhulong"
};
self.CallBossCOP=self:AddCOP("RaceList",-self.sx/10*4.16,self.sy/10*0.7);
QFWDlib.OnInit();
CallBoss:LoadingIn();
self.window:Center();
end

function CallBoss:OnShowUpdate()

end

function CallBoss:OnShown()
CallBoss.isShowing = true
end

function CallBoss:OnUpdate()

end

function CallBoss:OnHide()
CallBoss.isShowing = false;
ModifierMain.showWindow=0;
end
function CallBoss:GetKey(x,y)
if x > Map.Size then
x = Map.Size;
print(XT("MOD版修改器")..":"..XT("输入的X值溢出!"));
end
if y > Map.Size then
y = Map.Size;
print(XT("MOD版修改器")..":"..XT("输入的Y值溢出!"));
end
return x + y * (Map.Size);

end
function CallBoss:LoadingIn()
for k, v in pairs(CallBoss.race) do
--ThingMgr:GetDef(2,v.Item)
--print(k);
--ThingMgr:AddItemThing(2,v.Item);
CallBoss:AddChildToList(CallBoss.CallBossCOP,tostring(k),tostring(k)..": "..CallBoss.races[k].."--"..v);
end
end
function CallBoss:OnObjectEvent(t,obj,context)
print(t,obj,obj.name)
if t == "onClick" then
if obj.name == "bntCallBossComming" then
if  tonumber(CallBoss.input3.m_title.text) ~= nil  then
CallBoss.input3.m_title.text = CallBoss.race[tonumber(CallBoss.input3.m_title.text)];
end
CallBoss.ShowLable.text = XT("成功召唤---")..CallBoss.input3.m_title.text.."！";
Map:CallBoss(CallBoss.input3.m_title.text, CallBoss:GetKey(tonumber(CallBoss.input1.m_title.text),tonumber(CallBoss.input2.m_title.text)));

return;
end
end
end

function CallBoss:AddInput(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1c",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
function CallBoss:AddCheckBox(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1a",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
function CallBoss:AddChildToList(tobj,name,value)
local obj = tobj.m_list:AddItemFromPool("ui://0xrxw6g77xrwaf");
obj.name = name;
obj:SetSize(self.sx/10*3.6, 20, false);
obj.m_title.text = value;
obj.onClick:Add(MapSet.ListChildOnClick);
return obj;
end
function CallBoss:AddCOP(name,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7m8j0ovnz",x,y);
obj.name = name;
--obj.m_button.name = name;
obj:SetSize(self.sx/10*4.2, self.sy/10*9, false);
obj.m_list:SetSize(self.sx/10*4, self.sy/10*7.4, false);
obj.m_title.text = XT("种族");
obj.m_dele.text=XT("刷新");
obj.m_dele:SetSize(0, 0, false);
obj.m_upload.text="无";
obj.m_upload:SetSize(0, 0, false);
obj.m_save.text="无";
obj.m_save:SetSize(0, 0, false);
--CallBoss:AddChildToList(obj,"1",CallBoss.race[1]);
obj.m_list.onClickItem:Add(CallBoss.ListChildOnClick);

-- local list = obj.m_list;
-- list:AddItemFromPool("ui://0xrxw6g7hdhl0");
return obj;
end
function CallBoss.ListChildOnClick(Eventss)
-- if Eventss==nil then
-- return
-- end
-- print(tostring(Eventss.data.name))
CallBoss.TheClickBnt = tonumber(Eventss.data.name);
CallBoss:SetSetting();

end
function CallBoss:SetSetting(types)
local obj=nil;
if types==nil then
obj=CallBoss.input3;
else
obj=CallBoss.input3;
end
obj.m_title.text=tostring(CallBoss.race[CallBoss.TheClickBnt]);
--CallBoss:ChooseThingNumAndGetAttribute(CallBoss.TheClickBnt);
end
