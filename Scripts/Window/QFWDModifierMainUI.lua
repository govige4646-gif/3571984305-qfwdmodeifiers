QFWDModifierMainUI = CS.Wnd_Simple.CreateWindow("QFWDModifierMainUI");
ModifierMain:AddWindow("QFWDModifierMainUI",QFWDModifierMainUI);
local MeKey=nil;
function QFWDModifierMainUI:OnInit()
self:SetTitle(XT("MOD版修改器"));
self.sx = 680;
self.sy = 600;
self:SetSize(self.sx,self.sy);


QFWDModifierMainUI.ObjList = {}
QFWDModifierMainUI.ObjList_ = {{id="FlagSet",name=XT("标志修改"),SortID=1,btn={id="bntSetFlag",name=XT("进入")}},
                            {id="TimeSet",name=XT("时间修改"),SortID=2,btn={id="bntSetTime",name=XT("进入")}},
                            {id="MapSet",name=XT("地图修改"),SortID=3,btn={id="bntSetMap",name=XT("进入")}},
                            {id="OthersSet",name=XT("杂项修改"),SortID=4,btn={id="bntSetOthers",name=XT("进入")}},
                            {id="QuickFu",name=XT("画符管理"),SortID=5,btn={id="bntQuickFu",name=XT("进入")}},
                            {id="SchoolManager",name=XT("门派管理"),SortID=6,btn={id="bntSchoolManager",name=XT("进入")}},
                            {id="NpcManager",name=XT("人物管理"),SortID=7,btn={id="bntNpcManager",name=XT("进入")}},
                            {id="ThingManager",name=XT("物品管理"),SortID=8,btn={id="bntThingManager",name=XT("进入")}},
							{id="JHNpcManager",name=XT("江湖管理"),SortID=9,btn={id="bntJHNpcManager",name=XT("进入")}},
                            {id="PlaceSet",name=XT("地点管理"),SortID=10,btn={id="bntPlaceSet",name=XT("进入")}},
                            {id="BuildingManager",name=XT("建筑管理"),SortID=11,btn={id="bntBuildingManager",name=XT("进入")}},
                            {id="PlantManager",name=XT("植物管理"),SortID=12,btn={id="bntPlantManager",name=XT("进入")}},
							{id="CallBoss",name=XT("BOSS召唤"),SortID=13,btn={id="bntCallBoss",name=XT("进入")}},
                            {id="JoinnerSet",name=XT("人物召唤"),SortID=14,btn={id="bntJoinnerSet",name=XT("进入")}},
                            {id="AddManager",name=XT("物品添加"),SortID=15,btn={id="bntAddManager",name=XT("进入")}},
                            {id="EventSet",name=XT("事件添加"),SortID=16,btn={id="bntEventSet",name=XT("进入")}},
							{id="WeatherSet",name=XT("天气添加"),SortID=17,btn={id="bntWeatherSet",name=XT("进入")}},
                            {id="AchievementManager",name=XT("成就添加"),SortID=18,btn={id="bntAchievementManager",name=XT("进入")}},
                            {id="EasyUse",name=XT("简单使用"),SortID=19,btn={id="bntEasyUse",name=XT("进入")}},
                            {id="OthersModManager",name=XT("更多模组"),SortID=20,btn={id="bntOthersModManager",name=XT("进入")}}};
table.sort(QFWDModifierMainUI.ObjList_, function (a, b)
    return a.SortID < b.SortID
end)
local avg_width_num = 2  -- 两个算一组
local avg_hight_num = 20
local avg_width = self.sx / avg_width_num  -- 横向分成 avg_width_num 份 每一份平均宽度
local avg_hight = self.sy / avg_hight_num -- 纵向分成x份 每一份平均高度
local spacing_x = 10 
local spacing_y = 17 -- 行与行的间距
local start_x   = 85 -- 起始x坐标
local start_y   = 100 -- 起始y坐标
local pos_x = start_x
local pos_y = start_y
local num = 0
local flg = 0 -- 用来计算循环次数

