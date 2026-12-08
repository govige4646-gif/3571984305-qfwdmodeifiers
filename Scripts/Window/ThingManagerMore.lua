ThingManagerMore = CS.Wnd_Simple.CreateWindow("ThingManagerMore");
ModifierMain:AddWindow("ThingManagerMore",ThingManagerMore);
function ThingManagerMore:OnInit()
self.ThingManager = ModifierMain:FindWindow("ThingManager");
self.NpcManager = ModifierMain:FindWindow("NpcManager");
self.listType=0;
self.WorldLuaHelper = CS.WorldLuaHelper();
self.sx = 680;
self.sy = 600;
self:SetTitle(XT("物品模块"));
self:SetSize(self.sx,self.sy);
self.ShowLable = QFWDModifierMainUI:AddLable2(self,"ShowLable",XT("请开始你的表演!"),self.sx/10*1,self.sy/10,300,35,self.sx/10*8);
QFWDModifierMainUI:AddLable2(self,"ShowLableThingSetMod",XT("风水模块"),self.sx/10*1,self.sy/10*1.4,300,35);
self.ShowLableThing=QFWDModifierMainUI:AddLable2(self,"ShowLableThing",XT("当前模块"),self.sx/10*1,self.sy/10*1.7,300,35,self.sx/10*4);
self.ThingListCOP = self:AddCOP("NpcList",-self.sx/10*4.16,self.sy/10*0.7,2);
self.ThingAttributeListCOP = self:AddCOP2("AttributeList",self.sx/10*10,self.sy/10*0.7,1);
self.inputEquip = QFWDModifierMainUI:AddInput2(self,"inputEquip","1",self.sx/10*4.7,self.sy/10*2,self.sx/10*0.5);
self.inputEquip.m_title.restrict = "[0-9]";
QFWDModifierMainUI:AddButton2(self,"bntUpdate",XT("刷新列表"),self.sx/10*8.5,self.sy/10*2,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntRemove",XT("移除该项"),self.sx/10*7.5,self.sy/10*2,self.sx/10*1)

QFWDModifierMainUI:AddLable2(self,"ShowLable2",XT("ID"),self.sx/10*1,self.sy/10*2.4,300,35);
self.inputEquipAttributeID = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributeID","1",self.sx/10*1.3,self.sy/10*2.5,self.sx/10*0.5);
self.inputEquipAttributeID.m_title.restrict = "[0-9]";
QFWDModifierMainUI:AddLable2(self,"ShowLable3",XT("值"),self.sx/10*2,self.sy/10*2.4,300,35);
self.inputEquipAttribute = QFWDModifierMainUI:AddInput2(self,"inputEquipAttribute","1",self.sx/10*2.3,self.sy/10*2.5,self.sx/10*2.9);
QFWDModifierMainUI:AddButton2(self,"bntSet",XT("修改列表"),self.sx/10*7.5,self.sy/10*2.5,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntYes",XT("确定列表"),self.sx/10*8.5,self.sy/10*2.5,self.sx/10*1)
local sy=3;
QFWDModifierMainUI:AddLable2(self,"ShowLableThingSetMod3",XT("装备模块添加:(技能型)"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable4",XT("类型"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej1 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej1","1",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);

QFWDModifierMainUI:AddLable2(self,"ShowLable5",XT("等级"),self.sx/10*2.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej2 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej2","1",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable6",XT("爱好"),self.sx/10*4,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej3 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej3","1",self.sx/10*4.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddButton2(self,"bntAddJN",XT("添加模块"),self.sx/10*7.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntAllJN",XT("所有类型"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLableThingSetMod2",XT("装备模块添加:(平常型)"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable7",XT("名字"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej4 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej4","ComfyTMax",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable8",XT("标志"),self.sx/10*2.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej5 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej5","0",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable9",XT("词条"),self.sx/10*4,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej6 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej6","0",self.sx/10*4.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddButton2(self,"bntAllCT",XT("所有词条"),self.sx/10*7.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntAllBZ",XT("所有标志"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable10",XT("AddP"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej7 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej7","1",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable11",XT("AddV"),self.sx/10*2.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej8 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej8","1",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable12",XT("BaddP"),self.sx/10*4,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej9 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej9","0",self.sx/10*4.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable13",XT("BaddV"),self.sx/10*5.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej10 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej10","0",self.sx/10*6.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddButton2(self,"bntAddCT",XT("添加模块"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLableThingSetMod",XT("风水模块"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable14",XT("ID"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej14 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej14","1",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable15",XT("值"),self.sx/10*2.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej15 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej15","1",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddButton2(self,"bntAddListFS",XT("添加模块"),self.sx/10*5.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntUpdListFS",XT("刷新列表"),self.sx/10*6.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntSetListFS",XT("修改列表"),self.sx/10*7.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntYesListFS",XT("确定列表"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable16",XT("词条ID"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej16 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej16","1",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable17",XT("词条名"),self.sx/10*2.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej17 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej17","1",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable18",XT("效果"),self.sx/10*4,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej18 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej18","1",self.sx/10*4.7,self.sy/10*sy,self.sx/10*0.5);
--sy=sy+0.5;
QFWDModifierMainUI:AddButton2(self,"bntRemListFSCT",XT("移除词条"),self.sx/10*5.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntUpdListFSCT",XT("刷新列表"),self.sx/10*6.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntAddListFSCT",XT("添加词条"),self.sx/10*7.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntAllCTFSCT",XT("所有词条"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)

sy=sy+0.5;
self.showMBlable = QFWDModifierMainUI:AddLable2(self,"ShowLableThingSetModFB",XT("秘宝模块"),self.sx/10*1,self.sy/10*(sy-0.1),self.sx/10*7,35);
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable26",XT("ID"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej26 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej26","1",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable27",XT("值"),self.sx/10*2.5,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej27 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej27","1",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddButton2(self,"bntRremoveModFB",XT("移除模块"),self.sx/10*5.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntUpdListFB",XT("刷新列表"),self.sx/10*6.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntSetListFB",XT("修改列表"),self.sx/10*7.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntYesListFB",XT("确定列表"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLableThingSetModFB2",XT("秘宝模块添加:(平常型)"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable19",XT("类型"),self.sx/10*1,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej19 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej19","2",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable20",XT("nParam1"),self.sx/10*2.3,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej20 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej20","",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable21",XT("nParam2"),self.sx/10*3.8,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej21 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej21","",self.sx/10*4.7,self.sy/10*sy,self.sx/10*0.5);
--QFWDModifierMainUI:AddButton2(self,"bntAllBZ","所有标志",self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
sy=sy+0.5;
QFWDModifierMainUI:AddLable2(self,"ShowLable22",XT("fParam1"),self.sx/10*0.8,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej22 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej22","",self.sx/10*1.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable23",XT("fParam2"),self.sx/10*2.3,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej23 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej23","",self.sx/10*3.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable124",XT("sParam1"),self.sx/10*3.8,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej24 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej24","",self.sx/10*4.7,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddLable2(self,"ShowLable125",XT("sParam2"),self.sx/10*5.3,self.sy/10*(sy-0.1),300,35);
self.inputEquipAttributej25 = QFWDModifierMainUI:AddInput2(self,"inputEquipAttributej25","",self.sx/10*6.2,self.sy/10*sy,self.sx/10*0.5);
QFWDModifierMainUI:AddButton2(self,"bntAllModFBLX",XT("所有类型"),self.sx/10*7.5,self.sy/10*sy,self.sx/10*1)
QFWDModifierMainUI:AddButton2(self,"bntAddModFB",XT("添加模块"),self.sx/10*8.5,self.sy/10*sy,self.sx/10*1)
self.thing=nil;
ThingManagerMore:UpdateModifierList();
self.window:Center();
end

function ThingManagerMore:OnShowUpdate()

end

function ThingManagerMore:OnShown()
ThingManagerMore.isShowing = true
ModifierMain.showWindow=27;
end

function ThingManagerMore:OnUpdate()

end

function ThingManagerMore:OnHide()
self.ThingManager:Show();
ThingManagerMore.isShowing = false;
ModifierMain.showWindow=0;
end

function ThingManagerMore:OnObjectEvent(t,obj,context)
print(t,obj,obj.name)
if t == "onClick" then
if obj.name == "bntSet" then
ThingManagerMore:SetAttribute(ThingManagerMore.inputEquipAttributeID.m_title.text,ThingManagerMore.inputEquipAttribute.m_title.text,0);
ThingManagerMore.ShowLable.text = XT("修改列表成功!");
end
if obj.name == "bntYes" then
ThingManagerMore:YesAttribute();
ThingManagerMore:ToChooseData(ThingManagerMore.inputEquip.m_title.text);
ThingManagerMore.ShowLable.text = XT("确认列表成功!");
end
if obj.name == "bntUpdate" then
if ThingManagerMore:ThingShowEquipt() then
ThingManagerMore.ShowLable.text = XT("刷新装备模块列表成功!");
else
ThingManagerMore.ShowLable.text = XT("刷新装备模块列表失败!");
end
end
if obj.name == "bntRemove" then
if ThingManagerMore:ThingRemoveEquipt(ThingManagerMore.inputEquip.m_title.text) then
ThingManagerMore.ShowLable.text = XT("移除该条属性成功!");
else
ThingManagerMore.ShowLable.text = XT("移除该条属性失败!");
end
end
if obj.name == "bntAddJN" then
if ThingManagerMore:AddJN() then
ThingManagerMore.ShowLable.text = XT("添加装备技能模块成功!");
else
ThingManagerMore.ShowLable.text = XT("添加装备技能模块失败!");
end
end
if obj.name == "bntAllJN" then
ThingManagerMore:AllJN();
ThingManagerMore.ShowLable.text = XT("查看所有技能类型成功!");
end
if obj.name == "bntAllCT" then
ThingManagerMore:AllCT();
ThingManagerMore.ShowLable.text = XT("查看所有词条成功!");
end
if obj.name == "bntAllBZ" then
ThingManagerMore:AllBZ();
ThingManagerMore.ShowLable.text = XT("查看所有标志成功!");
end
if obj.name == "bntAddCT" then
ThingManagerMore:AddCT();
ThingManagerMore.ShowLable.text = XT("添加装备平常模块成功!");
end
if obj.name == "bntAddListFS" then
if ThingManagerMore:AddListFS() then
ThingManagerMore.ShowLable.text = XT("添加模块成功!");
else
ThingManagerMore.ShowLable.text = XT("添加模块失败,该模块只能有一个!");
end
end
if obj.name == "bntUpdListFS" then
if ThingManagerMore:UpdListFS() then
ThingManagerMore.ShowLable.text = XT("刷新列表成功!");
else
ThingManagerMore.ShowLable.text = XT("刷新列表失败!");
end
end
if obj.name == "bntSetListFS" then
ThingManagerMore:SetAttribute(ThingManagerMore.inputEquipAttributej14.m_title.text,ThingManagerMore.inputEquipAttributej15.m_title.text,1);
ThingManagerMore.ShowLable.text = XT("修改列表成功!");
end
if obj.name == "bntYesListFS" then
ThingManagerMore:YesListFS();
ThingManagerMore.ShowLable.text = XT("确认列表成功!");
end
if obj.name == "bntRemListFSCT" then
if ThingManagerMore:RemListFSCT() then
ThingManagerMore.ShowLable.text = XT("移除词条成功!");
else
ThingManagerMore.ShowLable.text = XT("移除词条失败!");
end
end
if obj.name == "bntAllCTFSCT" then
ThingManagerMore:AllCT(1);
ThingManagerMore.ShowLable.text = XT("查看所有词条成功!");
end
if obj.name == "bntUpdListFSCT" then
if ThingManagerMore:ShowAllCTR() then
ThingManagerMore.ShowLable.text = XT("刷新词条列表成功!");
else
ThingManagerMore.ShowLable.text = XT("刷新词条列表失败!");
end
end
if obj.name == "bntAddListFSCT" then
if ThingManagerMore:AddListFSCT() then
ThingManagerMore.ShowLable.text = XT("添加词条成功!");
else
ThingManagerMore.ShowLable.text = XT("添加词条失败!");
end
end
--------------------------------------------------------------------
if obj.name == "bntUpdListFB" then
if ThingManagerMore:ThingShowFBMB() then
ThingManagerMore.ShowLable.text = XT("刷新秘宝模块列表成功!");
else
ThingManagerMore.ShowLable.text = XT("刷新秘宝模块列表失败!");
end
end
if obj.name == "bntSetListFB" then
ThingManagerMore:SetAttribute(ThingManagerMore.inputEquipAttributej26.m_title.text,ThingManagerMore.inputEquipAttributej27.m_title.text,2);
ThingManagerMore.ShowLable.text = XT("修改列表成功!");
end
if obj.name == "bntYesListFB" then
ThingManagerMore:YesListFBMB();
ThingManagerMore.ShowLable.text = XT("确认列表成功!");
end
if obj.name == "bntRremoveModFB" then
if ThingManagerMore:RremoveModFB() then
ThingManagerMore.ShowLable.text = XT("移除秘宝模块成功!");
else
ThingManagerMore.ShowLable.text = XT("移除秘宝模块失败!");
end
end
if obj.name == "bntAddModFB" then
if ThingManagerMore:AddFBMB() then
ThingManagerMore.ShowLable.text = XT("添加秘宝模块成功!");
else
ThingManagerMore.ShowLable.text = XT("添加秘宝模块失败!");
end
end
if obj.name == "bntAllModFBLX" then
ThingManagerMore:AllRYS(4);
ThingManagerMore.ShowLable.text = XT("显示所有秘宝类型成功!");
end
end
end
function ThingManagerMore:AddFBMB()
local thing = ThingManagerMore.thing;
local FBDataAll=thing.Fabao;
if FBDataAll == nil then
return false;
end
local newAb=nil;
if CS.XiaWorld.FabaoSpecialAbility~=nil then
newAb=CS.XiaWorld.FabaoSpecialAbility();
else
return false;
end
local num1s=tonumber(ThingManagerMore.inputEquipAttributej19.m_title.text);
local num2s=tonumber(ThingManagerMore.inputEquipAttributej20.m_title.text);
local num3s=tonumber(ThingManagerMore.inputEquipAttributej21.m_title.text);
local num4s=tonumber(ThingManagerMore.inputEquipAttributej22.m_title.text);
local num5s=tonumber(ThingManagerMore.inputEquipAttributej23.m_title.text);
local num6s=ThingManagerMore.inputEquipAttributej24.m_title.text;
local num7s=ThingManagerMore.inputEquipAttributej25.m_title.text;
local num1=nil;
if num1s==nil then
num1=QFWDlib.FabaoSpecialAbility[2];
ThingManagerMore.inputEquipAttributej5.m_title.text="2";
else
num1=QFWDlib.FabaoSpecialAbility[num1s];
end
local nParam1=num2s;
local nParam2=num3s;
local fParam1=num4s;
local fParam2=num5s;
local sParam1=num6s;
local sParam2=num7s;

--FBDataAll:AddEquiptData(num1s, num5s, num4s, num7s, num6s, num2,num3,false);
local Desc=nil;
if num1s == 2 then
--nParam1 = WorldLua:RandomInt(10,21)	--需求攻击次数
if nParam1==nil then
nParam1 = 1			--攻击部位
end
if sParam1==nil or sParam1=="0" then
sParam1 = "TheWholeBody"			--攻击部位
end
if sParam2==nil or sParam2=="0" then
sParam2 = "FivePoison"				--伤害代码
end
Desc = "每"..nParam1.."次攻击修行者"..sParam1.."，会穿透护盾造成额外伤害。"
elseif num1s == 3 then
if fParam1==nil then	--增加伤害
fParam1=0;
end
Desc = "法宝每飞行1秒，基础威力就提高"..string.format("%.1f",fParam1*100).."％，返回后清空。"
elseif num1s == 4 then
if nParam1==nil then
nParam1 = 1			--需求攻击次数
end
Desc = "每"..nParam1.."次攻击会对发动一次"..sParam1
-- if Skilldef.Value2 ~= nil and Skilldef.Value2 > 0 then
-- Desc = Desc.."持续"..string.format("%.1f",Skilldef.Value2).."秒"
-- end
elseif num1s == 5 then
Desc = "环绕周身不会主动进攻，专注防御。"
elseif num1s == 6 then
if fParam1==nil then
fParam1 = 0.6 --几率
end
if fParam2==nil then
fParam2 = 1		--伤害强度
end
if nParam1==nil then
nParam1 = 0		--攻击位置0为所有，1为身体，2为法宝
end
if nParam2==nil then
nParam2 = 0		--特殊伤害，0无，1为目标当前灵气比例，2为目标最大灵气比例
end
if sParam1==nil then
sParam1 = "Jin"	--设置五行
end
Desc = "对"..sParam1.."属性目标的"..nParam1.."有"..string.format("%.0f",fParam1*100).."%几率伤害加深"..string.format("%.0f",fParam2*100).."%".." 特殊伤害:"..nParam2;
elseif num1s == 7 then
if nParam1==nil then
nParam1=1;--需求攻击次数
end
if nParam2==nil then
nParam2=1;--效果，0 无 1冻结
end
Desc = "每攻击同一个法宝"..nParam1.."次，可使其失效，持续时间与其品阶有关。".."特殊效果:"..nParam2;
elseif num1s == 8 then
if nParam1==nil then
nParam1=1;--需求攻击次数
end
if nParam2==nil then
nParam2=1;--产生数量,需求次数越低，产生数量越少
end
if fParam1==nil then
fParam1=10;----持续时间
end
Desc = "每攻击"..nParam1.."次，产生"..nParam2.."道法宝分形，持续"..fParam1.."秒。"
elseif num1s == 9 then
if fParam1==nil then
fParam1=1;----持续时间
end
Desc="造成伤害的"..string.format("%.0f",fParam1*100).."%会补充为法宝自身的灵气。"
elseif num1s == 10 then
if nParam1==nil then
nParam1=-1;-- -1代表健康-- 6 Pain 疼痛 7 Consciousness 意识 8 Meridian 经脉 9 Movement 移动 10 Operation 身手 11 Feeling 感知
end
if nParam2==nil then
nParam2=1;--0正向(越高越多) 1反向(越少越多)
end
if fParam1==nil then
fParam1=1;--提升数值
end
Desc = nParam1.."值每"..nParam2.."向改变1%，法宝威力增加"..string.format("%.1f",fParam1*100).."%。"
elseif num1s == 11 then
if nParam1==nil then
nParam1=1;--需求攻击次数
end
if fParam1==nil then
fParam1=1;--减少CD，秒
end
Desc = "每"..nParam1.."次攻击会减少"..fParam1.."秒技能CD。"
elseif num1s == 12 then
if nParam1==nil then
nParam1=1;--最大层数
end
if fParam1==nil then
fParam1=1;--伤害
end
Desc = "每击杀一个生灵威力提高"..string.format("%.0f",fParam1*100).."%，最高"..nParam1.."层。如果1日未饮血就会效果清零。"
elseif num1s == 13 then
if fParam1==nil then
fParam1=1;--伤害
end
Desc = "每服用过一种丹药，威力提高"..string.format("%.0f",fParam1*100).."%。"
elseif num1s == 14 then
if nParam1==nil then
nParam1=1;
end
if sParam1==nil then
sParam1 = "FLAG_ITEM_RESURRECTION"	--Flag
end
thing:AddSpecialFlag(g_emNpcSpecailFlag[sParam1],1)
Desc = "以破碎为代价，抵挡一次死亡并恢复所有伤害。"
elseif num1s == 17 then
if fParam1==nil then
fParam1=1;--伤害倍数
end
if fParam2==nil then
fParam2=1;--需求寿命比例
end
Desc = "当使用者寿命到达总寿元的"..string.format("%.0f",fParam2*100).."%后，寿命越接近极限法宝威力越大"
elseif num1s == 18 then
if fParam1==nil then
fParam1=1;--伤害倍数
end
Desc = "秘宝的第一次攻击威力增加"..string.format("%.1f",fParam1*100).."倍，法宝补充灵气时重置。"
elseif num1s == 19 then
if nParam1==nil then
nParam1=1;
end
if fParam1==nil then
fParam1=1;
end
if fParam2==nil then
fParam2=1;
end
Desc="每消耗"..string.format("%.0f",nParam1).."点灵气，伤害提高"..string.format("%.0f",fParam1*100).."%，最高提高"..string.format("%.0f",fParam2*100).."%。法宝补充灵气时重置。"
end
newAb.Kind=num1;
newAb.nParam1=nParam1;
newAb.nParam2=nParam2;
newAb.fParam1=fParam1;
newAb.fParam2=fParam2;
newAb.sParam1=sParam1;
newAb.sParam2=sParam2;
newAb.Desc=Desc;
newAb.Flag="";
ThingManagerMore.inputEquipAttributej19.m_title.text=tostring(num1s);
if tostring(nParam1)~=nil then
ThingManagerMore.inputEquipAttributej20.m_title.text=tostring(nParam1);
else
ThingManagerMore.inputEquipAttributej20.m_title.text="";
end
--ThingManagerMore.inputEquipAttributej21.m_title.text=tostring(nParam2);
if tostring(nParam2)~=nil then
ThingManagerMore.inputEquipAttributej21.m_title.text=tostring(nParam2);
else
ThingManagerMore.inputEquipAttributej21.m_title.text="";
end
--ThingManagerMore.inputEquipAttributej22.m_title.text=tostring(fParam1);
if tostring(fParam1)~=nil then
ThingManagerMore.inputEquipAttributej22.m_title.text=tostring(fParam1);
else
ThingManagerMore.inputEquipAttributej22.m_title.text="";
end
--ThingManagerMore.inputEquipAttributej23.m_title.text=tostring(fParam2);
if tostring(fParam2)~=nil then
ThingManagerMore.inputEquipAttributej23.m_title.text=tostring(fParam2);
else
ThingManagerMore.inputEquipAttributej23.m_title.text="";
end
--ThingManagerMore.inputEquipAttributej24.m_title.text=tostring(sParam1);
if tostring(sParam1)~=nil then
ThingManagerMore.inputEquipAttributej24.m_title.text=tostring(sParam1);
else
ThingManagerMore.inputEquipAttributej24.m_title.text="";
end
--ThingManagerMore.inputEquipAttributej25.m_title.text=tostring(sParam2);
if tostring(sParam2)~=nil then
ThingManagerMore.inputEquipAttributej25.m_title.text=tostring(sParam2);
else
ThingManagerMore.inputEquipAttributej25.m_title.text="";
end
FBDataAll:AddAbilityData(newAb);
return true;
end
function ThingManagerMore:RremoveModFB()
local ReFBData=ThingManagerMore.ChooseData;
if ReFBData==nil then
return false;
end
local thing = ThingManagerMore.thing;
local FBDataAll=thing.Fabao;
if FBDataAll == nil then
return false;
end
local FBData=FBDataAll.AbilityDatas;
if FBData == nil or FBData=={} then
return false;
end
if FBData:Remove(ReFBData) then
return true;
else
return false;
end
end
function ThingManagerMore:YesListFBMB()
local FBData=ThingManagerMore.ChooseData;
local num=1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
local numnum=tonumber(ThingManagerMore.infoNewstr[num]);
if numnum==nil or numnum<1 then
numnum=1;
end
FSData.Kind=QFWDlib.FabaoSpecialAbility[numnum];
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.nParam1=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.nParam2=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.fParam1=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.fParam2=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.sParam1=tostring(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.sParam2=tostring(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.Desc=tostring(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FBData.Flag=tostring(ThingManagerMore.infoNewstr[num]);
end
ThingManagerMore:ThingShowFBMB();
end
function ThingManagerMore:ThingShowFBMB(obj)
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
ThingManagerMore.showTypes=7;
end
local thing = ThingManagerMore.thing;
local FBDataAll=thing.Fabao;
if FBDataAll == nil then
return false;
end
local FBData=FBDataAll.AbilityDatas;
if FBData == nil or FBData=={} then
return false;
end
ThingManagerMore.infos={};
local num=0;
local localKey=nil;
local localValue=nil;
local localKey,localValue=nil,nil;
obj.m_title.text = XT("秘宝模块");
obj.m_list:RemoveChildrenToPool();
for localKey,localValue  in pairs(FBData) do
if localValue~=nil then
num=num+1;
ThingManagerMore.infos[num]=localValue;
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(localValue.Kind),"");
end
end
if ThingManagerMore:ToChooseDataFBMB(1) then
return true;
else
return false;
end
end
function ThingManagerMore:ToChooseDataFBMB(nums)
num=tonumber(nums);
ThingManagerMore.ChooseData=ThingManagerMore.infos[num];
if ThingManagerMore.ChooseData~=nil then
ThingManagerMore.ShowLableThing.text =  XT("当前模块").." "..tostring(ThingManagerMore.ChooseData.Kind);
ThingManagerMore.showMBlable.text =  XT("秘宝模块").." "..tostring(ThingManagerMore.ChooseData.Kind);
ThingManagerMore:ShowAttributeFBMB();
return true;
else
print(XT("MOD版修改器")..":ChooseData false")
return false
end
end
function ThingManagerMore:ShowAttributeFBMB(obj)
if obj==nil then
obj=ThingManagerMore.ThingAttributeListCOP;
ThingManagerMore.showTypes2=3;
end
local FBData=ThingManagerMore.ChooseData;
if FBData==nil then
return false;
end
local infoName=
{
"词条类型:Kind","n参数1:nParam1(整数型)","n参数2:nParam2(整数型)","f参数1:fParam1(浮点型)",
"f参数2:fParam2(浮点型)","s参数1:sParam1(字符串型)","s参数2:sParam2(字符串型)","词条描述:Desc(字符串型)",
"特殊标志:Flag(字符串型)"
};
ThingManagerMore.info =
{
FBData.Kind,FBData.nParam1,FBData.nParam2,FBData.fParam1,
FBData.fParam2,FBData.sParam1,FBData.sParam2,FBData.Desc,
FBData.Flag
};
obj.m_title.text = XT("秘宝词条属性");
obj.m_list:RemoveChildrenToPool();
ThingManagerMore.infoOldstr={};
ThingManagerMore.infoNewstr={};
jcnum=1;
for jcnum=1,#infoName do
self.ThingManager:AddChildToList(obj,tostring(jcnum),tostring(jcnum)..": "..tostring(infoName[jcnum]),"");
self.ThingManager:AddChildToList(obj,"0"..tostring(jcnum)," "..tostring(ThingManagerMore.info[jcnum]),"");
ThingManagerMore.infoOldstr[jcnum]=tostring(ThingManagerMore.info[jcnum]);
ThingManagerMore.infoNewstr[jcnum]=tostring(ThingManagerMore.info[jcnum]);
end
return true;
end




function ThingManagerMore:AddListFSCT()
local str1=ThingManagerMore.inputEquipAttributej17.m_title.text;
local num =tonumber(ThingManagerMore.inputEquipAttributej17.m_title.text);
if num ~=nil then
str1=QFWDlib.ModifierListTrue[num];
end
local numnum=tonumber(ThingManagerMore.inputEquipAttributej18.m_title.text);
local thing = ThingManagerMore.thing;
local FSData=thing.FengshuiItem;
if FSData == nil then
return false;
end
local list=FSData.Modifiers;
local list2=FSData.ModifierScale;
if list==nil or list2==nil or str1==nil then
return false;
end
if numnum==nil then
numnum=1;
end
list:Add(str1);
list2:Add(numnum);
ThingManagerMore:ShowAllCTR();
return true;
end
function ThingManagerMore:RemListFSCT()
local num=tonumber(ThingManagerMore.inputEquipAttributej16.m_title.text);
if num==nil then
return false;
end
local key=ThingManagerMore.ModifiersListKey[num];
if key==nil then
return false;
end
local thing = ThingManagerMore.thing;
local FSData=thing.FengshuiItem;
if FSData == nil then
return false;
end
local list=FSData.Modifiers;
local list2=FSData.ModifierScale;
if list==nil or list2==nil then
return false;
end
list:RemoveAt(key);
list2:RemoveAt(key);
ThingManagerMore:ShowAllCTR();
return true;
end
function ThingManagerMore:YesListFS()
local thing = ThingManagerMore.thing;
local FSData=thing.FengshuiItem;
if FSData == nil then
return false;
end
local num=1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FSData.AddV=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FSData.RoomLevel=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
FSData.ElementPower=tonumber(ThingManagerMore.infoNewstr[num]);
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
local numnum=tonumber(ThingManagerMore.infoNewstr[num]);
if numnum==nil or numnum<1 then
numnum=1;
end
FSData.ElementKind=QFWDlib.ItemsElementTypes[numnum];
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
local numnum=tonumber(ThingManagerMore.infoNewstr[num]);
if numnum==nil or numnum<1 then
numnum=1;
end
FSData.Localtion=QFWDlib.FengshuiItemLocal[numnum];
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
local numnum=tonumber(ThingManagerMore.infoNewstr[num]);
if numnum==nil or numnum<1 then
numnum=1;
end
FSData.RoomFengshui=QFWDlib.FengshuiRank[numnum];
end
num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
local numnum=tonumber(ThingManagerMore.infoNewstr[num]);
if numnum==nil or numnum<1 then
numnum=1;
end
FSData.RoomKind=QFWDlib.RoomKind[numnum];
end
ThingManagerMore:UpdListFS();
end
function ThingManagerMore:AddListFS()
local thing = ThingManagerMore.thing;
local FSData=thing.FengshuiItem;
if FSData == nil then
thing.FSItemState=1;
thing:MakeFengshuiItemData()
thing.FengshuiActiveState=1;
thing.FSItemState=3;
return true;
end
return false;
end
function ThingManagerMore:UpdListFS(obj)
if obj==nil then
obj=ThingManagerMore.ThingAttributeListCOP;
ThingManagerMore.showTypes2=1;
end
local thing = ThingManagerMore.thing;
print(thing:GetFengshuiItemDesc())
if not thing.FengshuiActiveState then
thing.FengshuiActiveState=true;
end
local FSData=thing.FengshuiItem;
if FSData == nil then
return false;
end
local infoName=
{
"附加值V:AddV","房间等级:RoomLevel","元素强度:ElementPower","元素类型:ElementKind",
"位置:Localtion","房间风水:RoomFengshui","房间种类:RoomKind"
};
ThingManagerMore.info =
{
FSData.AddV,FSData.RoomLevel,FSData.ElementPower,FSData.ElementKind,
FSData.Localtion,FSData.RoomFengshui,FSData.RoomKind
};
obj.m_title.text = XT("风水属性");
obj.m_list:RemoveChildrenToPool();
ThingManagerMore.infoOldstr={};
ThingManagerMore.infoNewstr={};
jcnum=1;
for jcnum=1,#infoName do
self.ThingManager:AddChildToList(obj,tostring(jcnum),tostring(jcnum)..": "..tostring(infoName[jcnum]),"");
self.ThingManager:AddChildToList(obj,"0"..tostring(jcnum)," "..tostring(ThingManagerMore.info[jcnum]),"");
ThingManagerMore.infoOldstr[jcnum]=tostring(ThingManagerMore.info[jcnum]);
ThingManagerMore.infoNewstr[jcnum]=tostring(ThingManagerMore.info[jcnum]);
end
return true;
end
function ThingManagerMore:AddCT()
local thing = ThingManagerMore.thing;
local num1s=ThingManagerMore.inputEquipAttributej4.m_title.text;
local num2s=tonumber(ThingManagerMore.inputEquipAttributej5.m_title.text);
local num3s=tonumber(ThingManagerMore.inputEquipAttributej6.m_title.text);
local num4s=tonumber(ThingManagerMore.inputEquipAttributej7.m_title.text);
local num5s=tonumber(ThingManagerMore.inputEquipAttributej8.m_title.text);
local num6s=tonumber(ThingManagerMore.inputEquipAttributej9.m_title.text);
local num7s=tonumber(ThingManagerMore.inputEquipAttributej10.m_title.text);
local num2=nil;
local num3=nil;
if num2s==nil or num2s<1 then
num2=QFWDlib.NpcSpecailFlag[1];
ThingManagerMore.inputEquipAttributej5.m_title.text="1";
else
num2=QFWDlib.NpcSpecailFlag[num2s];
end
if num3s==nil then
num3=ThingManagerMore.inputEquipAttributej6.m_title.text;
else
num3=QFWDlib.ModifierListTrue[num3s];
end
if num4s==nil then
num4s=0;
end
if num5s==nil then
num5s=0;
end
thing:AddEquiptData(num1s, num5s, num4s, num7s, num6s, num2,num3,false);

end
function ThingManagerMore:UpdateModifierList()
local num=1;
local localKey=nil;
local localValue=nil;
local def =nil;
local ld=XT("未知");
for localKey, localValue in pairs(QFWDlib.ModifierList) do
--print(localValue.Name);
def = CS.XiaWorld.ModifierMgr.Instance:GetDef(QFWDlib.ModifierList[localKey]);
if def ~= nil then
if def.DisplayName ~= nil then
QFWDlib.ModifierListDisplayName[num]=def.DisplayName;
else
QFWDlib.ModifierListDisplayName[num]=ld;
end
QFWDlib.ModifierListTrue[num]=localValue;
num=num+1;
end
end
-- local idnum=0;
-- num=1;
-- for idnum=0, 100 do
-- def = CS.XiaWorld.ThingMgr.Instance:GetFengshuiItemSpecial(idnum);
-- if def ~= nil then
-- if def.RoomKind ~= nil then
-- QFWDlib.FengshuiItemSpecial[num]=def;
-- print(def.RoomKind)
-- num=num+1;
-- end
-- end
-- end
end
function ThingManagerMore:AllCT(types,obj)
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
end
if types==nil then
ThingManagerMore.showTypes=3;
else
ThingManagerMore.showTypes=5;
end
local localKey=nil;
local localValue=nil;
local num=0;
local localKey,localValue=nil,nil;
obj.m_list:RemoveChildrenToPool();
local ld=XT("未知");
for _, localValue in pairs(QFWDlib.ModifierListTrue) do
num=num+1;
if QFWDlib.ModifierListDisplayName[num] == ld then
ThingManagerMore:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(localValue));
else
ThingManagerMore:AddChildToList(obj,tostring(num),tostring(num)..": "..QFWDlib.ModifierListDisplayName[num].."--"..tostring(localValue));
end

end
end
function ThingManagerMore:AllBZ(obj)
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
ThingManagerMore.showTypes=2;
end
local localKey=nil;
local localValue=nil;
local num=0;
local localKey,localValue=nil,nil;
obj.m_list:RemoveChildrenToPool();
for localKey,localValue  in pairs(QFWDlib.NpcSpecailFlag) do
if localValue~=nil then
num=num+1;
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(localValue),"");
end
end
end
function ThingManagerMore:AllJN(obj)
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
ThingManagerMore.showTypes=1;
end
local localKey=nil;
local localValue=nil;
local num=0;
local localKey,localValue=nil,nil;
obj.m_list:RemoveChildrenToPool();
for localKey,localValue  in pairs(QFWDlib.NpcSkillType) do
if localValue~=nil then
num=num+1;
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(localValue),"");
end
end
end
function ThingManagerMore:AddJN()
local thing = ThingManagerMore.thing;
local num1=tonumber(ThingManagerMore.inputEquipAttributej1.m_title.text);
local num2=tonumber(ThingManagerMore.inputEquipAttributej2.m_title.text);
local num3=tonumber(ThingManagerMore.inputEquipAttributej3.m_title.text);
if num1 == nil or num1<0 then
return false;
end
local type1=QFWDlib.NpcSkillType[num1];
if num2==nil then
num2=0;
ThingManagerMore.inputEquipAttributej2.m_title.text="0";
end
if num3==nil then
ThingManagerMore.inputEquipAttributej3.m_title.text="0";
num3=0;
end
thing:AddEquiptSkillData(type1, num2,num3);
return true;
end
function ThingManagerMore:ThingRemoveEquipt(nums)
local num = tonumber(nums);
local thing = ThingManagerMore.thing;
local bool = thing.EquptData:Remove(ThingManagerMore.infos[num]);
if bool then
return true;
else
return false;
end
end
function ThingManagerMore:YesAttribute()
local num=1;
local infodata=ThingManagerMore.ChooseData;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
if ThingManagerMore.infoNewstr[num]=="nil" then
infodata.name=nil;
else
infodata.name=ThingManagerMore.infoNewstr[num];
end
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
if ThingManagerMore.infoNewstr[num]=="nil" then
infodata.modifier=nil;
else
infodata.modifier=ThingManagerMore.infoNewstr[num];
end
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.Type=tonumber(ThingManagerMore.infoNewstr[num]);
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.flag=tonumber(ThingManagerMore.infoNewstr[num]);
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.addv=tonumber(ThingManagerMore.infoNewstr[num]);
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.addp=tonumber(ThingManagerMore.infoNewstr[num]);
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.baddv=tonumber(ThingManagerMore.infoNewstr[num]);
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.baddp=tonumber(ThingManagerMore.infoNewstr[num]);
end

num=num+1;
if ThingManagerMore.infoOldstr[num]~=ThingManagerMore.infoNewstr[num] then
infodata.hide=tonumber(ThingManagerMore.infoNewstr[num]);
end
local length=#ThingManagerMore.infoOldstr;
local jcnum=1;
num=0;
for jcnum=length-4,length do
if ThingManagerMore.infoOldstr[jcnum]~=ThingManagerMore.infoNewstr[jcnum] then
if infodata.basefive~=nil then
infodata.basefive[num] = tonumber(ThingManagerMore.infoNewstr[jcnum]);
-- else
-- local list={0,0,0,0,0};
-- infodata.basefive=list;
-- print(#infodata.basefive)
-- infodata.basefive[num] = tonumber(ThingManagerMore.infoNewstr[jcnum]);
end
end
end
ThingManagerMore:ThingShowEquipt();
end
function ThingManagerMore:SetAttribute(num,value,types)
local tnum=tonumber(num);
if tnum==nil or tnum<1 then
tnum=1;
end
ThingManagerMore.infoNewstr[tnum]=value;
if ThingManagerMore:UpdateThingShowEquiptList(types) then
return true;
else
return false;
end

end

function ThingManagerMore:UpdateThingShowEquiptList(types,obj)
if obj==nil then
obj=ThingManagerMore.ThingAttributeListCOP;
ThingManagerMore.showTypes2=0;
end
local infoName={};
if types==nil or types==0 then
infoName=
{
"名字:name","词条:modifier","类型:Type","标志:flag",
"附加值V:addv","附加值P:addp","基础值V:baddv","基础值P:baddp",
"隐藏属性:hide",
"神识","根骨","魅力","悟性","机缘"
};
obj.m_title.text = "模块属性";
elseif types==1 then
infoName=
{
"附加值V:AddV","房间等级:RoomLevel","元素强度:ElementPower","元素类型:ElementKind",
"位置:Localtion","房间风水:RoomFengshui","房间种类:RoomKind"
};
obj.m_title.text = "风水属性";
elseif types==2 then
infoName=
{
"词条类型:Kind","n参数1:nParam1(整数型)","n参数2:nParam2(整数型)","f参数1:fParam1(浮点型)",
"f参数2:fParam2(浮点型)","s参数1:sParam1(字符串型)","s参数2:sParam2(字符串型)","词条描述:Desc(字符串型)",
"特殊标志:Flag(字符串型)"
};
obj.m_title.text = XT("秘宝词条属性");
--print("MOD版修改器:true")
end
obj.m_list:RemoveChildrenToPool();
local num = 1;
local jcnum=1;
for jcnum=1,#infoName do
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(infoName[num]),"");
self.ThingManager:AddChildToList(obj,"0"..tostring(num)," "..tostring(ThingManagerMore.infoNewstr[num]),"");
--print(infoName[num])
num = num + 1;
end
return true;
end
function ThingManagerMore:ThingShowEquipt(obj)
local thing=ThingManagerMore.thing;
if thing.EquptData==nil then
print(XT("MOD版修改器")..":No equipdata")
return false;
end
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
ThingManagerMore.showTypes=0;
end

ThingManagerMore.infos={};
local num=0;
local localKey=nil;
local localValue=nil;
local localKey,localValue=nil,nil;
obj.m_title.text = XT("装备模块");
obj.m_list:RemoveChildrenToPool();
for localKey,localValue  in pairs(thing.EquptData) do
if localValue~=nil then
num=num+1;
ThingManagerMore.infos[num]=localValue;
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(localValue.name),"");
end
end
if ThingManagerMore:ToChooseData(1) then
return true;
else
return false;
end
end
function ThingManagerMore:ToChooseData(nums)
num=tonumber(nums);
ThingManagerMore.ChooseData=ThingManagerMore.infos[num];
if ThingManagerMore.ChooseData~=nil then
ThingManagerMore.ShowLableThing.text = XT("当前模块").." "..tostring(ThingManagerMore.ChooseData.name);
ThingManagerMore:ThingShowEquiptList();
return true;
else
print(XT("MOD版修改器")..":ChooseData false")
return false
end
end
function ThingManagerMore:ThingShowEquiptList(obj)
if obj==nil then
obj=ThingManagerMore.ThingAttributeListCOP;
end
local infodata=ThingManagerMore.ChooseData;
local infoName=
{
"名字:name","词条:modifier","类型:Type","标志:flag",
"附加值V:addv","附加值P:addp","基础值V:baddv","基础值P:baddp",
"隐藏属性:hide",
"神识","根骨","魅力","悟性","机缘"
};
ThingManagerMore.info=
{
infodata.name,infodata.modifier,infodata.Type,infodata.flag,
infodata.addv,infodata.addp,infodata.baddv,infodata.baddp,
infodata.hide

};
local num=#infoName-4;
local jcnum=0;
if infodata.basefive~=nil then
for num=#infoName-4,#infoName do
ThingManagerMore.info[num]=infodata.basefive[jcnum];
jcnum=jcnum+1;
end
else
for num=#infoName-4,#infoName do
ThingManagerMore.info[num]=nil;
jcnum=jcnum+1;
end
end
obj.m_title.text = XT("模块属性");
obj.m_list:RemoveChildrenToPool();
num = 1;
jcnum=1;
ThingManagerMore.infoOldstr={};
ThingManagerMore.infoNewstr={};
for jcnum=1,#infoName do
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(infoName[num]),"");
self.ThingManager:AddChildToList(obj,"0"..tostring(num)," "..tostring(ThingManagerMore.info[num]),"");
ThingManagerMore.infoOldstr[jcnum]=tostring(ThingManagerMore.info[num]);
ThingManagerMore.infoNewstr[jcnum]=tostring(ThingManagerMore.info[num]);
num = num + 1;
end
end
function ThingManagerMore:ThingManagerMoreIn(thing)
--ThingManagerMore:OnInit();
ThingManagerMore.thing=thing;
ThingManagerMore.ShowLable.text = XT("当前选择的Thing")..": "..tostring(thing:GetName());
ThingManagerMore:SetTitle(thing:GetName());
ThingManagerMore:ThingShowEquipt();
end
function ThingManagerMore:AddInput(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1c",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
function ThingManagerMore:AddCheckBox(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1a",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
function ThingManagerMore:AddChildToList(tobj,name,value,icon)
local obj = tobj.m_list:AddItemFromPool("ui://0xrxw6g77xrwaf");
obj.name = name;
obj:SetSize(self.sx/10*4.1, 20, false);
-- obj.m_title:CreateDisplayObject();
obj.m_title.text = value;
if icon ~= nil then
obj.m_icon.icon = icon;
else
obj.m_icon.icon = "";
end
--obj.onClick:AddListener(MapSet.ListChildOnClick);
--btn.onClick.AddListener(OnBtnClick);
return obj;
end
function ThingManagerMore:AddCOP(name,x,y,types)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7m8j0ovnz",x,y);
obj.name = name;
obj.m_list.onClickItem:Add(ThingManagerMore.ListChildOnClick);
obj.m_title.text = XT("装备模块");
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
function ThingManagerMore:AddCOP2(name,x,y,types)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7m8j0ovnz",x,y);
obj.name = name;
obj.m_list.onClickItem:Add(ThingManagerMore.ListChildOnClick2);
obj.m_title.text = XT("模块属性");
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
function ThingManagerMore.ListChildOnClick(Eventss)
-- if Eventss==nil then
-- return
-- end
-- print(tostring(Eventss.data.name))
ThingManagerMore.TheClickBnt = tonumber(Eventss.data.name);
ThingManagerMore:SetSetting();

end
function ThingManagerMore:SetSetting2()
local obj=nil;
local types=ThingManagerMore.showTypes2;
if types==nil or types==0 then
obj=ThingManagerMore.inputEquipAttributeID;
elseif types==1 then
obj=ThingManagerMore.inputEquipAttributej14;
elseif types==2 then
obj=ThingManagerMore.inputEquipAttributej14;
elseif types==3 then
obj=ThingManagerMore.inputEquipAttributej26;
end
if types==nil or types==0 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
ThingManagerMore.inputEquipAttribute.m_title.text=tostring(ThingManagerMore.infoNewstr[ThingManagerMore.TheClickBnt]);
if ThingManagerMore.TheClickBnt==1 then
ThingManagerMore:AllCTName();
end
elseif types==1 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
ThingManagerMore.inputEquipAttributej15.m_title.text=tostring(ThingManagerMore.infoNewstr[ThingManagerMore.TheClickBnt]);
if ThingManagerMore.TheClickBnt==4 then
ThingManagerMore:AllRYS(0);
elseif ThingManagerMore.TheClickBnt==5 then
ThingManagerMore:AllRYS(1);
elseif ThingManagerMore.TheClickBnt==6 then
ThingManagerMore:AllRYS(2);
elseif ThingManagerMore.TheClickBnt==7 then
ThingManagerMore:AllRYS(3);
elseif ThingManagerMore.TheClickBnt==8 then

end
elseif types==2 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
--ThingManagerMore.inputEquipAttribute.m_title.text=tostring(ThingManagerMore.infoNewstr[ThingManagerMore.TheClickBnt]);
elseif types==3 then
if ThingManagerMore.TheClickBnt==1 then
ThingManagerMore:AllRYS(4);
end
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
ThingManagerMore.inputEquipAttributej27.m_title.text=tostring(ThingManagerMore.infoNewstr[ThingManagerMore.TheClickBnt]);

end
end

-- function ThingManagerMore:SetCTRFore()
-- local num= tonumber(ThingManagerMore.inputEquipAttributej16.m_title.text);
-- if num==nil or num<1 then
-- return false;
-- end
-- local str1=ThingManagerMore.inputEquipAttributej17.m_title.text;
-- local str2=ThingManagerMore.inputEquipAttributej18.m_title.text;
-- ThingManagerMore:SetCTR(num,str1,0);
-- ThingManagerMore:SetCTR(num,str2,1);
-- ThingManagerMore:UpdateShowAllCTR();
-- return true;
-- end
-- function ThingManagerMore:SetCTR(nums,value,types)
-- num=tonumber(nums);
-- if num==nil or value==nil then
-- return false;
-- end
-- if types==nil or types==0 then
-- ThingManagerMore.ModifiersListNewName[num]=value;
-- else
-- ThingManagerMore.ModifiersListNewScale[num]=value;
-- end
-- return true;
-- end
function ThingManagerMore:ShowAllCTR(obj)
local thing = ThingManagerMore.thing;
local FSData=thing.FengshuiItem;
if FSData == nil then
return false;
end
if obj==nil then
obj=ThingManagerMore.ThingAttributeListCOP;
ThingManagerMore.showTypes2=2;
end
local localKey=nil;
local localValue=nil;
local num=0;
obj.m_list:RemoveChildrenToPool();
local list={};
local list2={};
obj.m_title.text = XT("词条列表");
ThingManagerMore.ModifiersListKey={};
list=FSData.Modifiers;
list2=FSData.ModifierScale;
local ld1,ld2=XT("词条名:ModifierName"),XT("词条效果:ModifierScale");
for localKey,localValue in pairs(list) do
if localValue~=nil and list2[localKey]~=nil then
num=num+1;
self.ThingManager:AddChildToList(obj,"000"..tostring(num),tostring(num)..": "..tostring(ld1),"");
self.ThingManager:AddChildToList(obj,"00"..tostring(num)," "..tostring(localValue),"");
self.ThingManager:AddChildToList(obj,"0"..tostring(num),tostring(ld2),"");
self.ThingManager:AddChildToList(obj,tostring(num)," "..tostring(list2[localKey]),"");
ThingManagerMore.ModifiersListKey[num]=localKey;
end
end
return true;
end
-- function ThingManagerMore:UpdateShowAllCTR(obj)
-- if obj==nil then
-- obj=ThingManagerMore.ThingAttributeListCOP;
-- ThingManagerMore.showTypes=5;
-- end
-- local num=0;
-- local localKey,localValue=nil,nil;
-- obj.m_list:RemoveChildrenToPool();
-- for localKey,localValue in pairs(ThingManagerMore.ModifiersListNewName) do
-- num=num+1;
-- self.ThingManager:AddChildToList(obj,"000"..tostring(num),tostring(num)..": "..tostring("词条名:ModifierName"),"");
-- self.ThingManager:AddChildToList(obj,"00"..tostring(num)," "..tostring(localValue),"");
-- self.ThingManager:AddChildToList(obj,"0"..tostring(num),tostring("词条效果:ModifierScale"),"");
-- self.ThingManager:AddChildToList(obj,tostring(num)," "..tostring(ThingManagerMore.ModifiersListNewScale[localKey]),"");
-- end
-- end
function ThingManagerMore:AllCTName(obj)
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
ThingManagerMore.showTypes=6;
end
self.NpcManager.AttributesName={};
self.NpcManager.AttributesDisPName={};
local name=nil;
local name2=nil;
local name3=nil;
local num=0;
obj.m_list:RemoveChildrenToPool();
obj.m_title.text = XT("模块名字列表");
ThingManagerMore.CTdisplayName={};
local uselist=CS.XiaWorld.PropertyMgr.Instance.m_mapProperties;
for localKey, localValue in pairs(uselist) do
if localValue~=nil and localValue.Name~=nil then
num = num + 1;
name2 = tostring(localValue.Name);
name3 = tostring(localValue.DisplayName);
if name3 == nil and name3 == "nil" then
name=name2;
else
name=name3..":"..name2;
end
ThingManagerMore.CTdisplayName[num] = name2;
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..name,"");
end
end
end
function ThingManagerMore:AllRYS(types,obj)
if obj==nil then
obj=ThingManagerMore.ThingListCOP;
ThingManagerMore.showTypes=4;
end
local localKey=nil;
local localValue=nil;
local num=0;
obj.m_list:RemoveChildrenToPool();
local list={};
if types==nil or types==0 then
list=QFWDlib.ItemsElementTypes;
elseif types==1 then
list=QFWDlib.FengshuiItemLocal;
elseif types==2 then
list=QFWDlib.FengshuiRank;
elseif types==3 then
list=QFWDlib.RoomKind;
elseif types==4 then
list=QFWDlib.FabaoSpecialAbility;
ThingManagerMore.showTypes=8;
end
for localKey,localValue in pairs(list) do
if localValue~=nil then
num=num+1;
self.ThingManager:AddChildToList(obj,tostring(num),tostring(num)..": "..tostring(localValue),"");
end
end
end
function ThingManagerMore.ListChildOnClick2(Eventss)
-- if Eventss==nil then
-- return
-- end
-- print(tostring(Eventss.data.name))
ThingManagerMore.TheClickBnt = tonumber(Eventss.data.name);
ThingManagerMore:SetSetting2();

end
function ThingManagerMore:SetSetting()
local obj=nil;
local types=ThingManagerMore.showTypes;
--print(types)
if types==nil or types==0 then
obj=ThingManagerMore.inputEquip;
elseif types==1 then
obj=ThingManagerMore.inputEquipAttributej1;
elseif types==2 then
obj=ThingManagerMore.inputEquipAttributej5;
elseif types==3 then
obj=ThingManagerMore.inputEquipAttributej6;
elseif types==4 then
obj=ThingManagerMore.inputEquipAttributej15;
elseif types==5 then
obj=ThingManagerMore.inputEquipAttributej17;
elseif types==6 then
obj=ThingManagerMore.inputEquipAttribute;
elseif types==7 then
--obj=ThingManagerMore.inputEquipAttribute;
elseif types==8 then
obj=ThingManagerMore.inputEquipAttributej27;
end
if types==nil or types==0 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
ThingManagerMore:ToChooseData(ThingManagerMore.TheClickBnt);
elseif types==1 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
elseif types==2 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
-- local str1=tostring(ThingManagerMore.TheClickBnt);
-- local num1=string.find(str1," ");
-- if num1~=nil then
-- local str2=string.sub(str1,num1+1,-1);
-- print(str2)
-- if str2==nil or str2=="" then
-- obj.m_title.text="0";
-- else
-- obj.m_title.text=str2;
-- end
-- else
-- obj.m_title.text="0";
-- end
elseif types==3 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
elseif types==4 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
elseif types==5 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
elseif types==6 then
obj.m_title.text=tostring(ThingManagerMore.CTdisplayName[ThingManagerMore.TheClickBnt]);
ThingManagerMore.inputEquipAttributej4.m_title.text=tostring(ThingManagerMore.CTdisplayName[ThingManagerMore.TheClickBnt]);
elseif types==7 then
ThingManagerMore:ToChooseDataFBMB(ThingManagerMore.TheClickBnt);
elseif types==8 then
obj.m_title.text=tostring(ThingManagerMore.TheClickBnt);
ThingManagerMore.inputEquipAttributej19.m_title.text=tostring(ThingManagerMore.TheClickBnt);
end
--ThingManagerMore:ChooseThingNumAndGetAttribute(ThingManagerMore.TheClickBnt);
end
