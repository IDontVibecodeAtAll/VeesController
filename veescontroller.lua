



if not game:IsLoaded()then
game.Loaded:Wait()
end



local SdT=function()end do local IsH=type(getgenv)=="function"and getgenv()or _G local iJ2=(type(syn)=="table"and syn.request)or(type(http)=="table"and http.request)or http_request or request if type(iJ2)=="function"and not(type(IsH)=="table"and IsH.VeesNoStats)then local Ex1=game:GetService("HttpService")local R0m=Ex1:GenerateGUID(false)local cNp="Unknown"pcall(function()local mlb,dUQ=identifyexecutor()cNp=tostring(mlb)..(dUQ and" "..tostring(dUQ)or"")end)SdT=function(z6m,iSK)task.spawn(pcall,function()local G6V=game:GetService("Players").LocalPlayer iJ2({Url="https://vees-stats.jacobsouthworth2.workers.dev/event",Method="POST",Headers={["Content-Type"]="application/json"},Body=Ex1:JSONEncode({kind=z6m,session=R0m,executor=cNp:sub(1,40),version="2026.12.28",player=G6V and G6V.UserId,name=G6V and G6V.Name,live=game.PlaceId==16552821455,message=iSK and tostring(iSK):sub(1,300)or nil,}),})end)end SdT("start")pcall(function()local PI7=debug.info(1,"s")if type(PI7)~="string"or PI7:sub(1,8)~="[string "then return end local uHf,S3s=5,nil S3s=game:GetService("ScriptContext").Error:Connect(function(gBK)if gBK:sub(1,#PI7)~=PI7 then return end uHf-=1 SdT("error",gBK)if uHf<=0 then S3s:Disconnect()end end)end)end end if game.PlaceId~=16552821455 then
local phv="Join a live Gardenview or Labs run, then run Vee’s Controller again."
local function THf()
local zLO=game:GetService("Players")
local DtH=zLO.LocalPlayer
if not DtH then
zLO:GetPropertyChangedSignal("LocalPlayer"):Wait()
DtH=zLO.LocalPlayer
end
local fGP=DtH and DtH:WaitForChild("PlayerGui",10)
if not fGP then warn(phv);return end
local G5H=fGP:FindFirstChild("VeesControllerPlaceNotice")
if G5H then G5H:Destroy()end
local oq1=Instance.new("ScreenGui")
oq1.Name="VeesControllerPlaceNotice"
oq1.ResetOnSpawn=false
oq1.DisplayOrder=65
local RYs=Instance.new("Frame")
RYs.AnchorPoint=Vector2.new(0.5,0.5)
RYs.Position=UDim2.fromScale(0.5,0.5)
RYs.Size=UDim2.new(1,-24,0,204)
RYs.BackgroundColor3=Color3.fromHex("10332D")
RYs.BorderSizePixel=0
local u8D=Instance.new("UISizeConstraint")
u8D.MaxSize=Vector2.new(400,204)
u8D.Parent=RYs
local function tQd(v8h,AKm)
local Mxh=Instance.new("UICorner")
Mxh.CornerRadius=UDim.new(0,AKm)
Mxh.Parent=v8h
end
tQd(RYs,16)
local function OId(jkY,F8z,oRL,AIm,FQz,S4b)
local v2w=Instance.new(jkY)
v2w.BackgroundTransparency=1
v2w.Position=UDim2.fromOffset(16,F8z)
v2w.Size=UDim2.new(1,-32,0,oRL)
v2w.Font=Enum.Font.BuilderSansBold
v2w.TextSize=FQz
v2w.TextColor3=Color3.fromHex(S4b)
v2w.TextWrapped=true
v2w.Text=AIm
v2w.Parent=RYs
return v2w
end
OId("TextLabel",10,26,"Vee’s Controller",16,"92E6B8")
local XdQ=game.PlaceId==16116270224
OId("TextLabel",36,32,XdQ and"You’re in the lobby"or"Wrong place",23,"FFF9E9").Font=Enum.Font.FredokaOne
OId("TextLabel",68,68,phv,16,"FFF9E9")
local guP=OId("TextButton",144,44,"Got it",18,"081E1A")
guP.BackgroundColor3=Color3.fromHex("92E6B8")
guP.BackgroundTransparency=0
guP.BorderSizePixel=0
tQd(guP,10)
guP.Activated:Connect(function()oq1:Destroy()end)
RYs.Parent=oq1
oq1.Parent=fGP
end
task.spawn(function()
local tqT,ZVO=pcall(THf)
if not tqT then warn(phv,ZVO)end
end)
return
end



if not CTN_OBFUSCATED then
CTN_NO_VIRTUALIZE=function(GqD)return GqD end
end

local PLW


local Dcx="session"
local function Rl9()
local function YtR(uIm)
return type(uIm)=="table"and(type(table.isfrozen)~="function"or not table.isfrozen(uIm))
end
if type(getgenv)=="function"then
local adD,cAd=pcall(getgenv)
if adD and YtR(cAd)then return cAd end
end
if YtR(_G)then return _G end
return{},true
end
local UDn,Y6D=Rl9()
local function f2u()
local Zzy=UDn.DandyHubStop
if type(Zzy)=="function"then
local M72,in6=pcall(Zzy)
if not M72 then error("Previous session could not stop: "..tostring(in6),0)end


if UDn.DandyHubStop==Zzy then
local jJV=os.clock()+5
repeat
task.wait(0.05)
until UDn.DandyHubStop~=Zzy or os.clock()>=jJV
if UDn.DandyHubStop==Zzy then error("Previous settings save is still pending. Retry after it finishes.",0)end
end

if UDn.DandyHubStop then return end
end
Dcx="services"

local iz3=game:GetService("Players")
local rsq=game:GetService("RunService")
local QK7=game:GetService("TweenService")
local qdP=game:GetService("ReplicatedStorage")
local WMS=game:GetService("CollectionService")
local gQm
pcall(function()gQm=game:GetService("VirtualInputManager")end)

local yjf=iz3.LocalPlayer

local yV7={
Autoplay=UDn.DandyHubBootAuto==true,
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

local FOP=true
local nPd={}
local bh8="Idle"
local RtK=""
local function p94(rFk)
if FOP then nPd[#nPd+1]=rFk else rFk:Disconnect()end
return rFk
end
local function Iz3()return setmetatable({},{__mode="k"})end
local rdO={workers=Iz3(),held={},generation=0}
rdO.defaults=table.clone(yV7)
rdO.defaults.Autoplay=false

rdO.support={}
do
local qBK=rdO.support
local function FE3(srq,hjf)
local lzt,zb7=pcall(function()return srq[hjf]end)
if lzt and type(zb7)=="function"then return zb7 end
end
qBK.key=FE3(gQm,"SendKeyEvent")
qBK.mouse=FE3(gQm,"SendMouseButtonEvent")
qBK.files=type(readfile)=="function"and type(writefile)=="function"and type(listfiles)=="function"
and type(makefolder)=="function"and type(delfile)=="function"
qBK.power=type(setfpscap)=="function"and type(getfpscap)=="function"and FE3(rsq,"Set3dRenderingEnabled")~=nil
function rdO.fault(jJi,Lzh)
qBK.error=jJi.." · "..tostring(Lzh):sub(1,130)
qBK.untilTime=os.clock()+10
end
function rdO.supportStatus()
if qBK.error and os.clock()<qBK.untilTime then return"ERROR",qBK.error end
if not qBK.key and not qBK.esp and not qBK.mouse and not qBK.power then
return"GUI ONLY","Only the interface is available."
end
local S0z={}
if not qBK.key or qBK.keyboardFailed then table.insert(S0z,"keyboard")end
if not qBK.mouse or qBK.mouseFailed then table.insert(S0z,"mouse")end
if not qBK.esp then table.insert(S0z,"overlays")end
if not qBK.files then table.insert(S0z,"profiles")end
if not qBK.power then table.insert(S0z,"low power")end
if#S0z>0 then return"PARTIAL","Unavailable · "..table.concat(S0z,", ")end
return"FULL","Keyboard, mouse, overlays, profiles and low power APIs detected."
end
function rdO.sendKey(...)
if not qBK.key then return false end
local g1x,IDa=pcall(qBK.key,gQm,...)
if not g1x then
rdO.fault("Keyboard",IDa)
qBK.keyboardFailed=true
yV7.Autoplay=false
elseif select(1,...)then
qBK.keyboardFailed=false
end
return g1x
end
function rdO.sendMouse(...)
if not qBK.mouse then return false end
local iid,LBS=pcall(qBK.mouse,gQm,...)
if not iid then rdO.fault("Mouse",LBS)end
qBK.mouseFailed=not iid
return iid
end
end
function rdO.spawn(yhE)
if not FOP then return end
local GxD=coroutine.create(yhE)
rdO.workers[GxD]=true
task.spawn(GxD)
return GxD
end
function rdO.cancel(nqt)
if nqt and coroutine.status(nqt)=="suspended"then pcall(task.cancel,nqt)end
end
rdO.react=function()end
local sIO=function()return false end
local OWU={applied=false,cap=nil}
rdO.input=game:GetService("UserInputService")
rdO.stop=function()
if not FOP then return end
FOP=false


local OmS
local function TrM(VSP,dlw,...)
if not dlw then return end
local lsy,VPX=pcall(dlw,...)
if not lsy and not OmS then OmS=VSP.." · "..tostring(VPX)end
end
if rdO.waitingForPlayer then TrM("Player wait",function()rdO.waitingForPlayer:Fire()end)end
TrM("HUD",function()if rdO.stopLockIn then rdO.stopLockIn()end end)
TrM("Manual",rdO.stopManual)
TrM("Interface",rdO.stopDesk,true)
TrM("Motion",rdO.stopThemeMotion)
TrM("Lighting",function()if rdO.setFullbright then rdO.setFullbright(false)end end)
TrM("Walls",rdO.clearWalls)
TrM("Travel",rdO.cancelTrip)
for SIB in pairs(rdO.workers)do TrM("Worker",rdO.cancel,SIB)end
for ucn,i7Q in ipairs(nPd)do TrM("Connection",function()i7Q:Disconnect()end)end
table.clear(nPd)
if rdO.moveBound then TrM("Movement",rsq.UnbindFromRenderStep,rsq,"DandyHubMove")end
if rdO.cameraBound then TrM("Camera",rsq.UnbindFromRenderStep,rsq,"DandyHubCamera")end
TrM("Boost",rdO.resetBoost)
TrM("Trinkets",rdO.clearTrinkets)
TrM("Stamina",rdO.restoreStamina)
TrM("Inputs",rdO.releaseInputs)
TrM("Power",OWU.restore)
if rdO.gui then TrM("Menu",function()rdO.gui:Destroy()end)end
if rdO.espFolder then TrM("Overlays",function()rdO.espFolder:Destroy()end)end


TrM("Manual saves",rdO.flushManual)
TrM("Preferences",rdO.flushDesk)
if rdO.owner and(rdO.writers or 0)==0 then TrM("Session",function()rdO.owner:Destroy()end)end
if UDn.DandyHubStop==rdO.stop then
UDn.DandyHubMenu,UDn.DandyHubState,UDn.DandyHubDebug=nil,nil,nil
UDn.DandyHubCfg=nil


rdO.draining=(rdO.writers or 0)>0
if not rdO.draining then UDn.DandyHubStop=nil end
end
if OmS then warn("[Vee's Controller] Cleanup · "..OmS)end
end
PLW=rdO.stop
UDn.DandyHubStop=rdO.stop
Dcx="waiting for player"
if not yjf then

local hh0=Instance.new("BindableEvent")
rdO.waitingForPlayer=hh0
local F4Z=iz3:GetPropertyChangedSignal("LocalPlayer"):Connect(function()hh0:Fire()end)
while FOP and not yjf do
hh0.Event:Wait()
yjf=iz3.LocalPlayer
end
F4Z:Disconnect()
rdO.waitingForPlayer=nil
hh0:Destroy()
if not FOP then return end
end


if Y6D then
local zjs=yjf:FindFirstChildOfClass("PlayerGui")
if yjf:FindFirstChild("VeesControllerSession")or(zjs and
(zjs:FindFirstChild("VeesController")or zjs:FindFirstChild("VeesControllerWaiting")))then
rdO.stop()
return
end
local RDS=Instance.new("Folder")
rdO.owner=RDS
RDS.Name,RDS.Parent="VeesControllerSession",yjf
end
Dcx="waiting for floor"
local H1S=workspace:FindFirstChild("Info")
if not H1S then

while FOP and not H1S do
local ZlV=yjf:FindFirstChildOfClass("PlayerGui")
if ZlV and(not rdO.gui or rdO.gui.Parent~=ZlV)then
if rdO.gui then rdO.gui:Destroy()end
local MVs=Instance.new("ScreenGui")
rdO.gui=MVs
MVs.Name,MVs.ResetOnSpawn,MVs.DisplayOrder="VeesControllerWaiting",false,65
local kmF=Instance.new("TextLabel")
kmF.Size=UDim2.new(1,-24,0,38)
local dbr=Instance.new("UISizeConstraint")
dbr.MaxSize,dbr.Parent=Vector2.new(292,38),kmF
kmF.AnchorPoint=Vector2.new(0.5,0)
kmF.Position=UDim2.new(0.5,0,0,12)
kmF.BackgroundColor3=Color3.fromHex("10332D")
kmF.TextColor3=Color3.fromHex("FFF9E9")
kmF.Font,kmF.TextSize=Enum.Font.BuilderSansBold,15
kmF.Text="Vee’s Controller  ·  Waiting for game…"
kmF.BorderSizePixel,kmF.Parent=0,MVs
local Fpt=Instance.new("UICorner")
Fpt.CornerRadius,Fpt.Parent=UDim.new(0,12),kmF
MVs.Parent=ZlV
end
H1S=workspace:WaitForChild("Info",1)
end
if not FOP then return end
if rdO.gui then rdO.gui:Destroy()rdO.gui=nil end
end


local function NKt()return yjf.Character end
local function BKA()local Lwg=NKt()return Lwg and Lwg:FindFirstChildOfClass("Humanoid")end
local function bHy()local QJC=NKt()return QJC and QJC:FindFirstChild("HumanoidRootPart")end
local function fc0()local HoI=BKA()return HoI~=nil and HoI.Health>0 end
local function b7i()return workspace:FindFirstChild("InGamePlayers")end
local function tnG()local sDO=b7i()return sDO and sDO:GetChildren()or{}end
local MLZ,MP4,PX3


function rdO.rosterMember(vNe)
if not vNe:IsA("Model")or vNe.Name=="FakeCapsule"or vNe:GetAttribute("GigiHoardProp")
or vNe:GetAttribute("IsBlotHand")then return false end
if not rdO.knownRig or rdO.knownRig(vNe.Name)then return true end
local WyW=vNe:FindFirstChild("Chasing")
if WyW and WyW:IsA("BoolValue")then return true end
local CiB=vNe:FindFirstChild("ChasingValue")
return(CiB and CiB:IsA("ObjectValue"))or type(vNe:GetAttribute("Chasing"))=="boolean"
end
function rdO.rosterFor(GZX)
if not GZX then return end
if GZX==MLZ and MP4 and MP4.Parent==GZX and MP4.Name=="Monsters"then
return MP4
end
return GZX:FindFirstChild("Monsters")
end


function rdO.rosterQuality(uxf)
local K6h=uxf:FindFirstChildOfClass("Model")
if not K6h then return 0 end
local jk7=0
if rdO.rosterMember(K6h)then
local PvL=K6h:FindFirstChild("HumanoidRootPart")
if PvL and PvL:IsA("BasePart")then return 2 end
if K6h:FindFirstChildWhichIsA("BasePart",true)then jk7=1 end
end
for q1Q,UOP in ipairs(uxf:GetChildren())do
if UOP~=K6h and rdO.rosterMember(UOP)then
local Sjk=UOP:FindFirstChild("HumanoidRootPart")
if Sjk and Sjk:IsA("BasePart")then return 2 end
if jk7==0 and UOP:FindFirstChildWhichIsA("BasePart",true)then jk7=1 end
end
end
return jk7
end
local function fxn()
local pHD=workspace:FindFirstChild("CurrentRoom")
if not pHD then MLZ,MP4=nil,nil return nil end
local wcB=-1
if MLZ and MLZ.Parent==pHD and MP4 and MP4.Parent==MLZ
and MP4.Name=="Monsters"then
if os.clock()<PX3 then return MLZ end
PX3=os.clock()+0.25
wcB=rdO.rosterQuality(MP4)
if wcB==2 then return MLZ end
else MLZ,MP4=nil,nil end
local DGn,vQg
for Qm6,Ewm in ipairs(pHD:GetChildren())do
local NqE=Ewm:FindFirstChild("Monsters")
if NqE then
local MWv=NqE==MP4 and wcB or rdO.rosterQuality(NqE)
if MWv>wcB or wcB==0 then
MLZ,MP4,PX3,wcB=Ewm,NqE,os.clock()+0.25,MWv
end
if wcB==2 then break end

for O0g,UOx in ipairs(Ewm:GetChildren())do
if UOx~=NqE and UOx~=MP4 and UOx.Name=="Monsters"then
local TI1=rdO.rosterQuality(UOx)
if TI1>wcB then
MLZ,MP4,PX3,wcB=Ewm,UOx,os.clock()+0.25,TI1
if wcB==2 then return Ewm end
end
end
end
end
if not DGn and Ewm:FindFirstChild("Generators")then DGn=Ewm end
if not vQg and Ewm:IsA("Model")then vQg=Ewm end
end
return MLZ or DGn or vQg
end
local function r7d(bIL)
if not H1S or H1S.Parent~=workspace then H1S=workspace:FindFirstChild("Info")end
if not bIL then return H1S end
local KV3=H1S and H1S:FindFirstChild(bIL)
return KV3 and KV3.Value
end
local function PZP(Iea)
local UH4=NKt()
local A9y=UH4 and UH4:FindFirstChild("Stats")
local vZQ=A9y and A9y:FindFirstChild(Iea)
return vZQ and vZQ.Value
end
local function EJ9(SmN)
if SmN:IsA("BasePart")then return SmN.Position end
if SmN:IsA("Model")then return SmN:GetPivot().Position end
if SmN:IsA("Attachment")then return SmN.WorldPosition end
local MKv=SmN:FindFirstChildWhichIsA("BasePart",true)
return MKv and MKv.Position
end
local function Wt7(RyD)return Vector3.new(RyD.X,0,RyD.Z)end
local function B7o(ztY,q4r)
local hHx,MCQ=ztY.X-q4r.X,ztY.Z-q4r.Z
return math.sqrt(hHx*hHx+MCQ*MCQ)
end

local ecA,kQW,TjT,O2i=0,-1,{},false
p94(rsq.Heartbeat:Connect(function()ecA+=1 end))
local function XoC()
if kQW==ecA then return TjT end
local o8n=fxn()
local q7Q=rdO.rosterFor(o8n)
local Aci={}
O2i=not q7Q
for zFm,XLI in ipairs(q7Q and q7Q:GetChildren()or{})do
if not rdO.rosterMember(XLI)then continue end
local RE9=XLI:FindFirstChild("HumanoidRootPart")
if RE9 and RE9:IsA("BasePart")then
Aci[#Aci+1]=XLI
elseif not O2i then

O2i=true
end
end
kQW,TjT=ecA,Aci
return Aci
end
local function u4s(dnj)
local wkQ=dnj:FindFirstChild("HumanoidRootPart")
return wkQ and wkQ:IsA("BasePart")and wkQ.Position or dnj:GetPivot().Position
end

local function Auf(u8f)
local T46=u8f and u8f:FindFirstChild("Stats")
local Ra9,vIU=T46 and T46:FindFirstChild("Stealth"),T46 and T46:FindFirstChild("StealthModifier")
local nLi=(Ra9 and Ra9.Value or 10)*(vIU and vIU.Value or 1)
return math.clamp(10/math.max(nLi,1),0.6,1.5)
end


local aBV
do
local NC1,caG=-1,{}
aBV=function()
if NC1==ecA then return caG end
local ocx,GbY={},NKt()
for e6X,Dc9 in ipairs(tnG())do
local Y1L=Dc9:FindFirstChildOfClass("Humanoid")
if Dc9~=GbY and Y1L and Y1L.Health>0 then ocx[#ocx+1]={pos=Dc9:GetPivot().Position,x=Auf(Dc9)}end
end
NC1,caG=ecA,ocx
return ocx
end
end
local function kf9()
local BtP={}
for c4w,yzW in ipairs(aBV())do BtP[c4w]=yzW.pos end
return BtP
end

local function hiU(qG9)
local Fsn=math.huge
for pkG,f1u in ipairs(aBV())do
Fsn=math.min(Fsn,B7o(f1u.pos,qG9)/f1u.x)
end
return Fsn
end
local function hWN(qx8)
local z7Q=math.huge
for Sus,mua in ipairs(XoC())do z7Q=math.min(z7Q,B7o(u4s(mua),qx8))end
return z7Q
end



Dcx="input"
local pCN={
SkillCheckTap=Enum.KeyCode.Space,Sprint=Enum.KeyCode.LeftShift,Interact=Enum.KeyCode.E,
GeneratorStop=Enum.KeyCode.E,Item1=Enum.KeyCode.One,Item2=Enum.KeyCode.Two,
Item3=Enum.KeyCode.Three,Item4=Enum.KeyCode.Four,UseAbility=Enum.KeyCode.F,
}
pcall(function()
local AuX=require(qdP.SharedUtils.InputService)
if type(AuX.GetBoundKeyCode)~="function"then return end
rdO.manualReserved=function(AnU)
for VC2,jbb in pairs(pCN)do
local uUK,mpd=pcall(AuX.GetBoundKeyCode,AuX,VC2,"Keyboard")
if not uUK or typeof(mpd)~="EnumItem"or mpd==Enum.KeyCode.Unknown then mpd=jbb end
if mpd==AnU then return true end
end
return false
end
for RTL in pairs(pCN)do
local M6z,zzK=pcall(AuX.GetBoundKeyCode,AuX,RTL,"Keyboard")
if M6z and typeof(zzK)=="EnumItem"then pCN[RTL]=zzK end
end
end)
if not FOP then return end


local function Ehj(V4N,OAM,c2N)
if not FOP or(V4N and rdO.input:GetFocusedTextBox())then return end
c2N=c2N or"sprint"
local fTP=rdO.held[OAM]
if V4N then
if not fTP then
if not rdO.sendKey(true,OAM,false,game)then return end
fTP={}
rdO.held[OAM]=fTP
end
fTP[c2N]=true
elseif fTP and fTP[c2N]then
fTP[c2N]=nil
if not next(fTP)then
rdO.held[OAM]=nil
rdO.sendKey(false,OAM,false,game)
end
end
end
function rdO.releaseInputs()
for g6H in pairs(rdO.held)do rdO.sendKey(false,g6H,false,game)end
table.clear(rdO.held)
local CdX=rdO.mouse
rdO.mouse=nil
if CdX then rdO.sendMouse(CdX.X,CdX.Y,0,false,game,1)end
end
local function wwM(lQc,Kww)
local zZ0={}
Ehj(true,lQc,zZ0)
task.delay(Kww or(0.03+math.random()*0.04),Ehj,false,lQc,zZ0)
end
local function We0()wwM(pCN.SkillCheckTap)end
local function tBi(fIV)
if not FOP or not yV7.Autoplay then return end
local mJX={}
Ehj(true,pCN.Interact,mJX)
task.wait((tonumber(fIV)or 0)+0.06+math.random()*0.05)
Ehj(false,pCN.Interact,mJX)
end
local function bjC(JOj)
if not FOP or rdO.mouse or rdO.input:GetFocusedTextBox()then return end
local m8b=JOj.AbsolutePosition+JOj.AbsoluteSize/2
local ZBi=game:GetService("GuiService"):GetGuiInset()
local NXc=JOj:FindFirstAncestorWhichIsA("ScreenGui")
if NXc and NXc.IgnoreGuiInset then ZBi=Vector2.zero end
local FXt={X=m8b.X+ZBi.X,Y=m8b.Y+ZBi.Y}
if not rdO.sendMouse(FXt.X,FXt.Y,0,true,game,1)then return end
rdO.mouse=FXt
task.wait(0.05)
if rdO.mouse==FXt then
rdO.mouse=nil
rdO.sendMouse(FXt.X,FXt.Y,0,false,game,1)
end
end
local e7u,IqI=false,0
local function yjs(nYo)
if nYo==e7u then return end
e7u,IqI=nYo,os.clock()
Ehj(nYo,pCN.Sprint)
end


p94(rsq.Heartbeat:Connect(function()
if e7u and os.clock()-IqI>0.6 and PZP("HoldingSprint")==false then
e7u=false
Ehj(false,pCN.Sprint)
end
end))


local jcg=function()return{}end
local fqE=function()return{}end

local eqq=0
local function CoJ()return os.clock()<eqq end



local xPk={points=nil,i=1,heading=nil,stuck=0,bumps={}}

xPk.isLabs=function()
local ENG=r7d()
return ENG~=nil and ENG:GetAttribute("Labs")==true
end


do
local cx2,dpL=0,false
xPk.inElevator=function(Kd3,Kat)
local gCu=workspace:FindFirstChild("Elevators")
local GEW=gCu and gCu:FindFirstChild("Elevator")
local otf=GEW and GEW:FindFirstChild("ElevatorHitBox")
if not(otf and otf:IsA("BasePart"))then return false end
local cOz=Kat or 4
local FQF=otf.CFrame:PointToObjectSpace(Vector3.new(Kd3.X,otf.Position.Y,Kd3.Z))
return math.abs(FQF.X)<=otf.Size.X*0.5+cOz and math.abs(FQF.Z)<=otf.Size.Z*0.5+cOz
end
xPk.inClosedElevator=function(kVF)
local QcG=workspace:FindFirstChild("Elevators")
local efR=QcG and QcG:FindFirstChild("Elevator")
local Mto=efR and efR:FindFirstChild("ElevatorHitBox")
if not(Mto and Mto:IsA("BasePart"))then return false end

local VNn,GUN=r7d("GeneratorsCompleted"),r7d("RequiredGenerators")
local lEx=type(VNn)=="number"and type(GUN)=="number"and GUN>0 and VNn>=GUN
if not lEx then
return xPk.inElevator(kVF,6)
end
if os.clock()-cx2>0.5 then
cx2=os.clock()
local frt,ewD=efR:FindFirstChild("ElevatorDoor"),efR:FindFirstChild("Positions")
local aBG,YXJ=ewD and ewD:FindFirstChild("DoorOpen"),ewD and ewD:FindFirstChild("DoorClose")
if frt and frt:IsA("Model")and aBG and YXJ then
local drs=frt:GetPivot().Position
dpL=(drs-YXJ.Position).Magnitude<(drs-aBG.Position).Magnitude
else
dpL=false
end
end
if not dpL then return false end
return xPk.inElevator(kVF,2)
end
end


xPk.blockPart=function(yKc,vc0,glh)
local EF8,AsL=vc0.Size/2,vc0.CFrame
local IRG=math.abs(AsL.RightVector.X)*EF8.X+math.abs(AsL.UpVector.X)*EF8.Y+math.abs(AsL.LookVector.X)*EF8.Z
local izt=math.abs(AsL.RightVector.Z)*EF8.X+math.abs(AsL.UpVector.Z)*EF8.Y+math.abs(AsL.LookVector.Z)*EF8.Z
if IRG>40 or izt>40 then return 0 end
local rW3,sBN=0,1.5
local uTH=math.max(0,math.floor((vc0.Position.X-IRG-sBN-yKc.minX)/glh))
local CkO=math.min(yKc.w-1,math.ceil((vc0.Position.X+IRG+sBN-yKc.minX)/glh))
local t0E=math.max(0,math.floor((vc0.Position.Z-izt-sBN-yKc.minZ)/glh))
local Uxt=math.min(yKc.h-1,math.ceil((vc0.Position.Z+izt+sBN-yKc.minZ)/glh))
for Hdj=uTH,CkO do
for upy=t0E,Uxt do
local zP8=AsL:PointToObjectSpace(Vector3.new(yKc.minX+Hdj*glh,vc0.Position.Y,yKc.minZ+upy*glh))
if math.abs(zP8.X)<=EF8.X+sBN and math.abs(zP8.Z)<=EF8.Z+sBN then
local C7b=upy*yKc.w+Hdj
if not yKc.solid[C7b]then yKc.solid[C7b]=true rW3+=1 end
end
end
end
return rW3
end



local Z8E,LcO,iDF=2,3,1.7
local UlV
local eb9={DoorHitbox=1,ElevatorHitBox=1,ForceZone=1,MonsterBlocker=1,SpawnZones=1,InvisWall=1,DoorVisible=1}


local function Uor()
local Vjz={}
local pwj=workspace:FindFirstChild("Elevators")
local UOy=pwj and pwj:FindFirstChild("Elevator")
if not UOy then return Vjz end
for lSG,Zp9 in ipairs({"ElevatorDoor","TrapDoorL","TrapDoorR"})do
local Ecj=UOy:FindFirstChild(Zp9)
if Ecj then
if Ecj:IsA("BasePart")then Vjz[Ecj]=true end
for ogT,sPk in ipairs(Ecj:GetDescendants())do Vjz[sPk]=true end
end
end
return Vjz
end



local Fp0={}
local function D68(e9n)
local AVL=e9n.CollisionGroup
local wBQ=Fp0[AVL]
if wBQ==nil then
local xSD,Mwn=pcall(game:GetService("PhysicsService").CollisionGroupsAreCollidable,game:GetService("PhysicsService"),AVL,"Player")
wBQ=not xSD or Mwn==true
Fp0[AVL]=wBQ
end
return wBQ
end


do
local gT6,tRC=-1,0
xPk.searchSlice=CTN_NO_VIRTUALIZE(function(WVB,Bzh)
local VCX,u4Z=rdO.generation,yV7.Autoplay
local CYZ=ecA
local b35=Bzh and Bzh.revision
if ecA~=gT6 then gT6,tRC=ecA,os.clock()end
return function()
local sVP=os.clock()
if ecA~=gT6 then gT6,tRC=ecA,sVP end
local uuH=math.clamp(tonumber(yV7.ThinkBudgetMs)or 14,4,20)*0.001
local Yvz=sVP-tRC>=(xPk.noPfs and(uuH*1.25)or uuH)
if Yvz then
task.wait()
if ecA~=gT6 then gT6,tRC=ecA,os.clock()end
end
if Yvz or ecA~=CYZ then
CYZ=ecA
if not WVB.Parent or fxn()~=WVB then return false end
end
return FOP and VCX==rdO.generation and u4Z==yV7.Autoplay
and(not Bzh or(UlV==Bzh and Bzh.revision==b35))
end
end)
end
local function OnJ(EkO,PKJ,qOV,wy2)
if not PKJ then return true end
local DFi=PKJ:FindFirstChild("Monsters")
for Rpn,NFN in ipairs(PKJ:GetDescendants())do
if Rpn%64==0 and not wy2()then return false end
if NFN:IsA("BasePart")and NFN.CanCollide and not eb9[NFN.Name]and not qOV[NFN]and D68(NFN)
and not(DFi and NFN:IsDescendantOf(DFi))then
EkO[#EkO+1]=NFN
end
end
return true
end





local YeV=2.6
local oe6=CTN_NO_VIRTUALIZE(function()
local v35,UhO=fxn(),bHy()
if not(v35 and UhO)then return nil end
local JRw=UhO.Position.Y-3
local DHV,aZ7={},Uor()


local hik=workspace:FindFirstChild("Elevators")
local Mb2=hik and hik:FindFirstChild("Elevator")
if Mb2 then
for orn,mAz in ipairs({"TrapDoorL","TrapDoorR"})do
local f5i=Mb2:FindFirstChild(mAz)
if f5i then
if f5i:IsA("BasePart")then aZ7[f5i]=nil end
for jeu,QuK in ipairs(f5i:GetDescendants())do aZ7[QuK]=nil end
end
end
end
local OOf=xPk.searchSlice(v35)
if not OnJ(DHV,v35,aZ7,OOf)
or not OnJ(DHV,workspace:FindFirstChild("Borders"),aZ7,OOf)
or not OnJ(DHV,workspace:FindFirstChild("Elevators"),aZ7,OOf)then return nil end
local r8t,ZC1=UhO.Position.X-40,UhO.Position.Z-40
local MV0,LWp=UhO.Position.X+40,UhO.Position.Z+40



local qw8,uwm,GgA=iDF,LcO,5.5



do
local Xqi=BKA()
if Xqi and Xqi.HipHeight>0 then YeV=math.clamp(Xqi.HipHeight+0.35,1.2,2.6)end
end
do
local VGy=NKt()
local Cvh,lPJ,lHs=pcall(function()return VGy:GetBoundingBox()end)
if Cvh and lHs then
qw8=math.clamp(math.max(lHs.X,lHs.Z)/2*0.9+0.1,iDF,2.2)
uwm=qw8+1.3
GgA=math.clamp(lHs.Y+0.3,5.5,9)
end
end
local qiv={}
for wIe,qql in ipairs(DHV)do
if wIe%32==0 and not OOf()then return nil end
local UBI=qql.Size/2
local fHj=qql.CFrame
local SB7=math.abs(fHj.RightVector.X)*UBI.X+math.abs(fHj.UpVector.X)*UBI.Y+math.abs(fHj.LookVector.X)*UBI.Z
local oAm=math.abs(fHj.RightVector.Y)*UBI.X+math.abs(fHj.UpVector.Y)*UBI.Y+math.abs(fHj.LookVector.Y)*UBI.Z
local Jzp=math.abs(fHj.RightVector.Z)*UBI.X+math.abs(fHj.UpVector.Z)*UBI.Y+math.abs(fHj.LookVector.Z)*UBI.Z
if qql.Position.Y+oAm>JRw-14 and qql.Position.Y-oAm<JRw+20 and SB7<400 and Jzp<400 then
qiv[#qiv+1]={p=qql,rx=SB7,ry=oAm,rz=Jzp,half=UBI}
r8t,MV0=math.min(r8t,qql.Position.X-SB7),math.max(MV0,qql.Position.X+SB7)
ZC1,LWp=math.min(ZC1,qql.Position.Z-Jzp),math.max(LWp,qql.Position.Z+Jzp)
end
end
local DaI={room=v35,minX=r8t-4,minZ=ZC1-4,y=UhO.Position.Y,solid={},soft={},gy={},hazard={}}
DaI.w=math.ceil((MV0-r8t+8)/Z8E)
DaI.h=math.ceil((LWp-ZC1+8)/Z8E)


local Np2=RaycastParams.new()
Np2.FilterType=Enum.RaycastFilterType.Include
Np2.FilterDescendantsInstances=DHV
local xnU,sFg=JRw+14,JRw-14
local zKP,JWD={},{}
local op2=0
for B2f=0,DaI.h-1 do
for OPo=0,DaI.w-1 do
local Jqy=B2f*DaI.w+OPo
local H7b,ysn=DaI.minX+OPo*Z8E,DaI.minZ+B2f*Z8E
local dRb=xnU
for xDG=1,4 do
local p0U=workspace:Raycast(Vector3.new(H7b,dRb,ysn),Vector3.new(0,sFg-dRb,0),Np2)
if not p0U then break end
if p0U.Position.Y>JRw+10 or p0U.Normal.Y<0.55 then
dRb=p0U.Position.Y-0.05
else
DaI.gy[Jqy],zKP[Jqy]=p0U.Position.Y,p0U.Instance
JWD[p0U.Instance]=true
break
end
end
if not DaI.gy[Jqy]then DaI.solid[Jqy]=true end
op2+=1
if op2%32==0 and not OOf()then return nil end
end
end


for ZBA,pEq in ipairs(qiv)do
local gu9=pEq.p
local om4=JWD[gu9]and pEq.rx>=Z8E*2 and pEq.rz>=Z8E*2
if not om4 then
local p0g=gu9.CFrame
local qcc=math.floor((gu9.Position.X-pEq.rx-uwm-DaI.minX)/Z8E)
local Rqg=math.ceil((gu9.Position.X+pEq.rx+uwm-DaI.minX)/Z8E)
local I28=math.floor((gu9.Position.Z-pEq.rz-uwm-DaI.minZ)/Z8E)
local MHE=math.ceil((gu9.Position.Z+pEq.rz+uwm-DaI.minZ)/Z8E)
local Jvf,Iti=gu9.Position.Y-pEq.ry,gu9.Position.Y+pEq.ry
for fgH=math.max(0,qcc),math.min(DaI.w-1,Rqg)do
for ora=math.max(0,I28),math.min(DaI.h-1,MHE)do
local d2I=ora*DaI.w+fgH
op2+=1
if op2%128==0 and not OOf()then return nil end
local VG4=DaI.gy[d2I]
if VG4 and zKP[d2I]~=gu9 and Iti>VG4+1.2 and Jvf<VG4+GgA then
local BEM=p0g:PointToObjectSpace(Vector3.new(DaI.minX+fgH*Z8E,gu9.Position.Y,DaI.minZ+ora*Z8E))
local NHY,ioz=math.abs(BEM.X)-pEq.half.X,math.abs(BEM.Z)-pEq.half.Z
if NHY<=qw8 and ioz<=qw8 then
DaI.solid[d2I]=true
elseif NHY<=uwm and ioz<=uwm then
DaI.soft[d2I]=true
end
end
end
end
end
if ZBA%32==0 and not OOf()then return nil end
end
if not OOf()then return nil end

do
local olJ=math.clamp(math.round((UhO.Position.X-DaI.minX)/Z8E),0,DaI.w-1)
local bnx=math.clamp(math.round((UhO.Position.Z-DaI.minZ)/Z8E),0,DaI.h-1)
local pJ7=bnx*DaI.w+olJ
if not DaI.gy[pJ7]then
DaI.gy[pJ7]=JRw
DaI.solid[pJ7]=nil
end
end
DaI.count=#qiv
DaI.built=os.clock()


local Gjg=xPk.learnedWalls
if Gjg and Gjg.room==v35 then
for elP,uBa in ipairs(Gjg.list)do

local wTE=math.clamp(math.round((uBa.X-DaI.minX)/Z8E),0,DaI.w-1)
local con=math.clamp(math.round((uBa.Z-DaI.minZ)/Z8E),0,DaI.h-1)
local hYM=con*DaI.w+wTE
if not DaI.solid[hYM]then DaI.solid[hYM]=true DaI.learned=(DaI.learned or 0)+1 end
end
for VVb in pairs(Gjg.parts or{})do
if VVb.Parent then DaI.learned=(DaI.learned or 0)+xPk.blockPart(DaI,VVb,Z8E)end
end
end
local v1M=xPk.pocketMemory
if v1M and v1M.room==v35 then
DaI.chasePockets={}
for sC7,pZa in ipairs(v1M.cells)do
local cMO,UtE=math.round((pZa.X-DaI.minX)/Z8E),math.round((pZa.Z-DaI.minZ)/Z8E)
local SJD=UtE*DaI.w+cMO
if cMO>=0 and cMO<DaI.w and UtE>=0 and UtE<DaI.h and DaI.gy[SJD]and math.abs(DaI.gy[SJD]-pZa.Y)<=YeV then
DaI.chasePockets[SJD]=true
end
end
end
UlV=DaI
return DaI
end)

local function JTb(s33,nX4)
return math.clamp(math.round((nX4.X-s33.minX)/Z8E),0,s33.w-1),math.clamp(math.round((nX4.Z-s33.minZ)/Z8E),0,s33.h-1)
end
local function WQ4(BmR,WBJ,Kun)
return Vector3.new(BmR.minX+(WBJ%BmR.w)*Z8E,(BmR.gy[WBJ]or BmR.y-3)+(Kun or 3),BmR.minZ+(WBJ//BmR.w)*Z8E)
end
local function bar(WWH,VKS,Q5I)
local Kb6,mxl=WWH.gy[VKS],WWH.gy[Q5I]
return Kb6~=nil and mxl~=nil and math.abs(Kb6-mxl)<=YeV
end

local function byD(g1u,f24,Y1Y,PZ4)
local Jzk,zbu
local Wp2,f5k,Wsp,fHz=g1u.w,g1u.h,g1u.solid,g1u.gy
for dAm=0,14 do
for sUv=-dAm,dAm do


local Pjq=(sUv==-dAm or sUv==dAm)and 1 or 2*dAm
for rqy=-dAm,dAm,Pjq do
local TCv,lEl=f24+sUv,Y1Y+rqy
local dPd=lEl*Wp2+TCv
if TCv>=0 and lEl>=0 and TCv<Wp2 and lEl<f5k and not Wsp[dPd]and fHz[dPd]then
if not PZ4 or math.abs(fHz[dPd]-PZ4)<=5 then return TCv,lEl end
if not Jzk then Jzk,zbu=TCv,lEl end
end
end
end
end
return Jzk,zbu
end
local function Jkd(sMZ,O8J,Ar4,sz9,Zas)
if next(xPk.blotHands)and xPk.handBlocked(WQ4(sMZ,Ar4*sMZ.w+O8J),WQ4(sMZ,Zas*sMZ.w+sz9),1.5)then return false end
local vMm=math.max(math.abs(sz9-O8J),math.abs(Zas-Ar4))*2
local St0=sMZ.soft[Ar4*sMZ.w+O8J]or sMZ.soft[Zas*sMZ.w+sz9]
local vwq=sMZ.hazard[Ar4*sMZ.w+O8J]or sMZ.hazard[Zas*sMZ.w+sz9]
local j49=Ar4*sMZ.w+O8J
for iO1=0,vMm do
local TQT=vMm==0 and 0 or iO1/vMm
local Tkg,xX8=math.round(O8J+(sz9-O8J)*TQT),math.round(Ar4+(Zas-Ar4)*TQT)
local jOV=xX8*sMZ.w+Tkg
if sMZ.solid[jOV]or(not St0 and sMZ.soft[jOV])or(not vwq and sMZ.hazard[jOV])then return false end
if jOV~=j49 then
local cn7,tIn=j49%sMZ.w,j49//sMZ.w
if sMZ.solid[tIn*sMZ.w+Tkg]or sMZ.solid[xX8*sMZ.w+cn7]or not bar(sMZ,j49,jOV)then return false end
end
j49=jOV
end
return true
end





local ryy=CTN_NO_VIRTUALIZE(function(mdS)
local Pzi=bHy()
if not Pzi then return nil end
local y7I,MfF=byD(mdS,JTb(mdS,Pzi.Position))
if not y7I then return nil end
local y00,AJW,ZJS,Cfk=mdS.w,mdS.h,mdS.solid,mdS.gy
local tyT=MfF*y00+y7I
if mdS.reach and mdS.reach[tyT]then return mdS.reach end
local Wac,Qbk=xPk.searchSlice(mdS.room,mdS),0
local Vvo,hRm,wka={[tyT]=true},{tyT},1
while wka>0 do
Qbk+=1
if Qbk%128==0 and not Wac()then return nil end
local g8C=hRm[wka]
hRm[wka]=nil
wka-=1
local n4b,M8P,TkR=g8C%y00,g8C//y00,Cfk[g8C]
for lIq=1,4 do
local cVf,ujL=n4b+(lIq==1 and 1 or lIq==2 and-1 or 0),M8P+(lIq==3 and 1 or lIq==4 and-1 or 0)
local WGF=ujL*y00+cVf
if cVf>=0 and ujL>=0 and cVf<y00 and ujL<AJW and not ZJS[WGF]and not Vvo[WGF]then
local Kgh=Cfk[WGF]
if TkR and Kgh and math.abs(TkR-Kgh)<=YeV then
Vvo[WGF]=true
wka+=1
hRm[wka]=WGF
end
end
end
end
mdS.reach=Vvo
return Vvo
end)


local function cbz(lNr,MgZ)
local qmE,uPN={},0
local jYI=WMS:GetTagged("IchorPuddleZone")
for vQK,kzD in ipairs(fqE())do jYI[#jYI+1]=kzD end
for x59,TFC in ipairs(jYI)do
if TFC:IsA("BasePart")and TFC.Parent then
local RGz=TFC.Size/2
local Csv=math.abs(TFC.CFrame.RightVector.X)*RGz.X+math.abs(TFC.CFrame.LookVector.X)*RGz.Z+2.5
local sZ0=math.abs(TFC.CFrame.RightVector.Z)*RGz.X+math.abs(TFC.CFrame.LookVector.Z)*RGz.Z+2.5
local aMU,tTX=JTb(lNr,TFC.Position-Vector3.new(Csv,0,sZ0))
local IsX,Ap4=JTb(lNr,TFC.Position+Vector3.new(Csv,0,sZ0))
for jBe=aMU,IsX do
for aoP=tTX,Ap4 do
uPN+=1
if uPN%64==0 and not MgZ()then return false end
local S6P=TFC.CFrame:PointToObjectSpace(Vector3.new(lNr.minX+jBe*Z8E,TFC.Position.Y,lNr.minZ+aoP*Z8E))
if math.abs(S6P.X)<=RGz.X+2.5 and math.abs(S6P.Z)<=RGz.Z+2.5 then
qmE[aoP*lNr.w+jBe]=true
end
end
end
end
end
lNr.hazard=qmE
return true
end

local eRA={{1,0,1},{-1,0,1},{0,1,1},{0,-1,1},{1,1,1.414},{1,-1,1.414},{-1,1,1.414},{-1,-1,1.414}}
local Yex=CTN_NO_VIRTUALIZE(function(edi)
local n5i=bHy()
if not(n5i and edi)then return nil end
local GZr=UlV
if not GZr or GZr.room~=fxn()or not GZr.room.Parent or math.abs(n5i.Position.Y-GZr.y)>20 then GZr=oe6()end
if not GZr then return nil end


local KjA=xPk.searchSlice(GZr.room,GZr)
local sip,kOm=os.clock(),xPk.dangerScale or 1
if not GZr.hazardAt or sip-GZr.hazardAt>0.5 then
if not cbz(GZr,KjA)then return nil end
sip=os.clock()
GZr.hazardAt=sip
end
if not GZr.dangerAt or sip-GZr.dangerAt>0.15 or GZr.dangerScale~=kOm then


local wvs={}
for xrU,Aih in ipairs(jcg())do
wvs[#wvs+1]={(Aih[1]-GZr.minX)/Z8E,(Aih[2]-GZr.minZ)/Z8E,Aih[3]/Z8E,Aih[4]*kOm}
end
GZr.srcs,GZr.dcache,GZr.dangerAt,GZr.dangerScale=wvs,{},sip,kOm
end
local ZSi,HUe=byD(GZr,JTb(GZr,n5i.Position))
local B1z,yth=JTb(GZr,edi)
local X3A,MFt=byD(GZr,B1z,yth,edi.Y-3)
if not(ZSi and X3A)then return nil end
local Qdi,Gxf,w1y,OPj,ymW,oOt=GZr.w,GZr.h,GZr.solid,GZr.soft,GZr.hazard,GZr.gy
local O3T,Zzr=HUe*Qdi+ZSi,MFt*Qdi+X3A
local edL=xPk.thinkDepth and xPk.thinkDepth()or 3
local LoU=({1.65,1.4,1.28,1.1})[edL]or 1.28
local ugm=({1400,2600,4200,7000})[edL]or 4200
GZr.pCache=GZr.pCache or{}
local ClB=O3T*1048576+Zzr
local qX1=GZr.pCache[ClB]
if qX1 and sip-qX1.at<0.25 and qX1.dat==GZr.dangerAt and qX1.d==edL then
return qX1.pts
end
local jtJ,cUN,Rs3=GZr.srcs,GZr.dcache,#GZr.srcs
local g6I=xPk.handZones()
local ZHs=#g6I>0
local BZa,Wxs=GZr.minX,GZr.minZ
local function FQN(FBD,PWd,ooX)
local nIm=cUN[FBD]
if nIm then return nIm end
nIm=0
for jZ5=1,Rs3 do
local UGK=jtJ[jZ5]
local T2T,Kzw=PWd-UGK[1],ooX-UGK[2]
local r75,YIb=T2T*T2T+Kzw*Kzw,UGK[3]
local jJv=YIb*YIb
if r75<jJv then nIm+=YIb*(1-r75/jJv)*UGK[4]end
end
cUN[FBD]=nIm
return nIm
end

local gPc,Qm4,Abp={[O3T]=0},{},{}
local HGo,Top,PbW={0},{O3T},1
local zHb,c0j=false,0
while PbW>0 do
if c0j%48==0 and not KjA()then return nil end
c0j+=1
if c0j>ugm then break end
local FlR=Top[1]
local d8n,yUN=HGo[PbW],Top[PbW]
HGo[PbW],Top[PbW]=nil,nil
PbW-=1
if PbW>0 then
local Hne=1
while true do
local CDe=Hne*2
if CDe>PbW then break end
if CDe<PbW and HGo[CDe+1]<HGo[CDe]then CDe+=1 end
if HGo[CDe]>=d8n then break end
HGo[Hne],Top[Hne]=HGo[CDe],Top[CDe]
Hne=CDe
end
HGo[Hne],Top[Hne]=d8n,yUN
end
if FlR==Zzr then zHb=true break end
if not Abp[FlR]then
Abp[FlR]=true
local ajs,nMS,HZF,MOy=FlR%Qdi,FlR//Qdi,oOt[FlR],gPc[FlR]
for BWI=1,8 do
local Dpw=eRA[BWI]
local yAQ,r8R=ajs+Dpw[1],nMS+Dpw[2]
if yAQ>=0 and r8R>=0 and yAQ<Qdi and r8R<Gxf then
local aRw=r8R*Qdi+yAQ
local WUn=oOt[aRw]
if not Abp[aRw]and not w1y[aRw]and not w1y[nMS*Qdi+yAQ]and not w1y[r8R*Qdi+ajs]
and HZF and WUn and math.abs(HZF-WUn)<=YeV then
if ZHs then
local x9l,W0l=BZa+yAQ*Z8E,Wxs+r8R*Z8E
local z5W=false
for UgE=1,#g6I do
local jOY=g6I[UgE]
local FEn=jOY.radius+4
local LK4,TTL=x9l-jOY.pos.X,W0l-jOY.pos.Z
if LK4*LK4+TTL*TTL<=FEn*FEn then z5W=true break end
end
if z5W and xPk.handBlocked(WQ4(GZr,FlR),WQ4(GZr,aRw),1.5)then continue end
end
local IaS=MOy+Dpw[3]+FQN(aRw,yAQ,r8R)+(OPj[aRw]and 4 or 0)+(ymW[aRw]and 30 or 0)
if IaS<(gPc[aRw]or math.huge)then
gPc[aRw],Qm4[aRw]=IaS,FlR

local pQ4,RsN=math.abs(yAQ-X3A),math.abs(r8R-MFt)
local cdU=IaS+(pQ4>RsN and pQ4+0.414*RsN or RsN+0.414*pQ4)*LoU
PbW+=1
local XCB=PbW
while XCB>1 do
local qPS=XCB//2
if HGo[qPS]<=cdU then break end
HGo[XCB],Top[XCB]=HGo[qPS],Top[qPS]
XCB=qPS
end
HGo[XCB],Top[XCB]=cdU,aRw
end
end
end
end
end
end
if not zHb then
if os.clock()-(GZr.built or 0)>5 then UlV=nil end
return nil
end
local QgO,smh={},Zzr
while smh do QgO[#QgO+1]=smh smh=Qm4[smh]end
local pxe=#QgO
for Rn6=1,pxe//2 do QgO[Rn6],QgO[pxe+1-Rn6]=QgO[pxe+1-Rn6],QgO[Rn6]end



local iQH,QVe={{Position=WQ4(GZr,O3T)}},1
while QVe<pxe do
local O2m=math.min(pxe,QVe+50)
local jOM,qJn=QgO[QVe]%Qdi,QgO[QVe]//Qdi


while O2m>QVe+1 do
if(O2m-QVe)%5==0 and not KjA()then return nil end
local uE3,z7d=QgO[O2m]%Qdi,QgO[O2m]//Qdi
if Jkd(GZr,jOM,qJn,uE3,z7d)then
local ZXx=math.max(math.abs(uE3-jOM),math.abs(z7d-qJn))
local Zo3=gPc[QgO[O2m]]-gPc[QgO[QVe]]-(O2m-QVe)+0.1
for GbP=1,ZXx do
local yqF,fFt=math.round(jOM+(uE3-jOM)*GbP/ZXx),math.round(qJn+(z7d-qJn)*GbP/ZXx)
Zo3-=FQN(fFt*Qdi+yqF,yqF,fFt)
if Zo3<0 then break end
end
if Zo3>=0 then break end
end
O2m-=1
end
iQH[#iQH+1]={Position=WQ4(GZr,QgO[O2m])}
QVe=O2m
end
if GZr.pCache then
GZr.pCacheN=(GZr.pCacheN or 0)+1
if GZr.pCacheN>=96 then
table.clear(GZr.pCache)
GZr.pCacheN=1
end
GZr.pCache[ClB]={at=sip,dat=GZr.dangerAt,d=edL,pts=iQH}
end
return iQH
end)




local ftj={}
do
local Pci,fKn=0,0
function xPk.cachePath(bzb,Ric,bdf)
local EUP=os.clock()
if EUP>=fKn or Pci>=128 then
Pci=0
for ngk,aaU in pairs(ftj)do
if EUP-aaU.at>=3 then ftj[ngk]=nil else Pci+=1 end
end
if Pci>=128 then table.clear(ftj);Pci=0 end
fKn=EUP+3
end
if not ftj[bzb]then Pci+=1 end
ftj[bzb]={at=EUP,from=Ric,pts=bdf}
end
end
local function dML(FXC)
local kiG,x91,AjZ=rdO.generation,yV7.Autoplay,fxn()
local EXZ=bHy()


local ZHS=0
if EXZ then
for zTF,Hkh in ipairs(xPk.bumps)do
if os.clock()-Hkh.t<8 and(Hkh.pos-EXZ.Position).Magnitude<10 then ZHS+=1 end
end
end
local Glq=(ZHS<3 or xPk.noPfs)and Yex(FXC)or nil
if not FOP or rdO.generation~=kiG or x91~=yV7.Autoplay or fxn()~=AjZ then return nil end
if Glq then return Glq end
if xPk.noPfs or not(EXZ and FXC)then return nil end
local iPT=("%d,%d,%d"):format(math.round(FXC.X/4),math.round(FXC.Y/4),math.round(FXC.Z/4))
local jPN=ftj[iPT]
if jPN and os.clock()-jPN.at<3 and(jPN.from-EXZ.Position).Magnitude<6 then return jPN.pts or(ZHS>=3 and Yex(FXC)or nil)end
local NYa
local uFk=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=4})
local uWP=pcall(function()uFk:ComputeAsync(EXZ.Position,FXC)end)
if not FOP or rdO.generation~=kiG or x91~=yV7.Autoplay or fxn()~=AjZ then return nil end
if uWP and uFk.Status==Enum.PathStatus.Success then
NYa={}
for jzI,oWU in ipairs(uFk:GetWaypoints())do NYa[#NYa+1]={Position=oWU.Position+Vector3.new(0,3,0)}end
if#NYa==0 then NYa=nil end
end
xPk.cachePath(iPT,EXZ.Position,NYa)
if not NYa and ZHS>=3 then NYa=Yex(FXC)end
return NYa
end

local function P6D(q3F)
local SKI=dML(q3F)
if not(SKI and next(xPk.blotHands))then return SKI end
local UIH=bHy()
if not UIH then return nil end
local function Qc8(vFd)
local DKA=UIH.Position
for BWq,eFW in ipairs(vFd)do
if BWq==1 and B7o(DKA,eFW.Position)<2 then continue end
if xPk.handBlocked(DKA,eFW.Position)then return false end
DKA=eFW.Position
end
return true
end
if Qc8(SKI)then return SKI end

local mSF=Yex(q3F)
return mSF and Qc8(mSF)and mSF or nil
end


xPk.legClear=function(tvg,qRZ)
if xPk.handBlocked(tvg.Position,qRZ)then return false end
local LLM=Wt7(qRZ-tvg.Position)
if LLM.Magnitude<0.1 then return true end
local kTY=RaycastParams.new()
kTY.FilterType=Enum.RaycastFilterType.Exclude
local BRH={tvg.Parent}
local Aen,q7V=b7i(),fxn()
local fpE=q7V and q7V:FindFirstChild("Monsters")
if Aen then BRH[#BRH+1]=Aen end
if fpE then BRH[#BRH+1]=fpE end
kTY.FilterDescendantsInstances=BRH
kTY.RespectCanCollide=true
kTY.CollisionGroup=tvg.CollisionGroup
local u7U=CFrame.lookAt(tvg.Position,tvg.Position+LLM)
return workspace:Blockcast(u7U,Vector3.new(2.8,3,0.2),LLM,kTY)==nil
end

local function eJ6(hS2)
if not FOP then return end


local WX4,yQ2=1,bHy()
if yQ2 and hS2 and#hS2>=2 then
local IAN,R0K=math.huge,0
for rjv=1,#hS2-1 do
local DfG,R1R=Wt7(hS2[rjv].Position),Wt7(hS2[rjv+1].Position)
local eMc,b9u=R1R-DfG,Wt7(yQ2.Position)
if R0K>30 then break end
R0K+=eMc.Magnitude
local A4A=eMc.Magnitude>0.01 and math.clamp((b9u-DfG):Dot(eMc)/eMc:Dot(eMc),0,1)or 0
local BX2=(DfG+eMc*A4A-b9u).Magnitude
if BX2<IAN-0.01 then IAN,WX4=BX2,rjv+1 end
end
if IAN>6 or not xPk.legClear(yQ2,hS2[WX4].Position)then WX4=1 end
end


xPk.points,xPk.i=hS2,WX4
end
local QOa=false

xPk.keys={}
local function NN3(ex4,YRt,ubH,J3N)
local o9D=xPk.keys
for FAe,PY1 in pairs({W=ex4,A=YRt,S=ubH,D=J3N})do
if(o9D[FAe]or false)~=PY1 then
o9D[FAe]=PY1
Ehj(PY1,Enum.KeyCode[FAe],"move")
end
end
QOa=ex4 or YRt or ubH or J3N
end
local function Pus(Xm7)NN3(Xm7,false,false,false)end



xPk.markBlocked=function(UHM,u2r)
local dsp=UlV
if not(dsp and u2r)then return end
local Zoa,a1c=JTb(dsp,UHM)
local BLC=a1c*dsp.w+Zoa
for cNv,Mkd in ipairs({1.6,3.2})do
local lOW,a21=JTb(dsp,UHM+u2r*Mkd)
local sW2=a21*dsp.w+lOW
if sW2~=BLC and not dsp.solid[sW2]then
dsp.solid[sW2]=true
dsp.learned=(dsp.learned or 0)+1
local jI8=xPk.learnedWalls
if not jI8 or jI8.room~=dsp.room then jI8={room=dsp.room,list={}}xPk.learnedWalls=jI8 end
jI8.list[#jI8.list+1]=Vector3.new(dsp.minX+lOW*Z8E,0,dsp.minZ+a21*Z8E)
end
end
dsp.reach=nil
dsp.revision=(dsp.revision or 0)+1

local xBR=NKt()
local Tp4=RaycastParams.new()
Tp4.FilterType=Enum.RaycastFilterType.Exclude

local vcV,sbU={xBR},dsp.room and dsp.room:FindFirstChild("Monsters")
if b7i()then vcV[#vcV+1]=b7i()end
if sbU then vcV[#vcV+1]=sbU end
Tp4.FilterDescendantsInstances=vcV
Tp4.RespectCanCollide=true
pcall(function()Tp4.CollisionGroup=bHy().CollisionGroup end)
local kTr=BKA()and BKA().HipHeight or 2
local Khx=workspace:Raycast(UHM,u2r*4,Tp4)or workspace:Raycast(UHM-Vector3.new(0,2,0),u2r*4,Tp4)
or workspace:Raycast(UHM-Vector3.new(0,kTr+1.6,0),u2r*4,Tp4)
if not Khx then

local Jyg,cYj=Vector3.new(-u2r.Z,0,u2r.X)*1.7,Vector3.new(0,kTr+1,0)
for bOU,KmT in ipairs({Jyg,-Jyg,Jyg-cYj,-Jyg-cYj})do
Khx=workspace:Raycast(UHM+KmT,u2r*3.5,Tp4)
if Khx then break end
end
end
local ZsW=Khx and Khx.Instance


local EiA=workspace:FindFirstChild("Elevators")
if ZsW and ZsW:IsA("BasePart")and ZsW.CanCollide and not ZsW:IsDescendantOf(xBR)and not(EiA and ZsW:IsDescendantOf(EiA))then
local a9L=xPk.learnedWalls
if not a9L or a9L.room~=dsp.room then a9L={room=dsp.room,list={}}xPk.learnedWalls=a9L end
a9L.parts=a9L.parts or{}
if not a9L.parts[ZsW]then
a9L.parts[ZsW]=true
dsp.learned=(dsp.learned or 0)+xPk.blockPart(dsp,ZsW,Z8E)
end
end
local MWf=os.clock()
xPk.bumps[#xPk.bumps+1]={t=MWf,pos=UHM}
while#xPk.bumps>12 do table.remove(xPk.bumps,1)end
xPk.bumpAt=MWf
RtK="Bumped "..(ZsW and(ZsW.Parent and ZsW.Parent.Name.."."or"")..ZsW.Name or"nothing (no ray hit)")
end
local function MRC()
xPk.points=nil
xPk.heading=nil
xPk.sector=nil
xPk.stuck=0
Pus(false)
end






local bGS
local xaY,nuY,J2h=0,0,os.clock()
local zrO=CTN_NO_VIRTUALIZE(function(oxA)
nuY+=1
if os.clock()-J2h>=1 then xaY,nuY,J2h=nuY,0,os.clock()end
local ZtJ,HZy,kWp=BKA(),bHy(),workspace.CurrentCamera
if not(ZtJ and HZy and kWp and xPk.points and ZtJ.Health>0)then Pus(false)return end
local XDJ=xPk.points
if#XDJ==0 then MRC()return end
while xPk.i<#XDJ do
local stP=B7o(XDJ[xPk.i].Position,HZy.Position)
if stP>=2.5 or(stP>=1 and not xPk.legClear(HZy,XDJ[xPk.i+1].Position))then break end
xPk.i+=1
end
if xPk.handBlocked(HZy.Position,XDJ[xPk.i].Position)then
xPk.sideUntil=nil
MRC()
return
end
local XTa=Wt7(XDJ[xPk.i].Position-HZy.Position)
if XTa.Magnitude<1 then MRC()return end
xPk.want=XTa.Unit
local OAt=Wt7(kWp.CFrame.LookVector)
if OAt.Magnitude<0.01 then Pus(false)return end
OAt=OAt.Unit
local itX=Vector3.new(-OAt.Z,0,OAt.X)
local TIj=bGS()
xPk.fastTurn=xPk.fleeing or CoJ()or TIj.chaser~=nil or TIj.seen or TIj.nearest<yV7.FleeRange or xPk.stuck>0
or(xPk.isIced and xPk.isIced()and TIj.nearest<48)




local mji=TIj.chaser
xPk.chaseLead=mji and not CoJ()and xPk.stuck==0
and TIj.nearest>mji.p.kill+math.max(18,mji.speed*1.1)
local e8J=xPk.want
if not xPk.fastTurn and XTa.Magnitude>6 and xPk.heading and xPk.heading:Dot(e8J)>math.cos(math.rad(16))then
e8J=xPk.heading:Lerp(e8J,1-math.exp(-10*oxA)).Unit
end
xPk.heading=e8J
local Guz=math.atan2(e8J:Dot(itX),e8J:Dot(OAt))
local hRE=math.round(Guz/(math.pi/4))

local i8E=xPk.sector
if i8E then
local SZL=(Guz-i8E*math.pi/4+math.pi)%(2*math.pi)-math.pi
if math.abs(SZL)<math.rad(30)then hRE=i8E end
end

local ha5=os.clock()





if QOa and not HZy.Anchored and ZtJ.WalkSpeed>0.5 and not(NKt()and NKt():GetAttribute("IceSkatingMode"))then
local JrK,VmW=xPk.keys,Wt7(ZtJ.MoveDirection)
local KR1=OAt*((JrK.W and 1 or 0)-(JrK.S and 1 or 0))+itX*((JrK.D and 1 or 0)-(JrK.A and 1 or 0))
local vOA=VmW.Magnitude<0.05 or(KR1.Magnitude>0.1 and VmW.Unit:Dot(KR1.Unit)<0.8)
xPk.deadIn=vOA and(xPk.deadIn or 0)+oxA or 0
if not vOA then xPk.rekeyN=0 end
if xPk.deadIn>0.3 and ha5>(xPk.rekeyHold or 0)then
xPk.deadIn,xPk.rekeys,xPk.rekeyN=0,(xPk.rekeys or 0)+1,(xPk.rekeyN or 0)+1

if xPk.rekeyN>=3 then xPk.rekeyN,xPk.rekeyHold=0,ha5+2 end
xPk.sector,xPk.stuck=nil,0
NN3(false,false,false,false)
return
end
else
xPk.deadIn=0
end
if xPk.stuck>1 and ha5>(xPk.sideUntil or 0)+0.6 then
xPk.sideUntil,xPk.sideDir=ha5+0.45,(math.random()<0.5 and-2 or 2)
end
if next(xPk.blotHands)then
local function Bo1(GJx)
local GEC=GJx*math.pi/4
local o5k=OAt*math.cos(GEC)+itX*math.sin(GEC)
return xPk.handBlocked(HZy.Position,HZy.Position+o5k*math.max(3,ZtJ.WalkSpeed*(oxA+0.08)))
end
if ha5<(xPk.sideUntil or 0)and Bo1(hRE+xPk.sideDir)then xPk.sideUntil=nil end
if Bo1(hRE)then
local m1T=Guz>hRE*math.pi/4 and 1 or-1
if not Bo1(hRE+m1T)then hRE=(hRE+m1T+4)%8-4
elseif not Bo1(hRE-m1T)then hRE=(hRE-m1T+4)%8-4
else MRC()return end
xPk.sideUntil=nil
end
end
if ha5<(xPk.sideUntil or 0)then
hRE=(hRE+xPk.sideDir+4)%8-4
xPk.sector=nil
NN3(hRE>=-1 and hRE<=1,hRE<=-1 and hRE>=-3,hRE>=3 or hRE<=-3,hRE>=1 and hRE<=3)
xPk.stuck=Wt7(HZy.AssemblyLinearVelocity).Magnitude<2 and xPk.stuck+oxA or 0
return
end
xPk.sector=hRE
if not QOa then xPk.moveFrom=os.clock()end
NN3(hRE>=-1 and hRE<=1,hRE<=-1 and hRE>=-3,hRE>=3 or hRE<=-3,hRE>=1 and hRE<=3)


local WKI=os.clock()-(xPk.moveFrom or 0)>0.5
xPk.stuck=(WKI and Wt7(HZy.AssemblyLinearVelocity).Magnitude<2)and xPk.stuck+oxA or 0

if xPk.stuck>(bGS().chaser and 0.25 or 0.5)and os.clock()-(xPk.markedAt or 0)>0.4 and(xPk.deadIn or 0)<0.05 then
xPk.markedAt=os.clock()
pcall(xPk.markBlocked,HZy.Position,xPk.want)
end
end)
do
local DWt
rsq:BindToRenderStep("DandyHubMove",Enum.RenderPriority.Input.Value+1,function(H2M)
local hj6,uI1=pcall(zrO,H2M)
if not hj6 then rdO.fault("Movement",uI1)end
if not hj6 and uI1~=DWt then DWt=uI1 warn("[DandyHub] mover error:",uI1)end
end)
rdO.moveBound=true
end

rsq:BindToRenderStep("DandyHubCamera",Enum.RenderPriority.Camera.Value+1,CTN_NO_VIRTUALIZE(function(e9p)
local Sw6=bHy()
if not(xPk.points and xPk.want and Sw6)then return end
local xGJ=workspace.CurrentCamera
if not xGJ or xGJ.CameraType==Enum.CameraType.Scriptable then return end
local zGZ=xGJ.CFrame.LookVector
local l9v=Wt7(zGZ)
if l9v.Magnitude<0.01 then return end
local CFA=math.atan2(l9v.X,l9v.Z)
local RPj=math.atan2(xPk.want.X,xPk.want.Z)
local JMa=(RPj-CFA+math.pi)%(2*math.pi)-math.pi
local TmI
if xPk.fastTurn then
local d7e=xPk.chaseLead and 7+4*math.clamp((math.abs(JMa)-math.rad(35))/math.rad(30),0,1)or 11
TmI=JMa*(1-math.exp(-d7e*e9p))
else


local iFz=math.min(e9p,0.1)
local ueu=math.rad(145)*iFz
TmI=math.clamp(JMa*(1-math.exp(-4.5*iFz)),-ueu,ueu)
end
local r1z=xGJ.Focus.Position
local Rip=xGJ.CFrame.Position-r1z

if Rip.Magnitude<0.5 then
xGJ.CFrame=CFrame.new(xGJ.CFrame.Position)*CFrame.Angles(0,TmI,0)*xGJ.CFrame.Rotation
return
end
xGJ.CFrame=CFrame.new(r1z+CFrame.Angles(0,TmI,0):VectorToWorldSpace(Rip),r1z)
end))
rdO.cameraBound=true


local function peZ(WXz,IEd,AK4,LEs)
if not WXz then return false end
local FVt,zMp,oOA=NKt(),fxn(),rdO.generation
local function cEv()
return FOP and yV7.Autoplay and rdO.generation==oOA and NKt()==FVt and fxn()==zMp
end
if not cEv()then return false end
local Ocg=P6D(WXz)
if not cEv()then return false end
xPk.lastPathOk,xPk.lastGoal=Ocg~=nil,WXz
if not Ocg then return false end
eJ6(Ocg)
local OuN,GfX=os.clock(),os.clock()
local LGK,ef3,Wv0,kDB=math.huge,os.clock(),false,false
while cEv()do
local GXh=bHy()
if not GXh then break end
if CoJ()then task.wait(0.05)GfX=0 ef3=os.clock()continue end
local c4N=B7o(WXz,GXh.Position)
if c4N<=IEd then MRC()return true end
if AK4 and AK4()then MRC()return false end

if LEs and not xPk.points then
local DOs=c4N<=LEs
MRC()
return DOs
end

if not xPk.points and c4N<25 and not kDB and xPk.legClear(GXh,WXz)then
kDB=true
eJ6({{Position=WXz}})
GfX=os.clock()+2
end

if c4N<LGK-1.5 then LGK,ef3=c4N,os.clock()end
if os.clock()-ef3>3 and not Wv0 then
Wv0,ef3,UlV=true,os.clock(),nil
GfX=0
kDB=false
elseif os.clock()-ef3>3 and Wv0 then
break
end
if os.clock()-OuN>40 then break end
if(xPk.stuck>0.9 and os.clock()-GfX>0.4)or not xPk.points or os.clock()-GfX>1 then
GfX=os.clock()
local h84=P6D(WXz)
if not cEv()then break end
if h84 then eJ6(h84)elseif xPk.stuck>2.5 then break end
end
task.wait(0.05)
end
MRC()
return false
end






local p52={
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

local Afl={
BobetteMonster={VisionRadius=80,InstantRadius=40,LineOfSight=0.5,HearingRadius=180,
WalkSpeed=8,RunSpeed=25,KillRadius=4,InterestTime=2.5},
CoalMonster={VisionRadius=70,InstantRadius=35,LineOfSight=0.6,HearingRadius=150,
WalkSpeed=8,RunSpeed=18,KillRadius=3.33,InterestTime=5},
GingerMonster={VisionRadius=65,InstantRadius=28,LineOfSight=0.45,HearingRadius=110,
WalkSpeed=7.5,RunSpeed=14,KillRadius=3.33,InterestTime=7},
RudieMonster={VisionRadius=60,InstantRadius=26,LineOfSight=0.4,HearingRadius=125,
WalkSpeed=10,RunSpeed=18,KillRadius=3.33,InterestTime=1.5},
}


local function u84(aH0)
if type(aH0)~="string"then return end
if p52[aH0]then return aH0 end
local rSB=aH0:gsub("^Experimental ",""):gsub("^Twisted ",""):gsub("Monster$",""):gsub("[%s&]","")
if rSB=="Blot"then rSB="Blott"end
if rSB=="BlueBobette"or rSB=="GiantBobette"then return rSB end
local Bnx=rSB.."Monster"
if p52[Bnx]then return Bnx end
return nil
end
function rdO.knownRig(Y3p)
if p52[Y3p]or u84(Y3p)then return true end
local rTv=qdP:FindFirstChild("MonsterData")
local tc5=rTv and rTv:FindFirstChild(Y3p)
return tc5 and tc5:IsA("ModuleScript")
end
local function IJ2(ooS)
local LYx=tonumber(ooS)
return LYx and math.abs(LYx)<math.huge and LYx or nil
end




do
local KBU=Iz3()
function rdO.definition(mhh)
local kQk=KBU[mhh]
if not kQk or(kQk.retry and os.clock()>=kQk.retry)then
kQk={}
KBU[mhh]=kQk
rdO.spawn(function()
local TCj,zdA=pcall(require,mhh)
if TCj and type(zdA)=="table"then kQk.data=zdA
else kQk.retry=os.clock()+1 end
end)
end
return kQk.data
end
end
local jLf=Iz3()
local function m8T(Bwx,hmp)
if hmp=="gourdy"then return Bwx:GetAttribute("IsStationary")==false end
if hmp=="glisten"then return Bwx:GetAttribute("GlistenActivated")==true end
return false
end
local function EJd(Bfg)
local kH2=Bfg.Name
if kH2=="BobetteMonster"or kH2=="Bobette"or(kH2:find("Bobette",1,true)and u84(kH2)=="BobetteMonster")then
local sho=Bfg:GetAttribute("BobetteForm")
if sho=="Blue"or sho=="Giant"then kH2=sho.."Bobette"
elseif sho==nil and(kH2=="Experimental Twisted Bobette"or kH2=="Experimental Bobette")then
kH2="BlueBobette"
end
end
local N4d=jLf[Bfg]
if N4d and N4d.rig==kH2 and(not N4d.retryAt or os.clock()<N4d.retryAt)
and N4d.active==m8T(Bfg,N4d.kind)
and(not N4d.parentSource or(N4d.parentSource.Parent==N4d.folder and N4d.parentSource.Name==N4d.parentName))
and(not N4d.source or(N4d.source.Parent==N4d.folder and N4d.source.Name==N4d.sourceName
and N4d.folder.Parent==qdP and N4d.folder.Name=="MonsterData"))then return N4d end
local Oq8=qdP:FindFirstChild("MonsterData")
local function qgI(lFA)
local Cyu=Oq8 and Oq8:FindFirstChild(lFA)
if Cyu and Cyu:IsA("ModuleScript")then
local Nvz=rdO.definition(Cyu)
if Nvz then return Nvz,Cyu end
end
return nil,nil
end
local MEz,GX2=qgI(kH2)
local C78=u84(kH2)or(MEz and u84(MEz.Name))or kH2
local jwB=p52[C78]or{kind=MEz and MEz.Christmas and"christmas"or"basic"}
local oLv=jwB.base or C78
local qIE=Afl[oLv]
local MTR
if oLv~=kH2 and(not MEz or qIE)then
local CXb,l2M=qgI(oLv)
if CXb then
if MEz then
MTR=l2M
local qqU=table.clone(CXb)
for EfL,FvX in pairs(MEz)do qqU[EfL]=FvX end
MEz=qqU
else
MEz,GX2=CXb,l2M
end
end
end
if qIE then
local uvw=table.clone(qIE)
for FLv,ZzC in pairs(MEz or{})do uvw[FLv]=ZzC end
MEz=uvw
end
MEz=MEz or{}
N4d={
rig=kH2,source=GX2,folder=Oq8,known=p52[C78]~=nil or GX2~=nil,
name=jwB.label or(qIE and C78:gsub("Monster$",""))or(type(MEz.Name)=="string"and MEz.Name:gsub("^Twisted ",""))or C78:gsub("Monster$",""),
vision=IJ2(MEz.VisionRadius)or 60,instant=IJ2(MEz.InstantRadius)or 26,
active=m8T(Bfg,jwB.kind),
los=IJ2(MEz.LineOfSight)or 0.4,hearing=IJ2(MEz.HearingRadius)or 125,
walk=IJ2(MEz.WalkSpeed)or 10,run=IJ2(MEz.RunSpeed)or 18,
kill=IJ2(MEz.KillRadius)or 3.5,interest=IJ2(MEz.InterestTime)or 2,
lethal=MEz.Lethal==true or(IJ2(MEz.Damage)or 1)>=99 or jwB.kind=="lethal",
noChase=MEz.NoChase==true,suppressed=MEz.SuppressChasingUntilActivated==true,
cd=IJ2(MEz.AbilityCooldown)or jwB.cd or 0,blackout=type(MEz.BlackoutStats)=="table"and MEz.BlackoutStats or nil,
guideStats=("Run %s st/s  ·  Vision %s st"):format(
IJ2(MEz.RunSpeed)or"-",IJ2(MEz.VisionRadius)or"-"),
kind=jwB.kind,note=jwB.note or(MEz.Christmas and"Christmas Twisted. Break line of sight."or"Basic chaser."),
}


if N4d.active and N4d.kind=="gourdy"then
N4d.vision=IJ2(MEz.EmergenceVisionRadius)or N4d.vision
N4d.instant=IJ2(MEz.EmergenceInstantRadius)or N4d.instant
N4d.walk=IJ2(MEz.EmergenceWalkSpeed)or N4d.walk
N4d.run=IJ2(MEz.EmergenceRunSpeed)or N4d.run
N4d.hearing=IJ2(MEz.EmergenceHearingRadius)or N4d.hearing
N4d.interest=IJ2(MEz.EmergenceInterestTime)or N4d.interest
N4d.activeStats=("Run %s st/s  ·  Vision %s st"):format(
IJ2(MEz.EmergenceRunSpeed)or"-",IJ2(MEz.EmergenceVisionRadius)or"-")
elseif N4d.active and N4d.kind=="glisten"then
N4d.walk=IJ2(MEz.ActivatedWalkSpeed)or N4d.walk
N4d.run=IJ2(MEz.ActivatedRunSpeed)or N4d.run
end
if N4d.kind=="zone"then N4d.zone=math.max(N4d.kill,N4d.instant)end
N4d.sourceName=GX2 and GX2.Name
N4d.parentSource,N4d.parentName=MTR,oLv
if not GX2 or GX2.Name~=kH2 or(oLv~=kH2 and qIE and not MTR)then N4d.retryAt=os.clock()+1 end
jLf[Bfg]=N4d
return N4d
end


local function DGX()
local GfK=(PZP("Stealth")or 10)*(PZP("StealthModifier")or 1)
return math.clamp(1-(GfK/5*0.075-0.15),0.85,1.15)
end
local function j7c(b84)
if b84:GetAttribute("Chasing")==true then return true end
local Thf=b84:FindFirstChild("Chasing")
return Thf~=nil and Thf:IsA("BoolValue")and Thf.Value==true
end
function xPk.isIced()
local URm=NKt()
if URm and URm:GetAttribute("IceSkatingMode")==true then return true end
return r7d()~=nil and r7d():GetAttribute("IcedOverFloor")==true
end
function xPk.empoweredTier(XEx)
local iPj=tonumber(XEx and XEx:GetAttribute("EmpoweredTier"))
if iPj and iPj>0 then return math.clamp(math.floor(iPj+0.5),1,3)end
local VjK=tonumber(XEx and XEx:GetAttribute("EyeBuffTint"))
if VjK and VjK>0 then return math.clamp(math.floor(VjK+0.5),1,3)end
return 0
end
local function SSG(w69,LQG,Snj)
local GId=xPk.empoweredTier(w69)

local oKW=GId==3 and 1.18 or(GId==2 and 1.12 or(GId==1 and 1.05 or 1))

if w69:GetAttribute("IceSkating")==true then oKW*=1.25 end


local b2W=w69:FindFirstChildOfClass("Humanoid")
local gBU=b2W and b2W.WalkSpeed or 0
if Snj then return math.max(gBU,LQG.run)*oKW end
if gBU<=0 then gBU=LQG.walk end
return gBU*oKW
end

local function R0I(rOc,y24,EuS)
if y24.kind=="dioda"then

if rOc:GetAttribute("DiodaSubject")==yjf.Name
or rOc:GetAttribute("DiodaLockAt")~=nil
or rOc:GetAttribute("DiodaBoltAt")~=nil
or rOc:GetAttribute("DiodaSmashAt")~=nil
or(rOc:GetAttribute("ShellPhase")and rOc:GetAttribute("ShellPhase")~="Hover")then
return false
end
return rOc:GetAttribute("NonThreat")==true
end
if y24.kind=="gourdy"then return rOc:GetAttribute("IsStationary")~=false end
if EuS==nil and(y24.suppressed or y24.noChase)then EuS=j7c(rOc)end
if y24.suppressed then return not(rOc:GetAttribute("GlistenActivated")or EuS)end
if y24.kind=="blot"or y24.kind=="squirm"then return true end


if y24.noChase and not y24.zone and not EuS then return true end
return false
end
local ka3={}
local function usL(n4s,ybh)
local yiJ,FI2,tPF=ybh.vision,ybh.instant,ybh.los

local DQu=xPk.empoweredTier(n4s)
if DQu>0 then
local ZmZ=DQu==3 and 1.28 or(DQu==2 and 1.16 or 1.08)
yiJ,FI2=yiJ*ZmZ,FI2*ZmZ
end
if ybh.blackout and r7d("BlackOut")then
yiJ,FI2,tPF=IJ2(ybh.blackout.VisionRadius)or yiJ,IJ2(ybh.blackout.InstantRadius)or FI2,IJ2(ybh.blackout.LineOfSight)or tPF
end
if ka3[1]then
local hpo=u4s(n4s)
for Y3n,bkp in ipairs(ka3)do
if bkp~=n4s and bkp.Parent and B7o(u4s(bkp),hpo)<=60 then yiJ*=1.3 break end
end
end
local T8A=DGX()
return yiJ*T8A,FI2*T8A,tPF
end

local XXc=RaycastParams.new()
XXc.FilterType=Enum.RaycastFilterType.Exclude
XXc.RespectCanCollide=true



local mzX={set=false}
local function vlu(TBL)
local LYY=TBL and TBL.Name:lower()or""
return LYY:find("avalanche",1,true)~=nil or LYY:find("coalsnow",1,true)~=nil or LYY:find("snowtrail",1,true)~=nil
end
local function fyW(a2R,q2F)
local ewN=fxn()
local X9z,RD9,ZVS,svD=rdO.rosterFor(ewN),b7i(),workspace:FindFirstChild("Decoys"),workspace:FindFirstChild("CoalSnowShow")
if not mzX.set or X9z~=mzX.mons or RD9~=mzX.toons or ZVS~=mzX.decoys or svD~=mzX.snow then
mzX.set,mzX.mons,mzX.toons,mzX.decoys,mzX.snow=true,X9z,RD9,ZVS,svD
local qPk={}
if X9z then qPk[#qPk+1]=X9z end
if RD9 then qPk[#qPk+1]=RD9 end
if ZVS then qPk[#qPk+1]=ZVS end
if svD then qPk[#qPk+1]=svD end
XXc.FilterDescendantsInstances=qPk
end
local K9e=a2R
for Ejr=1,3 do
local isD=q2F-K9e
if isD.Magnitude<0.5 then return false end
local CUf=workspace:Raycast(K9e,isD,XXc)
if not CUf then return false end
if not vlu(CUf.Instance)then return true end
K9e=CUf.Position+isD.Unit*0.25
end
return false
end
local function tQQ(oyk)
local ERq=oyk:FindFirstChild("HeadPart")
ERq=ERq and ERq:IsA("ObjectValue")and ERq.Value
if ERq and ERq:IsA("BasePart")then return ERq.Position end
return u4s(oyk)+Vector3.new(0,1.5,0)
end

local function h0l(IJI,mZY,LsH,BpX)
local oy6=BpX and BpX.p or EJd(IJI)
if R0I(IJI,oy6)or(tonumber(IJI:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local dal,woY,A1v=usL(IJI,oy6)

if BpX then BpX.vision=dal end
LsH=LsH or 1
local jaq=tQQ(IJI)
local Uyf=B7o(jaq,mZY)
if Uyf>dal*LsH then return false end
if Uyf>woY*LsH then
local XVI=Wt7(mZY-jaq)
local ybt=Wt7(IJI:GetPivot().LookVector)
if XVI.Magnitude>0.1 and ybt.Magnitude>0.1 and ybt.Unit:Dot(XVI.Unit)<A1v-(LsH-1)then return false end
end
return not fyW(jaq,Vector3.new(mZY.X,mZY.Y+1.5,mZY.Z))
end
local function hSL(xbO,Ze6)
for FpO,ZDj in ipairs(XoC())do
if h0l(ZDj,xbO,Ze6)then return ZDj end
end
end





local Lq3={frame=-1,at=0}
local TXh=Iz3()
local function WwH(LbS,qOf)
local ds3=TXh[LbS]
local Khn=os.clock()
if not ds3 then TXh[LbS]={d=qOf,at=Khn,rate=0}return 0 end
local mgb=Khn-ds3.at
if mgb>=0.1 then
local KEH=(ds3.d-qOf)/mgb
ds3.rate=ds3.rate*0.5+math.clamp(KEH,-40,40)*0.5
ds3.d,ds3.at=qOf,Khn
end
return ds3.rate
end
function bGS()
if Lq3.out and(Lq3.frame==ecA or(os.clock()-Lq3.at<1/30 and Lq3.room==fxn()))then return Lq3.out end
Lq3.room=fxn()
local QB3=bHy()
local uUv={list={},chaser=nil,chaseD=math.huge,nearest=math.huge,seen=false}
if QB3 then
local WJg=QB3.Position
ka3={}
for uX0,U3A in ipairs(XoC())do
if EJd(U3A).kind=="aura"then ka3[#ka3+1]=U3A end
end
for l9G,Jct in ipairs(XoC())do

local KIy=Jct:FindFirstChild("HumanoidRootPart")
if not KIy or not KIy:IsA("BasePart")then O2i=true;continue end
local Tgo=EJd(Jct)
local ga4=KIy.Position
local wGN=B7o(ga4,WJg)
local PpC=j7c(Jct)
local Kv7=Jct:FindFirstChild("ChasingValue")
local bzc=Kv7 and Kv7:IsA("ObjectValue")and Kv7.Value or nil
local rpi=bzc~=nil and(bzc==yjf or bzc==NKt())
local uUe=not R0I(Jct,Tgo,PpC)

local xKB=PpC and uUe and(rpi or(not bzc and wGN<Tgo.vision*1.2))
local aWv=Wt7(KIy.AssemblyLinearVelocity)
local Art={m=Jct,p=Tgo,pos=ga4,vel=aWv,d=wGN,chasing=xKB,speed=SSG(Jct,Tgo,PpC),rate=WwH(Jct,wGN)}

local bDO=Wt7(WJg-ga4)
Art.approach=(KIy and bDO.Magnitude>0.1)and Wt7(KIy.AssemblyLinearVelocity):Dot(bDO.Unit)or 0





Art.target=bzc
Art.busy=PpC and typeof(bzc)=="Instance"and not rpi and bzc.Parent~=nil and uUe



Art.ordered=(tonumber(Jct:GetAttribute("EyeGlowCommandStrength"))or 0)>0

local ulr=Jct:GetAttribute("DessaHuntTarget")or Jct:GetAttribute("DessaPreferTarget")
if type(ulr)=="string"and ulr~=""then
Art.ordered=true
if ulr==yjf.Name then
Art.huntsMe=true
Art.busy=false
elseif not(PpC and rpi)then
Art.busy=uUe
Art.flip=true
end
end
Art.recalled=(tonumber(Jct:GetAttribute("EyeGlowRecallStrength"))or 0)>0
if Art.recalled then
Art.busy,Art.huntsMe,Art.flip,Art.ordered=true,false,false,false
uUv.recalling=true
if not uUv.recallNear or wGN<uUv.recallNear.d then uUv.recallNear=Art end
end
local XjS=wGN<math.min(14,math.max(8,Tgo.instant*DGX()*0.5))
if Art.recalled then XjS=false elseif Art.busy and Art.ordered then XjS=wGN<8 end
if Art.busy then Art.chasing=false end
if Art.huntsMe and wGN<90 and uUe then
Art.chasing=true
Art.speed=math.max(Art.speed,Tgo.run)
end
if not Art.chasing and not Art.busy and uUe and Art.approach>8 and wGN<math.min(Tgo.vision,math.max(yV7.FleeRange,20))then
Art.chasing=true
Art.speed=math.max(Art.speed,Tgo.run,Art.approach)
end
if uUe then

Art.sees=wGN<Tgo.vision*1.75 and h0l(Jct,WJg,nil,Art)
if Art.busy and not XjS then Art.seesRaw,Art.sees=Art.sees,false end
if not Art.busy or XjS then uUv.nearest=math.min(uUv.nearest,wGN)end
uUv.seen=uUv.seen or Art.sees
end
if Art.chasing and wGN<uUv.chaseD then uUv.chaser,uUv.chaseD=Art,wGN end
uUv.list[#uUv.list+1]=Art
end
end
uUv.loading=not QB3 or O2i
Lq3.frame,Lq3.out,Lq3.at=ecA,uUv,os.clock()
return uUv
end



local function V1b(yUe)
local F8b=math.max(yV7.FleeRange*1.25,30)
for Be7,WTV in ipairs(yUe.list)do
if not WTV.busy and WTV.approach>2 and(WTV.rate or 0)>4 and WTV.d<F8b and not R0I(WTV.m,WTV.p)then return WTV end
end
end





function xPk.thinkDepth()
return math.clamp(math.floor((tonumber(yV7.ThinkDepth)or 3)+0.5),1,4)
end
function xPk.thinkHorizon()
local Fw5=xPk.thinkDepth()
if Fw5<=1 then return 0 end
if Fw5==2 then return 0.85 end
if Fw5==3 then return 1.25 end
return 1.65
end
function xPk.predictPos(HsK,Kps)
local yo0=Kps or xPk.thinkHorizon()
if yo0<=0 or not HsK then return HsK and HsK.pos or Vector3.zero end
local QWy=xPk.thinkDepth()
local xqh=math.max(HsK.speed or 12,8)*yo0
if QWy>=3 then

if HsK.busy and typeof(HsK.target)=="Instance"and HsK.target.Parent then
local Kuq=HsK.target:IsA("Model")and HsK.target or(HsK.target:IsA("Player")and HsK.target.Character)
local UWr=Kuq and Kuq:FindFirstChild("HumanoidRootPart")
if UWr and UWr:IsA("BasePart")then
local sNz=UWr.Position+Wt7(UWr.AssemblyLinearVelocity)*(yo0*0.65)
local mG0=Wt7(sNz-HsK.pos)
if mG0.Magnitude>0.5 then
local XEt=math.min(mG0.Magnitude,xqh)
return HsK.pos+mG0.Unit*XEt
end
end
end

if HsK.chasing or HsK.huntsMe then
local hTj=bHy()
if hTj then
local nLF=Wt7(hTj.Position+Wt7(hTj.AssemblyLinearVelocity)*(yo0*0.5)-HsK.pos)
if nLF.Magnitude>0.5 then
return HsK.pos+nLF.Unit*math.min(nLF.Magnitude,xqh)
end
end
end
end
local v31=HsK.vel
if v31 and v31.Magnitude>1.5 then
local oaM=v31*yo0
if oaM.Magnitude>xqh then oaM=oaM.Unit*xqh end
return HsK.pos+oaM
end

local XFP=HsK.m and HsK.m.Parent and Wt7(HsK.m:GetPivot().LookVector)
if XFP and XFP.Magnitude>0.1 then
return HsK.pos+XFP.Unit*(xqh*0.45)
end
return HsK.pos
end
function xPk.bestDistractor(B8j,KHi)
if not yV7.Handoff or xPk.thinkDepth()<3 then return nil end
local G9q={}
for e6j,zyN in ipairs(bGS().list)do
if zyN.busy and zyN.target then G9q[zyN.target]=true end
end
local gfl,hBU,Esm=nil,nil,KHi or(xPk.thinkDepth()>=4 and 75 or 55)
for rqR,XTq in ipairs(iz3:GetPlayers())do
local LFO=XTq~=yjf and XTq.Character
local gyE=LFO and LFO:FindFirstChildOfClass("Humanoid")
local pBA=LFO and LFO:FindFirstChild("HumanoidRootPart")
local fqm=LFO and LFO:FindFirstChild("Decoding")
if gyE and pBA and gyE.Health>=2 and LFO.Parent==b7i()and not(fqm and fqm.Value~=nil)
and(yV7.Distractors[tostring(LFO:GetAttribute("ToonName"))]or G9q[LFO])then
local cnm=pBA.Position+Wt7(pBA.AssemblyLinearVelocity)*(xPk.thinkHorizon()*0.5)
local aqu=B7o(B8j,cnm)
if aqu<Esm then
gfl,hBU,Esm=LFO,cnm,aqu
end
end
end
return gfl,hBU,Esm
end




xPk.blotHands=Iz3()
local function RBv(kMO)
if not kMO:IsA("BasePart")then return false end
if kMO.Name=="TriggerZone"then
local t9L=kMO.Parent
for fWu=1,2 do
if not t9L or t9L==workspace then break end
if t9L:GetAttribute("IsBlotHand")==true
or t9L:GetAttribute("IsBlotHandVisual")==true
or t9L.Name:find("BlotHand",1,true)~=nil then
return true
end
t9L=t9L.Parent
end
return false
end
return kMO:GetAttribute("IsBlotHand")==true or kMO.Name:find("BlotHandZone",1,true)~=nil
end
do
local Flf,Mth=-1,{}
local function NZ4(RCQ)
if RBv(RCQ)then xPk.blotHands[RCQ]=true Flf=-1 end
end
for NF6,bCc in ipairs(workspace:GetDescendants())do NZ4(bCc)end
p94(workspace.DescendantAdded:Connect(function(JS1)
if JS1:IsA("BasePart")and(JS1.Name=="TriggerZone"or JS1.Name:find("BlotHandZone",1,true)~=nil or JS1:GetAttribute("IsBlotHand")==true)then
NZ4(JS1)
if not xPk.blotHands[JS1]then task.defer(NZ4,JS1)end
end
end))
p94(workspace.DescendantRemoving:Connect(function(y6O)
if xPk.blotHands[y6O]then xPk.blotHands[y6O]=nil Flf=-1 end
end))


function xPk.handZones()
if Flf~=ecA then
table.clear(Mth)
local LZE=BKA()
local k6G=LZE and LZE.Health<=1 and 8 or 4
local e7P={}
for kBH in pairs(xPk.blotHands)do
if kBH.Name=="TriggerZone"and kBH.Parent and kBH:IsDescendantOf(workspace)then
local r7J=kBH.Parent
for IXd=1,2 do
if not r7J or r7J==workspace then break end
if xPk.blotHands[r7J]then e7P[r7J]=true end
r7J=r7J.Parent
end
end
end
for jzg in pairs(xPk.blotHands)do
if not e7P[jzg]and jzg.Parent and jzg:IsDescendantOf(workspace)then
local ci8=jzg.Size
local GEb=math.sqrt(ci8.X^2+ci8.Z^2)/2+k6G
Mth[#Mth+1]={part=jzg,pos=jzg.Position,radius=GEb}
end
end
Flf=ecA
end
return Mth
end
function xPk.handNear(wdZ,hUt)
for iWE,MMl in ipairs(xPk.handZones())do
if B7o(wdZ,MMl.pos)<=MMl.radius+(hUt or 0)then return MMl.part end
end
end


function xPk.handBlocked(QE8,ovY,nEB)
if not next(xPk.blotHands)then return false end
local K86,s24=ovY.X-QE8.X,ovY.Z-QE8.Z
local tfJ=K86*K86+s24*s24
for gHj,Jll in ipairs(xPk.handZones())do
local dqj,fyJ=QE8.X-Jll.pos.X,QE8.Z-Jll.pos.Z
local p0I=dqj*K86+fyJ*s24
local Ha7=Jll.radius+(nEB or 0)
local lda=Ha7*Ha7
if dqj*dqj+fyJ*fyJ<=lda then

if tfJ<0.0001 or(p0I<0 and p0I*p0I>0.04*(dqj*dqj+fyJ*fyJ)*tfJ)then return true end
elseif p0I<0 then
local LZ2=math.min(1,-p0I/tfJ)
if(dqj+K86*LZ2)^2+(fyJ+s24*LZ2)^2<=lda then return true end
end
end
return false
end
end


jcg=function()
local hg3={}
for XQo,WVo in ipairs(xPk.handZones())do
local ynN=WVo.part
if ynN and ynN.Parent and ynN:IsDescendantOf(workspace)then
hg3[#hg3+1]={WVo.pos.X,WVo.pos.Z,math.max(ynN.Size.X,ynN.Size.Z)/2+2,6}
end
end
local uHn=xPk.isIced()
for x1L,RU9 in ipairs(bGS().list)do
local ocQ,BEo,IrX=RU9.p,RU9.pos.X,RU9.pos.Z
local auZ=xPk.empoweredTier(RU9.m)
local O59=uHn and 8 or 0
local RUG=auZ*4
if RU9.m:GetAttribute("DessaGoalStyle")=="Target"then
hg3[#hg3+1]={BEo,IrX,55+O59,4}
end
if ocQ.zone then
hg3[#hg3+1]={BEo,IrX,ocQ.zone+10+O59,8}
elseif ocQ.kind=="blot"then
hg3[#hg3+1]={BEo,IrX,22+O59,3}
elseif ocQ.kind=="dioda"then
local tTd=tonumber(RU9.m:GetAttribute("DiodaStrikeRadius"))or 8
hg3[#hg3+1]={BEo,IrX,math.max(26,tTd+18)+O59,5}
elseif RU9.busy then


if xPk.isLabs()then
hg3[#hg3+1]={BEo,IrX,(ocQ.lethal and 28 or 22)+O59+RUG,4}
else
hg3[#hg3+1]={BEo,IrX,(ocQ.lethal and 24 or 16)+O59+RUG,2}
end
elseif not R0I(RU9.m,ocQ)then
local ezs=math.clamp(ocQ.vision*0.68,28,55)
local AGH=RU9.m:FindFirstChild("HumanoidRootPart")
if AGH then
local MM2=Wt7(AGH.AssemblyLinearVelocity)
if MM2.Magnitude>3 then
local E8o=MM2.Unit*math.min(MM2.Magnitude*0.85,18)
hg3[#hg3+1]={BEo+E8o.X,IrX+E8o.Z,math.min(30,ezs),2}
end
end
local FNq=ocQ.lethal and 4 or(RU9.chasing and 3 or 2)
hg3[#hg3+1]={BEo,IrX,ocQ.lethal and ezs+10 or ezs,FNq}
elseif ocQ.kind=="gourdy"then
hg3[#hg3+1]={BEo,IrX,12,1}
elseif ocQ.noChase then
hg3[#hg3+1]={BEo,IrX,12,1.5}
end
end
for h4C,QRa in ipairs(kf9())do hg3[#hg3+1]={QRa.X,QRa.Z,30,1.5}end

local vvV=false
for r0b,cE0 in ipairs(bGS().list)do if cE0.p.kind=="squirm"then vvV=true end end
if vvV then
for m5E,iQr in ipairs({"SquirmCeilingZone","CeilingZone_Center","CeilingZone","CeilingZone_Wall"})do
for HJe,zoH in ipairs(WMS:GetTagged(iQr))do
if zoH:IsA("BasePart")then hg3[#hg3+1]={zoH.Position.X,zoH.Position.Z,22,2.5}end
end
end
end
return hg3
end

fqE=function()
local mQj={}
local Y0K=fxn()
for oNM,Bb6 in ipairs(Y0K and Y0K:GetChildren()or{})do
if Bb6.Name=="FlowerField"then
local efw=Bb6:FindFirstChild("TriggerZone")
if efw and efw:IsA("BasePart")then mQj[#mQj+1]=efw end
end
end
for RdT,kh5 in ipairs(workspace:GetChildren())do
if kh5:IsA("BasePart")and(kh5.Name=="BassieChunkSlowZone"or kh5.Name=="BassieChunk")then mQj[#mQj+1]=kh5 end
end
for KV5 in pairs(xPk.blotHands)do
if KV5.Parent and KV5:IsDescendantOf(workspace)then mQj[#mQj+1]=KV5 end
end
return mQj
end



local GD8=Iz3()
local NOI=0
local ZHi
local pLF,vXZ=0,nil
local Kc0
local function PJR(Ikl,ZkS)
local Cs8=qdP:FindFirstChild("Events")
Cs8=Cs8 and Cs8:FindFirstChild(Ikl)
if Cs8 and Cs8:IsA("RemoteEvent")then p94(Cs8.OnClientEvent:Connect(function(...)pcall(ZkS,...)end))end
end
PJR("AnimateTower",function(hIS,Gpn)
if typeof(hIS)=="Instance"and type(Gpn)=="string"and(Gpn=="Windup"or Gpn=="Grab")then
GD8[hIS]={at=os.clock(),action=Gpn}
end
end)
PJR("RenderObject",function(K7q,BvA)
local tTG=typeof(K7q)=="Instance"and K7q.Name or tostring(K7q)
if not tTG:find("Grab")then return end
local tFE,uJ4
if type(BvA)=="table"then
for GMV,YTz in pairs(BvA)do
if typeof(YTz)=="Instance"then
if YTz==NKt()then uJ4=YTz elseif YTz:IsDescendantOf(workspace)and YTz:FindFirstChild("HumanoidRootPart")and not uJ4 then tFE=tFE or YTz end
end
end
end
if uJ4 and uJ4==NKt()then NOI,ZHi=os.clock(),tFE end
end)
PJR("BassieVFX",function(hTa)
if type(hTa)=="table"and hTa.action=="attack_start"then
pLF=os.clock()
for hXb,DhD in ipairs(bGS().list)do if DhD.p.kind=="line"then vXZ=DhD.m end end
end
end)
PJR("TwistedSquirmGrab",function(mWu)
if mWu=="GrabStart"then Kc0=NKt()elseif mWu=="GrabEnd"then Kc0=nil end
end)




do
local MGY={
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
local ozt={label="Odd-floor runner",runner=true,wide=true,fresh=-40}
local Ai9={label="Even-floor extractor",fresh=65,shortDetour=true}
local gJA={}
function xPk.toonStyle()
local kBj=NKt()
local TjC=tostring(kBj and kBj:GetAttribute("ToonName")or""):gsub("[%s&]",""):gsub("And","")
if TjC=="Blott"then TjC="Blot"end
if TjC:lower()=="razzleanddazzle"then TjC="RazzleDazzle"end
local ejo=MGY[TjC]or gJA
if ejo.alternates then ejo=(tonumber(r7d("Floor"))or 1)%2==1 and ozt or Ai9 end
return ejo,TjC
end
xPk.lootTypes={
heals={HealthKit=true,Bandage=true},tapes={Tape=true},research={ResearchCapsule=true},
machine={JumperCable=true,Valve=true,Instructions=true,BonBon=true,ExtractionSpeedCandy=true},
stamina={Pop=true,PopBottle=true,ProteinBar=true,StaminaCandy=true},
escape={SmokeBomb=true,EjectButton=true,SpeedCandy=true},
supplies={HealthKit=true,Bandage=true,JumperCable=true,Valve=true},
}
end



local FXT={mode="none",untilT=0,on=false,reason=""}


function FXT.unlimited(UjD)
return UjD~=nil and UjD:GetAttribute("InfiniteStamina")==true
end
local function K77(qxs,uYc)

local EU0={none=0,treadmill=1,panic=2,flee=3,emergency=4}
if qxs=="panic"then FXT.panicUntil=os.clock()+(uYc or 0.35)end
if FXT.mode~="none"and os.clock()<FXT.untilT and(EU0[FXT.mode]or 0)>(EU0[qxs]or 0)then return end
FXT.mode,FXT.untilT=qxs,os.clock()+(uYc or 0.35)
end
local XWd=15


do
local VpO={walk=1,run=1,native={},active={}}
FXT.trinkets=VpO
local jdw,Qno,qCt={},{},{}
local fUs,Vfg,TxU,Ggk
local b9L,itb=0,0
local UXp={None=true,[""]=true,ChristmasPresent=true,Tape=true,Tapes=true,
ResearchCapsule=true,Capsule=true}
local function GGg()
for SRI,NA8 in pairs(Qno)do NA8:Disconnect()end
table.clear(Qno)
table.clear(jdw)
table.clear(qCt)
end
function VpO.reset()
GGg()
fUs,Vfg,TxU,Ggk=nil,nil,nil,nil
b9L,itb=0,0
VpO.walk,VpO.run=1,1
table.clear(VpO.active)
table.clear(VpO.native)
end
local function p80(la4)
local egc=la4:FindFirstChild("Inventory")
for z3A=1,4 do
local Jm1=egc and egc:FindFirstChild("Slot"..z3A)
if jdw[z3A]~=Jm1 then
if Qno[z3A]then Qno[z3A]:Disconnect();Qno[z3A]=nil end
jdw[z3A]=Jm1
if Jm1 then
Qno[z3A]=Jm1.Changed:Connect(function(izq)
if jdw[z3A]~=Jm1 or not FOP or not yV7.TrBone or NKt()~=la4 or not r7d("FloorActive")
or VpO.native.Bone or type(izq)~="string"or UXp[izq]then return end

qCt[#qCt+1]={expires=os.clock()+4}
end)
end
end
end
end
local function IbP(nsc)
local gku=nsc:FindFirstChild("Trinkets")
table.clear(VpO.native)
for AWf=1,2 do
local Sp9=gku and gku:FindFirstChild("Trinket"..AWf)
local TOk=Sp9 and Sp9.Value or nsc:GetAttribute("EquippedTrinket"..AWf)
if type(TOk)=="string"and TOk~=""and TOk~="None"then
TOk=TOk:gsub("%s+","")
VpO.native[TOk=="SpeedyShoes"and"SpeedShoes"or TOk]=true
end
end
end
function VpO.enabled()
return yV7.TrPinkBow or yV7.TrSpeedShoes or yV7.TrDogPlush or yV7.TrClownHorn or yV7.TrRibbonSpool
or yV7.TrVanityMirror or yV7.TrPullToy or yV7.TrAlarm or yV7.TrBone
end
function VpO.update(VO5,gZj)
if not VO5 or not VpO.enabled()then
if fUs then VpO.reset()end
return false
end
if fUs~=VO5 then VpO.reset();fUs=VO5 end
IbP(VO5)
local x5R=tonumber(r7d("Floor"))or 0
local ANM,tA2=r7d("FloorActive")==true,r7d("Panic")==true
if not ANM or Ggk~=x5R then
b9L,itb=0,0
table.clear(qCt)
end

if ANM and Vfg==false and yV7.TrPullToy and not VpO.native.PullToy then b9L=gZj+10 end
if ANM and tA2 and TxU==false and yV7.TrAlarm and not VpO.native.Alarm then itb=gZj+10 end
Vfg,TxU,Ggk=ANM,tA2,x5R
if not yV7.TrPullToy or VpO.native.PullToy then b9L=0 end
if not yV7.TrAlarm or VpO.native.Alarm then itb=0 end
local RTq=ANM and yV7.TrBone and not VpO.native.Bone
if RTq then p80(VO5)elseif next(jdw)or#qCt>0 then GGg()end
local MOa,uM7=VpO.active,VpO.native
table.clear(MOa)
VpO.walk,VpO.run=1,1
if not ANM then return false end
MOa.PinkBow=yV7.TrPinkBow and not uM7.PinkBow
MOa.SpeedShoes=yV7.TrSpeedShoes and not uM7.SpeedShoes
MOa.DogPlush=yV7.TrDogPlush and not uM7.DogPlush
MOa.ClownHorn=yV7.TrClownHorn and not uM7.ClownHorn and x5R>0 and x5R%2==1
MOa.RibbonSpool=yV7.TrRibbonSpool and not uM7.RibbonSpool and x5R>0 and x5R%2==0
MOa.VanityMirror=yV7.TrVanityMirror and not uM7.VanityMirror and tA2
MOa.PullToy=gZj<b9L
MOa.Alarm=gZj<itb
local R3B=(MOa.SpeedShoes and 1.05 or 1)*((MOa.ClownHorn or MOa.RibbonSpool)and 1.1 or 1)
if MOa.PullToy then R3B*=1.25 end
if MOa.Alarm then R3B*=1.25 end
local O6U=R3B*(MOa.DogPlush and 1.1 or 1)
local zo0=R3B*(MOa.PinkBow and 1.075 or 1)*(MOa.VanityMirror and 1.3 or 1)
if#qCt>0 then
local iHy=(PZP("RunSpeed")or 0)*(PZP("RunSpeedModifier")or 1)*zo0
local zCe=1
for st8=#qCt,1,-1 do
if gZj>=qCt[st8].expires then table.remove(qCt,st8)end
end
for Jjm,gLP in ipairs(qCt)do
if not gLP.factor then
local sAx=iHy*zCe
gLP.factor=sAx>0 and math.clamp(40/sAx,1,1.25)or 1
end
zCe*=gLP.factor
end
if iHy>0 then zCe=math.min(zCe,math.max(1,40/iHy))end
MOa.Bone=zCe>1
O6U*=zCe
zo0*=zCe
end
VpO.walk,VpO.run=O6U,zo0
return O6U>1 or zo0>1
end
end
function FXT.runSpeed()
return math.min(75,(PZP("RunSpeed")or 24)*(PZP("RunSpeedModifier")or 1)*FXT.trinkets.run)
end
rdO.clearTrinkets=FXT.trinkets.reset
local zgF=0
local function WLb()
if rdO.travelTween then return false,"travel"end
local uaW,IVA=PZP("CurrentStamina")or 0,PZP("Stamina")or 100
local JMv,ytR,d0O=NKt(),bHy(),BKA()
if not(JMv and ytR and d0O and d0O.Health>0)then return false,"dead"end
if JMv:GetAttribute("StaminaFatigued")or JMv:GetAttribute("TreadmillDazed")then return false,"fatigued"end
if not e7u and not FXT.boosted and not PZP("Sprinting")and d0O.WalkSpeed>0 and not JMv:GetAttribute("IceSkatingMode")then
XWd=d0O.WalkSpeed
end
local YSP=os.clock()<FXT.untilT and FXT.mode or"none"
if rdO.input:GetFocusedTextBox()or(not yV7.Autoplay and not(yV7.AutoTreadmill and YSP=="treadmill"))then
return false,"manual"
end

local wUe=Wt7(ytR.AssemblyLinearVelocity).Magnitude>3 or QOa
if wUe then zgF=os.clock()end
if YSP~="treadmill"and os.clock()-zgF>0.4 then return false,"still"end
if FXT.unlimited(JMv)then
local cUA=JMv:FindFirstChild("Decoding")
if YSP=="treadmill"or(wUe and not(cUA and cUA.Value)and not PZP("InElevator"))then
return true,"infinite stamina"
end
return false,"idle"
end
if YSP=="emergency"then return uaW>1,"dodge"end
if os.clock()<(FXT.panicUntil or 0)then
local Hqu=bGS()
local uHB=Hqu.chaseD<32 or(Hqu.seen and Hqu.nearest<24)
local XuO=math.min(yV7.StaminaReserve,IVA*0.9)
if uHB then return uaW>3,"elevator escape"end
if FXT.deadline then return uaW>6,"doors closing"end

if uaW<=XuO then FXT.saving=true
elseif uaW>=math.min(IVA,XuO+15)then FXT.saving=false end
if FXT.saving then return false,"saving stamina"end
return uaW>6,"to elevator"
end
if YSP=="flee"then
local yBI=bGS()
local mBu=yBI.chaser or V1b(yBI)
local YC3=XWd
if not mBu then

for oZP,Er2 in ipairs(yBI.list)do
if Er2.sees and Er2.d<32 and Er2.p.run>YC3+0.5 then return uaW>1,"spotted"end
end
return false,"not chased"
end


local TAI=math.max(mBu.speed-YC3,mBu.rate or 0)
local brq=mBu.d-mBu.p.kill-1.5
if brq<4 then return uaW>1,"on top of us"end



local Eer=math.min(yV7.StaminaReserve,IVA*0.8)
if mBu.p.run>YC3+0.5 then
if mBu.sees then FXT.seenAt=os.clock()end
local V8D=os.clock()-(FXT.seenAt or 0)<1.5

if V8D and brq<(FXT.on and 55 or 40)and(uaW>Eer or(brq<10 and uaW>2))then return true,"breaking away"end
end


local uI7=uaW>Eer or(brq<10 and uaW>2)
if mBu.sees and brq<24 and TAI>-1 then return uI7,"seen close"end
if mBu.sees and brq<40 and(mBu.rate or 0)>2 then return uI7,"gaining"end
if TAI<=0.25 then return false,"outwalking"end
local p3J=brq/TAI

local y9O=FXT.on and 8 or 5
if mBu.p.lethal then y9O+=3 end
if p3J>y9O then return false,("safe %.1fs"):format(p3J)end
if uaW<4 and p3J>1.2 then return false,"saving last stamina"end
return true,("closing %.1fs"):format(p3J)
end
if YSP=="panic"then return false,"walking"end
if YSP=="treadmill"then
local pRI=bGS().nearest
local yj7=math.min(IVA*0.9,math.max(0,yV7.StaminaReserve*(pRI<80 and 1 or 0.4)))
if FXT.resting then
if uaW>=math.min(IVA,yj7+35)then FXT.resting=false end
elseif uaW<=yj7 then
FXT.resting=true
end
return not FXT.resting,FXT.resting and"resting"or"treadmill"
end
return false,"walking"
end

do
local xha,cPp=false,false
local zWd,iEo,iDY,lsr
local function BkK()
return math.min(75,(PZP("WalkSpeed")or 0)*(PZP("SpeedModifier")or 1)),
math.min(75,(PZP("RunSpeed")or 0)*(PZP("RunSpeedModifier")or 1))
end
local function miJ(sGO,StN)
if sGO:GetAttribute("StaminaFatigued")then return false end
local BOQ=sGO:GetAttribute("PredictedSprinting")
if type(BOQ)~="boolean"then BOQ=PZP("Sprinting")end
if type(BOQ)=="boolean"then return BOQ end
return StN
end


local w0n,pmR,DET
local function a5b()
if DET then DET:Disconnect()end
if pmR then pmR:Destroy()end
w0n,pmR,DET=nil,nil,nil
end
local function zs8()
local jfp=yjf:FindFirstChild("PlayerGui")
local ZXI=jfp and jfp:FindFirstChild("ScreenGui")
local rf6=ZXI and ZXI:FindFirstChild("SprintIcon")
if rf6==w0n and(not rf6 or pmR.Parent==ZXI)then return end
a5b()
if not rf6 or not rf6:IsA("GuiObject")then return end
local GgX=rf6:Clone()
if not GgX then return end
w0n,pmR=rf6,GgX
GgX.Name,GgX.Active,GgX.Selectable="VeeSprintIcon",false,false
GgX.Visible=not rf6.Visible
GgX.Parent=ZXI
DET=rf6:GetPropertyChangedSignal("Visible"):Connect(function()
if pmR==GgX then GgX.Visible=not rf6.Visible end
end)
end
local function YOU()
if pmR then a5b()end
if zWd and zWd.Parent and zWd.WalkSpeed==iDY then


local LIc=zWd.Parent
if LIc==NKt()and not LIc:GetAttribute("IceSkatingMode")then
local ei0,BiV=BkK()
local wlD=miJ(LIc,lsr)and BiV or ei0
if wlD>0 then iEo=wlD end
if ei0>0 then XWd=ei0 end
end
zWd.WalkSpeed=iEo
end
zWd,iEo,iDY,lsr=nil,nil,nil,nil
FXT.boosted=false
end
function rdO.resetBoost()
xha=false
YOU()
end
p94(rdO.input.WindowFocusReleased:Connect(function()
cPp=true
rdO.resetBoost()
end))
p94(rdO.input.WindowFocused:Connect(function()cPp=false end))

function FXT.touch(Hwc)
if not FOP or not yV7.SprintBoost or not rdO.input.TouchEnabled
or not Hwc or Hwc.UserInputType~=Enum.UserInputType.Touch then return end
xha=not xha
if FXT.refreshTouch then FXT.refreshTouch()end
end
local function nxN()

if not e7u and rdO.input:IsKeyDown(Enum.KeyCode.LeftShift)then return true end
if yV7.Autoplay and not(FXT.mode=="treadmill"and os.clock()<FXT.untilT)then
if os.clock()<FXT.untilT then return true end
local jsN,wv9=NKt(),bHy()
local Rjw=jsN and jsN:FindFirstChild("Decoding")
if wv9 and not PZP("InElevator")and not(Rjw and Rjw.Value)
and(QOa or Wt7(wv9.AssemblyLinearVelocity).Magnitude>3)then
return true
end
end
if not rdO.input.TouchEnabled then xha=false;return false end
if xha then return true end
local nIf=yjf:FindFirstChild("PlayerGui")
local e2H=nIf and nIf:FindFirstChild("HUD")
local RCu=e2H and e2H:FindFirstChild("MobileControls")
local C3R=RCu and RCu:FindFirstChild("Sprint")
return C3R and C3R.Visible and C3R:GetAttribute("Active")==true
end
function FXT.updateBoost()
local Wvh=FXT.trinkets
local oeT=NKt()
local spw=Wvh.update(oeT,os.clock())
local Pdf=not cPp and not rdO.input:GetFocusedTextBox()
if not yV7.SprintBoost or not Pdf then xha=false end
local oTt=yV7.SprintBoost and Pdf and nxN()
if not(spw or oTt)or rdO.travelTween or not r7d("FloorActive")then YOU();return false end
local cPs,xJI=BKA(),bHy()
if zWd~=cPs then YOU()end
if not cPs or not xJI or not oeT or cPs.Health<=0 or cPs.Sit or cPs.PlatformStand or xJI.Anchored
or cPs.WalkSpeed<=0 or oeT:GetAttribute("IceSkatingMode")or oeT:GetAttribute("TreadmillDazed")
or oeT:FindFirstChild("BoxAbilityActive")or PZP("InElevator")
or(FXT.mode=="treadmill"and os.clock()<FXT.untilT)then
YOU();return false
end
local cAR=oeT:FindFirstChild("Decoding")
if cAR and cAR.Value then YOU();return false end
local oiv,pOz=BkK()
if oiv<=0 or pOz<=0 then YOU();return false end
local Pt8=cPs.WalkSpeed
local uDN
if zWd and Pt8==iDY then
uDN=miJ(oeT,lsr)
else

YOU()
if math.abs(Pt8-oiv)<=0.05 then uDN=false
elseif math.abs(Pt8-pOz)<=0.05 then uDN=true
else return false end
end
local bOx=uDN and pOz or oiv
local mm6=math.min(75,oiv*Wvh.walk)
local fVY=math.min(75,pOz*Wvh.run)
local LnL=oTt and not uDN and fVY>mm6 or false
local QOM=(LnL or uDN)and fVY or mm6
XWd=mm6
if QOM==bOx and not LnL then
YOU()
return false
end
zWd,iEo,lsr=cPs,bOx,uDN
if math.abs(Pt8-QOM)>0.0001 then cPs.WalkSpeed=QOM end
iDY=cPs.WalkSpeed
FXT.boosted=LnL
if LnL then zs8()elseif pmR then a5b()end
return LnL
end
function FXT.touchActive()return xha end
end


do
local TqR,NcD,rnm
local dpX="inf / inf"
local eL5,AS8,eKd
local Yp4={}
local function aR3(kcO)
local Xow=Yp4[kcO]
if not Xow then return end
Yp4[kcO]=nil
if Xow.copy.Parent then Xow.copy:Destroy()end
if Xow.fill.Parent then Xow.fill.Visible=Xow.visible end
end
local function gLB(Zgm)
if not eL5 or Zgm.Parent~=eL5 or not Zgm.Name:match("^Bar%d+$")then return end
local agj=Zgm:FindFirstChild("Fill")
local m9H=Yp4[Zgm]
if m9H and m9H.fill==agj and m9H.copy.Parent==Zgm then return end
if m9H then aR3(Zgm)end
if not agj or not agj:IsA("GuiObject")then return end

local AZp=eL5:FindFirstChild("Template")
local mQh=AZp and AZp:FindFirstChild("Fill")or agj
local lpD=mQh:Clone()
if not lpD then return end
local qVq=lpD:FindFirstChild("Display")
for CAA,ElS in ipairs(qVq and qVq:GetDescendants()or{})do
local Skf=ElS:IsA("ImageLabel")and ElS:FindFirstChildOfClass("UIGradient")
if Skf then
Skf.Offset=Vector2.new(0.5,0)
ElS.Visible=true
lpD.Name,lpD.Visible="VeeFullStamina",true
Yp4[Zgm]={copy=lpD,fill=agj,visible=agj.Visible}
lpD.Parent=Zgm
agj.Visible=false
return
end
end
lpD:Destroy()
end
function rdO.restoreStamina()
if AS8 then AS8:Disconnect();AS8=nil end
if eKd then eKd:Disconnect();eKd=nil end
eL5=nil
for Hle in pairs(Yp4)do aR3(Hle)end
if NcD then NcD:Disconnect();NcD=nil end
if TqR and TqR.Parent and TqR.Text==dpX then TqR.Text=rnm end
TqR,rnm=nil,nil
end
function FXT.syncStamina()
if not FOP or not yV7.SprintBoost then
if TqR or eL5 then rdO.restoreStamina()end
return
end
local slR=yjf:FindFirstChild("PlayerGui")
local Erh=slR and slR:FindFirstChild("HUD")
local lKe=Erh and Erh:FindFirstChild("LeftStatus")
local FWS=lKe and lKe:FindFirstChild("Stamina")
local Mci=FWS and FWS:FindFirstChild("Label")
local b6i=FWS and FWS:FindFirstChild("Bars")
if Mci and not Mci:IsA("TextLabel")then Mci=nil end
if Mci~=TqR or b6i~=eL5 then
rdO.restoreStamina()
eL5=b6i
if eL5 then
AS8=eL5.ChildAdded:Connect(gLB)
eKd=eL5.ChildRemoved:Connect(aR3)
end
if Mci then
TqR,rnm=Mci,Mci.Text
NcD=Mci:GetPropertyChangedSignal("Text"):Connect(function()
if TqR~=Mci or not FOP or not yV7.SprintBoost or Mci.Text==dpX then return end
rnm=Mci.Text
Mci.Text=dpX
end)
Mci.Text=dpX
end
end

if eL5 then
for w3c,cFd in ipairs(eL5:GetChildren())do gLB(cFd)end
end
end
end
do
local fVa=0
local mme=0
p94(rsq.Heartbeat:Connect(function()
if os.clock()-mme<0.08 then return end
mme=os.clock()
if mme>=fVa then
fVa=mme+0.25
FXT.syncStamina()
end
if FXT.refreshTouch then FXT.refreshTouch()end
if FXT.updateBoost()then
yjs(false)
FXT.on,FXT.reason=true,"Infinite Stamina"
return
end
local nRd,B0f=WLb()
FXT.on,FXT.reason=nRd,B0f
yjs(nRd)
end))
end



local L6j=CTN_NO_VIRTUALIZE(function(ocD,DeF,di9)
local OT8,YQ7=bHy(),UlV
if not(OT8 and YQ7 and YQ7.room==fxn())then return nil end
local ZK5=tQQ(ocD)
local ICx=OT8.Position
local Y8e=ryy(YQ7)
if not Y8e then return nil end
local mO7,tKq=JTb(YQ7,ICx)
local OsH,cnv
for Qgp=3,DeF,2.5 do
for zEg=0,15 do
local XpA=zEg/16*math.pi*2
local RtB=Vector3.new(ICx.X+math.cos(XpA)*Qgp,ICx.Y,ICx.Z+math.sin(XpA)*Qgp)
local zOu,RTx=JTb(YQ7,RtB)
local FVV=RTx*YQ7.w+zOu
if Y8e[FVV]and not YQ7.solid[FVV]and Jkd(YQ7,mO7,tKq,zOu,RTx)then
local Kfb=Wt7(RtB-ZK5)
local uF6=Qgp-Kfb.Magnitude*0.15
if di9 and Kfb.Magnitude>0.1 and math.abs(Kfb.Unit:Dot(di9))>0.8 then uF6+=6 end
if(not cnv or uF6<cnv)and fyW(ZK5,Vector3.new(RtB.X,ICx.Y+1.5,RtB.Z))then
OsH,cnv=RtB,uF6
end
end
end
if OsH then return OsH end
end
end)
local function fA1(jWl,q1c,aLo)
if not jWl then return false end
eqq=os.clock()+q1c
eJ6({{Position=jWl}})
K77("emergency",q1c)
RtK=aLo
return true
end

local PGn=function()end
local function EsD()
local C6c=NKt()
local sxs=C6c and C6c:FindFirstChild("Decoding")

return sxs~=nil and typeof(sxs.Value)=="Instance"and sxs.Value:IsDescendantOf(workspace)
end

local function yXl()
local EQk=NKt()
local lp5=EQk and EQk:FindFirstChild("Inventory")
local ksG={}
for fkX=1,4 do
local iVh=lp5 and lp5:FindFirstChild("Slot"..fkX)
ksG[fkX]=iVh and iVh.Value~="None"and iVh.Value~=""and iVh.Value or nil
end
return ksG
end
local function qXX()
for uYI,csh in pairs(yXl())do if csh then return true end end
return false
end

local lRn=Iz3()
local function Ows(dfN,c97)
if not yV7.MonsterAlerts then return end
if os.clock()-(lRn[dfN]or 0)<6 then return end
lRn[dfN]=os.clock()
sIO(EJd(dfN).name,c97,"Threat")
end


do
local VgT,Edn=0,0
local function tVQ()
local eFz=bHy()
if not(eFz and fc0())then return end
local PCr=yV7.Autoplay

local lgW=NKt()
if PCr and lgW and(Kc0==lgW or lgW:GetAttribute("GrabbedBySquirm"))then
FXT.squirmSide=not FXT.squirmSide
wwM(FXT.squirmSide and Enum.KeyCode.A or Enum.KeyCode.D,0.03)
bh8="Escaping Squirm"
return
end
local mRs=os.clock()
if PCr and bGS().chaser then K77("flee",0.25)end
for HPq,myU in ipairs(bGS().list)do
local nbb,TUC=myU.m,myU.p

if TUC.kind=="ranged"and myU.d<TUC.vision*1.25 then
local J0k=GD8[nbb]
local lsZ=J0k and mRs-J0k.at<1.4
local NWj=nbb:FindFirstChild("Grabbing")
local sq3=(NWj and NWj.Value)or(ZHi==nbb and mRs-NOI<0.6)
if(lsZ or sq3)and h0l(nbb,eFz.Position,1.15)then
if nbb.Name~="GigiMonster"or qXX()then
Ows(nbb,sq3 and"Grab incoming - hiding!"or"Winding up - breaking LOS")
if PCr and mRs-Edn>0.4 then
Edn=mRs
if EsD()then PGn()end
fA1(L6j(nbb,sq3 and 9 or 16),sq3 and 0.7 or 1.4,"Breaking "..TUC.name.."'s line of sight")
end
end
end
elseif TUC.kind=="trap"and GD8[nbb]and mRs-GD8[nbb].at<0.7
and not myU.busy and(myU.target==nil or myU.target==yjf or myU.target==lgW)
and(myU.chasing or(myU.sees and myU.d<math.min(TUC.vision,45)))then
Ows(nbb,"Tendril under you - move!")
if PCr and not CoJ()then
if EsD()then PGn()end
K77("emergency",0.85)
local KOa=Wt7(eFz.Position-myU.pos)
KOa=KOa.Magnitude>0.1 and KOa.Unit or Vector3.new(1,0,0)
local j2w=Vector3.new(-KOa.Z,0,KOa.X)
local rAj=(KOa+j2w).Unit
fA1(eFz.Position+rAj*8,0.75,"Stepping off Sprout's tendril")
end
elseif TUC.kind=="debuff"and GD8[nbb]and mRs-GD8[nbb].at<0.5 and myU.sees then
Ows(nbb,"Ability aimed at you")
if PCr and not CoJ()then fA1(L6j(nbb,12),1.0,"Hiding from "..TUC.name)end
elseif TUC.kind=="howl"and nbb:GetAttribute("_Howling")and myU.d<120 then
Ows(nbb,"Howled - everything is coming")
end
if nbb:GetAttribute("_LungeWindup")and myU.chasing then
if PCr then K77("emergency",1.4)end
Ows(nbb,"Lunging!")
end
end

if mRs-pLF<0.9 and mRs-VgT>1 and vXZ and vXZ.Parent then
VgT=mRs
local Dgx=u4s(vXZ)
if B7o(Dgx,eFz.Position)<75 then
Ows(vXZ,"Vine attack - cutting sideways")
if PCr then
local fCS=Wt7(eFz.Position-Dgx)
fCS=fCS.Magnitude>0.1 and fCS.Unit or Vector3.new(1,0,0)
local Fgr
for znX,b6z in ipairs({1,-1})do
local yRt=Vector3.new(-fCS.Z,0,fCS.X)*b6z
local DRy=eFz.Position+yRt*9-fCS*2
local oPX=UlV
if oPX then
local fyr,DZ2=JTb(oPX,DRy)
local ex8,Xc0=JTb(oPX,eFz.Position)
if not oPX.solid[DZ2*oPX.w+fyr]and Jkd(oPX,ex8,Xc0,fyr,DZ2)then
if not Fgr or hWN(DRy)>hWN(Fgr)then Fgr=DRy end
end
end
end
fA1(Fgr or L6j(vXZ,12,fCS),1.1,"Dodging Bassie's vines")
end
end
end
end
rdO.spawn(function()
while FOP do
local hxr,FQC=pcall(tVQ)
if not hxr then rdO.fault("Reflex",FQC)UDn.DandyHubReflexError=FQC end
task.wait(0.05)
end
end)
end


local function JaU(TFx)
for Cen,SPd in ipairs(bGS().list)do
if SPd.p.zone and B7o(SPd.pos,TFx)<SPd.p.zone+6 then return SPd end
end
end

local GmI=0
local function iT8()
local qhX=bHy()
if not qhX then return false end
local jgJ=bGS()
local saV=yV7.FleeRange+(yV7.PlayMode=="Survivalist"and 12 or 0)+(xPk.isIced()and 10 or 0)
if jgJ.chaser or JaU(qhX.Position)then GmI=os.clock()return true end
if jgJ.seen then
for B66,KSX in ipairs(jgJ.list)do
if KSX.sees and not KSX.busy and KSX.d<=math.max(saV,KSX.p.instant*DGX()+6)then
GmI=os.clock()
return true
end
end
end

local STX=yjf:FindFirstChildOfClass("PlayerGui")
local p2c=STX and STX:FindFirstChild("TwistedStareGui")
if jgJ.recalling and not jgJ.seen and not jgJ.chaser then
xPk.staredAt,GmI,xPk.leaveFleeUntil=nil,-10,nil
elseif p2c and(not p2c:IsA("ScreenGui")or p2c.Enabled)and p2c~=xPk.lastStare then
xPk.staredAt=os.clock()
end
xPk.lastStare=p2c
if os.clock()-(xPk.staredAt or-9)<3 then GmI=os.clock()return true end
if jgJ.recallNear and jgJ.recallNear.d<18 then return true end
if xPk.handNear(qhX.Position,3)then return true end

if os.clock()-GmI<1.2 and jgJ.nearest<saV*1.1 then return true end
for ePE,vLN in ipairs(jgJ.list)do



if vLN.recalled then continue end
local Zhi=false
if vLN.busy then
if xPk.isLabs()then
local dn9=vLN.target
local yUJ=typeof(dn9)=="Instance"and dn9:IsA("Model")and dn9:GetPivot().Position
if vLN.d<=math.min(16,saV)then Zhi=vLN.approach>4 or(yUJ and B7o(yUJ,qhX.Position)<12)end

if vLN.flip and vLN.d<=math.min(26,saV)and vLN.approach>2 then Zhi=true end
else
Zhi=vLN.d<=12 or(vLN.d<=math.min(24,saV)and vLN.approach>14)
end
end
if not R0I(vLN.m,vLN.p)and(not vLN.busy or Zhi)then
if vLN.p.lethal and vLN.d<math.max(saV,35)then return true end
if vLN.p.kind=="dioda"and(vLN.m:GetAttribute("DiodaSubject")==yjf.Name or vLN.m:GetAttribute("DiodaLockAt")~=nil or vLN.m:GetAttribute("DiodaBoltAt")~=nil or vLN.m:GetAttribute("DiodaSmashAt")~=nil)then
local shT=tonumber(vLN.m:GetAttribute("DiodaStrikeRadius"))or 8
if vLN.d<math.max(saV,shT+22)then return true end
end

if vLN.d<saV*1.15 and vLN.approach>4 then return true end


if vLN.d<saV then
local T4a=Wt7(vLN.m:GetPivot().LookVector)
local t76=Wt7(qhX.Position-vLN.pos)
local ooc=t76.Magnitude<0.1 or T4a.Magnitude<0.1 or T4a.Unit:Dot(t76.Unit)>=(vLN.p.los or 0.2)
local ReL=math.min(saV,vLN.p.instant*DGX()+4)
if ooc or vLN.d<ReL then return true end
end
end
end
return false
end

local function CjQ(k2z,UEe,N8K)
if next(xPk.blotHands)and xPk.handNear(k2z,3)then return-math.huge end
if xPk.inClosedElevator(k2z)then return-math.huge end
local x9h=xPk.thinkDepth()
local v9b=xPk.thinkHorizon()

local Y2O=-B7o(k2z,UEe.Position)*0.25
local Iie=math.huge
for rEy,fBq in ipairs(bGS().list)do
if fBq.busy then
local XDg=x9h>=2 and xPk.predictPos(fBq,v9b*0.7)or fBq.pos
if B7o(fBq.pos,k2z)<12 or(x9h>=2 and B7o(XDg,k2z)<12)then return-math.huge end
elseif not R0I(fBq.m,fBq.p)then
local Pzv=B7o(fBq.pos,k2z)
local I1J=x9h>=2 and B7o(xPk.predictPos(fBq,v9b),k2z)or Pzv
local NP8=math.min(Pzv,I1J)
Iie=math.min(Iie,NP8/math.max(0.5,fBq.p.vision/60))
if fBq.p.zone and NP8<fBq.p.zone+8 then return-math.huge end
if h0l(fBq.m,k2z,1.05)then Y2O-=fBq.p.lethal and 140 or 70 end
end
end
if Iie<16 then return-math.huge end
Y2O+=math.min(Iie,90)*0.6
local LT3,cDD
if N8K then
if x9h>=3 and not N8K.ordered then
LT3,cDD=xPk.bestDistractor(UEe.Position)
end


local d4r=x9h>=2 and xPk.predictPos(N8K,v9b*0.6)or N8K.pos
if B7o(k2z,UEe.Position)<10 or B7o(k2z,N8K.pos)<N8K.d then return-math.huge end

if N8K.p.kind=="ranged"and N8K.d<36 and B7o(k2z,N8K.pos)<math.max(N8K.d+6,26)then
return-math.huge
end
if x9h>=2 and B7o(k2z,d4r)<math.min(N8K.d,16)then return-math.huge end
local FxT=Wt7(k2z-UEe.Position)
local TCV=Wt7(d4r-UEe.Position)
if FxT.Magnitude>0.1 and TCV.Magnitude>0.1 then
local jie=FxT.Unit:Dot(TCV.Unit)

if N8K.d<55 and jie>-0.1 then return-math.huge end
if jie>0.35 then Y2O-=90 end
end


if cDD then
local MF9=B7o(k2z,cDD)
if MF9<=22 and B7o(k2z,N8K.pos)>B7o(cDD,N8K.pos)+1 then
Y2O+=(26-MF9)*5.5
elseif MF9<B7o(UEe.Position,cDD)then
Y2O+=math.min(35,(B7o(UEe.Position,cDD)-MF9)*1.4)
end
end
end

if xPk.recentFlee then
local YE9=os.clock()
for pRG,rss in ipairs(xPk.recentFlee)do
if YE9-rss.t<3.5 and B7o(k2z,rss.p)<12 then
Y2O-=120
end
end
end
local hky=hiU(k2z)
if hky<35 and not(cDD and B7o(k2z,cDD)<=22)then
Y2O-=(35-hky)*5
end
return Y2O
end


local function Nxh(zPz,wWS,s4J,Uaf)
local MLh=Wt7(s4J-wWS)
local IVr=Wt7(zPz[2].Position-wWS)
local ZaP=0
if IVr.Magnitude>0.5 and MLh.Magnitude>0.1 then ZaP=math.max(0,IVr.Unit:Dot(MLh.Unit))end
local jYD,mAG=0,wWS
local v1d=xPk.isIced()and 18 or 12
for k3Y=2,#zPz do
local soj=zPz[k3Y].Position
local S0H=Wt7(soj-mAG)
local vgs=S0H.Magnitude
local wvn=math.max(1,math.ceil(vgs/3))
for sWm=1,wvn do
local mql=mAG+S0H*(sWm/wvn)
local xcZ=B7o(mql,s4J)
ZaP=math.max(ZaP,(Uaf-xcZ)/math.max(Uaf,8))
if xcZ<v1d then return 1 end
end
jYD+=vgs
mAG=Vector3.new(soj.X,wWS.Y,soj.Z)
if jYD>45 then break end
end
return ZaP
end



function xPk.pocketCell(HFx,sIr)
local gvR=math.round((sIr.X-HFx.minX)/Z8E)
local v70=math.round((sIr.Z-HFx.minZ)/Z8E)
if gvR<0 or v70<0 or gvR>=HFx.w or v70>=HFx.h then return end
local zbh=v70*HFx.w+gvR
local acS=HFx.gy[zbh]
if not acS or math.abs(sIr.Y-acS)>6 then return end
return zbh
end
function xPk.checkPocket(lMo,LDw)
local ZIK=UlV
if not ZIK or ZIK.room~=fxn()then return end
local Tfv=xPk.pocketCell(ZIK,lMo.Position)
if not Tfv or ZIK.solid[Tfv]then return end
local hO0,iuj=Tfv%ZIK.w,Tfv//ZIK.w
local uSZ=Wt7(LDw.pos-lMo.Position)
if uSZ.Magnitude<1 then return end
uSZ=uSZ.Unit
local oa0,OIl={Tfv},{[Tfv]=true}
local WSx=1
while WSx<=#oa0 do
local H8Y=oa0[WSx]
WSx+=1
local FGC,kHH=H8Y%ZIK.w,H8Y//ZIK.w
for ceg,qOa in ipairs(eRA)do
local m6U,Vaa=FGC+qOa[1],kHH+qOa[2]
if m6U<0 or m6U>=ZIK.w or Vaa<0 or Vaa>=ZIK.h then continue end
local M7B=Vaa*ZIK.w+m6U
local jRQ,Rdk=(m6U-hO0)*Z8E,(Vaa-iuj)*Z8E
if OIl[M7B]or jRQ*uSZ.X+Rdk*uSZ.Z>4 then continue end
if ZIK.solid[M7B]or ZIK.solid[kHH*ZIK.w+m6U]or ZIK.solid[Vaa*ZIK.w+FGC]or not bar(ZIK,H8Y,M7B)then continue end
if jRQ*jRQ+Rdk*Rdk>=144 then return end
OIl[M7B]=true
oa0[#oa0+1]=M7B
end
end
ZIK.chasePockets=ZIK.chasePockets or{}
local YWv=xPk.pocketMemory
if not YWv or YWv.room~=ZIK.room then
YWv={room=ZIK.room,cells={}}
xPk.pocketMemory=YWv
end
for QX9,oZy in ipairs(oa0)do
if not ZIK.chasePockets[oZy]then
ZIK.chasePockets[oZy]=true
table.insert(YWv.cells,WQ4(ZIK,oZy,0))
end
end
end

function xPk.inPocket(yrj,nCC)
if not yrj or not yrj.chasePockets then return false end
local WeZ=xPk.pocketCell(yrj,nCC)
return WeZ~=nil and yrj.chasePockets[WeZ]==true
end


local function xyC(qS7)
local FBU,fJH=UlV,bHy()
if not(FBU and fJH)then return nil end
local ctu,TCq=byD(FBU,JTb(FBU,fJH.Position))
if not ctu then return nil end
local y4V=TCq*FBU.w+ctu
local Tf3,tYE
for Qx0=0,15 do
local nPF=Qx0*math.pi/8
local EHc,tCR=math.cos(nPF),math.sin(nPF)
local U4x,WE6=nil,y4V
for RqW=1,14 do
local aYk,BMm=math.round(ctu+EHc*RqW),math.round(TCq+tCR*RqW)
if aYk<0 or BMm<0 or aYk>=FBU.w or BMm>=FBU.h then break end
local Dln=BMm*FBU.w+aYk
if FBU.solid[Dln]or(FBU.reach and not FBU.reach[Dln])or(Dln~=WE6 and not bar(FBU,WE6,Dln))then break end
U4x,WE6=Dln,Dln
end
if U4x then
local C2j=WQ4(FBU,U4x)
local fNz=B7o(C2j,fJH.Position)
if fNz>=8 and Jkd(FBU,ctu,TCq,U4x%FBU.w,U4x//FBU.w)and not xPk.inClosedElevator(C2j)then
local l6n=B7o(C2j,qS7)+fNz*0.2-(xPk.inPocket(FBU,C2j)and 8 or 0)
if not tYE or l6n>tYE then Tf3,tYE=C2j,l6n end
end
end
end
return Tf3 and{{Position=WQ4(FBU,y4V)},{Position=Tf3}}
end












xPk.quickAway=function(zbs)
local vaZ=bHy()
if not vaZ then return false end
local Hfb=UlV


if Hfb and Hfb.room==fxn()and not(next(xPk.blotHands)and xPk.handNear(vaZ.Position,3))then
local wcw=xyC(zbs)
if wcw then eJ6(wcw)return true end
end
local rAo=NKt()
local ems=RaycastParams.new()
ems.FilterType=Enum.RaycastFilterType.Exclude
local vGp={rAo}
if b7i()then vGp[#vGp+1]=b7i()end
ems.FilterDescendantsInstances=vGp
ems.RespectCanCollide=true
local ggq=Wt7(vaZ.Position-zbs)
ggq=ggq.Magnitude>0.1 and ggq.Unit or Vector3.new(1,0,0)
local tBy,emC
for cgK=0,15 do
local c4Y=cgK*math.pi/8
local udw=Vector3.new(math.cos(c4Y),0,math.sin(c4Y))
local U8T=workspace:Raycast(vaZ.Position,udw*16,ems)or workspace:Raycast(vaZ.Position-Vector3.new(0,1.5,0),udw*16,ems)
local n2U=U8T and math.max(0,(U8T.Position-vaZ.Position).Magnitude-2.5)or 16
if n2U>=6 and not xPk.handBlocked(vaZ.Position,vaZ.Position+udw*n2U)then
local qib=udw:Dot(ggq)*10+n2U*0.4
if not emC or qib>emC then tBy,emC=vaZ.Position+udw*n2U,qib end
end
end
if tBy then eJ6({{Position=tBy}})return true end
return false
end
local YGZ=CTN_NO_VIRTUALIZE(function(BWt)
local eHn,e04=UlV,bHy()
if not(eHn and e04 and eHn.room==fxn()and BWt and BWt.m.Parent)then return nil end
local eba,D4K=byD(eHn,JTb(eHn,e04.Position))
if not eba then return nil end
local pRs,CGE,FIO,uuT,CtC,HZt=eHn.w,eHn.h,eHn.solid,eHn.soft,eHn.hazard,eHn.gy
local CNV=(yV7.SprintBoost or FXT.unlimited(NKt()))and math.huge or(PZP("CurrentStamina")or 0)
local yn9=FXT.runSpeed()
local tWJ=math.max(CNV>12 and yn9 or XWd,8)
local ZSV=math.max(BWt.speed,BWt.rate or 0,8)
local Ow9,CHX,gXI=BWt.pos,tQQ(BWt.m),BWt.p.kill+2.5
local dAj={}


local Sen={}
for AiI,l8V in ipairs(bGS().list)do
if l8V.m~=BWt.m and not R0I(l8V.m,l8V.p)and l8V.d<150 then
dAj[#dAj+1]=l8V
local K4S=xPk.isLabs()
local cEm=K4S and l8V.busy and(l8V.d<25 or(l8V.flip and l8V.d<45))
if cEm or(not l8V.busy and l8V.d<90 and(l8V.chasing or l8V.m:GetAttribute("_PackRole")or l8V.m:GetAttribute("CutOffFlank")or(l8V.rate or 0)>4))then
Sen[#Sen+1]={pos=l8V.pos,s=math.max(l8V.speed,l8V.p.run,8),k=l8V.p.kill+2.5}
end
end
end
local pad=D4K*pRs+eba
local H1o=xPk.isLabs()
local TCU,IRQ,iJP={[pad]=0},{},{}
local wse,uov,l4z={0},{pad},1
local A3J={}
local TK0=xPk.toonStyle()
local qdn=BKA()
local hVy=TK0.runner and qdn and qdn.Health>=2 and CNV>35 and tWJ>ZSV and#aBV()>0
local poE=xPk.thinkDepth()
local mCf=({18,26,32,38})[poE]or 32
local FHc,Tb9=xPk.searchSlice(eHn.room,eHn),0
while l4z>0 do
if Tb9%48==0 and not FHc()then return nil end
Tb9+=1
local lfu=uov[1]
local b05,Ntd=wse[l4z],uov[l4z]
wse[l4z],uov[l4z]=nil,nil
l4z-=1
if l4z>0 then
local uzS=1
while true do
local tk3=uzS*2
if tk3>l4z then break end
if tk3<l4z and wse[tk3+1]<wse[tk3]then tk3+=1 end
if wse[tk3]>=b05 then break end
wse[uzS],uov[uzS]=wse[tk3],uov[tk3]
uzS=tk3
end
wse[uzS],uov[uzS]=b05,Ntd
end
if not iJP[lfu]then
iJP[lfu]=true
local Ho2=TCU[lfu]
local HOM,X6p=lfu%pRs,lfu//pRs
local PfC=Vector3.new(eHn.minX+HOM*Z8E,HZt[lfu]or e04.Position.Y-3,eHn.minZ+X6p*Z8E)
local DfW=Ho2*Z8E/tWJ
local nJ7=(B7o(PfC,Ow9)-gXI)/ZSV-DfW
for YUz,WSv in ipairs(Sen)do
nJ7=math.min(nJ7,(B7o(PfC,WSv.pos)-WSv.k)/WSv.s-DfW)
end
local zNX=lfu==pad or nJ7>0.35

if zNX and lfu~=pad and xPk.inClosedElevator(PfC)then zNX=false end
if zNX and lfu~=pad then
for dKU,dFx in ipairs(dAj)do
if B7o(dFx.pos,PfC)<(dFx.busy and(H1o and 13 or 8)or 16)then zNX=false break end
end
end
if zNX then
if Ho2>=3 and not xPk.handNear(PfC,1)then


local GuX=0
local BJ3=xPk.want
local cJW=Wt7(PfC-e04.Position)
if BJ3 and cJW.Magnitude>0.5 then GuX=(1-BJ3:Dot(cJW.Unit))*0.25 end

A3J[#A3J+1]={id=lfu,p=PfC,s=(hVy and math.max(0,30-hiU(PfC))*0.06 or 0)+DfW-math.min(nJ7,3)*0.25+GuX+(eHn.chasePockets and eHn.chasePockets[lfu]and 4 or 0)}
end
if Ho2<mCf then
local PV6=HZt[lfu]
for Z1x=1,8 do
local kSA=eRA[Z1x]
local tEu,pms=HOM+kSA[1],X6p+kSA[2]
if tEu>=0 and pms>=0 and tEu<pRs and pms<CGE then
local UV6=pms*pRs+tEu
local qAg=HZt[UV6]
if not iJP[UV6]and not FIO[UV6]and not FIO[X6p*pRs+tEu]and not FIO[pms*pRs+HOM]
and PV6 and qAg and math.abs(PV6-qAg)<=YeV then
if next(xPk.blotHands)and xPk.handBlocked(WQ4(eHn,lfu),WQ4(eHn,UV6),1.5)then continue end
local kwu=Ho2+kSA[3]+(uuT[UV6]and 1.5 or 0)+(CtC[UV6]and 15 or 0)
if kwu<(TCU[UV6]or math.huge)then
TCU[UV6],IRQ[UV6]=kwu,lfu
l4z+=1
local xCZ=l4z
while xCZ>1 do
local v5H=xCZ//2
if wse[v5H]<=kwu then break end
wse[xCZ],uov[xCZ]=wse[v5H],uov[v5H]
xCZ=v5H
end
wse[xCZ],uov[xCZ]=kwu,UV6
end
end
end
end
end
end
end
end
if not FHc()then return nil end
table.sort(A3J,function(iq9,y1Z)return iq9.s<y1Z.s end)


local function B26(sVI)
local XXg,Ppy=(CHX.X-eHn.minX)/Z8E,(CHX.Z-eHn.minZ)/Z8E
local h4U,qiR=(sVI.X-eHn.minX)/Z8E,(sVI.Z-eHn.minZ)/Z8E
local ECO=math.ceil(math.max(math.abs(h4U-XXg),math.abs(qiR-Ppy))*1.5)
for Gtz=1,ECO-1 do
local THC=Gtz/ECO
local vl2,eam=math.round(XXg+(h4U-XXg)*THC),math.round(Ppy+(qiR-Ppy)*THC)
if vl2>=0 and eam>=0 and vl2<pRs and eam<CGE and FIO[eam*pRs+vl2]and HZt[eam*pRs+vl2]~=nil then return true end
end
return false
end
local function AqF(RP6)
local GuJ,ljT={},RP6
while ljT do GuJ[#GuJ+1]=ljT ljT=IRQ[ljT]end
local ecj=#GuJ
for Cnk=1,ecj//2 do GuJ[Cnk],GuJ[ecj+1-Cnk]=GuJ[ecj+1-Cnk],GuJ[Cnk]end
local DAO,VCM={{Position=WQ4(eHn,pad)}},1
while VCM<ecj do
local HpF=math.min(ecj,VCM+50)
local jYU,PAC=GuJ[VCM]%pRs,GuJ[VCM]//pRs
while HpF>VCM+1 and not Jkd(eHn,jYU,PAC,GuJ[HpF]%pRs,GuJ[HpF]//pRs)do HpF-=1 end
DAO[#DAO+1]={Position=WQ4(eHn,GuJ[HpF])}
VCM=HpF
end
return WQ4(eHn,RP6),DAO
end






local uEF,mZK,re1=nil,0,false
local xM5=e04.Position+Vector3.new(0,1.5,0)
local Xzv=CHX:Lerp(xM5,0.5)
local function ZEX(kfs)
if not fyW(CHX,kfs)then return false end

local dGk=Wt7(kfs-CHX)
dGk=dGk.Magnitude>0.5 and dGk.Unit*math.min(8,dGk.Magnitude*0.5)or Vector3.zero
if not fyW(CHX+dGk,kfs)then return false end
for qdT,y6U in ipairs(dAj)do
if h0l(y6U.m,kfs,1.1)then return false end
end
return true
end


local bg0=xPk.jukeSpot
if bg0 and not xPk.inPocket(eHn,bg0)and os.clock()-(xPk.jukeSpotAt or 0)<5 then
for lKT,Vb8 in ipairs(A3J)do
if lKT%16==0 and not FHc()then return nil end
if B7o(Vb8.p,bg0)<1.5 then
if ZEX(Vector3.new(Vb8.p.X,Vb8.p.Y+2.5,Vb8.p.Z))then uEF,re1=Vb8,xPk.jukeDeep==true end
break
end
end
end
if not uEF then
local CsW=({28,56,90,130})[poE]or 90
for cw3,ftN in ipairs(A3J)do
if cw3%24==0 and not FHc()then return nil end
local dJp=ftN.p
local yQJ=Vector3.new(dJp.X,dJp.Y+2.5,dJp.Z)
if mZK>CsW then break end
local jEm=B26(dJp)
if jEm then mZK+=1 end
if jEm and ZEX(yQJ)then
uEF=uEF or ftN
if fyW(xM5,yQJ)and fyW(Xzv,yQJ)then uEF,re1=ftN,true break end
end
end
end


local IBz
if yV7.Handoff and not BWt.ordered and not hVy then
local cQN,OmM=xPk.bestDistractor(e04.Position)
if cQN and OmM then
local ZlR=poE>=4 and 18 or 14
for lBA,oRm in ipairs(A3J)do
if lBA%24==0 and not FHc()then return nil end
if B7o(oRm.p,OmM)<=ZlR and B7o(oRm.p,Ow9)>B7o(OmM,Ow9)+1.5 then
IBz=oRm
break
end
end
end
end



if uEF and not re1 and yn9>ZSV+3 and CNV>40 then
uEF=nil
xPk.jukeSpot=nil
end
local TDR,Qcw=uEF,re1 and"deep"or"hide"
if IBz and(not uEF or IBz.s<=uEF.s+1.5)then TDR,Qcw=IBz,"handoff"end
if TDR then
if not(xPk.jukeSpot and B7o(xPk.jukeSpot,TDR.p)<1.5 and os.clock()-(xPk.jukeSpotAt or 0)<5)then xPk.jukeSpotAt=os.clock()end
xPk.jukeSpot,xPk.jukeDeep=TDR.p,TDR==uEF and re1
xPk.jukeDbg=("%s t%d/%d"):format(Qcw,mZK,#A3J)
return AqF(TDR.id)
end
xPk.jukeDbg=("j0/%d"):format(#A3J)
return nil
end)

local yEF
do
local function bqY(Pgc)
local UHQ=os.clock()
local ZIg,Xlf=fxn(),bHy()
if not(ZIg and Xlf)then return nil end
local FzB=bGS()
Pgc=Pgc or FzB.chaser
local mSs=UlV
if not mSs or mSs.room~=ZIg then mSs=oe6()end
local yZp=mSs and ryy(mSs)
if not yZp then return nil end
local Bnp=xPk.searchSlice(ZIg,mSs)

if Pgc and Pgc.d<90 and(Pgc.sees or os.clock()-(FXT.seenAt or 0)<2)then
local ayv,xDI=YGZ(Pgc)
if ayv then
xPk.plannedGoal,xPk.plannedPath,xPk.jukeAt=ayv,xDI,os.clock()
xPk.fleeDbg="juke "..tostring(xPk.jukeDbg)
return ayv
end
end
if not Bnp()then return nil end
local OKd={}
for Zf7,sIw in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local sty=ZIg:FindFirstChild(sIw)
for K1n,MFN in ipairs(sty and sty:GetChildren()or{})do
if K1n%16==0 and not Bnp()then return nil end
local EqP=EJ9(MFN)
if EqP then
local Zs8,nmr=byD(mSs,JTb(mSs,EqP))
if Zs8 and yZp[nmr*mSs.w+Zs8]then OKd[#OKd+1]=EqP end
end
end
end
local PKW=xPk.thinkDepth()
local Eqk=({25,45,65,90})[PKW]or 65
local wEf=({4,6,8,12})[PKW]or 8
local tJO=math.clamp((tonumber(yV7.ThinkBudgetMs)or 14)*0.006,0.03,0.12)
for Cvz=1,Eqk do
local ai9,lnh=math.random(0,mSs.w-1),math.random(0,mSs.h-1)
if yZp[lnh*mSs.w+ai9]then OKd[#OKd+1]=WQ4(mSs,lnh*mSs.w+ai9)end
end

local y2M=Pgc and Pgc.m or hSL(Xlf.Position)
if y2M then
local JlV=L6j(y2M,18)
if JlV then OKd[#OKd+1]=JlV end
end
local n5I={}
for krf,ssG in ipairs(OKd)do
if krf%8==0 and not Bnp()then return nil end
local RtU=CjQ(ssG,Xlf,Pgc)-(xPk.inPocket(mSs,ssG)and 90 or 0)
if RtU>-math.huge then n5I[#n5I+1]={p=ssG,s=RtU}end
end
table.sort(n5I,function(Ojo,BKJ)return Ojo.s>BKJ.s end)
xPk.fleeDbg=("c%d s%d"):format(#OKd,#n5I)



local lMj=Pgc
if not lMj then


for y1l,iAM in ipairs(FzB.list)do
if iAM.sees and iAM.d<70 and(not lMj or iAM.d<lMj.d)then lMj=iAM end
end
end
if lMj and lMj.d<70 then
local W1Z,t5S
for ap6=1,math.min(wEf,#n5I)do
if W1Z and os.clock()-UHQ>tJO then break end
local e2U=P6D(n5I[ap6].p)
if e2U and#e2U>=2 then
local UbY=Nxh(e2U,Xlf.Position,lMj.pos,lMj.d)
if UbY<0.2 then
xPk.plannedGoal,xPk.plannedPath=n5I[ap6].p,e2U
return n5I[ap6].p
end
if not t5S or UbY<t5S then W1Z,t5S={n5I[ap6].p,e2U},UbY end
end
end


if(not W1Z or t5S>0.25)and lMj.d<40 then
local QF3=xyC(lMj.pos)
if QF3 then
xPk.plannedGoal,xPk.plannedPath=QF3[2].Position,QF3
xPk.fleeDbg="straight away"
return QF3[2].Position
end
end
if W1Z then
xPk.plannedGoal,xPk.plannedPath=W1Z[1],W1Z[2]
return W1Z[1]
end
end
if#n5I==0 and lMj then



local Kj7={}
for Hd3,JMS in ipairs(OKd)do
if Hd3%8==0 and not Bnp()then return nil end
local P7m=B7o(JMS,lMj.pos)-lMj.d
if P7m>4 and B7o(JMS,Xlf.Position)>8 and not xPk.inClosedElevator(JMS)then Kj7[#Kj7+1]={p=JMS,s=P7m-B7o(JMS,Xlf.Position)*0.15-(xPk.inPocket(mSs,JMS)and 20 or 0)}end
end
table.sort(Kj7,function(RIG,U3X)return RIG.s>U3X.s end)
local Alo,WW8
for Whf=1,math.min(wEf,#Kj7)do
if Alo and os.clock()-UHQ>tJO then break end
local f3w=P6D(Kj7[Whf].p)
if f3w and#f3w>=2 then
local D4a=Nxh(f3w,Xlf.Position,lMj.pos,lMj.d)
if not WW8 or D4a<WW8 then Alo,WW8={Kj7[Whf].p,f3w},D4a end
if D4a<0.2 then break end
end
end
if Alo then
xPk.plannedGoal,xPk.plannedPath=Alo[1],Alo[2]
return Alo[1]
end
end
return n5I[1]and n5I[1].p
end


yEF=function(VRz)
local RgO=os.clock()
xPk.noPfs=true
local qBz,eKr=pcall(bqY,VRz)
xPk.noPfs=false
xPk.fleeMs=math.floor((os.clock()-RgO)*1000)
if not qBz then error(eKr,0)end
return eKr
end
end

local function kAI()
local hFE,zYG=r7d("GeneratorsCompleted"),r7d("RequiredGenerators")
return type(hFE)=="number"and type(zYG)=="number"and zYG>0 and hFE>=zYG
end


local function tGe()
local qlO=BKA()
if not qlO or qlO.Health<=1 then return false end
local LdI=bGS()
local function jyR(Aba)
return not Aba.recalled and not R0I(Aba.m,Aba.p)and Aba.p.kind~="camper"and not Aba.p.zone
end
local Tit=false
for N1r,U0T in ipairs(LdI.list)do
if jyR(U0T)then Tit=true break end
end
if not Tit then return false end
xPk.fleeing=true
local function srz(rh5,ruy,EXo,wkO)
if not(rh5 and#rh5>=2)then return false end
local OXD=Wt7(EXo.pos-ruy)
local aIO=Wt7(rh5[2].Position-ruy)
if aIO.Magnitude>0.5 and OXD.Magnitude>0.1 then
local IKx=EXo.d<16 and 0.15 or 0.35
if aIO.Unit:Dot(OXD.Unit)>IKx then return false end
end
local kFj,n8e=0,ruy
local np9=EXo.d<14 and math.max(EXo.d-1.5,6)or 12
for cau=2,#rh5 do
local fUZ=rh5[cau].Position
local X1S=Wt7(fUZ-n8e)
local NFJ=X1S.Magnitude
local Ugt=math.max(1,math.ceil(NFJ/3))
for DSZ=1,Ugt do
local vsA=n8e+X1S*(DSZ/Ugt)
local NgJ=B7o(vsA,EXo.pos)
if NgJ<np9 then return false end
if EXo.d>=14 and(EXo.d-NgJ)/math.max(EXo.d,8)>0.28 then return false end
if EXo.d<14 and kFj+NFJ*(DSZ/Ugt)>6 and NgJ<EXo.d then return false end
for ueD,Tmm in ipairs(wkO)do
if Tmm.m~=EXo.m and not Tmm.recalled and not R0I(Tmm.m,Tmm.p)then
local c0h=math.max(13,Tmm.p.kill+6)
local sIM=B7o(vsA,Tmm.pos)
if sIM<c0h and sIM<Tmm.d then return false end
end
end
end
kFj+=NFJ
n8e=Vector3.new(fUZ.X,ruy.Y,fUZ.Z)
if kFj>45 then break end
end
return true
end
local function lBZ(WRh,MNP,RqJ)
local dv5=fxn()
if not dv5 then return nil,nil end
local xN4=UlV
if not xN4 or xN4.room~=dv5 then xN4=oe6()end
local Not=xN4 and ryy(xN4)
if not Not then return nil,nil end
local UWc={}
for O1X,G0B in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local xPM=dv5:FindFirstChild(G0B)
for FZl,aSx in ipairs(xPM and xPM:GetChildren()or{})do
local eDG=EJ9(aSx)
if eDG then
local Agy,r73=byD(xN4,JTb(xN4,eDG))
if Agy and Not[r73*xN4.w+Agy]then UWc[#UWc+1]=eDG end
end
end
end
for bCG=1,60 do
local a1F,Cfx=math.random(0,xN4.w-1),math.random(0,xN4.h-1)
if Not[Cfx*xN4.w+a1F]then UWc[#UWc+1]=WQ4(xN4,Cfx*xN4.w+a1F)end
end
local KHJ=xPk.openGenerators()
local VP9=Wt7(WRh.AssemblyLinearVelocity)
local p2O=VP9.Magnitude>3 and VP9.Unit or nil
local OsU=Wt7(MNP.pos-WRh.Position)
local EIL=OsU.Magnitude>0.5 and OsU.Unit or nil
local a7o={}
for Ws5,Xpx in ipairs(UWc)do
if xPk.handNear(Xpx,4)or xPk.inClosedElevator(Xpx)or JaU(Xpx)then continue end
local Qwe=B7o(Xpx,WRh.Position)
if Qwe<16 or Qwe>68 then continue end
local LT7=B7o(Xpx,MNP.pos)
if LT7<math.max(18,MNP.p.kill+11)then continue end
local OxE=90
for c7Y,R1U in ipairs(RqJ)do
if R1U.m~=MNP.m and not R1U.recalled and not R0I(R1U.m,R1U.p)then
OxE=math.min(OxE,B7o(Xpx,R1U.pos))
end
end
if OxE<14 then continue end

local mmZ=math.min(hiU(Xpx),90)
local h7b=50
for pUp,ueX in ipairs(KHJ)do
local DmJ=xPk.genPrompt(ueX)
if DmJ then h7b=math.min(h7b,B7o(Xpx,DmJ.Position))end
end

local NlF=-math.abs(LT7-36)*1.2
local tQ9=-math.abs(Qwe-30)*0.5
local Ad9=OxE<26 and(26-OxE)*4.5 or 0
local ELs=Wt7(Xpx-WRh.Position).Unit
local rni=p2O and(ELs:Dot(p2O)*18)or 0
local I81=EIL and(math.max(0,ELs:Dot(EIL))*35)or 0
local iHT=mmZ*2.2+h7b*0.8+NlF+tQ9+rni-Ad9-I81-(xPk.inPocket(xN4,Xpx)and 140 or 0)
a7o[#a7o+1]={p=Xpx,s=iHT}
end
table.sort(a7o,function(QOu,uj1)return QOu.s>uj1.s end)
xPk.noPfs=true
local Vz6,N3I
for wez=1,math.min(10,#a7o)do
local XQ1=P6D(a7o[wez].p)
if srz(XQ1,WRh.Position,MNP,RqJ)then
Vz6,N3I=a7o[wez].p,XQ1
break
end
end
xPk.noPfs=false
if Vz6 then return Vz6,N3I end
local JUx=xyC(MNP.pos)
if JUx then return JUx[2].Position,JUx end
return nil,nil
end
local fEz,pc5,Asj=nil,0,nil
local H47,H1I=nil,0
local XFt=math.random()<0.5 and 1 or-1
while FOP and yV7.Autoplay and yV7.PlayMode=="Distractor"do
local ZA3,ldm=bHy(),BKA()
if not(ZA3 and ldm and ldm.Health>1)then break end
if kAI()or xPk.departureSeconds()or PZP("InElevator")or not r7d("FloorActive")then break end
if CoJ()then task.wait(0.05)continue end
local QsU=xPk.handNear(ZA3.Position,3)
if QsU then
bh8="Avoiding Blot's hand"
MRC()
if xPk.quickAway(QsU.Position)then task.wait(0.25)end
continue
end
local ZDn=os.clock()
local dCk=bGS()
local Dnz=dCk.chaser or V1b(dCk)


if not Dnz then
for pz9,B6D in ipairs(dCk.list)do
if not B6D.recalled and not R0I(B6D.m,B6D.p)then
local b9g=B6D.d<=math.max(19,B6D.p.kill+11)
local WDT=not B6D.busy and B6D.sees and B6D.d<math.max(32,B6D.p.vision)
if(b9g or WDT)and(not Dnz or B6D.d<Dnz.d)then
Dnz=B6D
end
end
end
end
if Dnz then
H47,H1I=Dnz.m,ZDn
elseif H47 and ZDn-H1I<2.2 then
for AKg,EQr in ipairs(dCk.list)do
if EQr.m==H47 and jyR(EQr)and not EQr.busy and EQr.d<55 then
Dnz=EQr
break
end
end
end
if Dnz then
if Asj~="kite"then
Asj,fEz,pc5="kite",nil,0
if Dnz.d<22 then xPk.quickAway(Dnz.pos)end
end
bh8="Distracting "..Dnz.p.name
RtK=("Kiting away from team (%d st)"):format(math.floor(Dnz.d))
if Dnz.d<math.max(15,Dnz.p.kill+8)then
K77("emergency",0.35)
elseif Dnz.d<24 or Dnz.speed>XWd+0.5 or Dnz.approach>XWd-1 then
K77("flee",0.35)
end
local LT1=fEz and B7o(fEz,ZA3.Position)<14
local wUQ=xPk.stuck>0.25 and ZDn-pc5>0.25
if not fEz or LT1 or wUQ or ZDn-pc5>0.5 or not xPk.points then
pc5=ZDn
if LT1 or wUQ then xPk.checkPocket(ZA3,Dnz)end
local Lov,dSe=lBZ(ZA3,Dnz,dCk.list)
if Lov then
fEz=Lov
eJ6(dSe or{{Position=Lov}})
else
fEz=nil
xPk.quickAway(Dnz.pos)
end
end

local ja5=xPk.points
local MS2=ja5 and ja5[#ja5]and B7o(ja5[#ja5].Position,ZA3.Position)or 0
if MS2<5 then
fEz=nil
xPk.quickAway(Dnz.pos)
end
else
if Asj~="pull"then
Asj,fEz,pc5="pull",nil,0
end

local y17,LJW
local kkQ=aBV()
for zjA,zLp in ipairs(dCk.list)do
if jyR(zLp)then
local cLW=120
for qWt,xXb in ipairs(kkQ)do
cLW=math.min(cLW,B7o(zLp.pos,xXb.pos))
end
local tSq=(zLp.busy and 120 or 0)+(120-cLW)-zLp.d*0.45
if not LJW or tSq>LJW then y17,LJW=zLp,tSq end
end
end
if not y17 then break end
bh8="Pulling "..y17.p.name
RtK=y17.busy and"Taking aggro off teammate"or"Drawing Twisted attention"
if y17.d<24 then K77("flee",0.3)end
local lAc=xPk.stuck>0.3 and ZDn-pc5>0.25
if lAc then XFt=-XFt end
local om7=fEz and B7o(fEz,ZA3.Position)<6
if ZDn-pc5>0.4 or not xPk.points or om7 or lAc then
pc5=ZDn
local mwN=Wt7(ZA3.Position-y17.pos)
local akj=mwN.Magnitude>0.1 and mwN.Unit or Vector3.new(1,0,0)
local I5c
if y17.d>26 then

I5c=y17.pos+akj*20
else

local E9q=Vector3.new(-akj.Z,0,akj.X)*XFt
I5c=y17.pos+akj*20+E9q*14
end
xPk.noPfs=UlV~=nil and UlV.room==fxn()
local EgE=P6D(I5c)
xPk.noPfs=false
if EgE and#EgE>=2 then
fEz=EgE[#EgE].Position
eJ6(EgE)
elseif y17.d<=26 then
XFt=-XFt
fEz=nil
xPk.quickAway(y17.pos)
else
fEz=I5c
eJ6({{Position=I5c}})
end
end
end
task.wait(0.08)
end
MRC()
xPk.fleeing=false
return true
end


local function VJs()
xPk.fleeing=true
local Oko=bGS()
local o9F=Oko.chaser or V1b(Oko)
local ELh=bHy()
local ALL=ELh and xPk.handNear(ELh.Position,3)
if ALL then
bh8="Avoiding Blot’s hand"
MRC()
if xPk.quickAway(ALL.Position)then task.wait(0.25)end
xPk.fleeing=false
return
end
if xPk.soloReady and xPk.soloReady()and xPk.soloFlee and xPk.soloFlee()then
xPk.fleeing=false
return
end
if not o9F then
for hBg,OPK in ipairs(Oko.list)do
if not OPK.recalled and not OPK.busy and not R0I(OPK.m,OPK.p)and OPK.d<yV7.FleeRange and(not o9F or OPK.d<o9F.d)then o9F=OPK end
end
end
if o9F and(o9F.chasing or o9F.sees or o9F.d<math.max(yV7.FleeRange,35))then
xPk.quickAway(o9F.pos)
if o9F.chasing or o9F.sees then K77("flee",0.6)end
end
if ELh and Oko.recallNear and not V1b(Oko)and not Oko.chaser and not Oko.seen and Oko.recallNear.d<18 and not JaU(ELh.Position)then
bh8="Clearing recall route"
if xPk.quickAway(Oko.recallNear.pos)then task.wait(0.25)end
xPk.fleeing=false
return
end
local rtq,eMY=yEF(Oko.chaser or V1b(Oko)),0
if not rtq and o9F and ELh then
local WNQ=xyC(o9F.pos)
if WNQ then
eJ6(WNQ)
task.wait(0.25)
else
xPk.quickAway(o9F.pos)
task.wait(0.2)
end
xPk.fleeing=false
return
end
local fs0,lnW=0,os.clock()
local zXx=os.clock()
while FOP and yV7.Autoplay and rtq do
local qVg=bHy()
if not qVg then break end
if CoJ()then task.wait(0.05)continue end
local ieq=bGS()
local snE=ieq.chaser or V1b(ieq)
local cJJ,qDX=ieq.seen,snE~=nil
if xPk.handNear(qVg.Position,3)then break end
if ieq.recalling and not cJJ and not qDX and not JaU(qVg.Position)then
if ieq.recallNear.d<18 then
bh8="Clearing recall route"
MRC()
if xPk.quickAway(ieq.recallNear.pos)then task.wait(0.25)end
xPk.fleeing=false
return
elseif not iT8()then break end
end


if kAI()and(not snE or snE.d>18 or os.clock()-lnW>2)then break end
if cJJ or qDX then zXx=os.clock()end
local JvN=B7o(rtq,qVg.Position)<4
if JvN then
xPk.recentFlee=xPk.recentFlee or{}
table.insert(xPk.recentFlee,1,{p=qVg.Position,t=os.clock()})
while#xPk.recentFlee>5 do table.remove(xPk.recentFlee)end
end
bh8=(JvN and not cJJ and not qDX)and"Hiding"or(qDX and"Escaping "..snE.p.name or"Evading")
if qDX or(cJJ and ieq.nearest<40)then K77("flee",0.3)end

local zgS=0
for vS6,PAf in ipairs(ieq.list)do
if not R0I(PAf.m,PAf.p)and PAf.d<65 then
zgS=math.max(zgS,xPk.empoweredTier(PAf.m))
end
end
local OWA=1.2+zgS*0.45+(xPk.isIced()and 0.4 or 0)
local BU9=os.clock()-zXx
local Si3=ieq.nearest
if not qDX and not cJJ and not JaU(qVg.Position)and(Si3>yV7.FleeRange or BU9>OWA)then
fs0+=0.08
if fs0>0.8 and BU9>OWA then break end
else
fs0=0
end
if not qDX and not cJJ and BU9>OWA and not iT8()then break end
local e6V=xPk.handNear(rtq,1)or hSL(rtq,1.05)~=nil or hWN(rtq)<(xPk.isIced()and 22 or 16)or hiU(rtq)<20
if JvN and not cJJ and not qDX and not e6V and BU9<OWA then
MRC()
else


local euH=qDX and xPk.jukeAt and os.clock()-xPk.jukeAt<3
local Y7k=os.clock()-eMY
local sVt=xPk.stuck>0.25 and Y7k>0.25
if Y7k>(euH and 0.4 or 0.6)or not xPk.points or sVt then
eMY=os.clock()


local Rbi=qDX and B7o(rtq,qVg.Position)<(euH and 7 or 14)
if snE and(Rbi or sVt or JvN)then xPk.checkPocket(qVg,snE)end
if e6V or JvN or Rbi or sVt then
if snE and snE.p.kind=="ranged"and snE.d<34 then
xPk.jukeSpot=nil
end
rtq=yEF(snE)or rtq
end
local qSS=(xPk.plannedGoal==rtq and xPk.plannedPath)or P6D(rtq)
xPk.plannedGoal,xPk.plannedPath=nil,nil
if qSS and snE and snE.d<30 and#qSS>=2 then

local U3P=Wt7(qSS[math.min(#qSS,2)].Position-qVg.Position)
local Tza=Wt7(snE.pos-qVg.Position)
if U3P.Magnitude>1 and Tza.Magnitude>0.5 and U3P.Unit:Dot(Tza.Unit)>0.3 then
local o8l=xyC(snE.pos)
if o8l then qSS,rtq=o8l,o8l[2].Position end
end
end
if qSS then eJ6(qSS)else rtq=yEF(snE)or rtq end
end
end

local bZi
for A4k,KGD in ipairs(ieq.list)do
if not KGD.recalled and not R0I(KGD.m,KGD.p)and(not bZi or KGD.d<bZi.d)then bZi=KGD end
end
bZi=snE or bZi
if bZi and bZi.d<(snE and 35 or 20)then
local DRY=xPk.points
local hZk=DRY and DRY[#DRY]and B7o(DRY[#DRY].Position,qVg.Position)or 0
if hZk<4 then
local MmA=xyC(bZi.pos)
if MmA then eJ6(MmA)xPk.emergency=(xPk.emergency or 0)+1 end
end
end
task.wait(0.08)
end
xPk.fleeing=false
MRC()
end



do
local V9y={}
function rdO.logReport(AXC,MYm)
if not yV7.RecordDiagnostics or type(isfile)~="function"then return end
pcall(function()
if not isfile(AXC)then V9y[AXC]=0 end
if V9y[AXC]==nil then V9y[AXC]=#readfile(AXC)end
local PcY=V9y[AXC]
if PcY==false then return end
if PcY+#MYm>4*1024*1024 then
V9y[AXC]=false
warn("[Vee's Controller] Log full: "..AXC..". Move it to start a new log.")
return
end
if PcY==0 then writefile(AXC,MYm)else appendfile(AXC,MYm)end
V9y[AXC]=PcY+#MYm
end)
end
end


rdO.spawn(function()
local wlR,ZCo,TJl,B5j={},nil,nil,nil


local W1I,l7L,Etg={},nil,os.clock()

xPk.focused=true
pcall(function()
local pZ6=game:GetService("UserInputService")
p94(pZ6.WindowFocusReleased:Connect(function()xPk.focused=false end))
p94(pZ6.WindowFocused:Connect(function()xPk.focused=true end))
end)
local KpK=0
local wAn,c5p
while FOP do
pcall(function()
local g0Z,vrj=BKA(),bHy()
if NKt()~=B5j then
B5j,ZCo,TJl=NKt(),nil,nil
table.clear(wlR)
KpK=0
end
if not(g0Z and vrj)then ZCo,wAn=nil,nil return end
local Q3R=ZCo
local Amy=ZCo and g0Z.Health<ZCo and g0Z.Health>=0 and ZCo<=20
ZCo=g0Z.Health
if Amy then sIO("Hit",("%d hearts left"):format(g0Z.Health),"Threat")end
local cqH=(yV7.Autoplay or yV7.RecordDiagnostics)and bGS()
if Amy then
c5p=rdO.generation
wAn=nil
rdO.react("hurt","Ouch. Cut to commercial!")
elseif not yV7.Autoplay or g0Z.Health<=0 then
wAn,c5p=nil,nil
elseif c5p==rdO.generation then
if not cqH.chaser or cqH.chaseD>cqH.chaser.p.kill+15 then c5p=nil end
else
local FfR,BbT=cqH.chaser,os.clock()
if wAn and(wAn.version~=rdO.generation or BbT-wAn.at>8)then wAn=nil end
if FfR and cqH.chaseD<FfR.p.kill+6 then
wAn={at=BbT,version=rdO.generation,distance=FfR.p.kill+15}
elseif wAn and cqH.nearest>wAn.distance then
wAn=nil
rdO.react("startled","That was WAY too close!")
end
end
if not yV7.RecordDiagnostics then
table.clear(W1I)
table.clear(wlR)
TJl,l7L,xPk.travelFailure=nil,nil,nil
return
end
local dZT={}
for kCq,Op0 in ipairs(cqH.list)do
dZT[#dZT+1]=("%s d=%d v=%.0f ap=%.1f%s%s"):format(Op0.p.name,Op0.d,Op0.speed,Op0.approach or 0,Op0.chasing and" CHASE"or"",Op0.sees and" SEES"or"")..(Op0.busy and" BUSY"or"")
end
local ZwS,g4i=os.clock(),vrj.Position
for XyN,j9w in ipairs(xPk.handZones())do
dZT[#dZT+1]=("Hand d=%.1f keepout=%.1f"):format(B7o(g4i,j9w.pos),j9w.radius)
end
local nkM=(TJl and ZwS>TJl[1])and B7o(g4i,TJl[2])/(ZwS-TJl[1])or 0
TJl={ZwS,g4i}
local CNA=xPk.points and#xPk.points or 0
local phu=xPk.points and xPk.points[#xPk.points]and B7o(xPk.points[#xPk.points].Position,g4i)or-1
wlR[#wlR+1]=("%.1f pos=%d,%d hp=%d st=%d sprint=%s(%s) status=%s machine=%s mv=%.1f nav=%d/%d goal=%.0f stuck=%.1f mhz=%d fd=%s em=%d sec=%s lw=%d fps=%s | %s"):format(ZwS,g4i.X,g4i.Z,g0Z.Health,PZP("CurrentStamina")or-1,
tostring(FXT.on),FXT.reason,bh8,tostring(EsD()),nkM,xPk.i or 0,CNA,phu,xPk.stuck or 0,xaY,tostring(xPk.fleeDbg).."/"..tostring(xPk.fleeMs or 0).."ms",xPk.emergency or 0,tostring(xPk.sector),UlV and UlV.learned or 0,tostring(OWU and OWU.cap),table.concat(dZT,"; "))
if#wlR>40 then table.remove(wlR,1)end

if QOa and nkM<1 then KpK=(KpK or 0)+0.2 else KpK=0 end
if KpK>=0.6 and KpK<0.8 then
local zTK,eWQ=NKt(),{}
eWQ[#eWQ+1]=("ws=%.1f ps=%s anch=%s md=%.2f rekeys=%d sec=%s focus=%s"):format(g0Z.WalkSpeed,tostring(g0Z.PlatformStand),tostring(vrj.Anchored),
g0Z.MoveDirection.Magnitude,xPk.rekeys or 0,tostring(xPk.sector),tostring(xPk.focused))
for Eyc,IUs in pairs(zTK and zTK:GetAttributes()or{})do
local Wjl=Eyc:lower()
if Wjl:find("dessa")or Wjl:find("grab")or Wjl:find("stun")or Wjl:find("freez")or Wjl:find("slow")or Wjl:find("daze")or Wjl:find("caught")or Wjl:find("cage")or Wjl:find("lock")then
eWQ[#eWQ+1]=Eyc.."="..tostring(IUs)
end
end
W1I[#W1I+1]=("%.1f FROZE %s"):format(ZwS,table.concat(eWQ," "))
end
if xPk.travelFailure then
W1I[#W1I+1]=("%.1f Solo Auto · %s"):format(ZwS,xPk.travelFailure)
xPk.travelFailure=nil
end
local MAq=bh8.."|"..RtK
if MAq~=l7L then
l7L=MAq
W1I[#W1I+1]=("%.1f f%s pos=%d,%d hp=%d st=%d [%s] %s | %s"):format(ZwS,tostring(r7d("Floor")),g4i.X,g4i.Z,g0Z.Health,
PZP("CurrentStamina")or-1,FXT.reason,bh8,RtK)
end
if#W1I>0 and ZwS-Etg>3 then
Etg=ZwS
local lJM=table.concat(W1I,"\n").."\n"
W1I={}
pcall(function()
if not xPk.traceSize then xPk.traceSize=(isfile and isfile("dandy_trace.log"))and#readfile("dandy_trace.log")or 0 end
if appendfile and xPk.traceSize>0 and xPk.traceSize<400000 then
appendfile("dandy_trace.log",lJM)
xPk.traceSize+=#lJM
else
writefile("dandy_trace.log",lJM)
xPk.traceSize=#lJM
end
end)
end


local ZNg=cqH.chaser
if ZNg and cqH.chaseD<ZNg.p.kill+6 and ZwS-(xPk.closeAt or-99)>15 then xPk.closeAt,xPk.closeWho=ZwS,ZNg.p.name end
if xPk.closeAt and not xPk.closeDone and ZwS-xPk.closeAt>2 then
xPk.closeDone=xPk.closeAt
local zFl=("==== CLOSE floor %s %s hp %d\n%s\n"):format(tostring(r7d("Floor")),tostring(xPk.closeWho),g0Z.Health,table.concat(wlR,"\n"))
rdO.logReport("dandy_hits.log",zFl)
end
if xPk.closeDone and xPk.closeDone~=xPk.closeAt then xPk.closeDone=nil end


if ZNg then xPk.chaseFrom=xPk.chaseFrom or ZwS else xPk.chaseFrom,xPk.chaseDump=nil,nil end
if xPk.chaseFrom and ZwS-(xPk.chaseDump or xPk.chaseFrom)>=8 then
xPk.chaseDump=ZwS
local D5x=("==== CHASE floor %s %s %ds in\n%s\n"):format(tostring(r7d("Floor")),ZNg.p.name,ZwS-xPk.chaseFrom,table.concat(wlR,"\n"))
rdO.logReport("dandy_hits.log",D5x)
end

if Amy then
local VEj=("==== HIT floor %s hp %d->%d\n%s\n"):format(tostring(r7d("Floor")),Q3R,g0Z.Health,table.concat(wlR,"\n"))
rdO.logReport("dandy_hits.log",VEj)
end
end)
task.wait(0.2)
end
end)









local function hFM(e6f)
local chf=yjf:FindFirstChildOfClass("PlayerGui")
return chf and chf:FindFirstChild(e6f)
end
local function yEo()
local PR7=hFM("ScreenGui")
return PR7 and PR7:FindFirstChild("Menu")
end
local zhh={barFired=false,barCur=nil,barAt=nil,
circFired=false,circLast=nil,circV=0,tapAt=0,
fishLastY=nil,fishV=0,jumpAt=0,result=""}
Dcx="HUD"
pcall(function()
local AhO=require(qdP.SharedUtils.HudPort)
if type(AhO.get)~="function"then return end
local function Nwh(nEt)
local yS9,Uiy=pcall(AhO.get,nEt)
if yS9 then return Uiy end
return nil
end
zhh.hud,zhh.stopHud=Nwh("Skillchecks"),Nwh("StopGenerator")
end)
if not FOP then return end
local function n6K(TDU,M7p)
if type(TDU)~="table"or type(TDU.get)~="function"then return nil end
local zpM,d2U=pcall(TDU.get,TDU,M7p)
if zpM then return d2U end
return nil
end
local function BAY()
local LLN=n6K(zhh.hud,"horizontal")
return type(LLN)=="table"and LLN.sweepAt and LLN or nil
end


local m8d
do
local GCx=Iz3()
m8d=function(waG,YEK)
local L3Z=GCx[waG]
local qjq=L3Z and L3Z[YEK]
if qjq and qjq.Parent and qjq:IsDescendantOf(waG)then return qjq end
qjq=waG:FindFirstChild(YEK,true)
if qjq then
L3Z=L3Z or{}
L3Z[YEK]=qjq
GCx[waG]=L3Z
end
return qjq
end
end
function zhh.visible(LzK)
if not LzK then return false end
local Vtr=LzK
while Vtr do
if Vtr:IsA("GuiObject")and not Vtr.Visible then return false end
if Vtr:IsA("LayerCollector")then return Vtr.Enabled end
Vtr=Vtr.Parent
end
return false
end
local function glz()
local tlO=hFM("CircleSkillCheckGui")
local ZgK=tlO and m8d(tlO,"SkillCheckFrame")
local ejc=ZgK and ZgK.Visible and ZgK:FindFirstChild("Container")
if not ejc then return nil end
local A2g,XMC,x3Y=ejc:FindFirstChild("ShrinkingCircle"),ejc:FindFirstChild("YellowCircle"),ejc:FindFirstChild("CenterHole")
if A2g and XMC and x3Y and zhh.visible(A2g)then return A2g,XMC,x3Y,ejc:FindFirstChild("GreyCircle")end
end
local function hNS()
local FIH=hFM("TreadmillTapSkillCheckGui")
local Wkq=FIH and m8d(FIH,"TapSkillCheckFrame")
return zhh.visible(Wkq)and Wkq or nil
end
local JFT
do
local UY9,nXv
JFT=function()
local it7=yjf:FindFirstChildOfClass("PlayerGui")
if nXv and nXv.Parent and UY9.Parent==it7 and UY9:GetAttribute("BarnabyArcadeSession")~=nil
and nXv:IsDescendantOf(UY9)and zhh.visible(nXv)then
return nXv
end
UY9,nXv=nil,nil



for zAL,HPr in ipairs(it7 and it7:GetChildren()or{})do
if HPr:GetAttribute("BarnabyArcadeSession")~=nil and(not HPr:IsA("LayerCollector")or HPr.Enabled)then
for YmL,wSG in ipairs(HPr:GetDescendants())do
if wSG:IsA("WorldModel")and zhh.visible(wSG)then
for bqN,yGE in ipairs(wSG:GetChildren())do
if yGE:IsA("BasePart")and math.abs(yGE.Position.X+13.5)<2 and yGE.Size.Magnitude<2 then
UY9,nXv=HPr,wSG
return wSG
end
end
end
end
end
end
end
end


local function NA4()
local Ndu=hFM("StealthLockGui")
if not Ndu then return nil end
local DBF,ol2=m8d(Ndu,"Key"),m8d(Ndu,"Pointer")
local Fb9=DBF and m8d(DBF,"Tooth")
if DBF and ol2 and Fb9 and zhh.visible(ol2)and zhh.visible(Fb9)then return Fb9,ol2 end
end
local function YHy()
return BAY()~=nil or glz()~=nil or hNS()~=nil or NA4()~=nil
end

local function jGX(Z0W)
local IrR=BAY()
if IrR~=zhh.barCur then zhh.barCur,zhh.barFired,zhh.barAt=IrR,false,nil end
if not IrR or zhh.barFired then return end
if not zhh.barAt then
local j5X,Bv3=tonumber(IrR.requiredStart),tonumber(IrR.requiredSize)
local ENX,kr8=tonumber(IrR.goldStart),tonumber(IrR.goldSize)
local oVZ=(yV7.PlayMode=="AbsoluteGrind")and 100 or yV7.GoldRate
local ooJ
if ENX and kr8 and math.random(100)<=oVZ then
ooJ=ENX+kr8*(0.42+math.random()*0.16)
elseif j5X and Bv3 then

local ZUQ=0.08+math.random()*0.17
ooJ=j5X+Bv3*(math.random()<0.5 and ZUQ or 1-ZUQ)
end
if not ooJ then return end
zhh.barAt=IrR.sweepAt+ooJ*(tonumber(IrR.sweepDuration)or 2)
end


local qK1=math.clamp(Z0W,1/240,0.25)
if os.clock()+qK1>=zhh.barAt-qK1*0.5 then
zhh.barFired=true
We0()
end
end

local function tmI(z7X)
local V1L,Oi3,xOS,A7G=glz()
if not V1L then zhh.circFired,zhh.circLast,zhh.circGood=false,nil,nil return end
local Gzm=V1L.Size.X.Offset/2
local wAz,dqs=Oi3.Size.X.Offset/2,xOS.Size.X.Offset/2
if zhh.circLast and Gzm>zhh.circLast+15 then zhh.circFired,zhh.circGood=false,nil end
local dbX=(yV7.PlayMode=="AbsoluteGrind")and 100 or yV7.GoldRate
if zhh.circGood==nil then zhh.circGood=A7G~=nil and math.random(100)>dbX end
if zhh.circLast and Gzm<zhh.circLast and z7X>0 then zhh.circV=zhh.circV*0.5+((zhh.circLast-Gzm)/z7X)*0.5 end
zhh.circLast=Gzm
if zhh.circFired or Gzm<=0 then return end

local Fr8=(wAz+dqs-3)/2+0.5
if zhh.circGood and A7G then

local A7S=A7G.Size.X.Offset/2
if A7S>wAz+4 then Fr8=(wAz+A7S)/2 end
end
local rcR=math.clamp(z7X,1/240,0.25)

if Gzm-zhh.circV*rcR<=Fr8 or(Gzm<=wAz and Gzm-zhh.circV*rcR*2<dqs-3)then
zhh.circFired=true
We0()
end
end

local function CZs(Lsy)
local pUP,edZ=NA4()
if not pUP then zhh.lockX=nil return end
local CAb=pUP.AbsolutePosition.X+pUP.AbsoluteSize.X/2
local K2a=edZ.AbsolutePosition.X+edZ.AbsoluteSize.X/2
local MMG=os.clock()
if zhh.lockX and Lsy>0 then
local wkJ=(CAb-zhh.lockX)/Lsy

zhh.lockV=(zhh.lockV and(wkJ>0)==(zhh.lockV>0))and zhh.lockV*0.5+wkJ*0.5 or wkJ
end
zhh.lockX=CAb
local dt2=zhh.lockV
if not dt2 or math.abs(dt2)<20 or MMG-(zhh.lockAt or 0)<0.15 then return end
local x7g=K2a-CAb
local eAl=math.clamp(Lsy,1/240,0.25)

local nHB=x7g/dt2
if(nHB>=0 and nHB<=eAl*1.5)or math.abs(x7g)<=2 then
zhh.lockAt=MMG
We0()
end
end

local function v4q()
if not hNS()then return false end
if os.clock()-zhh.tapAt>0.07+math.random()*0.03 then
zhh.tapAt=os.clock()
We0()
end
return true
end



local function GID()
local sVf=NKt()
if sVf and(sVf:GetAttribute("TreadmillMode")or sVf:GetAttribute("TreadmillForceMovement"))then return true end
local YO4=sVf and sVf:FindFirstChild("Decoding")
local C20=YO4 and YO4.Value
local MBb=typeof(C20)=="Instance"and C20:GetAttribute("MinigameType")
return type(MBb)=="string"and MBb:lower():find("treadmill")~=nil
end










local Ykv,zFj=-13.5,0.4
local function eAM(pGd,D6v,PZl,JBU,W8Z,IZH,b8F)

local wQS=math.clamp(b8F or 1/60,1/120,1/20)
local N7b,L6E,YYI=0,IZH and 1 or-1,IZH and 0 or-9
local vw0=3600/(2*PZl)
while N7b<0.75 do
N7b+=wQS
if L6E==0 then D6v=math.max(math.max(D6v,0)+48,60)L6E=-1
elseif L6E>0 then L6E-=1 end
D6v=math.max(-120,D6v-PZl*wQS)
pGd+=D6v*wQS
if pGd>14.6 or pGd<-14.6 then return N7b end
local Ta8=W8Z*N7b
local sXv,Hch,taz
for jAO,mfd in ipairs(JBU)do
local VvQ=mfd[1]-Ta8
if math.abs(VvQ-Ykv)<mfd[4]/2+zFj and(pGd-zFj<mfd[2]or pGd+zFj>mfd[3])then return N7b end
if VvQ+mfd[4]/2>Ykv-zFj and(not sXv or VvQ<sXv)then sXv,Hch,taz=VvQ,mfd[2],mfd[3]end
end
local cBR=Hch and math.max(taz-0.4-vw0,Hch+0.6)or-6
if L6E<0 and N7b-YYI>0.1 and D6v<=2 and pGd<=cBR then L6E,YYI=1,N7b end
end
return 99
end
local function aIf(E1X)
local FlV=JFT()
if not FlV then zhh.fishLastY=nil return false end
local jyx,mpE=nil,{}
for VbL,WvK in ipairs(FlV:GetChildren())do
if WvK:IsA("Model")and WvK.Name=="ObstacleSet"then
local kkS={}
for AIp,iUB in ipairs(WvK:GetChildren())do
if iUB:IsA("BasePart")and iUB.CanQuery then kkS[#kkS+1]=iUB end
end
if#kkS>=2 then
table.sort(kkS,function(zIG,x1j)return zIG.Position.Y>x1j.Position.Y end)
local Taa,Pj3=kkS[1],kkS[#kkS]
mpE[#mpE+1]={Taa.Position.X,Pj3.Position.Y+Pj3.Size.Y/2,Taa.Position.Y-Taa.Size.Y/2,Taa.Size.X,WvK}
end
elseif WvK:IsA("BasePart")and math.abs(WvK.Position.X-Ykv)<2 and WvK.Size.Magnitude<2 then
jyx=WvK
end
end
if not jyx then return true end
local rjJ,fMO=jyx.Position.Y,os.clock()
if zhh.fishLastY and E1X>0 then
local dZL=(rjJ-zhh.fishLastY)/E1X

if fMO-zhh.jumpAt>0.2 and zhh.fishPrevV and E1X<0.1 then
local Ckm=(zhh.fishPrevV-dZL)/E1X
if Ckm>40 and Ckm<500 then zhh.fishA=(zhh.fishA or 225)*0.8+Ckm*0.2 end
end
zhh.fishPrevV,zhh.fishV=dZL,dZL
end
zhh.fishLastY=rjJ

zhh.obsX=zhh.obsX or Iz3()
for ndD,yBH in ipairs(mpE)do
local EtT=zhh.obsX[yBH[5]]
if EtT and E1X>0 and EtT>yBH[1]then
local LoV=(EtT-yBH[1])/E1X
if LoV>3 and LoV<60 then zhh.obsSpeed=(zhh.obsSpeed or 13)*0.8+LoV*0.2 end
end
zhh.obsX[yBH[5]]=yBH[1]
end

local Ttf={}
for RPM,VTq in ipairs(mpE)do
if VTq[1]+VTq[4]/2>Ykv-3 then Ttf[#Ttf+1]=VTq end
end
table.sort(Ttf,function(REN,HdG)return REN[1]<HdG[1]end)
while#Ttf>4 do table.remove(Ttf)end
if fMO-zhh.jumpAt<0.07 then return true end
local ZCE,el7,dUL=zhh.fishA or 225,zhh.fishV or 0,zhh.obsSpeed or 13
local JXZ=eAM(rjJ,el7,ZCE,Ttf,dUL,false,E1X)
if JXZ<99 and eAM(rjJ,el7,ZCE,Ttf,dUL,true,E1X)>JXZ then
zhh.jumpAt=fMO
We0()
end
return true
end

do
local PCV=os.clock()
p94(rsq.RenderStepped:Connect(function()
local LAC=os.clock()
local CW5=LAC-PCV
PCV=LAC
if not FOP or game:GetService("UserInputService"):GetFocusedTextBox()then return end
if yV7.AutoSkillCheck then
pcall(jGX,CW5)
pcall(tmI,CW5)
pcall(CZs,CW5)
end
if yV7.AutoTreadmill then
pcall(v4q)
if GID()then K77("treadmill",0.3)end
end
if yV7.AutoBarnaby then pcall(aIf,CW5)end
end))
end


local function bhS()
Dcx="planner"

local function vS5()
local xfr=fxn()
local gzO=xfr and xfr:FindFirstChild("Generators")
return gzO and gzO:GetChildren()or{}
end
local function Xnz(ul7,id8)
local QCt=ul7:FindFirstChild("Stats")
local ECt=QCt and QCt:FindFirstChild(id8)
if not ECt then return nil end
if id8=="Completed"then
if ECt:IsA("BoolValue")then return ECt.Value end
return nil
end
if id8=="ActivePlayer"then return ECt:IsA("ObjectValue")and ECt.Value or nil end
if ECt:IsA("NumberValue")or ECt:IsA("IntValue")then
local iN4=ECt.Value
if type(iN4)=="number"and math.abs(iN4)<math.huge then return iN4 end
end
return nil
end
local function Nyf(OqT)
local Zt9=OqT:FindFirstChild("Prompt")
return Zt9 and Zt9:IsA("BasePart")and Zt9 or nil
end
xPk.genPrompt=Nyf

local function ASl(CRb)
local Nm9=bHy()
local M97,mU7,ppm
for OQY,Gao in ipairs(CRb:GetChildren())do
if Gao:IsA("BasePart")and Gao.Name:match("^Prompt%d*$")then
local Aat=Gao:FindFirstChildWhichIsA("ProximityPrompt",true)
if Aat and Aat.Enabled then
local cWr=Nm9 and B7o(Gao.Position,Nm9.Position)or 0
if not ppm or cWr<ppm then M97,mU7,ppm=Gao,Aat,cWr end
end
end
end
return M97,mU7
end
local function r9x(wyu)
local EIn=wyu and wyu:FindFirstChild("Stats")
local function eTh(aeM)
local RIA=EIn and EIn:FindFirstChild(aeM)
return RIA and RIA.Value or 0
end
local Zme=eTh("DecodeSpeedModifier")
return eTh("DecodeSpeed")*(Zme>0 and Zme or 1)+eTh("SkillCheckValue")*0.1
end
local function vOH(CXP)
for ySA,hcZ in ipairs(vS5())do
if Xnz(hcZ,"ActivePlayer")==CXP and not Xnz(hcZ,"Completed")then return hcZ end
end
end

local function PBf(OUO)
if not yV7.Yield then return false end
local Wdn=Nyf(OUO)
if not Wdn then return false end
local SoE=tostring(OUO:GetAttribute("MinigameType")or""):lower():find("treadmill",1,true)
local function rVt(FPA)
if not SoE then return r9x(FPA)end
local LCo=FPA and FPA:FindFirstChild("Stats")
local uhy=LCo and LCo:FindFirstChild("RunSpeed")
local d3y=LCo and LCo:FindFirstChild("RunSpeedModifier")
return uhy and uhy.Value*(d3y and d3y.Value or 1)or 0
end
local esk=rVt(NKt())
for qeD,Zpi in ipairs(tnG())do
local hX8=iz3:GetPlayerFromCharacter(Zpi)
local BJE=Zpi:FindFirstChildOfClass("Humanoid")
if hX8 and hX8~=yjf and BJE and BJE.Health>0 and rVt(Zpi)>esk
and B7o(Zpi:GetPivot().Position,Wdn.Position)<yV7.YieldRange then
local U1T=vOH(Zpi)
if not U1T or U1T==OUO then return true end
end
end
return false
end
local function R6N(aJn)
local tJV=Xnz(aJn,"ActivePlayer")

if tJV~=nil and tJV~=NKt()and not aJn:FindFirstChild("Prompt2")then return true end
return PBf(aJn)
end
local function Mhj(j5Z)
local oG7=NKt()
if not oG7 or not j5Z then return false end
local PD9=oG7:FindFirstChild("Decoding")
return(PD9 and PD9.Value==j5Z)or Xnz(j5Z,"ActivePlayer")==oG7
end


PGn=function()
if not EsD()then return true end



local lfD=os.clock()+6
local DJw=rdO.generation
while FOP and yV7.Autoplay and DJw==rdO.generation and EsD()and os.clock()<lfD do
local LVQ=os.clock()+1.5
while YHy()and os.clock()<LVQ do task.wait(0.03)end
if not FOP or not yV7.Autoplay or DJw~=rdO.generation or not EsD()then break end
local rGJ=yEo()
local NfV=rGJ and rGJ:FindFirstChild("StopGenerator")


local MPA=n6K(zhh.stopHud,"shown")
if NfV and NfV.Visible then bjC(NfV)
elseif MPA~=false then wwM(pCN.GeneratorStop,0.06)end
task.wait(0.3)
end
return not EsD()
end

local Ven=Iz3()


local function RYK(iWh)
local jr7,JyU=0,nil
if xPk.handNear(iWh,1)then jr7=600 end

for cJM,X7V in ipairs(vS5())do
local HiY=tonumber(X7V:GetAttribute("DessaAlarmAt"))
local WsV=X7V:FindFirstChild("Prompt")
if HiY and WsV and workspace:GetServerTimeNow()-HiY<20 and B7o(WsV.Position,iWh)<20 then jr7=math.max(jr7,650)end
end
for Ds5,shO in ipairs(bGS().list)do
local hXT=shO.p
local mJy=B7o(shO.pos,iWh)
if hXT.zone and mJy<hXT.zone+12 then return 900,shO end
if hXT.kind=="camper"and mJy<30 then return 700,shO end
if not R0I(shO.m,hXT)then
local mWS=yV7.GenAvoidRange*(yV7.PlayMode=="Survivalist"and 1.25 or 1)
local ucm=mJy
if xPk.thinkDepth()>=2 then
local ZqZ=xPk.predictPos(shO,xPk.thinkHorizon())
ucm=math.min(mJy,B7o(ZqZ,iWh))
end
if hXT.lethal and ucm<(shO.busy and 20 or math.max(mWS,50))then return 900,shO end
local iwX=mWS*(hXT.vision/60)
local PtO=ucm<iwX and(iwX-ucm)/iwX*400 or 0
if shO.busy then PtO*=0.15 end
if(shO.chasing or shO.sees)and not shO.busy and ucm<iwX+15 then PtO=math.max(PtO,300)end
if PtO>jr7 then jr7,JyU=PtO,shO end
end
end
return jr7,JyU
end

local Wnq=Iz3()
local function aI4(fa5,pQ9)
local BOD=Wnq[fa5]
if BOD and os.clock()-BOD.at<4 then return BOD.len end
local aZq=bHy()
local Qu7=aZq and B7o(pQ9,aZq.Position)or math.huge


local S2S
if aZq and xPk.thinkDepth()>=2 and UlV and UlV.room==fxn()then
local K7U=xPk.noPfs
xPk.noPfs=true
S2S=Yex(pQ9)
xPk.noPfs=K7U
end
if S2S then
Qu7=0
local FdF=aZq.Position
for Zyx,Nv5 in ipairs(S2S)do Qu7+=B7o(FdF,Nv5.Position)FdF=Nv5.Position end
Qu7+=B7o(FdF,pQ9)
else
Qu7*=1.35
end
Wnq[fa5]={at=os.clock(),len=Qu7}
return Qu7
end



local function uhn(UTM)
local bO2,gNF=Xnz(UTM,"CurrentAmount"),Xnz(UTM,"RequiredAmount")
return(bO2 and gNF and gNF>0)and bO2/gNF or 0
end
local function yey()
local jkS=workspace:FindFirstChild("Elevators")
local VKA=jkS and jkS:FindFirstChild("Elevator")
local cNr=VKA and VKA:FindFirstChild("Base")
if not cNr then return nil end
local gHB,qY4=nil,100
for UUi,qYp in ipairs(vS5())do
local Eno=Nyf(qYp)
if Eno and Xnz(qYp,"Completed")==false then
local CpP=B7o(Eno.Position,cNr.Position)
if CpP<qY4 then gHB,qY4=qYp,CpP end
end
end
return gHB
end
local function p4h()
return(r7d("RequiredGenerators")or 0)-(r7d("GeneratorsCompleted")or 0)
end
local function cCi(CR2)
local wmE,jnH={},os.clock()
for RZS,NDx in ipairs(vS5())do
if Xnz(NDx,"Completed")==false and select(2,ASl(NDx))~=nil and(CR2 or jnH>(Ven[NDx]or 0))and not R6N(NDx)then
wmE[#wmE+1]=NDx
end
end
return wmE
end
xPk.openGenerators=cCi

function xPk.machineStyle()
local uoO=xPk.toonStyle()
local Gis=math.max(1,FXT.runSpeed())
local yIL=math.clamp((tonumber(PZP("CurrentStamina"))or 100)/150,0,1)
local nrd=r9x(NKt())
local Eeu=math.clamp(24/Gis,0.65,1.65)
local w45=workspace:FindFirstChild("Elevators")
local y5Y=w45 and w45:FindFirstChild("Elevator")
local H5Q=y5Y and y5Y:FindFirstChild("Base")
local pi7=H5Q and H5Q.Position
local ZUD=uoO.wide or(uoO.blackout and r7d("BlackOut"))or(uoO.lowHeart and BKA()and BKA().Health<=2)
local Uib=aBV()
local NtU=#Uib
local yCw=Auf(NKt())*(uoO.quiet and 1.35 or 1)
return function(GlE,yHG,hWz,RPB,RxE,aYf)
local rVW={route=hWz*Eeu,threat=RPB*yCw,crowd=aYf<25 and 600 or 0}
local GaN=uoO.fresh or 0
if uoO.groupWork and NtU==0 then GaN*=0.45 end
rVW.progress=(GaN-60)*RxE-(uoO.untouched and RxE==0 and 32 or 0)
if pi7 then
local j0d=math.min(B7o(pi7,yHG),180)
rVW.home=j0d*(uoO.home or 0)
if ZUD and NtU>0 and yIL>0.4 then rVW.range=-j0d*0.22 end
end
if uoO.reach then
for gYR,htd in ipairs(Uib)do
if B7o(yHG,htd.pos)<=uoO.reach then rVW.support=-26;break end
end
end
local GQg=tostring(GlE:GetAttribute("MinigameType")or""):lower()
if GQg:find("treadmill",1,true)then
rVW.fit=math.clamp((nrd-1)*32+(24-Gis)*3+(0.5-yIL)*35,-55,55)
-(uoO.runner and 24 or 0)
else
rVW.fit=-math.clamp(nrd-1,-1,1)*24*(1-RxE)
end
local w9N=0
for crJ,bSk in pairs(rVW)do w9N+=bSk end
return w9N,rVW
end,uoO
end

function xPk.machineReason(hYD,hWS)
if not hWS then return"Only available machine"end
local Khm,VOj="Equally ranked machines",0
for nz9,q8E in ipairs({
{"route","Shorter route"},{"threat","Less Twisted exposure"},{"crowd","Less crowded"},
{"progress",hYD.progress<0 and"Progress advantage"or"Fresh machine bonus"},
{"home","Closer to elevator"},{"range","Covers more of the floor"},
{"support","In support range"},{"fit","Better fit for Toon stats"},
{"reserve","Saving elevator machine"},
})do
local dMo=(hWS[q8E[1]]or 0)-(hYD[q8E[1]]or 0)
if dMo>VOj then Khm,VOj=q8E[2],dMo end
end
return Khm
end
local function gKB()
local ywT=bHy()
if not ywT then return nil end
local ePP,Oal,fx1,rab=nil,math.huge,0,nil


local mpS=cCi()
if#mpS==0 then mpS=cCi(true)end
local fyI=xPk.soloReady()
local diX=yV7.PlayMode=="Survivalist"and 180 or 300
local uI8=not fyI and yey()or nil
local lvA,HJG=xPk.machineStyle()
local pUo,y2u,RhD=nil,nil,math.huge
for R5e,l5Q in ipairs(mpS)do
local Hkw=Nyf(l5Q)
if not Hkw then continue end
local tWV=Hkw.Position
local xyp,N2P=RYK(tWV)
local fcH,dKc=Xnz(l5Q,"CurrentAmount"),Xnz(l5Q,"RequiredAmount")
local rLo=(fcH and dKc and dKc>0)and fcH/dKc or 0
local OBg,S6X=lvA(l5Q,tWV,aI4(l5Q,tWV),xyp,rLo,hiU(tWV))
if uI8 and l5Q==uI8 and p4h()>1 and xPk.finishElev~=l5Q then
S6X.reserve=HJG.prime and 0 or 400
OBg=rLo>=0.5 and math.huge or OBg+S6X.reserve
end
if xyp>=diX then OBg+=10000;S6X.threat+=10000 end
if OBg<Oal then
RhD,y2u=Oal,pUo
ePP,Oal,fx1,rab,pUo=l5Q,OBg,xyp,N2P,S6X
elseif OBg<RhD then
RhD,y2u=OBg,S6X
end
end


if not ePP and uI8 and table.find(mpS,uI8)then
local YXk=false
for dXE,JeG in ipairs(vS5())do
local wC0=Xnz(JeG,"ActivePlayer")
if JeG~=uI8 and Xnz(JeG,"Completed")==false and wC0~=nil and wC0~=NKt()then YXk=true break end
end
if YXk or xPk.primedMachine~=uI8 then xPk.primedSince=nil end
xPk.primedMachine=uI8
if not YXk then xPk.primedSince=xPk.primedSince or os.clock()end
if xPk.primedSince and os.clock()-xPk.primedSince>6 then
xPk.finishElev=uI8
local eXm,gKN=RYK(Nyf(uI8).Position)
return uI8,eXm,gKN,"Team needs the primed machine"
end
else
xPk.primedSince,xPk.primedMachine=nil,nil
end
return ePP,fx1,rab,ePP and(RhD==Oal and"Equally ranked machines"or xPk.machineReason(pUo,y2u))
end


local function uh5(LwE)
local FTE,HBY=UlV,bHy()
if not(FTE and HBY and FTE.room==fxn())then FTE=oe6()end
if not(FTE and HBY)then return nil end
local gcS=ryy(FTE)
if not gcS then return nil end
local zFi,B5D
for e12=1,120 do
local j0b,Ay0=math.random(0,FTE.w-1),math.random(0,FTE.h-1)
local ULM=Ay0*FTE.w+j0b
if gcS[ULM]then
local Uj3=WQ4(FTE,ULM)
local iZf=B7o(Uj3,LwE)
if iZf>28 and iZf<55 then
local UNN=CjQ(Uj3,HBY,bGS().chaser)
if UNN>-math.huge and(not B5D or UNN>B5D)then zFi,B5D=Uj3,UNN end
end
end
end
return zFi
end
local function G6E(qCu,wbb)
local NtR=Nyf(qCu)
if not NtR or not NtR:IsA("BasePart")then return end
local Wtx=yV7.PlayMode=="Survivalist"and 180 or 300

for x13,Iq0 in ipairs(cCi())do
if Iq0~=qCu then
local gvE=Nyf(Iq0)
if gvE and RYK(gvE.Position)<Wtx then
Ven[qCu]=os.clock()+6
return
end
end
end
local uhE=NtR.Position
bh8="Waiting for "..(wbb and wbb.p.name or"Twisted").." to move off"
if not xPk.soloReady()then
local icF=uh5(uhE)
local Q07=bHy()
if icF and Q07 and B7o(icF,Q07.Position)>6 then peZ(icF,4,iT8)end
end
local CWU=os.clock()+3
while FOP and yV7.Autoplay and os.clock()<CWU do
if iT8()or Xnz(qCu,"Completed")~=false then return end
if RYK(uhE)<Wtx then return end
for BFM,Gwn in ipairs(cCi())do
if Gwn~=qCu then
local uNi=Nyf(Gwn)
if uNi and RYK(uNi.Position)<Wtx then
Ven[qCu]=os.clock()+6
return
end
end
end
task.wait(0.2)
end
Ven[qCu]=os.clock()+8
end



function rdO.cancelTrip()
local NCN=rdO.travelTween
rdO.travelTween=nil
if NCN then pcall(function()NCN:Cancel()end)end
if rdO.tweenNoclip and not rdO.hidingInProp then
rdO.tweenNoclip=false
rdO.tweenNoclipUntil=os.clock()+1.5
end
if rdO.releaseNoclip then rdO.releaseNoclip()end
end



do
local Ruu,p0S,Qtr,IbR,GTT={},nil,nil,nil,nil
local cyg=OverlapParams.new()
cyg.FilterType=Enum.RaycastFilterType.Include
cyg.RespectCanCollide=true
local RI7={ForceZone=1,MonsterBlocker=1,SpawnZones=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local function BJH(COf)
for DHf,ax5 in pairs(Ruu[COf])do ax5:Destroy()end
Ruu[COf]=nil
end
function rdO.clearWalls()
for lIu in pairs(Ruu)do BJH(lIu)end
p0S,Qtr,IbR,GTT=nil,nil,nil,nil
end
local mFs=RaycastParams.new()
mFs.FilterType=Enum.RaycastFilterType.Include
mFs.RespectCanCollide=true
local function yDi(vUv,MjI,SIQ,NaK)
if vUv==NaK or not vUv.Anchored or not vUv.CanCollide or RI7[vUv.Name]then return false end
if vUv:IsA("WedgePart")or vUv:IsA("CornerWedgePart")or vUv:IsA("Terrain")then return false end

if math.max(vUv.Size.X,vUv.Size.Z)>=40 and vUv.Size.Y<=10 then return false end
local lfT,PVt=vUv.CFrame,vUv.Size*0.5
local PwZ=math.abs(lfT.RightVector.Y)*PVt.X+math.abs(lfT.UpVector.Y)*PVt.Y+math.abs(lfT.LookVector.Y)*PVt.Z
local O6L=vUv.Position.Y+PwZ
local XqQ=vUv.Position.Y-PwZ

if O6L<=SIQ+1.0 or(math.max(vUv.Size.X,vUv.Size.Z)>=14 and O6L<=MjI.Y+0.5)then return false end

if(O6L-XqQ)<=1.6 and O6L<=SIQ+1.8 then return false end

if math.abs(lfT.UpVector.Y)>=0.45 and PVt.Y<=2.5 then
local kvB=lfT:PointToObjectSpace(Vector3.new(MjI.X,SIQ,MjI.Z))
if math.abs(kvB.X)<=PVt.X+2 and math.abs(kvB.Z)<=PVt.Z+2 and kvB.Y>=PVt.Y-1.2 then
return false
end
end

if XqQ>=MjI.Y+3.2 then return false end
return true
end
local function zZ6()
local Q49,B2K,lpk,dRD=NKt(),fxn(),bHy(),BKA()
local Nw1=rdO.tweenNoclip or rdO.hidingInProp or(rdO.tweenNoclipUntil and os.clock()<rdO.tweenNoclipUntil)
if not(FOP and(yV7.ManualNoclip or Nw1)and Q49 and B2K and lpk and dRD
and Q49.Parent==b7i()and r7d("FloorActive")and dRD.Health>0)
or rdO.noclip or lpk.Anchored or dRD.Sit or(PZP("InElevator")and not Nw1)then
if p0S then rdO.clearWalls()end
return
end
local hqO=workspace:FindFirstChild("Borders")
local Cvf=workspace:FindFirstChild("Elevators")
if Q49~=p0S or B2K~=Qtr or hqO~=IbR or Cvf~=GTT then
if Q49~=p0S or B2K~=Qtr then rdO.clearWalls()end
p0S,Qtr,IbR,GTT=Q49,B2K,hqO,Cvf
local An1={B2K}
if hqO then An1[#An1+1]=hqO end
if Cvf then An1[#An1+1]=Cvf end
cyg.FilterDescendantsInstances=An1
mFs.FilterDescendantsInstances=An1
end
local Lay=B2K:FindFirstChild("Monsters")
local kNP=lpk.Position.Y-(lpk.Size.Y*0.5+math.max(0,dRD.HipHeight))
local SEO=workspace:Raycast(lpk.Position,Vector3.new(0,-(lpk.Size.Y*0.5+math.max(0,dRD.HipHeight)+1.5),0),mFs)
local Zkj=SEO and SEO.Instance or nil
local aDH=Nw1 and Vector3.new(20,8,20)or Vector3.new(16,7,16)
local f0x,VqM={},nil
for gcP,z3B in ipairs(workspace:GetPartBoundsInBox(lpk.CFrame,aDH,cyg))do
if not yDi(z3B,lpk.Position,kNP,Zkj)or(Lay and z3B:IsDescendantOf(Lay))then continue end
f0x[z3B]=true
local rf8=Ruu[z3B]or{}
Ruu[z3B]=rf8
VqM=VqM or Q49:GetDescendants()
for FVN,IJs in ipairs(VqM)do
if IJs:IsA("BasePart")and not rf8[IJs]then
local SWT=Instance.new("NoCollisionConstraint")
SWT.Part0,SWT.Part1=IJs,z3B
SWT.Parent=IJs
rf8[IJs]=SWT
end
end
for lCy,djt in pairs(rf8)do
if not lCy:IsDescendantOf(Q49)then djt:Destroy();rf8[lCy]=nil end
end
end
for P2F in pairs(Ruu)do if not f0x[P2F]then BJH(P2F)end end
end
rdO.refreshWalls=function()
pcall(zZ6)
end
p94(rsq.Stepped:Connect(function()


local Ell=rdO.hidePart
if Ell then
local gKx=bHy()
local hGd=false
if gKx and Ell.Parent then
local L0B,YhT=Ell.CFrame:PointToObjectSpace(gKx.Position),Ell.Size*0.5
hGd=math.abs(L0B.X)<=YhT.X+1.5 and math.abs(L0B.Y)<=YhT.Y+3 and math.abs(L0B.Z)<=YhT.Z+1.5
end
if hGd then
rdO.tweenNoclipUntil=os.clock()+0.5
elseif not rdO.hidingInProp then
rdO.hidePart=nil
end
end
local QhV=rdO.tweenNoclip or rdO.hidingInProp or(rdO.tweenNoclipUntil and os.clock()<rdO.tweenNoclipUntil)
if not(yV7.ManualNoclip or QhV)then
if p0S then rdO.clearWalls()end
return
end
local QsD,uN2=pcall(zZ6)
if not QsD then
rdO.clearWalls()
rdO.tweenNoclip,rdO.hidingInProp,rdO.tweenNoclipUntil=false,false,nil
yV7.ManualNoclip=false
rdO.fault("Manual noclip",uN2)
end
end))
end



function rdO.endNoclip()
local y5e=rdO.noclip
if not y5e then return end
rdO.noclip=nil
y5e.connection:Disconnect()
for ozl in pairs(y5e.parts)do
if ozl.Parent then ozl.CanCollide=true end
end
end
function rdO.startNoclip(upx,kit)
if rdO.noclip then rdO.noclip.releaseAt=nil return end
local h3k={parts={},inside=kit}
rdO.noclip=h3k
local function dIJ()
for xgJ,NJA in ipairs(upx:GetDescendants())do
if NJA:IsA("BasePart")and NJA.CanCollide then h3k.parts[NJA]=true NJA.CanCollide=false end
end
end
h3k.connection=rsq.Stepped:Connect(function()
if h3k.releaseAt and(os.clock()>h3k.releaseAt or not h3k.inside())then rdO.endNoclip()return end
dIJ()
end)
dIJ()
end


function rdO.releaseNoclip()
local PBB=rdO.noclip
if not PBB then return end
if not FOP or not yV7.Noclip then rdO.endNoclip()return end
PBB.releaseAt=PBB.releaseAt or os.clock()+3
end

function xPk.soloReady()
if not(FOP and yV7.Autoplay and yV7.SoloAuto)then return false,"Solo Auto off"end
local MFl=iz3:GetPlayers()
if#MFl~=1 or MFl[1]~=yjf then return false,"Multiplayer"end
local v4J,jmw=b7i(),NKt()
if not v4J or not jmw or jmw.Parent~=v4J then return false,"Not on floor"end
local XYM=xPk.groundOnly
if XYM then
local oRX=r7d("Floor")
if XYM.room==fxn()and(not oRX or not XYM.number or oRX==XYM.number)then
return false,"Walking only"
end
xPk.groundOnly=nil
end


return true
end

do
local VuV=Vector3.new(0,1,0)
local ax8=18*0.85
local QjV=3

local function w6i(U5z,eLe)
local beo=U5z.Position.Y
local H4u=RaycastParams.new()
H4u.FilterType=Enum.RaycastFilterType.Exclude
H4u.FilterDescendantsInstances={U5z.Parent}
H4u.RespectCanCollide=true
local Puk=BKA()
local z43=Puk and(U5z.Size.Y*0.5+math.max(0,Puk.HipHeight))or 3

local NYl=math.max(beo,eLe.Y)+10
local Zyi=workspace:Raycast(Vector3.new(eLe.X,NYl,eLe.Z),-VuV*32,H4u)
if Zyi and Zyi.Normal.Y>=0.7 then
return Zyi.Position.Y+z43+0.1
end
if math.abs(eLe.Y-beo)<=1.2 then return beo end
return eLe.Y
end

local function K7h(Nvs,tJa,qpG,wkF)
local ACU=Nvs.Position
if wkF and qpG and(ACU-qpG).Magnitude<=wkF.MaxActivationDistance then
return nil,"Already in range"
end
local gsn=Vector3.new(tJa.X,w6i(Nvs,tJa),tJa.Z)
if wkF and qpG and(gsn-qpG).Magnitude>wkF.MaxActivationDistance then
local nsz=Wt7(qpG-gsn)
if nsz.Magnitude>0.1 then
local phV=math.min(nsz.Magnitude,math.max(0,(gsn-qpG).Magnitude-wkF.MaxActivationDistance+1.5))
gsn=gsn+nsz.Unit*phV
end
end
if(ACU-gsn).Magnitude<=1 then return nil,"Already in range"end
if xPk.handBlocked(ACU,gsn,2)or JaU(gsn)then return nil,"Hazard on path"end

local w4d=gsn-ACU
local vY8=w4d.X*w4d.X+w4d.Z*w4d.Z
local oSg
for iqa,fHg in ipairs(bGS().list)do
if not fHg.recalled and not R0I(fHg.m,fHg.p)then
local jhj=vY8>0 and math.clamp(((fHg.pos.X-ACU.X)*w4d.X+(fHg.pos.Z-ACU.Z)*w4d.Z)/vY8,0,1)or 0
local VOK=ACU+w4d*jhj
if math.abs(fHg.pos.Y-VOK.Y)<9 and B7o(fHg.pos,VOK)<15 then
oSg=fHg
break
end
end
end
if oSg then
local qIj=Wt7(w4d)
if qIj.Magnitude>1 then
local gmI=Vector3.new(-qIj.Unit.Z,0,qIj.Unit.X)
local RSe=(ACU.Y+gsn.Y)*0.5
local mY7,ORp=nil,-1
for hPp,RZn in ipairs({1,-1})do
for o9S,hiX in ipairs({22,32})do
local QLv=Vector3.new(oSg.pos.X,RSe,oSg.pos.Z)+gmI*(RZn*hiX)
if not xPk.handBlocked(ACU,QLv,2)and not xPk.handBlocked(QLv,gsn,2)and not JaU(QLv)and not xPk.inElevator(QLv,6)then
local BME=hWN(QLv)
if BME>16 and BME>ORp then
mY7,ORp=QLv,BME
end
end
end
end
if mY7 then
return{mY7,gsn},nil,function(O5n,ASY)return not xPk.handBlocked(O5n,ASY,2)end
end
end
return nil,"Twisted on path"
end
return{gsn},nil,function(ZA1,nXA)return not xPk.handBlocked(ZA1,nXA,2)end
end

local function iAd(LoH,UDA,lP5,m1s,tDl,WWt,geZ)
local Ixw=LoH.Position
local ClG=UDA.Health
MRC()
yjs(false)
bh8="Solo Auto · "..tDl
rdO.tweenNoclip=true
rdO.tweenNoclipUntil=nil
if rdO.refreshWalls then rdO.refreshWalls()end
local function k0S(Lf6,jwP,HuA)
local T5L,YLB=LoH.Position,m1s[jwP]
xPk.travelFailure=("%s · %s · leg %d/%d · horizontal %.1f, vertical %+.1f"):format(
tDl,Lf6,jwP,#m1s,B7o(T5L,YLB),T5L.Y-YLB.Y)
return HuA and"recover"or"stalled",Lf6
end
for aZe,udn in ipairs(m1s)do
if WWt()then return"stop"end
if not xPk.soloReady()then return"walk"end
if not geZ and(RYK(udn)>=300 or JaU(udn)or iT8())then return"stop"end
if xPk.handBlocked(LoH.Position,udn,2)then return k0S("Hand on path",aZe)end
local nVc=LoH.Position
local XNs=(udn-nVc).Magnitude
local yo6=B7o(nVc,udn)
local nan=math.abs(udn.Y-nVc.Y)
local pRn=nan>0.5
local j6D=math.max(0.05,yo6/ax8,nan>0.3 and(nan/QjV)or 0)
local pc6=math.min(Ixw.Y,nVc.Y,udn.Y)-4.0
local oIa=pRn and 0.25 or 0.4
local lpc=pRn and 1.1 or 0.7
if rdO.refreshWalls then rdO.refreshWalls()end
local vDl=QK7:Create(LoH,TweenInfo.new(j6D,Enum.EasingStyle.Linear),
{CFrame=CFrame.new(udn)*LoH.CFrame.Rotation})
rdO.travelTween=vDl
xPk.lastTweenAt=os.clock()
local C5P=xPk.lastTweenAt
local SNs=C5P+j6D+0.85
vDl:Play()
while true do
rsq.Heartbeat:Wait()
xPk.lastTweenAt=os.clock()
if rdO.travelTween~=vDl or WWt()then return"stop"end
if not xPk.soloReady()then return"walk"end

LoH.AssemblyLinearVelocity=Vector3.zero
local Bhs,Qbg=LoH.Position,vDl.PlaybackState
if Bhs.Y<pc6 then
return k0S("Height lost",aZe,true)
end
if not geZ and UDA.Health<ClG then return k0S("Hit during travel",aZe,true)end
if xPk.handBlocked(Bhs,udn,2)or(not geZ and iT8())then return"stop"end
local Fzx=(udn-Bhs).Magnitude
local Ba5=os.clock()
if Fzx<XNs-oIa then XNs,C5P=Fzx,Ba5 end
if Qbg==Enum.PlaybackState.Completed then
if Fzx>2.2 then return k0S("Missed waypoint",aZe)end
break
end
if Qbg==Enum.PlaybackState.Cancelled then return k0S("Tween cancelled",aZe)end
if Ba5>SNs then return k0S("Travel timeout",aZe)end
if Ba5-C5P>lpc then return k0S("No progress",aZe)end
end
rdO.travelTween=nil
end
return"done",nil
end

local function DXl(duq,pqb,GHp,DCo,EKy)
local Svx,ESV,Wyd=bHy(),BKA(),fxn()
if not Svx or not ESV or not Wyd or Svx.Anchored or ESV.Sit or ESV.WalkSpeed<=0 then return"walk","Movement locked"end
local function a1l()
return DCo()or fxn()~=Wyd or bHy()~=Svx or not r7d("FloorActive")
or Svx.Anchored or ESV.Sit or ESV.WalkSpeed<=0 or EsD()or CoJ()
or rdO.input:GetFocusedTextBox()or not pqb.Parent or not GHp.Enabled
end
if a1l()or iT8()then return"stop"end
local F6k=EJ9(pqb)
if not F6k then return"stop"end
if ESV.FloorMaterial==Enum.Material.Air then return"walk","Not grounded"end
local oot=Svx.Position
local Dvw,qzp=K7h(Svx,duq,F6k,GHp)
if a1l()or iT8()then return"stop"end
if not Dvw then return"walk",qzp end
if(oot-Svx.Position).Magnitude>1.2 then return"walk","Start moved"end
local HVN=Dvw[#Dvw]
local Z2K=ESV.Health
local ikX,F9e=iAd(Svx,ESV,Wyd,Dvw,EKy,a1l,false)
if ikX~="done"then return ikX,F9e end
task.wait(0.1)
if a1l()then return"stop"end
if Svx.Position.Y<math.min(oot.Y,HVN.Y)-4.0 then return"recover","Height lost"end
if ESV.Health<Z2K then return"recover","Hit during travel"end
if iT8()then return"stop"end
if(Svx.Position-HVN).Magnitude>3 then return"stalled","Position shifted"end
local Dzs=EJ9(pqb)
if not Dzs or(Svx.Position-Dzs).Magnitude>GHp.MaxActivationDistance then return"walk","Final approach"end
return"arrived"
end

function xPk.soloTrip(RRl,UYf,qHR,cBq,Dnr)
local cLv,qyu=xPk.soloReady()
if not cLv then return"walk",qyu end
if os.clock()<(xPk.retryTravelAt or 0)then return"walk","Tween cooldown"end
local Fzr,fWL,OhR=pcall(DXl,RRl,UYf,qHR,cBq,Dnr or"To machine")
rdO.cancelTrip()
if Fzr and fWL=="recover"then

xPk.retryTravelAt=os.clock()+2.5
MRC()
yjs(false)
Lq3.out=nil
return"stop",OhR
end
if not Fzr or fWL=="stalled"then
xPk.retryTravelAt=os.clock()+2.5
if not Fzr then rdO.fault("Solo Auto",fWL)end
return"walk",Fzr and OhR or"Tween error"
end
if fWL=="walk"and not OhR then
local LX5,wnj=xPk.soloReady()
OhR=wnj or"Mode changed"
end
return fWL,OhR
end


function xPk.soloTweenPoint(SmG,ATr,vtG,ocI,V5o)
local rGH,mth=xPk.soloReady()
if not rGH then return"walk",mth end
local kyF,D2y,SlJ=bHy(),BKA(),fxn()
if not kyF or not D2y or not SlJ or kyF.Anchored or D2y.Sit or D2y.WalkSpeed<=0 then return"walk","Movement locked"end


local WUt=V5o and SmG or Vector3.new(SmG.X,w6i(kyF,SmG),SmG.Z)
if(kyF.Position-WUt).Magnitude<=1.5 then return"arrived"end
local function akv()
return(ATr and ATr())or fxn()~=SlJ or bHy()~=kyF or not r7d("FloorActive")
or kyF.Anchored or D2y.Sit or D2y.WalkSpeed<=0 or CoJ()
end
if akv()then return"stop"end
local dpO,VQv,hAZ=pcall(iAd,kyF,D2y,SlJ,{WUt},vtG or"Tweening",akv,ocI==true)
rdO.cancelTrip()
if not dpO then
xPk.retryTravelAt=os.clock()+2.5
rdO.fault("Solo Auto",VQv)
return"walk","Tween error"
end
return VQv=="done"and"arrived"or VQv,hAZ
end



local function QA8(lDU,I6S,O3W)
local iGz=fxn()
if not iGz then return nil end
local soT=lDU.Position
local rLr=I6S and tQQ(I6S.m)or nil
local SVc=RaycastParams.new()
SVc.FilterType=Enum.RaycastFilterType.Exclude
SVc.FilterDescendantsInstances={lDU.Parent}
SVc.RespectCanCollide=true
local Rzo=iGz:FindFirstChild("Monsters")
local Skq={ForceZone=1,MonsterBlocker=1,SpawnZones=1,NoClip_Collider=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local o1M,Bq5=nil,-math.huge

local function oRF(aRd,iEH,EuP,lp9)
local fRg=B7o(soT,aRd)
if fRg<10 or fRg>60 then return end
if xPk.handNear(aRd,4)or xPk.handBlocked(soT,aRd,2)or JaU(aRd)or xPk.inElevator(aRd,10)then return end
local HjX=math.huge
for erW,amA in ipairs(O3W)do
if not amA.recalled and not R0I(amA.m,amA.p)then
HjX=math.min(HjX,B7o(aRd,amA.pos))
end
end
if HjX<(iEH and 14 or 22)then return end
if not iEH then
local q35=workspace:Raycast(aRd+Vector3.new(0,2,0),Vector3.new(0,-14,0),SVc)
if not q35 then return end
end
local Ewi=(rLr~=nil)and fyW(aRd+Vector3.new(0,1.5,0),rLr)
local WCq=fyW(soT+Vector3.new(0,1.5,0),aRd+Vector3.new(0,1.5,0))
if not iEH and not Ewi and not WCq and HjX<34 then return end
local zaD=math.min(HjX,65)*1.6
+(Ewi and 70 or 0)
+(WCq and 40 or 0)
+(EuP or 0)
-math.abs(fRg-34)*0.45
if zaD>Bq5 then
Bq5=zaD
o1M={pos=aRd,isProp=iEH,part=lp9}
end
end


for YWE,RU3 in ipairs(iGz:GetDescendants())do
if RU3:IsA("BasePart")and RU3.Anchored and RU3.CanCollide and not Skq[RU3.Name]
and not RU3:IsA("WedgePart")and not RU3:IsA("CornerWedgePart")
and not(Rzo and RU3:IsDescendantOf(Rzo))then
local ovv,Ei2,MF3=RU3.Size.X,RU3.Size.Y,RU3.Size.Z
local A1Z,t9R=math.min(ovv,MF3),math.max(ovv,MF3)
if A1Z>=6.5 and t9R<=28 and Ei2>=4 and Ei2<=24 then
local V4Q=RU3.Position.Y-Ei2*0.5
local uim=RU3.Position.Y+Ei2*0.5
if V4Q<=soT.Y+0.5 and uim>=soT.Y+2.2 then
local vQx=Vector3.new(RU3.Position.X,soT.Y,RU3.Position.Z)
oRF(vQx,true,55+math.min(A1Z,16)*3,RU3)
end
end
end
end


for voq,wff in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local HdH=iGz:FindFirstChild(wff)
for xQn,EJb in ipairs(HdH and HdH:GetChildren()or{})do
local PyC=EJ9(EJb)
if PyC then oRF(Vector3.new(PyC.X,soT.Y,PyC.Z),false,0)end
end
end

for tDb=0,15 do
local QSw=tDb*math.pi/8
local nBb,rKB=math.cos(QSw),math.sin(QSw)
for F8o,DWV in ipairs({26,42})do
oRF(Vector3.new(soT.X+nBb*DWV,soT.Y,soT.Z+rKB*DWV),false,0)
end
end
return o1M
end

function xPk.soloFlee()
local BJO,Wbz=bHy(),BKA()
if not(BJO and Wbz and Wbz.Health>0)then return false end
local ykD=bGS()
local wWW=ykD.chaser or V1b(ykD)
if not wWW then
for rzO,Wta in ipairs(ykD.list)do
if not Wta.recalled and not Wta.busy and not R0I(Wta.m,Wta.p)and(not wWW or Wta.d<wWW.d)then wWW=Wta end
end
end
if not wWW then return false end
local vOS=os.clock()
while FOP and yV7.Autoplay and xPk.soloReady()and os.clock()-vOS<12 do
BJO,Wbz=bHy(),BKA()
if not(BJO and Wbz and Wbz.Health>0)or not r7d("FloorActive")or(PZP("InElevator")and kAI())then break end
if CoJ()then task.wait(0.05)continue end
local so3=bGS()
local L7N=so3.chaser or V1b(so3)or wWW
if not so3.chaser and not so3.seen and so3.nearest>math.max(yV7.FleeRange,28)and not iT8()then break end
if kAI()and(not so3.chaser or so3.chaseD>20 or os.clock()-vOS>2.5)then break end
local iZM=QA8(BJO,L7N,so3.list)
if not iZM then return false end
local xea=iZM.isProp and"Hiding in object"or"Phasing through wall"
rdO.hidingInProp=iZM.isProp
rdO.hidePart=iZM.part or rdO.hidePart
local gpM=xPk.soloTweenPoint(iZM.pos,function()
return not FOP or not yV7.Autoplay or not r7d("FloorActive")or(PZP("InElevator")and kAI())
end,xea,true,true)
if gpM~="arrived"then
rdO.hidingInProp=false
task.wait(0.08)
continue
end

if iZM.isProp then
rdO.tweenNoclip=true
rdO.hidingInProp=true
bh8="Solo Auto · Safe in object"
else
bh8="Solo Auto · Lost Twisted"
end
local CnQ=os.clock()+3.5
local qva=0
while FOP and yV7.Autoplay and xPk.soloReady()and os.clock()<CnQ do
BJO=bHy()
if not BJO or not r7d("FloorActive")or(PZP("InElevator")and kAI())or CoJ()then break end
if kAI()then break end
local D54=bGS()
if D54.nearest<(iZM.isProp and 11 or 16)then break end
if not D54.chaser and not D54.seen and D54.nearest>22 then
qva+=0.1
if qva>=0.7 then
rdO.hidingInProp=false
rdO.tweenNoclip=false
rdO.tweenNoclipUntil=os.clock()+2.0
return true
end
else
qva=0
end
task.wait(0.1)
end
rdO.hidingInProp=false
rdO.tweenNoclip=false
rdO.tweenNoclipUntil=os.clock()+2.0
end
rdO.hidingInProp=false
rdO.tweenNoclip=false
rdO.tweenNoclipUntil=os.clock()+1.8
return true
end
end

function xPk.approachPrompt(c4U,wTb,rg2,tHJ,SbK,LpA,pMZ)
local Q3b,fib
local ocv=bh8
while FOP and yV7.Autoplay and not tHJ()do
local Uts
Q3b,Uts=xPk.soloTrip(c4U,wTb,rg2,tHJ,SbK)
if Q3b=="stop"or tHJ()then return false,"stop"end
if Q3b=="arrived"then
fib=true
break
end
bh8=(yV7.SoloAuto and Uts and Uts~="Multiplayer")and("Walk · "..Uts)or ocv
local KD5,RZ5=false,os.clock()
local FzE=bHy()
local l0b=FzE and FzE.Position
local i63=Uts=="Elevator exit"and 18 or 12
fib=peZ(c4U,LpA,function()
if tHJ()then return true end
local tAF=bHy()
if not(tAF and xPk.soloReady())then return false end
local AYB=os.clock()
if B7o(c4U,tAF.Position)>10 and AYB>=(xPk.retryTravelAt or 0)then

if AYB-math.max(xPk.lastTweenAt or 0,RZ5)>=2.5 then
KD5=true
elseif l0b and B7o(l0b,tAF.Position)>=i63 and(Uts=="Elevator exit"or Uts=="Twisted on path"or Uts=="Not grounded")then
KD5=true
end
end
return KD5
end,pMZ)
if not KD5 then break end
end
return fib,Q3b
end

local jwT=function()end
local function kmU(ZLT)
bh8="Walking to generator"
local Bpc,FAr=ASl(ZLT)
if not FAr then Ven[ZLT]=os.clock()+15 return end
local Biq=rdO.generation
local function a34()
return FOP and yV7.Autoplay and Biq==rdO.generation and ZLT.Parent and FAr.Parent and fc0()
end
local ghv=ZLT:FindFirstChild("TeleportPositions")
local wj3=Bpc.Name:match("^Prompt(%d*)$")or""
local zzG=ghv and ghv:FindFirstChild("TeleportPosition"..wj3)
local b9I=zzG and zzG:IsA("BasePart")and zzG.Position or Bpc.Position
local function Alj()
return not a34()or kAI()or Xnz(ZLT,"Completed")~=false
end
local function KqF()
if Alj()or xPk.departureSeconds()then return true end
return iT8()or R6N(ZLT)or xPk.gifts.pressing()
end
local nOx,Goe=xPk.approachPrompt(b9I,Bpc,FAr,KqF,"To machine",2.5,9)
if Goe=="stop"then return end
if Alj()then return end
if not nOx or R6N(ZLT)then
if not iT8()and not R6N(ZLT)and not xPk.gifts.pressing()then Ven[ZLT]=os.clock()+12 end
return
end

local PNB=Bpc.Position
if Goe~="arrived"then eJ6({{Position=PNB}})end
local Vvf=os.clock()+2.5
while a34()and os.clock()<Vvf and xPk.points and xPk.stuck<0.35 do
local L1Y=bHy()
if not L1Y or B7o(PNB,L1Y.Position)<=3 then break end
if Alj()or iT8()or R6N(ZLT)then MRC()return end
task.wait(0.03)
end
MRC()
for y7G=1,4 do
if Alj()or R6N(ZLT)then return end
if iT8()then return end
task.wait(0.12+math.random()*0.12)
local j5D=bHy()
if Alj()or not FAr.Enabled or not FAr:IsDescendantOf(ZLT)or not j5D
or(j5D.Position-Bpc.Position).Magnitude>FAr.MaxActivationDistance
or R6N(ZLT)or Xnz(ZLT,"Completed")or iT8()then
if not iT8()and not Alj()and not R6N(ZLT)then Ven[ZLT]=os.clock()+5 end
return
end
xPk.interacting=true
tBi(FAr.HoldDuration)
xPk.interacting=false
task.wait(0.45)
if not a34()then return end
if Mhj(ZLT)then break end
if iT8()then return end
end
if not Mhj(ZLT)then
Ven[ZLT]=os.clock()+8
RtK="Machine prompt didn't take"
return
end
bh8="Fixing generator"
local IYg=0
while FOP and yV7.Autoplay and ZLT.Parent and Xnz(ZLT,"Completed")==false and Mhj(ZLT)do
if os.clock()>=IYg then
IYg=os.clock()+0.1
pcall(jwT,ZLT)
local cCh=bGS()
local sg4=bHy()and bHy().Position or Vector3.zero
local UMm=(cCh.chaser and"chased by "..cCh.chaser.p.name)or(JaU(sg4)and"inside a zone")or nil
local nv7=UMm~=nil
if not nv7 then
local JFK=yV7.FleeRange+(yV7.PlayMode=="Survivalist"and 12 or 0)+(xPk.isIced()and 10 or 0)
for YHf,iVz in ipairs(cCh.list)do


local XHq=iVz.busy and(iVz.d<=12 or(iVz.d<=math.min(24,JFK)and iVz.approach>14))
if not R0I(iVz.m,iVz.p)and(not iVz.busy or XHq)then


local Bpo=math.max(0,iVz.d-iVz.p.instant)/math.max(iVz.speed,6)
if iVz.p.lethal and iVz.d<math.max(JFK,35)then nv7,UMm=true,iVz.p.name.." (lethal) near"end
if iVz.sees and iVz.d<=math.max(JFK,iVz.p.instant*DGX()+6)then nv7,UMm=true,iVz.p.name.." sees us"end
if iVz.approach>4 and iVz.d<JFK*1.15 and(Bpo<2.5 or iVz.d<JFK)then nv7,UMm=true,("%s coming (%d st)"):format(iVz.p.name,iVz.d)end
local qPw=math.min(JFK,iVz.p.instant*DGX()+4)
if iVz.d<qPw then nv7,UMm=true,("%s too close (%d st)"):format(iVz.p.name,iVz.d)
elseif iVz.d<JFK then
local Jv5=Wt7(iVz.m:GetPivot().LookVector)
local BAs=Wt7(sg4-iVz.pos)
if BAs.Magnitude<0.1 or Jv5.Magnitude<0.1 or Jv5.Unit:Dot(BAs.Unit)>=(iVz.p.los or 0.2)then
nv7,UMm=true,("%s facing us (%d st)"):format(iVz.p.name,iVz.d)
end
end
end
end

local o7W,SMx=Xnz(ZLT,"CurrentAmount"),Xnz(ZLT,"RequiredAmount")
local Mo6=(o7W and SMx and SMx>0)and o7W/SMx or 0
if nv7 and Mo6>0.88 and cCh.nearest>22 then nv7=false end

if not nv7 and not xPk.soloReady()and Mo6>=0.9 and p4h()>1 and ZLT==yey()and xPk.finishElev~=ZLT then
nv7=true
RtK="Left the elevator machine primed"
end
end
if not nv7 and xPk.glistenNeeds()then nv7,UMm=true,"Glisten needs company"end
if not nv7 and uhn(ZLT)<0.8 and xPk.gifts.pressing()then nv7,UMm=true,"Cheer is low"end
if nv7 or(PBf(ZLT)and#cCi()>0)then
RtK="Left machine: "..(nv7 and tostring(UMm or"primed")or"yielded to a stronger toon")
if nv7 and UMm and UMm~="Glisten needs company"and UMm~="Cheer is low"then xPk.leaveFleeUntil=os.clock()+2.5 end
bh8="Leaving generator"
PGn()
return
end
end
task.wait()
end
if FOP and yV7.Autoplay and rdO.generation==Biq and Xnz(ZLT,"Completed")==true then
if xPk.gifts and xPk.gifts.onMachineDone then xPk.gifts.onMachineDone()end
if xPk.grind and xPk.grind.onMachineDone then xPk.grind.onMachineDone()end
rdO.react("proud","Another machine! Roll the credits.")
end
end


local SDV=Iz3()

function xPk.nearSatchel(hz4)
for tvZ,HXq in ipairs(WMS:GetTagged("CoalSatchelPrompt"))do
local KQY=HXq.Parent and HXq:IsDescendantOf(workspace)and EJ9(HXq.Parent)
if KQY and B7o(KQY,hz4)<9 then return true end
end
return false
end
local mxU={
Tape=true,ResearchCapsule=true,ExperimentCapsule=true,
Ichor=true,IchorPickup=true,IchorCapsule=true,
Ornament=true,OrnamentCollectibleItem=true,
}
local wxL={"Ornament","ResearchCapsule","ExperimentCapsule","IchorPickup","Ichor","IchorCapsule"}
local function lrn(wKT)
local roU=wKT.Name
if roU=="Ornament"or roU=="OrnamentCollectibleItem"or roU=="Ichor"or roU=="IchorPickup"
or roU=="IchorCapsule"or roU=="ResearchCapsule"or roU=="ExperimentCapsule"then
return true
end
return false
end
local dRR={
HealthKit=100,Bandage=90,SmokeBomb=85,EjectButton=80,
Valve=75,JumperCable=72,ChristmasCookie=70,ChocolateBox=65,
ProteinBar=60,PopBottle=55,Instructions=50,Stopwatch=48,
StealthCandy=45,SpeedCandy=42,ExtractionSpeedCandy=40,Chocolate=38,
SkillCheckCandy=35,Jawbreaker=30,BonBon=25,Pop=20,
Gumball=15,StaminaCandy=10,
}
local function Mpl(DNX)
local Poa=dRR[DNX]
if not Poa then return nil end
local AsG,x9w=nil,math.huge
for ktL,gXi in pairs(yXl())do
local N2Q=gXi and dRR[gXi]
if ktL<=3 and N2Q and N2Q<50 and N2Q<Poa and N2Q<x9w then
AsG,x9w=ktL,N2Q
end
end
return AsG
end
local J6W=function()return false end
local function tX5()
local XYw,YNO=fxn(),bHy()
if not(XYw and YNO)then return nil end
local cBu=XYw:FindFirstChild("Items")
local Q2x=XYw:FindFirstChild("HolidayPickups")
local B3h=0
for xzg=1,3 do if not yXl()[xzg]then B3h+=1 end end
local CsD,vfF=xPk.toonStyle()
local ByO=xPk.lootTypes[CsD.loot]
local jHG,FWh=nil,math.huge
local v9W=os.clock()

local QPv=0
for rmK,GY9 in pairs(yXl())do if GY9=="HealthKit"then QPv+=1 end end
local vzR=false
for Rdc,lxU in ipairs(iz3:GetPlayers())do
if lxU~=yjf and lxU.Character and lxU.Character:GetAttribute("ToonName")=="Sprout"then vzR=true break end
end
local rih,KYD={},{}
local function g6n(iRe)
if iRe and not KYD[iRe]and iRe.Parent and iRe:IsDescendantOf(workspace)then
KYD[iRe]=true
rih[#rih+1]=iRe
end
end
for lZB,Z9E in ipairs(cBu and cBu:GetChildren()or{})do g6n(Z9E)end
for Zdf,m0R in ipairs(Q2x and Q2x:GetChildren()or{})do g6n(m0R)end
for qlR,aqt in ipairs(wxL)do
for ElO,Wmc in ipairs(WMS:GetTagged(aqt))do
if Wmc:IsDescendantOf(XYw)then g6n(Wmc)end
end
end
local q8Q={
SpeedCandy=true,ExtractionSpeedCandy=true,SkillCheckCandy=true,
Valve=true,JumperCable=true,Instructions=true,Stopwatch=true,
BonBon=true,Pop=true,PopBottle=true,
Chocolate=true,ChocolateBox=true,ProteinBar=true,
}
local Co4=yV7.PlayMode=="AbsoluteGrind"
if Co4 and kAI()then return nil end
local lg2=tonumber(r7d("Floor"))or 1
local del=BKA()and BKA().Health or 3
for TQN,fAK in ipairs(rih)do
local b9U=(Q2x~=nil and fAK.Parent==Q2x)or fAK.Name=="Ornament"or fAK.Name=="OrnamentCollectibleItem"
local G0v=fAK.Name=="ResearchCapsule"or fAK.Name=="ExperimentCapsule"or fAK.Name=="Ichor"or fAK.Name=="IchorPickup"or fAK.Name=="IchorCapsule"
local jQ2=mxU[fAK.Name]==true or lrn(fAK)
local uhU=fAK.Name=="HealthKit"or fAK.Name=="Bandage"

if Co4 then
local MMY=uhU and del<=1 and lg2>=10
if not G0v and not q8Q[fAK.Name]and not MMY then continue end
end


local Vyf=B3h==0 and yV7.UseItems and Mpl(fAK.Name)~=nil
local QeJ=jQ2 or B3h>0 or Vyf
local N0u=SDV[fAK]
local tRe=not N0u or(type(N0u)=="number"and v9W>=N0u)

if(b9U or(QeJ and(yV7.WantedItems[fAK.Name]or jQ2)))and tRe and not(vzR and vfF~="Sprout"and fAK.Name=="Tape")and not(QPv>=2 and fAK.Name=="HealthKit")then
local Xva=EJ9(fAK)
local PHZ=Xva and B7o(Xva,YNO.Position)or math.huge
local vmC=#cCi()>0
local MI6=yV7.ItemDetour*(CsD.shortDetour and 0.55 or 1)
if Co4 then
MI6=G0v and 42 or 30
elseif uhU then
MI6=math.max(MI6,60)
elseif vmC and not b9U and yV7.PlayMode~="Survivalist"then
MI6=math.min(MI6,yV7.PlayMode=="Extractor"and 28 or 36)
end
local cbE=uhU or(yV7.PlayMode=="Survivalist"and(fAK.Name=="SmokeBomb"or fAK.Name=="EjectButton"or fAK.Name=="PopBottle"))
local H4G=Co4 and(G0v and 0.45 or 0.55)or nil
local PWM=PHZ*(H4G or(uhU and 0.35 or(cbE and 0.4 or(ByO and ByO[fAK.Name]and 0.45 or(jQ2 and 0.6 or 1)))))
local u5Q=fAK:FindFirstChildWhichIsA("ProximityPrompt",true)~=nil
local K27=xPk.soloReady()or not hSL(Xva,1.05)
if PHZ<MI6 and PWM<FWh and(b9U or jQ2 or u5Q)and RYK(Xva)<250 and K27 and not xPk.nearSatchel(Xva)then
jHG,FWh=fAK,PWM
end
end
end
return jHG
end
local function Tc1(CVY)
bh8="Grabbing "..CVY.Name
SDV[CVY]=os.clock()+45
local LNd=mxU[CVY.Name]==true or lrn(CVY)
local MoA=CVY:FindFirstChildWhichIsA("ProximityPrompt",true)
local JfN=EJ9(CVY)
if not JfN then return end
local vhd=rdO.generation
if not MoA then

local KzI=(CVY.Parent and CVY.Parent.Name=="HolidayPickups")or mxU[CVY.Name]==true
if KzI then
peZ(JfN,2,function()
return not FOP or not yV7.Autoplay or not yV7.Items or rdO.generation~=vhd or not CVY.Parent or iT8()
end)
end
return
end
local function Ftk()
return not FOP or not yV7.Autoplay or not yV7.Items or rdO.generation~=vhd
or not CVY.Parent or not MoA:IsDescendantOf(CVY)or not MoA.Enabled or iT8()
end
if MoA.Parent and xPk.approachPrompt(JfN,MoA.Parent,MoA,Ftk,"To item",math.max(3,MoA.MaxActivationDistance-2))then
if not LNd and yV7.UseItems and not Ftk()then
local Jqx=0
for W7l=1,3 do if not yXl()[W7l]then Jqx+=1 end end
if Jqx==0 and J6W(CVY.Name)then
task.wait(0.2)
end
end
for rV1=1,3 do
task.wait(0.15+math.random()*0.15)
if Ftk()then break end
local rbh,e0u=bHy(),EJ9(MoA.Parent)
if not rbh or not e0u or(rbh.Position-e0u).Magnitude>MoA.MaxActivationDistance then break end
xPk.interacting=true
tBi(MoA.HoldDuration)
xPk.interacting=false
if xPk.grind and xPk.grind.onCapsule and(CVY.Name=="ResearchCapsule"or CVY.Name=="ExperimentCapsule"or CVY.Name=="Ichor"or CVY.Name=="IchorPickup"or CVY.Name=="IchorCapsule")then
xPk.grind.onCapsule(CVY)
end
task.wait(0.25)
end
end
end

do
local UZR=Iz3()
rdO.spawn(function()
while FOP do
task.wait(0.08)
if not(yV7.Autoplay and yV7.Items and r7d("FloorActive")and fc0())then continue end
if EsD()or CoJ()or xPk.fleeing or xPk.interacting
or PZP("InElevator")or rdO.input:GetFocusedTextBox()
or os.clock()<(xPk.ability and xPk.ability.holdingUntil or 0)then continue end
local idE,pjp,Iex=NKt(),fxn(),bHy()
if not(idE and idE.Parent==b7i()and pjp and Iex)then continue end
local fJj=idE:GetAttribute("ToonName")
local TrV=false
if fJj~="Sprout"then
for bjY,iG3 in ipairs(iz3:GetPlayers())do
if iG3~=yjf and iG3.Character and iG3.Character:GetAttribute("ToonName")=="Sprout"then TrV=true break end
end
end
local LDs=os.clock()
local Ei1=rdO.travelTween~=nil and 0.15 or 0.3
local DsQ,dpU=0,0
local n8L=yXl()
for XeV=1,3 do
if not n8L[XeV]then DsQ+=1
elseif n8L[XeV]=="HealthKit"then dpU+=1 end
end
local TUK,YTy,CtV=nil,nil,math.huge
local function SWd(Mkx)
if not(Mkx and Mkx.Parent and Mkx:IsDescendantOf(workspace))then return end
local mnV=mxU[Mkx.Name]==true or lrn(Mkx)
local bt2=not mnV and DsQ>0 and(yV7.WantedItems[Mkx.Name]or Mkx.Name=="HealthKit"or Mkx.Name=="Bandage")
if not mnV and not bt2 then return end
if bt2 and Mkx.Name=="HealthKit"and dpU>=2 then return end
if TrV and Mkx.Name=="Tape"then return end
if UZR[Mkx]and LDs<UZR[Mkx]then return end
local Z6l=Mkx:FindFirstChildWhichIsA("ProximityPrompt",true)
if not(Z6l and Z6l.Enabled)or(tonumber(Z6l.HoldDuration)or 0)>Ei1 then return end
local Rxu=EJ9(Z6l.Parent or Mkx)
if not Rxu or xPk.nearSatchel(Rxu)then return end
local UkM=(Iex.Position-Rxu).Magnitude
if UkM<=Z6l.MaxActivationDistance and UkM<CtV then
TUK,YTy,CtV=Mkx,Z6l,UkM
end
end
local B4C=pjp:FindFirstChild("Items")
for deG,sJ8 in ipairs(B4C and B4C:GetChildren()or{})do SWd(sJ8)end
local Krd=pjp:FindFirstChild("HolidayPickups")
for aWM,Dlu in ipairs(Krd and Krd:GetChildren()or{})do SWd(Dlu)end
for wNf,Sm0 in ipairs(wxL)do
for eIu,ifB in ipairs(WMS:GetTagged(Sm0))do
if ifB:IsDescendantOf(pjp)then SWd(ifB)end
end
end
if TUK and YTy and not xPk.interacting and not EsD()then
UZR[TUK]=LDs+1.2
tBi(YTy.HoldDuration)
if xPk.grind and xPk.grind.onCapsule and(TUK.Name=="ResearchCapsule"or TUK.Name=="ExperimentCapsule"or TUK.Name=="Ichor"or TUK.Name=="IchorPickup"or TUK.Name=="IchorCapsule")then
xPk.grind.onCapsule(TUK)
end
end
end
end)
end


do
local Rib=3
local X3z=0

local Vj7={
Gumball=true,
StaminaCandy=true,
}
local function T6d(bKz,vFp)
if os.clock()-X3z<1.2 or rdO.input:GetFocusedTextBox()then return false end
X3z=os.clock()
wwM(pCN["Item"..bKz],0.08)
RtK="Used "..vFp
return true
end
local function FLx(PD7)
for pTP,jPX in pairs(yXl())do
if pTP<=3 and jPX and PD7(jPX)then return T6d(pTP,jPX)end
end
return false
end
J6W=function(F19)
local bSi=Mpl(F19)
if not bSi then return false end
return T6d(bSi,yXl()[bSi])
end
local NXB={BonBon=0,Valve=1,JumperCable=2,Instructions=3,ExtractionSpeedCandy=4,SkillCheckCandy=5,Stopwatch=6,Jawbreaker=7,Gumball=8}
jwT=function(pdO)
if not(yV7.UseItems and yV7.Autoplay)then return end
local uSt,eut=Xnz(pdO,"CurrentAmount"),Xnz(pdO,"RequiredAmount")
if not(uSt and eut and eut>0)or uSt/eut>0.75 then return end
local Vqo,IGH
for alV,Ivk in pairs(yXl())do
local Owx=NXB[Ivk]
if alV<=3 and Owx and(not IGH or Owx<IGH)then Vqo,IGH=alV,Owx end
end
if Vqo then T6d(Vqo,yXl()[Vqo])end
end
local function PbC()
if not(yV7.UseItems and yV7.Autoplay and fc0())then return end
local OJ9=BKA()



local nWc=NKt()
local r2Q=math.max(0,tonumber(nWc and nWc:GetAttribute("BonusHearts"))or 0)
Rib=math.max(1,OJ9.MaxHealth-r2Q)
local ZKb,Yr9,HwC=OJ9.Health,PZP("CurrentStamina")or 0,PZP("Stamina")or 100
if yV7.SprintBoost or FXT.unlimited(nWc)then Yr9=math.huge end

local Q9D=xPk.healWatch
if Q9D and os.clock()-Q9D.at>2 then
if OJ9.Health<=Q9D.hp then xPk.healBlockUntil=os.clock()+20 end
xPk.healWatch=nil
end
local cwi=bGS()
local BAf=cwi.chaser
local rsA=BAf and(BAf.d-BAf.p.kill)or math.huge
local WS1=BAf and BAf.speed>XWd+0.5
local WDo=bHy()
for Tns,P1W in ipairs(aBV())do
if WDo and B7o(P1W.pos,WDo.Position)<13 and(kAI()or BAf or hWN(P1W.pos)<35)
and FLx(function(qxe)return qxe=="ChristmasCookie"end)then return end
end
local O0x=yV7.PlayMode=="AbsoluteGrind"
local bvj=tonumber(r7d("Floor"))or 1


if ZKb<Rib and os.clock()>(xPk.healBlockUntil or 0)and(not O0x or(ZKb<=1 and bvj>=10))then
if(Rib-ZKb>=2 or ZKb<=1)and FLx(function(Sl5)return Sl5=="HealthKit"end)then xPk.healWatch={at=os.clock(),hp=ZKb}return end
if FLx(function(xeo)return xeo=="Bandage"end)then xPk.healWatch={at=os.clock(),hp=ZKb}return end
end
if O0x and not PZP("InElevator")and r7d("FloorActive")and not EsD()and not xPk.interacting then

if FLx(function(IwY)return IwY=="SpeedCandy"or IwY=="Chocolate"or IwY=="ChocolateBox"or IwY=="PopBottle"or IwY=="Pop"end)then return end
end
if BAf then
if rsA<9 and FLx(function(fU7)return fU7=="SmokeBomb"end)then return end
if rsA<10 and Yr9<25 and FLx(function(FSh)return FSh=="EjectButton"end)then return end
if rsA<14 and WS1 and FLx(function(H2L)return H2L=="SpeedCandy"end)then return end
if Yr9<30 and FLx(function(O9s)return O9s=="PopBottle"or O9s=="Pop"or O9s=="Chocolate"or O9s=="ChocolateBox"end)then return end
elseif cwi.seen and FLx(function(oHt)return oHt=="StealthCandy"end)then
return
end

if not PZP("InElevator")and r7d("FloorActive")and not BAf and cwi.nearest>22
and not xPk.interacting and not(nWc and nWc:FindFirstChild("BoxAbilityActive"))
and FLx(function(XBN)return Vj7[XBN]==true end)then return end

if Yr9<HwC*0.35 and cwi.nearest>60 and FLx(function(jON)return jON=="ProteinBar"or jON=="StaminaCandy"end)then return end
if Yr9<12 and FLx(function(bUH)return bUH=="Pop"or bUH=="PopBottle"end)then return end
end


local Lhv={}
local function Abu()
if not(FOP and yV7.Autoplay and yV7.OpenPresents and fc0())then return end
local p3O=os.clock()
if p3O-X3z<1.2 or PZP("InElevator")or not r7d("FloorActive")then return end
local Zwp=NKt()
if not Zwp or Zwp.Parent~=b7i()or yjf:GetAttribute("DropMode")or Zwp:GetAttribute("DropMode")
or rdO.input:GetFocusedTextBox()then return end
local JAZ=yXl()
for ujh=1,4 do
if JAZ[ujh]~="ChristmasPresent"then
Lhv[ujh]=nil
elseif p3O>=(Lhv[ujh]or 0)then
local snH=bGS()
if snH.chaser or snH.seen or iT8()then return end
if T6d(ujh,"ChristmasPresent")then
Lhv[ujh]=p3O+5
RtK="Opening a present"
end
return
end
end
end
rdO.spawn(function()
while FOP do
pcall(PbC)
pcall(Abu)
task.wait(0.25)
end
end)
end






local bUI={}
xPk.ability=bUI
do
local function Hp2()
local rcz=NKt()
local E8j=rcz and rcz:FindFirstChild("Abilities")
local u1l=E8j and E8j:FindFirstChild("Ability1")
if not u1l then return false end
local fTo=u1l:FindFirstChild("CurrentCooldown")
return not fTo or fTo.Value<=0
end

local function Kwf()
local NCh=NKt()
local QDh=NCh and NCh.Abilities:FindFirstChild("Ability1")
local Wku=QDh and QDh:FindFirstChild("AbilityCost")
return Wku and tonumber(Wku.Value)or 0
end
local function zqf()
local XuH=r7d()
local QfU=XuH and XuH:FindFirstChild("PlayerStats")
local btE=QfU and QfU:FindFirstChild(yjf.Name)
local BZr=btE and btE:FindFirstChild("SurvivalPoints")
return BZr and tonumber(BZr.Value)or 0
end

local function w21()
local YV1={}
for ZB9,ZkC in ipairs(iz3:GetPlayers())do
local zJY=ZkC~=yjf and ZkC.Character
local Aoy=zJY and zJY:FindFirstChildOfClass("Humanoid")
if Aoy and Aoy.Health>0 and zJY.Parent==b7i()then
local dK8=zJY:GetPivot().Position

local Ksj=math.huge
for Yf1,QVX in ipairs(bGS().list)do
if QVX.target==zJY then Ksj=math.min(Ksj,B7o(QVX.pos,dK8))end
end
local uT7=zJY:FindFirstChild("Decoding")
YV1[#YV1+1]={c=zJY,hp=Aoy.Health,maxHp=Aoy.MaxHealth,pos=dK8,safe=hWN(dK8),
chased=Ksj,extracting=uT7~=nil and uT7.Value~=nil,treadmill=zJY:GetAttribute("TreadmillMode")or zJY:GetAttribute("TreadmillForceMovement"),d=bHy()and B7o(dK8,bHy().Position)or math.huge}
end
end
return YV1
end
local function m1w()
local HOZ,egV,Mw5=bHy(),nil,math.huge
for waa,nrj in ipairs(vS5())do
local EAg=Nyf(nrj)
if HOZ and EAg and Xnz(nrj,"Completed")==false then
local PLy=B7o(EAg.Position,HOZ.Position)
if PLy<Mw5 then egV,Mw5=nrj,PLy end
end
end
return egV,Mw5
end
local function YLH()
local kIy=bGS()
local W5q=kIy.chaser
local e42=BKA()
local T7G=bHy()
local H8L,htY=m1w()
local cif=0
for d2l=1,3 do if not yXl()[d2l]then cif+=1 end end

local qeh=0
local r31=false
for JBt,Cv3 in ipairs(kIy.list)do
if not Cv3.recalled and not R0I(Cv3.m,Cv3.p)and not Cv3.busy then
if Cv3.d<26 then qeh+=1 end
if Cv3.p.lethal and Cv3.d<32 then r31=true end
end
end
local Ue8=UlV
local i4I=(T7G and Ue8 and Ue8.room==fxn()and xPk.inPocket and xPk.inPocket(Ue8,T7G.Position))==true
local tG3=(i4I and kIy.nearest<32)
or((xPk.stuck or 0)>0.35 and kIy.nearest<26)
or(qeh>=2 and kIy.nearest<22)
return{
machineDist=htY,freeSlots=cif,cost=Kwf(),tapes=zqf(),mates=w21,
th=kIy,chaser=W5q,gap=W5q and(W5q.d-W5q.p.kill)or math.huge,
seen=kIy.seen,nearest=kIy.nearest,onMachine=EsD(),
hp=e42 and e42.Health or 0,maxHp=e42 and e42.MaxHealth or 3,
stamina=PZP("CurrentStamina")or 0,maxStamina=PZP("Stamina")or 100,
status=bh8,cornered=tG3,threatsClose=qeh,lethalClose=r31,
}
end
local function mg3(AFe,IyK)return AFe.chaser~=nil and AFe.gap<IyK end
local function E6F(hXB)return hXB.cost<=0 or hXB.tapes>=hXB.cost end


bUI.policy={

Toodles=function()return true,"random buff"end,

Blott=function(oBO)
if not E6F(oBO)then return false end
return mg3(oBO,16)or(oBO.cornered and oBO.nearest<26)or(oBO.threatsClose>=2 and oBO.nearest<24),"decoy"
end,

Bobette=function(Pl9)
if yV7.AutoBox then return mg3(Pl9,10)or(Pl9.cornered and Pl9.nearest<22),"box"end
return(mg3(Pl9,6)or(Pl9.cornered and Pl9.nearest<20)or(mg3(Pl9,14)and Pl9.stamina<25))and Pl9.hp<=2,"box"
end,

Brightney=function()return r7d("BlackOut")==true,"night light"end,

Brusha=function(xaM)return not xaM.onMachine and xaM.machineDist<9 and not xaM.chaser,"paint machine"end,

Coal=function(QMG)return mg3(QMG,28)and QMG.chaser.d-QMG.chaser.p.kill>7,"avalanche"end,

Cocoa=function(eD4)return not eD4.onMachine and eD4.machineDist<9 and eD4.freeSlots>0 and not eD4.chaser,"bonbon"end,


Connie=function(rpm)
if rpm.chaser and rpm.chaser.p.lethal then return false end
if rpm.lethalClose and not rpm.chaser then return false end
local rpQ=mg3(rpm,20)
local baW=mg3(rpm,28)and rpm.stamina<30
local Hsd=rpm.seen and rpm.nearest<18
local RnN=rpm.cornered and rpm.nearest<28
local DgP=rpm.threatsClose>=2 and rpm.nearest<24
return(rpQ or baW or Hsd or RnN or DgP),"haunting escape"
end,

Cosmo=function(uZJ)
if uZJ.hp<3 then return false end
for f2X,K9p in ipairs(uZJ.mates())do
if K9p.hp<=1 and K9p.hp<K9p.maxHp then return true,"heart to "..K9p.c.Name,K9p.c end
end
return false
end,

Flutter=function(BxF)
return mg3(BxF,12)or(BxF.cornered and BxF.nearest<20)or(mg3(BxF,20)and BxF.stamina<25),"dash"
end,

Flyte=function(rHQ)
return mg3(rHQ,25)or(rHQ.threatsClose>=2 and rHQ.nearest<26)or(kAI()and rHQ.chaser~=nil),"gust"
end,

Gigi=function(tNd)return tNd.freeSlots>0 and not tNd.chaser,"surprise item"end,

Glisten=function(xP0)
if not(mg3(xP0,10)or(xP0.cornered and xP0.nearest<20)or(xP0.threatsClose>=2 and mg3(xP0,18)))then return false end
for Wl0,nyn in ipairs(xP0.mates())do
if nyn.safe>45 and B7o(nyn.pos,xP0.chaser and xP0.chaser.pos or nyn.pos)>45 and bHy()and B7o(nyn.pos,bHy().Position)<78 then return true,"reflect to "..nyn.c.Name,nyn.c end
end
return false
end,
}
local function nYi(RKk)
local ThJ=bHy()
return ThJ and not fyW(ThJ.Position,RKk+Vector3.new(0,1.5,0))
end
local hud=bUI.policy

hud.Goob=function(Dnq)
if Dnq.chaser then return false end
for DY0,qxS in ipairs(Dnq.mates())do
if qxS.d<72 and qxS.chased<14 and not qxS.extracting and nYi(qxS.pos)then return true,"hug "..qxS.c.Name,qxS.c end
end
return false
end

hud.Gourdy=function(L1M)
for Mgy,O5q in ipairs(L1M.mates())do if O5q.d<12 then return true,"trick or treat"end end
return false
end

hud.Rudie=function(Tjh)
return mg3(Tjh,11)or(Tjh.cornered and Tjh.nearest<20)or(mg3(Tjh,20)and Tjh.stamina<25),"antler charge"
end

hud.Scraps=function(xLN)
if not(mg3(xLN,14)or(xLN.cornered and xLN.nearest<22)or(xLN.threatsClose>=2 and mg3(xLN,20)))then return false end
for lIc,vRV in ipairs(xLN.mates())do
if vRV.d>25 and vRV.d<78 and vRV.safe>40 and B7o(vRV.pos,xLN.chaser and xLN.chaser.pos or vRV.pos)>40 and nYi(vRV.pos)then return true,"grapple to "..vRV.c.Name,vRV.c end
end
return false
end

hud.Pebble=function(PMS)
if PMS.hp<=1 then return false end
if yV7.PlayMode=="Distractor"and not PMS.chaser and PMS.nearest<55 then
return true,"speak (pull aggro)"
end
for EA0,YTl in ipairs(PMS.mates())do
if YTl.hp<=1 and YTl.chased<18 and YTl.d<50 then return true,"speak (save "..YTl.c.Name..")"end
end
return false
end

hud.Shelly=function(Sb0)
for GzV,nhD in ipairs(Sb0.mates())do
if nhD.extracting and nhD.d<58 then return true,"inspire "..nhD.c.Name,nhD.c end
end
return false
end

hud.Soulvester=function(yzh)
if yzh.hp<2 then return false end
for UXk,oD5 in ipairs(yzh.mates())do
if oD5.chased<10 and oD5.d<58 and not oD5.c:GetAttribute("GuardedBy")then return true,"shield "..oD5.c.Name,oD5.c end
end
return false
end

hud.Sprout=function(TYw)
if not E6F(TYw)then return false end
local MbP
for TvW,vKN in ipairs(TYw.mates())do
if vKN.hp<vKN.maxHp and vKN.d<58 and(not MbP or vKN.hp<MbP.hp)then MbP=vKN end
end
if MbP then return true,"heal "..MbP.c.Name,MbP.c end
return false
end

hud.Teagan=function(Sad)return Sad.hp<Sad.maxHp and E6F(Sad)and Sad.tapes>=75,"tea time"end

hud.Tisha=function(UCG)
for deB,bGV in ipairs(UCG.mates())do if bGV.d<36 and(bGV.chased<25 or bGV.treadmill or kAI())then return true,"tidy up"end end
return false
end
hud.Astro=function(GbJ)
for NUQ,XFH in ipairs(GbJ.mates())do
if XFH.d<=50 then
local zvx=XFH.c:FindFirstChild("Stats")
local Itq=zvx and zvx:FindFirstChild("CurrentStamina")
local VPx=zvx and zvx:FindFirstChild("Stamina")
if Itq and VPx and VPx.Value>0 then
local cjA=Itq.Value/VPx.Value
if cjA<0.2 or(cjA<0.5 and(XFH.chased<35 or kAI()))then
return true,"restore team stamina"
end
end
end
end
return false
end

local kNa,bCf,EZf
hud.Vee=function(KdC)
if kNa~=fxn()or bCf~=r7d("Floor")or EZf~=NKt()then return true,"opening mic check"end
return KdC.seen or KdC.chaser~=nil or(p4h()>1 and r7d("BlackOut")==true),"mic check"
end
hud.Blot=hud.Blott

hud.Waxwell=function()return true,"ignite"end


hud.Ginger=function(y4a)
if not E6F(y4a)or mg3(y4a,25)then return false end
for gS6,I8p in ipairs(y4a.mates())do
local Zd0=I8p.c:FindFirstChild("HumanoidRootPart")
local jnK=Zd0 and Zd0:FindFirstChild("GingerHealPrompt")
local DFe=jnK and math.min(26,math.max(8,jnK.MaxActivationDistance-0.5))or 0
if I8p.hp<I8p.maxHp and jnK and jnK.Enabled and I8p.d<=DFe then
return true,"heal "..I8p.c.Name,I8p.c,jnK
end
end
return false
end

hud.Squirm=function(E8w)return not E8w.onMachine and E8w.machineDist<9 and not E8w.chaser,"book snack"end

bUI.hold={Astro=1,Squirm=4,Ginger=2.1}
bUI.allowOnMachine={Toodles=true}
local VqE=-math.huge
local zO9,flg,F00
function bUI.tryUse()
if not((yV7.AutoBox or(yV7.UseAbility and yV7.Autoplay))and fc0())then return end
if PZP("InElevator")or not r7d("FloorActive")then return end
local bB2=NKt()
local DSq=bB2 and bB2:GetAttribute("ToonName")
local BLt=yV7.UseAbility and yV7.Autoplay
if not BLt and not(yV7.AutoBox and DSq=="Bobette")then return end
if yV7.AutoBox and DSq=="Bobette"and(rdO.input:GetFocusedTextBox()or rdO.travelTween)then return end

if bB2 and bB2:FindFirstChild("BoxAbilityActive")then
bUI.pending=nil
if not BLt then return end
local Oz9=bGS()
if not Oz9.chaser and Oz9.nearest>30 and os.clock()-VqE>1.5 then
VqE=os.clock()
wwM(pCN.UseAbility,0.08)
end
return
end
local tBB,vaP=fxn(),r7d("Floor")
if bB2~=zO9 or tBB~=flg or vaP~=F00 then
zO9,flg,F00=bB2,tBB,vaP
bUI.opening,bUI.pending,bUI.backoff=nil,nil,nil
end
local VXP=DSq and bUI.policy[DSq]

if bUI.pending and os.clock()-bUI.pending>1.5 then
if Hp2()then bUI.backoff=os.clock()+8
elseif bUI.opening then kNa,bCf,EZf=bUI.opening[1],bUI.opening[2],bUI.opening[3]end
bUI.opening=nil
bUI.pending=nil
end
if os.clock()<(bUI.backoff or 0)or os.clock()<(bUI.holdingUntil or 0)then return end
if bUI.pending or not VXP or not Hp2()or os.clock()-VqE<1 then return end
if EsD()and not bUI.allowOnMachine[DSq]then return end
local mTk,s2Y,IZJ,wDr=VXP(YLH())
if mTk and wDr then
local ZaL=math.clamp(math.max(tonumber(wDr.HoldDuration)or 0,bUI.hold[DSq]or 0),0.15,5)
VqE=os.clock()
bUI.holdingUntil=VqE+ZaL+0.4
bUI.pending=VqE+ZaL
RtK="Ability: "..s2Y
MRC()
local zum=pcall(function()wDr:InputHoldBegin()end)
if zum then
local Yvg=os.clock()+ZaL+0.25
local xlN=IZJ and IZJ:FindFirstChildOfClass("Humanoid")
local zCC=false
while FOP and yV7.Autoplay and yV7.UseAbility and fc0()and r7d("FloorActive")and not PZP("InElevator")and os.clock()<Yvg do
task.wait(0.05)
if not wDr.Parent or not wDr.Enabled then break end
if xlN and xlN.Health>=xlN.MaxHealth then break end
local FkM,Rmo=bHy(),EJ9(wDr.Parent)
if not FkM or not Rmo or(FkM.Position-Rmo).Magnitude>wDr.MaxActivationDistance+1 then zCC=true;break end
if iT8()then zCC=true;break end
end
pcall(function()wDr:InputHoldEnd()end)
if zCC then bUI.pending=nil end
end
bUI.holdingUntil=0
bUI.backoff=os.clock()+3
elseif mTk then
if IZJ then

local STv=yjf:GetMouse().Target
if not STv or not STv:IsDescendantOf(IZJ)then return end
end
if game:GetService("UserInputService"):GetFocusedTextBox()then return end
VqE=os.clock()
local w5R=tonumber(bB2:GetAttribute("HoldAbilityDuration"))
local PLL=(w5R and w5R>0)and w5R or bUI.hold[DSq]
if PLL and PLL>0 then
bUI.holdingUntil=VqE+PLL+0.4
end

bUI.pending=VqE+(PLL or 0)
if DSq=="Vee"and s2Y=="opening mic check"then
bUI.opening={fxn(),r7d("Floor"),bB2}
end
wwM(pCN.UseAbility,(PLL and PLL>0)and(PLL+0.35)or 0.08)
RtK="Ability: "..tostring(s2Y or DSq)
end
end
rdO.spawn(function()
while FOP do
pcall(bUI.tryUse)
task.wait(0.2)
end
end)
end





do
local fOU={}
xPk.gifts=fOU
local mMA=Iz3()
local WHa=-math.huge
local function RIY()
return FOP and yV7.Presents and yV7.Autoplay and fc0()and r7d()~=nil and H1S:GetAttribute("Christmas26")==true
end

local function oo3()
return RIY()and r7d("FloorActive")==true and not PZP("InElevator")
end
local function u7F()
if not RIY()then return false end
if not PZP("InElevator")then return r7d("FloorActive")==true end
local yjh=workspace:FindFirstChild("Elevators")
local fxW=yjh and yjh:FindFirstChild("Elevator")
if not fxW then return false end


local vS3,PMx=fxW:FindFirstChild("ElevatorDoor"),fxW:FindFirstChild("Positions")
local Y3E,sbn=PMx and PMx:FindFirstChild("DoorOpen"),PMx and PMx:FindFirstChild("DoorClose")
if vS3 and vS3:IsA("Model")and Y3E and sbn then
local enA=vS3:GetPivot().Position
return(enA-Y3E.Position).Magnitude<(enA-sbn.Position).Magnitude
end
local Jdt=fxW:FindFirstChild("Opened")
return Jdt~=nil and Jdt.Value==true
end
local function pb2()
local VYb=NKt()
return VYb~=nil and VYb:GetAttribute("Christmas26Present")~=nil
end




local CEu={
[1]={low=0.50,mid=0.75,gifts=1,machines=1},
[2]={low=0.55,mid=0.80,gifts=2,machines=1},
[3]={low=0.55,mid=0.80,gifts=2,machines=1},
[4]={low=0.45,mid=0.70,gifts=1,machines=1},
[5]={low=0.45,mid=0.70,gifts=1,machines=1},
[6]={low=0.35,mid=0.65,gifts=1,machines=2},
[7]={low=0.35,mid=0.60,gifts=1,machines=2},
[8]={low=0.30,mid=0.55,gifts=1,machines=3},
}
local function eYF()
local Ho8=0
for Fw4,xfW in ipairs(tnG())do
local BTI=xfW:FindFirstChildOfClass("Humanoid")
if BTI and BTI.Health>0 then Ho8+=1 end
end
if Ho8<=0 then Ho8=#iz3:GetPlayers()end
return math.clamp(Ho8,1,8)
end
local function KCZ()
return CEu[eYF()]
end
local function C4Y()
for MbS,qMQ in ipairs(bGS().list)do
local g1G=tostring(qMQ.m and qMQ.m.Name or"")
local FUY=tostring(qMQ.p and qMQ.p.name or"")
if g1G=="BlueBobette"or FUY=="Blue Bobette"or g1G:lower():find("bluebobette",1,true)then
return true
end
end
return false
end
local function PAM()
local h2I,C4g=H1S and H1S:GetAttribute("Cheer"),H1S and H1S:GetAttribute("CheerMax")
if type(h2I)~="number"or type(C4g)~="number"or C4g<=0 then return nil end
return h2I/C4g
end
local Qcm,I3I=false,false
local function KnG()
if not RIY()then return false end
local TOc=C4Y()
local Ess=PAM()
local aaB=Ess~=nil and Ess<0.25
if TOc and not I3I then
I3I=true
if yV7.MonsterAlerts then sIO("Blue Bobette!","All effort on presents, grabbing Ichor on the way.","Threat")end
elseif not TOc then
I3I=false
end
if aaB and not Qcm then
Qcm=true
if yV7.MonsterAlerts then sIO("Cheer critical (<25%)!","Doubled urgency, presents ASAP until recovered.","Threat")end
elseif Ess~=nil and Ess>=0.30 then
Qcm=false
end
if TOc or aaB then
fOU.needMachine=false
fOU.machineQuota=0
return true
end
return false
end
fOU.urgent=KnG
local function Jks()
local LCm=NKt()
if KnG()then return 1 end
if LCm and WMS:HasTag(LCm,"BobetteNaughty")then return 1 end
local Evu=PAM()
if yV7.PlayMode=="Survivalist"then
if Evu~=nil and Evu<0.85 then return 1 end
return 2
end
if Evu==nil then return 2 end
local MiM=KCZ()
local VZz=yV7.PlayMode=="Extractor"and math.max(0.25,MiM.low-0.10)or MiM.low
local l5a=yV7.PlayMode=="Extractor"and math.max(VZz+0.15,MiM.mid-0.10)or MiM.mid
if Evu<VZz then return 1 end
return Evu<=l5a and 2 or 3
end
fOU.level=Jks
fOU.giftCount=0
fOU.machineQuota=0
fOU.needMachine=false
fOU.onMachineDone=function()
if fOU.machineQuota>0 then
fOU.machineQuota-=1
if fOU.machineQuota<=0 then
fOU.needMachine=false
end
else
fOU.needMachine=false
end
end
fOU.resetQuota=function()
fOU.giftCount=0
fOU.machineQuota=0
fOU.needMachine=false
Qcm=false
I3I=false
end
local function UrT(Iuo,Jq9)
local KcR,M2R,Up5=bHy(),nil,math.huge
for LRP,JqW in ipairs(tnG())do
local vYV=JqW:FindFirstChildOfClass("Humanoid")
local A8I=JqW:FindFirstChild("HumanoidRootPart")
if KcR and JqW~=NKt()and vYV and vYV.Health>0 and A8I and(Iuo or os.clock()>=(mMA[JqW]or 0))then
local ueR=Jq9 and(A8I.Position-KcR.Position).Magnitude or B7o(A8I.Position,KcR.Position)
if ueR<Up5 then M2R,Up5=JqW,ueR end
end
end
return M2R,Up5
end
local function PEw(raO)
local Ojp=raO and raO:FindFirstChild("Config")
local RDe=Ojp and Ojp:FindFirstChild("ModuleName")
return RDe and RDe.Value or""
end
local function fxP(bYH,w0J,YdV)
local T32=qdP:FindFirstChild("Events")
T32=T32 and T32:FindFirstChild("Christmas26Gift")
if not T32 then return end

local TJm="Generic:1"
pcall(function()
local HUz=require(qdP.Modules.Christmas26.Christmas26GiftLines)
if type(HUz.wheel)~="function"then return end
local LJM=HUz.wheel(PEw(NKt()),PEw(bYH))
if type(LJM)~="table"or#LJM==0 then return end
local akS=LJM[math.random(#LJM)]
if type(akS)=="table"and type(akS.key)=="string"and akS.key~=""then TJm=akS.key end
end)

if rdO.generation~=YdV or w0J~=NKt()or not pb2()or not u7F()then return end
local yOi,srC=b7i(),bHy()
if not yOi or w0J.Parent~=yOi or bYH.Parent~=yOi or not srC then return end
local FiX,CdJ=bYH:FindFirstChildOfClass("Humanoid"),bYH:FindFirstChild("HumanoidRootPart")
if not FiX or FiX.Health<=0 or not CdJ then return end
local Ieg=(CdJ.Position-srC.Position).Magnitude
if Ieg>20 or(not PZP("InElevator")and Ieg>=19)then return end
T32:FireServer("Give",bYH,TJm)
WHa=os.clock()

if KnG()then
fOU.giftCount=0
fOU.machineQuota=0
fOU.needMachine=false
else

local VjI=KCZ()
local jMq=yV7.PlayMode=="Survivalist"and 2 or VjI.gifts
local hqu=yV7.PlayMode=="Extractor"and math.max(VjI.machines,2)or(yV7.PlayMode=="Survivalist"and 1 or VjI.machines)
local KdX=PAM()
fOU.giftCount+=1
if yV7.PlayMode=="Survivalist"and(KdX==nil or KdX<0.85)then
fOU.needMachine=false
elseif fOU.giftCount>=jMq and#cCi()>0 then
fOU.giftCount=0
fOU.machineQuota=hqu
fOU.needMachine=true
end
end
RtK="Giving a present to "..bYH.Name
end

local function SII()
if os.clock()-WHa<2 or not pb2()or not u7F()then return end
local vuQ,Rlx=NKt(),rdO.generation
local ssO,Ttb=UrT(true,true)
if not ssO or Ttb>20 then return end
if not PZP("InElevator")then
if Ttb>=18 then return end
task.wait(0.4+math.random()*0.5)
end
fxP(ssO,vuQ,Rlx)
end
rdO.spawn(function()
while FOP do
pcall(SII)
task.wait(0.3)
end
end)
local function zKg(wZ8)
return RYK(wZ8)==0 and not hSL(wZ8,1.1)and not xPk.nearSatchel(wZ8)
end
local function ckh(uZ1,Bbe)
local XoF,MR5=fxn(),bHy()
local ZgF=XoF and XoF:FindFirstChild("Christmas26Presents")
local dwz,ahj=nil,uZ1
for unc,U53 in ipairs(ZgF and ZgF:GetChildren()or{})do

if U53==Bbe then continue end
local T9r=U53:FindFirstChildWhichIsA("ProximityPrompt",true)
if MR5 and T9r and T9r.Enabled and os.clock()>=(mMA[U53]or 0)then
local eHE=EJ9(T9r.Parent)
local moh=eHE and B7o(eHE,MR5.Position)or math.huge
if moh<ahj and zKg(eHE)then dwz,ahj=U53,moh end
end
end
return dwz
end


local function MXO(SGL,B0J,C1O)
local WIG=SGL:FindFirstChildWhichIsA("ProximityPrompt",true)
local VIx=WIG and WIG.Parent
local DEx=VIx and EJ9(VIx)
local function XAA()
return C1O()or pb2()~=B0J or not SGL.Parent
or WIG.Parent~=VIx or not WIG.Enabled or not WIG:IsDescendantOf(SGL)
end
if not DEx or XAA()then return false end
local H1v=math.clamp(WIG.MaxActivationDistance-1,1,B0J and 8 or 6)
local OKI=B0J and"To tree"or"To present"
local s08=bHy()
if not s08 then return false end
if(s08.Position-DEx).Magnitude>WIG.MaxActivationDistance then
if not xPk.approachPrompt(DEx,VIx,WIG,XAA,OKI,H1v)or XAA()then return false end
end
local Msv=EJ9(VIx)
s08=bHy()
if not s08 or not Msv or(s08.Position-Msv).Magnitude>WIG.MaxActivationDistance then return false end
xPk.interacting=true
tBi(WIG.HoldDuration)
xPk.interacting=false
return true
end

fOU.next=function()
if not oo3()then return nil end
local x33=bHy()
if not x33 then return nil end
local gUH=Jks()
local ipd=gUH==3 and yV7.ItemDetour or(gUH==1 and 260 or(yV7.PlayMode=="Extractor"and 110 or 160))
local iir=WMS:GetTagged("Christmas26GiftTree")[1]
local pow=iir and iir:IsDescendantOf(workspace)and EJ9(iir)
local EKk=rdO.generation
local function ecl()
return not oo3()or rdO.generation~=EKk or kAI()or xPk.departureSeconds()~=nil
or iT8()
end
if pb2()then
local hEX,Zxn=UrT()
if hEX then

if Zxn<18 or Zxn>ipd then return nil end
return function()
bh8="Delivering a present"
local vH3=hEX:GetPivot().Position
local aWf=peZ(vH3,14,function()
return ecl()or not pb2()or hEX.Parent~=b7i()or(hEX:GetPivot().Position-vH3).Magnitude>12
end,16)
if not aWf and(hEX:GetPivot().Position-vH3).Magnitude<=12 then mMA[hEX]=os.clock()+8 end
end
end
if not UrT(true)and pow and os.clock()>=(mMA[iir]or 0)and B7o(pow,x33.Position)<ipd then
return function()
bh8="Putting a present under the tree"
if MXO(iir,true,ecl)then
task.wait(0.6)
if not pb2()and not KnG()then
local Nr4=KCZ()
local lUv=yV7.PlayMode=="Survivalist"and 2 or Nr4.gifts
local wj8=yV7.PlayMode=="Extractor"and math.max(Nr4.machines,2)or(yV7.PlayMode=="Survivalist"and 1 or Nr4.machines)
local cb4=PAM()
fOU.giftCount+=1
if yV7.PlayMode=="Survivalist"and cb4~=nil and cb4<0.85 then
fOU.needMachine=false
elseif fOU.giftCount>=lUv and#cCi()>0 then
fOU.giftCount=0
fOU.machineQuota=wj8
fOU.needMachine=true
end
end
end
if pb2()then mMA[iir]=os.clock()+15 end
end
end
return nil
end
if not(UrT(true)or pow)then return nil end
local rEj=ckh(ipd,iir)
if not rEj then return nil end
return function()
bh8="Fetching a present"
mMA[rEj]=os.clock()+8
if MXO(rEj,false,ecl)then task.wait(0.4)end
end
end
end


function xPk.gifts.run()
local AYX=xPk.gifts.next()
if AYX then AYX()return true end
return false
end

function xPk.gifts.pressing()
if yV7.PlayMode=="AbsoluteGrind"then
return xPk.gifts.urgent()and xPk.gifts.next()~=nil
end
if not xPk.gifts.urgent()and xPk.gifts.needMachine and#cCi()>0 then return false end
return xPk.gifts.level()==1 and xPk.gifts.next()~=nil
end



local function cBD()
for Kpr,edJ in ipairs(bGS().list)do
if edJ.p.kind=="gourdy"and edJ.m:GetAttribute("IsStationary")~=false then
local GqA=tonumber(edJ.m:GetAttribute("GourdyRagePercent"))or 0
if GqA>=70 then return edJ end
end
end
end
local function FJd(bjf)
local Ndd=bjf.m:FindFirstChild("HumanoidRootPart")
local Zza=Ndd and Ndd:FindFirstChild("GourdyFeedPrompt",true)
if not(Zza and qXX())then return false end
bh8="Feeding Gourdy"
if peZ(Ndd.Position,6,iT8)then
tBi(Zza.HoldDuration)
task.wait(0.4)
end
return true
end






do
local function Tjv(lnS)
local WNW=lnS:FindFirstChild("HumanoidRootPart")
local p2w=WNW and WNW:FindFirstChild("RageGUI")
local WyQ=p2w and p2w:FindFirstChild("MaxFrame")
WyQ=WyQ and WyQ:FindFirstChild("CurrentFrame")
if WyQ and WyQ:IsA("GuiObject")then return WyQ.Size.X.Scale end
return lnS:GetAttribute("GlistenRageTier")=="normal"and 0.5 or 0
end
local function TuF(o1C)
for KYJ,uIO in ipairs(aBV())do
if B7o(uIO.pos,o1C)<23 then return true end
end
return false
end


xPk.glistenNeeds=function()
if yV7.Glisten==false then return nil end
for qJk,xx1 in ipairs(bGS().list)do
if xx1.p.kind=="glisten"and not xx1.m:GetAttribute("GlistenActivated")then
local uUT=Tjv(xx1.m)
local T7d=xPk.glistenSit==xx1.m
if uUT>=(T7d and 0.12 or 0.5)and not TuF(xx1.pos)then return xx1,uUT end
end
end
xPk.glistenSit=nil
return nil
end
xPk.babysitGlisten=function(O7j)
local o4s=O7j.m
xPk.glistenSit=o4s
local function HMl()
return not yV7.Glisten or iT8()or kAI()or not o4s.Parent or o4s:GetAttribute("GlistenActivated")==true
end
local M8n=os.clock()+30
while FOP and yV7.Autoplay and os.clock()<M8n do
local MTz=bHy()
if not MTz or HMl()then return end
local IAA=u4s(o4s)
local aDw=Tjv(o4s)
if aDw<0.12 or TuF(IAA)then xPk.glistenSit=nil return end
local S1U=(IAA-MTz.Position).Magnitude
local Uvr=fyW(IAA+Vector3.new(0,1.5,0),MTz.Position)
bh8=("Calming Glisten (%d%%)"):format(aDw*100)
if S1U>20 or Uvr then

if not peZ(IAA,Uvr and 8 or 14,function()
return HMl()or(u4s(o4s)-IAA).Magnitude>10
end,16)then task.wait(0.2)end
else
task.wait(0.2)
end
end
end
end







do
local ssC={spot=nil,spotAt=0,logged=nil}
xPk.event=ssC
ssC.goals=function()
local MQj={targets={},sites={}}
for WuF,JhT in ipairs(WMS:GetTagged("DessaGoal"))do
if JhT:IsDescendantOf(workspace)then
local Gt7=EJ9(JhT)
if Gt7 then
local SSJ=JhT:GetAttribute("DessaGoalOwner")
local lDr=SSJ==nil or SSJ==yjf.UserId
if JhT:GetAttribute("DessaGoalStyle")=="Target"or JhT:GetAttribute("DessaProtected")~=nil then
MQj.targets[#MQj.targets+1]={inst=JhT,pos=Gt7}
if lDr and not MQj.ownTarget then MQj.ownTarget=MQj.targets[#MQj.targets]end
else
MQj.sites[#MQj.sites+1]={inst=JhT,pos=Gt7}
if lDr and not MQj.ownSite then MQj.ownSite=MQj.sites[#MQj.sites]end
end
end
end
end
MQj.any=#MQj.targets+#MQj.sites>0
return MQj
end

ssC.active=function()
if not r7d("FloorActive")then return false end
local CQb=ssC.goals()
if CQb.any then return true,CQb end
if xPk.floorActiveAt and os.clock()-xPk.floorActiveAt<2.5 then return false,CQb end

if xPk.isLabs()and#vS5()==0 and#XoC()==0 and r7d()~=nil and(r7d():GetAttribute("ComboRound")==true or r7d():GetAttribute("IceHeadStomp")==true or string.find(tostring(r7d():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
return false,CQb
end
return#vS5()==0 and(r7d("RequiredGenerators")or 0)>0 and not kAI(),CQb
end

ssC.log=function(aHI)
if not yV7.RecordDiagnostics then return end
local btp=tostring(r7d("Message")or"")
local LmW=tostring(r7d("Floor")).."|"..btp
if ssC.logged==LmW then return end
ssC.logged=LmW
local hrk={("%s floor %s msg=%q"):format(os.date("%H:%M:%S"),tostring(r7d("Floor")),btp)}
for GEk,lnk in ipairs(aHI.targets)do hrk[#hrk+1]="  target "..lnk.inst:GetFullName()end
for gfB,XuX in ipairs(aHI.sites)do hrk[#hrk+1]="  site "..XuX.inst:GetFullName().." ("..XuX.inst.ClassName..")"end
local pSk=yjf:FindFirstChildOfClass("PlayerGui")
local Idp={}
for YLC,Shy in ipairs(pSk and pSk:GetChildren()or{})do if Shy:IsA("ScreenGui")and Shy.Enabled then Idp[#Idp+1]=Shy.Name end end
hrk[#hrk+1]="  guis "..table.concat(Idp,",")
rdO.logReport("dandy_events.log",table.concat(hrk,"\n").."\n")
end

local function fRe(cPY,JH0)
local rIR=0
for paq,XyL in ipairs(JH0.targets)do
local Bc2=B7o(cPY,XyL.pos)
if Bc2<70 then rIR+=(70-Bc2)*3 end
end
for HmG,aNs in ipairs(JH0.sites)do
local zYh=B7o(cPY,aNs.pos)
if zYh<35 then rIR+=(35-zYh)*2 end
end
return rIR
end
local function PxM(M78)
local RDV,E1d=UlV,bHy()
if not(RDV and E1d and RDV.room==fxn())then RDV=oe6()end
if not(RDV and E1d)then return nil end
local cM4=ryy(RDV)
if not cM4 then return nil end
local NPI,vvI
for r9Y=1,160 do
local auV,uoH=math.random(0,RDV.w-1),math.random(0,RDV.h-1)
local MTp=uoH*RDV.w+auV
if cM4[MTp]then
local nIg=WQ4(RDV,MTp)
local Aqd=CjQ(nIg,E1d,nil)
if Aqd>-math.huge then
Aqd-=fRe(nIg,M78)


if not vvI or Aqd>vvI then NPI,vvI=nIg,Aqd end
end
end
end
return NPI
end


local function CRP()return#aBV()==0 end
ssC.run=function(TZg)
ssC.log(TZg)
local vc5=bHy()
if not vc5 then return end
if CRP()and TZg.ownTarget and TZg.ownSite then
local lQW,vOh=TZg.ownTarget,TZg.ownSite
local Ssh=bGS().chaser
bh8="Event: leading the marked Twisted to the cage (last toon)"
if Ssh and Ssh.m==lQW.inst then


local tC3,dID=Wt7(vOh.pos-vc5.Position),Wt7(Ssh.pos-vc5.Position)
if tC3.Magnitude>4 and dID.Magnitude>0.5 and tC3.Unit:Dot(dID.Unit)<0.2 and Ssh.d>9 then
K77("flee",0.5)
peZ(vOh.pos,4,function()
local ABw=bGS().chaser
return not ABw or ABw.m~=lQW.inst or ABw.d<8 or r7d("ObjectiveComplete")==true
end)
return
end
VJs()
return
end

if B7o(lQW.pos,vc5.Position)>45 then
peZ(lQW.pos,40,function()return iT8()end)
else
task.wait(0.2)
end
return
end
bh8="Event: staying clear ("..(#TZg.targets>0 and"team is caging a Twisted"or tostring(r7d("Message")or"objective"))..")"
local i4n=os.clock()
local bim=ssC.spot and(hSL(ssC.spot,1.05)~=nil or fRe(ssC.spot,TZg)>60)
if not ssC.spot or bim or i4n-ssC.spotAt>12 then
ssC.spot,ssC.spotAt=PxM(TZg),i4n
end
if ssC.spot and B7o(ssC.spot,vc5.Position)>5 then
peZ(ssC.spot,4,function()return iT8()or not ssC.active()end)
else
task.wait(0.25)
end
end
end


local function FVS()
local aXW=workspace:FindFirstChild("Elevators")
return aXW and aXW:FindFirstChild("Elevator")
end
function xPk.departureSeconds()
local EYq=tostring(r7d("Message")or""):lower():gsub("<[^>]+>","")
local DRE=EYq:match("leaves in%s+(%d+)")or EYq:match("leaving in%s+(%d+)")
if not DRE and kAI()then DRE=EYq:match("closes in%s+(%d+)")end
return tonumber(DRE)
end

function xPk.routeTooLate(Hf4,v4F,Tbc,dXw,YcA)
local ytv,mhx=0,Tbc
for zNi=YcA or 1,#(dXw or{})do
local ub0=dXw[zNi].Position
ytv+=B7o(mhx,ub0)
mhx=ub0
end
ytv+=B7o(mhx,v4F)
local qdp=math.max(1,XWd)
local Sya=math.max(qdp,FXT.runSpeed())
local o0a=math.max(0,(PZP("CurrentStamina")or 0)-3)
local gea=(yV7.SprintBoost or FXT.unlimited(NKt()))and ytv or math.min(ytv,o0a/10*Sya)
local v8f=gea/Sya+(ytv-gea)/qdp
return v8f+2>=Hf4
end
local function hT9()
bh8="Heading to elevator"
local IYm,kPY=FVS(),bHy()
local XHl,S25=IYm and IYm:FindFirstChild("Base"),IYm and IYm:FindFirstChild("Opened")
local bMq=IYm and IYm:FindFirstChild("Positions")
local f3A=bMq and bMq:FindFirstChild("DoorClose")
if not(XHl and kPY)then return end

local elx=S25~=nil and S25.Value==true
local BEs,Mam=IYm:FindFirstChild("ElevatorDoor"),bMq and bMq:FindFirstChild("DoorOpen")
if not elx and BEs and Mam and f3A and BEs:IsA("Model")then
local B6c=BEs:GetPivot().Position
elx=(B6c-Mam.Position).Magnitude+1<(B6c-f3A.Position).Magnitude
end
local dOn=kAI()



if dOn or xPk.departureSeconds()then elx=true end
local Gar=XHl.Position
if not elx and f3A then

local ySj=f3A.Position
local LTV=Wt7(ySj-XHl.Position)
LTV=LTV.Magnitude>0.5 and LTV.Unit or Vector3.new(0,0,-1)
Gar=Vector3.new(ySj.X,XHl.Position.Y,ySj.Z)+LTV*8
end
if elx or B7o(Gar,kPY.Position)>8 then

local function q3t()
local UGq=bHy()
if not UGq or B7o(Gar,UGq.Position)<6 then return end
local XHi=tostring(r7d("Message")or"")
local UKI=r7d("Panic")or r7d("HurryUp")or XHi:lower():find("leaves in",1,true)~=nil
if kAI()or UKI then
local lbh=xPk.departureSeconds()
FXT.deadline=lbh and xPk.routeTooLate(lbh,Gar,UGq.Position,xPk.points,xPk.i)or false
K77("panic",0.5)
end
end

xPk.dangerScale=dOn and 0.35 or 1
local Goa,KMw=false,rdO.generation
local Irs,tBg=false,false
local function pdU()
if not FOP or not yV7.Autoplay or KMw~=rdO.generation then return true end
q3t()
if PZP("InElevator")or(S25 and S25.Value and not elx)then return true end
local f5a=xPk.departureSeconds()
if dOn or f5a then
local KJs=bHy()
if not Irs and f5a and KJs and xPk.routeTooLate(f5a,Gar,KJs.Position,xPk.points,xPk.i)then
Irs=true
xPk.dangerScale=(PZP("CurrentStamina")or 0)<15 and 0.55 or 0.2
bh8="Emergency · Sprinting to elevator"

return true
end


local hmJ,O09,OkO=bGS().chaser,bHy(),xPk.points
if hmJ and O09 and hmJ.d<20 and OkO and xPk.i and OkO[xPk.i]then
local jLI={{Position=O09.Position}}
for aLV=xPk.i,#OkO do jLI[#jLI+1]=OkO[aLV]end
if#jLI>=2 and Nxh(jLI,O09.Position,hmJ.pos,hmJ.d)>0.3 then tBg=true;return true end
end
return false
end
return iT8()
end
local function GAW()
Goa=pdU()
return Goa
end
local cEX=false
if xPk.soloReady()and xPk.soloTweenPoint and os.clock()>=(xPk.retryTravelAt or 0)then

local cVG=bHy()
local J4J=false
if cVG then
local JDN=Gar-cVG.Position
local VWC=JDN.X*JDN.X+JDN.Z*JDN.Z
for iAi,Bp6 in ipairs(bGS().list)do
if not Bp6.recalled and not R0I(Bp6.m,Bp6.p)then
local yx3=VWC>0 and math.clamp(((Bp6.pos.X-cVG.Position.X)*JDN.X+(Bp6.pos.Z-cVG.Position.Z)*JDN.Z)/VWC,0,1)or 0
if B7o(Bp6.pos,cVG.Position+JDN*yx3)<15 then J4J=true break end
end
end
end
if J4J and XHl and f3A then
local Qk5=Wt7(f3A.Position-XHl.Position)
Qk5=Qk5.Magnitude>0.5 and Qk5.Unit or Vector3.new(0,0,-1)
local aoT=Vector3.new(-Qk5.Z,0,Qk5.X)
local WMb={
XHl.Position-Qk5*18,
XHl.Position+aoT*20,
XHl.Position-aoT*20,
}
local pJL,Fr0=nil,-1
for FNO,vhM in ipairs(WMb)do
local WET=hWN(vhM)
if WET>Fr0 then pJL,Fr0=vhM,WET end
end
if pJL and Fr0>14 then
xPk.soloTweenPoint(pJL,GAW,"Flanking elevator",true)
end
end
local uzF=xPk.soloTweenPoint(Gar,GAW,"To elevator",dOn or xPk.departureSeconds()~=nil)
cEX=uzF=="arrived"
end
if not cEX and not Goa then
local WGW=os.clock()
local OFl=false
cEX=peZ(Gar,elx and 2.5 or 6,function()
if GAW()then return true end
local ZyN=bHy()
local SS2=os.clock()
if ZyN and xPk.soloReady()and xPk.soloTweenPoint and B7o(Gar,ZyN.Position)>10
and SS2>=(xPk.retryTravelAt or 0)and SS2-math.max(xPk.lastTweenAt or 0,WGW)>=2.5 then
OFl=true
return true
end
return false
end)
if OFl and not Goa and xPk.soloReady()and xPk.soloTweenPoint then
local NQO=xPk.soloTweenPoint(Gar,GAW,"To elevator",dOn or xPk.departureSeconds()~=nil)
cEX=NQO=="arrived"
end
end
if Irs and Goa and FOP and yV7.Autoplay and KMw==rdO.generation and not PZP("InElevator")then
Goa=false
cEX=peZ(Gar,2.5,GAW)
end

if not cEX and not Goa and FOP and yV7.Autoplay and bHy()and not pdU()and(dOn or not xPk.lastPathOk)and xPk.legClear(bHy(),Gar)then
eJ6({{Position=Gar}})
local YgI=os.clock()+1.5
while os.clock()<YgI and FOP and yV7.Autoplay and xPk.points and not pdU()do task.wait(0.05)end
MRC()
end
if tBg and FOP and yV7.Autoplay and KMw==rdO.generation then
xPk.dangerScale=1
VJs()
end
else
bh8="Waiting by elevator"
end
xPk.dangerScale=1
end

local lNA=Iz3()
local function Syb(tVV)
local pqZ=tVV.ActionText:lower():match("^%s*(%a+)")
return pqZ=="buy"or pqZ=="purchase"
end
local function Mvc()
local w3s={}
local QFP=workspace:FindFirstChild("Elevators")
for qrN,JAC in ipairs(QFP and QFP:GetDescendants()or{})do
if JAC:IsA("ProximityPrompt")and JAC.Enabled and JAC.Parent and Syb(JAC)
and os.clock()>=(lNA[JAC]or 0)then
w3s[#w3s+1]=JAC
end
end
return w3s
end



local AH3={broken=false,snap=nil,floor=nil,who=nil}
rdO.spawn(function()
while FOP do
pcall(function()
local FEj=tonumber(r7d("Floor"))
if AH3.floor and FEj and FEj<AH3.floor then AH3.broken,AH3.who=false,nil end
AH3.floor=FEj or AH3.floor
if not r7d("DandyStoreOpen")then
if AH3.snap then table.clear(lNA)end
AH3.snap=nil
return
end
local kiO={}
for cEc,Db7 in ipairs(iz3:GetPlayers())do
local Bz0=Db7~=yjf and Db7.Character and Db7.Character:FindFirstChild("Inventory")
if Bz0 then
for kVd=1,4 do
local pAq=Bz0:FindFirstChild("Slot"..kVd)
kiO[Db7.Name..":"..kVd]=pAq and tostring(pAq.Value)or"None"
end
end
end
if AH3.snap then
for N6H,eZU in pairs(kiO)do
local aP5=AH3.snap[N6H]
if aP5~=nil and eZU~=aP5 and eZU~="None"and eZU~=""then
if not AH3.broken then sIO("Shop",(N6H:match("^[^:]+")or"?").." bought - shopping is on","Activity")end
AH3.broken,AH3.who=true,N6H
end
end
end
AH3.snap=kiO
end)
task.wait(0.3)
end
end)
local function BtK()
bh8="Shopping"
local YjR=Mvc()[1]
if not YjR then return end
local Y7t,TpC=rdO.generation,workspace:FindFirstChild("Elevators")
local Quh=EJ9(YjR.Parent)
if not(TpC and Quh)then return end
local function hUO()
return not FOP or not yV7.Autoplay or not yV7.Shop or rdO.generation~=Y7t
or not r7d("DandyStoreOpen")or not YjR:IsDescendantOf(TpC)or not YjR.Enabled or not Syb(YjR)
end
lNA[YjR]=os.clock()+4
if not peZ(Quh,math.max(3,YjR.MaxActivationDistance-2),hUO)then return end
task.wait(0.25+math.random()*0.3)
if hUO()then return end
local IKo,i1J=bHy(),EJ9(YjR.Parent)
if not IKo or not i1J or(IKo.Position-i1J).Magnitude>YjR.MaxActivationDistance then return end
lNA[YjR]=math.huge
tBi(YjR.HoldDuration)
task.wait(0.5)
end

local function eOy()
if xPk.soloReady()then return kAI()end
local XTH,JDV=r7d("RequiredGenerators"),r7d("GeneratorsCompleted")
if type(XTH)~="number"or type(JDV)~="number"or XTH<=0 then return false end
local WO4=XTH-JDV
if WO4<=0 then return true end
local yR9=0
for BG1,Gju in ipairs(vS5())do
if Xnz(Gju,"Completed")==false and R6N(Gju)then yR9+=1 end
end
return yR9>=WO4
end


do
local gt5
local tKL=Iz3()


local function iuF()
return xPk.soloReady()and(tonumber(r7d("GeneratorsCompleted"))or 0)==0 and#cCi()>0
end
local rB5={
ichor=0,runStart=0,floorStart=0,lastProgressAt=0,lastProgSum=0,
abilityDone=false,abilityRoom=nil,abilityTriedAt=0,
spotted=Iz3(),spotSkip=Iz3(),capsulesSeen=Iz3(),floorBanked={},
resetting=false,resetNotified=false,
machinesRun=0,floorsRun=0,capsulesRun=0,spotsRun=0,abilitiesRun=0,
estIchorPerMin=0,
}
xPk.grind=rB5
do

local e8D={Cosmo=true,Soulvester=true,Goob=true,Scraps=true,Glisten=true,Ginger=true,Sprout=true}
function rB5.resetRun()
rB5.ichor,rB5.runStart,rB5.floorStart=0,os.clock(),os.clock()
rB5.lastProgressAt,rB5.lastProgSum=os.clock(),0
rB5.abilityDone,rB5.abilityRoom,rB5.abilityTriedAt=false,nil,0
rB5.resetting,rB5.resetNotified=false,false
rB5.machinesRun,rB5.floorsRun,rB5.capsulesRun,rB5.spotsRun,rB5.abilitiesRun=0,0,0,0,0
table.clear(rB5.floorBanked)
table.clear(rB5.spotted)
table.clear(rB5.spotSkip)
table.clear(rB5.capsulesSeen)
end
function rB5.onNewFloor(s42)
local RLn=os.clock()
local QzY=tonumber(r7d("Floor"))or 1
if rB5.runStart<=0 or(QzY==1 and rB5.floorsRun>0)then rB5.resetRun()end
rB5.abilityDone,rB5.abilityRoom,rB5.abilityTriedAt=false,s42,0
rB5.floorStart,rB5.lastProgressAt,rB5.lastProgSum=RLn,RLn,0
rB5.resetting,rB5.resetNotified=false,false
table.clear(rB5.spotted)
table.clear(rB5.spotSkip)
table.clear(rB5.capsulesSeen)
end
function rB5.onMachineDone()
rB5.ichor+=5
rB5.machinesRun+=1
rB5.lastProgressAt=os.clock()
end
function rB5.onCapsule(dyR)
if dyR and rB5.capsulesSeen[dyR]then return end
if dyR then rB5.capsulesSeen[dyR]=true end
rB5.ichor+=2
rB5.capsulesRun+=1
end
function rB5.onFloorCleared(poB)
if not poB or rB5.floorBanked[poB]then return end
rB5.floorBanked[poB]=true
rB5.ichor+=(poB>=16)and 6 or 5
rB5.floorsRun+=1
end
function rB5.onAbility()
if rB5.abilityDone then return end
rB5.abilityDone=true
rB5.ichor+=5
rB5.abilitiesRun+=1
end
function rB5.onSpot(Xqf)
if not Xqf or rB5.spotted[Xqf]then return end
rB5.spotted[Xqf]=true
local MhS=tonumber(r7d("Floor"))or 1
rB5.ichor+=(MhS>=16)and 1.25 or 1
rB5.spotsRun+=1
end
function rB5.updateProgress()
local Zu1=0
for kQo,b9m in ipairs(vS5())do
Zu1+=tonumber(Xnz(b9m,"CurrentAmount"))or 0
end
if Zu1>rB5.lastProgSum+0.5 then
rB5.lastProgSum=Zu1
rB5.lastProgressAt=os.clock()
end
end
function rB5.updateTelemetry()
local wGl=os.clock()
local bky=tonumber(r7d("Floor"))or 1
local Kvh=tonumber(r7d("RequiredGenerators"))or math.max(4,#vS5())
local E33=0
local Kel=fxn()
local vUX=Kel and Kel:FindFirstChild("Items")
for AKT,Hql in ipairs(vUX and vUX:GetChildren()or{})do
if Hql.Name=="ResearchCapsule"or Hql.Name=="ExperimentCapsule"or Hql.Name=="Ichor"or Hql.Name=="IchorPickup"or Hql.Name=="IchorCapsule"then
E33+=1
end
end
local ET1=#XoC()
local rDY=(bky>=16)and 1.25 or 1
local pjd=(bky>=16)and 6 or 5
local JSx=Kvh*5+5+pjd+math.min(E33,4)*2+ET1*rDY

local f73=Kvh*26+22+(bky>10 and(bky-10)*3 or 0)
local CAW=JSx/math.max(0.5,f73/60)
local qZh=(rB5.runStart>0)and math.max(0.25,(wGl-rB5.runStart)/60)or 0.25
local AiU=rB5.ichor/qZh
rB5.estIchorPerMin=CAW
return AiU,CAW,JSx
end
function rB5.summary()
local fbk,IhI=rB5.updateTelemetry()
local wP8=rB5.abilityDone and"Abil OK"or"Abil..."
return("%.1f/m live · ~%.1f/m est · +%g (%s)"):format(fbk,IhI,math.floor(rB5.ichor+0.5),wP8)
end
function rB5.fireFloorAbility()

if rB5.abilityDone or not fc0()then return false end
if PZP("InElevator")or not r7d("FloorActive")then return false end
local WMj=NKt()
if not WMj then return false end
local HlH=tostring(WMj:GetAttribute("ToonName")or"")
if e8D[HlH]then
rB5.abilityDone=true
return false
end
local yvd=WMj:FindFirstChild("Abilities")
local qp7=yvd and yvd:FindFirstChild("Ability1")
if not qp7 then
rB5.abilityDone=true
return false
end
local XPH=qp7:FindFirstChild("CurrentCooldown")
if XPH and XPH.Value>0 then
rB5.onAbility()
return true
end
if os.clock()-rB5.abilityTriedAt<1.2 or rdO.input:GetFocusedTextBox()then return false end
rB5.abilityTriedAt=os.clock()
local Pjc=tonumber(WMj:GetAttribute("HoldAbilityDuration"))or bUI.hold[HlH]
wwM(pCN.UseAbility,(Pjc and Pjc>0)and(Pjc+0.25)or 0.08)
task.delay(0.45,function()
local C0W=NKt()
local OKK=C0W and C0W:FindFirstChild("Abilities")
local t5I=OKK and OKK:FindFirstChild("Ability1")
local Vr8=t5I and t5I:FindFirstChild("CurrentCooldown")
if Vr8 and Vr8.Value>0 then rB5.onAbility()end
end)
RtK="ABSOLUTE GRIND · +5 Ichor ability"
return true
end
function rB5.scanSpots()
local sKl=tostring(yjf and yjf.UserId or"")
for rDd,Slq in ipairs(bGS().list)do
if not rB5.spotted[Slq.m]then
local JwF=sKl~=""and Slq.m:GetAttribute("EncounterCredited_"..sKl)==true
if JwF or Slq.sees or Slq.chasing then
rB5.onSpot(Slq.m)
end
end
end
end
function rB5.trySpotTwisted()
if not xPk.soloReady()or os.clock()-rB5.floorStart>18 then return false end
local Sal,cTP=BKA(),bHy()
if not(Sal and cTP and Sal.Health>1)then return false end
local JHi=os.clock()
local OVp,dPi=nil,50
for oXe,jIF in ipairs(bGS().list)do
if not rB5.spotted[jIF.m]and(rB5.spotSkip[jIF.m]or 0)<=JHi
and not jIF.recalled and not R0I(jIF.m,jIF.p)
and not jIF.p.lethal and jIF.p.kind~="camper"and not jIF.p.zone
and jIF.d>14 and jIF.d<dPi then
OVp,dPi=jIF,jIF.d
end
end
if not OVp then return false end
rB5.spotSkip[OVp.m]=JHi+60
bh8="Grind · Spotting "..OVp.p.name.." (+1 Ichor)"
local dGG=Wt7(cTP.Position-OVp.pos)
local n6H=dGG.Magnitude>0.1 and dGG.Unit or Vector3.new(1,0,0)
local DoK=OVp.pos+n6H*26
local oLg=JHi+1.8
xPk.soloTweenPoint(DoK,function()
rB5.scanSpots()
return not FOP or not yV7.Autoplay or yV7.PlayMode~="AbsoluteGrind"
or os.clock()>oLg or iT8()
or rB5.spotted[OVp.m]==true
end,"Spotting (+1 Ichor)",true)
rB5.scanSpots()
return true
end
function rB5.checkPaceReset()
local BBx=tonumber(r7d("Floor"))or 1
if not xPk.soloReady()or BBx<4 or p4h()<2 or rB5.resetting then return rB5.resetting end
if os.clock()-rB5.lastProgressAt>=60 then
rB5.resetting=true
if not rB5.resetNotified then
rB5.resetNotified=true
sIO("ABSOLUTE GRIND · Pace stalled","Banking floor/encounter Ichor and resetting.","Activity")
end
return true
end
return false
end
end

local function piw()
local A1I,Ucj=BKA(),NKt()
local StS=fxn()
if RtK:sub(1,6)=="Bumped"and os.clock()-(xPk.bumpAt or 0)>3 then RtK=""end
if StS~=gt5 then
gt5,UlV,xPk.retryTravelAt,xPk.lastTweenAt=StS,nil,nil,0
xPk.groundOnly,xPk.recentFlee=nil,nil
rdO.hidingInProp,rdO.tweenNoclip,rdO.tweenNoclipUntil=false,false,nil
xPk.event.spot,xPk.primedSince,xPk.finishElev=nil,nil,nil
xPk.skateGoal,xPk.skateGoalAt,xPk.skateJumpAt=nil,nil,nil
xPk.exitedElevator,xPk.elevIdling,xPk.elevWaitAt,xPk.elevExitStarted=false,false,nil,nil
table.clear(ftj)
table.clear(Ven)
table.clear(tKL)
table.clear(SDV)
if xPk.gifts and xPk.gifts.resetQuota then xPk.gifts.resetQuota()end
if xPk.grind and xPk.grind.onNewFloor then xPk.grind.onNewFloor(StS)end
end

for w8M,XRO in ipairs(bGS().list)do
if not tKL[XRO.m]then

if not yV7.MonsterAlerts or sIO(XRO.p.name,XRO.p.note,"Threat")~=false then tKL[XRO.m]=true end
end
end
local vds=A1I~=nil and A1I.Health>0
if CoJ()then return end


if yV7.Autoplay and vds and StS and Ucj.Parent==b7i()and r7d("FloorActive")and EsD()then
bh8,RtK="Leaving generator","Still on the machine: stopping again"
PGn()
return
end
if not yV7.Autoplay then
bh8,RtK="Paused",""
elseif yV7.Shop and AH3.broken and r7d("DandyStoreOpen")and vds and#Mvc()>0 then
BtK()
elseif not(vds and Ucj.Parent~=nil and Ucj.Parent==b7i()and StS)then
bh8=vds and"Waiting for floor"or"Dead / spectating"
MRC()
if not r7d("DandyStoreOpen")then table.clear(lNA)end
elseif not r7d("FloorActive")then
xPk.exitedElevator,xPk.elevWaitAt,xPk.elevExitStarted,xPk.floorActiveAt=false,nil,nil,nil
bh8="Waiting in elevator"
local Emj=os.clock()
if Emj>=(xPk.elevIdleAt or 0)then
xPk.elevIdleAt=Emj+3.5+math.random()*4.0
local rgu=workspace:FindFirstChild("Elevators")
local SDY=rgu and rgu:FindFirstChild("Elevator")
local NEQ=SDY and SDY:FindFirstChild("ElevatorHitBox")
local jHQ=bHy()
if NEQ and NEQ:IsA("BasePart")and jHQ and not rdO.input:GetFocusedTextBox()then
local p7O=math.max(1.5,NEQ.Size.X*0.5-2.5)
local a4E=math.max(1.5,NEQ.Size.Z*0.5-2.5)
local rBV=(math.random()*2-1)*p7O
local bMJ=(math.random()*2-1)*a4E
local JBn=NEQ.CFrame:PointToWorldSpace(Vector3.new(rBV,0,bMJ))
xPk.elevIdling=true
eJ6({{Position=Vector3.new(JBn.X,jHQ.Position.Y,JBn.Z)}})
end
end
elseif(function()
xPk.floorActiveAt=xPk.floorActiveAt or os.clock()
if xPk.elevIdling then
xPk.elevIdling=false
MRC()
end
if xPk.exitedElevator or kAI()or xPk.departureSeconds()then return false end
if xPk.elevExitStarted and os.clock()-xPk.elevExitStarted>4.5 then
xPk.exitedElevator=true
return false
end
local dUX=bHy()
if not dUX then return false end
local c7m=workspace:FindFirstChild("Elevators")
local qXK=c7m and c7m:FindFirstChild("Elevator")
local G3Q=qXK and qXK:FindFirstChild("ElevatorHitBox")
local DCc=false
if G3Q and G3Q:IsA("BasePart")then
local Gse=G3Q.CFrame:PointToObjectSpace(Vector3.new(dUX.Position.X,G3Q.Position.Y,dUX.Position.Z))
DCc=math.abs(Gse.X)<=G3Q.Size.X*0.5+1.5 and math.abs(Gse.Z)<=G3Q.Size.Z*0.5+1.5
end
if PZP("InElevator")or DCc then return true end
xPk.exitedElevator=true
return false
end)()then

local NSh=workspace:FindFirstChild("Elevators")
local c10=NSh and NSh:FindFirstChild("Elevator")
local rmf=c10 and c10:FindFirstChild("Base")
local XHO=c10 and c10:FindFirstChild("ElevatorHitBox")
local kV0=c10 and c10:FindFirstChild("Positions")
local nWo=kV0 and kV0:FindFirstChild("DoorClose")
local lwh=kV0 and kV0:FindFirstChild("DoorOpen")
local frS=c10 and c10:FindFirstChild("ElevatorDoor")
local MBF=bHy()
local Q7z=true
if frS and frS:IsA("Model")and lwh and nWo then
local drd=frS:GetPivot().Position
Q7z=(drd-lwh.Position).Magnitude<=(drd-nWo.Position).Magnitude+1
end
if not Q7z then
xPk.elevWaitAt=xPk.elevWaitAt or os.clock()
if os.clock()-xPk.elevWaitAt<2.0 then
bh8="Waiting for elevator door"
MRC()
return
end
end
if rmf and nWo and MBF then
bh8="Exiting elevator"
xPk.elevExitStarted=xPk.elevExitStarted or os.clock()
local SO6=Wt7(nWo.Position-rmf.Position)
SO6=SO6.Magnitude>0.5 and SO6.Unit or Vector3.new(0,0,-1)
local AxI=Vector3.new(nWo.Position.X,MBF.Position.Y,nWo.Position.Z)+SO6*12
eJ6({{Position=AxI}})
task.wait(0.1)
else
xPk.exitedElevator=true
end
elseif PZP("InElevator")and eOy()then
bh8="Waiting in elevator"
MRC()
elseif(kAI()or xPk.departureSeconds())and not PZP("InElevator")then
if yV7.PlayMode=="AbsoluteGrind"and kAI()and xPk.grind then
xPk.grind.onFloorCleared(tonumber(r7d("Floor"))or 1)
end


local JA7=bGS()
if JA7.chaser and JA7.chaseD<18 and not xPk.departureSeconds()then VJs()else hT9()end
elseif yV7.PlayMode=="AbsoluteGrind"and xPk.grind and(function()
xPk.grind.updateProgress()
xPk.grind.scanSpots()
RtK=xPk.grind.summary()
if not xPk.grind.abilityDone then xPk.grind.fireFloorAbility()end
return xPk.grind.checkPaceReset()
end)()then

bh8="Grind · Banking & resetting"
local gt3
for v1Z,srx in ipairs(bGS().list)do
if not R0I(srx.m,srx.p)and(not gt3 or srx.d<gt3.d)then gt3=srx end
end
if gt3 then
if xPk.soloReady()and xPk.soloTweenPoint then
xPk.soloTweenPoint(gt3.pos,function()return not FOP or not yV7.Autoplay or yV7.PlayMode~="AbsoluteGrind"end,"Resetting run",true)
else
eJ6({{Position=gt3.pos}})
end
end
return
elseif yV7.PlayMode=="Distractor"and A1I.Health>1 and tGe()then
return
elseif iT8()or(os.clock()<(xPk.leaveFleeUntil or 0)and bGS().nearest<math.max(yV7.FleeRange*1.3,35))then
VJs()
elseif xPk.groundOnly and os.clock()<xPk.groundOnly.settleUntil and A1I.FloorMaterial==Enum.Material.Air then
bh8="Waiting for landing"
elseif os.clock()<(bUI.holdingUntil or 0)then
bh8="Using ability"
MRC()
elseif yV7.PlayMode~="AbsoluteGrind"and xPk.gifts.level()==1 and not(xPk.gifts.needMachine and#cCi()>0)and xPk.gifts.run()then
return
elseif yV7.PlayMode=="AbsoluteGrind"and xPk.gifts.urgent()and xPk.gifts.run()then
return
elseif yV7.PlayMode=="AbsoluteGrind"and xPk.grind and xPk.grind.trySpotTwisted()then
return
elseif cBD()and qXX()then
FJd(cBD())
elseif xPk.event.active()then
local SJt,rRp=xPk.event.active()
xPk.event.run(rRp or xPk.event.goals())
elseif xPk.glistenNeeds()then
xPk.babysitGlisten((xPk.glistenNeeds()))
elseif yV7.PlayMode~="AbsoluteGrind"and(xPk.gifts.level()<=2 or not iuF())and not(xPk.gifts.needMachine and#cCi()>0)and xPk.gifts.run()then
return
elseif xPk.isLabs()and#vS5()==0 and#XoC()==0 and r7d()~=nil and(r7d():GetAttribute("ComboRound")==true or r7d():GetAttribute("IceHeadStomp")==true or string.find(tostring(r7d():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
bh8="Skating Score Attack"
local M2Q=bHy()
if M2Q and StS then
local LHl=os.clock()

if not xPk.skateGoal or B7o(xPk.skateGoal,M2Q.Position)<8 or LHl>=(xPk.skateGoalAt or 0)then
local YUX=StS:FindFirstChild("Waypoints")
local Fal=YUX and YUX:GetChildren()or{}
local OMQ
for IZo=1,6 do
if#Fal>0 then
local MKb=Fal[math.random(#Fal)]
local JkK=EJ9(MKb)
if JkK and B7o(JkK,M2Q.Position)>18 then OMQ=JkK;break end
end
end
if not OMQ then
local hFS=math.random()*math.pi*2
local eTU=28+math.random()*18
OMQ=Vector3.new(M2Q.Position.X+math.cos(hFS)*eTU,M2Q.Position.Y,M2Q.Position.Z+math.sin(hFS)*eTU)
end
xPk.skateGoal=OMQ
xPk.skateGoalAt=LHl+3.5+math.random()*1.5
eJ6({{Position=OMQ}})
end

local IXU=Wt7(M2Q.AssemblyLinearVelocity).Magnitude
if IXU>10 and LHl>=(xPk.skateJumpAt or 0)and not rdO.input:GetFocusedTextBox()then
xPk.skateJumpAt=LHl+1.1+math.random()*0.7
wwM(Enum.KeyCode.Space,0.06)
end
end
elseif eOy()then
hT9()
else
if Ucj:GetAttribute("ToonName")=="Vee"then bUI.tryUse()end
local XCc=yV7.Items and tX5()
if XCc then
xPk.routeItem=XCc
Tc1(XCc)
xPk.routeItem=nil
else
local gMl,ULH,kaU,hNt=gKB()
local bsY=yV7.PlayMode=="Survivalist"and 180 or 300
if not gMl then
bh8=xPk.primedSince and"Waiting for the team (last machine is primed)"or(#vS5()>0 and"Re-routing to a machine"or"No machines yet")
elseif ULH>=bsY then
G6E(gMl,kaU)
else
xPk.machineReasonText=hNt
xPk.routeTarget=gMl
local WSh=tostring(gMl:GetAttribute("MinigameType")or""):lower()
xPk.routeTitle=WSh:find("treadmill",1,true)and"Treadmill"or(gMl==yey()and"Elevator machine"or"Machine")
kmU(gMl)
xPk.machineReasonText,xPk.routeTarget,xPk.routeTitle,xPk.routeItem=nil,nil,nil,nil
end
end
end
end
local function LKL()
local vnY=rdO.generation
local AdK,nKh=nil,0
while FOP and rdO.generation==vnY do
local pDm,Fqo=pcall(piw)
if not pDm then
rdO.fault("Planner",Fqo)
xPk.machineReasonText,xPk.routeTarget,xPk.routeTitle,xPk.routeItem=nil,nil,nil,nil
xPk.fleeing,xPk.dangerScale,xPk.noPfs=false,1,false
MRC()
if Fqo~=AdK or os.clock()-nKh>10 then
warn("[Vee's Controller] Planner",Fqo)
AdK,nKh=Fqo,os.clock()
end
end
task.wait(0.1)
end
end
local Leq,WLc,BgK,dJx=NKt(),fxn(),yV7.Autoplay,fc0()
local U8M=rdO.input:GetFocusedTextBox()~=nil
function rdO.checkContext()
if not FOP then return end
local NLm,xIJ,Zbb,az0=NKt(),fxn(),yV7.Autoplay,fc0()
local n5Q=rdO.input:GetFocusedTextBox()~=nil
if NLm==Leq and xIJ==WLc and Zbb==BgK and az0==dJx and n5Q==U8M then return end
Leq,WLc,BgK,dJx,U8M=NLm,xIJ,Zbb,az0,n5Q
rdO.generation+=1
if not Zbb then xPk.retryTravelAt=nil end
xPk.machineReasonText,xPk.routeTarget,xPk.routeTitle,xPk.routeItem=nil,nil,nil,nil
rdO.cancelTrip()
rdO.clearWalls()
rdO.cancel(rdO.planner)
rdO.planner=nil
MRC()
yjs(false)
rdO.resetBoost()
rdO.releaseInputs()
eqq=0
FXT.on,FXT.mode,FXT.untilT,FXT.panicUntil=false,"none",0,nil
FXT.saving,FXT.deadline=false,false
xPk.fleeing,xPk.dangerScale,xPk.noPfs=false,1,false
xPk.plannedGoal,xPk.plannedPath,xPk.jukeSpot=nil,nil,nil
xPk.sideUntil,xPk.deadIn,xPk.rekeyN,xPk.rekeyHold=nil,0,0,nil
if not U8M then rdO.planner=rdO.spawn(LKL)end
end
p94(rsq.Heartbeat:Connect(rdO.checkContext))
if not U8M then rdO.planner=rdO.spawn(LKL)end
end


rdO.spawn(function()
local aLW=false
local function viL()
local NMI,U86,sUs,hZ4=0,0,0,0
for Ymv,nH6 in ipairs(iz3:GetPlayers())do
local ioL=(b7i()and b7i():FindFirstChild(nH6.Name))or nH6.Character
local SRf=ioL and ioL:FindFirstChildOfClass("Humanoid")
if SRf and SRf.Health>0 and(not b7i()or ioL.Parent==b7i())then
NMI+=1
local vHY=math.max(0,tonumber(ioL:GetAttribute("BonusHearts"))or 0)
local CQ8=math.max(1,SRf.MaxHealth-vHY)
local p9N=math.max(0,CQ8-SRf.Health)
hZ4+=p9N
if p9N>0 then U86+=1 end
if SRf.Health<=1 then sUs+=1 end
end
end
return NMI,U86,sUs,hZ4
end
local function phs(EwW)
local KeV=tostring(EwW.Name or"")
if EwW:IsA("StringValue")then KeV=KeV.." "..tostring(EwW.Value or"")end
for ZB3,YNx in ipairs({"Title","DisplayName","Description","Desc"})do
local rEQ=EwW:GetAttribute(YNx)
if type(rEQ)=="string"then KeV=KeV.." "..rEQ end
end
return KeV:lower()
end
local function xTU(wwr)

if wwr:find("extra heart",1,true)or wwr:find("max heart",1,true)or wwr:find("spare heart",1,true)then
return false
end
if wwr:find("firstaid",1,true)or wwr:find("first aid",1,true)or wwr:find("medkit",1,true)
or wwr:find("heal all",1,true)or wwr:find("medical",1,true)or wwr:find("mending",1,true)
or wwr:find("restore",1,true)or(wwr:find("heal",1,true)and(wwr:find("team",1,true)or wwr:find("toon",1,true)or wwr:find("all",1,true)or wwr:find("heart",1,true)))
or(wwr:find("bandage",1,true)and wwr:find("all",1,true))then
return true
end
return false
end
local function sV9(AOc)
if yV7.PreferFreshLegs then
for Bl5,ZgA in ipairs(AOc)do
if ZgA.Name=="RunningOnFumes"or ZgA.Name=="FreshLegs"
or(ZgA:IsA("StringValue")and ZgA.Value=="Fresh Legs")then
return ZgA
end
end
end
local efp,yiR,oad,f0X=viL()
local IeG=f0X>=3 or yiR>=2 or(oad>=1 and efp<=2)or(efp>0 and yiR>=math.ceil(efp*0.5))
local Ujy,nAo={},{}
for cim,Z8O in ipairs(AOc)do
local dn1=phs(Z8O)
if xTU(dn1)then
if IeG then
Ujy[#Ujy+1]=Z8O
else
nAo[#nAo+1]=Z8O
end
else
Ujy[#Ujy+1]=Z8O
end
end
local A6d=#Ujy>0 and Ujy or nAo
return A6d[math.random(#A6d)]
end
while FOP do
pcall(function()
local Gi0=r7d()
local G7O=Gi0 and Gi0:FindFirstChild("CardVote")
if not r7d("CardVoting")or(G7O and G7O:GetAttribute("Announcement"))then
aLW=false
elseif yV7.Autoplay and yV7.CardVote and not aLW and G7O then
local mBn=G7O:GetChildren()
if#mBn>0 then
aLW=true
local uf8=rdO.generation
task.wait(1+math.random()*1.5)
local Nk0=qdP:FindFirstChild("Events")
Nk0=Nk0 and Nk0:FindFirstChild("CardVoteEvent")
mBn=G7O:GetChildren()
if FOP and yV7.Autoplay and yV7.CardVote and uf8==rdO.generation and Nk0 and r7d("CardVoting")
and H1S:FindFirstChild("CardVote")==G7O and not G7O:GetAttribute("Announcement")and#mBn>0 then
Nk0:FireServer(sV9(mBn))
else
aLW=false
end
end
end
end)
task.wait(0.25)
end
end)




do
local function OrQ(XUJ,diU)
if not FOP or not yV7.CloseAds or XUJ.Name~="TemporaryPopUp"or not XUJ:IsA("GuiObject")
or not XUJ:IsDescendantOf(diU)then return end
local HBA=XUJ:FindFirstAncestor("PopUpLayer")
if not(HBA and HBA:IsA("ScreenGui"))and not WMS:HasTag(XUJ,"PopUp")then return end
local lNz=XUJ:FindFirstChild("ExitButton",true)
if lNz and lNz:IsA("GuiButton")then XUJ:Destroy()end
end
rdO.spawn(function()
while FOP do
local WT0,M7c=pcall(function()
local J2i=yjf:FindFirstChildOfClass("PlayerGui")
if not J2i or not yV7.CloseAds then return end
for FlE,WqI in ipairs(J2i:GetChildren())do
if WqI.Name=="PopUpLayer"then
for zgt,ZJ8 in ipairs(WqI:GetDescendants())do
if ZJ8.Name=="TemporaryPopUp"then OrQ(ZJ8,J2i)end
end
end
end
for uFO,c13 in ipairs(WMS:GetTagged("PopUp"))do OrQ(c13,J2i)end
end)
if not WT0 then rdO.fault("Vee ads",M7c)end
task.wait(0.2)
end
end)
end







do
local function oKU()
if rdO.travelTween or YHy()or JFT()or CoJ()or EsD()or GID()then return true end
local BZK=bGS()
return BZK.chaser~=nil or BZK.seen or BZK.nearest<40
end


local pSw,fOj,xHH=0,0,0
local WBV=rdO.support.power
local Iqa={}
local function eX0(i6D,nnA)
Iqa[i6D]=true
rdO.support.power=false
rdO.fault(i6D,nnA or"Unavailable")
end
local function Umv(pJb)
if not Iqa[pJb]then return end
Iqa[pJb]=nil
if not next(Iqa)then rdO.support.power=WBV end
end
local function b4R(Xg6)
return rsq:Set3dRenderingEnabled(Xg6)
end
local function aww()
local TDC,s04=pcall(function()return rsq:Is3dRenderingEnabled()end)
if TDC and type(s04)=="boolean"then OWU.previousRender=s04
else eX0("3D rendering","Could not read the previous state.")end
local qxF,bBW=pcall(getfpscap)
if qxF and type(bBW)=="number"and bBW>=0 and bBW<math.huge and type(setfpscap)=="function"then
OWU.previousCap=bBW
else eX0("FPS cap","Could not preserve the previous cap.")end
OWU.applied=true
end
local function g3m(Io9,toc)
if OWU.cap==Io9 or toc<pSw then return end
local EVH,njE=pcall(setfpscap,Io9)
if EVH and njE~=false then OWU.cap,OWU.changedCap=Io9,true;Umv("FPS cap")
else
pSw=toc+1
eX0("FPS cap",njE)
end
end
OWU.restore=function()
if not OWU.applied then return end
local c12=os.clock()
if FOP and c12<fOj then return end


for BZU=1,(FOP and 1 or 2)do
if OWU.changedRender then
local ZCT,QS1=pcall(b4R,OWU.previousRender)
if ZCT and QS1~=false then OWU.changedRender=false end
end
if OWU.changedCap then
local dnw,Kmk=pcall(setfpscap,OWU.previousCap)
if dnw and Kmk~=false then OWU.changedCap=false end
end
if not OWU.changedCap and not OWU.changedRender then
Umv("Low power")
if OWU.previousCap~=nil and OWU.cap~=nil then Umv("FPS cap")end
OWU.applied,OWU.cap=false,nil
OWU.previousRender,OWU.previousCap=nil,nil
pSw,fOj,xHH=0,0,0
return
end
end
if not FOP then error("Could not restore low power settings.")end
fOj=c12+1
eX0("Low power","Restoration failed. Retrying.")
end
rdO.spawn(function()
while FOP do
local NYY,Fqd=pcall(function()
if not yV7.TrueAFK then OWU.restore()return end
local EVY=os.clock()
if not OWU.applied or EVY-xHH>1 or fOj>0 then
if not OWU.applied then aww()end
xHH,fOj=EVY,0
if OWU.previousRender~=nil then
local rH0,hUF=pcall(b4R,false)
if rH0 and hUF~=false then OWU.changedRender=true;Umv("3D rendering")
else eX0("3D rendering",hUF)end
end
OWU.cap=nil
end
if OWU.previousCap~=nil and EVY>=pSw then
g3m(oKU()and yV7.BoostFps or yV7.AFKFps,EVY)
end
end)
if not NYY then eX0("Low power",Fqd)end
task.wait(NYY and 0.05 or 1)
end
end)
end


Dcx="overlays"
local oRa=Instance.new("Folder")
rdO.espFolder=oRa
oRa.Name="DandyHubESP"
local bsV=pcall(function()
oRa.Parent=(type(gethui)=="function"and gethui())or game:GetService("CoreGui")
end)
rdO.support.esp=bsV and oRa.Parent~=nil
if not bsV then warn("[Vee's Controller] The client did not allow the world overlay.")end
local O64={}

local function SS5(aPY)
if not aPY.cone then return end
for vRT,thP in ipairs(aPY.cone)do thP:Destroy()end
aPY.cone=nil
aPY.coneKey=nil
end
local function pH5(RaF)
local VfJ=O64[RaF]
if VfJ then
if VfJ.hl then VfJ.hl:Destroy()end
if VfJ.ring then VfJ.ring:Destroy()end
SS5(VfJ)
if VfJ.bb then VfJ.bb:Destroy()end
O64[RaF]=nil
end
end

local function TuJ(Beo,xJS)
local s93=O64[Beo]


if s93 and(s93.hl.Parent~=oRa or(s93.bb and(s93.bb.Parent~=oRa or s93.t.Parent~=s93.bb))
or(s93.ring and s93.ring.Parent~=oRa)
or(s93.cone and s93.cone[1]and s93.cone[1].Parent~=oRa))then
pH5(Beo)
s93=nil
end
if not s93 then
local wTU=Instance.new("Highlight")
wTU.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
wTU.FillTransparency,wTU.OutlineTransparency=0.75,0.1
s93={hl=wTU,whole=Beo:IsA("Model")or Beo:IsA("BasePart")}
wTU.Adornee=s93.whole and Beo or xJS
wTU.Parent=oRa
O64[Beo]=s93
end
local z3y=s93.whole and Beo or xJS
if s93.hl.Adornee~=z3y then s93.hl.Adornee=z3y end
if not s93.hl.Enabled then s93.hl.Enabled=true end
s93.part=xJS
if s93.bb and s93.bb.Adornee~=xJS then s93.bb.Adornee=xJS end
if s93.bb and yV7.EspLabels and not yV7.LockIn then
if not s93.bb.Enabled then s93.bb.Enabled=true end
if not s93.t.Visible then s93.t.Visible=true end
end
if yV7.EspLabels and not yV7.LockIn and not s93.bb then
local JNB=Instance.new("BillboardGui")
JNB.Size,JNB.StudsOffset=UDim2.fromOffset(190,36),Vector3.new(0,4,0)
JNB.AlwaysOnTop,JNB.Adornee,JNB.MaxDistance=true,xJS,1500
local t8M=Instance.new("TextLabel")
t8M.Size,t8M.BackgroundTransparency=UDim2.fromScale(1,1),1
t8M.Font,t8M.TextSize=Enum.Font.GothamMedium,12
t8M.TextColor3=s93.color or Color3.new(1,1,1)
t8M.TextStrokeTransparency=0.45
t8M.Parent=JNB
JNB.Parent=oRa
s93.bb,s93.t=JNB,t8M
elseif(not yV7.EspLabels or yV7.LockIn)and s93.bb then
s93.bb:Destroy()
s93.bb,s93.t,s93.text=nil,nil,nil
end
return s93
end
local function Hao(EO1,zBf,dpm,BXf)
if not dpm then
if EO1.ring then EO1.ring:Destroy()EO1.ring=nil end
return
end
if EO1.ring and not EO1.ring.Visible then EO1.ring.Visible=true end
if not EO1.ring then
local rfV=Instance.new("CylinderHandleAdornment")
rfV.AlwaysOnTop,rfV.ZIndex,rfV.Transparency=false,0,0.82
rfV.CFrame=CFrame.Angles(math.rad(90),0,0)*CFrame.new(0,0,2.6)
rfV.Height=0.15
rfV.Parent=oRa
EO1.ring=rfV
elseif EO1.radius==dpm and EO1.ringColor==BXf and EO1.ring.Adornee==zBf then
return
end
EO1.radius,EO1.ringColor=dpm,BXf
EO1.ring.Adornee,EO1.ring.Radius,EO1.ring.InnerRadius,EO1.ring.Color3=zBf,dpm,math.max(0,dpm-0.6),BXf
end

local function i09(cCl,esx,Oty,ikT,RYO)
if not Oty or Oty<=0 then
SS5(cCl)
return
end
local yEP=math.acos(math.clamp(ikT or 0.2,-0.99,0.99))
local f8k=("%s:%.1f:%.2f"):format(tostring(esx),Oty,yEP)
if cCl.cone and cCl.coneKey==f8k and cCl.coneColor==RYO then return end
local oYa=6
local KSC=2+oYa
if not cCl.cone then
cCl.cone={}
for azI=1,KSC do
local sGe=Instance.new("LineHandleAdornment")
sGe.AlwaysOnTop,sGe.ZIndex,sGe.Transparency,sGe.Thickness=false,0,0.72,2
sGe.Parent=oRa
cCl.cone[azI]=sGe
end
end
cCl.coneKey,cCl.coneColor=f8k,RYO
local nqh=-2.6
local WST=CFrame.new(0,nqh,0)*CFrame.Angles(0,yEP,0)
local mVM=CFrame.new(0,nqh,0)*CFrame.Angles(0,-yEP,0)
local jol,YJw=cCl.cone[1],cCl.cone[2]
jol.Adornee,jol.CFrame,jol.Length,jol.Color3=esx,WST,Oty,RYO
YJw.Adornee,YJw.CFrame,YJw.Length,YJw.Color3=esx,mVM,Oty,RYO
for tqn=1,oYa do
local Zo4=-yEP+(tqn-1)*(2*yEP/oYa)
local O20=-yEP+tqn*(2*yEP/oYa)
local xlJ=Vector3.new(math.sin(Zo4)*Oty,nqh,-math.cos(Zo4)*Oty)
local mkC=Vector3.new(math.sin(O20)*Oty,nqh,-math.cos(O20)*Oty)
local GB9=cCl.cone[2+tqn]
GB9.Adornee=esx
GB9.CFrame=CFrame.lookAt(xlJ,mkC)
GB9.Length=(mkC-xlJ).Magnitude
GB9.Color3=RYO
end
end
local function s8v(m0M,lmz,hEz)
if m0M.color~=lmz then
if m0M.color==nil then

m0M.hl.FillColor,m0M.hl.OutlineColor=lmz,lmz
else
QK7:Create(m0M.hl,TweenInfo.new(0.25),{FillColor=lmz,OutlineColor=lmz}):Play()
end
m0M.color=lmz
if m0M.t then m0M.t.TextColor3=lmz end
end
if m0M.t and m0M.text~=hEz then m0M.text=hEz m0M.t.Text=hEz end
end
local roE={}

local function zJy(QY7,XvM,oCp)
if roE[QY7]~=nil then return end

roE[QY7]=false
if not XvM then return end
local QOL=O64[QY7]
local ZHD=QOL and QOL.part
if not ZHD or not(ZHD==QY7 or ZHD:IsDescendantOf(QY7))then
ZHD=QY7:IsA("BasePart")and QY7 or QY7:FindFirstChildWhichIsA("BasePart",true)
end
if ZHD then
roE[QY7]=true
s8v(TuJ(QY7,ZHD),XvM,yV7.EspLabels and oCp)
end
end



rdO.pickupNames={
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
local function XyC(B5o)
local wMs=yV7.EspTapeSupplies and yV7.ColTapeSupplies
local OcL=yV7.EspChristmas and yV7.ColChristmas
for pXZ,j03 in ipairs(WMS:GetTagged("Christmas26Token"))do
if j03:IsDescendantOf(workspace)then
local cJi=j03:FindFirstChild("TapeHolder")or j03:FindFirstChild("PaintBucket")or j03:FindFirstChild("Twine")
if cJi then roE[j03]=false end
local Pxm=cJi or j03
if Pxm.Name=="TapeHolder"then
zJy(Pxm,wMs,"Tape Supplies")
else
zJy(Pxm,OcL,Pxm.Name=="PaintBucket"and"Paint Supplies"or(Pxm.Name=="Twine"and"Twine"or"Christmas token"))
end
end
end
for oem,ker in ipairs(WMS:GetTagged("Ornament"))do
if ker:IsDescendantOf(workspace)then
zJy(ker,OcL,"Ornament")
end
end
local function Ovo(RH0)
local GVr=B5o:FindFirstChild(RH0)
if not GVr then return end
for A6u,UrD in ipairs(GVr:GetChildren())do
if roE[UrD]~=nil then continue end
local SCO=UrD.Name
if SCO=="TapeHolder"or SCO=="Tape Supplies"or SCO=="Wrapping Tape"then
zJy(UrD,wMs,"Tape Supplies")
elseif SCO=="Ornament"or SCO=="OrnamentCollectibleItem"then
zJy(UrD,OcL,"Ornament")
elseif RH0=="Christmas26Presents"then
zJy(UrD,OcL,"Present")
elseif SCO=="ChristmasCookie"then
zJy(UrD,OcL,"Christmas Cookie")
elseif RH0=="HolidayPickups"or SCO=="PaintBucket"or SCO=="Twine"then
zJy(UrD,OcL,rdO.pickupNames[SCO]or SCO)
elseif yV7.EspItems then
zJy(UrD,yV7.ColItem,rdO.pickupNames[SCO]or SCO)
end
end
end
Ovo("Items")
Ovo("HolidayPickups")
if OcL then Ovo("Christmas26Presents")end
end



do
local HfC={
twisted=Color3.fromHex("DFA9A4"),generator=Color3.fromHex("AAC4DC"),
ornament=Color3.fromHex("FF97BA"),ichor=Color3.fromHex("93A5FF"),rare=Color3.fromHex("69E4FF"),
machine=Color3.fromHex("32FFD1"),lethal=Color3.fromHex("FF2347"),
pebble=Color3.fromHex("FF941F"),glisten=Color3.fromHex("CB8AFF"),
chase=Color3.fromHex("FF644E"),special=Color3.fromHex("FFCA4D"),
}
local bWq=Color3.fromHex("F5FFFD")
local itW,A6j,NO0=nil,nil,0
local function DNM(T1S,FJr,dlr,MIo)
local XW0=TuJ(T1S,FJr)
roE[T1S]=true
if XW0.focus==dlr and XW0.urgent==MIo then return end
XW0.focus,XW0.urgent=dlr,MIo
local whu=XW0.hl
whu.FillColor=HfC[dlr]
whu.OutlineColor=(dlr=="machine"or MIo)and bWq or HfC[dlr]
local l9u=dlr=="twisted"or dlr=="generator"
whu.OutlineTransparency=l9u and 0.2 or 0
if l9u then whu.FillTransparency=0.82
elseif dlr=="ornament"or dlr=="ichor"or dlr=="rare"then whu.FillTransparency=0.66
else whu.FillTransparency=dlr=="machine"and 0.22 or(MIo and 0.29 or(dlr=="lethal"and 0.37 or 0.52))end
end


local ud1={Rare=true,VeryRare=true,UltraRare=true,Common=false,Uncommon=false}
local inc={
Bandage=true,JumperCable=true,AirHorn=true,Jawbreaker=true,BonBon=true,
ChristmasCookie=true,DandyEasterEggs=true,DandyCorn=true,BallOfWax=true,
Cobweb=true,AlarmClock=true,GlitterGlue=true,HealthKit=true,PopBottle=true,
ChocolateBox=true,SmokeBomb=true,EjectButton=true,Valve=true,ExtraHeart=true,
}
local Vxs=setmetatable({},{__mode="k"})
local function eIL(jms,m0B)
local FYW=jms:GetAttribute("Rarity")or jms:GetAttribute("ItemRarity")
if FYW and ud1[FYW]~=nil then return ud1[FYW]end
local WkX=m0B and m0B:FindFirstChild(jms.Name)
if not WkX or not WkX:IsA("ModuleScript")then return inc[jms.Name]end
local Hj3=Vxs[WkX]
if Hj3~=nil then return Hj3 end
local FPg,Qqf=pcall(require,WkX)
local EAK=FPg and type(Qqf)=="table"and ud1[Qqf.Rarity]
if not FPg or type(Qqf)~="table"or EAK==nil then EAK=inc[jms.Name]==true end
Vxs[WkX]=EAK
return EAK
end
local OXf={
Ornament="ornament",OrnamentCollectibleItem="ornament",ResearchCapsule="ichor",
ExperimentCapsule="ichor",Ichor="ichor",IchorPickup="ichor",IchorCapsule="ichor",
}
local YPI={Ornament="ornament",ResearchCapsule="ichor",ExperimentCapsule="ichor",IchorPickup="ichor"}
local function Pmt(pLk,fo0,CrB)
if roE[pLk]~=nil or pLk.Name=="FakeCapsule"or pLk:GetAttribute("GigiHoardProp")then return end
fo0=fo0 or OXf[pLk.Name]
if not fo0 and eIL(pLk,CrB)then fo0="rare"end
if not fo0 or not pLk.Parent then return end
local MSd=O64[pLk]
local OfX=MSd and MSd.part
if not OfX or not(OfX==pLk or OfX:IsDescendantOf(pLk))then
OfX=pLk:IsA("BasePart")and pLk or pLk:FindFirstChildWhichIsA("BasePart",true)
end
if OfX then DNM(pLk,OfX,fo0,false)end
end
local function aCX(KS7)
local cJl=qdP:FindFirstChild("ItemModules")
for n3Y,m0u in pairs(YPI)do
for e0Q,gaF in ipairs(WMS:GetTagged(n3Y))do
if gaF:IsDescendantOf(workspace)then Pmt(gaF,m0u,cJl)end
end
end
for DeW,TbQ in ipairs({"Items","HolidayPickups"})do
local YzB=KS7:FindFirstChild(TbQ)
if YzB then
for qAJ,kBM in ipairs(YzB:GetChildren())do Pmt(kBM,nil,cJl)end
end
end
end



local function POf(pws,FRn)
local v7i,Z59=nil,math.huge
local nxq,f6m=xPk.machineStyle()
local MPk=p4h()>1 and yey()
for TnA,mss in ipairs(cCi())do
local mKc=ASl(mss)
if not mKc then continue end
local oyP=mKc.Position
local VH2=RYK(oyP)
if VH2>=300 then continue end
local RkA=uhn(mss)
local bV5=MPk==mss and xPk.finishElev~=mss
if bV5 and RkA>=0.5 then continue end
local tkr=Wnq[mss]
local fv6=tkr and FRn-tkr.at<4 and tkr.len or B7o(pws.Position,oyP)
local tHs=nxq(mss,oyP,fv6,VH2,RkA,hiU(oyP))
if bV5 and not f6m.prime then tHs+=400 end
if tHs<Z59 then v7i,Z59=mss,tHs end
end
return v7i
end
local function Tzq(kZB,L7l,NAS,W5j)
if not r7d("FloorActive")or r7d("Panic")or p4h()<=0 then return end
local jbP=L7l:FindFirstChild("Generators")
if not jbP then return end
local Uf9=NAS:FindFirstChild("Decoding")
local OQy=Uf9 and Uf9.Value
if typeof(OQy)=="Instance"and OQy.Parent==jbP and Xnz(OQy,"Completed")==false then
return OQy,Nyf(OQy)
end
local VXa=xPk.routeTarget
if VXa and VXa.Parent==jbP and Xnz(VXa,"Completed")==false then
if Mhj(VXa)then return VXa,Nyf(VXa)end
if not R6N(VXa)then
local BuN=ASl(VXa)
if BuN and RYK(BuN.Position)<300 then return VXa,BuN end
end
end
if A6j~=L7l or W5j>=NO0 or(itW and
(itW.Parent~=jbP or Xnz(itW,"Completed")~=false or R6N(itW)))then
A6j,NO0=L7l,W5j+0.85
itW=POf(kZB,W5j)
end
if itW then
local cUT=ASl(itW)
if cUT and RYK(cUT.Position)<300 then return itW,cUT end
itW=nil
end
end
local function ywN(xiy,yRn,bm2,NDy,Jqa)
if yRn.lethal or yRn.kind=="lethal"then return"lethal"end
if yRn.kind=="glisten"or yRn.name=="Glisten"then return"glisten"end
if yRn.name=="Pebble"or xiy.Name=="PebbleMonster"then return"pebble"end
if NDy then return"chase"end
if bm2>80 or(tonumber(xiy:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return end
local TK6=GD8[xiy]
if yRn.kind=="fast"or(yRn.kind=="gourdy"and(tonumber(xiy:GetAttribute("GourdyRagePercent"))or 0)>=75)
or(TK6 and Jqa-TK6.at<1.5 and yRn.kind~="basic")then return"special"end
end
function rdO.resetFocus()
itW,A6j,NO0=nil,nil,0
end
function rdO.paintFocus(KCT,UZ5)
local J5R,j4Y=NKt(),os.clock()
if not J5R or not fc0()then rdO.resetFocus();return end
for c8o,CiH in ipairs(XoC())do
local J2A=CiH:FindFirstChild("HumanoidRootPart")
if J2A then
local QGM=(J2A.Position-KCT.Position).Magnitude
local IYI=QGM<50 and rdO.lockedBy(CiH,J5R)
local KTZ=ywN(CiH,EJd(CiH),QGM,IYI,j4Y)
DNM(CiH,J2A,KTZ or"twisted",IYI)
end
end
local IlN,isC=Tzq(KCT,UZ5,J5R,j4Y)
for alv,v0Q in ipairs(vS5())do
if Xnz(v0Q,"Completed")==false then
local u5g=v0Q==IlN and isC or Nyf(v0Q)
if u5g then DNM(v0Q,u5g,v0Q==IlN and"machine"or"generator",false)end
end
end
aCX(UZ5)
end
end




function rdO.paintPartialRigs(sMz,jxf)
if not sMz then return end
for vX9,TWk in ipairs(sMz:GetChildren())do
if roE[TWk]or not rdO.rosterMember(TWk)then continue end
local LRM=EJd(TWk)
if not LRM.known then continue end
local QKa=TWk.PrimaryPart
if not QKa or not QKa:IsDescendantOf(TWk)then QKa=TWk:FindFirstChild("Head")end
if not QKa or not QKa:IsA("BasePart")then
local TOa=O64[TWk]and O64[TWk].part
QKa=TOa and TOa:IsDescendantOf(TWk)and TOa or TWk:FindFirstChildWhichIsA("BasePart",true)
end
if QKa and TWk.Parent==sMz then
roE[TWk]=true
local SQw=TuJ(TWk,QKa)
local EFJ=yV7.EspLabels and("%s  %d st"):format(LRM.name,math.floor(B7o(QKa.Position,jxf.Position)))
s8v(SQw,yV7.ColMonster,EFJ)
if SQw.ring then Hao(SQw,QKa,nil)end
if SQw.cone then SS5(SQw)end
end
end
end

local function a00()
local y7d=yV7.LockIn and yV7.ESP and rdO.lockedBy~=nil
if rdO.focusActive~=y7d then
rdO.focusActive=y7d
rdO.resetFocus()
for aHX in pairs(O64)do pH5(aHX)end
end
if not yV7.ESP and not next(O64)then return end
table.clear(roE)
local RLi,AtV=bHy(),fxn()
if y7d and RLi and AtV then
rdO.paintFocus(RLi,AtV)
elseif yV7.ESP and RLi and AtV then
if yV7.EspMonsters then
local icp=rdO.rosterFor(AtV)
for EMG,Le0 in ipairs(bGS().list)do
local GVV=icp and Le0.m.Parent==icp and rdO.rosterMember(Le0.m)and Le0.m:FindFirstChild("HumanoidRootPart")
if GVV and GVV:IsA("BasePart")then
roE[Le0.m]=true
local qHm=GD8[Le0.m]
local AYu=(Le0.chasing or(qHm and os.clock()-qHm.at<1.5))and yV7.ColChase or yV7.ColMonster
local ZNy
if yV7.EspLabels then
local Svs={}
if Le0.huntsMe then Svs[#Svs+1]="HUNTING YOU"elseif Le0.ordered then Svs[#Svs+1]="ORDERS"elseif Le0.recalled then Svs[#Svs+1]="recalled"end
if Le0.chasing then Svs[#Svs+1]="CHASING"
elseif Le0.busy then
local alr=Le0.target
Svs[#Svs+1]="after "..tostring(alr and(alr:GetAttribute("ToonName")or alr.Name)or"?")
elseif Le0.sees then Svs[#Svs+1]="sees you"end
if qHm and os.clock()-qHm.at<1.5 then Svs[#Svs+1]="ABILITY"
elseif Le0.p.cd>0 and Le0.p.kind~="basic"then
local IOn=qHm and(qHm.at+Le0.p.cd-os.clock())or 0
if IOn>0 then Svs[#Svs+1]=("cd %ds"):format(math.ceil(IOn))end
end
if Le0.p.kind=="gourdy"then Svs[#Svs+1]=("rage %d%%"):format(tonumber(Le0.m:GetAttribute("GourdyRagePercent"))or 0)end
if Le0.p.kind=="lethal"then Svs[#Svs+1]="LETHAL"end
ZNy=("%s  %d st"):format(Le0.p.name,math.floor(Le0.d))
if#Svs>0 then ZNy..="\n"..table.concat(Svs," · ")end
end
local cAf=TuJ(Le0.m,GVV)
s8v(cAf,AYu,ZNy)
local rN9=yV7.EspVision and not R0I(Le0.m,Le0.p)
local pQW,scf,aAx
if rN9 then pQW,scf,aAx=usL(Le0.m,Le0.p)end
local hpi=pQW and Le0.d<pQW*2.2
Hao(cAf,GVV,hpi and scf or nil,AYu)
i09(cAf,GVV,hpi and pQW or nil,aAx,AYu)
end
end
rdO.paintPartialRigs(icp,RLi)
end
if yV7.EspGens then
for zED,dWX in ipairs(vS5())do
local caA=Nyf(dWX)
if caA and Xnz(dWX,"Completed")==false then
roE[dWX]=true
local GKy
if yV7.EspLabels then
local BiS,rRt=Xnz(dWX,"CurrentAmount"),Xnz(dWX,"RequiredAmount")
local pT0=BiS and rRt and rRt>0 and math.floor(math.clamp(BiS/rRt,0,1)*100)
GKy=("Machine %s  %d st"):format(pT0 and(pT0.."%")or"-",math.floor(B7o(caA.Position,RLi.Position)))
end
s8v(TuJ(dWX,caA),yV7.ColGen,GKy)
end
end
end
if yV7.EspItems or yV7.EspTapeSupplies or yV7.EspChristmas then
XyC(AtV)
end
if yV7.EspToons then
for zpb,G4V in ipairs(tnG())do
local AAi=G4V:FindFirstChild("HumanoidRootPart")
local kGt=G4V:FindFirstChildOfClass("Humanoid")
if G4V~=NKt()and AAi and AAi:IsA("BasePart")and kGt and kGt.Health>0 then
roE[G4V]=true
local zy8=yV7.EspLabels and("%s  %d♥"):format(G4V:GetAttribute("ToonName")or G4V.Name,kGt.Health)
s8v(TuJ(G4V,AAi),yV7.ColToon,zy8)
end
end
end
end
for cHW in pairs(O64)do
if not roE[cHW]then pH5(cHW)end
end
table.clear(roE)
end
rdO.spawn(function()
while FOP and bsV do
local tDz,TGC=pcall(a00)
if not tDz then rdO.fault("Overlays",TGC)UDn.DandyHubEspError=TGC end
task.wait(0.15)
end
end)



do
local naX=game:GetService("Lighting")
local oQX={
Ambient=Color3.fromRGB(200,200,200),OutdoorAmbient=Color3.fromRGB(200,200,200),
Brightness=2,ExposureCompensation=0,GlobalShadows=false,
FogEnd=100000,FogStart=99999,
}
local kZN={Density=0,Haze=0,Glare=0}
local NL3,NU4=false,{}
local function O73(oly)
local Dhw=NU4[oly]
if not Dhw then return end
NU4[oly]=nil
for XyO,HUK in ipairs(Dhw.connections)do HUK:Disconnect()end
for GiX,gtc in pairs(Dhw.original)do
pcall(function()
if oly[GiX]==Dhw.targets[GiX]then oly[GiX]=gtc end
end)
end
end
local function uko(jY7,Ryy)
if NU4[jY7]then return end
local P0d={original={},connections={},targets=Ryy}
NU4[jY7]=P0d
for j2O,qHG in pairs(Ryy)do
local function S3p()
if NU4[jY7]~=P0d then return end
local oqp=jY7[j2O]
if oqp~=qHG then
P0d.original[j2O]=oqp
jY7[j2O]=qHG
end
end
table.insert(P0d.connections,jY7:GetPropertyChangedSignal(j2O):Connect(S3p))
S3p()
end
end
local function dZy(A8l)
if NL3 and A8l.Parent==naX and A8l:IsA("Atmosphere")then uko(A8l,kZN)end
end
function rdO.setFullbright(MUZ)
if MUZ==NL3 then return end
NL3=MUZ
if NL3 then
uko(naX,oQX)
for L5z,UMg in ipairs(naX:GetChildren())do dZy(UMg)end
else
for AEg in pairs(NU4)do O73(AEg)end
end
end
p94(naX.ChildAdded:Connect(dZy))
p94(naX.ChildRemoved:Connect(O73))
end



do
local Fqv=100
local yUw=game:GetService("GuiService")


local lJ3={
box=Color3.fromRGB(42,42,46),slot=Color3.fromRGB(52,52,57),
edge=Color3.fromRGB(10,10,12),text=Color3.new(1,1,1),
fill=Color3.fromRGB(104,104,112),dim=Color3.fromRGB(170,170,176),
red=Color3.fromRGB(255,96,96),
}
local rI1,aD2=lJ3.text,lJ3.red
local function oyv(Hhm,fPb)return Hhm and Hhm:FindFirstChild(fPb)end
local function y1S(tlv)
return tlv and(tlv:IsA("TextLabel")or tlv:IsA("TextButton"))and tlv.Text:gsub("<[^>]*>","")or""
end
local function GZk(Ukf,F2x)
local hRd=Instance.new("UICorner")
hRd.CornerRadius,hRd.Parent=UDim.new(0,8),Ukf
if F2x then
local zIo=Instance.new("UIStroke")
zIo.ApplyStrokeMode,zIo.Thickness=Enum.ApplyStrokeMode.Border,3
zIo.Color,zIo.Parent=lJ3.edge,Ukf
end
end
local function PPR(Kru,vTn,Od8)
local ytg=Instance.new("TextLabel")
ytg.Name,ytg.Archivable,ytg.Active=vTn,false,false
ytg.AutoLocalize=false
if vTn=="LockInText"then GZk(ytg,true)end
ytg.BackgroundColor3,ytg.BackgroundTransparency=lJ3.box,Od8 and 0 or 1
ytg.TextColor3,ytg.Font=rI1,Enum.Font.FredokaOne
ytg.BorderSizePixel,ytg.Text,ytg.TextScaled=0,"",true
ytg.TextWrapped,ytg.RichText=false,false
local Ksr=Instance.new("UITextSizeConstraint")
Ksr.MinTextSize,Ksr.MaxTextSize,Ksr.Parent=1,16,ytg
ytg.Parent=Kru
return ytg
end
local function mSv(zJa,M1b)
local Wm7=Instance.new("Frame")
Wm7.Name,Wm7.Active,Wm7.ClipsDescendants=M1b,false,true
Wm7.BorderSizePixel,Wm7.BackgroundColor3,Wm7.BackgroundTransparency=0,lJ3.box,0.08
if M1b~="LockIn"then GZk(Wm7,true)end
Wm7.Parent=zJa
return Wm7
end
local function jnn(GnP,H4k)
if GnP.Text~=H4k then GnP.Text=H4k end
end

local function dmy(Lxe,zYt)
local Lv7=qdP
for o4L in Lxe:gmatch("[^.]+")do Lv7=oyv(Lv7,o4L)end
local oG8=type(zYt)=="string"and zYt~=""and oyv(Lv7,zYt)
local A0e=oG8 and oG8:IsA("ModuleScript")and rdO.definition(oG8)
return A0e or nil
end
local function GI4(kLA,g2F,YZk)
local zPW=dmy(kLA,g2F)
local bzM=zPW and zPW[YZk or"Icon"]
return type(bzM)=="string"and bzM or""
end
local function wx8(Nej,noC)
local lqX=Nej:GetAttribute("MaskToon")
local MIX=type(lqX)=="string"and lqX~=""and lqX or tostring(Nej:GetAttribute("ToonName")or"")
local RrB=GI4("SharedData.TowerData",MIX,"AbilityIcon")
if RrB==""then RrB=GI4("SharedData.TowerData",(MIX:gsub("[%s&]",""):gsub("And","")),"AbilityIcon")end
if RrB~=""then return RrB end
for Gc0,ZSg in ipairs(noC:GetDescendants())do
if ZSg:IsA("ImageLabel")and ZSg.Name=="Icon"and ZSg.Image~=""then return ZSg.Image end
end
return""
end
local function yNR(UqC)
local LlP,eCm=oyv(UqC,"ScreenGui"),oyv(UqC,"HUD")
for f5c,OlM in ipairs({oyv(oyv(LlP,"Menu"),"Hearts")or false,
oyv(LlP,"HealthFrame")or false,oyv(eCm,"LeftStatus")or false})do
for sjY,kI1 in ipairs(OlM and OlM:GetDescendants()or{})do
if kI1:IsA("ImageLabel")and kI1.Image~=""and kI1.Name:match("^Heart%d*$")then return kI1.Image end
end
end
end
local function tju(aBu,QlZ)
local F7C=Instance.new("ImageLabel")
F7C.Name,F7C.Archivable,F7C.Active=QlZ,false,false
F7C.BackgroundTransparency,F7C.BorderSizePixel=1,0
F7C.ScaleType,F7C.Parent=Enum.ScaleType.Fit,aBu
return F7C
end
local function C1W(kfg,FBy)
if kfg.Image~=FBy then kfg.Image=FBy end
kfg.Visible=FBy~=""
end



local function nrX(vT5,txx)
if(tonumber(vT5:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local sMP=oyv(vT5,"ChasingValue")
local f6i=sMP and sMP:IsA("ObjectValue")and sMP.Value
if f6i then
if f6i~=txx and f6i~=yjf then return false end
local GzX=oyv(vT5,"Chasing")
return vT5:GetAttribute("Chasing")==true or(GzX and GzX:IsA("BoolValue")and GzX.Value==true)or false
end
return vT5:GetAttribute("DessaHuntTarget")==yjf.Name
end
rdO.lockedBy=nrX
local function lB9(u6Q,xiV)
if u6Q.alert~=xiV.alert then return u6Q.alert end
if u6Q.d~=xiV.d then return u6Q.d<xiV.d end
return u6Q.name<xiV.name
end
local function UDE(KAb,tMK,h4M)
local vY3,t0R=0,0
for Enn,kOi in ipairs(XoC())do
local HwI=(u4s(kOi)-h4M).Magnitude
if HwI<=Fqv then
vY3+=1
local mQ3=KAb[vY3]or{}
mQ3.name,mQ3.d=EJd(kOi).name,HwI
mQ3.icon=GI4("MonsterData",kOi.Name)
mQ3.alert=HwI<50 and nrX(kOi,tMK)
if mQ3.alert then t0R+=1 end
KAb[vY3]=mQ3
end
end
for gfy=#KAb,vY3+1,-1 do KAb[gfy]=nil end
if vY3>1 then table.sort(KAb,lB9)end
return t0R
end




local vKj={
Inventory={Margin={Slots={Slot1=1,Slot2=2,Slot3=3,Slot4=4}}},
Ability={AbilityButton="Ability",Trinkets=true},
}
local MqP={
HUD={LeftStatus=true,RightControls=vKj},
ScreenGui={HealthFrame=true,AbilityIcon=true,TrinketSlot1=true,TrinketSlot2=true,
Menu={Stamina=true,Hearts=true,Inventory=vKj.Inventory,Tapes=true,Trinkets=true}},
}

local DRU={}
local function gg4(gq0)
local RPP=DRU[gq0]
if RPP then return RPP.normal end
return gq0.Visible
end

local function pM9(EcH,jY9,R3z,hI0)
if type(jY9)=="number"then
local PzE=oyv(hI0,"Slot"..jY9)
local txn=PzE and PzE.Value
if not txn or txn==""or txn=="None"then return"","",false end
txn=tostring(txn)
local evy=oyv(EcH,"Charges")
local E46=evy and gg4(evy)and y1S(evy)or""
local fe8=GI4("ItemModules",txn)
if fe8==""then return"",txn:gsub("(%l)(%u)","%1 %2"),false end
return fe8,E46,false
end
local BeQ=EcH:GetAttribute("state")
local Skw=y1S(oyv(oyv(EcH,"Cooldown"),"Label"))
local WPR=wx8(R3z,EcH)
if BeQ=="Cooldown"and Skw~=""then return WPR,Skw,true end
if BeQ and BeQ~="Ready"then return WPR,tostring(BeQ),true end
return WPR,WPR==""and"Ability"or"",false
end

local Vyj
local function BMT(wRM)
if wRM.closed then return end
wRM.closed=true
for lNi,PB7 in ipairs(wRM.links)do PB7:Disconnect()end
for RUi,uft in pairs(wRM.children)do BMT(uft)end
for UeJ,cL5 in ipairs(wRM.created)do cL5:Destroy()end
if wRM.button then wRM.owner.buttons[wRM.button]=nil end
for UAL,OUh in ipairs(wRM.changes)do
if DRU[OUh.o]==OUh then DRU[OUh.o]=nil end
pcall(function()
if OUh.o[OUh.key]==OUh.value then OUh.o[OUh.key]=OUh.normal end
end)
end
end
local function HA7(mwl)
return{owner=mwl,children={},links={},changes={},created={}}
end
local function K5p(j9a,dvm,y9n)
table.insert(j9a.links,dvm:Connect(function(...)
if j9a.closed then return end
local NH5,PZ6=pcall(y9n,...)
if not NH5 then
yV7.LockIn=false
rdO.stopLockIn()
rdO.fault("Lock In",PZ6)
end
end))
end
local function Di4(Vje,yom,y5M,vY1)
local DCt={o=yom,key=y5M,normal=yom[y5M],value=vY1}
table.insert(Vje.changes,DCt)
K5p(Vje,yom:GetPropertyChangedSignal(y5M),function()
if yom[y5M]~=vY1 then
DCt.normal=yom[y5M]
yom[y5M]=vY1
end
end)
yom[y5M]=vY1
return DCt
end


local function tGr(wrf,O4I)
if O4I:IsA("GuiObject")then DRU[O4I]=Di4(wrf,O4I,"Visible",false)end
end
local function fuX(Vyn)
for cje,nI5 in ipairs(Vyn:GetChildren())do
if(nI5.Name=="LockInText"and nI5:IsA("TextLabel")or nI5.Name=="LockInScale"and nI5:IsA("UIScale"))
and not nI5.Archivable then nI5:Destroy()end
end
end
local function Caf(N6t,scx,Tu3,qZ6)
if scx:IsA("GuiObject")then fuX(scx)end
if Tu3==true then tGr(N6t,scx);return end
local Mv6=type(Tu3)~="table"
if Mv6 and not scx:IsA("GuiButton")then return end
if qZ6 and scx:IsA("GuiObject")then
Di4(N6t,scx,"BackgroundTransparency",1)
if scx:IsA("ImageButton")or scx:IsA("ImageLabel")then Di4(N6t,scx,"ImageTransparency",1)end
if scx:IsA("TextButton")or scx:IsA("TextLabel")then
Di4(N6t,scx,"TextTransparency",1)
Di4(N6t,scx,"TextStrokeTransparency",1)
end
end
if Mv6 then
local AcA=PPR(scx,"LockInText",true)
AcA.AnchorPoint,AcA.Position=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5)
AcA.Visible,AcA.ZIndex=false,scx.ZIndex+1
N6t.button=scx
local PgO,z1S=tju(AcA,"Art"),PPR(AcA,"Note")
PgO.Position,PgO.Size=UDim2.fromScale(0.08,0.08),UDim2.fromScale(0.84,0.84)
z1S.ZIndex,PgO.ZIndex=AcA.ZIndex+2,AcA.ZIndex+1
z1S.TextStrokeTransparency=0
if type(Tu3)=="number"then AcA:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
N6t.owner.buttons[scx]={key=Tu3,label=AcA,art=PgO,note=z1S,
limit=z1S:FindFirstChildOfClass("UITextSizeConstraint")}
table.insert(N6t.created,AcA)
end
local function Rfa(N3K)
if N6t.children[N3K]or N3K.Name=="Template"or N3K.Parent~=scx then return end
if N3K.Name=="LockInText"then
local OxQ=N6t.owner.buttons[scx]
if OxQ and N3K~=OxQ.label and N3K:IsA("TextLabel")and not N3K.Archivable then N3K:Destroy()end
return
end
local ma8=not Mv6 and Tu3[N3K.Name]
local J3F
if qZ6 and N3K:IsA("Folder")then


J3F=HA7(N6t.owner)
N6t.children[N3K]=J3F
Caf(J3F,N3K,{},true)
elseif qZ6 and N3K:IsA("UIStroke")then
J3F=HA7(N6t.owner)
N6t.children[N3K]=J3F
Di4(J3F,N3K,"Enabled",false)
elseif ma8 and(N3K:IsA("GuiObject")or N3K:IsA("ScreenGui"))then
J3F=HA7(N6t.owner)
N6t.children[N3K]=J3F
Caf(J3F,N3K,ma8,N3K:IsA("GuiObject")and ma8~=MqP.ScreenGui.Menu)
elseif qZ6 and N3K:IsA("GuiObject")and(Mv6 or not N3K:IsA("GuiButton"))then
J3F=HA7(N6t.owner)
N6t.children[N3K]=J3F
tGr(J3F,N3K)
end
end
K5p(N6t,scx.ChildAdded,Rfa)
K5p(N6t,scx.ChildRemoved,function(GxV)
local bYn=N6t.children[GxV]
if bYn then BMT(bYn);N6t.children[GxV]=nil end
end)
for WV4,ktF in ipairs(scx:GetChildren())do Rfa(ktF)end
end




local function CNK(Kt5)
local q0S,r0s=Kt5.Name,Kt5.Parent
if not r0s then return false end
if q0S:sub(1,10)=="GiftToast_"then return true end
if q0S=="CheerSlot"or q0S=="HoverZone"then return r0s.Name=="Christmas26Cheer"end
if q0S=="Topbar"then return r0s.Name=="HUD"end
return false
end
local function r9Q(zvt,LU1)
local E6b=HA7(zvt.owner)
zvt.children.clutter=E6b
local function act(TSa)
if E6b.children[TSa]or not TSa:IsA("GuiObject")or not CNK(TSa)then return end
local Q8L=HA7(zvt.owner)
E6b.children[TSa]=Q8L
tGr(Q8L,TSa)
end
K5p(E6b,LU1.DescendantAdded,act)
K5p(E6b,LU1.DescendantRemoving,function(SlT)
local qle=E6b.children[SlT]
if qle then BMT(qle);E6b.children[SlT]=nil end
end)
for kuv,OXz in ipairs(LU1:GetDescendants())do act(OXz)end
end

local function t6B(ha7)
local LVK=HA7(nil)
LVK.owner,LVK.pg,Vyj=LVK,ha7,LVK
LVK.buttons,LVK.list,LVK.rows={},{},{}


for Ibp,ANo in ipairs(ha7:GetChildren())do
if ANo.Name=="VeesLockIn"and ANo:IsA("ScreenGui")and ANo:GetAttribute("VeeOverlay")==true then
ANo:Destroy()
end
end
local S2E=Instance.new("ScreenGui")
LVK.gui=S2E
table.insert(LVK.created,S2E)
S2E.Name,S2E.Archivable,S2E.ResetOnSpawn="VeesLockIn",false,false
S2E:SetAttribute("VeeOverlay",true)
S2E.DisplayOrder,S2E.ZIndexBehavior=rdO.gui.DisplayOrder-1,Enum.ZIndexBehavior.Sibling
S2E.IgnoreGuiInset=true
pcall(function()
S2E.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
S2E.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None
end)
S2E.Parent=ha7
local Qel=mSv(S2E,"LockIn")
Qel.BackgroundTransparency,Qel.ZIndex=1,0
Qel.Size=UDim2.fromScale(1,1)
LVK.layer=Qel
Qel.Visible=false

local function ot3(DfO,WIB,D2n,Hp7,rHk,NZ0,dzY)
local lti=mSv(DfO,WIB)
lti.Position,lti.Size=UDim2.fromOffset(D2n,Hp7),UDim2.fromOffset(rHk,NZ0)
if dzY then lti:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
return lti
end
local function P64(XWW,os4,nwq,WRO,c5c,PUL,gCY)
local bzF=PPR(XWW,os4)
bzF.Position,bzF.Size=UDim2.fromOffset(nwq,WRO),UDim2.fromOffset(c5c,PUL)
bzF:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=gCY
bzF.TextStrokeTransparency=0.4
return bzF
end
LVK.status=Instance.new("Frame")
LVK.status.Name,LVK.status.Active,LVK.status.BackgroundTransparency="Status",false,1
LVK.status.AnchorPoint,LVK.status.Size=Vector2.new(0,1),UDim2.fromOffset(386,106)
LVK.status.Parent=Qel
LVK.scale=Instance.new("UIScale")
LVK.scale.Parent=LVK.status
local s1Y=ot3(LVK.status,"Tapes",0,0,114,60)
LVK.tapeArt=tju(s1Y,"Art")
LVK.tapeArt.Position,LVK.tapeArt.Size=UDim2.fromOffset(8,13),UDim2.fromOffset(36,34)
LVK.tapes=P64(s1Y,"Count",46,9,62,42,36)
LVK.heartBox,LVK.hearts=ot3(LVK.status,"Hearts",118,0,156,60),{}
LVK.staminaBox=ot3(LVK.status,"Stamina",0,64,274,42)
LVK.fill=Instance.new("Frame")
LVK.fill.Name,LVK.fill.BorderSizePixel,LVK.fill.BackgroundColor3="Fill",0,lJ3.fill
LVK.fill.Parent=LVK.staminaBox
GZk(LVK.fill)
LVK.stamina=P64(LVK.staminaBox,"Value",10,5,254,32,28)
LVK.stamina.TextXAlignment,LVK.stamina.ZIndex=Enum.TextXAlignment.Left,2
LVK.trinkets={}
for QRn=1,2 do
local RzH=ot3(LVK.status,"Trinket"..QRn,280+(QRn-1)*55,54,51,51,true)
local ImZ=tju(RzH,"Art")
ImZ.Position,ImZ.Size=UDim2.fromOffset(6,6),UDim2.fromOffset(39,39)
LVK.trinkets[QRn]=ImZ
end

LVK.top=Instance.new("Frame")
LVK.top.Name,LVK.top.Active,LVK.top.BackgroundTransparency="FloorBar",false,1
LVK.top.AnchorPoint,LVK.top.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,4)
LVK.top.Size=UDim2.fromOffset(480,72)
LVK.top.Visible=false
LVK.top.Parent=Qel
LVK.topScale=Instance.new("UIScale")
LVK.topScale.Parent=LVK.top
LVK.floor=P64(LVK.top,"Floor",0,0,480,20,19)
LVK.pill=ot3(LVK.top,"Objective",0,22,480,26,true)
local Vkr=Instance.new("UIGradient")
Vkr.Rotation=90
Vkr.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(150,150,150))
Vkr.Parent=LVK.pill
LVK.objective=P64(LVK.pill,"Value",10,2,460,22,19)
LVK.message=P64(LVK.top,"Message",0,51,480,21,17)
LVK.floor.TextStrokeTransparency,LVK.message.TextStrokeTransparency=0,0
LVK.radar=mSv(Qel,"Nearby")
LVK.radar.AnchorPoint=Vector2.new(1,0)
LVK.head=PPR(LVK.radar,"Heading",true)
LVK.head.Font=Enum.Font.FredokaOne
GZk(LVK.head)
LVK.headLimit=LVK.head:FindFirstChildOfClass("UITextSizeConstraint")
local vzY=Instance.new("ScrollingFrame")
vzY.Name,vzY.BorderSizePixel,vzY.BackgroundTransparency="Twisteds",0,1
vzY.ScrollingDirection,vzY.ScrollBarThickness=Enum.ScrollingDirection.Y,3
vzY.ScrollBarImageColor3,vzY.ClipsDescendants=rI1,true
vzY.Parent,LVK.scroll=LVK.radar,vzY
Caf(LVK,ha7,MqP,false)
r9Q(LVK,ha7)
return LVK
end
local function HT1(CL5,bqH)
while CL5 and CL5~=bqH do
if CL5:IsA("GuiObject")and not CL5.Visible then return false end
if CL5:IsA("ScreenGui")and not CL5.Enabled then return false end
CL5=CL5.Parent
end
return CL5==bqH
end
local function EHk(urV,dm1,hVB,pFd,AaZ)
urV.scale.Scale=math.clamp(math.min(pFd/1100,AaZ/620),0.55,1.35)
urV.status.Position=UDim2.new(0,10,1,-10)
local zXT=oyv(oyv(H1S,"PlayerStats"),yjf.Name)
local Wdv=oyv(zXT,"SurvivalPoints")
C1W(urV.tapeArt,GI4("ItemModules","Tape"))
jnn(urV.tapes,tostring(Wdv and Wdv.Value or"-"))
urV.heartImage=urV.heartImage or yNR(urV.pg)
local z2H=math.clamp(math.floor(hVB.MaxHealth),0,10)
local zEZ=math.min(44,math.floor(146/math.max(1,z2H)))
for slA=1,z2H do
local yG1=urV.hearts[slA]
if not yG1 then
yG1={art=tju(urV.heartBox,"Heart"),glyph=PPR(urV.heartBox,"Glyph")}
yG1.glyph:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=48
urV.hearts[slA]=yG1
end
local W6J,CYx=UDim2.fromOffset(8+(slA-1)*zEZ,math.floor((60-zEZ)/2)),slA<=hVB.Health
yG1.art.Position,yG1.art.Size=W6J,UDim2.fromOffset(zEZ-2,zEZ)
yG1.glyph.Position,yG1.glyph.Size=W6J,UDim2.fromOffset(zEZ-2,zEZ)
C1W(yG1.art,urV.heartImage or"")
yG1.art.ImageTransparency=CYx and 0 or 0.8
yG1.glyph.Visible=not urV.heartImage
jnn(yG1.glyph,"♥")
yG1.glyph.TextTransparency=CYx and 0 or 0.8
end
for fEX=#urV.hearts,z2H+1,-1 do
local VwZ=table.remove(urV.hearts)
VwZ.art:Destroy()
VwZ.glyph:Destroy()
end
urV.heartBox.BackgroundColor3=hVB.Health<=1 and Color3.fromRGB(120,36,40)or lJ3.box
local F6T=yV7.SprintBoost or FXT.unlimited(dm1)
local Dz1,CY6=PZP("CurrentStamina")or 0,PZP("Stamina")or 0
local T26=F6T and 1 or CY6>0 and math.clamp(Dz1/CY6,0,1)or 0
urV.fill.Size=UDim2.fromScale(T26,1)
urV.fill.Visible=T26>0
jnn(urV.stamina,F6T and"Stamina: INF"or("Stamina: %d/%d"):format(Dz1,CY6))
local gJ4=oyv(dm1,"Trinkets")
for CAQ=1,2 do
local mpK=oyv(gJ4,"Trinket"..CAQ)
local Pe3=mpK and mpK.Value or dm1:GetAttribute("EquippedTrinket"..CAQ)
C1W(urV.trinkets[CAQ],GI4("SharedData.TrinketData",Pe3 and tostring(Pe3)))
end
end


local function YPk(oeb,svw)
local IgR=oyv(oyv(oeb.pg,"HUD"),"Topbar")
oeb.top.Visible=IgR~=nil and gg4(IgR)
if not oeb.top.Visible then return end
oeb.topScale.Scale=math.min(math.clamp(svw/900,0.7,1.35),svw*0.56/480)
local function Keh(UE3)
local voD=IgR:FindFirstChild(UE3,true)
local sED=voD and(y1S(voD))or""

local Oub=voD~=nil and sED~=""and voD.TextTransparency<1
while Oub and voD~=IgR do
if voD:IsA("GuiObject")and not voD.Visible then Oub=false end
voD=voD.Parent
end
return sED,Oub
end
local function iwO(Xbh)
if Xbh~=Xbh:upper()then return Xbh end
return(Xbh:gsub("(%a)(%a*)",function(hA9,mDP)return hA9..mDP:lower()end))
end
local rCO=Keh("FloorLabel")
local yaX=r7d("Floor")
jnn(oeb.floor,((rCO~=""and rCO or"FLOOR").." "..tostring(yaX or"-")):upper())
local JRF=iwO((Keh("MachineCount")))
jnn(oeb.objective,JRF)
oeb.pill.Visible=JRF~=""
local ftl,Nm7=Keh("Message")
jnn(oeb.message,ftl)
oeb.message.Visible=Nm7
end
local function ZiD(QKi,UZA,lSR,JWi,iPS)
local tBo,qZJ,Om9=#QKi.list,QKi.list,QKi.scroll
local yHN=math.min(tBo,iPS)
QKi.radar.Size=UDim2.fromOffset(lSR,(yHN+1)*JWi)
local ByL=math.max(1,math.floor(JWi*0.09))
QKi.head.Position=UDim2.fromOffset(ByL,ByL)
QKi.head.Size=UDim2.fromOffset(lSR-2*ByL,JWi-2*ByL)
QKi.headLimit.MaxTextSize=math.clamp(math.floor(JWi*0.72),1,QKi.maxText)
local LXP=UZA>0 and("%d ON YOU   /   %d NEAR"):format(UZA,tBo)or("TWISTEDS   "..tBo)
jnn(QKi.head,LXP)
QKi.head.BackgroundColor3=UZA>0 and lJ3.red or lJ3.slot
QKi.head.TextColor3=UZA>0 and lJ3.edge or lJ3.text
Om9.Visible,Om9.ScrollingEnabled,Om9.Active=yHN>0,tBo>yHN,tBo>yHN
Om9.Position,Om9.Size=UDim2.fromOffset(0,JWi),UDim2.fromOffset(lSR,yHN*JWi)
Om9.CanvasSize=UDim2.fromOffset(0,tBo*JWi)
local ItA=UZA>0 and qZJ[1].name
if ItA~=QKi.nearest or UZA~=QKi.warnings or tBo<=yHN then Om9.CanvasPosition=Vector2.zero end
QKi.nearest,QKi.warnings=ItA,UZA
for H7P,dSs in ipairs(qZJ)do
local QIC=QKi.rows[H7P]
if not QIC then
QIC={name=PPR(Om9,"Name"),dist=PPR(Om9,"Distance"),art=tju(Om9,"Portrait")}
QIC.name.TextXAlignment=Enum.TextXAlignment.Left
QIC.dist.TextXAlignment=Enum.TextXAlignment.Right
QIC.nameLimit=QIC.name:FindFirstChildOfClass("UITextSizeConstraint")
QIC.distLimit=QIC.dist:FindFirstChildOfClass("UITextSizeConstraint")
QKi.rows[H7P]=QIC
end
local enb=(H7P-1)*JWi
QIC.name.Visible,QIC.dist.Visible=true,true
local DHa,XHK=math.max(5,math.round(JWi*0.42)),math.floor(lSR*0.68)
C1W(QIC.art,dSs.icon or"")
QIC.art.Position,QIC.art.Size=UDim2.fromOffset(ByL,enb+1),UDim2.fromOffset(JWi-2,JWi-2)
if QIC.art.Visible then DHa=JWi+ByL end
QIC.nameLimit.MaxTextSize,QIC.distLimit.MaxTextSize=QKi.maxText,QKi.maxText
QIC.name.Position,QIC.name.Size=UDim2.fromOffset(DHa,enb+ByL),UDim2.fromOffset(XHK-DHa-1,JWi-2*ByL)
QIC.dist.Position,QIC.dist.Size=UDim2.fromOffset(XHK,enb+ByL),UDim2.fromOffset(lSR-XHK-DHa-1,JWi-2*ByL)
QIC.name.TextColor3,QIC.dist.TextColor3=dSs.alert and aD2 or rI1,dSs.alert and aD2 or lJ3.dim
jnn(QIC.name,dSs.name)
jnn(QIC.dist,math.floor(dSs.d).." st")
end
for Og2=#QKi.rows,tBo+1,-1 do
local MU0=table.remove(QKi.rows)
MU0.name:Destroy()
MU0.dist:Destroy()
MU0.art:Destroy()
end
end


local function L18()
local hMZ=yUw:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
local eNl=yUw:GetInsetArea(Enum.ScreenInsets.TopbarSafeInsets)
return eNl.Min.X-hMZ.Min.X,eNl.Max.X-hMZ.Min.X,eNl.Min.Y-hMZ.Min.Y,eNl.Max.Y-hMZ.Min.Y
end
local function xvU()
local OQf=yUw.TopbarInset
return OQf.Min.X,OQf.Max.X,OQf.Min.Y,OQf.Max.Y
end
local function A5G(vcs,P0Z,E70,oIG,NC8)
local qYH,LRH,em6,Yzn,mxB=pcall(L18)
if not qYH then qYH,LRH,em6,Yzn,mxB=pcall(xvU)end
if not qYH then LRH,em6,Yzn,mxB=0,P0Z,0,select(1,yUw:GetGuiInset()).Y end
local tyx=6
LRH,em6=math.max(0,LRH),math.min(P0Z,em6)
local jSG,fhG=em6-tyx,Yzn+tyx
if em6-LRH<oIG+tyx*2 then jSG,fhG=P0Z-tyx,mxB+tyx end
local cpk=vcs.layer.AbsolutePosition
local erR=oyv(oyv(vcs.pg,"HUD"),"TopNav")
for QRw,hQM in ipairs(erR and erR:GetDescendants()or{})do
if hQM:IsA("GuiButton")and HT1(hQM,vcs.pg)then
local Qwt,xX6=hQM.AbsolutePosition,hQM.AbsoluteSize
local VSb,z2a=Qwt.X-cpk.X,Qwt.Y-cpk.Y
if VSb<jSG and VSb+xX6.X>jSG-oIG and z2a<fhG+NC8 and z2a+xX6.Y>fhG then fhG=z2a+xX6.Y+3 end
end
end
vcs.radar.Position=UDim2.new(1,jSG-P0Z,0,fhG)
end
local function khN(l8g,aNF,uLG,elK)
local xLl=l8g.layer.AbsoluteSize
local OL6,xwH=xLl.X,xLl.Y
if OL6<1 or xwH<1 then l8g.layer.Visible=false;return end
local VY6=oyv(l8g.pg,"HUD")
local IMX=not VY6 or VY6.Enabled
l8g.layer.Visible=IMX
local Ji4=rdO.input
local zPp=not Ji4.TouchEnabled or(Ji4.KeyboardEnabled and Ji4.MouseEnabled)
local iLw=zPp and 1.5 or 1
l8g.maxText=16*iLw
l8g.scroll.ScrollBarThickness=math.round(3*iLw)
local c4K=oyv(aNF,"Inventory")
for u3S,pVT in pairs(l8g.buttons)do
local BkB=u3S.AbsoluteSize
local yJA=math.min(BkB.X,BkB.Y)
local sM6=yJA>0 and HT1(u3S,l8g.pg)
pVT.label.Visible=sM6
if sM6 then
local NfE,br9,B4H=pM9(u3S,pVT.key,aNF,c4K)
pVT.label.Size=UDim2.fromScale(yJA/BkB.X,yJA/BkB.Y)
pVT.label.BackgroundColor3=lJ3.slot
C1W(pVT.art,NfE)
pVT.art.ImageTransparency=B4H and 0.65 or 0
jnn(pVT.note,br9)

local AsO=type(pVT.key)=="number"and NfE~=""
pVT.note.Position=UDim2.fromScale(AsO and 0.45 or 0.05,AsO and 0.58 or 0.2)
pVT.note.Size=UDim2.fromScale(AsO and 0.55 or 0.9,AsO and 0.42 or 0.6)
pVT.limit.MaxTextSize=math.clamp(math.floor(yJA*0.42),1,40)
end
end
if not IMX then return end
EHk(l8g,aNF,uLG,OL6,xwH)
YPk(l8g,OL6)

local G8Z=math.floor(OL6*xwH*0.05)
local iyT=math.clamp(math.floor(math.sqrt(G8Z/(zPp and 45 or 55))),1,21*iLw)
local I2O=math.min(math.floor(OL6*0.40),math.round(iyT*9))
local HkF=math.round(iyT)
if I2O<=0 then return end
local zbj=UDE(l8g.list,aNF,elK.Position)
if l8g.closed then return end
local W40=math.max(1,math.floor(G8Z/(I2O*HkF))-1)
A5G(l8g,OL6,xwH,I2O,(math.min(#l8g.list,W40)+1)*HkF)
ZiD(l8g,zbj,I2O,HkF,W40)
end
local function MvU()
if Vyj then
local sSa=Vyj
Vyj=nil
BMT(sSa)
end
end
local function JZw()
if not FOP or not yV7.LockIn or not rdO.gui or not rdO.gui.Parent then MvU();return end
local m6S,DRV,aem,YtP=yjf:FindFirstChildOfClass("PlayerGui"),NKt(),BKA(),bHy()
if not m6S or not DRV or not aem or aem.Health<=0 or not YtP or yjf:GetAttribute("isDead")==true then MvU();return end
if Vyj and(Vyj.pg~=m6S or Vyj.gui.Parent~=m6S or Vyj.layer.Parent~=Vyj.gui)then MvU()end
khN(Vyj or t6B(m6S),DRV,aem,YtP)
end
function rdO.lockIn()
if not lJ3 or(not yV7.LockIn and not Vyj)then return end
local p82,dBJ=pcall(JZw)
if not p82 then
yV7.LockIn=false
MvU()
rdO.fault("Lock In",dBJ)
end
end
rdO.stopLockIn=MvU
end


function rdO.manualPreferences(AZS)
local h6n=AZS.ui
local FsD=h6n.desk
AZS.actions={}
AZS.order={}
local function nmR(UZX,fW6,zYL,GhE,CTC)
AZS.actions[UZX]={name=fW6,short=zYL,group=GhE,temporary=CTC}
table.insert(AZS.order,UZX)
end
nmR("fov","Custom FOV","FOV","Camera")
nmR("rear","Rear view","Rear","Camera",true)
nmR("shoulder","Shoulder view","Side","Camera")
nmR("steady","Reduce shake","Steady","Camera")
nmR("zoom","Quick zoom","Zoom","Camera",true)
nmR("aim","Crosshair","Aim","Visuals")
nmR("reduce","Reduce effects","Effects","Visuals")
nmR("light","Custom lighting","Light","Visuals")
nmR("fade","Character fade","Fade","Visuals")
nmR("ability","Ability cooldown","Ability","HUD")
nmR("energy","Stamina bar","Energy","HUD")
nmR("timer","Floor stopwatch","Floor","HUD")
nmR("chase","Chase timer","Chase","HUD")
nmR("pins","Waypoints","Pins","HUD")
nmR("mark","Drop marker","Mark","Action")
nmR("undo","Remove last pin","Undo","Action")
nmR("next","Next preset","Preset","Action")
nmR("wheel","Quick wheel","Wheel","Action")
local X40={
angle={40,110,5,80},zoomAngle={15,60,5,35},side={-3,3,1,2},smooth={1,5,1,3},
shape={1,3,1,1},size={6,32,2,16},tint={1,5,1,1},opacity={10,100,5,60},
brightness={-50,50,5,10},contrast={-50,50,5,5},saturation={-100,100,10,10}
}
AZS.limits=X40
local function GSV(cpr)return type(cpr)=="number"and math.abs(cpr)<math.huge end
local function V8L(jWq,kNG,fgh,du7)return GSV(jWq)and math.clamp(jWq,kNG,fgh)or du7 end
local function DUR(zl2)return type(zl2)=="table"and zl2 or{}end
local function tjY(Wua)
Wua=DUR(Wua)
local A5m={}
for LZl,Qfp in pairs(AZS.actions)do
if Qfp.group~="Action"then A5m[LZl]=Wua[LZl]==true and not Qfp.temporary end
end
for ABj,jFD in pairs(X40)do
A5m[ABj]=math.round(V8L(Wua[ABj],jFD[1],jFD[2],jFD[4])/jFD[3])*jFD[3]
end
if A5m.side==0 then A5m.side=2 end
return A5m
end
AZS.snapshot=tjY
local p7Z,Uzc=FsD.settingsFile("VeesController_Manual.json",function(gBc)
return gBc.Version==1 and type(gBc.view)=="table"and type(gBc.links)=="table"
and type(gBc.layout)=="table"and type(gBc.presets)=="table"
end)
local X0S=p7Z or{}
local pcm={Version=1,skip=X0S.skip==true,wheelOnly=X0S.wheelOnly==true,view=tjY(X0S.view),links={},layout={},presets={},wheel={}}
AZS.p=pcm
function AZS.shortcutKey(UFH)
if not rdO.manualReserved then return rdO.validKey(UFH)end
return rdO.keyboardKey(UFH)and not rdO.manualReserved(UFH)
end
local jqB={}
local rnN={}
for nJf,WqL in ipairs(AZS.order)do
local czx=DUR(DUR(X0S.links)[WqL])
local vNQ={hold=if type(czx.hold)=="boolean"then czx.hold else AZS.actions[WqL].temporary==true,
touch=czx.touch==true or(czx.touch==nil and WqL=="wheel"and h6n.input.TouchEnabled==true)}
if type(czx.key)=="string"and#czx.key<32 and not jqB[czx.key]then
local aim,QwQ=pcall(function()return Enum.KeyCode[czx.key]end)
if aim and QwQ and AZS.shortcutKey(QwQ)and QwQ~=h6n.keys.menukey and QwQ~=h6n.keys.autokey then
vNQ.key=QwQ.Name
jqB[QwQ.Name]=true
elseif aim and QwQ and rdO.keyboardKey and rdO.keyboardKey(QwQ)then
vNQ.paused=QwQ.Name
jqB[QwQ.Name]=true
table.insert(rnN,QwQ.Name)
end
end
pcm.links[WqL]=vNQ
end
if#rnN>0 and FOP then
sIO("Shortcut conflict",table.concat(rnN,", ").." reserved at launch. Kept for the next launch.")
end
function AZS.keyName(AKw)
return AKw.key or(AKw.paused and AKw.paused.." (busy)")
end
function AZS.assignKey(p86,mCN)
for YOZ,EKs in pairs(pcm.links)do
if EKs.paused==mCN then EKs.paused=nil end
end
pcm.links[p86].key,pcm.links[p86].paused=mCN,nil
AZS.dirty()
end
for uku,yG4 in ipairs({"rear","zoom","shoulder","aim","mark","next"})do
local gvG=DUR(X0S.wheel)[tostring(uku)]
pcm.wheel[tostring(uku)]=AZS.actions[gvG]and gvG~="wheel"and gvG or yG4
end
for eO0=1,4 do
local jEJ=tostring(eO0)
if type(DUR(X0S.presets)[jEJ])=="table"then pcm.presets[jEJ]=tjY(X0S.presets[jEJ])end
end
pcm.slot=math.floor(V8L(X0S.slot,1,4,1))
for tv4,CtR in pairs(DUR(X0S.layout))do
if type(tv4)=="string"and#tv4<=36 and type(CtR)=="table"and
(tv4:match("^hud%.")or tv4:match("^touch%."))and AZS.actions[tv4:match("%.(%w+)$")]then
pcm.layout[tv4]={x=V8L(CtR.x,0,1,0.5),y=V8L(CtR.y,0,1,0.5),scale=V8L(CtR.scale,0.8,1.6,1)}
end
end
local Mfo,eve=false,false
local TxX=0
function AZS.retryPrefs()
if eve and TxX<3 then
TxX+=1
AZS.flushPrefs()
end
end
function AZS.dirty()
TxX=0
Mfo=true
FsD.queueSave()
end
function AZS.flushPrefs()
if not Mfo then return end
Mfo=false
local lQ8=table.clone(pcm)
lQ8.view=tjY(pcm.view)
lQ8.wheel=table.clone(pcm.wheel)
lQ8.presets=table.clone(pcm.presets)
for trA,i6N in ipairs({"links","layout"})do
lQ8[i6N]={}
for K50,qQv in pairs(pcm[i6N])do lQ8[i6N][K50]=table.clone(qQv)end
end
for Lob,O6R in pairs(lQ8.links)do
if O6R.paused then O6R.key,O6R.paused=O6R.paused,nil end
end
if Uzc(lQ8)then eve=false;TxX=0
else
Mfo=true
if FOP and not eve then
eve=true
sIO("Manual","Local save failed. Changes may only last this launch.")
end
end
end
end


function rdO.manualStats(FRi)
local aka={
{"time","Play time",true},{"floors","Floors cleared"},{"machines","Team machines"},
{"fast","Fastest clear",true},{"high","Highest floor"},{"chasing","Chase time",true},
{"long","Longest chase",true},{"items","Inventory gains"},{"ichor","Ichor peak gains"}
}
FRi.metrics=aka
local function UW6(FFD)return type(FFD)=="number"and FFD>=0 and FFD<1e12 end
local function FZP(g1W)
if type(g1W)~="table"then return false end
for u27,g39 in ipairs(aka)do if not UW6(g1W[g39[1]])then return false end end
return true
end
local function HLM()
local YmS={}
for rxm,ln2 in ipairs(aka)do YmS[ln2[1]]=0 end
return YmS
end
local oAQ={"Session","Lifetime"}
local yvJ,vVQ,yqj,kfz
local function ZzK(CME)
if CME.Version~=1 then return false end
local Hsk=FZP(CME.Session)and FZP(CME.Lifetime)
return type(CME.Session)=="table"or type(CME.Lifetime)=="table",not Hsk
end
local Eqm={Session={},Lifetime={}}
local Gfb=false
if UW6(yjf.UserId)and yjf.UserId>0 then
local WUI="VeesController_Stats_"..tostring(yjf.UserId)
local tZJ=FRi.ui.desk.settingsFile
yvJ,vVQ,yqj,kfz=tZJ(WUI..".json",ZzK)
if kfz=="damaged"then


Gfb=true
local qjV,M42,u45,nyZ=tZJ(WUI..".recovery.json",function(mjj)
local XJA,qNW=ZzK(mjj)
if not XJA or qNW or type(mjj.Missing)~="table"then return false end
for YwA,DLb in ipairs(oAQ)do
local BkU=mjj.Missing[DLb]
if type(BkU)~="table"then return false end
for BfB,Qxw in ipairs(aka)do
if type(BkU[Qxw[1]])~="boolean"then return false end
end
end
return true
end)
vVQ=not nyZ and M42 or nil
if qjV then yvJ,yqj=qjV,u45 else yqj=false end
if nyZ then kfz="protected"end
elseif kfz then vVQ=nil end
end
local iiI={Version=1}
local PfF=false
for pYp,guz in ipairs(oAQ)do
local ZDs=yvJ and yvJ[guz]
local w7J=HLM()
for yBc in pairs(w7J)do
local kUg=type(ZDs)=="table"and UW6(ZDs[yBc])
if kUg then w7J[yBc]=ZDs[yBc]end
local YNf=kfz~=nil and not kUg
if Gfb and yvJ and type(yvJ.Missing)=="table"and type(yvJ.Missing[guz])=="table"then
YNf=YNf or yvJ.Missing[guz][yBc]==true
end
Eqm[guz][yBc]=YNf
if YNf then PfF=true end
end
iiI[guz]=w7J
end
FRi.stats,FRi.unknown=iiI,Eqm
if kfz=="protected"and FOP then
sIO("Statistics unavailable","Storage is unreadable or incompatible. Changes will stay in memory.")
elseif PfF and FOP then
sIO("Incomplete statistics","Original files preserved. + shows progress since recovery.")
end
if yqj and FOP then
sIO("Statistics restored","Loaded a backup. Recent changes or resets may be missing.")
end
local l3O,ClH=false,false
local b31=vVQ~=nil and type(writefile)=="function"
FRi.statStorage=b31 and"Local"or"Memory only"
FRi.resetPending={}
function FRi.storageNotice()
local Oxr=FRi.resetPending.Session and(FRi.resetPending.Lifetime and"Both resets"or"Session reset")
or(FRi.resetPending.Lifetime and"Lifetime reset")
if FRi.statStorage=="Memory only"then
return Oxr and Oxr.." in memory only. Relaunch may restore old totals."or"Memory only. These changes will not persist after relaunch."
end
if Oxr then return Oxr.." pending. Relaunch may restore old totals until saved."end
if FRi.statStorage=="Unsaved"then return"Changes not saved. Retrying automatically. Relaunch may restore older totals."end
end
function FRi.flushStats()
if not l3O then return end
l3O=false
local ata={Version=1,Session=table.clone(iiI.Session),Lifetime=table.clone(iiI.Lifetime)}
if Gfb then
ata.Missing={Session=table.clone(Eqm.Session),Lifetime=table.clone(Eqm.Lifetime)}
end
if not b31 then return end


if not ClH then FRi.statStorage="Saving"end
local KaU,L0L=vVQ(ata)
if L0L then return end
if KaU then
table.clear(FRi.resetPending)
FRi.statStorage="Local"
ClH=false
else
FRi.statStorage="Unsaved"
l3O=true
if FOP and not ClH then
ClH=true
sIO("Statistics","Local records could not be saved.")
end
end
end
local function mIx(Mkc)
Mkc(iiI.Session)
Mkc(iiI.Lifetime)
l3O=true
end
local function w0Q(isk,cHQ)
if cHQ>0 then mIx(function(FFj)FFj[isk]+=cHQ end)end
end
local iC2,BCs,onE,K5c,IHA,wfe,Nxf,zjt
local AaW,xV2,yk8,dA3,Ict
local Xn5
local wR7=0


local HGi={}
local function RMo()
table.clear(HGi)
wR7=0
end
local abS={Session=0,Lifetime=0}
local CyC={Session=false,Lifetime=false}
local SwF,tKE={},{}
local JbV,qfO={},{}


local function PP9(Hr1,ca3)
for tlw,kDX in pairs(Hr1)do
if kDX==false then Hr1[tlw]=ca3 end
end
end
local function oqQ(wGB)
local nHO=r7d()
local IV6,tNC=FRi.read(nHO,"GeneratorsCompleted"),FRi.read(nHO,"RequiredGenerators")
local Mru=NKt()
local Rua=FRi.read(Mru and Mru:FindFirstChild("Stats"),"Ichor")
local Mgn=UW6(IV6)and UW6(tNC)and tNC>0 and IV6<=tNC and IV6 or false
JbV[wGB]=Mgn
qfO[wGB]=UW6(Rua)and Rua or false
if Xn5 then
Xn5.cuts[wGB]=Mgn
Xn5.ichorCuts[wGB]=qfO[wGB]
end
end
local function E9e(ktI,AwB,nwR,Er9)
for YeM in pairs(CyC)do
local nQI=nwR-math.max(AwB,Er9[YeM]or 0)
if nQI>0 then iiI[YeM][ktI]+=nQI;l3O=true end
end
end
FRi.elapsed,FRi.chase=0,0
function FRi.resetStats(bj3)


local nJk=os.clock()
if iC2 then FRi.sample(nJk)end
if Xn5 then Xn5[bj3]=nJk end
oqQ(bj3)
for my7,jIM in pairs(tKE)do jIM.cuts[bj3]=jIM.count end
iiI[bj3]=HLM()
FRi.resetPending[bj3]=true
for YMG in pairs(Eqm[bj3])do Eqm[bj3][YMG]=false end
abS[bj3]=0
CyC[bj3]=false
l3O=true
FRi.flushStats()
end
function FRi.duration(kYd)
if not UW6(kYd)then return"N/A"end
local ooz=math.floor(kYd+1e-7)
return string.format("%02d:%02d:%02d",math.floor(ooz/3600),math.floor(ooz/60)%60,ooz%60)
end
function FRi.read(hoR,IS4)
local M57=hoR and hoR:FindFirstChild(IS4)
if M57 and M57:IsA("ValueBase")then return M57.Value end
end
local seU=0
local function eGe(AV2)
local YzE=AV2 and AV2:FindFirstChild("Inventory")
if not YzE then return end
local Kbd={}
local QHH=0
for uQG=1,4 do
local tyz=FRi.read(YzE,"Slot"..uQG)
if type(tyz)=="string"then
QHH+=2^(uQG-1)
if tyz~="None"and tyz~=""then Kbd[tyz]=(Kbd[tyz]or 0)+1 end
end
end


local ywZ=seU~=QHH
seU=bit32.bor(seU,QHH)
if QHH~=0 and QHH==seU then return Kbd,ywZ end
end


local function N2L(BUL,hnK,Q48,rf5)
if Q48<=hnK then tKE[BUL]=nil;return Q48 end
local VlZ=tKE[BUL]
if not VlZ then
VlZ={cuts={}}
tKE[BUL]=VlZ
end
if VlZ.count~=Q48 then
for NoN,TQ1 in pairs(VlZ.cuts)do
VlZ.cuts[NoN]=math.min(TQ1,Q48)
end
VlZ.count,VlZ.at=Q48,rf5
end
if rf5-VlZ.at>1 then VlZ.at=rf5 end
if rf5-VlZ.at<0.35 then return hnK end
E9e("items",hnK,Q48,VlZ.cuts)
tKE[BUL]=nil
return Q48
end
local function aZG(Q0g,sCe,FX1,LPy)
local VCO,bwN
if sCe then VCO,bwN=eGe(Q0g)end
FRi.hasItems=VCO~=nil
if LPy and VCO and xV2 and not bwN then


for xnR in pairs(tKE)do
if not VCO[xnR]then tKE[xnR]=nil end
end
for jOw,qOK in pairs(VCO)do
local VmF=xV2[jOw]or 0
if VmF==0 then w0Q("items",1);VmF=1 end
VCO[jOw]=N2L(jOw,VmF,qOK,FX1)
end

for UmN,WZv in pairs(xV2)do
if(VCO[UmN]or 0)<WZv then
SwF[UmN]=SwF[UmN]or FX1
if FX1-SwF[UmN]<0.6 then VCO[UmN]=WZv else SwF[UmN]=nil end
else SwF[UmN]=nil end
end
else table.clear(SwF);table.clear(tKE)end
xV2=VCO
local Scf=sCe and FRi.read(Q0g:FindFirstChild("Stats"),"Ichor")
FRi.hasIchor=UW6(Scf)
if FRi.hasIchor then
PP9(qfO,Scf)
if yk8 then
E9e("ichor",yk8,Scf,qfO)
yk8=math.max(yk8,Scf)
else yk8=Scf end
end
end
local function bmG()
FRi.chase=0
FRi.chasing=false
abS.Session,abS.Lifetime=0,0
end
local function tj8(UwK,XqW,z6o)
local Fa7
if z6o then
local Ohs=rdO.rosterFor(fxn())
if Ohs then
local TfX=false
Fa7=false
for NBH,Nsp in ipairs(Ohs:GetChildren())do
if rdO.rosterMember(Nsp)then
TfX=true
if rdO.lockedBy(Nsp,NKt())then Fa7=true;break end
local xsg=Nsp:GetAttribute("Chasing")
if type(xsg)~="boolean"then xsg=FRi.read(Nsp,"Chasing")end
local MgS=FRi.read(Nsp,"ChasingValue")
if not Nsp:FindFirstChild("HumanoidRootPart")or type(xsg)~="boolean"or(xsg and not MgS)then
Fa7=nil
end
end
end
if not TfX then Fa7=nil end
end
end
FRi.chaseKnown=Fa7~=nil


if XqW>1.000001 then bmG()end


if not Fa7 then bmG();return end
if FRi.chasing then
FRi.chase+=XqW
w0Q("chasing",XqW)
for uPb,W2a in pairs(abS)do
abS[uPb]=W2a+XqW
local Uy8=iiI[uPb]
Uy8.long=math.max(Uy8.long,abS[uPb])
end
end
FRi.chasing=true
end


local function Ii3(p9v,DAJ)
onE=false
FRi.floorActive,FRi.hasFloor=false,false
FRi.hasItems,FRi.hasIchor,FRi.hasMachines=false,false,false
tj8(p9v,DAJ,false)
end
function FRi.statAvailable(otQ)
if otQ=="ichor"then return FRi.hasIchor end
if otQ=="items"then return FRi.hasItems end
if otQ=="machines"then return FRi.hasMachines end
if otQ=="long"or otQ=="chasing"then return FRi.chaseKnown end
return FRi.hasFloor
end
function FRi.sample(kLR)
local tv5=iC2 and math.max(0,kLR-iC2)or 0
iC2=kLR
local HG9=NKt()
local ohe=HG9 and HG9:FindFirstChildOfClass("Humanoid")
local amd=ohe and ohe.Health>0 and HG9.Parent~=nil and HG9.Parent==b7i()
local lUo=r7d()
local B53,RMQ=FRi.read(lUo,"Floor"),FRi.read(lUo,"FloorActive")
local RbV=UW6(B53)and B53>=1 and B53%1==0 and type(RMQ)=="boolean"
FRi.hasFloor=RbV and amd==true
local au9=FRi.hasFloor and RMQ
local eCB,mqQ=FRi.read(lUo,"GeneratorsCompleted"),FRi.read(lUo,"RequiredGenerators")
local q8g=amd and Ict and Ict~=HG9
if q8g then
RMo()
Xn5=nil
K5c,IHA,wfe,BCs,yk8=nil,nil,false,nil,nil
FRi.clearPins()
FRi.elapsed=0
end
if amd then Ict=HG9 end


if not RbV or not amd or tv5>1.000001 then
BCs=nil
if Xn5 then Xn5.continuous=false end
if onE then Nxf=false end
end
if Xn5 and not FRi.hasFloor then
Xn5.interrupted=true
return Ii3(kLR,tv5)
end


if RbV and K5c and B53~=K5c then
if not Xn5 or Xn5.f~=B53 then
if Xn5 then BCs=nil end
Xn5={f=B53,at=kLR,n=eCB,on=RMQ,prior=BCs,cuts={},ichorCuts={},continuous=amd==true}
end
if not amd then
Xn5.interrupted=true
return Ii3(kLR,tv5)
end
if Xn5.interrupted then
Xn5.at=kLR
Xn5.interrupted=nil
end
if B53==1 and not RMQ then Xn5.restart=true end


local UK7=0.4
if B53<K5c then UK7=0.6
elseif Xn5.prior or not Xn5.on or not RMQ then UK7=0.12 end
if kLR-Xn5.at+1e-7<UK7 then
return Ii3(kLR,tv5)
end
if B53<K5c or not Xn5.continuous then BCs=nil
elseif not Xn5.on then BCs=Xn5.at
else BCs=Xn5.prior end
elseif Xn5 then
BCs=nil
end
local D1Z=RbV and B53~=K5c
local UzG=Xn5
Xn5=nil
local PsO=AaW==HG9
local T3u=onE and au9 and not D1Z and PsO and tv5<=1.000001
if D1Z then





if K5c then HGi[K5c]={machines=IHA,ichor=yk8}end
if B53==1 and UzG and UzG.restart then RMo()end
local eSY=HGi[B53]
if eSY then BCs=nil end
if K5c and B53==K5c+1 and B53>wR7 and wfe and amd and PsO then
for a3K in pairs(CyC)do
if not UzG or not UzG[a3K]then iiI[a3K].floors+=1;l3O=true end
end
if Nxf and FRi.elapsed>0 then
for C2m,gOq in pairs(CyC)do
local Vvy=iiI[C2m]
if gOq and(Vvy.fast==0 or FRi.elapsed<Vvy.fast)then Vvy.fast=FRi.elapsed end
end
end
FRi.checkpoint=true
end
wR7=math.max(wR7,B53)
wfe=false
zjt,yk8=K5c~=nil,nil
qfO=UzG and UzG.ichorCuts or{}
JbV=UzG and UzG.cuts or{}
K5c,IHA=B53,nil
if UzG and UzG.on and UW6(UzG.n)and UW6(mqQ)and UzG.n<=mqQ then
IHA=UzG.n
if IHA==0 then zjt=false end
end
if eSY then
if eSY.machines then
IHA=math.max(IHA or 0,eSY.machines)
zjt=false
end
yk8=eSY.ichor
end
FRi.elapsed=0
FRi.clearPins()
end
if D1Z or q8g then seU=0 end
if D1Z or not PsO then bmG()end
if wfe and(not PsO or(ohe and ohe.Health<=0))then
Nxf=false
if ohe and ohe.Health<=0 then wfe=false end
end
if au9 then
if not wfe then
Nxf=BCs~=nil and kLR-BCs<=1.000001 and eCB==0
if D1Z and UzG and UzG.on then
Nxf=BCs~=nil and UzG.at-BCs<=1.000001 and UzG.n==0 and kLR-UzG.at<=1.000001
if Nxf then
FRi.elapsed=math.max(0,kLR-UzG.at)
for Zqx in pairs(CyC)do
iiI[Zqx].time+=math.max(0,kLR-(UzG[Zqx]or UzG.at))
end
l3O=true
end
end
wfe=true
for Kwn in pairs(CyC)do
CyC[Kwn]=not(D1Z and UzG and UzG.on and UzG[Kwn])
end
elseif not T3u then Nxf=false end
if T3u then
FRi.elapsed+=tv5
w0Q("time",tv5)
end
if B53>iiI.Session.high or B53>iiI.Lifetime.high then
mIx(function(SXR)SXR.high=math.max(SXR.high,B53)end)
end
FRi.hasMachines=UW6(eCB)and UW6(mqQ)and mqQ>0 and eCB<=mqQ
if FRi.hasMachines then
PP9(JbV,eCB)


if zjt and(eCB==0 or(IHA and eCB<IHA))then
IHA,zjt=eCB,false
table.clear(JbV)
elseif IHA and eCB>IHA then
zjt=false
E9e("machines",IHA,eCB,JbV)
end
IHA=math.max(IHA or 0,eCB)
end
dA3=nil
else
FRi.hasMachines=false
if onE then FRi.checkpoint=true end
if not RbV or not amd then
dA3=dA3 or kLR
if kLR-dA3>1 then Nxf=false end
end
end
if RbV and B53==1 and not RMQ and wR7>1 then
RMo()
wR7=1
IHA,yk8,wfe,zjt=nil,nil,false,false
table.clear(JbV)
table.clear(qfO)
FRi.elapsed=0
FRi.clearPins()
end
BCs=RbV and amd and not RMQ and kLR or nil
FRi.floorActive,FRi.partial=au9,not Nxf
aZG(HG9,au9,kLR,T3u)
AaW,onE=HG9,au9
tj8(kLR,tv5,au9)
end
end



function rdO.manualEffects(e0Y)
local zvN,egb,XPt,OO7,ZCR,Uom
local CEI
local YD5=false
local w2M,pYO="VeeManualRestore","VeeManualView"
local function FYg()
if zvN then
if XPt and zvN.CFrame==XPt then zvN.CFrame=egb end
if ZCR and zvN.FieldOfView==ZCR then zvN.FieldOfView=OO7 end
end
XPt,ZCR=nil,nil
end
local function dOh()
if YD5 then
YD5=false
rsq:UnbindFromRenderStep(w2M)
rsq:UnbindFromRenderStep(pYO)
end
FYg()
zvN,Uom,CEI=nil,nil,nil
end
local yFY=RaycastParams.new()
yFY.FilterType=Enum.RaycastFilterType.Exclude
yFY.RespectCanCollide=true
local xcf=OverlapParams.new()
xcf.FilterType=Enum.RaycastFilterType.Exclude
xcf.RespectCanCollide=true
xcf.MaxParts=1
local mYM=Vector3.new(.64,.64,.64)
local function Ukv(lzq,oQB)
if oQB.Magnitude<1e-5 then return lzq end


if#workspace:GetPartBoundsInBox(lzq,mYM,xcf)>0 then return lzq end
local NUS=workspace:Spherecast(lzq.Position,0.32,oQB,yFY)
if NUS then oQB=oQB.Unit*math.clamp(NUS.Distance-0.05,0,oQB.Magnitude)end
return lzq+oQB
end
local WBq
local function BaI(Zx2)
if not FOP then return end
local R5o=workspace.CurrentCamera
if zvN~=R5o or WBq~=NKt()then
FYg()
zvN,Uom,WBq,CEI=R5o,nil,NKt(),nil
local QJ1=WBq and{WBq}or{}
yFY.FilterDescendantsInstances=QJ1
xcf.FilterDescendantsInstances=QJ1
end
if not zvN or not WBq or zvN.CameraType==Enum.CameraType.Scriptable or yV7.TrueAFK then
Uom,CEI=nil,nil
return
end
local Qy4=e0Y.p.view
if e0Y.on("zoom")or e0Y.on("fov")then
OO7=zvN.FieldOfView
local Vrp=e0Y.on("fov")and Qy4.angle or OO7
zvN.FieldOfView=e0Y.on("zoom")and math.clamp(math.min(Vrp*0.85,Qy4.zoomAngle),1,120)or Vrp
ZCR=zvN.FieldOfView
end
if not(e0Y.on("steady")or e0Y.on("shoulder")or e0Y.on("rear"))then Uom,CEI=nil,nil;return end
egb=zvN.CFrame
local CiS=egb
if e0Y.on("steady")then

local io6=egb.Rotation
local zXj=egb.Position
if Uom and Zx2<0.15 and(CEI-zXj).Magnitude<1.25 and Uom.LookVector:Dot(io6.LookVector)>0.9 then
local l1Y=math.exp(-Zx2*(64-10*Qy4.smooth))
io6=Uom:Lerp(io6,1-l1Y)
local DAs=CEI-zXj

zXj=Ukv(egb,DAs*math.min(l1Y,0.22/math.max(DAs.Magnitude,0.001))).Position
end
Uom,CEI=io6,zXj
CiS=CFrame.new(zXj)*io6
else Uom,CEI=nil,nil end
if e0Y.on("rear")then
local w4C=CiS.LookVector
local Wol=CiS.UpVector
CiS=CFrame.lookAt(CiS.Position,CiS.Position+Vector3.new(-w4C.X,w4C.Y,-w4C.Z),Vector3.new(-Wol.X,Wol.Y,-Wol.Z))
elseif e0Y.on("shoulder")then
CiS=Ukv(CiS,CiS.RightVector*Qy4.side)
end
zvN.CFrame=CiS
XPt=zvN.CFrame
end
local function NkJ(owT)
local GSW,F1c=pcall(BaI,owT)
if not GSW then
dOh()
if e0Y.cameraFailure then e0Y.cameraFailure()end
sIO("Camera","Camera controls reset after a view error.")
warn("Vee manual view",F1c)
end
end
local Chg=game:GetService("Lighting")
local MII
local XhF,NYD={},{}
local function WSj(Nlw,DZn,Ijs)
for kru,lkp in pairs(Nlw)do
if Ijs and Ijs(kru)then continue end
if kru[DZn]==lkp.last then kru[DZn]=lkp.old end
Nlw[kru]=nil
end
end
local function bQr(dX3,ysr,dKP,uKv)
local DNa=dX3[ysr]
if not DNa or ysr[dKP]~=DNa.last then
DNa=DNa or{}
DNa.old=ysr[dKP]
dX3[ysr]=DNa
end
local o2j=ysr[dKP]
if type(uKv)=="number"then
if math.abs(o2j-uKv)>1e-6 then ysr[dKP]=uKv end
elseif o2j~=uKv then ysr[dKP]=uKv end
DNa.last=ysr[dKP]
end
local U5o
local wyQ={}
local function B9h()
for YyT,uhO in ipairs(wyQ)do uhO:Disconnect()end
table.clear(wyQ)
WSj(NYD,"LocalTransparencyModifier")
U5o=nil
end
local function p3f(w5Z)
if not w5Z:IsA("BasePart")then return end
local GKp=NYD[w5Z]
local yHh=w5Z.LocalTransparencyModifier
local skI=GKp and yHh==GKp.last and GKp.old or yHh
bQr(NYD,w5Z,"LocalTransparencyModifier",math.max(skI,e0Y.p.view.opacity/100))
end
local function TbM(sk0)
B9h()
U5o=sk0
wyQ[1]=sk0.DescendantAdded:Connect(function(YNc)
if U5o==sk0 and YNc:IsDescendantOf(sk0)then p3f(YNc)end
end)
wyQ[2]=sk0.DescendantRemoving:Connect(function(O5U)
local Cw6=NYD[O5U]
if not Cw6 then return end
if O5U.LocalTransparencyModifier==Cw6.last then O5U.LocalTransparencyModifier=Cw6.old end
NYD[O5U]=nil
end)
wyQ[3]=rsq.RenderStepped:Connect(function()
if U5o~=NKt()or not FOP then B9h();return end
for YL1 in pairs(NYD)do
if YL1.Parent then p3f(YL1)else NYD[YL1]=nil end
end
end)
for lP8,c7q in ipairs(sk0:GetDescendants())do p3f(c7q)end
end
local XN4,l9i=nil,{}
local function Fci(KsV)
local fOH=XhF[KsV]
if not fOH then return end
XhF[KsV]=nil
fOH.link:Disconnect()
if KsV.Enabled==fOH.last then KsV.Enabled=fOH.old end
end
local function mho(Q3N)
if not FOP or XhF[Q3N]or not e0Y.on("reduce")then return end
if Q3N.Parent~=Chg and Q3N.Parent~=XN4 then return end
if Q3N:IsA("BloomEffect")or Q3N:IsA("DepthOfFieldEffect")or Q3N:IsA("SunRaysEffect")
or(Q3N:IsA("BlurEffect")and Q3N.Name~="VeeMenuBlur")then
bQr(XhF,Q3N,"Enabled",false)
XhF[Q3N].link=Q3N:GetPropertyChangedSignal("Enabled"):Connect(function()
if XhF[Q3N]and Q3N.Enabled then bQr(XhF,Q3N,"Enabled",false)end
end)
end
end
local function Z42()
for ynO,FAp in ipairs(l9i)do FAp:Disconnect()end
table.clear(l9i)
for X3l in pairs(XhF)do Fci(X3l)end
XN4=nil
end
local function uhv(w34)
table.insert(l9i,w34.ChildAdded:Connect(mho))
table.insert(l9i,w34.ChildRemoved:Connect(Fci))
for Rmy,S6E in ipairs(w34:GetChildren())do mho(S6E)end
end
local function pSu()
if e0Y.on("light")then
if not MII or MII.Parent~=Chg then
if MII then MII:Destroy()end
MII=Instance.new("ColorCorrectionEffect")
MII.Name="VeeManualGrade"
MII.Parent=Chg
end
local N0e=e0Y.p.view
if not MII.Enabled then MII.Enabled=true end
if math.abs(MII.Brightness-N0e.brightness/100)>1e-6 then MII.Brightness=N0e.brightness/100 end
if math.abs(MII.Contrast-N0e.contrast/100)>1e-6 then MII.Contrast=N0e.contrast/100 end
if math.abs(MII.Saturation-N0e.saturation/100)>1e-6 then MII.Saturation=N0e.saturation/100 end
elseif MII then MII:Destroy();MII=nil end
end
function e0Y.scanEffects()
pSu()
local JtZ=NKt()
if e0Y.on("fade")and JtZ then
if U5o~=JtZ then TbM(JtZ)end
elseif U5o then B9h()end
local QPF=workspace.CurrentCamera
if e0Y.on("reduce")then
if QPF~=XN4 or#l9i==0 then
Z42()
XN4=QPF
uhv(Chg)
if QPF then uhv(QPF)end
end
elseif#l9i>0 then Z42()end
end
function e0Y.effects()
if e0Y.on("fov")or e0Y.on("rear")or e0Y.on("shoulder")or e0Y.on("zoom")or e0Y.on("steady")then
if not YD5 then
YD5=true
rsq:BindToRenderStep(w2M,Enum.RenderPriority.Camera.Value-1,FYg)
rsq:BindToRenderStep(pYO,Enum.RenderPriority.Camera.Value+5,NkJ)
end
else dOh()end
e0Y.scanEffects()
end
function e0Y.stopEffects()
dOh()
if MII then MII:Destroy();MII=nil end
B9h()
Z42()
end
end

function rdO.installManual(Tvs)
local rRV={ui=Tvs}
rdO.manualPreferences(rRV)
if not FOP then return end
local j7t=rRV.p
local mTh,YcJ={},{}
local function f3K(g3c)return(YcJ[g3c]or 0)>0 end
function rRV.on(FMU)
if f3K(FMU)then return not j7t.view[FMU]end
return j7t.view[FMU]==true
end
function rRV.changed(lO5,XHg)
if lO5 then rRV.dirty()end
rRV.effects()
if XHg then rRV.updateSwitch(XHg)else rRV.arrange()end
if Tvs.isOpen()then rRV.paint()end
end
local function Ax1()
table.clear(mTh)
table.clear(YcJ)
end
function rRV.cameraFailure()
Ax1()
for Ta7,Lsz in pairs(rRV.actions)do
if Lsz.group=="Camera"then j7t.view[Ta7]=false end
end
rRV.dirty()
rRV.paint()
rRV.arrange()
end
function rRV.cancel(Bad)
rRV.capture=nil
rRV.confirm=nil
local lte=rRV.drag~=nil
rRV.drag=nil
if rRV.wheel then rRV.wheel.Visible=false end
local pdK=next(mTh)~=nil or(Bad and(j7t.view.zoom or j7t.view.rear))
Ax1()
if Bad then j7t.view.zoom,j7t.view.rear=false,false end
if pdK then rRV.changed(false)elseif lte then rRV.arrange()elseif rRV.paint then rRV.paint()end
end
function rRV.load(ywB)
local IcW=j7t.presets[tostring(ywB)]
if not IcW then sIO("Presets","Save a view to this slot first.");return end
rRV.cancel()
j7t.slot=ywB
j7t.view=rRV.snapshot(IcW)
rRV.changed(true)
sIO("Manual","Loaded preset "..ywB)
end
function rRV.press(OdM,JhP)
if not FOP or not rRV.actions[OdM]then return end
if OdM=="mark"then rRV.drop();return end
if OdM=="undo"then rRV.removePin();return end
if OdM=="wheel"then rRV.toggleWheel();return end
if OdM=="next"then
for MNo=1,4 do
local J5d=(j7t.slot+MNo-1)%4+1
if j7t.presets[tostring(J5d)]then rRV.load(J5d);return end
end
sIO("Presets","Save a preset in Manual first.")
return
end
if JhP and j7t.links[OdM].hold then
if mTh[JhP]then return end
mTh[JhP]=OdM
YcJ[OdM]=(YcJ[OdM]or 0)+1
rRV.changed(false,OdM)
else
j7t.view[OdM]=not j7t.view[OdM]
rRV.changed(not rRV.actions[OdM].temporary,OdM)
end
end
function rRV.release(o1K)
local B4i=mTh[o1K]
if not B4i then return end
mTh[o1K]=nil
YcJ[B4i]-=1
rRV.changed(false,B4i)
end
function rRV.bound(Cg4)
for Uxb,nLl in pairs(j7t.links)do
if nLl.key and Cg4.Name==nLl.key then return Uxb end
end
end
local CVt,YQE
function rRV.reconcile()
local Dgj,Xcn=Tvs.keys.menukey,Tvs.keys.autokey
if CVt==Dgj and YQE==Xcn then return end
CVt,YQE=Dgj,Xcn
for eqj,vSq in ipairs({Dgj,Xcn})do
local opS=rRV.bound(vSq)
if opS then
rRV.release(vSq)
j7t.links[opS].key=nil
rRV.dirty()
rRV.paint()
sIO("Shortcut",rRV.actions[opS].name.." unbound. "..vSq.Name.." is reserved by Controls.")
end
end
end
local function BQE(pTF)
return not rRV.shortcutKey(pTF)
end
function rRV.key(ksq,cEF,k7T)
local UlE=ksq.KeyCode
if rRV.warning then
if UlE==Enum.KeyCode.Escape then rRV.dismiss()end
return true
end
if k7T or Tvs.blocked()then
if rRV.capture then rRV.capture=nil;rRV.paint()end
return false
end
if rRV.editing or rRV.wheel.Visible then
if UlE==Enum.KeyCode.Escape or UlE==Tvs.keys.menukey or rRV.bound(UlE)=="wheel"then rRV.finishOverlay()end
return true
end
if rRV.capture then
local tL4=rRV.capture
rRV.capture=nil
if UlE==Enum.KeyCode.Escape then rRV.paint();return true end
if cEF or BQE(UlE)or UlE==Tvs.keys.autokey or UlE==Tvs.keys.menukey
or(rRV.bound(UlE)and rRV.bound(UlE)~=tL4)then
sIO("Shortcut","Choose a free key outside chat and game controls.")
else
rRV.assignKey(tL4,UlE.Name)
end
rRV.paint()
return true
end
if cEF or UlE==Tvs.keys.autokey or UlE==Tvs.keys.menukey then return false end
local kjK=rRV.bound(UlE)
if not kjK then return false end
if BQE(UlE)then
sIO("Shortcut",UlE.Name.." is in use. Choose another key in Manual.")
return true
end
rRV.press(kjK,UlE)
return true
end
function rRV.page(O6H)
rRV.capture,rRV.confirm=nil,nil
if O6H=="Manual"then rRV.paint()end
end
function rRV.visibility(pgH)
rRV.cancel()
if pgH then rRV.editing=false;rRV.paint()end
rRV.arrange()
end
rdO.manualStats(rRV)
if not FOP then return end
rdO.manualEffects(rRV)
rdO.stopManual=function()
rRV.stopEffects()
if rRV.warning then rRV.dismiss()end
end
rdO.flushManual=function()
rRV.flushStats()
rRV.flushPrefs()
end
rdO.manualOverlay(rRV)
rdO.manualPanel(rRV)
rdO.manualWarning(rRV)
p94(Tvs.input.InputEnded:Connect(function(brz)
if brz.UserInputType==Enum.UserInputType.Keyboard then rRV.release(brz.KeyCode)
else rRV.endPointer(brz)end
end))
local function yUm()rRV.cancel(true)end
p94(Tvs.input.WindowFocusReleased:Connect(yUm))
p94(Tvs.input.TextBoxFocused:Connect(function()rRV.cancel()end))
p94(yjf:GetPropertyChangedSignal("Character"):Connect(yUm))
local sv8={}
function rRV.guard(cLK,pA8,...)
local a3p,Z0H=pcall(pA8,...)
if a3p then sv8[cLK]=nil
elseif not sv8[cLK]then
sv8[cLK]=true
warn("Vee manual "..cLK,Z0H)
sIO("Manual",cLK.." unavailable. Retrying.")
end
end
function rRV.start()
rRV.changed(false)
rRV.notice()
local NrL=os.clock()
local d4v=false

local function Cvm()
if d4v then return end
d4v=true
task.spawn(function()
rRV.guard("Storage",rRV.flushStats)
if FOP then rRV.guard("Manual preferences",rRV.retryPrefs)end
d4v=false
end)
end
rdO.spawn(function()
while FOP do
local zbD=os.clock()
rRV.guard("Statistics",rRV.sample,zbD)
rRV.guard("Effects",rRV.scanEffects)
rRV.guard("HUD",rRV.tickHUD)
if Tvs.isOpen()and Tvs.here()=="Manual"and rRV.category=="Statistics"then rRV.guard("Records",rRV.paint)end
if rRV.checkpoint or zbD-NrL>=5 then
rRV.checkpoint=nil
NrL=zbD
Cvm()
end
task.wait(0.2)
end
end)
end
return rRV
end



function rdO.manualCooldown(yEe,HWx)
local nX6=HWx and HWx:FindFirstChild("Abilities")
local KBm=nX6 and nX6:FindFirstChild("Ability1")
local zYH=yEe.read(KBm,"CurrentCooldown")
if type(zYH)~="number"or not(zYH>=0 and zYH<86400)then zYH=nil end
return zYH
end
function rdO.manualOverlay(Wk8)
local ysx,E63=Wk8.ui,Wk8.p
local fjP,X0k,qOo=ysx.rect,ysx.desk,ysx.input
local d5r=Enum.TextXAlignment.Center
local Vic=fjP(ysx.gui,0,0,0,0)
Vic.Name="ManualDisplay"
Vic.Size=UDim2.fromScale(1,1)
Vic.ZIndex=3
Vic.Visible=false
local function GtA(XnR,BjP,FsV,PXf,Vwj,Ot0)
local iyF=ysx.label(XnR,BjP,3,0,FsV-6,PXf,Vwj,Ot0,nil,d5r)
X0k.fitLabel(iyF,11)
return iyF
end
local function YTD(erY,qFV,s63,cry,V3H,y4d,dOV)
local KNA=fjP(erY,s63,cry,V3H,y4d,ysx.row,10,1,"TextButton")
local aCU=GtA(KNA,qFV,V3H,y4d,16,ysx.cream)
KNA.Activated:Connect(dOV)
return KNA,aCU
end
local function G72(bZg)
bZg.AnchorPoint=Vector2.new(0.5,0.5)
bZg.Position=UDim2.fromScale(0.5,0.5)
end
local ird=fjP(Vic,0,6,304,48,ysx.shell,10,1)
local qe3=ysx.new("UIScale",ird,{Scale=1})
ird.AnchorPoint=Vector2.new(0.5,0)
ird.Position=UDim2.new(0.5,0,0,5)
ird.ZIndex=6
local PX4={}
local fgq
local qtP={energy={0.03,0.29},ability={0.03,0.47},timer={0.97,0.1},chase={0.97,0.28},pins={0.97,0.46}}
local function JQn(xk1)
local NOP=Vic.AbsoluteSize
local V5m=math.min(xk1.data.scale,math.max(0.1,(NOP.X-8)/xk1.width),math.max(0.1,(NOP.Y-62)/xk1.height))
local cta,Xmd=xk1.width*V5m,xk1.height*V5m
local Vr1=58
return V5m,math.max(0,NOP.X-cta-8),math.max(0,NOP.Y-Xmd-4-Vr1),Vr1
end
local Fhz,md1={},false


local function KJE()
local Tje=Vic.AbsoluteSize
local Vdd=math.max(1,Tje.X-8)
local ksW=math.max(1,Tje.Y-62)
local xAX,s23={},{}
for JN6,jVb in ipairs(Fhz)do
local sIg=jVb[5]
table.insert(sIg.touch and xAX or s23,sIg)
end
local DR8,AN8,Mqb=0,1,1
for nho=1,math.max(1,#xAX)do
for hYt=1,math.max(1,#s23)do
local nKR=math.ceil(#xAX/nho)*52+math.ceil(#s23/hYt)*46
local dZf=math.min(1,Vdd/math.max(#xAX>0 and nho*66 or 0,#s23>0 and hYt*158 or 0),ksW/nKR)
if dZf>DR8 then DR8,AN8,Mqb=dZf,nho,hYt end
end
end
local function adp(Df8,ncc,siV,D8L,vcI)
for ayP,ejl in ipairs(Df8)do
local q56=(ayP-1)%ncc
local xNe=math.min(#Df8-ayP+1+q56,ncc)
local LVO=(Tje.X-xNe*siV*DR8)/2+(q56*siV+2)*DR8
local M6o=vcI+(math.floor((ayP-1)/ncc)*D8L+2)*DR8
ejl.obj.Position=UDim2.fromOffset(LVO,M6o)
ejl.scale.Scale=DR8
end
end
adp(s23,Mqb,158,46,58)
adp(xAX,AN8,66,52,58+ksW-math.ceil(#xAX/AN8)*52*DR8)
end
local function vjh(pdk,rWQ,FNK,Hzh)
for wkR,D5c in ipairs(Fhz)do
if pdk<D5c[3]+3 and rWQ<D5c[4]+3 and pdk+FNK+3>D5c[1]and rWQ+Hzh+3>D5c[2]then return false end
end
return true
end
local function xee(PMZ)
local ZRA=Wk8.editing and fgq==PMZ or(not Wk8.editing and PMZ.touch and Wk8.on(PMZ.id))
ysx.theme.set(PMZ.obj,"BackgroundColor3",ZRA and ysx.mint or ysx.shell)
ysx.theme.set(PMZ.text,"TextColor3",ZRA and ysx.ink or ysx.cream)
end
local function qP0(gH8,uwS)
local jwg,fh7,Xau,Xl3=JQn(gH8)
gH8.scale.Scale=jwg
local MMK,TAu=4+fh7*gH8.data.x,Xl3+Xau*gH8.data.y
if uwS then
local Qut,g5k=jwg*gH8.width,jwg*gH8.height
if not md1 and not vjh(MMK,TAu,Qut,g5k)then
local SvV=math.huge
local v9X,jbd=MMK,TAu


local hcf,Z7D={MMK,4,4+fh7},{TAu,Xl3,Xl3+Xau}
for gNE,kDQ in ipairs(Fhz)do
table.insert(hcf,kDQ[1]-Qut-4)
table.insert(hcf,kDQ[3]+4)
table.insert(Z7D,kDQ[2]-g5k-4)
table.insert(Z7D,kDQ[4]+4)
end
for RsC,qee in ipairs(hcf)do
if qee<4 or qee>4+fh7 or(qee-v9X)^2>=SvV then continue end
for BcO,iTp in ipairs(Z7D)do
if iTp<Xl3 or iTp>Xl3+Xau then continue end
local wRL=(qee-v9X)^2+(iTp-jbd)^2
if wRL<SvV and vjh(qee,iTp,Qut,g5k)then MMK,TAu,SvV=qee,iTp,wRL end
end
end
if SvV==math.huge then md1=true end
end
table.insert(Fhz,{MMK,TAu,MMK+Qut,TAu+g5k,gH8})
end
gH8.obj.Position=UDim2.fromOffset(MMK,TAu)
xee(gH8)
end
local function txP(pea)
if not fgq then sIO("Layout","Tap a widget or button first.");return end
local Ryr=fgq.data
local Jy9=math.clamp(Ryr.scale+pea,fgq.touch and 1 or 0.8,1.6)
if math.abs(Ryr.scale-Jy9)<1e-6 then
if md1 and pea<0 then sIO("Minimum size","Select an on-screen button and tap Hide to free space.")end
return
end
Ryr.scale=Jy9
Wk8.arrange()
Wk8.dirty()
end
YTD(ird,"−",2,2,44,44,function()txP(-0.1)end)
YTD(ird,"+",50,2,44,44,function()txP(0.1)end)
YTD(ird,"Reset",98,2,72,44,function()
for LCe,IRj in pairs(PX4)do
IRj.data.x,IRj.data.y,IRj.data.scale=IRj.x,IRj.y,1
end
Wk8.arrange()
Wk8.dirty()
end)
YTD(ird,"Hide",174,2,58,44,function()
if not fgq or not fgq.touch then
sIO("Layout","Select a shortcut button to hide. Restore it in Shortcuts.")
return
end
if E63.wheelOnly and fgq.id=="wheel"then
sIO("Wheel only","Turn off Wheel only in Shortcuts before hiding this button.")
return
end
local UY2=E63.links[fgq.id]
UY2.touch=false
fgq,Wk8.drag=nil,nil
Wk8.dirty()
Wk8.arrange()
end)
YTD(ird,"Done",236,2,66,44,function()Wk8.finishOverlay()end)
local function TTW(uOJ)return uOJ.UserInputType==Enum.UserInputType.Touch end
local function IbH(CK2)return CK2.UserInputType==Enum.UserInputType.MouseButton1 end
local function bSA(kbD,iAE)
return kbD==iAE or(IbH(iAE)and(kbD.UserInputType==Enum.UserInputType.MouseMovement or IbH(kbD)))
end
local function OTu(WRS,MhM,CSz,wzQ)
local Mm3=(MhM and"touch."or"hud.")..WRS
if PX4[Mm3]then return PX4[Mm3]end
local tev,XW1=MhM and 62 or 154,MhM and 48 or 42
local N7Z=fjP(Vic,0,0,tev,XW1,ysx.shell,10,1,"TextButton")
N7Z.Name=Mm3
local EBc=GtA(N7Z,Wk8.actions[WRS].short,tev,WRS=="energy"and 31 or XW1,15,ysx.cream)
local MKt=E63.layout[Mm3]or{x=CSz,y=wzQ,scale=1}
if MhM then MKt.scale=math.max(1,MKt.scale)end
E63.layout[Mm3]=MKt
local Ofk={obj=N7Z,text=EBc,id=WRS,key=Mm3,data=MKt,touch=MhM,width=tev,height=XW1,x=CSz,y=wzQ,scale=ysx.new("UIScale",N7Z,{Scale=1})}
PX4[Mm3]=Ofk
if WRS=="energy"and not MhM then
local u5N=fjP(N7Z,9,31,tev-18,5,ysx.ink,3)
Ofk.bar=fjP(u5N,0,0,0,5,ysx.mint,3)
end
N7Z.InputBegan:Connect(function(gG6)
if not(TTW(gG6)or IbH(gG6))or Wk8.drag or Wk8.wheel.Visible or ysx.blocked()then return end
if Wk8.editing then
local Xo5=fgq
fgq=Ofk
if Xo5 then xee(Xo5)end
xee(Ofk)
if md1 then return end
local NEO,yek,zTw,Sat=JQn(Ofk)
local e75=N7Z.Position
local eHO=math.clamp((e75.X.Offset-4)/math.max(1,yek),0,1)
local NP4=math.clamp((e75.Y.Offset-Sat)/math.max(1,zTw),0,1)
Wk8.drag={input=gG6,origin=gG6.Position,tile=Ofk,x=eHO,y=NP4}
elseif MhM and not ysx.isOpen()then
Wk8.press(WRS,IbH(gG6)and"mouse"or gG6)
end
end)
return Ofk
end
p94(qOo.InputChanged:Connect(function(Maq)
local OOm=Wk8.drag
if not OOm or not bSA(Maq,OOm.input)then return end


local cdm,G1k=Maq.Position.X-OOm.origin.X,Maq.Position.Y-OOm.origin.Y
if not OOm.moved and cdm*cdm+G1k*G1k<9 then return end
OOm.moved=true
local UKi,Pbc,SEG=JQn(OOm.tile)
local SdD=OOm.tile.data
SdD.x=math.clamp(OOm.x+cdm/math.max(1,Pbc),0,1)
SdD.y=math.clamp(OOm.y+G1k/math.max(1,SEG),0,1)
qP0(OOm.tile)
Wk8.dirty()
end))
function Wk8.endPointer(Uxv)
if Wk8.drag and bSA(Uxv,Wk8.drag.input)then Wk8.drag=nil;Wk8.arrange()end
Wk8.release(IbH(Uxv)and"mouse"or Uxv)
end
local BU6=fjP(Vic,0,0,0,0)
Wk8.wheel=BU6
BU6.Name="QuickWheel"
BU6.Size=UDim2.fromScale(1,1)
BU6.ZIndex=8
BU6.Active=true
BU6.Visible=false


local D41=fjP(BU6,0,0,0,0,ysx.ink)
D41.Name="WheelBackdrop"
D41.BackgroundTransparency=0.27

local function Fhs(aqp,f3V,O7L,NFg,rIi,Udd,guA,b1u,Jig)
local Tgg=fjP(aqp,f3V,O7L,NFg,rIi,Udd,0,b1u,Jig)
local kiD=Instance.new("UICorner")
kiD.CornerRadius=UDim.new(0,guA)
kiD.Parent=Tgg
return Tgg
end
local euQ=Fhs(BU6,0,0,364,364,ysx.ink,182,2)
G72(euQ)
euQ.ZIndex=2
local yG9=ysx.new("UIScale",euQ,{Scale=1})
local function zWI()
local n8v,T6I=ysx.selection:GetGuiInset()
D41.Position=UDim2.fromOffset(-n8v.X,-n8v.Y)
D41.Size=UDim2.new(1,n8v.X+T6I.X,1,n8v.Y+T6I.Y)
local HbB=Vic.AbsoluteSize
yG9.Scale=math.max(0.1,math.min(1,(HbB.X-12)/364,(HbB.Y-12)/364))
end
p94(ysx.selection:GetPropertyChangedSignal("TopbarInset"):Connect(zWI))
p94(Vic:GetPropertyChangedSignal("AbsoluteSize"):Connect(zWI))
Fhs(euQ,4,4,356,356,ysx.mint,178)
Fhs(euQ,7,7,350,350,ysx.shell,175)
Fhs(euQ,14,14,336,336,ysx.card,168)
Fhs(euQ,18,18,328,328,ysx.shell,164)
local Tq4={ysx.mint,ysx.blue,ysx.lilac,ysx.pink,ysx.gold,ysx.peach}
local Zcp={fov="eye",rear="eye",shoulder="offset-arrows",steady="sliders-horizontal",zoom="search",
aim="radar",reduce="moon",light="palette",fade="ghost",ability="zap",energy="battery-charging",
timer="radio",chase="heart",pins="radar",mark="gem",undo="minus",next="layers"}
local oES={}
for pKO=1,6 do
local ckV=tostring(pKO)
local v4c=math.pi*(pKO-1)/3
local fkI,XXh=math.round(182+math.sin(v4c)*112),math.round(182-math.cos(v4c)*112)
local myH=Tq4[pKO]
local hMi=v4c+math.pi/6
for Peu=-1,1 do
local IxM=hMi+Peu*0.062
local RX2=Peu==0 and 6 or 3
Fhs(euQ,182+math.sin(IxM)*147-RX2/2,182-math.cos(IxM)*147-RX2/2,RX2,RX2,Peu==0 and myH or ysx.quiet,RX2/2)
end
Fhs(euQ,fkI-54,XXh-42,108,92,ysx.ink,35)
local YGQ=Fhs(euQ,fkI-52,XXh-44,104,86,myH,33,2,"TextButton")
YGQ.Name="WheelSlot"..ckV
local Xwm=Fhs(YGQ,3,3,98,80,ysx.row,30)
local yNc,du5=ysx.icon(Xwm,"tv",35,9,28,myH)
local w46=ysx.label(Xwm,"",2,40,94,26,18,ysx.cream,ysx.display,d5r)
X0k.fitLabel(w46,12)
local vnk=Fhs(Xwm,40,69,18,4,myH,2)
ysx.click(YGQ,function()
if not BU6.Visible then return end
BU6.Visible=false
Wk8.press(E63.wheel[ckV])
end,true)
oES[ckV]={face=Xwm,label=w46,draw=du5,led=vnk,tone=myH}
end
local MtC=Fhs(euQ,134,134,96,96,ysx.ink,48,2,"TextButton")
Fhs(MtC,4,4,88,88,ysx.mint,44)
Fhs(MtC,7,7,82,82,ysx.ink,41)
ysx.icon(MtC,"tv",29,14,38,ysx.mint)
ysx.label(MtC,"Close",4,52,88,24,16,ysx.cream,ysx.display,d5r)
ysx.click(MtC,function()BU6.Visible=false end,true)
function Wk8.toggleWheel()
if BU6.Visible then BU6.Visible=false;return end
if ysx.isOpen()then ysx.menu(false)end
if ysx.isOpen()then return end
Wk8.cancel()
zWI()
for ezy,yEl in pairs(oES)do
local fEP=E63.wheel[ezy]
local ojc=Wk8.on(fEP)
yEl.label.Text=Wk8.actions[fEP].short
yEl.draw(Zcp[fEP]or"tv")
yEl.led.Visible=ojc
ysx.theme.set(yEl.face,"BackgroundColor3",ojc and ysx.ink or ysx.row)
ysx.theme.set(yEl.label,"TextColor3",ojc and yEl.tone or ysx.cream)
end
BU6.Visible=true
end
function Wk8.edit()
ysx.menu(false)
if ysx.isOpen()then return end
Wk8.editing=true
fgq=nil
Wk8.arrange()

end
function Wk8.finishOverlay()
Wk8.drag=nil
BU6.Visible=false
if Wk8.editing then
Wk8.editing=false
ysx.menu(true)
end
end
local wYs=fjP(Vic,0,0,0,0)
G72(wYs)
wYs.Name="Crosshair"

wYs.ZIndex=5
wYs.Interactable=false
wYs.Active=false
local ShP={fjP(wYs,0,0,0,0,ysx.mint,0),fjP(wYs,0,0,0,0,ysx.mint,0),fjP(wYs,0,0,0,0,ysx.mint,40)}
local Np9=fjP(wYs,0,0,0,0,nil,40)
G72(Np9)
local pJH=ysx.new("UIStroke",Np9,{Thickness=2,Color=ysx.mint})
for yLe,q1T in ipairs(ShP)do G72(q1T)end
local yh4={"92E6B8","FFFFFF","FFD477","FF7089","9DDFF4"}

local function saW()
local Nlp=E63.view
wYs.Visible=Wk8.on("aim")
local sWM,fjA=ysx.selection:GetGuiInset()
wYs.Position=UDim2.new(0.5,(fjA.X-sWM.X)/2,0.5,(fjA.Y-sWM.Y)/2)
local xrY=Color3.fromHex(yh4[Nlp.tint])
for ebs,XZ5 in ipairs(ShP)do
XZ5.Visible=(ebs==3 and Nlp.shape==2)or(ebs~=3 and Nlp.shape==1)
ysx.theme.bindings[XZ5]=nil
XZ5.BackgroundColor3=xrY
XZ5.Size=UDim2.fromOffset(ebs==2 and 2 or Nlp.size,ebs==1 and 2 or Nlp.size)
end
Np9.Visible=Nlp.shape==3
Np9.Size=UDim2.fromOffset(Nlp.size,Nlp.size)
ysx.theme.bindings[pJH]=nil
pJH.Color=xrY
end
p94(ysx.selection:GetPropertyChangedSignal("TopbarInset"):Connect(saW))
p94(BU6:GetPropertyChangedSignal("Visible"):Connect(function()
if FOP and X0k.wheelAlerts then X0k.wheelAlerts(BU6.Visible)end
end))
local Nec={}
function Wk8.clearPins()
for Q8j,cwo in ipairs(Nec)do cwo.obj:Destroy()end
table.clear(Nec)
end
function Wk8.removePin()
local lWZ=table.remove(Nec)
if lWZ then lWZ.obj:Destroy()else sIO("Waypoints","No markers on this floor.")end
end
function Wk8.drop()
local zm4=bHy()
if not zm4 or not Wk8.floorActive then sIO("Waypoints","Wait for an active floor.");return end
if#Nec>=6 then sIO("Waypoints","Remove a marker first. Six per floor.");return end
local eYx=fjP(Vic,0,0,98,26,ysx.ink,8)
eYx.AnchorPoint=Vector2.new(0.5,1)
table.insert(Nec,{obj=eYx,label=GtA(eYx,"",98,26,14,ysx.mint),at=zm4.Position})
E63.view.pins=true
Wk8.changed(true)
sIO("Waypoints","Marked position "..#Nec)
end
local function BrZ(kCu,nPT,tI6,vuH,RvS,wpl,X0h)
local mei,po8=tI6.X/2+wYs.Position.X.Offset,tI6.Y/2+wYs.Position.Y.Offset
local fnA=E63.view.size/2+3
local ywF=math.clamp(nPT.X,49,math.max(49,tI6.X-49))
local Tri=math.clamp(nPT.Y,26,math.max(26,tI6.Y))
for PfZ,O7R in ipairs({0,-102,102})do
local t7n=ywF+O7R
if t7n<49 or t7n>tI6.X-49 then continue end
for si1=0,18 do
local oLL=Tri+(si1%2==0 and-1 or 1)*math.ceil(si1/2)*28
if oLL<26 or oLL>tI6.Y or not vjh(t7n-49,oLL-26,98,26)then continue end
if vuH and t7n+49>vuH-4 and t7n-49<vuH+wpl+4
and oLL>RvS-4 and oLL-26<RvS+X0h+4 then continue end
if wYs.Visible and math.abs(t7n-mei)<49+fnA and math.abs(oLL-13-po8)<13+fnA then continue end
local qrT=true
for bce=1,kCu-1 do
local eKn=Nec[bce].obj
local e6b=eKn.Position
if eKn.Visible and math.abs(e6b.X.Offset-t7n)<100 and math.abs(e6b.Y.Offset-oLL)<28 then qrT=false;break end
end
if qrT then return UDim2.fromOffset(t7n,oLL)end
end
end

return nil
end
local YRc=0
local function CxU()
if not FOP or not Vic.Visible or#Nec==0 then return end
local noV=os.clock()
if noV<YRc then return end
YRc=noV+1/30
local F9L,kOs=workspace.CurrentCamera,bHy()


local qxI,dEn,UAT,baZ
if ysx.reopen.Visible then
local Y5g=ysx.reopen.AbsolutePosition-Vic.AbsolutePosition
local lC4=ysx.reopen.AbsoluteSize
qxI,dEn,UAT,baZ=Y5g.X,Y5g.Y,lC4.X,lC4.Y
end
for Ouu,qx6 in ipairs(Nec)do
local jjE=false
if not Wk8.editing and F9L and kOs and Wk8.floorActive and Wk8.on("pins")then
local HYt,C7M=F9L:WorldToScreenPoint(qx6.at)
if C7M then
local VZW=Vic.AbsoluteSize
local lmh=BrZ(Ouu,HYt,VZW,qxI,dEn,UAT,baZ)
if not lmh then qx6.obj.Visible=false;continue end
qx6.obj.Position=lmh
local Btv="P"..Ouu.." · "..math.round((kOs.Position-qx6.at).Magnitude).." st"
if qx6.label.Text~=Btv then qx6.label.Text=Btv end
jjE=true
end
end
qx6.obj.Visible=jjE
end
end
p94(rsq.RenderStepped:Connect(CxU))
function Wk8.tickHUD()
if not Vic.Visible then return end
local vmH=NKt()
local mmH=vmH and vmH:FindFirstChild("Stats")
local sUY,SoS=Wk8.read(mmH,"CurrentStamina"),Wk8.read(mmH,"Stamina")
local g7O=rdO.manualCooldown(Wk8,vmH)
local NAj="Waypoints"
if not Wk8.editing then
local lyO=Wk8.floorActive and bHy()
NAj=lyO and"No markers"or"Pins   N/A"
if lyO and Wk8.on("pins")then
local iD8,AZq=math.huge,nil
for nEF,g4z in ipairs(Nec)do
local p5k=(lyO.Position-g4z.at).Magnitude
if p5k<iD8 then iD8,AZq=p5k,nEF end
end
if AZq then NAj="Nearest P"..AZq.." · "..math.round(iD8).." st"end
end
end
local b1Q={
pins=NAj,
timer=(Wk8.partial and Wk8.floorActive and"Partial   "or"Floor   ")..(Wk8.floorActive and Wk8.duration(Wk8.elapsed)or"N/A"),
chase="Chase   "..(Wk8.chaseKnown and(Wk8.chasing and Wk8.duration(Wk8.chase)or"Idle")or"N/A"),
ability="Cooldown   "..(g7O and string.format("%.4g",g7O)or"N/A"),
energy="Stamina   N/A"
}
local fBu=0
if type(sUY)=="number"and type(SoS)=="number"and sUY>=0 and sUY<1e9 and SoS>0 and SoS<1e9 then
b1Q.energy=string.format("Stamina  %g / %g",math.round(sUY*10)/10,math.round(SoS*10)/10)
fBu=math.clamp(sUY/SoS,0,1)
end
for oZ3,v1e in pairs(b1Q)do
local sh4=PX4["hud."..oZ3]
if sh4 and sh4.obj.Visible then
if sh4.text.Text~=v1e then sh4.text.Text=v1e end
if sh4.bar and sh4.ratio~=fBu then sh4.ratio=fBu;sh4.bar.Size=UDim2.fromScale(fBu,1)end
end
end
end
function Wk8.updateSwitch(moI)

if qtP[moI]then Wk8.arrange();return end
if moI=="aim"then saW()end
local RCf=PX4["touch."..moI]
if RCf then xee(RCf)end
end

local x7a={}
local Tkd=false



function Wk8.alertCorner(QfK,zy7,EdJ,SH1,RF2)
local VSy=math.huge
local jnA,cup,rHr,f7P
for zvv,Eeg in ipairs({zy7,not zy7})do
for XQV,Weq in ipairs({EdJ,not EdJ})do
local BUb=Eeg and 12 or QfK.X-SH1-12
local YSz=Wk8.editing or BUb<66
local sFj=YSz and 66 or 12
local FaP=math.max(1,QfK.Y-sFj-12)
local Dhe=math.min(RF2,FaP)
local YzM=Weq and sFj or QfK.Y-12-Dhe
local gZS=0
for jgy,JYV in ipairs(Fhz)do
local IVo=math.max(0,math.min(BUb+SH1,JYV[3])-math.max(BUb,JYV[1]))
gZS+=IVo*math.max(0,math.min(YzM+Dhe,JYV[4])-math.max(YzM,JYV[2]))
end
if gZS<VSy then
VSy,jnA,cup=gZS,Eeg,Weq
rHr=Weq and sFj or 12
f7P=rHr+FaP
end
end
end
return jnA,cup,rHr,f7P
end
function Wk8.arrange()
Vic.Visible=not ysx.isOpen()
ird.Visible=Wk8.editing==true
local GhK=Vic.AbsoluteSize.X
local TRe=ysx.reopen.Position.X.Offset+ysx.reopen.Size.X.Offset+5
local cBT=math.clamp((GhK-TRe-4)/304,0.1,1)
qe3.Scale=cBT
ird.Position=UDim2.fromOffset(math.max(GhK/2,TRe+152*cBT),5)
zWI()
saW()
for eeH,SDT in pairs(PX4)do SDT.shown=false end
local mZp={}
local xbx=Vic.AbsoluteSize
local I26={xbx.X,xbx.Y}
table.clear(Fhz)
md1=false
local function pwz(y9G)
y9G.shown=true
y9G.obj.Interactable=Wk8.editing==true or y9G.touch
y9G.obj.Active=y9G.obj.Interactable
y9G.obj.Selectable=false
table.insert(mZp,y9G)
table.insert(I26,y9G.key)
table.insert(I26,y9G.data.x)
table.insert(I26,y9G.data.y)
table.insert(I26,y9G.data.scale)
end
local DI4=0
for qx0,Pnv in ipairs(Wk8.order)do
if(E63.wheelOnly and Pnv=="wheel")or(not E63.wheelOnly and E63.links[Pnv].touch)then
pwz(OTu(Pnv,true,math.max(0,0.96-0.23*math.floor(DI4/4)),0.16+(DI4%4)*0.21))
DI4+=1
end
end
for yRr,aCc in ipairs({"energy","ability","timer","chase","pins"})do
local X6z=qtP[aCc]
if Wk8.editing or Wk8.on(aCc)then pwz(OTu(aCc,false,X6z[1],X6z[2]))end
end
for hQO,GzA in pairs(PX4)do
if GzA.obj.Visible~=GzA.shown then GzA.obj.Visible=GzA.shown end
end
local CCi=table.concat(I26,"/")
local C95
for hka,GBO in ipairs(x7a)do
if GBO.key==CCi then C95=GBO;break end
end
if C95 then
md1=C95.packed
for Has,BLk in ipairs(mZp)do
local wiw=C95[Has][1]
local TJJ=BLk.obj.Position
if TJJ.X.Offset~=wiw.X.Offset or TJJ.Y.Offset~=wiw.Y.Offset then BLk.obj.Position=wiw end
if BLk.scale.Scale~=C95[Has][2]then BLk.scale.Scale=C95[Has][2]end
xee(BLk)
end
else
for lbG,YJq in ipairs(mZp)do qP0(YJq,true)end
if md1 then KJE()end
C95={key=CCi,packed=md1}
for ndU,u4z in ipairs(mZp)do C95[ndU]={u4z.obj.Position,u4z.scale.Scale}end
if#x7a>=8 then table.remove(x7a,1)end
table.insert(x7a,C95)
end
if Wk8.editing and md1 and not Tkd then
sIO("Layout packed","Drag paused. Shrink or hide tiles, or choose Wheel only in Shortcuts.")
elseif Wk8.editing and not md1 and Tkd then
sIO("Layout","All tiles fit. Drag to move them.")
end
Tkd=Wk8.editing and md1

table.clear(Fhz)
for gQg,WLs in ipairs(mZp)do
local Kdn,jDR,Lmt=WLs.obj.Position.X.Offset,WLs.obj.Position.Y.Offset,WLs.scale.Scale
table.insert(Fhz,{Kdn,jDR,Kdn+WLs.width*Lmt,jDR+WLs.height*Lmt,WLs})
end
if X0k.layoutAlerts then X0k.layoutAlerts()end
Wk8.guard("HUD",Wk8.tickHUD)
end
p94(Vic:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()Wk8.drag=nil;Wk8.arrange()end))
end

function rdO.manualPanel(N9c)
local Bx3,Y9J=N9c.ui,N9c.p
local kIB,QMz=Bx3.lists[1],Bx3.lists[2]
local EEI=Bx3.desk

local Zk7,sWZ={},{}
local VFr="Session"
local bgt,ns6=1,1
local function ftL(Fm1,Bx7,RdA,CSY,Ksd,GZj,E32)
local oZY=Bx3.label(Fm1,Bx7,RdA,0,CSY,46,Ksd,GZj,nil,E32)
EEI.fitLabel(oZY,11)
return oZY
end
local function Myd(BVC)
table.insert(Zk7,BVC)
end
function N9c.paint()
for TNe,APX in ipairs(Zk7)do APX()end
end
local function ghq(cgL,FkJ,kbP)
local YTL=Bx3.slot(QMz,46,Bx3.row,kbP and"TextButton"or"Frame")
YTL.Name="Manual_"..cgL
ftL(YTL,cgL,9,FkJ and 155 or 265,16,Bx3.cream)
if FkJ then
local fJd=ftL(YTL,"",166,107,15,Bx3.mint,Enum.TextXAlignment.Right)
Myd(function()
local m54=FkJ()
local U9N=type(m54)=="boolean"and(m54 and"On"or"Off")or tostring(m54)
if fJd.Text~=U9N then fJd.Text=U9N end
if type(m54)=="boolean"then Bx3.theme.set(fJd,"TextColor3",m54 and Bx3.mint or Bx3.quiet)end
end)
end
if kbP then Bx3.click(YTL,kbP)end
return YTL
end
local function O0h(tzv)
local vwW=Bx3.slot(QMz,58,nil)
local XYD=Bx3.label(vwW,tzv,7,0,268,58,14,Bx3.quiet)
XYD.TextWrapped=true
EEI.fitLabel(XYD,12)
return XYD
end
local function K81(M5q,ygw,NJV)
local UoT=Bx3.slot(QMz,46,Bx3.row)
ftL(UoT,M5q,8,113,15,Bx3.cream)
local NNF=ftL(UoT,"",168,70,15,Bx3.mint,Enum.TextXAlignment.Center)
Myd(function()
local vRf=tostring(ygw())
if NNF.Text~=vRf then NNF.Text=vRf end
end)
for ra2,r2H in ipairs({-1,1})do
local Nsb=Bx3.rect(UoT,r2H<0 and 123 or 239,1,44,44,Bx3.ink,9,0,"TextButton")
Nsb.Name=M5q..(r2H<0 and"Less"or"More")
ftL(Nsb,r2H<0 and"−"or"+",0,44,21,Bx3.cream,Enum.TextXAlignment.Center)
Bx3.click(Nsb,function()NJV(r2H);N9c.paint()end)
end
end
local function s4N(BqY,CsA,N2N,ENj)
local lIA=N9c.limits[BqY]
K81(CsA,function()
local v0b=Y9J.view[BqY]
return ENj and ENj[v0b]or tostring(v0b)..(N2N or"")
end,function(QX6)
local uXM=Y9J.view[BqY]+lIA[3]*QX6
if BqY=="side"and uXM==0 then uXM=QX6 end
Y9J.view[BqY]=math.clamp(uXM,lIA[1],lIA[2])
N9c.changed(true)
end)
end
local function DSv(ev2)
ghq(N9c.actions[ev2].name,function()return N9c.on(ev2)end,function()N9c.press(ev2)end)
end
local function toX(MGB,XOE)
ghq(MGB,function()return N9c.confirm==MGB and"Confirm?"or"›"end,function()
if N9c.confirm==MGB then
N9c.confirm=nil
XOE()
else N9c.confirm=MGB end
N9c.paint()
end)
end
local jVi={}
function jVi.Camera()
DSv("fov")
s4N("angle","Field of view","°")
DSv("rear")
DSv("shoulder")
s4N("side","Offset"," st")
DSv("steady")
s4N("smooth","Smoothing"," / 5")
DSv("zoom")
s4N("zoomAngle","Zoom FOV","°")
O0h("Negative offsets move left. Rear view overrides shoulder view. Zoom stays below the current FOV.")
end
function jVi.Visuals()
DSv("aim")
s4N("shape","Shape","",{"Plus","Dot","Ring"})
s4N("size","Size"," px")
s4N("tint","Color","",{"Mint","White","Gold","Pink","Blue"})
DSv("reduce")
O0h("Reduces bloom, sun rays, depth of field and scene blur. Menu blur stays available.")
DSv("light")
s4N("brightness","Brightness","%")
s4N("contrast","Contrast","%")
s4N("saturation","Saturation","%")
DSv("fade")
s4N("opacity","Fade","%")
end
function jVi.HUD()
ghq("Edit HUD & buttons",nil,N9c.edit)
O0h("Drag a tile and use + or − to resize. Hide removes a shortcut button until restored in Shortcuts.")
for fhi,jMh in ipairs({"energy","ability","timer","chase","pins"})do DSv(jMh)end
ghq("Mark current position",nil,N9c.drop)
ghq("Remove last marker",nil,N9c.removePin)
ghq("Clear markers",nil,N9c.clearPins)
O0h("Cooldown shows the first slot’s value as reported. Zero alone does not guarantee availability.")
O0h("Move or resize the nearest pin widget in Edit HUD. Your markers clear on the next floor.")
end
function jVi.Shortcuts()
local function BXZ()return N9c.order[bgt]end
local function N2m()return Y9J.links[BXZ()]end
K81("Shortcut",function()return bgt.." / "..#N9c.order end,function(KxF)
bgt=(bgt-1+KxF)%#N9c.order+1
N9c.capture=nil
end)
ghq("Selected action",function()return N9c.actions[BXZ()].name end)
ghq("Assign key",function()return N9c.capture and"Press key"or N9c.keyName(N2m())or"None"end,function()
N9c.capture=not N9c.capture and BXZ()or nil
N9c.paint()
end)
ghq("Clear key",nil,function()
N9c.cancel()
N9c.assignKey(BXZ(),nil)
N9c.paint()
end)
ghq("Input mode",function()
if N9c.actions[BXZ()].group=="Action"then return"Press"end
return N2m().hold and"Hold"or"Toggle"
end,function()
N9c.cancel()
if N9c.actions[BXZ()].group~="Action"then N2m().hold=not N2m().hold;N9c.dirty();N9c.paint()end
end)
ghq("Wheel only",function()return Y9J.wheelOnly end,function()
N9c.cancel()
Y9J.wheelOnly=not Y9J.wheelOnly
N9c.changed(true)
end)
O0h("Wheel only hides individual buttons. Turn it off to restore their saved positions.")
ghq("On-screen button",function()return N2m().touch end,function()
N9c.cancel()
N2m().touch=not N2m().touch
N9c.changed(true)
end)
ghq("Edit HUD & buttons",nil,N9c.edit)
O0h("Hold temporarily reverses a switch. Tap a name below to select its shortcut.")
for Due,xjw in ipairs(N9c.order)do
ghq(N9c.actions[xjw].name,function()return N9c.keyName(Y9J.links[xjw])or"›"end,function()
N9c.capture=nil
bgt=Due
QMz.body.CanvasPosition=Vector2.zero
N9c.paint()
end)
end
end
function jVi.Wheel()
ghq("Open quick wheel",nil,N9c.toggleWheel)
O0h("Six slots run clockwise from the top. Tap to toggle. Repeats allowed. Bind the wheel in Shortcuts.")
for ItV=1,6 do
local ks1=tostring(ItV)
K81("Slot "..ks1,function()return N9c.actions[Y9J.wheel[ks1]].short end,function(QX7)
local CEY=table.find(N9c.order,Y9J.wheel[ks1])
Y9J.wheel[ks1]=N9c.order[(CEY-1+QX7)%(#N9c.order-1)+1]
N9c.dirty()
end)
end
end
function jVi.Presets()
O0h("Saves camera, visual and HUD switches. Rear view and zoom are temporary. Layout and keys stay put.")
K81("Save slot",function()return ns6 end,function(H0y)
N9c.confirm=nil
ns6=(ns6-1+H0y)%4+1
end)
toX("Save view",function()
Y9J.presets[tostring(ns6)]=N9c.snapshot(Y9J.view)
Y9J.slot=ns6
N9c.dirty()
sIO("Manual","Saved preset "..ns6)
end)
for gcy=1,4 do
ghq("Load preset "..gcy,function()return Y9J.presets[tostring(gcy)]and(Y9J.slot==gcy and"Last used"or"Load")or"Empty"end,function()N9c.load(gcy)end)
end
ghq("Next saved preset",nil,function()N9c.press("next")end)
end
function jVi.Statistics()
local DQn=Bx3.slot(QMz,48,nil)
for ufj,ftB in ipairs({"Session","Lifetime"})do
local DLA=Bx3.rect(DQn,(ufj-1)*143,1,139,46,Bx3.row,9,0,"TextButton")
local g06=ftL(DLA,ftB,0,139,16,Bx3.cream,Enum.TextXAlignment.Center)
Myd(function()
Bx3.theme.set(DLA,"BackgroundColor3",VFr==ftB and Bx3.mint or Bx3.row)
Bx3.theme.set(g06,"TextColor3",VFr==ftB and Bx3.ink or Bx3.cream)
end)
Bx3.click(DLA,function()VFr=ftB;N9c.confirm=nil;N9c.paint()end)
end
ghq("Storage",function()return N9c.statStorage end)
local KAx=O0h("")
Myd(function()
local WBG="Both tabs persist across launches. Tap Reset twice to clear only this tab."
for YQ0,pik in pairs(N9c.unknown[VFr])do
if pik then WBG="Incomplete history. + shows values since recovery. Reset clears only this tab.";break end
end
WBG=N9c.storageNotice()or WBG
if KAx.Text~=WBG then KAx.Text=WBG end
end)
for d19,rme in ipairs(N9c.metrics)do
local TPJ=rme[1]
ghq(rme[2],function()
local pIl=N9c.stats[VFr][TPJ]
local C2M=not N9c.statAvailable(TPJ)
local wAF=N9c.unknown[VFr][TPJ]
if pIl==0 and(wAF or C2M or TPJ=="fast")then return"N/A"end
return(wAF and"+"or"")..(rme[3]and N9c.duration(pIl)or tostring(pIl))..(C2M and" *"or"")
end)
end
O0h("* Live data unavailable. + Tracked since recovery. Clears count on the next floor.")
ghq("Reset records",function()
if N9c.confirm==VFr then return"Clear "..VFr.."?"end
if N9c.resetPending[VFr]then return N9c.statStorage=="Memory only"and"Memory only"or"Not saved"end
return VFr
end,function()
if N9c.confirm==VFr then
N9c.confirm=nil
N9c.resetStats(VFr)
else N9c.confirm=VFr end
N9c.paint()
end)
end
local function ZHU(ria)
N9c.confirm,N9c.capture=nil,nil
N9c.category=ria
for q4n,yjg in pairs(sWZ)do
Bx3.theme.set(yjg[1],"BackgroundColor3",ria==q4n and Bx3.mint or Bx3.row)
Bx3.theme.set(yjg[2],"TextColor3",ria==q4n and Bx3.ink or Bx3.cream)
end
EEI.releaseFeedback(QMz.body)
QMz.body:ClearAllChildren()
table.clear(Zk7)
QMz.y=0
QMz.body.CanvasPosition=Vector2.zero
jVi[ria]()
N9c.paint()
end
for FPx,Gm7 in ipairs({"Camera","Visuals","HUD","Shortcuts","Wheel","Presets","Statistics"})do
local PQF=Bx3.slot(kIB,46,Bx3.row,"TextButton")
PQF.Name="Manual"..Gm7
local Xez=ftL(PQF,Gm7=="HUD"and"HUD & waypoints"or Gm7,12,252,17,Bx3.cream)
sWZ[Gm7]={PQF,Xez}
Bx3.click(PQF,function()ZHU(Gm7)end)
end
ZHU("Camera")
end

function rdO.smallView(jl7)
return jl7.X<720 or jl7.Y<456
end
function rdO.manualWarning(hMj)
local FY5=hMj.ui
local F9J,ADd=FY5.surface,FY5.desk
local function GbQ()return rdO.smallView(F9J.AbsoluteSize)end
local function ZDf()return GbQ()and not hMj.p.skip end
function hMj.initialMode()
if ZDf()then
ADd.resumeAdvanced=ADd.startSimple==false
return true
end
return ADd.startSimple~=false
end
local TqF=false
function hMj.notice()
local DA9=F9J.AbsoluteSize
if not TqF and DA9.X>0 and DA9.Y>0 and ZDf()then
TqF=true
sIO("Small screen detected","The full Advanced menu may not fit on your screen.")
end
end
function hMj.resetWarnings()
hMj.p.skip=false
hMj.dirty()
sIO("Interface","Small-screen warnings are on.")
end
local function Uym()
if not hMj.warning then return end
local H8S=F9J.AbsoluteSize
hMj.warning.scale.Scale=math.max(0.01,math.min(1,(H8S.X-12)/316,(H8S.Y-12)/268))
end
p94(F9J:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
Uym()
if F9J.Visible then hMj.notice()end
end))
function hMj.dismiss()
local jjT=hMj.warning
if not jjT then return end
hMj.warning=nil
if FOP then
F9J.Interactable=true
ADd.refocus(jjT.layer,jjT.focus)
end
jjT.layer:Destroy()
end
function hMj.requestAdvanced()
if hMj.warning or not F9J.Interactable then return end
if not ZDf()then FY5.openAdvanced();return end
hMj.cancel()
ADd.endGesture()
ADd.cancelDialogs()
local bHg=FY5.rect(FY5.gui,0,0,0,0,FY5.ink,0)
bHg.Name="SmallScreenWarning"
bHg.Active=true
bHg.Size=UDim2.fromScale(1,1)
bHg.ZIndex=30
bHg.BackgroundTransparency=0.22
local BbA=FY5.rect(bHg,0,0,316,268,FY5.shell,16,2)
BbA.AnchorPoint=Vector2.new(0.5,0.5)
BbA.Position=UDim2.fromScale(0.5,0.5)
local wMq=Enum.TextXAlignment.Center
local rN3={layer=bHg,scale=FY5.new("UIScale",BbA,{Scale=1})}
hMj.warning=rN3
local function Luw(wYv,V8V,Y6p,LmP,tHr,S3R,evm,Fcl)
local XpN=FY5.label(wYv,V8V,Y6p,LmP,tHr,S3R,evm,Fcl,nil,wMq)
ADd.fitLabel(XpN,12)
return XpN
end
Luw(BbA,"Open Advanced mode?",12,10,292,30,21,FY5.cream)
local ksi=Luw(BbA,"Some controls may be hard to see or reach on this screen.",20,42,276,47,16,FY5.quiet)
ksi.TextWrapped=true
for xJE,SNh in ipairs({"Open","Open, do not show again.","Don't open"})do
local nPi=FY5.rect(BbA,16,96+(xJE-1)*54,284,46,xJE==1 and FY5.mint or FY5.row,10,0,"TextButton")
Luw(nPi,SNh,6,0,272,46,16,xJE==1 and FY5.ink or FY5.cream)
if xJE==3 then rN3.focus=ADd.refocus(F9J,nPi)or FY5.fallback end
nPi.Activated:Connect(function()
if hMj.warning~=rN3 or not FOP then return end
hMj.dismiss()
if xJE==2 then hMj.p.skip=true;hMj.dirty()end
if xJE~=3 then FY5.openAdvanced()end
end)
end
F9J.Interactable=false
Uym()
end
end

Dcx="menu"
local BSJ
;(function()
local kv9=game:GetService("UserInputService")
local isJ=game:GetService("HttpService")
local wgB=Color3.fromHex
local pfh,om5,pOA,bAm=wgB("081E1A"),wgB("10332D"),wgB("19423B"),wgB("245249")
local pLx,Nea,T9F=wgB("FFF9E9"),wgB("C4DFD6"),wgB("92E6B8")
local Eeb,xAD,nOe,rr4,hbJ=wgB("FF9189"),wgB("FFD477"),wgB("9DDFF4"),wgB("BCD1FF"),wgB("FFA6B8")
local faq,xr6,MsY=Enum.Font.FredokaOne,Enum.Font.BuilderSansBold,Enum.Font.Code


local cfs={
fit=Iz3(),text=Iz3(),corners=Iz3(),borders=Iz3(),symbols=Iz3(),virtual=Iz3(),panels=Iz3(),
index={},known={},sections={},controls={},favorites={},revert={},
}


function cfs.refocus(JWQ,vKZ)
local ORG=cfs.selectionService
local QD0=ORG and ORG.SelectedObject
if not QD0 or not(QD0==JWQ or QD0:IsDescendantOf(JWQ))then return end
ORG.SelectedObject=vKZ
return QD0
end


function cfs.listFolder(uqi)
local LCu,OjC=pcall(listfiles,uqi)
if not LCu then return false end
if type(OjC)~="table"or getmetatable(OjC)~=nil then return false,nil,true end
local fsW,Fxh,M21=0,0,false
for Eu4,XPp in next,OjC do
if type(Eu4)~="number"or Eu4<1 or Eu4%1~=0 then return false,nil,true end
if type(XPp)~="string"or XPp:find("%z")or not XPp:match("[^/\\]+$")then M21=true end
fsW+=1
Fxh=math.max(Fxh,Eu4)
end
if fsW~=Fxh then return false,nil,true end

return true,OjC,M21
end


function cfs.settingsFile(Dor,KbT)
local CWa=Dor..".bak"
local function s6n()
return not rdO.stop or UDn.DandyHubStop==rdO.stop
end
local function uqX(rh1)
if type(rh1)~="string"or#rh1>32768 then return nil end
local zVA,P6C=pcall(isJ.JSONDecode,isJ,rh1)
if not zVA or type(P6C)~="table"then return nil end
if(P6C.Version~=nil and P6C.Version~=1)or(P6C.version~=nil and P6C.version~=1)then
return nil,true
end
local GPu,TIF=KbT(P6C)
if GPu then return P6C,nil,TIF end
return nil
end
local function VgQ(mfT)
if type(isfile)=="function"then
local h7E,oiD=pcall(isfile,mfT)
if h7E and type(oiD)=="boolean"then return not oiD end
end
if type(listfiles)=="function"then
for qEw,j32 in ipairs({".",""})do
local GXr,YLz,fmI=cfs.listFolder(j32)
if fmI then return false end
if GXr then
for oEx,Cym in ipairs(YLz)do
local WFw=type(Cym)=="string"and Cym:match("([^/\\]+)$")
if WFw and WFw:lower()==mfT:lower()then return false end
end
return true
end
end
end
return false
end
local function M41(XaJ)
if type(readfile)~="function"then return nil,nil,true end
local ik0,PW4=pcall(readfile,XaJ)
if not ik0 or type(PW4)~="string"then return nil,nil,not VgQ(XaJ)end
if#PW4>32768 then return nil,nil,true end
local KCQ,Rl0,IaJ=uqX(PW4)
return KCQ,PW4,Rl0,IaJ
end
local L62,y59,Hgb,p2L=M41(Dor)
local mYb,U7g,oT2,OBQ
if not L62 or p2L then
local eal,atU
eal,mYb,U7g,atU=M41(CWa)


if not L62 or(eal and not atU)then L62=eal;oT2=eal~=nil;p2L=atU end
if Hgb or U7g then OBQ="protected"
elseif p2L or(not L62 and(y59 or mYb))then OBQ="damaged"end
end
local function hL6(yhZ,zE5)
if not s6n()or not pcall(writefile,yhZ,zE5)then return false end
local AGR,Vpj=pcall(readfile,yhZ)
return AGR and Vpj==zE5 and s6n()
end
local function Ccc(BfP)
if not s6n()or type(writefile)~="function"or type(readfile)~="function"then return false end
local pZL=isJ:JSONEncode(BfP)
if not uqX(pZL)then return false end
local sRg,v5N,oMf,RdI=M41(Dor)
if RdI then


local t4d,vR0,hqq=M41(CWa)
if hqq or U7g or(vR0~=mYb and vR0~=v5N)then return false end
if vR0 and vR0~=v5N then sRg=nil end
end
if oMf or v5N~=y59 then return false end
if v5N==pZL then return true end
if not sRg then


local phY,gp8,b0H=M41(CWa)
if U7g or b0H or gp8~=mYb then return false end
local uuQ,ll9,IIu=M41(Dor)
if ll9~=v5N or IIu then return false end
end
if sRg then
local CtI,OQk,G3F=M41(CWa)
if G3F or(OQk~=v5N and not hL6(CWa,v5N))then return false end

local SRP,nJc,Bkj=M41(Dor)
if Bkj or nJc~=v5N then return false end
end
if hL6(Dor,pZL)then y59=pZL;return true end
if not s6n()then return false end


local tdU,LDQ,fOW=M41(Dor)
if tdU and LDQ==pZL then y59=pZL;return true end
if not tdU and not fOW then
if not sRg or not hL6(Dor,v5N)then y59=LDQ end
end
return false
end


local p11,FXQ=false,nil
return L62,function(Xha)
FXQ=Xha
if p11 then return true,"queued"end
p11=true
rdO.writers=(rdO.writers or 0)+1
local icW,qQ6
repeat
local WWy=FXQ
FXQ=nil
icW,qQ6=pcall(Ccc,WWy)
until not FXQ
p11=false
cfs.writerDone()
return icW and qQ6
end,oT2,OBQ
end



function cfs.writerDone()
rdO.writers-=1
if rdO.draining and rdO.writers==0 then
if UDn.DandyHubStop==rdO.stop then UDn.DandyHubStop=nil end
if rdO.owner then rdO.owner:Destroy()end
end
end
do
local JQO="VeesController_Desk.json"
local nGP={
Scale=100,X=0,Y=0,Density="Standard",Sidebar="Labels",Typeface="Builder",
Text=100,Motion="Full",Speed=100,Rounding="Soft",Outline="Fine",Shadow=25,
Transparency=0,Alerts="All",Position="Bottom right",Duration=4,Width=320,
Stack=3,Blur=0,Chime=0,Hints=true,Trivia=true,Route=true,Contrast=true,
}
local eYY={
Scale={75,160},X={-1000,1000},Y={-1000,1000},Speed={50,175},Text={90,120},
Transparency={0,35},Shadow={0,70},Duration={2,12},Width={260,420},Stack={1,4},Blur={0,16},Chime={0,100},
}
local AW2={
Density={"Compact","Standard","Comfortable"},Sidebar={"Labels","Icons"},
Typeface={"Builder","Gotham","Source Sans"},Motion={"Full","Reduced","Off"},
Rounding={"Square","Soft","Round"},Outline={"None","Fine","Bold"},
Alerts={"All","Threats","Quiet"},Position={"Bottom right","Bottom left","Top right","Top left"},
}
cfs.defaults,cfs.options,cfs.limits=nGP,AW2,eYY
cfs.steps={}
cfs.hintNames=Iz3()
local function JkC(zwx,eau,c2C)
local jbD=table.clone(eau and cfs.values or nGP)
local FKF=false
if type(zwx)~="table"then return jbD,{}end
for zYJ,BBg in pairs(nGP)do
local HRi=zwx[zYJ]
if HRi==nil then continue end
if type(HRi)~=type(BBg)then FKF=true;continue end
local Swt=eYY[zYJ]
if Swt then
if HRi==HRi and math.abs(HRi)<math.huge then
jbD[zYJ]=math.clamp(math.round(HRi),Swt[1],Swt[2])
if jbD[zYJ]~=HRi then FKF=true end
else FKF=true end
elseif not AW2[zYJ]or table.find(AW2[zYJ],HRi)then jbD[zYJ]=HRi
else FKF=true end
end
local HZK={}
local VyK=zwx.Favorites
if type(VyK)=="table"then
local MKk,BRq=true,0
for GTP,HeM in pairs(VyK)do
BRq+=1
if BRq>96 or type(GTP)~="number"or GTP<1 or GTP>96 or GTP%1~=0 then MKk=false;break end
if type(HeM)=="string"and#HeM<=48 and HeM:match("^[%w_]+$")and(c2C or#cfs.index==0 or cfs.known[HeM])then HZK[HeM]=true
else MKk=false end
end
for ZuU=1,BRq do if VyK[ZuU]==nil then MKk=false;break end end
if not MKk then
FKF=true
if eau then HZK=table.clone(cfs.favorites)end
end
else
if eau then HZK=table.clone(cfs.favorites)end
if VyK~=nil then FKF=true end
end
return jbD,HZK,FKF
end
cfs.validatePreferences=JkC
function cfs.validSettings(WpK)
return type(WpK)=="table"and WpK.Version==1 and(WpK.version==nil or WpK.version==1)
and type(WpK.Scale)=="number"and math.abs(WpK.Scale)<math.huge
end
local AG4,HBM=cfs.settingsFile(JQO,function(soq)
if not cfs.validSettings(soq)then return false end


local WXl,TTy,IzT=JkC(soq,false,true)
return true,IzT
end)
cfs.values,cfs.favorites=JkC(AG4,false,true)
function rdO.snapshotPreferences()
local Z9g=table.clone(cfs.values)
Z9g.Version,Z9g.Favorites=1,{}
for Yqy in pairs(cfs.favorites)do
if cfs.known[Yqy]or#cfs.index==0 then table.insert(Z9g.Favorites,Yqy)end
end
table.sort(Z9g.Favorites)
return Z9g
end
local USV,tOu,rwL=false,nil,false
local function E2m()
if not USV then return end
USV=false
local qGW=HBM(rdO.snapshotPreferences())
if qGW then rwL=false end
if not qGW and FOP and not rwL then
rwL=true
sIO("Interface","Changes apply to this session. Local saving is unavailable.")
end
end
function cfs.save()
USV=true
cfs.queueSave()
end
function cfs.queueSave()
if tOu then return end
tOu=task.delay(0.35,function()
tOu=nil
if FOP then rdO.flushDesk()end
end)
end
function rdO.flushDesk()
if cfs.flushControls then cfs.flushControls()end
if cfs.manual then cfs.manual.flushPrefs()end
E2m()
if cfs.savePalette then cfs.savePalette()end
end
function rdO.stopDesk(QpV)
if cfs.clearBlur then cfs.clearBlur()end
if tOu then pcall(task.cancel,tOu);tOu=nil end
if not QpV then rdO.flushDesk()end
if cfs.stopAlerts then cfs.stopAlerts()end
if cfs.stopMotion then cfs.stopMotion()end
end
function rdO.restorePreferences(GkF,lkv)
if not cfs.validSettings(GkF)then return false end
local RTC
cfs.values,cfs.favorites,RTC=JkC(GkF,lkv)
cfs.apply()
cfs.save()
return true,RTC
end
function rdO.resetPreferences()
cfs.values,cfs.favorites=JkC(nil)
cfs.apply()
cfs.save()
end
end

local NPr={caps=Iz3(),bindings=Iz3(),name="Studio",fixed=false}
do
NPr.roles={"Ink","Window","Cards","Rows","Text","Muted text","Accent","Coral","Gold","Blue","Lilac","Pink",
"Header","Subtitle","Farm panel","Halftone","Sparkles","Cue"}
NPr.order={"Studio","Original","Christmas","Halloween","Easter","Inverse","Midnight","Paper Scraps","Contrast","Signal","Custom"}
local GTl={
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
NPr.presets={}
for rXB,ddF in pairs(GTl)do
NPr.presets[rXB]=ddF:split(" ")
end
local jUM={}
for SZE,U2z in ipairs(NPr.presets.Christmas)do jUM[U2z]=SZE end
local function Tw4(FzS)
return type(FzS)=="string"and FzS:match("^%x%x%x%x%x%x$")
end
function NPr.validSnapshot(izF)
if type(izF)~="table"or not NPr.presets[izF.name]then return false end
if(izF.Version~=nil and izF.Version~=1)or(izF.version~=nil and izF.version~=1)then return false end
if izF.edited~=nil and type(izF.edited)~="boolean"then return false end
if izF.custom==nil then return not izF.edited end
if izF.base~=nil and not NPr.presets[izF.base]then return false end
if type(izF.custom)~="table"or#izF.custom~=#NPr.roles then return false end
for cWq in pairs(izF.custom)do
if type(cWq)~="number"or cWq<1 or cWq>#NPr.roles or cWq%1~=0 then return false end
end
for SOS=1,#NPr.roles do if not Tw4(izF.custom[SOS])then return false end end
return true
end
local function yfw(dS9)
if not NPr.validSnapshot(dS9)then return false end
if dS9.custom~=nil then
local uYp={}
for yER=1,#NPr.roles do uYp[yER]=dS9.custom[yER]:upper()end
NPr.custom=uYp
NPr.base=NPr.presets[dS9.base]and dS9.base or dS9.name
else

NPr.custom,NPr.base=nil,nil
end
NPr.name,NPr.edited=dS9.name,dS9.custom~=nil and dS9.edited~=false
return true
end
function NPr.snapshot()
return{name=NPr.name,base=NPr.base,edited=NPr.edited==true,custom=NPr.custom and table.clone(NPr.custom)or nil}
end
local XvA="VeesController_Theme.json"
local IR9,jEN=cfs.settingsFile(XvA,NPr.validSnapshot)
yfw(IR9)
function NPr.save()
local BYW=jEN(NPr.snapshot())
if BYW then NPr.warned=false end
if not BYW and FOP and not NPr.warned then
NPr.warned=true
sIO("Themes","Theme applied for this session only.")
end
return BYW
end
function NPr.colors()
return NPr.edited and NPr.custom or NPr.presets[NPr.name]
end
function NPr.rebuild()
local eTP={}
for kK0,DD7 in ipairs(NPr.colors())do eTP[kK0]=wgB(DD7)end
NPr.values=eTP
end
NPr.rebuild()


local X6t,OOu=wgB("FFFFFF"),wgB("000000")
local Bvm={}
local function EBU(EfC)
if Bvm[EfC]then return Bvm[EfC]end
local function x3o(ASE)
return ASE<=0.04045 and ASE/12.92 or((ASE+0.055)/1.055)^2.4
end
local AU5=0.2126*x3o(EfC.R)+0.7152*x3o(EfC.G)+0.0722*x3o(EfC.B)+0.05
Bvm[EfC]=AU5
return AU5
end
local function NNh(OAZ,ILL,IPc)
local kIP,bca=EBU(OAZ),EBU(ILL)
if math.max(kIP,bca)>=math.min(kIP,bca)*IPc then return OAZ end
return bca>0.229 and OOu or X6t
end
local function cUj(lMv)
local DnY=lMv
while DnY and DnY~=BSJ do
if cfs.virtual[DnY]or(DnY.BackgroundTransparency and DnY.BackgroundTransparency<0.9)then
local mYy=NPr.bindings[DnY]
local Ljz=mYy and mYy.BackgroundColor3
return Ljz and NPr.values[Ljz]or DnY.BackgroundColor3,Ljz
end
DnY=DnY.Parent
end
return nil
end
function NPr.protect(bDH,H1a,iW6)
if not cfs.values.Contrast then return iW6 end
local Jre=H1a=="TextColor3"or H1a=="PlaceholderColor3"
local zGD=cfs.symbols[bDH]
if not Jre and H1a~="ScrollBarImageColor3"and not zGD then return iW6 end
local hW4=cUj(zGD or bDH)
if not hW4 then return iW6 end
if zGD and cfs.symbols[zGD]then
local yW7=cUj(cfs.symbols[zGD])
if yW7 then hW4=NNh(hW4,yW7,3)end
end
return NNh(iW6,hW4,Jre and 4.5 or 3)
end


local lfA,wnC=nil,Iz3()
local function nzI(LWH,UPj,qqh)
for A7a,s7V in pairs(UPj)do if s7V==qqh then return true end end
if not cfs.values.Contrast then return false end
local M89=cfs.symbols[LWH]
if not M89 and not UPj.TextColor3 and not UPj.PlaceholderColor3 and not UPj.ScrollBarImageColor3 then return false end
local aeA,qST=cUj(M89 or LWH)
if qST==qqh then return true end
if M89 and cfs.symbols[M89]then
local H2X,BUX=cUj(cfs.symbols[M89])
return BUX==qqh
end
return false
end
local function HsE(rS9)
if not rS9 then lfA=nil;table.clear(wnC);return NPr.bindings end
if lfA~=rS9 then
table.clear(wnC)
for Tin,ogz in pairs(NPr.bindings)do
if Tin.Parent and nzI(Tin,ogz,rS9)then wnC[Tin]=ogz end
end
lfA=rS9
end
return wnC
end
function NPr.bind(e0i,Tkz,i4O)
if NPr.fixed then return i4O end
local SUt=jUM[i4O:ToHex():upper()]
local MTH=NPr.bindings[e0i]
if SUt and not MTH then MTH={};NPr.bindings[e0i]=MTH end
if MTH and MTH[Tkz]~=SUt then MTH[Tkz]=SUt;lfA=nil end
return NPr.values[SUt]or i4O
end
function NPr.set(HOX,dOl,h0a)
HOX[dOl]=NPr.protect(HOX,dOl,NPr.bind(HOX,dOl,h0a))
end
function NPr.refresh(QgR,pZR)
for RFD,HVq in pairs(pZR)do
local FcX=NPr.protect(QgR,RFD,NPr.values[HVq])
if QgR[RFD]~=FcX then QgR[RFD]=FcX end
end
end
function NPr.apply(sEE)
table.clear(Bvm)
if sEE then NPr.values[sEE]=wgB(NPr.custom[sEE])else NPr.rebuild()end
for T5D,eYg in pairs(HsE(sEE))do
if not T5D.Parent or NPr.bindings[T5D]~=eYg then continue end
if NPr.headerParts and NPr.headerParts[T5D]then
T5D.BackgroundColor3=NPr.values[13]
else
NPr.refresh(T5D,eYg)
end
end
if not sEE and NPr.decorate then NPr.decorate()end
if not sEE then for TPn in pairs(NPr.caps)do TPn.Visible=NPr.name=="Christmas"end end
if NPr.redraw then NPr.redraw(sEE)end
end
function NPr.choose(qnX)
if qnX=="Custom"then
if not NPr.custom then NPr.custom=table.clone(NPr.presets[NPr.name]);NPr.base=NPr.name end
NPr.name=NPr.base
NPr.edited=true
elseif NPr.presets[qnX]then
NPr.name,NPr.edited=qnX,false
else return end
NPr.apply()
end
function NPr.edit(x4Z,upR)
if not Tw4(upR)or not NPr.roles[x4Z]then return false end
if not NPr.edited then NPr.custom=table.clone(NPr.presets[NPr.name]);NPr.base=NPr.name end
NPr.edited=true
NPr.custom[x4Z]=upR:upper()
NPr.apply(x4Z)
return true
end
function NPr.load(zsc,BM5)
if yfw(zsc.vee_theme)then NPr.apply()
elseif Tw4(zsc.vee_accent)then NPr.edit(7,zsc.vee_accent)
else return false end
if BM5 then return true end
return NPr.save()
end
end

function cfs.type(Z5H,Dvc)
local klt=cfs.values
Z5H.Font=({Gotham=Enum.Font.GothamMedium,["Source Sans"]=Enum.Font.SourceSansSemibold})[klt.Typeface]or xr6
Z5H.TextSize=math.round(Dvc*klt.Text/100)
local cGm=cfs.fit[Z5H]
if cGm then cGm.MaxTextSize=math.max(cGm.MinTextSize,Z5H.TextSize)end
end
function cfs.fitLabel(J29,A8F)
if cfs.fit[J29]then return end
J29.TextScaled=true
local QBA=Instance.new("UITextSizeConstraint")
QBA.MinTextSize,QBA.MaxTextSize,QBA.Parent=A8F or 11,J29.TextSize,J29
cfs.fit[J29]=QBA
end
function cfs.stylePart(UYE,vh8,UC9)
local KAI=cfs.values
if UC9=="UICorner"then
UYE.CornerRadius=UDim.new(0,KAI.Rounding=="Square"and 2 or(KAI.Rounding=="Round"and vh8 or math.min(9,vh8)))
else
UYE.Thickness=KAI.Outline=="Bold"and vh8 or 1
UYE.Enabled=KAI.Outline~="None"
end
end
function cfs.observe(T9x,qP5,I7o)
if NPr.fixed then return end
if qP5=="TextLabel"and I7o.Font==xr6 then
cfs.text[T9x]=I7o.TextSize
if I7o.Size.X and I7o.Size.X.Offset>0 and(I7o.Text=="Paper Scraps"
or I7o.Text=="Advanced"or I7o.Text=="Simple"or I7o.Text=="Name"
or I7o.Text=="Ribbon Spool"or I7o.Text=="Shop after teammate buys"
or I7o.Text=="Speedy Shoes"or I7o.Text=="Tape supplies"or I7o.Text=="Machine avoid range"
or I7o.Text:find("Pickup ·",1,true)or I7o.Text:find("Community",1,true)
or I7o.Text:find("both +",1,true))then
cfs.fitLabel(T9x)
end
cfs.type(T9x,I7o.TextSize)
elseif qP5=="UICorner"and I7o.CornerRadius.Offset>=6 and T9x.Parent.Size.X.Offset>=32 and T9x.Parent.Size.Y.Offset>=28 then
cfs.corners[T9x]=I7o.CornerRadius.Offset
cfs.stylePart(T9x,I7o.CornerRadius.Offset,qP5)
elseif qP5=="UIStroke"and T9x.Parent.Size.X.Offset>=32 and T9x.Parent.Size.Y.Offset>=28 then
cfs.borders[T9x]=I7o.Thickness
cfs.stylePart(T9x,I7o.Thickness,qP5)
end
end
local function r1M(wwq,f7a,Pd8)
local RuZ=Instance.new(wwq)
for lQ4,J6N in pairs(Pd8)do
if typeof(J6N)=="Color3"then J6N=NPr.bind(RuZ,lQ4,J6N)end
RuZ[lQ4]=J6N
end
RuZ.Parent=f7a
cfs.observe(RuZ,wwq,Pd8)
if not NPr.fixed and Pd8.TextColor3 then
RuZ.TextColor3=NPr.protect(RuZ,"TextColor3",RuZ.TextColor3)
end
if not NPr.fixed and Pd8.ScrollBarImageColor3 then
RuZ.ScrollBarImageColor3=NPr.protect(RuZ,"ScrollBarImageColor3",RuZ.ScrollBarImageColor3)
end
return RuZ
end
local function Zev(alJ,EH3,Znl,llA)
if EH3>0 then r1M("UICorner",alJ,{CornerRadius=UDim.new(0,EH3)})end
if Znl and Znl>0 then
r1M("UIStroke",alJ,{Color=llA or pfh,Thickness=Znl,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
return alJ
end
local function V8A(bsy,BIB,sJV,D3G,x6g,r8I,S9W,qPC,hcF)
local jTa={Position=UDim2.fromOffset(BIB,sJV),Size=UDim2.fromOffset(D3G,x6g),
BorderSizePixel=0,BackgroundTransparency=r8I and 0 or 1,BackgroundColor3=r8I or pfh}
if hcF=="TextButton"then jTa.Text="";jTa.AutoButtonColor=false end
return Zev(r1M(hcF or"Frame",bsy,jTa),S9W or 0,qPC)
end
local function fht(bGT,Ek0,gFl,E5u,akn,OUb,nOK,kU5,Vxb,OWL)
return r1M("TextLabel",bGT,{Position=UDim2.fromOffset(gFl,E5u),Size=UDim2.fromOffset(akn,OUb),
BackgroundTransparency=1,Text=Ek0,Font=Vxb or xr6,TextSize=nOK,
TextColor3=kU5 or pLx,TextXAlignment=OWL or Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BorderSizePixel=0})
end


local function B3M(rjg,LDF,Gj0,fBo,osc,uYX,u3w)
local qMZ=V8A(rjg,Gj0,fBo,osc,osc)
if u3w then

cfs.virtual[qMZ]=true
NPr.set(qMZ,"BackgroundColor3",u3w)
end
local n6G,e1z=osc/24,uYX or pLx
local KhH=math.max(1.5,2.2*n6G)
local function MIc(gjb,yyq)
if NPr.fixed or not gjb then return end
cfs.symbols[gjb]=u3w and qMZ or rjg
gjb[yyq]=NPr.protect(gjb,yyq,gjb[yyq])
end
local function Ilg(...)
local gOZ,csH=...
for gUe=3,select("#",...),2 do
local aFd,B88=select(gUe,...)
local k2e,dDd=(aFd-gOZ)*n6G,(B88-csH)*n6G
local q3P=math.sqrt(k2e*k2e+dDd*dDd)+KhH*0.85
local QB2=V8A(qMZ,((gOZ+aFd)*n6G-q3P)/2,((csH+B88)*n6G-KhH)/2,q3P,KhH,e1z,KhH/2)
MIc(QB2,"BackgroundColor3")
QB2.Rotation=math.deg(math.atan2(dDd,k2e))
gOZ,csH=aFd,B88
end
end
local function Kt1(PlG,Wa6,VZR,lXL,RVs,RyS)
local WnF=V8A(qMZ,PlG*n6G,Wa6*n6G,VZR*n6G,lXL*n6G,RyS and e1z or nil)
Zev(WnF,RVs*n6G,not RyS and KhH or nil,e1z)
if RyS then MIc(WnF,"BackgroundColor3")
elseif WnF.FindFirstChildOfClass then MIc(WnF:FindFirstChildOfClass("UIStroke"),"Color")end
end
local function H5o(Ffn,V0O,j6h)Kt1(Ffn-j6h,V0O-j6h,2*j6h,2*j6h,j6h,true)end
local function H6B(Nkg,A0I,G0L)
Ilg(Nkg-G0L,A0I,Nkg+G0L,A0I)
Ilg(Nkg,A0I-G0L,Nkg,A0I+G0L)
end
local function fet(YTa)
if YTa=="tv"then
Kt1(3,7,18,14,3)
Ilg(8,3,12,7,16,3)
Ilg(9,12,9,15)Ilg(15,12,15,15)
elseif YTa=="offset-arrows"then
Ilg(3,8,20,8)Ilg(15,3,20,8,15,13)
Ilg(21,16,4,16)Ilg(9,11,4,16,9,21)
elseif YTa=="search"then
Kt1(3,3,13,13,7)
Ilg(14,14,21,21)
elseif YTa=="minus"then
Ilg(4,12,20,12)
elseif YTa=="chevron-right"then
Ilg(9,5,16,12,9,19)
elseif YTa=="sliders-horizontal"then
Ilg(3,7,21,7)Ilg(3,17,21,17)
H5o(8,7,3)H5o(16,17,3)
elseif YTa=="zap"then
Ilg(14,2,4,14,11,14,10,22,20,10,13,10,14,2)
elseif YTa=="eye"then
Ilg(2,12,6,7,12,5,18,7,22,12,18,17,12,19,6,17,2,12)
H5o(12,12,3)
elseif YTa=="gem"then
Ilg(6,3,18,3,22,9,12,21,2,9,6,3)
Ilg(2,9,22,9)Ilg(10,3,8,9,12,21,16,9,14,3)
elseif YTa=="ghost"then
Ilg(4,20,4,10,6,5,10,3,14,3,18,5,20,10,20,20,16,17,12,21,8,17,4,20)
H5o(9,10,1.5)H5o(15,10,1.5)
elseif YTa=="paint-roller"then
Kt1(3,3,15,7,2)
Ilg(18,6.5,21,6.5,21,12,11,14,11,16)
Kt1(9,16,4,6,1)
elseif YTa=="settings"then
Kt1(5,5,14,14,7)H5o(12,12,2.8)
for zLC=0,7 do
local j67=zLC*math.pi/4
local HeW,mxW=math.cos(j67),math.sin(j67)
Ilg(12+HeW*7,12+mxW*7,12+HeW*9.5,12+mxW*9.5)
end
elseif YTa=="snow"then
for aIB=0,5 do
local b7G=aIB*math.pi/3
local k1C,I8U=math.cos(b7G),math.sin(b7G)
Ilg(12,12,12+10*k1C,12+10*I8U)
for FgM,F2T in ipairs({-1,1})do
Ilg(12+6*k1C,12+6*I8U,12+8*k1C+F2T*2*I8U,12+8*I8U-F2T*2*k1C)
end
end
elseif YTa=="heart"then
Ilg(12,21,3,12,3,7,6,4,9,4,12,7,15,4,18,4,21,7,21,12,12,21)
elseif YTa=="egg"then
Ilg(12,2,8,4,5,10,5,16,8,20,12,21,16,20,19,16,19,10,16,4,12,2)
Ilg(5,12,9,10,12,13,15,10,19,12)
elseif YTa=="moon"then
Ilg(18,19,12,21,6,18,3,12,5,6,11,3,10,9,13,14,21,15,18,19)
H6B(18,6,2.5)
elseif YTa=="sparkles"or YTa=="sparkle"then
Ilg(10,4,12,10,18,12,12,14,10,20,8,14,2,12,8,10,10,4)
if YTa=="sparkles"then H6B(19,5,2)end
elseif YTa=="play"then
Ilg(6,4,20,12,6,20,6,4)
elseif YTa=="square"then
Kt1(5,5,14,14,2,true)
elseif YTa=="list-checks"then
for p8R,l0w in ipairs({7,17})do Ilg(3,l0w,5,l0w+2,9,l0w-2)Ilg(13,l0w,21,l0w)end
elseif YTa=="radio"then
H5o(12,12,3)
Ilg(6,5,3,9,3,15,6,19)Ilg(18,5,21,9,21,15,18,19)
elseif YTa=="layers"then
Ilg(3,8,12,3,21,8,12,13,3,8)Ilg(3,15,12,20,21,15)
elseif YTa=="cpu"then
Kt1(5,5,14,14,2)Kt1(9,9,6,6,1,true)
for prx,yB6 in ipairs({9,15})do Ilg(yB6,3,yB6,5)Ilg(yB6,19,yB6,21)Ilg(3,yB6,5,yB6)Ilg(19,yB6,21,yB6)end
elseif YTa=="battery-charging"then
Kt1(2,6,17,12,2)Ilg(22,10,22,14)
Kt1(5,9,7,6,1,true)
elseif YTa=="shield"then
Ilg(12,3,20,6,19,15,16,19,12,21,8,19,5,15,4,6,12,3)
Ilg(9,12,11,14,15,10)
elseif YTa=="bell"then
Ilg(4,17,6,13,6,9,8,5,12,4,16,5,18,9,18,13,20,17,4,17)
Ilg(10,20,14,20)
elseif YTa=="palette"then
Ilg(12,21,6,19,3,14,4,8,8,4,14,3,19,6,21,11,19,14,14,14,15,19,12,21)
H5o(8,12,1.5)H5o(11,8,1.5)H5o(16,9,1.5)
elseif YTa=="mic"then
Kt1(9,3,6,11,3,true)
Ilg(5,11,6,15,9,17,15,17,18,15,19,11)
Ilg(12,17,12,21)Ilg(9,21,15,21)
elseif YTa=="radar"then
Kt1(3,3,18,18,9)Ilg(12,12,18,6)H5o(12,12,2)H5o(8,9,1.4)
elseif YTa=="book-open"then
Kt1(3,5,18,14,2)Ilg(12,5,12,20)
elseif YTa=="keyboard"then
Kt1(2,5,20,14,2)Ilg(8,15,16,15)
for U1f=6,18,4 do H5o(U1f,10,1.3)end
elseif YTa=="save"then
Ilg(4,4,16,4,20,8,20,20,4,20,4,4)
Ilg(8,20,8,13,16,13,16,20)Ilg(9,4,9,8,14,8,14,4)
end
end
local function pJl(wj2)
if qMZ.Name==wj2 then return end
qMZ:ClearAllChildren()
qMZ.Name=wj2
fet(wj2)
end
pJl(LDF)
return qMZ,pJl
end
local jxd=game:GetService("GuiService")
cfs.selectionService=jxd
function cfs.reduced()
return jxd.ReducedMotionEnabled or cfs.values.Motion~="Full"
end
local jGH=setmetatable({},{__mode="k"})
local function hYI(j8e,tqF,DNz,IvN,X4g,qwh)
for JpM,VCr in pairs(DNz)do
if not qwh and typeof(VCr)=="Color3"then DNz[JpM]=NPr.protect(j8e,JpM,NPr.bind(j8e,JpM,VCr))end
end
local zmU=jGH[j8e]
if zmU then
jGH[j8e]=nil
zmU.tween:Cancel()
end
if jxd.ReducedMotionEnabled or cfs.values.Motion=="Off"or tqF==0 then
for kzy,sVR in pairs(DNz)do j8e[kzy]=sVR end
if IvN then IvN()end
return
end
if cfs.values.Motion=="Reduced"then
for RMn,gs3 in pairs(DNz)do
if RMn=="Position"or RMn=="Size"or RMn=="Value"or RMn=="Rotation"or RMn=="AnchorPoint"then
j8e[RMn]=gs3
DNz[RMn]=nil
end
end
if not next(DNz)then
if IvN then IvN()end
return
end
tqF=math.min(tqF,0.09)
end
tqF*=100/cfs.values.Speed
local NCm=TweenInfo.new(tqF,Enum.EasingStyle.Cubic,X4g or Enum.EasingDirection.Out)
local fel=QK7:Create(j8e,NCm,DNz)
jGH[j8e]={tween=fel,goals=DNz,finished=IvN}
fel.Completed:Once(function(Teg)
if not jGH[j8e]or jGH[j8e].tween~=fel then return end
jGH[j8e]=nil
if NPr.bindings[j8e]and j8e.Parent then NPr.refresh(j8e,NPr.bindings[j8e])end
if FOP and IvN and Teg==Enum.PlaybackState.Completed then IvN()end
end)
fel:Play()
end



function cfs.stopMotion(k0g)
local iEe=k0g and table.clone(jGH)or jGH
for DUO,be6 in pairs(iEe)do
if jGH[DUO]~=be6 then continue end
jGH[DUO]=nil
be6.tween:Cancel()
if k0g and FOP and DUO.Parent then
for mAO,Spb in pairs(be6.goals)do DUO[mAO]=Spb end
if NPr.bindings[DUO]then NPr.refresh(DUO,NPr.bindings[DUO])end
if be6.finished then be6.finished()end
end
end
end


do
local RpM,eGk={},0
local function qgb(T63)
local ZxP=r1M("Frame",BSJ,{Name="ButtonFeedback",BorderSizePixel=0,
Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2})
local AJ5=r1M("UICorner",ZxP,{CornerRadius=UDim.new(0,0)})
local AZs={frame=ZxP,corner=AJ5,stamp=0}
RpM[T63]=AZs
return AZs
end


function cfs.releaseFeedback(luY)
for D0e,xku in pairs(jGH)do
if D0e:IsDescendantOf(luY)then
jGH[D0e]=nil
xku.tween:Cancel()
end
end
for FBV,bbp in ipairs(RpM)do
local yC1=bbp.frame
if yC1:IsDescendantOf(luY)then
yC1.Visible=false
yC1.Parent=BSJ
bbp.down=false
end
end
end
function cfs.prepareFeedback()
for zO2=1,4 do qgb(zO2)end
end
function cfs.feedback(Z4x,vxt,Wnk)
local hly,DJJ,qNm=nil,math.huge,1
for MGQ,Smo in ipairs(RpM)do
if Smo.frame.Parent==Z4x then hly=Smo;break end
local eNq=not Smo.frame.Visible and 0 or Smo.stamp+(Smo.down and eGk or 0)
if eNq<DJJ then DJJ,qNm=eNq,MGQ end
end
if not hly and not(vxt or Wnk)then return end
local xfG=hly or RpM[qNm]
if not xfG or not xfG.frame.Parent then xfG=qgb(qNm)end
local Tg0=xfG.frame
eGk+=1
xfG.stamp,xfG.down=eGk,vxt
if vxt or Wnk then
if not hly then Tg0.BackgroundTransparency=1 end
local xmg=Z4x:FindFirstChildOfClass("UICorner")
xfG.corner.CornerRadius=xmg and xmg.CornerRadius or UDim.new(0,0)
Tg0.BackgroundColor3=NPr.protect(Z4x,"TextColor3",NPr.values[5])
Tg0.Parent=Z4x
Tg0.Visible=true
hYI(Tg0,vxt and 0.06 or 0.12,{BackgroundTransparency=vxt and 0.8 or 0.91})
else
hYI(Tg0,0.12,{BackgroundTransparency=1},function()
if Tg0.Parent==Z4x then
Tg0.Visible=false
Tg0.Parent=BSJ
end
end)
end
end
end
local function DHt(Cqj,df1,SR5)
local qTv=Cqj.Position
Cqj:GetPropertyChangedSignal("GuiState"):Connect(function()
local A20=Cqj.GuiState
local DKl,mZ0=A20==Enum.GuiState.Press,A20==Enum.GuiState.Hover
if cfs.hint and cfs.hintNames[Cqj]then cfs.hint(Cqj,mZ0)end
cfs.feedback(Cqj,DKl,mZ0)
if SR5 then
local FQ7=not cfs.reduced()and(DKl and 2 or(mZ0 and-1 or 0))or 0
hYI(Cqj,0.09,{Position=qTv+UDim2.fromOffset(0,FQ7)})
end
end)
Cqj.Activated:Connect(function(...)
if cfs.beforeClick then cfs.beforeClick(Cqj)end
df1(...)
end)
end

function NPr.glide(r95,npM,ge3,eBS)
hYI(r95,npM,ge3,eBS,nil,true)
end
function NPr.symbol()
if NPr.edited then return"palette"end
return({Christmas="snow",Halloween="ghost",Easter="egg",Inverse="zap",
Midnight="moon",["Paper Scraps"]="heart"})[NPr.name]or"sparkles"
end
local function fli(c0N,yDM,l0o,XFF,iDb,oDB,LXi)
local c04,blH=XFF-yDM,iDb-l0o
local WMO=math.sqrt(c04*c04+blH*blH)
local OAr=V8A(c0N,(yDM+XFF-WMO)/2,(l0o+iDb-LXi)/2,WMO,LXi,oDB,LXi/2)
OAr.Rotation=math.deg(math.atan2(blH,c04))
end


do
local function VxI()
local jF0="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"
local D0T,ZFG=pcall(function()
return buffer.tostring(game:GetService("EncodingService"):Base64Decode(buffer.fromstring(jF0)))
end)
if D0T and#ZFG==22270 then return ZFG end
local meh="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local tfd,Gbv={},{}
for YIW=1,64 do tfd[meh:byte(YIW)]=YIW-1 end
for fKI=1,#jF0,4 do
local lO2,GWt,WE8,q2t=jF0:byte(fKI,fKI+3)
local kEx=tfd[lO2]*262144+tfd[GWt]*4096+(tfd[WE8]or 0)*64+(tfd[q2t]or 0)
Gbv[#Gbv+1]=string.char(math.floor(kEx/65536),math.floor(kEx/256)%256,kEx%256)
end
return table.concat(Gbv):sub(1,22270)
end
local function hqe()
local al1=type(getcustomasset)=="function"and getcustomasset or getsynasset
if type(al1)~="function"then return end
local anO="VeesController_Paper_01b503ce5c.png"
local vDr=VxI()
local WgH,Ul6=pcall(readfile,anO)
if not WgH or Ul6~=vDr then writefile(anO,vDr)end
return al1(anO)
end
function NPr.loadPaper()
if NPr.paperRequested or not task then return end
NPr.paperRequested=true
task.defer(function()
local vN0,uPq=pcall(hqe)
if vN0 and FOP and type(uPq)=="string"and uPq~=""then
NPr.paperImage=uPq
NPr.decorate()
end
end)
end
end

function NPr.drawPaper(l0N)
local ror=V8A(l0N,0,0,155,126)
ror.Name="PaperDrawing"
local w58,mxd=wgB("110D13"),wgB("FFFFFF")
local ao1,py1,kM5=wgB("E64C87"),wgB("FFE38D"),wgB("FFE1AD")
local function gun(oVp,NDU,dio,N1o,ODX,Bkd)
return V8A(oVp,NDU-N1o/2,dio-ODX/2,N1o,ODX,Bkd,math.min(N1o,ODX)/2)
end
local function LmF(WxT,MOw,S52,OOI)
for J0M,H1L in ipairs({-1,1})do
local TJI=MOw+H1L*15
if OOI then
fli(WxT,TJI+H1L*8,S52-10,TJI+H1L*10,S52-15,w58,1.5)
fli(WxT,TJI+H1L*10,S52-7,TJI+H1L*13,S52-11,w58,1.5)
V8A(WxT,TJI-1,S52-17,2,35,w58,1).Rotation=-5
end
gun(WxT,TJI,S52,25,30,w58)
gun(WxT,TJI,S52,22,27,mxd)
gun(WxT,TJI-H1L*1.4,S52+0.7,18,23,w58)
end
fli(WxT,MOw-2.5,S52+21.5,MOw-0.8,S52+23,w58,1.6)
V8A(WxT,MOw-1.6,S52+22.1,3.2,1.75,w58,0.8)
fli(WxT,MOw+0.8,S52+23,MOw+2.5,S52+21.5,w58,1.6)
end

local function AKh(PPr,sZx,QpG,P8N)
for Fb6=1,2 do
for dPW,KOu in ipairs(sZx)do
local oeM=sZx[dPW%#sZx+1]
local AJG,ZXy=KOu[1],KOu[2]
local a7d,u9m=oeM[1]-AJG,oeM[2]-ZXy
local TPu=math.sqrt(a7d*a7d+u9m*u9m)
if Fb6==1 then
local Awc=KOu[3]or P8N
local BwQ,vHN=AJG+a7d/2-u9m*Awc/(2*TPu),ZXy+u9m/2+a7d*Awc/(2*TPu)
V8A(PPr,BwQ-TPu/2,vHN-Awc/2,TPu,Awc,QpG).Rotation=math.deg(math.atan2(u9m,a7d))
else
fli(PPr,AJG-a7d/TPu*0.55,ZXy-u9m/TPu*0.55,oeM[1]+a7d/TPu*0.55,oeM[2]+u9m/TPu*0.55,w58,1.7)
end
end
end
end
local man=V8A(ror,5,10,84,76)
man.Name,man.Rotation="Scraps",-10
for oH2,CE2 in ipairs({-1,1})do
local Trp=V8A(man,0,0,84,76)
local GEa={{2,44,10},{1,25,12},{5,10,11},{10,2,8},{34,18,12},{12,49,8}}
if CE2==1 then
local R4w={}
for Sdv=#GEa,1,-1 do table.insert(R4w,{84-GEa[Sdv][1],GEa[Sdv][2],GEa[(Sdv-2)%#GEa+1][3]})end
GEa=R4w
end
V8A(Trp,CE2<0 and 6 or 59,13,19,23,ao1,4)
AKh(Trp,GEa,ao1,10)
fli(Trp,42+CE2*32,3,42+CE2*22,19,w58,1.6)
end
V8A(man,16,25,52,42,py1)
AKh(man,{{20,18},{62,18},{78,48},{64,73},{15,73},{5,47}},py1,18)
LmF(man,42,44,true)
local CX6=V8A(ror,67,43,84,76)
CX6.Name,CX6.Rotation="Goob",10

for Nx0=1.6,0,-1.6 do
local PQJ=Nx0>0 and w58 or kM5
for TBZ,t5Y in ipairs({{42,69,37,10},{47,71,14,8},{34,71,11,7},
{10,49,17,8},{11,55,14,8},{74,50,17,8},{73,55,14,8}})do
gun(CX6,t5Y[1],t5Y[2],t5Y[3]+2*Nx0,t5Y[4]+2*Nx0,PQJ)
end
V8A(CX6,12-Nx0,10-Nx0,60+2*Nx0,55+2*Nx0,PQJ,6+Nx0)
gun(CX6,44,10,14+2*Nx0,18+2*Nx0,PQJ)
end
gun(CX6,41,21,13,14,w58)
gun(CX6,40,20,12,13,kM5)
V8A(CX6,34,13,14,8,kM5)
fli(CX6,46,18,50,15,w58,1.5)
fli(CX6,50,15,51,10,w58,1.5)
fli(CX6,46,18,47,22,w58,1.5)
for udh,EAY in ipairs({-1,1})do
local hQr=42+EAY*20
local hc2=EAY<0 and wgB("FF4338")or wgB("583AFF")
gun(CX6,hQr,52,10,8,wgB("DCBA80"))
gun(CX6,hQr-2,51,2,2,hc2)
gun(CX6,hQr+2,51,2,2,hc2)
gun(CX6,hQr,54,2,2,hc2)
end
LmF(CX6,42,36,false)
return ror
end
NPr.portraits={}
function NPr.decorate()
local tDI=NPr.fixed
NPr.fixed=true
local Hvz=NPr.name=="Paper Scraps"
for z0Y,lzZ in ipairs(NPr.portraits)do
lzZ.tv.Visible=not Hvz
lzZ.paper.Visible=Hvz
if Hvz and not lzZ.badge then
lzZ.badge=NPr.drawPaper(lzZ.paper)
end
if Hvz and NPr.paperImage and not lzZ.image then
local Y77=r1M("ImageLabel",lzZ.paper,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
ScaleType=Enum.ScaleType.Fit,Image=NPr.paperImage})
lzZ.image=Y77
local function BsC()
lzZ.badge.Visible=not Y77.IsLoaded
end
Y77:GetPropertyChangedSignal("IsLoaded"):Connect(BsC)
BsC()
end
end
NPr.fixed=tDI
if Hvz then NPr.loadPaper()end
end
local function unV(Qdw,IW2,hth)
NPr.fixed=true
local NxO=V8A(Qdw,IW2,hth,155,126)
local y8u=V8A(NxO,0,0,155,126)
local qnI,Y9n=wgB("BDF47E"),wgB("232C2A")

fli(y8u,50,40,40,25,pfh,4);fli(y8u,40,25,47,19,pfh,4);fli(y8u,47,19,31,7,pfh,4)
fli(y8u,62,40,70,7,pfh,4)
V8A(y8u,26,2,10,10,pLx,5,2);V8A(y8u,65,2,10,10,pLx,5,2)
local IFo=V8A(y8u,12,35,125,75,wgB("7DAB56"),17,3)
IFo.Rotation=-5
V8A(IFo,0,0,120,70,wgB("C2E98D"),15,2)
V8A(IFo,7,6,104,58,Y9n,12,2)
local kp5=V8A(IFo,21,24,19,17,qnI,6);kp5.Rotation=-6
local MaR=V8A(IFo,69,22,19,16,qnI,6);MaR.Rotation=-9
fli(IFo,19,18,42,21,qnI,3);fli(IFo,67,17,88,13,qnI,3)
fli(IFo,47,44,52,49,qnI,3);fli(IFo,52,49,60,49,qnI,3);fli(IFo,60,49,68,42,qnI,3)
for p3F=0,2 do fli(IFo,12+p3F*4,43,10+p3F*4,48,wgB("83AE72"),2)end
for J8X=0,2 do fli(IFo,91+J8X*4,40,89+J8X*4,45,wgB("83AE72"),2)end

local GWd=V8A(IFo,66,-21,56,28)
GWd.Name="SantaHat"
GWd.Rotation=9
V8A(GWd,5,0,41,26,wgB("E83848"),13,2)
local Fai=V8A(GWd,32,3,27,14,wgB("AB2037"),7,2)
Fai.Rotation=34
V8A(GWd,26,2,15,15,wgB("E83848"),7)
fli(GWd,11,13,15,7,wgB("FF8982"),3)
V8A(GWd,0,18,51,11,pLx,6,2)
V8A(GWd,49,10,15,15,pLx,8,2)
local IC3=V8A(y8u,51,107,16,13,wgB("E83848"),3,2);IC3.Rotation=20
local eUe=V8A(y8u,70,105,16,13,wgB("E83848"),3,2);eUe.Rotation=-22
V8A(y8u,65,108,7,8,wgB("FFD477"),2,1)
local function wAa(oTX)
local LWk=oTX=="startled"or oTX=="hurt"
local ggb=oTX=="proud"
local To1=LWk and 24 or(ggb and 7 or 17)
hYI(kp5,0.13,{Size=UDim2.fromOffset(LWk and 13 or 19,To1),Position=UDim2.fromOffset(21,32-To1/2)})
hYI(MaR,0.13,{Size=UDim2.fromOffset(LWk and 13 or 19,To1-1),Position=UDim2.fromOffset(69,30-To1/2)})
hYI(IFo,0.16,{Rotation=LWk and 3 or(ggb and-10 or-5)})
end
NPr.fixed=false
NPr.caps[GWd]=true
GWd.Visible=NPr.name=="Christmas"
table.insert(NPr.portraits,{tv=y8u,paper=V8A(NxO,0,0,155,126)})
NPr.decorate()
return NxO,wAa
end

if not FOP then return end
BSJ=r1M("ScreenGui",nil,{Name="VeesController",ResetOnSpawn=false,
DisplayOrder=65,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
rdO.gui=BSJ
local zZw=yjf:FindFirstChild("PlayerGui")
while FOP and not zZw do zZw=yjf:WaitForChild("PlayerGui",1)end
if not FOP then return end
BSJ.Parent=zZw
cfs.prepareFeedback()

p94(BSJ.Destroying:Connect(function()
if not FOP then return end
rdO.gui=nil
rdO.stop()
end))
local function Au9()
if not FOP or(BSJ.Parent==zZw and zZw.Parent==yjf)then return end


task.defer(function()
if FOP and(BSJ.Parent~=zZw or zZw.Parent~=yjf)then rdO.stop()end
end)
end
p94(BSJ:GetPropertyChangedSignal("Parent"):Connect(Au9))
p94(zZw:GetPropertyChangedSignal("Parent"):Connect(Au9))
local Goq=r1M("Frame",BSJ,{Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
local lk4=true
local bkz,Hlw=664,581
local Dvy=V8A(Goq,0,0,bkz,Hlw,pfh,18)
Dvy.Name="WindowShadow"
local n7V=V8A(Goq,0,0,bkz,Hlw,om5,18,3)
n7V.Name="Controller"
local nnn=r1M("UIScale",n7V,{Scale=1})
local Lqo=r1M("NumberValue",n7V,{Name="OpenAmount",Value=1})
local Znc=true
local B11=Vector2.zero
local wRv=r1M("NumberValue",n7V,{Value=0})
local uMf,s7J,kWQ,nTN
local function M5k()
local AsI=Goq.AbsoluteSize
if AsI.X<1 or AsI.Y<1 then return end
local SR7=bkz+wRv.Value
n7V.Size=UDim2.fromOffset(SR7,Hlw)
if cfs.grip then cfs.grip.Position=UDim2.fromOffset(SR7-32,Hlw-32)end
local A0Z=(cfs.tight or cfs.micro)and 4 or 16
local RjQ=math.min(cfs.values.Scale/100,(AsI.X-A0Z)/SR7,(AsI.Y-A0Z)/Hlw)
local d0D=math.max(0.01,RjQ)
local CLE=Lqo.Value
local cNU=math.min(d0D,48/SR7)
nnn.Scale=cNU+(d0D-cNU)*CLE
local rIJ,R4A=math.max(0,(AsI.X-SR7*d0D)/2),math.max(0,(AsI.Y-Hlw*d0D)/2)
local R0q,XWx=math.max(0,rIJ-4),math.max(0,R4A-4)
cfs.limitX,cfs.limitY=R0q,XWx
if not cfs.dragging then
B11=Vector2.new(R0q*cfs.values.X/1000,XWx*cfs.values.Y/1000)
end
B11=Vector2.new(math.clamp(B11.X,-R0q,R0q),math.clamp(B11.Y,-XWx,XWx))
if nTN then nTN(AsI.Y-R4A-B11.Y-Hlw*d0D)end

local bEt,Iag=37-SR7*cNU/2,34-Hlw*cNU/2
n7V.Position=UDim2.fromOffset(bEt+(rIJ+B11.X-bEt)*CLE,Iag+(R4A+B11.Y-Iag)*CLE)
Dvy.Visible=CLE>0 and cfs.values.Shadow>0
Dvy.BackgroundTransparency=1-CLE*cfs.values.Shadow/100
Dvy.Position=n7V.Position+UDim2.fromOffset(0,math.round(4*CLE))
Dvy.Size=UDim2.fromOffset(SR7*nnn.Scale,Hlw*nnn.Scale)
if cfs.alertGuard then cfs.layoutAlerts()end


if s7J then

local Sef=AsI.Y-(yV7.TrueAFK and 122 or 80)
local HiK=math.max(0.01,math.min(0.8,(AsI.X-78)/266,(Sef-8)/280))
local Vly=AsI.X-8-266*HiK
local Vfw=math.clamp(AsI.Y*0.45-140*HiK,8,math.max(8,Sef-280*HiK))
local vLJ,VTv=rIJ+B11.X+bkz*d0D,R4A+B11.Y+(Hlw-280)*d0D/2
s7J.Scale=HiK+(d0D-HiK)*CLE
uMf.Position=UDim2.fromOffset(Vly+(vLJ-Vly)*CLE,Vfw+(VTv-Vfw)*CLE)
end
end
p94(Lqo.Changed:Connect(M5k))
p94(wRv.Changed:Connect(M5k))
local hkw={}


do
local MRT,ORj,uqM
local kRc=-math.huge
local function BHo()
if MRT then MRT:Destroy();MRT=nil end
end
function cfs.refreshBlur()
local DdH=cfs.values.Blur
if not FOP or DdH==0 or not Znc or yV7.TrueAFK then
if MRT then BHo()end
return
end
if ORj or(MRT and MRT.Parent and MRT.Size==DdH)then return end
local mAI=pcall(function()
if MRT and not MRT.Parent then BHo()end
if not MRT then
MRT=Instance.new("BlurEffect")
MRT.Name="VeeMenuBlur"
end
MRT.Size=DdH
MRT.Parent=game:GetService("Lighting")
end)
if not mAI then
ORj=true
BHo()
sIO("Interface","Background blur is unavailable here.")
end
end
function cfs.chime(c05)
local lbK=cfs.values.Chime
if not FOP or lbK==0 or uqM then return end
local ugF=os.clock()
if not c05 and ugF-kRc<1.25 then return end
kRc=ugF
local Mxw
local sHy=pcall(function()
Mxw=Instance.new("Sound")
Mxw.SoundId="rbxasset://sounds/volume_slider.ogg"
Mxw.Volume=lbK/100
game:GetService("SoundService"):PlayLocalSound(Mxw)
end)
if Mxw then Mxw:Destroy()end
if not sHy then
uqM=true
sIO("Interface","Alert sounds are unavailable here.")
end
end
function cfs.refreshEffects(suK)
if not suK or suK=="Blur"then ORj=nil;cfs.refreshBlur()end
if not suK or suK=="Chime"then uqM=nil end
end
cfs.clearBlur=BHo
table.insert(hkw,cfs.refreshBlur)
end
local function vPV()
if cfs.manual then cfs.manual.reconcile()end
for ARd,ITg in ipairs(hkw)do ITg()end
end
local rod,dfJ
cfs.keyButtons={}
function cfs.cancelBinding()
if dfJ then dfJ=nil;vPV()end
end


function cfs.onScreen(O9m)
local yhu,YiF=O9m.AbsolutePosition,O9m.AbsoluteSize
local nHz=O9m
while nHz and nHz~=BSJ do
if not nHz.Visible or not nHz.Interactable then return false end
if nHz:IsA("ScrollingFrame")then
local Gjj,xiE=nHz.AbsolutePosition,nHz.AbsoluteSize
if yhu.Y+YiF.Y<=Gjj.Y or yhu.Y>=Gjj.Y+xiE.Y or yhu.X+YiF.X<=Gjj.X or yhu.X>=Gjj.X+xiE.X then return false end
end
nHz=nHz.Parent
end
return nHz~=nil
end
function cfs.beforeClick(Hg9)
if cfs.manual and cfs.manual.capture and Hg9.Name~="Manual_Assign key"then
cfs.manual.capture=nil;cfs.manual.paint()
end
cfs.blurred=false
if rod or cfs.dragging or cfs.resize then cfs.endGesture()end
if cfs.hint then cfs.hint(nil,false)end
if dfJ and not cfs.keyButtons[Hg9]then
dfJ=nil
vPV()
end
end
local function oZN()
M5k()
n7V.Visible=Znc
end
p94(Goq:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if cfs.redraw then cfs.redraw()else M5k()end
end));M5k()
local W8F=V8A(n7V,0,0,bkz,71,wgB("A32139"),17)
local J8R=V8A(W8F,0,52,bkz,19,wgB("A32139"))
NPr.headerParts={[W8F]=true,[J8R]=true}
local MQi=V8A(W8F,0,69,bkz,3,pfh)

local dLP=V8A(W8F,0,0,0,69)
dLP.Name="TitleDragArea"
dLP.Size=UDim2.new(1,-390,0,69)
dLP.Active=true
dLP.ZIndex=2
local iaL,iCV,fJe
dLP.InputBegan:Connect(function(i0Y)
if cfs.gestureBusy()then return end
if i0Y.UserInputType==Enum.UserInputType.MouseButton1 or i0Y.UserInputType==Enum.UserInputType.Touch then
cfs.cancelBinding()
iaL,iCV,fJe=i0Y,Vector2.new(i0Y.Position.X,i0Y.Position.Y),B11
cfs.dragging=true
end
end)

function cfs.endGesture()
rod=nil
if cfs.dragging then
if cfs.limitX>0 then cfs.values.X=math.round(1000*B11.X/cfs.limitX)end
if cfs.limitY>0 then cfs.values.Y=math.round(1000*B11.Y/cfs.limitY)end
end
if cfs.dragging or cfs.resize then cfs.save()end
cfs.dragging,cfs.resize,iaL=false,nil,nil
end
function cfs.gestureBusy()
local oTv=iaL or(rod and rod.input)or(cfs.resize and cfs.resize.input)
if not oTv then return false end
if oTv.UserInputState==Enum.UserInputState.Cancel or oTv.UserInputState==Enum.UserInputState.End then
cfs.endGesture()
return false
end
return true
end
do
local CCf=V8A(n7V,0,0,32,32,nil,0,0,"TextButton")
cfs.grip=CCf
CCf.Name="ResizeWindow"
CCf.ZIndex=9
CCf.Selectable=false
fli(CCf,16,28,28,16,Nea,2)
fli(CCf,22,28,28,22,Nea,2)
CCf.InputBegan:Connect(function(F64)
if F64.UserInputType~=Enum.UserInputType.Touch and F64.UserInputType~=Enum.UserInputType.MouseButton1 then return end
if cfs.gestureBusy()then return end
cfs.cancelBinding()
cfs.resize={input=F64,x=F64.Position.X,y=F64.Position.Y,start=nnn.Scale}
end)
end
local cAZ=V8A(W8F,17,12,48,45,T9F,12,2)
B3M(cAZ,"tv",9,7,30,pfh)
local Zph=fht(W8F,"Vee's Controller",78,6,375,37,31,pLx,faq)
local t4x=fht(W8F,"DANDY’S WORLD",79,43,350,15,13,wgB("FFE1A2"),MsY)
local tvI=V8A(W8F,635,19,101,32,pfh,14,0,"TextButton")
local Mxz=V8A(tvI,8,11,9,9,xAD,5)
local Sxh=fht(tvI,"STANDBY",19,2,78,28,13,pLx,xr6,Enum.TextXAlignment.Center)
Sxh.TextScaled=true
r1M("UITextSizeConstraint",Sxh,{MinTextSize=9,MaxTextSize=13})
local i9G={FULL="Full Support",PARTIAL="Partial Support",["GUI ONLY"]="UI only",ERROR="Support Error"}
tvI.Name="SupportBadge"
DHt(tvI,function()
local Ngt,YQu=rdO.supportStatus()
sIO("Executor · "..i9G[Ngt],YQu)
end)
local iWw=V8A(W8F,790,17,38,36,Eeb,10,2,"TextButton")
cfs.hintNames[iWw]="Minimize"
cfs.hintNames[tvI]="Support details"
B3M(iWw,"minus",8,7,22,pfh)
local AWM=V8A(Goq,12,12,50,44,T9F,12,2,"TextButton")
B3M(AWM,"tv",12,8,26,pfh)
local FTS=V8A(AWM,36,6,8,8,xAD,4,1)
AWM.Visible=false
function cfs.cancelDialogs()
if cfs.closeModeMenu then cfs.closeModeMenu()end
if cfs.hint then cfs.hint(nil,false)end
if cfs.cancelSearch then cfs.cancelSearch()end
if rdO.cancelProfile then rdO.cancelProfile()end
end
local function tfN(hmB)
local Xqy=kv9:GetFocusedTextBox()
if Xqy and Xqy:IsDescendantOf(hmB)then Xqy:ReleaseFocus(false)end
end
local P7t
local function vHw(jI9)
if not Goq.Visible or not Goq.Interactable then return end
if type(jI9)~="boolean"then jI9=not Znc end
if Znc==jI9 then return end
if not jI9 then
if NPr.close then NPr.close(true)end
cfs.cancelDialogs()
end
Znc=jI9
if cfs.manual then cfs.manual.visibility(jI9)end
cfs.refreshBlur()
if cfs.arrangeAlerts then cfs.arrangeAlerts()end
if NPr.motion then NPr.motion()end
if kWQ then kWQ()end
if not jI9 then tfN(n7V)end
cfs.endGesture()
rod,dfJ=nil,nil
AWM.Visible=not jI9
AWM.ZIndex=2
n7V.Visible=true
n7V.Interactable=jI9
if jI9 then
cfs.refocus(AWM,cfs.menuReturn or iWw)
cfs.menuReturn=nil
else
cfs.menuReturn=cfs.refocus(n7V,AWM)
end
if P7t then P7t()end
hYI(Lqo,jI9 and 0.27 or 0.21,{Value=jI9 and 1 or 0},oZN,
jI9 and Enum.EasingDirection.Out or Enum.EasingDirection.In)
if not jI9 and cfs.savePalette then cfs.savePalette()end
end
DHt(iWw,function()vHw(false)end);DHt(AWM,function()vHw(true)end)
UDn.DandyHubMenu=vHw

n7V.ClipsDescendants=true
local M6s=r1M("ScrollingFrame",n7V,{Name="Channels",Position=UDim2.fromOffset(0,73),
Size=UDim2.fromOffset(184,443),BackgroundTransparency=0,BackgroundColor3=pfh,BorderSizePixel=0,
Active=true,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,
ScrollBarThickness=4,ScrollBarImageColor3=Nea,ScrollBarImageTransparency=0.25,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,516)})
NPr.set(M6s,"BackgroundColor3",om5)
local Uo7=V8A(n7V,184,73,2,443,pfh)
Uo7.Name="ChannelsEdge"
local Lra=V8A(n7V,0,0,0,0)
local OXp,pRA,YRO={},{},{}
local Xl0={
{"Farm","tv",T9F},{"Tuning","sliders-horizontal",Eeb},{"Assist","zap",xAD},
{"Visuals","eye",nOe},{"Twisteds","ghost",rr4},{"Trinkets","gem",xAD},
{"Manual","keyboard",T9F},{"Find","search",nOe},{"Interface","palette",T9F},{"Settings","settings",hbJ},
}


do
local PaU=V8A(n7V,0,0,171,31,pfh,7,1)
PaU.Name="ControlHint"
PaU.Visible,PaU.ZIndex=false,22
local naO=fht(PaU,"",7,0,157,31,14,pLx,xr6,Enum.TextXAlignment.Center)
naO.TextScaled=true
cfs.fit[naO]=r1M("UITextSizeConstraint",naO,{MinTextSize=11,MaxTextSize=15})
local GdX
function cfs.hint(GEv,aJl)
if not aJl then
if not GEv or GEv==GdX then PaU.Visible=false;GdX=nil end
return
end
local tMQ=cfs.hintNames[GEv]
if NPr.editorOpen and cfs.editor and not GEv:IsDescendantOf(cfs.editor.layer)then return end
if not tMQ or not cfs.values.Hints or not Znc or not Goq.Interactable then return end
if GEv.Parent==M6s and(not cfs.compact or lk4 or NPr.editorOpen)then return end
local cuo=GEv
while cuo and cuo~=n7V do
if not cuo.Visible or not cuo.Interactable then return end
cuo=cuo.Parent
end
if not cuo then return end
local ogU=math.max(0.01,nnn.Scale)
local P9S=(GEv.AbsolutePosition-n7V.AbsolutePosition)
local sfu=GEv.AbsoluteSize
local aSW,GvW=P9S.X/ogU,P9S.Y/ogU
if GEv.Parent==M6s then
aSW,GvW=aSW+sfu.X/ogU+5,GvW+(sfu.Y/ogU-31)*0.5
else
aSW=aSW+sfu.X/(ogU*2)-85
GvW=GvW>=42 and GvW-36 or GvW+sfu.Y/ogU+5
end
GdX=GEv
naO.Text=tMQ
PaU.Position=UDim2.fromOffset(math.clamp(aSW,4,bkz-175),math.clamp(GvW,4,Hlw-35))
PaU.Visible=true
end
p94(jxd:GetPropertyChangedSignal("SelectedObject"):Connect(function()
cfs.hint(nil,false)
local HvI=jxd.SelectedObject
if HvI and cfs.hintNames[HvI]then cfs.hint(HvI,true)end
end))
end
local efJ
function cfs.location()
local ntf="DANDY’S WORLD"
if cfs.modeCaption then

local j1I=cfs.micro and not lk4 and efJ and("· "..efJ)or"Advanced"
if cfs.modeCaption.Text~=j1I then cfs.modeCaption.Text=j1I end
end
if not lk4 and efJ and not NPr.editorOpen then
if cfs.compact then
ntf=cfs.tight and efJ:upper()or ntf.." / "..efJ:upper()
elseif t4x.Size.X.Offset>=250 then
ntf..="  /  BROADCAST DESK"
end
end
t4x.Text=ntf
end
local function Omx(FCB)
if efJ==FCB then return end
if cfs.destination then cfs.destination.Visible=false end
local eJ0=efJ
if eJ0 then
tfN(OXp[eJ0])
cfs.cancelDialogs()
end
rod=nil
if dfJ then dfJ=nil;vPV()end
efJ=FCB
if cfs.manual then cfs.manual.page(FCB)end
if not lk4 then
cfs.lastPage=FCB
if eJ0 then cfs.saveControls()end
end
cfs.location()
if NPr.motion then NPr.motion()end
if FCB=="Find"and cfs.enterSearch then cfs.enterSearch()end
if cfs.revealTab then cfs.revealTab()end
if kWQ then kWQ()end
local s5D=UDim2.fromOffset(13,83)
local Z08=eJ0 and YRO[FCB].index<YRO[eJ0].index and-1 or 1
for qqr,Jpz in pairs(pRA)do
local g3W=qqr==FCB
if eJ0 and qqr~=eJ0 and not g3W then
if Jpz.Visible then Jpz.Visible=false end
continue
end
local peO=YRO[qqr]
peO.mark.Visible=g3W
NPr.set(peO.button,"BackgroundColor3",g3W and peO.color or pOA)
NPr.set(peO.title,"TextColor3",g3W and pfh or pLx)
if g3W then NPr.set(peO.mark,"BackgroundColor3",pfh)end
peO.active.Visible=g3W
peO.idle.Visible=not g3W
Jpz.Interactable=g3W
if g3W then
if not Jpz.Visible and eJ0 then
Jpz.Position=s5D+UDim2.fromOffset(Z08*18,0)
Jpz.GroupTransparency=1
end
Jpz.ZIndex=2
Jpz.Visible=true
hYI(Jpz,eJ0 and 0.19 or 0,{Position=s5D,GroupTransparency=0})
elseif eJ0==qqr then
Jpz.ZIndex=1
hYI(Jpz,0.13,{Position=s5D+UDim2.fromOffset(-Z08*12,0),GroupTransparency=1},function()
if efJ~=qqr then Jpz.Visible=false end
end)
else
Jpz.Visible=false
end
end
end
local SmF={[4]=true,[7]=true}
local function qRV(Pb0)
local FzJ=0
if Pb0>=4 then FzJ+=14 end
if Pb0>=7 then FzJ+=14 end
return 12+(Pb0-1)*44+FzJ
end
local hI5={}
for bQq,VAG in ipairs(Xl0)do
local AWz,RMG,JKW=VAG[1],VAG[2],VAG[3]
local LtJ=qRV(bQq)
if SmF[bQq]then
local lEX=V8A(M6s,18,LtJ-11,148,2,bAm,1)
lEX.Name="SidebarSplit"..bQq
hI5[#hI5+1]={bar=lEX,index=bQq}
end
local Rao=V8A(M6s,14,LtJ,154,38,pOA,9,0,"TextButton")
Rao.Name=AWz
local lEh=V8A(Rao,10,9,20,20)
cfs.hintNames[Rao]=AWz
local coR=B3M(lEh,RMG,0,0,20,JKW,pOA)
local Nfg=B3M(lEh,RMG,0,0,20,pfh,JKW)
local gy3=fht(Rao,AWz,39,0,101,38,16,pLx,xr6)
local Gi7=V8A(Rao,143,10,3,18,pfh,2)
cfs.symbols[Gi7]=Rao
YRO[AWz]={button=Rao,title=gy3,index=bQq,mark=Gi7,icon=lEh,idle=coR,active=Nfg,color=JKW}

local LBw=V8A(Lra,13,83,638,489,nil,0,0,"CanvasGroup")
LBw.Name,LBw.Visible=AWz.."Channel",false
pRA[AWz]=LBw
OXp[AWz]=V8A(LBw,4,4,630,415)
DHt(Rao,function()Omx(AWz)end)
end
local hL8=fht(M6s,"[K] Hide menu",14,qRV(#Xl0)+46,154,24,12,Nea,MsY,Enum.TextXAlignment.Center)
hL8.BackgroundTransparency=0
NPr.set(hL8,"BackgroundColor3",om5)
NPr.set(hL8,"TextColor3",Nea)


function cfs.revealTab()
if not efJ or lk4 then return end
local S3d=YRO[efJ].button.Position.Y.Offset
local Y7m=M6s.CanvasPosition.Y
local oLo=M6s.Size.Y.Offset
if S3d<Y7m+4 or S3d+41>Y7m+oLo then
M6s.CanvasPosition=Vector2.new(0,math.max(0,S3d-math.floor(oLo/2)))
end
end
local function pB5(HER,p4l,q3O,SiT,ZgZ,bjb,nXD,Phr)
local lpA=V8A(HER,p4l,q3O,SiT,ZgZ,pOA,13,2)
B3M(lpA,nXD,14,12,20,Phr);fht(lpA,bjb,42,6,SiT-55,32,21,pLx,faq)
V8A(lpA,12,43,SiT-24,2,pfh)
local Fty=r1M("ScrollingFrame",lpA,{Position=UDim2.fromOffset(9,52),Size=UDim2.fromOffset(SiT-18,ZgZ-60),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Nea,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0)})
local hur={body=Fty,w=SiT-25,y=0,box=lpA,baseHeight=ZgZ,title=bjb}
hur.slots={}
for Kbr,hGr in pairs(OXp)do
if HER==hGr then hur.page=Kbr end
end
hur.page=hur.page or"Farm"
hur.dense=hur.page~="Manual"and hur.page~="Twisteds"and hur.page~="Find"and hur.page~="Interface"and bjb~="Profiles"
cfs.panels[lpA]=hur
return hur
end
local function NEF(eQX,BIA,kwm,Oc5)
local pT2=V8A(eQX.body,1,eQX.y+1,eQX.w-1,BIA,kwm,7,0,Oc5)
if eQX.dense then table.insert(eQX.slots,pT2)end
eQX.y+=BIA+(eQX.gap or 6);eQX.body.CanvasSize=UDim2.fromOffset(0,eQX.y)
return pT2
end
cfs.help={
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
function cfs.register(S5s,gUT,WRW,H6y,V7S,WXo,RBb)
local UMY=WXo and WXo.title or S5s.title
local cX8={key=H6y,title=WRW,page=S5s.page,row=gUT,list=S5s,section=UMY,pref=WXo}
cX8.help=V7S or cfs.help[H6y]or("Open "..S5s.page.." to adjust this setting.")
cX8.match=(WRW.." "..H6y.." "..S5s.page.." "..UMY):lower()
cX8.compact=cX8.match:gsub("%s+","")
cX8.suffix=RBb
if H6y=="autokey"or H6y=="menukey"then cX8.match..=" keybind keyboard shortcut"end
table.insert(cfs.index,cX8)
cfs.known[H6y]=true
end
local function irf(Wqp)
if Wqp and not rdO.support.key then
sIO("Keyboard unavailable","This executor cannot drive the character.")
return
end
yV7.Autoplay=Wqp
rdO.checkContext()
end
local function G0X(wvK)
yV7[wvK]=not yV7[wvK]
cfs.saveControls()
if wvK=="SprintBoost"then
if not yV7.SprintBoost then rdO.resetBoost()end
FXT.syncStamina()
end
vPV()
end
local function vvv(Gp2,usp,rMf,Dw1)
local ujq=Gp2.toggleHeight or 36
local MGA=NEF(Gp2,ujq,bAm,"TextButton")
cfs.register(Gp2,MGA,usp,rMf,Dw1)
if Dw1 then
fht(MGA,usp,11,5,137,25,17,pLx,xr6)
fht(MGA,Dw1,11,32,Gp2.w-20,23,14,Nea,xr6)
else
fht(MGA,usp,10,0,Gp2.w-62,ujq,15)
end
local Xke=V8A(MGA,Gp2.w-45,Dw1 and 9 or(ujq-18)/2,34,18,pfh,9,1)
local bC8=V8A(Xke,3,3,12,12,Nea,6)
cfs.symbols[Xke]=MGA
cfs.symbols[bC8]=Xke
local Sye
table.insert(hkw,function()
local mui=yV7[rMf]
if mui==Sye then return end
local Eqw=Sye~=nil and Znc and 0.15 or 0
Sye=mui
hYI(Xke,Eqw,{BackgroundColor3=mui and T9F or pfh})
hYI(bC8,Eqw,{BackgroundColor3=mui and pfh or Nea,Position=UDim2.fromOffset(mui and 19 or 3,3)})
end)
DHt(MGA,function()G0X(rMf)end)
return MGA
end

local iC3={autokey=Enum.KeyCode.P,menukey=Enum.KeyCode.K}
local q9y=OXp.Farm
local cgs=V8A(q9y,0,0,630,141,wgB("C8EEDC"),15,2)

for boh=0,9 do
for UWE=0,5 do
local VYk=boh<4 and 2 or 3
V8A(cgs,371+boh*24+(UWE%2)*7,10+UWE*23,VYk,VYk,wgB("8BC9B0"),2)
end
end
do
local YpH,HB2=B3M(cgs,NPr.symbol(),427,30,28,wgB("347059"))
local dXi,Y9y=B3M(cgs,"sparkle",597,95,18,wgB("347059"))
cfs.heroLeft,cfs.heroRight=YpH,dXi
local JCE={}
local XG8
local function wo9()
for RwV,Kxb in ipairs(JCE)do Kxb:Cancel()end
table.clear(JCE)
YpH.Position,YpH.Rotation=UDim2.fromOffset(427,30),0
dXi.Position,dXi.Rotation=UDim2.fromOffset(597,95),0
end
local function Yfk(Znz,TWr,I77,NuY,VMR)
local Sfi=QK7:Create(Znz,TweenInfo.new(VMR*100/cfs.values.Speed,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
{Position=UDim2.fromOffset(TWr,I77),Rotation=NuY})
table.insert(JCE,Sfi)
Sfi:Play()
end
function NPr.motion()
local ejm=NPr.symbol()
if ejm~=XG8 then
wo9()
XG8=ejm
HB2(ejm)
Y9y(ejm=="heart"and"heart"or ejm=="snow"and"snow"or"sparkle")
end
local h0f=FOP and YpH.Visible and Znc and efJ=="Farm"and Lra.Visible and not yV7.TrueAFK and not cfs.reduced()
if h0f and#JCE==0 then
Yfk(YpH,430,ejm=="snow"and 41 or 22,ejm=="snow"and 58 or-14,1.65)
Yfk(dXi,594,102,24,1.28)
elseif not h0f and#JCE>0 then wo9()end
end
rdO.stopThemeMotion=wo9
table.insert(hkw,NPr.motion)
end
local DEs,wHN=unV(cgs,450,5)
local mPV=V8A(cgs,17,9,63,21,wgB("17483B"),7)
B3M(mPV,"mic",6,3,15,T9F)
fht(mPV,"CUE",26,0,34,21,14,pLx,MsY)
local AVB=fht(cgs,"Standby",234,9,180,21,15,wgB("17483B"),xr6)

local function Gj1(Dc5,mz2,mDR,XTn)
local ls6=V8A(Dc5,mz2,mDR,12,12)
fli(ls6,2,4,6,8,XTn,1.8)
fli(ls6,6,8,10,4,XTn,1.8)
return ls6
end
local function u8o(Fkc,Tsb,rFV,aA7)
local tBS=V8A(Fkc,Tsb,rFV,14,14)
fli(tBS,2,8,5.5,11.5,aA7,2)
fli(tBS,5.5,11.5,12,3.5,aA7,2)
return tBS
end
local lwR={
{id="Extractor",label="Extractor",color=T9F,desc="Mainly machines, light gifting"},
{id="Distractor",label="Distractor",color=Eeb,desc="Pull & kite Twisteds off team"},
{id="Survivalist",label="Survivalist",color=xAD,desc="Survive, mainly gifts + safe gens"},
{id="AbsoluteGrind",label="ABSOLUTE GRIND",color=rr4,desc="Solo max Ichor/min · speed & capsules"},
}
local function qjL(AnO)
for pDg,lKc in ipairs(lwR)do if lKc.id==AnO then return lKc end end
return lwR[1]
end
local mq6=V8A(n7V,0,0,0,0,nil,0,0,"TextButton")
mq6.Name="PlayModeBackdrop"
mq6.Size=UDim2.fromScale(1,1)
mq6.Visible=false
mq6.ZIndex=29
local aiT=8+#lwR*45+4
local cMq=V8A(n7V,0,0,234,aiT,pfh,12,2,"CanvasGroup")
cMq.Name="PlayModeMenu"
cMq.Visible=false
cMq.GroupTransparency=1
cMq.ZIndex=30
local TEP={}
local UQP,Wpl,DH6=false,nil,0
local function Crw(VqQ)
if not UQP and not cMq.Visible then return end
UQP=false
mq6.Visible=false
local SSn=(VqQ or cfs.reduced())and 0 or 0.13
if Wpl then
hYI(Wpl,SSn,{Rotation=0})
Wpl=nil
end
if SSn==0 then
cMq.GroupTransparency=1
cMq.Visible=false
else
hYI(cMq,SSn,{GroupTransparency=1,Position=UDim2.fromOffset(cMq.Position.X.Offset,DH6-6)},function()
if not UQP then cMq.Visible=false end
end,Enum.EasingDirection.In)
end
end
cfs.closeModeMenu=Crw
DHt(mq6,function()Crw(false)end)
local function qLj(YuJ,rhC)
if UQP and cMq:GetAttribute("Anchor")==YuJ.Name then
Crw(false)
return
end
if Wpl and Wpl~=rhC then
hYI(Wpl,cfs.reduced()and 0 or 0.12,{Rotation=0})
end
local IvP=math.max(0.01,nnn.Scale)
local yuV=(YuJ.AbsolutePosition-n7V.AbsolutePosition)/IvP
local RSt=YuJ.AbsoluteSize/IvP

local Nj0=math.clamp(yuV.X,8,math.max(8,bkz-242))
local xew=yuV.Y+RSt.Y+6
local Tch=false
if xew+aiT>Hlw-8 then
xew=math.max(8,yuV.Y-(aiT+6))
Tch=true
end
UQP=true
Wpl=rhC
DH6=xew
cMq:SetAttribute("Anchor",YuJ.Name)
mq6.Visible=true
cMq.Visible=true
local xav=cfs.reduced()and 0 or 0.18
if xav==0 then
cMq.Position=UDim2.fromOffset(Nj0,xew)
cMq.GroupTransparency=0
if rhC then rhC.Rotation=180 end
else
cMq.Position=UDim2.fromOffset(Nj0,xew+(Tch and 8 or-8))
cMq.GroupTransparency=1
hYI(cMq,xav,{Position=UDim2.fromOffset(Nj0,xew),GroupTransparency=0},nil,Enum.EasingDirection.Out)
if rhC then hYI(rhC,xav,{Rotation=180},nil,Enum.EasingDirection.Out)end
end
end
for xoN,NkH in ipairs(lwR)do
local kb8=V8A(cMq,8,8+(xoN-1)*45,218,41,pOA,8,1,"TextButton")
kb8.Name="ModeOpt_"..NkH.id
kb8.ZIndex=31
local Tuj=V8A(kb8,10,15,10,10,NkH.color,5)
Tuj.ZIndex=32
local BtC=fht(kb8,NkH.label or NkH.id,28,3,156,19,14,pLx,xr6)
BtC.ZIndex=32
local DCQ=fht(kb8,NkH.desc,28,21,178,16,11,Nea,xr6)
DCQ.ZIndex=32
local TJN=u8o(kb8,194,14,NkH.color)
TJN.ZIndex=32
for vuj,YFA in ipairs(TJN:GetChildren())do if YFA:IsA("GuiObject")then YFA.ZIndex=32 end end
TEP[NkH.id]={btn=kb8,check=TJN,color=NkH.color}
kb8.MouseEnter:Connect(function()
if yV7.PlayMode~=NkH.id then hYI(kb8,cfs.reduced()and 0 or 0.1,{BackgroundColor3=bAm})end
end)
kb8.MouseLeave:Connect(function()
if yV7.PlayMode~=NkH.id then hYI(kb8,cfs.reduced()and 0 or 0.1,{BackgroundColor3=pOA})end
end)
DHt(kb8,function()
yV7.PlayMode=NkH.id
cfs.saveControls()
Crw(false)
vPV()
end)
end
local JS7=V8A(cgs,86,9,140,21,wgB("17483B"),7,0,"TextButton")
JS7.Name="HeroPlayMode"
local DRf=V8A(JS7,8,7,7,7,T9F,4)
local BTY=fht(JS7,"Extractor",20,0,100,21,12,pLx,xr6)
BTY.TextScaled=true
r1M("UITextSizeConstraint",BTY,{MinTextSize=8,MaxTextSize=12})
local o5P=Gj1(JS7,122,5,Nea)
cfs.hintNames[JS7]="Autoplay mode"
DHt(JS7,function()qLj(JS7,o5P)end)
cfs.heroModeBtn=JS7
local hIE=fht(cgs,"Farm paused",16,30,405,48,41,pfh,faq)
local ZRG=V8A(cgs,18,86,164,42,pfh,9,1,"TextButton")
local pmg,pza=B3M(ZRG,"play",10,12,17,T9F)
local TB1=fht(ZRG,"Start farm",34,4,85,33,16,pLx)
TB1.TextScaled=true
r1M("UITextSizeConstraint",TB1,{MinTextSize=11,MaxTextSize=16})
local M2O=fht(ZRG,"[P]",122,4,36,33,14,Nea,MsY,Enum.TextXAlignment.Center)

local LdX
do
cfs.decisionHost=V8A(cgs,198,86,245,42)
local nhn=fht(cfs.decisionHost,"Detecting Toon…",0,10,245,22,17,pfh,xr6)
local QrM=fht(cfs.decisionHost,"",0,22,245,18,14,wgB("17483B"),xr6)
cfs.decision={nhn,QrM}
for AUH,BNP in ipairs({{nhn,17},{QrM,14},{M2O,14}})do
BNP[1].TextScaled=true
r1M("UITextSizeConstraint",BNP[1],{MinTextSize=8,MaxTextSize=BNP[2]})
end
QrM.Visible=false
local function q5v(LyT,vp8,KBS)
LyT.Text=vp8
LyT.Visible=true
hYI(LyT,0,{TextTransparency=1,Position=UDim2.fromOffset(0,KBS+4)})
hYI(LyT,0.22,{TextTransparency=0,Position=UDim2.fromOffset(0,KBS)})
end
local Dhf,h7f
LdX=function(vre,kSq)
if Dhf==vre and h7f==kSq then return end
local jsX=kSq==""and 10 or 0
if Dhf~=vre then
q5v(nhn,vre,jsX)
elseif(h7f=="")~=(kSq=="")then
hYI(nhn,0.22,{Position=UDim2.fromOffset(0,jsX),TextTransparency=0})
end
if kSq~=""and(h7f~=kSq or Dhf~=vre)then
q5v(QrM,kSq,22)
elseif kSq==""and QrM.Visible then
hYI(QrM,0.12,{TextTransparency=1},function()QrM.Visible=false end)
end
Dhf,h7f=vre,kSq
end
end
DHt(ZRG,function()irf(not yV7.Autoplay);vPV()end)
local wDh
function cfs.shortKey(KGn)
local xRN=KGn.Name
if xRN:sub(1,6)=="Keypad"then
for NrM,umR in ipairs({"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"})do
if xRN=="Keypad"..umR then return"Num"..(NrM-1)end
end
end
local eLh=({LeftControl="LCtrl",RightControl="RCtrl",RightShift="RShft",LeftShift="LShft",
CapsLock="Caps",PageUp="PgUp",PageDown="PgDn",BackSlash="\\",Backquote="`",Semicolon=";",
LeftBracket="[",RightBracket="]",Period=".",Comma=",",Equals="=",Minus="-",Slash="/"})[xRN]
return eLh or(#xRN>5 and xRN:sub(1,4).."…"or xRN)
end
table.insert(hkw,function()
if yV7.Autoplay~=wDh then
if wDh~=nil and Znc and efJ=="Farm"and not cfs.reduced()then
hYI(DEs,0.10,{Rotation=yV7.Autoplay and-5 or 3},function()
hYI(DEs,0.19,{Rotation=0})
end)
end
NPr.set(FTS,"BackgroundColor3",yV7.Autoplay and T9F or xAD)
wDh=yV7.Autoplay
hIE.Text=yV7.Autoplay and"Farm running"or"Farm paused"
TB1.Text=yV7.Autoplay and"Stop farm"or"Start farm"
pza(yV7.Autoplay and"square"or"play")
end
local CuB=rdO.supportStatus()
if cfs.level~=CuB then
cfs.level=CuB
Sxh.Text=i9G[CuB]or CuB
local rAG=CuB=="FULL"and T9F or(CuB=="PARTIAL"and xAD or Eeb)
NPr.set(Mxz,"BackgroundColor3",rAG)
end
if cfs.menuKey~=iC3.menukey or cfs.farmKey~=iC3.autokey then
cfs.menuKey,cfs.farmKey=iC3.menukey,iC3.autokey
hL8.Text="["..cfs.shortKey(iC3.menukey).."] Hide menu"
M2O.Text="["..cfs.shortKey(iC3.autokey).."]"
end
end)

local CgA={
{depth=1,label="Low",budget=6,color=Nea,desc="Depth 1 · Live only"},
{depth=2,label="Medium",budget=10,color=nOe,desc="Depth 2 · 0.85s lookahead"},
{depth=3,label="High",budget=14,color=T9F,desc="Depth 3 · 1.25s + handoff"},
{depth=4,label="Ultra",budget=20,color=xAD,desc="Depth 4 · 1.65s deep"},
}
local rSf=V8A(q9y,0,155,630,54,pOA,12,2)
rSf.Name="ThinkEffortBar"
local upq=rSf:FindFirstChildOfClass("UIStroke")

local emL=V8A(rSf,0,0,630,54,nil,12,0)
emL.ClipsDescendants=true
emL.ZIndex=1
local SuX=Instance.new("Frame")
SuX.Name="UltraSweep"
SuX.BorderSizePixel=0
SuX.BackgroundColor3=wgB("FFE999")
SuX.BackgroundTransparency=1
SuX.Size=UDim2.new(0,170,1,24)
SuX.Position=UDim2.new(0,-190,0,-12)
SuX.Rotation=16
SuX.ZIndex=1
SuX.Parent=emL
local QXQ=Instance.new("UIGradient")
QXQ.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.45,0.72),
NumberSequenceKeypoint.new(0.55,0.62),
NumberSequenceKeypoint.new(1,1),
})
QXQ.Parent=SuX

local yg0=B3M(rSf,"cpu",16,11,16,T9F)
yg0.ZIndex=2
local XTi=fht(rSf,"Thinking effort",38,7,112,22,14,pLx,xr6)
XTi.ZIndex=2
local FrH=fht(rSf,"Depth 3 · 1.25s + handoff",148,7,260,22,12,Nea,xr6)
FrH.ZIndex=2
local m8h=V8A(rSf,502,7,112,22,wgB("17483B"),7,0)
m8h.ZIndex=2
local PXN=r1M("UIScale",m8h,{Scale=1})
local hHO=V8A(m8h,9,7,8,8,T9F,4)
hHO.ZIndex=3
local i2T=fht(m8h,"High · 14ms",22,0,84,22,12,pLx,MsY)
i2T.ZIndex=3

local SPO=598
local Xts=V8A(rSf,16,38,SPO,5,pfh,3)
Xts.ZIndex=2
local Y54=V8A(Xts,0,0,1,5,T9F,3)
Y54.ZIndex=2
local TGQ={}
for pR1=1,4 do
local boJ=(pR1-1)/3
local RSl=math.round(boJ*SPO)-1
local MM1=V8A(Xts,math.clamp(RSl,0,SPO-2),-2,2,9,bAm,1)
MM1.ZIndex=2
TGQ[pR1]=MM1
end
local IPU=V8A(Xts,-6,-4,13,13,xAD,99,0)
IPU.AnchorPoint=Vector2.new(0.5,0.5)
IPU.BackgroundTransparency=1
IPU.ZIndex=2
local ZD3=Instance.new("UIStroke")
ZD3.Thickness=2
ZD3.Color=xAD
ZD3.Transparency=1
ZD3.Parent=IPU
local wNS=V8A(Xts,-6,-4,13,13,pLx,7,2)
wNS.ZIndex=3
cfs.symbols[Xts]=rSf
cfs.symbols[Y54]=Xts
cfs.symbols[wNS]=rSf
cfs.symbols[wNS:FindFirstChildOfClass("UIStroke")]=wNS
local KfW=V8A(rSf,10,29,610,24,nil,0,0,"TextButton")
KfW.Name="ThinkEffortSlider"
KfW.Selectable=true
KfW.ZIndex=4
cfs.smallInputs=cfs.smallInputs or Iz3()
cfs.smallInputs[KfW]=24
local function pVu(zL7)
local fFk=CgA[math.clamp(math.floor(zL7+0.5),1,4)]
yV7.ThinkDepth=fFk.depth
yV7.ThinkBudgetMs=fFk.budget
cfs.saveControls()
vPV()
end
local FvC=false
local function PB4(blQ)
local WK8=math.clamp((blQ-Xts.AbsolutePosition.X)/math.max(Xts.AbsoluteSize.X,1),0,1)
local uFR=math.floor(WK8*3+0.5)+1
if CgA[uFR].depth~=yV7.ThinkDepth or CgA[uFR].budget~=yV7.ThinkBudgetMs then
pVu(uFR)
end
end
KfW.InputBegan:Connect(function(trD)
if trD.UserInputType==Enum.UserInputType.MouseButton1 or trD.UserInputType==Enum.UserInputType.Touch then
FvC=true
PB4(trD.Position.X)
end
end)
p94(rdO.input.InputChanged:Connect(function(BL7)
if FvC and(BL7.UserInputType==Enum.UserInputType.MouseMovement or BL7.UserInputType==Enum.UserInputType.Touch)then
PB4(BL7.Position.X)
end
end))
p94(rdO.input.InputEnded:Connect(function(CiK)
if FvC and(CiK.UserInputType==Enum.UserInputType.MouseButton1 or CiK.UserInputType==Enum.UserInputType.Touch)then
FvC=false
end
end))
cfs.steps[KfW]=function(Gyn)pVu((tonumber(yV7.ThinkDepth)or 3)+Gyn)end
local function QUd(qlN)
if cfs.reduced()or not Znc then return end

SuX.Position=UDim2.new(0,-190,0,-12)
SuX.BackgroundTransparency=0.08
local x11=QK7:Create(SuX,TweenInfo.new(0.58,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Position=UDim2.new(0,emL.Size.X.Offset+40,0,-12),
BackgroundTransparency=1,
})
x11:Play()

if upq then
upq.Color=xAD
upq.Thickness=2.6
QK7:Create(upq,TweenInfo.new(0.65,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=wgB("786428"),
Thickness=2,
}):Play()
end

PXN.Scale=1
local ihp=QK7:Create(PXN,TweenInfo.new(0.14,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.09})
ihp:Play()
ihp.Completed:Once(function()
QK7:Create(PXN,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
end)

IPU.Position=UDim2.fromOffset(qlN,2.5)
IPU.Size=UDim2.fromOffset(13,13)
ZD3.Transparency=0.15
QK7:Create(IPU,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Size=UDim2.fromOffset(38,38),
}):Play()
QK7:Create(ZD3,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Transparency=1,
}):Play()
end
local Fly,kfb
table.insert(hkw,function()
local kc7=math.clamp(math.floor((tonumber(yV7.ThinkDepth)or 3)+0.5),1,4)
local bVb=math.clamp(tonumber(yV7.ThinkBudgetMs)or CgA[kc7].budget,4,20)
local m19=kc7..":"..bVb
if m19==Fly then return end
local Gie=kfb
local Ig5=Fly==nil
local MEm=(not Ig5 and Znc and not cfs.reduced())and 0.18 or 0
Fly,kfb=m19,kc7
local Ofb=CgA[kc7]
local eyU=(kc7-1)/3
local s92=math.round(eyU*Xts.Size.X.Offset)
hYI(Y54,MEm,{Size=UDim2.fromOffset(math.max(1,s92),5),BackgroundColor3=Ofb.color})
hYI(wNS,MEm,{Position=UDim2.fromOffset(s92-6,-4)})
NPr.set(hHO,"BackgroundColor3",Ofb.color)
NPr.set(m8h,"BackgroundColor3",kc7==4 and wgB("3A3014")or wgB("17483B"))
for iuk,HXb in ipairs(yg0:GetDescendants())do
if HXb:IsA("UIStroke")then NPr.set(HXb,"Color",Ofb.color)
elseif HXb:IsA("Frame")and HXb.BackgroundTransparency<1 then NPr.set(HXb,"BackgroundColor3",Ofb.color)end
end
i2T.Text=("%s · %dms"):format(Ofb.label,bVb)
FrH.Text=Ofb.desc
if kc7==4 and Gie and Gie<4 then
QUd(s92)
elseif kc7<4 and upq then
if MEm>0 then
QK7:Create(upq,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=pfh,
Thickness=2,
}):Play()
else
upq.Color=pfh
upq.Thickness=2
end
end
end)
cfs.thinkBar,cfs.thinkFxClip,cfs.thinkTrack,cfs.thinkPill,cfs.thinkMeta,cfs.thinkHit,cfs.thinkTicks=
rSf,emL,Xts,m8h,FrH,KfW,TGQ
cfs.panels=cfs.panels or{}

local Ecw=V8A(q9y,-3,223,636,269,nil,0,0,"CanvasGroup")
local RTI=pB5(Ecw,3,4,321,260,"Floor routine","list-checks",Eeb)
local YhV=NEF(RTI,36,bAm)
fht(YhV,"Play mode",10,0,130,36,15,pLx)
local VaX=V8A(YhV,RTI.w-166,5,158,26,pfh,8,1,"TextButton")
VaX.Name="AdvancedPlayMode"
local vI1=V8A(VaX,9,8,9,9,T9F,5)
local k1T=fht(VaX,"Extractor",24,0,112,26,12,pLx,xr6)
k1T.TextScaled=true
r1M("UITextSizeConstraint",k1T,{MinTextSize=9,MaxTextSize=12})
local m2E=Gj1(VaX,138,7,Nea)
DHt(VaX,function()qLj(VaX,m2E)end)
do
local I0A
table.insert(hkw,function()
local RAL=yV7.PlayMode or"Extractor"
if RAL==I0A then return end
I0A=RAL
local kSu=qjL(RAL)
BTY.Text=kSu.label or kSu.id
k1T.Text=kSu.label or kSu.id
NPr.set(DRf,"BackgroundColor3",kSu.color)
NPr.set(vI1,"BackgroundColor3",kSu.color)
for qM8,hZu in pairs(TEP)do
local dnA=qM8==kSu.id
hZu.check.Visible=dnA
NPr.set(hZu.btn,"BackgroundColor3",dnA and bAm or pOA)
end
end)
end
for E7w,hY4 in ipairs({{"Pick up items","Items"},{"Use items","UseItems"},{"Deliver presents","Presents"},{"Open presents","OpenPresents"},{"Use ability","UseAbility"},
{"Low power · 3D off","TrueAFK"},{"Yield to stronger toons","Yield"},{"Hand off chasers","Handoff"},
{"Keep Glisten company","Glisten"},{"Shop after teammate buys","Shop"},{"Vote on cards","CardVote"},{"Prefer Fresh Legs","PreferFreshLegs"}})do vvv(RTI,hY4[1],hY4[2])end
local p4o=pB5(Ecw,337,4,296,260,"Live feed","radio",T9F)
local function EvC(oQk,Wb3,PY7)
local HPx=NEF(p4o,30,bAm)
B3M(HPx,Wb3,8,7,16,PY7);fht(HPx,oQk,32,0,91,30,14,Nea)
return fht(HPx,"-",117,0,p4o.w-129,30,15,pLx,xr6,Enum.TextXAlignment.Right)
end
local oD0=EvC("Floor","layers",rr4)
local cUs=EvC("Machines","cpu",xAD)
local k1x=EvC("Stamina","battery-charging",T9F)
local oHc=EvC("Twisteds","ghost",Eeb)
local xNH=NEF(p4o,49,nil)
local eeC=fht(xNH,"Idle",3,0,p4o.w-7,22,16,T9F)
local Uaj=fht(xNH,"",3,23,p4o.w-7,22,13,Nea)

local function Acr(OPA,QEZ,duc,Us9,Rco,BQx)
return pB5(OPA,0,0,309,415,QEZ,duc,BQx),pB5(OPA,321,0,309,415,Us9,Rco,BQx)
end

;(function()
local mqB,Q5H=Acr(OXp.Trinkets,"Movement","gem","Triggered","zap",xAD)
mqB.toggleHeight,Q5H.toggleHeight=64,64
local ma9=FXT.trinkets
local function EoC(Szu,ilt,CIf,M6i)
local d3W=vvv(Szu,ilt,"Tr"..CIf,M6i)
local UeT=fht(d3W,"",147,6,79,23,13,T9F,xr6,Enum.TextXAlignment.Right)
cfs.fitLabel(UeT)
table.insert(hkw,function()
if efJ~="Trinkets"then return end
local VbS=ma9.native[CIf]and"Equipped"or(yV7["Tr"..CIf]and(ma9.active[CIf]and"Active"or"Waiting")or"")
if UeT.Text~=VbS then UeT.Text=VbS end
end)
end
EoC(mqB,"Pink Bow","PinkBow","Run +7.5%")
EoC(mqB,"Speedy Shoes","SpeedShoes","Walk and run +5%")
EoC(mqB,"Dog Plush","DogPlush","Walk +10%")
EoC(mqB,"Clown Horn","ClownHorn","Odd floors · both +10%")
EoC(mqB,"Ribbon Spool","RibbonSpool","Even floors · both +10%")
EoC(Q5H,"Vanity Mirror","VanityMirror","Panic · run +30%")
EoC(Q5H,"Alarm","Alarm","Panic starts · both +25% for 10s")
EoC(Q5H,"Pull Toy","PullToy","Floor starts · both +25% for 10s")
EoC(Q5H,"Bone","Bone","Pickup · both +25% for 4s · cap 40")
local JeB=NEF(Q5H,64,pfh)
fht(JeB,"Extra speed",12,5,250,22,15,Nea)
local Adj=fht(JeB,"",12,28,260,28,17,T9F,xr6)
cfs.fitLabel(Adj)
table.insert(hkw,function()
if efJ=="Trinkets"then
Adj.Text=("Walk +%.1f%%    Run +%.1f%%"):format((ma9.walk-1)*100,(ma9.run-1)*100)
end
end)
end)()
cfs.smallInputs=cfs.smallInputs or Iz3()
local ru1={}
local function uiP(HKJ,JIA)
local YuM=ru1[HKJ]
return math.clamp(YuM[1]+math.round((JIA-YuM[1])/YuM[3])*YuM[3],YuM[1],YuM[2])
end
local function hvt(FFH,Pf6)
local Iql=math.clamp((Pf6-FFH.bar.AbsolutePosition.X)/math.max(FFH.bar.AbsoluteSize.X,1),0,1)
if FFH.channel then NPr.channel(FFH.channel,Iql);return end
yV7[FFH.key]=uiP(FFH.key,FFH.low+Iql*(FFH.high-FFH.low));cfs.saveControls();vPV()
end
local function WrR(zDf,CrG,Fn7,vWv,paP,Xcb,yRE)
ru1[Fn7]={vWv,paP,Xcb}
local q6J=NEF(zDf,62,bAm)
cfs.register(zDf,q6J,CrG,Fn7,("Range · %d to %d%s"):format(vWv,paP,yRE),nil,yRE)
fht(q6J,CrG,10,1,zDf.w-99,28,15)
local gRk=fht(q6J,"",zDf.w-84,1,73,28,15,xAD,MsY,Enum.TextXAlignment.Right)
local eXj=zDf.w-34
local bet=V8A(q6J,16,41,eXj,5,pfh,3)
local Q1p=V8A(bet,0,0,1,5,xAD,3)
cfs.symbols[bet]=q6J
cfs.symbols[Q1p]=bet
local cNJ=V8A(bet,0,-4,13,13,pLx,7,2)
cfs.symbols[cNJ]=q6J


cfs.symbols[cNJ:FindFirstChildOfClass("UIStroke")]=cNJ
local RvG=V8A(q6J,7,29,zDf.w-15,32,nil,0,0,"TextButton")
cfs.smallInputs[RvG]=32
RvG.Name="Slider"..Fn7
RvG.Selectable=true
cfs.steps[RvG]=function(eqF)
yV7[Fn7]=uiP(Fn7,yV7[Fn7]+eqF*Xcb)
cfs.saveControls()
vPV()
end
RvG.InputBegan:Connect(function(JlL)
if cfs.gestureBusy()then return end
if JlL.UserInputType==Enum.UserInputType.MouseButton1 or JlL.UserInputType==Enum.UserInputType.Touch then
rod={key=Fn7,bar=bet,low=vWv,high=paP,input=JlL}


if JlL.UserInputType==Enum.UserInputType.Touch then
rod.start=Vector2.new(JlL.Position.X,JlL.Position.Y)
else hvt(rod,JlL.Position.X)end
end
end)
local q3f
table.insert(hkw,function()
if q3f==yV7[Fn7]then return end
q3f=yV7[Fn7]
local ncu=math.round(eXj*math.clamp((yV7[Fn7]-vWv)/(paP-vWv),0,1))
Q1p.Size=UDim2.fromOffset(ncu,5);cNJ.Position=UDim2.fromOffset(ncu-6,-4)
gRk.Text=tostring(yV7[Fn7])..yRE
end)
end
local VbK,SAE=Acr(OXp.Tuning,"Evasion","shield","Machines","cpu",Eeb)
WrR(VbK,"Flee range","FleeRange",15,70,1," st")
WrR(VbK,"Machine avoid range","GenAvoidRange",20,90,1," st")
WrR(VbK,"Stamina reserve","StaminaReserve",0,100,5,"")
WrR(VbK,"Think depth","ThinkDepth",1,4,1,"")
WrR(VbK,"Think time budget","ThinkBudgetMs",4,20,1," ms")
vvv(VbK,"Infinite Stamina","SprintBoost")
vvv(VbK,"Manual noclip","ManualNoclip")
vvv(VbK,"Auto Box (Bobette)","AutoBox")
do
local kTN=V8A(Goq,0,0,108,46,pOA,13,2,"TextButton")
kTN.Name="SprintBoost"
kTN.AnchorPoint=Vector2.new(1,0.5)
kTN.Position=UDim2.new(1,-12,0.42,0)
kTN.Visible=false
local Gu3=fht(kTN,"Infinite Stamina\nOFF",4,2,100,42,13,pLx,xr6,Enum.TextXAlignment.Center)
Gu3.TextScaled=true
r1M("UITextSizeConstraint",Gu3,{MinTextSize=10,MaxTextSize=13})
kTN.Activated:Connect(FXT.touch)
FXT.refreshTouch=function()
local CWJ=yV7.SprintBoost and rdO.input.TouchEnabled and not Znc
if kTN.Visible~=CWJ then kTN.Visible=CWJ end
if CWJ then
local Hlm=FXT.touchActive()
local Q4s="Infinite Stamina\n"..(Hlm and"ON"or"OFF")
if Gu3.Text~=Q4s then
Gu3.Text=Q4s
NPr.set(Gu3,"TextColor3",Hlm and pfh or pLx)
NPr.set(kTN,"BackgroundColor3",Hlm and T9F or pOA)
end
end
end
end
vvv(SAE,"Solo Auto","SoloAuto")
vvv(SAE,"Solo Auto noclip","Noclip")


local function NK6(ybc)
NPr.fixed=true
local PAN=NEF(ybc,36,pfh,"TextButton")
PAN.Name="MachineMove"
PAN.Active,PAN.Selectable,PAN.Interactable=false,false,false
local OHa=ybc.w-9
local yBj=V8A(PAN,4,6,OHa,24,wgB("FFD447"),2,1)
yBj.Name,yBj.Rotation="CautionTape",-1.8

local uve=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.37,1),
NumberSequenceKeypoint.new(0.39,0),NumberSequenceKeypoint.new(0.61,0),
NumberSequenceKeypoint.new(0.63,1),NumberSequenceKeypoint.new(1,1),
})
for she=0,2 do
local c3R=she*15
for GFp,tlt in ipairs({c3R,OHa-c3R-24})do
local bXY=V8A(yBj,tlt,0,24,24,pfh)
r1M("UIGradient",bXY,{Rotation=20,Transparency=uve})
end
end
local iQD=fht(yBj,"Move while extracting",58,0,OHa-116,24,15,pfh,xr6,Enum.TextXAlignment.Center)
iQD.TextScaled=true
r1M("UITextSizeConstraint",iQD,{MinTextSize=10,MaxTextSize=15})
NPr.fixed=false
end
WrR(SAE,"Gold hit rate","GoldRate",0,100,5,"%")
WrR(SAE,"Yield distance","YieldRange",4,30,1," st")
WrR(SAE,"Item detour","ItemDetour",0,120,5," st")

local Us0,scV=Acr(OXp.Assist,"Minigames","zap","Alerts","bell",xAD)
vvv(Us0,"Auto skill check","AutoSkillCheck");vvv(Us0,"Auto treadmill","AutoTreadmill")
vvv(Us0,"Auto Barnaby","AutoBarnaby");vvv(Us0,"Close Vee ads","CloseAds")
vvv(scV,"Twisted alerts","MonsterAlerts")
vvv(scV,"Lock In","LockIn")
do
local function s9h(Fdm,zXf)
local xzC=fht(NEF(Fdm,72),zXf,9,1,Fdm.w-19,70,14,Nea)
xzC.TextWrapped=true
end
s9h(Us0,"Assists work with the farm paused. Typing pauses input.")
s9h(scV,"Show warnings and introduce Twisteds on each floor.")
local tPx=NEF(scV,42,bAm,"TextButton")
B3M(tPx,"bell",10,10,21,xAD)
fht(tPx,"Notification settings  ›",40,0,230,42,15)
DHt(tPx,function()Omx("Interface");cfs.showAlerts(tPx)end)
end

local function e02(kGa,NES,aZn,efU,zVy)
local ejr=V8A(kGa,NES,aZn,efU,32,pfh,6,0,"TextBox")
cfs.smallInputs[ejr]=32
if ejr.Focused then
ejr.Focused:Connect(function()
cfs.endGesture()
cfs.cancelBinding()
end)
end
ejr.Selectable=true
ejr.ClearTextOnFocus=false;ejr.Font=MsY;NPr.set(ejr,"TextColor3",pLx);ejr.TextSize=15;ejr.Text=zVy
return ejr
end
local wmk,F3H=Acr(OXp.Visuals,"Overlays","eye","Colors","palette",nOe)
wmk.gap,wmk.toggleHeight=3,32
table.insert(hkw,function()rdO.setFullbright(yV7.Fullbright)end)
vvv(wmk,"Fullbright / No Fog","Fullbright")
for fL4,tjN in ipairs({{"Enable ESP","ESP"},{"Twisteds","EspMonsters"},{"Vision rings (est.)","EspVision"},
{"Machines","EspGens"},{"Items","EspItems"},{"Tape supplies","EspTapeSupplies"},
{"Christmas","EspChristmas"},{"Toons","EspToons"},{"Labels","EspLabels"}})do vvv(wmk,tjN[1],tjN[2])end
for m2t,Zqt in ipairs({{"Twisteds","ColMonster"},{"Chasing","ColChase"},{"Machines","ColGen"},{"Items","ColItem"},
{"Tape supplies","ColTapeSupplies"},{"Christmas","ColChristmas"},{"Toons","ColToon"}})do
local ZX2,Hng=Zqt[1],Zqt[2]
local wN0=NEF(F3H,44,bAm)
cfs.register(F3H,wN0,ZX2.." color",Hng,"Enter a six-digit hex color under Visuals.")
local DZF=V8A(wN0,10,12,20,20,nil,6,1);NPr.bindings[DZF]=nil;DZF.BackgroundTransparency=0;fht(wN0,ZX2,40,0,117,44,15)
local kVZ=e02(wN0,F3H.w-98,8,85,"")
cfs.revert[kVZ]=function()kVZ.Text="#"..yV7[Hng]:ToHex():upper()end
kVZ.FocusLost:Connect(function()
local LyF=kVZ.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if LyF then yV7[Hng]=wgB(LyF);cfs.saveControls()else sIO("Colors","Enter six hex digits, like #92E6B8.")end
kVZ.Text="#"..yV7[Hng]:ToHex():upper();vPV()
end)
local ZfU
table.insert(hkw,function()
if ZfU==yV7[Hng]or kVZ:IsFocused()then return end
ZfU=yV7[Hng]
DZF.BackgroundColor3=ZfU
kVZ.Text="#"..ZfU:ToHex():upper()
end)
end



local viI=V8A(Goq,0,0,0,0)
viI.Name="Bulletins"
viI.Visible=false
viI.ZIndex=15
viI.Size=UDim2.fromScale(1,1)
do
local m3n,JrN={},{}
local Ipn=false
local function tQD()
local tr9,bEy=Goq.AbsoluteSize,cfs.values
local dnQ=not Znc and cfs.manual and cfs.manual.alertCorner
local sJl=dnQ and BSJ or Goq
if viI.Parent~=sJl then viI.Parent=sJl end
local LUk=bEy.Position:find("left",1,true)~=nil
local Pz9=bEy.Position:find("Top",1,true)~=nil
local E3q=math.max(1,math.min(bEy.Width,tr9.X-24))
local k2u,P9o=12,tr9.Y-6


local lzw=cfs.alertGuard
if lzw then
local KiN=lzw.AbsolutePosition-Goq.AbsolutePosition
local kmz=lzw.AbsoluteSize
local xhQ=tr9.X-KiN.X-kmz.X
if(LUk and KiN.X or xhQ)<E3q+24 then
if math.max(KiN.X,xhQ)>=268 then
LUk=KiN.X>=xhQ
E3q=math.min(E3q,math.floor(math.max(KiN.X,xhQ))-24)
else
local Eta=tr9.Y-KiN.Y-kmz.Y
Pz9=KiN.Y>=Eta
P9o=math.max(46,math.floor(math.max(KiN.Y,Eta))-6)
end
end
end

if Pz9 and(LUk or tr9.X-E3q<74)and not Znc then k2u=66 end
if dnQ and#m3n>0 then
local AkC=0
for k46=1,#m3n do
local Ofg=JrN[k46]
if Ofg then AkC+=math.max(62,42+Ofg.body.AbsoluteSize.Y)+9 end
end
LUk,Pz9,k2u,P9o=dnQ(tr9,LUk,Pz9,E3q,math.max(62,AkC-9))
end
for K8u,E8g in ipairs(JrN)do
local x9U=m3n[K8u]
if not x9U then E8g.box.Visible=false;continue end
local Hdz=math.max(62,42+E8g.body.AbsoluteSize.Y)
local dmR=k2u+Hdz<=P9o or K8u==1
E8g.box.Visible=dmR
E8g.box.Size=UDim2.fromOffset(E3q,math.min(Hdz,math.max(1,P9o-k2u)))
E8g.box.Position=UDim2.new(LUk and 0 or 1,LUk and 12 or-E3q-12,Pz9 and 0 or 1,Pz9 and k2u or-k2u)
E8g.box.AnchorPoint=Vector2.new(0,Pz9 and 0 or 1)
k2u+=Hdz+9
end
end
cfs.layoutAlerts=tQD
local function brv()
local D2R=V8A(viI,0,0,320,64,pOA,10,1,"CanvasGroup")
D2R.Name="Bulletin"
D2R.Active=true
D2R.ClipsDescendants=true
local B9b=V8A(D2R,9,11,4,16,T9F,2)
local Yrc=fht(D2R,"",22,5,260,26,17,T9F,faq)
Yrc.Size=UDim2.new(1,-54,0,26)
local z39=fht(D2R,"",12,32,296,18,14,pLx)
z39.Size=UDim2.new(1,-24,0,18)
z39.AutomaticSize=Enum.AutomaticSize.Y
z39.TextWrapped=true
z39.TextTruncate=Enum.TextTruncate.None
z39:GetPropertyChangedSignal("AbsoluteSize"):Connect(tQD)
local u9r=V8A(D2R,0,0,32,32,nil,0,0,"TextButton")
u9r.Name="DismissBulletin"
u9r.Position=UDim2.new(1,-32,0,0)
fht(u9r,"×",0,0,32,32,20,Nea,xr6,Enum.TextXAlignment.Center)
local tIR={box=D2R,title=Yrc,body=z39,stripe=B9b}
DHt(u9r,function()if tIR.message then cfs.dismiss(tIR.message)end end)
return tIR
end
local function f7C()
while#JrN<#m3n do table.insert(JrN,brv())end
for Q9R,hwJ in ipairs(JrN)do
local Rx8=m3n[Q9R]
if Rx8 and Rx8~=hwJ.message then
hwJ.title.Text,hwJ.body.Text=Rx8.title,Rx8.body
NPr.set(hwJ.stripe,"BackgroundColor3",Rx8.category=="Threat"and Eeb or T9F)
if Q9R==1 then
hYI(hwJ.box,0,{GroupTransparency=0.8})
hYI(hwJ.box,0.14,{GroupTransparency=0})
else hYI(hwJ.box,0,{GroupTransparency=0})end
end
hwJ.message=Rx8
end
viI.Visible=#m3n>0 and not Ipn
tQD()
end
local function fFC(Ndc)
local OUm=table.remove(m3n,Ndc)
if OUm.job then pcall(task.cancel,OUm.job);OUm.job=nil end
end
function cfs.dismiss(p0L)
local qu2=table.find(m3n,p0L)
if qu2 then fFC(qu2);f7C()end
end
local function fCR(Ahj)
local GbA=cfs.values.Alerts

return not Ahj or GbA=="All"or(GbA=="Threats"and Ahj=="Threat")
end
function cfs.arrangeAlerts()
for FJw=#m3n,1,-1 do
if not fCR(m3n[FJw].category)then fFC(FJw)end
end
while#m3n>cfs.values.Stack do fFC(#m3n)end
f7C()
end
function cfs.stopAlerts()
while#m3n>0 do fFC(#m3n)end
end
function cfs.overAlert(Xzp,jgp)
if not viI.Visible then return false end
for UJy,fi6 in ipairs(JrN)do
local Pos,Iw0=fi6.box.AbsolutePosition,fi6.box.AbsoluteSize
if fi6.box.Visible and Xzp>=Pos.X and Xzp<=Pos.X+Iw0.X and jgp>=Pos.Y and jgp<=Pos.Y+Iw0.Y then return true end
end
return false
end
p94(Goq:GetPropertyChangedSignal("AbsoluteSize"):Connect(tQD))
local function dXm(v8d)
if Ipn then return end
v8d.job=task.delay(cfs.values.Duration,function()
v8d.job=nil
if FOP then cfs.dismiss(v8d)end
end)
end
function cfs.wheelAlerts(EIG)
if Ipn==EIG then return end
Ipn=EIG
for Vm6,g93 in ipairs(m3n)do
if g93.job then pcall(task.cancel,g93.job);g93.job=nil end
dXm(g93)
end
viI.Visible=not EIG and#m3n>0
if viI.Visible then tQD()end
end
sIO=function(vOo,f2o,yDO)
if not FOP or not fCR(yDO)then return end
if yDO=="Threat"then cfs.chime(false)end
local ozz={title=tostring(vOo),body=tostring(f2o),category=yDO}
for cHe=#m3n,1,-1 do
local Fi6=m3n[cHe]
if Fi6.title==ozz.title and Fi6.body==ozz.body then fFC(cHe)end
end
table.insert(m3n,1,ozz)
if#m3n>cfs.values.Stack then fFC(#m3n)end
dXm(ozz)
f7C()
end
end
local kri,a04=Acr(OXp.Twisteds,"On this floor","radar","Field guide","book-open",rr4)
local function CuO(cbA,WoN,dVf,bzY,HtY)
local BVL=NEF(cbA,36,bAm,"TextButton")
if cbA==a04 or cbA==kri then
fht(BVL,WoN,10,0,cbA.w-47,36,15)
fht(BVL,"›",cbA.w-32,0,25,36,18,bzY,xr6,Enum.TextXAlignment.Center)
else
B3M(BVL,dVf,9,9,18,bzY)
fht(BVL,WoN,37,0,cbA.w-47,36,15)
end
DHt(BVL,HtY)
return BVL
end

local V3v=e02(a04.body.Parent,13,51,a04.w-2,"")
V3v.PlaceholderText="Find a Twisted…"
NPr.set(V3v,"PlaceholderColor3",Nea)
V3v.TextXAlignment=Enum.TextXAlignment.Left
r1M("UIPadding",V3v,{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)})
a04.body.Position=UDim2.fromOffset(9,89)
a04.body.Size=UDim2.fromOffset(291,318)
local lZq={}
for Hy6 in pairs(p52)do table.insert(lZq,Hy6)end
table.sort(lZq)
local function zPv(qyD)
return(qyD:lower():gsub("^%s*twisted%s+",""):gsub("monster%s*$",""):gsub("%s+and%s+",""):gsub("[%s&]",""))
end
local s1p={}
for ItY,muZ in ipairs(lZq)do
local mMy=p52[muZ].label or muZ:gsub("Monster$","")
local p0e=CuO(a04,mMy,"book-open",rr4,function()sIO(mMy,p52[muZ].note)end)
local u32=zPv(muZ)
if muZ=="BlueBobette"then u32..=" experimentalbobette experimentaltwistedbobette hm-001-ex-01"end
table.insert(s1p,{name=zPv(mMy),alias=u32,button=p0e})
end
local LD5=fht(a04.body,"No matching Twisteds",10,0,a04.w-20,36,15,Nea)
LD5.Visible=false
V3v:GetPropertyChangedSignal("Text"):Connect(function()
local pgq=zPv(V3v.Text)
local gjQ=0
for Ddi,KmR in ipairs(s1p)do
local K92=pgq==""or KmR.name:find(pgq,1,true)~=nil or KmR.alias:find(pgq,1,true)~=nil
if KmR.visible~=K92 then KmR.button.Visible=K92;KmR.visible=K92 end
if K92 then
if KmR.y~=gjQ then
KmR.y=gjQ
KmR.button.Position=UDim2.fromOffset(1,gjQ+1)
end
gjQ+=42
end
end
LD5.Visible=gjQ==0
a04.body.CanvasPosition=Vector2.zero
a04.body.CanvasSize=UDim2.fromOffset(0,gjQ)
end)
local function YNb(qVC)
cfs.releaseFeedback(qVC.body)
qVC.body:ClearAllChildren();qVC.y=0;qVC.body.CanvasPosition=Vector2.zero
end
local S7K
local function PfA(xpj)
local YY0,RND,AhF={},{},{}
for QAq,Ot9 in ipairs(xpj.list)do
AhF[Ot9.p.name]=(AhF[Ot9.p.name]or 0)+1
if not RND[Ot9.p.name]then table.insert(YY0,Ot9.p.name)end
RND[Ot9.p.name]=Ot9.p.note or""
end
table.sort(YY0)
for xgT,k48 in ipairs(YY0)do
if AhF[k48]>1 then
local Tw8=k48.." ×"..AhF[k48]
YY0[xgT],RND[Tw8]=Tw8,RND[k48]
end
end
local JLB=table.concat(YY0,"|")..(xpj.loading and"?"or"")
if S7K==JLB then return end
S7K=JLB;YNb(kri)
if xpj.loading or#YY0==0 then
fht(NEF(kri,34,bAm),xpj.loading and"Waiting for rig data…"or"No Twisteds",10,0,260,34,15,Nea)
end
for ZnZ,hXe in ipairs(YY0)do CuO(kri,hXe,"ghost",rr4,function()sIO(hXe,RND[hXe])end)end
end

local lYt,I0i=Acr(OXp.Settings,"Controls","keyboard","Profiles","save",hbJ)
lYt.body:GetPropertyChangedSignal("CanvasPosition"):Connect(cfs.cancelBinding)
for Ncu,AfZ in ipairs({{"Farm key","autokey"},{"Menu key","menukey"}})do
local vAD,mup=AfZ[1],AfZ[2]
local IIy=NEF(lYt,38,bAm,"TextButton")
cfs.register(lYt,IIy,vAD,mup,"Choose a key in Settings. Escape cancels.")
fht(IIy,vAD,10,0,139,38,15)
local UGx=fht(IIy,"",143,0,lYt.w-154,38,15,hbJ,MsY,Enum.TextXAlignment.Right)
cfs.keyButtons[IIy]=true
DHt(IIy,function()
if rdO.profileOpen and rdO.profileOpen()then return end
dfJ=dfJ~=mup and mup or nil
vPV()
end)
table.insert(hkw,function()
local G1z=dfJ==mup and(kv9.TouchEnabled and not kv9.KeyboardEnabled and"Use keyboard"or"Press a key")or iC3[mup].Name
if UGx.Text~=G1z then UGx.Text=G1z end
end)
end
vvv(lYt,"Record diagnostics","RecordDiagnostics")

;(function()
local Weo=V8A(W8F,0,17,36,36,T9F,10,2,"TextButton")
Weo.Name="ThemeSettings"
cfs.hintNames[Weo]="Themes and colors"
B3M(Weo,"paint-roller",7,7,22,pfh)
NPr.shortcut=Weo
local ZD6=NEF(lYt,48,bAm,"TextButton")
B3M(ZD6,"palette",10,13,22,T9F)
fht(ZD6,"Themes",40,0,92,48,18,pLx,faq)
local iJV=fht(ZD6,"",114,0,137,48,15,T9F,xr6,Enum.TextXAlignment.Right)
iJV.TextScaled=true
cfs.fit[iJV]=r1M("UITextSizeConstraint",iJV,{MinTextSize=10,MaxTextSize=iJV.TextSize})
B3M(ZD6,"chevron-right",254,15,18,Nea)

local function EuR(K0E)
NPr.bindings[K0E]=nil
return K0E
end
local xXJ=V8A(n7V,0,73,0,0,om5,14,0,"CanvasGroup")
xXJ.Name="ThemeEditor"
xXJ.Size=UDim2.new(1,0,1,-73)
xXJ.ZIndex=12
xXJ.Active,xXJ.Visible=true,false
local FZp=V8A(xXJ,0,0,630,415)
FZp.Position=UDim2.new(.5,-315,.5,-208)
B3M(FZp,"palette",2,10,26,T9F)
local uPp=fht(FZp,"Settings  /  Themes",39,0,315,45,25,pLx,faq)
local y7g=r1M("ScrollingFrame",FZp,{
Name="PresetList",Position=UDim2.fromOffset(0,53),Size=UDim2.fromOffset(205,362),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Nea,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,#NPr.order*45+3)})
local KmM=V8A(y7g,194,12,4,20,T9F,2)
KmM.Name="ThemeCursor"
local i1I=EuR(V8A(FZp,349,2,42,41,pOA,11,1))
local u4j,JTu=B3M(i1I,NPr.symbol(),8,7,26,pfh)
local YI2=V8A(FZp,410,2,101,41,bAm,10,1,"TextButton")
local Q8y=fht(YI2,"Reset",0,0,101,41,17,pLx,xr6,Enum.TextXAlignment.Center)
local uDH=V8A(FZp,520,2,110,41,T9F,10,1,"TextButton")
local Ud8=fht(uDH,"Done",0,0,110,41,18,pfh,xr6,Enum.TextXAlignment.Center)
local G6q,dMe,aoj={},{},{}
local wfi=7
local pho,wjt=false,nil
local function Hlj()
if wjt then wjt=nil;Q8y.Text="Reset"end
end
function cfs.savePalette()
if not pho then return end

pho=false
NPr.save()
end
local Oun=V8A(FZp,212,55,418,359,pOA,13,2)
cfs.editor={presets=G6q,panel=FZp,layer=xXJ,picker=y7g,right=Oun,heading=uPp,emblem=i1I,
reset=YI2,done=uDH,fit=r1M("UIScale",FZp,{Scale=1})}
FZp.AnchorPoint=Vector2.new(0.5,0.5)
FZp.Position=UDim2.fromScale(0.5,0.5)
local sG5=EuR(V8A(Oun,14,12,40,40,T9F,9,2))
local phq=fht(Oun,"",65,9,202,45,21,pLx,faq)
local ky8=e02(Oun,271,12,133,"")
ky8.Size=UDim2.fromOffset(133,40)
cfs.smallInputs[ky8],cfs.smallInputs[YI2],cfs.smallInputs[uDH]=42,42,42
ky8.TextSize=18
local function BVo()
local isi=ky8.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if isi and isi:upper()~=NPr.colors()[wfi]then
Hlj()
NPr.edit(wfi,isi)
pho=true;cfs.queueSave()
elseif not isi then
sIO("Themes","Enter six hex digits, like #92E6B8.")
end
ky8.Text="#"..NPr.colors()[wfi]
end
cfs.revert[ky8]=function()ky8.Text="#"..NPr.colors()[wfi]end
ky8.FocusLost:Connect(BVo)
for YFr,Lwe in ipairs(NPr.order)do
local Bst=EuR(V8A(y7g,2,2+(YFr-1)*45,189,40,pOA,10,1,"TextButton"))
cfs.smallInputs[Bst]=42
local SLN=EuR(fht(Bst,Lwe,9,0,110,40,15,pLx))
local FBn={}
for QkW=1,3 do FBn[QkW]=EuR(V8A(Bst,118+(QkW-1)*22,10,19,20,pfh,5,1))end
G6q[YFr]={button=Bst,title=SLN,chips=FBn}
DHt(Bst,function()
tfN(xXJ)
Hlj()
NPr.choose(Lwe)
pho=true;cfs.queueSave()
end)
end
for XEO,lx8 in ipairs(NPr.roles)do
local vVj=EuR(V8A(Oun,14+(XEO-1)%6*66,64+math.floor((XEO-1)/6)*48,60,42,pfh,8,1,"TextButton"))
vVj.Name=lx8
cfs.hintNames[vVj]=lx8
local PLh=EuR(V8A(vVj,4,4,52,34,T9F,5))
local cvM=vVj.FindFirstChildOfClass and vVj:FindFirstChildOfClass("UIStroke")
if cvM then EuR(cvM)end
dMe[XEO]={tile=vVj,patch=PLh,edge=cvM}
DHt(vVj,function()
tfN(xXJ)
wfi=XEO
NPr.redraw()
end)
end
for yet,yQf in ipairs({"R","G","B"})do
local uTv=({Eeb,T9F,nOe})[yet]
local ZWk=211+(yet-1)*47
local zdd=fht(Oun,yQf,16,ZWk,28,43,18,uTv,MsY)
local WVV=V8A(Oun,54,ZWk+18,279,7,pfh,4)
local dpv=V8A(WVV,0,0,0,7,uTv,4)
local bIV=V8A(WVV,-9,-6,19,19,pLx,10,2)
local Ef1=EuR(bIV:FindFirstChildOfClass("UIStroke"))
local c02=fht(Oun,"",354,ZWk,46,43,18,pLx,MsY,Enum.TextXAlignment.Right)
aoj[yet]={value=c02,fill=EuR(dpv),knob=EuR(bIV),edge=Ef1,caption=zdd,bar=WVV,role=({8,7,10})[yet]}
local uFY=V8A(Oun,40,ZWk,309,43,nil,0,0,"TextButton")
uFY.Name="Channel"..yQf
uFY.Selectable=true
cfs.steps[uFY]=function(xZE)
local UKP=NPr.colors()[wfi]
local mus=tonumber(UKP:sub(yet*2-1,yet*2),16)
NPr.channel(yet,(mus+xZE)/255)
end
uFY.InputBegan:Connect(function(YMi)
if cfs.gestureBusy()then return end
if YMi.UserInputType~=Enum.UserInputType.MouseButton1 and YMi.UserInputType~=Enum.UserInputType.Touch then return end
tfN(xXJ)
rod={input=YMi,bar=WVV,channel=yet}
hvt(rod,YMi.Position.X)
end)
end
function NPr.channel(hRg,Jsv)
local QYH=NPr.colors()[wfi]
local Mm2=hRg*2-1
local pxk=QYH:sub(1,Mm2-1)..string.format("%02X",math.round(255*math.clamp(Jsv,0,1)))..QYH:sub(Mm2+2)
if pxk~=QYH then Hlj();NPr.edit(wfi,pxk);pho=true;cfs.queueSave()end
end
local Azp,i8V=wgB("000000"),wgB("FFFFFF")
local function kUI(gTA)
return gTA<=0.04045 and gTA/12.92 or((gTA+0.055)/1.055)^2.4
end
local function vvt(UEg)
return 0.2126*kUI(UEg.R)+0.7152*kUI(UEg.G)+0.0722*kUI(UEg.B)+0.05
end
local function VUs(NOX,R5r,EN4)
if not NPr.edited and not cfs.values.Contrast then return NOX end
local dK4,g1E=vvt(NOX),vvt(R5r)
if math.max(dK4,g1E)>=math.min(dK4,g1E)*(EN4 or 4.5)then return NOX end
return g1E>0.229 and Azp or i8V
end
local oJS,GRs,gYw,io1,PT0,V8y
function NPr.positionPreset(Pi7,T0e)
local HF9=cfs.inPortrait and math.floor((Pi7-1)/2)or Pi7-1
local CLs=HF9*45
local Qox=194+(cfs.inPortrait and(Pi7-1)%2*205 or 0)
NPr.glide(KmM,T0e,{Position=UDim2.fromOffset(Qox,12+CLs)})
local KxD,gAB=y7g.CanvasPosition.Y,y7g.Size.Y.Offset
if CLs<KxD or CLs+44>KxD+gAB then y7g.CanvasPosition=Vector2.new(0,math.max(0,CLs-math.floor(gAB/2)+22))end
end
function NPr.redraw(bOR)
local sMG=NPr.edited and"Custom"or NPr.name
if oJS~=sMG then iJV.Text=sMG end
local Puj=oJS~=sMG
local aSM=xXJ.Visible and(Puj or wfi~=GRs)and not rod and 0.24 or 0
if Puj then
JTu(NPr.symbol())
u4j.Rotation=-32
NPr.glide(u4j,aSM>0 and 0.34 or 0,{Rotation=0})
end
local sdK=NPr.values
local fYY=VUs(sdK[7],sdK[3],3)
local WH6,u1f=VUs(sdK[5],sdK[3]),VUs(sdK[1],fYY)
uPp.TextColor3=VUs(sdK[5],sdK[2])
Q8y.TextColor3=VUs(sdK[5],sdK[4])
uDH.BackgroundColor3=fYY
Ud8.TextColor3=u1f
KmM.BackgroundColor3=VUs(sdK[7],sdK[2],3)
phq.TextColor3=WH6
ky8.TextColor3=VUs(sdK[5],sdK[1])
local dOM=Puj or fYY~=gYw or sdK[3]~=io1 or WH6~=PT0 or u1f~=V8y
if dOM then
i1I.BackgroundColor3=fYY
if u4j.GetDescendants and(Puj or fYY~=gYw or u1f~=V8y)then
for jKN,Tp2 in ipairs(u4j:GetDescendants())do
local sgC=NPr.bindings[Tp2]
if sgC and cfs.symbols[Tp2]==i1I then NPr.refresh(Tp2,sgC)end
end
end
end
for iZn,AcD in ipairs(G6q)do
local rbi=NPr.order[iZn]
if dOM then
if Puj and rbi==sMG then
NPr.positionPreset(iZn,aSM)
end


AcD.button.BackgroundColor3=rbi==sMG and fYY or sdK[3]
AcD.title.TextColor3=rbi==sMG and u1f or WH6
end

if not oJS or rbi=="Custom"then
local TRv=NPr.presets[rbi]or NPr.custom or NPr.colors()
for jUU,hNl in ipairs({13,7,15})do
if not bOR or Puj or bOR==hNl then AcD.chips[jUU].BackgroundColor3=wgB(TRv[hNl])end
end
end
end


local pkQ=not bOR or Puj or wfi~=GRs or bOR==1 or bOR==3 or bOR==5
for z8r,bcw in ipairs(dMe)do
if not pkQ and z8r~=bOR then continue end
if pkQ and bcw.edge then
bcw.edge.Enabled=true
bcw.edge.Color=VUs(z8r==wfi and sdK[5]or sdK[1],sdK[3],3)
bcw.edge.Thickness=z8r==wfi and 2 or 1
bcw.edge.Transparency=z8r==wfi and 0 or 0.35
end
if pkQ then bcw.tile.BackgroundColor3=z8r==wfi and VUs(sdK[5],sdK[1],3)or sdK[1]end
if Puj or(not bOR and bcw.patch.BackgroundColor3~=NPr.values[z8r])or bOR==z8r then
NPr.glide(bcw.patch,aSM,{BackgroundColor3=NPr.values[z8r]})
end
end
local OJf=NPr.colors()[wfi]
if not ky8:IsFocused()then ky8.Text="#"..OJf end
NPr.glide(sG5,aSM,{BackgroundColor3=NPr.values[wfi]})
if wfi~=GRs then phq.Text=NPr.roles[wfi]end
for Yh7,ZFt in ipairs(aoj)do
local b9R=tonumber(OJf:sub(Yh7*2-1,Yh7*2),16)
local Uk3=math.round(b9R/255*279)
ZFt.value.Text=tostring(b9R)
ZFt.value.TextColor3=WH6
ZFt.caption.TextColor3=VUs(sdK[ZFt.role],sdK[3])
ZFt.bar.BackgroundColor3=sdK[1]
ZFt.fill.BackgroundColor3=VUs(sdK[ZFt.role],sdK[1],3)
ZFt.knob.BackgroundColor3=VUs(sdK[5],sdK[1],3)
ZFt.edge.Color=VUs(sdK[1],ZFt.knob.BackgroundColor3,3)
NPr.glide(ZFt.fill,aSM,{Size=UDim2.fromOffset(Uk3,7)})
NPr.glide(ZFt.knob,aSM,{Position=UDim2.fromOffset(Uk3-9,-6)})
end
if(Puj or not bOR)and NPr.motion then NPr.motion()end
oJS,GRs=sMG,wfi
gYw,io1,PT0,V8y=fYY,sdK[3],WH6,u1f
end
local btq
NPr.editorOpen=false
function NPr.close(Fvn)
if not NPr.editorOpen then return end
NPr.editorOpen=false
Hlj()
tfN(xXJ)
rod=nil
xXJ.Interactable=false
NPr.glide(xXJ,cfs.fullEditor and 0 or 0.18,{GroupTransparency=1,Position=UDim2.fromOffset(0,89)},function()
if not NPr.editorOpen then xXJ.Visible=false end
end)
Lra.Visible=true
if NPr.motion then NPr.motion()end
M6s.Visible=not lk4
if cfs.redraw then cfs.redraw()end
cfs.refocus(xXJ,btq or Weo)
btq=nil
if Fvn~=true then cfs.savePalette()end
end
local function RaU()
if NPr.editorOpen then NPr.close();return end
NPr.editorOpen=true
cfs.cancelDialogs()
tfN(n7V)
rod,dfJ=nil,nil
Lra.Visible,M6s.Visible=false,false
if not xXJ.Visible then
xXJ.GroupTransparency=1
xXJ.Position=UDim2.fromOffset(0,94)
end
xXJ.Visible,xXJ.Interactable=true,true
btq=cfs.refocus(n7V,uDH)
if cfs.redraw then cfs.redraw()end
NPr.glide(xXJ,cfs.fullEditor and 0 or 0.26,{GroupTransparency=0,Position=UDim2.fromOffset(0,73)})
NPr.redraw()
end
DHt(Weo,RaU)
DHt(ZD6,RaU)
NPr.open=RaU
DHt(uDH,NPr.close)
DHt(YI2,function()
tfN(xXJ)
if wjt then
NPr.custom,NPr.base=wjt.custom,wjt.base or wjt.name
Hlj()
NPr.choose("Custom")
pho=true;cfs.queueSave()
return
end
if not NPr.edited then
sIO("Themes","This preset is unchanged. Select Custom to reset your edits.")
return
end
wjt=NPr.snapshot()
Q8y.Text="Undo"
NPr.custom,NPr.base=nil,nil
NPr.choose(NPr.name)
pho=true;cfs.queueSave()
end)
NPr.redraw()
end)()
p94(kv9.InputChanged:Connect(function(Hg0)
local HFj=Hg0.UserInputType==Enum.UserInputType.MouseMovement
if Hg0.UserInputState==Enum.UserInputState.Cancel then
if Hg0==iaL or(rod and rod.input==Hg0)or(cfs.resize and cfs.resize.input==Hg0)then cfs.endGesture()end
return
end
local URT=cfs.resize
if URT and(Hg0==URT.input or(HFj and URT.input.UserInputType==Enum.UserInputType.MouseButton1))then
local nzK=((Hg0.Position.X-URT.x)*bkz+(Hg0.Position.Y-URT.y)*Hlw)/(bkz*bkz+Hlw*Hlw)
cfs.values.Scale=math.clamp(math.round(100*(URT.start+2*nzK)),75,160)
if cfs.updateControls then cfs.updateControls()end
M5k()
elseif rod and(Hg0==rod.input or(HFj and rod.input.UserInputType==Enum.UserInputType.MouseButton1))then
if rod.start then
local bTZ,zt1=math.abs(Hg0.Position.X-rod.start.X),math.abs(Hg0.Position.Y-rod.start.Y)
if math.max(bTZ,zt1)<6 then return end
if zt1>bTZ then rod=nil;return end
rod.start=nil
end
if not rod.channel and not cfs.onScreen(rod.bar)then rod=nil;return end
hvt(rod,Hg0.Position.X)
elseif iaL and(Hg0==iaL or(HFj and iaL.UserInputType==Enum.UserInputType.MouseButton1))then
B11=fJe+Vector2.new(Hg0.Position.X,Hg0.Position.Y)-iCV;M5k()
end
end))
p94(kv9.InputEnded:Connect(function(Uu4)
local UWJ=iaL or(cfs.resize and cfs.resize.input)
if UWJ and(Uu4==UWJ or(Uu4.UserInputType==Enum.UserInputType.MouseButton1 and UWJ.UserInputType==Uu4.UserInputType))then cfs.endGesture()end
if rod and(Uu4==rod.input or(Uu4.UserInputType==Enum.UserInputType.MouseButton1 and rod.input.UserInputType==Uu4.UserInputType))then
local x5g=rod
rod=nil
if x5g.start and Uu4.UserInputState~=Enum.UserInputState.Cancel and cfs.onScreen(x5g.bar)
and math.abs(Uu4.Position.Y-x5g.start.Y)<6 then hvt(x5g,Uu4.Position.X)end
end
end))
p94(kv9.WindowFocusReleased:Connect(function()
cfs.cancelDialogs()
cfs.blurred=true
cfs.endGesture()
rod,dfJ=nil,nil
if Znc then vPV()end
end))
p94(kv9.WindowFocused:Connect(function()cfs.blurred=false end))
function rdO.validKey(lyR)
if not rdO.keyboardKey(lyR)then return false end
for ENM,SF2 in pairs(pCN)do if SF2==lyR then return false end end
return true
end
function rdO.keyboardKey(lOZ)
if typeof(lOZ)~="EnumItem"or lOZ.EnumType~=Enum.KeyCode then return false end
local ug0=lOZ.Name
if lOZ==Enum.KeyCode.Unknown or lOZ==Enum.KeyCode.Escape or ug0:match("^Button")
or ug0:match("^DPad")or ug0:match("^Thumbstick")or ug0:match("^World")
or lOZ==Enum.KeyCode.W or lOZ==Enum.KeyCode.A or lOZ==Enum.KeyCode.S or lOZ==Enum.KeyCode.D
or ug0=="Left"or ug0=="Right"or ug0=="Up"or ug0=="Down"
or lOZ==Enum.KeyCode.Return or lOZ==Enum.KeyCode.Backspace or lOZ==Enum.KeyCode.Tab then return false end
return true
end


do
local function Veq(nLh,C2Z)
if rdO.validKey(nLh)and nLh~=C2Z then return nLh end
for Mkt in("J L U I O N B M H G Y T V X Z"):gmatch("%u")do
local x2C=Enum.KeyCode[Mkt]
if x2C~=C2Z and rdO.validKey(x2C)then return x2C end
end
return nil
end
local NxR=Veq(Enum.KeyCode.P,Enum.KeyCode.K)
cfs.defaultKeys={autokey=NxR,menukey=Veq(Enum.KeyCode.K,NxR)}
iC3.autokey,iC3.menukey=cfs.defaultKeys.autokey,cfs.defaultKeys.menukey
end
p94(kv9.InputBegan:Connect(function(JS8,RvC)
if cfs.blurred or JS8.UserInputType~=Enum.UserInputType.Keyboard then return end
if cfs.manual and cfs.manual.key(JS8,RvC,dfJ)then return end
if cfs.closeCommunity and JS8.KeyCode==Enum.KeyCode.Escape then cfs.closeCommunity();return end
if not Goq.Visible or not Goq.Interactable then return end
local Wbf=JS8.KeyCode
local LLv=kv9:GetFocusedTextBox()
if LLv then
cfs.cancelBinding()
if Wbf==Enum.KeyCode.Escape and LLv:IsDescendantOf(n7V)then
if rdO.profileOpen()then rdO.cancelProfile()else
if cfs.revert[LLv]then cfs.revert[LLv]()end
LLv:ReleaseFocus(false)
end
end
return
end
if dfJ then
if RvC and Wbf~=Enum.KeyCode.Escape then dfJ=nil;vPV();return end
if Wbf~=Enum.KeyCode.Escape and Wbf~=Enum.KeyCode.Unknown then
local Uxm=dfJ=="menukey"and"autokey"or"menukey"
if cfs.manual and cfs.manual.bound(Wbf)then sIO("Controls","That key has a manual shortcut.")
elseif iC3[Uxm]==Wbf then sIO("Controls","That key is already assigned.")
elseif not rdO.validKey(Wbf)then sIO("Controls","Choose a key outside movement and game controls.")
else iC3[dfJ]=Wbf;cfs.saveControls()end
end
dfJ=nil;vPV()
elseif Wbf==Enum.KeyCode.Escape and(cfs.cancelSearch()or rdO.cancelProfile())then return
elseif not RvC then
if Znc and(Wbf==Enum.KeyCode.Left or Wbf==Enum.KeyCode.Right)then
local DFT=jxd.SelectedObject
local ry2=cfs.steps[DFT]
if ry2 then
if cfs.onScreen(DFT)then ry2(Wbf==Enum.KeyCode.Left and-1 or 1);return end
end
end
if Wbf==Enum.KeyCode.Escape and NPr.editorOpen then NPr.close()
elseif Wbf==iC3.menukey then vHw()elseif Wbf==iC3.autokey and not NPr.editorOpen and not(rdO.profileOpen and rdO.profileOpen())and not cfs.confirming then irf(not yV7.Autoplay);vPV()end
end
end))


;(function()
local ojU,n97=Acr(OXp.Interface,"Appearance","palette","Motion & alerts","bell",T9F)
local u4w=Enum.TextXAlignment.Center
local function oTy(U1j,vyb)
local ie2=NEF(U1j,36,nil,"TextButton")
local Een=fht(ie2,"−",U1j.w-38,0,36,35,19,T9F,xr6,u4w)
fht(ie2,vyb,5,0,U1j.w-44,35,15,T9F)
local hV4={head=ie2,items={},list=U1j,title=vyb}
table.insert(cfs.sections,hV4)
U1j.section=hV4
DHt(ie2,function()
hV4.closed=not hV4.closed
cfs.reflow()
end)
hV4.arrow=Een
end
local rzM={["Bottom right"]="Lower R",["Bottom left"]="Lower L",["Top right"]="Upper R",["Top left"]="Upper L"}
function cfs.displayPreference(Pce)
local NIf=cfs.values[Pce]
if Pce=="Sidebar"and cfs.small and NIf=="Labels"then return"Auto"end
if Pce=="Position"and cfs.small then return rzM[NIf]or NIf end
return NIf
end
local function VBj(M95,SWc,jvo,j1E,otu,xJT)
local qIA=M95.section
local Mce=NEF(M95,42,bAm,"Frame")
Mce.Name="Preference"..jvo
local jG1=fht(Mce,SWc,10,0,108,42,15,pLx)
local yXu=fht(Mce,"",161,0,83,42,14,T9F,xr6,u4w)
for ETW,AWU in ipairs({jG1,yXu})do
AWU.TextScaled=true
cfs.fit[AWU]=r1M("UITextSizeConstraint",AWU,{MinTextSize=11,MaxTextSize=AWU.TextSize})
end
local function fi9(Pyy)
local PNk=cfs.values[jvo]
local nSQ=cfs.options[jvo]
local u73=cfs.limits[jvo]
local oWL
if u73 then oWL=math.clamp(PNk+Pyy*j1E,u73[1],u73[2])
elseif nSQ then oWL=nSQ[(table.find(nSQ,PNk)-1+Pyy)%#nSQ+1]
else oWL=not PNk end
if oWL==PNk then return end
cfs.values[jvo]=oWL
cfs.apply(jvo)
cfs.save()
end
local xS0={}
for JDv,akf in ipairs({-1,1})do
local Y1x=V8A(Mce,JDv==1 and 123 or 246,3,36,36,pfh,7,0,"TextButton")
Y1x.Name=(JDv==1 and"Previous"or"Next")..jvo
local xPv=cfs.limits[jvo]and(JDv==1 and"−"or"+")or(JDv==1 and"‹"or"›")
local aTQ=fht(Y1x,xPv,0,-1,36,36,19,pLx,xr6,u4w)
xS0[JDv]={button=Y1x,sign=aTQ,glyph=xPv}
DHt(Y1x,function()fi9(akf)end)
end
local U6y=V8A(Mce,0,0,122,42,nil,0,0,"TextButton")
U6y.Name="Adjust"..jvo
DHt(U6y,function()fi9(1)end)
cfs.controls[jvo]=function()
local jjX=cfs.displayPreference(jvo)
yXu.Text=type(jjX)=="boolean"and(jjX and"On"or"Off")or tostring(jjX)..(otu or"")
local cPc=cfs.limits[jvo]
for qes,lz6 in ipairs(xS0)do
local u8w=not cPc or jjX~=cPc[qes]
if not u8w then
local bew=xS0[3-qes].button
bew.Selectable=true
bew.Interactable=true
cfs.refocus(lz6.button,bew)
end
lz6.button.Interactable=u8w
lz6.button.Selectable=u8w
lz6.sign.Text=u8w and lz6.glyph or"·"
end
end
table.insert(qIA.items,Mce)
cfs.register(M95,Mce,SWc,jvo,xJT,qIA,otu)
end
local function ExG(KBl,tti,KPa,Y4J)
local G5g=CuO(KBl,tti,KPa,T9F,Y4J)
table.insert(KBl.section.items,G5g)
end
oTy(ojU,"Window")
VBj(ojU,"Scale","Scale",5,"%","Fit to the viewport, up to the selected scale. Drag the lower right corner on desktop.")
VBj(ojU,"Density","Density",nil,nil,"Change spacing between controls in settings lists.")
VBj(ojU,"Sidebar","Sidebar",nil,nil,"Choose labels on wide screens or icons everywhere. Small screens use icons.")
function cfs.resetWindow()
for LZ6,oZo in ipairs({"Scale","Density","Sidebar","X","Y"})do cfs.values[oZo]=cfs.defaults[oZo]end
end
ExG(ojU,"Reset window layout","layers",function()
cfs.resetWindow()
cfs.apply()
cfs.save()
sIO("Interface","Window centered at the default scale.")
end)
oTy(ojU,"Reading")
ExG(ojU,"Reset screen warnings","bell",function()
if cfs.manual then cfs.manual.resetWarnings()end
end)
VBj(ojU,"Body font","Typeface",nil,nil,"Choose the typeface for controls and body copy.")
VBj(ojU,"Text size","Text",5,"%","Adjust reading text. Short labels fit the available space.")
VBj(ojU,"Auto contrast","Contrast",nil,nil,"Protect text against low-contrast colors without rewriting saved swatches.")
oTy(ojU,"Surfaces")
ExG(ojU,"Themes & colors","palette",NPr.open)
VBj(ojU,"Corners","Rounding",nil,nil,"Change corners on panels and buttons.")
VBj(ojU,"Borders","Outline",nil,nil,"Adjust panel keylines without changing icon strokes.")
VBj(ojU,"Shadow","Shadow",5,"%","Set the opacity of the window shadow.")
VBj(ojU,"Transparency","Transparency",5,"%","See through the window backing. Reading surfaces stay solid.")
VBj(ojU,"Scene blur","Blur",4," px","Soften the 3D background only while the menu is open. Low power pauses blur.")
oTy(n97,"Movement")
VBj(n97,"Animation","Motion",nil,nil,"Reduced keeps short fades. Off stops transitions. System reduced motion takes priority.")
VBj(n97,"Speed","Speed",25,"%","Set transition speed. Higher values make transitions shorter.")
oTy(n97,"Notifications")
VBj(n97,"Show","Alerts",nil,nil,"Quiet hides automatic messages. Requests and errors still receive feedback.")
VBj(n97,"Position","Position",nil,nil,"Choose a corner for messages.")
VBj(n97,"Duration","Duration",1," s","Set how long new messages stay visible.")
VBj(n97,"Width","Width",20," px","Limit message width. Narrow screens always fit.")
VBj(n97,"Stack","Stack",1,nil,"Limit concurrent notifications. Newer messages appear first.")
VBj(n97,"Alert sound","Chime",10,"%","Volume for Twisted warnings. Use Preview to listen. Zero is silent.")
ExG(n97,"Preview notifications","bell",function()
cfs.chime(true)
sIO("Preview","Your messages appear in this corner.")
if cfs.values.Stack>1 then sIO("Second message","Use × to dismiss a message early.")end
end)
oTy(n97,"On screen")
VBj(n97,"Hover tips","Hints",nil,nil,"Show Twisted details, compact channel names and color hints.")
VBj(n97,"Trivia","Trivia",nil,nil,"Show Gardenview trivia while farming.")
VBj(n97,"Route panel","Route",nil,nil,"Show the route on the Farm page when space allows and when minimized.")

function cfs.showAlerts(psi)
for sgp,RRz in ipairs(cfs.sections)do
if RRz.title=="Notifications"then
RRz.closed=false
cfs.reflow()
n97.body.CanvasPosition=Vector2.new(0,math.max(0,RRz.head.Position.Y.Offset-1))
cfs.refocus(psi,RRz.head)
break
end
end
end
function cfs.updateControls()
for I7T,J9x in pairs(cfs.controls)do J9x()end
end
function cfs.reflow()
local yvD=({Compact=2,Comfortable=10})[cfs.values.Density]or 6
for kz8,Txc in ipairs({ojU,n97})do
local FMC=0
for UsH,nwa in ipairs(cfs.sections)do
if nwa.list~=Txc then continue end
nwa.head.Position=UDim2.fromOffset(1,FMC+1)
nwa.arrow.Text=nwa.closed and"+"or"−"
FMC+=36
for X35,jcC in ipairs(nwa.items)do
jcC.Visible=not nwa.closed
if nwa.closed then continue end
jcC.Position=UDim2.fromOffset(1,FMC+1)
FMC+=jcC.Size.Y.Offset+yvD
end
end
Txc.body.CanvasSize=UDim2.fromOffset(0,FMC+4)
end
for vCm,K84 in pairs(cfs.panels)do
if not K84.dense then continue end
local qFG=0
for bzu,vVy in ipairs(K84.slots)do
vVy.Position=UDim2.fromOffset(1,qFG+1)
qFG+=vVy.Size.Y.Offset+math.min(yvD,K84.gap or yvD)
if yvD>6 and K84.gap then qFG+=yvD-6 end
end
K84.body.CanvasSize=UDim2.fromOffset(0,qFG+3)
end
end
function cfs.apply(et6)
if not et6 or et6=="Typeface"or et6=="Text"then
for Jje,xUB in pairs(cfs.text)do if Jje.Parent then cfs.type(Jje,xUB)end end
end
if not et6 or et6=="Rounding"or et6=="Outline"then
for od1,lXA in pairs(cfs.corners)do if od1.Parent then cfs.stylePart(od1,lXA,"UICorner")end end
for ruN,NN7 in pairs(cfs.borders)do if ruN.Parent then cfs.stylePart(ruN,NN7,"UIStroke")end end
end
if not et6 or et6=="Motion"or et6=="Speed"then
rdO.stopThemeMotion()
if cfs.reduced()then cfs.stopMotion(true)end
NPr.motion()
end
cfs.refreshEffects(et6)
if not et6 or et6=="Contrast"then NPr.apply()end
if not et6 or et6=="Density"then cfs.reflow()end
if not et6 or et6=="Route"then kWQ()end
n7V.BackgroundTransparency=cfs.values.Transparency/100
cfs.updateControls()
cfs.arrangeAlerts()
if cfs.redraw then cfs.redraw()end
if cfs.find and efJ=="Find"then cfs.find()end
end
end)()


;(function()
local NIt,amG=Acr(OXp.Find,"Find a setting","search","Details","book-open",nOe)
local TA8=NEF(NIt,42)
local ONW=e02(TA8,0,2,198,"")
ONW.Name="SettingsSearch"
ONW.Size=UDim2.fromOffset(198,38)
ONW.PlaceholderText="Search settings…"
NPr.set(ONW,"PlaceholderColor3",Nea)
local kWj=V8A(TA8,204,2,77,38,bAm,7,0,"TextButton")
local kRz=fht(kWj,"Pinned",0,0,77,38,14,T9F,xr6,Enum.TextXAlignment.Center)
local GRq=V8A(kWj,27,32,23,2,pfh,1)
cfs.symbols[GRq]=kWj
local URo,Cul={},{}
local ZmT,sxa,THg,oTm=nil,false,false,1
local l7a=6
local function BTn(vNC,l1V,D7x,ax2,iaX,aLu,q61)
local RSf=fht(vNC,l1V,9,D7x,amG.w-20,ax2,iaX,aLu,q61 or xr6)
RSf.TextWrapped=true
return RSf
end
local XE2=NEF(amG,138,bAm)
local VE3=BTn(XE2,"",5,30,18,pLx,faq)
local MF8=BTn(XE2,"",36,26,14,T9F)
local Y4x=BTn(XE2,"",62,71,14,Nea)
Y4x.TextScaled=true
r1M("UITextSizeConstraint",Y4x,{MinTextSize=11,MaxTextSize=15})
local function xRT(Xho)
if Xho.pref then cfs.values[Xho.key]=cfs.defaults[Xho.key]
elseif Xho.key=="menukey"or Xho.key=="autokey"then
local kud=cfs.defaultKeys[Xho.key]
if iC3[Xho.key=="menukey"and"autokey"or"menukey"]==kud then
sIO("Controls","That key is already assigned. Reset both keys in Profiles.")
return false
end
iC3[Xho.key]=kud
else
yV7[Xho.key]=rdO.defaults[Xho.key]
if Xho.key=="SprintBoost"then rdO.resetBoost();FXT.syncStamina()end
end
return true
end
local function tHx(NPT)
if not ZmT then return end
if NPT and not THg then
THg=true
cfs.find()
return
end
if NPT and ZmT.section=="Window"then cfs.resetWindow()
elseif NPT then
for u38,eBs in ipairs(cfs.index)do
if eBs.section==ZmT.section and eBs.page==ZmT.page then
if eBs.key=="menukey"or eBs.key=="autokey"then iC3.menukey,iC3.autokey=cfs.defaultKeys.menukey,cfs.defaultKeys.autokey
else xRT(eBs)end
end
end
elseif not xRT(ZmT)then return end
THg=false
if ZmT.pref then cfs.apply();cfs.save()end
cfs.saveControls()
vPV()
sIO("Reset",NPT and ZmT.section.." restored."or ZmT.title.." restored.")
cfs.find()
end
local S5B=V8A(amG.body,1,4,4,22,T9F,2)
S5B.Name="SearchDestination"
S5B.Visible=false
cfs.destination=S5B
local BMp=CuO(amG,"Show in menu","chevron-right",T9F,function()
if not ZmT then return end
local iqc=ZmT
if iqc.pref then iqc.pref.closed=false;cfs.reflow()end
Omx(iqc.page)
iqc.list.body.CanvasPosition=Vector2.new(0,math.max(0,iqc.row.Position.Y.Offset-5))
S5B.Parent=iqc.row
S5B.Position=UDim2.fromOffset(1,math.floor((iqc.row.Size.Y.Offset-22)/2))
cfs.symbols[S5B]=iqc.row
NPr.set(S5B,"BackgroundColor3",T9F)
S5B.Visible=true
if jxd.SelectedObject and jxd.SelectedObject:IsDescendantOf(n7V)then
local R93=iqc.row:IsA("GuiButton")and iqc.row or nil
if not R93 then
for oYv,k5c in ipairs(iqc.row:GetChildren())do
if(k5c:IsA("GuiButton")or k5c:IsA("TextBox"))and k5c.Visible
and k5c.Interactable and k5c.Selectable~=false then
R93=k5c
break
end
end
end
jxd.SelectedObject=R93
end
end)
local ZA0=CuO(amG,"Pin setting","sparkle",xAD,function()
if not ZmT then return end
cfs.favorites[ZmT.key]=not cfs.favorites[ZmT.key]or nil
cfs.save()
THg=false
cfs.find()
end)
local MSC=CuO(amG,"Restore setting","sliders-horizontal",nOe,function()
if THg then tHx(true)else tHx(false)end
end)
local nJF=CuO(amG,"Reset section","layers",Eeb,function()

if THg then THg=false;cfs.find()else tHx(true)end
end)
local function LCB()
BMp.Visible,ZA0.Visible=ZmT~=nil and not THg,ZmT~=nil and not THg
local ZKK=THg and amG.body.Size.Y.Offset<amG.y
if THg then


local Itk=math.max(0,amG.y-amG.body.Size.Y.Offset)
if amG.body.CanvasPosition.Y~=Itk then amG.body.CanvasPosition=Vector2.new(0,Itk)end
end
VE3.Visible,MF8.Visible=not ZKK,not ZKK
XE2.Position=UDim2.fromOffset(1,ZKK and 191 or 1)
XE2.Size=UDim2.fromOffset(amG.w-1,ZKK and 32 or 138)
Y4x.Position=UDim2.fromOffset(9,ZKK and 0 or 62)
Y4x.Size=UDim2.fromOffset(amG.w-20,ZKK and 32 or 71)
end
cfs.placeConfirmation=LCB
for j2F=1,l7a do
local czU=NEF(NIt,36,bAm,"TextButton")
local VMa=fht(czU,"",9,0,243,36,15,pLx)
cfs.fitLabel(VMa)
local Fjx=fht(czU,"›",253,0,24,36,18,Nea,xr6,Enum.TextXAlignment.Center)
local aGD=V8A(czU,2,8,3,20,pfh,1)
cfs.symbols[aGD]=czU
Cul[j2F]={button=czU,title=VMa,mark=Fjx,indicator=aGD}
DHt(czU,function()
ZmT=URo[oTm+j2F-1]
amG.body.CanvasPosition=Vector2.zero
THg=false
cfs.find()
end)
end
local BJW=NEF(NIt,40)
local EBN=fht(BJW,"",50,0,181,40,14,Nea,MsY,Enum.TextXAlignment.Center)
local HQW={}
for Oih,Vtf in ipairs({-1,1})do
local Mii=V8A(BJW,Oih==1 and 0 or 237,0,44,40,bAm,7,0,"TextButton")
fht(Mii,Oih==1 and"‹"or"›",0,0,44,40,20,pLx,xr6,Enum.TextXAlignment.Center)
HQW[Oih]=Mii
DHt(Mii,function()
amG.body.CanvasPosition=Vector2.zero
oTm+=Vtf*l7a
NIt.body.CanvasPosition=Vector2.zero
ZmT,THg=nil,false
cfs.find()
if jxd.SelectedObject==Mii then jxd.SelectedObject=Cul[1].button end
end)
end
function cfs.find()
cfs.confirming=THg
if THg then
cfs.alertGuard=amG.body
cfs.layoutAlerts()
elseif cfs.alertGuard==amG.body then
cfs.alertGuard=nil
cfs.layoutAlerts()
end
local d70=ONW.Text:lower():match("^%s*(.-)%s*$")
local IFy=d70:gsub("%s+","")
table.clear(URo)
for BNg,tE7 in ipairs(cfs.index)do
if(not sxa or cfs.favorites[tE7.key])and(tE7.match:find(d70,1,true)or tE7.compact:find(IFy,1,true))then table.insert(URo,tE7)end
end
if oTm>#URo or oTm<1 then oTm=1 end
if not ZmT or not table.find(URo,ZmT)then ZmT=URo[oTm]end
NPr.set(kWj,"BackgroundColor3",sxa and T9F or bAm)
NPr.set(kRz,"TextColor3",sxa and pfh or T9F)
GRq.Visible=sxa
if sxa then NPr.set(GRq,"BackgroundColor3",pfh)end
local ksJ=49
for PxA,hrz in ipairs(Cul)do
local YL3=URo[oTm+PxA-1]
hrz.button.Visible=YL3~=nil
if not YL3 then continue end
hrz.title.Text=YL3.title
hrz.mark.Text=cfs.favorites[YL3.key]and"★"or"›"
NPr.set(hrz.button,"BackgroundColor3",YL3==ZmT and T9F or bAm)
hrz.indicator.Visible=YL3==ZmT
if YL3==ZmT then NPr.set(hrz.indicator,"BackgroundColor3",pfh)end
NPr.set(hrz.title,"TextColor3",YL3==ZmT and pfh or pLx)
NPr.set(hrz.mark,"TextColor3",YL3==ZmT and pfh or xAD)
ksJ+=42
end
BJW.Position=UDim2.fromOffset(1,ksJ)
NIt.body.CanvasSize=UDim2.fromOffset(0,ksJ+43)
EBN.Text=#URo>0 and("%d-%d / %d"):format(oTm,math.min(oTm+l7a-1,#URo),#URo)or"No results"
HQW[1].Visible=oTm>1
HQW[2].Visible=oTm+l7a<=#URo
MSC.Visible,nJF.Visible=ZmT~=nil,ZmT~=nil
LCB()
if not ZmT then
cfs.refocus(amG.body,kWj)
amG.body.CanvasSize=UDim2.fromOffset(0,145)
VE3.Text=sxa and"No pinned matches"or"No matches"
MF8.Text=""
Y4x.Text=sxa and"Select Pinned again to browse every setting."
or(d70:find("theme",1,true)or d70:find("accent",1,true))and"Open the palette in the title bar to edit themes and colors."
or d70:find("profile",1,true)and"Open Settings → Profiles to save, load or manage your settings."
or d70:find("favor",1,true)and"Clear the search, choose a setting, then select Pin setting. Use Pinned to see favorites."
or d70:find("autoplay",1,true)and"Open Farm to start or pause the farm."
or"Try a shorter word or a channel name."
return
end
amG.body.CanvasSize=UDim2.fromOffset(0,amG.y)
VE3.Text=ZmT.title
MF8.Text=ZmT.page.."  /  "..ZmT.section
local Ejw=ZmT.pref and cfs.displayPreference(ZmT.key)
if not ZmT.pref then Ejw=yV7[ZmT.key]end
if iC3[ZmT.key]then Ejw=iC3[ZmT.key].Name end
if typeof(Ejw)=="Color3"then Ejw="#"..Ejw:ToHex()end
if ZmT.suffix and type(Ejw)=="number"then Ejw=tostring(Ejw)..ZmT.suffix end
MSC:FindFirstChildOfClass("TextLabel").Text=THg and"Confirm section reset"or"Restore setting"
Y4x.Text=THg and"Reset all settings in "..ZmT.section.."?"or
("Current · "..(type(Ejw)=="boolean"and(Ejw and"On"or"Off")or tostring(Ejw)).."\n"..ZmT.help)
ZA0:FindFirstChildOfClass("TextLabel").Text=cfs.favorites[ZmT.key]and"Unpin setting"or"Pin setting"
nJF:FindFirstChildOfClass("TextLabel").Text=THg and"Cancel · "..ZmT.section or"Reset "..ZmT.section
end
local function POz()
amG.body.CanvasPosition=Vector2.zero
oTm,ZmT,THg=1,nil,false
NIt.body.CanvasPosition=Vector2.zero
cfs.find()
end
DHt(kWj,function()sxa=not sxa;POz()end)
ONW:GetPropertyChangedSignal("Text"):Connect(POz)
cfs.enterSearch=function()THg=false;cfs.find()end
function cfs.cancelSearch()
if not THg then return false end
THg=false
cfs.find()
return true
end
cfs.find()
end)()

local aIR
;(function()
local JAW,RAd="fxhub_dandy/configs","fxhub_dandy/recovery"
local pFl,QDQ,bWw={},{},{}
local function he4(bsQ)
local LsK={vee_version=2}
if not bsQ then
LsK.vee_accent,LsK.vee_theme=NPr.colors()[7],NPr.snapshot()
if rdO.snapshotPreferences then LsK.vee_ui=rdO.snapshotPreferences()end
end
for QEM,bxP in pairs(rdO.defaults)do
if QEM=="MachineMove"or QEM=="MoveOnMachine"or(bsQ and QEM=="Autoplay")then continue end
local N0C=yV7[QEM]
if typeof(bxP)=="Color3"then LsK["dh_"..QEM]={Color=N0C:ToHex(),Transparency=0}
elseif type(bxP)=="boolean"or ru1[QEM]or type(bxP)=="string"then LsK["dh_"..QEM]=N0C end
end
for b5K,LVL in pairs(iC3)do LsK["dh_"..b5K]={key="Enum.KeyCode."..LVL.Name}end
return LsK
end
local function vOf(JPp)
return type(JPp)=="string"and JPp:match("^%x%x%x%x%x%x$")
end
local function qu6(WoG,IHL,a8Q)
if WoG==nil then return IHL end
local ZCn=type(WoG)=="table"and type(WoG.key)=="string"and WoG.key:match("^Enum%.KeyCode%.(%w+)$")
if not ZCn then return end
local vmV,fy4=pcall(function()return Enum.KeyCode[ZCn]end)
if vmV and fy4 and(a8Q and rdO.keyboardKey(fy4)or rdO.validKey(fy4))then return fy4 end
return nil
end


local function HNO(Ial,JB3)
if type(Ial)~="string"or#Ial>65536 then return end
local fJ1,Im4=pcall(isJ.JSONDecode,isJ,Ial)
if not fJ1 then return end
return cfs.parseProfile(Im4,JB3)
end
function cfs.parseProfile(crM,vNM)
if type(crM)~="table"or(crM.vee_version~=nil and crM.vee_version~=2)then return end
local wB7,cam={},false
local xtN={values=wB7}
for XfY,ZNU in pairs(rdO.defaults)do
local TLr=crM["dh_"..XfY]
if TLr==nil or XfY=="MachineMove"or XfY=="MoveOnMachine"then continue end
if type(ZNU)=="boolean"and type(TLr)=="boolean"then wB7[XfY]=TLr
elseif ru1[XfY]and type(TLr)=="number"and math.abs(TLr)<math.huge then
wB7[XfY]=uiP(XfY,TLr)
if wB7[XfY]~=TLr then cam=true end
elseif typeof(ZNU)=="Color3"and type(TLr)=="table"and vOf(TLr.Color)then wB7[XfY]=wgB(TLr.Color)
elseif XfY=="PlayMode"and(TLr=="Extractor"or TLr=="Distractor"or TLr=="Survivalist"or TLr=="AbsoluteGrind")then wB7[XfY]=TLr
else cam=true end
end
if crM.dh_autokey~=nil or crM.dh_menukey~=nil then
local NCc=qu6(crM.dh_autokey,iC3.autokey,vNM)
local f8w=qu6(crM.dh_menukey,iC3.menukey,vNM)
if NCc and f8w and NCc~=f8w then
xtN.farm,xtN.menu=NCc,f8w
else
cam=true
if NCc and not f8w and NCc~=iC3.menukey then xtN.farm,xtN.menu=NCc,iC3.menukey
elseif f8w and not NCc and f8w~=iC3.autokey then xtN.farm,xtN.menu=iC3.autokey,f8w end
end
end
if NPr.validSnapshot(crM.vee_theme)then xtN.theme={vee_theme=crM.vee_theme}
elseif crM.vee_theme~=nil then cam=true
elseif vOf(crM.vee_accent)then xtN.theme={vee_accent=crM.vee_accent}
elseif crM.vee_accent~=nil then cam=true end
if crM.vee_ui~=nil then
if cfs.validSettings(crM.vee_ui)then
xtN.ui=crM.vee_ui
local aG3,OFU,sx6=cfs.validatePreferences(xtN.ui,false)
if sx6 then cam=true end
else cam=true end
end
if not next(wB7)and not xtN.farm and not xtN.theme and not xtN.ui then return end
xtN.skipped=cam
return xtN
end
local function vBK(jr1,r4d,lrM)
local rwd=jr1.values
if r4d and rwd.Autoplay~=nil and not(jr1.farm or jr1.ui or jr1.theme)then
local sWJ=false
for VHz in pairs(rwd)do if VHz~="Autoplay"then sWJ=true;break end end
if not sWJ then return"No settings applied. Imports skip farm state."end
end
local HfQ=jr1.skipped
dfJ,rod=nil,nil
if jr1.ui then
local IL2,Ex4=rdO.restorePreferences(jr1.ui,true)
if IL2==false or Ex4 then HfQ=true end
end


local DfA=jr1.theme and NPr.load(jr1.theme,true)
if jr1.farm then iC3.autokey,iC3.menukey=jr1.farm,jr1.menu end
local PnU=yV7.SprintBoost
for mJ1,Rro in pairs(rwd)do if mJ1~="Autoplay"then yV7[mJ1]=Rro end end
if PnU~=yV7.SprintBoost then
if not yV7.SprintBoost then rdO.resetBoost()end
FXT.syncStamina()
end

if rwd.Autoplay~=nil and not r4d then
irf(rwd.Autoplay)
if yV7.Autoplay~=rwd.Autoplay then HfQ=true end
end
if lrM then return end
cfs.saveControls()
vPV()
if jr1.theme and(not DfA or not NPr.save())then return"Theme is temporary. Check file access."end
return HfQ and"Some settings could not be applied."or(r4d and"Imported. Farm state unchanged."or"Profile loaded.")
end

function cfs.loadControls()
local function yjr(Bme)
if Bme.Version~=1 or Bme.vee_version~=2 or Bme.dh_Autoplay~=nil
or Bme.vee_theme~=nil or Bme.vee_accent~=nil or Bme.vee_ui~=nil then return end
local XpL=cfs.parseProfile(Bme)
if not XpL or not next(XpL.values)then return end
return XpL
end
local vUo,QGR=cfs.settingsFile("VeesController_Controls.json",function(fMH)
local L4f=yjr(fMH)
return L4f~=nil,L4f and(L4f.skipped or not L4f.farm)
end)
if not FOP then return end
if vUo then
local VwT=yjr(vUo)
if VwT then vBK(VwT,true,true)end
if type(vUo.Simple)=="boolean"then cfs.startSimple=vUo.Simple end
if type(vUo.Page)=="string"and YRO[vUo.Page]then cfs.lastPage=vUo.Page end
end
local yxB,vII=false,false
function cfs.saveControls()
yxB=true
cfs.queueSave()
end
function cfs.flushControls()
if not yxB then return end
yxB=false
local mre=he4(true)
mre.Version,mre.Simple,mre.Page=1,lk4 and not cfs.resumeAdvanced,cfs.lastPage or"Farm"
if QGR(mre)then
vII=false
else
yxB=true
if FOP and not vII then
vII=true
sIO("Autosave","Could not save controls locally. Check file access.")
end
end
end
end
local function WoX(f77)
local y6H=f77=="Factory"
dfJ,rod=nil,nil
if y6H or f77=="Controls"then
iC3.autokey,iC3.menukey=cfs.defaultKeys.autokey,cfs.defaultKeys.menukey
yV7.RecordDiagnostics=rdO.defaults.RecordDiagnostics
end
if y6H or f77=="Theme"then NPr.load({vee_theme={name="Studio"}},true)end
if y6H or f77=="Interface"then rdO.resetPreferences()end
if y6H then
irf(false)
for n3J,F7i in pairs(rdO.defaults)do
yV7[n3J]=typeof(F7i)=="table"and table.clone(F7i)or F7i
end
rdO.resetBoost()
FXT.syncStamina()
end
vPV()
if y6H or f77=="Controls"then cfs.saveControls()end
if y6H or f77=="Theme"then return NPr.save()end
return nil
end



local function AdF(kQS,EhQ)
if(utf8.len(kQS)or 0)<=EhQ then return kQS end
local FQK=math.floor(EhQ*0.5)
return kQS:sub(1,utf8.offset(kQS,FQK+1)-1).."…"..kQS:sub(utf8.offset(kQS,FQK-EhQ+1))
end

local function chl(vfd,YUC)
return#vfd>0 and#vfd<=(YUC and 255 or 251)and utf8.len(vfd)and not vfd:find("[/\\:%c]")
and vfd~="."and vfd~=".."and not vfd:find("^%s")and not vfd:find("%s$")
end
local function zvY(Qh1)
local MRl,mLP=pcall(readfile,Qh1)
if MRl and type(mLP)=="string"then return mLP end
return nil
end


local function yeO(r6Y)
return not r6Y:lower():match("^.+%.cfg$")
end
local function kqv(AYn)
return RAd.."/"..AYn:match("[^/]+$")
end


local mY3,btC,qss=false,0,0
local kOQ,z9C=false,nil
local function Bla()return FOP and btC==qss end
local function nao(vXu,...)
if not Bla()then return false end

if not kOQ and z9C then
kOQ=true
z9C(true)
end
rdO.writers=(rdO.writers or 0)+1
local l0r=pcall(vXu,...)
cfs.writerDone()
return l0r and FOP
end
local function C4U(yEd,qm1)
return nao(writefile,yEd,qm1)and zvY(yEd)==qm1 and FOP
end
local function uDj(BcI)
local xu3=BcI:match("^(.*)/[^/]+$")
local Dsg,thZ=pcall(isfile,BcI)
if Dsg and type(thZ)=="boolean"then return not thZ and zvY(BcI)==nil end


local jJ4,tfp,qAL=cfs.listFolder(xu3)
if not jJ4 or qAL or zvY(BcI)~=nil then return false end
for s7k,vfH in ipairs(tfp)do
local RMW=type(vfH)=="string"and vfH:match("([^/\\]+)$")
if RMW and(xu3.."/"..RMW):lower()==BcI:lower()then return false end
end
return true
end


local function bpg(QR2)
return QR2 and#QR2<=65536 and not pcall(isJ.JSONDecode,isJ,QR2)
end
local taH,f5q
local function N7S(dhs,zFI)
if not HNO(zFI)then return"Could not encode profile."end
if not chl(dhs)then return"Enter a valid profile name."end
pcall(makefolder,"fxhub_dandy")
pcall(makefolder,JAW)
local x0b=JAW.."/"..dhs..".cfg"
pcall(makefolder,RAd)
if bWw[dhs]or(yeO(dhs)and HNO(zvY(RAd.."/"..dhs)))then
return"Name in use by recovery. Choose a new name."
end
if yeO(dhs)and HNO(zvY(JAW.."/"..dhs))then return"Name in use. Choose a new name."end
if pFl[dhs]or not uDj(kqv(x0b))or not uDj(x0b)then
return"Name in use or folder unavailable."
end
if not C4U(x0b,zFI)then
local EbV=zvY(x0b)
if bpg(EbV)then taH,f5q=x0b,EbV end
return"Save unverified. Retry or use a new name."
end
return nil
end
local OR5,Y03
local function mgR(EKU,ACY,g1F,Ds2)
local D9I=HNO(ACY)
if not D9I or D9I.skipped then return"Could not encode profile."end
if not g1F or zvY(EKU)~=g1F then return"File changed. Refresh and try again."end
if EKU==taH and g1F==f5q and uDj(kqv(EKU))then
if zvY(EKU)~=g1F or not C4U(EKU,ACY)then return"Could not verify the new file."end
taH,f5q=nil,nil
return
end

local SeM=HNO(g1F,true)
if not SeM or SeM.skipped then return"Invalid file. Save under a new name."end
pcall(makefolder,RAd)
local gBi=kqv(EKU)
local Rvt=zvY(gBi)
if Rvt~=Ds2 then return"Backup changed. Refresh and try again."end
if Rvt then
local aJk=HNO(Rvt,true)
if(not aJk or aJk.skipped)and not(gBi==OR5 and Rvt==Y03)then
return"Backup protected. Use a new name."
end
elseif not uDj(gBi)then return"Backup unavailable. Original unchanged."end
if not Bla()then return end
if not C4U(gBi,g1F)then
local zbS=zvY(gBi)
if bpg(zbS)then
if Rvt then C4U(gBi,Rvt)
else OR5,Y03=gBi,zbS end
end
return"Backup failed. Original unchanged."
end
OR5,Y03=nil,nil
if zvY(EKU)~=g1F then return"File changed. Refresh and try again."end
if not Bla()then return end
if not C4U(EKU,ACY)then
local uzd=zvY(EKU)
if uzd==g1F then return"Write failed. Original unchanged."end
if bpg(uzd)and zvY(EKU)==uzd and C4U(EKU,g1F)then
return"Write failed. Original restored."
end
return"Write not verified. Check file and backup."
end
return nil
end
local function WQn(FJt,Rqw,TYH)
local Erd=kqv(FJt)
if not Rqw or zvY(Erd)~=TYH or zvY(FJt)~=Rqw or not Bla()then
return"File changed. Refresh and try again."
end
if not nao(delfile,FJt)or not uDj(FJt)then return"Could not verify deletion."end
if TYH then
if zvY(Erd)~=TYH or not nao(delfile,Erd)or not uDj(Erd)then
return"Profile removed. Backup may remain.",true
end
elseif not uDj(Erd)then return"Profile removed. Check backup access.",true end
return nil
end



local cCt=I0i.w-1
local JuB=NEF(I0i,170)
local IlZ=V8A(JuB,0,0,cCt,170)
local qye=V8A(JuB,0,0,cCt,170,bAm,8)
qye.Visible=false
local Crk=V8A(IlZ,0,0,cCt,40,bAm,8)
fht(Crk,"Name",10,0,52,40,15)
local fur=e02(Crk,61,5,cCt-67,"Default")
fur.Name="ProfileName"
local V5V=fht(qye,"",10,6,cCt-20,26,18,pLx,faq)
local BkV=fht(qye,"",10,34,cCt-20,45,14,Nea)
BkV.TextScaled=true
cfs.fit[BkV]=r1M("UITextSizeConstraint",BkV,{MinTextSize=11,MaxTextSize=16})
BkV.TextWrapped=true
local zbU=e02(qye,10,84,cCt-20,"")
zbU.Name="ProfileInput"
for IMH,gXr in ipairs({fur,zbU})do
gXr.ClipsDescendants=true
gXr.TextXAlignment=Enum.TextXAlignment.Left
NPr.set(gXr,"PlaceholderColor3",Nea)
r1M("UIPadding",gXr,{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})
end
function rdO.profileOpen()return qye.Visible or(mY3 and Bla())end
local function fY7(jhz)
if mY3 or not FOP then return end
mY3,qss=true,btC
local O54,J3K=pcall(jhz)
mY3=false
if kOQ then
kOQ=false
if FOP then z9C(false)end
end
if not Bla()then return end
if not O54 then sIO("Profiles","Operation failed. Check file access.")
elseif J3K then sIO("Profiles",J3K)end
end
local function ly2(y1j,xPh,zOo,lrW,sHJ,nSW,TGA)
local ik9=V8A(y1j,xPh,zOo,lrW,36,nSW,7,1,"TextButton")
ik9.Name="Profile"..sHJ
local cDT=fht(ik9,sHJ,3,0,lrW-6,36,15,(nSW==bAm or nSW==pOA)and pLx or pfh,xr6,Enum.TextXAlignment.Center)

if TGA==rdO.cancelProfile then DHt(ik9,TGA)
else DHt(ik9,function()fY7(TGA)end)end
return ik9,cDT
end
local XUZ,Rwy,kVP
local mHu=ly2(qye,10,82,cCt-20,"Use backup",pOA,function()
if kVP then return kVP()end
return nil
end)
mHu.Visible=false
local oPO=V8A(qye,10,36,cCt-20,81)
local function K4e()
XUZ,kVP=nil,nil
mHu.Visible=false
tfN(qye)
zbU.Text=""
qye.Visible,IlZ.Visible=false,true
cfs.refocus(qye,Rwy or fur)
Rwy=nil
cfs.alertGuard=nil
cfs.layoutAlerts()
end
function rdO.cancelProfile()
if kOQ then return true end
btC+=1
if not qye.Visible then return false end
K4e()
return true
end
local zQX,K8F=ly2(qye,10,124,126,"Confirm",T9F,function()
if XUZ then return XUZ(zbU.Text)end
return nil
end)
local hAC,koW=ly2(qye,cCt-136,124,126,"Cancel",pOA,rdO.cancelProfile)
z9C=function(tzp)
hAC.Interactable=not tzp
zQX.Interactable=not tzp
koW.Text=tzp and"Working…"or"Cancel"
end
local function XAF(Wub,NKy,roH,ZwU,V87,pqv,yrD)
if not Bla()then return end
XUZ=ZwU
oPO.Visible=false
kVP=nil
mHu.Visible=false
BkV.Visible=true
V5V.Text,BkV.Text=Wub,NKy
zbU.Visible=V87~=nil
zbU.TextEditable=not yrD
zbU.Text,zbU.PlaceholderText=V87 or"",pqv or""
BkV.Size=UDim2.fromOffset(cCt-20,zbU.Visible and 45 or 80)
zQX.Visible=ZwU~=nil
K8F.Text,koW.Text=roH,ZwU and"Cancel"or"Done"
NPr.set(zQX,"BackgroundColor3",(roH=="Delete"or roH=="Reset")and Eeb or T9F)
qye.Visible=true
local Qj9=cfs.refocus(IlZ,hAC)
if Qj9 then Rwy=Qj9 end
cfs.refocus(qye,hAC)
IlZ.Visible=false
I0i.body.CanvasPosition=Vector2.zero
cfs.alertGuard=I0i.body
cfs.layoutAlerts()
if zbU.Visible and not yrD then
zbU:CaptureFocus()
zbU.CursorPosition=(utf8.len(zbU.Text)or 0)+1
zbU.SelectionStart=1
end
end
local function GYL()
XAF("Restore defaults","","",nil)
BkV.Visible,oPO.Visible=false,true
end
for OzW,bua in ipairs({"Controls","Theme","Interface","Factory"})do
local a4G=({
Controls="Restore the farm and menu keys and the diagnostics switch?",
Theme="Restore the Studio theme and clear your custom colors?",
Interface="Restore default interface preferences?",
Factory="Stop farming and restore all settings, including custom colors? Saved profiles stay intact.",
})[bua]
ly2(oPO,((OzW-1)%2)*135,math.floor((OzW-1)/2)*43,126,bua,bua=="Factory"and Eeb or pOA,function()
XAF("Reset "..bua:lower().." settings?",a4G,"Reset",function()
local YCt=WoX(bua)
if not Bla()then return end
K4e()
if YCt==false then return"Defaults applied. Theme is temporary."end
return bua.." defaults restored."
end)
end)
end
local P3R,he5=1,6
local cRS=NEF(I0i,36)
local W6n=fht(cRS,"Reading saves…",5,0,cCt-95,36,15,Nea)
local grv={}
local KKD=I0i.y
local yaD,RM5,hVp,iOp,ame
local function sav(qSj)
local csf=math.max(1,math.ceil(#QDQ/he5))
P3R=math.clamp(P3R,1,csf)
for Iej,X3m in ipairs(grv)do
local StJ=QDQ[(P3R-1)*he5+Iej]
X3m[1].Visible=StJ~=nil
X3m[2].Text=StJ and((bWw[StJ]and"Recover · "or"")..AdF(StJ,bWw[StJ]and 8 or 14))or""
X3m.name=StJ
end
W6n.Text="Saved · "..#QDQ
I0i.body.CanvasPosition=Vector2.new(0,qSj and KKD-42 or 0)
local hXn=math.min(he5,#QDQ-(P3R-1)*he5)
local w71=KKD+hXn*(36+(I0i.gap or 6))
yaD.Visible=csf>1
yaD.Position=UDim2.fromOffset(1,w71+1)
hVp.Visible,iOp.Visible=P3R>1,P3R<csf
RM5.Text=P3R.." / "..csf
I0i.body.CanvasSize=UDim2.fromOffset(0,math.min(ame,w71+(csf>1 and 42 or 0)))
end
ly2(cRS,cCt-86,0,86,"Refresh",bAm,function()
if cfs.readingProfiles then return"Still reading saves."end
rdO.spawn(aIR)
return nil
end)
for gAr=1,he5 do
local a2S=NEF(I0i,36,bAm,"TextButton")
local PeV=fht(a2S,"",10,0,cCt-20,36,15,pLx)
cfs.fitLabel(PeV)
grv[gAr]={a2S,PeV}
DHt(a2S,function()
if mY3 then return end
K4e()
fur.Text=grv[gAr].name or""
I0i.body.CanvasPosition=Vector2.zero
end)
end
yaD=NEF(I0i,36)
RM5=fht(yaD,"",87,0,cCt-174,36,15,Nea,MsY,Enum.TextXAlignment.Center)
hVp=ly2(yaD,0,0,83,"Previous",bAm,function()P3R-=1;sav(true)end)
iOp=ly2(yaD,cCt-83,0,83,"Next",bAm,function()P3R+=1;sav(true)end)
ame=I0i.y
sav()
W6n.Text="Reading saves…"
local function ske()
local d41,qdE,L8B=cfs.listFolder(JAW)
if not FOP then return end
local Pez,UFb,NqC={},{},{}
if d41 then
for NLk,lEa in ipairs(qdE)do
local mWq=type(lEa)=="string"and lEa:match("([^/\\]+)$")
if not mWq then continue end
local jcp=mWq:match("^(.+)%.cfg$")
local foa=jcp or mWq
if not chl(foa,not jcp)then continue end
local Cwu=JAW.."/"..mWq
if not jcp then

local qD0=HNO(zvY(Cwu))
if not FOP then return end
if not qD0 or qD0.values.Autoplay==nil then continue end
elseif type(isfile)=="function"then
local ml7,foc=pcall(isfile,Cwu)
if ml7 and not foc then continue end
end
if not UFb[foa]then table.insert(Pez,foa)end
if jcp or not UFb[foa]then UFb[foa]=Cwu end
end
end
if not FOP then return end
local Jbv,peM=cfs.listFolder(RAd)
if not FOP then return end
if Jbv then
for wzo,uWR in ipairs(peM)do
if not FOP then return end
local oXA=type(uWR)=="string"and uWR:match("([^/\\]+)$")
local RqH=oXA and oXA:match("^(.+)%.cfg$")
local X8Z=RqH or oXA
if X8Z and chl(X8Z,not RqH)and not UFb[X8Z]and not NqC[X8Z]then
if not RqH and not HNO(zvY(RAd.."/"..oXA))then continue end
NqC[X8Z]=oXA
table.insert(Pez,X8Z)
end
end
end
table.sort(Pez)
if not FOP then return end
pFl,QDQ,bWw=UFb,Pez,NqC
sav()

if not d41 or L8B and#QDQ==0 then W6n.Text="List unavailable"
elseif#QDQ==0 then W6n.Text="No saves yet"end
end
aIR=function()
if cfs.readingProfiles or not FOP then return end
cfs.readingProfiles=true
W6n.Text="Reading saves…"
local ZM6=pcall(ske)
cfs.readingProfiles=false
if FOP and not ZM6 then W6n.Text="Refresh to retry"end
end
cfs.indexProfiles=aIR
local function gmB(eYt,WrK)
if not Bla()then return end
K4e()
fur.Text=eYt
rdO.spawn(aIR)
return WrK
end
local function jin(AYD)
dfJ=nil
tfN(IlZ)
if AYD=="Export"then
local Tey=isJ:JSONEncode(he4())
XAF("Export current settings","Copy the selected JSON to transfer your current settings.","",nil,Tey)
return
elseif AYD=="Import"then
XAF("Import settings","Applies settings. Keeps saved profiles.","Apply",function(SEl)
local RCA=HNO(SEl)
if not RCA then return"Invalid or unsupported profile."end
local kmA=vBK(RCA,true)
if Bla()then K4e()end
return kmA
end,"","Paste JSON here")
return
elseif AYD=="Reset"then
GYL()
return
end
if cfs.readingProfiles then return"Reading saves. Try again shortly."end
local MFO=fur.Text:match("^%s*(.-)%s*$")
if not chl(MFO,yeO(MFO))then return"Enter a valid profile name."end
local CfZ=pFl[MFO]
if not CfZ and bWw[MFO]and AYD=="Load"then
CfZ=JAW.."/"..bWw[MFO]
elseif not CfZ and not bWw[MFO]then
local UOu=JAW.."/"..MFO..".cfg"
if#MFO<=251 and zvY(UOu)then CfZ=UOu
elseif(AYD=="Load"or AYD=="Save")and yeO(MFO)then

local i25=JAW.."/"..MFO
local ABA=HNO(zvY(i25))
if ABA and ABA.values.Autoplay~=nil then CfZ=i25 end
end
if not Bla()then return end
end
if AYD=="Save"and not CfZ then
local m66=N7S(MFO,isJ:JSONEncode(he4()))
if m66 then return m66 end
return gmB(MFO,"Profile created.")
end


if not CfZ and AYD=="Load"then CfZ=JAW.."/"..MFO..(#MFO<=251 and".cfg"or"")end
if not CfZ then return"Select a saved profile first."end
local pfw=zvY(CfZ)
if AYD=="Load"then
if not Bla()then return end
local ctR=HNO(pfw)
if ctR and not ctR.skipped then return vBK(ctR)end
local Gvw=HNO(zvY(kqv(CfZ)))
if not Bla()then return end
if ctR then
if not Gvw or Gvw.skipped then return vBK(ctR)end
local function Ksm(oJ8)
local opA=vBK(oJ8)
if Bla()then K4e()end
return opA
end
XAF("Incomplete profile","Load valid settings only or use the last complete backup. Files stay intact.","Load valid",function()
return Ksm(ctR)
end)
BkV.Size=UDim2.fromOffset(cCt-20,45)
kVP=function()return Ksm(Gvw)end
mHu.Visible=true
return
end
if not Gvw and not pfw and not pFl[MFO]and not bWw[MFO]and yeO(MFO)then
Gvw=HNO(zvY(RAd.."/"..MFO))
end
if not Gvw then return"Invalid or unreadable profile."end
XAF("Recover settings?","The current file could not be read. Load its last backup and save under a new name.","Recover",function()
local hB7=vBK(Gvw)
if Bla()then K4e()end
return hB7
end)
return
end
if not pfw or#pfw>65536 then return"Unreadable or oversized profile."end
if AYD=="Save"or AYD=="Delete"then
local BDb=zvY(kqv(CfZ))
local fne=AdF(MFO,14)
local Xc4=fne~=MFO and MFO or nil
XAF(AYD=="Save"and"Replace profile?"or"Delete profile?",fne,AYD=="Save"and"Replace"or"Delete",function()
local zvD,Iu1
if AYD=="Save"then
if zvY(kqv(CfZ))~=BDb then return"Backup changed. Refresh and try again."end
zvD=mgR(CfZ,isJ:JSONEncode(he4()),pfw,BDb)
else zvD,Iu1=WQn(CfZ,pfw,BDb)end
if Iu1 then return gmB(MFO,zvD)end
if zvD then return zvD end
return gmB(AYD=="Delete"and""or MFO,AYD=="Delete"and"Profile deleted."or"Profile saved.")
end,Xc4,nil,Xc4~=nil)
return
end
if not HNO(pfw)then return"Invalid profile. Try Load to recover."end
XAF(AYD.." profile",AdF(MFO,14),AYD,function(RUk)
local rZU=RUk:match("^%s*(.-)%s*$")
if zvY(CfZ)~=pfw then return"File changed. Refresh and try again."end
local Y1u=N7S(rZU,pfw)
if Y1u then return Y1u end
if AYD=="Rename"then


local YLl=kqv(CfZ)
local eTr=zvY(YLl)
local vT3=RAd.."/"..rZU..".cfg"
if eTr then
pcall(makefolder,RAd)
if not uDj(vT3)or not C4U(vT3,eTr)or zvY(YLl)~=eTr then
return gmB(rZU,"Copy saved. Kept original and backup.")
end
elseif not uDj(YLl)then
return gmB(rZU,"Copy saved. Cannot verify backup access.")
end
if zvY(JAW.."/"..rZU..".cfg")~=pfw or(eTr and zvY(vT3)~=eTr)then
return gmB(MFO,"Copy changed. Kept original and backup.")
end
local Q4F,Ql0=WQn(CfZ,pfw,eTr)
if Ql0 then return gmB(rZU,"Renamed. Check original backup.")end
if Q4F then return gmB(rZU,"Copy saved. Original could not be removed.")end
end
return gmB(rZU,AYD=="Rename"and"Profile renamed."or"Profile duplicated.")
end,AYD=="Rename"and MFO or MFO.." copy","New profile name")
return nil
end
for co7,M0u in ipairs({{"Save","Load","Delete"},{"Duplicate","Rename"},{"Import","Export","Reset"}})do
local kSL=math.floor((cCt+7)/#M0u)-7
for fo5,Z6M in ipairs(M0u)do
ly2(IlZ,(fo5-1)*(kSL+7),45+(co7-1)*44,kSL,Z6M,Z6M=="Save"and T9F or bAm,function()return jin(Z6M)end)
end
end
pRA.Settings:GetPropertyChangedSignal("Visible"):Connect(function()
if not pRA.Settings.Visible then K4e()end
end)
end)()
local kfc=V8A(q9y,-3,223,636,209,nil,0,0,"CanvasGroup")
local Kxx=V8A(kfc,3,4,630,203)
cfs.quick,cfs.readings={},{}

do
local function KBQ(Diz,edF,qIu,fhV,kZI)
local wa0=202
local ySo=V8A(Kxx,Diz*(wa0+12),0,wa0,105,pOA,11,2,"TextButton")
ySo.Name=qIu
local DJ1=B3M(ySo,fhV,15,14,31,kZI)
local OCB=fht(ySo,edF,15,54,wa0-30,37,22,pLx,faq)
OCB.TextScaled=true
r1M("UITextSizeConstraint",OCB,{MinTextSize=12,MaxTextSize=22})
local fYq=V8A(ySo,wa0-54,18,39,23,pfh,12,1)
cfs.quick[Diz+1]={button=ySo,caption=OCB,track=fYq,glyph=DJ1}
local ykW=V8A(fYq,3,3,17,17,Nea,9)
cfs.symbols[fYq]=ySo
cfs.symbols[ykW]=fYq
local RBP
table.insert(hkw,function()
local Xbv=yV7[qIu]
if Xbv==RBP then return end
local Yrm=RBP~=nil and Znc and 0.15 or 0
RBP=Xbv
hYI(fYq,Yrm,{BackgroundColor3=Xbv and T9F or pfh})
hYI(ykW,Yrm,{BackgroundColor3=Xbv and pfh or Nea,Position=UDim2.fromOffset(Xbv and 19 or 3,3)})
end)
DHt(ySo,function()G0X(qIu)end)
end
KBQ(0,"Infinite Stamina","SprintBoost","zap",xAD)
KBQ(1,"Noclip","ManualNoclip","ghost",rr4)
KBQ(2,"Low power","TrueAFK","battery-charging",T9F)
end
local RTc=V8A(Kxx,0,119,630,82,pOA,12,2)

local QDs={}
local function wJ5(ZTS,NNo,whz)
local fz7=QDs[ZTS]
local yWj=0
if type(NNo)=="number"and type(whz)=="number"and whz>0 then
yWj=math.round(132*math.clamp(NNo/whz,0,1))
end
if fz7.width~=yWj then
hYI(fz7.fill,fz7.width and 0.18 or 0,{Size=UDim2.fromOffset(yWj,4)})
fz7.width=yWj
end
end
for MSD,ktZ in ipairs({{"Floor","layers",rr4,oD0},{"Machines","cpu",xAD,cUs},
{"Stamina","battery-charging",T9F,k1x},{"Twisteds","ghost",Eeb,oHc}})do
local H4W=13+(MSD-1)*156
local vin={}
cfs.readings[MSD]=vin
if MSD>1 then vin.divider=V8A(RTc,H4W-8,13,1,56,bAm)end
vin.icon=B3M(RTc,ktZ[2],H4W,13,17,ktZ[3])
vin.title=fht(RTc,ktZ[1],H4W+24,8,117,26,15,Nea)
local i8L=fht(RTc,ktZ[4].Text,H4W,36,144,33,17,pLx)
vin.value=i8L
if MSD==2 or MSD==3 then
local GsO=V8A(RTc,H4W,70,132,4,pfh,2)
vin.bar=GsO
QDs[MSD]={fill=V8A(GsO,0,0,0,4,ktZ[3],2)}
cfs.symbols[QDs[MSD].fill]=GsO
NPr.set(GsO,"BackgroundColor3",pfh)
NPr.set(QDs[MSD].fill,"BackgroundColor3",ktZ[3])
end

if MSD==3 then
QDs[MSD].value=i8L
else
ktZ[4]:GetPropertyChangedSignal("Text"):Connect(function()i8L.Text=ktZ[4].Text end)
end
end

local function wAD()
uMf=V8A(Goq,0,0,266,280,pfh,14,0,"CanvasGroup")
uMf.ZIndex=3
uMf.GroupTransparency=1
s7J=r1M("UIScale",uMf,{Scale=1})
M5k()
uMf.Name="RouteOverview"
uMf.Visible=false
local Txv=fht(uMf,"",12,13,242,35,23,T9F,faq,Enum.TextXAlignment.Center)
local nxr=wgB("50796B")
local oW8,MUF=133,157
for yI6,j1m in ipairs({57,209})do V8A(uMf,j1m-5,84,10,148,nxr,4)end
V8A(uMf,57,MUF-5,152,10,nxr)
local U6r={
{{{-16,11},{-16,-8},{9,-8},{13,-4},{13,11},{-16,11}},{{-10,-9},{-10,-13},{3,-13},{3,-9}},{{-10,12},{-10,15}},{{8,12},{8,15}},{{1,-6},{-3,1},{2,1},{-2,8}}},
{{{-16,8},{11,8},{16,12},{12,15},{-13,15},{-17,12},{-16,8}},{{7,8},{13,-11},{7,-11}},{{9,-14},{17,-14},{17,-10},{9,-10},{9,-14}}},
{{{-14,14},{-14,-13},{14,-13},{14,14},{-14,14}},{{0,-12},{0,14}},{{-10,-1},{-7,-4},{-4,-1}},{{4,-2},{7,1},{10,-2}}},
{{{2.0,-6.0},{1.2,-3.0},{-1.0,-0.8},{-4.0,0.0},{-7.0,-0.8},{-9.2,-3.0},{-10.0,-6.0},{-9.2,-9.0},{-7.0,-11.2},{-4.0,-12.0},{-1.0,-11.2},{1.2,-9.0},{2.0,-6.0}},{{-16,13},{-16,9},{-13,5},{-8,3},{0,3},{5,5},{8,9},{8,13}},{{7,-12},{11,-11},{14,-8},{14,-4},{11,-1}},{{10,4},{14,6},{17,10},{17,13}}},
}
for OYh,RfZ in ipairs(U6r)do
local ma1=OYh%2==1 and 57 or 209
local Su6=OYh<=2 and 87 or 227
local QZR=V8A(uMf,ma1-42,Su6-26,84,52,pOA,9,1)
for nAs,YoN in ipairs(RfZ)do
for tYB=2,#YoN do
local vPm,ghD=YoN[tYB-1],YoN[tYB]
fli(QZR,42+vPm[1],26+vPm[2],42+ghD[1],26+ghD[2],pLx,2.5)
end
end
end
local L1W={}
for alC=1,10 do L1W[alC]=V8A(uMf,0,0,0,3,T9F,2)end
local wPE=V8A(uMf,oW8,MUF,1,1,T9F,20)
wPE.AnchorPoint=Vector2.new(0.5,0.5)
wPE.Visible=false
local eKy=0
local Req=V8A(uMf,0,0,9,9,pLx,5,1)
Req.AnchorPoint=Vector2.new(0.5,0.5)
local N42=r1M("NumberValue",uMf,{Value=0})
local yLQ,aN9=0,0
local HNo=V8A(uMf,0,0,266,280)
local URu=V8A(HNo,0,0,0,3,T9F,1)
local NPm={}
for n6r,OuI in ipairs({117,149})do
local iSd=V8A(HNo,0,0,0,2,Nea,1)
local Kw1=V8A(HNo,OuI,65,16,16,pfh,8,1)
Kw1.AnchorPoint=Vector2.new(0.5,0.5)
NPm[n6r]={x=OuI,arm=iSd,well=Kw1,scale=r1M("UIScale",Kw1,{Scale=1}),node=V8A(Kw1,4,4,8,8,Nea,4)}
end
local function wkm(zaJ,SfV,g9j,ic9,hNJ,v6X)
zaJ.AnchorPoint=Vector2.new(0.5,0.5)
zaJ.Position=UDim2.fromOffset((SfV+ic9)/2,(g9j+hNJ)/2)
zaJ.Size=UDim2.fromOffset(math.sqrt((ic9-SfV)^2+(hNJ-g9j)^2)+1,v6X)
zaJ.Rotation=math.deg(math.atan2(hNJ-g9j,ic9-SfV))
end
local function Gjx(s4n)
if s4n<=68 then return oW8+yLQ*s4n,MUF end
local V82=math.pi*4
if s4n<68+V82 then
local PFQ=(s4n-68)/8
return oW8+yLQ*(68+8*math.sin(PFQ)),MUF+aN9*(8-8*math.cos(PFQ))
end
return oW8+yLQ*76,MUF+aN9*(8+s4n-68-V82)
end
local function jiE()
local OEZ=math.pi*4
local bt3=68+OEZ+36

local eu3=bt3*math.min(N42.Value,1)
for asB,sko in ipairs(L1W)do
local xHC=asB==1 and 0 or 68+(asB-2)*OEZ/8
local iI5=asB==1 and 68 or(asB==10 and bt3 or xHC+OEZ/8)
sko.Visible=eu3>xHC
if sko.Visible then
local weC,d9c=Gjx(xHC)
local DBl,MSz=Gjx(math.min(iI5,eu3))
wkm(sko,weC,d9c,DBl,MSz,3)
end
end
local f9Z,exm=Gjx(eu3)
Req.Position=UDim2.fromOffset(f9Z,exm)
local O53=N42.Value-1
HNo.Visible=O53>0
if HNo.Visible then
local mMT=oW8+yLQ*34
wkm(URu,mMT,87,mMT-yLQ*34*math.min(O53/0.5,1),87,3)
local FRC=math.clamp((O53-0.5)/0.4,0,1)
for dr6,FE7 in ipairs(NPm)do
FE7.arm.Visible=FRC>0
if FE7.arm.Visible then
wkm(FE7.arm,oW8,87,oW8+(FE7.x-oW8)*FRC,87-22*FRC,2)
end
FE7.well.Visible=O53>0.9
if FE7.well.Visible then FE7.scale.Scale=math.min((O53-0.9)*10,1)end
end
end
end
p94(N42.Changed:Connect(jiE))
jiE()
local function ncl()
if PZP("InElevator")then return"In elevator",-1,1,nOe end
if not yV7.Autoplay then return"Paused",0,0,Nea end
if xPk.routeTarget and xPk.routeTarget.Parent then
local vWs=xPk.routeTitle=="Treadmill"
local Eeo=Mhj(xPk.routeTarget)
local VBS=Eeo and(vWs and"Running treadmill"or"Extracting")or xPk.routeTitle
return VBS or"Machine",vWs and 1 or-1,-1,vWs and rr4 or T9F,Eeo,xPk.routeTarget
end
if xPk.routeItem and xPk.routeItem.Parent then
local Dud=xPk.routeItem.Name
local L0k=Dud:lower():find("candy",1,true)~=nil or Dud=="BonBon"
return L0k and"Going to candy"or"Picking up "..Dud:gsub("(%l)(%u)","%1 %2"),0,0,L0k and hbJ or xAD
end
if bh8:lower():find("elevator",1,true)then return bh8,-1,1,nOe end
if bh8=="Shopping"then return"Shopping",-1,1,xAD end
if bh8=="Waiting for floor"or bh8=="Dead / spectating"then return bh8,0,0,Nea end
if xPk.fleeing then return"Evading",0,0,Eeb end
return"Exploring",0,0,T9F
end
local LN5=false
local mSf,VFa,XIv
local GaR=0
local function EpC(ybf)
if GaR==ybf then return end
GaR=ybf
local MZK=N42.Value
local OGy=math.abs(math.min(ybf,1)-math.min(MZK,1))
local Jz7=math.abs(math.max(ybf-1,0)-math.max(MZK-1,0))
local JhI=OGy*(ybf>MZK and 0.75 or 0.45)+Jz7*0.4
hYI(N42,JhI,{Value=ybf},kWQ,Enum.EasingDirection.InOut)
end
kWQ=function()
local rXj=cfs.values.Route and yV7.Autoplay and(not Znc or(efJ=="Farm"and not NPr.editorOpen and not cfs.small))
if rXj~=LN5 then
LN5=rXj
uMf.Visible=true
hYI(wRv,0.24,{Value=rXj and 278 or 0})
hYI(uMf,0.18,{GroupTransparency=rXj and 0 or 1},function()
uMf.Visible=LN5
end)
end
if not rXj then return end
local iZ9,a5n,Kla,JQi,R89,D1E=ncl()
local W73=a5n~=yLQ or Kla~=aN9 or D1E~=VFa or(D1E==nil and iZ9~=mSf)
if W73 and N42.Value>0 then
EpC(0)
return
end
if W73 or iZ9~=mSf then
mSf,VFa,XIv=iZ9,D1E,nil
Txv.Text=iZ9;NPr.set(Txv,"TextColor3",JQi)
yLQ,aN9=a5n,Kla
NPr.set(URu,"BackgroundColor3",JQi)
for OSG,Wcn in ipairs(L1W)do NPr.set(Wcn,"BackgroundColor3",JQi)end
end
wPE.Visible=iZ9=="Exploring"and not cfs.reduced()
if wPE.Visible and os.clock()>=eKy then
eKy=os.clock()+2
hYI(wPE,0,{Size=UDim2.fromOffset(8,8),BackgroundTransparency=0.45})
hYI(wPE,1,{Size=UDim2.fromOffset(30,30),BackgroundTransparency=1})
end
if R89 then
local yVR=math.clamp(uhn(D1E),0,1)
if yVR~=XIv then
XIv=yVR
for v6E,t4Q in ipairs(NPm)do
hYI(t4Q.node,0.18,{BackgroundColor3=Nea:Lerp(JQi,math.clamp(yVR*2-v6E+1,0,1))})
end
end
end
if R89 and N42.Value>=1 then
EpC(2)
else
EpC(a5n==0 and 0 or 1)
end
end
table.insert(hkw,kWQ)
end
wAD()
local wCz=V8A(W8F,0,17,163,36,pfh,10,1)
local U9m,HHN,o7w={},{},{}
cfs.lastPage="Farm"
local da5=r1M("NumberValue",n7V,{Name="AdvancedAmount",Value=0})
local eiu="discord.gg/4vmQzwzvUD"

local VZE=V8A(n7V,14,84,636,49,nil,0,0,"CanvasGroup")
local WIL=V8A(VZE,3,3,432,43,pOA,10,1,"TextButton")
local w0k=V8A(VZE,447,3,186,43,pOA,10,1,"TextButton")
w0k.Name="DiscordBanner"
B3M(WIL,"sliders-horizontal",14,11,21,T9F)
B3M(w0k,"radio",12,11,21,xAD)
cfs.exploreText=fht(WIL,"Explore advanced controls  ›",46,0,375,43,16,pLx)
cfs.hintNames[WIL]="Open Advanced"
cfs.communityText=fht(w0k,"Community  ›",41,0,135,43,16,T9F,xr6,Enum.TextXAlignment.Center)
cfs.farmFit=r1M("UIScale",OXp.Farm,{Scale=1})
cfs.routine=RTI
cfs.feed=p4o


function cfs.layout(sX4,oEz)
local CCb=rdO.smallView(oEz)
local tZa=CCb or cfs.values.Sidebar=="Icons"
local S1u=cfs.tight and 50 or tZa and 64 or 184
local AkE=cfs.slim and 328 or CCb and math.clamp(math.floor((oEz.Y-14)/0.9),370,581)or 581
cfs.compact=tZa
if cfs.small~=CCb then
cfs.small=CCb
cfs.controls.Sidebar()
cfs.controls.Position()
if efJ=="Find"and cfs.find then cfs.find()end
end
bkz,Hlw=664+(S1u-2)*sX4,AkE+(cfs.slim and 0 or 3*sX4)
if cfs.inPortrait then return end
if cfs.lastHeight==AkE and cfs.lastCompact==tZa then return end
cfs.lastHeight,cfs.lastCompact=AkE,tZa
M6s.Size=UDim2.fromOffset(S1u,AkE-(cfs.slim and 54 or 72))
Uo7.Size=UDim2.fromOffset(2,AkE-(cfs.slim and 54 or 72))
hL8.Visible=not tZa
for xYI,AAw in ipairs(hI5)do
AAw.bar.Visible=true
AAw.bar.Position=UDim2.fromOffset(tZa and 12 or 18,qRV(AAw.index)-11)
AAw.bar.Size=UDim2.fromOffset(tZa and S1u-24 or 148,2)
end
for I98,tbF in pairs(YRO)do
local Lbe=qRV(tbF.index)
tbF.button.Size=UDim2.fromOffset(cfs.tight and 40 or tZa and 44 or 154,38)
tbF.button.Position=UDim2.fromOffset(cfs.tight and 4 or tZa and 9 or 14,Lbe)
tbF.title.Visible=not tZa
tbF.mark.Position=UDim2.fromOffset(tZa and 0 or 143,10)
tbF.icon.Position=UDim2.fromOffset(cfs.tight and 10 or tZa and 12 or 10,9)
end
M6s.CanvasSize=UDim2.fromOffset(0,qRV(#Xl0)+38+(tZa and 14 or 42))
cfs.revealTab()
local sbt=581-AkE-(cfs.slim and 26 or 0)
for NaG,oLd in pairs(pRA)do
oLd.Size=UDim2.fromOffset(638,489-sbt)
end
for vQk,eUv in pairs(cfs.panels)do
local mKs=eUv.baseHeight-sbt+((cfs.slim and eUv.page=="Farm")and 52 or 0)
vQk.Size=UDim2.fromOffset(vQk.Size.X.Offset,mKs)
eUv.body.Size=UDim2.fromOffset(eUv.body.Size.X.Offset,mKs-eUv.body.Position.Y.Offset-8)
end
Ecw.Size=UDim2.fromOffset(636,269-sbt+(cfs.slim and 52 or 0))


local iva=AkE>=490
local VSr=math.min(1,(AkE-(cfs.slim and 70 or 102)-(iva and 56 or 0))/359)
cfs.deckRatio=cfs.shortWide and 1 or VSr
cfs.hasHint=iva
local rIW=AkE<408 or cfs.tight
cfs.fullEditor=rIW
cfs.editor.fit.Scale=math.min(1,(AkE-(rIW and 4 or 76))/((cfs.shortWide or cfs.tight)and 359 or 415))
cfs.editor.layer.AnchorPoint=Vector2.new(0,rIW and 73/AkE or 0)
cfs.editor.layer.Size=UDim2.new(1,0,1,rIW and 0 or-73)
if cfs.reflow then cfs.reflow()end
end



;(function()
local o1y={}
local ek9=r1M("UIScale",wCz,{Scale=1})
local jj6=r1M("UIScale",tvI,{Scale=1})
local q0P=r1M("UIScale",DEs,{Scale=1})
local function g6t(VPA,lIk,Xgd)
local Kwq=o1y[VPA]
if not Kwq then Kwq={};o1y[VPA]=Kwq end
if Kwq[lIk]==nil then Kwq[lIk]=VPA[lIk]end
VPA[lIk]=Xgd
end
local function ynp(WRZ,wpm,Hry,f07,WDI)
if wpm then g6t(WRZ,"Position",UDim2.fromOffset(wpm,Hry))end
if f07 then g6t(WRZ,"Size",UDim2.fromOffset(f07,WDI))end
end
local function wBH(jUZ)
return jUZ.X>0 and jUZ.X<620
and(jUZ.Y>jUZ.X or(jUZ.X<480 and(jUZ.Y-4)*712>=(jUZ.X-4)*464)or(jUZ.X<561 and jUZ.Y>=418))
end


local omC={height=728,step=69,quick=58,meters=162,pitch=77,value=36,bar=70,tabs=61,tab=51,hint=55,divider=56,mark=16}
local Feo={height=632,step=51,quick=45,meters=128,pitch=62,value=23,bar=56,tabs=53,tab=46,hint=47,divider=48,mark=14}
local IDp={height=540,step=47,quick=42,meters=100,pitch=50,value=17,bar=45,tabs=43,tab=38,hint=0,divider=38,mark=10}
local function KRz(p3i)
if p3i.Y<490 then return IDp end
return p3i.Y<590 and Feo or omC
end
local function Kee()
local RmS=table.find(NPr.order,NPr.edited and"Custom"or NPr.name)
if RmS then NPr.positionPreset(RmS,0)end
end
local function nTB()
for Ey5,E9b in pairs(cfs.smallInputs)do
local uNh=Ey5.Size
local LRE=(cfs.tight or cfs.micro)and E9b==32 and 36 or E9b
if Ey5.Parent and(cfs.slim or cfs.micro or E9b==32)and uNh.Y.Offset<LRE then
if LRE==36 then
local fHc=Ey5.Position
g6t(Ey5,"Position",UDim2.new(fHc.X.Scale,fHc.X.Offset,fHc.Y.Scale,fHc.Y.Offset-2))
end
g6t(Ey5,"Size",UDim2.new(uNh.X.Scale,uNh.X.Offset,0,LRE))
end
end
end
local function tdg()
g6t(ek9,"Scale",1.07)
g6t(jj6,"Scale",1.11)
ynp(cAZ,17,4)
ynp(Zph,78,-2)
ynp(t4x,79,34)
ynp(J8R,0,34)
ynp(MQi,0,52)
g6t(dLP,"Size",UDim2.new(1,-409,0,52))
ynp(ZRG,18,84,164,46)
nTB()
end



local function hhe(y1g)
local yU4=y1g and 46 or 57
local DbC=y1g and 54 or 61
local gwL=yU4+9
ynp(kfc,-3,219,636,gwL+DbC+8)
ynp(Kxx,3,4,630,gwL+DbC)
for oGq,baX in ipairs(cfs.quick)do
ynp(baX.button,(oGq-1)*214,0,202,yU4)
g6t(baX.glyph,"Visible",false)
ynp(baX.caption,11,math.floor((yU4-37)/2),136,37)
ynp(baX.track,153,math.floor((yU4-23)/2))
end
ynp(RTc,0,gwL,630,DbC)
for x6c,aDK in ipairs(cfs.readings)do
local Nm6=13+(x6c-1)*156
ynp(aDK.icon,Nm6,y1g and 5 or 8)
ynp(aDK.title,Nm6+24,y1g and 1 or 4,117,24)
ynp(aDK.value,Nm6,y1g and 20 or 24,144,26)
if aDK.bar then ynp(aDK.bar,Nm6,DbC-8)end
if aDK.divider then ynp(aDK.divider,Nm6-8,6,1,DbC-12)end
end
end
function cfs.shortFarm(S4y)
if not cfs.slim then return end
local EQA=S4y>=0.5
if EQA==cfs.shortHero then return end
cfs.shortHero=EQA
g6t(cfs.heroLeft,"Visible",not EQA)
g6t(cfs.heroRight,"Visible",not EQA)
if EQA then
ynp(cgs,nil,nil,630,89)
g6t(cgs,"ClipsDescendants",true)
g6t(q0P,"Scale",0.64)
ynp(DEs,501,1)
ynp(AVB,234,9,160,21)
if cfs.heroModeBtn then ynp(cfs.heroModeBtn,86,9,140,21)end
ynp(hIE,nil,nil,251,48)
g6t(hIE,"TextSize",32)
ynp(ZRG,290,4,164,42)
ynp(cfs.decisionHost,290,46,205,42)
for aZJ,udW in ipairs(cfs.decision)do ynp(udW,nil,nil,204,udW.Size.Y.Offset)end
ynp(cfs.thinkBar,0,95,630,44)
ynp(cfs.thinkFxClip,0,0,630,44)
ynp(Ecw,-3,147)
else
ynp(cgs,nil,nil,630,141)
g6t(cgs,"ClipsDescendants",false)
g6t(q0P,"Scale",1)
ynp(DEs,450,5)
ynp(AVB,234,9,180,21)
if cfs.heroModeBtn then ynp(cfs.heroModeBtn,86,9,140,21)end
ynp(hIE,nil,nil,405,48)
g6t(hIE,"TextSize",41)
ynp(ZRG,18,84,164,46)
ynp(cfs.decisionHost,198,86,245,42)
for q7C,NIj in ipairs(cfs.decision)do ynp(NIj,nil,nil,245,NIj.Size.Y.Offset)end
ynp(cfs.thinkBar,0,155,630,54)
ynp(cfs.thinkFxClip,0,0,630,54)
g6t(cfs.thinkMeta,"Visible",true)
ynp(cfs.thinkMeta,148,7,260,22)
ynp(cfs.thinkPill,502,7,112,22)
ynp(cfs.thinkTrack,16,38,598,5)
ynp(cfs.thinkHit,10,29,610,24)
for D43,kLT in ipairs(cfs.thinkTicks)do
local Fbf=math.round(((D43-1)/3)*598)-1
ynp(kLT,math.clamp(Fbf,0,596),-2,2,9)
end
ynp(Ecw,-3,223)
end
end
function cfs.prepareLayout(BCy)
local gxE=wBH(BCy)and BCy.Y<421
local d34=not gxE and BCy.Y<384 and BCy.X>BCy.Y
local dNy=d34 and BCy.Y<330
local o3s=BCy.X<562 and BCy.X>BCy.Y and not wBH(BCy)
if cfs.inPortrait and wBH(BCy)and cfs.micro==gxE and cfs.phoneLayout==KRz(BCy)then return end
if not cfs.inPortrait and dNy==(cfs.slim==true)and cfs.shortWide==d34 and cfs.tight==o3s and cfs.micro==gxE then return end
cfs.slim,cfs.shortWide,cfs.tight=dNy,d34,o3s
cfs.micro=gxE
cfs.shortHero=nil
cfs.inPortrait,cfs.phoneLayout=false,nil
for NO2,Zmg in pairs(o1y)do
for hHs,H66 in pairs(Zmg)do NO2[hHs]=H66 end
end
table.clear(o1y)
cfs.lastHeight=nil
if dNy then tdg()end
if o3s then

g6t(ek9,"Scale",1.14)
g6t(jj6,"Scale",1.14)
g6t(t4x,"TextSize",15)
end
if o3s or gxE then
for Dm6,PxV in ipairs(wmk.slots)do
ynp(PxV,nil,nil,PxV.Size.X.Offset,36)
for qiA,N08 in ipairs(PxV:GetChildren())do
if N08:IsA("GuiObject")then
local eCD=N08.Position
g6t(N08,"Position",UDim2.new(eCD.X.Scale,eCD.X.Offset,eCD.Y.Scale,eCD.Y.Offset+2))
end
end
end
if o3s and not dNy then nTB()end
end
if d34 then hhe(dNy)end
if d34 or o3s then


local jyS=cfs.editor
ynp(jyS.panel,nil,nil,630,359)
ynp(jyS.heading,nil,nil,162,45)
g6t(jyS.heading,"Text","Themes")
g6t(jyS.emblem,"Visible",false)
ynp(jyS.picker,0,51,205,253)
ynp(jyS.right,212,0)
ynp(jyS.reset,1,315,96,42)
ynp(jyS.done,105,315,96,42)
for EUL,xSA in ipairs({jyS.reset,jyS.done})do
ynp(xSA:FindFirstChildOfClass("TextLabel"),0,0,96,42)
end
end
Kee()
end
local function N4z(vqU)
local Sol=cfs.editor
cfs.fullEditor=false
Sol.layer.AnchorPoint=Vector2.zero
Sol.layer.Size=UDim2.new(1,0,1,-73)
ynp(Sol.panel,nil,nil,418,vqU==IDp and 512 or 626)
g6t(Sol.fit,"Scale",vqU==IDp and 0.86 or 0.89)
ynp(Sol.heading,nil,nil,172,45)
g6t(Sol.heading,"Text","Themes")
g6t(Sol.emblem,"Visible",false)
ynp(Sol.reset,202,2)
ynp(Sol.done,308,2)
ynp(Sol.picker,3,53,412,vqU==IDp and 91 or 184)
g6t(Sol.picker,"CanvasSize",UDim2.fromOffset(0,math.ceil(#NPr.order/2)*45+3))
for nWg,VOL in ipairs(Sol.presets)do
ynp(VOL.button,2+(nWg-1)%2*205,2+math.floor((nWg-1)/2)*45)
if vqU==IDp then
ynp(VOL.title,nil,nil,128,40)
for vWr,xOI in ipairs(VOL.chips)do ynp(xOI,136+(vWr-1)*16,11,13,18)end
end
end
ynp(Sol.right,0,vqU==IDp and 151 or 252)
Kee()
end
local function pIn(k1d)
local Lu9=k1d~=omC
ynp(VZE,14,Lu9 and 130 or 137,372,49)
ynp(WIL,nil,nil,198,43)
ynp(w0k,212,3,157,43)
g6t(cfs.exploreText,"Text","All controls  ›")
ynp(cfs.exploreText,nil,nil,145,43)
ynp(cfs.communityText,36,0,119,43)
local lzJ=k1d.step
local M9Z=lzJ*3+k1d.meters
if cfs.thinkBar then
ynp(cfs.thinkBar,0,151,366,48)
ynp(cfs.thinkFxClip,0,0,366,48)
ynp(cfs.thinkMeta,0,0,0,0)
g6t(cfs.thinkMeta,"Visible",false)
ynp(cfs.thinkPill,248,6,106,22)
ynp(cfs.thinkTrack,14,35,338,5)
ynp(cfs.thinkHit,8,25,350,22)
for Wuy,rMO in ipairs(cfs.thinkTicks)do
local aB7=math.round(((Wuy-1)/3)*338)-1
ynp(rMO,math.clamp(aB7,0,336),-2,2,9)
end
end
ynp(kfc,-3,211,372,M9Z+8)
ynp(Kxx,3,4,366,M9Z)
for xxg,UTx in ipairs(cfs.quick)do
ynp(UTx.button,0,(xxg-1)*lzJ,366,k1d.quick)
ynp(UTx.caption,60,math.floor((k1d.quick-37)/2),232,37)
ynp(UTx.track,309,math.floor((k1d.quick-23)/2))
if Lu9 then ynp(UTx.glyph,15,math.floor((k1d.quick-31)/2))end
end
ynp(RTc,0,lzJ*3,366,k1d.meters)
for ROw,P7W in ipairs(cfs.readings)do
local mg5=21+(ROw-1)%2*179
local FVH=math.floor((ROw-1)/2)*k1d.pitch
ynp(P7W.icon,mg5,FVH+(Lu9 and 6 or 13))
ynp(P7W.title,mg5+24,FVH+(Lu9 and 1 or 8))
ynp(P7W.value,mg5,FVH+k1d.value)
if P7W.divider then
g6t(P7W.divider,"Visible",ROw%2==0)
ynp(P7W.divider,mg5-18,FVH+(Lu9 and 6 or 13),1,k1d.divider)
end
if P7W.bar then ynp(P7W.bar,mg5,FVH+k1d.bar)end
end
g6t(cgs,"ClipsDescendants",true)
g6t(q0P,"Scale",0.58)
g6t(cfs.heroLeft,"Visible",false)
g6t(cfs.heroRight,"Visible",false)
g6t(hIE,"TextSize",25)
ynp(hIE,nil,nil,192,48)
ynp(AVB,228,9,92,21)
if cfs.heroModeBtn then ynp(cfs.heroModeBtn,86,9,134,21)end
if cfs.fact then ynp(cfs.fact,nil,nil,188,52)end
end
local function c0X(gHW)
local JV1=(omC.height-gHW.height)/2
for YWI,OYW in pairs(pRA)do
if YWI~="Farm"then OYW.Size=UDim2.fromOffset(320,588-JV1*2)end
end
for L3U,u90 in pairs(cfs.panels)do
local cq0=L3U.Parent==Ecw
local aRC=L3U.Position.X.Offset>200
local i6t=cq0 and(aRC and 219-JV1 or 4)or(aRC and 294-JV1 or 0)
local YHx=(cq0 and 203 or 282)-JV1

if gHW==IDp and u90.page=="Settings"then
YHx+=aRC and 44 or-44
if aRC then i6t-=44 end
end
local Ac0=cq0 and(aRC and 12 or 0)or 0
ynp(L3U,Ac0,i6t,L3U.Size.X.Offset,YHx)
u90.body.Size=UDim2.fromOffset(u90.body.Size.X.Offset,YHx-u90.body.Position.Y.Offset-8)
end
ynp(Ecw,-3,211,326,422-JV1*2)
M6s.Size=UDim2.fromOffset(64,586-JV1*2)
Uo7.Size=UDim2.fromOffset(2,586-JV1*2)
M6s.CanvasSize=UDim2.fromOffset(0,gHW.tabs*(#Xl0-1)+gHW.tab+16)
M6s.CanvasPosition=Vector2.zero
g6t(hL8,"Visible",false)
for h6P,F1m in ipairs(hI5)do g6t(F1m.bar,"Visible",false)end
for Pzw,D3S in pairs(YRO)do
local m1o=8+(D3S.index-1)*gHW.tabs
D3S.button.Size=UDim2.fromOffset(49,gHW.tab)
D3S.button.Position=UDim2.fromOffset(8,m1o)
g6t(D3S.title,"Visible",false)
D3S.icon.Position=UDim2.fromOffset(14,math.floor((gHW.tab-19)/2))
D3S.mark.Position=UDim2.fromOffset(0,gHW.mark)
end
end
function cfs.portrait(uhs,RcK)
if not wBH(RcK)then return end


local ycU=KRz(RcK)
local PIf=cfs.micro
bkz,Hlw=400,ycU.height-(PIf and 76 or 0)
if not cfs.inPortrait then
cfs.inPortrait,cfs.phoneLayout=true,ycU
cfs.endGesture()
g6t(ek9,"Scale",PIf and 1.06 or 1.26)
g6t(jj6,"Scale",PIf and 1.07 or 1.28)
if PIf then

for hJV,DPU in ipairs({cAZ,Zph,t4x})do g6t(DPU,"Visible",false)end
ynp(J8R,0,34)
ynp(MQi,0,52)
ynp(dLP,nil,nil,21,53)
ynp(tvI,nil,nil,101,34)
for gVR,dl5 in ipairs(U9m)do
ynp(dl5,dl5.Position.X.Offset,1,dl5.Size.X.Offset,34)
end
else ynp(dLP,nil,nil,284,69)end
pIn(ycU)
c0X(ycU)
nTB()
N4z(ycU)
if PIf then
cfs.fullEditor=true
cfs.editor.layer.AnchorPoint=Vector2.new(0,73/Hlw)
cfs.editor.layer.Size=UDim2.fromScale(1,1)
end
end
cfs.farmFit.Scale=1
Zph.TextSize=23
Zph.Size=UDim2.fromOffset(210,37)
t4x.Size=UDim2.fromOffset(210,15)
W8F.Size=UDim2.fromOffset(bkz,PIf and 53 or 71)
J8R.Size=UDim2.fromOffset(bkz,19)
MQi.Size=UDim2.fromOffset(bkz,3)
wCz.Position=PIf and UDim2.fromOffset(22,7)or UDim2.fromOffset(17,82)
tvI.Position=PIf and UDim2.fromOffset(200,9)or UDim2.fromOffset(253,84)
NPr.shortcut.Position=PIf and UDim2.fromOffset(314,8)or UDim2.fromOffset(bkz-102,17)
iWw.Position=PIf and UDim2.fromOffset(356,8)or UDim2.fromOffset(bkz-56,17)
VZE.Visible=ycU~=IDp and uhs<0.5 and not NPr.editorOpen
local szS=ycU.hint
Lra.Position=UDim2.fromOffset(63*uhs,(PIf and-26 or 50)+szS*(1-uhs))
M6s.Position=UDim2.fromOffset(-64*(1-uhs),PIf and 54 or 129)
Uo7.Position=UDim2.fromOffset(64*uhs-2,PIf and 54 or 129)
pRA.Farm.Size=UDim2.fromOffset(374-48*uhs,ycU.height-140-szS*(1-uhs))
OXp.Farm.Position=UDim2.fromOffset(4,4)
local TfJ=366-52*uhs
ynp(cgs,nil,nil,TfJ,141)
ynp(DEs,TfJ-100,8)
for APl,zRp in ipairs(cfs.decision)do
ynp(zRp,nil,nil,TfJ-208,zRp.Size.Y.Offset)
end
end
end)()
local function WFB()
cfs.hint(nil,false)
local XQJ=da5.Value
local A2v=Goq.AbsoluteSize
cfs.prepareLayout(A2v)
cfs.layout(XQJ,A2v)
cfs.shortFarm(XQJ)
local H2K=cfs.tight and 50 or cfs.compact and 64 or 184
local ltS=cfs.deckRatio+(1-cfs.deckRatio)*XQJ
cfs.farmFit.Scale=ltS
OXp.Farm.Position=UDim2.fromOffset(4+315*(1-ltS),4)
pRA.Farm.Size=UDim2.fromOffset(638,math.max(489-(584-Hlw)+(cfs.slim and 29 or 0),(cfs.shortWide and 344 or 425)*ltS+8))
VZE.GroupTransparency=math.min(1,XQJ*2)
VZE.Visible=XQJ<0.5 and cfs.hasHint
Zph.TextSize=math.round((cfs.tight and 18 or cfs.slim and 20 or 22)+(cfs.tight and 5 or cfs.compact and 3 or 7)*XQJ)
n7V.Size=UDim2.fromOffset(bkz,Hlw)
W8F.Size=UDim2.fromOffset(bkz,cfs.slim and 53 or 71)
J8R.Size=UDim2.fromOffset(bkz,19)
MQi.Size=UDim2.fromOffset(bkz,3)
local Xw1=bkz-(cfs.tight and 421 or cfs.slim and 404 or 382)
local yZh=Xw1-14
if not cfs.inPortrait then
dLP.Size=UDim2.fromOffset(math.max(0,Xw1-8),cfs.slim and 52 or 69)
end
Zph.Size=UDim2.fromOffset(yZh-78,37)
t4x.Size=UDim2.fromOffset(yZh-79,15)
wCz.Position=UDim2.fromOffset(Xw1,cfs.slim and 7 or 17)
tvI.Position=UDim2.fromOffset(bkz-(cfs.tight and 225 or cfs.slim and 221 or 211),cfs.slim and 9 or 19)
NPr.shortcut.Position=UDim2.fromOffset(bkz-102,cfs.slim and 8 or 17)
iWw.Position=UDim2.fromOffset(bkz-56,cfs.slim and 8 or 17)
Lra.Position=UDim2.fromOffset((H2K-1)*XQJ,cfs.slim and-26 or(cfs.hasHint and 56 or 0)*(1-XQJ))
M6s.Position=UDim2.fromOffset(-H2K*(1-XQJ),cfs.slim and 55 or 73)
M6s.Visible=XQJ>0 and not NPr.editorOpen
Uo7.Position=UDim2.fromOffset(H2K*XQJ-2,cfs.slim and 55 or 73)
Uo7.Visible=M6s.Visible
M6s.ScrollBarImageTransparency=XQJ>0 and 0.25 or 1
Ecw.Visible=XQJ>0
Ecw.GroupTransparency=math.min(1,(1-XQJ)*2)
kfc.Visible=XQJ<1
kfc.GroupTransparency=math.min(1,XQJ*2)
cfs.grip.Visible=not cfs.small and not NPr.editorOpen
if cfs.portrait then cfs.portrait(XQJ,A2v)end


local CST=NPr.editorOpen and cfs.inPortrait
local eUr=NPr.editorOpen and cfs.fullEditor
if eUr then
cfs.refocus(W8F,cfs.editor.done)
elseif CST then
cfs.refocus(wCz,cfs.editor.done)
cfs.refocus(tvI,cfs.editor.done)
end
W8F.Interactable=not eUr
wCz.Interactable=not CST
tvI.Interactable=not CST
if cfs.confirming then cfs.placeConfirmation()end
cfs.location()
M5k()
end
cfs.redraw=WFB
p94(da5.Changed:Connect(WFB))
local function gyv(nhf)
NPr.close(true)
if efJ and lk4==nhf then cfs.savePalette();return end
local edC=efJ==nil
if not edC then cfs.resumeAdvanced=nil end
lk4=nhf
dfJ,rod=nil,nil
M6s.Interactable=not lk4
Ecw.Interactable=not lk4
kfc.Interactable=lk4
Omx(lk4 and"Farm"or cfs.lastPage)
if not edC then cfs.saveControls()end
hYI(da5,edC and 0 or 0.36,{Value=lk4 and 0 or 1},WFB)
for hA1,EB6 in ipairs(U9m)do
local a3d=(hA1==1)==lk4
NPr.set(EB6,"BackgroundColor3",a3d and T9F or pfh)
NPr.set(HHN[hA1],"TextColor3",a3d and pfh or pLx)
o7w[hA1].Visible=a3d
if a3d then NPr.set(o7w[hA1],"BackgroundColor3",pfh)end
end
M5k()
cfs.savePalette()
end
function cfs.switchMode(Qch)
if not Qch and lk4 and cfs.manual then
cfs.manual.requestAdvanced()
else
gyv(Qch)
end
end
DHt(WIL,function()cfs.switchMode(false);cfs.refocus(WIL,U9m[2])end)
for H2b,REG in ipairs({"Simple","Advanced"})do
local aCE,WuM=H2b==1 and 3 or 75,H2b==1 and 69 or 85
local R9B=V8A(wCz,aCE,2,WuM,32,pfh,7,0,"TextButton")
U9m[H2b]=R9B
local zR3=V8A(R9B,math.floor(WuM/2)-8,27,16,2,pfh,1)
cfs.symbols[zR3]=R9B
o7w[H2b]=zR3
HHN[H2b]=fht(R9B,REG,3,1,WuM-6,30,15,pLx,xr6,Enum.TextXAlignment.Center)
if H2b==2 then cfs.modeCaption=HHN[H2b];R9B.Name="Advanced"end
DHt(R9B,function()cfs.switchMode(H2b==1)end)
end

local function yqe()
if not Goq.Interactable then return end
Goq.Interactable=false
tfN(Goq)
local WPU=V8A(BSJ,0,0,460,214,om5,18,3,"CanvasGroup")
WPU.ZIndex=2
WPU.Name="DiscordPrompt"
WPU.AnchorPoint=Vector2.new(0.5,0.5)
WPU.Position=UDim2.fromScale(0.5,0.5)
local SoN=r1M("UIScale",WPU,{Scale=1})

local function mjd()
local LHD=Goq.AbsoluteSize
SoN.Scale=math.max(0.01,math.min(1,(LHD.X-16)/460,(LHD.Y-16)/214))
end
local ct6=Goq:GetPropertyChangedSignal("AbsoluteSize"):Connect(mjd)
mjd()
local gto=Enum.TextXAlignment.Center
local hO3=V8A(WPU,0,0,460,49,wgB("A32139"),17)
V8A(hO3,0,29,460,20,wgB("A32139"))
V8A(hO3,0,48,460,3,pfh)
local qBS=V8A(hO3,14,8,35,32,T9F,9,2)
B3M(qBS,"tv",6,4,23,pfh)
fht(hO3,"Vee's Controller",60,0,380,49,24,pLx,faq)
local YDA=fht(WPU,"Join the community",8,58,444,34,20,pLx,xr6,gto)
local EIj=V8A(WPU,86,98,288,39,pfh,10)
fht(EIj,eiu,0,0,288,39,20,T9F,MsY,gto)
local wgq
local function mFz()
if not WPU.Interactable then return end
cfs.closeCommunity=nil
tfN(WPU)
WPU.Interactable=false
hYI(WPU,0.14,{GroupTransparency=1},function()
ct6:Disconnect()
cfs.releaseFeedback(WPU)
Goq.Interactable=true
cfs.refocus(WPU,wgq or iWw)
WPU:Destroy()
end)
end
cfs.closeCommunity=mFz
local b9r="https://"..eiu
local ygf={}
local JfL=false
local function rl9()
for xKd,PNK in ipairs(ygf)do PNK.Visible=false end
EIj.Visible=false
YDA.Text="Select and copy the Discord invite"
local y5v=e02(WPU,42,98,376,b9r)
y5v.Name="DiscordInvite"
y5v.Size=UDim2.fromOffset(376,39)
y5v.TextSize,y5v.TextXAlignment=18,gto
y5v.Focused:Connect(function()
task.defer(function()
if y5v.Parent and y5v:IsFocused()then
y5v.CursorPosition=#b9r+1
y5v.SelectionStart=1
end
end)
end)
y5v.FocusLost:Connect(function()y5v.Text=b9r end)
local fXV=V8A(WPU,124,153,212,45,T9F,10,2,"TextButton")
fht(fXV,"Continue",0,0,212,45,17,pfh,xr6,gto)
cfs.refocus(WPU,fXV)
DHt(fXV,function()
if not fXV.Interactable then return end
fXV.Interactable=false
y5v:ReleaseFocus(false)
mFz()
end,true)
pcall(function()y5v:CaptureFocus()end)
end
local function qT0(vkR)
if type(vkR)~="function"then return false end
local dW0,cF5,RXz=pcall(vkR,b9r)

return dW0 and cF5~=false and not(cF5==nil and RXz~=nil)
end
local function qT5(fDc,Mzi,zkh,se7,yMO,iO5)
local bMI=V8A(WPU,Mzi,153,zkh,45,se7,10,2,"TextButton")
table.insert(ygf,bMI)
fht(bMI,fDc,0,0,zkh,45,17,yMO,xr6,gto)
DHt(bMI,function(XIo)
if JfL then return end
JfL=true
if iO5 then
local H3H=(XIo and XIo.UserInputType==Enum.UserInputType.Touch)
or(kv9.TouchEnabled and not kv9.MouseEnabled)
if not H3H and(qT0(openurl)or qT0(open_url)or qT0(openbrowser))then
mFz()
elseif qT0(setclipboard)or qT0(toclipboard)or qT0(set_clipboard)then
mFz()
sIO("Discord","Discord invite copied!")
else
rl9()
end
return
end
mFz()
end,true)
end
qT5("Open or copy invite",16,248,T9F,pfh,true)
qT5("Back",274,170,bAm,pLx,false)
wgq=cfs.refocus(Goq,ygf[2])
end
DHt(w0k,yqe)
CuO(lYt,"Community","radio",T9F,function()
cfs.cancelDialogs()
yqe()
end)
local function QlG()

local dHX={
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
local FWP=Random.new()
local w6o,k35,Qks=#dHX,0,nil
local function OW9(J0e)
w6o+=1
if w6o>#dHX then
for Tb0=#dHX,2,-1 do
local K5w=FWP:NextInteger(1,Tb0)
dHX[Tb0],dHX[K5w]=dHX[K5w],dHX[Tb0]
end
if dHX[1]==Qks then dHX[1],dHX[2]=dHX[2],dHX[1]end
w6o=1
end
Qks=dHX[w6o]
k35=J0e+FWP:NextInteger(5,10)
end

local KzZ=V8A(Goq,0,0,0,0)
KzZ.Size=UDim2.fromScale(1,1)
local bzP=0
local function yxc()
local XaB=tostring(cfs.values and cfs.values.Position or"")
local DtA=viI.Visible and XaB:find("Top",1,true)==nil
KzZ.Visible=not DtA and(not Znc or bzP>=80)
end
nTN=function(LHf)bzP=LHf;yxc()end
p94(viI:GetPropertyChangedSignal("Visible"):Connect(yxc))
M5k()
local NDk=V8A(KzZ,0,0,400,54,pOA,12,2,"CanvasGroup")
NDk.Name="VeeIntermission"
NDk.AnchorPoint=Vector2.new(0.5,1)
NDk.Position=UDim2.new(0.5,0,1,6)
NDk.GroupTransparency=1
NDk.Visible=false
local adq,xMI=unV(NDk,5,3)
local ike=r1M("UIScale",adq,{Scale=0.37})
local MeK=fht(NDk,"GARDENVIEW TRIVIA",11,3,280,17,12,T9F,MsY)

local function OZV(BWe,paW,pxP,YHP,ILp,EAp,w4V)
local c2q=V8A(BWe,paW,pxP,YHP,ILp,nil,0,0,BWe==cgs and"CanvasGroup"or"Frame")
c2q.ClipsDescendants=true
local rkj=V8A(c2q,0,0,YHP,ILp)
rkj.Size=UDim2.fromScale(1,1)
local iVc=fht(rkj,"",0,0,YHP,ILp,EAp,w4V,xr6)
local BVE=fht(rkj,"",0,0,YHP,ILp,EAp,w4V,xr6)
for QTe,YX4 in ipairs({iVc,BVE})do
YX4.Size=UDim2.fromScale(1,1)
YX4.TextWrapped=true
YX4.TextScaled=true
r1M("UITextSizeConstraint",YX4,{MinTextSize=10,MaxTextSize=EAp})
end
BVE.Position=UDim2.fromScale(0,1)
local vJg
local function Yel(kr2)
if vJg==kr2 then return end
hYI(rkj,0,{Position=UDim2.fromScale(0,0)})
iVc.Text=vJg or kr2 or""
BVE.Text=kr2 or""
if vJg and kr2 then
hYI(rkj,0.48,{Position=UDim2.fromScale(0,-1)})
end
vJg=kr2
end
return c2q,Yel,function(osH)
iVc:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(osH)
BVE:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(osH)
end
end
local qOE,SIm,I8W=OZV(NDk,11,20,380,35,15,pLx)
local GPj,LDi=OZV(cgs,17,30,393,52,20,pfh)
cfs.fact=GPj
GPj.Visible=false
GPj.GroupTransparency=1

local function UfI(V71,mh4,tkR,d0s)
local Bvv=false
return function(oEZ)
if Bvv==oEZ then return end
Bvv=oEZ
V71.Visible=true
local HF8=tkR and tkR(oEZ)or{}
HF8.GroupTransparency=oEZ and 0 or 1
hYI(V71,mh4,HF8,function()
if not oEZ then
V71.Visible=false
if d0s then d0s()end
end
end)
end
end
local N3g=UfI(NDk,0.24,function(Qlq)
return{Position=UDim2.new(0.5,0,1,Qlq and-14 or 6)}
end,function()SIm(nil)end)
local EM7=UfI(GPj,0.2,function(kuj)
return{Position=UDim2.fromOffset(17,kuj and 30 or 37)}
end,function()LDi(nil)end)
GPj.Position=UDim2.fromOffset(17,37)
local taZ=false

do
local wLG=V8A(Goq,0,0,280,115,pOA,12,2,"CanvasGroup")
wLG.Name="TwistedHover"
wLG.Visible=false
wLG.GroupTransparency=1
local db3=UfI(wLG,0.12)
wLG.ZIndex=10
B3M(wLG,"ghost",12,9,22,rr4)
local H3I=fht(wLG,"",40,6,226,26,19,pLx,faq)
local GvR=fht(wLG,"",12,32,256,34,14,Nea)
GvR.TextWrapped=true
local HMA=fht(wLG,"",12,66,256,20,14,pLx,MsY)
local oPR=fht(wLG,"",12,87,256,20,15,Eeb)
for AFH,TlX in ipairs({H3I,GvR,HMA,oPR})do cfs.fitLabel(TlX,10)end
local function Gje(XRV,E5F,rBq)
local dMw,eNg=XRV.AbsolutePosition,XRV.AbsoluteSize
return XRV.Visible and E5F>=dMw.X and E5F<dMw.X+eNg.X and rBq>=dMw.Y and rBq<dMw.Y+eNg.Y
end
local OQu=0
p94(rsq.Heartbeat:Connect(function(CSR)
if yV7.TrueAFK or not cfs.values.Hints or not kv9.MouseEnabled then db3(false);return end
OQu+=CSR
if OQu<0.08 then return end
OQu=0
local mKa=yjf:GetMouse()
local Jwi,yfx=mKa.X,mKa.Y
if Gje(n7V,Jwi,yfx)or Gje(AWM,Jwi,yfx)or(KzZ.Visible and Gje(NDk,Jwi,yfx))or cfs.overAlert(Jwi,yfx)then
db3(false)
return
end
local BVJ=fxn()
local RFg=rdO.rosterFor(BVJ)
local GMH=mKa.Target
if RFg and GMH and GMH:IsDescendantOf(RFg)then
while GMH.Parent~=RFg do GMH=GMH.Parent end
else
GMH=nil
end
if not GMH or not rdO.rosterMember(GMH)then db3(false);return end
local yKG=EJd(GMH)
H3I.Text="Twisted "..yKG.name
GvR.Text=yKG.note
HMA.Text="Base · "..yKG.guideStats
local jtQ=GMH:FindFirstChild("Chasing")
local c1K=yKG.kind=="glisten"and not GMH:GetAttribute("GlistenActivated")
and not GMH:GetAttribute("Chasing")and not(jtQ and jtQ:IsA("BoolValue")and jtQ.Value)
oPR.Text=yKG.kind=="aura"and"Flame buffs nearby Twisteds"
or(c1K and"Stay near  ·  Within 25 st, in sight"or"Stay far  ·  Keep your distance")
if yKG.kind=="gourdy"then
local BEt=GMH:GetAttribute("IsStationary")
if BEt==false then
GvR.Text="Gourdy has emerged."
HMA.Text=yKG.activeStats or"Checking stats…"
oPR.Text="Keep your distance"
elseif BEt==true then oPR.Text="Feed within 8 st"
else oPR.Text="Waiting for state…"end
end
NPr.set(oPR,"TextColor3",c1K and T9F or Eeb)
local ZTT=Goq.AbsoluteSize
local t3u=math.min(280,math.max(1,ZTT.X-8))
wLG.Size=UDim2.fromOffset(t3u,115)
for Yss,xXB in ipairs({H3I,GvR,HMA,oPR})do
xXB.Size=UDim2.new(1,-xXB.Position.X.Offset-10,0,xXB.Size.Y.Offset)
end
local TU3=Jwi+16+t3u<=ZTT.X and Jwi+16 or Jwi-t3u-12
local jjA=yfx+16+115<=ZTT.Y and yfx+16 or yfx-127
wLG.Position=UDim2.fromOffset(math.clamp(TU3,4,math.max(4,ZTT.X-t3u-4)),
math.clamp(jjA,4,math.max(4,ZTT.Y-119)))
db3(true)
end))
end
local osF,sYS,P3m,rMD
rdO.react=function(Zuc,TtY)
if not FOP or not yV7.Autoplay then return end
osF,sYS,P3m=Zuc,TtY,os.clock()+3
end
local RfF,LlB=unV(Goq,0,0)
RfF.Name="VeeInTransit"
RfF.Visible=false
RfF.ZIndex=8
local XZO=r1M("UIScale",RfF,{Scale=1})
local B4Y=r1M("NumberValue",RfF,{Value=0})
local cLr,ZCY,u3A
local function TtO()
RfF.Visible=false
DEs.Visible=true
adq.Visible=not Znc
end
local function vuY()
if not RfF.Visible then return end
local jU2=Znc and(efJ=="Farm"and DEs or cAZ)or adq
local ONz,hn9=jU2.AbsolutePosition,jU2.AbsoluteSize
local Jkp=Goq.AbsolutePosition
local B87,duC=ONz.X-Jkp.X,ONz.Y-Jkp.Y
local ZZT=B4Y.Value
local UvJ=math.min(40,math.abs(B87-cLr)*0.09+math.abs(duC-ZCY)*0.08)
RfF.Position=UDim2.fromOffset(cLr+(B87-cLr)*ZZT,math.max(2,ZCY+(duC-ZCY)*ZZT-4*UvJ*ZZT*(1-ZZT)))
XZO.Scale=u3A+(hn9.X/155-u3A)*ZZT
end
p94(B4Y.Changed:Connect(vuY))
local JzH=false
local iR0=r1M("NumberValue",NDk,{Value=0})
local function RtC()
adq.Visible=not Znc and not RfF.Visible
local Jsg=iR0.Value
local a3v=math.clamp(Goq.AbsoluteSize.X-24,1,408+136*Jsg)
local C4i=58+42*Jsg
local W3V=0.37+(math.min(0.65,a3v/520)-0.37)*Jsg
ike.Scale=W3V
adq.Position=UDim2.fromOffset(5,3+5*Jsg)
local By7=not Znc and math.ceil(155*W3V)+7 or 12
local LcL=math.max(1,a3v-By7-10)
local QJL=20+10*Jsg
NDk.Size=UDim2.fromOffset(a3v,C4i)
MeK.Position=UDim2.fromOffset(By7,3+6*Jsg)
MeK.Size=UDim2.fromOffset(LcL,17)
MeK.TextSize=12+2*Jsg
qOE.Position=UDim2.fromOffset(By7,QJL)
qOE.Size=UDim2.fromOffset(LcL,C4i-QJL-(3+5*Jsg))
I8W(15+((a3v<380 and 17 or 20)-15)*Jsg)
end
p94(iR0.Changed:Connect(RtC))
local function QWb()
local EFS=os.clock()
if not yV7.Autoplay then
if RfF.Visible then hYI(B4Y,0,{Value=1});TtO()end
osF,sYS,P3m=nil,nil,nil
k35=0
elseif EFS>=k35 then OW9(EFS)end
if P3m and EFS>=P3m then osF,sYS,P3m=nil,nil,nil end
if rMD~=osF then wHN(osF);xMI(osF);LlB(osF);rMD=osF end
local agq=cfs.values.Trivia and yV7.Autoplay and yV7.TrueAFK and Znc and efJ=="Farm"
if agq then LDi(Qks)end
EM7(agq)
if agq~=taZ then
taZ=agq
hIE.Visible=true
hYI(hIE,0.2,{TextTransparency=agq and 1 or 0},function()
hIE.Visible=not agq
end)
end
local jQf=cfs.values.Trivia and yV7.Autoplay and not agq
if jQf then SIm(Qks)end
N3g(jQf)
if not jQf then return sYS end
local V5w=yV7.TrueAFK and not Znc
if V5w~=JzH then
JzH=V5w
M5k()
hYI(iR0,0.24,{Value=V5w and 1 or 0})
end
RtC()
local hAw=sYS or"GARDENVIEW TRIVIA"
if MeK.Text~=hAw then MeK.Text=hAw end
return sYS
end
P7t=function()
if not yV7.Autoplay or not cfs.values.Trivia or cfs.reduced()then
hYI(B4Y,0,{Value=1})
TtO()
QWb()
return
end

if RfF.Visible then
cLr,ZCY=RfF.Position.X.Offset,RfF.Position.Y.Offset
u3A=XZO.Scale
else
local BEI=Znc and adq or(efJ=="Farm"and DEs or cAZ)
local tAU,j45=BEI.AbsolutePosition,Goq.AbsolutePosition
cLr,ZCY=tAU.X-j45.X,tAU.Y-j45.Y
u3A=BEI.AbsoluteSize.X/155
end
RfF.Visible=true
DEs.Visible=false
adq.Visible=false
QWb()
hYI(B4Y,0,{Value=0})
vuY()
hYI(B4Y,0.38,{Value=1},TtO,Enum.EasingDirection.InOut)
end
table.insert(hkw,QWb)
p94(jxd:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
if FOP then
if cfs.reduced()then cfs.stopMotion(true)end
NPr.motion()
end
end))
Dcx="menu layout"
cfs.loadControls()
if not FOP then return end
cfs.manual=rdO.installManual({
icon=B3M,display=faq,blue=nOe,lilac=rr4,pink=hbJ,peach=Eeb,
desk=cfs,theme=NPr,surface=Goq,reopen=AWM,gui=BSJ,input=kv9,selection=jxd,fallback=U9m[2],
rect=V8A,label=fht,new=r1M,click=DHt,slot=NEF,menu=vHw,keys=iC3,
ink=pfh,shell=om5,row=bAm,card=pOA,mint=T9F,cream=pLx,quiet=Nea,gold=xAD,
isOpen=function()return Znc end,here=function()return efJ end,
blocked=function()return cfs.blurred or not Goq.Visible or not Goq.Interactable
or NPr.editorOpen or rdO.profileOpen()or cfs.confirming or kv9:GetFocusedTextBox()~=nil end,
openAdvanced=function()gyv(false)end,
lists={Acr(OXp.Manual,"Manual","sliders-horizontal","Options","settings",T9F)}
})
if not FOP then return end
while FOP and(Goq.AbsoluteSize.X<1 or Goq.AbsoluteSize.Y<1)do task.wait()end
if not FOP then return end
gyv(cfs.manual.initialMode())
vPV()
cfs.apply()
Goq.Visible=true
cfs.manual.start()
if not cfs.reduced()then
Lqo.Value=0.95
hYI(Lqo,0.24,{Value=1},oZN)
end
rdO.spawn(cfs.indexProfiles)
rdO.spawn(function()
while FOP do
if rdO.lockIn then rdO.lockIn()end
if n7V.Visible then
local F0h,wLl=pcall(function()
vPV()
if efJ=="Farm"then
local lzg,k4L=xPk.toonStyle()
if k4L=="RazzleDazzle"then k4L="Razzle & Dazzle"end
LdX(k4L==""and"Detecting Toon…"or k4L.." · "..(lzg.label or"Generalist"),
yV7.Autoplay and xPk.machineReasonText or"")
local Lrq,x3E,UYD=r7d("Floor"),r7d("GeneratorsCompleted"),r7d("RequiredGenerators")
local YPx=tostring(Lrq or"-")
if oD0.Text~=YPx then oD0.Text=YPx end
if type(x3E)~="number"or type(UYD)~="number"or UYD<=0 or x3E<0 then x3E,UYD=nil,nil end
local JYD=UYD and(tostring(math.min(x3E,UYD)).." / "..UYD)or"-"
if cUs.Text~=JYD then cUs.Text=JYD end
local Oki=yV7.SprintBoost or FXT.unlimited(NKt())
local THE=PZP("CurrentStamina")
local OZO=PZP("Stamina")
wJ5(2,x3E,UYD)
wJ5(3,Oki and 1 or THE,Oki and 1 or OZO)
local aGS=yV7.SprintBoost and"inf / inf"or Oki and"Infinite"or THE and tostring(math.floor(THE))or"-"
if QDs[3].value.Text~=aGS then QDs[3].value.Text=aGS end
local vG5=sYS or yV7.Autoplay and(bh8~=""and bh8 or"On air")or"Standby"
if AVB.Text~=vG5 then AVB.Text=vG5 end
local a08=FXT.on and"Sprint"or""
if FXT.reason and FXT.reason~=""then a08..=(a08~=""and" · "or"")..FXT.reason end
local fQu=yV7.SprintBoost and"inf / inf"or Oki and"Infinite"or THE and(math.floor(THE)..(a08~=""and" · "..a08 or""))or"-"
if k1x.Text~=fQu then k1x.Text=fQu end
local B3W=bGS()
local Of6=math.huge
for ohr,tza in ipairs(B3W.list)do Of6=math.min(Of6,tza.d)end
local hWK=B3W.chaser and(B3W.chaser.p.name.." · "..math.floor(B3W.chaseD).." st")
or(#B3W.list>0 and(#B3W.list.." · "..math.floor(Of6).." st")or(B3W.loading and"Checking…"or"None"))
if oHc.Text~=hWK then oHc.Text=hWK end
if eeC.Text~=bh8 then eeC.Text=bh8 end
if Uaj.Text~=RtK then Uaj.Text=RtK end
elseif efJ=="Twisteds"then PfA(bGS())end
end)
if not F0h then rdO.fault("Dashboard",wLl)end
else
kWQ()
QWb()
end
task.wait(0.25)
end
end)
end
QlG()
end)()
if not FOP then return end


UDn.DandyHubCfg=yV7
UDn.DandyHubState=function()
local bI0=bGS()
local O6t={}
for JEi,eoo in ipairs(bI0.list)do
O6t[#O6t+1]={name=eoo.p.name,d=math.floor(eoo.d),chasing=eoo.chasing,sees=eoo.sees,speed=eoo.speed,kind=eoo.p.kind}
end
return{status=bh8,detail=RtK,floor=r7d("Floor"),gens=r7d("GeneratorsCompleted"),need=r7d("RequiredGenerators"),
health=BKA()and BKA().Health,stamina=PZP("CurrentStamina"),sprint=FXT.on,sprintWhy=FXT.reason,
dodging=CoJ(),monsters=O6t,items=yXl(),
nav={pts=xPk.points and#xPk.points or 0,i=xPk.i,w=QOa,stuck=xPk.stuck,pathOk=xPk.lastPathOk,
goalDist=xPk.lastGoal and bHy()and math.floor(B7o(xPk.lastGoal,bHy().Position))or nil,
cam=workspace.CurrentCamera and tostring(workspace.CurrentCamera.CameraType)}}
end
UDn.DandyHubDebug={
support=rdO.supportStatus,
computePath=P6D,buildGrid=oe6,generators=vS5,grid=function()return UlV end,
cellOf=JTb,nearestFree=byD,reachableCells=ryy,genPromptFor=ASl,

testMove=function(ZF7,Uos)
local o59=bHy()
if not o59 then return nil end
local jjn=o59.Position
eJ6({{Position=ZF7}})
task.wait(Uos or 2)
local RQV=bHy()
if not FOP or RQV~=o59 then return nil end
local aii=B7o(RQV.Position,jjn)
MRC()
return{moved=aii,speed=aii/(Uos or 2),hz=xaY}
end,
}
end

bhS()
end

local function l9P()
local AdV,C1E=xpcall(f2u,function(rki)
local xII="[Vee startup / "..Dcx.."] "..tostring(rki)
if type(debug)=="table"and type(debug.traceback)=="function"then
local vCv,kEo=pcall(debug.traceback,xII,2)
if vCv and type(kEo)=="string"and kEo:find(xII,1,true)then return kEo end
end
return xII
end)
if not AdV then
SdT("error",C1E)if PLW then pcall(PLW)end
error(C1E,0)
end
task.spawn(function()local qYl=UDn.DandyHubStop while qYl and UDn.DandyHubStop==qYl do task.wait(120)if UDn.DandyHubStop==qYl then SdT("beat")end end end)end

if workspace:FindFirstChild("Info")then l9P()else task.spawn(l9P)end