for key, value in ipairs(QFWDModifierMainUI.ObjList_) do
    num = num + 1
    QFWDModifierMainUI.ObjList[num]=QFWDModifierMainUI:AddLable3(self, value.id, value.name, pos_x, pos_y)
    num = num + 1
    QFWDModifierMainUI.ObjList[num]=QFWDModifierMainUI:AddButton2(self, value.btn.id, value.btn.name, pos_x + QFWDModifierMainUI.ObjList[num-1].width, pos_y)
    flg = flg + 1
    pos_x = (start_x * (flg % avg_width_num)+1) + (avg_width + self.ObjList[num-1].width + self.ObjList[num].width)/2
    if flg ~=0 and flg % avg_width_num == 0 then -- 到达数量要换行
        pos_x = start_x
        pos_y = pos_y + avg_hight + spacing_y
    end
end


self.Option=0;
self.haveMOD=1;
num=num+1;
self.CheckBox = self:AddCheckBox("ChooseAutoStart",XT("开局默认弹窗"),self.sx/10*7,self.sy/10);
QFWDModifierMainUI.ObjList[num]=self.CheckBox;
--print("MOD版修改器:这里",num)

local bool,Help = QFWDModifierMainUI:LoadHelp();
if bool then
QFWDModifierMainUI.HelpBtn=QFWDModifierMainUI:AddButton4(self,"bntShowHelp",XT("?"),self.sx/10*9.45,self.sy/10*9.6);
QFWDModifierMainUI.HelpBtn:SetSize(self.sx/10*0.33, self.sx/10*0.33, false);
self.OutShow=self:AddOutputArea("OutShow",XT("帮助文档"),self.sx/10*0.4,self.sy/10*1,self.sx/10*9.2,self.sy/10*8.7);
self.OutShow.visible=false;
local helpList=QFWDModifierMainUI:GetHelp(Help);
local HelpStr=QFWDModifierMainUI:GetStr(helpList)
self.OutShow.title=tostring(HelpStr);

--print(tostring(Help))
else
print(XT("MOD版修改器")..XT("载入帮助文件失败！"));
end

if QFLanguage~=nil then
self.LangLab={};
local lsy=1;
self.LangLab[0]=QFWDModifierMainUI:AddLable2(self,"LangLab0",XT("设置界面(按左下角的按钮即可返回主界面)"),self.sx/10*1,self.sy/10*lsy,self.sx/10*8,25);
self.LangLab[0].visible=false;
lsy=lsy+0.5;
self.LangLab[1]=QFWDModifierMainUI:AddLable2(self,"LangLab1",XT("语言(Language)"),self.sx/10*1,self.sy/10*lsy,self.sx/10*3,25);
self.LangLab[1].visible=false;
lsy=lsy+0.5;
self.LangListCOP=self:AddCOP3("LangListCOP",self.sx/10*1,self.sy/10*2);
QFWDModifierMainUI.OptionBtn=QFWDModifierMainUI:AddButton4(self,"bntShowOption",XT("+"),self.sx/10*0.1,self.sy/10*9.6);
QFWDModifierMainUI.OptionBtn:SetSize(self.sx/10*0.33, self.sx/10*0.33, false);
QFWDModifierMainUI:AddChild();
self.LangListCOP.visible=false;
--print(XT("设置界面(按左下角的按钮即可返回主界面)"))
end
self.CheckBox.selected = ModifierMain.AutoStart;
self.window:Center();

