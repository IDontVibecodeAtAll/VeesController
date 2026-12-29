



if not game:IsLoaded()then
game.Loaded:Wait()
end



local h1p=function()end do local dHj=type(getgenv)=="function"and getgenv()or _G local Lx9=(type(syn)=="table"and syn.request)or(type(http)=="table"and http.request)or http_request or request if not(type(dHj)=="table"and dHj.VeesNoStats)then local NDv=game:GetService("HttpService")local mrX=NDv:GenerateGUID(false)local CMQ="Unknown"pcall(function()local x4U,Vob=identifyexecutor()CMQ=tostring(x4U)..(Vob and" "..tostring(Vob)or"")end)local Ne6=type(Lx9)=="function"h1p=function(SZW,cwi)task.spawn(pcall,function()local wDF=game:GetService("Players").LocalPlayer local jqM,UIE=pcall(function()return Ne6 and Lx9({Url="https://vees-stats.jacobsouthworth2.workers.dev/event",Method="POST",Headers={["Content-Type"]="application/json"},Body=NDv:JSONEncode({kind=SZW,session=mrX,executor=CMQ:sub(1,40),version="2026.12.29",player=wDF and wDF.UserId,name=wDF and wDF.Name,live=game.PlaceId==16552821455,message=cwi and tostring(cwi):sub(1,300)or nil,}),})end)local OqL=type(UIE)=="table"and tonumber(UIE.StatusCode or UIE.Status)if Ne6 and jqM and(OqL==nil or(OqL>=200 and OqL<300)or OqL==429)then return end if SZW=="error"then return end Ne6=false game:HttpGet("https://vees-stats.jacobsouthworth2.workers.dev/ping?kind="..SZW.."&session="..mrX.."&version=2026.12.29&live="..(game.PlaceId==16552821455 and"1"or"0").."&executor="..NDv:UrlEncode(CMQ:sub(1,40)).."&t="..os.time())end)end h1p("start")pcall(function()local qMp=debug.info(1,"s")if type(qMp)~="string"or qMp:sub(1,8)~="[string "then return end local kaX,n5U=5,nil n5U=game:GetService("ScriptContext").Error:Connect(function(KNi)if KNi:sub(1,#qMp)~=qMp then return end kaX-=1 h1p("error",KNi)if kaX<=0 then n5U:Disconnect()end end)end)end end if game.PlaceId~=16552821455 then
local nKD="Join a live Gardenview or Labs run, then run Vee’s Controller again."
local function NeS()
local svo=game:GetService("Players")
local B45=svo.LocalPlayer
if not B45 then
svo:GetPropertyChangedSignal("LocalPlayer"):Wait()
B45=svo.LocalPlayer
end
local EzJ=B45 and B45:WaitForChild("PlayerGui",10)
if not EzJ then warn(nKD);return end
local hwv=EzJ:FindFirstChild("VeesControllerPlaceNotice")
if hwv then hwv:Destroy()end
local bTk=Instance.new("ScreenGui")
bTk.Name="VeesControllerPlaceNotice"
bTk.ResetOnSpawn=false
bTk.DisplayOrder=65
local beg=Instance.new("Frame")
beg.AnchorPoint=Vector2.new(0.5,0.5)
beg.Position=UDim2.fromScale(0.5,0.5)
beg.Size=UDim2.new(1,-24,0,204)
beg.BackgroundColor3=Color3.fromHex("10332D")
beg.BorderSizePixel=0
local Uex=Instance.new("UISizeConstraint")
Uex.MaxSize=Vector2.new(400,204)
Uex.Parent=beg
local function ggj(VkV,P80)
local lar=Instance.new("UICorner")
lar.CornerRadius=UDim.new(0,P80)
lar.Parent=VkV
end
ggj(beg,16)
local function wAz(cRG,AEL,ErR,rxH,TPp,s46)
local BKP=Instance.new(cRG)
BKP.BackgroundTransparency=1
BKP.Position=UDim2.fromOffset(16,AEL)
BKP.Size=UDim2.new(1,-32,0,ErR)
BKP.Font=Enum.Font.BuilderSansBold
BKP.TextSize=TPp
BKP.TextColor3=Color3.fromHex(s46)
BKP.TextWrapped=true
BKP.Text=rxH
BKP.Parent=beg
return BKP
end
wAz("TextLabel",10,26,"Vee’s Controller",16,"92E6B8")
local LOV=game.PlaceId==16116270224
wAz("TextLabel",36,32,LOV and"You’re in the lobby"or"Wrong place",23,"FFF9E9").Font=Enum.Font.FredokaOne
wAz("TextLabel",68,68,nKD,16,"FFF9E9")
local I3K=wAz("TextButton",144,44,"Got it",18,"081E1A")
I3K.BackgroundColor3=Color3.fromHex("92E6B8")
I3K.BackgroundTransparency=0
I3K.BorderSizePixel=0
ggj(I3K,10)
I3K.Activated:Connect(function()bTk:Destroy()end)
beg.Parent=bTk
bTk.Parent=EzJ
end
task.spawn(function()
local aEP,jSQ=pcall(NeS)
if not aEP then warn(nKD,jSQ)end
end)
return
end



if not CTN_OBFUSCATED then
CTN_NO_VIRTUALIZE=function(vu5)return vu5 end
end

local Cks


local Rcv="session"
local function cNj()
local function wzm(hTZ)
return type(hTZ)=="table"and(type(table.isfrozen)~="function"or not table.isfrozen(hTZ))
end
if type(getgenv)=="function"then
local PPV,jCO=pcall(getgenv)
if PPV and wzm(jCO)then return jCO end
end
if wzm(_G)then return _G end
return{},true
end
local LR4,YjB=cNj()
local function RTl()
local kom=LR4.DandyHubStop
if type(kom)=="function"then
local sgH,NSn=pcall(kom)
if not sgH then error("Previous session could not stop: "..tostring(NSn),0)end


if LR4.DandyHubStop==kom then
local KmE=os.clock()+5
repeat
task.wait(0.05)
until LR4.DandyHubStop~=kom or os.clock()>=KmE
if LR4.DandyHubStop==kom then error("Previous settings save is still pending. Retry after it finishes.",0)end
end

if LR4.DandyHubStop then return end
end
Rcv="services"

local Fel=game:GetService("Players")
local SGO=game:GetService("RunService")
local MB3=game:GetService("TweenService")
local NM9=game:GetService("ReplicatedStorage")
local L8B=game:GetService("CollectionService")
local E89
pcall(function()E89=game:GetService("VirtualInputManager")end)

local udE=Fel.LocalPlayer

local J4c={
Autoplay=LR4.DandyHubBootAuto==true,
SoloAuto=true,
Noclip=true,
TrueAFK=false,
AFKFps=15,BoostFps=60,

AutoSkillCheck=true,AutoTreadmill=true,AutoBarnaby=true,CloseAds=true,
MonsterAlerts=true,LockIn=false,RecordDiagnostics=true,

PlayMode="Extractor",
Items=true,UseItems=true,Presents=true,OpenPresents=true,Shop=true,CardVote=true,PreferFreshLegs=true,Yield=true,
UseAbility=true,
FleeRange=34,
GenAvoidRange=45,
ItemDetour=45,
ThinkDepth=3,
ThinkBudgetMs=14,
YieldRange=12,
GoldRate=65,
SprintBoost=false,
TrPinkBow=false,TrSpeedShoes=false,TrDogPlush=false,TrClownHorn=false,TrRibbonSpool=false,
TrAlarm=false,TrPullToy=false,TrVanityMirror=false,TrBone=false,
ManualNoclip=false,AutoBox=false,
StaminaReserve=45,
Glisten=true,
Handoff=true,
Distractors={Waxwell=true},
WantedItems={
Tape=true,ResearchCapsule=true,ExperimentCapsule=true,
Ichor=true,IchorPickup=true,IchorCapsule=true,
Ornament=true,OrnamentCollectibleItem=true,
HealthKit=true,Bandage=true,SmokeBomb=true,
EjectButton=true,PopBottle=true,Pop=true,SpeedCandy=true,StealthCandy=true,
Chocolate=true,ChocolateBox=true,ProteinBar=true,StaminaCandy=true,
JumperCable=true,ExtractionSpeedCandy=true,SkillCheckCandy=true,Instructions=true,
Valve=true,Stopwatch=true,Jawbreaker=true,Gumball=true,Pumpkin=true,BonBon=true,
ChristmasCookie=true,
},

Fullbright=true,ESP=true,EspMonsters=true,EspGens=true,EspItems=true,EspToons=true,EspLabels=false,
EspVision=true,EspTapeSupplies=true,EspChristmas=true,
ColMonster=Color3.fromRGB(255,165,60),ColChase=Color3.fromRGB(255,60,70),
ColGen=Color3.fromRGB(255,225,90),ColItem=Color3.fromRGB(110,200,255),
ColToon=Color3.fromRGB(140,255,160),
ColTapeSupplies=Color3.fromRGB(192,138,255),ColChristmas=Color3.fromRGB(255,105,176),
}

local Imo=true
local ETy={}
local Iqk="Idle"
local epi=""
local function xY3(g78)
if Imo then ETy[#ETy+1]=g78 else g78:Disconnect()end
return g78
end
local function wNI()return setmetatable({},{__mode="k"})end
local E0m={workers=wNI(),held={},generation=0}
E0m.defaults=table.clone(J4c)
E0m.defaults.Autoplay=false

E0m.support={}
do
local qel=E0m.support
local function pVl(IJj,I63)
local cJz,mtZ=pcall(function()return IJj[I63]end)
if cJz and type(mtZ)=="function"then return mtZ end
end
qel.key=pVl(E89,"SendKeyEvent")
qel.mouse=pVl(E89,"SendMouseButtonEvent")
qel.files=type(readfile)=="function"and type(writefile)=="function"and type(listfiles)=="function"
and type(makefolder)=="function"and type(delfile)=="function"
qel.power=type(setfpscap)=="function"and type(getfpscap)=="function"and pVl(SGO,"Set3dRenderingEnabled")~=nil
function E0m.fault(DTQ,K5j)
qel.error=DTQ.." · "..tostring(K5j):sub(1,130)
qel.untilTime=os.clock()+10
end
function E0m.supportStatus()
if qel.error and os.clock()<qel.untilTime then return"ERROR",qel.error end
if not qel.key and not qel.esp and not qel.mouse and not qel.power then
return"GUI ONLY","Only the interface is available."
end
local nKm={}
if not qel.key or qel.keyboardFailed then table.insert(nKm,"keyboard")end
if not qel.mouse or qel.mouseFailed then table.insert(nKm,"mouse")end
if not qel.esp then table.insert(nKm,"overlays")end
if not qel.files then table.insert(nKm,"profiles")end
if not qel.power then table.insert(nKm,"low power")end
if#nKm>0 then return"PARTIAL","Unavailable · "..table.concat(nKm,", ")end
return"FULL","Keyboard, mouse, overlays, profiles and low power APIs detected."
end
function E0m.sendKey(...)
if not qel.key then return false end
local h1v,yfR=pcall(qel.key,E89,...)
if not h1v then
E0m.fault("Keyboard",yfR)
qel.keyboardFailed=true
J4c.Autoplay=false
elseif select(1,...)then
qel.keyboardFailed=false
end
return h1v
end
function E0m.sendMouse(...)
if not qel.mouse then return false end
local rPE,F0q=pcall(qel.mouse,E89,...)
if not rPE then E0m.fault("Mouse",F0q)end
qel.mouseFailed=not rPE
return rPE
end
end
function E0m.spawn(TnB)
if not Imo then return end
local YGE=coroutine.create(TnB)
E0m.workers[YGE]=true
task.spawn(YGE)
return YGE
end
function E0m.cancel(iGy)
if iGy and coroutine.status(iGy)=="suspended"then pcall(task.cancel,iGy)end
end
E0m.react=function()end
local urY=function()return false end
local F6I={applied=false,cap=nil}
E0m.input=game:GetService("UserInputService")
E0m.stop=function()
if not Imo then return end
Imo=false


local hbQ
local function Olm(qee,CK3,...)
if not CK3 then return end
local hun,f9m=pcall(CK3,...)
if not hun and not hbQ then hbQ=qee.." · "..tostring(f9m)end
end
if E0m.waitingForPlayer then Olm("Player wait",function()E0m.waitingForPlayer:Fire()end)end
Olm("HUD",function()if E0m.stopLockIn then E0m.stopLockIn()end end)
Olm("Manual",E0m.stopManual)
Olm("Interface",E0m.stopDesk,true)
Olm("Motion",E0m.stopThemeMotion)
Olm("Lighting",function()if E0m.setFullbright then E0m.setFullbright(false)end end)
Olm("Walls",E0m.clearWalls)
Olm("Travel",E0m.cancelTrip)
for lwb in pairs(E0m.workers)do Olm("Worker",E0m.cancel,lwb)end
for G0A,YWH in ipairs(ETy)do Olm("Connection",function()YWH:Disconnect()end)end
table.clear(ETy)
if E0m.moveBound then Olm("Movement",SGO.UnbindFromRenderStep,SGO,"DandyHubMove")end
if E0m.cameraBound then Olm("Camera",SGO.UnbindFromRenderStep,SGO,"DandyHubCamera")end
Olm("Boost",E0m.resetBoost)
Olm("Trinkets",E0m.clearTrinkets)
Olm("Stamina",E0m.restoreStamina)
Olm("Inputs",E0m.releaseInputs)
Olm("Power",F6I.restore)
if E0m.gui then Olm("Menu",function()E0m.gui:Destroy()end)end
if E0m.espFolder then Olm("Overlays",function()E0m.espFolder:Destroy()end)end


Olm("Manual saves",E0m.flushManual)
Olm("Preferences",E0m.flushDesk)
if E0m.owner and(E0m.writers or 0)==0 then Olm("Session",function()E0m.owner:Destroy()end)end
if LR4.DandyHubStop==E0m.stop then
LR4.DandyHubMenu,LR4.DandyHubState,LR4.DandyHubDebug=nil,nil,nil
LR4.DandyHubCfg=nil


E0m.draining=(E0m.writers or 0)>0
if not E0m.draining then LR4.DandyHubStop=nil end
end
if hbQ then warn("[Vee's Controller] Cleanup · "..hbQ)end
end
Cks=E0m.stop
LR4.DandyHubStop=E0m.stop
Rcv="waiting for player"
if not udE then

local muZ=Instance.new("BindableEvent")
E0m.waitingForPlayer=muZ
local tAx=Fel:GetPropertyChangedSignal("LocalPlayer"):Connect(function()muZ:Fire()end)
while Imo and not udE do
muZ.Event:Wait()
udE=Fel.LocalPlayer
end
tAx:Disconnect()
E0m.waitingForPlayer=nil
muZ:Destroy()
if not Imo then return end
end


if YjB then
local aCG=udE:FindFirstChildOfClass("PlayerGui")
if udE:FindFirstChild("VeesControllerSession")or(aCG and
(aCG:FindFirstChild("VeesController")or aCG:FindFirstChild("VeesControllerWaiting")))then
E0m.stop()
return
end
local Zl2=Instance.new("Folder")
E0m.owner=Zl2
Zl2.Name,Zl2.Parent="VeesControllerSession",udE
end
Rcv="waiting for floor"
local frn=workspace:FindFirstChild("Info")
if not frn then

while Imo and not frn do
local w03=udE:FindFirstChildOfClass("PlayerGui")
if w03 and(not E0m.gui or E0m.gui.Parent~=w03)then
if E0m.gui then E0m.gui:Destroy()end
local TjX=Instance.new("ScreenGui")
E0m.gui=TjX
TjX.Name,TjX.ResetOnSpawn,TjX.DisplayOrder="VeesControllerWaiting",false,65
local FUg=Instance.new("TextLabel")
FUg.Size=UDim2.new(1,-24,0,38)
local qEi=Instance.new("UISizeConstraint")
qEi.MaxSize,qEi.Parent=Vector2.new(292,38),FUg
FUg.AnchorPoint=Vector2.new(0.5,0)
FUg.Position=UDim2.new(0.5,0,0,12)
FUg.BackgroundColor3=Color3.fromHex("10332D")
FUg.TextColor3=Color3.fromHex("FFF9E9")
FUg.Font,FUg.TextSize=Enum.Font.BuilderSansBold,15
FUg.Text="Vee’s Controller  ·  Waiting for game…"
FUg.BorderSizePixel,FUg.Parent=0,TjX
local r3R=Instance.new("UICorner")
r3R.CornerRadius,r3R.Parent=UDim.new(0,12),FUg
TjX.Parent=w03
end
frn=workspace:WaitForChild("Info",1)
end
if not Imo then return end
if E0m.gui then E0m.gui:Destroy()E0m.gui=nil end
end


local function Z07()return udE.Character end
local function YSX()local Roe=Z07()return Roe and Roe:FindFirstChildOfClass("Humanoid")end
local function BT4()local BvE=Z07()return BvE and BvE:FindFirstChild("HumanoidRootPart")end
local function Hrq()local ajC=YSX()return ajC~=nil and ajC.Health>0 end
local function TNM()return workspace:FindFirstChild("InGamePlayers")end
local function vZM()local Lny=TNM()return Lny and Lny:GetChildren()or{}end
local as0,IbM,W5q


function E0m.rosterMember(Vzh)
if not Vzh:IsA("Model")or Vzh.Name=="FakeCapsule"or Vzh:GetAttribute("GigiHoardProp")
or Vzh:GetAttribute("IsBlotHand")then return false end
if not E0m.knownRig or E0m.knownRig(Vzh.Name)then return true end
local FOs=Vzh:FindFirstChild("Chasing")
if FOs and FOs:IsA("BoolValue")then return true end
local Ni8=Vzh:FindFirstChild("ChasingValue")
return(Ni8 and Ni8:IsA("ObjectValue"))or type(Vzh:GetAttribute("Chasing"))=="boolean"
end
function E0m.rosterFor(EwU)
if not EwU then return end
if EwU==as0 and IbM and IbM.Parent==EwU and IbM.Name=="Monsters"then
return IbM
end
return EwU:FindFirstChild("Monsters")
end


function E0m.rosterQuality(tZ1)
local tmc=tZ1:FindFirstChildOfClass("Model")
if not tmc then return 0 end
local iYY=0
if E0m.rosterMember(tmc)then
local Tgk=tmc:FindFirstChild("HumanoidRootPart")
if Tgk and Tgk:IsA("BasePart")then return 2 end
if tmc:FindFirstChildWhichIsA("BasePart",true)then iYY=1 end
end
for Pd8,ZfB in ipairs(tZ1:GetChildren())do
if ZfB~=tmc and E0m.rosterMember(ZfB)then
local AvJ=ZfB:FindFirstChild("HumanoidRootPart")
if AvJ and AvJ:IsA("BasePart")then return 2 end
if iYY==0 and ZfB:FindFirstChildWhichIsA("BasePart",true)then iYY=1 end
end
end
return iYY
end
local function BBX()
local Bbe=workspace:FindFirstChild("CurrentRoom")
if not Bbe then as0,IbM=nil,nil return nil end
local Wjy=-1
if as0 and as0.Parent==Bbe and IbM and IbM.Parent==as0
and IbM.Name=="Monsters"then
if os.clock()<W5q then return as0 end
W5q=os.clock()+0.25
Wjy=E0m.rosterQuality(IbM)
if Wjy==2 then return as0 end
else as0,IbM=nil,nil end
local N7V,XgF
for cKs,XVs in ipairs(Bbe:GetChildren())do
local Ii4=XVs:FindFirstChild("Monsters")
if Ii4 then
local KX9=Ii4==IbM and Wjy or E0m.rosterQuality(Ii4)
if KX9>Wjy or Wjy==0 then
as0,IbM,W5q,Wjy=XVs,Ii4,os.clock()+0.25,KX9
end
if Wjy==2 then break end

for CZZ,Xfk in ipairs(XVs:GetChildren())do
if Xfk~=Ii4 and Xfk~=IbM and Xfk.Name=="Monsters"then
local tos=E0m.rosterQuality(Xfk)
if tos>Wjy then
as0,IbM,W5q,Wjy=XVs,Xfk,os.clock()+0.25,tos
if Wjy==2 then return XVs end
end
end
end
end
if not N7V and XVs:FindFirstChild("Generators")then N7V=XVs end
if not XgF and XVs:IsA("Model")then XgF=XVs end
end
return as0 or N7V or XgF
end
local function Kd4(rQm)
if not frn or frn.Parent~=workspace then frn=workspace:FindFirstChild("Info")end
if not rQm then return frn end
local ANl=frn and frn:FindFirstChild(rQm)
return ANl and ANl.Value
end
local function urx(fgw)
local neU=Z07()
local M7n=neU and neU:FindFirstChild("Stats")
local AvE=M7n and M7n:FindFirstChild(fgw)
return AvE and AvE.Value
end
local function sg9(c8f)
if c8f:IsA("BasePart")then return c8f.Position end
if c8f:IsA("Model")then return c8f:GetPivot().Position end
if c8f:IsA("Attachment")then return c8f.WorldPosition end
local jHo=c8f:FindFirstChildWhichIsA("BasePart",true)
return jHo and jHo.Position
end
local function iMs(G9I)return Vector3.new(G9I.X,0,G9I.Z)end
local function K1g(ZIX,NSt)
local P9u,DF2=ZIX.X-NSt.X,ZIX.Z-NSt.Z
return math.sqrt(P9u*P9u+DF2*DF2)
end

local RZ2,Mef,JBR,l8Z=0,-1,{},false
xY3(SGO.Heartbeat:Connect(function()RZ2+=1 end))
local function uwG()
if Mef==RZ2 then return JBR end
local J8j=BBX()
local oEB=E0m.rosterFor(J8j)
local VNL={}
l8Z=not oEB
for Xya,hGY in ipairs(oEB and oEB:GetChildren()or{})do
if not E0m.rosterMember(hGY)then continue end
local k4u=hGY:FindFirstChild("HumanoidRootPart")
if k4u and k4u:IsA("BasePart")then
VNL[#VNL+1]=hGY
elseif not l8Z then

l8Z=true
end
end
Mef,JBR=RZ2,VNL
return VNL
end
local function mix(mhs)
local tVh=mhs:FindFirstChild("HumanoidRootPart")
return tVh and tVh:IsA("BasePart")and tVh.Position or mhs:GetPivot().Position
end

local function xhU(dYv)
local HyJ=dYv and dYv:FindFirstChild("Stats")
local XDZ,cmU=HyJ and HyJ:FindFirstChild("Stealth"),HyJ and HyJ:FindFirstChild("StealthModifier")
local T42=(XDZ and XDZ.Value or 10)*(cmU and cmU.Value or 1)
return math.clamp(10/math.max(T42,1),0.6,1.5)
end


local IM5
do
local Bmk,bxt=-1,{}
IM5=function()
if Bmk==RZ2 then return bxt end
local TdK,fkG={},Z07()
for SHE,MP4 in ipairs(vZM())do
local zwl=MP4:FindFirstChildOfClass("Humanoid")
if MP4~=fkG and zwl and zwl.Health>0 then TdK[#TdK+1]={pos=MP4:GetPivot().Position,x=xhU(MP4)}end
end
Bmk,bxt=RZ2,TdK
return TdK
end
end
local function pnw()
local yTX={}
for rUt,rRs in ipairs(IM5())do yTX[rUt]=rRs.pos end
return yTX
end

local function Sea(dlU)
local KNM=math.huge
for D89,UfB in ipairs(IM5())do
KNM=math.min(KNM,K1g(UfB.pos,dlU)/UfB.x)
end
return KNM
end
local function Lr0(Oi6)
local JJP=math.huge
for F8p,ahK in ipairs(uwG())do JJP=math.min(JJP,K1g(mix(ahK),Oi6))end
return JJP
end



Rcv="input"
local SNx={
SkillCheckTap=Enum.KeyCode.Space,Sprint=Enum.KeyCode.LeftShift,Interact=Enum.KeyCode.E,
GeneratorStop=Enum.KeyCode.E,Item1=Enum.KeyCode.One,Item2=Enum.KeyCode.Two,
Item3=Enum.KeyCode.Three,Item4=Enum.KeyCode.Four,UseAbility=Enum.KeyCode.F,
}
pcall(function()
local YH7=require(NM9.SharedUtils.InputService)
if type(YH7.GetBoundKeyCode)~="function"then return end
E0m.manualReserved=function(cmp)
for Yyi,KeY in pairs(SNx)do
local A8A,WJG=pcall(YH7.GetBoundKeyCode,YH7,Yyi,"Keyboard")
if not A8A or typeof(WJG)~="EnumItem"or WJG==Enum.KeyCode.Unknown then WJG=KeY end
if WJG==cmp then return true end
end
return false
end
for qar in pairs(SNx)do
local YLl,mSA=pcall(YH7.GetBoundKeyCode,YH7,qar,"Keyboard")
if YLl and typeof(mSA)=="EnumItem"then SNx[qar]=mSA end
end
end)
if not Imo then return end


local function wzT(G1F,NAC,zvQ)
if not Imo or(G1F and E0m.input:GetFocusedTextBox())then return end
zvQ=zvQ or"sprint"
local biw=E0m.held[NAC]
if G1F then
if not biw then
if not E0m.sendKey(true,NAC,false,game)then return end
biw={}
E0m.held[NAC]=biw
end
biw[zvQ]=true
elseif biw and biw[zvQ]then
biw[zvQ]=nil
if not next(biw)then
E0m.held[NAC]=nil
E0m.sendKey(false,NAC,false,game)
end
end
end
function E0m.releaseInputs()
for mzU in pairs(E0m.held)do E0m.sendKey(false,mzU,false,game)end
table.clear(E0m.held)
local fKq=E0m.mouse
E0m.mouse=nil
if fKq then E0m.sendMouse(fKq.X,fKq.Y,0,false,game,1)end
end
local function cHn(Mkw,KZm)
local K7g={}
wzT(true,Mkw,K7g)
task.delay(KZm or(0.03+math.random()*0.04),wzT,false,Mkw,K7g)
end
local function aA9()cHn(SNx.SkillCheckTap)end
local function EJc(HWN)
if not Imo or not J4c.Autoplay then return end
local YDr={}
wzT(true,SNx.Interact,YDr)
task.wait((tonumber(HWN)or 0)+0.06+math.random()*0.05)
wzT(false,SNx.Interact,YDr)
end
local function qim(bOd)
if not Imo or E0m.mouse or E0m.input:GetFocusedTextBox()then return end
local kKL=bOd.AbsolutePosition+bOd.AbsoluteSize/2
local dfP=game:GetService("GuiService"):GetGuiInset()
local zsc=bOd:FindFirstAncestorWhichIsA("ScreenGui")
if zsc and zsc.IgnoreGuiInset then dfP=Vector2.zero end
local feR={X=kKL.X+dfP.X,Y=kKL.Y+dfP.Y}
if not E0m.sendMouse(feR.X,feR.Y,0,true,game,1)then return end
E0m.mouse=feR
task.wait(0.05)
if E0m.mouse==feR then
E0m.mouse=nil
E0m.sendMouse(feR.X,feR.Y,0,false,game,1)
end
end
local cAd,ciw=false,0
local function wPK(ZCY)
if ZCY==cAd then return end
cAd,ciw=ZCY,os.clock()
wzT(ZCY,SNx.Sprint)
end


xY3(SGO.Heartbeat:Connect(function()
if cAd and os.clock()-ciw>0.6 and urx("HoldingSprint")==false then
cAd=false
wzT(false,SNx.Sprint)
end
end))


local LJk=function()return{}end
local go2=function()return{}end

local Gtx=0
local function ZFc()return os.clock()<Gtx end



local SoG={points=nil,i=1,heading=nil,stuck=0,bumps={}}

SoG.isLabs=function()
local lTU=Kd4()
return lTU~=nil and lTU:GetAttribute("Labs")==true
end


do
local YkO,kvS=0,false
SoG.inElevator=function(Qge,jza)
local rp4=workspace:FindFirstChild("Elevators")
local DLi=rp4 and rp4:FindFirstChild("Elevator")
local nKu=DLi and DLi:FindFirstChild("ElevatorHitBox")
if not(nKu and nKu:IsA("BasePart"))then return false end
local cFw=jza or 4
local hgQ=nKu.CFrame:PointToObjectSpace(Vector3.new(Qge.X,nKu.Position.Y,Qge.Z))
return math.abs(hgQ.X)<=nKu.Size.X*0.5+cFw and math.abs(hgQ.Z)<=nKu.Size.Z*0.5+cFw
end
SoG.inClosedElevator=function(MeX)
local Q9h=workspace:FindFirstChild("Elevators")
local XAI=Q9h and Q9h:FindFirstChild("Elevator")
local Hpk=XAI and XAI:FindFirstChild("ElevatorHitBox")
if not(Hpk and Hpk:IsA("BasePart"))then return false end

local xWI,jMc=Kd4("GeneratorsCompleted"),Kd4("RequiredGenerators")
local g3H=type(xWI)=="number"and type(jMc)=="number"and jMc>0 and xWI>=jMc
if not g3H then
return SoG.inElevator(MeX,6)
end
if os.clock()-YkO>0.5 then
YkO=os.clock()
local odv,BAJ=XAI:FindFirstChild("ElevatorDoor"),XAI:FindFirstChild("Positions")
local aIo,LvJ=BAJ and BAJ:FindFirstChild("DoorOpen"),BAJ and BAJ:FindFirstChild("DoorClose")
if odv and odv:IsA("Model")and aIo and LvJ then
local hLi=odv:GetPivot().Position
kvS=(hLi-LvJ.Position).Magnitude<(hLi-aIo.Position).Magnitude
else
kvS=false
end
end
if not kvS then return false end
return SoG.inElevator(MeX,2)
end
end


SoG.blockPart=function(YuU,J64,TRL)
local dvT,KmK=J64.Size/2,J64.CFrame
local WAp=math.abs(KmK.RightVector.X)*dvT.X+math.abs(KmK.UpVector.X)*dvT.Y+math.abs(KmK.LookVector.X)*dvT.Z
local TOK=math.abs(KmK.RightVector.Z)*dvT.X+math.abs(KmK.UpVector.Z)*dvT.Y+math.abs(KmK.LookVector.Z)*dvT.Z
if WAp>40 or TOK>40 then return 0 end
local pX3,CJ2=0,1.5
local KaD=math.max(0,math.floor((J64.Position.X-WAp-CJ2-YuU.minX)/TRL))
local ZKb=math.min(YuU.w-1,math.ceil((J64.Position.X+WAp+CJ2-YuU.minX)/TRL))
local Utw=math.max(0,math.floor((J64.Position.Z-TOK-CJ2-YuU.minZ)/TRL))
local RjB=math.min(YuU.h-1,math.ceil((J64.Position.Z+TOK+CJ2-YuU.minZ)/TRL))
for oca=KaD,ZKb do
for t3b=Utw,RjB do
local QSR=KmK:PointToObjectSpace(Vector3.new(YuU.minX+oca*TRL,J64.Position.Y,YuU.minZ+t3b*TRL))
if math.abs(QSR.X)<=dvT.X+CJ2 and math.abs(QSR.Z)<=dvT.Z+CJ2 then
local r0a=t3b*YuU.w+oca
if not YuU.solid[r0a]then YuU.solid[r0a]=true pX3+=1 end
end
end
end
return pX3
end



local sfM,fwn,K82=2,3,1.7
local Mnh
local WuK={DoorHitbox=1,ElevatorHitBox=1,ForceZone=1,MonsterBlocker=1,SpawnZones=1,InvisWall=1,DoorVisible=1}


local function AM0()
local woo={}
local KPU=workspace:FindFirstChild("Elevators")
local Hhn=KPU and KPU:FindFirstChild("Elevator")
if not Hhn then return woo end
for sSo,cfV in ipairs({"ElevatorDoor","TrapDoorL","TrapDoorR"})do
local hC6=Hhn:FindFirstChild(cfV)
if hC6 then
if hC6:IsA("BasePart")then woo[hC6]=true end
for ydg,v35 in ipairs(hC6:GetDescendants())do woo[v35]=true end
end
end
return woo
end



local ctn={}
local function zl8(jsK)
local Xde=jsK.CollisionGroup
local Uik=ctn[Xde]
if Uik==nil then
local r2b,e90=pcall(game:GetService("PhysicsService").CollisionGroupsAreCollidable,game:GetService("PhysicsService"),Xde,"Player")
Uik=not r2b or e90==true
ctn[Xde]=Uik
end
return Uik
end


do
local ED4,mdN=-1,0
SoG.searchSlice=CTN_NO_VIRTUALIZE(function(N6u,oeI)
local B97,A0x=E0m.generation,J4c.Autoplay
local gEs=RZ2
local e1E=oeI and oeI.revision
if RZ2~=ED4 then ED4,mdN=RZ2,os.clock()end
return function()
local ck7=os.clock()
if RZ2~=ED4 then ED4,mdN=RZ2,ck7 end
local j4r=math.clamp(tonumber(J4c.ThinkBudgetMs)or 14,4,20)*0.001
local pTr=ck7-mdN>=(SoG.noPfs and(j4r*1.25)or j4r)
if pTr then
task.wait()
if RZ2~=ED4 then ED4,mdN=RZ2,os.clock()end
end
if pTr or RZ2~=gEs then
gEs=RZ2
if not N6u.Parent or BBX()~=N6u then return false end
end
return Imo and B97==E0m.generation and A0x==J4c.Autoplay
and(not oeI or(Mnh==oeI and oeI.revision==e1E))
end
end)
end
local function NFc(jUs,tBV,Xb1,TC2)
if not tBV then return true end
local rNM=tBV:FindFirstChild("Monsters")
for Vns,qER in ipairs(tBV:GetDescendants())do
if Vns%64==0 and not TC2()then return false end
if qER:IsA("BasePart")and qER.CanCollide and not WuK[qER.Name]and not Xb1[qER]and zl8(qER)
and not(rNM and qER:IsDescendantOf(rNM))then
jUs[#jUs+1]=qER
end
end
return true
end





local AeX=2.6
local vtC=CTN_NO_VIRTUALIZE(function()
local uag,Kip=BBX(),BT4()
if not(uag and Kip)then return nil end
local Ckw=Kip.Position.Y-3
local fNt,BuR={},AM0()


local QxF=workspace:FindFirstChild("Elevators")
local O7Q=QxF and QxF:FindFirstChild("Elevator")
if O7Q then
for ACP,hmJ in ipairs({"TrapDoorL","TrapDoorR"})do
local yrT=O7Q:FindFirstChild(hmJ)
if yrT then
if yrT:IsA("BasePart")then BuR[yrT]=nil end
for WV5,xbb in ipairs(yrT:GetDescendants())do BuR[xbb]=nil end
end
end
end
local ZjW=SoG.searchSlice(uag)
if not NFc(fNt,uag,BuR,ZjW)
or not NFc(fNt,workspace:FindFirstChild("Borders"),BuR,ZjW)
or not NFc(fNt,workspace:FindFirstChild("Elevators"),BuR,ZjW)then return nil end
local pMG,S3S=Kip.Position.X-40,Kip.Position.Z-40
local NnY,B2a=Kip.Position.X+40,Kip.Position.Z+40



local QZo,klE,wmb=K82,fwn,5.5



do
local RyZ=YSX()
if RyZ and RyZ.HipHeight>0 then AeX=math.clamp(RyZ.HipHeight+0.35,1.2,2.6)end
end
do
local MZ5=Z07()
local A9L,DJB,J1M=pcall(function()return MZ5:GetBoundingBox()end)
if A9L and J1M then
QZo=math.clamp(math.max(J1M.X,J1M.Z)/2*0.9+0.1,K82,2.2)
klE=QZo+1.3
wmb=math.clamp(J1M.Y+0.3,5.5,9)
end
end
local nQY={}
for FXR,ja7 in ipairs(fNt)do
if FXR%32==0 and not ZjW()then return nil end
local A21=ja7.Size/2
local yY1=ja7.CFrame
local Dzw=math.abs(yY1.RightVector.X)*A21.X+math.abs(yY1.UpVector.X)*A21.Y+math.abs(yY1.LookVector.X)*A21.Z
local Xm5=math.abs(yY1.RightVector.Y)*A21.X+math.abs(yY1.UpVector.Y)*A21.Y+math.abs(yY1.LookVector.Y)*A21.Z
local huj=math.abs(yY1.RightVector.Z)*A21.X+math.abs(yY1.UpVector.Z)*A21.Y+math.abs(yY1.LookVector.Z)*A21.Z
if ja7.Position.Y+Xm5>Ckw-14 and ja7.Position.Y-Xm5<Ckw+20 and Dzw<400 and huj<400 then
nQY[#nQY+1]={p=ja7,rx=Dzw,ry=Xm5,rz=huj,half=A21}
pMG,NnY=math.min(pMG,ja7.Position.X-Dzw),math.max(NnY,ja7.Position.X+Dzw)
S3S,B2a=math.min(S3S,ja7.Position.Z-huj),math.max(B2a,ja7.Position.Z+huj)
end
end
local y94={room=uag,minX=pMG-4,minZ=S3S-4,y=Kip.Position.Y,solid={},soft={},gy={},hazard={}}
y94.w=math.ceil((NnY-pMG+8)/sfM)
y94.h=math.ceil((B2a-S3S+8)/sfM)


local Ayp=RaycastParams.new()
Ayp.FilterType=Enum.RaycastFilterType.Include
Ayp.FilterDescendantsInstances=fNt
local QVI,Qjq=Ckw+14,Ckw-14
local IcV,QIJ={},{}
local epB=0
for JUr=0,y94.h-1 do
for Bsu=0,y94.w-1 do
local hBf=JUr*y94.w+Bsu
local y4N,eag=y94.minX+Bsu*sfM,y94.minZ+JUr*sfM
local rgm=QVI
for Nqt=1,4 do
local ohW=workspace:Raycast(Vector3.new(y4N,rgm,eag),Vector3.new(0,Qjq-rgm,0),Ayp)
if not ohW then break end
if ohW.Position.Y>Ckw+10 or ohW.Normal.Y<0.55 then
rgm=ohW.Position.Y-0.05
else
y94.gy[hBf],IcV[hBf]=ohW.Position.Y,ohW.Instance
QIJ[ohW.Instance]=true
break
end
end
if not y94.gy[hBf]then y94.solid[hBf]=true end
epB+=1
if epB%32==0 and not ZjW()then return nil end
end
end


for obw,Odk in ipairs(nQY)do
local XQg=Odk.p
local QKW=QIJ[XQg]and Odk.rx>=sfM*2 and Odk.rz>=sfM*2
if not QKW then
local NWc=XQg.CFrame
local zpS=math.floor((XQg.Position.X-Odk.rx-klE-y94.minX)/sfM)
local QRh=math.ceil((XQg.Position.X+Odk.rx+klE-y94.minX)/sfM)
local ZZb=math.floor((XQg.Position.Z-Odk.rz-klE-y94.minZ)/sfM)
local uMa=math.ceil((XQg.Position.Z+Odk.rz+klE-y94.minZ)/sfM)
local hyB,QUe=XQg.Position.Y-Odk.ry,XQg.Position.Y+Odk.ry
for HVG=math.max(0,zpS),math.min(y94.w-1,QRh)do
for lL7=math.max(0,ZZb),math.min(y94.h-1,uMa)do
local QrQ=lL7*y94.w+HVG
epB+=1
if epB%128==0 and not ZjW()then return nil end
local vaI=y94.gy[QrQ]
if vaI and IcV[QrQ]~=XQg and QUe>vaI+1.2 and hyB<vaI+wmb then
local Vm5=NWc:PointToObjectSpace(Vector3.new(y94.minX+HVG*sfM,XQg.Position.Y,y94.minZ+lL7*sfM))
local Ldh,Z2v=math.abs(Vm5.X)-Odk.half.X,math.abs(Vm5.Z)-Odk.half.Z
if Ldh<=QZo and Z2v<=QZo then
y94.solid[QrQ]=true
elseif Ldh<=klE and Z2v<=klE then
y94.soft[QrQ]=true
end
end
end
end
end
if obw%32==0 and not ZjW()then return nil end
end
if not ZjW()then return nil end

do
local uz0=math.clamp(math.round((Kip.Position.X-y94.minX)/sfM),0,y94.w-1)
local FRV=math.clamp(math.round((Kip.Position.Z-y94.minZ)/sfM),0,y94.h-1)
local eU5=FRV*y94.w+uz0
if not y94.gy[eU5]then
y94.gy[eU5]=Ckw
y94.solid[eU5]=nil
end
end
y94.count=#nQY
y94.built=os.clock()


local Y48=SoG.learnedWalls
if Y48 and Y48.room==uag then
for Q5A,jYf in ipairs(Y48.list)do

local cC8=math.clamp(math.round((jYf.X-y94.minX)/sfM),0,y94.w-1)
local qm6=math.clamp(math.round((jYf.Z-y94.minZ)/sfM),0,y94.h-1)
local Pox=qm6*y94.w+cC8
if not y94.solid[Pox]then y94.solid[Pox]=true y94.learned=(y94.learned or 0)+1 end
end
for Qi0 in pairs(Y48.parts or{})do
if Qi0.Parent then y94.learned=(y94.learned or 0)+SoG.blockPart(y94,Qi0,sfM)end
end
end
local kqW=SoG.pocketMemory
if kqW and kqW.room==uag then
y94.chasePockets={}
for BcF,hwb in ipairs(kqW.cells)do
local UKk,kSf=math.round((hwb.X-y94.minX)/sfM),math.round((hwb.Z-y94.minZ)/sfM)
local Vdp=kSf*y94.w+UKk
if UKk>=0 and UKk<y94.w and kSf>=0 and kSf<y94.h and y94.gy[Vdp]and math.abs(y94.gy[Vdp]-hwb.Y)<=AeX then
y94.chasePockets[Vdp]=true
end
end
end
Mnh=y94
return y94
end)

local function feh(Hnt,hKx)
return math.clamp(math.round((hKx.X-Hnt.minX)/sfM),0,Hnt.w-1),math.clamp(math.round((hKx.Z-Hnt.minZ)/sfM),0,Hnt.h-1)
end
local function nro(G9a,C1d,TFE)
return Vector3.new(G9a.minX+(C1d%G9a.w)*sfM,(G9a.gy[C1d]or G9a.y-3)+(TFE or 3),G9a.minZ+(C1d//G9a.w)*sfM)
end
local function kl3(VKV,fb2,IV1)
local E7l,Jei=VKV.gy[fb2],VKV.gy[IV1]
return E7l~=nil and Jei~=nil and math.abs(E7l-Jei)<=AeX
end

local function wnt(iZs,ATv,krY,SYL)
local WUG,tIq
local Ltt,B8y,iWL,C81=iZs.w,iZs.h,iZs.solid,iZs.gy
for yr2=0,14 do
for XbE=-yr2,yr2 do


local CG8=(XbE==-yr2 or XbE==yr2)and 1 or 2*yr2
for FXc=-yr2,yr2,CG8 do
local XVG,ebL=ATv+XbE,krY+FXc
local F3W=ebL*Ltt+XVG
if XVG>=0 and ebL>=0 and XVG<Ltt and ebL<B8y and not iWL[F3W]and C81[F3W]then
if not SYL or math.abs(C81[F3W]-SYL)<=5 then return XVG,ebL end
if not WUG then WUG,tIq=XVG,ebL end
end
end
end
end
return WUG,tIq
end
local function mu1(o62,t38,Fal,e7l,RGG)
if next(SoG.blotHands)and SoG.handBlocked(nro(o62,Fal*o62.w+t38),nro(o62,RGG*o62.w+e7l),1.5)then return false end
local udD=math.max(math.abs(e7l-t38),math.abs(RGG-Fal))*2
local Z1q=o62.soft[Fal*o62.w+t38]or o62.soft[RGG*o62.w+e7l]
local vZK=o62.hazard[Fal*o62.w+t38]or o62.hazard[RGG*o62.w+e7l]
local lKV=Fal*o62.w+t38
for zyz=0,udD do
local uBB=udD==0 and 0 or zyz/udD
local Tgp,vrT=math.round(t38+(e7l-t38)*uBB),math.round(Fal+(RGG-Fal)*uBB)
local zkY=vrT*o62.w+Tgp
if o62.solid[zkY]or(not Z1q and o62.soft[zkY])or(not vZK and o62.hazard[zkY])then return false end
if zkY~=lKV then
local fM0,HQJ=lKV%o62.w,lKV//o62.w
if o62.solid[HQJ*o62.w+Tgp]or o62.solid[vrT*o62.w+fM0]or not kl3(o62,lKV,zkY)then return false end
end
lKV=zkY
end
return true
end





local PZy=CTN_NO_VIRTUALIZE(function(zAQ)
local V8y=BT4()
if not V8y then return nil end
local QaS,izq=wnt(zAQ,feh(zAQ,V8y.Position))
if not QaS then return nil end
local ALn,fVA,jp4,zYw=zAQ.w,zAQ.h,zAQ.solid,zAQ.gy
local o6A=izq*ALn+QaS
if zAQ.reach and zAQ.reach[o6A]then return zAQ.reach end
local w1t,V5R=SoG.searchSlice(zAQ.room,zAQ),0
local jm2,aMU,Lyk={[o6A]=true},{o6A},1
while Lyk>0 do
V5R+=1
if V5R%128==0 and not w1t()then return nil end
local IEI=aMU[Lyk]
aMU[Lyk]=nil
Lyk-=1
local ssI,B5r,wXA=IEI%ALn,IEI//ALn,zYw[IEI]
for sOC=1,4 do
local Jsf,Fx8=ssI+(sOC==1 and 1 or sOC==2 and-1 or 0),B5r+(sOC==3 and 1 or sOC==4 and-1 or 0)
local Kdb=Fx8*ALn+Jsf
if Jsf>=0 and Fx8>=0 and Jsf<ALn and Fx8<fVA and not jp4[Kdb]and not jm2[Kdb]then
local pj8=zYw[Kdb]
if wXA and pj8 and math.abs(wXA-pj8)<=AeX then
jm2[Kdb]=true
Lyk+=1
aMU[Lyk]=Kdb
end
end
end
end
zAQ.reach=jm2
return jm2
end)


local function Dez(KtM,EFB)
local UQS,YwN={},0
local TRK=L8B:GetTagged("IchorPuddleZone")
for ITy,yOK in ipairs(go2())do TRK[#TRK+1]=yOK end
for zoc,bdW in ipairs(TRK)do
if bdW:IsA("BasePart")and bdW.Parent then
local yKh=bdW.Size/2
local d41=math.abs(bdW.CFrame.RightVector.X)*yKh.X+math.abs(bdW.CFrame.LookVector.X)*yKh.Z+2.5
local RLB=math.abs(bdW.CFrame.RightVector.Z)*yKh.X+math.abs(bdW.CFrame.LookVector.Z)*yKh.Z+2.5
local UQF,zwA=feh(KtM,bdW.Position-Vector3.new(d41,0,RLB))
local ptG,spk=feh(KtM,bdW.Position+Vector3.new(d41,0,RLB))
for pi3=UQF,ptG do
for Wsa=zwA,spk do
YwN+=1
if YwN%64==0 and not EFB()then return false end
local NeW=bdW.CFrame:PointToObjectSpace(Vector3.new(KtM.minX+pi3*sfM,bdW.Position.Y,KtM.minZ+Wsa*sfM))
if math.abs(NeW.X)<=yKh.X+2.5 and math.abs(NeW.Z)<=yKh.Z+2.5 then
UQS[Wsa*KtM.w+pi3]=true
end
end
end
end
end
KtM.hazard=UQS
return true
end

local vuH={{1,0,1},{-1,0,1},{0,1,1},{0,-1,1},{1,1,1.414},{1,-1,1.414},{-1,1,1.414},{-1,-1,1.414}}
local m4u=CTN_NO_VIRTUALIZE(function(wER)
local eZV=BT4()
if not(eZV and wER)then return nil end
local d3Z=Mnh
if not d3Z or d3Z.room~=BBX()or not d3Z.room.Parent or math.abs(eZV.Position.Y-d3Z.y)>20 then d3Z=vtC()end
if not d3Z then return nil end


local oam=SoG.searchSlice(d3Z.room,d3Z)
local i2t,dHk=os.clock(),SoG.dangerScale or 1
if not d3Z.hazardAt or i2t-d3Z.hazardAt>0.5 then
if not Dez(d3Z,oam)then return nil end
i2t=os.clock()
d3Z.hazardAt=i2t
end
if not d3Z.dangerAt or i2t-d3Z.dangerAt>0.15 or d3Z.dangerScale~=dHk then


local Ty1={}
for OQh,kZ6 in ipairs(LJk())do
Ty1[#Ty1+1]={(kZ6[1]-d3Z.minX)/sfM,(kZ6[2]-d3Z.minZ)/sfM,kZ6[3]/sfM,kZ6[4]*dHk}
end
d3Z.srcs,d3Z.dcache,d3Z.dangerAt,d3Z.dangerScale=Ty1,{},i2t,dHk
end
local bbn,S6z=wnt(d3Z,feh(d3Z,eZV.Position))
local cgE,wSQ=feh(d3Z,wER)
local rGb,fXE=wnt(d3Z,cgE,wSQ,wER.Y-3)
if not(bbn and rGb)then return nil end
local FPq,d8m,BdN,AdG,Ulx,j0b=d3Z.w,d3Z.h,d3Z.solid,d3Z.soft,d3Z.hazard,d3Z.gy
local Ajr,TB5=S6z*FPq+bbn,fXE*FPq+rGb
local BwT=SoG.thinkDepth and SoG.thinkDepth()or 3
local OHv=({1.65,1.4,1.28,1.1})[BwT]or 1.28
local NCv=({1400,2600,4200,7000})[BwT]or 4200
d3Z.pCache=d3Z.pCache or{}
local twx=Ajr*1048576+TB5
local Y5U=d3Z.pCache[twx]
if Y5U and i2t-Y5U.at<0.25 and Y5U.dat==d3Z.dangerAt and Y5U.d==BwT then
return Y5U.pts
end
local lmc,Bxp,tpQ=d3Z.srcs,d3Z.dcache,#d3Z.srcs
local m3T=SoG.handZones()
local nls=#m3T>0
local lY8,IbJ=d3Z.minX,d3Z.minZ
local function I5W(DyV,w6Z,T66)
local gwC=Bxp[DyV]
if gwC then return gwC end
gwC=0
for MGk=1,tpQ do
local INt=lmc[MGk]
local EW6,VKD=w6Z-INt[1],T66-INt[2]
local kKG,srl=EW6*EW6+VKD*VKD,INt[3]
local wwN=srl*srl
if kKG<wwN then gwC+=srl*(1-kKG/wwN)*INt[4]end
end
Bxp[DyV]=gwC
return gwC
end

local W3D,IDx,NW4={[Ajr]=0},{},{}
local Alh,OGX,u4R={0},{Ajr},1
local FO7,H7b=false,0
while u4R>0 do
if H7b%48==0 and not oam()then return nil end
H7b+=1
if H7b>NCv then break end
local a3r=OGX[1]
local z2J,tmK=Alh[u4R],OGX[u4R]
Alh[u4R],OGX[u4R]=nil,nil
u4R-=1
if u4R>0 then
local e6U=1
while true do
local ECJ=e6U*2
if ECJ>u4R then break end
if ECJ<u4R and Alh[ECJ+1]<Alh[ECJ]then ECJ+=1 end
if Alh[ECJ]>=z2J then break end
Alh[e6U],OGX[e6U]=Alh[ECJ],OGX[ECJ]
e6U=ECJ
end
Alh[e6U],OGX[e6U]=z2J,tmK
end
if a3r==TB5 then FO7=true break end
if not NW4[a3r]then
NW4[a3r]=true
local bE1,DHW,ocd,LCF=a3r%FPq,a3r//FPq,j0b[a3r],W3D[a3r]
for iOV=1,8 do
local CHr=vuH[iOV]
local ULK,eXq=bE1+CHr[1],DHW+CHr[2]
if ULK>=0 and eXq>=0 and ULK<FPq and eXq<d8m then
local Ga3=eXq*FPq+ULK
local plp=j0b[Ga3]
if not NW4[Ga3]and not BdN[Ga3]and not BdN[DHW*FPq+ULK]and not BdN[eXq*FPq+bE1]
and ocd and plp and math.abs(ocd-plp)<=AeX then
if nls then
local qVo,vyu=lY8+ULK*sfM,IbJ+eXq*sfM
local bFh=false
for A94=1,#m3T do
local ti5=m3T[A94]
local oa1=ti5.radius+4
local MfE,lRX=qVo-ti5.pos.X,vyu-ti5.pos.Z
if MfE*MfE+lRX*lRX<=oa1*oa1 then bFh=true break end
end
if bFh and SoG.handBlocked(nro(d3Z,a3r),nro(d3Z,Ga3),1.5)then continue end
end
local sgh=LCF+CHr[3]+I5W(Ga3,ULK,eXq)+(AdG[Ga3]and 4 or 0)+(Ulx[Ga3]and 30 or 0)
if sgh<(W3D[Ga3]or math.huge)then
W3D[Ga3],IDx[Ga3]=sgh,a3r

local UK2,GT0=math.abs(ULK-rGb),math.abs(eXq-fXE)
local gEG=sgh+(UK2>GT0 and UK2+0.414*GT0 or GT0+0.414*UK2)*OHv
u4R+=1
local apc=u4R
while apc>1 do
local hHm=apc//2
if Alh[hHm]<=gEG then break end
Alh[apc],OGX[apc]=Alh[hHm],OGX[hHm]
apc=hHm
end
Alh[apc],OGX[apc]=gEG,Ga3
end
end
end
end
end
end
if not FO7 then
if os.clock()-(d3Z.built or 0)>5 then Mnh=nil end
return nil
end
local cpW,GTI={},TB5
while GTI do cpW[#cpW+1]=GTI GTI=IDx[GTI]end
local Nza=#cpW
for Ir1=1,Nza//2 do cpW[Ir1],cpW[Nza+1-Ir1]=cpW[Nza+1-Ir1],cpW[Ir1]end



local M27,CQk={{Position=nro(d3Z,Ajr)}},1
while CQk<Nza do
local qjq=math.min(Nza,CQk+50)
local D4j,m4d=cpW[CQk]%FPq,cpW[CQk]//FPq


while qjq>CQk+1 do
if(qjq-CQk)%5==0 and not oam()then return nil end
local DWn,Syp=cpW[qjq]%FPq,cpW[qjq]//FPq
if mu1(d3Z,D4j,m4d,DWn,Syp)then
local pyB=math.max(math.abs(DWn-D4j),math.abs(Syp-m4d))
local YT1=W3D[cpW[qjq]]-W3D[cpW[CQk]]-(qjq-CQk)+0.1
for vqQ=1,pyB do
local NB8,Chf=math.round(D4j+(DWn-D4j)*vqQ/pyB),math.round(m4d+(Syp-m4d)*vqQ/pyB)
YT1-=I5W(Chf*FPq+NB8,NB8,Chf)
if YT1<0 then break end
end
if YT1>=0 then break end
end
qjq-=1
end
M27[#M27+1]={Position=nro(d3Z,cpW[qjq])}
CQk=qjq
end
if d3Z.pCache then
d3Z.pCacheN=(d3Z.pCacheN or 0)+1
if d3Z.pCacheN>=96 then
table.clear(d3Z.pCache)
d3Z.pCacheN=1
end
d3Z.pCache[twx]={at=i2t,dat=d3Z.dangerAt,d=BwT,pts=M27}
end
return M27
end)




local nkn={}
do
local Prs,RSg=0,0
function SoG.cachePath(Ipm,puU,o6Z)
local ATp=os.clock()
if ATp>=RSg or Prs>=128 then
Prs=0
for nT3,ZUr in pairs(nkn)do
if ATp-ZUr.at>=3 then nkn[nT3]=nil else Prs+=1 end
end
if Prs>=128 then table.clear(nkn);Prs=0 end
RSg=ATp+3
end
if not nkn[Ipm]then Prs+=1 end
nkn[Ipm]={at=ATp,from=puU,pts=o6Z}
end
end
local function zjr(m4H)
local Iqz,Mc8,lfc=E0m.generation,J4c.Autoplay,BBX()
local Uow=BT4()


local TwJ=0
if Uow then
for lnx,UXv in ipairs(SoG.bumps)do
if os.clock()-UXv.t<8 and(UXv.pos-Uow.Position).Magnitude<10 then TwJ+=1 end
end
end
local sqW=(TwJ<3 or SoG.noPfs)and m4u(m4H)or nil
if not Imo or E0m.generation~=Iqz or Mc8~=J4c.Autoplay or BBX()~=lfc then return nil end
if sqW then return sqW end
if SoG.noPfs or not(Uow and m4H)then return nil end
local ldl=("%d,%d,%d"):format(math.round(m4H.X/4),math.round(m4H.Y/4),math.round(m4H.Z/4))
local e2X=nkn[ldl]
if e2X and os.clock()-e2X.at<3 and(e2X.from-Uow.Position).Magnitude<6 then return e2X.pts or(TwJ>=3 and m4u(m4H)or nil)end
local Pqg
local koR=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=4})
local aCP=pcall(function()koR:ComputeAsync(Uow.Position,m4H)end)
if not Imo or E0m.generation~=Iqz or Mc8~=J4c.Autoplay or BBX()~=lfc then return nil end
if aCP and koR.Status==Enum.PathStatus.Success then
Pqg={}
for kd9,FxY in ipairs(koR:GetWaypoints())do Pqg[#Pqg+1]={Position=FxY.Position+Vector3.new(0,3,0)}end
if#Pqg==0 then Pqg=nil end
end
SoG.cachePath(ldl,Uow.Position,Pqg)
if not Pqg and TwJ>=3 then Pqg=m4u(m4H)end
return Pqg
end

local function NBR(Gee)
local iXA=zjr(Gee)
if not(iXA and next(SoG.blotHands))then return iXA end
local hdr=BT4()
if not hdr then return nil end
local function gdk(ImH)
local WGD=hdr.Position
for gFs,Qve in ipairs(ImH)do
if gFs==1 and K1g(WGD,Qve.Position)<2 then continue end
if SoG.handBlocked(WGD,Qve.Position)then return false end
WGD=Qve.Position
end
return true
end
if gdk(iXA)then return iXA end

local ZIx=m4u(Gee)
return ZIx and gdk(ZIx)and ZIx or nil
end


SoG.legClear=function(JP3,eEQ)
if SoG.handBlocked(JP3.Position,eEQ)then return false end
local wNU=iMs(eEQ-JP3.Position)
if wNU.Magnitude<0.1 then return true end
local y1G=RaycastParams.new()
y1G.FilterType=Enum.RaycastFilterType.Exclude
local Yf1={JP3.Parent}
local xk5,uIo=TNM(),BBX()
local qin=uIo and uIo:FindFirstChild("Monsters")
if xk5 then Yf1[#Yf1+1]=xk5 end
if qin then Yf1[#Yf1+1]=qin end
y1G.FilterDescendantsInstances=Yf1
y1G.RespectCanCollide=true
y1G.CollisionGroup=JP3.CollisionGroup
local dDe=CFrame.lookAt(JP3.Position,JP3.Position+wNU)
return workspace:Blockcast(dDe,Vector3.new(2.8,3,0.2),wNU,y1G)==nil
end

local function mNs(UzM)
if not Imo then return end


local npO,PtE=1,BT4()
if PtE and UzM and#UzM>=2 then
local l3s,Wmv=math.huge,0
for Ooo=1,#UzM-1 do
local jMp,mWy=iMs(UzM[Ooo].Position),iMs(UzM[Ooo+1].Position)
local lMx,ODh=mWy-jMp,iMs(PtE.Position)
if Wmv>30 then break end
Wmv+=lMx.Magnitude
local ygq=lMx.Magnitude>0.01 and math.clamp((ODh-jMp):Dot(lMx)/lMx:Dot(lMx),0,1)or 0
local jou=(jMp+lMx*ygq-ODh).Magnitude
if jou<l3s-0.01 then l3s,npO=jou,Ooo+1 end
end
if l3s>6 or not SoG.legClear(PtE,UzM[npO].Position)then npO=1 end
end


SoG.points,SoG.i=UzM,npO
end
local qA5=false

SoG.keys={}
local function gVu(PdG,EeB,Fut,FMs)
local gqP=SoG.keys
for FMp,gqE in pairs({W=PdG,A=EeB,S=Fut,D=FMs})do
if(gqP[FMp]or false)~=gqE then
gqP[FMp]=gqE
wzT(gqE,Enum.KeyCode[FMp],"move")
end
end
qA5=PdG or EeB or Fut or FMs
end
local function FNJ(fHY)gVu(fHY,false,false,false)end



SoG.markBlocked=function(ZJ0,Xmo)
local Id3=Mnh
if not(Id3 and Xmo)then return end
local eHg,YEB=feh(Id3,ZJ0)
local ZNa=YEB*Id3.w+eHg
for Ql2,ZAC in ipairs({1.6,3.2})do
local Csj,lgc=feh(Id3,ZJ0+Xmo*ZAC)
local uDi=lgc*Id3.w+Csj
if uDi~=ZNa and not Id3.solid[uDi]then
Id3.solid[uDi]=true
Id3.learned=(Id3.learned or 0)+1
local YId=SoG.learnedWalls
if not YId or YId.room~=Id3.room then YId={room=Id3.room,list={}}SoG.learnedWalls=YId end
YId.list[#YId.list+1]=Vector3.new(Id3.minX+Csj*sfM,0,Id3.minZ+lgc*sfM)
end
end
Id3.reach=nil
Id3.revision=(Id3.revision or 0)+1

local B36=Z07()
local rk2=RaycastParams.new()
rk2.FilterType=Enum.RaycastFilterType.Exclude

local Bpc,sFz={B36},Id3.room and Id3.room:FindFirstChild("Monsters")
if TNM()then Bpc[#Bpc+1]=TNM()end
if sFz then Bpc[#Bpc+1]=sFz end
rk2.FilterDescendantsInstances=Bpc
rk2.RespectCanCollide=true
pcall(function()rk2.CollisionGroup=BT4().CollisionGroup end)
local VHB=YSX()and YSX().HipHeight or 2
local PWp=workspace:Raycast(ZJ0,Xmo*4,rk2)or workspace:Raycast(ZJ0-Vector3.new(0,2,0),Xmo*4,rk2)
or workspace:Raycast(ZJ0-Vector3.new(0,VHB+1.6,0),Xmo*4,rk2)
if not PWp then

local Usc,nqJ=Vector3.new(-Xmo.Z,0,Xmo.X)*1.7,Vector3.new(0,VHB+1,0)
for lOh,NNE in ipairs({Usc,-Usc,Usc-nqJ,-Usc-nqJ})do
PWp=workspace:Raycast(ZJ0+NNE,Xmo*3.5,rk2)
if PWp then break end
end
end
local LrF=PWp and PWp.Instance


local Ocz=workspace:FindFirstChild("Elevators")
if LrF and LrF:IsA("BasePart")and LrF.CanCollide and not LrF:IsDescendantOf(B36)and not(Ocz and LrF:IsDescendantOf(Ocz))then
local pCg=SoG.learnedWalls
if not pCg or pCg.room~=Id3.room then pCg={room=Id3.room,list={}}SoG.learnedWalls=pCg end
pCg.parts=pCg.parts or{}
if not pCg.parts[LrF]then
pCg.parts[LrF]=true
Id3.learned=(Id3.learned or 0)+SoG.blockPart(Id3,LrF,sfM)
end
end
local qUi=os.clock()
SoG.bumps[#SoG.bumps+1]={t=qUi,pos=ZJ0}
while#SoG.bumps>12 do table.remove(SoG.bumps,1)end
SoG.bumpAt=qUi
epi="Bumped "..(LrF and(LrF.Parent and LrF.Parent.Name.."."or"")..LrF.Name or"nothing (no ray hit)")
end
local function zyP()
SoG.points=nil
SoG.heading=nil
SoG.sector=nil
SoG.stuck=0
FNJ(false)
end






local JT6
local caB,cgx,laJ=0,0,os.clock()
local zYa=CTN_NO_VIRTUALIZE(function(xLB)
cgx+=1
if os.clock()-laJ>=1 then caB,cgx,laJ=cgx,0,os.clock()end
local Qnu,tdI,PbT=YSX(),BT4(),workspace.CurrentCamera
if not(Qnu and tdI and PbT and SoG.points and Qnu.Health>0)then FNJ(false)return end
local rt4=SoG.points
if#rt4==0 then zyP()return end
while SoG.i<#rt4 do
local B1U=K1g(rt4[SoG.i].Position,tdI.Position)
if B1U>=2.5 or(B1U>=1 and not SoG.legClear(tdI,rt4[SoG.i+1].Position))then break end
SoG.i+=1
end
if SoG.handBlocked(tdI.Position,rt4[SoG.i].Position)then
SoG.sideUntil=nil
zyP()
return
end
local tFf=iMs(rt4[SoG.i].Position-tdI.Position)
if tFf.Magnitude<1 then zyP()return end
SoG.want=tFf.Unit
local iP1=iMs(PbT.CFrame.LookVector)
if iP1.Magnitude<0.01 then FNJ(false)return end
iP1=iP1.Unit
local wcV=Vector3.new(-iP1.Z,0,iP1.X)
local avo=JT6()
SoG.fastTurn=SoG.fleeing or ZFc()or avo.chaser~=nil or avo.seen or avo.nearest<J4c.FleeRange or SoG.stuck>0
or(SoG.isIced and SoG.isIced()and avo.nearest<48)




local IwB=avo.chaser
SoG.chaseLead=IwB and not ZFc()and SoG.stuck==0
and avo.nearest>IwB.p.kill+math.max(18,IwB.speed*1.1)
local sb0=SoG.want
if not SoG.fastTurn and tFf.Magnitude>6 and SoG.heading and SoG.heading:Dot(sb0)>math.cos(math.rad(16))then
sb0=SoG.heading:Lerp(sb0,1-math.exp(-10*xLB)).Unit
end
SoG.heading=sb0
local rk6=math.atan2(sb0:Dot(wcV),sb0:Dot(iP1))
local KXp=math.round(rk6/(math.pi/4))

local z6b=SoG.sector
if z6b then
local XB2=(rk6-z6b*math.pi/4+math.pi)%(2*math.pi)-math.pi
if math.abs(XB2)<math.rad(30)then KXp=z6b end
end

local N11=os.clock()





if qA5 and not tdI.Anchored and Qnu.WalkSpeed>0.5 and not(Z07()and Z07():GetAttribute("IceSkatingMode"))then
local PrA,Wsc=SoG.keys,iMs(Qnu.MoveDirection)
local SNH=iP1*((PrA.W and 1 or 0)-(PrA.S and 1 or 0))+wcV*((PrA.D and 1 or 0)-(PrA.A and 1 or 0))
local ZmK=Wsc.Magnitude<0.05 or(SNH.Magnitude>0.1 and Wsc.Unit:Dot(SNH.Unit)<0.8)
SoG.deadIn=ZmK and(SoG.deadIn or 0)+xLB or 0
if not ZmK then SoG.rekeyN=0 end
if SoG.deadIn>0.3 and N11>(SoG.rekeyHold or 0)then
SoG.deadIn,SoG.rekeys,SoG.rekeyN=0,(SoG.rekeys or 0)+1,(SoG.rekeyN or 0)+1

if SoG.rekeyN>=3 then SoG.rekeyN,SoG.rekeyHold=0,N11+2 end
SoG.sector,SoG.stuck=nil,0
gVu(false,false,false,false)
return
end
else
SoG.deadIn=0
end
if SoG.stuck>1 and N11>(SoG.sideUntil or 0)+0.6 then
SoG.sideUntil,SoG.sideDir=N11+0.45,(math.random()<0.5 and-2 or 2)
end
if next(SoG.blotHands)then
local function ljZ(qT2)
local jGR=qT2*math.pi/4
local CND=iP1*math.cos(jGR)+wcV*math.sin(jGR)
return SoG.handBlocked(tdI.Position,tdI.Position+CND*math.max(3,Qnu.WalkSpeed*(xLB+0.08)))
end
if N11<(SoG.sideUntil or 0)and ljZ(KXp+SoG.sideDir)then SoG.sideUntil=nil end
if ljZ(KXp)then
local aVW=rk6>KXp*math.pi/4 and 1 or-1
if not ljZ(KXp+aVW)then KXp=(KXp+aVW+4)%8-4
elseif not ljZ(KXp-aVW)then KXp=(KXp-aVW+4)%8-4
else zyP()return end
SoG.sideUntil=nil
end
end
if N11<(SoG.sideUntil or 0)then
KXp=(KXp+SoG.sideDir+4)%8-4
SoG.sector=nil
gVu(KXp>=-1 and KXp<=1,KXp<=-1 and KXp>=-3,KXp>=3 or KXp<=-3,KXp>=1 and KXp<=3)
SoG.stuck=iMs(tdI.AssemblyLinearVelocity).Magnitude<2 and SoG.stuck+xLB or 0
return
end
SoG.sector=KXp
if not qA5 then SoG.moveFrom=os.clock()end
gVu(KXp>=-1 and KXp<=1,KXp<=-1 and KXp>=-3,KXp>=3 or KXp<=-3,KXp>=1 and KXp<=3)


local BIV=os.clock()-(SoG.moveFrom or 0)>0.5
SoG.stuck=(BIV and iMs(tdI.AssemblyLinearVelocity).Magnitude<2)and SoG.stuck+xLB or 0

if SoG.stuck>(JT6().chaser and 0.25 or 0.5)and os.clock()-(SoG.markedAt or 0)>0.4 and(SoG.deadIn or 0)<0.05 then
SoG.markedAt=os.clock()
pcall(SoG.markBlocked,tdI.Position,SoG.want)
end
end)
do
local DMn
SGO:BindToRenderStep("DandyHubMove",Enum.RenderPriority.Input.Value+1,function(QYJ)
local axJ,qT8=pcall(zYa,QYJ)
if not axJ then E0m.fault("Movement",qT8)end
if not axJ and qT8~=DMn then DMn=qT8 warn("[DandyHub] mover error:",qT8)end
end)
E0m.moveBound=true
end

SGO:BindToRenderStep("DandyHubCamera",Enum.RenderPriority.Camera.Value+1,CTN_NO_VIRTUALIZE(function(K2e)
local b7t=BT4()
if not(SoG.points and SoG.want and b7t)then return end
local mJH=workspace.CurrentCamera
if not mJH or mJH.CameraType==Enum.CameraType.Scriptable then return end
local Ze5=mJH.CFrame.LookVector
local zdd=iMs(Ze5)
if zdd.Magnitude<0.01 then return end
local IjN=math.atan2(zdd.X,zdd.Z)
local N6a=math.atan2(SoG.want.X,SoG.want.Z)
local eM0=(N6a-IjN+math.pi)%(2*math.pi)-math.pi
local Cwj
if SoG.fastTurn then
local YmR=SoG.chaseLead and 7+4*math.clamp((math.abs(eM0)-math.rad(35))/math.rad(30),0,1)or 11
Cwj=eM0*(1-math.exp(-YmR*K2e))
else


local Uw5=math.min(K2e,0.1)
local Xyw=math.rad(145)*Uw5
Cwj=math.clamp(eM0*(1-math.exp(-4.5*Uw5)),-Xyw,Xyw)
end
local W1Q=mJH.Focus.Position
local Xyr=mJH.CFrame.Position-W1Q

if Xyr.Magnitude<0.5 then
mJH.CFrame=CFrame.new(mJH.CFrame.Position)*CFrame.Angles(0,Cwj,0)*mJH.CFrame.Rotation
return
end
mJH.CFrame=CFrame.new(W1Q+CFrame.Angles(0,Cwj,0):VectorToWorldSpace(Xyr),W1Q)
end))
E0m.cameraBound=true


local function hv2(Cr1,Mfz,evQ,bMB)
if not Cr1 then return false end
local Oh1,mPh,r5t=Z07(),BBX(),E0m.generation
local function UdN()
return Imo and J4c.Autoplay and E0m.generation==r5t and Z07()==Oh1 and BBX()==mPh
end
if not UdN()then return false end
local zv8=NBR(Cr1)
if not UdN()then return false end
SoG.lastPathOk,SoG.lastGoal=zv8~=nil,Cr1
if not zv8 then return false end
mNs(zv8)
local Xnx,fcO=os.clock(),os.clock()
local Mxv,TEH,o8f,CIb=math.huge,os.clock(),false,false
while UdN()do
local AvN=BT4()
if not AvN then break end
if ZFc()then task.wait(0.05)fcO=0 TEH=os.clock()continue end
local J99=K1g(Cr1,AvN.Position)
if J99<=Mfz then zyP()return true end
if evQ and evQ()then zyP()return false end

if bMB and not SoG.points then
local AW6=J99<=bMB
zyP()
return AW6
end

if not SoG.points and J99<25 and not CIb and SoG.legClear(AvN,Cr1)then
CIb=true
mNs({{Position=Cr1}})
fcO=os.clock()+2
end

if J99<Mxv-1.5 then Mxv,TEH=J99,os.clock()end
if os.clock()-TEH>3 and not o8f then
o8f,TEH,Mnh=true,os.clock(),nil
fcO=0
CIb=false
elseif os.clock()-TEH>3 and o8f then
break
end
if os.clock()-Xnx>40 then break end
if(SoG.stuck>0.9 and os.clock()-fcO>0.4)or not SoG.points or os.clock()-fcO>1 then
fcO=os.clock()
local mgo=NBR(Cr1)
if not UdN()then break end
if mgo then mNs(mgo)elseif SoG.stuck>2.5 then break end
end
task.wait(0.05)
end
zyP()
return false
end






local yJa={
BoxtenMonster={kind="basic",note="Short chase. Break sight around a corner."},
BrightneyMonster={kind="basic",note="Patrols quickly. Stay out of her path."},
BrushaMonster={kind="basic",note="Spots Toons from far away. Use cover."},
CosmoMonster={kind="basic",note="Can patrol with Sprout. Watch for both."},
EggsonMonster={kind="basic",note="Short chase. Slip behind cover."},
LooeyMonster={kind="basic",note="Can linger near Blot’s hands."},
PoppyMonster={kind="basic",note="Short chase. Turn a corner to lose her."},
RibeccaMonster={kind="basic",note="Short chase. Break her line of sight."},
ShellyMonster={kind="basic",note="Fast chase. Get behind cover early."},
ShrimpoMonster={kind="basic",note="Wide sight range. Avoid open stretches."},
SoulvesterMonster={kind="basic",note="Can patrol with Connie. Check machines."},
ToodlesMonster={kind="basic",note="Fast but brief chase. Turn a corner."},
ScrapsMonster={kind="ranged",cd=15,note="Tail attack costs a heart. Use cover."},
GoobMonster={kind="ranged",cd=12,note="Pulls you in, stops your machine. Break LOS."},
GigiMonster={kind="ranged",cd=12,note="Steals an item. Break LOS."},
SproutMonster={kind="trap",cd=10,note="Tendril spawns under you. Keep moving."},
AstroMonster={kind="debuff",cd=15,note="Bark tires you. Break LOS early."},
VeeMonster={kind="debuff",cd=10,note="Pop-up + slow. Break LOS early."},
BassieMonster={kind="line",cd=30,note="Watch for thorns. Flower zones can slow or tire you."},
EclipseMonster={kind="howl",note="Her howl alerts other Twisteds. Leave fast."},
DandyMonster={kind="lethal",note="One-hit kill. Stay far, break LOS."},
DyleMonster={kind="lethal",note="Lethal, speeds up while chasing. Hide early."},
PebbleMonster={kind="fast",note="Fast with long sight. Use sharp corners."},
BobetteMonster={kind="fast",note="Break sight early. Deliver presents to raise cheer."},
BlueBobette={kind="fast",base="BobetteMonster",label="Blue Bobette",note="Dodge snowballs and ice spikes. Deliver presents."},
GiantBobette={kind="fast",base="BobetteMonster",label="Giant Bobette",note="Keep clear of stomps and ice. Raise cheer with gifts."},
CoalMonster={kind="satchel",note="She chases the satchel carrier at high speed. Leave it."},
GingerMonster={kind="persistent",note="Long chase. Crumbs slow extraction and stamina recovery."},
RudieMonster={kind="christmas",note="Short chase. Duck behind cover."},
CocoaMonster={kind="hopper",note="Hops obstacles, loses interest fast."},
GlistenMonster={kind="glisten",note="While calm, stay close and in sight. Watch for Panic."},
GourdyMonster={kind="gourdy",note="Feed only while stationary, before rage fills."},
WaxwellMonster={kind="aura",note="Buffs nearby Twisteds' vision."},
ConnieMonster={kind="camper",note="Camps machines. Pick another."},
RodgerMonster={kind="zone",note="Doesn't chase. Hits inside 30."},
RazzleDazzleMonster={kind="zone",label="Razzle & Dazzle",note="Doesn't chase. Hits inside 40."},
BlottMonster={kind="blot",label="Blot",note="Hands rise from the floor. Don't linger."},
SquirmMonster={kind="squirm",note="Drops from ceilings. Follow escape prompts."},
TwistedDioda={kind="dioda",label="Twisted Dioda",note="OA-002 ceiling stalker. Dodge lock/bolt sweeps and stay clear when targeted."},
DiodaMonster={kind="dioda",label="Twisted Dioda",note="OA-002 ceiling stalker. Dodge lock/bolt sweeps and stay clear when targeted."},
DessaMonster={kind="lethal",label="Twisted Dessa",note="Labs orchestrator. Keep maximum distance and break LOS."},
TeaganMonster={kind="basic",note="Hits cost Tapes."},
FinnMonster={kind="basic",note="Drops ichor puddles."},
TishaMonster={kind="basic",note="Grows ichor puddles."},
FlutterMonster={kind="basic",note="Patrols without pausing. Use cover."},
YattaMonster={kind="basic",note="Can linger near Blot. Watch for hands."},
FlyteMonster={kind="basic",note="Patrols without pausing. Break sight."},
}

local Xvg={
BobetteMonster={VisionRadius=80,InstantRadius=40,LineOfSight=0.5,HearingRadius=180,
WalkSpeed=8,RunSpeed=25,KillRadius=4,InterestTime=2.5},
CoalMonster={VisionRadius=70,InstantRadius=35,LineOfSight=0.6,HearingRadius=150,
WalkSpeed=8,RunSpeed=18,KillRadius=3.33,InterestTime=5},
GingerMonster={VisionRadius=65,InstantRadius=28,LineOfSight=0.45,HearingRadius=110,
WalkSpeed=7.5,RunSpeed=14,KillRadius=3.33,InterestTime=7},
RudieMonster={VisionRadius=60,InstantRadius=26,LineOfSight=0.4,HearingRadius=125,
WalkSpeed=10,RunSpeed=18,KillRadius=3.33,InterestTime=1.5},
}


local function KVS(oh7)
if type(oh7)~="string"then return end
if yJa[oh7]then return oh7 end
local txJ=oh7:gsub("^Experimental ",""):gsub("^Twisted ",""):gsub("Monster$",""):gsub("[%s&]","")
if txJ=="Blot"then txJ="Blott"end
if txJ=="BlueBobette"or txJ=="GiantBobette"then return txJ end
local xeo=txJ.."Monster"
if yJa[xeo]then return xeo end
return nil
end
function E0m.knownRig(MDL)
if yJa[MDL]or KVS(MDL)then return true end
local k7C=NM9:FindFirstChild("MonsterData")
local cz0=k7C and k7C:FindFirstChild(MDL)
return cz0 and cz0:IsA("ModuleScript")
end
local function lBn(SAd)
local FXK=tonumber(SAd)
return FXK and math.abs(FXK)<math.huge and FXK or nil
end




do
local eXO=wNI()
function E0m.definition(VB9)
local PK9=eXO[VB9]
if not PK9 or(PK9.retry and os.clock()>=PK9.retry)then
PK9={}
eXO[VB9]=PK9
E0m.spawn(function()
local Twy,Cq7=pcall(require,VB9)
if Twy and type(Cq7)=="table"then PK9.data=Cq7
else PK9.retry=os.clock()+1 end
end)
end
return PK9.data
end
end
local ncg=wNI()
local function scY(bYL,nBc)
if nBc=="gourdy"then return bYL:GetAttribute("IsStationary")==false end
if nBc=="glisten"then return bYL:GetAttribute("GlistenActivated")==true end
return false
end
local function syU(ucO)
local Xdx=ucO.Name
if Xdx=="BobetteMonster"or Xdx=="Bobette"or(Xdx:find("Bobette",1,true)and KVS(Xdx)=="BobetteMonster")then
local BnL=ucO:GetAttribute("BobetteForm")
if BnL=="Blue"or BnL=="Giant"then Xdx=BnL.."Bobette"
elseif BnL==nil and(Xdx=="Experimental Twisted Bobette"or Xdx=="Experimental Bobette")then
Xdx="BlueBobette"
end
end
local KbZ=ncg[ucO]
if KbZ and KbZ.rig==Xdx and(not KbZ.retryAt or os.clock()<KbZ.retryAt)
and KbZ.active==scY(ucO,KbZ.kind)
and(not KbZ.parentSource or(KbZ.parentSource.Parent==KbZ.folder and KbZ.parentSource.Name==KbZ.parentName))
and(not KbZ.source or(KbZ.source.Parent==KbZ.folder and KbZ.source.Name==KbZ.sourceName
and KbZ.folder.Parent==NM9 and KbZ.folder.Name=="MonsterData"))then return KbZ end
local yE3=NM9:FindFirstChild("MonsterData")
local function Qg9(iyY)
local UIq=yE3 and yE3:FindFirstChild(iyY)
if UIq and UIq:IsA("ModuleScript")then
local BRe=E0m.definition(UIq)
if BRe then return BRe,UIq end
end
return nil,nil
end
local mjB,jw5=Qg9(Xdx)
local of6=KVS(Xdx)or(mjB and KVS(mjB.Name))or Xdx
local pB9=yJa[of6]or{kind=mjB and mjB.Christmas and"christmas"or"basic"}
local hWa=pB9.base or of6
local ubB=Xvg[hWa]
local RhD
if hWa~=Xdx and(not mjB or ubB)then
local D2R,waW=Qg9(hWa)
if D2R then
if mjB then
RhD=waW
local CQ9=table.clone(D2R)
for ery,g1S in pairs(mjB)do CQ9[ery]=g1S end
mjB=CQ9
else
mjB,jw5=D2R,waW
end
end
end
if ubB then
local LCw=table.clone(ubB)
for oxf,S5v in pairs(mjB or{})do LCw[oxf]=S5v end
mjB=LCw
end
mjB=mjB or{}
KbZ={
rig=Xdx,source=jw5,folder=yE3,known=yJa[of6]~=nil or jw5~=nil,
name=pB9.label or(ubB and of6:gsub("Monster$",""))or(type(mjB.Name)=="string"and mjB.Name:gsub("^Twisted ",""))or of6:gsub("Monster$",""),
vision=lBn(mjB.VisionRadius)or 60,instant=lBn(mjB.InstantRadius)or 26,
active=scY(ucO,pB9.kind),
los=lBn(mjB.LineOfSight)or 0.4,hearing=lBn(mjB.HearingRadius)or 125,
walk=lBn(mjB.WalkSpeed)or 10,run=lBn(mjB.RunSpeed)or 18,
kill=lBn(mjB.KillRadius)or 3.5,interest=lBn(mjB.InterestTime)or 2,
lethal=mjB.Lethal==true or(lBn(mjB.Damage)or 1)>=99 or pB9.kind=="lethal",
noChase=mjB.NoChase==true,suppressed=mjB.SuppressChasingUntilActivated==true,
cd=lBn(mjB.AbilityCooldown)or pB9.cd or 0,blackout=type(mjB.BlackoutStats)=="table"and mjB.BlackoutStats or nil,
guideStats=("Run %s st/s  ·  Vision %s st"):format(
lBn(mjB.RunSpeed)or"-",lBn(mjB.VisionRadius)or"-"),
kind=pB9.kind,note=pB9.note or(mjB.Christmas and"Christmas Twisted. Break line of sight."or"Basic chaser."),
}


if KbZ.active and KbZ.kind=="gourdy"then
KbZ.vision=lBn(mjB.EmergenceVisionRadius)or KbZ.vision
KbZ.instant=lBn(mjB.EmergenceInstantRadius)or KbZ.instant
KbZ.walk=lBn(mjB.EmergenceWalkSpeed)or KbZ.walk
KbZ.run=lBn(mjB.EmergenceRunSpeed)or KbZ.run
KbZ.hearing=lBn(mjB.EmergenceHearingRadius)or KbZ.hearing
KbZ.interest=lBn(mjB.EmergenceInterestTime)or KbZ.interest
KbZ.activeStats=("Run %s st/s  ·  Vision %s st"):format(
lBn(mjB.EmergenceRunSpeed)or"-",lBn(mjB.EmergenceVisionRadius)or"-")
elseif KbZ.active and KbZ.kind=="glisten"then
KbZ.walk=lBn(mjB.ActivatedWalkSpeed)or KbZ.walk
KbZ.run=lBn(mjB.ActivatedRunSpeed)or KbZ.run
end
if KbZ.kind=="zone"then KbZ.zone=math.max(KbZ.kill,KbZ.instant)end
KbZ.sourceName=jw5 and jw5.Name
KbZ.parentSource,KbZ.parentName=RhD,hWa
if not jw5 or jw5.Name~=Xdx or(hWa~=Xdx and ubB and not RhD)then KbZ.retryAt=os.clock()+1 end
ncg[ucO]=KbZ
return KbZ
end


local function E5I()
local i2E=(urx("Stealth")or 10)*(urx("StealthModifier")or 1)
return math.clamp(1-(i2E/5*0.075-0.15),0.85,1.15)
end
local function R8N(hYc)
if hYc:GetAttribute("Chasing")==true then return true end
local FWf=hYc:FindFirstChild("Chasing")
return FWf~=nil and FWf:IsA("BoolValue")and FWf.Value==true
end
function SoG.isIced()
local uTY=Z07()
if uTY and uTY:GetAttribute("IceSkatingMode")==true then return true end
return Kd4()~=nil and Kd4():GetAttribute("IcedOverFloor")==true
end
function SoG.empoweredTier(WbP)
local N7b=tonumber(WbP and WbP:GetAttribute("EmpoweredTier"))
if N7b and N7b>0 then return math.clamp(math.floor(N7b+0.5),1,3)end
local mX5=tonumber(WbP and WbP:GetAttribute("EyeBuffTint"))
if mX5 and mX5>0 then return math.clamp(math.floor(mX5+0.5),1,3)end
return 0
end
local function Nq9(tPg,bqJ,kVx)
local Tl7=SoG.empoweredTier(tPg)

local GQS=Tl7==3 and 1.18 or(Tl7==2 and 1.12 or(Tl7==1 and 1.05 or 1))

if tPg:GetAttribute("IceSkating")==true then GQS*=1.25 end


local XHm=tPg:FindFirstChildOfClass("Humanoid")
local U8W=XHm and XHm.WalkSpeed or 0
if kVx then return math.max(U8W,bqJ.run)*GQS end
if U8W<=0 then U8W=bqJ.walk end
return U8W*GQS
end

local function o7x(SoE,fOc,GG6)
if fOc.kind=="dioda"then

if SoE:GetAttribute("DiodaSubject")==udE.Name
or SoE:GetAttribute("DiodaLockAt")~=nil
or SoE:GetAttribute("DiodaBoltAt")~=nil
or SoE:GetAttribute("DiodaSmashAt")~=nil
or(SoE:GetAttribute("ShellPhase")and SoE:GetAttribute("ShellPhase")~="Hover")then
return false
end
return SoE:GetAttribute("NonThreat")==true
end
if fOc.kind=="gourdy"then return SoE:GetAttribute("IsStationary")~=false end
if GG6==nil and(fOc.suppressed or fOc.noChase)then GG6=R8N(SoE)end
if fOc.suppressed then return not(SoE:GetAttribute("GlistenActivated")or GG6)end
if fOc.kind=="blot"or fOc.kind=="squirm"then return true end


if fOc.noChase and not fOc.zone and not GG6 then return true end
return false
end
local k9C={}
local function QJY(ydN,abh)
local Jhk,Tb5,RZ6=abh.vision,abh.instant,abh.los

local OTi=SoG.empoweredTier(ydN)
if OTi>0 then
local cZd=OTi==3 and 1.28 or(OTi==2 and 1.16 or 1.08)
Jhk,Tb5=Jhk*cZd,Tb5*cZd
end
if abh.blackout and Kd4("BlackOut")then
Jhk,Tb5,RZ6=lBn(abh.blackout.VisionRadius)or Jhk,lBn(abh.blackout.InstantRadius)or Tb5,lBn(abh.blackout.LineOfSight)or RZ6
end
if k9C[1]then
local o4M=mix(ydN)
for xhP,qKf in ipairs(k9C)do
if qKf~=ydN and qKf.Parent and K1g(mix(qKf),o4M)<=60 then Jhk*=1.3 break end
end
end
local dtA=E5I()
return Jhk*dtA,Tb5*dtA,RZ6
end

local OM0=RaycastParams.new()
OM0.FilterType=Enum.RaycastFilterType.Exclude
OM0.RespectCanCollide=true



local m8i={set=false}
local function oKa(RKi)
local I0d=RKi and RKi.Name:lower()or""
return I0d:find("avalanche",1,true)~=nil or I0d:find("coalsnow",1,true)~=nil or I0d:find("snowtrail",1,true)~=nil
end
local function pog(TeL,H9o)
local pR2=BBX()
local PIb,kAg,BkM,rz9=E0m.rosterFor(pR2),TNM(),workspace:FindFirstChild("Decoys"),workspace:FindFirstChild("CoalSnowShow")
if not m8i.set or PIb~=m8i.mons or kAg~=m8i.toons or BkM~=m8i.decoys or rz9~=m8i.snow then
m8i.set,m8i.mons,m8i.toons,m8i.decoys,m8i.snow=true,PIb,kAg,BkM,rz9
local e8w={}
if PIb then e8w[#e8w+1]=PIb end
if kAg then e8w[#e8w+1]=kAg end
if BkM then e8w[#e8w+1]=BkM end
if rz9 then e8w[#e8w+1]=rz9 end
OM0.FilterDescendantsInstances=e8w
end
local cnl=TeL
for ltE=1,3 do
local ybT=H9o-cnl
if ybT.Magnitude<0.5 then return false end
local T2O=workspace:Raycast(cnl,ybT,OM0)
if not T2O then return false end
if not oKa(T2O.Instance)then return true end
cnl=T2O.Position+ybT.Unit*0.25
end
return false
end
local function fmE(rjQ)
local ZVc=rjQ:FindFirstChild("HeadPart")
ZVc=ZVc and ZVc:IsA("ObjectValue")and ZVc.Value
if ZVc and ZVc:IsA("BasePart")then return ZVc.Position end
return mix(rjQ)+Vector3.new(0,1.5,0)
end

local function evL(voW,uXb,QNV,UZM)
local mBs=UZM and UZM.p or syU(voW)
if o7x(voW,mBs)or(tonumber(voW:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local Tmz,xFc,WGH=QJY(voW,mBs)

if UZM then UZM.vision=Tmz end
QNV=QNV or 1
local Ro6=fmE(voW)
local uCW=K1g(Ro6,uXb)
if uCW>Tmz*QNV then return false end
if uCW>xFc*QNV then
local boP=iMs(uXb-Ro6)
local fg1=iMs(voW:GetPivot().LookVector)
if boP.Magnitude>0.1 and fg1.Magnitude>0.1 and fg1.Unit:Dot(boP.Unit)<WGH-(QNV-1)then return false end
end
return not pog(Ro6,Vector3.new(uXb.X,uXb.Y+1.5,uXb.Z))
end
local function dYX(vgL,hA6)
for Ra7,VkJ in ipairs(uwG())do
if evL(VkJ,vgL,hA6)then return VkJ end
end
end





local YDQ={frame=-1,at=0}
local pnm=wNI()
local function ROv(Acc,osa)
local zOQ=pnm[Acc]
local mqu=os.clock()
if not zOQ then pnm[Acc]={d=osa,at=mqu,rate=0}return 0 end
local Acp=mqu-zOQ.at
if Acp>=0.1 then
local Lzc=(zOQ.d-osa)/Acp
zOQ.rate=zOQ.rate*0.5+math.clamp(Lzc,-40,40)*0.5
zOQ.d,zOQ.at=osa,mqu
end
return zOQ.rate
end
function JT6()
if YDQ.out and(YDQ.frame==RZ2 or(os.clock()-YDQ.at<1/30 and YDQ.room==BBX()))then return YDQ.out end
YDQ.room=BBX()
local igQ=BT4()
local WRS={list={},chaser=nil,chaseD=math.huge,nearest=math.huge,seen=false}
if igQ then
local rkn=igQ.Position
k9C={}
for hgf,iId in ipairs(uwG())do
if syU(iId).kind=="aura"then k9C[#k9C+1]=iId end
end
for KeL,eUq in ipairs(uwG())do

local CAY=eUq:FindFirstChild("HumanoidRootPart")
if not CAY or not CAY:IsA("BasePart")then l8Z=true;continue end
local LjA=syU(eUq)
local yQi=CAY.Position
local sKZ=K1g(yQi,rkn)
local tPL=R8N(eUq)
local m3s=eUq:FindFirstChild("ChasingValue")
local c9a=m3s and m3s:IsA("ObjectValue")and m3s.Value or nil
local U7e=c9a~=nil and(c9a==udE or c9a==Z07())
local bOk=not o7x(eUq,LjA,tPL)

local TCN=tPL and bOk and(U7e or(not c9a and sKZ<LjA.vision*1.2))
local VdH=iMs(CAY.AssemblyLinearVelocity)
local aGD={m=eUq,p=LjA,pos=yQi,vel=VdH,d=sKZ,chasing=TCN,speed=Nq9(eUq,LjA,tPL),rate=ROv(eUq,sKZ)}

local DCo=iMs(rkn-yQi)
aGD.approach=(CAY and DCo.Magnitude>0.1)and iMs(CAY.AssemblyLinearVelocity):Dot(DCo.Unit)or 0





aGD.target=c9a
aGD.busy=tPL and typeof(c9a)=="Instance"and not U7e and c9a.Parent~=nil and bOk



aGD.ordered=(tonumber(eUq:GetAttribute("EyeGlowCommandStrength"))or 0)>0

local OsV=eUq:GetAttribute("DessaHuntTarget")or eUq:GetAttribute("DessaPreferTarget")
if type(OsV)=="string"and OsV~=""then
aGD.ordered=true
if OsV==udE.Name then
aGD.huntsMe=true
aGD.busy=false
elseif not(tPL and U7e)then
aGD.busy=bOk
aGD.flip=true
end
end
aGD.recalled=(tonumber(eUq:GetAttribute("EyeGlowRecallStrength"))or 0)>0
if aGD.recalled then
aGD.busy,aGD.huntsMe,aGD.flip,aGD.ordered=true,false,false,false
WRS.recalling=true
if not WRS.recallNear or sKZ<WRS.recallNear.d then WRS.recallNear=aGD end
end
local DSA=sKZ<math.min(14,math.max(8,LjA.instant*E5I()*0.5))
if aGD.recalled then DSA=false elseif aGD.busy and aGD.ordered then DSA=sKZ<8 end
if aGD.busy then aGD.chasing=false end
if aGD.huntsMe and sKZ<90 and bOk then
aGD.chasing=true
aGD.speed=math.max(aGD.speed,LjA.run)
end
if not aGD.chasing and not aGD.busy and bOk and aGD.approach>8 and sKZ<math.min(LjA.vision,math.max(J4c.FleeRange,20))then
aGD.chasing=true
aGD.speed=math.max(aGD.speed,LjA.run,aGD.approach)
end
if bOk then

aGD.sees=sKZ<LjA.vision*1.75 and evL(eUq,rkn,nil,aGD)
if aGD.busy and not DSA then aGD.seesRaw,aGD.sees=aGD.sees,false end
if not aGD.busy or DSA then WRS.nearest=math.min(WRS.nearest,sKZ)end
WRS.seen=WRS.seen or aGD.sees
end
if aGD.chasing and sKZ<WRS.chaseD then WRS.chaser,WRS.chaseD=aGD,sKZ end
WRS.list[#WRS.list+1]=aGD
end
end
WRS.loading=not igQ or l8Z
YDQ.frame,YDQ.out,YDQ.at=RZ2,WRS,os.clock()
return WRS
end



local function cHA(v0I)
local SGu=math.max(J4c.FleeRange*1.25,30)
for yWT,sai in ipairs(v0I.list)do
if not sai.busy and sai.approach>2 and(sai.rate or 0)>4 and sai.d<SGu and not o7x(sai.m,sai.p)then return sai end
end
end





function SoG.thinkDepth()
return math.clamp(math.floor((tonumber(J4c.ThinkDepth)or 3)+0.5),1,4)
end
function SoG.thinkHorizon()
local isI=SoG.thinkDepth()
if isI<=1 then return 0 end
if isI==2 then return 0.85 end
if isI==3 then return 1.25 end
return 1.65
end
function SoG.predictPos(cKS,g8G)
local Pih=g8G or SoG.thinkHorizon()
if Pih<=0 or not cKS then return cKS and cKS.pos or Vector3.zero end
local bVl=SoG.thinkDepth()
local xLC=math.max(cKS.speed or 12,8)*Pih
if bVl>=3 then

if cKS.busy and typeof(cKS.target)=="Instance"and cKS.target.Parent then
local j7p=cKS.target:IsA("Model")and cKS.target or(cKS.target:IsA("Player")and cKS.target.Character)
local kXR=j7p and j7p:FindFirstChild("HumanoidRootPart")
if kXR and kXR:IsA("BasePart")then
local A2V=kXR.Position+iMs(kXR.AssemblyLinearVelocity)*(Pih*0.65)
local YtF=iMs(A2V-cKS.pos)
if YtF.Magnitude>0.5 then
local kMt=math.min(YtF.Magnitude,xLC)
return cKS.pos+YtF.Unit*kMt
end
end
end

if cKS.chasing or cKS.huntsMe then
local SnM=BT4()
if SnM then
local esg=iMs(SnM.Position+iMs(SnM.AssemblyLinearVelocity)*(Pih*0.5)-cKS.pos)
if esg.Magnitude>0.5 then
return cKS.pos+esg.Unit*math.min(esg.Magnitude,xLC)
end
end
end
end
local OHq=cKS.vel
if OHq and OHq.Magnitude>1.5 then
local eFV=OHq*Pih
if eFV.Magnitude>xLC then eFV=eFV.Unit*xLC end
return cKS.pos+eFV
end

local BFd=cKS.m and cKS.m.Parent and iMs(cKS.m:GetPivot().LookVector)
if BFd and BFd.Magnitude>0.1 then
return cKS.pos+BFd.Unit*(xLC*0.45)
end
return cKS.pos
end
function SoG.bestDistractor(hMZ,WOC)
if not J4c.Handoff or SoG.thinkDepth()<3 then return nil end
local Ytv={}
for afg,Fzy in ipairs(JT6().list)do
if Fzy.busy and Fzy.target then Ytv[Fzy.target]=true end
end
local Mu0,NNW,ep5=nil,nil,WOC or(SoG.thinkDepth()>=4 and 75 or 55)
for lWz,Q8S in ipairs(Fel:GetPlayers())do
local mz9=Q8S~=udE and Q8S.Character
local JQu=mz9 and mz9:FindFirstChildOfClass("Humanoid")
local bIH=mz9 and mz9:FindFirstChild("HumanoidRootPart")
local DT1=mz9 and mz9:FindFirstChild("Decoding")
if JQu and bIH and JQu.Health>=2 and mz9.Parent==TNM()and not(DT1 and DT1.Value~=nil)
and(J4c.Distractors[tostring(mz9:GetAttribute("ToonName"))]or Ytv[mz9])then
local p8T=bIH.Position+iMs(bIH.AssemblyLinearVelocity)*(SoG.thinkHorizon()*0.5)
local E4y=K1g(hMZ,p8T)
if E4y<ep5 then
Mu0,NNW,ep5=mz9,p8T,E4y
end
end
end
return Mu0,NNW,ep5
end




SoG.blotHands=wNI()
local function Zng(DHY)
if not DHY:IsA("BasePart")then return false end
if DHY.Name=="TriggerZone"then
local lLN=DHY.Parent
for y12=1,2 do
if not lLN or lLN==workspace then break end
if lLN:GetAttribute("IsBlotHand")==true
or lLN:GetAttribute("IsBlotHandVisual")==true
or lLN.Name:find("BlotHand",1,true)~=nil then
return true
end
lLN=lLN.Parent
end
return false
end
return DHY:GetAttribute("IsBlotHand")==true or DHY.Name:find("BlotHandZone",1,true)~=nil
end
do
local D52,EeL=-1,{}
local function Ne9(r3z)
if Zng(r3z)then SoG.blotHands[r3z]=true D52=-1 end
end
for kHg,czD in ipairs(workspace:GetDescendants())do Ne9(czD)end
xY3(workspace.DescendantAdded:Connect(function(Jr0)
if Jr0:IsA("BasePart")and(Jr0.Name=="TriggerZone"or Jr0.Name:find("BlotHandZone",1,true)~=nil or Jr0:GetAttribute("IsBlotHand")==true)then
Ne9(Jr0)
if not SoG.blotHands[Jr0]then task.defer(Ne9,Jr0)end
end
end))
xY3(workspace.DescendantRemoving:Connect(function(pvp)
if SoG.blotHands[pvp]then SoG.blotHands[pvp]=nil D52=-1 end
end))


function SoG.handZones()
if D52~=RZ2 then
table.clear(EeL)
local sic=YSX()
local CAl=sic and sic.Health<=1 and 8 or 4
local HlG={}
for O5g in pairs(SoG.blotHands)do
if O5g.Name=="TriggerZone"and O5g.Parent and O5g:IsDescendantOf(workspace)then
local wp7=O5g.Parent
for Xu2=1,2 do
if not wp7 or wp7==workspace then break end
if SoG.blotHands[wp7]then HlG[wp7]=true end
wp7=wp7.Parent
end
end
end
for w0A in pairs(SoG.blotHands)do
if not HlG[w0A]and w0A.Parent and w0A:IsDescendantOf(workspace)then
local SA8=w0A.Size
local JNR=math.sqrt(SA8.X^2+SA8.Z^2)/2+CAl
EeL[#EeL+1]={part=w0A,pos=w0A.Position,radius=JNR}
end
end
D52=RZ2
end
return EeL
end
function SoG.handNear(qVs,Xg9)
for CxD,Bk3 in ipairs(SoG.handZones())do
if K1g(qVs,Bk3.pos)<=Bk3.radius+(Xg9 or 0)then return Bk3.part end
end
end


function SoG.handBlocked(ZOn,WHw,s1n)
if not next(SoG.blotHands)then return false end
local RXw,iCx=WHw.X-ZOn.X,WHw.Z-ZOn.Z
local DZz=RXw*RXw+iCx*iCx
for k7B,aWR in ipairs(SoG.handZones())do
local L1z,hX1=ZOn.X-aWR.pos.X,ZOn.Z-aWR.pos.Z
local Yo0=L1z*RXw+hX1*iCx
local bnV=aWR.radius+(s1n or 0)
local NXq=bnV*bnV
if L1z*L1z+hX1*hX1<=NXq then

if DZz<0.0001 or(Yo0<0 and Yo0*Yo0>0.04*(L1z*L1z+hX1*hX1)*DZz)then return true end
elseif Yo0<0 then
local Xgq=math.min(1,-Yo0/DZz)
if(L1z+RXw*Xgq)^2+(hX1+iCx*Xgq)^2<=NXq then return true end
end
end
return false
end
end


LJk=function()
local t4m={}
for hNG,B2K in ipairs(SoG.handZones())do
local rBz=B2K.part
if rBz and rBz.Parent and rBz:IsDescendantOf(workspace)then
t4m[#t4m+1]={B2K.pos.X,B2K.pos.Z,math.max(rBz.Size.X,rBz.Size.Z)/2+2,6}
end
end
local xNV=SoG.isIced()
for J41,Oc6 in ipairs(JT6().list)do
local BNS,Mfp,FLB=Oc6.p,Oc6.pos.X,Oc6.pos.Z
local fcK=SoG.empoweredTier(Oc6.m)
local JFh=xNV and 8 or 0
local IuU=fcK*4
if Oc6.m:GetAttribute("DessaGoalStyle")=="Target"then
t4m[#t4m+1]={Mfp,FLB,55+JFh,4}
end
if BNS.zone then
t4m[#t4m+1]={Mfp,FLB,BNS.zone+10+JFh,8}
elseif BNS.kind=="blot"then
t4m[#t4m+1]={Mfp,FLB,22+JFh,3}
elseif BNS.kind=="dioda"then
local TRo=tonumber(Oc6.m:GetAttribute("DiodaStrikeRadius"))or 8
t4m[#t4m+1]={Mfp,FLB,math.max(26,TRo+18)+JFh,5}
elseif Oc6.busy then


if SoG.isLabs()then
t4m[#t4m+1]={Mfp,FLB,(BNS.lethal and 28 or 22)+JFh+IuU,4}
else
t4m[#t4m+1]={Mfp,FLB,(BNS.lethal and 24 or 16)+JFh+IuU,2}
end
elseif not o7x(Oc6.m,BNS)then
local HRI=math.clamp(BNS.vision*0.68,28,55)
local DVw=Oc6.m:FindFirstChild("HumanoidRootPart")
if DVw then
local Jys=iMs(DVw.AssemblyLinearVelocity)
if Jys.Magnitude>3 then
local PZF=Jys.Unit*math.min(Jys.Magnitude*0.85,18)
t4m[#t4m+1]={Mfp+PZF.X,FLB+PZF.Z,math.min(30,HRI),2}
end
end
local Aeq=BNS.lethal and 4 or(Oc6.chasing and 3 or 2)
t4m[#t4m+1]={Mfp,FLB,BNS.lethal and HRI+10 or HRI,Aeq}
elseif BNS.kind=="gourdy"then
t4m[#t4m+1]={Mfp,FLB,12,1}
elseif BNS.noChase then
t4m[#t4m+1]={Mfp,FLB,12,1.5}
end
end
for AVJ,Ly0 in ipairs(pnw())do t4m[#t4m+1]={Ly0.X,Ly0.Z,30,1.5}end

local ZHM=false
for FVl,BDG in ipairs(JT6().list)do if BDG.p.kind=="squirm"then ZHM=true end end
if ZHM then
for y9Z,BkQ in ipairs({"SquirmCeilingZone","CeilingZone_Center","CeilingZone","CeilingZone_Wall"})do
for IDj,iVr in ipairs(L8B:GetTagged(BkQ))do
if iVr:IsA("BasePart")then t4m[#t4m+1]={iVr.Position.X,iVr.Position.Z,22,2.5}end
end
end
end
return t4m
end

go2=function()
local SLb={}
local ket=BBX()
for aGi,tOs in ipairs(ket and ket:GetChildren()or{})do
if tOs.Name=="FlowerField"then
local Zoz=tOs:FindFirstChild("TriggerZone")
if Zoz and Zoz:IsA("BasePart")then SLb[#SLb+1]=Zoz end
end
end
for AB4,C4L in ipairs(workspace:GetChildren())do
if C4L:IsA("BasePart")and(C4L.Name=="BassieChunkSlowZone"or C4L.Name=="BassieChunk")then SLb[#SLb+1]=C4L end
end
for dUG in pairs(SoG.blotHands)do
if dUG.Parent and dUG:IsDescendantOf(workspace)then SLb[#SLb+1]=dUG end
end
return SLb
end



local l0N=wNI()
local wSk=0
local VmM
local w6N,jpP=0,nil
local z2O
local function Zxg(hQ5,n0b)
local DRQ=NM9:FindFirstChild("Events")
DRQ=DRQ and DRQ:FindFirstChild(hQ5)
if DRQ and DRQ:IsA("RemoteEvent")then xY3(DRQ.OnClientEvent:Connect(function(...)pcall(n0b,...)end))end
end
Zxg("AnimateTower",function(RBt,cPJ)
if typeof(RBt)=="Instance"and type(cPJ)=="string"and(cPJ=="Windup"or cPJ=="Grab")then
l0N[RBt]={at=os.clock(),action=cPJ}
end
end)
Zxg("RenderObject",function(dis,GlP)
local IXF=typeof(dis)=="Instance"and dis.Name or tostring(dis)
if not IXF:find("Grab")then return end
local LgX,X53
if type(GlP)=="table"then
for SI5,tT7 in pairs(GlP)do
if typeof(tT7)=="Instance"then
if tT7==Z07()then X53=tT7 elseif tT7:IsDescendantOf(workspace)and tT7:FindFirstChild("HumanoidRootPart")and not X53 then LgX=LgX or tT7 end
end
end
end
if X53 and X53==Z07()then wSk,VmM=os.clock(),LgX end
end)
Zxg("BassieVFX",function(Vp1)
if type(Vp1)=="table"and Vp1.action=="attack_start"then
w6N=os.clock()
for dsF,yv4 in ipairs(JT6().list)do if yv4.p.kind=="line"then jpP=yv4.m end end
end
end)
Zxg("TwistedSquirmGrab",function(I5f)
if I5f=="GrabStart"then z2O=Z07()elseif I5f=="GrabEnd"then z2O=nil end
end)




do
local QjY={
Astro={label="Stamina support",reach=50,quiet=true,fresh=12},
Bassie={label="Supply runner",runner=true,loot="supplies",reach=32},
Blot={label="Decoy runner",runner=true,loot="tapes",quiet=true},
Bobette={label="Defensive support",reach=30,quiet=true,fresh=-18},
Boxten={label="Team extractor",fresh=38,groupWork=true},
Brightney={label="Cautious extractor",quiet=true,fresh=26,home=0.3},
Brusha={label="Machine support",fresh=48,reach=45},
Coal={label="Snow runner",runner=true,loot="supplies",wide=true},
Cocoa={label="Extraction support",fresh=32,loot="machine",reach=32},
Connie={label="Stealth extractor",quiet=true,home=0.65,fresh=36},
Cosmo={label="Field healer",reach=45,loot="heals",quiet=true},
Eclipse={label="Blackout runner",runner=true,fresh=-18,blackout=true},
Eggson={label="Machine primer",fresh=75,untouched=true},
Finn={label="Machine finisher",fresh=-52,wide=true},
Flutter={label="Mobile finisher",runner=true,wide=true,fresh=-24},
Flyte={label="Mobility support",runner=true,reach=28,fresh=20},
Gigi={label="Item extractor",quiet=true,shortDetour=true,fresh=24},
Ginger={label="Healing support",reach=48,loot="tapes",quiet=true},
Glisten={label="Mobile extractor",reach=64,fresh=50},
Goob={label="Rescue support",runner=true,reach=65,loot="escape"},
Gourdy={label="Close support",reach=15,fresh=44,shortDetour=true},
Looey={label="Adaptive runner",runner=true,lowHeart=true,fresh=-30},
Pebble={label="Distraction runner",runner=true,wide=true,loot="escape"},
Poppy={label="Recovery finisher",fresh=-20,loot="heals"},
RazzleDazzle={alternates=true},
Ribecca={label="Roaming extractor",wide=true,loot="machine",fresh=-12},
Rodger={label="Research scout",loot="research",home=0.35,fresh=22},
Rudie={label="Distance finisher",wide=true,fresh=-36,loot="stamina"},
Scraps={label="Grapple support",reach=70,home=0.4,loot="stamina"},
Shelly={label="Extraction support",reach=55,fresh=38,groupWork=true},
Shrimpo={label="Cautious survival",quiet=true,home=1.1,shortDetour=true},
Soulvester={label="Team protector",reach=55,quiet=true,home=0.65},
Sprout={label="Tape healer",reach=55,loot="tapes",fresh=-24},
Squirm={label="Fresh machines",fresh=60,quiet=true,shortDetour=true},
Teagan={label="Self-sustain",loot="tapes",fresh=-32,home=0.25},
Tisha={label="Speed support",runner=true,reach=34,fresh=-20},
Toodles={label="Utility scout",wide=true,loot="escape",fresh=-16},
Vee={label="Elevator extractor",home=1.8,prime=true,fresh=28,shortDetour=true},
Waxwell={label="Team runner",runner=true,reach=40,loot="stamina"},
Yatta={label="Machine specialist",fresh=58,loot="machine",shortDetour=true},
}
local ahG={label="Odd-floor runner",runner=true,wide=true,fresh=-40}
local ec8={label="Even-floor extractor",fresh=65,shortDetour=true}
local Pyi={}
function SoG.toonStyle()
local B1Q=Z07()
local AYQ=tostring(B1Q and B1Q:GetAttribute("ToonName")or""):gsub("[%s&]",""):gsub("And","")
if AYQ=="Blott"then AYQ="Blot"end
if AYQ:lower()=="razzleanddazzle"then AYQ="RazzleDazzle"end
local zfB=QjY[AYQ]or Pyi
if zfB.alternates then zfB=(tonumber(Kd4("Floor"))or 1)%2==1 and ahG or ec8 end
return zfB,AYQ
end
SoG.lootTypes={
heals={HealthKit=true,Bandage=true},tapes={Tape=true},research={ResearchCapsule=true},
machine={JumperCable=true,Valve=true,Instructions=true,BonBon=true,ExtractionSpeedCandy=true},
stamina={Pop=true,PopBottle=true,ProteinBar=true,StaminaCandy=true},
escape={SmokeBomb=true,EjectButton=true,SpeedCandy=true},
supplies={HealthKit=true,Bandage=true,JumperCable=true,Valve=true},
}
end



local a8H={mode="none",untilT=0,on=false,reason=""}


function a8H.unlimited(Oon)
return Oon~=nil and Oon:GetAttribute("InfiniteStamina")==true
end
local function KO8(RKI,xd8)

local di1={none=0,treadmill=1,panic=2,flee=3,emergency=4}
if RKI=="panic"then a8H.panicUntil=os.clock()+(xd8 or 0.35)end
if a8H.mode~="none"and os.clock()<a8H.untilT and(di1[a8H.mode]or 0)>(di1[RKI]or 0)then return end
a8H.mode,a8H.untilT=RKI,os.clock()+(xd8 or 0.35)
end
local Ard=15


do
local yU0={walk=1,run=1,native={},active={}}
a8H.trinkets=yU0
local WRH,p81,ZHn={},{},{}
local ISV,H7i,vGx,kVm
local KUW,ckf=0,0
local aSo={None=true,[""]=true,ChristmasPresent=true,Tape=true,Tapes=true,
ResearchCapsule=true,Capsule=true}
local function D0p()
for UIs,dgt in pairs(p81)do dgt:Disconnect()end
table.clear(p81)
table.clear(WRH)
table.clear(ZHn)
end
function yU0.reset()
D0p()
ISV,H7i,vGx,kVm=nil,nil,nil,nil
KUW,ckf=0,0
yU0.walk,yU0.run=1,1
table.clear(yU0.active)
table.clear(yU0.native)
end
local function OVD(dGk)
local SLE=dGk:FindFirstChild("Inventory")
for dgc=1,4 do
local VnG=SLE and SLE:FindFirstChild("Slot"..dgc)
if WRH[dgc]~=VnG then
if p81[dgc]then p81[dgc]:Disconnect();p81[dgc]=nil end
WRH[dgc]=VnG
if VnG then
p81[dgc]=VnG.Changed:Connect(function(BgN)
if WRH[dgc]~=VnG or not Imo or not J4c.TrBone or Z07()~=dGk or not Kd4("FloorActive")
or yU0.native.Bone or type(BgN)~="string"or aSo[BgN]then return end

ZHn[#ZHn+1]={expires=os.clock()+4}
end)
end
end
end
end
local function s0g(Qk5)
local ltO=Qk5:FindFirstChild("Trinkets")
table.clear(yU0.native)
for e2M=1,2 do
local Hcg=ltO and ltO:FindFirstChild("Trinket"..e2M)
local uF2=Hcg and Hcg.Value or Qk5:GetAttribute("EquippedTrinket"..e2M)
if type(uF2)=="string"and uF2~=""and uF2~="None"then
uF2=uF2:gsub("%s+","")
yU0.native[uF2=="SpeedyShoes"and"SpeedShoes"or uF2]=true
end
end
end
function yU0.enabled()
return J4c.TrPinkBow or J4c.TrSpeedShoes or J4c.TrDogPlush or J4c.TrClownHorn or J4c.TrRibbonSpool
or J4c.TrVanityMirror or J4c.TrPullToy or J4c.TrAlarm or J4c.TrBone
end
function yU0.update(Ylb,AeQ)
if not Ylb or not yU0.enabled()then
if ISV then yU0.reset()end
return false
end
if ISV~=Ylb then yU0.reset();ISV=Ylb end
s0g(Ylb)
local ZS7=tonumber(Kd4("Floor"))or 0
local dCo,CZX=Kd4("FloorActive")==true,Kd4("Panic")==true
if not dCo or kVm~=ZS7 then
KUW,ckf=0,0
table.clear(ZHn)
end

if dCo and H7i==false and J4c.TrPullToy and not yU0.native.PullToy then KUW=AeQ+10 end
if dCo and CZX and vGx==false and J4c.TrAlarm and not yU0.native.Alarm then ckf=AeQ+10 end
H7i,vGx,kVm=dCo,CZX,ZS7
if not J4c.TrPullToy or yU0.native.PullToy then KUW=0 end
if not J4c.TrAlarm or yU0.native.Alarm then ckf=0 end
local CJu=dCo and J4c.TrBone and not yU0.native.Bone
if CJu then OVD(Ylb)elseif next(WRH)or#ZHn>0 then D0p()end
local Tef,vz8=yU0.active,yU0.native
table.clear(Tef)
yU0.walk,yU0.run=1,1
if not dCo then return false end
Tef.PinkBow=J4c.TrPinkBow and not vz8.PinkBow
Tef.SpeedShoes=J4c.TrSpeedShoes and not vz8.SpeedShoes
Tef.DogPlush=J4c.TrDogPlush and not vz8.DogPlush
Tef.ClownHorn=J4c.TrClownHorn and not vz8.ClownHorn and ZS7>0 and ZS7%2==1
Tef.RibbonSpool=J4c.TrRibbonSpool and not vz8.RibbonSpool and ZS7>0 and ZS7%2==0
Tef.VanityMirror=J4c.TrVanityMirror and not vz8.VanityMirror and CZX
Tef.PullToy=AeQ<KUW
Tef.Alarm=AeQ<ckf
local OIV=(Tef.SpeedShoes and 1.05 or 1)*((Tef.ClownHorn or Tef.RibbonSpool)and 1.1 or 1)
if Tef.PullToy then OIV*=1.25 end
if Tef.Alarm then OIV*=1.25 end
local nH3=OIV*(Tef.DogPlush and 1.1 or 1)
local tFM=OIV*(Tef.PinkBow and 1.075 or 1)*(Tef.VanityMirror and 1.3 or 1)
if#ZHn>0 then
local JAS=(urx("RunSpeed")or 0)*(urx("RunSpeedModifier")or 1)*tFM
local bno=1
for Jhu=#ZHn,1,-1 do
if AeQ>=ZHn[Jhu].expires then table.remove(ZHn,Jhu)end
end
for Arl,iBy in ipairs(ZHn)do
if not iBy.factor then
local mYF=JAS*bno
iBy.factor=mYF>0 and math.clamp(40/mYF,1,1.25)or 1
end
bno*=iBy.factor
end
if JAS>0 then bno=math.min(bno,math.max(1,40/JAS))end
Tef.Bone=bno>1
nH3*=bno
tFM*=bno
end
yU0.walk,yU0.run=nH3,tFM
return nH3>1 or tFM>1
end
end
function a8H.runSpeed()
return math.min(75,(urx("RunSpeed")or 24)*(urx("RunSpeedModifier")or 1)*a8H.trinkets.run)
end
E0m.clearTrinkets=a8H.trinkets.reset
local KDo=0
local function UQL()
if E0m.travelTween then return false,"travel"end
local LUz,Qk2=urx("CurrentStamina")or 0,urx("Stamina")or 100
local rhc,UIS,xLK=Z07(),BT4(),YSX()
if not(rhc and UIS and xLK and xLK.Health>0)then return false,"dead"end
if rhc:GetAttribute("StaminaFatigued")or rhc:GetAttribute("TreadmillDazed")then return false,"fatigued"end
if not cAd and not a8H.boosted and not urx("Sprinting")and xLK.WalkSpeed>0 and not rhc:GetAttribute("IceSkatingMode")then
Ard=xLK.WalkSpeed
end
local qsj=os.clock()<a8H.untilT and a8H.mode or"none"
if E0m.input:GetFocusedTextBox()or(not J4c.Autoplay and not(J4c.AutoTreadmill and qsj=="treadmill"))then
return false,"manual"
end

local C2Z=iMs(UIS.AssemblyLinearVelocity).Magnitude>3 or qA5
if C2Z then KDo=os.clock()end
if qsj~="treadmill"and os.clock()-KDo>0.4 then return false,"still"end
if a8H.unlimited(rhc)then
local hOn=rhc:FindFirstChild("Decoding")
if qsj=="treadmill"or(C2Z and not(hOn and hOn.Value)and not urx("InElevator"))then
return true,"infinite stamina"
end
return false,"idle"
end
if qsj=="emergency"then return LUz>1,"dodge"end
if os.clock()<(a8H.panicUntil or 0)then
local ozT=JT6()
local swU=ozT.chaseD<32 or(ozT.seen and ozT.nearest<24)
local pi8=math.min(J4c.StaminaReserve,Qk2*0.9)
if swU then return LUz>3,"elevator escape"end
if a8H.deadline then return LUz>6,"doors closing"end

if LUz<=pi8 then a8H.saving=true
elseif LUz>=math.min(Qk2,pi8+15)then a8H.saving=false end
if a8H.saving then return false,"saving stamina"end
return LUz>6,"to elevator"
end
if qsj=="flee"then
local Rhp=JT6()
local ig7=Rhp.chaser or cHA(Rhp)
local f5F=Ard
if not ig7 then

for k3v,LJO in ipairs(Rhp.list)do
if LJO.sees and LJO.d<32 and LJO.p.run>f5F+0.5 then return LUz>1,"spotted"end
end
return false,"not chased"
end


local jMQ=math.max(ig7.speed-f5F,ig7.rate or 0)
local T8T=ig7.d-ig7.p.kill-1.5
if T8T<4 then return LUz>1,"on top of us"end



local xV9=math.min(J4c.StaminaReserve,Qk2*0.8)
if ig7.p.run>f5F+0.5 then
if ig7.sees then a8H.seenAt=os.clock()end
local GDU=os.clock()-(a8H.seenAt or 0)<1.5

if GDU and T8T<(a8H.on and 55 or 40)and(LUz>xV9 or(T8T<10 and LUz>2))then return true,"breaking away"end
end


local oAl=LUz>xV9 or(T8T<10 and LUz>2)
if ig7.sees and T8T<24 and jMQ>-1 then return oAl,"seen close"end
if ig7.sees and T8T<40 and(ig7.rate or 0)>2 then return oAl,"gaining"end
if jMQ<=0.25 then return false,"outwalking"end
local bLx=T8T/jMQ

local GHF=a8H.on and 8 or 5
if ig7.p.lethal then GHF+=3 end
if bLx>GHF then return false,("safe %.1fs"):format(bLx)end
if LUz<4 and bLx>1.2 then return false,"saving last stamina"end
return true,("closing %.1fs"):format(bLx)
end
if qsj=="panic"then return false,"walking"end
if qsj=="treadmill"then
local p2v=JT6().nearest
local RDT=math.min(Qk2*0.9,math.max(0,J4c.StaminaReserve*(p2v<80 and 1 or 0.4)))
if a8H.resting then
if LUz>=math.min(Qk2,RDT+35)then a8H.resting=false end
elseif LUz<=RDT then
a8H.resting=true
end
return not a8H.resting,a8H.resting and"resting"or"treadmill"
end
return false,"walking"
end

do
local YfA,THn=false,false
local Evi,iY5,Hmm,Ze6
local function qzT()
return math.min(75,(urx("WalkSpeed")or 0)*(urx("SpeedModifier")or 1)),
math.min(75,(urx("RunSpeed")or 0)*(urx("RunSpeedModifier")or 1))
end
local function L8v(YD5,oCE)
if YD5:GetAttribute("StaminaFatigued")then return false end
local HqI=YD5:GetAttribute("PredictedSprinting")
if type(HqI)~="boolean"then HqI=urx("Sprinting")end
if type(HqI)=="boolean"then return HqI end
return oCE
end


local BWn,DMZ,BlH
local function rNR()
if BlH then BlH:Disconnect()end
if DMZ then DMZ:Destroy()end
BWn,DMZ,BlH=nil,nil,nil
end
local function EZK()
local Ta6=udE:FindFirstChild("PlayerGui")
local clj=Ta6 and Ta6:FindFirstChild("ScreenGui")
local Vyi=clj and clj:FindFirstChild("SprintIcon")
if Vyi==BWn and(not Vyi or DMZ.Parent==clj)then return end
rNR()
if not Vyi or not Vyi:IsA("GuiObject")then return end
local O4G=Vyi:Clone()
if not O4G then return end
BWn,DMZ=Vyi,O4G
O4G.Name,O4G.Active,O4G.Selectable="VeeSprintIcon",false,false
O4G.Visible=not Vyi.Visible
O4G.Parent=clj
BlH=Vyi:GetPropertyChangedSignal("Visible"):Connect(function()
if DMZ==O4G then O4G.Visible=not Vyi.Visible end
end)
end
local function FGi()
if DMZ then rNR()end
if Evi and Evi.Parent and Evi.WalkSpeed==Hmm then


local DDk=Evi.Parent
if DDk==Z07()and not DDk:GetAttribute("IceSkatingMode")then
local MS0,ds9=qzT()
local xf1=L8v(DDk,Ze6)and ds9 or MS0
if xf1>0 then iY5=xf1 end
if MS0>0 then Ard=MS0 end
end
Evi.WalkSpeed=iY5
end
Evi,iY5,Hmm,Ze6=nil,nil,nil,nil
a8H.boosted=false
end
function E0m.resetBoost()
YfA=false
FGi()
end
xY3(E0m.input.WindowFocusReleased:Connect(function()
THn=true
E0m.resetBoost()
end))
xY3(E0m.input.WindowFocused:Connect(function()THn=false end))

function a8H.touch(ZnN)
if not Imo or not J4c.SprintBoost or not E0m.input.TouchEnabled
or not ZnN or ZnN.UserInputType~=Enum.UserInputType.Touch then return end
YfA=not YfA
if a8H.refreshTouch then a8H.refreshTouch()end
end
local function RuA()

if not cAd and E0m.input:IsKeyDown(Enum.KeyCode.LeftShift)then return true end
if J4c.Autoplay and not(a8H.mode=="treadmill"and os.clock()<a8H.untilT)then
if os.clock()<a8H.untilT then return true end
local mT1,CoG=Z07(),BT4()
local vDR=mT1 and mT1:FindFirstChild("Decoding")
if CoG and not urx("InElevator")and not(vDR and vDR.Value)
and(qA5 or iMs(CoG.AssemblyLinearVelocity).Magnitude>3)then
return true
end
end
if not E0m.input.TouchEnabled then YfA=false;return false end
if YfA then return true end
local JTc=udE:FindFirstChild("PlayerGui")
local qrT=JTc and JTc:FindFirstChild("HUD")
local s3v=qrT and qrT:FindFirstChild("MobileControls")
local Prd=s3v and s3v:FindFirstChild("Sprint")
return Prd and Prd.Visible and Prd:GetAttribute("Active")==true
end
function a8H.updateBoost()
local vOc=a8H.trinkets
local wPu=Z07()
local Uc8=vOc.update(wPu,os.clock())
local dzS=not THn and not E0m.input:GetFocusedTextBox()
if not J4c.SprintBoost or not dzS then YfA=false end
local TNa=J4c.SprintBoost and dzS and RuA()
if not(Uc8 or TNa)or E0m.travelTween or not Kd4("FloorActive")then FGi();return false end
local Lma,jy9=YSX(),BT4()
if Evi~=Lma then FGi()end
if not Lma or not jy9 or not wPu or Lma.Health<=0 or Lma.Sit or Lma.PlatformStand or jy9.Anchored
or Lma.WalkSpeed<=0 or wPu:GetAttribute("IceSkatingMode")or wPu:GetAttribute("TreadmillDazed")
or wPu:FindFirstChild("BoxAbilityActive")or urx("InElevator")
or(a8H.mode=="treadmill"and os.clock()<a8H.untilT)then
FGi();return false
end
local F6p=wPu:FindFirstChild("Decoding")
if F6p and F6p.Value then FGi();return false end
local sqO,J0E=qzT()
if sqO<=0 or J0E<=0 then FGi();return false end
local Zj9=Lma.WalkSpeed
local Uh7
if Evi and Zj9==Hmm then
Uh7=L8v(wPu,Ze6)
else

FGi()
if math.abs(Zj9-sqO)<=0.05 then Uh7=false
elseif math.abs(Zj9-J0E)<=0.05 then Uh7=true
else return false end
end
local Bym=Uh7 and J0E or sqO
local IeF=math.min(75,sqO*vOc.walk)
local DPD=math.min(75,J0E*vOc.run)
local iTB=TNa and not Uh7 and DPD>IeF or false
local pki=(iTB or Uh7)and DPD or IeF
Ard=IeF
if pki==Bym and not iTB then
FGi()
return false
end
Evi,iY5,Ze6=Lma,Bym,Uh7
if math.abs(Zj9-pki)>0.0001 then Lma.WalkSpeed=pki end
Hmm=Lma.WalkSpeed
a8H.boosted=iTB
if iTB then EZK()elseif DMZ then rNR()end
return iTB
end
function a8H.touchActive()return YfA end
end


do
local Rb0,q85,xek
local Fxr="inf / inf"
local BVd,VwZ,P8v
local Y9h={}
local function IuZ(eyq)
local OuW=Y9h[eyq]
if not OuW then return end
Y9h[eyq]=nil
if OuW.copy.Parent then OuW.copy:Destroy()end
if OuW.fill.Parent then OuW.fill.Visible=OuW.visible end
end
local function vPV(HBv)
if not BVd or HBv.Parent~=BVd or not HBv.Name:match("^Bar%d+$")then return end
local MIL=HBv:FindFirstChild("Fill")
local Lpr=Y9h[HBv]
if Lpr and Lpr.fill==MIL and Lpr.copy.Parent==HBv then return end
if Lpr then IuZ(HBv)end
if not MIL or not MIL:IsA("GuiObject")then return end

local k5j=BVd:FindFirstChild("Template")
local LpW=k5j and k5j:FindFirstChild("Fill")or MIL
local cmF=LpW:Clone()
if not cmF then return end
local z4q=cmF:FindFirstChild("Display")
for Okp,HuV in ipairs(z4q and z4q:GetDescendants()or{})do
local Jhr=HuV:IsA("ImageLabel")and HuV:FindFirstChildOfClass("UIGradient")
if Jhr then
Jhr.Offset=Vector2.new(0.5,0)
HuV.Visible=true
cmF.Name,cmF.Visible="VeeFullStamina",true
Y9h[HBv]={copy=cmF,fill=MIL,visible=MIL.Visible}
cmF.Parent=HBv
MIL.Visible=false
return
end
end
cmF:Destroy()
end
function E0m.restoreStamina()
if VwZ then VwZ:Disconnect();VwZ=nil end
if P8v then P8v:Disconnect();P8v=nil end
BVd=nil
for PpN in pairs(Y9h)do IuZ(PpN)end
if q85 then q85:Disconnect();q85=nil end
if Rb0 and Rb0.Parent and Rb0.Text==Fxr then Rb0.Text=xek end
Rb0,xek=nil,nil
end
function a8H.syncStamina()
if not Imo or not J4c.SprintBoost then
if Rb0 or BVd then E0m.restoreStamina()end
return
end
local xoO=udE:FindFirstChild("PlayerGui")
local aZP=xoO and xoO:FindFirstChild("HUD")
local ebb=aZP and aZP:FindFirstChild("LeftStatus")
local mQj=ebb and ebb:FindFirstChild("Stamina")
local unC=mQj and mQj:FindFirstChild("Label")
local fLV=mQj and mQj:FindFirstChild("Bars")
if unC and not unC:IsA("TextLabel")then unC=nil end
if unC~=Rb0 or fLV~=BVd then
E0m.restoreStamina()
BVd=fLV
if BVd then
VwZ=BVd.ChildAdded:Connect(vPV)
P8v=BVd.ChildRemoved:Connect(IuZ)
end
if unC then
Rb0,xek=unC,unC.Text
q85=unC:GetPropertyChangedSignal("Text"):Connect(function()
if Rb0~=unC or not Imo or not J4c.SprintBoost or unC.Text==Fxr then return end
xek=unC.Text
unC.Text=Fxr
end)
unC.Text=Fxr
end
end

if BVd then
for l23,VDp in ipairs(BVd:GetChildren())do vPV(VDp)end
end
end
end
do
local LfM=0
local c6c=0
xY3(SGO.Heartbeat:Connect(function()
if os.clock()-c6c<0.08 then return end
c6c=os.clock()
if c6c>=LfM then
LfM=c6c+0.25
a8H.syncStamina()
end
if a8H.refreshTouch then a8H.refreshTouch()end
if a8H.updateBoost()then
wPK(false)
a8H.on,a8H.reason=true,"Infinite Stamina"
return
end
local pdb,VuK=UQL()
a8H.on,a8H.reason=pdb,VuK
wPK(pdb)
end))
end



local iuQ=CTN_NO_VIRTUALIZE(function(Q7Y,fIV,f4j)
local vYf,YcT=BT4(),Mnh
if not(vYf and YcT and YcT.room==BBX())then return nil end
local yMs=fmE(Q7Y)
local oCv=vYf.Position
local qfg=PZy(YcT)
if not qfg then return nil end
local FUB,tlo=feh(YcT,oCv)
local Uhj,Z05
for h1O=3,fIV,2.5 do
for NDZ=0,15 do
local BdG=NDZ/16*math.pi*2
local EDe=Vector3.new(oCv.X+math.cos(BdG)*h1O,oCv.Y,oCv.Z+math.sin(BdG)*h1O)
local BiU,Ao1=feh(YcT,EDe)
local jfM=Ao1*YcT.w+BiU
if qfg[jfM]and not YcT.solid[jfM]and mu1(YcT,FUB,tlo,BiU,Ao1)then
local VgD=iMs(EDe-yMs)
local Esa=h1O-VgD.Magnitude*0.15
if f4j and VgD.Magnitude>0.1 and math.abs(VgD.Unit:Dot(f4j))>0.8 then Esa+=6 end
if(not Z05 or Esa<Z05)and pog(yMs,Vector3.new(EDe.X,oCv.Y+1.5,EDe.Z))then
Uhj,Z05=EDe,Esa
end
end
end
if Uhj then return Uhj end
end
end)
local function hH1(W8J,cX3,Aj7)
if not W8J then return false end
Gtx=os.clock()+cX3
mNs({{Position=W8J}})
KO8("emergency",cX3)
epi=Aj7
return true
end

local i3y=function()end
local function kkX()
local YqV=Z07()
local srP=YqV and YqV:FindFirstChild("Decoding")

return srP~=nil and typeof(srP.Value)=="Instance"and srP.Value:IsDescendantOf(workspace)
end

local function hQW()
local XHj=Z07()
local gC6=XHj and XHj:FindFirstChild("Inventory")
local I3X={}
for VE0=1,4 do
local NSD=gC6 and gC6:FindFirstChild("Slot"..VE0)
I3X[VE0]=NSD and NSD.Value~="None"and NSD.Value~=""and NSD.Value or nil
end
return I3X
end
local function DEj()
for Ooq,vdT in pairs(hQW())do if vdT then return true end end
return false
end

local Z6L=wNI()
local function ojJ(kt8,AKk)
if not J4c.MonsterAlerts then return end
if os.clock()-(Z6L[kt8]or 0)<6 then return end
Z6L[kt8]=os.clock()
urY(syU(kt8).name,AKk,"Threat")
end


do
local vsV,P8q=0,0
local function ers()
local N8A=BT4()
if not(N8A and Hrq())then return end
local Y5n=J4c.Autoplay

local KGr=Z07()
if Y5n and KGr and(z2O==KGr or KGr:GetAttribute("GrabbedBySquirm"))then
a8H.squirmSide=not a8H.squirmSide
cHn(a8H.squirmSide and Enum.KeyCode.A or Enum.KeyCode.D,0.03)
Iqk="Escaping Squirm"
return
end
local Xhs=os.clock()
if Y5n and JT6().chaser then KO8("flee",0.25)end
for PTK,o5s in ipairs(JT6().list)do
local J0G,IPe=o5s.m,o5s.p

if IPe.kind=="ranged"and o5s.d<IPe.vision*1.25 then
local TA9=l0N[J0G]
local ywt=TA9 and Xhs-TA9.at<1.4
local BB5=J0G:FindFirstChild("Grabbing")
local eQn=(BB5 and BB5.Value)or(VmM==J0G and Xhs-wSk<0.6)
if(ywt or eQn)and evL(J0G,N8A.Position,1.15)then
if J0G.Name~="GigiMonster"or DEj()then
ojJ(J0G,eQn and"Grab incoming - hiding!"or"Winding up - breaking LOS")
if Y5n and Xhs-P8q>0.4 then
P8q=Xhs
if kkX()then i3y()end
hH1(iuQ(J0G,eQn and 9 or 16),eQn and 0.7 or 1.4,"Breaking "..IPe.name.."'s line of sight")
end
end
end
elseif IPe.kind=="trap"and l0N[J0G]and Xhs-l0N[J0G].at<0.7
and not o5s.busy and(o5s.target==nil or o5s.target==udE or o5s.target==KGr)
and(o5s.chasing or(o5s.sees and o5s.d<math.min(IPe.vision,45)))then
ojJ(J0G,"Tendril under you - move!")
if Y5n and not ZFc()then
if kkX()then i3y()end
KO8("emergency",0.85)
local M8v=iMs(N8A.Position-o5s.pos)
M8v=M8v.Magnitude>0.1 and M8v.Unit or Vector3.new(1,0,0)
local dl5=Vector3.new(-M8v.Z,0,M8v.X)
local OMs=(M8v+dl5).Unit
hH1(N8A.Position+OMs*8,0.75,"Stepping off Sprout's tendril")
end
elseif IPe.kind=="debuff"and l0N[J0G]and Xhs-l0N[J0G].at<0.5 and o5s.sees then
ojJ(J0G,"Ability aimed at you")
if Y5n and not ZFc()then hH1(iuQ(J0G,12),1.0,"Hiding from "..IPe.name)end
elseif IPe.kind=="howl"and J0G:GetAttribute("_Howling")and o5s.d<120 then
ojJ(J0G,"Howled - everything is coming")
end
if J0G:GetAttribute("_LungeWindup")and o5s.chasing then
if Y5n then KO8("emergency",1.4)end
ojJ(J0G,"Lunging!")
end
end

if Xhs-w6N<0.9 and Xhs-vsV>1 and jpP and jpP.Parent then
vsV=Xhs
local vHY=mix(jpP)
if K1g(vHY,N8A.Position)<75 then
ojJ(jpP,"Vine attack - cutting sideways")
if Y5n then
local C3d=iMs(N8A.Position-vHY)
C3d=C3d.Magnitude>0.1 and C3d.Unit or Vector3.new(1,0,0)
local Fqe
for Em2,w1e in ipairs({1,-1})do
local s9i=Vector3.new(-C3d.Z,0,C3d.X)*w1e
local bVD=N8A.Position+s9i*9-C3d*2
local RKS=Mnh
if RKS then
local kpO,KA5=feh(RKS,bVD)
local bns,eJK=feh(RKS,N8A.Position)
if not RKS.solid[KA5*RKS.w+kpO]and mu1(RKS,bns,eJK,kpO,KA5)then
if not Fqe or Lr0(bVD)>Lr0(Fqe)then Fqe=bVD end
end
end
end
hH1(Fqe or iuQ(jpP,12,C3d),1.1,"Dodging Bassie's vines")
end
end
end
end
E0m.spawn(function()
while Imo do
local X29,hZa=pcall(ers)
if not X29 then E0m.fault("Reflex",hZa)LR4.DandyHubReflexError=hZa end
task.wait(0.05)
end
end)
end


local function Plf(wbA)
for KSm,E2I in ipairs(JT6().list)do
if E2I.p.zone and K1g(E2I.pos,wbA)<E2I.p.zone+6 then return E2I end
end
end

local nYF=0
local function XsD()
local XHq=BT4()
if not XHq then return false end
local C61=JT6()
local yMD=J4c.FleeRange+(J4c.PlayMode=="Survivalist"and 12 or 0)+(SoG.isIced()and 10 or 0)
if C61.chaser or Plf(XHq.Position)then nYF=os.clock()return true end
if C61.seen then
for Juo,IDd in ipairs(C61.list)do
if IDd.sees and not IDd.busy and IDd.d<=math.max(yMD,IDd.p.instant*E5I()+6)then
nYF=os.clock()
return true
end
end
end

local jO1=udE:FindFirstChildOfClass("PlayerGui")
local lbp=jO1 and jO1:FindFirstChild("TwistedStareGui")
if C61.recalling and not C61.seen and not C61.chaser then
SoG.staredAt,nYF,SoG.leaveFleeUntil=nil,-10,nil
elseif lbp and(not lbp:IsA("ScreenGui")or lbp.Enabled)and lbp~=SoG.lastStare then
SoG.staredAt=os.clock()
end
SoG.lastStare=lbp
if os.clock()-(SoG.staredAt or-9)<3 then nYF=os.clock()return true end
if C61.recallNear and C61.recallNear.d<18 then return true end
if SoG.handNear(XHq.Position,3)then return true end

if os.clock()-nYF<1.2 and C61.nearest<yMD*1.1 then return true end
for djP,XRx in ipairs(C61.list)do



if XRx.recalled then continue end
local NMZ=false
if XRx.busy then
if SoG.isLabs()then
local toi=XRx.target
local FcK=typeof(toi)=="Instance"and toi:IsA("Model")and toi:GetPivot().Position
if XRx.d<=math.min(16,yMD)then NMZ=XRx.approach>4 or(FcK and K1g(FcK,XHq.Position)<12)end

if XRx.flip and XRx.d<=math.min(26,yMD)and XRx.approach>2 then NMZ=true end
else
NMZ=XRx.d<=12 or(XRx.d<=math.min(24,yMD)and XRx.approach>14)
end
end
if not o7x(XRx.m,XRx.p)and(not XRx.busy or NMZ)then
if XRx.p.lethal and XRx.d<math.max(yMD,35)then return true end
if XRx.p.kind=="dioda"and(XRx.m:GetAttribute("DiodaSubject")==udE.Name or XRx.m:GetAttribute("DiodaLockAt")~=nil or XRx.m:GetAttribute("DiodaBoltAt")~=nil or XRx.m:GetAttribute("DiodaSmashAt")~=nil)then
local Cef=tonumber(XRx.m:GetAttribute("DiodaStrikeRadius"))or 8
if XRx.d<math.max(yMD,Cef+22)then return true end
end

if XRx.d<yMD*1.15 and XRx.approach>4 then return true end


if XRx.d<yMD then
local nQf=iMs(XRx.m:GetPivot().LookVector)
local mnZ=iMs(XHq.Position-XRx.pos)
local z4O=mnZ.Magnitude<0.1 or nQf.Magnitude<0.1 or nQf.Unit:Dot(mnZ.Unit)>=(XRx.p.los or 0.2)
local rYG=math.min(yMD,XRx.p.instant*E5I()+4)
if z4O or XRx.d<rYG then return true end
end
end
end
return false
end

local function lvI(JA2,ciq,pbH)
if next(SoG.blotHands)and SoG.handNear(JA2,3)then return-math.huge end
if SoG.inClosedElevator(JA2)then return-math.huge end
local snh=SoG.thinkDepth()
local Jc2=SoG.thinkHorizon()

local oyi=-K1g(JA2,ciq.Position)*0.25
local Mfy=math.huge
for pSy,bpv in ipairs(JT6().list)do
if bpv.busy then
local bLb=snh>=2 and SoG.predictPos(bpv,Jc2*0.7)or bpv.pos
if K1g(bpv.pos,JA2)<12 or(snh>=2 and K1g(bLb,JA2)<12)then return-math.huge end
elseif not o7x(bpv.m,bpv.p)then
local pR9=K1g(bpv.pos,JA2)
local hZG=snh>=2 and K1g(SoG.predictPos(bpv,Jc2),JA2)or pR9
local p8a=math.min(pR9,hZG)
Mfy=math.min(Mfy,p8a/math.max(0.5,bpv.p.vision/60))
if bpv.p.zone and p8a<bpv.p.zone+8 then return-math.huge end
if evL(bpv.m,JA2,1.05)then oyi-=bpv.p.lethal and 140 or 70 end
end
end
if Mfy<16 then return-math.huge end
oyi+=math.min(Mfy,90)*0.6
local Zrt,fDw
if pbH then
if snh>=3 and not pbH.ordered then
Zrt,fDw=SoG.bestDistractor(ciq.Position)
end


local IiF=snh>=2 and SoG.predictPos(pbH,Jc2*0.6)or pbH.pos
if K1g(JA2,ciq.Position)<10 or K1g(JA2,pbH.pos)<pbH.d then return-math.huge end

if pbH.p.kind=="ranged"and pbH.d<36 and K1g(JA2,pbH.pos)<math.max(pbH.d+6,26)then
return-math.huge
end
if snh>=2 and K1g(JA2,IiF)<math.min(pbH.d,16)then return-math.huge end
local yjS=iMs(JA2-ciq.Position)
local rPd=iMs(IiF-ciq.Position)
if yjS.Magnitude>0.1 and rPd.Magnitude>0.1 then
local omd=yjS.Unit:Dot(rPd.Unit)

if pbH.d<55 and omd>-0.1 then return-math.huge end
if omd>0.35 then oyi-=90 end
end


if fDw then
local nga=K1g(JA2,fDw)
if nga<=22 and K1g(JA2,pbH.pos)>K1g(fDw,pbH.pos)+1 then
oyi+=(26-nga)*5.5
elseif nga<K1g(ciq.Position,fDw)then
oyi+=math.min(35,(K1g(ciq.Position,fDw)-nga)*1.4)
end
end
end

if SoG.recentFlee then
local eNY=os.clock()
for w1Y,mzX in ipairs(SoG.recentFlee)do
if eNY-mzX.t<3.5 and K1g(JA2,mzX.p)<12 then
oyi-=120
end
end
end
local l7j=Sea(JA2)
if l7j<35 and not(fDw and K1g(JA2,fDw)<=22)then
oyi-=(35-l7j)*5
end
return oyi
end


local function mae(HJE,j0G,XFj,jS8)
local nfX=iMs(XFj-j0G)
local i0F=iMs(HJE[2].Position-j0G)
local RJD=0
if i0F.Magnitude>0.5 and nfX.Magnitude>0.1 then RJD=math.max(0,i0F.Unit:Dot(nfX.Unit))end
local zLT,hQy=0,j0G
local FCX=SoG.isIced()and 18 or 12
for jnr=2,#HJE do
local gAz=HJE[jnr].Position
local p38=iMs(gAz-hQy)
local VHQ=p38.Magnitude
local pa2=math.max(1,math.ceil(VHQ/3))
for Ns4=1,pa2 do
local CR6=hQy+p38*(Ns4/pa2)
local mkT=K1g(CR6,XFj)
RJD=math.max(RJD,(jS8-mkT)/math.max(jS8,8))
if mkT<FCX then return 1 end
end
zLT+=VHQ
hQy=Vector3.new(gAz.X,j0G.Y,gAz.Z)
if zLT>45 then break end
end
return RJD
end



function SoG.pocketCell(Kxe,Ua3)
local mQq=math.round((Ua3.X-Kxe.minX)/sfM)
local UBx=math.round((Ua3.Z-Kxe.minZ)/sfM)
if mQq<0 or UBx<0 or mQq>=Kxe.w or UBx>=Kxe.h then return end
local blW=UBx*Kxe.w+mQq
local JZq=Kxe.gy[blW]
if not JZq or math.abs(Ua3.Y-JZq)>6 then return end
return blW
end
function SoG.checkPocket(bnQ,uxW)
local cZM=Mnh
if not cZM or cZM.room~=BBX()then return end
local QZO=SoG.pocketCell(cZM,bnQ.Position)
if not QZO or cZM.solid[QZO]then return end
local Pcg,Srt=QZO%cZM.w,QZO//cZM.w
local OB9=iMs(uxW.pos-bnQ.Position)
if OB9.Magnitude<1 then return end
OB9=OB9.Unit
local MD8,wDQ={QZO},{[QZO]=true}
local wHh=1
while wHh<=#MD8 do
local ZL4=MD8[wHh]
wHh+=1
local vXq,vmz=ZL4%cZM.w,ZL4//cZM.w
for ng2,Mmo in ipairs(vuH)do
local iRT,iL7=vXq+Mmo[1],vmz+Mmo[2]
if iRT<0 or iRT>=cZM.w or iL7<0 or iL7>=cZM.h then continue end
local QTv=iL7*cZM.w+iRT
local PTN,D1z=(iRT-Pcg)*sfM,(iL7-Srt)*sfM
if wDQ[QTv]or PTN*OB9.X+D1z*OB9.Z>4 then continue end
if cZM.solid[QTv]or cZM.solid[vmz*cZM.w+iRT]or cZM.solid[iL7*cZM.w+vXq]or not kl3(cZM,ZL4,QTv)then continue end
if PTN*PTN+D1z*D1z>=144 then return end
wDQ[QTv]=true
MD8[#MD8+1]=QTv
end
end
cZM.chasePockets=cZM.chasePockets or{}
local s7R=SoG.pocketMemory
if not s7R or s7R.room~=cZM.room then
s7R={room=cZM.room,cells={}}
SoG.pocketMemory=s7R
end
for Hdq,tso in ipairs(MD8)do
if not cZM.chasePockets[tso]then
cZM.chasePockets[tso]=true
table.insert(s7R.cells,nro(cZM,tso,0))
end
end
end

function SoG.inPocket(cCs,C9o)
if not cCs or not cCs.chasePockets then return false end
local kHh=SoG.pocketCell(cCs,C9o)
return kHh~=nil and cCs.chasePockets[kHh]==true
end


local function Yuk(dMe)
local BPw,ErB=Mnh,BT4()
if not(BPw and ErB)then return nil end
local CVY,lnR=wnt(BPw,feh(BPw,ErB.Position))
if not CVY then return nil end
local Ueu=lnR*BPw.w+CVY
local fh5,KGv
for upE=0,15 do
local cfB=upE*math.pi/8
local SJF,eIH=math.cos(cfB),math.sin(cfB)
local pc7,wBo=nil,Ueu
for IzZ=1,14 do
local pkj,zD5=math.round(CVY+SJF*IzZ),math.round(lnR+eIH*IzZ)
if pkj<0 or zD5<0 or pkj>=BPw.w or zD5>=BPw.h then break end
local u8d=zD5*BPw.w+pkj
if BPw.solid[u8d]or(BPw.reach and not BPw.reach[u8d])or(u8d~=wBo and not kl3(BPw,wBo,u8d))then break end
pc7,wBo=u8d,u8d
end
if pc7 then
local g26=nro(BPw,pc7)
local D9A=K1g(g26,ErB.Position)
if D9A>=8 and mu1(BPw,CVY,lnR,pc7%BPw.w,pc7//BPw.w)and not SoG.inClosedElevator(g26)then
local fJO=K1g(g26,dMe)+D9A*0.2-(SoG.inPocket(BPw,g26)and 8 or 0)
if not KGv or fJO>KGv then fh5,KGv=g26,fJO end
end
end
end
return fh5 and{{Position=nro(BPw,Ueu)},{Position=fh5}}
end












SoG.quickAway=function(eZR)
local bL4=BT4()
if not bL4 then return false end
local haB=Mnh


if haB and haB.room==BBX()and not(next(SoG.blotHands)and SoG.handNear(bL4.Position,3))then
local MCT=Yuk(eZR)
if MCT then mNs(MCT)return true end
end
local OBk=Z07()
local C26=RaycastParams.new()
C26.FilterType=Enum.RaycastFilterType.Exclude
local Yqb={OBk}
if TNM()then Yqb[#Yqb+1]=TNM()end
C26.FilterDescendantsInstances=Yqb
C26.RespectCanCollide=true
local brp=iMs(bL4.Position-eZR)
brp=brp.Magnitude>0.1 and brp.Unit or Vector3.new(1,0,0)
local zvo,XW6
for Q1b=0,15 do
local VeO=Q1b*math.pi/8
local BMu=Vector3.new(math.cos(VeO),0,math.sin(VeO))
local WAg=workspace:Raycast(bL4.Position,BMu*16,C26)or workspace:Raycast(bL4.Position-Vector3.new(0,1.5,0),BMu*16,C26)
local QHl=WAg and math.max(0,(WAg.Position-bL4.Position).Magnitude-2.5)or 16
if QHl>=6 and not SoG.handBlocked(bL4.Position,bL4.Position+BMu*QHl)then
local ZKF=BMu:Dot(brp)*10+QHl*0.4
if not XW6 or ZKF>XW6 then zvo,XW6=bL4.Position+BMu*QHl,ZKF end
end
end
if zvo then mNs({{Position=zvo}})return true end
return false
end
local uEh=CTN_NO_VIRTUALIZE(function(moL)
local MIW,kV6=Mnh,BT4()
if not(MIW and kV6 and MIW.room==BBX()and moL and moL.m.Parent)then return nil end
local qU1,CUG=wnt(MIW,feh(MIW,kV6.Position))
if not qU1 then return nil end
local WXc,Z01,E0c,rYp,RXv,xko=MIW.w,MIW.h,MIW.solid,MIW.soft,MIW.hazard,MIW.gy
local aIO=(J4c.SprintBoost or a8H.unlimited(Z07()))and math.huge or(urx("CurrentStamina")or 0)
local kJv=a8H.runSpeed()
local qXR=math.max(aIO>12 and kJv or Ard,8)
local hth=math.max(moL.speed,moL.rate or 0,8)
local Vqj,qY1,tX3=moL.pos,fmE(moL.m),moL.p.kill+2.5
local GLX={}


local ABj={}
for ZsS,f9E in ipairs(JT6().list)do
if f9E.m~=moL.m and not o7x(f9E.m,f9E.p)and f9E.d<150 then
GLX[#GLX+1]=f9E
local eqA=SoG.isLabs()
local Q0g=eqA and f9E.busy and(f9E.d<25 or(f9E.flip and f9E.d<45))
if Q0g or(not f9E.busy and f9E.d<90 and(f9E.chasing or f9E.m:GetAttribute("_PackRole")or f9E.m:GetAttribute("CutOffFlank")or(f9E.rate or 0)>4))then
ABj[#ABj+1]={pos=f9E.pos,s=math.max(f9E.speed,f9E.p.run,8),k=f9E.p.kill+2.5}
end
end
end
local TYc=CUG*WXc+qU1
local sNg=SoG.isLabs()
local YMg,GuT,urJ={[TYc]=0},{},{}
local lpA,SWU,YIl={0},{TYc},1
local TSt={}
local AL4=SoG.toonStyle()
local rdU=YSX()
local V9L=AL4.runner and rdU and rdU.Health>=2 and aIO>35 and qXR>hth and#IM5()>0
local y8U=SoG.thinkDepth()
local jnz=({18,26,32,38})[y8U]or 32
local E1h,uI5=SoG.searchSlice(MIW.room,MIW),0
while YIl>0 do
if uI5%48==0 and not E1h()then return nil end
uI5+=1
local WZO=SWU[1]
local BsN,kTa=lpA[YIl],SWU[YIl]
lpA[YIl],SWU[YIl]=nil,nil
YIl-=1
if YIl>0 then
local Ldq=1
while true do
local L7X=Ldq*2
if L7X>YIl then break end
if L7X<YIl and lpA[L7X+1]<lpA[L7X]then L7X+=1 end
if lpA[L7X]>=BsN then break end
lpA[Ldq],SWU[Ldq]=lpA[L7X],SWU[L7X]
Ldq=L7X
end
lpA[Ldq],SWU[Ldq]=BsN,kTa
end
if not urJ[WZO]then
urJ[WZO]=true
local bwz=YMg[WZO]
local CY2,Ms8=WZO%WXc,WZO//WXc
local Z6W=Vector3.new(MIW.minX+CY2*sfM,xko[WZO]or kV6.Position.Y-3,MIW.minZ+Ms8*sfM)
local w8p=bwz*sfM/qXR
local lot=(K1g(Z6W,Vqj)-tX3)/hth-w8p
for wQ5,UtI in ipairs(ABj)do
lot=math.min(lot,(K1g(Z6W,UtI.pos)-UtI.k)/UtI.s-w8p)
end
local dFj=WZO==TYc or lot>0.35

if dFj and WZO~=TYc and SoG.inClosedElevator(Z6W)then dFj=false end
if dFj and WZO~=TYc then
for JDe,TEh in ipairs(GLX)do
if K1g(TEh.pos,Z6W)<(TEh.busy and(sNg and 13 or 8)or 16)then dFj=false break end
end
end
if dFj then
if bwz>=3 and not SoG.handNear(Z6W,1)then


local lwY=0
local zwu=SoG.want
local kdI=iMs(Z6W-kV6.Position)
if zwu and kdI.Magnitude>0.5 then lwY=(1-zwu:Dot(kdI.Unit))*0.25 end

TSt[#TSt+1]={id=WZO,p=Z6W,s=(V9L and math.max(0,30-Sea(Z6W))*0.06 or 0)+w8p-math.min(lot,3)*0.25+lwY+(MIW.chasePockets and MIW.chasePockets[WZO]and 4 or 0)}
end
if bwz<jnz then
local UeM=xko[WZO]
for gRy=1,8 do
local n7m=vuH[gRy]
local W4U,y6o=CY2+n7m[1],Ms8+n7m[2]
if W4U>=0 and y6o>=0 and W4U<WXc and y6o<Z01 then
local FBj=y6o*WXc+W4U
local yQE=xko[FBj]
if not urJ[FBj]and not E0c[FBj]and not E0c[Ms8*WXc+W4U]and not E0c[y6o*WXc+CY2]
and UeM and yQE and math.abs(UeM-yQE)<=AeX then
if next(SoG.blotHands)and SoG.handBlocked(nro(MIW,WZO),nro(MIW,FBj),1.5)then continue end
local hJe=bwz+n7m[3]+(rYp[FBj]and 1.5 or 0)+(RXv[FBj]and 15 or 0)
if hJe<(YMg[FBj]or math.huge)then
YMg[FBj],GuT[FBj]=hJe,WZO
YIl+=1
local rWV=YIl
while rWV>1 do
local gvp=rWV//2
if lpA[gvp]<=hJe then break end
lpA[rWV],SWU[rWV]=lpA[gvp],SWU[gvp]
rWV=gvp
end
lpA[rWV],SWU[rWV]=hJe,FBj
end
end
end
end
end
end
end
end
if not E1h()then return nil end
table.sort(TSt,function(yDi,uqI)return yDi.s<uqI.s end)


local function gb9(Ibd)
local ImL,G6P=(qY1.X-MIW.minX)/sfM,(qY1.Z-MIW.minZ)/sfM
local zdM,NO4=(Ibd.X-MIW.minX)/sfM,(Ibd.Z-MIW.minZ)/sfM
local JhY=math.ceil(math.max(math.abs(zdM-ImL),math.abs(NO4-G6P))*1.5)
for ilX=1,JhY-1 do
local IGJ=ilX/JhY
local lbI,MGy=math.round(ImL+(zdM-ImL)*IGJ),math.round(G6P+(NO4-G6P)*IGJ)
if lbI>=0 and MGy>=0 and lbI<WXc and MGy<Z01 and E0c[MGy*WXc+lbI]and xko[MGy*WXc+lbI]~=nil then return true end
end
return false
end
local function NBW(iF5)
local mRV,Cw0={},iF5
while Cw0 do mRV[#mRV+1]=Cw0 Cw0=GuT[Cw0]end
local aq2=#mRV
for lzH=1,aq2//2 do mRV[lzH],mRV[aq2+1-lzH]=mRV[aq2+1-lzH],mRV[lzH]end
local faW,UH3={{Position=nro(MIW,TYc)}},1
while UH3<aq2 do
local Fs5=math.min(aq2,UH3+50)
local fuO,P5L=mRV[UH3]%WXc,mRV[UH3]//WXc
while Fs5>UH3+1 and not mu1(MIW,fuO,P5L,mRV[Fs5]%WXc,mRV[Fs5]//WXc)do Fs5-=1 end
faW[#faW+1]={Position=nro(MIW,mRV[Fs5])}
UH3=Fs5
end
return nro(MIW,iF5),faW
end






local JHE,iUU,mbq=nil,0,false
local Y70=kV6.Position+Vector3.new(0,1.5,0)
local q67=qY1:Lerp(Y70,0.5)
local function dwN(PjF)
if not pog(qY1,PjF)then return false end

local YHm=iMs(PjF-qY1)
YHm=YHm.Magnitude>0.5 and YHm.Unit*math.min(8,YHm.Magnitude*0.5)or Vector3.zero
if not pog(qY1+YHm,PjF)then return false end
for cx3,CBG in ipairs(GLX)do
if evL(CBG.m,PjF,1.1)then return false end
end
return true
end


local qyz=SoG.jukeSpot
if qyz and not SoG.inPocket(MIW,qyz)and os.clock()-(SoG.jukeSpotAt or 0)<5 then
for MTr,Xpn in ipairs(TSt)do
if MTr%16==0 and not E1h()then return nil end
if K1g(Xpn.p,qyz)<1.5 then
if dwN(Vector3.new(Xpn.p.X,Xpn.p.Y+2.5,Xpn.p.Z))then JHE,mbq=Xpn,SoG.jukeDeep==true end
break
end
end
end
if not JHE then
local qBK=({28,56,90,130})[y8U]or 90
for S8G,LhP in ipairs(TSt)do
if S8G%24==0 and not E1h()then return nil end
local ARk=LhP.p
local G10=Vector3.new(ARk.X,ARk.Y+2.5,ARk.Z)
if iUU>qBK then break end
local dBn=gb9(ARk)
if dBn then iUU+=1 end
if dBn and dwN(G10)then
JHE=JHE or LhP
if pog(Y70,G10)and pog(q67,G10)then JHE,mbq=LhP,true break end
end
end
end


local wFG
if J4c.Handoff and not moL.ordered and not V9L then
local NMd,B1G=SoG.bestDistractor(kV6.Position)
if NMd and B1G then
local gAR=y8U>=4 and 18 or 14
for TT0,o6I in ipairs(TSt)do
if TT0%24==0 and not E1h()then return nil end
if K1g(o6I.p,B1G)<=gAR and K1g(o6I.p,Vqj)>K1g(B1G,Vqj)+1.5 then
wFG=o6I
break
end
end
end
end



if JHE and not mbq and kJv>hth+3 and aIO>40 then
JHE=nil
SoG.jukeSpot=nil
end
local ZBA,qZ8=JHE,mbq and"deep"or"hide"
if wFG and(not JHE or wFG.s<=JHE.s+1.5)then ZBA,qZ8=wFG,"handoff"end
if ZBA then
if not(SoG.jukeSpot and K1g(SoG.jukeSpot,ZBA.p)<1.5 and os.clock()-(SoG.jukeSpotAt or 0)<5)then SoG.jukeSpotAt=os.clock()end
SoG.jukeSpot,SoG.jukeDeep=ZBA.p,ZBA==JHE and mbq
SoG.jukeDbg=("%s t%d/%d"):format(qZ8,iUU,#TSt)
return NBW(ZBA.id)
end
SoG.jukeDbg=("j0/%d"):format(#TSt)
return nil
end)

local p6Z
do
local function sUE(rCW)
local hln=os.clock()
local UMT,caH=BBX(),BT4()
if not(UMT and caH)then return nil end
local n1e=JT6()
rCW=rCW or n1e.chaser
local Wxc=Mnh
if not Wxc or Wxc.room~=UMT then Wxc=vtC()end
local XJP=Wxc and PZy(Wxc)
if not XJP then return nil end
local uII=SoG.searchSlice(UMT,Wxc)

if rCW and rCW.d<90 and(rCW.sees or os.clock()-(a8H.seenAt or 0)<2)then
local Fy5,TCj=uEh(rCW)
if Fy5 then
SoG.plannedGoal,SoG.plannedPath,SoG.jukeAt=Fy5,TCj,os.clock()
SoG.fleeDbg="juke "..tostring(SoG.jukeDbg)
return Fy5
end
end
if not uII()then return nil end
local xbH={}
for RAG,ywu in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local p69=UMT:FindFirstChild(ywu)
for LHL,h46 in ipairs(p69 and p69:GetChildren()or{})do
if LHL%16==0 and not uII()then return nil end
local HIf=sg9(h46)
if HIf then
local ZUn,wzx=wnt(Wxc,feh(Wxc,HIf))
if ZUn and XJP[wzx*Wxc.w+ZUn]then xbH[#xbH+1]=HIf end
end
end
end
local uzm=SoG.thinkDepth()
local mYG=({25,45,65,90})[uzm]or 65
local TaF=({4,6,8,12})[uzm]or 8
local Z3v=math.clamp((tonumber(J4c.ThinkBudgetMs)or 14)*0.006,0.03,0.12)
for hAG=1,mYG do
local E1Z,wzs=math.random(0,Wxc.w-1),math.random(0,Wxc.h-1)
if XJP[wzs*Wxc.w+E1Z]then xbH[#xbH+1]=nro(Wxc,wzs*Wxc.w+E1Z)end
end

local PL9=rCW and rCW.m or dYX(caH.Position)
if PL9 then
local jcQ=iuQ(PL9,18)
if jcQ then xbH[#xbH+1]=jcQ end
end
local GDq={}
for YPd,ecA in ipairs(xbH)do
if YPd%8==0 and not uII()then return nil end
local dQu=lvI(ecA,caH,rCW)-(SoG.inPocket(Wxc,ecA)and 90 or 0)
if dQu>-math.huge then GDq[#GDq+1]={p=ecA,s=dQu}end
end
table.sort(GDq,function(WSD,YMp)return WSD.s>YMp.s end)
SoG.fleeDbg=("c%d s%d"):format(#xbH,#GDq)



local oLF=rCW
if not oLF then


for F4K,glD in ipairs(n1e.list)do
if glD.sees and glD.d<70 and(not oLF or glD.d<oLF.d)then oLF=glD end
end
end
if oLF and oLF.d<70 then
local T1Y,p2J
for Eoj=1,math.min(TaF,#GDq)do
if T1Y and os.clock()-hln>Z3v then break end
local XBt=NBR(GDq[Eoj].p)
if XBt and#XBt>=2 then
local Mk9=mae(XBt,caH.Position,oLF.pos,oLF.d)
if Mk9<0.2 then
SoG.plannedGoal,SoG.plannedPath=GDq[Eoj].p,XBt
return GDq[Eoj].p
end
if not p2J or Mk9<p2J then T1Y,p2J={GDq[Eoj].p,XBt},Mk9 end
end
end


if(not T1Y or p2J>0.25)and oLF.d<40 then
local iWr=Yuk(oLF.pos)
if iWr then
SoG.plannedGoal,SoG.plannedPath=iWr[2].Position,iWr
SoG.fleeDbg="straight away"
return iWr[2].Position
end
end
if T1Y then
SoG.plannedGoal,SoG.plannedPath=T1Y[1],T1Y[2]
return T1Y[1]
end
end
if#GDq==0 and oLF then



local Tnq={}
for xFP,XnN in ipairs(xbH)do
if xFP%8==0 and not uII()then return nil end
local MxT=K1g(XnN,oLF.pos)-oLF.d
if MxT>4 and K1g(XnN,caH.Position)>8 and not SoG.inClosedElevator(XnN)then Tnq[#Tnq+1]={p=XnN,s=MxT-K1g(XnN,caH.Position)*0.15-(SoG.inPocket(Wxc,XnN)and 20 or 0)}end
end
table.sort(Tnq,function(o17,k5y)return o17.s>k5y.s end)
local qRn,BiM
for SbI=1,math.min(TaF,#Tnq)do
if qRn and os.clock()-hln>Z3v then break end
local p8U=NBR(Tnq[SbI].p)
if p8U and#p8U>=2 then
local bmX=mae(p8U,caH.Position,oLF.pos,oLF.d)
if not BiM or bmX<BiM then qRn,BiM={Tnq[SbI].p,p8U},bmX end
if bmX<0.2 then break end
end
end
if qRn then
SoG.plannedGoal,SoG.plannedPath=qRn[1],qRn[2]
return qRn[1]
end
end
return GDq[1]and GDq[1].p
end


p6Z=function(Gup)
local s4l=os.clock()
SoG.noPfs=true
local ODa,CUu=pcall(sUE,Gup)
SoG.noPfs=false
SoG.fleeMs=math.floor((os.clock()-s4l)*1000)
if not ODa then error(CUu,0)end
return CUu
end
end

local function hHe()
local uHj,zjF=Kd4("GeneratorsCompleted"),Kd4("RequiredGenerators")
return type(uHj)=="number"and type(zjF)=="number"and zjF>0 and uHj>=zjF
end


local function bFP()
local xmZ=YSX()
if not xmZ or xmZ.Health<=1 then return false end
local lwo=JT6()
local function V1p(Hcq)
return not Hcq.recalled and not o7x(Hcq.m,Hcq.p)and Hcq.p.kind~="camper"and not Hcq.p.zone
end
local ll2=false
for DSB,uY1 in ipairs(lwo.list)do
if V1p(uY1)then ll2=true break end
end
if not ll2 then return false end
SoG.fleeing=true
local function Zon(V1Y,FNM,F0F,wOU)
if not(V1Y and#V1Y>=2)then return false end
local Lmd=iMs(F0F.pos-FNM)
local pov=iMs(V1Y[2].Position-FNM)
if pov.Magnitude>0.5 and Lmd.Magnitude>0.1 then
local ysp=F0F.d<16 and 0.15 or 0.35
if pov.Unit:Dot(Lmd.Unit)>ysp then return false end
end
local HyP,p3s=0,FNM
local fkO=F0F.d<14 and math.max(F0F.d-1.5,6)or 12
for laE=2,#V1Y do
local iju=V1Y[laE].Position
local oyw=iMs(iju-p3s)
local FAP=oyw.Magnitude
local sEV=math.max(1,math.ceil(FAP/3))
for TEy=1,sEV do
local fwh=p3s+oyw*(TEy/sEV)
local J6t=K1g(fwh,F0F.pos)
if J6t<fkO then return false end
if F0F.d>=14 and(F0F.d-J6t)/math.max(F0F.d,8)>0.28 then return false end
if F0F.d<14 and HyP+FAP*(TEy/sEV)>6 and J6t<F0F.d then return false end
for BJP,XFc in ipairs(wOU)do
if XFc.m~=F0F.m and not XFc.recalled and not o7x(XFc.m,XFc.p)then
local uWN=math.max(13,XFc.p.kill+6)
local akD=K1g(fwh,XFc.pos)
if akD<uWN and akD<XFc.d then return false end
end
end
end
HyP+=FAP
p3s=Vector3.new(iju.X,FNM.Y,iju.Z)
if HyP>45 then break end
end
return true
end
local function EzG(YdM,fs4,H7k)
local vZa=BBX()
if not vZa then return nil,nil end
local JKf=Mnh
if not JKf or JKf.room~=vZa then JKf=vtC()end
local vNe=JKf and PZy(JKf)
if not vNe then return nil,nil end
local xX0={}
for PM9,o9U in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local ZlO=vZa:FindFirstChild(o9U)
for dOF,E4L in ipairs(ZlO and ZlO:GetChildren()or{})do
local AbN=sg9(E4L)
if AbN then
local qXK,R3X=wnt(JKf,feh(JKf,AbN))
if qXK and vNe[R3X*JKf.w+qXK]then xX0[#xX0+1]=AbN end
end
end
end
for PeW=1,60 do
local ShP,qBl=math.random(0,JKf.w-1),math.random(0,JKf.h-1)
if vNe[qBl*JKf.w+ShP]then xX0[#xX0+1]=nro(JKf,qBl*JKf.w+ShP)end
end
local Kz0=SoG.openGenerators()
local QOq=iMs(YdM.AssemblyLinearVelocity)
local Pl6=QOq.Magnitude>3 and QOq.Unit or nil
local MX8=iMs(fs4.pos-YdM.Position)
local Od5=MX8.Magnitude>0.5 and MX8.Unit or nil
local Ar6={}
for kdU,M3e in ipairs(xX0)do
if SoG.handNear(M3e,4)or SoG.inClosedElevator(M3e)or Plf(M3e)then continue end
local Wkg=K1g(M3e,YdM.Position)
if Wkg<16 or Wkg>68 then continue end
local OQW=K1g(M3e,fs4.pos)
if OQW<math.max(18,fs4.p.kill+11)then continue end
local EO7=90
for VRx,Wt2 in ipairs(H7k)do
if Wt2.m~=fs4.m and not Wt2.recalled and not o7x(Wt2.m,Wt2.p)then
EO7=math.min(EO7,K1g(M3e,Wt2.pos))
end
end
if EO7<14 then continue end

local CGD=math.min(Sea(M3e),90)
local ohO=50
for w87,Jp8 in ipairs(Kz0)do
local sC5=SoG.genPrompt(Jp8)
if sC5 then ohO=math.min(ohO,K1g(M3e,sC5.Position))end
end

local ftR=-math.abs(OQW-36)*1.2
local bu7=-math.abs(Wkg-30)*0.5
local kI7=EO7<26 and(26-EO7)*4.5 or 0
local QY4=iMs(M3e-YdM.Position).Unit
local Lsc=Pl6 and(QY4:Dot(Pl6)*18)or 0
local aq4=Od5 and(math.max(0,QY4:Dot(Od5))*35)or 0
local SnT=CGD*2.2+ohO*0.8+ftR+bu7+Lsc-kI7-aq4-(SoG.inPocket(JKf,M3e)and 140 or 0)
Ar6[#Ar6+1]={p=M3e,s=SnT}
end
table.sort(Ar6,function(bvr,xOb)return bvr.s>xOb.s end)
SoG.noPfs=true
local dv9,OZ5
for Wf9=1,math.min(10,#Ar6)do
local enc=NBR(Ar6[Wf9].p)
if Zon(enc,YdM.Position,fs4,H7k)then
dv9,OZ5=Ar6[Wf9].p,enc
break
end
end
SoG.noPfs=false
if dv9 then return dv9,OZ5 end
local JOK=Yuk(fs4.pos)
if JOK then return JOK[2].Position,JOK end
return nil,nil
end
local Mmf,K84,Dk3=nil,0,nil
local Goy,rwG=nil,0
local yek=math.random()<0.5 and 1 or-1
while Imo and J4c.Autoplay and J4c.PlayMode=="Distractor"do
local nrz,fZn=BT4(),YSX()
if not(nrz and fZn and fZn.Health>1)then break end
if hHe()or SoG.departureSeconds()or urx("InElevator")or not Kd4("FloorActive")then break end
if ZFc()then task.wait(0.05)continue end
local DQl=SoG.handNear(nrz.Position,3)
if DQl then
Iqk="Avoiding Blot's hand"
zyP()
if SoG.quickAway(DQl.Position)then task.wait(0.25)end
continue
end
local uOr=os.clock()
local Ipt=JT6()
local wA9=Ipt.chaser or cHA(Ipt)


if not wA9 then
for K1y,kyl in ipairs(Ipt.list)do
if not kyl.recalled and not o7x(kyl.m,kyl.p)then
local b2j=kyl.d<=math.max(19,kyl.p.kill+11)
local mEB=not kyl.busy and kyl.sees and kyl.d<math.max(32,kyl.p.vision)
if(b2j or mEB)and(not wA9 or kyl.d<wA9.d)then
wA9=kyl
end
end
end
end
if wA9 then
Goy,rwG=wA9.m,uOr
elseif Goy and uOr-rwG<2.2 then
for e6k,PxZ in ipairs(Ipt.list)do
if PxZ.m==Goy and V1p(PxZ)and not PxZ.busy and PxZ.d<55 then
wA9=PxZ
break
end
end
end
if wA9 then
if Dk3~="kite"then
Dk3,Mmf,K84="kite",nil,0
if wA9.d<22 then SoG.quickAway(wA9.pos)end
end
Iqk="Distracting "..wA9.p.name
epi=("Kiting away from team (%d st)"):format(math.floor(wA9.d))
if wA9.d<math.max(15,wA9.p.kill+8)then
KO8("emergency",0.35)
elseif wA9.d<24 or wA9.speed>Ard+0.5 or wA9.approach>Ard-1 then
KO8("flee",0.35)
end
local AXS=Mmf and K1g(Mmf,nrz.Position)<14
local vJv=SoG.stuck>0.25 and uOr-K84>0.25
if not Mmf or AXS or vJv or uOr-K84>0.5 or not SoG.points then
K84=uOr
if AXS or vJv then SoG.checkPocket(nrz,wA9)end
local aDa,A9Y=EzG(nrz,wA9,Ipt.list)
if aDa then
Mmf=aDa
mNs(A9Y or{{Position=aDa}})
else
Mmf=nil
SoG.quickAway(wA9.pos)
end
end

local UFK=SoG.points
local Eoa=UFK and UFK[#UFK]and K1g(UFK[#UFK].Position,nrz.Position)or 0
if Eoa<5 then
Mmf=nil
SoG.quickAway(wA9.pos)
end
else
if Dk3~="pull"then
Dk3,Mmf,K84="pull",nil,0
end

local oz9,nmR
local fzc=IM5()
for aYc,UGQ in ipairs(Ipt.list)do
if V1p(UGQ)then
local JMn=120
for grV,Z8H in ipairs(fzc)do
JMn=math.min(JMn,K1g(UGQ.pos,Z8H.pos))
end
local WEB=(UGQ.busy and 120 or 0)+(120-JMn)-UGQ.d*0.45
if not nmR or WEB>nmR then oz9,nmR=UGQ,WEB end
end
end
if not oz9 then break end
Iqk="Pulling "..oz9.p.name
epi=oz9.busy and"Taking aggro off teammate"or"Drawing Twisted attention"
if oz9.d<24 then KO8("flee",0.3)end
local hPY=SoG.stuck>0.3 and uOr-K84>0.25
if hPY then yek=-yek end
local PVi=Mmf and K1g(Mmf,nrz.Position)<6
if uOr-K84>0.4 or not SoG.points or PVi or hPY then
K84=uOr
local ZPJ=iMs(nrz.Position-oz9.pos)
local F4k=ZPJ.Magnitude>0.1 and ZPJ.Unit or Vector3.new(1,0,0)
local QkG
if oz9.d>26 then

QkG=oz9.pos+F4k*20
else

local Mpf=Vector3.new(-F4k.Z,0,F4k.X)*yek
QkG=oz9.pos+F4k*20+Mpf*14
end
SoG.noPfs=Mnh~=nil and Mnh.room==BBX()
local QPe=NBR(QkG)
SoG.noPfs=false
if QPe and#QPe>=2 then
Mmf=QPe[#QPe].Position
mNs(QPe)
elseif oz9.d<=26 then
yek=-yek
Mmf=nil
SoG.quickAway(oz9.pos)
else
Mmf=QkG
mNs({{Position=QkG}})
end
end
end
task.wait(0.08)
end
zyP()
SoG.fleeing=false
return true
end


local function JWM()
SoG.fleeing=true
local TcK=JT6()
local G3f=TcK.chaser or cHA(TcK)
local pbg=BT4()
local Nha=pbg and SoG.handNear(pbg.Position,3)
if Nha then
Iqk="Avoiding Blot’s hand"
zyP()
if SoG.quickAway(Nha.Position)then task.wait(0.25)end
SoG.fleeing=false
return
end
if SoG.soloReady and SoG.soloReady()and SoG.soloFlee and SoG.soloFlee()then
SoG.fleeing=false
return
end
if not G3f then
for MQG,A8y in ipairs(TcK.list)do
if not A8y.recalled and not A8y.busy and not o7x(A8y.m,A8y.p)and A8y.d<J4c.FleeRange and(not G3f or A8y.d<G3f.d)then G3f=A8y end
end
end
if G3f and(G3f.chasing or G3f.sees or G3f.d<math.max(J4c.FleeRange,35))then
SoG.quickAway(G3f.pos)
if G3f.chasing or G3f.sees then KO8("flee",0.6)end
end
if pbg and TcK.recallNear and not cHA(TcK)and not TcK.chaser and not TcK.seen and TcK.recallNear.d<18 and not Plf(pbg.Position)then
Iqk="Clearing recall route"
if SoG.quickAway(TcK.recallNear.pos)then task.wait(0.25)end
SoG.fleeing=false
return
end
local Aow,Itj=p6Z(TcK.chaser or cHA(TcK)),0
if not Aow and G3f and pbg then
local Ovu=Yuk(G3f.pos)
if Ovu then
mNs(Ovu)
task.wait(0.25)
else
SoG.quickAway(G3f.pos)
task.wait(0.2)
end
SoG.fleeing=false
return
end
local SQ8,f4B=0,os.clock()
local xfr=os.clock()
while Imo and J4c.Autoplay and Aow do
local CTG=BT4()
if not CTG then break end
if ZFc()then task.wait(0.05)continue end
local Nrt=JT6()
local k7S=Nrt.chaser or cHA(Nrt)
local Vjz,sAH=Nrt.seen,k7S~=nil
if SoG.handNear(CTG.Position,3)then break end
if Nrt.recalling and not Vjz and not sAH and not Plf(CTG.Position)then
if Nrt.recallNear.d<18 then
Iqk="Clearing recall route"
zyP()
if SoG.quickAway(Nrt.recallNear.pos)then task.wait(0.25)end
SoG.fleeing=false
return
elseif not XsD()then break end
end


if hHe()and(not k7S or k7S.d>18 or os.clock()-f4B>2)then break end
if Vjz or sAH then xfr=os.clock()end
local Sm4=K1g(Aow,CTG.Position)<4
if Sm4 then
SoG.recentFlee=SoG.recentFlee or{}
table.insert(SoG.recentFlee,1,{p=CTG.Position,t=os.clock()})
while#SoG.recentFlee>5 do table.remove(SoG.recentFlee)end
end
Iqk=(Sm4 and not Vjz and not sAH)and"Hiding"or(sAH and"Escaping "..k7S.p.name or"Evading")
if sAH or(Vjz and Nrt.nearest<40)then KO8("flee",0.3)end

local j1F=0
for qoi,jBE in ipairs(Nrt.list)do
if not o7x(jBE.m,jBE.p)and jBE.d<65 then
j1F=math.max(j1F,SoG.empoweredTier(jBE.m))
end
end
local HnG=1.2+j1F*0.45+(SoG.isIced()and 0.4 or 0)
local lft=os.clock()-xfr
local JL6=Nrt.nearest
if not sAH and not Vjz and not Plf(CTG.Position)and(JL6>J4c.FleeRange or lft>HnG)then
SQ8+=0.08
if SQ8>0.8 and lft>HnG then break end
else
SQ8=0
end
if not sAH and not Vjz and lft>HnG and not XsD()then break end
local F12=SoG.handNear(Aow,1)or dYX(Aow,1.05)~=nil or Lr0(Aow)<(SoG.isIced()and 22 or 16)or Sea(Aow)<20
if Sm4 and not Vjz and not sAH and not F12 and lft<HnG then
zyP()
else


local JmA=sAH and SoG.jukeAt and os.clock()-SoG.jukeAt<3
local gsa=os.clock()-Itj
local GJL=SoG.stuck>0.25 and gsa>0.25
if gsa>(JmA and 0.4 or 0.6)or not SoG.points or GJL then
Itj=os.clock()


local yPk=sAH and K1g(Aow,CTG.Position)<(JmA and 7 or 14)
if k7S and(yPk or GJL or Sm4)then SoG.checkPocket(CTG,k7S)end
if F12 or Sm4 or yPk or GJL then
if k7S and k7S.p.kind=="ranged"and k7S.d<34 then
SoG.jukeSpot=nil
end
Aow=p6Z(k7S)or Aow
end
local Nxy=(SoG.plannedGoal==Aow and SoG.plannedPath)or NBR(Aow)
SoG.plannedGoal,SoG.plannedPath=nil,nil
if Nxy and k7S and k7S.d<30 and#Nxy>=2 then

local xR8=iMs(Nxy[math.min(#Nxy,2)].Position-CTG.Position)
local N5V=iMs(k7S.pos-CTG.Position)
if xR8.Magnitude>1 and N5V.Magnitude>0.5 and xR8.Unit:Dot(N5V.Unit)>0.3 then
local E8F=Yuk(k7S.pos)
if E8F then Nxy,Aow=E8F,E8F[2].Position end
end
end
if Nxy then mNs(Nxy)else Aow=p6Z(k7S)or Aow end
end
end

local PX4
for h2f,eAq in ipairs(Nrt.list)do
if not eAq.recalled and not o7x(eAq.m,eAq.p)and(not PX4 or eAq.d<PX4.d)then PX4=eAq end
end
PX4=k7S or PX4
if PX4 and PX4.d<(k7S and 35 or 20)then
local bgd=SoG.points
local l1w=bgd and bgd[#bgd]and K1g(bgd[#bgd].Position,CTG.Position)or 0
if l1w<4 then
local B2U=Yuk(PX4.pos)
if B2U then mNs(B2U)SoG.emergency=(SoG.emergency or 0)+1 end
end
end
task.wait(0.08)
end
SoG.fleeing=false
zyP()
end



do
local bpq={}
function E0m.logReport(MpA,uBY)
if not J4c.RecordDiagnostics or type(isfile)~="function"then return end
pcall(function()
if not isfile(MpA)then bpq[MpA]=0 end
if bpq[MpA]==nil then bpq[MpA]=#readfile(MpA)end
local LrL=bpq[MpA]
if LrL==false then return end
if LrL+#uBY>4*1024*1024 then
bpq[MpA]=false
warn("[Vee's Controller] Log full: "..MpA..". Move it to start a new log.")
return
end
if LrL==0 then writefile(MpA,uBY)else appendfile(MpA,uBY)end
bpq[MpA]=LrL+#uBY
end)
end
end


E0m.spawn(function()
local R5S,xtK,e1P,vUx={},nil,nil,nil


local CcO,jKp,Pgf={},nil,os.clock()

SoG.focused=true
pcall(function()
local scx=game:GetService("UserInputService")
xY3(scx.WindowFocusReleased:Connect(function()SoG.focused=false end))
xY3(scx.WindowFocused:Connect(function()SoG.focused=true end))
end)
local iMH=0
local tK1,moG
while Imo do
pcall(function()
local Iyy,Mv5=YSX(),BT4()
if Z07()~=vUx then
vUx,xtK,e1P=Z07(),nil,nil
table.clear(R5S)
iMH=0
end
if not(Iyy and Mv5)then xtK,tK1=nil,nil return end
local Sg4=xtK
local jpF=xtK and Iyy.Health<xtK and Iyy.Health>=0 and xtK<=20
xtK=Iyy.Health
if jpF then urY("Hit",("%d hearts left"):format(Iyy.Health),"Threat")end
local VOK=(J4c.Autoplay or J4c.RecordDiagnostics)and JT6()
if jpF then
moG=E0m.generation
tK1=nil
E0m.react("hurt","Ouch. Cut to commercial!")
elseif not J4c.Autoplay or Iyy.Health<=0 then
tK1,moG=nil,nil
elseif moG==E0m.generation then
if not VOK.chaser or VOK.chaseD>VOK.chaser.p.kill+15 then moG=nil end
else
local dFH,Rq7=VOK.chaser,os.clock()
if tK1 and(tK1.version~=E0m.generation or Rq7-tK1.at>8)then tK1=nil end
if dFH and VOK.chaseD<dFH.p.kill+6 then
tK1={at=Rq7,version=E0m.generation,distance=dFH.p.kill+15}
elseif tK1 and VOK.nearest>tK1.distance then
tK1=nil
E0m.react("startled","That was WAY too close!")
end
end
if not J4c.RecordDiagnostics then
table.clear(CcO)
table.clear(R5S)
e1P,jKp,SoG.travelFailure=nil,nil,nil
return
end
local rja={}
for PvU,R3i in ipairs(VOK.list)do
rja[#rja+1]=("%s d=%d v=%.0f ap=%.1f%s%s"):format(R3i.p.name,R3i.d,R3i.speed,R3i.approach or 0,R3i.chasing and" CHASE"or"",R3i.sees and" SEES"or"")..(R3i.busy and" BUSY"or"")
end
local wcH,W7e=os.clock(),Mv5.Position
for PvX,XQZ in ipairs(SoG.handZones())do
rja[#rja+1]=("Hand d=%.1f keepout=%.1f"):format(K1g(W7e,XQZ.pos),XQZ.radius)
end
local M37=(e1P and wcH>e1P[1])and K1g(W7e,e1P[2])/(wcH-e1P[1])or 0
e1P={wcH,W7e}
local ORw=SoG.points and#SoG.points or 0
local aGm=SoG.points and SoG.points[#SoG.points]and K1g(SoG.points[#SoG.points].Position,W7e)or-1
R5S[#R5S+1]=("%.1f pos=%d,%d hp=%d st=%d sprint=%s(%s) status=%s machine=%s mv=%.1f nav=%d/%d goal=%.0f stuck=%.1f mhz=%d fd=%s em=%d sec=%s lw=%d fps=%s | %s"):format(wcH,W7e.X,W7e.Z,Iyy.Health,urx("CurrentStamina")or-1,
tostring(a8H.on),a8H.reason,Iqk,tostring(kkX()),M37,SoG.i or 0,ORw,aGm,SoG.stuck or 0,caB,tostring(SoG.fleeDbg).."/"..tostring(SoG.fleeMs or 0).."ms",SoG.emergency or 0,tostring(SoG.sector),Mnh and Mnh.learned or 0,tostring(F6I and F6I.cap),table.concat(rja,"; "))
if#R5S>40 then table.remove(R5S,1)end

if qA5 and M37<1 then iMH=(iMH or 0)+0.2 else iMH=0 end
if iMH>=0.6 and iMH<0.8 then
local smG,kZb=Z07(),{}
kZb[#kZb+1]=("ws=%.1f ps=%s anch=%s md=%.2f rekeys=%d sec=%s focus=%s"):format(Iyy.WalkSpeed,tostring(Iyy.PlatformStand),tostring(Mv5.Anchored),
Iyy.MoveDirection.Magnitude,SoG.rekeys or 0,tostring(SoG.sector),tostring(SoG.focused))
for nJK,NiA in pairs(smG and smG:GetAttributes()or{})do
local CX3=nJK:lower()
if CX3:find("dessa")or CX3:find("grab")or CX3:find("stun")or CX3:find("freez")or CX3:find("slow")or CX3:find("daze")or CX3:find("caught")or CX3:find("cage")or CX3:find("lock")then
kZb[#kZb+1]=nJK.."="..tostring(NiA)
end
end
CcO[#CcO+1]=("%.1f FROZE %s"):format(wcH,table.concat(kZb," "))
end
if SoG.travelFailure then
CcO[#CcO+1]=("%.1f Solo Auto · %s"):format(wcH,SoG.travelFailure)
SoG.travelFailure=nil
end
local lNJ=Iqk.."|"..epi
if lNJ~=jKp then
jKp=lNJ
CcO[#CcO+1]=("%.1f f%s pos=%d,%d hp=%d st=%d [%s] %s | %s"):format(wcH,tostring(Kd4("Floor")),W7e.X,W7e.Z,Iyy.Health,
urx("CurrentStamina")or-1,a8H.reason,Iqk,epi)
end
if#CcO>0 and wcH-Pgf>3 then
Pgf=wcH
local TWc=table.concat(CcO,"\n").."\n"
CcO={}
pcall(function()
if not SoG.traceSize then SoG.traceSize=(isfile and isfile("dandy_trace.log"))and#readfile("dandy_trace.log")or 0 end
if appendfile and SoG.traceSize>0 and SoG.traceSize<400000 then
appendfile("dandy_trace.log",TWc)
SoG.traceSize+=#TWc
else
writefile("dandy_trace.log",TWc)
SoG.traceSize=#TWc
end
end)
end


local zDY=VOK.chaser
if zDY and VOK.chaseD<zDY.p.kill+6 and wcH-(SoG.closeAt or-99)>15 then SoG.closeAt,SoG.closeWho=wcH,zDY.p.name end
if SoG.closeAt and not SoG.closeDone and wcH-SoG.closeAt>2 then
SoG.closeDone=SoG.closeAt
local bgZ=("==== CLOSE floor %s %s hp %d\n%s\n"):format(tostring(Kd4("Floor")),tostring(SoG.closeWho),Iyy.Health,table.concat(R5S,"\n"))
E0m.logReport("dandy_hits.log",bgZ)
end
if SoG.closeDone and SoG.closeDone~=SoG.closeAt then SoG.closeDone=nil end


if zDY then SoG.chaseFrom=SoG.chaseFrom or wcH else SoG.chaseFrom,SoG.chaseDump=nil,nil end
if SoG.chaseFrom and wcH-(SoG.chaseDump or SoG.chaseFrom)>=8 then
SoG.chaseDump=wcH
local AN5=("==== CHASE floor %s %s %ds in\n%s\n"):format(tostring(Kd4("Floor")),zDY.p.name,wcH-SoG.chaseFrom,table.concat(R5S,"\n"))
E0m.logReport("dandy_hits.log",AN5)
end

if jpF then
local uQC=("==== HIT floor %s hp %d->%d\n%s\n"):format(tostring(Kd4("Floor")),Sg4,Iyy.Health,table.concat(R5S,"\n"))
E0m.logReport("dandy_hits.log",uQC)
end
end)
task.wait(0.2)
end
end)









local function ERM(QAV)
local nWW=udE:FindFirstChildOfClass("PlayerGui")
return nWW and nWW:FindFirstChild(QAV)
end
local function Jwb()
local hai=ERM("ScreenGui")
return hai and hai:FindFirstChild("Menu")
end
local aTD={barFired=false,barCur=nil,barAt=nil,
circFired=false,circLast=nil,circV=0,tapAt=0,
fishLastY=nil,fishV=0,jumpAt=0,result=""}
Rcv="HUD"
pcall(function()
local eeW=require(NM9.SharedUtils.HudPort)
if type(eeW.get)~="function"then return end
local function yvx(Awv)
local qaX,w9G=pcall(eeW.get,Awv)
if qaX then return w9G end
return nil
end
aTD.hud,aTD.stopHud=yvx("Skillchecks"),yvx("StopGenerator")
end)
if not Imo then return end
local function yOY(bky,ZjD)
if type(bky)~="table"or type(bky.get)~="function"then return nil end
local cyc,fky=pcall(bky.get,bky,ZjD)
if cyc then return fky end
return nil
end
local function ZBH()
local pT5=yOY(aTD.hud,"horizontal")
return type(pT5)=="table"and pT5.sweepAt and pT5 or nil
end


local WbK
do
local cCh=wNI()
WbK=function(hNO,hZK)
local t9q=cCh[hNO]
local aPM=t9q and t9q[hZK]
if aPM and aPM.Parent and aPM:IsDescendantOf(hNO)then return aPM end
aPM=hNO:FindFirstChild(hZK,true)
if aPM then
t9q=t9q or{}
t9q[hZK]=aPM
cCh[hNO]=t9q
end
return aPM
end
end
function aTD.visible(Hmp)
if not Hmp then return false end
local JrM=Hmp
while JrM do
if JrM:IsA("GuiObject")and not JrM.Visible then return false end
if JrM:IsA("LayerCollector")then return JrM.Enabled end
JrM=JrM.Parent
end
return false
end
local function BvC()
local FQ4=ERM("CircleSkillCheckGui")
local E7d=FQ4 and WbK(FQ4,"SkillCheckFrame")
local xX1=E7d and E7d.Visible and E7d:FindFirstChild("Container")
if not xX1 then return nil end
local wsR,qTk,Hij=xX1:FindFirstChild("ShrinkingCircle"),xX1:FindFirstChild("YellowCircle"),xX1:FindFirstChild("CenterHole")
if wsR and qTk and Hij and aTD.visible(wsR)then return wsR,qTk,Hij,xX1:FindFirstChild("GreyCircle")end
end
local function S0b()
local W3J=ERM("TreadmillTapSkillCheckGui")
local PU7=W3J and WbK(W3J,"TapSkillCheckFrame")
return aTD.visible(PU7)and PU7 or nil
end
local ici
do
local km8,nPl
ici=function()
local Ibv=udE:FindFirstChildOfClass("PlayerGui")
if nPl and nPl.Parent and km8.Parent==Ibv and km8:GetAttribute("BarnabyArcadeSession")~=nil
and nPl:IsDescendantOf(km8)and aTD.visible(nPl)then
return nPl
end
km8,nPl=nil,nil



for EZU,ve3 in ipairs(Ibv and Ibv:GetChildren()or{})do
if ve3:GetAttribute("BarnabyArcadeSession")~=nil and(not ve3:IsA("LayerCollector")or ve3.Enabled)then
for rKZ,YGr in ipairs(ve3:GetDescendants())do
if YGr:IsA("WorldModel")and aTD.visible(YGr)then
for Zpx,w96 in ipairs(YGr:GetChildren())do
if w96:IsA("BasePart")and math.abs(w96.Position.X+13.5)<2 and w96.Size.Magnitude<2 then
km8,nPl=ve3,YGr
return YGr
end
end
end
end
end
end
end
end


local function xBP()
local Rk3=ERM("StealthLockGui")
if not Rk3 then return nil end
local M75,hO3=WbK(Rk3,"Key"),WbK(Rk3,"Pointer")
local vac=M75 and WbK(M75,"Tooth")
if M75 and hO3 and vac and aTD.visible(hO3)and aTD.visible(vac)then return vac,hO3 end
end
local function qmp()
return ZBH()~=nil or BvC()~=nil or S0b()~=nil or xBP()~=nil
end

local function pHS(e1k)
local n39=ZBH()
if n39~=aTD.barCur then aTD.barCur,aTD.barFired,aTD.barAt=n39,false,nil end
if not n39 or aTD.barFired then return end
if not aTD.barAt then
local hTh,POM=tonumber(n39.requiredStart),tonumber(n39.requiredSize)
local hW1,LAI=tonumber(n39.goldStart),tonumber(n39.goldSize)
local FBQ=(J4c.PlayMode=="AbsoluteGrind")and 100 or J4c.GoldRate
local EtM
if hW1 and LAI and math.random(100)<=FBQ then
EtM=hW1+LAI*(0.42+math.random()*0.16)
elseif hTh and POM then

local xS8=0.08+math.random()*0.17
EtM=hTh+POM*(math.random()<0.5 and xS8 or 1-xS8)
end
if not EtM then return end
aTD.barAt=n39.sweepAt+EtM*(tonumber(n39.sweepDuration)or 2)
end


local zEP=math.clamp(e1k,1/240,0.25)
if os.clock()+zEP>=aTD.barAt-zEP*0.5 then
aTD.barFired=true
aA9()
end
end

local function SfH(Ejx)
local UxU,Fqb,p9u,wYi=BvC()
if not UxU then aTD.circFired,aTD.circLast,aTD.circGood=false,nil,nil return end
local HBb=UxU.Size.X.Offset/2
local zHB,KBp=Fqb.Size.X.Offset/2,p9u.Size.X.Offset/2
if aTD.circLast and HBb>aTD.circLast+15 then aTD.circFired,aTD.circGood=false,nil end
local z3k=(J4c.PlayMode=="AbsoluteGrind")and 100 or J4c.GoldRate
if aTD.circGood==nil then aTD.circGood=wYi~=nil and math.random(100)>z3k end
if aTD.circLast and HBb<aTD.circLast and Ejx>0 then aTD.circV=aTD.circV*0.5+((aTD.circLast-HBb)/Ejx)*0.5 end
aTD.circLast=HBb
if aTD.circFired or HBb<=0 then return end

local fPN=(zHB+KBp-3)/2+0.5
if aTD.circGood and wYi then

local XxT=wYi.Size.X.Offset/2
if XxT>zHB+4 then fPN=(zHB+XxT)/2 end
end
local PCn=math.clamp(Ejx,1/240,0.25)

if HBb-aTD.circV*PCn<=fPN or(HBb<=zHB and HBb-aTD.circV*PCn*2<KBp-3)then
aTD.circFired=true
aA9()
end
end

local function ixq(lKo)
local GjE,AHY=xBP()
if not GjE then aTD.lockX=nil return end
local P1Z=GjE.AbsolutePosition.X+GjE.AbsoluteSize.X/2
local GCC=AHY.AbsolutePosition.X+AHY.AbsoluteSize.X/2
local uVI=os.clock()
if aTD.lockX and lKo>0 then
local Dhu=(P1Z-aTD.lockX)/lKo

aTD.lockV=(aTD.lockV and(Dhu>0)==(aTD.lockV>0))and aTD.lockV*0.5+Dhu*0.5 or Dhu
end
aTD.lockX=P1Z
local UHO=aTD.lockV
if not UHO or math.abs(UHO)<20 or uVI-(aTD.lockAt or 0)<0.15 then return end
local NNN=GCC-P1Z
local GPa=math.clamp(lKo,1/240,0.25)

local dXB=NNN/UHO
if(dXB>=0 and dXB<=GPa*1.5)or math.abs(NNN)<=2 then
aTD.lockAt=uVI
aA9()
end
end

local function Khj()
if not S0b()then return false end
if os.clock()-aTD.tapAt>0.07+math.random()*0.03 then
aTD.tapAt=os.clock()
aA9()
end
return true
end



local function oMv()
local lA5=Z07()
if lA5 and(lA5:GetAttribute("TreadmillMode")or lA5:GetAttribute("TreadmillForceMovement"))then return true end
local wbP=lA5 and lA5:FindFirstChild("Decoding")
local aW4=wbP and wbP.Value
local glX=typeof(aW4)=="Instance"and aW4:GetAttribute("MinigameType")
return type(glX)=="string"and glX:lower():find("treadmill")~=nil
end










local Uan,I05=-13.5,0.4
local function khh(D1b,Wml,cSy,aDM,xUo,Evg,zy7)

local uhc=math.clamp(zy7 or 1/60,1/120,1/20)
local XPq,t0G,Va0=0,Evg and 1 or-1,Evg and 0 or-9
local q1d=3600/(2*cSy)
while XPq<0.75 do
XPq+=uhc
if t0G==0 then Wml=math.max(math.max(Wml,0)+48,60)t0G=-1
elseif t0G>0 then t0G-=1 end
Wml=math.max(-120,Wml-cSy*uhc)
D1b+=Wml*uhc
if D1b>14.6 or D1b<-14.6 then return XPq end
local dJZ=xUo*XPq
local m4k,Fy1,rN3
for czG,gWz in ipairs(aDM)do
local vaD=gWz[1]-dJZ
if math.abs(vaD-Uan)<gWz[4]/2+I05 and(D1b-I05<gWz[2]or D1b+I05>gWz[3])then return XPq end
if vaD+gWz[4]/2>Uan-I05 and(not m4k or vaD<m4k)then m4k,Fy1,rN3=vaD,gWz[2],gWz[3]end
end
local k1n=Fy1 and math.max(rN3-0.4-q1d,Fy1+0.6)or-6
if t0G<0 and XPq-Va0>0.1 and Wml<=2 and D1b<=k1n then t0G,Va0=1,XPq end
end
return 99
end
local function KqV(Dgb)
local kPh=ici()
if not kPh then aTD.fishLastY=nil return false end
local qCI,Gsc=nil,{}
for MUF,vTA in ipairs(kPh:GetChildren())do
if vTA:IsA("Model")and vTA.Name=="ObstacleSet"then
local IQF={}
for MWk,s45 in ipairs(vTA:GetChildren())do
if s45:IsA("BasePart")and s45.CanQuery then IQF[#IQF+1]=s45 end
end
if#IQF>=2 then
table.sort(IQF,function(PW8,gi4)return PW8.Position.Y>gi4.Position.Y end)
local XsC,l6a=IQF[1],IQF[#IQF]
Gsc[#Gsc+1]={XsC.Position.X,l6a.Position.Y+l6a.Size.Y/2,XsC.Position.Y-XsC.Size.Y/2,XsC.Size.X,vTA}
end
elseif vTA:IsA("BasePart")and math.abs(vTA.Position.X-Uan)<2 and vTA.Size.Magnitude<2 then
qCI=vTA
end
end
if not qCI then return true end
local AMQ,sSH=qCI.Position.Y,os.clock()
if aTD.fishLastY and Dgb>0 then
local tT9=(AMQ-aTD.fishLastY)/Dgb

if sSH-aTD.jumpAt>0.2 and aTD.fishPrevV and Dgb<0.1 then
local S3K=(aTD.fishPrevV-tT9)/Dgb
if S3K>40 and S3K<500 then aTD.fishA=(aTD.fishA or 225)*0.8+S3K*0.2 end
end
aTD.fishPrevV,aTD.fishV=tT9,tT9
end
aTD.fishLastY=AMQ

aTD.obsX=aTD.obsX or wNI()
for dMB,KHK in ipairs(Gsc)do
local VWm=aTD.obsX[KHK[5]]
if VWm and Dgb>0 and VWm>KHK[1]then
local wj2=(VWm-KHK[1])/Dgb
if wj2>3 and wj2<60 then aTD.obsSpeed=(aTD.obsSpeed or 13)*0.8+wj2*0.2 end
end
aTD.obsX[KHK[5]]=KHK[1]
end

local R79={}
for zrJ,EVH in ipairs(Gsc)do
if EVH[1]+EVH[4]/2>Uan-3 then R79[#R79+1]=EVH end
end
table.sort(R79,function(OgV,FKS)return OgV[1]<FKS[1]end)
while#R79>4 do table.remove(R79)end
if sSH-aTD.jumpAt<0.07 then return true end
local lU2,qHa,Hqp=aTD.fishA or 225,aTD.fishV or 0,aTD.obsSpeed or 13
local CuV=khh(AMQ,qHa,lU2,R79,Hqp,false,Dgb)
if CuV<99 and khh(AMQ,qHa,lU2,R79,Hqp,true,Dgb)>CuV then
aTD.jumpAt=sSH
aA9()
end
return true
end

do
local cgj=os.clock()
xY3(SGO.RenderStepped:Connect(function()
local JJQ=os.clock()
local pvM=JJQ-cgj
cgj=JJQ
if not Imo or game:GetService("UserInputService"):GetFocusedTextBox()then return end
if J4c.AutoSkillCheck then
pcall(pHS,pvM)
pcall(SfH,pvM)
pcall(ixq,pvM)
end
if J4c.AutoTreadmill then
pcall(Khj)
if oMv()then KO8("treadmill",0.3)end
end
if J4c.AutoBarnaby then pcall(KqV,pvM)end
end))
end


local function LP3()
Rcv="planner"

local function AON()
local Wdt=BBX()
local Z7U=Wdt and Wdt:FindFirstChild("Generators")
return Z7U and Z7U:GetChildren()or{}
end
local function HQ5(ykP,qB0)
local q3M=ykP:FindFirstChild("Stats")
local kib=q3M and q3M:FindFirstChild(qB0)
if not kib then return nil end
if qB0=="Completed"then
if kib:IsA("BoolValue")then return kib.Value end
return nil
end
if qB0=="ActivePlayer"then return kib:IsA("ObjectValue")and kib.Value or nil end
if kib:IsA("NumberValue")or kib:IsA("IntValue")then
local voo=kib.Value
if type(voo)=="number"and math.abs(voo)<math.huge then return voo end
end
return nil
end
local function NOV(zSL)
local v0q=zSL:FindFirstChild("Prompt")
return v0q and v0q:IsA("BasePart")and v0q or nil
end
SoG.genPrompt=NOV

local function T5h(P6C)
local DYC=BT4()
local j3D,DzY,emI
for fJS,xM6 in ipairs(P6C:GetChildren())do
if xM6:IsA("BasePart")and xM6.Name:match("^Prompt%d*$")then
local vOk=xM6:FindFirstChildWhichIsA("ProximityPrompt",true)
if vOk and vOk.Enabled then
local pj6=DYC and K1g(xM6.Position,DYC.Position)or 0
if not emI or pj6<emI then j3D,DzY,emI=xM6,vOk,pj6 end
end
end
end
return j3D,DzY
end
local function Hrs(L1P)
local JJL=L1P and L1P:FindFirstChild("Stats")
local function rdZ(R33)
local P6M=JJL and JJL:FindFirstChild(R33)
return P6M and P6M.Value or 0
end
local FxB=rdZ("DecodeSpeedModifier")
return rdZ("DecodeSpeed")*(FxB>0 and FxB or 1)+rdZ("SkillCheckValue")*0.1
end
local function c93(nvu)
for yIY,OMq in ipairs(AON())do
if HQ5(OMq,"ActivePlayer")==nvu and not HQ5(OMq,"Completed")then return OMq end
end
end

local function MTz(Gcq)
if not J4c.Yield then return false end
local dMw=NOV(Gcq)
if not dMw then return false end
local BiQ=tostring(Gcq:GetAttribute("MinigameType")or""):lower():find("treadmill",1,true)
local function QXZ(eAO)
if not BiQ then return Hrs(eAO)end
local aTQ=eAO and eAO:FindFirstChild("Stats")
local TZz=aTQ and aTQ:FindFirstChild("RunSpeed")
local XCl=aTQ and aTQ:FindFirstChild("RunSpeedModifier")
return TZz and TZz.Value*(XCl and XCl.Value or 1)or 0
end
local cJp=QXZ(Z07())
for nRn,loF in ipairs(vZM())do
local bKv=Fel:GetPlayerFromCharacter(loF)
local xGJ=loF:FindFirstChildOfClass("Humanoid")
if bKv and bKv~=udE and xGJ and xGJ.Health>0 and QXZ(loF)>cJp
and K1g(loF:GetPivot().Position,dMw.Position)<J4c.YieldRange then
local Ua1=c93(loF)
if not Ua1 or Ua1==Gcq then return true end
end
end
return false
end
local function nid(gDl)
local HlQ=HQ5(gDl,"ActivePlayer")

if HlQ~=nil and HlQ~=Z07()and not gDl:FindFirstChild("Prompt2")then return true end
return MTz(gDl)
end
local function tzv(ql8)
local fTP=Z07()
if not fTP or not ql8 then return false end
local J8y=fTP:FindFirstChild("Decoding")
return(J8y and J8y.Value==ql8)or HQ5(ql8,"ActivePlayer")==fTP
end


i3y=function()
if not kkX()then return true end



local mUO=os.clock()+6
local gFq=E0m.generation
while Imo and J4c.Autoplay and gFq==E0m.generation and kkX()and os.clock()<mUO do
local R3P=os.clock()+1.5
while qmp()and os.clock()<R3P do task.wait(0.03)end
if not Imo or not J4c.Autoplay or gFq~=E0m.generation or not kkX()then break end
local EXp=Jwb()
local jXl=EXp and EXp:FindFirstChild("StopGenerator")


local mUY=yOY(aTD.stopHud,"shown")
if jXl and jXl.Visible then qim(jXl)
elseif mUY~=false then cHn(SNx.GeneratorStop,0.06)end
task.wait(0.3)
end
return not kkX()
end

local kHw=wNI()


local function usJ(xGi)
local Ntv,uRS=0,nil
if SoG.handNear(xGi,1)then Ntv=600 end

for wVo,jXC in ipairs(AON())do
local Cf5=tonumber(jXC:GetAttribute("DessaAlarmAt"))
local nAp=jXC:FindFirstChild("Prompt")
if Cf5 and nAp and workspace:GetServerTimeNow()-Cf5<20 and K1g(nAp.Position,xGi)<20 then Ntv=math.max(Ntv,650)end
end
for Adv,xVH in ipairs(JT6().list)do
local y35=xVH.p
local bbc=K1g(xVH.pos,xGi)
if y35.zone and bbc<y35.zone+12 then return 900,xVH end
if y35.kind=="camper"and bbc<30 then return 700,xVH end
if not o7x(xVH.m,y35)then
local Riy=J4c.GenAvoidRange*(J4c.PlayMode=="Survivalist"and 1.25 or 1)
local da3=bbc
if SoG.thinkDepth()>=2 then
local J4T=SoG.predictPos(xVH,SoG.thinkHorizon())
da3=math.min(bbc,K1g(J4T,xGi))
end
if y35.lethal and da3<(xVH.busy and 20 or math.max(Riy,50))then return 900,xVH end
local r6p=Riy*(y35.vision/60)
local lYZ=da3<r6p and(r6p-da3)/r6p*400 or 0
if xVH.busy then lYZ*=0.15 end
if(xVH.chasing or xVH.sees)and not xVH.busy and da3<r6p+15 then lYZ=math.max(lYZ,300)end
if lYZ>Ntv then Ntv,uRS=lYZ,xVH end
end
end
return Ntv,uRS
end

local O5O=wNI()
local function kuE(ihs,xGz)
local OLD=O5O[ihs]
if OLD and os.clock()-OLD.at<4 then return OLD.len end
local pXT=BT4()
local GGs=pXT and K1g(xGz,pXT.Position)or math.huge


local rwV
if pXT and SoG.thinkDepth()>=2 and Mnh and Mnh.room==BBX()then
local Lk6=SoG.noPfs
SoG.noPfs=true
rwV=m4u(xGz)
SoG.noPfs=Lk6
end
if rwV then
GGs=0
local aun=pXT.Position
for Asf,zOq in ipairs(rwV)do GGs+=K1g(aun,zOq.Position)aun=zOq.Position end
GGs+=K1g(aun,xGz)
else
GGs*=1.35
end
O5O[ihs]={at=os.clock(),len=GGs}
return GGs
end



local function IU0(C8H)
local VlF,ABF=HQ5(C8H,"CurrentAmount"),HQ5(C8H,"RequiredAmount")
return(VlF and ABF and ABF>0)and VlF/ABF or 0
end
local function kA3()
local pOC=workspace:FindFirstChild("Elevators")
local s1h=pOC and pOC:FindFirstChild("Elevator")
local olJ=s1h and s1h:FindFirstChild("Base")
if not olJ then return nil end
local FWe,AI6=nil,100
for zs0,vww in ipairs(AON())do
local U7s=NOV(vww)
if U7s and HQ5(vww,"Completed")==false then
local Phf=K1g(U7s.Position,olJ.Position)
if Phf<AI6 then FWe,AI6=vww,Phf end
end
end
return FWe
end
local function Jn6()
return(Kd4("RequiredGenerators")or 0)-(Kd4("GeneratorsCompleted")or 0)
end
local function bJF(Dcq)
local VZa,hPD={},os.clock()
for ig8,HW2 in ipairs(AON())do
if HQ5(HW2,"Completed")==false and select(2,T5h(HW2))~=nil and(Dcq or hPD>(kHw[HW2]or 0))and not nid(HW2)then
VZa[#VZa+1]=HW2
end
end
return VZa
end
SoG.openGenerators=bJF

function SoG.machineStyle()
local rMw=SoG.toonStyle()
local hSZ=math.max(1,a8H.runSpeed())
local gVK=math.clamp((tonumber(urx("CurrentStamina"))or 100)/150,0,1)
local eMD=Hrs(Z07())
local a3w=math.clamp(24/hSZ,0.65,1.65)
local DJS=workspace:FindFirstChild("Elevators")
local o9x=DJS and DJS:FindFirstChild("Elevator")
local pIi=o9x and o9x:FindFirstChild("Base")
local HO8=pIi and pIi.Position
local tDX=rMw.wide or(rMw.blackout and Kd4("BlackOut"))or(rMw.lowHeart and YSX()and YSX().Health<=2)
local HQe=IM5()
local uMg=#HQe
local rZy=xhU(Z07())*(rMw.quiet and 1.35 or 1)
return function(R99,cG1,cZh,QeO,LFk,I2v)
local UpP={route=cZh*a3w,threat=QeO*rZy,crowd=I2v<25 and 600 or 0}
local ual=rMw.fresh or 0
if rMw.groupWork and uMg==0 then ual*=0.45 end
UpP.progress=(ual-60)*LFk-(rMw.untouched and LFk==0 and 32 or 0)
if HO8 then
local kA1=math.min(K1g(HO8,cG1),180)
UpP.home=kA1*(rMw.home or 0)
if tDX and uMg>0 and gVK>0.4 then UpP.range=-kA1*0.22 end
end
if rMw.reach then
for G62,elP in ipairs(HQe)do
if K1g(cG1,elP.pos)<=rMw.reach then UpP.support=-26;break end
end
end
local WGV=tostring(R99:GetAttribute("MinigameType")or""):lower()
if WGV:find("treadmill",1,true)then
UpP.fit=math.clamp((eMD-1)*32+(24-hSZ)*3+(0.5-gVK)*35,-55,55)
-(rMw.runner and 24 or 0)
else
UpP.fit=-math.clamp(eMD-1,-1,1)*24*(1-LFk)
end
local iLl=0
for IfD,DOH in pairs(UpP)do iLl+=DOH end
return iLl,UpP
end,rMw
end

function SoG.machineReason(EAA,QMO)
if not QMO then return"Only available machine"end
local Ioc,prn="Equally ranked machines",0
for wIJ,VLJ in ipairs({
{"route","Shorter route"},{"threat","Less Twisted exposure"},{"crowd","Less crowded"},
{"progress",EAA.progress<0 and"Progress advantage"or"Fresh machine bonus"},
{"home","Closer to elevator"},{"range","Covers more of the floor"},
{"support","In support range"},{"fit","Better fit for Toon stats"},
{"reserve","Saving elevator machine"},
})do
local N7H=(QMO[VLJ[1]]or 0)-(EAA[VLJ[1]]or 0)
if N7H>prn then Ioc,prn=VLJ[2],N7H end
end
return Ioc
end
local function xdm()
local r30=BT4()
if not r30 then return nil end
local uSL,gBn,zGS,e2D=nil,math.huge,0,nil


local BO1=bJF()
if#BO1==0 then BO1=bJF(true)end
local LdJ=SoG.soloReady()
local B23=J4c.PlayMode=="Survivalist"and 180 or 300
local vmh=not LdJ and kA3()or nil
local E8z,snp=SoG.machineStyle()
local Oj7,BMg,d4I=nil,nil,math.huge
for dwD,Q4p in ipairs(BO1)do
local pGM=NOV(Q4p)
if not pGM then continue end
local eEu=pGM.Position
local A4P,rpk=usJ(eEu)
local Vu4,TNO=HQ5(Q4p,"CurrentAmount"),HQ5(Q4p,"RequiredAmount")
local dUh=(Vu4 and TNO and TNO>0)and Vu4/TNO or 0
local ZtC,HU2=E8z(Q4p,eEu,kuE(Q4p,eEu),A4P,dUh,Sea(eEu))
if vmh and Q4p==vmh and Jn6()>1 and SoG.finishElev~=Q4p then
HU2.reserve=snp.prime and 0 or 400
ZtC=dUh>=0.5 and math.huge or ZtC+HU2.reserve
end
if A4P>=B23 then ZtC+=10000;HU2.threat+=10000 end
if ZtC<gBn then
d4I,BMg=gBn,Oj7
uSL,gBn,zGS,e2D,Oj7=Q4p,ZtC,A4P,rpk,HU2
elseif ZtC<d4I then
d4I,BMg=ZtC,HU2
end
end


if not uSL and vmh and table.find(BO1,vmh)then
local EGD=false
for u11,HRw in ipairs(AON())do
local KJB=HQ5(HRw,"ActivePlayer")
if HRw~=vmh and HQ5(HRw,"Completed")==false and KJB~=nil and KJB~=Z07()then EGD=true break end
end
if EGD or SoG.primedMachine~=vmh then SoG.primedSince=nil end
SoG.primedMachine=vmh
if not EGD then SoG.primedSince=SoG.primedSince or os.clock()end
if SoG.primedSince and os.clock()-SoG.primedSince>6 then
SoG.finishElev=vmh
local tKU,veu=usJ(NOV(vmh).Position)
return vmh,tKU,veu,"Team needs the primed machine"
end
else
SoG.primedSince,SoG.primedMachine=nil,nil
end
return uSL,zGS,e2D,uSL and(d4I==gBn and"Equally ranked machines"or SoG.machineReason(Oj7,BMg))
end


local function LHH(MNa)
local Yts,ch7=Mnh,BT4()
if not(Yts and ch7 and Yts.room==BBX())then Yts=vtC()end
if not(Yts and ch7)then return nil end
local XOY=PZy(Yts)
if not XOY then return nil end
local Qlt,qJl
for d7m=1,120 do
local uiJ,O00=math.random(0,Yts.w-1),math.random(0,Yts.h-1)
local ZcU=O00*Yts.w+uiJ
if XOY[ZcU]then
local vxc=nro(Yts,ZcU)
local ho2=K1g(vxc,MNa)
if ho2>28 and ho2<55 then
local UOF=lvI(vxc,ch7,JT6().chaser)
if UOF>-math.huge and(not qJl or UOF>qJl)then Qlt,qJl=vxc,UOF end
end
end
end
return Qlt
end
local function G2I(hXe,uDc)
local uvQ=NOV(hXe)
if not uvQ or not uvQ:IsA("BasePart")then return end
local rYy=J4c.PlayMode=="Survivalist"and 180 or 300

for hK7,zNl in ipairs(bJF())do
if zNl~=hXe then
local Grv=NOV(zNl)
if Grv and usJ(Grv.Position)<rYy then
kHw[hXe]=os.clock()+6
return
end
end
end
local Vfe=uvQ.Position
Iqk="Waiting for "..(uDc and uDc.p.name or"Twisted").." to move off"
if not SoG.soloReady()then
local bxh=LHH(Vfe)
local adE=BT4()
if bxh and adE and K1g(bxh,adE.Position)>6 then hv2(bxh,4,XsD)end
end
local lij=os.clock()+3
while Imo and J4c.Autoplay and os.clock()<lij do
if XsD()or HQ5(hXe,"Completed")~=false then return end
if usJ(Vfe)<rYy then return end
for XmL,cDM in ipairs(bJF())do
if cDM~=hXe then
local WBY=NOV(cDM)
if WBY and usJ(WBY.Position)<rYy then
kHw[hXe]=os.clock()+6
return
end
end
end
task.wait(0.2)
end
kHw[hXe]=os.clock()+8
end



function E0m.cancelTrip()
local LA4=E0m.travelTween
E0m.travelTween=nil
if LA4 then pcall(function()LA4:Cancel()end)end
if E0m.tweenNoclip and not E0m.hidingInProp then
E0m.tweenNoclip=false
E0m.tweenNoclipUntil=os.clock()+1.5
end
if E0m.releaseNoclip then E0m.releaseNoclip()end
end



do
local KGL,NvI,KdA,Kfn,WQ9={},nil,nil,nil,nil
local O2O=OverlapParams.new()
O2O.FilterType=Enum.RaycastFilterType.Include
O2O.RespectCanCollide=true
local W80={ForceZone=1,MonsterBlocker=1,SpawnZones=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local function tLg(v49)
for Vdw,hQM in pairs(KGL[v49])do hQM:Destroy()end
KGL[v49]=nil
end
function E0m.clearWalls()
for Eq8 in pairs(KGL)do tLg(Eq8)end
NvI,KdA,Kfn,WQ9=nil,nil,nil,nil
end
local DWW=RaycastParams.new()
DWW.FilterType=Enum.RaycastFilterType.Include
DWW.RespectCanCollide=true
local function F90(wLo,Xbq,vLK,M7U)
if wLo==M7U or not wLo.Anchored or not wLo.CanCollide or W80[wLo.Name]then return false end
if wLo:IsA("WedgePart")or wLo:IsA("CornerWedgePart")or wLo:IsA("Terrain")then return false end

if math.max(wLo.Size.X,wLo.Size.Z)>=40 and wLo.Size.Y<=10 then return false end
local RPE,kN7=wLo.CFrame,wLo.Size*0.5
local MG2=math.abs(RPE.RightVector.Y)*kN7.X+math.abs(RPE.UpVector.Y)*kN7.Y+math.abs(RPE.LookVector.Y)*kN7.Z
local hcU=wLo.Position.Y+MG2
local J2I=wLo.Position.Y-MG2

if hcU<=vLK+1.0 or(math.max(wLo.Size.X,wLo.Size.Z)>=14 and hcU<=Xbq.Y+0.5)then return false end

if(hcU-J2I)<=1.6 and hcU<=vLK+1.8 then return false end

if math.abs(RPE.UpVector.Y)>=0.45 and kN7.Y<=2.5 then
local R5k=RPE:PointToObjectSpace(Vector3.new(Xbq.X,vLK,Xbq.Z))
if math.abs(R5k.X)<=kN7.X+2 and math.abs(R5k.Z)<=kN7.Z+2 and R5k.Y>=kN7.Y-1.2 then
return false
end
end

if J2I>=Xbq.Y+3.2 then return false end
return true
end
local function uHz()
local Nod,HSr,Am1,Z6a=Z07(),BBX(),BT4(),YSX()
local k5P=E0m.tweenNoclip or E0m.hidingInProp or(E0m.tweenNoclipUntil and os.clock()<E0m.tweenNoclipUntil)
if not(Imo and(J4c.ManualNoclip or k5P)and Nod and HSr and Am1 and Z6a
and Nod.Parent==TNM()and Kd4("FloorActive")and Z6a.Health>0)
or E0m.noclip or Am1.Anchored or Z6a.Sit or(urx("InElevator")and not k5P)then
if NvI then E0m.clearWalls()end
return
end
local rkS=workspace:FindFirstChild("Borders")
local PKI=workspace:FindFirstChild("Elevators")
if Nod~=NvI or HSr~=KdA or rkS~=Kfn or PKI~=WQ9 then
if Nod~=NvI or HSr~=KdA then E0m.clearWalls()end
NvI,KdA,Kfn,WQ9=Nod,HSr,rkS,PKI
local C8X={HSr}
if rkS then C8X[#C8X+1]=rkS end
if PKI then C8X[#C8X+1]=PKI end
O2O.FilterDescendantsInstances=C8X
DWW.FilterDescendantsInstances=C8X
end
local iES=HSr:FindFirstChild("Monsters")
local CQi=Am1.Position.Y-(Am1.Size.Y*0.5+math.max(0,Z6a.HipHeight))
local pWD=workspace:Raycast(Am1.Position,Vector3.new(0,-(Am1.Size.Y*0.5+math.max(0,Z6a.HipHeight)+1.5),0),DWW)
local TBS=pWD and pWD.Instance or nil
local Bf9=k5P and Vector3.new(20,8,20)or Vector3.new(16,7,16)
local hQ2,Ybh={},nil
for cSx,YNd in ipairs(workspace:GetPartBoundsInBox(Am1.CFrame,Bf9,O2O))do
if not F90(YNd,Am1.Position,CQi,TBS)or(iES and YNd:IsDescendantOf(iES))then continue end
hQ2[YNd]=true
local UME=KGL[YNd]or{}
KGL[YNd]=UME
Ybh=Ybh or Nod:GetDescendants()
for BqG,wAu in ipairs(Ybh)do
if wAu:IsA("BasePart")and not UME[wAu]then
local X9f=Instance.new("NoCollisionConstraint")
X9f.Part0,X9f.Part1=wAu,YNd
X9f.Parent=wAu
UME[wAu]=X9f
end
end
for vVX,OjJ in pairs(UME)do
if not vVX:IsDescendantOf(Nod)then OjJ:Destroy();UME[vVX]=nil end
end
end
for hMK in pairs(KGL)do if not hQ2[hMK]then tLg(hMK)end end
end
E0m.refreshWalls=function()
pcall(uHz)
end
xY3(SGO.Stepped:Connect(function()


local aif=E0m.hidePart
if aif then
local Bgb=BT4()
local g5U=false
if Bgb and aif.Parent then
local yIR,tF0=aif.CFrame:PointToObjectSpace(Bgb.Position),aif.Size*0.5
g5U=math.abs(yIR.X)<=tF0.X+1.5 and math.abs(yIR.Y)<=tF0.Y+3 and math.abs(yIR.Z)<=tF0.Z+1.5
end
if g5U then
E0m.tweenNoclipUntil=os.clock()+0.5
elseif not E0m.hidingInProp then
E0m.hidePart=nil
end
end
local XCf=E0m.tweenNoclip or E0m.hidingInProp or(E0m.tweenNoclipUntil and os.clock()<E0m.tweenNoclipUntil)
if not(J4c.ManualNoclip or XCf)then
if NvI then E0m.clearWalls()end
return
end
local OhM,f4f=pcall(uHz)
if not OhM then
E0m.clearWalls()
E0m.tweenNoclip,E0m.hidingInProp,E0m.tweenNoclipUntil=false,false,nil
J4c.ManualNoclip=false
E0m.fault("Manual noclip",f4f)
end
end))
end



function E0m.endNoclip()
local xtD=E0m.noclip
if not xtD then return end
E0m.noclip=nil
xtD.connection:Disconnect()
for mie in pairs(xtD.parts)do
if mie.Parent then mie.CanCollide=true end
end
end
function E0m.startNoclip(dfe,d47)
if E0m.noclip then E0m.noclip.releaseAt=nil return end
local xTx={parts={},inside=d47}
E0m.noclip=xTx
local function ZIf()
for GfS,xwc in ipairs(dfe:GetDescendants())do
if xwc:IsA("BasePart")and xwc.CanCollide then xTx.parts[xwc]=true xwc.CanCollide=false end
end
end
xTx.connection=SGO.Stepped:Connect(function()
if xTx.releaseAt and(os.clock()>xTx.releaseAt or not xTx.inside())then E0m.endNoclip()return end
ZIf()
end)
ZIf()
end


function E0m.releaseNoclip()
local npH=E0m.noclip
if not npH then return end
if not Imo or not J4c.Noclip then E0m.endNoclip()return end
npH.releaseAt=npH.releaseAt or os.clock()+3
end

function SoG.soloReady()
if not(Imo and J4c.Autoplay and J4c.SoloAuto)then return false,"Solo Auto off"end
local YmF=Fel:GetPlayers()
if#YmF~=1 or YmF[1]~=udE then return false,"Multiplayer"end
local dCi,Qdo=TNM(),Z07()
if not dCi or not Qdo or Qdo.Parent~=dCi then return false,"Not on floor"end
local eXP=SoG.groundOnly
if eXP then
local JWL=Kd4("Floor")
if eXP.room==BBX()and(not JWL or not eXP.number or JWL==eXP.number)then
return false,"Walking only"
end
SoG.groundOnly=nil
end


return true
end

do
local shS=Vector3.new(0,1,0)
local ugm=18*0.85
local NU4=3

local function cRL(bpD,zni)
local Vg6=bpD.Position.Y
local MCL=RaycastParams.new()
MCL.FilterType=Enum.RaycastFilterType.Exclude
MCL.FilterDescendantsInstances={bpD.Parent}
MCL.RespectCanCollide=true
local TTt=YSX()
local Q1e=TTt and(bpD.Size.Y*0.5+math.max(0,TTt.HipHeight))or 3

local hB0=math.max(Vg6,zni.Y)+10
local Evn=workspace:Raycast(Vector3.new(zni.X,hB0,zni.Z),-shS*32,MCL)
if Evn and Evn.Normal.Y>=0.7 then
return Evn.Position.Y+Q1e+0.1
end
if math.abs(zni.Y-Vg6)<=1.2 then return Vg6 end
return zni.Y
end

local function BF2(fNP,YkQ,gJj,J7P)
local t0y=fNP.Position
if J7P and gJj and(t0y-gJj).Magnitude<=J7P.MaxActivationDistance then
return nil,"Already in range"
end
local ul0=Vector3.new(YkQ.X,cRL(fNP,YkQ),YkQ.Z)
if J7P and gJj and(ul0-gJj).Magnitude>J7P.MaxActivationDistance then
local UBC=iMs(gJj-ul0)
if UBC.Magnitude>0.1 then
local OpF=math.min(UBC.Magnitude,math.max(0,(ul0-gJj).Magnitude-J7P.MaxActivationDistance+1.5))
ul0=ul0+UBC.Unit*OpF
end
end
if(t0y-ul0).Magnitude<=1 then return nil,"Already in range"end
if SoG.handBlocked(t0y,ul0,2)or Plf(ul0)then return nil,"Hazard on path"end

local yYm=ul0-t0y
local LtT=yYm.X*yYm.X+yYm.Z*yYm.Z
local HUl
for Fae,TGb in ipairs(JT6().list)do
if not TGb.recalled and not o7x(TGb.m,TGb.p)then
local pyG=LtT>0 and math.clamp(((TGb.pos.X-t0y.X)*yYm.X+(TGb.pos.Z-t0y.Z)*yYm.Z)/LtT,0,1)or 0
local pX2=t0y+yYm*pyG
if math.abs(TGb.pos.Y-pX2.Y)<9 and K1g(TGb.pos,pX2)<15 then
HUl=TGb
break
end
end
end
if HUl then
local Mj6=iMs(yYm)
if Mj6.Magnitude>1 then
local KBK=Vector3.new(-Mj6.Unit.Z,0,Mj6.Unit.X)
local sbp=(t0y.Y+ul0.Y)*0.5
local RPJ,Fty=nil,-1
for Nmz,zNA in ipairs({1,-1})do
for lL3,VkY in ipairs({22,32})do
local k8i=Vector3.new(HUl.pos.X,sbp,HUl.pos.Z)+KBK*(zNA*VkY)
if not SoG.handBlocked(t0y,k8i,2)and not SoG.handBlocked(k8i,ul0,2)and not Plf(k8i)and not SoG.inElevator(k8i,6)then
local uva=Lr0(k8i)
if uva>16 and uva>Fty then
RPJ,Fty=k8i,uva
end
end
end
end
if RPJ then
return{RPJ,ul0},nil,function(i0A,dX9)return not SoG.handBlocked(i0A,dX9,2)end
end
end
return nil,"Twisted on path"
end
return{ul0},nil,function(d9t,l3Y)return not SoG.handBlocked(d9t,l3Y,2)end
end

local function S82(rWb,iuC,Klw,oOb,DDe,Nej,flD)
local jjU=rWb.Position
local NfI=iuC.Health
zyP()
wPK(false)
Iqk="Solo Auto · "..DDe
E0m.tweenNoclip=true
E0m.tweenNoclipUntil=nil
if E0m.refreshWalls then E0m.refreshWalls()end
local function mKw(GR9,K6s,PeR)
local WC8,JMD=rWb.Position,oOb[K6s]
SoG.travelFailure=("%s · %s · leg %d/%d · horizontal %.1f, vertical %+.1f"):format(
DDe,GR9,K6s,#oOb,K1g(WC8,JMD),WC8.Y-JMD.Y)
return PeR and"recover"or"stalled",GR9
end
for OCN,XAr in ipairs(oOb)do
if Nej()then return"stop"end
if not SoG.soloReady()then return"walk"end
if not flD and(usJ(XAr)>=300 or Plf(XAr)or XsD())then return"stop"end
if SoG.handBlocked(rWb.Position,XAr,2)then return mKw("Hand on path",OCN)end
local oCS=rWb.Position
local mCt=(XAr-oCS).Magnitude
local yIM=K1g(oCS,XAr)
local mom=math.abs(XAr.Y-oCS.Y)
local xkB=mom>0.5
local eit=math.max(0.05,yIM/ugm,mom>0.3 and(mom/NU4)or 0)
local Suj=math.min(jjU.Y,oCS.Y,XAr.Y)-4.0
local dMJ=xkB and 0.25 or 0.4
local mgN=xkB and 1.1 or 0.7
if E0m.refreshWalls then E0m.refreshWalls()end
local kq7=MB3:Create(rWb,TweenInfo.new(eit,Enum.EasingStyle.Linear),
{CFrame=CFrame.new(XAr)*rWb.CFrame.Rotation})
E0m.travelTween=kq7
SoG.lastTweenAt=os.clock()
local I6c=SoG.lastTweenAt
local bUA=I6c+eit+0.85
kq7:Play()
while true do
SGO.Heartbeat:Wait()
SoG.lastTweenAt=os.clock()
if E0m.travelTween~=kq7 or Nej()then return"stop"end
if not SoG.soloReady()then return"walk"end

rWb.AssemblyLinearVelocity=Vector3.zero
local m1g,Vej=rWb.Position,kq7.PlaybackState
if m1g.Y<Suj then
return mKw("Height lost",OCN,true)
end
if not flD and iuC.Health<NfI then return mKw("Hit during travel",OCN,true)end
if SoG.handBlocked(m1g,XAr,2)or(not flD and XsD())then return"stop"end
local DDv=(XAr-m1g).Magnitude
local OOa=os.clock()
if DDv<mCt-dMJ then mCt,I6c=DDv,OOa end
if Vej==Enum.PlaybackState.Completed then
if DDv>2.2 then return mKw("Missed waypoint",OCN)end
break
end
if Vej==Enum.PlaybackState.Cancelled then return mKw("Tween cancelled",OCN)end
if OOa>bUA then return mKw("Travel timeout",OCN)end
if OOa-I6c>mgN then return mKw("No progress",OCN)end
end
E0m.travelTween=nil
end
return"done",nil
end

local function Fgl(za8,Ne1,HJx,Mvn,Jvv)
local Tql,YFQ,bF9=BT4(),YSX(),BBX()
if not Tql or not YFQ or not bF9 or Tql.Anchored or YFQ.Sit or YFQ.WalkSpeed<=0 then return"walk","Movement locked"end
local function hcr()
return Mvn()or BBX()~=bF9 or BT4()~=Tql or not Kd4("FloorActive")
or Tql.Anchored or YFQ.Sit or YFQ.WalkSpeed<=0 or kkX()or ZFc()
or E0m.input:GetFocusedTextBox()or not Ne1.Parent or not HJx.Enabled
end
if hcr()or XsD()then return"stop"end
local Mqg=sg9(Ne1)
if not Mqg then return"stop"end
if YFQ.FloorMaterial==Enum.Material.Air then return"walk","Not grounded"end
local EbT=Tql.Position
local q1G,aBB=BF2(Tql,za8,Mqg,HJx)
if hcr()or XsD()then return"stop"end
if not q1G then return"walk",aBB end
if(EbT-Tql.Position).Magnitude>1.2 then return"walk","Start moved"end
local mPo=q1G[#q1G]
local B9k=YFQ.Health
local Z95,B5f=S82(Tql,YFQ,bF9,q1G,Jvv,hcr,false)
if Z95~="done"then return Z95,B5f end
task.wait(0.1)
if hcr()then return"stop"end
if Tql.Position.Y<math.min(EbT.Y,mPo.Y)-4.0 then return"recover","Height lost"end
if YFQ.Health<B9k then return"recover","Hit during travel"end
if XsD()then return"stop"end
if(Tql.Position-mPo).Magnitude>3 then return"stalled","Position shifted"end
local WMQ=sg9(Ne1)
if not WMQ or(Tql.Position-WMQ).Magnitude>HJx.MaxActivationDistance then return"walk","Final approach"end
return"arrived"
end

function SoG.soloTrip(SL2,Mh2,kHI,M8D,W2W)
local OVS,ruR=SoG.soloReady()
if not OVS then return"walk",ruR end
if os.clock()<(SoG.retryTravelAt or 0)then return"walk","Tween cooldown"end
local j5D,fWR,VPE=pcall(Fgl,SL2,Mh2,kHI,M8D,W2W or"To machine")
E0m.cancelTrip()
if j5D and fWR=="recover"then

SoG.retryTravelAt=os.clock()+2.5
zyP()
wPK(false)
YDQ.out=nil
return"stop",VPE
end
if not j5D or fWR=="stalled"then
SoG.retryTravelAt=os.clock()+2.5
if not j5D then E0m.fault("Solo Auto",fWR)end
return"walk",j5D and VPE or"Tween error"
end
if fWR=="walk"and not VPE then
local mTi,hN2=SoG.soloReady()
VPE=hN2 or"Mode changed"
end
return fWR,VPE
end


function SoG.soloTweenPoint(ZQI,aSf,wTj,WUw,LjP)
local QRo,Rp1=SoG.soloReady()
if not QRo then return"walk",Rp1 end
local hwY,wzY,XGf=BT4(),YSX(),BBX()
if not hwY or not wzY or not XGf or hwY.Anchored or wzY.Sit or wzY.WalkSpeed<=0 then return"walk","Movement locked"end


local P98=LjP and ZQI or Vector3.new(ZQI.X,cRL(hwY,ZQI),ZQI.Z)
if(hwY.Position-P98).Magnitude<=1.5 then return"arrived"end
local function xue()
return(aSf and aSf())or BBX()~=XGf or BT4()~=hwY or not Kd4("FloorActive")
or hwY.Anchored or wzY.Sit or wzY.WalkSpeed<=0 or ZFc()
end
if xue()then return"stop"end
local Znt,DEU,B74=pcall(S82,hwY,wzY,XGf,{P98},wTj or"Tweening",xue,WUw==true)
E0m.cancelTrip()
if not Znt then
SoG.retryTravelAt=os.clock()+2.5
E0m.fault("Solo Auto",DEU)
return"walk","Tween error"
end
return DEU=="done"and"arrived"or DEU,B74
end



local function GEP(gSS,rCN,xtg)
local VQj=BBX()
if not VQj then return nil end
local iw8=gSS.Position
local vek=rCN and fmE(rCN.m)or nil
local Csa=RaycastParams.new()
Csa.FilterType=Enum.RaycastFilterType.Exclude
Csa.FilterDescendantsInstances={gSS.Parent}
Csa.RespectCanCollide=true
local Uin=VQj:FindFirstChild("Monsters")
local SYa={ForceZone=1,MonsterBlocker=1,SpawnZones=1,NoClip_Collider=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local Bgi,jKJ=nil,-math.huge

local function WXl(jx7,h55,Bu9,EDB)
local lMF=K1g(iw8,jx7)
if lMF<10 or lMF>60 then return end
if SoG.handNear(jx7,4)or SoG.handBlocked(iw8,jx7,2)or Plf(jx7)or SoG.inElevator(jx7,10)then return end
local s05=math.huge
for qcg,XEb in ipairs(xtg)do
if not XEb.recalled and not o7x(XEb.m,XEb.p)then
s05=math.min(s05,K1g(jx7,XEb.pos))
end
end
if s05<(h55 and 14 or 22)then return end
if not h55 then
local PWy=workspace:Raycast(jx7+Vector3.new(0,2,0),Vector3.new(0,-14,0),Csa)
if not PWy then return end
end
local Xpf=(vek~=nil)and pog(jx7+Vector3.new(0,1.5,0),vek)
local MgI=pog(iw8+Vector3.new(0,1.5,0),jx7+Vector3.new(0,1.5,0))
if not h55 and not Xpf and not MgI and s05<34 then return end
local IVQ=math.min(s05,65)*1.6
+(Xpf and 70 or 0)
+(MgI and 40 or 0)
+(Bu9 or 0)
-math.abs(lMF-34)*0.45
if IVQ>jKJ then
jKJ=IVQ
Bgi={pos=jx7,isProp=h55,part=EDB}
end
end


for jEa,sHQ in ipairs(VQj:GetDescendants())do
if sHQ:IsA("BasePart")and sHQ.Anchored and sHQ.CanCollide and not SYa[sHQ.Name]
and not sHQ:IsA("WedgePart")and not sHQ:IsA("CornerWedgePart")
and not(Uin and sHQ:IsDescendantOf(Uin))then
local qNl,iN4,sPP=sHQ.Size.X,sHQ.Size.Y,sHQ.Size.Z
local Cjy,ZoF=math.min(qNl,sPP),math.max(qNl,sPP)
if Cjy>=6.5 and ZoF<=28 and iN4>=4 and iN4<=24 then
local ayn=sHQ.Position.Y-iN4*0.5
local R3u=sHQ.Position.Y+iN4*0.5
if ayn<=iw8.Y+0.5 and R3u>=iw8.Y+2.2 then
local yQ4=Vector3.new(sHQ.Position.X,iw8.Y,sHQ.Position.Z)
WXl(yQ4,true,55+math.min(Cjy,16)*3,sHQ)
end
end
end
end


for a2c,oz4 in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local u9Z=VQj:FindFirstChild(oz4)
for c6u,ZFq in ipairs(u9Z and u9Z:GetChildren()or{})do
local nUK=sg9(ZFq)
if nUK then WXl(Vector3.new(nUK.X,iw8.Y,nUK.Z),false,0)end
end
end

for FYW=0,15 do
local UaI=FYW*math.pi/8
local mD9,upT=math.cos(UaI),math.sin(UaI)
for Y1T,qsu in ipairs({26,42})do
WXl(Vector3.new(iw8.X+mD9*qsu,iw8.Y,iw8.Z+upT*qsu),false,0)
end
end
return Bgi
end

function SoG.soloFlee()
local fag,juf=BT4(),YSX()
if not(fag and juf and juf.Health>0)then return false end
local fVq=JT6()
local WuG=fVq.chaser or cHA(fVq)
if not WuG then
for RyJ,kaA in ipairs(fVq.list)do
if not kaA.recalled and not kaA.busy and not o7x(kaA.m,kaA.p)and(not WuG or kaA.d<WuG.d)then WuG=kaA end
end
end
if not WuG then return false end
local pdQ=os.clock()
while Imo and J4c.Autoplay and SoG.soloReady()and os.clock()-pdQ<12 do
fag,juf=BT4(),YSX()
if not(fag and juf and juf.Health>0)or not Kd4("FloorActive")or(urx("InElevator")and hHe())then break end
if ZFc()then task.wait(0.05)continue end
local AB9=JT6()
local JDW=AB9.chaser or cHA(AB9)or WuG
if not AB9.chaser and not AB9.seen and AB9.nearest>math.max(J4c.FleeRange,28)and not XsD()then break end
if hHe()and(not AB9.chaser or AB9.chaseD>20 or os.clock()-pdQ>2.5)then break end
local hf8=GEP(fag,JDW,AB9.list)
if not hf8 then return false end
local I71=hf8.isProp and"Hiding in object"or"Phasing through wall"
E0m.hidingInProp=hf8.isProp
E0m.hidePart=hf8.part or E0m.hidePart
local Ufo=SoG.soloTweenPoint(hf8.pos,function()
return not Imo or not J4c.Autoplay or not Kd4("FloorActive")or(urx("InElevator")and hHe())
end,I71,true,true)
if Ufo~="arrived"then
E0m.hidingInProp=false
task.wait(0.08)
continue
end

if hf8.isProp then
E0m.tweenNoclip=true
E0m.hidingInProp=true
Iqk="Solo Auto · Safe in object"
else
Iqk="Solo Auto · Lost Twisted"
end
local YC7=os.clock()+3.5
local cjM=0
while Imo and J4c.Autoplay and SoG.soloReady()and os.clock()<YC7 do
fag=BT4()
if not fag or not Kd4("FloorActive")or(urx("InElevator")and hHe())or ZFc()then break end
if hHe()then break end
local Rvo=JT6()
if Rvo.nearest<(hf8.isProp and 11 or 16)then break end
if not Rvo.chaser and not Rvo.seen and Rvo.nearest>22 then
cjM+=0.1
if cjM>=0.7 then
E0m.hidingInProp=false
E0m.tweenNoclip=false
E0m.tweenNoclipUntil=os.clock()+2.0
return true
end
else
cjM=0
end
task.wait(0.1)
end
E0m.hidingInProp=false
E0m.tweenNoclip=false
E0m.tweenNoclipUntil=os.clock()+2.0
end
E0m.hidingInProp=false
E0m.tweenNoclip=false
E0m.tweenNoclipUntil=os.clock()+1.8
return true
end
end

function SoG.approachPrompt(GJJ,yY9,Ujm,uc3,ew7,gBC,LyR)
local CVV,CRO
local KdS=Iqk
while Imo and J4c.Autoplay and not uc3()do
local iIX
CVV,iIX=SoG.soloTrip(GJJ,yY9,Ujm,uc3,ew7)
if CVV=="stop"or uc3()then return false,"stop"end
if CVV=="arrived"then
CRO=true
break
end
Iqk=(J4c.SoloAuto and iIX and iIX~="Multiplayer")and("Walk · "..iIX)or KdS
local W2s,Nhz=false,os.clock()
local yXe=BT4()
local feG=yXe and yXe.Position
local Fjs=iIX=="Elevator exit"and 18 or 12
CRO=hv2(GJJ,gBC,function()
if uc3()then return true end
local bmU=BT4()
if not(bmU and SoG.soloReady())then return false end
local TVU=os.clock()
if K1g(GJJ,bmU.Position)>10 and TVU>=(SoG.retryTravelAt or 0)then

if TVU-math.max(SoG.lastTweenAt or 0,Nhz)>=2.5 then
W2s=true
elseif feG and K1g(feG,bmU.Position)>=Fjs and(iIX=="Elevator exit"or iIX=="Twisted on path"or iIX=="Not grounded")then
W2s=true
end
end
return W2s
end,LyR)
if not W2s then break end
end
return CRO,CVV
end

local rJb=function()end
local function Oj5(AaU)
Iqk="Walking to generator"
local LAy,iOh=T5h(AaU)
if not iOh then kHw[AaU]=os.clock()+15 return end
local auM=E0m.generation
local function JG6()
return Imo and J4c.Autoplay and auM==E0m.generation and AaU.Parent and iOh.Parent and Hrq()
end
local VOH=AaU:FindFirstChild("TeleportPositions")
local A6j=LAy.Name:match("^Prompt(%d*)$")or""
local SVC=VOH and VOH:FindFirstChild("TeleportPosition"..A6j)
local j1D=SVC and SVC:IsA("BasePart")and SVC.Position or LAy.Position
local function PvR()
return not JG6()or hHe()or HQ5(AaU,"Completed")~=false
end
local function b9w()
if PvR()or SoG.departureSeconds()then return true end
return XsD()or nid(AaU)or SoG.gifts.pressing()
end
local I0v,Fyy=SoG.approachPrompt(j1D,LAy,iOh,b9w,"To machine",2.5,9)
if Fyy=="stop"then return end
if PvR()then return end
if not I0v or nid(AaU)then
if not XsD()and not nid(AaU)and not SoG.gifts.pressing()then kHw[AaU]=os.clock()+12 end
return
end

local Dsn=LAy.Position
if Fyy~="arrived"then mNs({{Position=Dsn}})end
local lLc=os.clock()+2.5
while JG6()and os.clock()<lLc and SoG.points and SoG.stuck<0.35 do
local HL5=BT4()
if not HL5 or K1g(Dsn,HL5.Position)<=3 then break end
if PvR()or XsD()or nid(AaU)then zyP()return end
task.wait(0.03)
end
zyP()
for OY2=1,4 do
if PvR()or nid(AaU)then return end
if XsD()then return end
task.wait(0.12+math.random()*0.12)
local suI=BT4()
if PvR()or not iOh.Enabled or not iOh:IsDescendantOf(AaU)or not suI
or(suI.Position-LAy.Position).Magnitude>iOh.MaxActivationDistance
or nid(AaU)or HQ5(AaU,"Completed")or XsD()then
if not XsD()and not PvR()and not nid(AaU)then kHw[AaU]=os.clock()+5 end
return
end
SoG.interacting=true
EJc(iOh.HoldDuration)
SoG.interacting=false
task.wait(0.45)
if not JG6()then return end
if tzv(AaU)then break end
if XsD()then return end
end
if not tzv(AaU)then
kHw[AaU]=os.clock()+8
epi="Machine prompt didn't take"
return
end
Iqk="Fixing generator"
local ujJ=0
while Imo and J4c.Autoplay and AaU.Parent and HQ5(AaU,"Completed")==false and tzv(AaU)do
if os.clock()>=ujJ then
ujJ=os.clock()+0.1
pcall(rJb,AaU)
local ymv=JT6()
local Fko=BT4()and BT4().Position or Vector3.zero
local qw3=(ymv.chaser and"chased by "..ymv.chaser.p.name)or(Plf(Fko)and"inside a zone")or nil
local soN=qw3~=nil
if not soN then
local y29=J4c.FleeRange+(J4c.PlayMode=="Survivalist"and 12 or 0)+(SoG.isIced()and 10 or 0)
for B4x,WoX in ipairs(ymv.list)do


local tPI=WoX.busy and(WoX.d<=12 or(WoX.d<=math.min(24,y29)and WoX.approach>14))
if not o7x(WoX.m,WoX.p)and(not WoX.busy or tPI)then


local Kfo=math.max(0,WoX.d-WoX.p.instant)/math.max(WoX.speed,6)
if WoX.p.lethal and WoX.d<math.max(y29,35)then soN,qw3=true,WoX.p.name.." (lethal) near"end
if WoX.sees and WoX.d<=math.max(y29,WoX.p.instant*E5I()+6)then soN,qw3=true,WoX.p.name.." sees us"end
if WoX.approach>4 and WoX.d<y29*1.15 and(Kfo<2.5 or WoX.d<y29)then soN,qw3=true,("%s coming (%d st)"):format(WoX.p.name,WoX.d)end
local bn3=math.min(y29,WoX.p.instant*E5I()+4)
if WoX.d<bn3 then soN,qw3=true,("%s too close (%d st)"):format(WoX.p.name,WoX.d)
elseif WoX.d<y29 then
local m0a=iMs(WoX.m:GetPivot().LookVector)
local G4v=iMs(Fko-WoX.pos)
if G4v.Magnitude<0.1 or m0a.Magnitude<0.1 or m0a.Unit:Dot(G4v.Unit)>=(WoX.p.los or 0.2)then
soN,qw3=true,("%s facing us (%d st)"):format(WoX.p.name,WoX.d)
end
end
end
end

local bOi,Kqo=HQ5(AaU,"CurrentAmount"),HQ5(AaU,"RequiredAmount")
local hXz=(bOi and Kqo and Kqo>0)and bOi/Kqo or 0
if soN and hXz>0.88 and ymv.nearest>22 then soN=false end

if not soN and not SoG.soloReady()and hXz>=0.9 and Jn6()>1 and AaU==kA3()and SoG.finishElev~=AaU then
soN=true
epi="Left the elevator machine primed"
end
end
if not soN and SoG.glistenNeeds()then soN,qw3=true,"Glisten needs company"end
if not soN and IU0(AaU)<0.8 and SoG.gifts.pressing()then soN,qw3=true,"Cheer is low"end
if soN or(MTz(AaU)and#bJF()>0)then
epi="Left machine: "..(soN and tostring(qw3 or"primed")or"yielded to a stronger toon")
if soN and qw3 and qw3~="Glisten needs company"and qw3~="Cheer is low"then SoG.leaveFleeUntil=os.clock()+2.5 end
Iqk="Leaving generator"
i3y()
return
end
end
task.wait()
end
if Imo and J4c.Autoplay and E0m.generation==auM and HQ5(AaU,"Completed")==true then
if SoG.gifts and SoG.gifts.onMachineDone then SoG.gifts.onMachineDone()end
if SoG.grind and SoG.grind.onMachineDone then SoG.grind.onMachineDone()end
E0m.react("proud","Another machine! Roll the credits.")
end
end


local yk0=wNI()

function SoG.nearSatchel(y8m)
for nQA,XOE in ipairs(L8B:GetTagged("CoalSatchelPrompt"))do
local mN8=XOE.Parent and XOE:IsDescendantOf(workspace)and sg9(XOE.Parent)
if mN8 and K1g(mN8,y8m)<9 then return true end
end
return false
end
local HqC={
Tape=true,ResearchCapsule=true,ExperimentCapsule=true,
Ichor=true,IchorPickup=true,IchorCapsule=true,
Ornament=true,OrnamentCollectibleItem=true,
}
local jPY={"Ornament","ResearchCapsule","ExperimentCapsule","IchorPickup","Ichor","IchorCapsule"}
local function bz3(R1o)
local dPC=R1o.Name
if dPC=="Ornament"or dPC=="OrnamentCollectibleItem"or dPC=="Ichor"or dPC=="IchorPickup"
or dPC=="IchorCapsule"or dPC=="ResearchCapsule"or dPC=="ExperimentCapsule"then
return true
end
return false
end
local lxR={
HealthKit=100,Bandage=90,SmokeBomb=85,EjectButton=80,
Valve=75,JumperCable=72,ChristmasCookie=70,ChocolateBox=65,
ProteinBar=60,PopBottle=55,Instructions=50,Stopwatch=48,
StealthCandy=45,SpeedCandy=42,ExtractionSpeedCandy=40,Chocolate=38,
SkillCheckCandy=35,Jawbreaker=30,BonBon=25,Pop=20,
Gumball=15,StaminaCandy=10,
}
local function ilo(DZU)
local CgQ=lxR[DZU]
if not CgQ then return nil end
local UDq,Xof=nil,math.huge
for fKL,ft3 in pairs(hQW())do
local kaL=ft3 and lxR[ft3]
if fKL<=3 and kaL and kaL<50 and kaL<CgQ and kaL<Xof then
UDq,Xof=fKL,kaL
end
end
return UDq
end
local cAY=function()return false end
local function weu()
local xUW,FEj=BBX(),BT4()
if not(xUW and FEj)then return nil end
local Brj=xUW:FindFirstChild("Items")
local sXi=xUW:FindFirstChild("HolidayPickups")
local fSS=0
for Kmz=1,3 do if not hQW()[Kmz]then fSS+=1 end end
local vN0,Gl9=SoG.toonStyle()
local r0k=SoG.lootTypes[vN0.loot]
local VvI,cC5=nil,math.huge
local zXU=os.clock()

local UxP=0
for jSD,e2F in pairs(hQW())do if e2F=="HealthKit"then UxP+=1 end end
local Jfv=false
for rNS,WTZ in ipairs(Fel:GetPlayers())do
if WTZ~=udE and WTZ.Character and WTZ.Character:GetAttribute("ToonName")=="Sprout"then Jfv=true break end
end
local KmV,h3A={},{}
local function Zma(gFk)
if gFk and not h3A[gFk]and gFk.Parent and gFk:IsDescendantOf(workspace)then
h3A[gFk]=true
KmV[#KmV+1]=gFk
end
end
for ysX,RJI in ipairs(Brj and Brj:GetChildren()or{})do Zma(RJI)end
for cwy,KhS in ipairs(sXi and sXi:GetChildren()or{})do Zma(KhS)end
for HxK,B1f in ipairs(jPY)do
for kpM,BfI in ipairs(L8B:GetTagged(B1f))do
if BfI:IsDescendantOf(xUW)then Zma(BfI)end
end
end
local MY9={
SpeedCandy=true,ExtractionSpeedCandy=true,SkillCheckCandy=true,
Valve=true,JumperCable=true,Instructions=true,Stopwatch=true,
BonBon=true,Pop=true,PopBottle=true,
Chocolate=true,ChocolateBox=true,ProteinBar=true,
}
local vr2=J4c.PlayMode=="AbsoluteGrind"
if vr2 and hHe()then return nil end
local Tn0=tonumber(Kd4("Floor"))or 1
local WRq=YSX()and YSX().Health or 3
for GlG,Z8W in ipairs(KmV)do
local BDF=(sXi~=nil and Z8W.Parent==sXi)or Z8W.Name=="Ornament"or Z8W.Name=="OrnamentCollectibleItem"
local Fpz=Z8W.Name=="ResearchCapsule"or Z8W.Name=="ExperimentCapsule"or Z8W.Name=="Ichor"or Z8W.Name=="IchorPickup"or Z8W.Name=="IchorCapsule"
local jAA=HqC[Z8W.Name]==true or bz3(Z8W)
local jg4=Z8W.Name=="HealthKit"or Z8W.Name=="Bandage"

if vr2 then
local Xlo=jg4 and WRq<=1 and Tn0>=10
if not Fpz and not MY9[Z8W.Name]and not Xlo then continue end
end


local Ry6=fSS==0 and J4c.UseItems and ilo(Z8W.Name)~=nil
local BeJ=jAA or fSS>0 or Ry6
local cKV=yk0[Z8W]
local Gct=not cKV or(type(cKV)=="number"and zXU>=cKV)

if(BDF or(BeJ and(J4c.WantedItems[Z8W.Name]or jAA)))and Gct and not(Jfv and Gl9~="Sprout"and Z8W.Name=="Tape")and not(UxP>=2 and Z8W.Name=="HealthKit")then
local G0H=sg9(Z8W)
local sa8=G0H and K1g(G0H,FEj.Position)or math.huge
local X7b=#bJF()>0
local r0u=J4c.ItemDetour*(vN0.shortDetour and 0.55 or 1)
if vr2 then
r0u=Fpz and 42 or 30
elseif jg4 then
r0u=math.max(r0u,60)
elseif X7b and not BDF and J4c.PlayMode~="Survivalist"then
r0u=math.min(r0u,J4c.PlayMode=="Extractor"and 28 or 36)
end
local EdD=jg4 or(J4c.PlayMode=="Survivalist"and(Z8W.Name=="SmokeBomb"or Z8W.Name=="EjectButton"or Z8W.Name=="PopBottle"))
local okT=vr2 and(Fpz and 0.45 or 0.55)or nil
local aCc=sa8*(okT or(jg4 and 0.35 or(EdD and 0.4 or(r0k and r0k[Z8W.Name]and 0.45 or(jAA and 0.6 or 1)))))
local GrS=Z8W:FindFirstChildWhichIsA("ProximityPrompt",true)~=nil
local trv=SoG.soloReady()or not dYX(G0H,1.05)
if sa8<r0u and aCc<cC5 and(BDF or jAA or GrS)and usJ(G0H)<250 and trv and not SoG.nearSatchel(G0H)then
VvI,cC5=Z8W,aCc
end
end
end
return VvI
end
local function DvX(ayo)
Iqk="Grabbing "..ayo.Name
yk0[ayo]=os.clock()+45
local ktw=HqC[ayo.Name]==true or bz3(ayo)
local hni=ayo:FindFirstChildWhichIsA("ProximityPrompt",true)
local EGX=sg9(ayo)
if not EGX then return end
local Xzk=E0m.generation
if not hni then

local uGC=(ayo.Parent and ayo.Parent.Name=="HolidayPickups")or HqC[ayo.Name]==true
if uGC then
hv2(EGX,2,function()
return not Imo or not J4c.Autoplay or not J4c.Items or E0m.generation~=Xzk or not ayo.Parent or XsD()
end)
end
return
end
local function vuU()
return not Imo or not J4c.Autoplay or not J4c.Items or E0m.generation~=Xzk
or not ayo.Parent or not hni:IsDescendantOf(ayo)or not hni.Enabled or XsD()
end
if hni.Parent and SoG.approachPrompt(EGX,hni.Parent,hni,vuU,"To item",math.max(3,hni.MaxActivationDistance-2))then
if not ktw and J4c.UseItems and not vuU()then
local ST6=0
for jYv=1,3 do if not hQW()[jYv]then ST6+=1 end end
if ST6==0 and cAY(ayo.Name)then
task.wait(0.2)
end
end
for RHo=1,3 do
task.wait(0.15+math.random()*0.15)
if vuU()then break end
local rUh,eoO=BT4(),sg9(hni.Parent)
if not rUh or not eoO or(rUh.Position-eoO).Magnitude>hni.MaxActivationDistance then break end
SoG.interacting=true
EJc(hni.HoldDuration)
SoG.interacting=false
if SoG.grind and SoG.grind.onCapsule and(ayo.Name=="ResearchCapsule"or ayo.Name=="ExperimentCapsule"or ayo.Name=="Ichor"or ayo.Name=="IchorPickup"or ayo.Name=="IchorCapsule")then
SoG.grind.onCapsule(ayo)
end
task.wait(0.25)
end
end
end

do
local YfY=wNI()
E0m.spawn(function()
while Imo do
task.wait(0.08)
if not(J4c.Autoplay and J4c.Items and Kd4("FloorActive")and Hrq())then continue end
if kkX()or ZFc()or SoG.fleeing or SoG.interacting
or urx("InElevator")or E0m.input:GetFocusedTextBox()
or os.clock()<(SoG.ability and SoG.ability.holdingUntil or 0)then continue end
local OFM,PJ4,PL8=Z07(),BBX(),BT4()
if not(OFM and OFM.Parent==TNM()and PJ4 and PL8)then continue end
local VZ7=OFM:GetAttribute("ToonName")
local vjv=false
if VZ7~="Sprout"then
for zIT,Vaj in ipairs(Fel:GetPlayers())do
if Vaj~=udE and Vaj.Character and Vaj.Character:GetAttribute("ToonName")=="Sprout"then vjv=true break end
end
end
local hy6=os.clock()
local JHL=E0m.travelTween~=nil and 0.15 or 0.3
local dZX,uBA=0,0
local siZ=hQW()
for UY0=1,3 do
if not siZ[UY0]then dZX+=1
elseif siZ[UY0]=="HealthKit"then uBA+=1 end
end
local Ppw,vMT,YXF=nil,nil,math.huge
local function GGC(tpD)
if not(tpD and tpD.Parent and tpD:IsDescendantOf(workspace))then return end
local L7g=HqC[tpD.Name]==true or bz3(tpD)
local JQP=not L7g and dZX>0 and(J4c.WantedItems[tpD.Name]or tpD.Name=="HealthKit"or tpD.Name=="Bandage")
if not L7g and not JQP then return end
if JQP and tpD.Name=="HealthKit"and uBA>=2 then return end
if vjv and tpD.Name=="Tape"then return end
if YfY[tpD]and hy6<YfY[tpD]then return end
local CWr=tpD:FindFirstChildWhichIsA("ProximityPrompt",true)
if not(CWr and CWr.Enabled)or(tonumber(CWr.HoldDuration)or 0)>JHL then return end
local vKn=sg9(CWr.Parent or tpD)
if not vKn or SoG.nearSatchel(vKn)then return end
local meH=(PL8.Position-vKn).Magnitude
if meH<=CWr.MaxActivationDistance and meH<YXF then
Ppw,vMT,YXF=tpD,CWr,meH
end
end
local lD1=PJ4:FindFirstChild("Items")
for F6K,eMA in ipairs(lD1 and lD1:GetChildren()or{})do GGC(eMA)end
local QuE=PJ4:FindFirstChild("HolidayPickups")
for r8b,xBK in ipairs(QuE and QuE:GetChildren()or{})do GGC(xBK)end
for vDI,u0Z in ipairs(jPY)do
for Bdg,fFb in ipairs(L8B:GetTagged(u0Z))do
if fFb:IsDescendantOf(PJ4)then GGC(fFb)end
end
end
if Ppw and vMT and not SoG.interacting and not kkX()then
YfY[Ppw]=hy6+1.2
EJc(vMT.HoldDuration)
if SoG.grind and SoG.grind.onCapsule and(Ppw.Name=="ResearchCapsule"or Ppw.Name=="ExperimentCapsule"or Ppw.Name=="Ichor"or Ppw.Name=="IchorPickup"or Ppw.Name=="IchorCapsule")then
SoG.grind.onCapsule(Ppw)
end
end
end
end)
end


do
local tZP=3
local L2i=0

local DCX={
Gumball=true,
StaminaCandy=true,
}
local function dj8(k2h,PmS)
if os.clock()-L2i<1.2 or E0m.input:GetFocusedTextBox()then return false end
L2i=os.clock()
cHn(SNx["Item"..k2h],0.08)
epi="Used "..PmS
return true
end
local function M3n(g92)
for W7m,iU7 in pairs(hQW())do
if W7m<=3 and iU7 and g92(iU7)then return dj8(W7m,iU7)end
end
return false
end
cAY=function(cCY)
local VWB=ilo(cCY)
if not VWB then return false end
return dj8(VWB,hQW()[VWB])
end
local dvL={BonBon=0,Valve=1,JumperCable=2,Instructions=3,ExtractionSpeedCandy=4,SkillCheckCandy=5,Stopwatch=6,Jawbreaker=7,Gumball=8}
rJb=function(EPU)
if not(J4c.UseItems and J4c.Autoplay)then return end
local M1Z,WBJ=HQ5(EPU,"CurrentAmount"),HQ5(EPU,"RequiredAmount")
if not(M1Z and WBJ and WBJ>0)or M1Z/WBJ>0.75 then return end
local zeK,m6w
for GOJ,gyl in pairs(hQW())do
local m0T=dvL[gyl]
if GOJ<=3 and m0T and(not m6w or m0T<m6w)then zeK,m6w=GOJ,m0T end
end
if zeK then dj8(zeK,hQW()[zeK])end
end
local function I1r()
if not(J4c.UseItems and J4c.Autoplay and Hrq())then return end
local nNG=YSX()



local m4t=Z07()
local ilm=math.max(0,tonumber(m4t and m4t:GetAttribute("BonusHearts"))or 0)
tZP=math.max(1,nNG.MaxHealth-ilm)
local Iwp,ebz,eIe=nNG.Health,urx("CurrentStamina")or 0,urx("Stamina")or 100
if J4c.SprintBoost or a8H.unlimited(m4t)then ebz=math.huge end

local p15=SoG.healWatch
if p15 and os.clock()-p15.at>2 then
if nNG.Health<=p15.hp then SoG.healBlockUntil=os.clock()+20 end
SoG.healWatch=nil
end
local Edy=JT6()
local e5b=Edy.chaser
local wVR=e5b and(e5b.d-e5b.p.kill)or math.huge
local TvR=e5b and e5b.speed>Ard+0.5
local fBy=BT4()
for te6,lkW in ipairs(IM5())do
if fBy and K1g(lkW.pos,fBy.Position)<13 and(hHe()or e5b or Lr0(lkW.pos)<35)
and M3n(function(YgE)return YgE=="ChristmasCookie"end)then return end
end
local nOT=J4c.PlayMode=="AbsoluteGrind"
local wPc=tonumber(Kd4("Floor"))or 1


if Iwp<tZP and os.clock()>(SoG.healBlockUntil or 0)and(not nOT or(Iwp<=1 and wPc>=10))then
if(tZP-Iwp>=2 or Iwp<=1)and M3n(function(yw3)return yw3=="HealthKit"end)then SoG.healWatch={at=os.clock(),hp=Iwp}return end
if M3n(function(t33)return t33=="Bandage"end)then SoG.healWatch={at=os.clock(),hp=Iwp}return end
end
if nOT and not urx("InElevator")and Kd4("FloorActive")and not kkX()and not SoG.interacting then

if M3n(function(NwF)return NwF=="SpeedCandy"or NwF=="Chocolate"or NwF=="ChocolateBox"or NwF=="PopBottle"or NwF=="Pop"end)then return end
end
if e5b then
if wVR<9 and M3n(function(CKw)return CKw=="SmokeBomb"end)then return end
if wVR<10 and ebz<25 and M3n(function(X8n)return X8n=="EjectButton"end)then return end
if wVR<14 and TvR and M3n(function(vp1)return vp1=="SpeedCandy"end)then return end
if ebz<30 and M3n(function(POQ)return POQ=="PopBottle"or POQ=="Pop"or POQ=="Chocolate"or POQ=="ChocolateBox"end)then return end
elseif Edy.seen and M3n(function(MX1)return MX1=="StealthCandy"end)then
return
end

if not urx("InElevator")and Kd4("FloorActive")and not e5b and Edy.nearest>22
and not SoG.interacting and not(m4t and m4t:FindFirstChild("BoxAbilityActive"))
and M3n(function(idw)return DCX[idw]==true end)then return end

if ebz<eIe*0.35 and Edy.nearest>60 and M3n(function(rHg)return rHg=="ProteinBar"or rHg=="StaminaCandy"end)then return end
if ebz<12 and M3n(function(fsH)return fsH=="Pop"or fsH=="PopBottle"end)then return end
end


local QOX={}
local function oRw()
if not(Imo and J4c.Autoplay and J4c.OpenPresents and Hrq())then return end
local MZf=os.clock()
if MZf-L2i<1.2 or urx("InElevator")or not Kd4("FloorActive")then return end
local LRe=Z07()
if not LRe or LRe.Parent~=TNM()or udE:GetAttribute("DropMode")or LRe:GetAttribute("DropMode")
or E0m.input:GetFocusedTextBox()then return end
local HrW=hQW()
for J38=1,4 do
if HrW[J38]~="ChristmasPresent"then
QOX[J38]=nil
elseif MZf>=(QOX[J38]or 0)then
local Dp0=JT6()
if Dp0.chaser or Dp0.seen or XsD()then return end
if dj8(J38,"ChristmasPresent")then
QOX[J38]=MZf+5
epi="Opening a present"
end
return
end
end
end
E0m.spawn(function()
while Imo do
pcall(I1r)
pcall(oRw)
task.wait(0.25)
end
end)
end






local D5v={}
SoG.ability=D5v
do
local function Nrx()
local OMo=Z07()
local rPt=OMo and OMo:FindFirstChild("Abilities")
local Oqe=rPt and rPt:FindFirstChild("Ability1")
if not Oqe then return false end
local xCg=Oqe:FindFirstChild("CurrentCooldown")
return not xCg or xCg.Value<=0
end

local function qln()
local HgY=Z07()
local gtb=HgY and HgY.Abilities:FindFirstChild("Ability1")
local waf=gtb and gtb:FindFirstChild("AbilityCost")
return waf and tonumber(waf.Value)or 0
end
local function SsA()
local bzy=Kd4()
local Di1=bzy and bzy:FindFirstChild("PlayerStats")
local fYG=Di1 and Di1:FindFirstChild(udE.Name)
local k6c=fYG and fYG:FindFirstChild("SurvivalPoints")
return k6c and tonumber(k6c.Value)or 0
end

local function ohZ()
local NM6={}
for I83,X2k in ipairs(Fel:GetPlayers())do
local SuO=X2k~=udE and X2k.Character
local eF7=SuO and SuO:FindFirstChildOfClass("Humanoid")
if eF7 and eF7.Health>0 and SuO.Parent==TNM()then
local yvD=SuO:GetPivot().Position

local dRO=math.huge
for FWx,lQI in ipairs(JT6().list)do
if lQI.target==SuO then dRO=math.min(dRO,K1g(lQI.pos,yvD))end
end
local YAh=SuO:FindFirstChild("Decoding")
NM6[#NM6+1]={c=SuO,hp=eF7.Health,maxHp=eF7.MaxHealth,pos=yvD,safe=Lr0(yvD),
chased=dRO,extracting=YAh~=nil and YAh.Value~=nil,treadmill=SuO:GetAttribute("TreadmillMode")or SuO:GetAttribute("TreadmillForceMovement"),d=BT4()and K1g(yvD,BT4().Position)or math.huge}
end
end
return NM6
end
local function nod()
local w0y,Wtt,eeL=BT4(),nil,math.huge
for Kas,qC1 in ipairs(AON())do
local mYx=NOV(qC1)
if w0y and mYx and HQ5(qC1,"Completed")==false then
local PwB=K1g(mYx.Position,w0y.Position)
if PwB<eeL then Wtt,eeL=qC1,PwB end
end
end
return Wtt,eeL
end
local function IpM()
local kC0=JT6()
local e6B=kC0.chaser
local g0v=YSX()
local FdV=BT4()
local EZ5,syb=nod()
local Hpc=0
for Z1z=1,3 do if not hQW()[Z1z]then Hpc+=1 end end

local Y4K=0
local vok=false
for jEM,sMV in ipairs(kC0.list)do
if not sMV.recalled and not o7x(sMV.m,sMV.p)and not sMV.busy then
if sMV.d<26 then Y4K+=1 end
if sMV.p.lethal and sMV.d<32 then vok=true end
end
end
local g4s=Mnh
local Bmj=(FdV and g4s and g4s.room==BBX()and SoG.inPocket and SoG.inPocket(g4s,FdV.Position))==true
local mKj=(Bmj and kC0.nearest<32)
or((SoG.stuck or 0)>0.35 and kC0.nearest<26)
or(Y4K>=2 and kC0.nearest<22)
return{
machineDist=syb,freeSlots=Hpc,cost=qln(),tapes=SsA(),mates=ohZ,
th=kC0,chaser=e6B,gap=e6B and(e6B.d-e6B.p.kill)or math.huge,
seen=kC0.seen,nearest=kC0.nearest,onMachine=kkX(),
hp=g0v and g0v.Health or 0,maxHp=g0v and g0v.MaxHealth or 3,
stamina=urx("CurrentStamina")or 0,maxStamina=urx("Stamina")or 100,
status=Iqk,cornered=mKj,threatsClose=Y4K,lethalClose=vok,
}
end
local function bsJ(HQI,nht)return HQI.chaser~=nil and HQI.gap<nht end
local function TUb(d91)return d91.cost<=0 or d91.tapes>=d91.cost end


D5v.policy={

Toodles=function()return true,"random buff"end,

Blott=function(yhE)
if not TUb(yhE)then return false end
return bsJ(yhE,16)or(yhE.cornered and yhE.nearest<26)or(yhE.threatsClose>=2 and yhE.nearest<24),"decoy"
end,

Bobette=function(UEh)
if J4c.AutoBox then return bsJ(UEh,10)or(UEh.cornered and UEh.nearest<22),"box"end
return(bsJ(UEh,6)or(UEh.cornered and UEh.nearest<20)or(bsJ(UEh,14)and UEh.stamina<25))and UEh.hp<=2,"box"
end,

Brightney=function()return Kd4("BlackOut")==true,"night light"end,

Brusha=function(hBa)return not hBa.onMachine and hBa.machineDist<9 and not hBa.chaser,"paint machine"end,

Coal=function(a8I)return bsJ(a8I,28)and a8I.chaser.d-a8I.chaser.p.kill>7,"avalanche"end,

Cocoa=function(kN4)return not kN4.onMachine and kN4.machineDist<9 and kN4.freeSlots>0 and not kN4.chaser,"bonbon"end,


Connie=function(vyj)
if vyj.chaser and vyj.chaser.p.lethal then return false end
if vyj.lethalClose and not vyj.chaser then return false end
local Idx=bsJ(vyj,20)
local cRj=bsJ(vyj,28)and vyj.stamina<30
local P6K=vyj.seen and vyj.nearest<18
local wpi=vyj.cornered and vyj.nearest<28
local ftA=vyj.threatsClose>=2 and vyj.nearest<24
return(Idx or cRj or P6K or wpi or ftA),"haunting escape"
end,

Cosmo=function(lQE)
if lQE.hp<3 then return false end
for End,h8o in ipairs(lQE.mates())do
if h8o.hp<=1 and h8o.hp<h8o.maxHp then return true,"heart to "..h8o.c.Name,h8o.c end
end
return false
end,

Flutter=function(Ybm)
return bsJ(Ybm,12)or(Ybm.cornered and Ybm.nearest<20)or(bsJ(Ybm,20)and Ybm.stamina<25),"dash"
end,

Flyte=function(wzF)
return bsJ(wzF,25)or(wzF.threatsClose>=2 and wzF.nearest<26)or(hHe()and wzF.chaser~=nil),"gust"
end,

Gigi=function(NWA)return NWA.freeSlots>0 and not NWA.chaser,"surprise item"end,

Glisten=function(Jsy)
if not(bsJ(Jsy,10)or(Jsy.cornered and Jsy.nearest<20)or(Jsy.threatsClose>=2 and bsJ(Jsy,18)))then return false end
for khT,osu in ipairs(Jsy.mates())do
if osu.safe>45 and K1g(osu.pos,Jsy.chaser and Jsy.chaser.pos or osu.pos)>45 and BT4()and K1g(osu.pos,BT4().Position)<78 then return true,"reflect to "..osu.c.Name,osu.c end
end
return false
end,
}
local function XfA(xRL)
local O8N=BT4()
return O8N and not pog(O8N.Position,xRL+Vector3.new(0,1.5,0))
end
local XL2=D5v.policy

XL2.Goob=function(SOr)
if SOr.chaser then return false end
for zok,IFc in ipairs(SOr.mates())do
if IFc.d<72 and IFc.chased<14 and not IFc.extracting and XfA(IFc.pos)then return true,"hug "..IFc.c.Name,IFc.c end
end
return false
end

XL2.Gourdy=function(ZzL)
for sEe,a5y in ipairs(ZzL.mates())do if a5y.d<12 then return true,"trick or treat"end end
return false
end

XL2.Rudie=function(I3r)
return bsJ(I3r,11)or(I3r.cornered and I3r.nearest<20)or(bsJ(I3r,20)and I3r.stamina<25),"antler charge"
end

XL2.Scraps=function(QRy)
if not(bsJ(QRy,14)or(QRy.cornered and QRy.nearest<22)or(QRy.threatsClose>=2 and bsJ(QRy,20)))then return false end
for KEG,uV3 in ipairs(QRy.mates())do
if uV3.d>25 and uV3.d<78 and uV3.safe>40 and K1g(uV3.pos,QRy.chaser and QRy.chaser.pos or uV3.pos)>40 and XfA(uV3.pos)then return true,"grapple to "..uV3.c.Name,uV3.c end
end
return false
end

XL2.Pebble=function(fyg)
if fyg.hp<=1 then return false end
if J4c.PlayMode=="Distractor"and not fyg.chaser and fyg.nearest<55 then
return true,"speak (pull aggro)"
end
for oV0,mcM in ipairs(fyg.mates())do
if mcM.hp<=1 and mcM.chased<18 and mcM.d<50 then return true,"speak (save "..mcM.c.Name..")"end
end
return false
end

XL2.Shelly=function(SNf)
for bjM,tm5 in ipairs(SNf.mates())do
if tm5.extracting and tm5.d<58 then return true,"inspire "..tm5.c.Name,tm5.c end
end
return false
end

XL2.Soulvester=function(Mrj)
if Mrj.hp<2 then return false end
for yvS,PWg in ipairs(Mrj.mates())do
if PWg.chased<10 and PWg.d<58 and not PWg.c:GetAttribute("GuardedBy")then return true,"shield "..PWg.c.Name,PWg.c end
end
return false
end

XL2.Sprout=function(hIK)
if not TUb(hIK)then return false end
local InM
for bAE,EYh in ipairs(hIK.mates())do
if EYh.hp<EYh.maxHp and EYh.d<58 and(not InM or EYh.hp<InM.hp)then InM=EYh end
end
if InM then return true,"heal "..InM.c.Name,InM.c end
return false
end

XL2.Teagan=function(w3V)return w3V.hp<w3V.maxHp and TUb(w3V)and w3V.tapes>=75,"tea time"end

XL2.Tisha=function(QtX)
for MMB,A8O in ipairs(QtX.mates())do if A8O.d<36 and(A8O.chased<25 or A8O.treadmill or hHe())then return true,"tidy up"end end
return false
end
XL2.Astro=function(zxn)
for C0z,iwq in ipairs(zxn.mates())do
if iwq.d<=50 then
local XOF=iwq.c:FindFirstChild("Stats")
local rPA=XOF and XOF:FindFirstChild("CurrentStamina")
local X6m=XOF and XOF:FindFirstChild("Stamina")
if rPA and X6m and X6m.Value>0 then
local E51=rPA.Value/X6m.Value
if E51<0.2 or(E51<0.5 and(iwq.chased<35 or hHe()))then
return true,"restore team stamina"
end
end
end
end
return false
end

local rSD,WcK,xzd
XL2.Vee=function(DAY)
if rSD~=BBX()or WcK~=Kd4("Floor")or xzd~=Z07()then return true,"opening mic check"end
return DAY.seen or DAY.chaser~=nil or(Jn6()>1 and Kd4("BlackOut")==true),"mic check"
end
XL2.Blot=XL2.Blott

XL2.Waxwell=function()return true,"ignite"end


XL2.Ginger=function(tkm)
if not TUb(tkm)or bsJ(tkm,25)then return false end
for zLG,wda in ipairs(tkm.mates())do
local t6J=wda.c:FindFirstChild("HumanoidRootPart")
local kVQ=t6J and t6J:FindFirstChild("GingerHealPrompt")
local Xzx=kVQ and math.min(26,math.max(8,kVQ.MaxActivationDistance-0.5))or 0
if wda.hp<wda.maxHp and kVQ and kVQ.Enabled and wda.d<=Xzx then
return true,"heal "..wda.c.Name,wda.c,kVQ
end
end
return false
end

XL2.Squirm=function(SBj)return not SBj.onMachine and SBj.machineDist<9 and not SBj.chaser,"book snack"end

D5v.hold={Astro=1,Squirm=4,Ginger=2.1}
D5v.allowOnMachine={Toodles=true}
local wEl=-math.huge
local ypZ,dEU,AoK
function D5v.tryUse()
if not((J4c.AutoBox or(J4c.UseAbility and J4c.Autoplay))and Hrq())then return end
if urx("InElevator")or not Kd4("FloorActive")then return end
local qRb=Z07()
local lIk=qRb and qRb:GetAttribute("ToonName")
local jvp=J4c.UseAbility and J4c.Autoplay
if not jvp and not(J4c.AutoBox and lIk=="Bobette")then return end
if J4c.AutoBox and lIk=="Bobette"and(E0m.input:GetFocusedTextBox()or E0m.travelTween)then return end

if qRb and qRb:FindFirstChild("BoxAbilityActive")then
D5v.pending=nil
if not jvp then return end
local qKt=JT6()
if not qKt.chaser and qKt.nearest>30 and os.clock()-wEl>1.5 then
wEl=os.clock()
cHn(SNx.UseAbility,0.08)
end
return
end
local k6H,ETH=BBX(),Kd4("Floor")
if qRb~=ypZ or k6H~=dEU or ETH~=AoK then
ypZ,dEU,AoK=qRb,k6H,ETH
D5v.opening,D5v.pending,D5v.backoff=nil,nil,nil
end
local YfR=lIk and D5v.policy[lIk]

if D5v.pending and os.clock()-D5v.pending>1.5 then
if Nrx()then D5v.backoff=os.clock()+8
elseif D5v.opening then rSD,WcK,xzd=D5v.opening[1],D5v.opening[2],D5v.opening[3]end
D5v.opening=nil
D5v.pending=nil
end
if os.clock()<(D5v.backoff or 0)or os.clock()<(D5v.holdingUntil or 0)then return end
if D5v.pending or not YfR or not Nrx()or os.clock()-wEl<1 then return end
if kkX()and not D5v.allowOnMachine[lIk]then return end
local BJ0,gHy,fm8,lJv=YfR(IpM())
if BJ0 and lJv then
local N4m=math.clamp(math.max(tonumber(lJv.HoldDuration)or 0,D5v.hold[lIk]or 0),0.15,5)
wEl=os.clock()
D5v.holdingUntil=wEl+N4m+0.4
D5v.pending=wEl+N4m
epi="Ability: "..gHy
zyP()
local UQD=pcall(function()lJv:InputHoldBegin()end)
if UQD then
local Fmp=os.clock()+N4m+0.25
local XOh=fm8 and fm8:FindFirstChildOfClass("Humanoid")
local eOt=false
while Imo and J4c.Autoplay and J4c.UseAbility and Hrq()and Kd4("FloorActive")and not urx("InElevator")and os.clock()<Fmp do
task.wait(0.05)
if not lJv.Parent or not lJv.Enabled then break end
if XOh and XOh.Health>=XOh.MaxHealth then break end
local iDv,Abh=BT4(),sg9(lJv.Parent)
if not iDv or not Abh or(iDv.Position-Abh).Magnitude>lJv.MaxActivationDistance+1 then eOt=true;break end
if XsD()then eOt=true;break end
end
pcall(function()lJv:InputHoldEnd()end)
if eOt then D5v.pending=nil end
end
D5v.holdingUntil=0
D5v.backoff=os.clock()+3
elseif BJ0 then
if fm8 then

local NzB=udE:GetMouse().Target
if not NzB or not NzB:IsDescendantOf(fm8)then return end
end
if game:GetService("UserInputService"):GetFocusedTextBox()then return end
wEl=os.clock()
local UoF=tonumber(qRb:GetAttribute("HoldAbilityDuration"))
local Egq=(UoF and UoF>0)and UoF or D5v.hold[lIk]
if Egq and Egq>0 then
D5v.holdingUntil=wEl+Egq+0.4
end

D5v.pending=wEl+(Egq or 0)
if lIk=="Vee"and gHy=="opening mic check"then
D5v.opening={BBX(),Kd4("Floor"),qRb}
end
cHn(SNx.UseAbility,(Egq and Egq>0)and(Egq+0.35)or 0.08)
epi="Ability: "..tostring(gHy or lIk)
end
end
E0m.spawn(function()
while Imo do
pcall(D5v.tryUse)
task.wait(0.2)
end
end)
end





do
local IMj={}
SoG.gifts=IMj
local oIL=wNI()
local BdX=-math.huge
local function uMn()
return Imo and J4c.Presents and J4c.Autoplay and Hrq()and Kd4()~=nil and frn:GetAttribute("Christmas26")==true
end

local function mij()
return uMn()and Kd4("FloorActive")==true and not urx("InElevator")
end
local function sF1()
if not uMn()then return false end
if not urx("InElevator")then return Kd4("FloorActive")==true end
local LBC=workspace:FindFirstChild("Elevators")
local KRn=LBC and LBC:FindFirstChild("Elevator")
if not KRn then return false end


local J0a,hXB=KRn:FindFirstChild("ElevatorDoor"),KRn:FindFirstChild("Positions")
local RGs,FKG=hXB and hXB:FindFirstChild("DoorOpen"),hXB and hXB:FindFirstChild("DoorClose")
if J0a and J0a:IsA("Model")and RGs and FKG then
local dhr=J0a:GetPivot().Position
return(dhr-RGs.Position).Magnitude<(dhr-FKG.Position).Magnitude
end
local Kti=KRn:FindFirstChild("Opened")
return Kti~=nil and Kti.Value==true
end
local function LA6()
local Hjf=Z07()
return Hjf~=nil and Hjf:GetAttribute("Christmas26Present")~=nil
end




local jFd={
[1]={low=0.50,mid=0.75,gifts=1,machines=1},
[2]={low=0.55,mid=0.80,gifts=2,machines=1},
[3]={low=0.55,mid=0.80,gifts=2,machines=1},
[4]={low=0.45,mid=0.70,gifts=1,machines=1},
[5]={low=0.45,mid=0.70,gifts=1,machines=1},
[6]={low=0.35,mid=0.65,gifts=1,machines=2},
[7]={low=0.35,mid=0.60,gifts=1,machines=2},
[8]={low=0.30,mid=0.55,gifts=1,machines=3},
}
local function eO5()
local RlY=0
for CSI,FJS in ipairs(vZM())do
local vFz=FJS:FindFirstChildOfClass("Humanoid")
if vFz and vFz.Health>0 then RlY+=1 end
end
if RlY<=0 then RlY=#Fel:GetPlayers()end
return math.clamp(RlY,1,8)
end
local function Sdk()
return jFd[eO5()]
end
local function pLJ()
for tTy,OKW in ipairs(JT6().list)do
local CrZ=tostring(OKW.m and OKW.m.Name or"")
local XLa=tostring(OKW.p and OKW.p.name or"")
if CrZ=="BlueBobette"or XLa=="Blue Bobette"or CrZ:lower():find("bluebobette",1,true)then
return true
end
end
return false
end
local function zR0()
local D6U,Ja1=frn and frn:GetAttribute("Cheer"),frn and frn:GetAttribute("CheerMax")
if type(D6U)~="number"or type(Ja1)~="number"or Ja1<=0 then return nil end
return D6U/Ja1
end
local rCT,hZ6=false,false
local function y2q()
if not uMn()then return false end
local K9F=pLJ()
local Xht=zR0()
local kud=Xht~=nil and Xht<0.25
if K9F and not hZ6 then
hZ6=true
if J4c.MonsterAlerts then urY("Blue Bobette!","All effort on presents, grabbing Ichor on the way.","Threat")end
elseif not K9F then
hZ6=false
end
if kud and not rCT then
rCT=true
if J4c.MonsterAlerts then urY("Cheer critical (<25%)!","Doubled urgency, presents ASAP until recovered.","Threat")end
elseif Xht~=nil and Xht>=0.30 then
rCT=false
end
if K9F or kud then
IMj.needMachine=false
IMj.machineQuota=0
return true
end
return false
end
IMj.urgent=y2q
local function pwe()
local VtK=Z07()
if y2q()then return 1 end
if VtK and L8B:HasTag(VtK,"BobetteNaughty")then return 1 end
local e8v=zR0()
if J4c.PlayMode=="Survivalist"then
if e8v~=nil and e8v<0.85 then return 1 end
return 2
end
if e8v==nil then return 2 end
local AkZ=Sdk()
local mfb=J4c.PlayMode=="Extractor"and math.max(0.25,AkZ.low-0.10)or AkZ.low
local ZLv=J4c.PlayMode=="Extractor"and math.max(mfb+0.15,AkZ.mid-0.10)or AkZ.mid
if e8v<mfb then return 1 end
return e8v<=ZLv and 2 or 3
end
IMj.level=pwe
IMj.giftCount=0
IMj.machineQuota=0
IMj.needMachine=false
IMj.onMachineDone=function()
if IMj.machineQuota>0 then
IMj.machineQuota-=1
if IMj.machineQuota<=0 then
IMj.needMachine=false
end
else
IMj.needMachine=false
end
end
IMj.resetQuota=function()
IMj.giftCount=0
IMj.machineQuota=0
IMj.needMachine=false
rCT=false
hZ6=false
end
local function SIY(gcs,TK5)
local qG6,BsX,eu2=BT4(),nil,math.huge
for Lhc,OQr in ipairs(vZM())do
local AzX=OQr:FindFirstChildOfClass("Humanoid")
local Lo2=OQr:FindFirstChild("HumanoidRootPart")
if qG6 and OQr~=Z07()and AzX and AzX.Health>0 and Lo2 and(gcs or os.clock()>=(oIL[OQr]or 0))then
local GkI=TK5 and(Lo2.Position-qG6.Position).Magnitude or K1g(Lo2.Position,qG6.Position)
if GkI<eu2 then BsX,eu2=OQr,GkI end
end
end
return BsX,eu2
end
local function Mwa(IMW)
local EFE=IMW and IMW:FindFirstChild("Config")
local c0J=EFE and EFE:FindFirstChild("ModuleName")
return c0J and c0J.Value or""
end
local function j0f(bPl,msD,DVl)
local Mf3=NM9:FindFirstChild("Events")
Mf3=Mf3 and Mf3:FindFirstChild("Christmas26Gift")
if not Mf3 then return end

local q8a="Generic:1"
pcall(function()
local cCT=require(NM9.Modules.Christmas26.Christmas26GiftLines)
if type(cCT.wheel)~="function"then return end
local dKl=cCT.wheel(Mwa(Z07()),Mwa(bPl))
if type(dKl)~="table"or#dKl==0 then return end
local HoM=dKl[math.random(#dKl)]
if type(HoM)=="table"and type(HoM.key)=="string"and HoM.key~=""then q8a=HoM.key end
end)

if E0m.generation~=DVl or msD~=Z07()or not LA6()or not sF1()then return end
local nkl,txF=TNM(),BT4()
if not nkl or msD.Parent~=nkl or bPl.Parent~=nkl or not txF then return end
local zi4,Jpx=bPl:FindFirstChildOfClass("Humanoid"),bPl:FindFirstChild("HumanoidRootPart")
if not zi4 or zi4.Health<=0 or not Jpx then return end
local SF4=(Jpx.Position-txF.Position).Magnitude
if SF4>20 or(not urx("InElevator")and SF4>=19)then return end
Mf3:FireServer("Give",bPl,q8a)
BdX=os.clock()

if y2q()then
IMj.giftCount=0
IMj.machineQuota=0
IMj.needMachine=false
else

local rcR=Sdk()
local TbE=J4c.PlayMode=="Survivalist"and 2 or rcR.gifts
local zgY=J4c.PlayMode=="Extractor"and math.max(rcR.machines,2)or(J4c.PlayMode=="Survivalist"and 1 or rcR.machines)
local tm1=zR0()
IMj.giftCount+=1
if J4c.PlayMode=="Survivalist"and(tm1==nil or tm1<0.85)then
IMj.needMachine=false
elseif IMj.giftCount>=TbE and#bJF()>0 then
IMj.giftCount=0
IMj.machineQuota=zgY
IMj.needMachine=true
end
end
epi="Giving a present to "..bPl.Name
end

local function Kn1()
if os.clock()-BdX<2 or not LA6()or not sF1()then return end
local aTO,sMJ=Z07(),E0m.generation
local Vmg,bkc=SIY(true,true)
if not Vmg or bkc>20 then return end
if not urx("InElevator")then
if bkc>=18 then return end
task.wait(0.4+math.random()*0.5)
end
j0f(Vmg,aTO,sMJ)
end
E0m.spawn(function()
while Imo do
pcall(Kn1)
task.wait(0.3)
end
end)
local function Qzc(gBw)
return usJ(gBw)==0 and not dYX(gBw,1.1)and not SoG.nearSatchel(gBw)
end
local function Oiz(xID,YK7)
local G6V,V4X=BBX(),BT4()
local b7U=G6V and G6V:FindFirstChild("Christmas26Presents")
local A3m,Cls=nil,xID
for ppA,ouF in ipairs(b7U and b7U:GetChildren()or{})do

if ouF==YK7 then continue end
local MhC=ouF:FindFirstChildWhichIsA("ProximityPrompt",true)
if V4X and MhC and MhC.Enabled and os.clock()>=(oIL[ouF]or 0)then
local wky=sg9(MhC.Parent)
local l0q=wky and K1g(wky,V4X.Position)or math.huge
if l0q<Cls and Qzc(wky)then A3m,Cls=ouF,l0q end
end
end
return A3m
end


local function Yfq(Nr9,EGV,jq5)
local q8h=Nr9:FindFirstChildWhichIsA("ProximityPrompt",true)
local Ph9=q8h and q8h.Parent
local l62=Ph9 and sg9(Ph9)
local function YP4()
return jq5()or LA6()~=EGV or not Nr9.Parent
or q8h.Parent~=Ph9 or not q8h.Enabled or not q8h:IsDescendantOf(Nr9)
end
if not l62 or YP4()then return false end
local FDQ=math.clamp(q8h.MaxActivationDistance-1,1,EGV and 8 or 6)
local fvv=EGV and"To tree"or"To present"
local hDi=BT4()
if not hDi then return false end
if(hDi.Position-l62).Magnitude>q8h.MaxActivationDistance then
if not SoG.approachPrompt(l62,Ph9,q8h,YP4,fvv,FDQ)or YP4()then return false end
end
local pQW=sg9(Ph9)
hDi=BT4()
if not hDi or not pQW or(hDi.Position-pQW).Magnitude>q8h.MaxActivationDistance then return false end
SoG.interacting=true
EJc(q8h.HoldDuration)
SoG.interacting=false
return true
end

IMj.next=function()
if not mij()then return nil end
local q9Y=BT4()
if not q9Y then return nil end
local Zez=pwe()
local v7R=Zez==3 and J4c.ItemDetour or(Zez==1 and 260 or(J4c.PlayMode=="Extractor"and 110 or 160))
local uGF=L8B:GetTagged("Christmas26GiftTree")[1]
local Iem=uGF and uGF:IsDescendantOf(workspace)and sg9(uGF)
local oze=E0m.generation
local function bCr()
return not mij()or E0m.generation~=oze or hHe()or SoG.departureSeconds()~=nil
or XsD()
end
if LA6()then
local EwP,JvM=SIY()
if EwP then

if JvM<18 or JvM>v7R then return nil end
return function()
Iqk="Delivering a present"
local GWh=EwP:GetPivot().Position
local xCc=hv2(GWh,14,function()
return bCr()or not LA6()or EwP.Parent~=TNM()or(EwP:GetPivot().Position-GWh).Magnitude>12
end,16)
if not xCc and(EwP:GetPivot().Position-GWh).Magnitude<=12 then oIL[EwP]=os.clock()+8 end
end
end
if not SIY(true)and Iem and os.clock()>=(oIL[uGF]or 0)and K1g(Iem,q9Y.Position)<v7R then
return function()
Iqk="Putting a present under the tree"
if Yfq(uGF,true,bCr)then
task.wait(0.6)
if not LA6()and not y2q()then
local Whj=Sdk()
local C4w=J4c.PlayMode=="Survivalist"and 2 or Whj.gifts
local ysc=J4c.PlayMode=="Extractor"and math.max(Whj.machines,2)or(J4c.PlayMode=="Survivalist"and 1 or Whj.machines)
local o8K=zR0()
IMj.giftCount+=1
if J4c.PlayMode=="Survivalist"and o8K~=nil and o8K<0.85 then
IMj.needMachine=false
elseif IMj.giftCount>=C4w and#bJF()>0 then
IMj.giftCount=0
IMj.machineQuota=ysc
IMj.needMachine=true
end
end
end
if LA6()then oIL[uGF]=os.clock()+15 end
end
end
return nil
end
if not(SIY(true)or Iem)then return nil end
local ncD=Oiz(v7R,uGF)
if not ncD then return nil end
return function()
Iqk="Fetching a present"
oIL[ncD]=os.clock()+8
if Yfq(ncD,false,bCr)then task.wait(0.4)end
end
end
end


function SoG.gifts.run()
local NlY=SoG.gifts.next()
if NlY then NlY()return true end
return false
end

function SoG.gifts.pressing()
if J4c.PlayMode=="AbsoluteGrind"then
return SoG.gifts.urgent()and SoG.gifts.next()~=nil
end
if not SoG.gifts.urgent()and SoG.gifts.needMachine and#bJF()>0 then return false end
return SoG.gifts.level()==1 and SoG.gifts.next()~=nil
end



local function MkT()
for v1h,sKl in ipairs(JT6().list)do
if sKl.p.kind=="gourdy"and sKl.m:GetAttribute("IsStationary")~=false then
local aqL=tonumber(sKl.m:GetAttribute("GourdyRagePercent"))or 0
if aqL>=70 then return sKl end
end
end
end
local function CW0(Wsz)
local xzG=Wsz.m:FindFirstChild("HumanoidRootPart")
local SPm=xzG and xzG:FindFirstChild("GourdyFeedPrompt",true)
if not(SPm and DEj())then return false end
Iqk="Feeding Gourdy"
if hv2(xzG.Position,6,XsD)then
EJc(SPm.HoldDuration)
task.wait(0.4)
end
return true
end






do
local function Xrh(pTQ)
local cgF=pTQ:FindFirstChild("HumanoidRootPart")
local e3y=cgF and cgF:FindFirstChild("RageGUI")
local zIi=e3y and e3y:FindFirstChild("MaxFrame")
zIi=zIi and zIi:FindFirstChild("CurrentFrame")
if zIi and zIi:IsA("GuiObject")then return zIi.Size.X.Scale end
return pTQ:GetAttribute("GlistenRageTier")=="normal"and 0.5 or 0
end
local function tUc(lZV)
for dv4,lfU in ipairs(IM5())do
if K1g(lfU.pos,lZV)<23 then return true end
end
return false
end


SoG.glistenNeeds=function()
if J4c.Glisten==false then return nil end
for b4J,Pvr in ipairs(JT6().list)do
if Pvr.p.kind=="glisten"and not Pvr.m:GetAttribute("GlistenActivated")then
local mWf=Xrh(Pvr.m)
local nwH=SoG.glistenSit==Pvr.m
if mWf>=(nwH and 0.12 or 0.5)and not tUc(Pvr.pos)then return Pvr,mWf end
end
end
SoG.glistenSit=nil
return nil
end
SoG.babysitGlisten=function(E1C)
local vpH=E1C.m
SoG.glistenSit=vpH
local function rEE()
return not J4c.Glisten or XsD()or hHe()or not vpH.Parent or vpH:GetAttribute("GlistenActivated")==true
end
local k6M=os.clock()+30
while Imo and J4c.Autoplay and os.clock()<k6M do
local FAA=BT4()
if not FAA or rEE()then return end
local e0s=mix(vpH)
local s5z=Xrh(vpH)
if s5z<0.12 or tUc(e0s)then SoG.glistenSit=nil return end
local OW5=(e0s-FAA.Position).Magnitude
local enC=pog(e0s+Vector3.new(0,1.5,0),FAA.Position)
Iqk=("Calming Glisten (%d%%)"):format(s5z*100)
if OW5>20 or enC then

if not hv2(e0s,enC and 8 or 14,function()
return rEE()or(mix(vpH)-e0s).Magnitude>10
end,16)then task.wait(0.2)end
else
task.wait(0.2)
end
end
end
end







do
local tRo={spot=nil,spotAt=0,logged=nil}
SoG.event=tRo
tRo.goals=function()
local DSu={targets={},sites={}}
for auC,oHW in ipairs(L8B:GetTagged("DessaGoal"))do
if oHW:IsDescendantOf(workspace)then
local pMv=sg9(oHW)
if pMv then
local hpf=oHW:GetAttribute("DessaGoalOwner")
local tfx=hpf==nil or hpf==udE.UserId
if oHW:GetAttribute("DessaGoalStyle")=="Target"or oHW:GetAttribute("DessaProtected")~=nil then
DSu.targets[#DSu.targets+1]={inst=oHW,pos=pMv}
if tfx and not DSu.ownTarget then DSu.ownTarget=DSu.targets[#DSu.targets]end
else
DSu.sites[#DSu.sites+1]={inst=oHW,pos=pMv}
if tfx and not DSu.ownSite then DSu.ownSite=DSu.sites[#DSu.sites]end
end
end
end
end
DSu.any=#DSu.targets+#DSu.sites>0
return DSu
end

tRo.active=function()
if not Kd4("FloorActive")then return false end
local kqE=tRo.goals()
if kqE.any then return true,kqE end
if SoG.floorActiveAt and os.clock()-SoG.floorActiveAt<2.5 then return false,kqE end

if SoG.isLabs()and#AON()==0 and#uwG()==0 and Kd4()~=nil and(Kd4():GetAttribute("ComboRound")==true or Kd4():GetAttribute("IceHeadStomp")==true or string.find(tostring(Kd4():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
return false,kqE
end
return#AON()==0 and(Kd4("RequiredGenerators")or 0)>0 and not hHe(),kqE
end

tRo.log=function(B5u)
if not J4c.RecordDiagnostics then return end
local Hf3=tostring(Kd4("Message")or"")
local a9u=tostring(Kd4("Floor")).."|"..Hf3
if tRo.logged==a9u then return end
tRo.logged=a9u
local qAI={("%s floor %s msg=%q"):format(os.date("%H:%M:%S"),tostring(Kd4("Floor")),Hf3)}
for cbr,b3g in ipairs(B5u.targets)do qAI[#qAI+1]="  target "..b3g.inst:GetFullName()end
for qbl,HQ2 in ipairs(B5u.sites)do qAI[#qAI+1]="  site "..HQ2.inst:GetFullName().." ("..HQ2.inst.ClassName..")"end
local g5x=udE:FindFirstChildOfClass("PlayerGui")
local QLD={}
for cYG,hKr in ipairs(g5x and g5x:GetChildren()or{})do if hKr:IsA("ScreenGui")and hKr.Enabled then QLD[#QLD+1]=hKr.Name end end
qAI[#qAI+1]="  guis "..table.concat(QLD,",")
E0m.logReport("dandy_events.log",table.concat(qAI,"\n").."\n")
end

local function CIh(KS0,t3E)
local ylb=0
for tIj,CCM in ipairs(t3E.targets)do
local IWC=K1g(KS0,CCM.pos)
if IWC<70 then ylb+=(70-IWC)*3 end
end
for u0W,x02 in ipairs(t3E.sites)do
local cTp=K1g(KS0,x02.pos)
if cTp<35 then ylb+=(35-cTp)*2 end
end
return ylb
end
local function ezs(HCM)
local yXs,XSD=Mnh,BT4()
if not(yXs and XSD and yXs.room==BBX())then yXs=vtC()end
if not(yXs and XSD)then return nil end
local GwZ=PZy(yXs)
if not GwZ then return nil end
local Z8h,EBB
for HFl=1,160 do
local t2B,dMS=math.random(0,yXs.w-1),math.random(0,yXs.h-1)
local Huo=dMS*yXs.w+t2B
if GwZ[Huo]then
local cjJ=nro(yXs,Huo)
local VxZ=lvI(cjJ,XSD,nil)
if VxZ>-math.huge then
VxZ-=CIh(cjJ,HCM)


if not EBB or VxZ>EBB then Z8h,EBB=cjJ,VxZ end
end
end
end
return Z8h
end


local function svc()return#IM5()==0 end
tRo.run=function(ZEM)
tRo.log(ZEM)
local yJq=BT4()
if not yJq then return end
if svc()and ZEM.ownTarget and ZEM.ownSite then
local w0M,u7d=ZEM.ownTarget,ZEM.ownSite
local Qkl=JT6().chaser
Iqk="Event: leading the marked Twisted to the cage (last toon)"
if Qkl and Qkl.m==w0M.inst then


local G9T,hC8=iMs(u7d.pos-yJq.Position),iMs(Qkl.pos-yJq.Position)
if G9T.Magnitude>4 and hC8.Magnitude>0.5 and G9T.Unit:Dot(hC8.Unit)<0.2 and Qkl.d>9 then
KO8("flee",0.5)
hv2(u7d.pos,4,function()
local ZZY=JT6().chaser
return not ZZY or ZZY.m~=w0M.inst or ZZY.d<8 or Kd4("ObjectiveComplete")==true
end)
return
end
JWM()
return
end

if K1g(w0M.pos,yJq.Position)>45 then
hv2(w0M.pos,40,function()return XsD()end)
else
task.wait(0.2)
end
return
end
Iqk="Event: staying clear ("..(#ZEM.targets>0 and"team is caging a Twisted"or tostring(Kd4("Message")or"objective"))..")"
local FEw=os.clock()
local YR0=tRo.spot and(dYX(tRo.spot,1.05)~=nil or CIh(tRo.spot,ZEM)>60)
if not tRo.spot or YR0 or FEw-tRo.spotAt>12 then
tRo.spot,tRo.spotAt=ezs(ZEM),FEw
end
if tRo.spot and K1g(tRo.spot,yJq.Position)>5 then
hv2(tRo.spot,4,function()return XsD()or not tRo.active()end)
else
task.wait(0.25)
end
end
end


local function kEA()
local Kx4=workspace:FindFirstChild("Elevators")
return Kx4 and Kx4:FindFirstChild("Elevator")
end
function SoG.departureSeconds()
local HRN=tostring(Kd4("Message")or""):lower():gsub("<[^>]+>","")
local pnM=HRN:match("leaves in%s+(%d+)")or HRN:match("leaving in%s+(%d+)")
if not pnM and hHe()then pnM=HRN:match("closes in%s+(%d+)")end
return tonumber(pnM)
end

function SoG.routeTooLate(CM2,Nsb,AQ7,quA,FBA)
local lKW,Buw=0,AQ7
for G2B=FBA or 1,#(quA or{})do
local Kkt=quA[G2B].Position
lKW+=K1g(Buw,Kkt)
Buw=Kkt
end
lKW+=K1g(Buw,Nsb)
local GVV=math.max(1,Ard)
local lX5=math.max(GVV,a8H.runSpeed())
local viH=math.max(0,(urx("CurrentStamina")or 0)-3)
local oex=(J4c.SprintBoost or a8H.unlimited(Z07()))and lKW or math.min(lKW,viH/10*lX5)
local ski=oex/lX5+(lKW-oex)/GVV
return ski+2>=CM2
end
local function b0U()
Iqk="Heading to elevator"
local mo3,ARS=kEA(),BT4()
local v19,hfT=mo3 and mo3:FindFirstChild("Base"),mo3 and mo3:FindFirstChild("Opened")
local Uib=mo3 and mo3:FindFirstChild("Positions")
local Q3M=Uib and Uib:FindFirstChild("DoorClose")
if not(v19 and ARS)then return end

local RTt=hfT~=nil and hfT.Value==true
local QgA,MPl=mo3:FindFirstChild("ElevatorDoor"),Uib and Uib:FindFirstChild("DoorOpen")
if not RTt and QgA and MPl and Q3M and QgA:IsA("Model")then
local vf5=QgA:GetPivot().Position
RTt=(vf5-MPl.Position).Magnitude+1<(vf5-Q3M.Position).Magnitude
end
local glF=hHe()



if glF or SoG.departureSeconds()then RTt=true end
local Bxf=v19.Position
if not RTt and Q3M then

local wPj=Q3M.Position
local dPG=iMs(wPj-v19.Position)
dPG=dPG.Magnitude>0.5 and dPG.Unit or Vector3.new(0,0,-1)
Bxf=Vector3.new(wPj.X,v19.Position.Y,wPj.Z)+dPG*8
end
if RTt or K1g(Bxf,ARS.Position)>8 then

local function HD5()
local cUM=BT4()
if not cUM or K1g(Bxf,cUM.Position)<6 then return end
local yw1=tostring(Kd4("Message")or"")
local Eoq=Kd4("Panic")or Kd4("HurryUp")or yw1:lower():find("leaves in",1,true)~=nil
if hHe()or Eoq then
local JLy=SoG.departureSeconds()
a8H.deadline=JLy and SoG.routeTooLate(JLy,Bxf,cUM.Position,SoG.points,SoG.i)or false
KO8("panic",0.5)
end
end

SoG.dangerScale=glF and 0.35 or 1
local gNm,YXS=false,E0m.generation
local C3v,fPU=false,false
local function DZv()
if not Imo or not J4c.Autoplay or YXS~=E0m.generation then return true end
HD5()
if urx("InElevator")or(hfT and hfT.Value and not RTt)then return true end
local T5o=SoG.departureSeconds()
if glF or T5o then
local Owu=BT4()
if not C3v and T5o and Owu and SoG.routeTooLate(T5o,Bxf,Owu.Position,SoG.points,SoG.i)then
C3v=true
SoG.dangerScale=(urx("CurrentStamina")or 0)<15 and 0.55 or 0.2
Iqk="Emergency · Sprinting to elevator"

return true
end


local EiW,Iaw,W6Q=JT6().chaser,BT4(),SoG.points
if EiW and Iaw and EiW.d<20 and W6Q and SoG.i and W6Q[SoG.i]then
local DLL={{Position=Iaw.Position}}
for rb2=SoG.i,#W6Q do DLL[#DLL+1]=W6Q[rb2]end
if#DLL>=2 and mae(DLL,Iaw.Position,EiW.pos,EiW.d)>0.3 then fPU=true;return true end
end
return false
end
return XsD()
end
local function amR()
gNm=DZv()
return gNm
end
local M1I=false
if SoG.soloReady()and SoG.soloTweenPoint and os.clock()>=(SoG.retryTravelAt or 0)then

local Oi2=BT4()
local BXb=false
if Oi2 then
local vWb=Bxf-Oi2.Position
local s3Y=vWb.X*vWb.X+vWb.Z*vWb.Z
for YxV,WFb in ipairs(JT6().list)do
if not WFb.recalled and not o7x(WFb.m,WFb.p)then
local yAe=s3Y>0 and math.clamp(((WFb.pos.X-Oi2.Position.X)*vWb.X+(WFb.pos.Z-Oi2.Position.Z)*vWb.Z)/s3Y,0,1)or 0
if K1g(WFb.pos,Oi2.Position+vWb*yAe)<15 then BXb=true break end
end
end
end
if BXb and v19 and Q3M then
local TrY=iMs(Q3M.Position-v19.Position)
TrY=TrY.Magnitude>0.5 and TrY.Unit or Vector3.new(0,0,-1)
local YJx=Vector3.new(-TrY.Z,0,TrY.X)
local Fks={
v19.Position-TrY*18,
v19.Position+YJx*20,
v19.Position-YJx*20,
}
local xj3,JR4=nil,-1
for KMx,ImB in ipairs(Fks)do
local rcK=Lr0(ImB)
if rcK>JR4 then xj3,JR4=ImB,rcK end
end
if xj3 and JR4>14 then
SoG.soloTweenPoint(xj3,amR,"Flanking elevator",true)
end
end
local efy=SoG.soloTweenPoint(Bxf,amR,"To elevator",glF or SoG.departureSeconds()~=nil)
M1I=efy=="arrived"
end
if not M1I and not gNm then
local QVz=os.clock()
local I5k=false
M1I=hv2(Bxf,RTt and 2.5 or 6,function()
if amR()then return true end
local EQ1=BT4()
local vHT=os.clock()
if EQ1 and SoG.soloReady()and SoG.soloTweenPoint and K1g(Bxf,EQ1.Position)>10
and vHT>=(SoG.retryTravelAt or 0)and vHT-math.max(SoG.lastTweenAt or 0,QVz)>=2.5 then
I5k=true
return true
end
return false
end)
if I5k and not gNm and SoG.soloReady()and SoG.soloTweenPoint then
local IU1=SoG.soloTweenPoint(Bxf,amR,"To elevator",glF or SoG.departureSeconds()~=nil)
M1I=IU1=="arrived"
end
end
if C3v and gNm and Imo and J4c.Autoplay and YXS==E0m.generation and not urx("InElevator")then
gNm=false
M1I=hv2(Bxf,2.5,amR)
end

if not M1I and not gNm and Imo and J4c.Autoplay and BT4()and not DZv()and(glF or not SoG.lastPathOk)and SoG.legClear(BT4(),Bxf)then
mNs({{Position=Bxf}})
local rDL=os.clock()+1.5
while os.clock()<rDL and Imo and J4c.Autoplay and SoG.points and not DZv()do task.wait(0.05)end
zyP()
end
if fPU and Imo and J4c.Autoplay and YXS==E0m.generation then
SoG.dangerScale=1
JWM()
end
else
Iqk="Waiting by elevator"
end
SoG.dangerScale=1
end

local Edu=wNI()
local function GYI(KQW)
local bu6=KQW.ActionText:lower():match("^%s*(%a+)")
return bu6=="buy"or bu6=="purchase"
end
local function I9C()
local lNj={}
local a2B=workspace:FindFirstChild("Elevators")
for g8W,JKH in ipairs(a2B and a2B:GetDescendants()or{})do
if JKH:IsA("ProximityPrompt")and JKH.Enabled and JKH.Parent and GYI(JKH)
and os.clock()>=(Edu[JKH]or 0)then
lNj[#lNj+1]=JKH
end
end
return lNj
end



local NUZ={broken=false,snap=nil,floor=nil,who=nil}
E0m.spawn(function()
while Imo do
pcall(function()
local wPo=tonumber(Kd4("Floor"))
if NUZ.floor and wPo and wPo<NUZ.floor then NUZ.broken,NUZ.who=false,nil end
NUZ.floor=wPo or NUZ.floor
if not Kd4("DandyStoreOpen")then
if NUZ.snap then table.clear(Edu)end
NUZ.snap=nil
return
end
local WFK={}
for Y3z,j22 in ipairs(Fel:GetPlayers())do
local fhE=j22~=udE and j22.Character and j22.Character:FindFirstChild("Inventory")
if fhE then
for ZTO=1,4 do
local Gu1=fhE:FindFirstChild("Slot"..ZTO)
WFK[j22.Name..":"..ZTO]=Gu1 and tostring(Gu1.Value)or"None"
end
end
end
if NUZ.snap then
for riu,NBi in pairs(WFK)do
local pA5=NUZ.snap[riu]
if pA5~=nil and NBi~=pA5 and NBi~="None"and NBi~=""then
if not NUZ.broken then urY("Shop",(riu:match("^[^:]+")or"?").." bought - shopping is on","Activity")end
NUZ.broken,NUZ.who=true,riu
end
end
end
NUZ.snap=WFK
end)
task.wait(0.3)
end
end)
local function bhS()
Iqk="Shopping"
local Oc5=I9C()[1]
if not Oc5 then return end
local eKp,SvR=E0m.generation,workspace:FindFirstChild("Elevators")
local kcb=sg9(Oc5.Parent)
if not(SvR and kcb)then return end
local function lWL()
return not Imo or not J4c.Autoplay or not J4c.Shop or E0m.generation~=eKp
or not Kd4("DandyStoreOpen")or not Oc5:IsDescendantOf(SvR)or not Oc5.Enabled or not GYI(Oc5)
end
Edu[Oc5]=os.clock()+4
if not hv2(kcb,math.max(3,Oc5.MaxActivationDistance-2),lWL)then return end
task.wait(0.25+math.random()*0.3)
if lWL()then return end
local JBC,C9D=BT4(),sg9(Oc5.Parent)
if not JBC or not C9D or(JBC.Position-C9D).Magnitude>Oc5.MaxActivationDistance then return end
Edu[Oc5]=math.huge
EJc(Oc5.HoldDuration)
task.wait(0.5)
end

local function txL()
if SoG.soloReady()then return hHe()end
local IuH,uO5=Kd4("RequiredGenerators"),Kd4("GeneratorsCompleted")
if type(IuH)~="number"or type(uO5)~="number"or IuH<=0 then return false end
local NcP=IuH-uO5
if NcP<=0 then return true end
local pT6=0
for uPS,oee in ipairs(AON())do
if HQ5(oee,"Completed")==false and nid(oee)then pT6+=1 end
end
return pT6>=NcP
end


do
local gaJ
local ho0=wNI()


local function FXW()
return SoG.soloReady()and(tonumber(Kd4("GeneratorsCompleted"))or 0)==0 and#bJF()>0
end
local j8Y={
ichor=0,runStart=0,floorStart=0,lastProgressAt=0,lastProgSum=0,
abilityDone=false,abilityRoom=nil,abilityTriedAt=0,
spotted=wNI(),spotSkip=wNI(),capsulesSeen=wNI(),floorBanked={},
resetting=false,resetNotified=false,
machinesRun=0,floorsRun=0,capsulesRun=0,spotsRun=0,abilitiesRun=0,
estIchorPerMin=0,
}
SoG.grind=j8Y
do

local skq={Cosmo=true,Soulvester=true,Goob=true,Scraps=true,Glisten=true,Ginger=true,Sprout=true}
function j8Y.resetRun()
j8Y.ichor,j8Y.runStart,j8Y.floorStart=0,os.clock(),os.clock()
j8Y.lastProgressAt,j8Y.lastProgSum=os.clock(),0
j8Y.abilityDone,j8Y.abilityRoom,j8Y.abilityTriedAt=false,nil,0
j8Y.resetting,j8Y.resetNotified=false,false
j8Y.machinesRun,j8Y.floorsRun,j8Y.capsulesRun,j8Y.spotsRun,j8Y.abilitiesRun=0,0,0,0,0
table.clear(j8Y.floorBanked)
table.clear(j8Y.spotted)
table.clear(j8Y.spotSkip)
table.clear(j8Y.capsulesSeen)
end
function j8Y.onNewFloor(T5d)
local jzI=os.clock()
local YHE=tonumber(Kd4("Floor"))or 1
if j8Y.runStart<=0 or(YHE==1 and j8Y.floorsRun>0)then j8Y.resetRun()end
j8Y.abilityDone,j8Y.abilityRoom,j8Y.abilityTriedAt=false,T5d,0
j8Y.floorStart,j8Y.lastProgressAt,j8Y.lastProgSum=jzI,jzI,0
j8Y.resetting,j8Y.resetNotified=false,false
table.clear(j8Y.spotted)
table.clear(j8Y.spotSkip)
table.clear(j8Y.capsulesSeen)
end
function j8Y.onMachineDone()
j8Y.ichor+=5
j8Y.machinesRun+=1
j8Y.lastProgressAt=os.clock()
end
function j8Y.onCapsule(TOW)
if TOW and j8Y.capsulesSeen[TOW]then return end
if TOW then j8Y.capsulesSeen[TOW]=true end
j8Y.ichor+=2
j8Y.capsulesRun+=1
end
function j8Y.onFloorCleared(Ykp)
if not Ykp or j8Y.floorBanked[Ykp]then return end
j8Y.floorBanked[Ykp]=true
j8Y.ichor+=(Ykp>=16)and 6 or 5
j8Y.floorsRun+=1
end
function j8Y.onAbility()
if j8Y.abilityDone then return end
j8Y.abilityDone=true
j8Y.ichor+=5
j8Y.abilitiesRun+=1
end
function j8Y.onSpot(i4r)
if not i4r or j8Y.spotted[i4r]then return end
j8Y.spotted[i4r]=true
local J8D=tonumber(Kd4("Floor"))or 1
j8Y.ichor+=(J8D>=16)and 1.25 or 1
j8Y.spotsRun+=1
end
function j8Y.updateProgress()
local Gy7=0
for cRQ,LNC in ipairs(AON())do
Gy7+=tonumber(HQ5(LNC,"CurrentAmount"))or 0
end
if Gy7>j8Y.lastProgSum+0.5 then
j8Y.lastProgSum=Gy7
j8Y.lastProgressAt=os.clock()
end
end
function j8Y.updateTelemetry()
local F5I=os.clock()
local bqc=tonumber(Kd4("Floor"))or 1
local eMW=tonumber(Kd4("RequiredGenerators"))or math.max(4,#AON())
local ZyA=0
local nPd=BBX()
local Xyp=nPd and nPd:FindFirstChild("Items")
for ngc,hVa in ipairs(Xyp and Xyp:GetChildren()or{})do
if hVa.Name=="ResearchCapsule"or hVa.Name=="ExperimentCapsule"or hVa.Name=="Ichor"or hVa.Name=="IchorPickup"or hVa.Name=="IchorCapsule"then
ZyA+=1
end
end
local HGX=#uwG()
local KEF=(bqc>=16)and 1.25 or 1
local yCi=(bqc>=16)and 6 or 5
local KxY=eMW*5+5+yCi+math.min(ZyA,4)*2+HGX*KEF

local tWD=eMW*26+22+(bqc>10 and(bqc-10)*3 or 0)
local Mb8=KxY/math.max(0.5,tWD/60)
local lux=(j8Y.runStart>0)and math.max(0.25,(F5I-j8Y.runStart)/60)or 0.25
local FHm=j8Y.ichor/lux
j8Y.estIchorPerMin=Mb8
return FHm,Mb8,KxY
end
function j8Y.summary()
local Eyy,i1t=j8Y.updateTelemetry()
local GXJ=j8Y.abilityDone and"Abil OK"or"Abil..."
return("%.1f/m live · ~%.1f/m est · +%g (%s)"):format(Eyy,i1t,math.floor(j8Y.ichor+0.5),GXJ)
end
function j8Y.fireFloorAbility()

if j8Y.abilityDone or not Hrq()then return false end
if urx("InElevator")or not Kd4("FloorActive")then return false end
local SJj=Z07()
if not SJj then return false end
local t9p=tostring(SJj:GetAttribute("ToonName")or"")
if skq[t9p]then
j8Y.abilityDone=true
return false
end
local OO1=SJj:FindFirstChild("Abilities")
local SJY=OO1 and OO1:FindFirstChild("Ability1")
if not SJY then
j8Y.abilityDone=true
return false
end
local IOZ=SJY:FindFirstChild("CurrentCooldown")
if IOZ and IOZ.Value>0 then
j8Y.onAbility()
return true
end
if os.clock()-j8Y.abilityTriedAt<1.2 or E0m.input:GetFocusedTextBox()then return false end
j8Y.abilityTriedAt=os.clock()
local j16=tonumber(SJj:GetAttribute("HoldAbilityDuration"))or D5v.hold[t9p]
cHn(SNx.UseAbility,(j16 and j16>0)and(j16+0.25)or 0.08)
task.delay(0.45,function()
local J6S=Z07()
local nAT=J6S and J6S:FindFirstChild("Abilities")
local pEB=nAT and nAT:FindFirstChild("Ability1")
local cf3=pEB and pEB:FindFirstChild("CurrentCooldown")
if cf3 and cf3.Value>0 then j8Y.onAbility()end
end)
epi="ABSOLUTE GRIND · +5 Ichor ability"
return true
end
function j8Y.scanSpots()
local CZt=tostring(udE and udE.UserId or"")
for p0N,Hb3 in ipairs(JT6().list)do
if not j8Y.spotted[Hb3.m]then
local mg9=CZt~=""and Hb3.m:GetAttribute("EncounterCredited_"..CZt)==true
if mg9 or Hb3.sees or Hb3.chasing then
j8Y.onSpot(Hb3.m)
end
end
end
end
function j8Y.trySpotTwisted()
if not SoG.soloReady()or os.clock()-j8Y.floorStart>18 then return false end
local pUu,VED=YSX(),BT4()
if not(pUu and VED and pUu.Health>1)then return false end
local mNt=os.clock()
local iDt,wrY=nil,50
for OYa,pdy in ipairs(JT6().list)do
if not j8Y.spotted[pdy.m]and(j8Y.spotSkip[pdy.m]or 0)<=mNt
and not pdy.recalled and not o7x(pdy.m,pdy.p)
and not pdy.p.lethal and pdy.p.kind~="camper"and not pdy.p.zone
and pdy.d>14 and pdy.d<wrY then
iDt,wrY=pdy,pdy.d
end
end
if not iDt then return false end
j8Y.spotSkip[iDt.m]=mNt+60
Iqk="Grind · Spotting "..iDt.p.name.." (+1 Ichor)"
local tF9=iMs(VED.Position-iDt.pos)
local BPh=tF9.Magnitude>0.1 and tF9.Unit or Vector3.new(1,0,0)
local vdo=iDt.pos+BPh*26
local yLi=mNt+1.8
SoG.soloTweenPoint(vdo,function()
j8Y.scanSpots()
return not Imo or not J4c.Autoplay or J4c.PlayMode~="AbsoluteGrind"
or os.clock()>yLi or XsD()
or j8Y.spotted[iDt.m]==true
end,"Spotting (+1 Ichor)",true)
j8Y.scanSpots()
return true
end
function j8Y.checkPaceReset()
local UDJ=tonumber(Kd4("Floor"))or 1
if not SoG.soloReady()or UDJ<4 or Jn6()<2 or j8Y.resetting then return j8Y.resetting end
if os.clock()-j8Y.lastProgressAt>=60 then
j8Y.resetting=true
if not j8Y.resetNotified then
j8Y.resetNotified=true
urY("ABSOLUTE GRIND · Pace stalled","Banking floor/encounter Ichor and resetting.","Activity")
end
return true
end
return false
end
end

local function cXY()
local Dyd,d1J=YSX(),Z07()
local gRQ=BBX()
if epi:sub(1,6)=="Bumped"and os.clock()-(SoG.bumpAt or 0)>3 then epi=""end
if gRQ~=gaJ then
gaJ,Mnh,SoG.retryTravelAt,SoG.lastTweenAt=gRQ,nil,nil,0
SoG.groundOnly,SoG.recentFlee=nil,nil
E0m.hidingInProp,E0m.tweenNoclip,E0m.tweenNoclipUntil=false,false,nil
SoG.event.spot,SoG.primedSince,SoG.finishElev=nil,nil,nil
SoG.skateGoal,SoG.skateGoalAt,SoG.skateJumpAt=nil,nil,nil
SoG.exitedElevator,SoG.elevIdling,SoG.elevWaitAt,SoG.elevExitStarted=false,false,nil,nil
table.clear(nkn)
table.clear(kHw)
table.clear(ho0)
table.clear(yk0)
if SoG.gifts and SoG.gifts.resetQuota then SoG.gifts.resetQuota()end
if SoG.grind and SoG.grind.onNewFloor then SoG.grind.onNewFloor(gRQ)end
end

for LSR,oiM in ipairs(JT6().list)do
if not ho0[oiM.m]then

if not J4c.MonsterAlerts or urY(oiM.p.name,oiM.p.note,"Threat")~=false then ho0[oiM.m]=true end
end
end
local y5p=Dyd~=nil and Dyd.Health>0
if ZFc()then return end


if J4c.Autoplay and y5p and gRQ and d1J.Parent==TNM()and Kd4("FloorActive")and kkX()then
Iqk,epi="Leaving generator","Still on the machine: stopping again"
i3y()
return
end
if not J4c.Autoplay then
Iqk,epi="Paused",""
elseif J4c.Shop and NUZ.broken and Kd4("DandyStoreOpen")and y5p and#I9C()>0 then
bhS()
elseif not(y5p and d1J.Parent~=nil and d1J.Parent==TNM()and gRQ)then
Iqk=y5p and"Waiting for floor"or"Dead / spectating"
zyP()
if not Kd4("DandyStoreOpen")then table.clear(Edu)end
elseif not Kd4("FloorActive")then
SoG.exitedElevator,SoG.elevWaitAt,SoG.elevExitStarted,SoG.floorActiveAt=false,nil,nil,nil
Iqk="Waiting in elevator"
local uy9=os.clock()
if uy9>=(SoG.elevIdleAt or 0)then
SoG.elevIdleAt=uy9+3.5+math.random()*4.0
local tUP=workspace:FindFirstChild("Elevators")
local olN=tUP and tUP:FindFirstChild("Elevator")
local J4a=olN and olN:FindFirstChild("ElevatorHitBox")
local Quk=BT4()
if J4a and J4a:IsA("BasePart")and Quk and not E0m.input:GetFocusedTextBox()then
local nig=math.max(1.5,J4a.Size.X*0.5-2.5)
local c10=math.max(1.5,J4a.Size.Z*0.5-2.5)
local yjL=(math.random()*2-1)*nig
local lxj=(math.random()*2-1)*c10
local hci=J4a.CFrame:PointToWorldSpace(Vector3.new(yjL,0,lxj))
SoG.elevIdling=true
mNs({{Position=Vector3.new(hci.X,Quk.Position.Y,hci.Z)}})
end
end
elseif(function()
SoG.floorActiveAt=SoG.floorActiveAt or os.clock()
if SoG.elevIdling then
SoG.elevIdling=false
zyP()
end
if SoG.exitedElevator or hHe()or SoG.departureSeconds()then return false end
if SoG.elevExitStarted and os.clock()-SoG.elevExitStarted>4.5 then
SoG.exitedElevator=true
return false
end
local tEw=BT4()
if not tEw then return false end
local FwJ=workspace:FindFirstChild("Elevators")
local u0R=FwJ and FwJ:FindFirstChild("Elevator")
local GTf=u0R and u0R:FindFirstChild("ElevatorHitBox")
local qxI=false
if GTf and GTf:IsA("BasePart")then
local Yfr=GTf.CFrame:PointToObjectSpace(Vector3.new(tEw.Position.X,GTf.Position.Y,tEw.Position.Z))
qxI=math.abs(Yfr.X)<=GTf.Size.X*0.5+1.5 and math.abs(Yfr.Z)<=GTf.Size.Z*0.5+1.5
end
if urx("InElevator")or qxI then return true end
SoG.exitedElevator=true
return false
end)()then

local iqM=workspace:FindFirstChild("Elevators")
local i2h=iqM and iqM:FindFirstChild("Elevator")
local tQd=i2h and i2h:FindFirstChild("Base")
local Wrg=i2h and i2h:FindFirstChild("ElevatorHitBox")
local C9H=i2h and i2h:FindFirstChild("Positions")
local Crk=C9H and C9H:FindFirstChild("DoorClose")
local iFk=C9H and C9H:FindFirstChild("DoorOpen")
local CTb=i2h and i2h:FindFirstChild("ElevatorDoor")
local GjD=BT4()
local FnO=true
if CTb and CTb:IsA("Model")and iFk and Crk then
local j7j=CTb:GetPivot().Position
FnO=(j7j-iFk.Position).Magnitude<=(j7j-Crk.Position).Magnitude+1
end
if not FnO then
SoG.elevWaitAt=SoG.elevWaitAt or os.clock()
if os.clock()-SoG.elevWaitAt<2.0 then
Iqk="Waiting for elevator door"
zyP()
return
end
end
if tQd and Crk and GjD then
Iqk="Exiting elevator"
SoG.elevExitStarted=SoG.elevExitStarted or os.clock()
local VeZ=iMs(Crk.Position-tQd.Position)
VeZ=VeZ.Magnitude>0.5 and VeZ.Unit or Vector3.new(0,0,-1)
local dRS=Vector3.new(Crk.Position.X,GjD.Position.Y,Crk.Position.Z)+VeZ*12
mNs({{Position=dRS}})
task.wait(0.1)
else
SoG.exitedElevator=true
end
elseif urx("InElevator")and txL()then
Iqk="Waiting in elevator"
zyP()
elseif(hHe()or SoG.departureSeconds())and not urx("InElevator")then
if J4c.PlayMode=="AbsoluteGrind"and hHe()and SoG.grind then
SoG.grind.onFloorCleared(tonumber(Kd4("Floor"))or 1)
end


local ukN=JT6()
if ukN.chaser and ukN.chaseD<18 and not SoG.departureSeconds()then JWM()else b0U()end
elseif J4c.PlayMode=="AbsoluteGrind"and SoG.grind and(function()
SoG.grind.updateProgress()
SoG.grind.scanSpots()
epi=SoG.grind.summary()
if not SoG.grind.abilityDone then SoG.grind.fireFloorAbility()end
return SoG.grind.checkPaceReset()
end)()then

Iqk="Grind · Banking & resetting"
local Ing
for QVH,pNL in ipairs(JT6().list)do
if not o7x(pNL.m,pNL.p)and(not Ing or pNL.d<Ing.d)then Ing=pNL end
end
if Ing then
if SoG.soloReady()and SoG.soloTweenPoint then
SoG.soloTweenPoint(Ing.pos,function()return not Imo or not J4c.Autoplay or J4c.PlayMode~="AbsoluteGrind"end,"Resetting run",true)
else
mNs({{Position=Ing.pos}})
end
end
return
elseif J4c.PlayMode=="Distractor"and Dyd.Health>1 and bFP()then
return
elseif XsD()or(os.clock()<(SoG.leaveFleeUntil or 0)and JT6().nearest<math.max(J4c.FleeRange*1.3,35))then
JWM()
elseif SoG.groundOnly and os.clock()<SoG.groundOnly.settleUntil and Dyd.FloorMaterial==Enum.Material.Air then
Iqk="Waiting for landing"
elseif os.clock()<(D5v.holdingUntil or 0)then
Iqk="Using ability"
zyP()
elseif J4c.PlayMode~="AbsoluteGrind"and SoG.gifts.level()==1 and not(SoG.gifts.needMachine and#bJF()>0)and SoG.gifts.run()then
return
elseif J4c.PlayMode=="AbsoluteGrind"and SoG.gifts.urgent()and SoG.gifts.run()then
return
elseif J4c.PlayMode=="AbsoluteGrind"and SoG.grind and SoG.grind.trySpotTwisted()then
return
elseif MkT()and DEj()then
CW0(MkT())
elseif SoG.event.active()then
local UML,NwX=SoG.event.active()
SoG.event.run(NwX or SoG.event.goals())
elseif SoG.glistenNeeds()then
SoG.babysitGlisten((SoG.glistenNeeds()))
elseif J4c.PlayMode~="AbsoluteGrind"and(SoG.gifts.level()<=2 or not FXW())and not(SoG.gifts.needMachine and#bJF()>0)and SoG.gifts.run()then
return
elseif SoG.isLabs()and#AON()==0 and#uwG()==0 and Kd4()~=nil and(Kd4():GetAttribute("ComboRound")==true or Kd4():GetAttribute("IceHeadStomp")==true or string.find(tostring(Kd4():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
Iqk="Skating Score Attack"
local QrO=BT4()
if QrO and gRQ then
local cCf=os.clock()

if not SoG.skateGoal or K1g(SoG.skateGoal,QrO.Position)<8 or cCf>=(SoG.skateGoalAt or 0)then
local Dr1=gRQ:FindFirstChild("Waypoints")
local Eue=Dr1 and Dr1:GetChildren()or{}
local r1F
for vp7=1,6 do
if#Eue>0 then
local H2I=Eue[math.random(#Eue)]
local XPJ=sg9(H2I)
if XPJ and K1g(XPJ,QrO.Position)>18 then r1F=XPJ;break end
end
end
if not r1F then
local eNE=math.random()*math.pi*2
local bDy=28+math.random()*18
r1F=Vector3.new(QrO.Position.X+math.cos(eNE)*bDy,QrO.Position.Y,QrO.Position.Z+math.sin(eNE)*bDy)
end
SoG.skateGoal=r1F
SoG.skateGoalAt=cCf+3.5+math.random()*1.5
mNs({{Position=r1F}})
end

local GSk=iMs(QrO.AssemblyLinearVelocity).Magnitude
if GSk>10 and cCf>=(SoG.skateJumpAt or 0)and not E0m.input:GetFocusedTextBox()then
SoG.skateJumpAt=cCf+1.1+math.random()*0.7
cHn(Enum.KeyCode.Space,0.06)
end
end
elseif txL()then
b0U()
else
if d1J:GetAttribute("ToonName")=="Vee"then D5v.tryUse()end
local UsQ=J4c.Items and weu()
if UsQ then
SoG.routeItem=UsQ
DvX(UsQ)
SoG.routeItem=nil
else
local m7f,NIP,gw5,sAT=xdm()
local BUk=J4c.PlayMode=="Survivalist"and 180 or 300
if not m7f then
Iqk=SoG.primedSince and"Waiting for the team (last machine is primed)"or(#AON()>0 and"Re-routing to a machine"or"No machines yet")
elseif NIP>=BUk then
G2I(m7f,gw5)
else
SoG.machineReasonText=sAT
SoG.routeTarget=m7f
local eAs=tostring(m7f:GetAttribute("MinigameType")or""):lower()
SoG.routeTitle=eAs:find("treadmill",1,true)and"Treadmill"or(m7f==kA3()and"Elevator machine"or"Machine")
Oj5(m7f)
SoG.machineReasonText,SoG.routeTarget,SoG.routeTitle,SoG.routeItem=nil,nil,nil,nil
end
end
end
end
local function bo4()
local QvG=E0m.generation
local MYk,X0R=nil,0
while Imo and E0m.generation==QvG do
local Sw7,M0A=pcall(cXY)
if not Sw7 then
E0m.fault("Planner",M0A)
SoG.machineReasonText,SoG.routeTarget,SoG.routeTitle,SoG.routeItem=nil,nil,nil,nil
SoG.fleeing,SoG.dangerScale,SoG.noPfs=false,1,false
zyP()
if M0A~=MYk or os.clock()-X0R>10 then
warn("[Vee's Controller] Planner",M0A)
MYk,X0R=M0A,os.clock()
end
end
task.wait(0.1)
end
end
local yY3,tH6,IN5,xej=Z07(),BBX(),J4c.Autoplay,Hrq()
local TJr=E0m.input:GetFocusedTextBox()~=nil
function E0m.checkContext()
if not Imo then return end
local msG,Xkc,Ye8,MYn=Z07(),BBX(),J4c.Autoplay,Hrq()
local mkM=E0m.input:GetFocusedTextBox()~=nil
if msG==yY3 and Xkc==tH6 and Ye8==IN5 and MYn==xej and mkM==TJr then return end
yY3,tH6,IN5,xej,TJr=msG,Xkc,Ye8,MYn,mkM
E0m.generation+=1
if not Ye8 then SoG.retryTravelAt=nil end
SoG.machineReasonText,SoG.routeTarget,SoG.routeTitle,SoG.routeItem=nil,nil,nil,nil
E0m.cancelTrip()
E0m.clearWalls()
E0m.cancel(E0m.planner)
E0m.planner=nil
zyP()
wPK(false)
E0m.resetBoost()
E0m.releaseInputs()
Gtx=0
a8H.on,a8H.mode,a8H.untilT,a8H.panicUntil=false,"none",0,nil
a8H.saving,a8H.deadline=false,false
SoG.fleeing,SoG.dangerScale,SoG.noPfs=false,1,false
SoG.plannedGoal,SoG.plannedPath,SoG.jukeSpot=nil,nil,nil
SoG.sideUntil,SoG.deadIn,SoG.rekeyN,SoG.rekeyHold=nil,0,0,nil
if not TJr then E0m.planner=E0m.spawn(bo4)end
end
xY3(SGO.Heartbeat:Connect(E0m.checkContext))
if not TJr then E0m.planner=E0m.spawn(bo4)end
end


E0m.spawn(function()
local lai=false
local function yb5()
local E2x,sZQ,hWh,NkB=0,0,0,0
for kkN,Gxv in ipairs(Fel:GetPlayers())do
local cy2=(TNM()and TNM():FindFirstChild(Gxv.Name))or Gxv.Character
local UOJ=cy2 and cy2:FindFirstChildOfClass("Humanoid")
if UOJ and UOJ.Health>0 and(not TNM()or cy2.Parent==TNM())then
E2x+=1
local qrQ=math.max(0,tonumber(cy2:GetAttribute("BonusHearts"))or 0)
local Jp0=math.max(1,UOJ.MaxHealth-qrQ)
local wzV=math.max(0,Jp0-UOJ.Health)
NkB+=wzV
if wzV>0 then sZQ+=1 end
if UOJ.Health<=1 then hWh+=1 end
end
end
return E2x,sZQ,hWh,NkB
end
local function Y9Q(pmI)
local Psy=tostring(pmI.Name or"")
if pmI:IsA("StringValue")then Psy=Psy.." "..tostring(pmI.Value or"")end
for ujh,kb8 in ipairs({"Title","DisplayName","Description","Desc"})do
local OQn=pmI:GetAttribute(kb8)
if type(OQn)=="string"then Psy=Psy.." "..OQn end
end
return Psy:lower()
end
local function kzi(s1J)

if s1J:find("extra heart",1,true)or s1J:find("max heart",1,true)or s1J:find("spare heart",1,true)then
return false
end
if s1J:find("firstaid",1,true)or s1J:find("first aid",1,true)or s1J:find("medkit",1,true)
or s1J:find("heal all",1,true)or s1J:find("medical",1,true)or s1J:find("mending",1,true)
or s1J:find("restore",1,true)or(s1J:find("heal",1,true)and(s1J:find("team",1,true)or s1J:find("toon",1,true)or s1J:find("all",1,true)or s1J:find("heart",1,true)))
or(s1J:find("bandage",1,true)and s1J:find("all",1,true))then
return true
end
return false
end
local function A2B(iw6)
if J4c.PreferFreshLegs then
for GdF,itw in ipairs(iw6)do
if itw.Name=="RunningOnFumes"or itw.Name=="FreshLegs"
or(itw:IsA("StringValue")and itw.Value=="Fresh Legs")then
return itw
end
end
end
local WTu,U7u,OiT,PZA=yb5()
local i8v=PZA>=3 or U7u>=2 or(OiT>=1 and WTu<=2)or(WTu>0 and U7u>=math.ceil(WTu*0.5))
local RrI,Wv7={},{}
for ocF,wjo in ipairs(iw6)do
local T0j=Y9Q(wjo)
if kzi(T0j)then
if i8v then
RrI[#RrI+1]=wjo
else
Wv7[#Wv7+1]=wjo
end
else
RrI[#RrI+1]=wjo
end
end
local lEl=#RrI>0 and RrI or Wv7
return lEl[math.random(#lEl)]
end
while Imo do
pcall(function()
local Aql=Kd4()
local P6J=Aql and Aql:FindFirstChild("CardVote")
if not Kd4("CardVoting")or(P6J and P6J:GetAttribute("Announcement"))then
lai=false
elseif J4c.Autoplay and J4c.CardVote and not lai and P6J then
local ttU=P6J:GetChildren()
if#ttU>0 then
lai=true
local g5u=E0m.generation
task.wait(1+math.random()*1.5)
local sMq=NM9:FindFirstChild("Events")
sMq=sMq and sMq:FindFirstChild("CardVoteEvent")
ttU=P6J:GetChildren()
if Imo and J4c.Autoplay and J4c.CardVote and g5u==E0m.generation and sMq and Kd4("CardVoting")
and frn:FindFirstChild("CardVote")==P6J and not P6J:GetAttribute("Announcement")and#ttU>0 then
sMq:FireServer(A2B(ttU))
else
lai=false
end
end
end
end)
task.wait(0.25)
end
end)




do
local function bE4(IaO,gWw)
if not Imo or not J4c.CloseAds or IaO.Name~="TemporaryPopUp"or not IaO:IsA("GuiObject")
or not IaO:IsDescendantOf(gWw)then return end
local Of5=IaO:FindFirstAncestor("PopUpLayer")
if not(Of5 and Of5:IsA("ScreenGui"))and not L8B:HasTag(IaO,"PopUp")then return end
local JCJ=IaO:FindFirstChild("ExitButton",true)
if JCJ and JCJ:IsA("GuiButton")then IaO:Destroy()end
end
E0m.spawn(function()
while Imo do
local QVA,loT=pcall(function()
local PY3=udE:FindFirstChildOfClass("PlayerGui")
if not PY3 or not J4c.CloseAds then return end
for NKz,fkZ in ipairs(PY3:GetChildren())do
if fkZ.Name=="PopUpLayer"then
for kIs,HKD in ipairs(fkZ:GetDescendants())do
if HKD.Name=="TemporaryPopUp"then bE4(HKD,PY3)end
end
end
end
for zRk,Nsc in ipairs(L8B:GetTagged("PopUp"))do bE4(Nsc,PY3)end
end)
if not QVA then E0m.fault("Vee ads",loT)end
task.wait(0.2)
end
end)
end







do
local function Vd4()
if E0m.travelTween or qmp()or ici()or ZFc()or kkX()or oMv()then return true end
local mFy=JT6()
return mFy.chaser~=nil or mFy.seen or mFy.nearest<40
end


local yjG,jBV,qlE=0,0,0
local VHA=E0m.support.power
local jlK={}
local function uX4(Npr,yAa)
jlK[Npr]=true
E0m.support.power=false
E0m.fault(Npr,yAa or"Unavailable")
end
local function cNp(trS)
if not jlK[trS]then return end
jlK[trS]=nil
if not next(jlK)then E0m.support.power=VHA end
end
local function ONo(ajl)
return SGO:Set3dRenderingEnabled(ajl)
end
local function QYH()
local OvI,uD8=pcall(function()return SGO:Is3dRenderingEnabled()end)
if OvI and type(uD8)=="boolean"then F6I.previousRender=uD8
else uX4("3D rendering","Could not read the previous state.")end
local tsj,tlr=pcall(getfpscap)
if tsj and type(tlr)=="number"and tlr>=0 and tlr<math.huge and type(setfpscap)=="function"then
F6I.previousCap=tlr
else uX4("FPS cap","Could not preserve the previous cap.")end
F6I.applied=true
end
local function IaJ(dUr,TWO)
if F6I.cap==dUr or TWO<yjG then return end
local J3O,xZ7=pcall(setfpscap,dUr)
if J3O and xZ7~=false then F6I.cap,F6I.changedCap=dUr,true;cNp("FPS cap")
else
yjG=TWO+1
uX4("FPS cap",xZ7)
end
end
F6I.restore=function()
if not F6I.applied then return end
local WeL=os.clock()
if Imo and WeL<jBV then return end


for wS4=1,(Imo and 1 or 2)do
if F6I.changedRender then
local ewp,G5C=pcall(ONo,F6I.previousRender)
if ewp and G5C~=false then F6I.changedRender=false end
end
if F6I.changedCap then
local cUb,pxj=pcall(setfpscap,F6I.previousCap)
if cUb and pxj~=false then F6I.changedCap=false end
end
if not F6I.changedCap and not F6I.changedRender then
cNp("Low power")
if F6I.previousCap~=nil and F6I.cap~=nil then cNp("FPS cap")end
F6I.applied,F6I.cap=false,nil
F6I.previousRender,F6I.previousCap=nil,nil
yjG,jBV,qlE=0,0,0
return
end
end
if not Imo then error("Could not restore low power settings.")end
jBV=WeL+1
uX4("Low power","Restoration failed. Retrying.")
end
E0m.spawn(function()
while Imo do
local LSo,eK8=pcall(function()
if not J4c.TrueAFK then F6I.restore()return end
local mUz=os.clock()
if not F6I.applied or mUz-qlE>1 or jBV>0 then
if not F6I.applied then QYH()end
qlE,jBV=mUz,0
if F6I.previousRender~=nil then
local g6q,FZx=pcall(ONo,false)
if g6q and FZx~=false then F6I.changedRender=true;cNp("3D rendering")
else uX4("3D rendering",FZx)end
end
F6I.cap=nil
end
if F6I.previousCap~=nil and mUz>=yjG then
IaJ(Vd4()and J4c.BoostFps or J4c.AFKFps,mUz)
end
end)
if not LSo then uX4("Low power",eK8)end
task.wait(LSo and 0.05 or 1)
end
end)
end


Rcv="overlays"
local gQp=Instance.new("Folder")
E0m.espFolder=gQp
gQp.Name="DandyHubESP"
local zAl=pcall(function()
gQp.Parent=(type(gethui)=="function"and gethui())or game:GetService("CoreGui")
end)
E0m.support.esp=zAl and gQp.Parent~=nil
if not zAl then warn("[Vee's Controller] The client did not allow the world overlay.")end
local Q9V={}

local function qBe(ya8)
if not ya8.cone then return end
for xao,HeX in ipairs(ya8.cone)do HeX:Destroy()end
ya8.cone=nil
ya8.coneKey=nil
end
local function pFy(EH5)
local R9M=Q9V[EH5]
if R9M then
if R9M.hl then R9M.hl:Destroy()end
if R9M.ring then R9M.ring:Destroy()end
qBe(R9M)
if R9M.bb then R9M.bb:Destroy()end
Q9V[EH5]=nil
end
end

local function Px4(p5P,I3j)
local BZs=Q9V[p5P]


if BZs and(BZs.hl.Parent~=gQp or(BZs.bb and(BZs.bb.Parent~=gQp or BZs.t.Parent~=BZs.bb))
or(BZs.ring and BZs.ring.Parent~=gQp)
or(BZs.cone and BZs.cone[1]and BZs.cone[1].Parent~=gQp))then
pFy(p5P)
BZs=nil
end
if not BZs then
local SHm=Instance.new("Highlight")
SHm.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
SHm.FillTransparency,SHm.OutlineTransparency=0.75,0.1
BZs={hl=SHm,whole=p5P:IsA("Model")or p5P:IsA("BasePart")}
SHm.Adornee=BZs.whole and p5P or I3j
SHm.Parent=gQp
Q9V[p5P]=BZs
end
local u5G=BZs.whole and p5P or I3j
if BZs.hl.Adornee~=u5G then BZs.hl.Adornee=u5G end
if not BZs.hl.Enabled then BZs.hl.Enabled=true end
BZs.part=I3j
if BZs.bb and BZs.bb.Adornee~=I3j then BZs.bb.Adornee=I3j end
if BZs.bb and J4c.EspLabels and not J4c.LockIn then
if not BZs.bb.Enabled then BZs.bb.Enabled=true end
if not BZs.t.Visible then BZs.t.Visible=true end
end
if J4c.EspLabels and not J4c.LockIn and not BZs.bb then
local SJR=Instance.new("BillboardGui")
SJR.Size,SJR.StudsOffset=UDim2.fromOffset(190,36),Vector3.new(0,4,0)
SJR.AlwaysOnTop,SJR.Adornee,SJR.MaxDistance=true,I3j,1500
local qzS=Instance.new("TextLabel")
qzS.Size,qzS.BackgroundTransparency=UDim2.fromScale(1,1),1
qzS.Font,qzS.TextSize=Enum.Font.GothamMedium,12
qzS.TextColor3=BZs.color or Color3.new(1,1,1)
qzS.TextStrokeTransparency=0.45
qzS.Parent=SJR
SJR.Parent=gQp
BZs.bb,BZs.t=SJR,qzS
elseif(not J4c.EspLabels or J4c.LockIn)and BZs.bb then
BZs.bb:Destroy()
BZs.bb,BZs.t,BZs.text=nil,nil,nil
end
return BZs
end
local function ehB(Ooi,Sob,yF6,KHR)
if not yF6 then
if Ooi.ring then Ooi.ring:Destroy()Ooi.ring=nil end
return
end
if Ooi.ring and not Ooi.ring.Visible then Ooi.ring.Visible=true end
if not Ooi.ring then
local QLN=Instance.new("CylinderHandleAdornment")
QLN.AlwaysOnTop,QLN.ZIndex,QLN.Transparency=false,0,0.82
QLN.CFrame=CFrame.Angles(math.rad(90),0,0)*CFrame.new(0,0,2.6)
QLN.Height=0.15
QLN.Parent=gQp
Ooi.ring=QLN
elseif Ooi.radius==yF6 and Ooi.ringColor==KHR and Ooi.ring.Adornee==Sob then
return
end
Ooi.radius,Ooi.ringColor=yF6,KHR
Ooi.ring.Adornee,Ooi.ring.Radius,Ooi.ring.InnerRadius,Ooi.ring.Color3=Sob,yF6,math.max(0,yF6-0.6),KHR
end

local function p6C(DMD,hXC,tBn,AcI,a03)
if not tBn or tBn<=0 then
qBe(DMD)
return
end
local ESV=math.acos(math.clamp(AcI or 0.2,-0.99,0.99))
local m0M=("%s:%.1f:%.2f"):format(tostring(hXC),tBn,ESV)
if DMD.cone and DMD.coneKey==m0M and DMD.coneColor==a03 then return end
local OQG=6
local BiW=2+OQG
if not DMD.cone then
DMD.cone={}
for Wy1=1,BiW do
local sWW=Instance.new("LineHandleAdornment")
sWW.AlwaysOnTop,sWW.ZIndex,sWW.Transparency,sWW.Thickness=false,0,0.72,2
sWW.Parent=gQp
DMD.cone[Wy1]=sWW
end
end
DMD.coneKey,DMD.coneColor=m0M,a03
local KQF=-2.6
local Xjr=CFrame.new(0,KQF,0)*CFrame.Angles(0,ESV,0)
local JYu=CFrame.new(0,KQF,0)*CFrame.Angles(0,-ESV,0)
local UnT,vue=DMD.cone[1],DMD.cone[2]
UnT.Adornee,UnT.CFrame,UnT.Length,UnT.Color3=hXC,Xjr,tBn,a03
vue.Adornee,vue.CFrame,vue.Length,vue.Color3=hXC,JYu,tBn,a03
for Z3c=1,OQG do
local PRq=-ESV+(Z3c-1)*(2*ESV/OQG)
local Czr=-ESV+Z3c*(2*ESV/OQG)
local r65=Vector3.new(math.sin(PRq)*tBn,KQF,-math.cos(PRq)*tBn)
local wew=Vector3.new(math.sin(Czr)*tBn,KQF,-math.cos(Czr)*tBn)
local LDi=DMD.cone[2+Z3c]
LDi.Adornee=hXC
LDi.CFrame=CFrame.lookAt(r65,wew)
LDi.Length=(wew-r65).Magnitude
LDi.Color3=a03
end
end
local function u8a(Q6h,HLe,ZSD)
if Q6h.color~=HLe then
if Q6h.color==nil then

Q6h.hl.FillColor,Q6h.hl.OutlineColor=HLe,HLe
else
MB3:Create(Q6h.hl,TweenInfo.new(0.25),{FillColor=HLe,OutlineColor=HLe}):Play()
end
Q6h.color=HLe
if Q6h.t then Q6h.t.TextColor3=HLe end
end
if Q6h.t and Q6h.text~=ZSD then Q6h.text=ZSD Q6h.t.Text=ZSD end
end
local NLd={}

local function qDq(grw,L18,jJ7)
if NLd[grw]~=nil then return end

NLd[grw]=false
if not L18 then return end
local J6R=Q9V[grw]
local Ab8=J6R and J6R.part
if not Ab8 or not(Ab8==grw or Ab8:IsDescendantOf(grw))then
Ab8=grw:IsA("BasePart")and grw or grw:FindFirstChildWhichIsA("BasePart",true)
end
if Ab8 then
NLd[grw]=true
u8a(Px4(grw,Ab8),L18,J4c.EspLabels and jJ7)
end
end



E0m.pickupNames={
AirHorn="Air Horn",
AlarmClock="Alarm Clock",
ChocolateBox="Box o' Chocolates",
EjectButton="Eject Button",
ExtraHeart="Extra Heart",
ExtractionSpeedCandy="Extraction Speed Candy",
GlitterGlue="Glitter Glue",
Gumball="Gumballs",
HealthKit="Health Kit",
JumperCable="Jumper Cable",
PaintBucket="Paint Supplies",
PopBottle="Bottle o' Pop",
ProteinBar="Protein Bar",
ResearchCapsule="Research Capsule",
SkillCheckCandy="Skill Check Candy",
SmokeBomb="Smoke Bomb",
SpeedCandy="Speed Candy",
StaminaCandy="Stamina Candy",
StealthCandy="Stealth Candy",
}
local function Dkj(oS6)
local sn8=J4c.EspTapeSupplies and J4c.ColTapeSupplies
local kMG=J4c.EspChristmas and J4c.ColChristmas
for N9z,Dsg in ipairs(L8B:GetTagged("Christmas26Token"))do
if Dsg:IsDescendantOf(workspace)then
local Dm6=Dsg:FindFirstChild("TapeHolder")or Dsg:FindFirstChild("PaintBucket")or Dsg:FindFirstChild("Twine")
if Dm6 then NLd[Dsg]=false end
local Mgy=Dm6 or Dsg
if Mgy.Name=="TapeHolder"then
qDq(Mgy,sn8,"Tape Supplies")
else
qDq(Mgy,kMG,Mgy.Name=="PaintBucket"and"Paint Supplies"or(Mgy.Name=="Twine"and"Twine"or"Christmas token"))
end
end
end
for j7f,tbU in ipairs(L8B:GetTagged("Ornament"))do
if tbU:IsDescendantOf(workspace)then
qDq(tbU,kMG,"Ornament")
end
end
local function fg7(tp2)
local DAB=oS6:FindFirstChild(tp2)
if not DAB then return end
for rgu,Czd in ipairs(DAB:GetChildren())do
if NLd[Czd]~=nil then continue end
local RxK=Czd.Name
if RxK=="TapeHolder"or RxK=="Tape Supplies"or RxK=="Wrapping Tape"then
qDq(Czd,sn8,"Tape Supplies")
elseif RxK=="Ornament"or RxK=="OrnamentCollectibleItem"then
qDq(Czd,kMG,"Ornament")
elseif tp2=="Christmas26Presents"then
qDq(Czd,kMG,"Present")
elseif RxK=="ChristmasCookie"then
qDq(Czd,kMG,"Christmas Cookie")
elseif tp2=="HolidayPickups"or RxK=="PaintBucket"or RxK=="Twine"then
qDq(Czd,kMG,E0m.pickupNames[RxK]or RxK)
elseif J4c.EspItems then
qDq(Czd,J4c.ColItem,E0m.pickupNames[RxK]or RxK)
end
end
end
fg7("Items")
fg7("HolidayPickups")
if kMG then fg7("Christmas26Presents")end
end



do
local Wkd={
twisted=Color3.fromHex("DFA9A4"),generator=Color3.fromHex("AAC4DC"),
ornament=Color3.fromHex("FF97BA"),ichor=Color3.fromHex("93A5FF"),rare=Color3.fromHex("69E4FF"),
machine=Color3.fromHex("32FFD1"),lethal=Color3.fromHex("FF2347"),
pebble=Color3.fromHex("FF941F"),glisten=Color3.fromHex("CB8AFF"),
chase=Color3.fromHex("FF644E"),special=Color3.fromHex("FFCA4D"),
}
local xGN=Color3.fromHex("F5FFFD")
local HEW,gvt,vRK=nil,nil,0
local function oLO(xVa,NgF,yoM,yt9)
local P48=Px4(xVa,NgF)
NLd[xVa]=true
if P48.focus==yoM and P48.urgent==yt9 then return end
P48.focus,P48.urgent=yoM,yt9
local wRF=P48.hl
wRF.FillColor=Wkd[yoM]
wRF.OutlineColor=(yoM=="machine"or yt9)and xGN or Wkd[yoM]
local uSp=yoM=="twisted"or yoM=="generator"
wRF.OutlineTransparency=uSp and 0.2 or 0
if uSp then wRF.FillTransparency=0.82
elseif yoM=="ornament"or yoM=="ichor"or yoM=="rare"then wRF.FillTransparency=0.66
else wRF.FillTransparency=yoM=="machine"and 0.22 or(yt9 and 0.29 or(yoM=="lethal"and 0.37 or 0.52))end
end


local kji={Rare=true,VeryRare=true,UltraRare=true,Common=false,Uncommon=false}
local t22={
Bandage=true,JumperCable=true,AirHorn=true,Jawbreaker=true,BonBon=true,
ChristmasCookie=true,DandyEasterEggs=true,DandyCorn=true,BallOfWax=true,
Cobweb=true,AlarmClock=true,GlitterGlue=true,HealthKit=true,PopBottle=true,
ChocolateBox=true,SmokeBomb=true,EjectButton=true,Valve=true,ExtraHeart=true,
}
local vgj=setmetatable({},{__mode="k"})
local function Gf8(BmL,JOP)
local EU1=BmL:GetAttribute("Rarity")or BmL:GetAttribute("ItemRarity")
if EU1 and kji[EU1]~=nil then return kji[EU1]end
local Q9B=JOP and JOP:FindFirstChild(BmL.Name)
if not Q9B or not Q9B:IsA("ModuleScript")then return t22[BmL.Name]end
local rN7=vgj[Q9B]
if rN7~=nil then return rN7 end
local ecC,ZLb=pcall(require,Q9B)
local ELz=ecC and type(ZLb)=="table"and kji[ZLb.Rarity]
if not ecC or type(ZLb)~="table"or ELz==nil then ELz=t22[BmL.Name]==true end
vgj[Q9B]=ELz
return ELz
end
local lmC={
Ornament="ornament",OrnamentCollectibleItem="ornament",ResearchCapsule="ichor",
ExperimentCapsule="ichor",Ichor="ichor",IchorPickup="ichor",IchorCapsule="ichor",
}
local TdX={Ornament="ornament",ResearchCapsule="ichor",ExperimentCapsule="ichor",IchorPickup="ichor"}
local function IcD(zJW,n7O,JFn)
if NLd[zJW]~=nil or zJW.Name=="FakeCapsule"or zJW:GetAttribute("GigiHoardProp")then return end
n7O=n7O or lmC[zJW.Name]
if not n7O and Gf8(zJW,JFn)then n7O="rare"end
if not n7O or not zJW.Parent then return end
local EMw=Q9V[zJW]
local HLs=EMw and EMw.part
if not HLs or not(HLs==zJW or HLs:IsDescendantOf(zJW))then
HLs=zJW:IsA("BasePart")and zJW or zJW:FindFirstChildWhichIsA("BasePart",true)
end
if HLs then oLO(zJW,HLs,n7O,false)end
end
local function MlP(f8h)
local A1x=NM9:FindFirstChild("ItemModules")
for UvM,pq5 in pairs(TdX)do
for Hjo,D30 in ipairs(L8B:GetTagged(UvM))do
if D30:IsDescendantOf(workspace)then IcD(D30,pq5,A1x)end
end
end
for WdX,Lbr in ipairs({"Items","HolidayPickups"})do
local QcF=f8h:FindFirstChild(Lbr)
if QcF then
for mgR,qOV in ipairs(QcF:GetChildren())do IcD(qOV,nil,A1x)end
end
end
end



local function bmd(ldV,g6O)
local Lxa,Gd5=nil,math.huge
local iqK,Hv8=SoG.machineStyle()
local n8g=Jn6()>1 and kA3()
for HN2,d7e in ipairs(bJF())do
local Bvc=T5h(d7e)
if not Bvc then continue end
local ipk=Bvc.Position
local dOz=usJ(ipk)
if dOz>=300 then continue end
local nQF=IU0(d7e)
local vsK=n8g==d7e and SoG.finishElev~=d7e
if vsK and nQF>=0.5 then continue end
local KWg=O5O[d7e]
local YwE=KWg and g6O-KWg.at<4 and KWg.len or K1g(ldV.Position,ipk)
local r76=iqK(d7e,ipk,YwE,dOz,nQF,Sea(ipk))
if vsK and not Hv8.prime then r76+=400 end
if r76<Gd5 then Lxa,Gd5=d7e,r76 end
end
return Lxa
end
local function uhe(oDi,rM6,kaC,jMX)
if not Kd4("FloorActive")or Kd4("Panic")or Jn6()<=0 then return end
local v7n=rM6:FindFirstChild("Generators")
if not v7n then return end
local Uuu=kaC:FindFirstChild("Decoding")
local IZi=Uuu and Uuu.Value
if typeof(IZi)=="Instance"and IZi.Parent==v7n and HQ5(IZi,"Completed")==false then
return IZi,NOV(IZi)
end
local KDw=SoG.routeTarget
if KDw and KDw.Parent==v7n and HQ5(KDw,"Completed")==false then
if tzv(KDw)then return KDw,NOV(KDw)end
if not nid(KDw)then
local LR9=T5h(KDw)
if LR9 and usJ(LR9.Position)<300 then return KDw,LR9 end
end
end
if gvt~=rM6 or jMX>=vRK or(HEW and
(HEW.Parent~=v7n or HQ5(HEW,"Completed")~=false or nid(HEW)))then
gvt,vRK=rM6,jMX+0.85
HEW=bmd(oDi,jMX)
end
if HEW then
local BWR=T5h(HEW)
if BWR and usJ(BWR.Position)<300 then return HEW,BWR end
HEW=nil
end
end
local function xX3(SH7,OVO,Fvn,JaB,Zf7)
if OVO.lethal or OVO.kind=="lethal"then return"lethal"end
if OVO.kind=="glisten"or OVO.name=="Glisten"then return"glisten"end
if OVO.name=="Pebble"or SH7.Name=="PebbleMonster"then return"pebble"end
if JaB then return"chase"end
if Fvn>80 or(tonumber(SH7:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return end
local d0n=l0N[SH7]
if OVO.kind=="fast"or(OVO.kind=="gourdy"and(tonumber(SH7:GetAttribute("GourdyRagePercent"))or 0)>=75)
or(d0n and Zf7-d0n.at<1.5 and OVO.kind~="basic")then return"special"end
end
function E0m.resetFocus()
HEW,gvt,vRK=nil,nil,0
end
function E0m.paintFocus(mVR,zlo)
local NVX,dEz=Z07(),os.clock()
if not NVX or not Hrq()then E0m.resetFocus();return end
for aPs,KZS in ipairs(uwG())do
local CxR=KZS:FindFirstChild("HumanoidRootPart")
if CxR then
local B0n=(CxR.Position-mVR.Position).Magnitude
local PTW=B0n<50 and E0m.lockedBy(KZS,NVX)
local fVK=xX3(KZS,syU(KZS),B0n,PTW,dEz)
oLO(KZS,CxR,fVK or"twisted",PTW)
end
end
local I7l,rkB=uhe(mVR,zlo,NVX,dEz)
for V5s,ny1 in ipairs(AON())do
if HQ5(ny1,"Completed")==false then
local IRI=ny1==I7l and rkB or NOV(ny1)
if IRI then oLO(ny1,IRI,ny1==I7l and"machine"or"generator",false)end
end
end
MlP(zlo)
end
end




function E0m.paintPartialRigs(TTg,Kbb)
if not TTg then return end
for Y7F,evJ in ipairs(TTg:GetChildren())do
if NLd[evJ]or not E0m.rosterMember(evJ)then continue end
local Hd8=syU(evJ)
if not Hd8.known then continue end
local rsL=evJ.PrimaryPart
if not rsL or not rsL:IsDescendantOf(evJ)then rsL=evJ:FindFirstChild("Head")end
if not rsL or not rsL:IsA("BasePart")then
local sm5=Q9V[evJ]and Q9V[evJ].part
rsL=sm5 and sm5:IsDescendantOf(evJ)and sm5 or evJ:FindFirstChildWhichIsA("BasePart",true)
end
if rsL and evJ.Parent==TTg then
NLd[evJ]=true
local H0C=Px4(evJ,rsL)
local dWN=J4c.EspLabels and("%s  %d st"):format(Hd8.name,math.floor(K1g(rsL.Position,Kbb.Position)))
u8a(H0C,J4c.ColMonster,dWN)
if H0C.ring then ehB(H0C,rsL,nil)end
if H0C.cone then qBe(H0C)end
end
end
end

local function ewL()
local pAk=J4c.LockIn and J4c.ESP and E0m.lockedBy~=nil
if E0m.focusActive~=pAk then
E0m.focusActive=pAk
E0m.resetFocus()
for W3p in pairs(Q9V)do pFy(W3p)end
end
if not J4c.ESP and not next(Q9V)then return end
table.clear(NLd)
local gFl,rPk=BT4(),BBX()
if pAk and gFl and rPk then
E0m.paintFocus(gFl,rPk)
elseif J4c.ESP and gFl and rPk then
if J4c.EspMonsters then
local mJ9=E0m.rosterFor(rPk)
for osf,jCd in ipairs(JT6().list)do
local T3c=mJ9 and jCd.m.Parent==mJ9 and E0m.rosterMember(jCd.m)and jCd.m:FindFirstChild("HumanoidRootPart")
if T3c and T3c:IsA("BasePart")then
NLd[jCd.m]=true
local the=l0N[jCd.m]
local H7Z=(jCd.chasing or(the and os.clock()-the.at<1.5))and J4c.ColChase or J4c.ColMonster
local Pfr
if J4c.EspLabels then
local SjZ={}
if jCd.huntsMe then SjZ[#SjZ+1]="HUNTING YOU"elseif jCd.ordered then SjZ[#SjZ+1]="ORDERS"elseif jCd.recalled then SjZ[#SjZ+1]="recalled"end
if jCd.chasing then SjZ[#SjZ+1]="CHASING"
elseif jCd.busy then
local Ajw=jCd.target
SjZ[#SjZ+1]="after "..tostring(Ajw and(Ajw:GetAttribute("ToonName")or Ajw.Name)or"?")
elseif jCd.sees then SjZ[#SjZ+1]="sees you"end
if the and os.clock()-the.at<1.5 then SjZ[#SjZ+1]="ABILITY"
elseif jCd.p.cd>0 and jCd.p.kind~="basic"then
local otZ=the and(the.at+jCd.p.cd-os.clock())or 0
if otZ>0 then SjZ[#SjZ+1]=("cd %ds"):format(math.ceil(otZ))end
end
if jCd.p.kind=="gourdy"then SjZ[#SjZ+1]=("rage %d%%"):format(tonumber(jCd.m:GetAttribute("GourdyRagePercent"))or 0)end
if jCd.p.kind=="lethal"then SjZ[#SjZ+1]="LETHAL"end
Pfr=("%s  %d st"):format(jCd.p.name,math.floor(jCd.d))
if#SjZ>0 then Pfr..="\n"..table.concat(SjZ," · ")end
end
local og4=Px4(jCd.m,T3c)
u8a(og4,H7Z,Pfr)
local hNp=J4c.EspVision and not o7x(jCd.m,jCd.p)
local WpP,v6Q,KPQ
if hNp then WpP,v6Q,KPQ=QJY(jCd.m,jCd.p)end
local k74=WpP and jCd.d<WpP*2.2
ehB(og4,T3c,k74 and v6Q or nil,H7Z)
p6C(og4,T3c,k74 and WpP or nil,KPQ,H7Z)
end
end
E0m.paintPartialRigs(mJ9,gFl)
end
if J4c.EspGens then
for ynU,xhy in ipairs(AON())do
local OGq=NOV(xhy)
if OGq and HQ5(xhy,"Completed")==false then
NLd[xhy]=true
local rcf
if J4c.EspLabels then
local Uym,hKR=HQ5(xhy,"CurrentAmount"),HQ5(xhy,"RequiredAmount")
local sbi=Uym and hKR and hKR>0 and math.floor(math.clamp(Uym/hKR,0,1)*100)
rcf=("Machine %s  %d st"):format(sbi and(sbi.."%")or"-",math.floor(K1g(OGq.Position,gFl.Position)))
end
u8a(Px4(xhy,OGq),J4c.ColGen,rcf)
end
end
end
if J4c.EspItems or J4c.EspTapeSupplies or J4c.EspChristmas then
Dkj(rPk)
end
if J4c.EspToons then
for c1e,HV9 in ipairs(vZM())do
local DFU=HV9:FindFirstChild("HumanoidRootPart")
local J3Y=HV9:FindFirstChildOfClass("Humanoid")
if HV9~=Z07()and DFU and DFU:IsA("BasePart")and J3Y and J3Y.Health>0 then
NLd[HV9]=true
local CzK=J4c.EspLabels and("%s  %d♥"):format(HV9:GetAttribute("ToonName")or HV9.Name,J3Y.Health)
u8a(Px4(HV9,DFU),J4c.ColToon,CzK)
end
end
end
end
for eSj in pairs(Q9V)do
if not NLd[eSj]then pFy(eSj)end
end
table.clear(NLd)
end
E0m.spawn(function()
while Imo and zAl do
local anw,iZo=pcall(ewL)
if not anw then E0m.fault("Overlays",iZo)LR4.DandyHubEspError=iZo end
task.wait(0.15)
end
end)



do
local QZy=game:GetService("Lighting")
local B2o={
Ambient=Color3.fromRGB(200,200,200),OutdoorAmbient=Color3.fromRGB(200,200,200),
Brightness=2,ExposureCompensation=0,GlobalShadows=false,
FogEnd=100000,FogStart=99999,
}
local U8S={Density=0,Haze=0,Glare=0}
local O7w,hVE=false,{}
local function SCp(tPN)
local kg2=hVE[tPN]
if not kg2 then return end
hVE[tPN]=nil
for sst,yex in ipairs(kg2.connections)do yex:Disconnect()end
for sp5,eLN in pairs(kg2.original)do
pcall(function()
if tPN[sp5]==kg2.targets[sp5]then tPN[sp5]=eLN end
end)
end
end
local function leh(Ulv,xTp)
if hVE[Ulv]then return end
local X84={original={},connections={},targets=xTp}
hVE[Ulv]=X84
for pVa,DDH in pairs(xTp)do
local function T6H()
if hVE[Ulv]~=X84 then return end
local IaW=Ulv[pVa]
if IaW~=DDH then
X84.original[pVa]=IaW
Ulv[pVa]=DDH
end
end
table.insert(X84.connections,Ulv:GetPropertyChangedSignal(pVa):Connect(T6H))
T6H()
end
end
local function d6K(SUL)
if O7w and SUL.Parent==QZy and SUL:IsA("Atmosphere")then leh(SUL,U8S)end
end
function E0m.setFullbright(CTW)
if CTW==O7w then return end
O7w=CTW
if O7w then
leh(QZy,B2o)
for DS8,aPi in ipairs(QZy:GetChildren())do d6K(aPi)end
else
for mC3 in pairs(hVE)do SCp(mC3)end
end
end
xY3(QZy.ChildAdded:Connect(d6K))
xY3(QZy.ChildRemoved:Connect(SCp))
end



do
local OKn=100
local bT4=game:GetService("GuiService")


local HA0={
box=Color3.fromRGB(42,42,46),slot=Color3.fromRGB(52,52,57),
edge=Color3.fromRGB(10,10,12),text=Color3.new(1,1,1),
fill=Color3.fromRGB(104,104,112),dim=Color3.fromRGB(170,170,176),
red=Color3.fromRGB(255,96,96),
}
local ZP9,jZY=HA0.text,HA0.red
local function Au4(Fue,MDJ)return Fue and Fue:FindFirstChild(MDJ)end
local function gZr(Rda)
return Rda and(Rda:IsA("TextLabel")or Rda:IsA("TextButton"))and Rda.Text:gsub("<[^>]*>","")or""
end
local function v4H(BlT,oMj)
local pdo=Instance.new("UICorner")
pdo.CornerRadius,pdo.Parent=UDim.new(0,8),BlT
if oMj then
local AYy=Instance.new("UIStroke")
AYy.ApplyStrokeMode,AYy.Thickness=Enum.ApplyStrokeMode.Border,3
AYy.Color,AYy.Parent=HA0.edge,BlT
end
end
local function FH7(VCa,KW5,mLG)
local iFL=Instance.new("TextLabel")
iFL.Name,iFL.Archivable,iFL.Active=KW5,false,false
iFL.AutoLocalize=false
if KW5=="LockInText"then v4H(iFL,true)end
iFL.BackgroundColor3,iFL.BackgroundTransparency=HA0.box,mLG and 0 or 1
iFL.TextColor3,iFL.Font=ZP9,Enum.Font.FredokaOne
iFL.BorderSizePixel,iFL.Text,iFL.TextScaled=0,"",true
iFL.TextWrapped,iFL.RichText=false,false
local IwM=Instance.new("UITextSizeConstraint")
IwM.MinTextSize,IwM.MaxTextSize,IwM.Parent=1,16,iFL
iFL.Parent=VCa
return iFL
end
local function GpB(L5I,WKO)
local Gbp=Instance.new("Frame")
Gbp.Name,Gbp.Active,Gbp.ClipsDescendants=WKO,false,true
Gbp.BorderSizePixel,Gbp.BackgroundColor3,Gbp.BackgroundTransparency=0,HA0.box,0.08
if WKO~="LockIn"then v4H(Gbp,true)end
Gbp.Parent=L5I
return Gbp
end
local function iS5(yY8,kqc)
if yY8.Text~=kqc then yY8.Text=kqc end
end

local function EbF(bC4,nmD)
local HYG=NM9
for jFa in bC4:gmatch("[^.]+")do HYG=Au4(HYG,jFa)end
local vwx=type(nmD)=="string"and nmD~=""and Au4(HYG,nmD)
local FW5=vwx and vwx:IsA("ModuleScript")and E0m.definition(vwx)
return FW5 or nil
end
local function sJH(dVi,iQz,lCF)
local kIP=EbF(dVi,iQz)
local kaa=kIP and kIP[lCF or"Icon"]
return type(kaa)=="string"and kaa or""
end
local function Nxh(ZY0,Q0E)
local Uq6=ZY0:GetAttribute("MaskToon")
local zAS=type(Uq6)=="string"and Uq6~=""and Uq6 or tostring(ZY0:GetAttribute("ToonName")or"")
local D43=sJH("SharedData.TowerData",zAS,"AbilityIcon")
if D43==""then D43=sJH("SharedData.TowerData",(zAS:gsub("[%s&]",""):gsub("And","")),"AbilityIcon")end
if D43~=""then return D43 end
for nxg,Njy in ipairs(Q0E:GetDescendants())do
if Njy:IsA("ImageLabel")and Njy.Name=="Icon"and Njy.Image~=""then return Njy.Image end
end
return""
end
local function yvz(YJf)
local YAy,wi9=Au4(YJf,"ScreenGui"),Au4(YJf,"HUD")
for ujz,Y7A in ipairs({Au4(Au4(YAy,"Menu"),"Hearts")or false,
Au4(YAy,"HealthFrame")or false,Au4(wi9,"LeftStatus")or false})do
for Sne,ekp in ipairs(Y7A and Y7A:GetDescendants()or{})do
if ekp:IsA("ImageLabel")and ekp.Image~=""and ekp.Name:match("^Heart%d*$")then return ekp.Image end
end
end
end
local function IQA(fHr,xYa)
local jpB=Instance.new("ImageLabel")
jpB.Name,jpB.Archivable,jpB.Active=xYa,false,false
jpB.BackgroundTransparency,jpB.BorderSizePixel=1,0
jpB.ScaleType,jpB.Parent=Enum.ScaleType.Fit,fHr
return jpB
end
local function jE7(JkS,TTX)
if JkS.Image~=TTX then JkS.Image=TTX end
JkS.Visible=TTX~=""
end



local function nHv(g5Q,Rjy)
if(tonumber(g5Q:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local O8O=Au4(g5Q,"ChasingValue")
local F1a=O8O and O8O:IsA("ObjectValue")and O8O.Value
if F1a then
if F1a~=Rjy and F1a~=udE then return false end
local GuF=Au4(g5Q,"Chasing")
return g5Q:GetAttribute("Chasing")==true or(GuF and GuF:IsA("BoolValue")and GuF.Value==true)or false
end
return g5Q:GetAttribute("DessaHuntTarget")==udE.Name
end
E0m.lockedBy=nHv
local function tLG(fDq,IIc)
if fDq.alert~=IIc.alert then return fDq.alert end
if fDq.d~=IIc.d then return fDq.d<IIc.d end
return fDq.name<IIc.name
end
local function MHD(tE9,JQL,Sh2)
local YBG,IKP=0,0
for VFm,mMM in ipairs(uwG())do
local Xez=(mix(mMM)-Sh2).Magnitude
if Xez<=OKn then
YBG+=1
local Gxb=tE9[YBG]or{}
Gxb.name,Gxb.d=syU(mMM).name,Xez
Gxb.icon=sJH("MonsterData",mMM.Name)
Gxb.alert=Xez<50 and nHv(mMM,JQL)
if Gxb.alert then IKP+=1 end
tE9[YBG]=Gxb
end
end
for Uui=#tE9,YBG+1,-1 do tE9[Uui]=nil end
if YBG>1 then table.sort(tE9,tLG)end
return IKP
end




local GaS={
Inventory={Margin={Slots={Slot1=1,Slot2=2,Slot3=3,Slot4=4}}},
Ability={AbilityButton="Ability",Trinkets=true},
}
local Uvm={
HUD={LeftStatus=true,RightControls=GaS},
ScreenGui={HealthFrame=true,AbilityIcon=true,TrinketSlot1=true,TrinketSlot2=true,
Menu={Stamina=true,Hearts=true,Inventory=GaS.Inventory,Tapes=true,Trinkets=true}},
}

local Gua={}
local function uNZ(A87)
local MHW=Gua[A87]
if MHW then return MHW.normal end
return A87.Visible
end

local function haE(GKZ,mNA,FqV,uHa)
if type(mNA)=="number"then
local Es1=Au4(uHa,"Slot"..mNA)
local fpl=Es1 and Es1.Value
if not fpl or fpl==""or fpl=="None"then return"","",false end
fpl=tostring(fpl)
local Uyj=Au4(GKZ,"Charges")
local F0z=Uyj and uNZ(Uyj)and gZr(Uyj)or""
local SW1=sJH("ItemModules",fpl)
if SW1==""then return"",fpl:gsub("(%l)(%u)","%1 %2"),false end
return SW1,F0z,false
end
local DJK=GKZ:GetAttribute("state")
local HiF=gZr(Au4(Au4(GKZ,"Cooldown"),"Label"))
local RcF=Nxh(FqV,GKZ)
if DJK=="Cooldown"and HiF~=""then return RcF,HiF,true end
if DJK and DJK~="Ready"then return RcF,tostring(DJK),true end
return RcF,RcF==""and"Ability"or"",false
end

local XEt
local function pLZ(GUQ)
if GUQ.closed then return end
GUQ.closed=true
for y7h,hJM in ipairs(GUQ.links)do hJM:Disconnect()end
for tfK,Shj in pairs(GUQ.children)do pLZ(Shj)end
for c56,MwF in ipairs(GUQ.created)do MwF:Destroy()end
if GUQ.button then GUQ.owner.buttons[GUQ.button]=nil end
for L0o,Apn in ipairs(GUQ.changes)do
if Gua[Apn.o]==Apn then Gua[Apn.o]=nil end
pcall(function()
if Apn.o[Apn.key]==Apn.value then Apn.o[Apn.key]=Apn.normal end
end)
end
end
local function lqR(MkH)
return{owner=MkH,children={},links={},changes={},created={}}
end
local function QRn(exS,e7u,iGM)
table.insert(exS.links,e7u:Connect(function(...)
if exS.closed then return end
local Jop,mQa=pcall(iGM,...)
if not Jop then
J4c.LockIn=false
E0m.stopLockIn()
E0m.fault("Lock In",mQa)
end
end))
end
local function htb(qz6,sGT,cKm,Gjz)
local xol={o=sGT,key=cKm,normal=sGT[cKm],value=Gjz}
table.insert(qz6.changes,xol)
QRn(qz6,sGT:GetPropertyChangedSignal(cKm),function()
if sGT[cKm]~=Gjz then
xol.normal=sGT[cKm]
sGT[cKm]=Gjz
end
end)
sGT[cKm]=Gjz
return xol
end


local function tL8(Fhn,RgP)
if RgP:IsA("GuiObject")then Gua[RgP]=htb(Fhn,RgP,"Visible",false)end
end
local function vVp(vvA)
for ieK,F88 in ipairs(vvA:GetChildren())do
if(F88.Name=="LockInText"and F88:IsA("TextLabel")or F88.Name=="LockInScale"and F88:IsA("UIScale"))
and not F88.Archivable then F88:Destroy()end
end
end
local function wey(t7s,gCm,oW6,Bzr)
if gCm:IsA("GuiObject")then vVp(gCm)end
if oW6==true then tL8(t7s,gCm);return end
local l5I=type(oW6)~="table"
if l5I and not gCm:IsA("GuiButton")then return end
if Bzr and gCm:IsA("GuiObject")then
htb(t7s,gCm,"BackgroundTransparency",1)
if gCm:IsA("ImageButton")or gCm:IsA("ImageLabel")then htb(t7s,gCm,"ImageTransparency",1)end
if gCm:IsA("TextButton")or gCm:IsA("TextLabel")then
htb(t7s,gCm,"TextTransparency",1)
htb(t7s,gCm,"TextStrokeTransparency",1)
end
end
if l5I then
local qDS=FH7(gCm,"LockInText",true)
qDS.AnchorPoint,qDS.Position=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5)
qDS.Visible,qDS.ZIndex=false,gCm.ZIndex+1
t7s.button=gCm
local Gyk,NZk=IQA(qDS,"Art"),FH7(qDS,"Note")
Gyk.Position,Gyk.Size=UDim2.fromScale(0.08,0.08),UDim2.fromScale(0.84,0.84)
NZk.ZIndex,Gyk.ZIndex=qDS.ZIndex+2,qDS.ZIndex+1
NZk.TextStrokeTransparency=0
if type(oW6)=="number"then qDS:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
t7s.owner.buttons[gCm]={key=oW6,label=qDS,art=Gyk,note=NZk,
limit=NZk:FindFirstChildOfClass("UITextSizeConstraint")}
table.insert(t7s.created,qDS)
end
local function bIb(ara)
if t7s.children[ara]or ara.Name=="Template"or ara.Parent~=gCm then return end
if ara.Name=="LockInText"then
local zA8=t7s.owner.buttons[gCm]
if zA8 and ara~=zA8.label and ara:IsA("TextLabel")and not ara.Archivable then ara:Destroy()end
return
end
local BRG=not l5I and oW6[ara.Name]
local brW
if Bzr and ara:IsA("Folder")then


brW=lqR(t7s.owner)
t7s.children[ara]=brW
wey(brW,ara,{},true)
elseif Bzr and ara:IsA("UIStroke")then
brW=lqR(t7s.owner)
t7s.children[ara]=brW
htb(brW,ara,"Enabled",false)
elseif BRG and(ara:IsA("GuiObject")or ara:IsA("ScreenGui"))then
brW=lqR(t7s.owner)
t7s.children[ara]=brW
wey(brW,ara,BRG,ara:IsA("GuiObject")and BRG~=Uvm.ScreenGui.Menu)
elseif Bzr and ara:IsA("GuiObject")and(l5I or not ara:IsA("GuiButton"))then
brW=lqR(t7s.owner)
t7s.children[ara]=brW
tL8(brW,ara)
end
end
QRn(t7s,gCm.ChildAdded,bIb)
QRn(t7s,gCm.ChildRemoved,function(IWh)
local dAO=t7s.children[IWh]
if dAO then pLZ(dAO);t7s.children[IWh]=nil end
end)
for svg,Kos in ipairs(gCm:GetChildren())do bIb(Kos)end
end




local function nxb(Ow7)
local B5y,XQH=Ow7.Name,Ow7.Parent
if not XQH then return false end
if B5y:sub(1,10)=="GiftToast_"then return true end
if B5y=="CheerSlot"or B5y=="HoverZone"then return XQH.Name=="Christmas26Cheer"end
if B5y=="Topbar"then return XQH.Name=="HUD"end
return false
end
local function OoP(tSS,N6L)
local LG1=lqR(tSS.owner)
tSS.children.clutter=LG1
local function NB9(BYn)
if LG1.children[BYn]or not BYn:IsA("GuiObject")or not nxb(BYn)then return end
local xUs=lqR(tSS.owner)
LG1.children[BYn]=xUs
tL8(xUs,BYn)
end
QRn(LG1,N6L.DescendantAdded,NB9)
QRn(LG1,N6L.DescendantRemoving,function(jdt)
local EoH=LG1.children[jdt]
if EoH then pLZ(EoH);LG1.children[jdt]=nil end
end)
for mrB,uJa in ipairs(N6L:GetDescendants())do NB9(uJa)end
end

local function f9a(JAX)
local Y6J=lqR(nil)
Y6J.owner,Y6J.pg,XEt=Y6J,JAX,Y6J
Y6J.buttons,Y6J.list,Y6J.rows={},{},{}


for mr7,ykz in ipairs(JAX:GetChildren())do
if ykz.Name=="VeesLockIn"and ykz:IsA("ScreenGui")and ykz:GetAttribute("VeeOverlay")==true then
ykz:Destroy()
end
end
local tuo=Instance.new("ScreenGui")
Y6J.gui=tuo
table.insert(Y6J.created,tuo)
tuo.Name,tuo.Archivable,tuo.ResetOnSpawn="VeesLockIn",false,false
tuo:SetAttribute("VeeOverlay",true)
tuo.DisplayOrder,tuo.ZIndexBehavior=E0m.gui.DisplayOrder-1,Enum.ZIndexBehavior.Sibling
tuo.IgnoreGuiInset=true
pcall(function()
tuo.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
tuo.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None
end)
tuo.Parent=JAX
local LLp=GpB(tuo,"LockIn")
LLp.BackgroundTransparency,LLp.ZIndex=1,0
LLp.Size=UDim2.fromScale(1,1)
Y6J.layer=LLp
LLp.Visible=false

local function T1v(pnv,hM3,xpK,R7Y,MVP,aq9,cIw)
local aOK=GpB(pnv,hM3)
aOK.Position,aOK.Size=UDim2.fromOffset(xpK,R7Y),UDim2.fromOffset(MVP,aq9)
if cIw then aOK:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
return aOK
end
local function fAs(aGa,Z3O,A6n,VOp,rIo,yRe,eA4)
local QSm=FH7(aGa,Z3O)
QSm.Position,QSm.Size=UDim2.fromOffset(A6n,VOp),UDim2.fromOffset(rIo,yRe)
QSm:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=eA4
QSm.TextStrokeTransparency=0.4
return QSm
end
Y6J.status=Instance.new("Frame")
Y6J.status.Name,Y6J.status.Active,Y6J.status.BackgroundTransparency="Status",false,1
Y6J.status.AnchorPoint,Y6J.status.Size=Vector2.new(0,1),UDim2.fromOffset(386,106)
Y6J.status.Parent=LLp
Y6J.scale=Instance.new("UIScale")
Y6J.scale.Parent=Y6J.status
local FQP=T1v(Y6J.status,"Tapes",0,0,114,60)
Y6J.tapeArt=IQA(FQP,"Art")
Y6J.tapeArt.Position,Y6J.tapeArt.Size=UDim2.fromOffset(8,13),UDim2.fromOffset(36,34)
Y6J.tapes=fAs(FQP,"Count",46,9,62,42,36)
Y6J.heartBox,Y6J.hearts=T1v(Y6J.status,"Hearts",118,0,156,60),{}
Y6J.staminaBox=T1v(Y6J.status,"Stamina",0,64,274,42)
Y6J.fill=Instance.new("Frame")
Y6J.fill.Name,Y6J.fill.BorderSizePixel,Y6J.fill.BackgroundColor3="Fill",0,HA0.fill
Y6J.fill.Parent=Y6J.staminaBox
v4H(Y6J.fill)
Y6J.stamina=fAs(Y6J.staminaBox,"Value",10,5,254,32,28)
Y6J.stamina.TextXAlignment,Y6J.stamina.ZIndex=Enum.TextXAlignment.Left,2
Y6J.trinkets={}
for opl=1,2 do
local OIs=T1v(Y6J.status,"Trinket"..opl,280+(opl-1)*55,54,51,51,true)
local TZd=IQA(OIs,"Art")
TZd.Position,TZd.Size=UDim2.fromOffset(6,6),UDim2.fromOffset(39,39)
Y6J.trinkets[opl]=TZd
end

Y6J.top=Instance.new("Frame")
Y6J.top.Name,Y6J.top.Active,Y6J.top.BackgroundTransparency="FloorBar",false,1
Y6J.top.AnchorPoint,Y6J.top.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,4)
Y6J.top.Size=UDim2.fromOffset(480,72)
Y6J.top.Visible=false
Y6J.top.Parent=LLp
Y6J.topScale=Instance.new("UIScale")
Y6J.topScale.Parent=Y6J.top
Y6J.floor=fAs(Y6J.top,"Floor",0,0,480,20,19)
Y6J.pill=T1v(Y6J.top,"Objective",0,22,480,26,true)
local Bsg=Instance.new("UIGradient")
Bsg.Rotation=90
Bsg.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(150,150,150))
Bsg.Parent=Y6J.pill
Y6J.objective=fAs(Y6J.pill,"Value",10,2,460,22,19)
Y6J.message=fAs(Y6J.top,"Message",0,51,480,21,17)
Y6J.floor.TextStrokeTransparency,Y6J.message.TextStrokeTransparency=0,0
Y6J.radar=GpB(LLp,"Nearby")
Y6J.radar.AnchorPoint=Vector2.new(1,0)
Y6J.head=FH7(Y6J.radar,"Heading",true)
Y6J.head.Font=Enum.Font.FredokaOne
v4H(Y6J.head)
Y6J.headLimit=Y6J.head:FindFirstChildOfClass("UITextSizeConstraint")
local D69=Instance.new("ScrollingFrame")
D69.Name,D69.BorderSizePixel,D69.BackgroundTransparency="Twisteds",0,1
D69.ScrollingDirection,D69.ScrollBarThickness=Enum.ScrollingDirection.Y,3
D69.ScrollBarImageColor3,D69.ClipsDescendants=ZP9,true
D69.Parent,Y6J.scroll=Y6J.radar,D69
wey(Y6J,JAX,Uvm,false)
OoP(Y6J,JAX)
return Y6J
end
local function cr3(AIN,yPv)
while AIN and AIN~=yPv do
if AIN:IsA("GuiObject")and not AIN.Visible then return false end
if AIN:IsA("ScreenGui")and not AIN.Enabled then return false end
AIN=AIN.Parent
end
return AIN==yPv
end
local function nmh(LvW,MVH,l6c,Lqo,sPE)
LvW.scale.Scale=math.clamp(math.min(Lqo/1100,sPE/620),0.55,1.35)
LvW.status.Position=UDim2.new(0,10,1,-10)
local EXh=Au4(Au4(frn,"PlayerStats"),udE.Name)
local X5p=Au4(EXh,"SurvivalPoints")
jE7(LvW.tapeArt,sJH("ItemModules","Tape"))
iS5(LvW.tapes,tostring(X5p and X5p.Value or"-"))
LvW.heartImage=LvW.heartImage or yvz(LvW.pg)
local xxv=math.clamp(math.floor(l6c.MaxHealth),0,10)
local e6J=math.min(44,math.floor(146/math.max(1,xxv)))
for jen=1,xxv do
local kGu=LvW.hearts[jen]
if not kGu then
kGu={art=IQA(LvW.heartBox,"Heart"),glyph=FH7(LvW.heartBox,"Glyph")}
kGu.glyph:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=48
LvW.hearts[jen]=kGu
end
local yn5,DZW=UDim2.fromOffset(8+(jen-1)*e6J,math.floor((60-e6J)/2)),jen<=l6c.Health
kGu.art.Position,kGu.art.Size=yn5,UDim2.fromOffset(e6J-2,e6J)
kGu.glyph.Position,kGu.glyph.Size=yn5,UDim2.fromOffset(e6J-2,e6J)
jE7(kGu.art,LvW.heartImage or"")
kGu.art.ImageTransparency=DZW and 0 or 0.8
kGu.glyph.Visible=not LvW.heartImage
iS5(kGu.glyph,"♥")
kGu.glyph.TextTransparency=DZW and 0 or 0.8
end
for O2M=#LvW.hearts,xxv+1,-1 do
local XSh=table.remove(LvW.hearts)
XSh.art:Destroy()
XSh.glyph:Destroy()
end
LvW.heartBox.BackgroundColor3=l6c.Health<=1 and Color3.fromRGB(120,36,40)or HA0.box
local WW8=J4c.SprintBoost or a8H.unlimited(MVH)
local YBk,r52=urx("CurrentStamina")or 0,urx("Stamina")or 0
local Ndi=WW8 and 1 or r52>0 and math.clamp(YBk/r52,0,1)or 0
LvW.fill.Size=UDim2.fromScale(Ndi,1)
LvW.fill.Visible=Ndi>0
iS5(LvW.stamina,WW8 and"Stamina: INF"or("Stamina: %d/%d"):format(YBk,r52))
local xsD=Au4(MVH,"Trinkets")
for YhE=1,2 do
local uoN=Au4(xsD,"Trinket"..YhE)
local Xrz=uoN and uoN.Value or MVH:GetAttribute("EquippedTrinket"..YhE)
jE7(LvW.trinkets[YhE],sJH("SharedData.TrinketData",Xrz and tostring(Xrz)))
end
end


local function u6k(vZE,n9X)
local Tjf=Au4(Au4(vZE.pg,"HUD"),"Topbar")
vZE.top.Visible=Tjf~=nil and uNZ(Tjf)
if not vZE.top.Visible then return end
vZE.topScale.Scale=math.min(math.clamp(n9X/900,0.7,1.35),n9X*0.56/480)
local function idb(M7t)
local rxA=Tjf:FindFirstChild(M7t,true)
local XEN=rxA and(gZr(rxA))or""

local ngW=rxA~=nil and XEN~=""and rxA.TextTransparency<1
while ngW and rxA~=Tjf do
if rxA:IsA("GuiObject")and not rxA.Visible then ngW=false end
rxA=rxA.Parent
end
return XEN,ngW
end
local function c8D(erf)
if erf~=erf:upper()then return erf end
return(erf:gsub("(%a)(%a*)",function(PQa,p7R)return PQa..p7R:lower()end))
end
local b9j=idb("FloorLabel")
local ppT=Kd4("Floor")
iS5(vZE.floor,((b9j~=""and b9j or"FLOOR").." "..tostring(ppT or"-")):upper())
local q4c=c8D((idb("MachineCount")))
iS5(vZE.objective,q4c)
vZE.pill.Visible=q4c~=""
local M7y,TiI=idb("Message")
iS5(vZE.message,M7y)
vZE.message.Visible=TiI
end
local function gP2(ra3,RRX,pS9,eKs,ohH)
local gVN,f8V,LQs=#ra3.list,ra3.list,ra3.scroll
local yad=math.min(gVN,ohH)
ra3.radar.Size=UDim2.fromOffset(pS9,(yad+1)*eKs)
local w6X=math.max(1,math.floor(eKs*0.09))
ra3.head.Position=UDim2.fromOffset(w6X,w6X)
ra3.head.Size=UDim2.fromOffset(pS9-2*w6X,eKs-2*w6X)
ra3.headLimit.MaxTextSize=math.clamp(math.floor(eKs*0.72),1,ra3.maxText)
local byE=RRX>0 and("%d ON YOU   /   %d NEAR"):format(RRX,gVN)or("TWISTEDS   "..gVN)
iS5(ra3.head,byE)
ra3.head.BackgroundColor3=RRX>0 and HA0.red or HA0.slot
ra3.head.TextColor3=RRX>0 and HA0.edge or HA0.text
LQs.Visible,LQs.ScrollingEnabled,LQs.Active=yad>0,gVN>yad,gVN>yad
LQs.Position,LQs.Size=UDim2.fromOffset(0,eKs),UDim2.fromOffset(pS9,yad*eKs)
LQs.CanvasSize=UDim2.fromOffset(0,gVN*eKs)
local CR2=RRX>0 and f8V[1].name
if CR2~=ra3.nearest or RRX~=ra3.warnings or gVN<=yad then LQs.CanvasPosition=Vector2.zero end
ra3.nearest,ra3.warnings=CR2,RRX
for SkE,cFd in ipairs(f8V)do
local CnH=ra3.rows[SkE]
if not CnH then
CnH={name=FH7(LQs,"Name"),dist=FH7(LQs,"Distance"),art=IQA(LQs,"Portrait")}
CnH.name.TextXAlignment=Enum.TextXAlignment.Left
CnH.dist.TextXAlignment=Enum.TextXAlignment.Right
CnH.nameLimit=CnH.name:FindFirstChildOfClass("UITextSizeConstraint")
CnH.distLimit=CnH.dist:FindFirstChildOfClass("UITextSizeConstraint")
ra3.rows[SkE]=CnH
end
local QwJ=(SkE-1)*eKs
CnH.name.Visible,CnH.dist.Visible=true,true
local Mtp,kma=math.max(5,math.round(eKs*0.42)),math.floor(pS9*0.68)
jE7(CnH.art,cFd.icon or"")
CnH.art.Position,CnH.art.Size=UDim2.fromOffset(w6X,QwJ+1),UDim2.fromOffset(eKs-2,eKs-2)
if CnH.art.Visible then Mtp=eKs+w6X end
CnH.nameLimit.MaxTextSize,CnH.distLimit.MaxTextSize=ra3.maxText,ra3.maxText
CnH.name.Position,CnH.name.Size=UDim2.fromOffset(Mtp,QwJ+w6X),UDim2.fromOffset(kma-Mtp-1,eKs-2*w6X)
CnH.dist.Position,CnH.dist.Size=UDim2.fromOffset(kma,QwJ+w6X),UDim2.fromOffset(pS9-kma-Mtp-1,eKs-2*w6X)
CnH.name.TextColor3,CnH.dist.TextColor3=cFd.alert and jZY or ZP9,cFd.alert and jZY or HA0.dim
iS5(CnH.name,cFd.name)
iS5(CnH.dist,math.floor(cFd.d).." st")
end
for hoB=#ra3.rows,gVN+1,-1 do
local Z6s=table.remove(ra3.rows)
Z6s.name:Destroy()
Z6s.dist:Destroy()
Z6s.art:Destroy()
end
end


local function JpP()
local Gyd=bT4:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
local ciV=bT4:GetInsetArea(Enum.ScreenInsets.TopbarSafeInsets)
return ciV.Min.X-Gyd.Min.X,ciV.Max.X-Gyd.Min.X,ciV.Min.Y-Gyd.Min.Y,ciV.Max.Y-Gyd.Min.Y
end
local function IDG()
local JUW=bT4.TopbarInset
return JUW.Min.X,JUW.Max.X,JUW.Min.Y,JUW.Max.Y
end
local function Iss(lTo,WAb,kHe,bfB,skM)
local aCD,XlO,oQT,RXe,ewG=pcall(JpP)
if not aCD then aCD,XlO,oQT,RXe,ewG=pcall(IDG)end
if not aCD then XlO,oQT,RXe,ewG=0,WAb,0,select(1,bT4:GetGuiInset()).Y end
local K3Y=6
XlO,oQT=math.max(0,XlO),math.min(WAb,oQT)
local tvH,kkA=oQT-K3Y,RXe+K3Y
if oQT-XlO<bfB+K3Y*2 then tvH,kkA=WAb-K3Y,ewG+K3Y end
local RI0=lTo.layer.AbsolutePosition
local Vey=Au4(Au4(lTo.pg,"HUD"),"TopNav")
for JMe,XMD in ipairs(Vey and Vey:GetDescendants()or{})do
if XMD:IsA("GuiButton")and cr3(XMD,lTo.pg)then
local bzv,Kkk=XMD.AbsolutePosition,XMD.AbsoluteSize
local bJg,p7f=bzv.X-RI0.X,bzv.Y-RI0.Y
if bJg<tvH and bJg+Kkk.X>tvH-bfB and p7f<kkA+skM and p7f+Kkk.Y>kkA then kkA=p7f+Kkk.Y+3 end
end
end
lTo.radar.Position=UDim2.new(1,tvH-WAb,0,kkA)
end
local function v7y(rzf,TT8,oaT,ZfJ)
local L6m=rzf.layer.AbsoluteSize
local sd1,KuH=L6m.X,L6m.Y
if sd1<1 or KuH<1 then rzf.layer.Visible=false;return end
local EPD=Au4(rzf.pg,"HUD")
local f6E=not EPD or EPD.Enabled
rzf.layer.Visible=f6E
local mMx=E0m.input
local xNT=not mMx.TouchEnabled or(mMx.KeyboardEnabled and mMx.MouseEnabled)
local FgN=xNT and 1.5 or 1
rzf.maxText=16*FgN
rzf.scroll.ScrollBarThickness=math.round(3*FgN)
local Q5N=Au4(TT8,"Inventory")
for vED,tst in pairs(rzf.buttons)do
local B6T=vED.AbsoluteSize
local QFV=math.min(B6T.X,B6T.Y)
local eQA=QFV>0 and cr3(vED,rzf.pg)
tst.label.Visible=eQA
if eQA then
local gqa,Awm,GE4=haE(vED,tst.key,TT8,Q5N)
tst.label.Size=UDim2.fromScale(QFV/B6T.X,QFV/B6T.Y)
tst.label.BackgroundColor3=HA0.slot
jE7(tst.art,gqa)
tst.art.ImageTransparency=GE4 and 0.65 or 0
iS5(tst.note,Awm)

local bJl=type(tst.key)=="number"and gqa~=""
tst.note.Position=UDim2.fromScale(bJl and 0.45 or 0.05,bJl and 0.58 or 0.2)
tst.note.Size=UDim2.fromScale(bJl and 0.55 or 0.9,bJl and 0.42 or 0.6)
tst.limit.MaxTextSize=math.clamp(math.floor(QFV*0.42),1,40)
end
end
if not f6E then return end
nmh(rzf,TT8,oaT,sd1,KuH)
u6k(rzf,sd1)

local fUa=math.floor(sd1*KuH*0.05)
local iLy=math.clamp(math.floor(math.sqrt(fUa/(xNT and 45 or 55))),1,21*FgN)
local kxm=math.min(math.floor(sd1*0.40),math.round(iLy*9))
local dDJ=math.round(iLy)
if kxm<=0 then return end
local mVE=MHD(rzf.list,TT8,ZfJ.Position)
if rzf.closed then return end
local Bti=math.max(1,math.floor(fUa/(kxm*dDJ))-1)
Iss(rzf,sd1,KuH,kxm,(math.min(#rzf.list,Bti)+1)*dDJ)
gP2(rzf,mVE,kxm,dDJ,Bti)
end
local function AQY()
if XEt then
local cUd=XEt
XEt=nil
pLZ(cUd)
end
end
local function Pop()
if not Imo or not J4c.LockIn or not E0m.gui or not E0m.gui.Parent then AQY();return end
local QtH,azs,hXc,gUq=udE:FindFirstChildOfClass("PlayerGui"),Z07(),YSX(),BT4()
if not QtH or not azs or not hXc or hXc.Health<=0 or not gUq or udE:GetAttribute("isDead")==true then AQY();return end
if XEt and(XEt.pg~=QtH or XEt.gui.Parent~=QtH or XEt.layer.Parent~=XEt.gui)then AQY()end
v7y(XEt or f9a(QtH),azs,hXc,gUq)
end
function E0m.lockIn()
if not HA0 or(not J4c.LockIn and not XEt)then return end
local suq,nwG=pcall(Pop)
if not suq then
J4c.LockIn=false
AQY()
E0m.fault("Lock In",nwG)
end
end
E0m.stopLockIn=AQY
end


function E0m.manualPreferences(sG8)
local kQB=sG8.ui
local Yil=kQB.desk
sG8.actions={}
sG8.order={}
local function MbG(PZH,Vme,RFk,sSx,S4E)
sG8.actions[PZH]={name=Vme,short=RFk,group=sSx,temporary=S4E}
table.insert(sG8.order,PZH)
end
MbG("fov","Custom FOV","FOV","Camera")
MbG("rear","Rear view","Rear","Camera",true)
MbG("shoulder","Shoulder view","Side","Camera")
MbG("steady","Reduce shake","Steady","Camera")
MbG("zoom","Quick zoom","Zoom","Camera",true)
MbG("aim","Crosshair","Aim","Visuals")
MbG("reduce","Reduce effects","Effects","Visuals")
MbG("light","Custom lighting","Light","Visuals")
MbG("fade","Character fade","Fade","Visuals")
MbG("ability","Ability cooldown","Ability","HUD")
MbG("energy","Stamina bar","Energy","HUD")
MbG("timer","Floor stopwatch","Floor","HUD")
MbG("chase","Chase timer","Chase","HUD")
MbG("pins","Waypoints","Pins","HUD")
MbG("mark","Drop marker","Mark","Action")
MbG("undo","Remove last pin","Undo","Action")
MbG("next","Next preset","Preset","Action")
MbG("wheel","Quick wheel","Wheel","Action")
local Rlf={
angle={40,110,5,80},zoomAngle={15,60,5,35},side={-3,3,1,2},smooth={1,5,1,3},
shape={1,3,1,1},size={6,32,2,16},tint={1,5,1,1},opacity={10,100,5,60},
brightness={-50,50,5,10},contrast={-50,50,5,5},saturation={-100,100,10,10}
}
sG8.limits=Rlf
local function kyt(GXn)return type(GXn)=="number"and math.abs(GXn)<math.huge end
local function Io8(sbK,bfO,aP9,jMt)return kyt(sbK)and math.clamp(sbK,bfO,aP9)or jMt end
local function Gs4(Xiz)return type(Xiz)=="table"and Xiz or{}end
local function iEl(vdi)
vdi=Gs4(vdi)
local cQ1={}
for KVG,ibb in pairs(sG8.actions)do
if ibb.group~="Action"then cQ1[KVG]=vdi[KVG]==true and not ibb.temporary end
end
for wjS,X3w in pairs(Rlf)do
cQ1[wjS]=math.round(Io8(vdi[wjS],X3w[1],X3w[2],X3w[4])/X3w[3])*X3w[3]
end
if cQ1.side==0 then cQ1.side=2 end
return cQ1
end
sG8.snapshot=iEl
local HYU,pk1=Yil.settingsFile("VeesController_Manual.json",function(Hs7)
return Hs7.Version==1 and type(Hs7.view)=="table"and type(Hs7.links)=="table"
and type(Hs7.layout)=="table"and type(Hs7.presets)=="table"
end)
local CDd=HYU or{}
local Byx={Version=1,skip=CDd.skip==true,wheelOnly=CDd.wheelOnly==true,view=iEl(CDd.view),links={},layout={},presets={},wheel={}}
sG8.p=Byx
function sG8.shortcutKey(PjZ)
if not E0m.manualReserved then return E0m.validKey(PjZ)end
return E0m.keyboardKey(PjZ)and not E0m.manualReserved(PjZ)
end
local hZI={}
local egN={}
for fHn,L5K in ipairs(sG8.order)do
local mPN=Gs4(Gs4(CDd.links)[L5K])
local tC3={hold=if type(mPN.hold)=="boolean"then mPN.hold else sG8.actions[L5K].temporary==true,
touch=mPN.touch==true or(mPN.touch==nil and L5K=="wheel"and kQB.input.TouchEnabled==true)}
if type(mPN.key)=="string"and#mPN.key<32 and not hZI[mPN.key]then
local uwo,E43=pcall(function()return Enum.KeyCode[mPN.key]end)
if uwo and E43 and sG8.shortcutKey(E43)and E43~=kQB.keys.menukey and E43~=kQB.keys.autokey then
tC3.key=E43.Name
hZI[E43.Name]=true
elseif uwo and E43 and E0m.keyboardKey and E0m.keyboardKey(E43)then
tC3.paused=E43.Name
hZI[E43.Name]=true
table.insert(egN,E43.Name)
end
end
Byx.links[L5K]=tC3
end
if#egN>0 and Imo then
urY("Shortcut conflict",table.concat(egN,", ").." reserved at launch. Kept for the next launch.")
end
function sG8.keyName(Mth)
return Mth.key or(Mth.paused and Mth.paused.." (busy)")
end
function sG8.assignKey(lLe,cN2)
for tkJ,M0m in pairs(Byx.links)do
if M0m.paused==cN2 then M0m.paused=nil end
end
Byx.links[lLe].key,Byx.links[lLe].paused=cN2,nil
sG8.dirty()
end
for YkJ,w43 in ipairs({"rear","zoom","shoulder","aim","mark","next"})do
local rvf=Gs4(CDd.wheel)[tostring(YkJ)]
Byx.wheel[tostring(YkJ)]=sG8.actions[rvf]and rvf~="wheel"and rvf or w43
end
for NTY=1,4 do
local ozi=tostring(NTY)
if type(Gs4(CDd.presets)[ozi])=="table"then Byx.presets[ozi]=iEl(CDd.presets[ozi])end
end
Byx.slot=math.floor(Io8(CDd.slot,1,4,1))
for BGU,H98 in pairs(Gs4(CDd.layout))do
if type(BGU)=="string"and#BGU<=36 and type(H98)=="table"and
(BGU:match("^hud%.")or BGU:match("^touch%."))and sG8.actions[BGU:match("%.(%w+)$")]then
Byx.layout[BGU]={x=Io8(H98.x,0,1,0.5),y=Io8(H98.y,0,1,0.5),scale=Io8(H98.scale,0.8,1.6,1)}
end
end
local FhC,SlL=false,false
local ArF=0
function sG8.retryPrefs()
if SlL and ArF<3 then
ArF+=1
sG8.flushPrefs()
end
end
function sG8.dirty()
ArF=0
FhC=true
Yil.queueSave()
end
function sG8.flushPrefs()
if not FhC then return end
FhC=false
local kOa=table.clone(Byx)
kOa.view=iEl(Byx.view)
kOa.wheel=table.clone(Byx.wheel)
kOa.presets=table.clone(Byx.presets)
for dkR,SG1 in ipairs({"links","layout"})do
kOa[SG1]={}
for NKZ,TAy in pairs(Byx[SG1])do kOa[SG1][NKZ]=table.clone(TAy)end
end
for yUb,P7a in pairs(kOa.links)do
if P7a.paused then P7a.key,P7a.paused=P7a.paused,nil end
end
if pk1(kOa)then SlL=false;ArF=0
else
FhC=true
if Imo and not SlL then
SlL=true
urY("Manual","Local save failed. Changes may only last this launch.")
end
end
end
end


function E0m.manualStats(XPn)
local Eg6={
{"time","Play time",true},{"floors","Floors cleared"},{"machines","Team machines"},
{"fast","Fastest clear",true},{"high","Highest floor"},{"chasing","Chase time",true},
{"long","Longest chase",true},{"items","Inventory gains"},{"ichor","Ichor peak gains"}
}
XPn.metrics=Eg6
local function apq(sXC)return type(sXC)=="number"and sXC>=0 and sXC<1e12 end
local function Dym(W77)
if type(W77)~="table"then return false end
for HXk,xTr in ipairs(Eg6)do if not apq(W77[xTr[1]])then return false end end
return true
end
local function z4c()
local Ux2={}
for giP,u8X in ipairs(Eg6)do Ux2[u8X[1]]=0 end
return Ux2
end
local ZIo={"Session","Lifetime"}
local nrB,eTs,v7z,jii
local function WDN(FkV)
if FkV.Version~=1 then return false end
local zmu=Dym(FkV.Session)and Dym(FkV.Lifetime)
return type(FkV.Session)=="table"or type(FkV.Lifetime)=="table",not zmu
end
local NfT={Session={},Lifetime={}}
local AZ6=false
if apq(udE.UserId)and udE.UserId>0 then
local p6j="VeesController_Stats_"..tostring(udE.UserId)
local LhJ=XPn.ui.desk.settingsFile
nrB,eTs,v7z,jii=LhJ(p6j..".json",WDN)
if jii=="damaged"then


AZ6=true
local AeN,FTa,z4y,DMd=LhJ(p6j..".recovery.json",function(cxy)
local vWC,TuD=WDN(cxy)
if not vWC or TuD or type(cxy.Missing)~="table"then return false end
for rSJ,omD in ipairs(ZIo)do
local pNu=cxy.Missing[omD]
if type(pNu)~="table"then return false end
for eKS,t5O in ipairs(Eg6)do
if type(pNu[t5O[1]])~="boolean"then return false end
end
end
return true
end)
eTs=not DMd and FTa or nil
if AeN then nrB,v7z=AeN,z4y else v7z=false end
if DMd then jii="protected"end
elseif jii then eTs=nil end
end
local l76={Version=1}
local b8M=false
for Rf3,Rnk in ipairs(ZIo)do
local EKq=nrB and nrB[Rnk]
local E8Y=z4c()
for EkT in pairs(E8Y)do
local stM=type(EKq)=="table"and apq(EKq[EkT])
if stM then E8Y[EkT]=EKq[EkT]end
local Qpv=jii~=nil and not stM
if AZ6 and nrB and type(nrB.Missing)=="table"and type(nrB.Missing[Rnk])=="table"then
Qpv=Qpv or nrB.Missing[Rnk][EkT]==true
end
NfT[Rnk][EkT]=Qpv
if Qpv then b8M=true end
end
l76[Rnk]=E8Y
end
XPn.stats,XPn.unknown=l76,NfT
if jii=="protected"and Imo then
urY("Statistics unavailable","Storage is unreadable or incompatible. Changes will stay in memory.")
elseif b8M and Imo then
urY("Incomplete statistics","Original files preserved. + shows progress since recovery.")
end
if v7z and Imo then
urY("Statistics restored","Loaded a backup. Recent changes or resets may be missing.")
end
local R6q,euK=false,false
local JNV=eTs~=nil and type(writefile)=="function"
XPn.statStorage=JNV and"Local"or"Memory only"
XPn.resetPending={}
function XPn.storageNotice()
local DsP=XPn.resetPending.Session and(XPn.resetPending.Lifetime and"Both resets"or"Session reset")
or(XPn.resetPending.Lifetime and"Lifetime reset")
if XPn.statStorage=="Memory only"then
return DsP and DsP.." in memory only. Relaunch may restore old totals."or"Memory only. These changes will not persist after relaunch."
end
if DsP then return DsP.." pending. Relaunch may restore old totals until saved."end
if XPn.statStorage=="Unsaved"then return"Changes not saved. Retrying automatically. Relaunch may restore older totals."end
end
function XPn.flushStats()
if not R6q then return end
R6q=false
local hvS={Version=1,Session=table.clone(l76.Session),Lifetime=table.clone(l76.Lifetime)}
if AZ6 then
hvS.Missing={Session=table.clone(NfT.Session),Lifetime=table.clone(NfT.Lifetime)}
end
if not JNV then return end


if not euK then XPn.statStorage="Saving"end
local YPy,E9k=eTs(hvS)
if E9k then return end
if YPy then
table.clear(XPn.resetPending)
XPn.statStorage="Local"
euK=false
else
XPn.statStorage="Unsaved"
R6q=true
if Imo and not euK then
euK=true
urY("Statistics","Local records could not be saved.")
end
end
end
local function FSY(JF8)
JF8(l76.Session)
JF8(l76.Lifetime)
R6q=true
end
local function lV7(OZn,mOV)
if mOV>0 then FSY(function(khU)khU[OZn]+=mOV end)end
end
local JwM,yXO,KNK,pcP,DEF,lYd,L4q,hNW
local eUu,aK8,Dwq,iVq,Aj1
local AKT
local ajE=0


local vfX={}
local function RhB()
table.clear(vfX)
ajE=0
end
local dS1={Session=0,Lifetime=0}
local Rzy={Session=false,Lifetime=false}
local aOB,u76={},{}
local zJA,rny={},{}


local function oXK(C3X,uus)
for fOu,P8f in pairs(C3X)do
if P8f==false then C3X[fOu]=uus end
end
end
local function DR3(GGT)
local fxg=Kd4()
local MbP,XRk=XPn.read(fxg,"GeneratorsCompleted"),XPn.read(fxg,"RequiredGenerators")
local pl0=Z07()
local FUK=XPn.read(pl0 and pl0:FindFirstChild("Stats"),"Ichor")
local Wt3=apq(MbP)and apq(XRk)and XRk>0 and MbP<=XRk and MbP or false
zJA[GGT]=Wt3
rny[GGT]=apq(FUK)and FUK or false
if AKT then
AKT.cuts[GGT]=Wt3
AKT.ichorCuts[GGT]=rny[GGT]
end
end
local function j2E(DRk,zd6,L8c,Ary)
for Kmg in pairs(Rzy)do
local kfh=L8c-math.max(zd6,Ary[Kmg]or 0)
if kfh>0 then l76[Kmg][DRk]+=kfh;R6q=true end
end
end
XPn.elapsed,XPn.chase=0,0
function XPn.resetStats(kTH)


local oO5=os.clock()
if JwM then XPn.sample(oO5)end
if AKT then AKT[kTH]=oO5 end
DR3(kTH)
for QWI,QuP in pairs(u76)do QuP.cuts[kTH]=QuP.count end
l76[kTH]=z4c()
XPn.resetPending[kTH]=true
for qVR in pairs(NfT[kTH])do NfT[kTH][qVR]=false end
dS1[kTH]=0
Rzy[kTH]=false
R6q=true
XPn.flushStats()
end
function XPn.duration(z1X)
if not apq(z1X)then return"N/A"end
local MEP=math.floor(z1X+1e-7)
return string.format("%02d:%02d:%02d",math.floor(MEP/3600),math.floor(MEP/60)%60,MEP%60)
end
function XPn.read(llj,u05)
local oRs=llj and llj:FindFirstChild(u05)
if oRs and oRs:IsA("ValueBase")then return oRs.Value end
end
local MCd=0
local function mh1(D5X)
local GVy=D5X and D5X:FindFirstChild("Inventory")
if not GVy then return end
local sLI={}
local QkU=0
for HZh=1,4 do
local GM8=XPn.read(GVy,"Slot"..HZh)
if type(GM8)=="string"then
QkU+=2^(HZh-1)
if GM8~="None"and GM8~=""then sLI[GM8]=(sLI[GM8]or 0)+1 end
end
end


local Mgx=MCd~=QkU
MCd=bit32.bor(MCd,QkU)
if QkU~=0 and QkU==MCd then return sLI,Mgx end
end


local function cTK(OWr,dWT,QAG,nfj)
if QAG<=dWT then u76[OWr]=nil;return QAG end
local KGw=u76[OWr]
if not KGw then
KGw={cuts={}}
u76[OWr]=KGw
end
if KGw.count~=QAG then
for LVt,PnM in pairs(KGw.cuts)do
KGw.cuts[LVt]=math.min(PnM,QAG)
end
KGw.count,KGw.at=QAG,nfj
end
if nfj-KGw.at>1 then KGw.at=nfj end
if nfj-KGw.at<0.35 then return dWT end
j2E("items",dWT,QAG,KGw.cuts)
u76[OWr]=nil
return QAG
end
local function AW9(SOX,yBj,PCX,NlV)
local dwv,pvz
if yBj then dwv,pvz=mh1(SOX)end
XPn.hasItems=dwv~=nil
if NlV and dwv and aK8 and not pvz then


for CrL in pairs(u76)do
if not dwv[CrL]then u76[CrL]=nil end
end
for kQa,xxf in pairs(dwv)do
local lY7=aK8[kQa]or 0
if lY7==0 then lV7("items",1);lY7=1 end
dwv[kQa]=cTK(kQa,lY7,xxf,PCX)
end

for gbn,qek in pairs(aK8)do
if(dwv[gbn]or 0)<qek then
aOB[gbn]=aOB[gbn]or PCX
if PCX-aOB[gbn]<0.6 then dwv[gbn]=qek else aOB[gbn]=nil end
else aOB[gbn]=nil end
end
else table.clear(aOB);table.clear(u76)end
aK8=dwv
local mlz=yBj and XPn.read(SOX:FindFirstChild("Stats"),"Ichor")
XPn.hasIchor=apq(mlz)
if XPn.hasIchor then
oXK(rny,mlz)
if Dwq then
j2E("ichor",Dwq,mlz,rny)
Dwq=math.max(Dwq,mlz)
else Dwq=mlz end
end
end
local function muN()
XPn.chase=0
XPn.chasing=false
dS1.Session,dS1.Lifetime=0,0
end
local function Lwm(EnW,VG8,U6N)
local vT6
if U6N then
local ABc=E0m.rosterFor(BBX())
if ABc then
local OTh=false
vT6=false
for mf2,C6z in ipairs(ABc:GetChildren())do
if E0m.rosterMember(C6z)then
OTh=true
if E0m.lockedBy(C6z,Z07())then vT6=true;break end
local Wyw=C6z:GetAttribute("Chasing")
if type(Wyw)~="boolean"then Wyw=XPn.read(C6z,"Chasing")end
local WPF=XPn.read(C6z,"ChasingValue")
if not C6z:FindFirstChild("HumanoidRootPart")or type(Wyw)~="boolean"or(Wyw and not WPF)then
vT6=nil
end
end
end
if not OTh then vT6=nil end
end
end
XPn.chaseKnown=vT6~=nil


if VG8>1.000001 then muN()end


if not vT6 then muN();return end
if XPn.chasing then
XPn.chase+=VG8
lV7("chasing",VG8)
for WO5,vd6 in pairs(dS1)do
dS1[WO5]=vd6+VG8
local iHX=l76[WO5]
iHX.long=math.max(iHX.long,dS1[WO5])
end
end
XPn.chasing=true
end


local function ROM(sel,fII)
KNK=false
XPn.floorActive,XPn.hasFloor=false,false
XPn.hasItems,XPn.hasIchor,XPn.hasMachines=false,false,false
Lwm(sel,fII,false)
end
function XPn.statAvailable(kv7)
if kv7=="ichor"then return XPn.hasIchor end
if kv7=="items"then return XPn.hasItems end
if kv7=="machines"then return XPn.hasMachines end
if kv7=="long"or kv7=="chasing"then return XPn.chaseKnown end
return XPn.hasFloor
end
function XPn.sample(DtQ)
local iYv=JwM and math.max(0,DtQ-JwM)or 0
JwM=DtQ
local tNO=Z07()
local nPg=tNO and tNO:FindFirstChildOfClass("Humanoid")
local gIU=nPg and nPg.Health>0 and tNO.Parent~=nil and tNO.Parent==TNM()
local RNO=Kd4()
local aTp,cDr=XPn.read(RNO,"Floor"),XPn.read(RNO,"FloorActive")
local aUC=apq(aTp)and aTp>=1 and aTp%1==0 and type(cDr)=="boolean"
XPn.hasFloor=aUC and gIU==true
local GcU=XPn.hasFloor and cDr
local Aer,DmF=XPn.read(RNO,"GeneratorsCompleted"),XPn.read(RNO,"RequiredGenerators")
local ooX=gIU and Aj1 and Aj1~=tNO
if ooX then
RhB()
AKT=nil
pcP,DEF,lYd,yXO,Dwq=nil,nil,false,nil,nil
XPn.clearPins()
XPn.elapsed=0
end
if gIU then Aj1=tNO end


if not aUC or not gIU or iYv>1.000001 then
yXO=nil
if AKT then AKT.continuous=false end
if KNK then L4q=false end
end
if AKT and not XPn.hasFloor then
AKT.interrupted=true
return ROM(DtQ,iYv)
end


if aUC and pcP and aTp~=pcP then
if not AKT or AKT.f~=aTp then
if AKT then yXO=nil end
AKT={f=aTp,at=DtQ,n=Aer,on=cDr,prior=yXO,cuts={},ichorCuts={},continuous=gIU==true}
end
if not gIU then
AKT.interrupted=true
return ROM(DtQ,iYv)
end
if AKT.interrupted then
AKT.at=DtQ
AKT.interrupted=nil
end
if aTp==1 and not cDr then AKT.restart=true end


local Uxy=0.4
if aTp<pcP then Uxy=0.6
elseif AKT.prior or not AKT.on or not cDr then Uxy=0.12 end
if DtQ-AKT.at+1e-7<Uxy then
return ROM(DtQ,iYv)
end
if aTp<pcP or not AKT.continuous then yXO=nil
elseif not AKT.on then yXO=AKT.at
else yXO=AKT.prior end
elseif AKT then
yXO=nil
end
local jAg=aUC and aTp~=pcP
local Fgn=AKT
AKT=nil
local DYB=eUu==tNO
local rgB=KNK and GcU and not jAg and DYB and iYv<=1.000001
if jAg then





if pcP then vfX[pcP]={machines=DEF,ichor=Dwq}end
if aTp==1 and Fgn and Fgn.restart then RhB()end
local Y1E=vfX[aTp]
if Y1E then yXO=nil end
if pcP and aTp==pcP+1 and aTp>ajE and lYd and gIU and DYB then
for Ia5 in pairs(Rzy)do
if not Fgn or not Fgn[Ia5]then l76[Ia5].floors+=1;R6q=true end
end
if L4q and XPn.elapsed>0 then
for Gcs,wiP in pairs(Rzy)do
local MYY=l76[Gcs]
if wiP and(MYY.fast==0 or XPn.elapsed<MYY.fast)then MYY.fast=XPn.elapsed end
end
end
XPn.checkpoint=true
end
ajE=math.max(ajE,aTp)
lYd=false
hNW,Dwq=pcP~=nil,nil
rny=Fgn and Fgn.ichorCuts or{}
zJA=Fgn and Fgn.cuts or{}
pcP,DEF=aTp,nil
if Fgn and Fgn.on and apq(Fgn.n)and apq(DmF)and Fgn.n<=DmF then
DEF=Fgn.n
if DEF==0 then hNW=false end
end
if Y1E then
if Y1E.machines then
DEF=math.max(DEF or 0,Y1E.machines)
hNW=false
end
Dwq=Y1E.ichor
end
XPn.elapsed=0
XPn.clearPins()
end
if jAg or ooX then MCd=0 end
if jAg or not DYB then muN()end
if lYd and(not DYB or(nPg and nPg.Health<=0))then
L4q=false
if nPg and nPg.Health<=0 then lYd=false end
end
if GcU then
if not lYd then
L4q=yXO~=nil and DtQ-yXO<=1.000001 and Aer==0
if jAg and Fgn and Fgn.on then
L4q=yXO~=nil and Fgn.at-yXO<=1.000001 and Fgn.n==0 and DtQ-Fgn.at<=1.000001
if L4q then
XPn.elapsed=math.max(0,DtQ-Fgn.at)
for xed in pairs(Rzy)do
l76[xed].time+=math.max(0,DtQ-(Fgn[xed]or Fgn.at))
end
R6q=true
end
end
lYd=true
for Pje in pairs(Rzy)do
Rzy[Pje]=not(jAg and Fgn and Fgn.on and Fgn[Pje])
end
elseif not rgB then L4q=false end
if rgB then
XPn.elapsed+=iYv
lV7("time",iYv)
end
if aTp>l76.Session.high or aTp>l76.Lifetime.high then
FSY(function(Q5Q)Q5Q.high=math.max(Q5Q.high,aTp)end)
end
XPn.hasMachines=apq(Aer)and apq(DmF)and DmF>0 and Aer<=DmF
if XPn.hasMachines then
oXK(zJA,Aer)


if hNW and(Aer==0 or(DEF and Aer<DEF))then
DEF,hNW=Aer,false
table.clear(zJA)
elseif DEF and Aer>DEF then
hNW=false
j2E("machines",DEF,Aer,zJA)
end
DEF=math.max(DEF or 0,Aer)
end
iVq=nil
else
XPn.hasMachines=false
if KNK then XPn.checkpoint=true end
if not aUC or not gIU then
iVq=iVq or DtQ
if DtQ-iVq>1 then L4q=false end
end
end
if aUC and aTp==1 and not cDr and ajE>1 then
RhB()
ajE=1
DEF,Dwq,lYd,hNW=nil,nil,false,false
table.clear(zJA)
table.clear(rny)
XPn.elapsed=0
XPn.clearPins()
end
yXO=aUC and gIU and not cDr and DtQ or nil
XPn.floorActive,XPn.partial=GcU,not L4q
AW9(tNO,GcU,DtQ,rgB)
eUu,KNK=tNO,GcU
Lwm(DtQ,iYv,GcU)
end
end



function E0m.manualEffects(tCl)
local vCi,Gzq,ogK,fqV,s7Q,MWF
local pAs
local Bzd=false
local Zhj,Hfq="VeeManualRestore","VeeManualView"
local function A8I()
if vCi then
if ogK and vCi.CFrame==ogK then vCi.CFrame=Gzq end
if s7Q and vCi.FieldOfView==s7Q then vCi.FieldOfView=fqV end
end
ogK,s7Q=nil,nil
end
local function SM6()
if Bzd then
Bzd=false
SGO:UnbindFromRenderStep(Zhj)
SGO:UnbindFromRenderStep(Hfq)
end
A8I()
vCi,MWF,pAs=nil,nil,nil
end
local qow=RaycastParams.new()
qow.FilterType=Enum.RaycastFilterType.Exclude
qow.RespectCanCollide=true
local OvA=OverlapParams.new()
OvA.FilterType=Enum.RaycastFilterType.Exclude
OvA.RespectCanCollide=true
OvA.MaxParts=1
local PRA=Vector3.new(.64,.64,.64)
local function zHF(HU9,n70)
if n70.Magnitude<1e-5 then return HU9 end


if#workspace:GetPartBoundsInBox(HU9,PRA,OvA)>0 then return HU9 end
local Hhg=workspace:Spherecast(HU9.Position,0.32,n70,qow)
if Hhg then n70=n70.Unit*math.clamp(Hhg.Distance-0.05,0,n70.Magnitude)end
return HU9+n70
end
local hnp
local function OGr(M4M)
if not Imo then return end
local MSy=workspace.CurrentCamera
if vCi~=MSy or hnp~=Z07()then
A8I()
vCi,MWF,hnp,pAs=MSy,nil,Z07(),nil
local wXY=hnp and{hnp}or{}
qow.FilterDescendantsInstances=wXY
OvA.FilterDescendantsInstances=wXY
end
if not vCi or not hnp or vCi.CameraType==Enum.CameraType.Scriptable or J4c.TrueAFK then
MWF,pAs=nil,nil
return
end
local yDJ=tCl.p.view
if tCl.on("zoom")or tCl.on("fov")then
fqV=vCi.FieldOfView
local J90=tCl.on("fov")and yDJ.angle or fqV
vCi.FieldOfView=tCl.on("zoom")and math.clamp(math.min(J90*0.85,yDJ.zoomAngle),1,120)or J90
s7Q=vCi.FieldOfView
end
if not(tCl.on("steady")or tCl.on("shoulder")or tCl.on("rear"))then MWF,pAs=nil,nil;return end
Gzq=vCi.CFrame
local mrV=Gzq
if tCl.on("steady")then

local Kh3=Gzq.Rotation
local xcs=Gzq.Position
if MWF and M4M<0.15 and(pAs-xcs).Magnitude<1.25 and MWF.LookVector:Dot(Kh3.LookVector)>0.9 then
local erU=math.exp(-M4M*(64-10*yDJ.smooth))
Kh3=MWF:Lerp(Kh3,1-erU)
local LqQ=pAs-xcs

xcs=zHF(Gzq,LqQ*math.min(erU,0.22/math.max(LqQ.Magnitude,0.001))).Position
end
MWF,pAs=Kh3,xcs
mrV=CFrame.new(xcs)*Kh3
else MWF,pAs=nil,nil end
if tCl.on("rear")then
local Ijp=mrV.LookVector
local dbV=mrV.UpVector
mrV=CFrame.lookAt(mrV.Position,mrV.Position+Vector3.new(-Ijp.X,Ijp.Y,-Ijp.Z),Vector3.new(-dbV.X,dbV.Y,-dbV.Z))
elseif tCl.on("shoulder")then
mrV=zHF(mrV,mrV.RightVector*yDJ.side)
end
vCi.CFrame=mrV
ogK=vCi.CFrame
end
local function ZAe(XBn)
local f1D,Hxr=pcall(OGr,XBn)
if not f1D then
SM6()
if tCl.cameraFailure then tCl.cameraFailure()end
urY("Camera","Camera controls reset after a view error.")
warn("Vee manual view",Hxr)
end
end
local Ko8=game:GetService("Lighting")
local R0n
local TYK,I4M={},{}
local function F8z(yar,e0k,bXI)
for AHQ,n2k in pairs(yar)do
if bXI and bXI(AHQ)then continue end
if AHQ[e0k]==n2k.last then AHQ[e0k]=n2k.old end
yar[AHQ]=nil
end
end
local function q0C(fNz,kBw,N42,aju)
local tiB=fNz[kBw]
if not tiB or kBw[N42]~=tiB.last then
tiB=tiB or{}
tiB.old=kBw[N42]
fNz[kBw]=tiB
end
local Rxn=kBw[N42]
if type(aju)=="number"then
if math.abs(Rxn-aju)>1e-6 then kBw[N42]=aju end
elseif Rxn~=aju then kBw[N42]=aju end
tiB.last=kBw[N42]
end
local bzP
local nab={}
local function WID()
for ord,lWp in ipairs(nab)do lWp:Disconnect()end
table.clear(nab)
F8z(I4M,"LocalTransparencyModifier")
bzP=nil
end
local function n9K(Hbg)
if not Hbg:IsA("BasePart")then return end
local NXO=I4M[Hbg]
local Wsi=Hbg.LocalTransparencyModifier
local GXP=NXO and Wsi==NXO.last and NXO.old or Wsi
q0C(I4M,Hbg,"LocalTransparencyModifier",math.max(GXP,tCl.p.view.opacity/100))
end
local function FTo(Xii)
WID()
bzP=Xii
nab[1]=Xii.DescendantAdded:Connect(function(Cp9)
if bzP==Xii and Cp9:IsDescendantOf(Xii)then n9K(Cp9)end
end)
nab[2]=Xii.DescendantRemoving:Connect(function(jUG)
local btz=I4M[jUG]
if not btz then return end
if jUG.LocalTransparencyModifier==btz.last then jUG.LocalTransparencyModifier=btz.old end
I4M[jUG]=nil
end)
nab[3]=SGO.RenderStepped:Connect(function()
if bzP~=Z07()or not Imo then WID();return end
for fQ3 in pairs(I4M)do
if fQ3.Parent then n9K(fQ3)else I4M[fQ3]=nil end
end
end)
for wQR,eEU in ipairs(Xii:GetDescendants())do n9K(eEU)end
end
local ClK,WIK=nil,{}
local function eXt(qz8)
local kTV=TYK[qz8]
if not kTV then return end
TYK[qz8]=nil
kTV.link:Disconnect()
if qz8.Enabled==kTV.last then qz8.Enabled=kTV.old end
end
local function Nrg(fBl)
if not Imo or TYK[fBl]or not tCl.on("reduce")then return end
if fBl.Parent~=Ko8 and fBl.Parent~=ClK then return end
if fBl:IsA("BloomEffect")or fBl:IsA("DepthOfFieldEffect")or fBl:IsA("SunRaysEffect")
or(fBl:IsA("BlurEffect")and fBl.Name~="VeeMenuBlur")then
q0C(TYK,fBl,"Enabled",false)
TYK[fBl].link=fBl:GetPropertyChangedSignal("Enabled"):Connect(function()
if TYK[fBl]and fBl.Enabled then q0C(TYK,fBl,"Enabled",false)end
end)
end
end
local function H6R()
for rMy,uTD in ipairs(WIK)do uTD:Disconnect()end
table.clear(WIK)
for xq9 in pairs(TYK)do eXt(xq9)end
ClK=nil
end
local function fvX(YSM)
table.insert(WIK,YSM.ChildAdded:Connect(Nrg))
table.insert(WIK,YSM.ChildRemoved:Connect(eXt))
for v5j,uAa in ipairs(YSM:GetChildren())do Nrg(uAa)end
end
local function Lbh()
if tCl.on("light")then
if not R0n or R0n.Parent~=Ko8 then
if R0n then R0n:Destroy()end
R0n=Instance.new("ColorCorrectionEffect")
R0n.Name="VeeManualGrade"
R0n.Parent=Ko8
end
local lhT=tCl.p.view
if not R0n.Enabled then R0n.Enabled=true end
if math.abs(R0n.Brightness-lhT.brightness/100)>1e-6 then R0n.Brightness=lhT.brightness/100 end
if math.abs(R0n.Contrast-lhT.contrast/100)>1e-6 then R0n.Contrast=lhT.contrast/100 end
if math.abs(R0n.Saturation-lhT.saturation/100)>1e-6 then R0n.Saturation=lhT.saturation/100 end
elseif R0n then R0n:Destroy();R0n=nil end
end
function tCl.scanEffects()
Lbh()
local EtF=Z07()
if tCl.on("fade")and EtF then
if bzP~=EtF then FTo(EtF)end
elseif bzP then WID()end
local yii=workspace.CurrentCamera
if tCl.on("reduce")then
if yii~=ClK or#WIK==0 then
H6R()
ClK=yii
fvX(Ko8)
if yii then fvX(yii)end
end
elseif#WIK>0 then H6R()end
end
function tCl.effects()
if tCl.on("fov")or tCl.on("rear")or tCl.on("shoulder")or tCl.on("zoom")or tCl.on("steady")then
if not Bzd then
Bzd=true
SGO:BindToRenderStep(Zhj,Enum.RenderPriority.Camera.Value-1,A8I)
SGO:BindToRenderStep(Hfq,Enum.RenderPriority.Camera.Value+5,ZAe)
end
else SM6()end
tCl.scanEffects()
end
function tCl.stopEffects()
SM6()
if R0n then R0n:Destroy();R0n=nil end
WID()
H6R()
end
end

function E0m.installManual(ljw)
local Em6={ui=ljw}
E0m.manualPreferences(Em6)
if not Imo then return end
local qMm=Em6.p
local eUe,XOH={},{}
local function K98(ADv)return(XOH[ADv]or 0)>0 end
function Em6.on(WIR)
if K98(WIR)then return not qMm.view[WIR]end
return qMm.view[WIR]==true
end
function Em6.changed(fa0,zq5)
if fa0 then Em6.dirty()end
Em6.effects()
if zq5 then Em6.updateSwitch(zq5)else Em6.arrange()end
if ljw.isOpen()then Em6.paint()end
end
local function YTG()
table.clear(eUe)
table.clear(XOH)
end
function Em6.cameraFailure()
YTG()
for dPy,Smu in pairs(Em6.actions)do
if Smu.group=="Camera"then qMm.view[dPy]=false end
end
Em6.dirty()
Em6.paint()
Em6.arrange()
end
function Em6.cancel(gqg)
Em6.capture=nil
Em6.confirm=nil
local yvb=Em6.drag~=nil
Em6.drag=nil
if Em6.wheel then Em6.wheel.Visible=false end
local GIJ=next(eUe)~=nil or(gqg and(qMm.view.zoom or qMm.view.rear))
YTG()
if gqg then qMm.view.zoom,qMm.view.rear=false,false end
if GIJ then Em6.changed(false)elseif yvb then Em6.arrange()elseif Em6.paint then Em6.paint()end
end
function Em6.load(Dzv)
local Mhp=qMm.presets[tostring(Dzv)]
if not Mhp then urY("Presets","Save a view to this slot first.");return end
Em6.cancel()
qMm.slot=Dzv
qMm.view=Em6.snapshot(Mhp)
Em6.changed(true)
urY("Manual","Loaded preset "..Dzv)
end
function Em6.press(QkJ,NaP)
if not Imo or not Em6.actions[QkJ]then return end
if QkJ=="mark"then Em6.drop();return end
if QkJ=="undo"then Em6.removePin();return end
if QkJ=="wheel"then Em6.toggleWheel();return end
if QkJ=="next"then
for E18=1,4 do
local fGL=(qMm.slot+E18-1)%4+1
if qMm.presets[tostring(fGL)]then Em6.load(fGL);return end
end
urY("Presets","Save a preset in Manual first.")
return
end
if NaP and qMm.links[QkJ].hold then
if eUe[NaP]then return end
eUe[NaP]=QkJ
XOH[QkJ]=(XOH[QkJ]or 0)+1
Em6.changed(false,QkJ)
else
qMm.view[QkJ]=not qMm.view[QkJ]
Em6.changed(not Em6.actions[QkJ].temporary,QkJ)
end
end
function Em6.release(xCs)
local VDb=eUe[xCs]
if not VDb then return end
eUe[xCs]=nil
XOH[VDb]-=1
Em6.changed(false,VDb)
end
function Em6.bound(kAv)
for GeF,O5F in pairs(qMm.links)do
if O5F.key and kAv.Name==O5F.key then return GeF end
end
end
local FXz,k81
function Em6.reconcile()
local zjW,Fb7=ljw.keys.menukey,ljw.keys.autokey
if FXz==zjW and k81==Fb7 then return end
FXz,k81=zjW,Fb7
for uZz,tpN in ipairs({zjW,Fb7})do
local EeV=Em6.bound(tpN)
if EeV then
Em6.release(tpN)
qMm.links[EeV].key=nil
Em6.dirty()
Em6.paint()
urY("Shortcut",Em6.actions[EeV].name.." unbound. "..tpN.Name.." is reserved by Controls.")
end
end
end
local function iRV(Vpj)
return not Em6.shortcutKey(Vpj)
end
function Em6.key(HIj,ysh,Qon)
local uor=HIj.KeyCode
if Em6.warning then
if uor==Enum.KeyCode.Escape then Em6.dismiss()end
return true
end
if Qon or ljw.blocked()then
if Em6.capture then Em6.capture=nil;Em6.paint()end
return false
end
if Em6.editing or Em6.wheel.Visible then
if uor==Enum.KeyCode.Escape or uor==ljw.keys.menukey or Em6.bound(uor)=="wheel"then Em6.finishOverlay()end
return true
end
if Em6.capture then
local XOa=Em6.capture
Em6.capture=nil
if uor==Enum.KeyCode.Escape then Em6.paint();return true end
if ysh or iRV(uor)or uor==ljw.keys.autokey or uor==ljw.keys.menukey
or(Em6.bound(uor)and Em6.bound(uor)~=XOa)then
urY("Shortcut","Choose a free key outside chat and game controls.")
else
Em6.assignKey(XOa,uor.Name)
end
Em6.paint()
return true
end
if ysh or uor==ljw.keys.autokey or uor==ljw.keys.menukey then return false end
local XsA=Em6.bound(uor)
if not XsA then return false end
if iRV(uor)then
urY("Shortcut",uor.Name.." is in use. Choose another key in Manual.")
return true
end
Em6.press(XsA,uor)
return true
end
function Em6.page(jKO)
Em6.capture,Em6.confirm=nil,nil
if jKO=="Manual"then Em6.paint()end
end
function Em6.visibility(xpN)
Em6.cancel()
if xpN then Em6.editing=false;Em6.paint()end
Em6.arrange()
end
E0m.manualStats(Em6)
if not Imo then return end
E0m.manualEffects(Em6)
E0m.stopManual=function()
Em6.stopEffects()
if Em6.warning then Em6.dismiss()end
end
E0m.flushManual=function()
Em6.flushStats()
Em6.flushPrefs()
end
E0m.manualOverlay(Em6)
E0m.manualPanel(Em6)
E0m.manualWarning(Em6)
xY3(ljw.input.InputEnded:Connect(function(WLN)
if WLN.UserInputType==Enum.UserInputType.Keyboard then Em6.release(WLN.KeyCode)
else Em6.endPointer(WLN)end
end))
local function qmd()Em6.cancel(true)end
xY3(ljw.input.WindowFocusReleased:Connect(qmd))
xY3(ljw.input.TextBoxFocused:Connect(function()Em6.cancel()end))
xY3(udE:GetPropertyChangedSignal("Character"):Connect(qmd))
local wQh={}
function Em6.guard(Qmw,yQT,...)
local zJb,ITo=pcall(yQT,...)
if zJb then wQh[Qmw]=nil
elseif not wQh[Qmw]then
wQh[Qmw]=true
warn("Vee manual "..Qmw,ITo)
urY("Manual",Qmw.." unavailable. Retrying.")
end
end
function Em6.start()
Em6.changed(false)
Em6.notice()
local hHU=os.clock()
local Log=false

local function riR()
if Log then return end
Log=true
task.spawn(function()
Em6.guard("Storage",Em6.flushStats)
if Imo then Em6.guard("Manual preferences",Em6.retryPrefs)end
Log=false
end)
end
E0m.spawn(function()
while Imo do
local siN=os.clock()
Em6.guard("Statistics",Em6.sample,siN)
Em6.guard("Effects",Em6.scanEffects)
Em6.guard("HUD",Em6.tickHUD)
if ljw.isOpen()and ljw.here()=="Manual"and Em6.category=="Statistics"then Em6.guard("Records",Em6.paint)end
if Em6.checkpoint or siN-hHU>=5 then
Em6.checkpoint=nil
hHU=siN
riR()
end
task.wait(0.2)
end
end)
end
return Em6
end



function E0m.manualCooldown(zOo,TcY)
local v3p=TcY and TcY:FindFirstChild("Abilities")
local EtB=v3p and v3p:FindFirstChild("Ability1")
local y7r=zOo.read(EtB,"CurrentCooldown")
if type(y7r)~="number"or not(y7r>=0 and y7r<86400)then y7r=nil end
return y7r
end
function E0m.manualOverlay(fQl)
local qNA,Ef5=fQl.ui,fQl.p
local M1h,sIk,vlp=qNA.rect,qNA.desk,qNA.input
local xQ3=Enum.TextXAlignment.Center
local yEw=M1h(qNA.gui,0,0,0,0)
yEw.Name="ManualDisplay"
yEw.Size=UDim2.fromScale(1,1)
yEw.ZIndex=3
yEw.Visible=false
local function PHL(VrZ,uBo,v0l,Pof,ts5,pVQ)
local uIh=qNA.label(VrZ,uBo,3,0,v0l-6,Pof,ts5,pVQ,nil,xQ3)
sIk.fitLabel(uIh,11)
return uIh
end
local function Vg8(nXf,Kaf,h4p,kiD,l9G,qVA,U5T)
local lFY=M1h(nXf,h4p,kiD,l9G,qVA,qNA.row,10,1,"TextButton")
local wEL=PHL(lFY,Kaf,l9G,qVA,16,qNA.cream)
lFY.Activated:Connect(U5T)
return lFY,wEL
end
local function dM2(See)
See.AnchorPoint=Vector2.new(0.5,0.5)
See.Position=UDim2.fromScale(0.5,0.5)
end
local VA8=M1h(yEw,0,6,304,48,qNA.shell,10,1)
local x71=qNA.new("UIScale",VA8,{Scale=1})
VA8.AnchorPoint=Vector2.new(0.5,0)
VA8.Position=UDim2.new(0.5,0,0,5)
VA8.ZIndex=6
local T1d={}
local Uss
local bHR={energy={0.03,0.29},ability={0.03,0.47},timer={0.97,0.1},chase={0.97,0.28},pins={0.97,0.46}}
local function NXE(f0n)
local SwU=yEw.AbsoluteSize
local UbZ=math.min(f0n.data.scale,math.max(0.1,(SwU.X-8)/f0n.width),math.max(0.1,(SwU.Y-62)/f0n.height))
local nCK,ega=f0n.width*UbZ,f0n.height*UbZ
local Rbi=58
return UbZ,math.max(0,SwU.X-nCK-8),math.max(0,SwU.Y-ega-4-Rbi),Rbi
end
local C0t,lTl={},false


local function RB1()
local UPT=yEw.AbsoluteSize
local kDZ=math.max(1,UPT.X-8)
local M3E=math.max(1,UPT.Y-62)
local oGZ,Ami={},{}
for bJo,Fob in ipairs(C0t)do
local SmS=Fob[5]
table.insert(SmS.touch and oGZ or Ami,SmS)
end
local IF1,mex,Qxt=0,1,1
for Duz=1,math.max(1,#oGZ)do
for Zo3=1,math.max(1,#Ami)do
local KAb=math.ceil(#oGZ/Duz)*52+math.ceil(#Ami/Zo3)*46
local owL=math.min(1,kDZ/math.max(#oGZ>0 and Duz*66 or 0,#Ami>0 and Zo3*158 or 0),M3E/KAb)
if owL>IF1 then IF1,mex,Qxt=owL,Duz,Zo3 end
end
end
local function i97(HHh,IPc,iiT,UVt,Ofe)
for b3n,RUn in ipairs(HHh)do
local Ptx=(b3n-1)%IPc
local bc2=math.min(#HHh-b3n+1+Ptx,IPc)
local oUX=(UPT.X-bc2*iiT*IF1)/2+(Ptx*iiT+2)*IF1
local Sdc=Ofe+(math.floor((b3n-1)/IPc)*UVt+2)*IF1
RUn.obj.Position=UDim2.fromOffset(oUX,Sdc)
RUn.scale.Scale=IF1
end
end
i97(Ami,Qxt,158,46,58)
i97(oGZ,mex,66,52,58+M3E-math.ceil(#oGZ/mex)*52*IF1)
end
local function t2o(NkE,Rdh,qNK,GxB)
for kMM,KTx in ipairs(C0t)do
if NkE<KTx[3]+3 and Rdh<KTx[4]+3 and NkE+qNK+3>KTx[1]and Rdh+GxB+3>KTx[2]then return false end
end
return true
end
local function ZGL(gGJ)
local uGi=fQl.editing and Uss==gGJ or(not fQl.editing and gGJ.touch and fQl.on(gGJ.id))
qNA.theme.set(gGJ.obj,"BackgroundColor3",uGi and qNA.mint or qNA.shell)
qNA.theme.set(gGJ.text,"TextColor3",uGi and qNA.ink or qNA.cream)
end
local function afY(XSZ,Oni)
local m8Y,nZI,sZB,H7X=NXE(XSZ)
XSZ.scale.Scale=m8Y
local JKX,u2U=4+nZI*XSZ.data.x,H7X+sZB*XSZ.data.y
if Oni then
local xrX,mck=m8Y*XSZ.width,m8Y*XSZ.height
if not lTl and not t2o(JKX,u2U,xrX,mck)then
local Rmk=math.huge
local Xv2,hhm=JKX,u2U


local ubR,usC={JKX,4,4+nZI},{u2U,H7X,H7X+sZB}
for CH8,SHB in ipairs(C0t)do
table.insert(ubR,SHB[1]-xrX-4)
table.insert(ubR,SHB[3]+4)
table.insert(usC,SHB[2]-mck-4)
table.insert(usC,SHB[4]+4)
end
for ErE,aF4 in ipairs(ubR)do
if aF4<4 or aF4>4+nZI or(aF4-Xv2)^2>=Rmk then continue end
for sNd,fra in ipairs(usC)do
if fra<H7X or fra>H7X+sZB then continue end
local IWw=(aF4-Xv2)^2+(fra-hhm)^2
if IWw<Rmk and t2o(aF4,fra,xrX,mck)then JKX,u2U,Rmk=aF4,fra,IWw end
end
end
if Rmk==math.huge then lTl=true end
end
table.insert(C0t,{JKX,u2U,JKX+xrX,u2U+mck,XSZ})
end
XSZ.obj.Position=UDim2.fromOffset(JKX,u2U)
ZGL(XSZ)
end
local function mzx(uSI)
if not Uss then urY("Layout","Tap a widget or button first.");return end
local MN8=Uss.data
local gNi=math.clamp(MN8.scale+uSI,Uss.touch and 1 or 0.8,1.6)
if math.abs(MN8.scale-gNi)<1e-6 then
if lTl and uSI<0 then urY("Minimum size","Select an on-screen button and tap Hide to free space.")end
return
end
MN8.scale=gNi
fQl.arrange()
fQl.dirty()
end
Vg8(VA8,"−",2,2,44,44,function()mzx(-0.1)end)
Vg8(VA8,"+",50,2,44,44,function()mzx(0.1)end)
Vg8(VA8,"Reset",98,2,72,44,function()
for Nz8,y5v in pairs(T1d)do
y5v.data.x,y5v.data.y,y5v.data.scale=y5v.x,y5v.y,1
end
fQl.arrange()
fQl.dirty()
end)
Vg8(VA8,"Hide",174,2,58,44,function()
if not Uss or not Uss.touch then
urY("Layout","Select a shortcut button to hide. Restore it in Shortcuts.")
return
end
if Ef5.wheelOnly and Uss.id=="wheel"then
urY("Wheel only","Turn off Wheel only in Shortcuts before hiding this button.")
return
end
local YjV=Ef5.links[Uss.id]
YjV.touch=false
Uss,fQl.drag=nil,nil
fQl.dirty()
fQl.arrange()
end)
Vg8(VA8,"Done",236,2,66,44,function()fQl.finishOverlay()end)
local function xJM(ZzD)return ZzD.UserInputType==Enum.UserInputType.Touch end
local function XaN(smq)return smq.UserInputType==Enum.UserInputType.MouseButton1 end
local function rNP(gKR,bCD)
return gKR==bCD or(XaN(bCD)and(gKR.UserInputType==Enum.UserInputType.MouseMovement or XaN(gKR)))
end
local function eJB(A7x,nCI,hNc,MNn)
local L5t=(nCI and"touch."or"hud.")..A7x
if T1d[L5t]then return T1d[L5t]end
local zde,cZL=nCI and 62 or 154,nCI and 48 or 42
local tDf=M1h(yEw,0,0,zde,cZL,qNA.shell,10,1,"TextButton")
tDf.Name=L5t
local Xv6=PHL(tDf,fQl.actions[A7x].short,zde,A7x=="energy"and 31 or cZL,15,qNA.cream)
local lle=Ef5.layout[L5t]or{x=hNc,y=MNn,scale=1}
if nCI then lle.scale=math.max(1,lle.scale)end
Ef5.layout[L5t]=lle
local J0o={obj=tDf,text=Xv6,id=A7x,key=L5t,data=lle,touch=nCI,width=zde,height=cZL,x=hNc,y=MNn,scale=qNA.new("UIScale",tDf,{Scale=1})}
T1d[L5t]=J0o
if A7x=="energy"and not nCI then
local O2H=M1h(tDf,9,31,zde-18,5,qNA.ink,3)
J0o.bar=M1h(O2H,0,0,0,5,qNA.mint,3)
end
tDf.InputBegan:Connect(function(Ut5)
if not(xJM(Ut5)or XaN(Ut5))or fQl.drag or fQl.wheel.Visible or qNA.blocked()then return end
if fQl.editing then
local Nxm=Uss
Uss=J0o
if Nxm then ZGL(Nxm)end
ZGL(J0o)
if lTl then return end
local xMe,zoi,XHU,mjF=NXE(J0o)
local CXN=tDf.Position
local ZRe=math.clamp((CXN.X.Offset-4)/math.max(1,zoi),0,1)
local Cxx=math.clamp((CXN.Y.Offset-mjF)/math.max(1,XHU),0,1)
fQl.drag={input=Ut5,origin=Ut5.Position,tile=J0o,x=ZRe,y=Cxx}
elseif nCI and not qNA.isOpen()then
fQl.press(A7x,XaN(Ut5)and"mouse"or Ut5)
end
end)
return J0o
end
xY3(vlp.InputChanged:Connect(function(bFS)
local L7Y=fQl.drag
if not L7Y or not rNP(bFS,L7Y.input)then return end


local SoT,p29=bFS.Position.X-L7Y.origin.X,bFS.Position.Y-L7Y.origin.Y
if not L7Y.moved and SoT*SoT+p29*p29<9 then return end
L7Y.moved=true
local tvQ,qHn,MGs=NXE(L7Y.tile)
local L5H=L7Y.tile.data
L5H.x=math.clamp(L7Y.x+SoT/math.max(1,qHn),0,1)
L5H.y=math.clamp(L7Y.y+p29/math.max(1,MGs),0,1)
afY(L7Y.tile)
fQl.dirty()
end))
function fQl.endPointer(Buq)
if fQl.drag and rNP(Buq,fQl.drag.input)then fQl.drag=nil;fQl.arrange()end
fQl.release(XaN(Buq)and"mouse"or Buq)
end
local yCT=M1h(yEw,0,0,0,0)
fQl.wheel=yCT
yCT.Name="QuickWheel"
yCT.Size=UDim2.fromScale(1,1)
yCT.ZIndex=8
yCT.Active=true
yCT.Visible=false


local PRR=M1h(yCT,0,0,0,0,qNA.ink)
PRR.Name="WheelBackdrop"
PRR.BackgroundTransparency=0.27

local function y2W(N2h,Rxy,zeQ,D1H,xe8,oqR,PWt,ABd,y89)
local P6P=M1h(N2h,Rxy,zeQ,D1H,xe8,oqR,0,ABd,y89)
local nuB=Instance.new("UICorner")
nuB.CornerRadius=UDim.new(0,PWt)
nuB.Parent=P6P
return P6P
end
local fEW=y2W(yCT,0,0,364,364,qNA.ink,182,2)
dM2(fEW)
fEW.ZIndex=2
local fhX=qNA.new("UIScale",fEW,{Scale=1})
local function tDU()
local zUI,cx5=qNA.selection:GetGuiInset()
PRR.Position=UDim2.fromOffset(-zUI.X,-zUI.Y)
PRR.Size=UDim2.new(1,zUI.X+cx5.X,1,zUI.Y+cx5.Y)
local JjX=yEw.AbsoluteSize
fhX.Scale=math.max(0.1,math.min(1,(JjX.X-12)/364,(JjX.Y-12)/364))
end
xY3(qNA.selection:GetPropertyChangedSignal("TopbarInset"):Connect(tDU))
xY3(yEw:GetPropertyChangedSignal("AbsoluteSize"):Connect(tDU))
y2W(fEW,4,4,356,356,qNA.mint,178)
y2W(fEW,7,7,350,350,qNA.shell,175)
y2W(fEW,14,14,336,336,qNA.card,168)
y2W(fEW,18,18,328,328,qNA.shell,164)
local X9k={qNA.mint,qNA.blue,qNA.lilac,qNA.pink,qNA.gold,qNA.peach}
local U4A={fov="eye",rear="eye",shoulder="offset-arrows",steady="sliders-horizontal",zoom="search",
aim="radar",reduce="moon",light="palette",fade="ghost",ability="zap",energy="battery-charging",
timer="radio",chase="heart",pins="radar",mark="gem",undo="minus",next="layers"}
local bg6={}
for wV3=1,6 do
local RSe=tostring(wV3)
local iM7=math.pi*(wV3-1)/3
local j1r,GHX=math.round(182+math.sin(iM7)*112),math.round(182-math.cos(iM7)*112)
local qPb=X9k[wV3]
local ECZ=iM7+math.pi/6
for Y3u=-1,1 do
local UA6=ECZ+Y3u*0.062
local ooq=Y3u==0 and 6 or 3
y2W(fEW,182+math.sin(UA6)*147-ooq/2,182-math.cos(UA6)*147-ooq/2,ooq,ooq,Y3u==0 and qPb or qNA.quiet,ooq/2)
end
y2W(fEW,j1r-54,GHX-42,108,92,qNA.ink,35)
local SVo=y2W(fEW,j1r-52,GHX-44,104,86,qPb,33,2,"TextButton")
SVo.Name="WheelSlot"..RSe
local Lgs=y2W(SVo,3,3,98,80,qNA.row,30)
local eVS,Aj0=qNA.icon(Lgs,"tv",35,9,28,qPb)
local hYn=qNA.label(Lgs,"",2,40,94,26,18,qNA.cream,qNA.display,xQ3)
sIk.fitLabel(hYn,12)
local wNz=y2W(Lgs,40,69,18,4,qPb,2)
qNA.click(SVo,function()
if not yCT.Visible then return end
yCT.Visible=false
fQl.press(Ef5.wheel[RSe])
end,true)
bg6[RSe]={face=Lgs,label=hYn,draw=Aj0,led=wNz,tone=qPb}
end
local wEc=y2W(fEW,134,134,96,96,qNA.ink,48,2,"TextButton")
y2W(wEc,4,4,88,88,qNA.mint,44)
y2W(wEc,7,7,82,82,qNA.ink,41)
qNA.icon(wEc,"tv",29,14,38,qNA.mint)
qNA.label(wEc,"Close",4,52,88,24,16,qNA.cream,qNA.display,xQ3)
qNA.click(wEc,function()yCT.Visible=false end,true)
function fQl.toggleWheel()
if yCT.Visible then yCT.Visible=false;return end
if qNA.isOpen()then qNA.menu(false)end
if qNA.isOpen()then return end
fQl.cancel()
tDU()
for zVI,MFi in pairs(bg6)do
local L3G=Ef5.wheel[zVI]
local fs9=fQl.on(L3G)
MFi.label.Text=fQl.actions[L3G].short
MFi.draw(U4A[L3G]or"tv")
MFi.led.Visible=fs9
qNA.theme.set(MFi.face,"BackgroundColor3",fs9 and qNA.ink or qNA.row)
qNA.theme.set(MFi.label,"TextColor3",fs9 and MFi.tone or qNA.cream)
end
yCT.Visible=true
end
function fQl.edit()
qNA.menu(false)
if qNA.isOpen()then return end
fQl.editing=true
Uss=nil
fQl.arrange()

end
function fQl.finishOverlay()
fQl.drag=nil
yCT.Visible=false
if fQl.editing then
fQl.editing=false
qNA.menu(true)
end
end
local WT5=M1h(yEw,0,0,0,0)
dM2(WT5)
WT5.Name="Crosshair"

WT5.ZIndex=5
WT5.Interactable=false
WT5.Active=false
local Mp0={M1h(WT5,0,0,0,0,qNA.mint,0),M1h(WT5,0,0,0,0,qNA.mint,0),M1h(WT5,0,0,0,0,qNA.mint,40)}
local Zt7=M1h(WT5,0,0,0,0,nil,40)
dM2(Zt7)
local dDY=qNA.new("UIStroke",Zt7,{Thickness=2,Color=qNA.mint})
for Nl3,Gxd in ipairs(Mp0)do dM2(Gxd)end
local MVG={"92E6B8","FFFFFF","FFD477","FF7089","9DDFF4"}

local function o3V()
local Mhm=Ef5.view
WT5.Visible=fQl.on("aim")
local Nof,XmK=qNA.selection:GetGuiInset()
WT5.Position=UDim2.new(0.5,(XmK.X-Nof.X)/2,0.5,(XmK.Y-Nof.Y)/2)
local lP7=Color3.fromHex(MVG[Mhm.tint])
for RR2,FUn in ipairs(Mp0)do
FUn.Visible=(RR2==3 and Mhm.shape==2)or(RR2~=3 and Mhm.shape==1)
qNA.theme.bindings[FUn]=nil
FUn.BackgroundColor3=lP7
FUn.Size=UDim2.fromOffset(RR2==2 and 2 or Mhm.size,RR2==1 and 2 or Mhm.size)
end
Zt7.Visible=Mhm.shape==3
Zt7.Size=UDim2.fromOffset(Mhm.size,Mhm.size)
qNA.theme.bindings[dDY]=nil
dDY.Color=lP7
end
xY3(qNA.selection:GetPropertyChangedSignal("TopbarInset"):Connect(o3V))
xY3(yCT:GetPropertyChangedSignal("Visible"):Connect(function()
if Imo and sIk.wheelAlerts then sIk.wheelAlerts(yCT.Visible)end
end))
local dBc={}
function fQl.clearPins()
for day,zuf in ipairs(dBc)do zuf.obj:Destroy()end
table.clear(dBc)
end
function fQl.removePin()
local Tg2=table.remove(dBc)
if Tg2 then Tg2.obj:Destroy()else urY("Waypoints","No markers on this floor.")end
end
function fQl.drop()
local GdN=BT4()
if not GdN or not fQl.floorActive then urY("Waypoints","Wait for an active floor.");return end
if#dBc>=6 then urY("Waypoints","Remove a marker first. Six per floor.");return end
local Cwv=M1h(yEw,0,0,98,26,qNA.ink,8)
Cwv.AnchorPoint=Vector2.new(0.5,1)
table.insert(dBc,{obj=Cwv,label=PHL(Cwv,"",98,26,14,qNA.mint),at=GdN.Position})
Ef5.view.pins=true
fQl.changed(true)
urY("Waypoints","Marked position "..#dBc)
end
local function CRf(w1Q,wBk,r3a,WWE,aOd,WdI,yT6)
local YTe,dYL=r3a.X/2+WT5.Position.X.Offset,r3a.Y/2+WT5.Position.Y.Offset
local ivB=Ef5.view.size/2+3
local u6p=math.clamp(wBk.X,49,math.max(49,r3a.X-49))
local JyR=math.clamp(wBk.Y,26,math.max(26,r3a.Y))
for GCE,RbM in ipairs({0,-102,102})do
local FaT=u6p+RbM
if FaT<49 or FaT>r3a.X-49 then continue end
for csN=0,18 do
local p0S=JyR+(csN%2==0 and-1 or 1)*math.ceil(csN/2)*28
if p0S<26 or p0S>r3a.Y or not t2o(FaT-49,p0S-26,98,26)then continue end
if WWE and FaT+49>WWE-4 and FaT-49<WWE+WdI+4
and p0S>aOd-4 and p0S-26<aOd+yT6+4 then continue end
if WT5.Visible and math.abs(FaT-YTe)<49+ivB and math.abs(p0S-13-dYL)<13+ivB then continue end
local w3W=true
for MlL=1,w1Q-1 do
local g5O=dBc[MlL].obj
local RzP=g5O.Position
if g5O.Visible and math.abs(RzP.X.Offset-FaT)<100 and math.abs(RzP.Y.Offset-p0S)<28 then w3W=false;break end
end
if w3W then return UDim2.fromOffset(FaT,p0S)end
end
end

return nil
end
local M33=0
local function vxf()
if not Imo or not yEw.Visible or#dBc==0 then return end
local tQa=os.clock()
if tQa<M33 then return end
M33=tQa+1/30
local kpg,pNE=workspace.CurrentCamera,BT4()


local WJL,ufS,veN,Ohv
if qNA.reopen.Visible then
local gSV=qNA.reopen.AbsolutePosition-yEw.AbsolutePosition
local mrl=qNA.reopen.AbsoluteSize
WJL,ufS,veN,Ohv=gSV.X,gSV.Y,mrl.X,mrl.Y
end
for Tno,I7O in ipairs(dBc)do
local gLc=false
if not fQl.editing and kpg and pNE and fQl.floorActive and fQl.on("pins")then
local vRo,pET=kpg:WorldToScreenPoint(I7O.at)
if pET then
local P8W=yEw.AbsoluteSize
local Qrm=CRf(Tno,vRo,P8W,WJL,ufS,veN,Ohv)
if not Qrm then I7O.obj.Visible=false;continue end
I7O.obj.Position=Qrm
local Sk6="P"..Tno.." · "..math.round((pNE.Position-I7O.at).Magnitude).." st"
if I7O.label.Text~=Sk6 then I7O.label.Text=Sk6 end
gLc=true
end
end
I7O.obj.Visible=gLc
end
end
xY3(SGO.RenderStepped:Connect(vxf))
function fQl.tickHUD()
if not yEw.Visible then return end
local Xj9=Z07()
local CJx=Xj9 and Xj9:FindFirstChild("Stats")
local nDc,vru=fQl.read(CJx,"CurrentStamina"),fQl.read(CJx,"Stamina")
local CNP=E0m.manualCooldown(fQl,Xj9)
local jCD="Waypoints"
if not fQl.editing then
local OT8=fQl.floorActive and BT4()
jCD=OT8 and"No markers"or"Pins   N/A"
if OT8 and fQl.on("pins")then
local bWl,h50=math.huge,nil
for ZYw,MxB in ipairs(dBc)do
local dCu=(OT8.Position-MxB.at).Magnitude
if dCu<bWl then bWl,h50=dCu,ZYw end
end
if h50 then jCD="Nearest P"..h50.." · "..math.round(bWl).." st"end
end
end
local pui={
pins=jCD,
timer=(fQl.partial and fQl.floorActive and"Partial   "or"Floor   ")..(fQl.floorActive and fQl.duration(fQl.elapsed)or"N/A"),
chase="Chase   "..(fQl.chaseKnown and(fQl.chasing and fQl.duration(fQl.chase)or"Idle")or"N/A"),
ability="Cooldown   "..(CNP and string.format("%.4g",CNP)or"N/A"),
energy="Stamina   N/A"
}
local WMs=0
if type(nDc)=="number"and type(vru)=="number"and nDc>=0 and nDc<1e9 and vru>0 and vru<1e9 then
pui.energy=string.format("Stamina  %g / %g",math.round(nDc*10)/10,math.round(vru*10)/10)
WMs=math.clamp(nDc/vru,0,1)
end
for Hst,HZG in pairs(pui)do
local Htj=T1d["hud."..Hst]
if Htj and Htj.obj.Visible then
if Htj.text.Text~=HZG then Htj.text.Text=HZG end
if Htj.bar and Htj.ratio~=WMs then Htj.ratio=WMs;Htj.bar.Size=UDim2.fromScale(WMs,1)end
end
end
end
function fQl.updateSwitch(GZx)

if bHR[GZx]then fQl.arrange();return end
if GZx=="aim"then o3V()end
local bBh=T1d["touch."..GZx]
if bBh then ZGL(bBh)end
end

local Rc5={}
local fEG=false



function fQl.alertCorner(mlC,wAj,UWE,hhX,nOe)
local Ozc=math.huge
local mmE,mOu,D95,THI
for HcJ,boB in ipairs({wAj,not wAj})do
for quy,Un3 in ipairs({UWE,not UWE})do
local geZ=boB and 12 or mlC.X-hhX-12
local uX6=fQl.editing or geZ<66
local oyD=uX6 and 66 or 12
local sns=math.max(1,mlC.Y-oyD-12)
local Fjn=math.min(nOe,sns)
local nBb=Un3 and oyD or mlC.Y-12-Fjn
local rkC=0
for dIz,tX0 in ipairs(C0t)do
local EDV=math.max(0,math.min(geZ+hhX,tX0[3])-math.max(geZ,tX0[1]))
rkC+=EDV*math.max(0,math.min(nBb+Fjn,tX0[4])-math.max(nBb,tX0[2]))
end
if rkC<Ozc then
Ozc,mmE,mOu=rkC,boB,Un3
D95=Un3 and oyD or 12
THI=D95+sns
end
end
end
return mmE,mOu,D95,THI
end
function fQl.arrange()
yEw.Visible=not qNA.isOpen()
VA8.Visible=fQl.editing==true
local h5i=yEw.AbsoluteSize.X
local zRW=qNA.reopen.Position.X.Offset+qNA.reopen.Size.X.Offset+5
local udv=math.clamp((h5i-zRW-4)/304,0.1,1)
x71.Scale=udv
VA8.Position=UDim2.fromOffset(math.max(h5i/2,zRW+152*udv),5)
tDU()
o3V()
for ULj,Uov in pairs(T1d)do Uov.shown=false end
local Aii={}
local u7x=yEw.AbsoluteSize
local omk={u7x.X,u7x.Y}
table.clear(C0t)
lTl=false
local function WED(Toe)
Toe.shown=true
Toe.obj.Interactable=fQl.editing==true or Toe.touch
Toe.obj.Active=Toe.obj.Interactable
Toe.obj.Selectable=false
table.insert(Aii,Toe)
table.insert(omk,Toe.key)
table.insert(omk,Toe.data.x)
table.insert(omk,Toe.data.y)
table.insert(omk,Toe.data.scale)
end
local ltl=0
for Qse,PsG in ipairs(fQl.order)do
if(Ef5.wheelOnly and PsG=="wheel")or(not Ef5.wheelOnly and Ef5.links[PsG].touch)then
WED(eJB(PsG,true,math.max(0,0.96-0.23*math.floor(ltl/4)),0.16+(ltl%4)*0.21))
ltl+=1
end
end
for Dls,lRy in ipairs({"energy","ability","timer","chase","pins"})do
local g0F=bHR[lRy]
if fQl.editing or fQl.on(lRy)then WED(eJB(lRy,false,g0F[1],g0F[2]))end
end
for ayl,VPJ in pairs(T1d)do
if VPJ.obj.Visible~=VPJ.shown then VPJ.obj.Visible=VPJ.shown end
end
local Nkl=table.concat(omk,"/")
local YLW
for urd,JY6 in ipairs(Rc5)do
if JY6.key==Nkl then YLW=JY6;break end
end
if YLW then
lTl=YLW.packed
for iEA,fDm in ipairs(Aii)do
local LwX=YLW[iEA][1]
local a7P=fDm.obj.Position
if a7P.X.Offset~=LwX.X.Offset or a7P.Y.Offset~=LwX.Y.Offset then fDm.obj.Position=LwX end
if fDm.scale.Scale~=YLW[iEA][2]then fDm.scale.Scale=YLW[iEA][2]end
ZGL(fDm)
end
else
for lHm,OuB in ipairs(Aii)do afY(OuB,true)end
if lTl then RB1()end
YLW={key=Nkl,packed=lTl}
for IY9,eiZ in ipairs(Aii)do YLW[IY9]={eiZ.obj.Position,eiZ.scale.Scale}end
if#Rc5>=8 then table.remove(Rc5,1)end
table.insert(Rc5,YLW)
end
if fQl.editing and lTl and not fEG then
urY("Layout packed","Drag paused. Shrink or hide tiles, or choose Wheel only in Shortcuts.")
elseif fQl.editing and not lTl and fEG then
urY("Layout","All tiles fit. Drag to move them.")
end
fEG=fQl.editing and lTl

table.clear(C0t)
for h0x,ZSB in ipairs(Aii)do
local HBj,qd6,rJy=ZSB.obj.Position.X.Offset,ZSB.obj.Position.Y.Offset,ZSB.scale.Scale
table.insert(C0t,{HBj,qd6,HBj+ZSB.width*rJy,qd6+ZSB.height*rJy,ZSB})
end
if sIk.layoutAlerts then sIk.layoutAlerts()end
fQl.guard("HUD",fQl.tickHUD)
end
xY3(yEw:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()fQl.drag=nil;fQl.arrange()end))
end

function E0m.manualPanel(yHt)
local MK5,idX=yHt.ui,yHt.p
local IJW,ssS=MK5.lists[1],MK5.lists[2]
local Bok=MK5.desk

local cWe,uPe={},{}
local F2N="Session"
local rNl,Tpv=1,1
local function SjM(vkP,QOs,gTX,qDN,MP8,era,s0Z)
local dyu=MK5.label(vkP,QOs,gTX,0,qDN,46,MP8,era,nil,s0Z)
Bok.fitLabel(dyu,11)
return dyu
end
local function w1B(Cvi)
table.insert(cWe,Cvi)
end
function yHt.paint()
for hxm,uuD in ipairs(cWe)do uuD()end
end
local function fTZ(R4F,lCU,IOb)
local B8u=MK5.slot(ssS,46,MK5.row,IOb and"TextButton"or"Frame")
B8u.Name="Manual_"..R4F
SjM(B8u,R4F,9,lCU and 155 or 265,16,MK5.cream)
if lCU then
local gQY=SjM(B8u,"",166,107,15,MK5.mint,Enum.TextXAlignment.Right)
w1B(function()
local Grk=lCU()
local bqd=type(Grk)=="boolean"and(Grk and"On"or"Off")or tostring(Grk)
if gQY.Text~=bqd then gQY.Text=bqd end
if type(Grk)=="boolean"then MK5.theme.set(gQY,"TextColor3",Grk and MK5.mint or MK5.quiet)end
end)
end
if IOb then MK5.click(B8u,IOb)end
return B8u
end
local function x68(ouv)
local LL8=MK5.slot(ssS,58,nil)
local nyo=MK5.label(LL8,ouv,7,0,268,58,14,MK5.quiet)
nyo.TextWrapped=true
Bok.fitLabel(nyo,12)
return nyo
end
local function Hl7(z24,Wdo,vdJ)
local j2b=MK5.slot(ssS,46,MK5.row)
SjM(j2b,z24,8,113,15,MK5.cream)
local ofp=SjM(j2b,"",168,70,15,MK5.mint,Enum.TextXAlignment.Center)
w1B(function()
local kmb=tostring(Wdo())
if ofp.Text~=kmb then ofp.Text=kmb end
end)
for XPD,fqj in ipairs({-1,1})do
local gMG=MK5.rect(j2b,fqj<0 and 123 or 239,1,44,44,MK5.ink,9,0,"TextButton")
gMG.Name=z24..(fqj<0 and"Less"or"More")
SjM(gMG,fqj<0 and"−"or"+",0,44,21,MK5.cream,Enum.TextXAlignment.Center)
MK5.click(gMG,function()vdJ(fqj);yHt.paint()end)
end
end
local function iKa(Hj5,Gov,nee,cDq)
local lCy=yHt.limits[Hj5]
Hl7(Gov,function()
local XXa=idX.view[Hj5]
return cDq and cDq[XXa]or tostring(XXa)..(nee or"")
end,function(Pqv)
local OmL=idX.view[Hj5]+lCy[3]*Pqv
if Hj5=="side"and OmL==0 then OmL=Pqv end
idX.view[Hj5]=math.clamp(OmL,lCy[1],lCy[2])
yHt.changed(true)
end)
end
local function Rus(qIR)
fTZ(yHt.actions[qIR].name,function()return yHt.on(qIR)end,function()yHt.press(qIR)end)
end
local function V4B(ASY,kHo)
fTZ(ASY,function()return yHt.confirm==ASY and"Confirm?"or"›"end,function()
if yHt.confirm==ASY then
yHt.confirm=nil
kHo()
else yHt.confirm=ASY end
yHt.paint()
end)
end
local HgB={}
function HgB.Camera()
Rus("fov")
iKa("angle","Field of view","°")
Rus("rear")
Rus("shoulder")
iKa("side","Offset"," st")
Rus("steady")
iKa("smooth","Smoothing"," / 5")
Rus("zoom")
iKa("zoomAngle","Zoom FOV","°")
x68("Negative offsets move left. Rear view overrides shoulder view. Zoom stays below the current FOV.")
end
function HgB.Visuals()
Rus("aim")
iKa("shape","Shape","",{"Plus","Dot","Ring"})
iKa("size","Size"," px")
iKa("tint","Color","",{"Mint","White","Gold","Pink","Blue"})
Rus("reduce")
x68("Reduces bloom, sun rays, depth of field and scene blur. Menu blur stays available.")
Rus("light")
iKa("brightness","Brightness","%")
iKa("contrast","Contrast","%")
iKa("saturation","Saturation","%")
Rus("fade")
iKa("opacity","Fade","%")
end
function HgB.HUD()
fTZ("Edit HUD & buttons",nil,yHt.edit)
x68("Drag a tile and use + or − to resize. Hide removes a shortcut button until restored in Shortcuts.")
for cfo,Pbm in ipairs({"energy","ability","timer","chase","pins"})do Rus(Pbm)end
fTZ("Mark current position",nil,yHt.drop)
fTZ("Remove last marker",nil,yHt.removePin)
fTZ("Clear markers",nil,yHt.clearPins)
x68("Cooldown shows the first slot’s value as reported. Zero alone does not guarantee availability.")
x68("Move or resize the nearest pin widget in Edit HUD. Your markers clear on the next floor.")
end
function HgB.Shortcuts()
local function EYF()return yHt.order[rNl]end
local function OV0()return idX.links[EYF()]end
Hl7("Shortcut",function()return rNl.." / "..#yHt.order end,function(eEG)
rNl=(rNl-1+eEG)%#yHt.order+1
yHt.capture=nil
end)
fTZ("Selected action",function()return yHt.actions[EYF()].name end)
fTZ("Assign key",function()return yHt.capture and"Press key"or yHt.keyName(OV0())or"None"end,function()
yHt.capture=not yHt.capture and EYF()or nil
yHt.paint()
end)
fTZ("Clear key",nil,function()
yHt.cancel()
yHt.assignKey(EYF(),nil)
yHt.paint()
end)
fTZ("Input mode",function()
if yHt.actions[EYF()].group=="Action"then return"Press"end
return OV0().hold and"Hold"or"Toggle"
end,function()
yHt.cancel()
if yHt.actions[EYF()].group~="Action"then OV0().hold=not OV0().hold;yHt.dirty();yHt.paint()end
end)
fTZ("Wheel only",function()return idX.wheelOnly end,function()
yHt.cancel()
idX.wheelOnly=not idX.wheelOnly
yHt.changed(true)
end)
x68("Wheel only hides individual buttons. Turn it off to restore their saved positions.")
fTZ("On-screen button",function()return OV0().touch end,function()
yHt.cancel()
OV0().touch=not OV0().touch
yHt.changed(true)
end)
fTZ("Edit HUD & buttons",nil,yHt.edit)
x68("Hold temporarily reverses a switch. Tap a name below to select its shortcut.")
for GXI,vdy in ipairs(yHt.order)do
fTZ(yHt.actions[vdy].name,function()return yHt.keyName(idX.links[vdy])or"›"end,function()
yHt.capture=nil
rNl=GXI
ssS.body.CanvasPosition=Vector2.zero
yHt.paint()
end)
end
end
function HgB.Wheel()
fTZ("Open quick wheel",nil,yHt.toggleWheel)
x68("Six slots run clockwise from the top. Tap to toggle. Repeats allowed. Bind the wheel in Shortcuts.")
for gCz=1,6 do
local qx6=tostring(gCz)
Hl7("Slot "..qx6,function()return yHt.actions[idX.wheel[qx6]].short end,function(QEh)
local DyH=table.find(yHt.order,idX.wheel[qx6])
idX.wheel[qx6]=yHt.order[(DyH-1+QEh)%(#yHt.order-1)+1]
yHt.dirty()
end)
end
end
function HgB.Presets()
x68("Saves camera, visual and HUD switches. Rear view and zoom are temporary. Layout and keys stay put.")
Hl7("Save slot",function()return Tpv end,function(IlZ)
yHt.confirm=nil
Tpv=(Tpv-1+IlZ)%4+1
end)
V4B("Save view",function()
idX.presets[tostring(Tpv)]=yHt.snapshot(idX.view)
idX.slot=Tpv
yHt.dirty()
urY("Manual","Saved preset "..Tpv)
end)
for LRp=1,4 do
fTZ("Load preset "..LRp,function()return idX.presets[tostring(LRp)]and(idX.slot==LRp and"Last used"or"Load")or"Empty"end,function()yHt.load(LRp)end)
end
fTZ("Next saved preset",nil,function()yHt.press("next")end)
end
function HgB.Statistics()
local aia=MK5.slot(ssS,48,nil)
for fbU,oXh in ipairs({"Session","Lifetime"})do
local ag8=MK5.rect(aia,(fbU-1)*143,1,139,46,MK5.row,9,0,"TextButton")
local Zqg=SjM(ag8,oXh,0,139,16,MK5.cream,Enum.TextXAlignment.Center)
w1B(function()
MK5.theme.set(ag8,"BackgroundColor3",F2N==oXh and MK5.mint or MK5.row)
MK5.theme.set(Zqg,"TextColor3",F2N==oXh and MK5.ink or MK5.cream)
end)
MK5.click(ag8,function()F2N=oXh;yHt.confirm=nil;yHt.paint()end)
end
fTZ("Storage",function()return yHt.statStorage end)
local LjL=x68("")
w1B(function()
local PG2="Both tabs persist across launches. Tap Reset twice to clear only this tab."
for Imh,UTi in pairs(yHt.unknown[F2N])do
if UTi then PG2="Incomplete history. + shows values since recovery. Reset clears only this tab.";break end
end
PG2=yHt.storageNotice()or PG2
if LjL.Text~=PG2 then LjL.Text=PG2 end
end)
for rRK,gnf in ipairs(yHt.metrics)do
local RxM=gnf[1]
fTZ(gnf[2],function()
local Tbr=yHt.stats[F2N][RxM]
local IXx=not yHt.statAvailable(RxM)
local ctw=yHt.unknown[F2N][RxM]
if Tbr==0 and(ctw or IXx or RxM=="fast")then return"N/A"end
return(ctw and"+"or"")..(gnf[3]and yHt.duration(Tbr)or tostring(Tbr))..(IXx and" *"or"")
end)
end
x68("* Live data unavailable. + Tracked since recovery. Clears count on the next floor.")
fTZ("Reset records",function()
if yHt.confirm==F2N then return"Clear "..F2N.."?"end
if yHt.resetPending[F2N]then return yHt.statStorage=="Memory only"and"Memory only"or"Not saved"end
return F2N
end,function()
if yHt.confirm==F2N then
yHt.confirm=nil
yHt.resetStats(F2N)
else yHt.confirm=F2N end
yHt.paint()
end)
end
local function H58(vKc)
yHt.confirm,yHt.capture=nil,nil
yHt.category=vKc
for Ani,xVw in pairs(uPe)do
MK5.theme.set(xVw[1],"BackgroundColor3",vKc==Ani and MK5.mint or MK5.row)
MK5.theme.set(xVw[2],"TextColor3",vKc==Ani and MK5.ink or MK5.cream)
end
Bok.releaseFeedback(ssS.body)
ssS.body:ClearAllChildren()
table.clear(cWe)
ssS.y=0
ssS.body.CanvasPosition=Vector2.zero
HgB[vKc]()
yHt.paint()
end
for rD7,jb4 in ipairs({"Camera","Visuals","HUD","Shortcuts","Wheel","Presets","Statistics"})do
local vQf=MK5.slot(IJW,46,MK5.row,"TextButton")
vQf.Name="Manual"..jb4
local uvv=SjM(vQf,jb4=="HUD"and"HUD & waypoints"or jb4,12,252,17,MK5.cream)
uPe[jb4]={vQf,uvv}
MK5.click(vQf,function()H58(jb4)end)
end
H58("Camera")
end

function E0m.smallView(YAF)
return YAF.X<720 or YAF.Y<456
end
function E0m.manualWarning(TvS)
local tcg=TvS.ui
local XYS,Z71=tcg.surface,tcg.desk
local function Btk()return E0m.smallView(XYS.AbsoluteSize)end
local function UYB()return Btk()and not TvS.p.skip end
function TvS.initialMode()
if UYB()then
Z71.resumeAdvanced=Z71.startSimple==false
return true
end
return Z71.startSimple~=false
end
local aaC=false
function TvS.notice()
local Sd1=XYS.AbsoluteSize
if not aaC and Sd1.X>0 and Sd1.Y>0 and UYB()then
aaC=true
urY("Small screen detected","The full Advanced menu may not fit on your screen.")
end
end
function TvS.resetWarnings()
TvS.p.skip=false
TvS.dirty()
urY("Interface","Small-screen warnings are on.")
end
local function t4I()
if not TvS.warning then return end
local Pco=XYS.AbsoluteSize
TvS.warning.scale.Scale=math.max(0.01,math.min(1,(Pco.X-12)/316,(Pco.Y-12)/268))
end
xY3(XYS:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
t4I()
if XYS.Visible then TvS.notice()end
end))
function TvS.dismiss()
local K2L=TvS.warning
if not K2L then return end
TvS.warning=nil
if Imo then
XYS.Interactable=true
Z71.refocus(K2L.layer,K2L.focus)
end
K2L.layer:Destroy()
end
function TvS.requestAdvanced()
if TvS.warning or not XYS.Interactable then return end
if not UYB()then tcg.openAdvanced();return end
TvS.cancel()
Z71.endGesture()
Z71.cancelDialogs()
local qDM=tcg.rect(tcg.gui,0,0,0,0,tcg.ink,0)
qDM.Name="SmallScreenWarning"
qDM.Active=true
qDM.Size=UDim2.fromScale(1,1)
qDM.ZIndex=30
qDM.BackgroundTransparency=0.22
local Guo=tcg.rect(qDM,0,0,316,268,tcg.shell,16,2)
Guo.AnchorPoint=Vector2.new(0.5,0.5)
Guo.Position=UDim2.fromScale(0.5,0.5)
local YBF=Enum.TextXAlignment.Center
local c0T={layer=qDM,scale=tcg.new("UIScale",Guo,{Scale=1})}
TvS.warning=c0T
local function F7K(QLR,hqp,LPI,ZWA,AT9,HqM,VnC,D7q)
local u2R=tcg.label(QLR,hqp,LPI,ZWA,AT9,HqM,VnC,D7q,nil,YBF)
Z71.fitLabel(u2R,12)
return u2R
end
F7K(Guo,"Open Advanced mode?",12,10,292,30,21,tcg.cream)
local ZNg=F7K(Guo,"Some controls may be hard to see or reach on this screen.",20,42,276,47,16,tcg.quiet)
ZNg.TextWrapped=true
for TpO,ime in ipairs({"Open","Open, do not show again.","Don't open"})do
local dI2=tcg.rect(Guo,16,96+(TpO-1)*54,284,46,TpO==1 and tcg.mint or tcg.row,10,0,"TextButton")
F7K(dI2,ime,6,0,272,46,16,TpO==1 and tcg.ink or tcg.cream)
if TpO==3 then c0T.focus=Z71.refocus(XYS,dI2)or tcg.fallback end
dI2.Activated:Connect(function()
if TvS.warning~=c0T or not Imo then return end
TvS.dismiss()
if TpO==2 then TvS.p.skip=true;TvS.dirty()end
if TpO~=3 then tcg.openAdvanced()end
end)
end
XYS.Interactable=false
t4I()
end
end

Rcv="menu"
local XIb
;(function()
local hLI=game:GetService("UserInputService")
local hEv=game:GetService("HttpService")
local Yx3=Color3.fromHex
local ymU,eR7,Euz,dfW=Yx3("081E1A"),Yx3("10332D"),Yx3("19423B"),Yx3("245249")
local Ib9,cOv,WmT=Yx3("FFF9E9"),Yx3("C4DFD6"),Yx3("92E6B8")
local JR1,tOR,xZ5,RDG,oiW=Yx3("FF9189"),Yx3("FFD477"),Yx3("9DDFF4"),Yx3("BCD1FF"),Yx3("FFA6B8")
local P3C,GzQ,Dje=Enum.Font.FredokaOne,Enum.Font.BuilderSansBold,Enum.Font.Code


local eZP={
fit=wNI(),text=wNI(),corners=wNI(),borders=wNI(),symbols=wNI(),virtual=wNI(),panels=wNI(),
index={},known={},sections={},controls={},favorites={},revert={},
}


function eZP.refocus(iem,P0s)
local ScW=eZP.selectionService
local vlh=ScW and ScW.SelectedObject
if not vlh or not(vlh==iem or vlh:IsDescendantOf(iem))then return end
ScW.SelectedObject=P0s
return vlh
end


function eZP.listFolder(e78)
local y3i,U7d=pcall(listfiles,e78)
if not y3i then return false end
if type(U7d)~="table"or getmetatable(U7d)~=nil then return false,nil,true end
local Hrr,zZr,k3t=0,0,false
for N1a,GKn in next,U7d do
if type(N1a)~="number"or N1a<1 or N1a%1~=0 then return false,nil,true end
if type(GKn)~="string"or GKn:find("%z")or not GKn:match("[^/\\]+$")then k3t=true end
Hrr+=1
zZr=math.max(zZr,N1a)
end
if Hrr~=zZr then return false,nil,true end

return true,U7d,k3t
end


function eZP.settingsFile(Hli,I66)
local byk=Hli..".bak"
local function Mob()
return not E0m.stop or LR4.DandyHubStop==E0m.stop
end
local function f4I(XKU)
if type(XKU)~="string"or#XKU>32768 then return nil end
local vtw,LOX=pcall(hEv.JSONDecode,hEv,XKU)
if not vtw or type(LOX)~="table"then return nil end
if(LOX.Version~=nil and LOX.Version~=1)or(LOX.version~=nil and LOX.version~=1)then
return nil,true
end
local V0v,G7J=I66(LOX)
if V0v then return LOX,nil,G7J end
return nil
end
local function wD9(fQc)
if type(isfile)=="function"then
local H9j,jLw=pcall(isfile,fQc)
if H9j and type(jLw)=="boolean"then return not jLw end
end
if type(listfiles)=="function"then
for PO8,sYP in ipairs({".",""})do
local QgZ,N1u,OOn=eZP.listFolder(sYP)
if OOn then return false end
if QgZ then
for Vhl,eYo in ipairs(N1u)do
local WYa=type(eYo)=="string"and eYo:match("([^/\\]+)$")
if WYa and WYa:lower()==fQc:lower()then return false end
end
return true
end
end
end
return false
end
local function bbN(cvK)
if type(readfile)~="function"then return nil,nil,true end
local EBG,vRz=pcall(readfile,cvK)
if not EBG or type(vRz)~="string"then return nil,nil,not wD9(cvK)end
if#vRz>32768 then return nil,nil,true end
local dXN,NnK,soI=f4I(vRz)
return dXN,vRz,NnK,soI
end
local Aiv,uMD,si8,ksp=bbN(Hli)
local YgL,QP9,K7s,X6R
if not Aiv or ksp then
local DwR,Ynz
DwR,YgL,QP9,Ynz=bbN(byk)


if not Aiv or(DwR and not Ynz)then Aiv=DwR;K7s=DwR~=nil;ksp=Ynz end
if si8 or QP9 then X6R="protected"
elseif ksp or(not Aiv and(uMD or YgL))then X6R="damaged"end
end
local function g0b(jtS,j71)
if not Mob()or not pcall(writefile,jtS,j71)then return false end
local pXf,ZfT=pcall(readfile,jtS)
return pXf and ZfT==j71 and Mob()
end
local function NEN(ohD)
if not Mob()or type(writefile)~="function"or type(readfile)~="function"then return false end
local S6M=hEv:JSONEncode(ohD)
if not f4I(S6M)then return false end
local BWU,fep,gkf,gMx=bbN(Hli)
if gMx then


local QZD,nDS,QaW=bbN(byk)
if QaW or QP9 or(nDS~=YgL and nDS~=fep)then return false end
if nDS and nDS~=fep then BWU=nil end
end
if gkf or fep~=uMD then return false end
if fep==S6M then return true end
if not BWU then


local Tii,BAB,p5f=bbN(byk)
if QP9 or p5f or BAB~=YgL then return false end
local rPx,JBw,R4Y=bbN(Hli)
if JBw~=fep or R4Y then return false end
end
if BWU then
local WWs,fWv,far=bbN(byk)
if far or(fWv~=fep and not g0b(byk,fep))then return false end

local xkd,xgA,b8e=bbN(Hli)
if b8e or xgA~=fep then return false end
end
if g0b(Hli,S6M)then uMD=S6M;return true end
if not Mob()then return false end


local GGE,mY5,NVu=bbN(Hli)
if GGE and mY5==S6M then uMD=S6M;return true end
if not GGE and not NVu then
if not BWU or not g0b(Hli,fep)then uMD=mY5 end
end
return false
end


local CtQ,Qk7=false,nil
return Aiv,function(cW7)
Qk7=cW7
if CtQ then return true,"queued"end
CtQ=true
E0m.writers=(E0m.writers or 0)+1
local OHH,Dlo
repeat
local pkl=Qk7
Qk7=nil
OHH,Dlo=pcall(NEN,pkl)
until not Qk7
CtQ=false
eZP.writerDone()
return OHH and Dlo
end,K7s,X6R
end



function eZP.writerDone()
E0m.writers-=1
if E0m.draining and E0m.writers==0 then
if LR4.DandyHubStop==E0m.stop then LR4.DandyHubStop=nil end
if E0m.owner then E0m.owner:Destroy()end
end
end
do
local ehU="VeesController_Desk.json"
local AFq={
Scale=100,X=0,Y=0,Density="Standard",Sidebar="Labels",Typeface="Builder",
Text=100,Motion="Full",Speed=100,Rounding="Soft",Outline="Fine",Shadow=25,
Transparency=0,Alerts="All",Position="Bottom right",Duration=4,Width=320,
Stack=3,Blur=0,Chime=0,Hints=true,Trivia=true,Route=true,Contrast=true,
}
local nfN={
Scale={75,160},X={-1000,1000},Y={-1000,1000},Speed={50,175},Text={90,120},
Transparency={0,35},Shadow={0,70},Duration={2,12},Width={260,420},Stack={1,4},Blur={0,16},Chime={0,100},
}
local Kf9={
Density={"Compact","Standard","Comfortable"},Sidebar={"Labels","Icons"},
Typeface={"Builder","Gotham","Source Sans"},Motion={"Full","Reduced","Off"},
Rounding={"Square","Soft","Round"},Outline={"None","Fine","Bold"},
Alerts={"All","Threats","Quiet"},Position={"Bottom right","Bottom left","Top right","Top left"},
}
eZP.defaults,eZP.options,eZP.limits=AFq,Kf9,nfN
eZP.steps={}
eZP.hintNames=wNI()
local function JAl(pOe,Imr,z4p)
local ZGH=table.clone(Imr and eZP.values or AFq)
local Kql=false
if type(pOe)~="table"then return ZGH,{}end
for beK,Ygl in pairs(AFq)do
local PDC=pOe[beK]
if PDC==nil then continue end
if type(PDC)~=type(Ygl)then Kql=true;continue end
local p6r=nfN[beK]
if p6r then
if PDC==PDC and math.abs(PDC)<math.huge then
ZGH[beK]=math.clamp(math.round(PDC),p6r[1],p6r[2])
if ZGH[beK]~=PDC then Kql=true end
else Kql=true end
elseif not Kf9[beK]or table.find(Kf9[beK],PDC)then ZGH[beK]=PDC
else Kql=true end
end
local OGx={}
local cb4=pOe.Favorites
if type(cb4)=="table"then
local q0s,VfH=true,0
for BRW,R6F in pairs(cb4)do
VfH+=1
if VfH>96 or type(BRW)~="number"or BRW<1 or BRW>96 or BRW%1~=0 then q0s=false;break end
if type(R6F)=="string"and#R6F<=48 and R6F:match("^[%w_]+$")and(z4p or#eZP.index==0 or eZP.known[R6F])then OGx[R6F]=true
else q0s=false end
end
for ZgZ=1,VfH do if cb4[ZgZ]==nil then q0s=false;break end end
if not q0s then
Kql=true
if Imr then OGx=table.clone(eZP.favorites)end
end
else
if Imr then OGx=table.clone(eZP.favorites)end
if cb4~=nil then Kql=true end
end
return ZGH,OGx,Kql
end
eZP.validatePreferences=JAl
function eZP.validSettings(jFT)
return type(jFT)=="table"and jFT.Version==1 and(jFT.version==nil or jFT.version==1)
and type(jFT.Scale)=="number"and math.abs(jFT.Scale)<math.huge
end
local f0O,fq4=eZP.settingsFile(ehU,function(wPE)
if not eZP.validSettings(wPE)then return false end


local G1t,wVu,m0H=JAl(wPE,false,true)
return true,m0H
end)
eZP.values,eZP.favorites=JAl(f0O,false,true)
function E0m.snapshotPreferences()
local BhI=table.clone(eZP.values)
BhI.Version,BhI.Favorites=1,{}
for tQu in pairs(eZP.favorites)do
if eZP.known[tQu]or#eZP.index==0 then table.insert(BhI.Favorites,tQu)end
end
table.sort(BhI.Favorites)
return BhI
end
local tGX,y5V,Gcx=false,nil,false
local function Zy7()
if not tGX then return end
tGX=false
local WGt=fq4(E0m.snapshotPreferences())
if WGt then Gcx=false end
if not WGt and Imo and not Gcx then
Gcx=true
urY("Interface","Changes apply to this session. Local saving is unavailable.")
end
end
function eZP.save()
tGX=true
eZP.queueSave()
end
function eZP.queueSave()
if y5V then return end
y5V=task.delay(0.35,function()
y5V=nil
if Imo then E0m.flushDesk()end
end)
end
function E0m.flushDesk()
if eZP.flushControls then eZP.flushControls()end
if eZP.manual then eZP.manual.flushPrefs()end
Zy7()
if eZP.savePalette then eZP.savePalette()end
end
function E0m.stopDesk(TLs)
if eZP.clearBlur then eZP.clearBlur()end
if y5V then pcall(task.cancel,y5V);y5V=nil end
if not TLs then E0m.flushDesk()end
if eZP.stopAlerts then eZP.stopAlerts()end
if eZP.stopMotion then eZP.stopMotion()end
end
function E0m.restorePreferences(EFC,UCw)
if not eZP.validSettings(EFC)then return false end
local kPI
eZP.values,eZP.favorites,kPI=JAl(EFC,UCw)
eZP.apply()
eZP.save()
return true,kPI
end
function E0m.resetPreferences()
eZP.values,eZP.favorites=JAl(nil)
eZP.apply()
eZP.save()
end
end

local TaT={caps=wNI(),bindings=wNI(),name="Studio",fixed=false}
do
TaT.roles={"Ink","Window","Cards","Rows","Text","Muted text","Accent","Coral","Gold","Blue","Lilac","Pink",
"Header","Subtitle","Farm panel","Halftone","Sparkles","Cue"}
TaT.order={"Studio","Original","Christmas","Halloween","Easter","Inverse","Midnight","Paper Scraps","Contrast","Signal","Custom"}
local sm1={
Studio="0A1821 122732 1A3541 254452 F5FAF7 BFD5DD 72E8C6 FFA591 FFDA83 90D7FF C4BCFF FFAECC 143040 9DDCCF C8F1E5 99D5C6 287365 173E3D",
Contrast="000000 080808 121212 1C1C1C FFFFFF E8E8E8 68FFDE FFAB98 FFE071 88DCFF D2BFFF FFAFDA 000000 FFF28A FFFDF3 D2CFBE 284336 101010",
Signal="081827 112437 1A344A 21415A FFFDF6 DBECFA 73D2FF FFA26C F7D659 AADFFF D3CAFF FFAFE1 123453 FFD387 FEEBC9 EBC87C 345577 163653",
Christmas="081E1A 10332D 19423B 245249 FFF9E9 C4DFD6 92E6B8 FF9189 FFD477 9DDFF4 BCD1FF FFA6B8 A32139 FFE1A2 C8EEDC 8BC9B0 347059 17483B",
Original="081E1A 10332D 19423B 245249 FFF9E9 C4DFD6 92E6B8 FF9189 FFD477 9DDFF4 BCD1FF FFA6B8 205749 C8EEDC C8EEDC 8BC9B0 347059 17483B",
Halloween="190F27 271738 39234D 513064 FFF3DC DEC8EE FFA448 FF866F FFE270 AAE88E C8ADFF FF98CC 582774 FFB968 FFD4A2 F1A35B 733754 441F42",
Easter="241E42 423560 544877 665889 FFF9FF EADDFB B3F6CA FFB3A0 FFF09E ADEAFF DBCAFF FFB4DB 734681 FFE5AD FBE1FC ECAED6 85598A 45345D",
Inverse="F7FFF9 E1F2EC D1E7E0 BBD9D0 102A24 305A50 12644E 9B293D 754B07 16547A 473B87 85254D ACDDCF 23473A 163E35 24574D 8CC5AF DAF3E8",
["Paper Scraps"]="332337 513541 694951 80575B FFF6DF F6DECA FFDE80 FF9C90 FFE9AE 95D9FF BCD2FF FFBADA 93403C FFEEAC FFF1CA EFC58A C26B5B 594052",
Midnight="070D21 101833 192547 273660 EFF7FF B8C6EE 70DBFF FF9991 F7DA82 8DBDFF B6A4FF FFABD8 323C80 BDE7FF B7D9FF 88B4EC 29477A 172A59",
}
TaT.presets={}
for ehl,SmB in pairs(sm1)do
TaT.presets[ehl]=SmB:split(" ")
end
local JED={}
for qYC,H6m in ipairs(TaT.presets.Christmas)do JED[H6m]=qYC end
local function vkx(AKa)
return type(AKa)=="string"and AKa:match("^%x%x%x%x%x%x$")
end
function TaT.validSnapshot(wRo)
if type(wRo)~="table"or not TaT.presets[wRo.name]then return false end
if(wRo.Version~=nil and wRo.Version~=1)or(wRo.version~=nil and wRo.version~=1)then return false end
if wRo.edited~=nil and type(wRo.edited)~="boolean"then return false end
if wRo.custom==nil then return not wRo.edited end
if wRo.base~=nil and not TaT.presets[wRo.base]then return false end
if type(wRo.custom)~="table"or#wRo.custom~=#TaT.roles then return false end
for WqE in pairs(wRo.custom)do
if type(WqE)~="number"or WqE<1 or WqE>#TaT.roles or WqE%1~=0 then return false end
end
for dZp=1,#TaT.roles do if not vkx(wRo.custom[dZp])then return false end end
return true
end
local function HA8(arX)
if not TaT.validSnapshot(arX)then return false end
if arX.custom~=nil then
local l6V={}
for PIF=1,#TaT.roles do l6V[PIF]=arX.custom[PIF]:upper()end
TaT.custom=l6V
TaT.base=TaT.presets[arX.base]and arX.base or arX.name
else

TaT.custom,TaT.base=nil,nil
end
TaT.name,TaT.edited=arX.name,arX.custom~=nil and arX.edited~=false
return true
end
function TaT.snapshot()
return{name=TaT.name,base=TaT.base,edited=TaT.edited==true,custom=TaT.custom and table.clone(TaT.custom)or nil}
end
local uti="VeesController_Theme.json"
local Nau,J9b=eZP.settingsFile(uti,TaT.validSnapshot)
HA8(Nau)
function TaT.save()
local W7i=J9b(TaT.snapshot())
if W7i then TaT.warned=false end
if not W7i and Imo and not TaT.warned then
TaT.warned=true
urY("Themes","Theme applied for this session only.")
end
return W7i
end
function TaT.colors()
return TaT.edited and TaT.custom or TaT.presets[TaT.name]
end
function TaT.rebuild()
local vaG={}
for Fkz,MDi in ipairs(TaT.colors())do vaG[Fkz]=Yx3(MDi)end
TaT.values=vaG
end
TaT.rebuild()


local sXj,KKJ=Yx3("FFFFFF"),Yx3("000000")
local zFM={}
local function jrR(EGd)
if zFM[EGd]then return zFM[EGd]end
local function w7c(YhF)
return YhF<=0.04045 and YhF/12.92 or((YhF+0.055)/1.055)^2.4
end
local Ue2=0.2126*w7c(EGd.R)+0.7152*w7c(EGd.G)+0.0722*w7c(EGd.B)+0.05
zFM[EGd]=Ue2
return Ue2
end
local function otH(zP6,Lye,TSV)
local AHa,bFY=jrR(zP6),jrR(Lye)
if math.max(AHa,bFY)>=math.min(AHa,bFY)*TSV then return zP6 end
return bFY>0.229 and KKJ or sXj
end
local function X3z(PIc)
local Ko3=PIc
while Ko3 and Ko3~=XIb do
if eZP.virtual[Ko3]or(Ko3.BackgroundTransparency and Ko3.BackgroundTransparency<0.9)then
local fht=TaT.bindings[Ko3]
local vHB=fht and fht.BackgroundColor3
return vHB and TaT.values[vHB]or Ko3.BackgroundColor3,vHB
end
Ko3=Ko3.Parent
end
return nil
end
function TaT.protect(XGH,mKm,Rpn)
if not eZP.values.Contrast then return Rpn end
local QMN=mKm=="TextColor3"or mKm=="PlaceholderColor3"
local bVU=eZP.symbols[XGH]
if not QMN and mKm~="ScrollBarImageColor3"and not bVU then return Rpn end
local Yrx=X3z(bVU or XGH)
if not Yrx then return Rpn end
if bVU and eZP.symbols[bVU]then
local spX=X3z(eZP.symbols[bVU])
if spX then Yrx=otH(Yrx,spX,3)end
end
return otH(Rpn,Yrx,QMN and 4.5 or 3)
end


local iSj,E5y=nil,wNI()
local function rjp(SKE,XRT,eFz)
for A5D,VdI in pairs(XRT)do if VdI==eFz then return true end end
if not eZP.values.Contrast then return false end
local qIY=eZP.symbols[SKE]
if not qIY and not XRT.TextColor3 and not XRT.PlaceholderColor3 and not XRT.ScrollBarImageColor3 then return false end
local nzV,VIx=X3z(qIY or SKE)
if VIx==eFz then return true end
if qIY and eZP.symbols[qIY]then
local BeG,iqh=X3z(eZP.symbols[qIY])
return iqh==eFz
end
return false
end
local function AoN(OLS)
if not OLS then iSj=nil;table.clear(E5y);return TaT.bindings end
if iSj~=OLS then
table.clear(E5y)
for uXL,f4C in pairs(TaT.bindings)do
if uXL.Parent and rjp(uXL,f4C,OLS)then E5y[uXL]=f4C end
end
iSj=OLS
end
return E5y
end
function TaT.bind(i1g,AcO,mzf)
if TaT.fixed then return mzf end
local iNL=JED[mzf:ToHex():upper()]
local LfK=TaT.bindings[i1g]
if iNL and not LfK then LfK={};TaT.bindings[i1g]=LfK end
if LfK and LfK[AcO]~=iNL then LfK[AcO]=iNL;iSj=nil end
return TaT.values[iNL]or mzf
end
function TaT.set(hip,xCM,zeV)
hip[xCM]=TaT.protect(hip,xCM,TaT.bind(hip,xCM,zeV))
end
function TaT.refresh(iyW,JS1)
for FA0,aUW in pairs(JS1)do
local jtw=TaT.protect(iyW,FA0,TaT.values[aUW])
if iyW[FA0]~=jtw then iyW[FA0]=jtw end
end
end
function TaT.apply(Gw3)
table.clear(zFM)
if Gw3 then TaT.values[Gw3]=Yx3(TaT.custom[Gw3])else TaT.rebuild()end
for adj,rgp in pairs(AoN(Gw3))do
if not adj.Parent or TaT.bindings[adj]~=rgp then continue end
if TaT.headerParts and TaT.headerParts[adj]then
adj.BackgroundColor3=TaT.values[13]
else
TaT.refresh(adj,rgp)
end
end
if not Gw3 and TaT.decorate then TaT.decorate()end
if not Gw3 then for feL in pairs(TaT.caps)do feL.Visible=TaT.name=="Christmas"end end
if TaT.redraw then TaT.redraw(Gw3)end
end
function TaT.choose(DuP)
if DuP=="Custom"then
if not TaT.custom then TaT.custom=table.clone(TaT.presets[TaT.name]);TaT.base=TaT.name end
TaT.name=TaT.base
TaT.edited=true
elseif TaT.presets[DuP]then
TaT.name,TaT.edited=DuP,false
else return end
TaT.apply()
end
function TaT.edit(qq4,IFU)
if not vkx(IFU)or not TaT.roles[qq4]then return false end
if not TaT.edited then TaT.custom=table.clone(TaT.presets[TaT.name]);TaT.base=TaT.name end
TaT.edited=true
TaT.custom[qq4]=IFU:upper()
TaT.apply(qq4)
return true
end
function TaT.load(G1W,OGa)
if HA8(G1W.vee_theme)then TaT.apply()
elseif vkx(G1W.vee_accent)then TaT.edit(7,G1W.vee_accent)
else return false end
if OGa then return true end
return TaT.save()
end
end

function eZP.type(yRB,y4z)
local P5e=eZP.values
yRB.Font=({Gotham=Enum.Font.GothamMedium,["Source Sans"]=Enum.Font.SourceSansSemibold})[P5e.Typeface]or GzQ
yRB.TextSize=math.round(y4z*P5e.Text/100)
local kt3=eZP.fit[yRB]
if kt3 then kt3.MaxTextSize=math.max(kt3.MinTextSize,yRB.TextSize)end
end
function eZP.fitLabel(rGw,Oru)
if eZP.fit[rGw]then return end
rGw.TextScaled=true
local sVD=Instance.new("UITextSizeConstraint")
sVD.MinTextSize,sVD.MaxTextSize,sVD.Parent=Oru or 11,rGw.TextSize,rGw
eZP.fit[rGw]=sVD
end
function eZP.stylePart(i3n,BPG,da0)
local NL9=eZP.values
if da0=="UICorner"then
i3n.CornerRadius=UDim.new(0,NL9.Rounding=="Square"and 2 or(NL9.Rounding=="Round"and BPG or math.min(9,BPG)))
else
i3n.Thickness=NL9.Outline=="Bold"and BPG or 1
i3n.Enabled=NL9.Outline~="None"
end
end
function eZP.observe(UBw,zco,sJC)
if TaT.fixed then return end
if zco=="TextLabel"and sJC.Font==GzQ then
eZP.text[UBw]=sJC.TextSize
if sJC.Size.X and sJC.Size.X.Offset>0 and(sJC.Text=="Paper Scraps"
or sJC.Text=="Advanced"or sJC.Text=="Simple"or sJC.Text=="Name"
or sJC.Text=="Ribbon Spool"or sJC.Text=="Shop after teammate buys"
or sJC.Text=="Speedy Shoes"or sJC.Text=="Tape supplies"or sJC.Text=="Machine avoid range"
or sJC.Text:find("Pickup ·",1,true)or sJC.Text:find("Community",1,true)
or sJC.Text:find("both +",1,true))then
eZP.fitLabel(UBw)
end
eZP.type(UBw,sJC.TextSize)
elseif zco=="UICorner"and sJC.CornerRadius.Offset>=6 and UBw.Parent.Size.X.Offset>=32 and UBw.Parent.Size.Y.Offset>=28 then
eZP.corners[UBw]=sJC.CornerRadius.Offset
eZP.stylePart(UBw,sJC.CornerRadius.Offset,zco)
elseif zco=="UIStroke"and UBw.Parent.Size.X.Offset>=32 and UBw.Parent.Size.Y.Offset>=28 then
eZP.borders[UBw]=sJC.Thickness
eZP.stylePart(UBw,sJC.Thickness,zco)
end
end
local function XVq(Fzi,zsk,S0g)
local oHG=Instance.new(Fzi)
for O0K,gaW in pairs(S0g)do
if typeof(gaW)=="Color3"then gaW=TaT.bind(oHG,O0K,gaW)end
oHG[O0K]=gaW
end
oHG.Parent=zsk
eZP.observe(oHG,Fzi,S0g)
if not TaT.fixed and S0g.TextColor3 then
oHG.TextColor3=TaT.protect(oHG,"TextColor3",oHG.TextColor3)
end
if not TaT.fixed and S0g.ScrollBarImageColor3 then
oHG.ScrollBarImageColor3=TaT.protect(oHG,"ScrollBarImageColor3",oHG.ScrollBarImageColor3)
end
return oHG
end
local function ERX(HOE,fLL,ONQ,pcW)
if fLL>0 then XVq("UICorner",HOE,{CornerRadius=UDim.new(0,fLL)})end
if ONQ and ONQ>0 then
XVq("UIStroke",HOE,{Color=pcW or ymU,Thickness=ONQ,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
return HOE
end
local function Hwb(jBu,XCv,rdN,DTS,R2Y,AB2,tmC,oec,joA)
local peu={Position=UDim2.fromOffset(XCv,rdN),Size=UDim2.fromOffset(DTS,R2Y),
BorderSizePixel=0,BackgroundTransparency=AB2 and 0 or 1,BackgroundColor3=AB2 or ymU}
if joA=="TextButton"then peu.Text="";peu.AutoButtonColor=false end
return ERX(XVq(joA or"Frame",jBu,peu),tmC or 0,oec)
end
local function onB(oW7,kj4,eym,ezF,Quz,pmb,Ezw,M9R,P3f,aF0)
return XVq("TextLabel",oW7,{Position=UDim2.fromOffset(eym,ezF),Size=UDim2.fromOffset(Quz,pmb),
BackgroundTransparency=1,Text=kj4,Font=P3f or GzQ,TextSize=Ezw,
TextColor3=M9R or Ib9,TextXAlignment=aF0 or Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BorderSizePixel=0})
end


local function gsi(mZf,glj,sPS,v97,Ihq,wdk,P9a)
local r2l=Hwb(mZf,sPS,v97,Ihq,Ihq)
if P9a then

eZP.virtual[r2l]=true
TaT.set(r2l,"BackgroundColor3",P9a)
end
local y5B,PaI=Ihq/24,wdk or Ib9
local oSG=math.max(1.5,2.2*y5B)
local function AuU(QGk,AJR)
if TaT.fixed or not QGk then return end
eZP.symbols[QGk]=P9a and r2l or mZf
QGk[AJR]=TaT.protect(QGk,AJR,QGk[AJR])
end
local function EaI(...)
local IDY,Nea=...
for lEM=3,select("#",...),2 do
local fZh,moV=select(lEM,...)
local Ge5,MKS=(fZh-IDY)*y5B,(moV-Nea)*y5B
local D7c=math.sqrt(Ge5*Ge5+MKS*MKS)+oSG*0.85
local ZAD=Hwb(r2l,((IDY+fZh)*y5B-D7c)/2,((Nea+moV)*y5B-oSG)/2,D7c,oSG,PaI,oSG/2)
AuU(ZAD,"BackgroundColor3")
ZAD.Rotation=math.deg(math.atan2(MKS,Ge5))
IDY,Nea=fZh,moV
end
end
local function PkD(NXD,uJ4,Dbi,gVP,cYk,CaF)
local Pjw=Hwb(r2l,NXD*y5B,uJ4*y5B,Dbi*y5B,gVP*y5B,CaF and PaI or nil)
ERX(Pjw,cYk*y5B,not CaF and oSG or nil,PaI)
if CaF then AuU(Pjw,"BackgroundColor3")
elseif Pjw.FindFirstChildOfClass then AuU(Pjw:FindFirstChildOfClass("UIStroke"),"Color")end
end
local function LVu(vKv,rqA,mva)PkD(vKv-mva,rqA-mva,2*mva,2*mva,mva,true)end
local function evv(qSi,jxd,FTR)
EaI(qSi-FTR,jxd,qSi+FTR,jxd)
EaI(qSi,jxd-FTR,qSi,jxd+FTR)
end
local function N1c(rKD)
if rKD=="tv"then
PkD(3,7,18,14,3)
EaI(8,3,12,7,16,3)
EaI(9,12,9,15)EaI(15,12,15,15)
elseif rKD=="offset-arrows"then
EaI(3,8,20,8)EaI(15,3,20,8,15,13)
EaI(21,16,4,16)EaI(9,11,4,16,9,21)
elseif rKD=="search"then
PkD(3,3,13,13,7)
EaI(14,14,21,21)
elseif rKD=="minus"then
EaI(4,12,20,12)
elseif rKD=="chevron-right"then
EaI(9,5,16,12,9,19)
elseif rKD=="sliders-horizontal"then
EaI(3,7,21,7)EaI(3,17,21,17)
LVu(8,7,3)LVu(16,17,3)
elseif rKD=="zap"then
EaI(14,2,4,14,11,14,10,22,20,10,13,10,14,2)
elseif rKD=="eye"then
EaI(2,12,6,7,12,5,18,7,22,12,18,17,12,19,6,17,2,12)
LVu(12,12,3)
elseif rKD=="gem"then
EaI(6,3,18,3,22,9,12,21,2,9,6,3)
EaI(2,9,22,9)EaI(10,3,8,9,12,21,16,9,14,3)
elseif rKD=="ghost"then
EaI(4,20,4,10,6,5,10,3,14,3,18,5,20,10,20,20,16,17,12,21,8,17,4,20)
LVu(9,10,1.5)LVu(15,10,1.5)
elseif rKD=="paint-roller"then
PkD(3,3,15,7,2)
EaI(18,6.5,21,6.5,21,12,11,14,11,16)
PkD(9,16,4,6,1)
elseif rKD=="settings"then
PkD(5,5,14,14,7)LVu(12,12,2.8)
for s3g=0,7 do
local x3a=s3g*math.pi/4
local Nn6,Bzt=math.cos(x3a),math.sin(x3a)
EaI(12+Nn6*7,12+Bzt*7,12+Nn6*9.5,12+Bzt*9.5)
end
elseif rKD=="snow"then
for YKq=0,5 do
local RHB=YKq*math.pi/3
local RdO,W4E=math.cos(RHB),math.sin(RHB)
EaI(12,12,12+10*RdO,12+10*W4E)
for uCq,vPL in ipairs({-1,1})do
EaI(12+6*RdO,12+6*W4E,12+8*RdO+vPL*2*W4E,12+8*W4E-vPL*2*RdO)
end
end
elseif rKD=="heart"then
EaI(12,21,3,12,3,7,6,4,9,4,12,7,15,4,18,4,21,7,21,12,12,21)
elseif rKD=="egg"then
EaI(12,2,8,4,5,10,5,16,8,20,12,21,16,20,19,16,19,10,16,4,12,2)
EaI(5,12,9,10,12,13,15,10,19,12)
elseif rKD=="moon"then
EaI(18,19,12,21,6,18,3,12,5,6,11,3,10,9,13,14,21,15,18,19)
evv(18,6,2.5)
elseif rKD=="sparkles"or rKD=="sparkle"then
EaI(10,4,12,10,18,12,12,14,10,20,8,14,2,12,8,10,10,4)
if rKD=="sparkles"then evv(19,5,2)end
elseif rKD=="play"then
EaI(6,4,20,12,6,20,6,4)
elseif rKD=="square"then
PkD(5,5,14,14,2,true)
elseif rKD=="list-checks"then
for Tv8,czP in ipairs({7,17})do EaI(3,czP,5,czP+2,9,czP-2)EaI(13,czP,21,czP)end
elseif rKD=="radio"then
LVu(12,12,3)
EaI(6,5,3,9,3,15,6,19)EaI(18,5,21,9,21,15,18,19)
elseif rKD=="layers"then
EaI(3,8,12,3,21,8,12,13,3,8)EaI(3,15,12,20,21,15)
elseif rKD=="cpu"then
PkD(5,5,14,14,2)PkD(9,9,6,6,1,true)
for rHx,DiP in ipairs({9,15})do EaI(DiP,3,DiP,5)EaI(DiP,19,DiP,21)EaI(3,DiP,5,DiP)EaI(19,DiP,21,DiP)end
elseif rKD=="battery-charging"then
PkD(2,6,17,12,2)EaI(22,10,22,14)
PkD(5,9,7,6,1,true)
elseif rKD=="shield"then
EaI(12,3,20,6,19,15,16,19,12,21,8,19,5,15,4,6,12,3)
EaI(9,12,11,14,15,10)
elseif rKD=="bell"then
EaI(4,17,6,13,6,9,8,5,12,4,16,5,18,9,18,13,20,17,4,17)
EaI(10,20,14,20)
elseif rKD=="palette"then
EaI(12,21,6,19,3,14,4,8,8,4,14,3,19,6,21,11,19,14,14,14,15,19,12,21)
LVu(8,12,1.5)LVu(11,8,1.5)LVu(16,9,1.5)
elseif rKD=="mic"then
PkD(9,3,6,11,3,true)
EaI(5,11,6,15,9,17,15,17,18,15,19,11)
EaI(12,17,12,21)EaI(9,21,15,21)
elseif rKD=="radar"then
PkD(3,3,18,18,9)EaI(12,12,18,6)LVu(12,12,2)LVu(8,9,1.4)
elseif rKD=="book-open"then
PkD(3,5,18,14,2)EaI(12,5,12,20)
elseif rKD=="keyboard"then
PkD(2,5,20,14,2)EaI(8,15,16,15)
for NxM=6,18,4 do LVu(NxM,10,1.3)end
elseif rKD=="save"then
EaI(4,4,16,4,20,8,20,20,4,20,4,4)
EaI(8,20,8,13,16,13,16,20)EaI(9,4,9,8,14,8,14,4)
end
end
local function XJ2(j27)
if r2l.Name==j27 then return end
r2l:ClearAllChildren()
r2l.Name=j27
N1c(j27)
end
XJ2(glj)
return r2l,XJ2
end
local e41=game:GetService("GuiService")
eZP.selectionService=e41
function eZP.reduced()
return e41.ReducedMotionEnabled or eZP.values.Motion~="Full"
end
local OQC=setmetatable({},{__mode="k"})
local function Jkr(QQ3,ivK,pFF,CSa,H5f,HzY)
for Y5a,FMY in pairs(pFF)do
if not HzY and typeof(FMY)=="Color3"then pFF[Y5a]=TaT.protect(QQ3,Y5a,TaT.bind(QQ3,Y5a,FMY))end
end
local q3i=OQC[QQ3]
if q3i then
OQC[QQ3]=nil
q3i.tween:Cancel()
end
if e41.ReducedMotionEnabled or eZP.values.Motion=="Off"or ivK==0 then
for P6Z,Ub2 in pairs(pFF)do QQ3[P6Z]=Ub2 end
if CSa then CSa()end
return
end
if eZP.values.Motion=="Reduced"then
for raW,gyR in pairs(pFF)do
if raW=="Position"or raW=="Size"or raW=="Value"or raW=="Rotation"or raW=="AnchorPoint"then
QQ3[raW]=gyR
pFF[raW]=nil
end
end
if not next(pFF)then
if CSa then CSa()end
return
end
ivK=math.min(ivK,0.09)
end
ivK*=100/eZP.values.Speed
local e2u=TweenInfo.new(ivK,Enum.EasingStyle.Cubic,H5f or Enum.EasingDirection.Out)
local sAa=MB3:Create(QQ3,e2u,pFF)
OQC[QQ3]={tween=sAa,goals=pFF,finished=CSa}
sAa.Completed:Once(function(st5)
if not OQC[QQ3]or OQC[QQ3].tween~=sAa then return end
OQC[QQ3]=nil
if TaT.bindings[QQ3]and QQ3.Parent then TaT.refresh(QQ3,TaT.bindings[QQ3])end
if Imo and CSa and st5==Enum.PlaybackState.Completed then CSa()end
end)
sAa:Play()
end



function eZP.stopMotion(ALh)
local dnT=ALh and table.clone(OQC)or OQC
for HHu,ksM in pairs(dnT)do
if OQC[HHu]~=ksM then continue end
OQC[HHu]=nil
ksM.tween:Cancel()
if ALh and Imo and HHu.Parent then
for T3A,zLt in pairs(ksM.goals)do HHu[T3A]=zLt end
if TaT.bindings[HHu]then TaT.refresh(HHu,TaT.bindings[HHu])end
if ksM.finished then ksM.finished()end
end
end
end


do
local Weu,ZYH={},0
local function sL5(YDi)
local jmQ=XVq("Frame",XIb,{Name="ButtonFeedback",BorderSizePixel=0,
Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2})
local O6F=XVq("UICorner",jmQ,{CornerRadius=UDim.new(0,0)})
local x3y={frame=jmQ,corner=O6F,stamp=0}
Weu[YDi]=x3y
return x3y
end


function eZP.releaseFeedback(iZm)
for T1U,fpJ in pairs(OQC)do
if T1U:IsDescendantOf(iZm)then
OQC[T1U]=nil
fpJ.tween:Cancel()
end
end
for jWq,Q8c in ipairs(Weu)do
local VBc=Q8c.frame
if VBc:IsDescendantOf(iZm)then
VBc.Visible=false
VBc.Parent=XIb
Q8c.down=false
end
end
end
function eZP.prepareFeedback()
for Nao=1,4 do sL5(Nao)end
end
function eZP.feedback(G8U,uSG,eZy)
local tg5,oKH,msa=nil,math.huge,1
for F0E,wBh in ipairs(Weu)do
if wBh.frame.Parent==G8U then tg5=wBh;break end
local gcD=not wBh.frame.Visible and 0 or wBh.stamp+(wBh.down and ZYH or 0)
if gcD<oKH then oKH,msa=gcD,F0E end
end
if not tg5 and not(uSG or eZy)then return end
local nmM=tg5 or Weu[msa]
if not nmM or not nmM.frame.Parent then nmM=sL5(msa)end
local JYU=nmM.frame
ZYH+=1
nmM.stamp,nmM.down=ZYH,uSG
if uSG or eZy then
if not tg5 then JYU.BackgroundTransparency=1 end
local s3B=G8U:FindFirstChildOfClass("UICorner")
nmM.corner.CornerRadius=s3B and s3B.CornerRadius or UDim.new(0,0)
JYU.BackgroundColor3=TaT.protect(G8U,"TextColor3",TaT.values[5])
JYU.Parent=G8U
JYU.Visible=true
Jkr(JYU,uSG and 0.06 or 0.12,{BackgroundTransparency=uSG and 0.8 or 0.91})
else
Jkr(JYU,0.12,{BackgroundTransparency=1},function()
if JYU.Parent==G8U then
JYU.Visible=false
JYU.Parent=XIb
end
end)
end
end
end
local function d6x(A1W,Ixn,jmm)
local lin=A1W.Position
A1W:GetPropertyChangedSignal("GuiState"):Connect(function()
local XbX=A1W.GuiState
local Ki3,CAo=XbX==Enum.GuiState.Press,XbX==Enum.GuiState.Hover
if eZP.hint and eZP.hintNames[A1W]then eZP.hint(A1W,CAo)end
eZP.feedback(A1W,Ki3,CAo)
if jmm then
local Dyh=not eZP.reduced()and(Ki3 and 2 or(CAo and-1 or 0))or 0
Jkr(A1W,0.09,{Position=lin+UDim2.fromOffset(0,Dyh)})
end
end)
A1W.Activated:Connect(function(...)
if eZP.beforeClick then eZP.beforeClick(A1W)end
Ixn(...)
end)
end

function TaT.glide(ZnL,egg,vgY,HJB)
Jkr(ZnL,egg,vgY,HJB,nil,true)
end
function TaT.symbol()
if TaT.edited then return"palette"end
return({Christmas="snow",Halloween="ghost",Easter="egg",Inverse="zap",
Midnight="moon",["Paper Scraps"]="heart"})[TaT.name]or"sparkles"
end
local function CDe(KO1,NC2,Xjg,zLx,qgE,sKY,Cxf)
local NWe,e51=zLx-NC2,qgE-Xjg
local ho1=math.sqrt(NWe*NWe+e51*e51)
local J71=Hwb(KO1,(NC2+zLx-ho1)/2,(Xjg+qgE-Cxf)/2,ho1,Cxf,sKY,Cxf/2)
J71.Rotation=math.deg(math.atan2(e51,NWe))
end


do
local function z6H()
local ZSH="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"
local Len,NYv=pcall(function()
return buffer.tostring(game:GetService("EncodingService"):Base64Decode(buffer.fromstring(ZSH)))
end)
if Len and#NYv==22270 then return NYv end
local hHK="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local wn5,IJB={},{}
for H12=1,64 do wn5[hHK:byte(H12)]=H12-1 end
for XmY=1,#ZSH,4 do
local gBZ,b0Q,Tv7,nEA=ZSH:byte(XmY,XmY+3)
local HKv=wn5[gBZ]*262144+wn5[b0Q]*4096+(wn5[Tv7]or 0)*64+(wn5[nEA]or 0)
IJB[#IJB+1]=string.char(math.floor(HKv/65536),math.floor(HKv/256)%256,HKv%256)
end
return table.concat(IJB):sub(1,22270)
end
local function SkK()
local jWM=type(getcustomasset)=="function"and getcustomasset or getsynasset
if type(jWM)~="function"then return end
local iKB="VeesController_Paper_01b503ce5c.png"
local xDo=z6H()
local Ps8,cVL=pcall(readfile,iKB)
if not Ps8 or cVL~=xDo then writefile(iKB,xDo)end
return jWM(iKB)
end
function TaT.loadPaper()
if TaT.paperRequested or not task then return end
TaT.paperRequested=true
task.defer(function()
local Ur6,VVW=pcall(SkK)
if Ur6 and Imo and type(VVW)=="string"and VVW~=""then
TaT.paperImage=VVW
TaT.decorate()
end
end)
end
end

function TaT.drawPaper(Pd4)
local zbA=Hwb(Pd4,0,0,155,126)
zbA.Name="PaperDrawing"
local h0S,XjX=Yx3("110D13"),Yx3("FFFFFF")
local QvQ,Slu,B8Q=Yx3("E64C87"),Yx3("FFE38D"),Yx3("FFE1AD")
local function vSo(wS5,m2e,ZcG,PvO,pvS,WYE)
return Hwb(wS5,m2e-PvO/2,ZcG-pvS/2,PvO,pvS,WYE,math.min(PvO,pvS)/2)
end
local function UEA(Xay,Vvz,rjw,ZIu)
for dWC,UIQ in ipairs({-1,1})do
local hSw=Vvz+UIQ*15
if ZIu then
CDe(Xay,hSw+UIQ*8,rjw-10,hSw+UIQ*10,rjw-15,h0S,1.5)
CDe(Xay,hSw+UIQ*10,rjw-7,hSw+UIQ*13,rjw-11,h0S,1.5)
Hwb(Xay,hSw-1,rjw-17,2,35,h0S,1).Rotation=-5
end
vSo(Xay,hSw,rjw,25,30,h0S)
vSo(Xay,hSw,rjw,22,27,XjX)
vSo(Xay,hSw-UIQ*1.4,rjw+0.7,18,23,h0S)
end
CDe(Xay,Vvz-2.5,rjw+21.5,Vvz-0.8,rjw+23,h0S,1.6)
Hwb(Xay,Vvz-1.6,rjw+22.1,3.2,1.75,h0S,0.8)
CDe(Xay,Vvz+0.8,rjw+23,Vvz+2.5,rjw+21.5,h0S,1.6)
end

local function xdW(md9,Goo,gLT,Zo9)
for iCb=1,2 do
for RRc,Yva in ipairs(Goo)do
local K8U=Goo[RRc%#Goo+1]
local Mu1,tpn=Yva[1],Yva[2]
local h7r,mqK=K8U[1]-Mu1,K8U[2]-tpn
local aqe=math.sqrt(h7r*h7r+mqK*mqK)
if iCb==1 then
local wbz=Yva[3]or Zo9
local KYk,AeF=Mu1+h7r/2-mqK*wbz/(2*aqe),tpn+mqK/2+h7r*wbz/(2*aqe)
Hwb(md9,KYk-aqe/2,AeF-wbz/2,aqe,wbz,gLT).Rotation=math.deg(math.atan2(mqK,h7r))
else
CDe(md9,Mu1-h7r/aqe*0.55,tpn-mqK/aqe*0.55,K8U[1]+h7r/aqe*0.55,K8U[2]+mqK/aqe*0.55,h0S,1.7)
end
end
end
end
local sDf=Hwb(zbA,5,10,84,76)
sDf.Name,sDf.Rotation="Scraps",-10
for ZaV,Y7s in ipairs({-1,1})do
local xy8=Hwb(sDf,0,0,84,76)
local JmU={{2,44,10},{1,25,12},{5,10,11},{10,2,8},{34,18,12},{12,49,8}}
if Y7s==1 then
local Sjp={}
for hwQ=#JmU,1,-1 do table.insert(Sjp,{84-JmU[hwQ][1],JmU[hwQ][2],JmU[(hwQ-2)%#JmU+1][3]})end
JmU=Sjp
end
Hwb(xy8,Y7s<0 and 6 or 59,13,19,23,QvQ,4)
xdW(xy8,JmU,QvQ,10)
CDe(xy8,42+Y7s*32,3,42+Y7s*22,19,h0S,1.6)
end
Hwb(sDf,16,25,52,42,Slu)
xdW(sDf,{{20,18},{62,18},{78,48},{64,73},{15,73},{5,47}},Slu,18)
UEA(sDf,42,44,true)
local WU9=Hwb(zbA,67,43,84,76)
WU9.Name,WU9.Rotation="Goob",10

for NHz=1.6,0,-1.6 do
local WBX=NHz>0 and h0S or B8Q
for eUv,xpb in ipairs({{42,69,37,10},{47,71,14,8},{34,71,11,7},
{10,49,17,8},{11,55,14,8},{74,50,17,8},{73,55,14,8}})do
vSo(WU9,xpb[1],xpb[2],xpb[3]+2*NHz,xpb[4]+2*NHz,WBX)
end
Hwb(WU9,12-NHz,10-NHz,60+2*NHz,55+2*NHz,WBX,6+NHz)
vSo(WU9,44,10,14+2*NHz,18+2*NHz,WBX)
end
vSo(WU9,41,21,13,14,h0S)
vSo(WU9,40,20,12,13,B8Q)
Hwb(WU9,34,13,14,8,B8Q)
CDe(WU9,46,18,50,15,h0S,1.5)
CDe(WU9,50,15,51,10,h0S,1.5)
CDe(WU9,46,18,47,22,h0S,1.5)
for ifc,s1V in ipairs({-1,1})do
local xFI=42+s1V*20
local guF=s1V<0 and Yx3("FF4338")or Yx3("583AFF")
vSo(WU9,xFI,52,10,8,Yx3("DCBA80"))
vSo(WU9,xFI-2,51,2,2,guF)
vSo(WU9,xFI+2,51,2,2,guF)
vSo(WU9,xFI,54,2,2,guF)
end
UEA(WU9,42,36,false)
return zbA
end
TaT.portraits={}
function TaT.decorate()
local EfW=TaT.fixed
TaT.fixed=true
local jOC=TaT.name=="Paper Scraps"
for raG,OlF in ipairs(TaT.portraits)do
OlF.tv.Visible=not jOC
OlF.paper.Visible=jOC
if jOC and not OlF.badge then
OlF.badge=TaT.drawPaper(OlF.paper)
end
if jOC and TaT.paperImage and not OlF.image then
local yx3=XVq("ImageLabel",OlF.paper,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
ScaleType=Enum.ScaleType.Fit,Image=TaT.paperImage})
OlF.image=yx3
local function Hz6()
OlF.badge.Visible=not yx3.IsLoaded
end
yx3:GetPropertyChangedSignal("IsLoaded"):Connect(Hz6)
Hz6()
end
end
TaT.fixed=EfW
if jOC then TaT.loadPaper()end
end
local function V9M(tp8,gq2,PkW)
TaT.fixed=true
local pRi=Hwb(tp8,gq2,PkW,155,126)
local smt=Hwb(pRi,0,0,155,126)
local RY7,mTe=Yx3("BDF47E"),Yx3("232C2A")

CDe(smt,50,40,40,25,ymU,4);CDe(smt,40,25,47,19,ymU,4);CDe(smt,47,19,31,7,ymU,4)
CDe(smt,62,40,70,7,ymU,4)
Hwb(smt,26,2,10,10,Ib9,5,2);Hwb(smt,65,2,10,10,Ib9,5,2)
local oMe=Hwb(smt,12,35,125,75,Yx3("7DAB56"),17,3)
oMe.Rotation=-5
Hwb(oMe,0,0,120,70,Yx3("C2E98D"),15,2)
Hwb(oMe,7,6,104,58,mTe,12,2)
local H3h=Hwb(oMe,21,24,19,17,RY7,6);H3h.Rotation=-6
local AZx=Hwb(oMe,69,22,19,16,RY7,6);AZx.Rotation=-9
CDe(oMe,19,18,42,21,RY7,3);CDe(oMe,67,17,88,13,RY7,3)
CDe(oMe,47,44,52,49,RY7,3);CDe(oMe,52,49,60,49,RY7,3);CDe(oMe,60,49,68,42,RY7,3)
for iL3=0,2 do CDe(oMe,12+iL3*4,43,10+iL3*4,48,Yx3("83AE72"),2)end
for q8v=0,2 do CDe(oMe,91+q8v*4,40,89+q8v*4,45,Yx3("83AE72"),2)end

local ydT=Hwb(oMe,66,-21,56,28)
ydT.Name="SantaHat"
ydT.Rotation=9
Hwb(ydT,5,0,41,26,Yx3("E83848"),13,2)
local veF=Hwb(ydT,32,3,27,14,Yx3("AB2037"),7,2)
veF.Rotation=34
Hwb(ydT,26,2,15,15,Yx3("E83848"),7)
CDe(ydT,11,13,15,7,Yx3("FF8982"),3)
Hwb(ydT,0,18,51,11,Ib9,6,2)
Hwb(ydT,49,10,15,15,Ib9,8,2)
local KyU=Hwb(smt,51,107,16,13,Yx3("E83848"),3,2);KyU.Rotation=20
local q2d=Hwb(smt,70,105,16,13,Yx3("E83848"),3,2);q2d.Rotation=-22
Hwb(smt,65,108,7,8,Yx3("FFD477"),2,1)
local function Qai(irz)
local tc5=irz=="startled"or irz=="hurt"
local Gxu=irz=="proud"
local kQE=tc5 and 24 or(Gxu and 7 or 17)
Jkr(H3h,0.13,{Size=UDim2.fromOffset(tc5 and 13 or 19,kQE),Position=UDim2.fromOffset(21,32-kQE/2)})
Jkr(AZx,0.13,{Size=UDim2.fromOffset(tc5 and 13 or 19,kQE-1),Position=UDim2.fromOffset(69,30-kQE/2)})
Jkr(oMe,0.16,{Rotation=tc5 and 3 or(Gxu and-10 or-5)})
end
TaT.fixed=false
TaT.caps[ydT]=true
ydT.Visible=TaT.name=="Christmas"
table.insert(TaT.portraits,{tv=smt,paper=Hwb(pRi,0,0,155,126)})
TaT.decorate()
return pRi,Qai
end

if not Imo then return end
XIb=XVq("ScreenGui",nil,{Name="VeesController",ResetOnSpawn=false,
DisplayOrder=65,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
E0m.gui=XIb
local Bvy=udE:FindFirstChild("PlayerGui")
while Imo and not Bvy do Bvy=udE:WaitForChild("PlayerGui",1)end
if not Imo then return end
XIb.Parent=Bvy
eZP.prepareFeedback()

xY3(XIb.Destroying:Connect(function()
if not Imo then return end
E0m.gui=nil
E0m.stop()
end))
local function sCn()
if not Imo or(XIb.Parent==Bvy and Bvy.Parent==udE)then return end


task.defer(function()
if Imo and(XIb.Parent~=Bvy or Bvy.Parent~=udE)then E0m.stop()end
end)
end
xY3(XIb:GetPropertyChangedSignal("Parent"):Connect(sCn))
xY3(Bvy:GetPropertyChangedSignal("Parent"):Connect(sCn))
local OVH=XVq("Frame",XIb,{Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
local Ud1=true
local cMv,D2l=664,581
local ZpU=Hwb(OVH,0,0,cMv,D2l,ymU,18)
ZpU.Name="WindowShadow"
local ZZC=Hwb(OVH,0,0,cMv,D2l,eR7,18,3)
ZZC.Name="Controller"
local XSF=XVq("UIScale",ZZC,{Scale=1})
local jBW=XVq("NumberValue",ZZC,{Name="OpenAmount",Value=1})
local xar=true
local q7Z=Vector2.zero
local iYx=XVq("NumberValue",ZZC,{Value=0})
local iMz,B4Z,KsU,GF3
local function pNK()
local geQ=OVH.AbsoluteSize
if geQ.X<1 or geQ.Y<1 then return end
local K1G=cMv+iYx.Value
ZZC.Size=UDim2.fromOffset(K1G,D2l)
if eZP.grip then eZP.grip.Position=UDim2.fromOffset(K1G-32,D2l-32)end
local dNQ=(eZP.tight or eZP.micro)and 4 or 16
local o97=math.min(eZP.values.Scale/100,(geQ.X-dNQ)/K1G,(geQ.Y-dNQ)/D2l)
local F7f=math.max(0.01,o97)
local K3L=jBW.Value
local HiX=math.min(F7f,48/K1G)
XSF.Scale=HiX+(F7f-HiX)*K3L
local LB3,aiD=math.max(0,(geQ.X-K1G*F7f)/2),math.max(0,(geQ.Y-D2l*F7f)/2)
local hnR,ID5=math.max(0,LB3-4),math.max(0,aiD-4)
eZP.limitX,eZP.limitY=hnR,ID5
if not eZP.dragging then
q7Z=Vector2.new(hnR*eZP.values.X/1000,ID5*eZP.values.Y/1000)
end
q7Z=Vector2.new(math.clamp(q7Z.X,-hnR,hnR),math.clamp(q7Z.Y,-ID5,ID5))
if GF3 then GF3(geQ.Y-aiD-q7Z.Y-D2l*F7f)end

local P5f,M1k=37-K1G*HiX/2,34-D2l*HiX/2
ZZC.Position=UDim2.fromOffset(P5f+(LB3+q7Z.X-P5f)*K3L,M1k+(aiD+q7Z.Y-M1k)*K3L)
ZpU.Visible=K3L>0 and eZP.values.Shadow>0
ZpU.BackgroundTransparency=1-K3L*eZP.values.Shadow/100
ZpU.Position=ZZC.Position+UDim2.fromOffset(0,math.round(4*K3L))
ZpU.Size=UDim2.fromOffset(K1G*XSF.Scale,D2l*XSF.Scale)
if eZP.alertGuard then eZP.layoutAlerts()end


if B4Z then

local dNT=geQ.Y-(J4c.TrueAFK and 122 or 80)
local inP=math.max(0.01,math.min(0.8,(geQ.X-78)/266,(dNT-8)/280))
local WJX=geQ.X-8-266*inP
local FGm=math.clamp(geQ.Y*0.45-140*inP,8,math.max(8,dNT-280*inP))
local Kvp,jYx=LB3+q7Z.X+cMv*F7f,aiD+q7Z.Y+(D2l-280)*F7f/2
B4Z.Scale=inP+(F7f-inP)*K3L
iMz.Position=UDim2.fromOffset(WJX+(Kvp-WJX)*K3L,FGm+(jYx-FGm)*K3L)
end
end
xY3(jBW.Changed:Connect(pNK))
xY3(iYx.Changed:Connect(pNK))
local ubH={}


do
local XuD,qLl,oDR
local obq=-math.huge
local function Xhc()
if XuD then XuD:Destroy();XuD=nil end
end
function eZP.refreshBlur()
local PFp=eZP.values.Blur
if not Imo or PFp==0 or not xar or J4c.TrueAFK then
if XuD then Xhc()end
return
end
if qLl or(XuD and XuD.Parent and XuD.Size==PFp)then return end
local hV2=pcall(function()
if XuD and not XuD.Parent then Xhc()end
if not XuD then
XuD=Instance.new("BlurEffect")
XuD.Name="VeeMenuBlur"
end
XuD.Size=PFp
XuD.Parent=game:GetService("Lighting")
end)
if not hV2 then
qLl=true
Xhc()
urY("Interface","Background blur is unavailable here.")
end
end
function eZP.chime(TO1)
local vW1=eZP.values.Chime
if not Imo or vW1==0 or oDR then return end
local srC=os.clock()
if not TO1 and srC-obq<1.25 then return end
obq=srC
local qQQ
local JCU=pcall(function()
qQQ=Instance.new("Sound")
qQQ.SoundId="rbxasset://sounds/volume_slider.ogg"
qQQ.Volume=vW1/100
game:GetService("SoundService"):PlayLocalSound(qQQ)
end)
if qQQ then qQQ:Destroy()end
if not JCU then
oDR=true
urY("Interface","Alert sounds are unavailable here.")
end
end
function eZP.refreshEffects(L3D)
if not L3D or L3D=="Blur"then qLl=nil;eZP.refreshBlur()end
if not L3D or L3D=="Chime"then oDR=nil end
end
eZP.clearBlur=Xhc
table.insert(ubH,eZP.refreshBlur)
end
local function hfr()
if eZP.manual then eZP.manual.reconcile()end
for Ddr,yIW in ipairs(ubH)do yIW()end
end
local AbX,Tq4
eZP.keyButtons={}
function eZP.cancelBinding()
if Tq4 then Tq4=nil;hfr()end
end


function eZP.onScreen(GaU)
local ySR,mca=GaU.AbsolutePosition,GaU.AbsoluteSize
local vXw=GaU
while vXw and vXw~=XIb do
if not vXw.Visible or not vXw.Interactable then return false end
if vXw:IsA("ScrollingFrame")then
local QZJ,BYf=vXw.AbsolutePosition,vXw.AbsoluteSize
if ySR.Y+mca.Y<=QZJ.Y or ySR.Y>=QZJ.Y+BYf.Y or ySR.X+mca.X<=QZJ.X or ySR.X>=QZJ.X+BYf.X then return false end
end
vXw=vXw.Parent
end
return vXw~=nil
end
function eZP.beforeClick(XTE)
if eZP.manual and eZP.manual.capture and XTE.Name~="Manual_Assign key"then
eZP.manual.capture=nil;eZP.manual.paint()
end
eZP.blurred=false
if AbX or eZP.dragging or eZP.resize then eZP.endGesture()end
if eZP.hint then eZP.hint(nil,false)end
if Tq4 and not eZP.keyButtons[XTE]then
Tq4=nil
hfr()
end
end
local function b7R()
pNK()
ZZC.Visible=xar
end
xY3(OVH:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if eZP.redraw then eZP.redraw()else pNK()end
end));pNK()
local oLC=Hwb(ZZC,0,0,cMv,71,Yx3("A32139"),17)
local eXs=Hwb(oLC,0,52,cMv,19,Yx3("A32139"))
TaT.headerParts={[oLC]=true,[eXs]=true}
local hC2=Hwb(oLC,0,69,cMv,3,ymU)

local LGn=Hwb(oLC,0,0,0,69)
LGn.Name="TitleDragArea"
LGn.Size=UDim2.new(1,-390,0,69)
LGn.Active=true
LGn.ZIndex=2
local t5n,gw9,CtP
LGn.InputBegan:Connect(function(YlP)
if eZP.gestureBusy()then return end
if YlP.UserInputType==Enum.UserInputType.MouseButton1 or YlP.UserInputType==Enum.UserInputType.Touch then
eZP.cancelBinding()
t5n,gw9,CtP=YlP,Vector2.new(YlP.Position.X,YlP.Position.Y),q7Z
eZP.dragging=true
end
end)

function eZP.endGesture()
AbX=nil
if eZP.dragging then
if eZP.limitX>0 then eZP.values.X=math.round(1000*q7Z.X/eZP.limitX)end
if eZP.limitY>0 then eZP.values.Y=math.round(1000*q7Z.Y/eZP.limitY)end
end
if eZP.dragging or eZP.resize then eZP.save()end
eZP.dragging,eZP.resize,t5n=false,nil,nil
end
function eZP.gestureBusy()
local M5p=t5n or(AbX and AbX.input)or(eZP.resize and eZP.resize.input)
if not M5p then return false end
if M5p.UserInputState==Enum.UserInputState.Cancel or M5p.UserInputState==Enum.UserInputState.End then
eZP.endGesture()
return false
end
return true
end
do
local wi3=Hwb(ZZC,0,0,32,32,nil,0,0,"TextButton")
eZP.grip=wi3
wi3.Name="ResizeWindow"
wi3.ZIndex=9
wi3.Selectable=false
CDe(wi3,16,28,28,16,cOv,2)
CDe(wi3,22,28,28,22,cOv,2)
wi3.InputBegan:Connect(function(Vxm)
if Vxm.UserInputType~=Enum.UserInputType.Touch and Vxm.UserInputType~=Enum.UserInputType.MouseButton1 then return end
if eZP.gestureBusy()then return end
eZP.cancelBinding()
eZP.resize={input=Vxm,x=Vxm.Position.X,y=Vxm.Position.Y,start=XSF.Scale}
end)
end
local wrK=Hwb(oLC,17,12,48,45,WmT,12,2)
gsi(wrK,"tv",9,7,30,ymU)
local wbM=onB(oLC,"Vee's Controller",78,6,375,37,31,Ib9,P3C)
local Cnl=onB(oLC,"DANDY’S WORLD",79,43,350,15,13,Yx3("FFE1A2"),Dje)
local Vkg=Hwb(oLC,635,19,101,32,ymU,14,0,"TextButton")
local jBq=Hwb(Vkg,8,11,9,9,tOR,5)
local LhV=onB(Vkg,"STANDBY",19,2,78,28,13,Ib9,GzQ,Enum.TextXAlignment.Center)
LhV.TextScaled=true
XVq("UITextSizeConstraint",LhV,{MinTextSize=9,MaxTextSize=13})
local ldU={FULL="Full Support",PARTIAL="Partial Support",["GUI ONLY"]="UI only",ERROR="Support Error"}
Vkg.Name="SupportBadge"
d6x(Vkg,function()
local kB7,EzI=E0m.supportStatus()
urY("Executor · "..ldU[kB7],EzI)
end)
local lLj=Hwb(oLC,790,17,38,36,JR1,10,2,"TextButton")
eZP.hintNames[lLj]="Minimize"
eZP.hintNames[Vkg]="Support details"
gsi(lLj,"minus",8,7,22,ymU)
local iid=Hwb(OVH,12,12,50,44,WmT,12,2,"TextButton")
gsi(iid,"tv",12,8,26,ymU)
local Oid=Hwb(iid,36,6,8,8,tOR,4,1)
iid.Visible=false
function eZP.cancelDialogs()
if eZP.closeModeMenu then eZP.closeModeMenu()end
if eZP.hint then eZP.hint(nil,false)end
if eZP.cancelSearch then eZP.cancelSearch()end
if E0m.cancelProfile then E0m.cancelProfile()end
end
local function qMe(WIr)
local Jhg=hLI:GetFocusedTextBox()
if Jhg and Jhg:IsDescendantOf(WIr)then Jhg:ReleaseFocus(false)end
end
local Stq
local function i4q(Izm)
if not OVH.Visible or not OVH.Interactable then return end
if type(Izm)~="boolean"then Izm=not xar end
if xar==Izm then return end
if not Izm then
if TaT.close then TaT.close(true)end
eZP.cancelDialogs()
end
xar=Izm
if eZP.manual then eZP.manual.visibility(Izm)end
eZP.refreshBlur()
if eZP.arrangeAlerts then eZP.arrangeAlerts()end
if TaT.motion then TaT.motion()end
if KsU then KsU()end
if not Izm then qMe(ZZC)end
eZP.endGesture()
AbX,Tq4=nil,nil
iid.Visible=not Izm
iid.ZIndex=2
ZZC.Visible=true
ZZC.Interactable=Izm
if Izm then
eZP.refocus(iid,eZP.menuReturn or lLj)
eZP.menuReturn=nil
else
eZP.menuReturn=eZP.refocus(ZZC,iid)
end
if Stq then Stq()end
Jkr(jBW,Izm and 0.27 or 0.21,{Value=Izm and 1 or 0},b7R,
Izm and Enum.EasingDirection.Out or Enum.EasingDirection.In)
if not Izm and eZP.savePalette then eZP.savePalette()end
end
d6x(lLj,function()i4q(false)end);d6x(iid,function()i4q(true)end)
LR4.DandyHubMenu=i4q

ZZC.ClipsDescendants=true
local pd3=XVq("ScrollingFrame",ZZC,{Name="Channels",Position=UDim2.fromOffset(0,73),
Size=UDim2.fromOffset(184,443),BackgroundTransparency=0,BackgroundColor3=ymU,BorderSizePixel=0,
Active=true,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,
ScrollBarThickness=4,ScrollBarImageColor3=cOv,ScrollBarImageTransparency=0.25,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,516)})
TaT.set(pd3,"BackgroundColor3",eR7)
local FPN=Hwb(ZZC,184,73,2,443,ymU)
FPN.Name="ChannelsEdge"
local aro=Hwb(ZZC,0,0,0,0)
local v9l,wcc,vrw={},{},{}
local Pk0={
{"Farm","tv",WmT},{"Tuning","sliders-horizontal",JR1},{"Assist","zap",tOR},
{"Visuals","eye",xZ5},{"Twisteds","ghost",RDG},{"Trinkets","gem",tOR},
{"Manual","keyboard",WmT},{"Find","search",xZ5},{"Interface","palette",WmT},{"Settings","settings",oiW},
}


do
local aZZ=Hwb(ZZC,0,0,171,31,ymU,7,1)
aZZ.Name="ControlHint"
aZZ.Visible,aZZ.ZIndex=false,22
local a0x=onB(aZZ,"",7,0,157,31,14,Ib9,GzQ,Enum.TextXAlignment.Center)
a0x.TextScaled=true
eZP.fit[a0x]=XVq("UITextSizeConstraint",a0x,{MinTextSize=11,MaxTextSize=15})
local RF0
function eZP.hint(L4g,ZmZ)
if not ZmZ then
if not L4g or L4g==RF0 then aZZ.Visible=false;RF0=nil end
return
end
local c7s=eZP.hintNames[L4g]
if TaT.editorOpen and eZP.editor and not L4g:IsDescendantOf(eZP.editor.layer)then return end
if not c7s or not eZP.values.Hints or not xar or not OVH.Interactable then return end
if L4g.Parent==pd3 and(not eZP.compact or Ud1 or TaT.editorOpen)then return end
local sKW=L4g
while sKW and sKW~=ZZC do
if not sKW.Visible or not sKW.Interactable then return end
sKW=sKW.Parent
end
if not sKW then return end
local zh3=math.max(0.01,XSF.Scale)
local j3q=(L4g.AbsolutePosition-ZZC.AbsolutePosition)
local vEV=L4g.AbsoluteSize
local lRT,Rw4=j3q.X/zh3,j3q.Y/zh3
if L4g.Parent==pd3 then
lRT,Rw4=lRT+vEV.X/zh3+5,Rw4+(vEV.Y/zh3-31)*0.5
else
lRT=lRT+vEV.X/(zh3*2)-85
Rw4=Rw4>=42 and Rw4-36 or Rw4+vEV.Y/zh3+5
end
RF0=L4g
a0x.Text=c7s
aZZ.Position=UDim2.fromOffset(math.clamp(lRT,4,cMv-175),math.clamp(Rw4,4,D2l-35))
aZZ.Visible=true
end
xY3(e41:GetPropertyChangedSignal("SelectedObject"):Connect(function()
eZP.hint(nil,false)
local CE0=e41.SelectedObject
if CE0 and eZP.hintNames[CE0]then eZP.hint(CE0,true)end
end))
end
local rRU
function eZP.location()
local YK1="DANDY’S WORLD"
if eZP.modeCaption then

local CA8=eZP.micro and not Ud1 and rRU and("· "..rRU)or"Advanced"
if eZP.modeCaption.Text~=CA8 then eZP.modeCaption.Text=CA8 end
end
if not Ud1 and rRU and not TaT.editorOpen then
if eZP.compact then
YK1=eZP.tight and rRU:upper()or YK1.." / "..rRU:upper()
elseif Cnl.Size.X.Offset>=250 then
YK1..="  /  BROADCAST DESK"
end
end
Cnl.Text=YK1
end
local function YJX(HKq)
if rRU==HKq then return end
if eZP.destination then eZP.destination.Visible=false end
local H1q=rRU
if H1q then
qMe(v9l[H1q])
eZP.cancelDialogs()
end
AbX=nil
if Tq4 then Tq4=nil;hfr()end
rRU=HKq
if eZP.manual then eZP.manual.page(HKq)end
if not Ud1 then
eZP.lastPage=HKq
if H1q then eZP.saveControls()end
end
eZP.location()
if TaT.motion then TaT.motion()end
if HKq=="Find"and eZP.enterSearch then eZP.enterSearch()end
if eZP.revealTab then eZP.revealTab()end
if KsU then KsU()end
local Vzs=UDim2.fromOffset(13,83)
local uJP=H1q and vrw[HKq].index<vrw[H1q].index and-1 or 1
for e5z,UvF in pairs(wcc)do
local ILM=e5z==HKq
if H1q and e5z~=H1q and not ILM then
if UvF.Visible then UvF.Visible=false end
continue
end
local oSZ=vrw[e5z]
oSZ.mark.Visible=ILM
TaT.set(oSZ.button,"BackgroundColor3",ILM and oSZ.color or Euz)
TaT.set(oSZ.title,"TextColor3",ILM and ymU or Ib9)
if ILM then TaT.set(oSZ.mark,"BackgroundColor3",ymU)end
oSZ.active.Visible=ILM
oSZ.idle.Visible=not ILM
UvF.Interactable=ILM
if ILM then
if not UvF.Visible and H1q then
UvF.Position=Vzs+UDim2.fromOffset(uJP*18,0)
UvF.GroupTransparency=1
end
UvF.ZIndex=2
UvF.Visible=true
Jkr(UvF,H1q and 0.19 or 0,{Position=Vzs,GroupTransparency=0})
elseif H1q==e5z then
UvF.ZIndex=1
Jkr(UvF,0.13,{Position=Vzs+UDim2.fromOffset(-uJP*12,0),GroupTransparency=1},function()
if rRU~=e5z then UvF.Visible=false end
end)
else
UvF.Visible=false
end
end
end
local H5q={[4]=true,[7]=true}
local function Oct(VIE)
local KTo=0
if VIE>=4 then KTo+=14 end
if VIE>=7 then KTo+=14 end
return 12+(VIE-1)*44+KTo
end
local XJZ={}
for gxc,EHH in ipairs(Pk0)do
local DMm,bnJ,TN5=EHH[1],EHH[2],EHH[3]
local xzy=Oct(gxc)
if H5q[gxc]then
local uBV=Hwb(pd3,18,xzy-11,148,2,dfW,1)
uBV.Name="SidebarSplit"..gxc
XJZ[#XJZ+1]={bar=uBV,index=gxc}
end
local L2X=Hwb(pd3,14,xzy,154,38,Euz,9,0,"TextButton")
L2X.Name=DMm
local lxx=Hwb(L2X,10,9,20,20)
eZP.hintNames[L2X]=DMm
local k1f=gsi(lxx,bnJ,0,0,20,TN5,Euz)
local ONV=gsi(lxx,bnJ,0,0,20,ymU,TN5)
local c9b=onB(L2X,DMm,39,0,101,38,16,Ib9,GzQ)
local RV6=Hwb(L2X,143,10,3,18,ymU,2)
eZP.symbols[RV6]=L2X
vrw[DMm]={button=L2X,title=c9b,index=gxc,mark=RV6,icon=lxx,idle=k1f,active=ONV,color=TN5}

local vuN=Hwb(aro,13,83,638,489,nil,0,0,"CanvasGroup")
vuN.Name,vuN.Visible=DMm.."Channel",false
wcc[DMm]=vuN
v9l[DMm]=Hwb(vuN,4,4,630,415)
d6x(L2X,function()YJX(DMm)end)
end
local QhT=onB(pd3,"[K] Hide menu",14,Oct(#Pk0)+46,154,24,12,cOv,Dje,Enum.TextXAlignment.Center)
QhT.BackgroundTransparency=0
TaT.set(QhT,"BackgroundColor3",eR7)
TaT.set(QhT,"TextColor3",cOv)


function eZP.revealTab()
if not rRU or Ud1 then return end
local RY9=vrw[rRU].button.Position.Y.Offset
local t1W=pd3.CanvasPosition.Y
local zsE=pd3.Size.Y.Offset
if RY9<t1W+4 or RY9+41>t1W+zsE then
pd3.CanvasPosition=Vector2.new(0,math.max(0,RY9-math.floor(zsE/2)))
end
end
local function v1D(yRo,k1y,Q6Y,p4o,Llw,xsY,zDQ,fnf)
local jE3=Hwb(yRo,k1y,Q6Y,p4o,Llw,Euz,13,2)
gsi(jE3,zDQ,14,12,20,fnf);onB(jE3,xsY,42,6,p4o-55,32,21,Ib9,P3C)
Hwb(jE3,12,43,p4o-24,2,ymU)
local umJ=XVq("ScrollingFrame",jE3,{Position=UDim2.fromOffset(9,52),Size=UDim2.fromOffset(p4o-18,Llw-60),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=cOv,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0)})
local Fxy={body=umJ,w=p4o-25,y=0,box=jE3,baseHeight=Llw,title=xsY}
Fxy.slots={}
for WJT,C6p in pairs(v9l)do
if yRo==C6p then Fxy.page=WJT end
end
Fxy.page=Fxy.page or"Farm"
Fxy.dense=Fxy.page~="Manual"and Fxy.page~="Twisteds"and Fxy.page~="Find"and Fxy.page~="Interface"and xsY~="Profiles"
eZP.panels[jE3]=Fxy
return Fxy
end
local function ivZ(dEF,VNc,QtJ,dwq)
local OQF=Hwb(dEF.body,1,dEF.y+1,dEF.w-1,VNc,QtJ,7,0,dwq)
if dEF.dense then table.insert(dEF.slots,OQF)end
dEF.y+=VNc+(dEF.gap or 6);dEF.body.CanvasSize=UDim2.fromOffset(0,dEF.y)
return OQF
end
eZP.help={
Items="Collect selected pickups during a run. Item detour limits extra travel.",
UseItems="Use eligible inventory items automatically while farming.",
Presents="Deliver presents on seasonal floors that support deliveries.",
OpenPresents="Open available presents during seasonal runs.",
UseAbility="Allow the farm to use your Toon's active ability.",
TrueAFK="Turn off 3D rendering while farming to reduce power use.",
Yield="Leave nearby machines for teammates who extract faster.",
Handoff="Allow the farm to pass a chase to a teammate acting as a distractor.",
ThinkDepth="1 = live/fastest. 2 = velocity lookahead. 3 = human-like prediction + distractor handoff. 4 = deepest forecast.",
ThinkBudgetMs="Time slice per frame (ms) spent searching paths and predicting Twisteds. Lower reduces lag.",
Glisten="Keep calm Glisten company when his meter rises.",
Shop="Wait for a teammate to buy before shopping.",
CardVote="Vote automatically when the card selection opens.",
PreferFreshLegs="Give Fresh Legs priority when automatic voting is on.",
SprintBoost="Use the same stamina setting as the shortcut in Simple.",
ManualNoclip="Manual movement only. Solo Auto has a separate setting.",
AutoBox="Only applies to Bobette's box ability.",
SoloAuto="Choose the solo movement routine when farming alone.",
Noclip="Applies to Solo Auto only. Manual movement is separate.",
AutoSkillCheck="Handle machine skill checks even when farming is paused.",
AutoTreadmill="Handle treadmill inputs with or without the farm running.",
AutoBarnaby="Handle Barnaby prompts even when the farm is paused.",
CloseAds="Dismiss Vee's pop-ups while playing.",
MonsterAlerts="Show floor introductions and warnings. Check notification filters too.",
Fullbright="Brighten the scene and clear fog. Turn off to restore lighting.",
ESP="Master switch for overlays. Your category choices are retained.",
EspMonsters="Mark Twisteds on the current floor while ESP is on.",
EspVision="Show estimated ranges. Labs and Waxwell buffs may differ.",
EspGens="Mark unfinished machines while ESP is on.",
EspItems="Show eligible floor items while ESP is on.",
EspTapeSupplies="Show tape supplies while ESP is on.",
EspChristmas="Show Christmas pickups during the event while ESP is on.",
EspToons="Mark other active Toons while ESP is on.",
EspLabels="Add names and distances to enabled overlay categories.",
RecordDiagnostics="Keep local diagnostic information for troubleshooting.",
}
function eZP.register(giu,yWj,FsP,aAG,anc,YnW,fKs)
local Vn9=YnW and YnW.title or giu.title
local RU9={key=aAG,title=FsP,page=giu.page,row=yWj,list=giu,section=Vn9,pref=YnW}
RU9.help=anc or eZP.help[aAG]or("Open "..giu.page.." to adjust this setting.")
RU9.match=(FsP.." "..aAG.." "..giu.page.." "..Vn9):lower()
RU9.compact=RU9.match:gsub("%s+","")
RU9.suffix=fKs
if aAG=="autokey"or aAG=="menukey"then RU9.match..=" keybind keyboard shortcut"end
table.insert(eZP.index,RU9)
eZP.known[aAG]=true
end
local function YcN(FiY)
if FiY and not E0m.support.key then
urY("Keyboard unavailable","This executor cannot drive the character.")
return
end
J4c.Autoplay=FiY
E0m.checkContext()
end
local function yEy(xke)
J4c[xke]=not J4c[xke]
eZP.saveControls()
if xke=="SprintBoost"then
if not J4c.SprintBoost then E0m.resetBoost()end
a8H.syncStamina()
end
hfr()
end
local function Lgn(J91,Xmb,cYi,iNf)
local RVo=J91.toggleHeight or 36
local pOZ=ivZ(J91,RVo,dfW,"TextButton")
eZP.register(J91,pOZ,Xmb,cYi,iNf)
if iNf then
onB(pOZ,Xmb,11,5,137,25,17,Ib9,GzQ)
onB(pOZ,iNf,11,32,J91.w-20,23,14,cOv,GzQ)
else
onB(pOZ,Xmb,10,0,J91.w-62,RVo,15)
end
local kg8=Hwb(pOZ,J91.w-45,iNf and 9 or(RVo-18)/2,34,18,ymU,9,1)
local cpP=Hwb(kg8,3,3,12,12,cOv,6)
eZP.symbols[kg8]=pOZ
eZP.symbols[cpP]=kg8
local sAm
table.insert(ubH,function()
local Npf=J4c[cYi]
if Npf==sAm then return end
local zuE=sAm~=nil and xar and 0.15 or 0
sAm=Npf
Jkr(kg8,zuE,{BackgroundColor3=Npf and WmT or ymU})
Jkr(cpP,zuE,{BackgroundColor3=Npf and ymU or cOv,Position=UDim2.fromOffset(Npf and 19 or 3,3)})
end)
d6x(pOZ,function()yEy(cYi)end)
return pOZ
end

local VXc={autokey=Enum.KeyCode.P,menukey=Enum.KeyCode.K}
local iiI=v9l.Farm
local A4D=Hwb(iiI,0,0,630,141,Yx3("C8EEDC"),15,2)

for ogn=0,9 do
for Otr=0,5 do
local DuW=ogn<4 and 2 or 3
Hwb(A4D,371+ogn*24+(Otr%2)*7,10+Otr*23,DuW,DuW,Yx3("8BC9B0"),2)
end
end
do
local Oi1,Hwa=gsi(A4D,TaT.symbol(),427,30,28,Yx3("347059"))
local rUx,SVA=gsi(A4D,"sparkle",597,95,18,Yx3("347059"))
eZP.heroLeft,eZP.heroRight=Oi1,rUx
local cDg={}
local lJc
local function yNC()
for Q8A,eOs in ipairs(cDg)do eOs:Cancel()end
table.clear(cDg)
Oi1.Position,Oi1.Rotation=UDim2.fromOffset(427,30),0
rUx.Position,rUx.Rotation=UDim2.fromOffset(597,95),0
end
local function sEt(sD5,RBa,Xm4,PWK,vhZ)
local dkp=MB3:Create(sD5,TweenInfo.new(vhZ*100/eZP.values.Speed,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
{Position=UDim2.fromOffset(RBa,Xm4),Rotation=PWK})
table.insert(cDg,dkp)
dkp:Play()
end
function TaT.motion()
local hYL=TaT.symbol()
if hYL~=lJc then
yNC()
lJc=hYL
Hwa(hYL)
SVA(hYL=="heart"and"heart"or hYL=="snow"and"snow"or"sparkle")
end
local Uqr=Imo and Oi1.Visible and xar and rRU=="Farm"and aro.Visible and not J4c.TrueAFK and not eZP.reduced()
if Uqr and#cDg==0 then
sEt(Oi1,430,hYL=="snow"and 41 or 22,hYL=="snow"and 58 or-14,1.65)
sEt(rUx,594,102,24,1.28)
elseif not Uqr and#cDg>0 then yNC()end
end
E0m.stopThemeMotion=yNC
table.insert(ubH,TaT.motion)
end
local miV,zj0=V9M(A4D,450,5)
local eQm=Hwb(A4D,17,9,63,21,Yx3("17483B"),7)
gsi(eQm,"mic",6,3,15,WmT)
onB(eQm,"CUE",26,0,34,21,14,Ib9,Dje)
local YmG=onB(A4D,"Standby",234,9,180,21,15,Yx3("17483B"),GzQ)

local function fJg(gCg,zPO,Nyx,h6N)
local Kc9=Hwb(gCg,zPO,Nyx,12,12)
CDe(Kc9,2,4,6,8,h6N,1.8)
CDe(Kc9,6,8,10,4,h6N,1.8)
return Kc9
end
local function kyE(p0d,vpM,NWD,Ssv)
local f7B=Hwb(p0d,vpM,NWD,14,14)
CDe(f7B,2,8,5.5,11.5,Ssv,2)
CDe(f7B,5.5,11.5,12,3.5,Ssv,2)
return f7B
end
local tiX={
{id="Extractor",label="Extractor",color=WmT,desc="Mainly machines, light gifting"},
{id="Distractor",label="Distractor",color=JR1,desc="Pull & kite Twisteds off team"},
{id="Survivalist",label="Survivalist",color=tOR,desc="Survive, mainly gifts + safe gens"},
{id="AbsoluteGrind",label="ABSOLUTE GRIND",color=RDG,desc="Solo max Ichor/min · speed & capsules"},
}
local function G2S(rFy)
for Igg,P12 in ipairs(tiX)do if P12.id==rFy then return P12 end end
return tiX[1]
end
local bc1=Hwb(ZZC,0,0,0,0,nil,0,0,"TextButton")
bc1.Name="PlayModeBackdrop"
bc1.Size=UDim2.fromScale(1,1)
bc1.Visible=false
bc1.ZIndex=29
local XA9=8+#tiX*45+4
local fR0=Hwb(ZZC,0,0,234,XA9,ymU,12,2,"CanvasGroup")
fR0.Name="PlayModeMenu"
fR0.Visible=false
fR0.GroupTransparency=1
fR0.ZIndex=30
local agM={}
local Y8K,PkG,PXf=false,nil,0
local function C96(jmL)
if not Y8K and not fR0.Visible then return end
Y8K=false
bc1.Visible=false
local Yv3=(jmL or eZP.reduced())and 0 or 0.13
if PkG then
Jkr(PkG,Yv3,{Rotation=0})
PkG=nil
end
if Yv3==0 then
fR0.GroupTransparency=1
fR0.Visible=false
else
Jkr(fR0,Yv3,{GroupTransparency=1,Position=UDim2.fromOffset(fR0.Position.X.Offset,PXf-6)},function()
if not Y8K then fR0.Visible=false end
end,Enum.EasingDirection.In)
end
end
eZP.closeModeMenu=C96
d6x(bc1,function()C96(false)end)
local function ovy(ufb,eMu)
if Y8K and fR0:GetAttribute("Anchor")==ufb.Name then
C96(false)
return
end
if PkG and PkG~=eMu then
Jkr(PkG,eZP.reduced()and 0 or 0.12,{Rotation=0})
end
local yjB=math.max(0.01,XSF.Scale)
local SpM=(ufb.AbsolutePosition-ZZC.AbsolutePosition)/yjB
local RdN=ufb.AbsoluteSize/yjB

local jH6=math.clamp(SpM.X,8,math.max(8,cMv-242))
local Q5C=SpM.Y+RdN.Y+6
local pPn=false
if Q5C+XA9>D2l-8 then
Q5C=math.max(8,SpM.Y-(XA9+6))
pPn=true
end
Y8K=true
PkG=eMu
PXf=Q5C
fR0:SetAttribute("Anchor",ufb.Name)
bc1.Visible=true
fR0.Visible=true
local tWG=eZP.reduced()and 0 or 0.18
if tWG==0 then
fR0.Position=UDim2.fromOffset(jH6,Q5C)
fR0.GroupTransparency=0
if eMu then eMu.Rotation=180 end
else
fR0.Position=UDim2.fromOffset(jH6,Q5C+(pPn and 8 or-8))
fR0.GroupTransparency=1
Jkr(fR0,tWG,{Position=UDim2.fromOffset(jH6,Q5C),GroupTransparency=0},nil,Enum.EasingDirection.Out)
if eMu then Jkr(eMu,tWG,{Rotation=180},nil,Enum.EasingDirection.Out)end
end
end
for zhA,dAy in ipairs(tiX)do
local nbY=Hwb(fR0,8,8+(zhA-1)*45,218,41,Euz,8,1,"TextButton")
nbY.Name="ModeOpt_"..dAy.id
nbY.ZIndex=31
local OX4=Hwb(nbY,10,15,10,10,dAy.color,5)
OX4.ZIndex=32
local y1u=onB(nbY,dAy.label or dAy.id,28,3,156,19,14,Ib9,GzQ)
y1u.ZIndex=32
local XQV=onB(nbY,dAy.desc,28,21,178,16,11,cOv,GzQ)
XQV.ZIndex=32
local VtE=kyE(nbY,194,14,dAy.color)
VtE.ZIndex=32
for j57,ADe in ipairs(VtE:GetChildren())do if ADe:IsA("GuiObject")then ADe.ZIndex=32 end end
agM[dAy.id]={btn=nbY,check=VtE,color=dAy.color}
nbY.MouseEnter:Connect(function()
if J4c.PlayMode~=dAy.id then Jkr(nbY,eZP.reduced()and 0 or 0.1,{BackgroundColor3=dfW})end
end)
nbY.MouseLeave:Connect(function()
if J4c.PlayMode~=dAy.id then Jkr(nbY,eZP.reduced()and 0 or 0.1,{BackgroundColor3=Euz})end
end)
d6x(nbY,function()
J4c.PlayMode=dAy.id
eZP.saveControls()
C96(false)
hfr()
end)
end
local Sgc=Hwb(A4D,86,9,140,21,Yx3("17483B"),7,0,"TextButton")
Sgc.Name="HeroPlayMode"
local ikl=Hwb(Sgc,8,7,7,7,WmT,4)
local fG4=onB(Sgc,"Extractor",20,0,100,21,12,Ib9,GzQ)
fG4.TextScaled=true
XVq("UITextSizeConstraint",fG4,{MinTextSize=8,MaxTextSize=12})
local wRQ=fJg(Sgc,122,5,cOv)
eZP.hintNames[Sgc]="Autoplay mode"
d6x(Sgc,function()ovy(Sgc,wRQ)end)
eZP.heroModeBtn=Sgc
local bk1=onB(A4D,"Farm paused",16,30,405,48,41,ymU,P3C)
local xRx=Hwb(A4D,18,86,164,42,ymU,9,1,"TextButton")
local Bw9,UFZ=gsi(xRx,"play",10,12,17,WmT)
local tgP=onB(xRx,"Start farm",34,4,85,33,16,Ib9)
tgP.TextScaled=true
XVq("UITextSizeConstraint",tgP,{MinTextSize=11,MaxTextSize=16})
local HOb=onB(xRx,"[P]",122,4,36,33,14,cOv,Dje,Enum.TextXAlignment.Center)

local kgQ
do
eZP.decisionHost=Hwb(A4D,198,86,245,42)
local aMJ=onB(eZP.decisionHost,"Detecting Toon…",0,10,245,22,17,ymU,GzQ)
local Bnw=onB(eZP.decisionHost,"",0,22,245,18,14,Yx3("17483B"),GzQ)
eZP.decision={aMJ,Bnw}
for Dpb,T3C in ipairs({{aMJ,17},{Bnw,14},{HOb,14}})do
T3C[1].TextScaled=true
XVq("UITextSizeConstraint",T3C[1],{MinTextSize=8,MaxTextSize=T3C[2]})
end
Bnw.Visible=false
local function BwG(JUq,bkM,jxu)
JUq.Text=bkM
JUq.Visible=true
Jkr(JUq,0,{TextTransparency=1,Position=UDim2.fromOffset(0,jxu+4)})
Jkr(JUq,0.22,{TextTransparency=0,Position=UDim2.fromOffset(0,jxu)})
end
local gg8,KjO
kgQ=function(y9t,p3h)
if gg8==y9t and KjO==p3h then return end
local Mej=p3h==""and 10 or 0
if gg8~=y9t then
BwG(aMJ,y9t,Mej)
elseif(KjO=="")~=(p3h=="")then
Jkr(aMJ,0.22,{Position=UDim2.fromOffset(0,Mej),TextTransparency=0})
end
if p3h~=""and(KjO~=p3h or gg8~=y9t)then
BwG(Bnw,p3h,22)
elseif p3h==""and Bnw.Visible then
Jkr(Bnw,0.12,{TextTransparency=1},function()Bnw.Visible=false end)
end
gg8,KjO=y9t,p3h
end
end
d6x(xRx,function()YcN(not J4c.Autoplay);hfr()end)
local qB8
function eZP.shortKey(l4l)
local JTf=l4l.Name
if JTf:sub(1,6)=="Keypad"then
for t6N,sa9 in ipairs({"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"})do
if JTf=="Keypad"..sa9 then return"Num"..(t6N-1)end
end
end
local wJn=({LeftControl="LCtrl",RightControl="RCtrl",RightShift="RShft",LeftShift="LShft",
CapsLock="Caps",PageUp="PgUp",PageDown="PgDn",BackSlash="\\",Backquote="`",Semicolon=";",
LeftBracket="[",RightBracket="]",Period=".",Comma=",",Equals="=",Minus="-",Slash="/"})[JTf]
return wJn or(#JTf>5 and JTf:sub(1,4).."…"or JTf)
end
table.insert(ubH,function()
if J4c.Autoplay~=qB8 then
if qB8~=nil and xar and rRU=="Farm"and not eZP.reduced()then
Jkr(miV,0.10,{Rotation=J4c.Autoplay and-5 or 3},function()
Jkr(miV,0.19,{Rotation=0})
end)
end
TaT.set(Oid,"BackgroundColor3",J4c.Autoplay and WmT or tOR)
qB8=J4c.Autoplay
bk1.Text=J4c.Autoplay and"Farm running"or"Farm paused"
tgP.Text=J4c.Autoplay and"Stop farm"or"Start farm"
UFZ(J4c.Autoplay and"square"or"play")
end
local zIt=E0m.supportStatus()
if eZP.level~=zIt then
eZP.level=zIt
LhV.Text=ldU[zIt]or zIt
local m8A=zIt=="FULL"and WmT or(zIt=="PARTIAL"and tOR or JR1)
TaT.set(jBq,"BackgroundColor3",m8A)
end
if eZP.menuKey~=VXc.menukey or eZP.farmKey~=VXc.autokey then
eZP.menuKey,eZP.farmKey=VXc.menukey,VXc.autokey
QhT.Text="["..eZP.shortKey(VXc.menukey).."] Hide menu"
HOb.Text="["..eZP.shortKey(VXc.autokey).."]"
end
end)

local ZxM={
{depth=1,label="Low",budget=6,color=cOv,desc="Depth 1 · Live only"},
{depth=2,label="Medium",budget=10,color=xZ5,desc="Depth 2 · 0.85s lookahead"},
{depth=3,label="High",budget=14,color=WmT,desc="Depth 3 · 1.25s + handoff"},
{depth=4,label="Ultra",budget=20,color=tOR,desc="Depth 4 · 1.65s deep"},
}
local U84=Hwb(iiI,0,155,630,54,Euz,12,2)
U84.Name="ThinkEffortBar"
local L56=U84:FindFirstChildOfClass("UIStroke")

local Tiu=Hwb(U84,0,0,630,54,nil,12,0)
Tiu.ClipsDescendants=true
Tiu.ZIndex=1
local UyT=Instance.new("Frame")
UyT.Name="UltraSweep"
UyT.BorderSizePixel=0
UyT.BackgroundColor3=Yx3("FFE999")
UyT.BackgroundTransparency=1
UyT.Size=UDim2.new(0,170,1,24)
UyT.Position=UDim2.new(0,-190,0,-12)
UyT.Rotation=16
UyT.ZIndex=1
UyT.Parent=Tiu
local EFM=Instance.new("UIGradient")
EFM.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.45,0.72),
NumberSequenceKeypoint.new(0.55,0.62),
NumberSequenceKeypoint.new(1,1),
})
EFM.Parent=UyT

local zL1=gsi(U84,"cpu",16,11,16,WmT)
zL1.ZIndex=2
local hin=onB(U84,"Thinking effort",38,7,112,22,14,Ib9,GzQ)
hin.ZIndex=2
local e4b=onB(U84,"Depth 3 · 1.25s + handoff",148,7,260,22,12,cOv,GzQ)
e4b.ZIndex=2
local lQC=Hwb(U84,502,7,112,22,Yx3("17483B"),7,0)
lQC.ZIndex=2
local Tvx=XVq("UIScale",lQC,{Scale=1})
local n3w=Hwb(lQC,9,7,8,8,WmT,4)
n3w.ZIndex=3
local z6p=onB(lQC,"High · 14ms",22,0,84,22,12,Ib9,Dje)
z6p.ZIndex=3

local Xel=598
local wMq=Hwb(U84,16,38,Xel,5,ymU,3)
wMq.ZIndex=2
local NdP=Hwb(wMq,0,0,1,5,WmT,3)
NdP.ZIndex=2
local wvL={}
for Xoq=1,4 do
local kon=(Xoq-1)/3
local aP5=math.round(kon*Xel)-1
local Zsn=Hwb(wMq,math.clamp(aP5,0,Xel-2),-2,2,9,dfW,1)
Zsn.ZIndex=2
wvL[Xoq]=Zsn
end
local QTN=Hwb(wMq,-6,-4,13,13,tOR,99,0)
QTN.AnchorPoint=Vector2.new(0.5,0.5)
QTN.BackgroundTransparency=1
QTN.ZIndex=2
local nn4=Instance.new("UIStroke")
nn4.Thickness=2
nn4.Color=tOR
nn4.Transparency=1
nn4.Parent=QTN
local xtd=Hwb(wMq,-6,-4,13,13,Ib9,7,2)
xtd.ZIndex=3
eZP.symbols[wMq]=U84
eZP.symbols[NdP]=wMq
eZP.symbols[xtd]=U84
eZP.symbols[xtd:FindFirstChildOfClass("UIStroke")]=xtd
local llP=Hwb(U84,10,29,610,24,nil,0,0,"TextButton")
llP.Name="ThinkEffortSlider"
llP.Selectable=true
llP.ZIndex=4
eZP.smallInputs=eZP.smallInputs or wNI()
eZP.smallInputs[llP]=24
local function OPr(lOq)
local wRA=ZxM[math.clamp(math.floor(lOq+0.5),1,4)]
J4c.ThinkDepth=wRA.depth
J4c.ThinkBudgetMs=wRA.budget
eZP.saveControls()
hfr()
end
local kwd=false
local function kXc(YR2)
local Jun=math.clamp((YR2-wMq.AbsolutePosition.X)/math.max(wMq.AbsoluteSize.X,1),0,1)
local Pni=math.floor(Jun*3+0.5)+1
if ZxM[Pni].depth~=J4c.ThinkDepth or ZxM[Pni].budget~=J4c.ThinkBudgetMs then
OPr(Pni)
end
end
llP.InputBegan:Connect(function(s8Q)
if s8Q.UserInputType==Enum.UserInputType.MouseButton1 or s8Q.UserInputType==Enum.UserInputType.Touch then
kwd=true
kXc(s8Q.Position.X)
end
end)
xY3(E0m.input.InputChanged:Connect(function(lkq)
if kwd and(lkq.UserInputType==Enum.UserInputType.MouseMovement or lkq.UserInputType==Enum.UserInputType.Touch)then
kXc(lkq.Position.X)
end
end))
xY3(E0m.input.InputEnded:Connect(function(vxL)
if kwd and(vxL.UserInputType==Enum.UserInputType.MouseButton1 or vxL.UserInputType==Enum.UserInputType.Touch)then
kwd=false
end
end))
eZP.steps[llP]=function(SHc)OPr((tonumber(J4c.ThinkDepth)or 3)+SHc)end
local function ePZ(eVv)
if eZP.reduced()or not xar then return end

UyT.Position=UDim2.new(0,-190,0,-12)
UyT.BackgroundTransparency=0.08
local NjH=MB3:Create(UyT,TweenInfo.new(0.58,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Position=UDim2.new(0,Tiu.Size.X.Offset+40,0,-12),
BackgroundTransparency=1,
})
NjH:Play()

if L56 then
L56.Color=tOR
L56.Thickness=2.6
MB3:Create(L56,TweenInfo.new(0.65,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=Yx3("786428"),
Thickness=2,
}):Play()
end

Tvx.Scale=1
local rWf=MB3:Create(Tvx,TweenInfo.new(0.14,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.09})
rWf:Play()
rWf.Completed:Once(function()
MB3:Create(Tvx,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
end)

QTN.Position=UDim2.fromOffset(eVv,2.5)
QTN.Size=UDim2.fromOffset(13,13)
nn4.Transparency=0.15
MB3:Create(QTN,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Size=UDim2.fromOffset(38,38),
}):Play()
MB3:Create(nn4,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Transparency=1,
}):Play()
end
local tQH,BzJ
table.insert(ubH,function()
local tiM=math.clamp(math.floor((tonumber(J4c.ThinkDepth)or 3)+0.5),1,4)
local vIu=math.clamp(tonumber(J4c.ThinkBudgetMs)or ZxM[tiM].budget,4,20)
local uyw=tiM..":"..vIu
if uyw==tQH then return end
local cV9=BzJ
local Vjq=tQH==nil
local uQM=(not Vjq and xar and not eZP.reduced())and 0.18 or 0
tQH,BzJ=uyw,tiM
local HvE=ZxM[tiM]
local Prh=(tiM-1)/3
local smM=math.round(Prh*wMq.Size.X.Offset)
Jkr(NdP,uQM,{Size=UDim2.fromOffset(math.max(1,smM),5),BackgroundColor3=HvE.color})
Jkr(xtd,uQM,{Position=UDim2.fromOffset(smM-6,-4)})
TaT.set(n3w,"BackgroundColor3",HvE.color)
TaT.set(lQC,"BackgroundColor3",tiM==4 and Yx3("3A3014")or Yx3("17483B"))
for uqe,QXr in ipairs(zL1:GetDescendants())do
if QXr:IsA("UIStroke")then TaT.set(QXr,"Color",HvE.color)
elseif QXr:IsA("Frame")and QXr.BackgroundTransparency<1 then TaT.set(QXr,"BackgroundColor3",HvE.color)end
end
z6p.Text=("%s · %dms"):format(HvE.label,vIu)
e4b.Text=HvE.desc
if tiM==4 and cV9 and cV9<4 then
ePZ(smM)
elseif tiM<4 and L56 then
if uQM>0 then
MB3:Create(L56,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=ymU,
Thickness=2,
}):Play()
else
L56.Color=ymU
L56.Thickness=2
end
end
end)
eZP.thinkBar,eZP.thinkFxClip,eZP.thinkTrack,eZP.thinkPill,eZP.thinkMeta,eZP.thinkHit,eZP.thinkTicks=
U84,Tiu,wMq,lQC,e4b,llP,wvL
eZP.panels=eZP.panels or{}

local O52=Hwb(iiI,-3,223,636,269,nil,0,0,"CanvasGroup")
local aqH=v1D(O52,3,4,321,260,"Floor routine","list-checks",JR1)
local Iih=ivZ(aqH,36,dfW)
onB(Iih,"Play mode",10,0,130,36,15,Ib9)
local RON=Hwb(Iih,aqH.w-166,5,158,26,ymU,8,1,"TextButton")
RON.Name="AdvancedPlayMode"
local fIN=Hwb(RON,9,8,9,9,WmT,5)
local VN9=onB(RON,"Extractor",24,0,112,26,12,Ib9,GzQ)
VN9.TextScaled=true
XVq("UITextSizeConstraint",VN9,{MinTextSize=9,MaxTextSize=12})
local Hkk=fJg(RON,138,7,cOv)
d6x(RON,function()ovy(RON,Hkk)end)
do
local hh5
table.insert(ubH,function()
local pO8=J4c.PlayMode or"Extractor"
if pO8==hh5 then return end
hh5=pO8
local Hyn=G2S(pO8)
fG4.Text=Hyn.label or Hyn.id
VN9.Text=Hyn.label or Hyn.id
TaT.set(ikl,"BackgroundColor3",Hyn.color)
TaT.set(fIN,"BackgroundColor3",Hyn.color)
for SiW,Y2y in pairs(agM)do
local Bx1=SiW==Hyn.id
Y2y.check.Visible=Bx1
TaT.set(Y2y.btn,"BackgroundColor3",Bx1 and dfW or Euz)
end
end)
end
for iXh,JtS in ipairs({{"Pick up items","Items"},{"Use items","UseItems"},{"Deliver presents","Presents"},{"Open presents","OpenPresents"},{"Use ability","UseAbility"},
{"Low power · 3D off","TrueAFK"},{"Yield to stronger toons","Yield"},{"Hand off chasers","Handoff"},
{"Keep Glisten company","Glisten"},{"Shop after teammate buys","Shop"},{"Vote on cards","CardVote"},{"Prefer Fresh Legs","PreferFreshLegs"}})do Lgn(aqH,JtS[1],JtS[2])end
local FDY=v1D(O52,337,4,296,260,"Live feed","radio",WmT)
local function y4C(tdR,UtZ,Paq)
local Nyo=ivZ(FDY,30,dfW)
gsi(Nyo,UtZ,8,7,16,Paq);onB(Nyo,tdR,32,0,91,30,14,cOv)
return onB(Nyo,"-",117,0,FDY.w-129,30,15,Ib9,GzQ,Enum.TextXAlignment.Right)
end
local RR4=y4C("Floor","layers",RDG)
local l39=y4C("Machines","cpu",tOR)
local YX1=y4C("Stamina","battery-charging",WmT)
local H6S=y4C("Twisteds","ghost",JR1)
local O8E=ivZ(FDY,49,nil)
local q3q=onB(O8E,"Idle",3,0,FDY.w-7,22,16,WmT)
local PTd=onB(O8E,"",3,23,FDY.w-7,22,13,cOv)

local function VzQ(t8k,EoD,Sy4,SqQ,qEx,RN2)
return v1D(t8k,0,0,309,415,EoD,Sy4,RN2),v1D(t8k,321,0,309,415,SqQ,qEx,RN2)
end

;(function()
local FBX,MSm=VzQ(v9l.Trinkets,"Movement","gem","Triggered","zap",tOR)
FBX.toggleHeight,MSm.toggleHeight=64,64
local LSu=a8H.trinkets
local function Okh(Di7,jnR,br9,k66)
local iaQ=Lgn(Di7,jnR,"Tr"..br9,k66)
local nrD=onB(iaQ,"",147,6,79,23,13,WmT,GzQ,Enum.TextXAlignment.Right)
eZP.fitLabel(nrD)
table.insert(ubH,function()
if rRU~="Trinkets"then return end
local tuz=LSu.native[br9]and"Equipped"or(J4c["Tr"..br9]and(LSu.active[br9]and"Active"or"Waiting")or"")
if nrD.Text~=tuz then nrD.Text=tuz end
end)
end
Okh(FBX,"Pink Bow","PinkBow","Run +7.5%")
Okh(FBX,"Speedy Shoes","SpeedShoes","Walk and run +5%")
Okh(FBX,"Dog Plush","DogPlush","Walk +10%")
Okh(FBX,"Clown Horn","ClownHorn","Odd floors · both +10%")
Okh(FBX,"Ribbon Spool","RibbonSpool","Even floors · both +10%")
Okh(MSm,"Vanity Mirror","VanityMirror","Panic · run +30%")
Okh(MSm,"Alarm","Alarm","Panic starts · both +25% for 10s")
Okh(MSm,"Pull Toy","PullToy","Floor starts · both +25% for 10s")
Okh(MSm,"Bone","Bone","Pickup · both +25% for 4s · cap 40")
local Hsf=ivZ(MSm,64,ymU)
onB(Hsf,"Extra speed",12,5,250,22,15,cOv)
local ech=onB(Hsf,"",12,28,260,28,17,WmT,GzQ)
eZP.fitLabel(ech)
table.insert(ubH,function()
if rRU=="Trinkets"then
ech.Text=("Walk +%.1f%%    Run +%.1f%%"):format((LSu.walk-1)*100,(LSu.run-1)*100)
end
end)
end)()
eZP.smallInputs=eZP.smallInputs or wNI()
local SS6={}
local function iON(HHv,eer)
local EcF=SS6[HHv]
return math.clamp(EcF[1]+math.round((eer-EcF[1])/EcF[3])*EcF[3],EcF[1],EcF[2])
end
local function NCH(QW3,I8c)
local xz8=math.clamp((I8c-QW3.bar.AbsolutePosition.X)/math.max(QW3.bar.AbsoluteSize.X,1),0,1)
if QW3.channel then TaT.channel(QW3.channel,xz8);return end
J4c[QW3.key]=iON(QW3.key,QW3.low+xz8*(QW3.high-QW3.low));eZP.saveControls();hfr()
end
local function qNq(whY,tr6,t37,igH,TCD,VTZ,gNQ)
SS6[t37]={igH,TCD,VTZ}
local PzB=ivZ(whY,62,dfW)
eZP.register(whY,PzB,tr6,t37,("Range · %d to %d%s"):format(igH,TCD,gNQ),nil,gNQ)
onB(PzB,tr6,10,1,whY.w-99,28,15)
local Bm8=onB(PzB,"",whY.w-84,1,73,28,15,tOR,Dje,Enum.TextXAlignment.Right)
local gJg=whY.w-34
local ums=Hwb(PzB,16,41,gJg,5,ymU,3)
local bmq=Hwb(ums,0,0,1,5,tOR,3)
eZP.symbols[ums]=PzB
eZP.symbols[bmq]=ums
local vbB=Hwb(ums,0,-4,13,13,Ib9,7,2)
eZP.symbols[vbB]=PzB


eZP.symbols[vbB:FindFirstChildOfClass("UIStroke")]=vbB
local FrL=Hwb(PzB,7,29,whY.w-15,32,nil,0,0,"TextButton")
eZP.smallInputs[FrL]=32
FrL.Name="Slider"..t37
FrL.Selectable=true
eZP.steps[FrL]=function(zWY)
J4c[t37]=iON(t37,J4c[t37]+zWY*VTZ)
eZP.saveControls()
hfr()
end
FrL.InputBegan:Connect(function(QWO)
if eZP.gestureBusy()then return end
if QWO.UserInputType==Enum.UserInputType.MouseButton1 or QWO.UserInputType==Enum.UserInputType.Touch then
AbX={key=t37,bar=ums,low=igH,high=TCD,input=QWO}


if QWO.UserInputType==Enum.UserInputType.Touch then
AbX.start=Vector2.new(QWO.Position.X,QWO.Position.Y)
else NCH(AbX,QWO.Position.X)end
end
end)
local byG
table.insert(ubH,function()
if byG==J4c[t37]then return end
byG=J4c[t37]
local gpY=math.round(gJg*math.clamp((J4c[t37]-igH)/(TCD-igH),0,1))
bmq.Size=UDim2.fromOffset(gpY,5);vbB.Position=UDim2.fromOffset(gpY-6,-4)
Bm8.Text=tostring(J4c[t37])..gNQ
end)
end
local XWT,xYW=VzQ(v9l.Tuning,"Evasion","shield","Machines","cpu",JR1)
qNq(XWT,"Flee range","FleeRange",15,70,1," st")
qNq(XWT,"Machine avoid range","GenAvoidRange",20,90,1," st")
qNq(XWT,"Stamina reserve","StaminaReserve",0,100,5,"")
qNq(XWT,"Think depth","ThinkDepth",1,4,1,"")
qNq(XWT,"Think time budget","ThinkBudgetMs",4,20,1," ms")
Lgn(XWT,"Infinite Stamina","SprintBoost")
Lgn(XWT,"Manual noclip","ManualNoclip")
Lgn(XWT,"Auto Box (Bobette)","AutoBox")
do
local q4h=Hwb(OVH,0,0,108,46,Euz,13,2,"TextButton")
q4h.Name="SprintBoost"
q4h.AnchorPoint=Vector2.new(1,0.5)
q4h.Position=UDim2.new(1,-12,0.42,0)
q4h.Visible=false
local x4I=onB(q4h,"Infinite Stamina\nOFF",4,2,100,42,13,Ib9,GzQ,Enum.TextXAlignment.Center)
x4I.TextScaled=true
XVq("UITextSizeConstraint",x4I,{MinTextSize=10,MaxTextSize=13})
q4h.Activated:Connect(a8H.touch)
a8H.refreshTouch=function()
local cpz=J4c.SprintBoost and E0m.input.TouchEnabled and not xar
if q4h.Visible~=cpz then q4h.Visible=cpz end
if cpz then
local tS5=a8H.touchActive()
local y2j="Infinite Stamina\n"..(tS5 and"ON"or"OFF")
if x4I.Text~=y2j then
x4I.Text=y2j
TaT.set(x4I,"TextColor3",tS5 and ymU or Ib9)
TaT.set(q4h,"BackgroundColor3",tS5 and WmT or Euz)
end
end
end
end
Lgn(xYW,"Solo Auto","SoloAuto")
Lgn(xYW,"Solo Auto noclip","Noclip")


local function wQ3(I27)
TaT.fixed=true
local dOr=ivZ(I27,36,ymU,"TextButton")
dOr.Name="MachineMove"
dOr.Active,dOr.Selectable,dOr.Interactable=false,false,false
local Rog=I27.w-9
local LNI=Hwb(dOr,4,6,Rog,24,Yx3("FFD447"),2,1)
LNI.Name,LNI.Rotation="CautionTape",-1.8

local Q9L=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.37,1),
NumberSequenceKeypoint.new(0.39,0),NumberSequenceKeypoint.new(0.61,0),
NumberSequenceKeypoint.new(0.63,1),NumberSequenceKeypoint.new(1,1),
})
for bhF=0,2 do
local G5y=bhF*15
for Ad8,NhB in ipairs({G5y,Rog-G5y-24})do
local sbG=Hwb(LNI,NhB,0,24,24,ymU)
XVq("UIGradient",sbG,{Rotation=20,Transparency=Q9L})
end
end
local Xri=onB(LNI,"Move while extracting",58,0,Rog-116,24,15,ymU,GzQ,Enum.TextXAlignment.Center)
Xri.TextScaled=true
XVq("UITextSizeConstraint",Xri,{MinTextSize=10,MaxTextSize=15})
TaT.fixed=false
end
qNq(xYW,"Gold hit rate","GoldRate",0,100,5,"%")
qNq(xYW,"Yield distance","YieldRange",4,30,1," st")
qNq(xYW,"Item detour","ItemDetour",0,120,5," st")

local SpA,IsO=VzQ(v9l.Assist,"Minigames","zap","Alerts","bell",tOR)
Lgn(SpA,"Auto skill check","AutoSkillCheck");Lgn(SpA,"Auto treadmill","AutoTreadmill")
Lgn(SpA,"Auto Barnaby","AutoBarnaby");Lgn(SpA,"Close Vee ads","CloseAds")
Lgn(IsO,"Twisted alerts","MonsterAlerts")
Lgn(IsO,"Lock In","LockIn")
do
local function WLo(T0M,ZyW)
local vIe=onB(ivZ(T0M,72),ZyW,9,1,T0M.w-19,70,14,cOv)
vIe.TextWrapped=true
end
WLo(SpA,"Assists work with the farm paused. Typing pauses input.")
WLo(IsO,"Show warnings and introduce Twisteds on each floor.")
local IXf=ivZ(IsO,42,dfW,"TextButton")
gsi(IXf,"bell",10,10,21,tOR)
onB(IXf,"Notification settings  ›",40,0,230,42,15)
d6x(IXf,function()YJX("Interface");eZP.showAlerts(IXf)end)
end

local function rIk(BU8,koZ,Ob7,XhY,EtK)
local Ntl=Hwb(BU8,koZ,Ob7,XhY,32,ymU,6,0,"TextBox")
eZP.smallInputs[Ntl]=32
if Ntl.Focused then
Ntl.Focused:Connect(function()
eZP.endGesture()
eZP.cancelBinding()
end)
end
Ntl.Selectable=true
Ntl.ClearTextOnFocus=false;Ntl.Font=Dje;TaT.set(Ntl,"TextColor3",Ib9);Ntl.TextSize=15;Ntl.Text=EtK
return Ntl
end
local Zgh,gWj=VzQ(v9l.Visuals,"Overlays","eye","Colors","palette",xZ5)
Zgh.gap,Zgh.toggleHeight=3,32
table.insert(ubH,function()E0m.setFullbright(J4c.Fullbright)end)
Lgn(Zgh,"Fullbright / No Fog","Fullbright")
for E5M,EZo in ipairs({{"Enable ESP","ESP"},{"Twisteds","EspMonsters"},{"Vision rings (est.)","EspVision"},
{"Machines","EspGens"},{"Items","EspItems"},{"Tape supplies","EspTapeSupplies"},
{"Christmas","EspChristmas"},{"Toons","EspToons"},{"Labels","EspLabels"}})do Lgn(Zgh,EZo[1],EZo[2])end
for t8i,Fxw in ipairs({{"Twisteds","ColMonster"},{"Chasing","ColChase"},{"Machines","ColGen"},{"Items","ColItem"},
{"Tape supplies","ColTapeSupplies"},{"Christmas","ColChristmas"},{"Toons","ColToon"}})do
local xUI,BAI=Fxw[1],Fxw[2]
local amw=ivZ(gWj,44,dfW)
eZP.register(gWj,amw,xUI.." color",BAI,"Enter a six-digit hex color under Visuals.")
local sDq=Hwb(amw,10,12,20,20,nil,6,1);TaT.bindings[sDq]=nil;sDq.BackgroundTransparency=0;onB(amw,xUI,40,0,117,44,15)
local mMr=rIk(amw,gWj.w-98,8,85,"")
eZP.revert[mMr]=function()mMr.Text="#"..J4c[BAI]:ToHex():upper()end
mMr.FocusLost:Connect(function()
local JVl=mMr.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if JVl then J4c[BAI]=Yx3(JVl);eZP.saveControls()else urY("Colors","Enter six hex digits, like #92E6B8.")end
mMr.Text="#"..J4c[BAI]:ToHex():upper();hfr()
end)
local W1U
table.insert(ubH,function()
if W1U==J4c[BAI]or mMr:IsFocused()then return end
W1U=J4c[BAI]
sDq.BackgroundColor3=W1U
mMr.Text="#"..W1U:ToHex():upper()
end)
end



local tNN=Hwb(OVH,0,0,0,0)
tNN.Name="Bulletins"
tNN.Visible=false
tNN.ZIndex=15
tNN.Size=UDim2.fromScale(1,1)
do
local y3X,g4w={},{}
local Oau=false
local function PQk()
local AGq,wrQ=OVH.AbsoluteSize,eZP.values
local MOM=not xar and eZP.manual and eZP.manual.alertCorner
local BMt=MOM and XIb or OVH
if tNN.Parent~=BMt then tNN.Parent=BMt end
local sCw=wrQ.Position:find("left",1,true)~=nil
local Fjd=wrQ.Position:find("Top",1,true)~=nil
local LvK=math.max(1,math.min(wrQ.Width,AGq.X-24))
local ISH,qgq=12,AGq.Y-6


local EdQ=eZP.alertGuard
if EdQ then
local NaJ=EdQ.AbsolutePosition-OVH.AbsolutePosition
local R8y=EdQ.AbsoluteSize
local J6Q=AGq.X-NaJ.X-R8y.X
if(sCw and NaJ.X or J6Q)<LvK+24 then
if math.max(NaJ.X,J6Q)>=268 then
sCw=NaJ.X>=J6Q
LvK=math.min(LvK,math.floor(math.max(NaJ.X,J6Q))-24)
else
local Xpa=AGq.Y-NaJ.Y-R8y.Y
Fjd=NaJ.Y>=Xpa
qgq=math.max(46,math.floor(math.max(NaJ.Y,Xpa))-6)
end
end
end

if Fjd and(sCw or AGq.X-LvK<74)and not xar then ISH=66 end
if MOM and#y3X>0 then
local qbb=0
for dca=1,#y3X do
local WlS=g4w[dca]
if WlS then qbb+=math.max(62,42+WlS.body.AbsoluteSize.Y)+9 end
end
sCw,Fjd,ISH,qgq=MOM(AGq,sCw,Fjd,LvK,math.max(62,qbb-9))
end
for f3S,aqg in ipairs(g4w)do
local nFq=y3X[f3S]
if not nFq then aqg.box.Visible=false;continue end
local Fjk=math.max(62,42+aqg.body.AbsoluteSize.Y)
local UMm=ISH+Fjk<=qgq or f3S==1
aqg.box.Visible=UMm
aqg.box.Size=UDim2.fromOffset(LvK,math.min(Fjk,math.max(1,qgq-ISH)))
aqg.box.Position=UDim2.new(sCw and 0 or 1,sCw and 12 or-LvK-12,Fjd and 0 or 1,Fjd and ISH or-ISH)
aqg.box.AnchorPoint=Vector2.new(0,Fjd and 0 or 1)
ISH+=Fjk+9
end
end
eZP.layoutAlerts=PQk
local function Ng8()
local N4K=Hwb(tNN,0,0,320,64,Euz,10,1,"CanvasGroup")
N4K.Name="Bulletin"
N4K.Active=true
N4K.ClipsDescendants=true
local cWE=Hwb(N4K,9,11,4,16,WmT,2)
local Fkj=onB(N4K,"",22,5,260,26,17,WmT,P3C)
Fkj.Size=UDim2.new(1,-54,0,26)
local qds=onB(N4K,"",12,32,296,18,14,Ib9)
qds.Size=UDim2.new(1,-24,0,18)
qds.AutomaticSize=Enum.AutomaticSize.Y
qds.TextWrapped=true
qds.TextTruncate=Enum.TextTruncate.None
qds:GetPropertyChangedSignal("AbsoluteSize"):Connect(PQk)
local oUf=Hwb(N4K,0,0,32,32,nil,0,0,"TextButton")
oUf.Name="DismissBulletin"
oUf.Position=UDim2.new(1,-32,0,0)
onB(oUf,"×",0,0,32,32,20,cOv,GzQ,Enum.TextXAlignment.Center)
local UhH={box=N4K,title=Fkj,body=qds,stripe=cWE}
d6x(oUf,function()if UhH.message then eZP.dismiss(UhH.message)end end)
return UhH
end
local function rpY()
while#g4w<#y3X do table.insert(g4w,Ng8())end
for Amt,fng in ipairs(g4w)do
local SUa=y3X[Amt]
if SUa and SUa~=fng.message then
fng.title.Text,fng.body.Text=SUa.title,SUa.body
TaT.set(fng.stripe,"BackgroundColor3",SUa.category=="Threat"and JR1 or WmT)
if Amt==1 then
Jkr(fng.box,0,{GroupTransparency=0.8})
Jkr(fng.box,0.14,{GroupTransparency=0})
else Jkr(fng.box,0,{GroupTransparency=0})end
end
fng.message=SUa
end
tNN.Visible=#y3X>0 and not Oau
PQk()
end
local function Oxd(vM4)
local OFn=table.remove(y3X,vM4)
if OFn.job then pcall(task.cancel,OFn.job);OFn.job=nil end
end
function eZP.dismiss(Gyi)
local okt=table.find(y3X,Gyi)
if okt then Oxd(okt);rpY()end
end
local function tdf(yQg)
local Ylu=eZP.values.Alerts

return not yQg or Ylu=="All"or(Ylu=="Threats"and yQg=="Threat")
end
function eZP.arrangeAlerts()
for oQv=#y3X,1,-1 do
if not tdf(y3X[oQv].category)then Oxd(oQv)end
end
while#y3X>eZP.values.Stack do Oxd(#y3X)end
rpY()
end
function eZP.stopAlerts()
while#y3X>0 do Oxd(#y3X)end
end
function eZP.overAlert(tT6,LEj)
if not tNN.Visible then return false end
for LxA,Rpm in ipairs(g4w)do
local K8p,xyf=Rpm.box.AbsolutePosition,Rpm.box.AbsoluteSize
if Rpm.box.Visible and tT6>=K8p.X and tT6<=K8p.X+xyf.X and LEj>=K8p.Y and LEj<=K8p.Y+xyf.Y then return true end
end
return false
end
xY3(OVH:GetPropertyChangedSignal("AbsoluteSize"):Connect(PQk))
local function Ie0(bcC)
if Oau then return end
bcC.job=task.delay(eZP.values.Duration,function()
bcC.job=nil
if Imo then eZP.dismiss(bcC)end
end)
end
function eZP.wheelAlerts(H7o)
if Oau==H7o then return end
Oau=H7o
for CFa,M3y in ipairs(y3X)do
if M3y.job then pcall(task.cancel,M3y.job);M3y.job=nil end
Ie0(M3y)
end
tNN.Visible=not H7o and#y3X>0
if tNN.Visible then PQk()end
end
urY=function(NVf,VcI,INE)
if not Imo or not tdf(INE)then return end
if INE=="Threat"then eZP.chime(false)end
local R2Q={title=tostring(NVf),body=tostring(VcI),category=INE}
for VjM=#y3X,1,-1 do
local W9d=y3X[VjM]
if W9d.title==R2Q.title and W9d.body==R2Q.body then Oxd(VjM)end
end
table.insert(y3X,1,R2Q)
if#y3X>eZP.values.Stack then Oxd(#y3X)end
Ie0(R2Q)
rpY()
end
end
local Fn8,j9f=VzQ(v9l.Twisteds,"On this floor","radar","Field guide","book-open",RDG)
local function Ibk(GcF,mY0,pwr,teZ,oWh)
local YXh=ivZ(GcF,36,dfW,"TextButton")
if GcF==j9f or GcF==Fn8 then
onB(YXh,mY0,10,0,GcF.w-47,36,15)
onB(YXh,"›",GcF.w-32,0,25,36,18,teZ,GzQ,Enum.TextXAlignment.Center)
else
gsi(YXh,pwr,9,9,18,teZ)
onB(YXh,mY0,37,0,GcF.w-47,36,15)
end
d6x(YXh,oWh)
return YXh
end

local h2P=rIk(j9f.body.Parent,13,51,j9f.w-2,"")
h2P.PlaceholderText="Find a Twisted…"
TaT.set(h2P,"PlaceholderColor3",cOv)
h2P.TextXAlignment=Enum.TextXAlignment.Left
XVq("UIPadding",h2P,{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)})
j9f.body.Position=UDim2.fromOffset(9,89)
j9f.body.Size=UDim2.fromOffset(291,318)
local Vy1={}
for g7K in pairs(yJa)do table.insert(Vy1,g7K)end
table.sort(Vy1)
local function CT1(SjL)
return(SjL:lower():gsub("^%s*twisted%s+",""):gsub("monster%s*$",""):gsub("%s+and%s+",""):gsub("[%s&]",""))
end
local mkZ={}
for WSa,tZo in ipairs(Vy1)do
local Ojx=yJa[tZo].label or tZo:gsub("Monster$","")
local gBV=Ibk(j9f,Ojx,"book-open",RDG,function()urY(Ojx,yJa[tZo].note)end)
local mfp=CT1(tZo)
if tZo=="BlueBobette"then mfp..=" experimentalbobette experimentaltwistedbobette hm-001-ex-01"end
table.insert(mkZ,{name=CT1(Ojx),alias=mfp,button=gBV})
end
local cCo=onB(j9f.body,"No matching Twisteds",10,0,j9f.w-20,36,15,cOv)
cCo.Visible=false
h2P:GetPropertyChangedSignal("Text"):Connect(function()
local EUl=CT1(h2P.Text)
local aRe=0
for SWq,Ant in ipairs(mkZ)do
local FTe=EUl==""or Ant.name:find(EUl,1,true)~=nil or Ant.alias:find(EUl,1,true)~=nil
if Ant.visible~=FTe then Ant.button.Visible=FTe;Ant.visible=FTe end
if FTe then
if Ant.y~=aRe then
Ant.y=aRe
Ant.button.Position=UDim2.fromOffset(1,aRe+1)
end
aRe+=42
end
end
cCo.Visible=aRe==0
j9f.body.CanvasPosition=Vector2.zero
j9f.body.CanvasSize=UDim2.fromOffset(0,aRe)
end)
local function hJ5(Om8)
eZP.releaseFeedback(Om8.body)
Om8.body:ClearAllChildren();Om8.y=0;Om8.body.CanvasPosition=Vector2.zero
end
local pbS
local function LBV(WCs)
local a9V,Gay,k7U={},{},{}
for j2a,rBC in ipairs(WCs.list)do
k7U[rBC.p.name]=(k7U[rBC.p.name]or 0)+1
if not Gay[rBC.p.name]then table.insert(a9V,rBC.p.name)end
Gay[rBC.p.name]=rBC.p.note or""
end
table.sort(a9V)
for kZs,vet in ipairs(a9V)do
if k7U[vet]>1 then
local qhx=vet.." ×"..k7U[vet]
a9V[kZs],Gay[qhx]=qhx,Gay[vet]
end
end
local byU=table.concat(a9V,"|")..(WCs.loading and"?"or"")
if pbS==byU then return end
pbS=byU;hJ5(Fn8)
if WCs.loading or#a9V==0 then
onB(ivZ(Fn8,34,dfW),WCs.loading and"Waiting for rig data…"or"No Twisteds",10,0,260,34,15,cOv)
end
for YDO,Sj8 in ipairs(a9V)do Ibk(Fn8,Sj8,"ghost",RDG,function()urY(Sj8,Gay[Sj8])end)end
end

local a60,Ak4=VzQ(v9l.Settings,"Controls","keyboard","Profiles","save",oiW)
a60.body:GetPropertyChangedSignal("CanvasPosition"):Connect(eZP.cancelBinding)
for tGR,PFi in ipairs({{"Farm key","autokey"},{"Menu key","menukey"}})do
local PqT,F1z=PFi[1],PFi[2]
local z9n=ivZ(a60,38,dfW,"TextButton")
eZP.register(a60,z9n,PqT,F1z,"Choose a key in Settings. Escape cancels.")
onB(z9n,PqT,10,0,139,38,15)
local sFk=onB(z9n,"",143,0,a60.w-154,38,15,oiW,Dje,Enum.TextXAlignment.Right)
eZP.keyButtons[z9n]=true
d6x(z9n,function()
if E0m.profileOpen and E0m.profileOpen()then return end
Tq4=Tq4~=F1z and F1z or nil
hfr()
end)
table.insert(ubH,function()
local SE6=Tq4==F1z and(hLI.TouchEnabled and not hLI.KeyboardEnabled and"Use keyboard"or"Press a key")or VXc[F1z].Name
if sFk.Text~=SE6 then sFk.Text=SE6 end
end)
end
Lgn(a60,"Record diagnostics","RecordDiagnostics")

;(function()
local ZVu=Hwb(oLC,0,17,36,36,WmT,10,2,"TextButton")
ZVu.Name="ThemeSettings"
eZP.hintNames[ZVu]="Themes and colors"
gsi(ZVu,"paint-roller",7,7,22,ymU)
TaT.shortcut=ZVu
local JEp=ivZ(a60,48,dfW,"TextButton")
gsi(JEp,"palette",10,13,22,WmT)
onB(JEp,"Themes",40,0,92,48,18,Ib9,P3C)
local r1o=onB(JEp,"",114,0,137,48,15,WmT,GzQ,Enum.TextXAlignment.Right)
r1o.TextScaled=true
eZP.fit[r1o]=XVq("UITextSizeConstraint",r1o,{MinTextSize=10,MaxTextSize=r1o.TextSize})
gsi(JEp,"chevron-right",254,15,18,cOv)

local function Yk8(PK7)
TaT.bindings[PK7]=nil
return PK7
end
local EUi=Hwb(ZZC,0,73,0,0,eR7,14,0,"CanvasGroup")
EUi.Name="ThemeEditor"
EUi.Size=UDim2.new(1,0,1,-73)
EUi.ZIndex=12
EUi.Active,EUi.Visible=true,false
local Tvm=Hwb(EUi,0,0,630,415)
Tvm.Position=UDim2.new(.5,-315,.5,-208)
gsi(Tvm,"palette",2,10,26,WmT)
local Rh8=onB(Tvm,"Settings  /  Themes",39,0,315,45,25,Ib9,P3C)
local FbP=XVq("ScrollingFrame",Tvm,{
Name="PresetList",Position=UDim2.fromOffset(0,53),Size=UDim2.fromOffset(205,362),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=cOv,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,#TaT.order*45+3)})
local ekl=Hwb(FbP,194,12,4,20,WmT,2)
ekl.Name="ThemeCursor"
local Dzj=Yk8(Hwb(Tvm,349,2,42,41,Euz,11,1))
local ZJW,ZnT=gsi(Dzj,TaT.symbol(),8,7,26,ymU)
local BOw=Hwb(Tvm,410,2,101,41,dfW,10,1,"TextButton")
local vqz=onB(BOw,"Reset",0,0,101,41,17,Ib9,GzQ,Enum.TextXAlignment.Center)
local TaO=Hwb(Tvm,520,2,110,41,WmT,10,1,"TextButton")
local Arf=onB(TaO,"Done",0,0,110,41,18,ymU,GzQ,Enum.TextXAlignment.Center)
local y6h,m2x,p9v={},{},{}
local BlZ=7
local VPO,pg9=false,nil
local function LUP()
if pg9 then pg9=nil;vqz.Text="Reset"end
end
function eZP.savePalette()
if not VPO then return end

VPO=false
TaT.save()
end
local BRq=Hwb(Tvm,212,55,418,359,Euz,13,2)
eZP.editor={presets=y6h,panel=Tvm,layer=EUi,picker=FbP,right=BRq,heading=Rh8,emblem=Dzj,
reset=BOw,done=TaO,fit=XVq("UIScale",Tvm,{Scale=1})}
Tvm.AnchorPoint=Vector2.new(0.5,0.5)
Tvm.Position=UDim2.fromScale(0.5,0.5)
local uVS=Yk8(Hwb(BRq,14,12,40,40,WmT,9,2))
local BKT=onB(BRq,"",65,9,202,45,21,Ib9,P3C)
local COA=rIk(BRq,271,12,133,"")
COA.Size=UDim2.fromOffset(133,40)
eZP.smallInputs[COA],eZP.smallInputs[BOw],eZP.smallInputs[TaO]=42,42,42
COA.TextSize=18
local function NKk()
local f8y=COA.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if f8y and f8y:upper()~=TaT.colors()[BlZ]then
LUP()
TaT.edit(BlZ,f8y)
VPO=true;eZP.queueSave()
elseif not f8y then
urY("Themes","Enter six hex digits, like #92E6B8.")
end
COA.Text="#"..TaT.colors()[BlZ]
end
eZP.revert[COA]=function()COA.Text="#"..TaT.colors()[BlZ]end
COA.FocusLost:Connect(NKk)
for Zu2,N9u in ipairs(TaT.order)do
local P28=Yk8(Hwb(FbP,2,2+(Zu2-1)*45,189,40,Euz,10,1,"TextButton"))
eZP.smallInputs[P28]=42
local RVe=Yk8(onB(P28,N9u,9,0,110,40,15,Ib9))
local iQA={}
for Mau=1,3 do iQA[Mau]=Yk8(Hwb(P28,118+(Mau-1)*22,10,19,20,ymU,5,1))end
y6h[Zu2]={button=P28,title=RVe,chips=iQA}
d6x(P28,function()
qMe(EUi)
LUP()
TaT.choose(N9u)
VPO=true;eZP.queueSave()
end)
end
for Tvl,CEa in ipairs(TaT.roles)do
local KYB=Yk8(Hwb(BRq,14+(Tvl-1)%6*66,64+math.floor((Tvl-1)/6)*48,60,42,ymU,8,1,"TextButton"))
KYB.Name=CEa
eZP.hintNames[KYB]=CEa
local aWt=Yk8(Hwb(KYB,4,4,52,34,WmT,5))
local F2V=KYB.FindFirstChildOfClass and KYB:FindFirstChildOfClass("UIStroke")
if F2V then Yk8(F2V)end
m2x[Tvl]={tile=KYB,patch=aWt,edge=F2V}
d6x(KYB,function()
qMe(EUi)
BlZ=Tvl
TaT.redraw()
end)
end
for Hmi,Zzo in ipairs({"R","G","B"})do
local pjx=({JR1,WmT,xZ5})[Hmi]
local mvb=211+(Hmi-1)*47
local Xg6=onB(BRq,Zzo,16,mvb,28,43,18,pjx,Dje)
local OD2=Hwb(BRq,54,mvb+18,279,7,ymU,4)
local Z7m=Hwb(OD2,0,0,0,7,pjx,4)
local egS=Hwb(OD2,-9,-6,19,19,Ib9,10,2)
local hx1=Yk8(egS:FindFirstChildOfClass("UIStroke"))
local Ett=onB(BRq,"",354,mvb,46,43,18,Ib9,Dje,Enum.TextXAlignment.Right)
p9v[Hmi]={value=Ett,fill=Yk8(Z7m),knob=Yk8(egS),edge=hx1,caption=Xg6,bar=OD2,role=({8,7,10})[Hmi]}
local MhF=Hwb(BRq,40,mvb,309,43,nil,0,0,"TextButton")
MhF.Name="Channel"..Zzo
MhF.Selectable=true
eZP.steps[MhF]=function(JRd)
local oXG=TaT.colors()[BlZ]
local bmw=tonumber(oXG:sub(Hmi*2-1,Hmi*2),16)
TaT.channel(Hmi,(bmw+JRd)/255)
end
MhF.InputBegan:Connect(function(JIh)
if eZP.gestureBusy()then return end
if JIh.UserInputType~=Enum.UserInputType.MouseButton1 and JIh.UserInputType~=Enum.UserInputType.Touch then return end
qMe(EUi)
AbX={input=JIh,bar=OD2,channel=Hmi}
NCH(AbX,JIh.Position.X)
end)
end
function TaT.channel(SnE,rYR)
local lc6=TaT.colors()[BlZ]
local Oz1=SnE*2-1
local k0V=lc6:sub(1,Oz1-1)..string.format("%02X",math.round(255*math.clamp(rYR,0,1)))..lc6:sub(Oz1+2)
if k0V~=lc6 then LUP();TaT.edit(BlZ,k0V);VPO=true;eZP.queueSave()end
end
local Yf5,YqS=Yx3("000000"),Yx3("FFFFFF")
local function fys(n0X)
return n0X<=0.04045 and n0X/12.92 or((n0X+0.055)/1.055)^2.4
end
local function zsw(sYX)
return 0.2126*fys(sYX.R)+0.7152*fys(sYX.G)+0.0722*fys(sYX.B)+0.05
end
local function uYG(gLO,NZr,buf)
if not TaT.edited and not eZP.values.Contrast then return gLO end
local INc,k6x=zsw(gLO),zsw(NZr)
if math.max(INc,k6x)>=math.min(INc,k6x)*(buf or 4.5)then return gLO end
return k6x>0.229 and Yf5 or YqS
end
local OCO,dfE,pH5,tLi,rgy,p4r
function TaT.positionPreset(P00,Q87)
local Apk=eZP.inPortrait and math.floor((P00-1)/2)or P00-1
local ZN2=Apk*45
local iAi=194+(eZP.inPortrait and(P00-1)%2*205 or 0)
TaT.glide(ekl,Q87,{Position=UDim2.fromOffset(iAi,12+ZN2)})
local vwj,Iit=FbP.CanvasPosition.Y,FbP.Size.Y.Offset
if ZN2<vwj or ZN2+44>vwj+Iit then FbP.CanvasPosition=Vector2.new(0,math.max(0,ZN2-math.floor(Iit/2)+22))end
end
function TaT.redraw(s4v)
local ic3=TaT.edited and"Custom"or TaT.name
if OCO~=ic3 then r1o.Text=ic3 end
local hIh=OCO~=ic3
local XZW=EUi.Visible and(hIh or BlZ~=dfE)and not AbX and 0.24 or 0
if hIh then
ZnT(TaT.symbol())
ZJW.Rotation=-32
TaT.glide(ZJW,XZW>0 and 0.34 or 0,{Rotation=0})
end
local crL=TaT.values
local tHi=uYG(crL[7],crL[3],3)
local kev,jz9=uYG(crL[5],crL[3]),uYG(crL[1],tHi)
Rh8.TextColor3=uYG(crL[5],crL[2])
vqz.TextColor3=uYG(crL[5],crL[4])
TaO.BackgroundColor3=tHi
Arf.TextColor3=jz9
ekl.BackgroundColor3=uYG(crL[7],crL[2],3)
BKT.TextColor3=kev
COA.TextColor3=uYG(crL[5],crL[1])
local TcX=hIh or tHi~=pH5 or crL[3]~=tLi or kev~=rgy or jz9~=p4r
if TcX then
Dzj.BackgroundColor3=tHi
if ZJW.GetDescendants and(hIh or tHi~=pH5 or jz9~=p4r)then
for VDn,oDU in ipairs(ZJW:GetDescendants())do
local Pzg=TaT.bindings[oDU]
if Pzg and eZP.symbols[oDU]==Dzj then TaT.refresh(oDU,Pzg)end
end
end
end
for fF5,Rnb in ipairs(y6h)do
local Pez=TaT.order[fF5]
if TcX then
if hIh and Pez==ic3 then
TaT.positionPreset(fF5,XZW)
end


Rnb.button.BackgroundColor3=Pez==ic3 and tHi or crL[3]
Rnb.title.TextColor3=Pez==ic3 and jz9 or kev
end

if not OCO or Pez=="Custom"then
local rHb=TaT.presets[Pez]or TaT.custom or TaT.colors()
for tk9,tXR in ipairs({13,7,15})do
if not s4v or hIh or s4v==tXR then Rnb.chips[tk9].BackgroundColor3=Yx3(rHb[tXR])end
end
end
end


local Ie2=not s4v or hIh or BlZ~=dfE or s4v==1 or s4v==3 or s4v==5
for aB9,MRZ in ipairs(m2x)do
if not Ie2 and aB9~=s4v then continue end
if Ie2 and MRZ.edge then
MRZ.edge.Enabled=true
MRZ.edge.Color=uYG(aB9==BlZ and crL[5]or crL[1],crL[3],3)
MRZ.edge.Thickness=aB9==BlZ and 2 or 1
MRZ.edge.Transparency=aB9==BlZ and 0 or 0.35
end
if Ie2 then MRZ.tile.BackgroundColor3=aB9==BlZ and uYG(crL[5],crL[1],3)or crL[1]end
if hIh or(not s4v and MRZ.patch.BackgroundColor3~=TaT.values[aB9])or s4v==aB9 then
TaT.glide(MRZ.patch,XZW,{BackgroundColor3=TaT.values[aB9]})
end
end
local sY1=TaT.colors()[BlZ]
if not COA:IsFocused()then COA.Text="#"..sY1 end
TaT.glide(uVS,XZW,{BackgroundColor3=TaT.values[BlZ]})
if BlZ~=dfE then BKT.Text=TaT.roles[BlZ]end
for SL0,sUV in ipairs(p9v)do
local eQt=tonumber(sY1:sub(SL0*2-1,SL0*2),16)
local gcE=math.round(eQt/255*279)
sUV.value.Text=tostring(eQt)
sUV.value.TextColor3=kev
sUV.caption.TextColor3=uYG(crL[sUV.role],crL[3])
sUV.bar.BackgroundColor3=crL[1]
sUV.fill.BackgroundColor3=uYG(crL[sUV.role],crL[1],3)
sUV.knob.BackgroundColor3=uYG(crL[5],crL[1],3)
sUV.edge.Color=uYG(crL[1],sUV.knob.BackgroundColor3,3)
TaT.glide(sUV.fill,XZW,{Size=UDim2.fromOffset(gcE,7)})
TaT.glide(sUV.knob,XZW,{Position=UDim2.fromOffset(gcE-9,-6)})
end
if(hIh or not s4v)and TaT.motion then TaT.motion()end
OCO,dfE=ic3,BlZ
pH5,tLi,rgy,p4r=tHi,crL[3],kev,jz9
end
local k5Y
TaT.editorOpen=false
function TaT.close(SIg)
if not TaT.editorOpen then return end
TaT.editorOpen=false
LUP()
qMe(EUi)
AbX=nil
EUi.Interactable=false
TaT.glide(EUi,eZP.fullEditor and 0 or 0.18,{GroupTransparency=1,Position=UDim2.fromOffset(0,89)},function()
if not TaT.editorOpen then EUi.Visible=false end
end)
aro.Visible=true
if TaT.motion then TaT.motion()end
pd3.Visible=not Ud1
if eZP.redraw then eZP.redraw()end
eZP.refocus(EUi,k5Y or ZVu)
k5Y=nil
if SIg~=true then eZP.savePalette()end
end
local function s9k()
if TaT.editorOpen then TaT.close();return end
TaT.editorOpen=true
eZP.cancelDialogs()
qMe(ZZC)
AbX,Tq4=nil,nil
aro.Visible,pd3.Visible=false,false
if not EUi.Visible then
EUi.GroupTransparency=1
EUi.Position=UDim2.fromOffset(0,94)
end
EUi.Visible,EUi.Interactable=true,true
k5Y=eZP.refocus(ZZC,TaO)
if eZP.redraw then eZP.redraw()end
TaT.glide(EUi,eZP.fullEditor and 0 or 0.26,{GroupTransparency=0,Position=UDim2.fromOffset(0,73)})
TaT.redraw()
end
d6x(ZVu,s9k)
d6x(JEp,s9k)
TaT.open=s9k
d6x(TaO,TaT.close)
d6x(BOw,function()
qMe(EUi)
if pg9 then
TaT.custom,TaT.base=pg9.custom,pg9.base or pg9.name
LUP()
TaT.choose("Custom")
VPO=true;eZP.queueSave()
return
end
if not TaT.edited then
urY("Themes","This preset is unchanged. Select Custom to reset your edits.")
return
end
pg9=TaT.snapshot()
vqz.Text="Undo"
TaT.custom,TaT.base=nil,nil
TaT.choose(TaT.name)
VPO=true;eZP.queueSave()
end)
TaT.redraw()
end)()
xY3(hLI.InputChanged:Connect(function(fT3)
local W7L=fT3.UserInputType==Enum.UserInputType.MouseMovement
if fT3.UserInputState==Enum.UserInputState.Cancel then
if fT3==t5n or(AbX and AbX.input==fT3)or(eZP.resize and eZP.resize.input==fT3)then eZP.endGesture()end
return
end
local gFf=eZP.resize
if gFf and(fT3==gFf.input or(W7L and gFf.input.UserInputType==Enum.UserInputType.MouseButton1))then
local hpm=((fT3.Position.X-gFf.x)*cMv+(fT3.Position.Y-gFf.y)*D2l)/(cMv*cMv+D2l*D2l)
eZP.values.Scale=math.clamp(math.round(100*(gFf.start+2*hpm)),75,160)
if eZP.updateControls then eZP.updateControls()end
pNK()
elseif AbX and(fT3==AbX.input or(W7L and AbX.input.UserInputType==Enum.UserInputType.MouseButton1))then
if AbX.start then
local Gww,szR=math.abs(fT3.Position.X-AbX.start.X),math.abs(fT3.Position.Y-AbX.start.Y)
if math.max(Gww,szR)<6 then return end
if szR>Gww then AbX=nil;return end
AbX.start=nil
end
if not AbX.channel and not eZP.onScreen(AbX.bar)then AbX=nil;return end
NCH(AbX,fT3.Position.X)
elseif t5n and(fT3==t5n or(W7L and t5n.UserInputType==Enum.UserInputType.MouseButton1))then
q7Z=CtP+Vector2.new(fT3.Position.X,fT3.Position.Y)-gw9;pNK()
end
end))
xY3(hLI.InputEnded:Connect(function(lqA)
local P1C=t5n or(eZP.resize and eZP.resize.input)
if P1C and(lqA==P1C or(lqA.UserInputType==Enum.UserInputType.MouseButton1 and P1C.UserInputType==lqA.UserInputType))then eZP.endGesture()end
if AbX and(lqA==AbX.input or(lqA.UserInputType==Enum.UserInputType.MouseButton1 and AbX.input.UserInputType==lqA.UserInputType))then
local dkH=AbX
AbX=nil
if dkH.start and lqA.UserInputState~=Enum.UserInputState.Cancel and eZP.onScreen(dkH.bar)
and math.abs(lqA.Position.Y-dkH.start.Y)<6 then NCH(dkH,lqA.Position.X)end
end
end))
xY3(hLI.WindowFocusReleased:Connect(function()
eZP.cancelDialogs()
eZP.blurred=true
eZP.endGesture()
AbX,Tq4=nil,nil
if xar then hfr()end
end))
xY3(hLI.WindowFocused:Connect(function()eZP.blurred=false end))
function E0m.validKey(fx0)
if not E0m.keyboardKey(fx0)then return false end
for X1v,UUl in pairs(SNx)do if UUl==fx0 then return false end end
return true
end
function E0m.keyboardKey(Csk)
if typeof(Csk)~="EnumItem"or Csk.EnumType~=Enum.KeyCode then return false end
local ZLD=Csk.Name
if Csk==Enum.KeyCode.Unknown or Csk==Enum.KeyCode.Escape or ZLD:match("^Button")
or ZLD:match("^DPad")or ZLD:match("^Thumbstick")or ZLD:match("^World")
or Csk==Enum.KeyCode.W or Csk==Enum.KeyCode.A or Csk==Enum.KeyCode.S or Csk==Enum.KeyCode.D
or ZLD=="Left"or ZLD=="Right"or ZLD=="Up"or ZLD=="Down"
or Csk==Enum.KeyCode.Return or Csk==Enum.KeyCode.Backspace or Csk==Enum.KeyCode.Tab then return false end
return true
end


do
local function vPl(dfo,mTC)
if E0m.validKey(dfo)and dfo~=mTC then return dfo end
for QlN in("J L U I O N B M H G Y T V X Z"):gmatch("%u")do
local l0H=Enum.KeyCode[QlN]
if l0H~=mTC and E0m.validKey(l0H)then return l0H end
end
return nil
end
local euf=vPl(Enum.KeyCode.P,Enum.KeyCode.K)
eZP.defaultKeys={autokey=euf,menukey=vPl(Enum.KeyCode.K,euf)}
VXc.autokey,VXc.menukey=eZP.defaultKeys.autokey,eZP.defaultKeys.menukey
end
xY3(hLI.InputBegan:Connect(function(hml,TQG)
if eZP.blurred or hml.UserInputType~=Enum.UserInputType.Keyboard then return end
if eZP.manual and eZP.manual.key(hml,TQG,Tq4)then return end
if eZP.closeCommunity and hml.KeyCode==Enum.KeyCode.Escape then eZP.closeCommunity();return end
if not OVH.Visible or not OVH.Interactable then return end
local sAw=hml.KeyCode
local pGs=hLI:GetFocusedTextBox()
if pGs then
eZP.cancelBinding()
if sAw==Enum.KeyCode.Escape and pGs:IsDescendantOf(ZZC)then
if E0m.profileOpen()then E0m.cancelProfile()else
if eZP.revert[pGs]then eZP.revert[pGs]()end
pGs:ReleaseFocus(false)
end
end
return
end
if Tq4 then
if TQG and sAw~=Enum.KeyCode.Escape then Tq4=nil;hfr();return end
if sAw~=Enum.KeyCode.Escape and sAw~=Enum.KeyCode.Unknown then
local lwW=Tq4=="menukey"and"autokey"or"menukey"
if eZP.manual and eZP.manual.bound(sAw)then urY("Controls","That key has a manual shortcut.")
elseif VXc[lwW]==sAw then urY("Controls","That key is already assigned.")
elseif not E0m.validKey(sAw)then urY("Controls","Choose a key outside movement and game controls.")
else VXc[Tq4]=sAw;eZP.saveControls()end
end
Tq4=nil;hfr()
elseif sAw==Enum.KeyCode.Escape and(eZP.cancelSearch()or E0m.cancelProfile())then return
elseif not TQG then
if xar and(sAw==Enum.KeyCode.Left or sAw==Enum.KeyCode.Right)then
local f6S=e41.SelectedObject
local Hq2=eZP.steps[f6S]
if Hq2 then
if eZP.onScreen(f6S)then Hq2(sAw==Enum.KeyCode.Left and-1 or 1);return end
end
end
if sAw==Enum.KeyCode.Escape and TaT.editorOpen then TaT.close()
elseif sAw==VXc.menukey then i4q()elseif sAw==VXc.autokey and not TaT.editorOpen and not(E0m.profileOpen and E0m.profileOpen())and not eZP.confirming then YcN(not J4c.Autoplay);hfr()end
end
end))


;(function()
local wXw,jmz=VzQ(v9l.Interface,"Appearance","palette","Motion & alerts","bell",WmT)
local RKz=Enum.TextXAlignment.Center
local function ENw(HhW,YyV)
local rha=ivZ(HhW,36,nil,"TextButton")
local guD=onB(rha,"−",HhW.w-38,0,36,35,19,WmT,GzQ,RKz)
onB(rha,YyV,5,0,HhW.w-44,35,15,WmT)
local QCb={head=rha,items={},list=HhW,title=YyV}
table.insert(eZP.sections,QCb)
HhW.section=QCb
d6x(rha,function()
QCb.closed=not QCb.closed
eZP.reflow()
end)
QCb.arrow=guD
end
local EiT={["Bottom right"]="Lower R",["Bottom left"]="Lower L",["Top right"]="Upper R",["Top left"]="Upper L"}
function eZP.displayPreference(h1o)
local vF5=eZP.values[h1o]
if h1o=="Sidebar"and eZP.small and vF5=="Labels"then return"Auto"end
if h1o=="Position"and eZP.small then return EiT[vF5]or vF5 end
return vF5
end
local function mS7(izo,jS7,AGV,tBq,jXt,slB)
local Z52=izo.section
local waB=ivZ(izo,42,dfW,"Frame")
waB.Name="Preference"..AGV
local p9K=onB(waB,jS7,10,0,108,42,15,Ib9)
local De6=onB(waB,"",161,0,83,42,14,WmT,GzQ,RKz)
for eu1,fER in ipairs({p9K,De6})do
fER.TextScaled=true
eZP.fit[fER]=XVq("UITextSizeConstraint",fER,{MinTextSize=11,MaxTextSize=fER.TextSize})
end
local function KPg(HYL)
local JRe=eZP.values[AGV]
local gIq=eZP.options[AGV]
local pj0=eZP.limits[AGV]
local z9I
if pj0 then z9I=math.clamp(JRe+HYL*tBq,pj0[1],pj0[2])
elseif gIq then z9I=gIq[(table.find(gIq,JRe)-1+HYL)%#gIq+1]
else z9I=not JRe end
if z9I==JRe then return end
eZP.values[AGV]=z9I
eZP.apply(AGV)
eZP.save()
end
local fes={}
for hvv,EeF in ipairs({-1,1})do
local niU=Hwb(waB,hvv==1 and 123 or 246,3,36,36,ymU,7,0,"TextButton")
niU.Name=(hvv==1 and"Previous"or"Next")..AGV
local ieo=eZP.limits[AGV]and(hvv==1 and"−"or"+")or(hvv==1 and"‹"or"›")
local T3x=onB(niU,ieo,0,-1,36,36,19,Ib9,GzQ,RKz)
fes[hvv]={button=niU,sign=T3x,glyph=ieo}
d6x(niU,function()KPg(EeF)end)
end
local D9S=Hwb(waB,0,0,122,42,nil,0,0,"TextButton")
D9S.Name="Adjust"..AGV
d6x(D9S,function()KPg(1)end)
eZP.controls[AGV]=function()
local lVW=eZP.displayPreference(AGV)
De6.Text=type(lVW)=="boolean"and(lVW and"On"or"Off")or tostring(lVW)..(jXt or"")
local wru=eZP.limits[AGV]
for sAz,OUP in ipairs(fes)do
local orG=not wru or lVW~=wru[sAz]
if not orG then
local bEW=fes[3-sAz].button
bEW.Selectable=true
bEW.Interactable=true
eZP.refocus(OUP.button,bEW)
end
OUP.button.Interactable=orG
OUP.button.Selectable=orG
OUP.sign.Text=orG and OUP.glyph or"·"
end
end
table.insert(Z52.items,waB)
eZP.register(izo,waB,jS7,AGV,slB,Z52,jXt)
end
local function cGg(R9W,j92,wSY,oSj)
local FAd=Ibk(R9W,j92,wSY,WmT,oSj)
table.insert(R9W.section.items,FAd)
end
ENw(wXw,"Window")
mS7(wXw,"Scale","Scale",5,"%","Fit to the viewport, up to the selected scale. Drag the lower right corner on desktop.")
mS7(wXw,"Density","Density",nil,nil,"Change spacing between controls in settings lists.")
mS7(wXw,"Sidebar","Sidebar",nil,nil,"Choose labels on wide screens or icons everywhere. Small screens use icons.")
function eZP.resetWindow()
for izr,JJV in ipairs({"Scale","Density","Sidebar","X","Y"})do eZP.values[JJV]=eZP.defaults[JJV]end
end
cGg(wXw,"Reset window layout","layers",function()
eZP.resetWindow()
eZP.apply()
eZP.save()
urY("Interface","Window centered at the default scale.")
end)
ENw(wXw,"Reading")
cGg(wXw,"Reset screen warnings","bell",function()
if eZP.manual then eZP.manual.resetWarnings()end
end)
mS7(wXw,"Body font","Typeface",nil,nil,"Choose the typeface for controls and body copy.")
mS7(wXw,"Text size","Text",5,"%","Adjust reading text. Short labels fit the available space.")
mS7(wXw,"Auto contrast","Contrast",nil,nil,"Protect text against low-contrast colors without rewriting saved swatches.")
ENw(wXw,"Surfaces")
cGg(wXw,"Themes & colors","palette",TaT.open)
mS7(wXw,"Corners","Rounding",nil,nil,"Change corners on panels and buttons.")
mS7(wXw,"Borders","Outline",nil,nil,"Adjust panel keylines without changing icon strokes.")
mS7(wXw,"Shadow","Shadow",5,"%","Set the opacity of the window shadow.")
mS7(wXw,"Transparency","Transparency",5,"%","See through the window backing. Reading surfaces stay solid.")
mS7(wXw,"Scene blur","Blur",4," px","Soften the 3D background only while the menu is open. Low power pauses blur.")
ENw(jmz,"Movement")
mS7(jmz,"Animation","Motion",nil,nil,"Reduced keeps short fades. Off stops transitions. System reduced motion takes priority.")
mS7(jmz,"Speed","Speed",25,"%","Set transition speed. Higher values make transitions shorter.")
ENw(jmz,"Notifications")
mS7(jmz,"Show","Alerts",nil,nil,"Quiet hides automatic messages. Requests and errors still receive feedback.")
mS7(jmz,"Position","Position",nil,nil,"Choose a corner for messages.")
mS7(jmz,"Duration","Duration",1," s","Set how long new messages stay visible.")
mS7(jmz,"Width","Width",20," px","Limit message width. Narrow screens always fit.")
mS7(jmz,"Stack","Stack",1,nil,"Limit concurrent notifications. Newer messages appear first.")
mS7(jmz,"Alert sound","Chime",10,"%","Volume for Twisted warnings. Use Preview to listen. Zero is silent.")
cGg(jmz,"Preview notifications","bell",function()
eZP.chime(true)
urY("Preview","Your messages appear in this corner.")
if eZP.values.Stack>1 then urY("Second message","Use × to dismiss a message early.")end
end)
ENw(jmz,"On screen")
mS7(jmz,"Hover tips","Hints",nil,nil,"Show Twisted details, compact channel names and color hints.")
mS7(jmz,"Trivia","Trivia",nil,nil,"Show Gardenview trivia while farming.")
mS7(jmz,"Route panel","Route",nil,nil,"Show the route on the Farm page when space allows and when minimized.")

function eZP.showAlerts(cPU)
for Q8j,bx1 in ipairs(eZP.sections)do
if bx1.title=="Notifications"then
bx1.closed=false
eZP.reflow()
jmz.body.CanvasPosition=Vector2.new(0,math.max(0,bx1.head.Position.Y.Offset-1))
eZP.refocus(cPU,bx1.head)
break
end
end
end
function eZP.updateControls()
for srv,b4u in pairs(eZP.controls)do b4u()end
end
function eZP.reflow()
local PlW=({Compact=2,Comfortable=10})[eZP.values.Density]or 6
for ZCJ,BRf in ipairs({wXw,jmz})do
local lAN=0
for cTW,sfQ in ipairs(eZP.sections)do
if sfQ.list~=BRf then continue end
sfQ.head.Position=UDim2.fromOffset(1,lAN+1)
sfQ.arrow.Text=sfQ.closed and"+"or"−"
lAN+=36
for HuW,EqE in ipairs(sfQ.items)do
EqE.Visible=not sfQ.closed
if sfQ.closed then continue end
EqE.Position=UDim2.fromOffset(1,lAN+1)
lAN+=EqE.Size.Y.Offset+PlW
end
end
BRf.body.CanvasSize=UDim2.fromOffset(0,lAN+4)
end
for nRP,sKD in pairs(eZP.panels)do
if not sKD.dense then continue end
local ALq=0
for OwU,Gsy in ipairs(sKD.slots)do
Gsy.Position=UDim2.fromOffset(1,ALq+1)
ALq+=Gsy.Size.Y.Offset+math.min(PlW,sKD.gap or PlW)
if PlW>6 and sKD.gap then ALq+=PlW-6 end
end
sKD.body.CanvasSize=UDim2.fromOffset(0,ALq+3)
end
end
function eZP.apply(LsG)
if not LsG or LsG=="Typeface"or LsG=="Text"then
for SAM,O2l in pairs(eZP.text)do if SAM.Parent then eZP.type(SAM,O2l)end end
end
if not LsG or LsG=="Rounding"or LsG=="Outline"then
for NUN,aH5 in pairs(eZP.corners)do if NUN.Parent then eZP.stylePart(NUN,aH5,"UICorner")end end
for eqy,aqP in pairs(eZP.borders)do if eqy.Parent then eZP.stylePart(eqy,aqP,"UIStroke")end end
end
if not LsG or LsG=="Motion"or LsG=="Speed"then
E0m.stopThemeMotion()
if eZP.reduced()then eZP.stopMotion(true)end
TaT.motion()
end
eZP.refreshEffects(LsG)
if not LsG or LsG=="Contrast"then TaT.apply()end
if not LsG or LsG=="Density"then eZP.reflow()end
if not LsG or LsG=="Route"then KsU()end
ZZC.BackgroundTransparency=eZP.values.Transparency/100
eZP.updateControls()
eZP.arrangeAlerts()
if eZP.redraw then eZP.redraw()end
if eZP.find and rRU=="Find"then eZP.find()end
end
end)()


;(function()
local fVz,Rfu=VzQ(v9l.Find,"Find a setting","search","Details","book-open",xZ5)
local dXV=ivZ(fVz,42)
local gy9=rIk(dXV,0,2,198,"")
gy9.Name="SettingsSearch"
gy9.Size=UDim2.fromOffset(198,38)
gy9.PlaceholderText="Search settings…"
TaT.set(gy9,"PlaceholderColor3",cOv)
local UnW=Hwb(dXV,204,2,77,38,dfW,7,0,"TextButton")
local oxj=onB(UnW,"Pinned",0,0,77,38,14,WmT,GzQ,Enum.TextXAlignment.Center)
local Utr=Hwb(UnW,27,32,23,2,ymU,1)
eZP.symbols[Utr]=UnW
local cl8,Nja={},{}
local dxn,R0j,bYd,jVN=nil,false,false,1
local ibN=6
local function BcM(DC9,d2a,nIt,ZUq,nla,D33,pgC)
local eKc=onB(DC9,d2a,9,nIt,Rfu.w-20,ZUq,nla,D33,pgC or GzQ)
eKc.TextWrapped=true
return eKc
end
local IqN=ivZ(Rfu,138,dfW)
local hmN=BcM(IqN,"",5,30,18,Ib9,P3C)
local vBo=BcM(IqN,"",36,26,14,WmT)
local BWh=BcM(IqN,"",62,71,14,cOv)
BWh.TextScaled=true
XVq("UITextSizeConstraint",BWh,{MinTextSize=11,MaxTextSize=15})
local function UYp(tH0)
if tH0.pref then eZP.values[tH0.key]=eZP.defaults[tH0.key]
elseif tH0.key=="menukey"or tH0.key=="autokey"then
local Hbn=eZP.defaultKeys[tH0.key]
if VXc[tH0.key=="menukey"and"autokey"or"menukey"]==Hbn then
urY("Controls","That key is already assigned. Reset both keys in Profiles.")
return false
end
VXc[tH0.key]=Hbn
else
J4c[tH0.key]=E0m.defaults[tH0.key]
if tH0.key=="SprintBoost"then E0m.resetBoost();a8H.syncStamina()end
end
return true
end
local function lrb(QbG)
if not dxn then return end
if QbG and not bYd then
bYd=true
eZP.find()
return
end
if QbG and dxn.section=="Window"then eZP.resetWindow()
elseif QbG then
for eig,lW9 in ipairs(eZP.index)do
if lW9.section==dxn.section and lW9.page==dxn.page then
if lW9.key=="menukey"or lW9.key=="autokey"then VXc.menukey,VXc.autokey=eZP.defaultKeys.menukey,eZP.defaultKeys.autokey
else UYp(lW9)end
end
end
elseif not UYp(dxn)then return end
bYd=false
if dxn.pref then eZP.apply();eZP.save()end
eZP.saveControls()
hfr()
urY("Reset",QbG and dxn.section.." restored."or dxn.title.." restored.")
eZP.find()
end
local iZS=Hwb(Rfu.body,1,4,4,22,WmT,2)
iZS.Name="SearchDestination"
iZS.Visible=false
eZP.destination=iZS
local b3R=Ibk(Rfu,"Show in menu","chevron-right",WmT,function()
if not dxn then return end
local Mte=dxn
if Mte.pref then Mte.pref.closed=false;eZP.reflow()end
YJX(Mte.page)
Mte.list.body.CanvasPosition=Vector2.new(0,math.max(0,Mte.row.Position.Y.Offset-5))
iZS.Parent=Mte.row
iZS.Position=UDim2.fromOffset(1,math.floor((Mte.row.Size.Y.Offset-22)/2))
eZP.symbols[iZS]=Mte.row
TaT.set(iZS,"BackgroundColor3",WmT)
iZS.Visible=true
if e41.SelectedObject and e41.SelectedObject:IsDescendantOf(ZZC)then
local gYC=Mte.row:IsA("GuiButton")and Mte.row or nil
if not gYC then
for pHJ,yc5 in ipairs(Mte.row:GetChildren())do
if(yc5:IsA("GuiButton")or yc5:IsA("TextBox"))and yc5.Visible
and yc5.Interactable and yc5.Selectable~=false then
gYC=yc5
break
end
end
end
e41.SelectedObject=gYC
end
end)
local Nlm=Ibk(Rfu,"Pin setting","sparkle",tOR,function()
if not dxn then return end
eZP.favorites[dxn.key]=not eZP.favorites[dxn.key]or nil
eZP.save()
bYd=false
eZP.find()
end)
local mrM=Ibk(Rfu,"Restore setting","sliders-horizontal",xZ5,function()
if bYd then lrb(true)else lrb(false)end
end)
local ENX=Ibk(Rfu,"Reset section","layers",JR1,function()

if bYd then bYd=false;eZP.find()else lrb(true)end
end)
local function WBn()
b3R.Visible,Nlm.Visible=dxn~=nil and not bYd,dxn~=nil and not bYd
local SNI=bYd and Rfu.body.Size.Y.Offset<Rfu.y
if bYd then


local lqs=math.max(0,Rfu.y-Rfu.body.Size.Y.Offset)
if Rfu.body.CanvasPosition.Y~=lqs then Rfu.body.CanvasPosition=Vector2.new(0,lqs)end
end
hmN.Visible,vBo.Visible=not SNI,not SNI
IqN.Position=UDim2.fromOffset(1,SNI and 191 or 1)
IqN.Size=UDim2.fromOffset(Rfu.w-1,SNI and 32 or 138)
BWh.Position=UDim2.fromOffset(9,SNI and 0 or 62)
BWh.Size=UDim2.fromOffset(Rfu.w-20,SNI and 32 or 71)
end
eZP.placeConfirmation=WBn
for Gcy=1,ibN do
local rpj=ivZ(fVz,36,dfW,"TextButton")
local Cek=onB(rpj,"",9,0,243,36,15,Ib9)
eZP.fitLabel(Cek)
local LqE=onB(rpj,"›",253,0,24,36,18,cOv,GzQ,Enum.TextXAlignment.Center)
local aux=Hwb(rpj,2,8,3,20,ymU,1)
eZP.symbols[aux]=rpj
Nja[Gcy]={button=rpj,title=Cek,mark=LqE,indicator=aux}
d6x(rpj,function()
dxn=cl8[jVN+Gcy-1]
Rfu.body.CanvasPosition=Vector2.zero
bYd=false
eZP.find()
end)
end
local zkf=ivZ(fVz,40)
local hIy=onB(zkf,"",50,0,181,40,14,cOv,Dje,Enum.TextXAlignment.Center)
local loI={}
for zUw,BGY in ipairs({-1,1})do
local P2o=Hwb(zkf,zUw==1 and 0 or 237,0,44,40,dfW,7,0,"TextButton")
onB(P2o,zUw==1 and"‹"or"›",0,0,44,40,20,Ib9,GzQ,Enum.TextXAlignment.Center)
loI[zUw]=P2o
d6x(P2o,function()
Rfu.body.CanvasPosition=Vector2.zero
jVN+=BGY*ibN
fVz.body.CanvasPosition=Vector2.zero
dxn,bYd=nil,false
eZP.find()
if e41.SelectedObject==P2o then e41.SelectedObject=Nja[1].button end
end)
end
function eZP.find()
eZP.confirming=bYd
if bYd then
eZP.alertGuard=Rfu.body
eZP.layoutAlerts()
elseif eZP.alertGuard==Rfu.body then
eZP.alertGuard=nil
eZP.layoutAlerts()
end
local aUe=gy9.Text:lower():match("^%s*(.-)%s*$")
local aJC=aUe:gsub("%s+","")
table.clear(cl8)
for MhJ,QWE in ipairs(eZP.index)do
if(not R0j or eZP.favorites[QWE.key])and(QWE.match:find(aUe,1,true)or QWE.compact:find(aJC,1,true))then table.insert(cl8,QWE)end
end
if jVN>#cl8 or jVN<1 then jVN=1 end
if not dxn or not table.find(cl8,dxn)then dxn=cl8[jVN]end
TaT.set(UnW,"BackgroundColor3",R0j and WmT or dfW)
TaT.set(oxj,"TextColor3",R0j and ymU or WmT)
Utr.Visible=R0j
if R0j then TaT.set(Utr,"BackgroundColor3",ymU)end
local eHr=49
for u4l,aNp in ipairs(Nja)do
local Ujd=cl8[jVN+u4l-1]
aNp.button.Visible=Ujd~=nil
if not Ujd then continue end
aNp.title.Text=Ujd.title
aNp.mark.Text=eZP.favorites[Ujd.key]and"★"or"›"
TaT.set(aNp.button,"BackgroundColor3",Ujd==dxn and WmT or dfW)
aNp.indicator.Visible=Ujd==dxn
if Ujd==dxn then TaT.set(aNp.indicator,"BackgroundColor3",ymU)end
TaT.set(aNp.title,"TextColor3",Ujd==dxn and ymU or Ib9)
TaT.set(aNp.mark,"TextColor3",Ujd==dxn and ymU or tOR)
eHr+=42
end
zkf.Position=UDim2.fromOffset(1,eHr)
fVz.body.CanvasSize=UDim2.fromOffset(0,eHr+43)
hIy.Text=#cl8>0 and("%d-%d / %d"):format(jVN,math.min(jVN+ibN-1,#cl8),#cl8)or"No results"
loI[1].Visible=jVN>1
loI[2].Visible=jVN+ibN<=#cl8
mrM.Visible,ENX.Visible=dxn~=nil,dxn~=nil
WBn()
if not dxn then
eZP.refocus(Rfu.body,UnW)
Rfu.body.CanvasSize=UDim2.fromOffset(0,145)
hmN.Text=R0j and"No pinned matches"or"No matches"
vBo.Text=""
BWh.Text=R0j and"Select Pinned again to browse every setting."
or(aUe:find("theme",1,true)or aUe:find("accent",1,true))and"Open the palette in the title bar to edit themes and colors."
or aUe:find("profile",1,true)and"Open Settings → Profiles to save, load or manage your settings."
or aUe:find("favor",1,true)and"Clear the search, choose a setting, then select Pin setting. Use Pinned to see favorites."
or aUe:find("autoplay",1,true)and"Open Farm to start or pause the farm."
or"Try a shorter word or a channel name."
return
end
Rfu.body.CanvasSize=UDim2.fromOffset(0,Rfu.y)
hmN.Text=dxn.title
vBo.Text=dxn.page.."  /  "..dxn.section
local zYP=dxn.pref and eZP.displayPreference(dxn.key)
if not dxn.pref then zYP=J4c[dxn.key]end
if VXc[dxn.key]then zYP=VXc[dxn.key].Name end
if typeof(zYP)=="Color3"then zYP="#"..zYP:ToHex()end
if dxn.suffix and type(zYP)=="number"then zYP=tostring(zYP)..dxn.suffix end
mrM:FindFirstChildOfClass("TextLabel").Text=bYd and"Confirm section reset"or"Restore setting"
BWh.Text=bYd and"Reset all settings in "..dxn.section.."?"or
("Current · "..(type(zYP)=="boolean"and(zYP and"On"or"Off")or tostring(zYP)).."\n"..dxn.help)
Nlm:FindFirstChildOfClass("TextLabel").Text=eZP.favorites[dxn.key]and"Unpin setting"or"Pin setting"
ENX:FindFirstChildOfClass("TextLabel").Text=bYd and"Cancel · "..dxn.section or"Reset "..dxn.section
end
local function T9W()
Rfu.body.CanvasPosition=Vector2.zero
jVN,dxn,bYd=1,nil,false
fVz.body.CanvasPosition=Vector2.zero
eZP.find()
end
d6x(UnW,function()R0j=not R0j;T9W()end)
gy9:GetPropertyChangedSignal("Text"):Connect(T9W)
eZP.enterSearch=function()bYd=false;eZP.find()end
function eZP.cancelSearch()
if not bYd then return false end
bYd=false
eZP.find()
return true
end
eZP.find()
end)()

local bZx
;(function()
local jOV,ufl="fxhub_dandy/configs","fxhub_dandy/recovery"
local P8F,lQZ,WEh={},{},{}
local function UPm(RYm)
local CQZ={vee_version=2}
if not RYm then
CQZ.vee_accent,CQZ.vee_theme=TaT.colors()[7],TaT.snapshot()
if E0m.snapshotPreferences then CQZ.vee_ui=E0m.snapshotPreferences()end
end
for mSu,HnF in pairs(E0m.defaults)do
if mSu=="MachineMove"or mSu=="MoveOnMachine"or(RYm and mSu=="Autoplay")then continue end
local lnk=J4c[mSu]
if typeof(HnF)=="Color3"then CQZ["dh_"..mSu]={Color=lnk:ToHex(),Transparency=0}
elseif type(HnF)=="boolean"or SS6[mSu]or type(HnF)=="string"then CQZ["dh_"..mSu]=lnk end
end
for lZF,u7N in pairs(VXc)do CQZ["dh_"..lZF]={key="Enum.KeyCode."..u7N.Name}end
return CQZ
end
local function HTI(p8N)
return type(p8N)=="string"and p8N:match("^%x%x%x%x%x%x$")
end
local function aEK(Fqu,DVR,qLi)
if Fqu==nil then return DVR end
local Zyt=type(Fqu)=="table"and type(Fqu.key)=="string"and Fqu.key:match("^Enum%.KeyCode%.(%w+)$")
if not Zyt then return end
local tPU,HrN=pcall(function()return Enum.KeyCode[Zyt]end)
if tPU and HrN and(qLi and E0m.keyboardKey(HrN)or E0m.validKey(HrN))then return HrN end
return nil
end


local function Ojm(d2I,lWC)
if type(d2I)~="string"or#d2I>65536 then return end
local GkN,rKw=pcall(hEv.JSONDecode,hEv,d2I)
if not GkN then return end
return eZP.parseProfile(rKw,lWC)
end
function eZP.parseProfile(Yro,afy)
if type(Yro)~="table"or(Yro.vee_version~=nil and Yro.vee_version~=2)then return end
local O6A,mTW={},false
local xh7={values=O6A}
for EoJ,YOl in pairs(E0m.defaults)do
local Jl2=Yro["dh_"..EoJ]
if Jl2==nil or EoJ=="MachineMove"or EoJ=="MoveOnMachine"then continue end
if type(YOl)=="boolean"and type(Jl2)=="boolean"then O6A[EoJ]=Jl2
elseif SS6[EoJ]and type(Jl2)=="number"and math.abs(Jl2)<math.huge then
O6A[EoJ]=iON(EoJ,Jl2)
if O6A[EoJ]~=Jl2 then mTW=true end
elseif typeof(YOl)=="Color3"and type(Jl2)=="table"and HTI(Jl2.Color)then O6A[EoJ]=Yx3(Jl2.Color)
elseif EoJ=="PlayMode"and(Jl2=="Extractor"or Jl2=="Distractor"or Jl2=="Survivalist"or Jl2=="AbsoluteGrind")then O6A[EoJ]=Jl2
else mTW=true end
end
if Yro.dh_autokey~=nil or Yro.dh_menukey~=nil then
local JHl=aEK(Yro.dh_autokey,VXc.autokey,afy)
local Ljr=aEK(Yro.dh_menukey,VXc.menukey,afy)
if JHl and Ljr and JHl~=Ljr then
xh7.farm,xh7.menu=JHl,Ljr
else
mTW=true
if JHl and not Ljr and JHl~=VXc.menukey then xh7.farm,xh7.menu=JHl,VXc.menukey
elseif Ljr and not JHl and Ljr~=VXc.autokey then xh7.farm,xh7.menu=VXc.autokey,Ljr end
end
end
if TaT.validSnapshot(Yro.vee_theme)then xh7.theme={vee_theme=Yro.vee_theme}
elseif Yro.vee_theme~=nil then mTW=true
elseif HTI(Yro.vee_accent)then xh7.theme={vee_accent=Yro.vee_accent}
elseif Yro.vee_accent~=nil then mTW=true end
if Yro.vee_ui~=nil then
if eZP.validSettings(Yro.vee_ui)then
xh7.ui=Yro.vee_ui
local eM9,nGU,ctR=eZP.validatePreferences(xh7.ui,false)
if ctR then mTW=true end
else mTW=true end
end
if not next(O6A)and not xh7.farm and not xh7.theme and not xh7.ui then return end
xh7.skipped=mTW
return xh7
end
local function DH5(Ord,Ab7,HnE)
local WNz=Ord.values
if Ab7 and WNz.Autoplay~=nil and not(Ord.farm or Ord.ui or Ord.theme)then
local EhR=false
for Mxl in pairs(WNz)do if Mxl~="Autoplay"then EhR=true;break end end
if not EhR then return"No settings applied. Imports skip farm state."end
end
local pxQ=Ord.skipped
Tq4,AbX=nil,nil
if Ord.ui then
local bu2,otE=E0m.restorePreferences(Ord.ui,true)
if bu2==false or otE then pxQ=true end
end


local e4a=Ord.theme and TaT.load(Ord.theme,true)
if Ord.farm then VXc.autokey,VXc.menukey=Ord.farm,Ord.menu end
local E1q=J4c.SprintBoost
for f0D,GBl in pairs(WNz)do if f0D~="Autoplay"then J4c[f0D]=GBl end end
if E1q~=J4c.SprintBoost then
if not J4c.SprintBoost then E0m.resetBoost()end
a8H.syncStamina()
end

if WNz.Autoplay~=nil and not Ab7 then
YcN(WNz.Autoplay)
if J4c.Autoplay~=WNz.Autoplay then pxQ=true end
end
if HnE then return end
eZP.saveControls()
hfr()
if Ord.theme and(not e4a or not TaT.save())then return"Theme is temporary. Check file access."end
return pxQ and"Some settings could not be applied."or(Ab7 and"Imported. Farm state unchanged."or"Profile loaded.")
end

function eZP.loadControls()
local function dKL(d9g)
if d9g.Version~=1 or d9g.vee_version~=2 or d9g.dh_Autoplay~=nil
or d9g.vee_theme~=nil or d9g.vee_accent~=nil or d9g.vee_ui~=nil then return end
local oG6=eZP.parseProfile(d9g)
if not oG6 or not next(oG6.values)then return end
return oG6
end
local vE1,mF9=eZP.settingsFile("VeesController_Controls.json",function(Gjs)
local W8c=dKL(Gjs)
return W8c~=nil,W8c and(W8c.skipped or not W8c.farm)
end)
if not Imo then return end
if vE1 then
local f8G=dKL(vE1)
if f8G then DH5(f8G,true,true)end
if type(vE1.Simple)=="boolean"then eZP.startSimple=vE1.Simple end
if type(vE1.Page)=="string"and vrw[vE1.Page]then eZP.lastPage=vE1.Page end
end
local q4B,WQK=false,false
function eZP.saveControls()
q4B=true
eZP.queueSave()
end
function eZP.flushControls()
if not q4B then return end
q4B=false
local rkN=UPm(true)
rkN.Version,rkN.Simple,rkN.Page=1,Ud1 and not eZP.resumeAdvanced,eZP.lastPage or"Farm"
if mF9(rkN)then
WQK=false
else
q4B=true
if Imo and not WQK then
WQK=true
urY("Autosave","Could not save controls locally. Check file access.")
end
end
end
end
local function qZg(crT)
local XwP=crT=="Factory"
Tq4,AbX=nil,nil
if XwP or crT=="Controls"then
VXc.autokey,VXc.menukey=eZP.defaultKeys.autokey,eZP.defaultKeys.menukey
J4c.RecordDiagnostics=E0m.defaults.RecordDiagnostics
end
if XwP or crT=="Theme"then TaT.load({vee_theme={name="Studio"}},true)end
if XwP or crT=="Interface"then E0m.resetPreferences()end
if XwP then
YcN(false)
for cvs,sFF in pairs(E0m.defaults)do
J4c[cvs]=typeof(sFF)=="table"and table.clone(sFF)or sFF
end
E0m.resetBoost()
a8H.syncStamina()
end
hfr()
if XwP or crT=="Controls"then eZP.saveControls()end
if XwP or crT=="Theme"then return TaT.save()end
return nil
end



local function tAX(pAd,uiN)
if(utf8.len(pAd)or 0)<=uiN then return pAd end
local Fl5=math.floor(uiN*0.5)
return pAd:sub(1,utf8.offset(pAd,Fl5+1)-1).."…"..pAd:sub(utf8.offset(pAd,Fl5-uiN+1))
end

local function fHj(Jn8,upn)
return#Jn8>0 and#Jn8<=(upn and 255 or 251)and utf8.len(Jn8)and not Jn8:find("[/\\:%c]")
and Jn8~="."and Jn8~=".."and not Jn8:find("^%s")and not Jn8:find("%s$")
end
local function Ngb(Fvj)
local Hwf,ENt=pcall(readfile,Fvj)
if Hwf and type(ENt)=="string"then return ENt end
return nil
end


local function a0b(Y8q)
return not Y8q:lower():match("^.+%.cfg$")
end
local function IJH(zM6)
return ufl.."/"..zM6:match("[^/]+$")
end


local qGf,bGc,U9D=false,0,0
local CYh,Id9=false,nil
local function jZV()return Imo and bGc==U9D end
local function FdN(mHf,...)
if not jZV()then return false end

if not CYh and Id9 then
CYh=true
Id9(true)
end
E0m.writers=(E0m.writers or 0)+1
local ykr=pcall(mHf,...)
eZP.writerDone()
return ykr and Imo
end
local function meR(ftt,KJN)
return FdN(writefile,ftt,KJN)and Ngb(ftt)==KJN and Imo
end
local function MOJ(UJV)
local tMp=UJV:match("^(.*)/[^/]+$")
local c87,Eit=pcall(isfile,UJV)
if c87 and type(Eit)=="boolean"then return not Eit and Ngb(UJV)==nil end


local QSM,edS,lY6=eZP.listFolder(tMp)
if not QSM or lY6 or Ngb(UJV)~=nil then return false end
for Ijl,WvB in ipairs(edS)do
local rdH=type(WvB)=="string"and WvB:match("([^/\\]+)$")
if rdH and(tMp.."/"..rdH):lower()==UJV:lower()then return false end
end
return true
end


local function YBu(WOm)
return WOm and#WOm<=65536 and not pcall(hEv.JSONDecode,hEv,WOm)
end
local opJ,dss
local function vzw(yCD,jh5)
if not Ojm(jh5)then return"Could not encode profile."end
if not fHj(yCD)then return"Enter a valid profile name."end
pcall(makefolder,"fxhub_dandy")
pcall(makefolder,jOV)
local mfe=jOV.."/"..yCD..".cfg"
pcall(makefolder,ufl)
if WEh[yCD]or(a0b(yCD)and Ojm(Ngb(ufl.."/"..yCD)))then
return"Name in use by recovery. Choose a new name."
end
if a0b(yCD)and Ojm(Ngb(jOV.."/"..yCD))then return"Name in use. Choose a new name."end
if P8F[yCD]or not MOJ(IJH(mfe))or not MOJ(mfe)then
return"Name in use or folder unavailable."
end
if not meR(mfe,jh5)then
local XXC=Ngb(mfe)
if YBu(XXC)then opJ,dss=mfe,XXC end
return"Save unverified. Retry or use a new name."
end
return nil
end
local oLR,Wkb
local function SQu(a5V,qOX,uPu,d9h)
local kxt=Ojm(qOX)
if not kxt or kxt.skipped then return"Could not encode profile."end
if not uPu or Ngb(a5V)~=uPu then return"File changed. Refresh and try again."end
if a5V==opJ and uPu==dss and MOJ(IJH(a5V))then
if Ngb(a5V)~=uPu or not meR(a5V,qOX)then return"Could not verify the new file."end
opJ,dss=nil,nil
return
end

local MoS=Ojm(uPu,true)
if not MoS or MoS.skipped then return"Invalid file. Save under a new name."end
pcall(makefolder,ufl)
local x8m=IJH(a5V)
local RDX=Ngb(x8m)
if RDX~=d9h then return"Backup changed. Refresh and try again."end
if RDX then
local QiH=Ojm(RDX,true)
if(not QiH or QiH.skipped)and not(x8m==oLR and RDX==Wkb)then
return"Backup protected. Use a new name."
end
elseif not MOJ(x8m)then return"Backup unavailable. Original unchanged."end
if not jZV()then return end
if not meR(x8m,uPu)then
local T2q=Ngb(x8m)
if YBu(T2q)then
if RDX then meR(x8m,RDX)
else oLR,Wkb=x8m,T2q end
end
return"Backup failed. Original unchanged."
end
oLR,Wkb=nil,nil
if Ngb(a5V)~=uPu then return"File changed. Refresh and try again."end
if not jZV()then return end
if not meR(a5V,qOX)then
local an2=Ngb(a5V)
if an2==uPu then return"Write failed. Original unchanged."end
if YBu(an2)and Ngb(a5V)==an2 and meR(a5V,uPu)then
return"Write failed. Original restored."
end
return"Write not verified. Check file and backup."
end
return nil
end
local function MLN(Etw,Rh0,CFP)
local LLW=IJH(Etw)
if not Rh0 or Ngb(LLW)~=CFP or Ngb(Etw)~=Rh0 or not jZV()then
return"File changed. Refresh and try again."
end
if not FdN(delfile,Etw)or not MOJ(Etw)then return"Could not verify deletion."end
if CFP then
if Ngb(LLW)~=CFP or not FdN(delfile,LLW)or not MOJ(LLW)then
return"Profile removed. Backup may remain.",true
end
elseif not MOJ(LLW)then return"Profile removed. Check backup access.",true end
return nil
end



local gqm=Ak4.w-1
local aln=ivZ(Ak4,170)
local RXz=Hwb(aln,0,0,gqm,170)
local Y2T=Hwb(aln,0,0,gqm,170,dfW,8)
Y2T.Visible=false
local D9a=Hwb(RXz,0,0,gqm,40,dfW,8)
onB(D9a,"Name",10,0,52,40,15)
local BqL=rIk(D9a,61,5,gqm-67,"Default")
BqL.Name="ProfileName"
local Be6=onB(Y2T,"",10,6,gqm-20,26,18,Ib9,P3C)
local IoZ=onB(Y2T,"",10,34,gqm-20,45,14,cOv)
IoZ.TextScaled=true
eZP.fit[IoZ]=XVq("UITextSizeConstraint",IoZ,{MinTextSize=11,MaxTextSize=16})
IoZ.TextWrapped=true
local rNE=rIk(Y2T,10,84,gqm-20,"")
rNE.Name="ProfileInput"
for rQ7,W6f in ipairs({BqL,rNE})do
W6f.ClipsDescendants=true
W6f.TextXAlignment=Enum.TextXAlignment.Left
TaT.set(W6f,"PlaceholderColor3",cOv)
XVq("UIPadding",W6f,{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})
end
function E0m.profileOpen()return Y2T.Visible or(qGf and jZV())end
local function p30(TlE)
if qGf or not Imo then return end
qGf,U9D=true,bGc
local R7q,KK6=pcall(TlE)
qGf=false
if CYh then
CYh=false
if Imo then Id9(false)end
end
if not jZV()then return end
if not R7q then urY("Profiles","Operation failed. Check file access.")
elseif KK6 then urY("Profiles",KK6)end
end
local function wLI(qM1,jkl,Y1M,WQE,emU,T1R,rol)
local Bae=Hwb(qM1,jkl,Y1M,WQE,36,T1R,7,1,"TextButton")
Bae.Name="Profile"..emU
local Tu1=onB(Bae,emU,3,0,WQE-6,36,15,(T1R==dfW or T1R==Euz)and Ib9 or ymU,GzQ,Enum.TextXAlignment.Center)

if rol==E0m.cancelProfile then d6x(Bae,rol)
else d6x(Bae,function()p30(rol)end)end
return Bae,Tu1
end
local BnK,PS0,yw8
local kSD=wLI(Y2T,10,82,gqm-20,"Use backup",Euz,function()
if yw8 then return yw8()end
return nil
end)
kSD.Visible=false
local BmW=Hwb(Y2T,10,36,gqm-20,81)
local function kyb()
BnK,yw8=nil,nil
kSD.Visible=false
qMe(Y2T)
rNE.Text=""
Y2T.Visible,RXz.Visible=false,true
eZP.refocus(Y2T,PS0 or BqL)
PS0=nil
eZP.alertGuard=nil
eZP.layoutAlerts()
end
function E0m.cancelProfile()
if CYh then return true end
bGc+=1
if not Y2T.Visible then return false end
kyb()
return true
end
local MeW,cyk=wLI(Y2T,10,124,126,"Confirm",WmT,function()
if BnK then return BnK(rNE.Text)end
return nil
end)
local BHR,lKu=wLI(Y2T,gqm-136,124,126,"Cancel",Euz,E0m.cancelProfile)
Id9=function(i9m)
BHR.Interactable=not i9m
MeW.Interactable=not i9m
lKu.Text=i9m and"Working…"or"Cancel"
end
local function sTU(PGQ,Lnl,K7A,QG7,zBC,qdC,Fa1)
if not jZV()then return end
BnK=QG7
BmW.Visible=false
yw8=nil
kSD.Visible=false
IoZ.Visible=true
Be6.Text,IoZ.Text=PGQ,Lnl
rNE.Visible=zBC~=nil
rNE.TextEditable=not Fa1
rNE.Text,rNE.PlaceholderText=zBC or"",qdC or""
IoZ.Size=UDim2.fromOffset(gqm-20,rNE.Visible and 45 or 80)
MeW.Visible=QG7~=nil
cyk.Text,lKu.Text=K7A,QG7 and"Cancel"or"Done"
TaT.set(MeW,"BackgroundColor3",(K7A=="Delete"or K7A=="Reset")and JR1 or WmT)
Y2T.Visible=true
local ZU3=eZP.refocus(RXz,BHR)
if ZU3 then PS0=ZU3 end
eZP.refocus(Y2T,BHR)
RXz.Visible=false
Ak4.body.CanvasPosition=Vector2.zero
eZP.alertGuard=Ak4.body
eZP.layoutAlerts()
if rNE.Visible and not Fa1 then
rNE:CaptureFocus()
rNE.CursorPosition=(utf8.len(rNE.Text)or 0)+1
rNE.SelectionStart=1
end
end
local function J2B()
sTU("Restore defaults","","",nil)
IoZ.Visible,BmW.Visible=false,true
end
for Ox2,amr in ipairs({"Controls","Theme","Interface","Factory"})do
local V2F=({
Controls="Restore the farm and menu keys and the diagnostics switch?",
Theme="Restore the Studio theme and clear your custom colors?",
Interface="Restore default interface preferences?",
Factory="Stop farming and restore all settings, including custom colors? Saved profiles stay intact.",
})[amr]
wLI(BmW,((Ox2-1)%2)*135,math.floor((Ox2-1)/2)*43,126,amr,amr=="Factory"and JR1 or Euz,function()
sTU("Reset "..amr:lower().." settings?",V2F,"Reset",function()
local x9V=qZg(amr)
if not jZV()then return end
kyb()
if x9V==false then return"Defaults applied. Theme is temporary."end
return amr.." defaults restored."
end)
end)
end
local DcS,WCS=1,6
local RAh=ivZ(Ak4,36)
local yxL=onB(RAh,"Reading saves…",5,0,gqm-95,36,15,cOv)
local IT5={}
local OCb=Ak4.y
local rCU,pZl,zC9,vmJ,nYA
local function LMj(sjZ)
local WCT=math.max(1,math.ceil(#lQZ/WCS))
DcS=math.clamp(DcS,1,WCT)
for Oqa,BMR in ipairs(IT5)do
local Ioe=lQZ[(DcS-1)*WCS+Oqa]
BMR[1].Visible=Ioe~=nil
BMR[2].Text=Ioe and((WEh[Ioe]and"Recover · "or"")..tAX(Ioe,WEh[Ioe]and 8 or 14))or""
BMR.name=Ioe
end
yxL.Text="Saved · "..#lQZ
Ak4.body.CanvasPosition=Vector2.new(0,sjZ and OCb-42 or 0)
local MGr=math.min(WCS,#lQZ-(DcS-1)*WCS)
local R0U=OCb+MGr*(36+(Ak4.gap or 6))
rCU.Visible=WCT>1
rCU.Position=UDim2.fromOffset(1,R0U+1)
zC9.Visible,vmJ.Visible=DcS>1,DcS<WCT
pZl.Text=DcS.." / "..WCT
Ak4.body.CanvasSize=UDim2.fromOffset(0,math.min(nYA,R0U+(WCT>1 and 42 or 0)))
end
wLI(RAh,gqm-86,0,86,"Refresh",dfW,function()
if eZP.readingProfiles then return"Still reading saves."end
E0m.spawn(bZx)
return nil
end)
for b2q=1,WCS do
local MDS=ivZ(Ak4,36,dfW,"TextButton")
local jNP=onB(MDS,"",10,0,gqm-20,36,15,Ib9)
eZP.fitLabel(jNP)
IT5[b2q]={MDS,jNP}
d6x(MDS,function()
if qGf then return end
kyb()
BqL.Text=IT5[b2q].name or""
Ak4.body.CanvasPosition=Vector2.zero
end)
end
rCU=ivZ(Ak4,36)
pZl=onB(rCU,"",87,0,gqm-174,36,15,cOv,Dje,Enum.TextXAlignment.Center)
zC9=wLI(rCU,0,0,83,"Previous",dfW,function()DcS-=1;LMj(true)end)
vmJ=wLI(rCU,gqm-83,0,83,"Next",dfW,function()DcS+=1;LMj(true)end)
nYA=Ak4.y
LMj()
yxL.Text="Reading saves…"
local function qrZ()
local z4B,wNk,KZg=eZP.listFolder(jOV)
if not Imo then return end
local EfG,Q0T,S8E={},{},{}
if z4B then
for zEe,TEP in ipairs(wNk)do
local nDn=type(TEP)=="string"and TEP:match("([^/\\]+)$")
if not nDn then continue end
local KQb=nDn:match("^(.+)%.cfg$")
local g1j=KQb or nDn
if not fHj(g1j,not KQb)then continue end
local Opv=jOV.."/"..nDn
if not KQb then

local tDC=Ojm(Ngb(Opv))
if not Imo then return end
if not tDC or tDC.values.Autoplay==nil then continue end
elseif type(isfile)=="function"then
local tXd,bCj=pcall(isfile,Opv)
if tXd and not bCj then continue end
end
if not Q0T[g1j]then table.insert(EfG,g1j)end
if KQb or not Q0T[g1j]then Q0T[g1j]=Opv end
end
end
if not Imo then return end
local ff4,YRQ=eZP.listFolder(ufl)
if not Imo then return end
if ff4 then
for eQa,OX3 in ipairs(YRQ)do
if not Imo then return end
local w1o=type(OX3)=="string"and OX3:match("([^/\\]+)$")
local RST=w1o and w1o:match("^(.+)%.cfg$")
local ZHo=RST or w1o
if ZHo and fHj(ZHo,not RST)and not Q0T[ZHo]and not S8E[ZHo]then
if not RST and not Ojm(Ngb(ufl.."/"..w1o))then continue end
S8E[ZHo]=w1o
table.insert(EfG,ZHo)
end
end
end
table.sort(EfG)
if not Imo then return end
P8F,lQZ,WEh=Q0T,EfG,S8E
LMj()

if not z4B or KZg and#lQZ==0 then yxL.Text="List unavailable"
elseif#lQZ==0 then yxL.Text="No saves yet"end
end
bZx=function()
if eZP.readingProfiles or not Imo then return end
eZP.readingProfiles=true
yxL.Text="Reading saves…"
local Z3F=pcall(qrZ)
eZP.readingProfiles=false
if Imo and not Z3F then yxL.Text="Refresh to retry"end
end
eZP.indexProfiles=bZx
local function O4d(ub8,DDX)
if not jZV()then return end
kyb()
BqL.Text=ub8
E0m.spawn(bZx)
return DDX
end
local function Ugc(hG2)
Tq4=nil
qMe(RXz)
if hG2=="Export"then
local T7i=hEv:JSONEncode(UPm())
sTU("Export current settings","Copy the selected JSON to transfer your current settings.","",nil,T7i)
return
elseif hG2=="Import"then
sTU("Import settings","Applies settings. Keeps saved profiles.","Apply",function(Qxd)
local eox=Ojm(Qxd)
if not eox then return"Invalid or unsupported profile."end
local PAn=DH5(eox,true)
if jZV()then kyb()end
return PAn
end,"","Paste JSON here")
return
elseif hG2=="Reset"then
J2B()
return
end
if eZP.readingProfiles then return"Reading saves. Try again shortly."end
local nYq=BqL.Text:match("^%s*(.-)%s*$")
if not fHj(nYq,a0b(nYq))then return"Enter a valid profile name."end
local xGt=P8F[nYq]
if not xGt and WEh[nYq]and hG2=="Load"then
xGt=jOV.."/"..WEh[nYq]
elseif not xGt and not WEh[nYq]then
local oda=jOV.."/"..nYq..".cfg"
if#nYq<=251 and Ngb(oda)then xGt=oda
elseif(hG2=="Load"or hG2=="Save")and a0b(nYq)then

local eC1=jOV.."/"..nYq
local CIl=Ojm(Ngb(eC1))
if CIl and CIl.values.Autoplay~=nil then xGt=eC1 end
end
if not jZV()then return end
end
if hG2=="Save"and not xGt then
local eIk=vzw(nYq,hEv:JSONEncode(UPm()))
if eIk then return eIk end
return O4d(nYq,"Profile created.")
end


if not xGt and hG2=="Load"then xGt=jOV.."/"..nYq..(#nYq<=251 and".cfg"or"")end
if not xGt then return"Select a saved profile first."end
local H0T=Ngb(xGt)
if hG2=="Load"then
if not jZV()then return end
local nXP=Ojm(H0T)
if nXP and not nXP.skipped then return DH5(nXP)end
local efZ=Ojm(Ngb(IJH(xGt)))
if not jZV()then return end
if nXP then
if not efZ or efZ.skipped then return DH5(nXP)end
local function qxA(bLr)
local kQ9=DH5(bLr)
if jZV()then kyb()end
return kQ9
end
sTU("Incomplete profile","Load valid settings only or use the last complete backup. Files stay intact.","Load valid",function()
return qxA(nXP)
end)
IoZ.Size=UDim2.fromOffset(gqm-20,45)
yw8=function()return qxA(efZ)end
kSD.Visible=true
return
end
if not efZ and not H0T and not P8F[nYq]and not WEh[nYq]and a0b(nYq)then
efZ=Ojm(Ngb(ufl.."/"..nYq))
end
if not efZ then return"Invalid or unreadable profile."end
sTU("Recover settings?","The current file could not be read. Load its last backup and save under a new name.","Recover",function()
local yoL=DH5(efZ)
if jZV()then kyb()end
return yoL
end)
return
end
if not H0T or#H0T>65536 then return"Unreadable or oversized profile."end
if hG2=="Save"or hG2=="Delete"then
local rwT=Ngb(IJH(xGt))
local mZy=tAX(nYq,14)
local h6C=mZy~=nYq and nYq or nil
sTU(hG2=="Save"and"Replace profile?"or"Delete profile?",mZy,hG2=="Save"and"Replace"or"Delete",function()
local TbK,PlA
if hG2=="Save"then
if Ngb(IJH(xGt))~=rwT then return"Backup changed. Refresh and try again."end
TbK=SQu(xGt,hEv:JSONEncode(UPm()),H0T,rwT)
else TbK,PlA=MLN(xGt,H0T,rwT)end
if PlA then return O4d(nYq,TbK)end
if TbK then return TbK end
return O4d(hG2=="Delete"and""or nYq,hG2=="Delete"and"Profile deleted."or"Profile saved.")
end,h6C,nil,h6C~=nil)
return
end
if not Ojm(H0T)then return"Invalid profile. Try Load to recover."end
sTU(hG2.." profile",tAX(nYq,14),hG2,function(ohX)
local M41=ohX:match("^%s*(.-)%s*$")
if Ngb(xGt)~=H0T then return"File changed. Refresh and try again."end
local sDQ=vzw(M41,H0T)
if sDQ then return sDQ end
if hG2=="Rename"then


local xXE=IJH(xGt)
local vsD=Ngb(xXE)
local GGL=ufl.."/"..M41..".cfg"
if vsD then
pcall(makefolder,ufl)
if not MOJ(GGL)or not meR(GGL,vsD)or Ngb(xXE)~=vsD then
return O4d(M41,"Copy saved. Kept original and backup.")
end
elseif not MOJ(xXE)then
return O4d(M41,"Copy saved. Cannot verify backup access.")
end
if Ngb(jOV.."/"..M41..".cfg")~=H0T or(vsD and Ngb(GGL)~=vsD)then
return O4d(nYq,"Copy changed. Kept original and backup.")
end
local gAT,cho=MLN(xGt,H0T,vsD)
if cho then return O4d(M41,"Renamed. Check original backup.")end
if gAT then return O4d(M41,"Copy saved. Original could not be removed.")end
end
return O4d(M41,hG2=="Rename"and"Profile renamed."or"Profile duplicated.")
end,hG2=="Rename"and nYq or nYq.." copy","New profile name")
return nil
end
for oO1,UK8 in ipairs({{"Save","Load","Delete"},{"Duplicate","Rename"},{"Import","Export","Reset"}})do
local sOZ=math.floor((gqm+7)/#UK8)-7
for P5W,lUg in ipairs(UK8)do
wLI(RXz,(P5W-1)*(sOZ+7),45+(oO1-1)*44,sOZ,lUg,lUg=="Save"and WmT or dfW,function()return Ugc(lUg)end)
end
end
wcc.Settings:GetPropertyChangedSignal("Visible"):Connect(function()
if not wcc.Settings.Visible then kyb()end
end)
end)()
local Pzu=Hwb(iiI,-3,223,636,209,nil,0,0,"CanvasGroup")
local MBm=Hwb(Pzu,3,4,630,203)
eZP.quick,eZP.readings={},{}

do
local function XIW(eaK,VkS,UoL,Jgn,Oac)
local xDZ=202
local cCv=Hwb(MBm,eaK*(xDZ+12),0,xDZ,105,Euz,11,2,"TextButton")
cCv.Name=UoL
local pA7=gsi(cCv,Jgn,15,14,31,Oac)
local f5i=onB(cCv,VkS,15,54,xDZ-30,37,22,Ib9,P3C)
f5i.TextScaled=true
XVq("UITextSizeConstraint",f5i,{MinTextSize=12,MaxTextSize=22})
local Azc=Hwb(cCv,xDZ-54,18,39,23,ymU,12,1)
eZP.quick[eaK+1]={button=cCv,caption=f5i,track=Azc,glyph=pA7}
local EUr=Hwb(Azc,3,3,17,17,cOv,9)
eZP.symbols[Azc]=cCv
eZP.symbols[EUr]=Azc
local Quv
table.insert(ubH,function()
local DE6=J4c[UoL]
if DE6==Quv then return end
local s4T=Quv~=nil and xar and 0.15 or 0
Quv=DE6
Jkr(Azc,s4T,{BackgroundColor3=DE6 and WmT or ymU})
Jkr(EUr,s4T,{BackgroundColor3=DE6 and ymU or cOv,Position=UDim2.fromOffset(DE6 and 19 or 3,3)})
end)
d6x(cCv,function()yEy(UoL)end)
end
XIW(0,"Infinite Stamina","SprintBoost","zap",tOR)
XIW(1,"Noclip","ManualNoclip","ghost",RDG)
XIW(2,"Low power","TrueAFK","battery-charging",WmT)
end
local g7J=Hwb(MBm,0,119,630,82,Euz,12,2)

local kM3={}
local function hpV(wCx,AWo,eDW)
local yaD=kM3[wCx]
local TBt=0
if type(AWo)=="number"and type(eDW)=="number"and eDW>0 then
TBt=math.round(132*math.clamp(AWo/eDW,0,1))
end
if yaD.width~=TBt then
Jkr(yaD.fill,yaD.width and 0.18 or 0,{Size=UDim2.fromOffset(TBt,4)})
yaD.width=TBt
end
end
for Tjg,h3e in ipairs({{"Floor","layers",RDG,RR4},{"Machines","cpu",tOR,l39},
{"Stamina","battery-charging",WmT,YX1},{"Twisteds","ghost",JR1,H6S}})do
local S5P=13+(Tjg-1)*156
local zFH={}
eZP.readings[Tjg]=zFH
if Tjg>1 then zFH.divider=Hwb(g7J,S5P-8,13,1,56,dfW)end
zFH.icon=gsi(g7J,h3e[2],S5P,13,17,h3e[3])
zFH.title=onB(g7J,h3e[1],S5P+24,8,117,26,15,cOv)
local sRz=onB(g7J,h3e[4].Text,S5P,36,144,33,17,Ib9)
zFH.value=sRz
if Tjg==2 or Tjg==3 then
local iLt=Hwb(g7J,S5P,70,132,4,ymU,2)
zFH.bar=iLt
kM3[Tjg]={fill=Hwb(iLt,0,0,0,4,h3e[3],2)}
eZP.symbols[kM3[Tjg].fill]=iLt
TaT.set(iLt,"BackgroundColor3",ymU)
TaT.set(kM3[Tjg].fill,"BackgroundColor3",h3e[3])
end

if Tjg==3 then
kM3[Tjg].value=sRz
else
h3e[4]:GetPropertyChangedSignal("Text"):Connect(function()sRz.Text=h3e[4].Text end)
end
end

local function yzE()
iMz=Hwb(OVH,0,0,266,280,ymU,14,0,"CanvasGroup")
iMz.ZIndex=3
iMz.GroupTransparency=1
B4Z=XVq("UIScale",iMz,{Scale=1})
pNK()
iMz.Name="RouteOverview"
iMz.Visible=false
local PGx=onB(iMz,"",12,13,242,35,23,WmT,P3C,Enum.TextXAlignment.Center)
local JvY=Yx3("50796B")
local kaB,brN=133,157
for PuV,kDF in ipairs({57,209})do Hwb(iMz,kDF-5,84,10,148,JvY,4)end
Hwb(iMz,57,brN-5,152,10,JvY)
local mnR={
{{{-16,11},{-16,-8},{9,-8},{13,-4},{13,11},{-16,11}},{{-10,-9},{-10,-13},{3,-13},{3,-9}},{{-10,12},{-10,15}},{{8,12},{8,15}},{{1,-6},{-3,1},{2,1},{-2,8}}},
{{{-16,8},{11,8},{16,12},{12,15},{-13,15},{-17,12},{-16,8}},{{7,8},{13,-11},{7,-11}},{{9,-14},{17,-14},{17,-10},{9,-10},{9,-14}}},
{{{-14,14},{-14,-13},{14,-13},{14,14},{-14,14}},{{0,-12},{0,14}},{{-10,-1},{-7,-4},{-4,-1}},{{4,-2},{7,1},{10,-2}}},
{{{2.0,-6.0},{1.2,-3.0},{-1.0,-0.8},{-4.0,0.0},{-7.0,-0.8},{-9.2,-3.0},{-10.0,-6.0},{-9.2,-9.0},{-7.0,-11.2},{-4.0,-12.0},{-1.0,-11.2},{1.2,-9.0},{2.0,-6.0}},{{-16,13},{-16,9},{-13,5},{-8,3},{0,3},{5,5},{8,9},{8,13}},{{7,-12},{11,-11},{14,-8},{14,-4},{11,-1}},{{10,4},{14,6},{17,10},{17,13}}},
}
for Fdh,YpB in ipairs(mnR)do
local AyR=Fdh%2==1 and 57 or 209
local C76=Fdh<=2 and 87 or 227
local Yuf=Hwb(iMz,AyR-42,C76-26,84,52,Euz,9,1)
for d78,WBl in ipairs(YpB)do
for RoB=2,#WBl do
local pJG,HNK=WBl[RoB-1],WBl[RoB]
CDe(Yuf,42+pJG[1],26+pJG[2],42+HNK[1],26+HNK[2],Ib9,2.5)
end
end
end
local zml={}
for GoB=1,10 do zml[GoB]=Hwb(iMz,0,0,0,3,WmT,2)end
local RZQ=Hwb(iMz,kaB,brN,1,1,WmT,20)
RZQ.AnchorPoint=Vector2.new(0.5,0.5)
RZQ.Visible=false
local Eg0=0
local dib=Hwb(iMz,0,0,9,9,Ib9,5,1)
dib.AnchorPoint=Vector2.new(0.5,0.5)
local rmS=XVq("NumberValue",iMz,{Value=0})
local IKx,jjO=0,0
local MJx=Hwb(iMz,0,0,266,280)
local hPP=Hwb(MJx,0,0,0,3,WmT,1)
local xbg={}
for soy,Tx5 in ipairs({117,149})do
local x5P=Hwb(MJx,0,0,0,2,cOv,1)
local CSY=Hwb(MJx,Tx5,65,16,16,ymU,8,1)
CSY.AnchorPoint=Vector2.new(0.5,0.5)
xbg[soy]={x=Tx5,arm=x5P,well=CSY,scale=XVq("UIScale",CSY,{Scale=1}),node=Hwb(CSY,4,4,8,8,cOv,4)}
end
local function EdP(ui4,SYf,efv,lOE,tCe,y96)
ui4.AnchorPoint=Vector2.new(0.5,0.5)
ui4.Position=UDim2.fromOffset((SYf+lOE)/2,(efv+tCe)/2)
ui4.Size=UDim2.fromOffset(math.sqrt((lOE-SYf)^2+(tCe-efv)^2)+1,y96)
ui4.Rotation=math.deg(math.atan2(tCe-efv,lOE-SYf))
end
local function VrG(bep)
if bep<=68 then return kaB+IKx*bep,brN end
local aHn=math.pi*4
if bep<68+aHn then
local kqX=(bep-68)/8
return kaB+IKx*(68+8*math.sin(kqX)),brN+jjO*(8-8*math.cos(kqX))
end
return kaB+IKx*76,brN+jjO*(8+bep-68-aHn)
end
local function kRH()
local LqN=math.pi*4
local MvS=68+LqN+36

local umL=MvS*math.min(rmS.Value,1)
for s3z,olK in ipairs(zml)do
local qnj=s3z==1 and 0 or 68+(s3z-2)*LqN/8
local yCf=s3z==1 and 68 or(s3z==10 and MvS or qnj+LqN/8)
olK.Visible=umL>qnj
if olK.Visible then
local HZn,v5v=VrG(qnj)
local hPu,sfg=VrG(math.min(yCf,umL))
EdP(olK,HZn,v5v,hPu,sfg,3)
end
end
local W1o,dtM=VrG(umL)
dib.Position=UDim2.fromOffset(W1o,dtM)
local mfo=rmS.Value-1
MJx.Visible=mfo>0
if MJx.Visible then
local ATI=kaB+IKx*34
EdP(hPP,ATI,87,ATI-IKx*34*math.min(mfo/0.5,1),87,3)
local F8D=math.clamp((mfo-0.5)/0.4,0,1)
for rDs,EtT in ipairs(xbg)do
EtT.arm.Visible=F8D>0
if EtT.arm.Visible then
EdP(EtT.arm,kaB,87,kaB+(EtT.x-kaB)*F8D,87-22*F8D,2)
end
EtT.well.Visible=mfo>0.9
if EtT.well.Visible then EtT.scale.Scale=math.min((mfo-0.9)*10,1)end
end
end
end
xY3(rmS.Changed:Connect(kRH))
kRH()
local function Sq9()
if urx("InElevator")then return"In elevator",-1,1,xZ5 end
if not J4c.Autoplay then return"Paused",0,0,cOv end
if SoG.routeTarget and SoG.routeTarget.Parent then
local l9N=SoG.routeTitle=="Treadmill"
local Vjs=tzv(SoG.routeTarget)
local WgM=Vjs and(l9N and"Running treadmill"or"Extracting")or SoG.routeTitle
return WgM or"Machine",l9N and 1 or-1,-1,l9N and RDG or WmT,Vjs,SoG.routeTarget
end
if SoG.routeItem and SoG.routeItem.Parent then
local GBB=SoG.routeItem.Name
local ujX=GBB:lower():find("candy",1,true)~=nil or GBB=="BonBon"
return ujX and"Going to candy"or"Picking up "..GBB:gsub("(%l)(%u)","%1 %2"),0,0,ujX and oiW or tOR
end
if Iqk:lower():find("elevator",1,true)then return Iqk,-1,1,xZ5 end
if Iqk=="Shopping"then return"Shopping",-1,1,tOR end
if Iqk=="Waiting for floor"or Iqk=="Dead / spectating"then return Iqk,0,0,cOv end
if SoG.fleeing then return"Evading",0,0,JR1 end
return"Exploring",0,0,WmT
end
local nmg=false
local Ase,qdU,zao
local bs8=0
local function zdf(SOY)
if bs8==SOY then return end
bs8=SOY
local k0F=rmS.Value
local OzQ=math.abs(math.min(SOY,1)-math.min(k0F,1))
local yvs=math.abs(math.max(SOY-1,0)-math.max(k0F-1,0))
local oYq=OzQ*(SOY>k0F and 0.75 or 0.45)+yvs*0.4
Jkr(rmS,oYq,{Value=SOY},KsU,Enum.EasingDirection.InOut)
end
KsU=function()
local bjH=eZP.values.Route and J4c.Autoplay and(not xar or(rRU=="Farm"and not TaT.editorOpen and not eZP.small))
if bjH~=nmg then
nmg=bjH
iMz.Visible=true
Jkr(iYx,0.24,{Value=bjH and 278 or 0})
Jkr(iMz,0.18,{GroupTransparency=bjH and 0 or 1},function()
iMz.Visible=nmg
end)
end
if not bjH then return end
local Sdv,dB5,ut4,fou,cA8,Ts0=Sq9()
local bGT=dB5~=IKx or ut4~=jjO or Ts0~=qdU or(Ts0==nil and Sdv~=Ase)
if bGT and rmS.Value>0 then
zdf(0)
return
end
if bGT or Sdv~=Ase then
Ase,qdU,zao=Sdv,Ts0,nil
PGx.Text=Sdv;TaT.set(PGx,"TextColor3",fou)
IKx,jjO=dB5,ut4
TaT.set(hPP,"BackgroundColor3",fou)
for pZW,Wby in ipairs(zml)do TaT.set(Wby,"BackgroundColor3",fou)end
end
RZQ.Visible=Sdv=="Exploring"and not eZP.reduced()
if RZQ.Visible and os.clock()>=Eg0 then
Eg0=os.clock()+2
Jkr(RZQ,0,{Size=UDim2.fromOffset(8,8),BackgroundTransparency=0.45})
Jkr(RZQ,1,{Size=UDim2.fromOffset(30,30),BackgroundTransparency=1})
end
if cA8 then
local lui=math.clamp(IU0(Ts0),0,1)
if lui~=zao then
zao=lui
for lpW,dAr in ipairs(xbg)do
Jkr(dAr.node,0.18,{BackgroundColor3=cOv:Lerp(fou,math.clamp(lui*2-lpW+1,0,1))})
end
end
end
if cA8 and rmS.Value>=1 then
zdf(2)
else
zdf(dB5==0 and 0 or 1)
end
end
table.insert(ubH,KsU)
end
yzE()
local P25=Hwb(oLC,0,17,163,36,ymU,10,1)
local BhJ,iNi,gUV={},{},{}
eZP.lastPage="Farm"
local PIL=XVq("NumberValue",ZZC,{Name="AdvancedAmount",Value=0})
local tNJ="discord.gg/4vmQzwzvUD"

local J0w=Hwb(ZZC,14,84,636,49,nil,0,0,"CanvasGroup")
local HgC=Hwb(J0w,3,3,432,43,Euz,10,1,"TextButton")
local Qyk=Hwb(J0w,447,3,186,43,Euz,10,1,"TextButton")
Qyk.Name="DiscordBanner"
gsi(HgC,"sliders-horizontal",14,11,21,WmT)
gsi(Qyk,"radio",12,11,21,tOR)
eZP.exploreText=onB(HgC,"Explore advanced controls  ›",46,0,375,43,16,Ib9)
eZP.hintNames[HgC]="Open Advanced"
eZP.communityText=onB(Qyk,"Community  ›",41,0,135,43,16,WmT,GzQ,Enum.TextXAlignment.Center)
eZP.farmFit=XVq("UIScale",v9l.Farm,{Scale=1})
eZP.routine=aqH
eZP.feed=FDY


function eZP.layout(wmq,HUv)
local nAO=E0m.smallView(HUv)
local n9M=nAO or eZP.values.Sidebar=="Icons"
local zAu=eZP.tight and 50 or n9M and 64 or 184
local g4G=eZP.slim and 328 or nAO and math.clamp(math.floor((HUv.Y-14)/0.9),370,581)or 581
eZP.compact=n9M
if eZP.small~=nAO then
eZP.small=nAO
eZP.controls.Sidebar()
eZP.controls.Position()
if rRU=="Find"and eZP.find then eZP.find()end
end
cMv,D2l=664+(zAu-2)*wmq,g4G+(eZP.slim and 0 or 3*wmq)
if eZP.inPortrait then return end
if eZP.lastHeight==g4G and eZP.lastCompact==n9M then return end
eZP.lastHeight,eZP.lastCompact=g4G,n9M
pd3.Size=UDim2.fromOffset(zAu,g4G-(eZP.slim and 54 or 72))
FPN.Size=UDim2.fromOffset(2,g4G-(eZP.slim and 54 or 72))
QhT.Visible=not n9M
for cAo,gGM in ipairs(XJZ)do
gGM.bar.Visible=true
gGM.bar.Position=UDim2.fromOffset(n9M and 12 or 18,Oct(gGM.index)-11)
gGM.bar.Size=UDim2.fromOffset(n9M and zAu-24 or 148,2)
end
for CeW,ryi in pairs(vrw)do
local fb5=Oct(ryi.index)
ryi.button.Size=UDim2.fromOffset(eZP.tight and 40 or n9M and 44 or 154,38)
ryi.button.Position=UDim2.fromOffset(eZP.tight and 4 or n9M and 9 or 14,fb5)
ryi.title.Visible=not n9M
ryi.mark.Position=UDim2.fromOffset(n9M and 0 or 143,10)
ryi.icon.Position=UDim2.fromOffset(eZP.tight and 10 or n9M and 12 or 10,9)
end
pd3.CanvasSize=UDim2.fromOffset(0,Oct(#Pk0)+38+(n9M and 14 or 42))
eZP.revealTab()
local MwG=581-g4G-(eZP.slim and 26 or 0)
for Njw,LSH in pairs(wcc)do
LSH.Size=UDim2.fromOffset(638,489-MwG)
end
for v5U,e5V in pairs(eZP.panels)do
local hGA=e5V.baseHeight-MwG+((eZP.slim and e5V.page=="Farm")and 52 or 0)
v5U.Size=UDim2.fromOffset(v5U.Size.X.Offset,hGA)
e5V.body.Size=UDim2.fromOffset(e5V.body.Size.X.Offset,hGA-e5V.body.Position.Y.Offset-8)
end
O52.Size=UDim2.fromOffset(636,269-MwG+(eZP.slim and 52 or 0))


local zgD=g4G>=490
local TUR=math.min(1,(g4G-(eZP.slim and 70 or 102)-(zgD and 56 or 0))/359)
eZP.deckRatio=eZP.shortWide and 1 or TUR
eZP.hasHint=zgD
local uHm=g4G<408 or eZP.tight
eZP.fullEditor=uHm
eZP.editor.fit.Scale=math.min(1,(g4G-(uHm and 4 or 76))/((eZP.shortWide or eZP.tight)and 359 or 415))
eZP.editor.layer.AnchorPoint=Vector2.new(0,uHm and 73/g4G or 0)
eZP.editor.layer.Size=UDim2.new(1,0,1,uHm and 0 or-73)
if eZP.reflow then eZP.reflow()end
end



;(function()
local Yuv={}
local bPw=XVq("UIScale",P25,{Scale=1})
local XH6=XVq("UIScale",Vkg,{Scale=1})
local PxX=XVq("UIScale",miV,{Scale=1})
local function LWd(jiX,uj5,FrH)
local gVU=Yuv[jiX]
if not gVU then gVU={};Yuv[jiX]=gVU end
if gVU[uj5]==nil then gVU[uj5]=jiX[uj5]end
jiX[uj5]=FrH
end
local function ZAj(glt,Pur,pOT,VRu,Z9S)
if Pur then LWd(glt,"Position",UDim2.fromOffset(Pur,pOT))end
if VRu then LWd(glt,"Size",UDim2.fromOffset(VRu,Z9S))end
end
local function K9U(OqP)
return OqP.X>0 and OqP.X<620
and(OqP.Y>OqP.X or(OqP.X<480 and(OqP.Y-4)*712>=(OqP.X-4)*464)or(OqP.X<561 and OqP.Y>=418))
end


local sxg={height=728,step=69,quick=58,meters=162,pitch=77,value=36,bar=70,tabs=61,tab=51,hint=55,divider=56,mark=16}
local jLH={height=632,step=51,quick=45,meters=128,pitch=62,value=23,bar=56,tabs=53,tab=46,hint=47,divider=48,mark=14}
local GhC={height=540,step=47,quick=42,meters=100,pitch=50,value=17,bar=45,tabs=43,tab=38,hint=0,divider=38,mark=10}
local function SGR(L2u)
if L2u.Y<490 then return GhC end
return L2u.Y<590 and jLH or sxg
end
local function Fa2()
local cxX=table.find(TaT.order,TaT.edited and"Custom"or TaT.name)
if cxX then TaT.positionPreset(cxX,0)end
end
local function S46()
for V3S,GOd in pairs(eZP.smallInputs)do
local kcR=V3S.Size
local GvX=(eZP.tight or eZP.micro)and GOd==32 and 36 or GOd
if V3S.Parent and(eZP.slim or eZP.micro or GOd==32)and kcR.Y.Offset<GvX then
if GvX==36 then
local clU=V3S.Position
LWd(V3S,"Position",UDim2.new(clU.X.Scale,clU.X.Offset,clU.Y.Scale,clU.Y.Offset-2))
end
LWd(V3S,"Size",UDim2.new(kcR.X.Scale,kcR.X.Offset,0,GvX))
end
end
end
local function okH()
LWd(bPw,"Scale",1.07)
LWd(XH6,"Scale",1.11)
ZAj(wrK,17,4)
ZAj(wbM,78,-2)
ZAj(Cnl,79,34)
ZAj(eXs,0,34)
ZAj(hC2,0,52)
LWd(LGn,"Size",UDim2.new(1,-409,0,52))
ZAj(xRx,18,84,164,46)
S46()
end



local function iAh(VhC)
local JhD=VhC and 46 or 57
local Vl8=VhC and 54 or 61
local NKC=JhD+9
ZAj(Pzu,-3,219,636,NKC+Vl8+8)
ZAj(MBm,3,4,630,NKC+Vl8)
for unX,Bek in ipairs(eZP.quick)do
ZAj(Bek.button,(unX-1)*214,0,202,JhD)
LWd(Bek.glyph,"Visible",false)
ZAj(Bek.caption,11,math.floor((JhD-37)/2),136,37)
ZAj(Bek.track,153,math.floor((JhD-23)/2))
end
ZAj(g7J,0,NKC,630,Vl8)
for Ftc,Q9S in ipairs(eZP.readings)do
local Bxe=13+(Ftc-1)*156
ZAj(Q9S.icon,Bxe,VhC and 5 or 8)
ZAj(Q9S.title,Bxe+24,VhC and 1 or 4,117,24)
ZAj(Q9S.value,Bxe,VhC and 20 or 24,144,26)
if Q9S.bar then ZAj(Q9S.bar,Bxe,Vl8-8)end
if Q9S.divider then ZAj(Q9S.divider,Bxe-8,6,1,Vl8-12)end
end
end
function eZP.shortFarm(n0V)
if not eZP.slim then return end
local vro=n0V>=0.5
if vro==eZP.shortHero then return end
eZP.shortHero=vro
LWd(eZP.heroLeft,"Visible",not vro)
LWd(eZP.heroRight,"Visible",not vro)
if vro then
ZAj(A4D,nil,nil,630,89)
LWd(A4D,"ClipsDescendants",true)
LWd(PxX,"Scale",0.64)
ZAj(miV,501,1)
ZAj(YmG,234,9,160,21)
if eZP.heroModeBtn then ZAj(eZP.heroModeBtn,86,9,140,21)end
ZAj(bk1,nil,nil,251,48)
LWd(bk1,"TextSize",32)
ZAj(xRx,290,4,164,42)
ZAj(eZP.decisionHost,290,46,205,42)
for gmd,eor in ipairs(eZP.decision)do ZAj(eor,nil,nil,204,eor.Size.Y.Offset)end
ZAj(eZP.thinkBar,0,95,630,44)
ZAj(eZP.thinkFxClip,0,0,630,44)
ZAj(O52,-3,147)
else
ZAj(A4D,nil,nil,630,141)
LWd(A4D,"ClipsDescendants",false)
LWd(PxX,"Scale",1)
ZAj(miV,450,5)
ZAj(YmG,234,9,180,21)
if eZP.heroModeBtn then ZAj(eZP.heroModeBtn,86,9,140,21)end
ZAj(bk1,nil,nil,405,48)
LWd(bk1,"TextSize",41)
ZAj(xRx,18,84,164,46)
ZAj(eZP.decisionHost,198,86,245,42)
for YsQ,TQs in ipairs(eZP.decision)do ZAj(TQs,nil,nil,245,TQs.Size.Y.Offset)end
ZAj(eZP.thinkBar,0,155,630,54)
ZAj(eZP.thinkFxClip,0,0,630,54)
LWd(eZP.thinkMeta,"Visible",true)
ZAj(eZP.thinkMeta,148,7,260,22)
ZAj(eZP.thinkPill,502,7,112,22)
ZAj(eZP.thinkTrack,16,38,598,5)
ZAj(eZP.thinkHit,10,29,610,24)
for fvj,S1K in ipairs(eZP.thinkTicks)do
local Z51=math.round(((fvj-1)/3)*598)-1
ZAj(S1K,math.clamp(Z51,0,596),-2,2,9)
end
ZAj(O52,-3,223)
end
end
function eZP.prepareLayout(bFm)
local i0z=K9U(bFm)and bFm.Y<421
local ds0=not i0z and bFm.Y<384 and bFm.X>bFm.Y
local OfU=ds0 and bFm.Y<330
local JYv=bFm.X<562 and bFm.X>bFm.Y and not K9U(bFm)
if eZP.inPortrait and K9U(bFm)and eZP.micro==i0z and eZP.phoneLayout==SGR(bFm)then return end
if not eZP.inPortrait and OfU==(eZP.slim==true)and eZP.shortWide==ds0 and eZP.tight==JYv and eZP.micro==i0z then return end
eZP.slim,eZP.shortWide,eZP.tight=OfU,ds0,JYv
eZP.micro=i0z
eZP.shortHero=nil
eZP.inPortrait,eZP.phoneLayout=false,nil
for JoI,p5U in pairs(Yuv)do
for QXw,mpW in pairs(p5U)do JoI[QXw]=mpW end
end
table.clear(Yuv)
eZP.lastHeight=nil
if OfU then okH()end
if JYv then

LWd(bPw,"Scale",1.14)
LWd(XH6,"Scale",1.14)
LWd(Cnl,"TextSize",15)
end
if JYv or i0z then
for paA,mFG in ipairs(Zgh.slots)do
ZAj(mFG,nil,nil,mFG.Size.X.Offset,36)
for dCV,y1Y in ipairs(mFG:GetChildren())do
if y1Y:IsA("GuiObject")then
local xck=y1Y.Position
LWd(y1Y,"Position",UDim2.new(xck.X.Scale,xck.X.Offset,xck.Y.Scale,xck.Y.Offset+2))
end
end
end
if JYv and not OfU then S46()end
end
if ds0 then iAh(OfU)end
if ds0 or JYv then


local Kfw=eZP.editor
ZAj(Kfw.panel,nil,nil,630,359)
ZAj(Kfw.heading,nil,nil,162,45)
LWd(Kfw.heading,"Text","Themes")
LWd(Kfw.emblem,"Visible",false)
ZAj(Kfw.picker,0,51,205,253)
ZAj(Kfw.right,212,0)
ZAj(Kfw.reset,1,315,96,42)
ZAj(Kfw.done,105,315,96,42)
for jxF,gqZ in ipairs({Kfw.reset,Kfw.done})do
ZAj(gqZ:FindFirstChildOfClass("TextLabel"),0,0,96,42)
end
end
Fa2()
end
local function jKu(vNn)
local FJN=eZP.editor
eZP.fullEditor=false
FJN.layer.AnchorPoint=Vector2.zero
FJN.layer.Size=UDim2.new(1,0,1,-73)
ZAj(FJN.panel,nil,nil,418,vNn==GhC and 512 or 626)
LWd(FJN.fit,"Scale",vNn==GhC and 0.86 or 0.89)
ZAj(FJN.heading,nil,nil,172,45)
LWd(FJN.heading,"Text","Themes")
LWd(FJN.emblem,"Visible",false)
ZAj(FJN.reset,202,2)
ZAj(FJN.done,308,2)
ZAj(FJN.picker,3,53,412,vNn==GhC and 91 or 184)
LWd(FJN.picker,"CanvasSize",UDim2.fromOffset(0,math.ceil(#TaT.order/2)*45+3))
for P7W,d9o in ipairs(FJN.presets)do
ZAj(d9o.button,2+(P7W-1)%2*205,2+math.floor((P7W-1)/2)*45)
if vNn==GhC then
ZAj(d9o.title,nil,nil,128,40)
for cJm,fwD in ipairs(d9o.chips)do ZAj(fwD,136+(cJm-1)*16,11,13,18)end
end
end
ZAj(FJN.right,0,vNn==GhC and 151 or 252)
Fa2()
end
local function y2k(Syl)
local ayu=Syl~=sxg
ZAj(J0w,14,ayu and 130 or 137,372,49)
ZAj(HgC,nil,nil,198,43)
ZAj(Qyk,212,3,157,43)
LWd(eZP.exploreText,"Text","All controls  ›")
ZAj(eZP.exploreText,nil,nil,145,43)
ZAj(eZP.communityText,36,0,119,43)
local upp=Syl.step
local jvz=upp*3+Syl.meters
if eZP.thinkBar then
ZAj(eZP.thinkBar,0,151,366,48)
ZAj(eZP.thinkFxClip,0,0,366,48)
ZAj(eZP.thinkMeta,0,0,0,0)
LWd(eZP.thinkMeta,"Visible",false)
ZAj(eZP.thinkPill,248,6,106,22)
ZAj(eZP.thinkTrack,14,35,338,5)
ZAj(eZP.thinkHit,8,25,350,22)
for Wvz,Y51 in ipairs(eZP.thinkTicks)do
local WxQ=math.round(((Wvz-1)/3)*338)-1
ZAj(Y51,math.clamp(WxQ,0,336),-2,2,9)
end
end
ZAj(Pzu,-3,211,372,jvz+8)
ZAj(MBm,3,4,366,jvz)
for D4Z,BsH in ipairs(eZP.quick)do
ZAj(BsH.button,0,(D4Z-1)*upp,366,Syl.quick)
ZAj(BsH.caption,60,math.floor((Syl.quick-37)/2),232,37)
ZAj(BsH.track,309,math.floor((Syl.quick-23)/2))
if ayu then ZAj(BsH.glyph,15,math.floor((Syl.quick-31)/2))end
end
ZAj(g7J,0,upp*3,366,Syl.meters)
for Zt1,Mhe in ipairs(eZP.readings)do
local eem=21+(Zt1-1)%2*179
local uK4=math.floor((Zt1-1)/2)*Syl.pitch
ZAj(Mhe.icon,eem,uK4+(ayu and 6 or 13))
ZAj(Mhe.title,eem+24,uK4+(ayu and 1 or 8))
ZAj(Mhe.value,eem,uK4+Syl.value)
if Mhe.divider then
LWd(Mhe.divider,"Visible",Zt1%2==0)
ZAj(Mhe.divider,eem-18,uK4+(ayu and 6 or 13),1,Syl.divider)
end
if Mhe.bar then ZAj(Mhe.bar,eem,uK4+Syl.bar)end
end
LWd(A4D,"ClipsDescendants",true)
LWd(PxX,"Scale",0.58)
LWd(eZP.heroLeft,"Visible",false)
LWd(eZP.heroRight,"Visible",false)
LWd(bk1,"TextSize",25)
ZAj(bk1,nil,nil,192,48)
ZAj(YmG,228,9,92,21)
if eZP.heroModeBtn then ZAj(eZP.heroModeBtn,86,9,134,21)end
if eZP.fact then ZAj(eZP.fact,nil,nil,188,52)end
end
local function yfL(Qje)
local dgH=(sxg.height-Qje.height)/2
for lVs,RpA in pairs(wcc)do
if lVs~="Farm"then RpA.Size=UDim2.fromOffset(320,588-dgH*2)end
end
for fIM,zP5 in pairs(eZP.panels)do
local DXL=fIM.Parent==O52
local FBn=fIM.Position.X.Offset>200
local zgb=DXL and(FBn and 219-dgH or 4)or(FBn and 294-dgH or 0)
local hWe=(DXL and 203 or 282)-dgH

if Qje==GhC and zP5.page=="Settings"then
hWe+=FBn and 44 or-44
if FBn then zgb-=44 end
end
local XXv=DXL and(FBn and 12 or 0)or 0
ZAj(fIM,XXv,zgb,fIM.Size.X.Offset,hWe)
zP5.body.Size=UDim2.fromOffset(zP5.body.Size.X.Offset,hWe-zP5.body.Position.Y.Offset-8)
end
ZAj(O52,-3,211,326,422-dgH*2)
pd3.Size=UDim2.fromOffset(64,586-dgH*2)
FPN.Size=UDim2.fromOffset(2,586-dgH*2)
pd3.CanvasSize=UDim2.fromOffset(0,Qje.tabs*(#Pk0-1)+Qje.tab+16)
pd3.CanvasPosition=Vector2.zero
LWd(QhT,"Visible",false)
for XDu,fnV in ipairs(XJZ)do LWd(fnV.bar,"Visible",false)end
for TTn,vQp in pairs(vrw)do
local Wuj=8+(vQp.index-1)*Qje.tabs
vQp.button.Size=UDim2.fromOffset(49,Qje.tab)
vQp.button.Position=UDim2.fromOffset(8,Wuj)
LWd(vQp.title,"Visible",false)
vQp.icon.Position=UDim2.fromOffset(14,math.floor((Qje.tab-19)/2))
vQp.mark.Position=UDim2.fromOffset(0,Qje.mark)
end
end
function eZP.portrait(fY9,WNX)
if not K9U(WNX)then return end


local z7D=SGR(WNX)
local ODe=eZP.micro
cMv,D2l=400,z7D.height-(ODe and 76 or 0)
if not eZP.inPortrait then
eZP.inPortrait,eZP.phoneLayout=true,z7D
eZP.endGesture()
LWd(bPw,"Scale",ODe and 1.06 or 1.26)
LWd(XH6,"Scale",ODe and 1.07 or 1.28)
if ODe then

for NLa,Ja7 in ipairs({wrK,wbM,Cnl})do LWd(Ja7,"Visible",false)end
ZAj(eXs,0,34)
ZAj(hC2,0,52)
ZAj(LGn,nil,nil,21,53)
ZAj(Vkg,nil,nil,101,34)
for VeS,ECh in ipairs(BhJ)do
ZAj(ECh,ECh.Position.X.Offset,1,ECh.Size.X.Offset,34)
end
else ZAj(LGn,nil,nil,284,69)end
y2k(z7D)
yfL(z7D)
S46()
jKu(z7D)
if ODe then
eZP.fullEditor=true
eZP.editor.layer.AnchorPoint=Vector2.new(0,73/D2l)
eZP.editor.layer.Size=UDim2.fromScale(1,1)
end
end
eZP.farmFit.Scale=1
wbM.TextSize=23
wbM.Size=UDim2.fromOffset(210,37)
Cnl.Size=UDim2.fromOffset(210,15)
oLC.Size=UDim2.fromOffset(cMv,ODe and 53 or 71)
eXs.Size=UDim2.fromOffset(cMv,19)
hC2.Size=UDim2.fromOffset(cMv,3)
P25.Position=ODe and UDim2.fromOffset(22,7)or UDim2.fromOffset(17,82)
Vkg.Position=ODe and UDim2.fromOffset(200,9)or UDim2.fromOffset(253,84)
TaT.shortcut.Position=ODe and UDim2.fromOffset(314,8)or UDim2.fromOffset(cMv-102,17)
lLj.Position=ODe and UDim2.fromOffset(356,8)or UDim2.fromOffset(cMv-56,17)
J0w.Visible=z7D~=GhC and fY9<0.5 and not TaT.editorOpen
local TN7=z7D.hint
aro.Position=UDim2.fromOffset(63*fY9,(ODe and-26 or 50)+TN7*(1-fY9))
pd3.Position=UDim2.fromOffset(-64*(1-fY9),ODe and 54 or 129)
FPN.Position=UDim2.fromOffset(64*fY9-2,ODe and 54 or 129)
wcc.Farm.Size=UDim2.fromOffset(374-48*fY9,z7D.height-140-TN7*(1-fY9))
v9l.Farm.Position=UDim2.fromOffset(4,4)
local Arb=366-52*fY9
ZAj(A4D,nil,nil,Arb,141)
ZAj(miV,Arb-100,8)
for YGt,Bil in ipairs(eZP.decision)do
ZAj(Bil,nil,nil,Arb-208,Bil.Size.Y.Offset)
end
end
end)()
local function mON()
eZP.hint(nil,false)
local Ajj=PIL.Value
local Pbg=OVH.AbsoluteSize
eZP.prepareLayout(Pbg)
eZP.layout(Ajj,Pbg)
eZP.shortFarm(Ajj)
local TCH=eZP.tight and 50 or eZP.compact and 64 or 184
local QX8=eZP.deckRatio+(1-eZP.deckRatio)*Ajj
eZP.farmFit.Scale=QX8
v9l.Farm.Position=UDim2.fromOffset(4+315*(1-QX8),4)
wcc.Farm.Size=UDim2.fromOffset(638,math.max(489-(584-D2l)+(eZP.slim and 29 or 0),(eZP.shortWide and 344 or 425)*QX8+8))
J0w.GroupTransparency=math.min(1,Ajj*2)
J0w.Visible=Ajj<0.5 and eZP.hasHint
wbM.TextSize=math.round((eZP.tight and 18 or eZP.slim and 20 or 22)+(eZP.tight and 5 or eZP.compact and 3 or 7)*Ajj)
ZZC.Size=UDim2.fromOffset(cMv,D2l)
oLC.Size=UDim2.fromOffset(cMv,eZP.slim and 53 or 71)
eXs.Size=UDim2.fromOffset(cMv,19)
hC2.Size=UDim2.fromOffset(cMv,3)
local OuY=cMv-(eZP.tight and 421 or eZP.slim and 404 or 382)
local DQs=OuY-14
if not eZP.inPortrait then
LGn.Size=UDim2.fromOffset(math.max(0,OuY-8),eZP.slim and 52 or 69)
end
wbM.Size=UDim2.fromOffset(DQs-78,37)
Cnl.Size=UDim2.fromOffset(DQs-79,15)
P25.Position=UDim2.fromOffset(OuY,eZP.slim and 7 or 17)
Vkg.Position=UDim2.fromOffset(cMv-(eZP.tight and 225 or eZP.slim and 221 or 211),eZP.slim and 9 or 19)
TaT.shortcut.Position=UDim2.fromOffset(cMv-102,eZP.slim and 8 or 17)
lLj.Position=UDim2.fromOffset(cMv-56,eZP.slim and 8 or 17)
aro.Position=UDim2.fromOffset((TCH-1)*Ajj,eZP.slim and-26 or(eZP.hasHint and 56 or 0)*(1-Ajj))
pd3.Position=UDim2.fromOffset(-TCH*(1-Ajj),eZP.slim and 55 or 73)
pd3.Visible=Ajj>0 and not TaT.editorOpen
FPN.Position=UDim2.fromOffset(TCH*Ajj-2,eZP.slim and 55 or 73)
FPN.Visible=pd3.Visible
pd3.ScrollBarImageTransparency=Ajj>0 and 0.25 or 1
O52.Visible=Ajj>0
O52.GroupTransparency=math.min(1,(1-Ajj)*2)
Pzu.Visible=Ajj<1
Pzu.GroupTransparency=math.min(1,Ajj*2)
eZP.grip.Visible=not eZP.small and not TaT.editorOpen
if eZP.portrait then eZP.portrait(Ajj,Pbg)end


local TTe=TaT.editorOpen and eZP.inPortrait
local jKo=TaT.editorOpen and eZP.fullEditor
if jKo then
eZP.refocus(oLC,eZP.editor.done)
elseif TTe then
eZP.refocus(P25,eZP.editor.done)
eZP.refocus(Vkg,eZP.editor.done)
end
oLC.Interactable=not jKo
P25.Interactable=not TTe
Vkg.Interactable=not TTe
if eZP.confirming then eZP.placeConfirmation()end
eZP.location()
pNK()
end
eZP.redraw=mON
xY3(PIL.Changed:Connect(mON))
local function XxQ(mfJ)
TaT.close(true)
if rRU and Ud1==mfJ then eZP.savePalette();return end
local fNL=rRU==nil
if not fNL then eZP.resumeAdvanced=nil end
Ud1=mfJ
Tq4,AbX=nil,nil
pd3.Interactable=not Ud1
O52.Interactable=not Ud1
Pzu.Interactable=Ud1
YJX(Ud1 and"Farm"or eZP.lastPage)
if not fNL then eZP.saveControls()end
Jkr(PIL,fNL and 0 or 0.36,{Value=Ud1 and 0 or 1},mON)
for VuX,WuA in ipairs(BhJ)do
local flC=(VuX==1)==Ud1
TaT.set(WuA,"BackgroundColor3",flC and WmT or ymU)
TaT.set(iNi[VuX],"TextColor3",flC and ymU or Ib9)
gUV[VuX].Visible=flC
if flC then TaT.set(gUV[VuX],"BackgroundColor3",ymU)end
end
pNK()
eZP.savePalette()
end
function eZP.switchMode(Qrf)
if not Qrf and Ud1 and eZP.manual then
eZP.manual.requestAdvanced()
else
XxQ(Qrf)
end
end
d6x(HgC,function()eZP.switchMode(false);eZP.refocus(HgC,BhJ[2])end)
for pZV,Tzo in ipairs({"Simple","Advanced"})do
local QTe,y3j=pZV==1 and 3 or 75,pZV==1 and 69 or 85
local pSZ=Hwb(P25,QTe,2,y3j,32,ymU,7,0,"TextButton")
BhJ[pZV]=pSZ
local u7S=Hwb(pSZ,math.floor(y3j/2)-8,27,16,2,ymU,1)
eZP.symbols[u7S]=pSZ
gUV[pZV]=u7S
iNi[pZV]=onB(pSZ,Tzo,3,1,y3j-6,30,15,Ib9,GzQ,Enum.TextXAlignment.Center)
if pZV==2 then eZP.modeCaption=iNi[pZV];pSZ.Name="Advanced"end
d6x(pSZ,function()eZP.switchMode(pZV==1)end)
end

local function OvP()
if not OVH.Interactable then return end
OVH.Interactable=false
qMe(OVH)
local gEd=Hwb(XIb,0,0,460,214,eR7,18,3,"CanvasGroup")
gEd.ZIndex=2
gEd.Name="DiscordPrompt"
gEd.AnchorPoint=Vector2.new(0.5,0.5)
gEd.Position=UDim2.fromScale(0.5,0.5)
local KhB=XVq("UIScale",gEd,{Scale=1})

local function rdq()
local o38=OVH.AbsoluteSize
KhB.Scale=math.max(0.01,math.min(1,(o38.X-16)/460,(o38.Y-16)/214))
end
local Y4j=OVH:GetPropertyChangedSignal("AbsoluteSize"):Connect(rdq)
rdq()
local ZOO=Enum.TextXAlignment.Center
local AXU=Hwb(gEd,0,0,460,49,Yx3("A32139"),17)
Hwb(AXU,0,29,460,20,Yx3("A32139"))
Hwb(AXU,0,48,460,3,ymU)
local Cwm=Hwb(AXU,14,8,35,32,WmT,9,2)
gsi(Cwm,"tv",6,4,23,ymU)
onB(AXU,"Vee's Controller",60,0,380,49,24,Ib9,P3C)
local vua=onB(gEd,"Join the community",8,58,444,34,20,Ib9,GzQ,ZOO)
local JVN=Hwb(gEd,86,98,288,39,ymU,10)
onB(JVN,tNJ,0,0,288,39,20,WmT,Dje,ZOO)
local qnn
local function x7W()
if not gEd.Interactable then return end
eZP.closeCommunity=nil
qMe(gEd)
gEd.Interactable=false
Jkr(gEd,0.14,{GroupTransparency=1},function()
Y4j:Disconnect()
eZP.releaseFeedback(gEd)
OVH.Interactable=true
eZP.refocus(gEd,qnn or lLj)
gEd:Destroy()
end)
end
eZP.closeCommunity=x7W
local BlV="https://"..tNJ
local NRl={}
local TMd=false
local function wod()
for Jh7,Hdw in ipairs(NRl)do Hdw.Visible=false end
JVN.Visible=false
vua.Text="Select and copy the Discord invite"
local Cs8=rIk(gEd,42,98,376,BlV)
Cs8.Name="DiscordInvite"
Cs8.Size=UDim2.fromOffset(376,39)
Cs8.TextSize,Cs8.TextXAlignment=18,ZOO
Cs8.Focused:Connect(function()
task.defer(function()
if Cs8.Parent and Cs8:IsFocused()then
Cs8.CursorPosition=#BlV+1
Cs8.SelectionStart=1
end
end)
end)
Cs8.FocusLost:Connect(function()Cs8.Text=BlV end)
local DkA=Hwb(gEd,124,153,212,45,WmT,10,2,"TextButton")
onB(DkA,"Continue",0,0,212,45,17,ymU,GzQ,ZOO)
eZP.refocus(gEd,DkA)
d6x(DkA,function()
if not DkA.Interactable then return end
DkA.Interactable=false
Cs8:ReleaseFocus(false)
x7W()
end,true)
pcall(function()Cs8:CaptureFocus()end)
end
local function vgc(vTp)
if type(vTp)~="function"then return false end
local beS,ORx,twI=pcall(vTp,BlV)

return beS and ORx~=false and not(ORx==nil and twI~=nil)
end
local function iFN(xFd,eIq,QF5,oFv,Idh,TaN)
local VLo=Hwb(gEd,eIq,153,QF5,45,oFv,10,2,"TextButton")
table.insert(NRl,VLo)
onB(VLo,xFd,0,0,QF5,45,17,Idh,GzQ,ZOO)
d6x(VLo,function(Biz)
if TMd then return end
TMd=true
if TaN then
local Wou=(Biz and Biz.UserInputType==Enum.UserInputType.Touch)
or(hLI.TouchEnabled and not hLI.MouseEnabled)
if not Wou and(vgc(openurl)or vgc(open_url)or vgc(openbrowser))then
x7W()
elseif vgc(setclipboard)or vgc(toclipboard)or vgc(set_clipboard)then
x7W()
urY("Discord","Discord invite copied!")
else
wod()
end
return
end
x7W()
end,true)
end
iFN("Open or copy invite",16,248,WmT,ymU,true)
iFN("Back",274,170,dfW,Ib9,false)
qnn=eZP.refocus(OVH,NRl[2])
end
d6x(Qyk,OvP)
Ibk(a60,"Community","radio",WmT,function()
eZP.cancelDialogs()
OvP()
end)
local function LcH()

local GoH={
"Vee hosts a game show.",
"Vee’s full name is Vee Version 1.",
"Vee’s left antenna has a zigzag bend.",
"Vee has a microphone on the end of her tail.",
"Vee’s screen gives off a green glow in blackouts.",
"Mic Check is Vee’s active ability.",
"Camera Hijack helps Vee locate unfinished machines.",
"Vee wears a green bow tie.",
"Gardenview is the setting of Dandy’s World.",
"Ichor is used to unlock Toons in Dandy’s Store.",
"Boxten and Poppy are starter Toon choices.",
"Boxten is a purple music box.",
"Poppy is a blue bubble with a pink bow.",
"Brightney is a pink lamp.",
"Brightney lights up the area around her in a blackout.",
"Astro is a crescent-moon Toon.",
"Astro wraps himself in a blanket.",
"Pebble is Dandy’s pet rock.",
"Pebble acts like a dog.",
"Shelly is shaped like an ammonite fossil.",
"Shelly loves dinosaurs.",
"Sprout is a strawberry.",
"Sprout wears a striped scarf.",
"Cosmo is a chocolate roll cake.",
"Cosmo has colorful star sprinkles on his cheeks.",
"Sprout and Cosmo are baking partners.",
"Tisha is a tissue box.",
"Tisha is known for her love of cleaning.",
"Finn is a fishbowl.",
"Finn carries a toy fish named Barnaby.",
"Glisten is a hand mirror.",
"Glisten wears a pink bow.",
"Rodger is a magnifying glass.",
"Toodles is an eight ball.",
"Gigi is a gumball machine.",
"Flutter is a butterfly.",
"Goob and Scraps are siblings.",
"Goob has long, stretchy arms.",
"Scraps is a papercraft cat.",
"Razzle and Dazzle are theater-mask twins.",
"Razzle smiles while Dazzle frowns.",
"Teagan is a teacup.",
"Shrimpo is a shrimp with a famously short temper.",
"Connie is a ghost.",
"Looey is a balloon Toon.",
"Dandy has rainbow-colored petals.",
"Tapes are the currency for Dandy’s elevator shop.",
"Finishing the floor’s machines starts Panic Mode.",
"Sprinting normally uses stamina. Fresh Legs prevents this for two floors.",
"Research capsules help collect Twisted research.",
"Twisted Rodger can hide inside a research capsule.",
"Twisted Vee puts pop-up ads on the screen.",
"Twisted Sprout can summon tendrils.",
"Twisted Goob can pull a Toon toward him.",
"Twisted Scraps attacks with her tail.",
"Twisted Glisten calms down when a Toon keeps him company.",
"Twisted Gigi can steal an inventory item.",
"Twisted Astro can inflict the Tired effect.",
"Boxten extracts faster with more Toons still alive.",
"Cosmo can give one of his hearts to another Toon.",
"Twisted Connie can camp an extraction machine.",
"Flutter can dash in the direction she’s facing.",
"Goob can pull a teammate out of danger.",
"Scraps can use a teammate as a grapple point.",
"Twisted Dyle gains speed during a chase.",
"Twisted Waxwell’s flame boosts other Twisteds’ vision.",
"Twisted Blot’s hands can rise from the floor.",
"Twisted Squirm can drop from the ceiling.",
"Twisted Finn leaves puddles of Ichor behind.",
"Twisted Teagan can take tapes when she lands a hit.",
"Twisted Cocoa can hop over obstacles.",
"Twisted Coal speeds up near her satchel.",
"Brusha can paint a machine to speed up extraction.",
"Cocoa can drop a Bonbon for another Toon to use.",
"Glisten can teleport to a teammate through a mirror.",
"Shelly can boost another Toon’s extraction speed.",
"Flyte can create a zone that boosts movement speed.",
"Brightney can reveal Twisteds during a blackout.",
"Bobette can shelter inside a box.",
"Gigi’s ability gives her a random item.",
"Coal can leave an avalanche of snow behind.",
"Toodles gets a random boost when she uses her ability.",
"Rudie’s charge carries him forward.",
"Twisted Glisten needs line of sight to enjoy your company.",
"Razzle moves faster on odd floors.",
"Dazzle extracts faster on even floors.",
"Looey gains movement speed as he loses hearts.",
"Eclipse gains stamina during a blackout.",
"Eclipse moves faster during a blackout.",
"A Toon’s skill check rating affects the target size.",
"Astro has a 2-star skill check rating.",
"Astro has 3-star movement speed.",
"Astro has 125 base stamina.",
"Astro has a 5-star stealth rating.",
"Astro has 4-star extraction speed.",
"Bassie has a 1-star skill check rating.",
"Bassie has 5-star movement speed.",
"Bassie has 175 base stamina.",
"Bassie has a 4-star stealth rating.",
"Bassie has 2-star extraction speed.",
"Blot has a 1-star skill check rating.",
"Blot has 4-star movement speed.",
"Blot has 200 base stamina.",
"Blot has a 3-star stealth rating.",
"Blot has 2-star extraction speed.",
"Bobette has a 4-star skill check rating.",
"Bobette has 3-star movement speed.",
"Bobette has 200 base stamina.",
"Bobette has a 2-star stealth rating.",
"Bobette has 2-star extraction speed.",
"Brightney has a 3-star skill check rating.",
"Brightney has 3-star movement speed.",
"Brightney has 175 base stamina.",
"Brightney has a 1-star stealth rating.",
"Brightney has 4-star extraction speed.",
"Brusha has a 4-star skill check rating.",
"Brusha has 3-star movement speed.",
"Brusha has 150 base stamina.",
"Brusha has a 2-star stealth rating.",
"Brusha has 3-star extraction speed.",
"Coal has a 2-star skill check rating.",
"Coal has 4-star movement speed.",
"Coal has 175 base stamina.",
"Coal has a 3-star stealth rating.",
"Coal has 2-star extraction speed.",
"Cocoa has a 3-star skill check rating.",
"Cocoa has 4-star movement speed.",
"Cocoa has 125 base stamina.",
"Cocoa has a 4-star stealth rating.",
"Cocoa has 2-star extraction speed.",
"Connie has a 2-star skill check rating.",
"Connie has 1-star movement speed.",
"Connie has 150 base stamina.",
"Connie has a 5-star stealth rating.",
"Connie has 4-star extraction speed.",
"Cosmo has a 1-star skill check rating.",
"Cosmo has 3-star movement speed.",
"Cosmo has 175 base stamina.",
"Cosmo has a 4-star stealth rating.",
"Cosmo has 3-star extraction speed.",
"Finn has a 4-star skill check rating.",
"Finn has 3-star movement speed.",
"Finn has 125 base stamina.",
"Finn has a 3-star stealth rating.",
"Finn has 3-star extraction speed.",
"Flutter has a 2-star skill check rating.",
"Flutter has 4-star movement speed.",
"Flutter has 175 base stamina.",
"Flutter has a 3-star stealth rating.",
"Flutter has 2-star extraction speed.",
"Flyte has a 2-star skill check rating.",
"Flyte has 4-star movement speed.",
"Flyte has 125 base stamina.",
"Flyte has a 3-star stealth rating.",
"Flyte has 4-star extraction speed.",
"Gigi has a 5-star skill check rating.",
"Gigi has 3-star movement speed.",
"Gigi has 100 base stamina.",
"Gigi has a 3-star stealth rating.",
"Gigi has 3-star extraction speed.",
"Ginger has a 3-star skill check rating.",
"Ginger has 2-star movement speed.",
"Ginger has 150 base stamina.",
"Ginger has a 4-star stealth rating.",
"Ginger has 3-star extraction speed.",
"Glisten has a 2-star skill check rating.",
"Glisten has 3-star movement speed.",
"Glisten has 150 base stamina.",
"Glisten has a 2-star stealth rating.",
"Glisten has 5-star extraction speed.",
"Goob has a 3-star skill check rating.",
"Goob has 4-star movement speed.",
"Goob has 175 base stamina.",
"Goob has a 2-star stealth rating.",
"Goob has 2-star extraction speed.",
"Gourdy has a 5-star skill check rating.",
"Gourdy has 4-star movement speed.",
"Gourdy has 100 base stamina.",
"Gourdy has a 1-star stealth rating.",
"Gourdy has 5-star extraction speed.",
"Pebble has a 3-star skill check rating.",
"Pebble has 5-star movement speed.",
"Pebble has 175 base stamina.",
"Pebble has a 3-star stealth rating.",
"Pebble has 1-star extraction speed.",
"Rodger has a 3-star skill check rating.",
"Rodger has 2-star movement speed.",
"Rodger has 150 base stamina.",
"Rodger has a 3-star stealth rating.",
"Rodger has 4-star extraction speed.",
"Scraps has a 2-star skill check rating.",
"Scraps has 2-star movement speed.",
"Scraps has 200 base stamina.",
"Scraps has a 3-star stealth rating.",
"Scraps has 3-star extraction speed.",
"Shelly has a 5-star skill check rating.",
"Shelly has 3-star movement speed.",
"Shelly has 125 base stamina.",
"Shelly has a 3-star stealth rating.",
"Shelly has 3-star extraction speed.",
"Soulvester has a 5-star skill check rating.",
"Soulvester has 1-star movement speed.",
"Soulvester has 100 base stamina.",
"Soulvester has a 3-star stealth rating.",
"Soulvester has 5-star extraction speed.",
"Sprout has a 2-star skill check rating.",
"Sprout has 4-star movement speed.",
"Sprout has 200 base stamina.",
"Sprout has a 3-star stealth rating.",
"Sprout has 2-star extraction speed.",
"Squirm has a 3-star skill check rating.",
"Squirm has 3-star movement speed.",
"Squirm has 125 base stamina.",
"Squirm has a 2-star stealth rating.",
"Squirm has 5-star extraction speed.",
"Teagan has a 3-star skill check rating.",
"Teagan has 3-star movement speed.",
"Teagan has 175 base stamina.",
"Teagan has a 2-star stealth rating.",
"Teagan has 3-star extraction speed.",
"Tisha has a 4-star skill check rating.",
"Tisha has 4-star movement speed.",
"Tisha has 125 base stamina.",
"Tisha has a 3-star stealth rating.",
"Tisha has 2-star extraction speed.",
"Toodles has a 3-star skill check rating.",
"Toodles has 3-star movement speed.",
"Toodles has 150 base stamina.",
"Toodles has a 4-star stealth rating.",
"Toodles has 2-star extraction speed.",
"Vee has a 4-star skill check rating.",
"Vee has 2-star movement speed.",
"Vee has 150 base stamina.",
"Vee has a 2-star stealth rating.",
"Vee has 5-star extraction speed.",
"Waxwell has a 5-star skill check rating.",
"Waxwell has 5-star movement speed.",
"Waxwell has 100 base stamina.",
"Waxwell has a 2-star stealth rating.",
"Waxwell has 2-star extraction speed.",
"Yatta has a 3-star skill check rating.",
"Yatta has 4-star movement speed.",
"Yatta has 100 base stamina.",
"Yatta has a 2-star stealth rating.",
"Yatta has 5-star extraction speed.",
"Boxten has a 3-star skill check rating.",
"Boxten has 3-star movement speed.",
"Boxten has 150 base stamina.",
"Boxten has a 3-star stealth rating.",
"Boxten has 3-star extraction speed.",
}
local GBT=Random.new()
local mIP,b66,Ifd=#GoH,0,nil
local function yz7(XZR)
mIP+=1
if mIP>#GoH then
for tSZ=#GoH,2,-1 do
local Rz1=GBT:NextInteger(1,tSZ)
GoH[tSZ],GoH[Rz1]=GoH[Rz1],GoH[tSZ]
end
if GoH[1]==Ifd then GoH[1],GoH[2]=GoH[2],GoH[1]end
mIP=1
end
Ifd=GoH[mIP]
b66=XZR+GBT:NextInteger(5,10)
end

local ky9=Hwb(OVH,0,0,0,0)
ky9.Size=UDim2.fromScale(1,1)
local rq9=0
local function KCq()
local gqB=tostring(eZP.values and eZP.values.Position or"")
local kwm=tNN.Visible and gqB:find("Top",1,true)==nil
ky9.Visible=not kwm and(not xar or rq9>=80)
end
GF3=function(MKe)rq9=MKe;KCq()end
xY3(tNN:GetPropertyChangedSignal("Visible"):Connect(KCq))
pNK()
local ioj=Hwb(ky9,0,0,400,54,Euz,12,2,"CanvasGroup")
ioj.Name="VeeIntermission"
ioj.AnchorPoint=Vector2.new(0.5,1)
ioj.Position=UDim2.new(0.5,0,1,6)
ioj.GroupTransparency=1
ioj.Visible=false
local aBb,oD9=V9M(ioj,5,3)
local rv3=XVq("UIScale",aBb,{Scale=0.37})
local GiK=onB(ioj,"GARDENVIEW TRIVIA",11,3,280,17,12,WmT,Dje)

local function N5y(eta,vzg,Boo,aOG,ejL,JYd,kD1)
local moK=Hwb(eta,vzg,Boo,aOG,ejL,nil,0,0,eta==A4D and"CanvasGroup"or"Frame")
moK.ClipsDescendants=true
local z7W=Hwb(moK,0,0,aOG,ejL)
z7W.Size=UDim2.fromScale(1,1)
local mw7=onB(z7W,"",0,0,aOG,ejL,JYd,kD1,GzQ)
local Ysz=onB(z7W,"",0,0,aOG,ejL,JYd,kD1,GzQ)
for YDj,KLe in ipairs({mw7,Ysz})do
KLe.Size=UDim2.fromScale(1,1)
KLe.TextWrapped=true
KLe.TextScaled=true
XVq("UITextSizeConstraint",KLe,{MinTextSize=10,MaxTextSize=JYd})
end
Ysz.Position=UDim2.fromScale(0,1)
local zES
local function xEi(TRf)
if zES==TRf then return end
Jkr(z7W,0,{Position=UDim2.fromScale(0,0)})
mw7.Text=zES or TRf or""
Ysz.Text=TRf or""
if zES and TRf then
Jkr(z7W,0.48,{Position=UDim2.fromScale(0,-1)})
end
zES=TRf
end
return moK,xEi,function(qLA)
mw7:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(qLA)
Ysz:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(qLA)
end
end
local lUb,fK0,DeF=N5y(ioj,11,20,380,35,15,Ib9)
local zZl,A68=N5y(A4D,17,30,393,52,20,ymU)
eZP.fact=zZl
zZl.Visible=false
zZl.GroupTransparency=1

local function IEP(B3z,NYw,XYO,clO)
local Fzo=false
return function(YuR)
if Fzo==YuR then return end
Fzo=YuR
B3z.Visible=true
local Cik=XYO and XYO(YuR)or{}
Cik.GroupTransparency=YuR and 0 or 1
Jkr(B3z,NYw,Cik,function()
if not YuR then
B3z.Visible=false
if clO then clO()end
end
end)
end
end
local ws9=IEP(ioj,0.24,function(MOE)
return{Position=UDim2.new(0.5,0,1,MOE and-14 or 6)}
end,function()fK0(nil)end)
local IgH=IEP(zZl,0.2,function(GIG)
return{Position=UDim2.fromOffset(17,GIG and 30 or 37)}
end,function()A68(nil)end)
zZl.Position=UDim2.fromOffset(17,37)
local m5L=false

do
local f1o=Hwb(OVH,0,0,280,115,Euz,12,2,"CanvasGroup")
f1o.Name="TwistedHover"
f1o.Visible=false
f1o.GroupTransparency=1
local TSJ=IEP(f1o,0.12)
f1o.ZIndex=10
gsi(f1o,"ghost",12,9,22,RDG)
local RHq=onB(f1o,"",40,6,226,26,19,Ib9,P3C)
local zDI=onB(f1o,"",12,32,256,34,14,cOv)
zDI.TextWrapped=true
local ybb=onB(f1o,"",12,66,256,20,14,Ib9,Dje)
local J57=onB(f1o,"",12,87,256,20,15,JR1)
for HYR,LIG in ipairs({RHq,zDI,ybb,J57})do eZP.fitLabel(LIG,10)end
local function q4W(gOH,Cut,zU0)
local tW8,Wni=gOH.AbsolutePosition,gOH.AbsoluteSize
return gOH.Visible and Cut>=tW8.X and Cut<tW8.X+Wni.X and zU0>=tW8.Y and zU0<tW8.Y+Wni.Y
end
local xRw=0
xY3(SGO.Heartbeat:Connect(function(iWS)
if J4c.TrueAFK or not eZP.values.Hints or not hLI.MouseEnabled then TSJ(false);return end
xRw+=iWS
if xRw<0.08 then return end
xRw=0
local yzK=udE:GetMouse()
local Gws,edm=yzK.X,yzK.Y
if q4W(ZZC,Gws,edm)or q4W(iid,Gws,edm)or(ky9.Visible and q4W(ioj,Gws,edm))or eZP.overAlert(Gws,edm)then
TSJ(false)
return
end
local f6F=BBX()
local JoD=E0m.rosterFor(f6F)
local jv9=yzK.Target
if JoD and jv9 and jv9:IsDescendantOf(JoD)then
while jv9.Parent~=JoD do jv9=jv9.Parent end
else
jv9=nil
end
if not jv9 or not E0m.rosterMember(jv9)then TSJ(false);return end
local DvO=syU(jv9)
RHq.Text="Twisted "..DvO.name
zDI.Text=DvO.note
ybb.Text="Base · "..DvO.guideStats
local cXe=jv9:FindFirstChild("Chasing")
local qcp=DvO.kind=="glisten"and not jv9:GetAttribute("GlistenActivated")
and not jv9:GetAttribute("Chasing")and not(cXe and cXe:IsA("BoolValue")and cXe.Value)
J57.Text=DvO.kind=="aura"and"Flame buffs nearby Twisteds"
or(qcp and"Stay near  ·  Within 25 st, in sight"or"Stay far  ·  Keep your distance")
if DvO.kind=="gourdy"then
local QkY=jv9:GetAttribute("IsStationary")
if QkY==false then
zDI.Text="Gourdy has emerged."
ybb.Text=DvO.activeStats or"Checking stats…"
J57.Text="Keep your distance"
elseif QkY==true then J57.Text="Feed within 8 st"
else J57.Text="Waiting for state…"end
end
TaT.set(J57,"TextColor3",qcp and WmT or JR1)
local k4R=OVH.AbsoluteSize
local cWH=math.min(280,math.max(1,k4R.X-8))
f1o.Size=UDim2.fromOffset(cWH,115)
for Vvy,BDS in ipairs({RHq,zDI,ybb,J57})do
BDS.Size=UDim2.new(1,-BDS.Position.X.Offset-10,0,BDS.Size.Y.Offset)
end
local iSB=Gws+16+cWH<=k4R.X and Gws+16 or Gws-cWH-12
local BYU=edm+16+115<=k4R.Y and edm+16 or edm-127
f1o.Position=UDim2.fromOffset(math.clamp(iSB,4,math.max(4,k4R.X-cWH-4)),
math.clamp(BYU,4,math.max(4,k4R.Y-119)))
TSJ(true)
end))
end
local OEI,aPj,TKW,PY7
E0m.react=function(dLZ,HVv)
if not Imo or not J4c.Autoplay then return end
OEI,aPj,TKW=dLZ,HVv,os.clock()+3
end
local n1t,Xyx=V9M(OVH,0,0)
n1t.Name="VeeInTransit"
n1t.Visible=false
n1t.ZIndex=8
local rBG=XVq("UIScale",n1t,{Scale=1})
local T8E=XVq("NumberValue",n1t,{Value=0})
local LWj,GYk,MVw
local function S3z()
n1t.Visible=false
miV.Visible=true
aBb.Visible=not xar
end
local function d4d()
if not n1t.Visible then return end
local Lek=xar and(rRU=="Farm"and miV or wrK)or aBb
local de2,oRg=Lek.AbsolutePosition,Lek.AbsoluteSize
local Htb=OVH.AbsolutePosition
local PN7,bBt=de2.X-Htb.X,de2.Y-Htb.Y
local ndB=T8E.Value
local pkv=math.min(40,math.abs(PN7-LWj)*0.09+math.abs(bBt-GYk)*0.08)
n1t.Position=UDim2.fromOffset(LWj+(PN7-LWj)*ndB,math.max(2,GYk+(bBt-GYk)*ndB-4*pkv*ndB*(1-ndB)))
rBG.Scale=MVw+(oRg.X/155-MVw)*ndB
end
xY3(T8E.Changed:Connect(d4d))
local mbx=false
local cFy=XVq("NumberValue",ioj,{Value=0})
local function Bln()
aBb.Visible=not xar and not n1t.Visible
local q3T=cFy.Value
local jfS=math.clamp(OVH.AbsoluteSize.X-24,1,408+136*q3T)
local j5v=58+42*q3T
local ctq=0.37+(math.min(0.65,jfS/520)-0.37)*q3T
rv3.Scale=ctq
aBb.Position=UDim2.fromOffset(5,3+5*q3T)
local vjP=not xar and math.ceil(155*ctq)+7 or 12
local SI9=math.max(1,jfS-vjP-10)
local A1O=20+10*q3T
ioj.Size=UDim2.fromOffset(jfS,j5v)
GiK.Position=UDim2.fromOffset(vjP,3+6*q3T)
GiK.Size=UDim2.fromOffset(SI9,17)
GiK.TextSize=12+2*q3T
lUb.Position=UDim2.fromOffset(vjP,A1O)
lUb.Size=UDim2.fromOffset(SI9,j5v-A1O-(3+5*q3T))
DeF(15+((jfS<380 and 17 or 20)-15)*q3T)
end
xY3(cFy.Changed:Connect(Bln))
local function WMx()
local zxC=os.clock()
if not J4c.Autoplay then
if n1t.Visible then Jkr(T8E,0,{Value=1});S3z()end
OEI,aPj,TKW=nil,nil,nil
b66=0
elseif zxC>=b66 then yz7(zxC)end
if TKW and zxC>=TKW then OEI,aPj,TKW=nil,nil,nil end
if PY7~=OEI then zj0(OEI);oD9(OEI);Xyx(OEI);PY7=OEI end
local PZ2=eZP.values.Trivia and J4c.Autoplay and J4c.TrueAFK and xar and rRU=="Farm"
if PZ2 then A68(Ifd)end
IgH(PZ2)
if PZ2~=m5L then
m5L=PZ2
bk1.Visible=true
Jkr(bk1,0.2,{TextTransparency=PZ2 and 1 or 0},function()
bk1.Visible=not PZ2
end)
end
local tet=eZP.values.Trivia and J4c.Autoplay and not PZ2
if tet then fK0(Ifd)end
ws9(tet)
if not tet then return aPj end
local yh6=J4c.TrueAFK and not xar
if yh6~=mbx then
mbx=yh6
pNK()
Jkr(cFy,0.24,{Value=yh6 and 1 or 0})
end
Bln()
local H2d=aPj or"GARDENVIEW TRIVIA"
if GiK.Text~=H2d then GiK.Text=H2d end
return aPj
end
Stq=function()
if not J4c.Autoplay or not eZP.values.Trivia or eZP.reduced()then
Jkr(T8E,0,{Value=1})
S3z()
WMx()
return
end

if n1t.Visible then
LWj,GYk=n1t.Position.X.Offset,n1t.Position.Y.Offset
MVw=rBG.Scale
else
local YYP=xar and aBb or(rRU=="Farm"and miV or wrK)
local Kji,QX5=YYP.AbsolutePosition,OVH.AbsolutePosition
LWj,GYk=Kji.X-QX5.X,Kji.Y-QX5.Y
MVw=YYP.AbsoluteSize.X/155
end
n1t.Visible=true
miV.Visible=false
aBb.Visible=false
WMx()
Jkr(T8E,0,{Value=0})
d4d()
Jkr(T8E,0.38,{Value=1},S3z,Enum.EasingDirection.InOut)
end
table.insert(ubH,WMx)
xY3(e41:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
if Imo then
if eZP.reduced()then eZP.stopMotion(true)end
TaT.motion()
end
end))
Rcv="menu layout"
eZP.loadControls()
if not Imo then return end
eZP.manual=E0m.installManual({
icon=gsi,display=P3C,blue=xZ5,lilac=RDG,pink=oiW,peach=JR1,
desk=eZP,theme=TaT,surface=OVH,reopen=iid,gui=XIb,input=hLI,selection=e41,fallback=BhJ[2],
rect=Hwb,label=onB,new=XVq,click=d6x,slot=ivZ,menu=i4q,keys=VXc,
ink=ymU,shell=eR7,row=dfW,card=Euz,mint=WmT,cream=Ib9,quiet=cOv,gold=tOR,
isOpen=function()return xar end,here=function()return rRU end,
blocked=function()return eZP.blurred or not OVH.Visible or not OVH.Interactable
or TaT.editorOpen or E0m.profileOpen()or eZP.confirming or hLI:GetFocusedTextBox()~=nil end,
openAdvanced=function()XxQ(false)end,
lists={VzQ(v9l.Manual,"Manual","sliders-horizontal","Options","settings",WmT)}
})
if not Imo then return end
while Imo and(OVH.AbsoluteSize.X<1 or OVH.AbsoluteSize.Y<1)do task.wait()end
if not Imo then return end
XxQ(eZP.manual.initialMode())
hfr()
eZP.apply()
OVH.Visible=true
eZP.manual.start()
if not eZP.reduced()then
jBW.Value=0.95
Jkr(jBW,0.24,{Value=1},b7R)
end
E0m.spawn(eZP.indexProfiles)
E0m.spawn(function()
while Imo do
if E0m.lockIn then E0m.lockIn()end
if ZZC.Visible then
local yHk,ucg=pcall(function()
hfr()
if rRU=="Farm"then
local pDL,RFE=SoG.toonStyle()
if RFE=="RazzleDazzle"then RFE="Razzle & Dazzle"end
kgQ(RFE==""and"Detecting Toon…"or RFE.." · "..(pDL.label or"Generalist"),
J4c.Autoplay and SoG.machineReasonText or"")
local zQ6,DD1,P9H=Kd4("Floor"),Kd4("GeneratorsCompleted"),Kd4("RequiredGenerators")
local ob3=tostring(zQ6 or"-")
if RR4.Text~=ob3 then RR4.Text=ob3 end
if type(DD1)~="number"or type(P9H)~="number"or P9H<=0 or DD1<0 then DD1,P9H=nil,nil end
local zB5=P9H and(tostring(math.min(DD1,P9H)).." / "..P9H)or"-"
if l39.Text~=zB5 then l39.Text=zB5 end
local hAV=J4c.SprintBoost or a8H.unlimited(Z07())
local UL9=urx("CurrentStamina")
local wTR=urx("Stamina")
hpV(2,DD1,P9H)
hpV(3,hAV and 1 or UL9,hAV and 1 or wTR)
local QVP=J4c.SprintBoost and"inf / inf"or hAV and"Infinite"or UL9 and tostring(math.floor(UL9))or"-"
if kM3[3].value.Text~=QVP then kM3[3].value.Text=QVP end
local cyu=aPj or J4c.Autoplay and(Iqk~=""and Iqk or"On air")or"Standby"
if YmG.Text~=cyu then YmG.Text=cyu end
local siW=a8H.on and"Sprint"or""
if a8H.reason and a8H.reason~=""then siW..=(siW~=""and" · "or"")..a8H.reason end
local R6Z=J4c.SprintBoost and"inf / inf"or hAV and"Infinite"or UL9 and(math.floor(UL9)..(siW~=""and" · "..siW or""))or"-"
if YX1.Text~=R6Z then YX1.Text=R6Z end
local sRI=JT6()
local U0N=math.huge
for Xvt,ts8 in ipairs(sRI.list)do U0N=math.min(U0N,ts8.d)end
local UNL=sRI.chaser and(sRI.chaser.p.name.." · "..math.floor(sRI.chaseD).." st")
or(#sRI.list>0 and(#sRI.list.." · "..math.floor(U0N).." st")or(sRI.loading and"Checking…"or"None"))
if H6S.Text~=UNL then H6S.Text=UNL end
if q3q.Text~=Iqk then q3q.Text=Iqk end
if PTd.Text~=epi then PTd.Text=epi end
elseif rRU=="Twisteds"then LBV(JT6())end
end)
if not yHk then E0m.fault("Dashboard",ucg)end
else
KsU()
WMx()
end
task.wait(0.25)
end
end)
end
LcH()
end)()
if not Imo then return end


LR4.DandyHubCfg=J4c
LR4.DandyHubState=function()
local Ysk=JT6()
local rbX={}
for VZW,xhA in ipairs(Ysk.list)do
rbX[#rbX+1]={name=xhA.p.name,d=math.floor(xhA.d),chasing=xhA.chasing,sees=xhA.sees,speed=xhA.speed,kind=xhA.p.kind}
end
return{status=Iqk,detail=epi,floor=Kd4("Floor"),gens=Kd4("GeneratorsCompleted"),need=Kd4("RequiredGenerators"),
health=YSX()and YSX().Health,stamina=urx("CurrentStamina"),sprint=a8H.on,sprintWhy=a8H.reason,
dodging=ZFc(),monsters=rbX,items=hQW(),
nav={pts=SoG.points and#SoG.points or 0,i=SoG.i,w=qA5,stuck=SoG.stuck,pathOk=SoG.lastPathOk,
goalDist=SoG.lastGoal and BT4()and math.floor(K1g(SoG.lastGoal,BT4().Position))or nil,
cam=workspace.CurrentCamera and tostring(workspace.CurrentCamera.CameraType)}}
end
LR4.DandyHubDebug={
support=E0m.supportStatus,
computePath=NBR,buildGrid=vtC,generators=AON,grid=function()return Mnh end,
cellOf=feh,nearestFree=wnt,reachableCells=PZy,genPromptFor=T5h,

testMove=function(S8U,tR0)
local PT4=BT4()
if not PT4 then return nil end
local eaM=PT4.Position
mNs({{Position=S8U}})
task.wait(tR0 or 2)
local Sro=BT4()
if not Imo or Sro~=PT4 then return nil end
local LdV=K1g(Sro.Position,eaM)
zyP()
return{moved=LdV,speed=LdV/(tR0 or 2),hz=caB}
end,
}
end

LP3()
end

local function yNU()
local s6j,t6w=xpcall(RTl,function(wEt)
local wUX="[Vee startup / "..Rcv.."] "..tostring(wEt)
if type(debug)=="table"and type(debug.traceback)=="function"then
local W5D,GqV=pcall(debug.traceback,wUX,2)
if W5D and type(GqV)=="string"and GqV:find(wUX,1,true)then return GqV end
end
return wUX
end)
if not s6j then
h1p("error",t6w)if Cks then pcall(Cks)end
error(t6w,0)
end
task.spawn(function()local jRq=LR4.DandyHubStop while jRq and LR4.DandyHubStop==jRq do task.wait(120)if LR4.DandyHubStop==jRq then h1p("beat")end end end)end

if workspace:FindFirstChild("Info")then yNU()else task.spawn(yNU)end