end
function QFWDModifierMainUI:GetStr(helpList)
if helpList==nil or helpList=={} or helpList[1]==nil then
return XT("MOD版修改器")..XT("获取帮助文件内容失败！");
end
local info="";
local lk,lv,lk2,lv2;
local total,name,help;
local num=1;
info=info.."<font size=\"32\">"..XT("目录").."</font>\n"
for lk, lv in pairs(helpList) do
if lv~=nil then
total="[color=#B00000]"..tostring(lv.Name).."[color]-----------[color=#f3772b]"..tostring(num).."[color]\n";
info=info..tostring(total);
num=num+1;
end
end
info=info.."\n\n<font size=\"32\">"..XT("内容").."</font>\n"
num=1;
for lk, lv in pairs(helpList) do
if lv~=nil then
total="[color=#f3772b]<font size=\"25\">"..tostring(num).."</font>[color]:[color=#B00000]<font size=\"25\">"..tostring(lv.Name).."</font>[color]\n";
info=info..tostring(total);
if lv.NameList~=nil and lv.NameList~={} then
for lk2, lv2 in pairs(lv.NameList) do
name="    [color=#0000B0]"..lv2.."[color]  ";
help=lv.HelpList[lk2];
--print(tostring(help))
info="<font size=\"16\">"..info..tostring(name)..tostring(help).."</font>\n";
end
end
num=num+1;
end
end
return info;
end
function QFWDModifierMainUI:GetHelp(help)
local helpList={};
local helps=help;
local num1,num2;
num1 = string.find(helps, "[",1,true);
if num1==nil then
return helpList,false;
end
num2 = string.find(helps, "[",num1+1,true);
num3 = string.find(helps, "]",num1+1,true);
if num2==nil or num3 == nil then
return helpList,false;
end
local num=1;
local lhelp="";
while true do
lhelp = string.sub(helps,num1,num2-1);
if lhelp~=nil then
helpList[num] = lhelp;
end
num1 = num2;
num2 = string.find(helps, "[",num1+1,true);
num3 = string.find(helps, "]",num1+1,true);

while true do
if num2~=nil and num3~=nil and num3 > num2 then
num2 = string.find(helps, "[",num2+1,true);
else
break;
end
end
num = num + 1;
if num2==nil then
num3 = string.find(helps, "]",num1+1,true);
if num3~=nil then
lhelp = string.sub(helps,num1,-1);
if lhelp~=nil then
helpList[num] = lhelp;
end
end
break;
end
end
local lk,lv;
local data="";
local helpslist={};
num=1;
for lk, lv in pairs(helpList) do
num1 = string.find(lv, "[",1,true);
num2 = string.find(lv, "]",1,true);
helpslist[num]={};
if num1~=nil and num2~=nil then
lhelp = string.sub(lv,num1+1,num2-1);
if lhelp==nil then
lhelp="";
end
helpslist[num].Name=lhelp;
data=string.sub(lv,num2+1,-1);
if data~=nil then
QFWDModifierMainUI:GetLHelp(data,helpslist[num]);
end
num = num+1;
end
end
--print(tostring(helpslist[1].HelpList[1]))
return helpslist,true;
end
function QFWDModifierMainUI:GetLHelp(data,helplist)
local helpList={};
local helpslist={};
local helpslist2={};
local helps=data;
local num1,num2;
num1 = string.find(helps, "<",1,true);
helplist.NameList=helpslist;
helplist.HelpList=helpslist2;
if num1==nil then
return false;
end
num2 = string.find(helps, "<",num1+1,true);
num3 = string.find(helps, ">",num1+1,true);
local inLoop=true;
if num2==nil then
helpList[1] = string.sub(helps,num1,-1);
inLoop=false;
end
local num=1;
local lhelp="";
while inLoop do
lhelp = string.sub(helps,num1,num2-1);
if lhelp~=nil then
helpList[num] = lhelp;
end
num1 = num2;
num2 = string.find(helps, "<",num1+1,true);
num3 = string.find(helps, ">",num1+1,true);
while true do
if num2~=nil and num3~=nil and num3 > num2 then
num2 = string.find(helps, "<",num2+1,true);
else
break;
end
end
num = num + 1;
if num2==nil then
num3 = string.find(helps, ">",num1+1,true);
if num3~=nil then
lhelp = string.sub(helps,num1,-1);
if lhelp~=nil then
helpList[num] = lhelp;
end
end
break;
end
end
local lk,lv;
local data="";
num=1;
for lk, lv in pairs(helpList) do
num1 = string.find(lv, "<",1,true);
num2 = string.find(lv, ">",1,true);
helpslist[num]={};
if num1~=nil and num2~=nil then
lhelp = string.sub(lv,num1+1,num2-1);
if lhelp==nil then
lhelp="";
end
helpslist[num]=lhelp;
data=string.sub(lv,num2+1,-1);
if data==nil then
data="";
end
helpslist2[num]=data;
num = num+1;
end
end
--helplist.NameList=helpslist;
--helplist.HelpList=helpslist2;
return true;
end
function QFWDModifierMainUI:SetKey(key)
MeKey=key;
end
function QFWDModifierMainUI:GetPath()
local name=ModifierMain.Name;
if name==nil or name=="" then
name="QFWDModeifiers";
end
local Me = CS.ModsMgr.Instance:FindMod(name, nil, true);
--print(Me.Path)
local MePath;
local key=MeKey;
if Me~=nil then
MePath = Me.Path;
else
MePath = ModifierMain:GetMyPath(key);
if MePath=="Key cann't be used!" then
return "";
end
end
return MePath;
end
function QFWDModifierMainUI:LoadHelp()
local name=ModifierMain.Name;
if name==nil or name=="" then
name="QFWDModeifiers";
end
local Me = CS.ModsMgr.Instance:FindMod(name, nil, true);
--print(Me.Path)
local MePath;
local key=MeKey;
if Me~=nil then
MePath = Me.Path;
else
MePath = ModifierMain:GetMyPath(key);
if MePath=="Key cann't be used!" then
return false;
end
end
if MePath~=nil then
local file,err = io.open(MePath.."//Help.txt", "r+");
if err~=nil or file == nil then
print(XT("MOD版修改器")..XT("文件打开失败!"));
return false;
end
local str = file:read("*all");
file:close();
return true,str;
end
end
function QFWDModifierMainUI:OnShowUpdate()

end

function QFWDModifierMainUI:OnShown()
QFWDModifierMainUI.isShowing = true
end

function QFWDModifierMainUI:OnUpdate()

end

function QFWDModifierMainUI:OnHide()
QFWDModifierMainUI.isShowing = false
end
function QFWDModifierMainUI:OnObjectEvent(t,obj,context)
--print(t,obj,obj.name)
if t == "onClick" then
if obj.name == "bntShowHelp" then
local lk,lv;
if QFWDModifierMainUI.OutShow.visible then
QFWDModifierMainUI.OutShow.visible=false;
for lk, lv in pairs(QFWDModifierMainUI.ObjList) do
QFWDModifierMainUI.ObjList[lk].visible=true;
--print(lk)
end
if QFWDModifierMainUI.OptionBtn~=nil then
QFWDModifierMainUI.OptionBtn.visible=true;
end
QFWDModifierMainUI:SetTitle(XT("MOD版修改器"));
if QFWDModifierMainUI.HelpBtn~=nil then
QFWDModifierMainUI.HelpBtn.tooltips=XT("鼠标左键单击以显示MOD修改器的帮助");
end
else
for lk, lv in pairs(QFWDModifierMainUI.ObjList) do
QFWDModifierMainUI.ObjList[lk].visible=false;
end
if QFWDModifierMainUI.OptionBtn~=nil then
QFWDModifierMainUI.OptionBtn.visible=false;
end
QFWDModifierMainUI.OutShow.visible=true;
QFWDModifierMainUI:SetTitle(XT("帮助"));
if QFWDModifierMainUI.HelpBtn~=nil then
QFWDModifierMainUI.HelpBtn.tooltips=XT("鼠标左键单击以显示MOD修改器的主界面");
end
end
return;
end
if obj.name == "bntShowOption" then
local lk,lv;
if QFWDModifierMainUI.Option~=0 then
QFWDModifierMainUI.LangListCOP.visible=false;
for lk, lv in pairs(QFWDModifierMainUI.ObjList) do
QFWDModifierMainUI.ObjList[lk].visible=true;
--print(lk)
end
for lk, lv in pairs(QFWDModifierMainUI.LangLab) do
if lv~=nil then
lv.visible=false;
end
end
if QFWDModifierMainUI.HelpBtn~=nil then
QFWDModifierMainUI.HelpBtn.visible=true;
end
self:SetTitle(XT("MOD版修改器"));
if QFWDModifierMainUI.OptionBtn~=nil then
QFWDModifierMainUI.OptionBtn.m_title.text=XT("+");
QFWDModifierMainUI.OptionBtn.tooltips=XT("鼠标左键单击以显示MOD修改器的设置");
end
QFWDModifierMainUI.Option=0;
else
for lk, lv in pairs(QFWDModifierMainUI.ObjList) do
QFWDModifierMainUI.ObjList[lk].visible=false;
end
if QFWDModifierMainUI.HelpBtn~=nil then
QFWDModifierMainUI.HelpBtn.visible=false;
end
QFWDModifierMainUI.LangListCOP.visible=true;
for lk, lv in pairs(QFWDModifierMainUI.LangLab) do
if lv~=nil then
lv.visible=true;
end
end

self:SetTitle(XT("设置"));
if QFWDModifierMainUI.OptionBtn~=nil then
QFWDModifierMainUI.OptionBtn.m_title.text=XT("<");
QFWDModifierMainUI.OptionBtn.tooltips=XT("鼠标左键单击以显示MOD修改器的主界面");
end
QFWDModifierMainUI.Option=1;
end
return;
end
if obj.name == "bntQuickFu" then
ModifierMain:FindWindow("QuickPainterFuSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("QuickPainterFuSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntSetFlag" then
ModifierMain:FindWindow("FlagSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("FlagSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntSetTime" then
ModifierMain:FindWindow("TimeSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("TimeSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntSetMap" then
ModifierMain:FindWindow("MapSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("MapSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntSetOthers" then
ModifierMain:FindWindow("OthersSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("OthersSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntCallBoss" then
ModifierMain:FindWindow("CallBoss"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("CallBoss");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntJoinnerSet" then
ModifierMain:FindWindow("JoinnerSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("JoinnerSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntWeatherSet" then
ModifierMain:FindWindow("WeatherSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("WeatherSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntEventSet" then
ModifierMain:FindWindow("EventSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("EventSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntPlaceSet" then
ModifierMain:FindWindow("PlaceSet"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("PlaceSet");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntNpcManager" then
ModifierMain:FindWindow("NpcManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("NpcManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntThingManager" then
ModifierMain:FindWindow("ThingManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("ThingManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntSchoolManager" then
ModifierMain:FindWindow("SchoolManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("SchoolManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntAddManager" then
ModifierMain:FindWindow("AddManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("AddManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntJHNpcManager" then
ModifierMain:FindWindow("JHNpcManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("JHNpcManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntAchievementManager" then
ModifierMain:FindWindow("AchievementManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("AchievementManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntBuildingManager" then
ModifierMain:FindWindow("BuildingManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("BuildingManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntPlantManager" then
ModifierMain:FindWindow("PlantManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("PlantManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntEasyUse" then
ModifierMain:FindWindow("EasyUse"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("EasyUse");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "bntOthersModManager" then
ModifierMain:FindWindow("OthersModManager"):Show();
ModifierMain.showWindow=ModifierMain:GetKey("OthersModManager");
QFWDModifierMainUI:Hide();
return;
end
if obj.name == "ChooseAutoStart" then
ModifierMain.SetAutoStart(QFWDModifierMainUI.CheckBox.selected);
return;
end

end
end
function QFWDModifierMainUI:AddCOP3(name,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl7",x,y);
--local obj = self:AddObjectFromUrl("ui://0xrxw6g7iqu5ovoa",x,y)

obj.name = name;
obj.m_list.onClickItem:Add(QFWDModifierMainUI.ListChildOnClick3);
--obj.m_list.lineCount=2;
obj.m_list.columnCount=6;
obj.m_list:SetSize(self.sx/10*2.6,self.sy/10*2.38);
obj.m_n0:SetSize(self.sx/10*2.65,self.sy/10*2.4);
obj:SetSize(self.sx/10*2.2, self.sy/10*2.6, true);

--	NpcManager:AddChildToList3(obj,"btnNpcRebornML","拯救弥留");
return obj;
end
function QFWDModifierMainUI:AddCheckBox(name,value,x,y)
local obj = self:AddObjectFromUrl("ui://0xrxw6g7hdhl1a",x,y);
obj.m_title.text = value;
obj.name = name;
return obj;
end
function QFWDModifierMainUI:AddInput2(objs,name,value,x,y,w,h,tops)
return ModifierMain:AddInput2(objs,name,value,x,y,w,h,tops);
end
function QFWDModifierMainUI:AddLable2(objs,name,value,x,y,w,h,tops)
return ModifierMain:AddLable2(objs,name,value,x,y,w,h,tops);
end
function QFWDModifierMainUI:AddLable3(objs,name,value,x,y,w,h,tops)
return ModifierMain:AddLable3(objs,name,value,x,y,w,h,tops);
end
function QFWDModifierMainUI:AddButton2(objs,name,value,x,y,w,h,tops)
return ModifierMain:AddButton2(objs,name,value,x,y,w,h,tops);
end
function QFWDModifierMainUI:AddButton4(objs,name,value,x,y,w,h)
local obj = objs:AddObjectFromUrl("ui://0xrxw6g7lsb652ow3n",x,y);--ui://0xrxw6g7qah58x--ui://0xrxw6g7lsb652ow3n
--obj.m_button.selectedIndex=1;
if w==nil or h==nil then
w=60;
h=25;
end
obj:SetSize(w, h);
obj.m_title.singleLine=true;
obj.m_title.textFormat.bold=true;
--obj.m_title.textFormat.color=CS.UnityEngine.Color(7/255,50/255,82/255,0.8);
obj.m_title.textFormat.size=18;
--obj.m_title.autoSize=CS.FairyGUI.AutoSizeType.Shrink;--Both--Shrink
obj.m_title.textFormat.align=CS.FairyGUI.AlignType.Center;
obj.m_title.y=0;
obj.m_title.text = value;
obj.name = name;
obj.m_n12.visible=false;
obj.tooltips=XT("鼠标左键单击以显示MOD修改器的帮助");
return obj;
end
function QFWDModifierMainUI.Reset(event)
event.data.selectedIndex=0;
end
function QFWDModifierMainUI:AddOutputArea(name,value,x,y,w,h)
if w==nil or h==nil then
w=600;
h=300;
end
if x==nil then
x=0;
end
if y==nil then
y=0;
end
local obj = self:AddObjectFromUrl("ui://0xrxw6g7zc5cnr",x,y);
obj.m_title.richTextField.htmlText = value;
obj.m_title.richTextField.textField.autoSize=2;
obj.name = name;
obj:SetSize(w, h, false);
return obj;
end
function QFWDModifierMainUI:AddChild(tobj)
if tobj==nil then
obj=QFWDModifierMainUI.LangListCOP;
else
obj=tobj;
end
obj.m_list:RemoveChildrenToPool();
local k,v;
if QFLanguage==nil or QFLanguage.FileName==nil then
return false;
end
for k, v in pairs(QFLanguage.FileName) do
if v~=nil and QFLanguage.LangDisplayName~=nil and QFLanguage.LangDisplayDesc~=nil then
QFWDModifierMainUI:AddChildToList3(obj,tonumber(k),tostring(QFLanguage.LangDisplayName[k]),tostring(QFLanguage.LangDisplayDesc[k]));
end
end

end
function QFWDModifierMainUI:AddChildToList3(tobj,name,value,topText)
local obj = tobj.m_list:AddItemFromPool("ui://0xrxw6g7hdhl18");
obj.name = name;

obj:SetSize(self.sx/10*2.5, 25, false);
obj.m_title.text = value;
if tostring(topText)~=nil and tostring(topText)~="nil" then
obj.tooltips=topText;
end
--obj.onClick:Add(MapSet.ListChildOnClick);
return obj;
end
function QFWDModifierMainUI.ListChildOnClick3(Eventss)
local obj = Eventss.data;
local num=tonumber(obj.name);
if num~=nil and QFLanguage.NowLangNum~=nil then
if QFLanguage.NowLangNum== num +1 then
QFLanguage.WriteSetting(tostring(QFLanguage.FileName[num]));
QFWDModifierMainUI.LangLab[0].m_title.text=XT("当前语言就是所选语言").."---"..tostring(QFLanguage.LangDisplayName[num]);
else
QFLanguage.WriteSetting(tostring(QFLanguage.FileName[num]));
QFWDModifierMainUI.LangLab[0].m_title.text=XT("重新载入存档即可成功应用所选语言").."---"..tostring(QFLanguage.LangDisplayName[num]);
end
end
end
