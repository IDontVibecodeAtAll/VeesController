



if not game:IsLoaded()then
game.Loaded:Wait()
end



local jDo=function()end do local ayz=type(getgenv)=="function"and getgenv()or _G local TtF=(type(syn)=="table"and syn.request)or(type(http)=="table"and http.request)or http_request or request if type(TtF)=="function"and not(type(ayz)=="table"and ayz.VeesNoStats)then local hKr=game:GetService("HttpService")local rk8=hKr:GenerateGUID(false)local JMb="Unknown"pcall(function()local C06,CHO=identifyexecutor()JMb=tostring(C06)..(CHO and" "..tostring(CHO)or"")end)jDo=function(n9r,YtO)task.spawn(pcall,function()local EVG=game:GetService("Players").LocalPlayer TtF({Url="https://vees-stats.jacobsouthworth2.workers.dev/event",Method="POST",Headers={["Content-Type"]="application/json"},Body=hKr:JSONEncode({kind=n9r,session=rk8,executor=JMb:sub(1,40),version="2026.12.24",player=EVG and EVG.UserId,name=EVG and EVG.Name,live=game.PlaceId==16552821455,message=YtO and tostring(YtO):sub(1,300)or nil,}),})end)end jDo("start")pcall(function()local hpZ=debug.info(1,"s")if type(hpZ)~="string"or hpZ:sub(1,8)~="[string "then return end local bLg,f17=5,nil f17=game:GetService("ScriptContext").Error:Connect(function(AEO)if AEO:sub(1,#hpZ)~=hpZ then return end bLg-=1 jDo("error",AEO)if bLg<=0 then f17:Disconnect()end end)end)end end if game.PlaceId~=16552821455 then
local aJQ="Join a live Gardenview or Labs run, then run Vee’s Controller again."
local function AP7()
local eSN=game:GetService("Players")
local R6Q=eSN.LocalPlayer
if not R6Q then
eSN:GetPropertyChangedSignal("LocalPlayer"):Wait()
R6Q=eSN.LocalPlayer
end
local lra=R6Q and R6Q:WaitForChild("PlayerGui",10)
if not lra then warn(aJQ);return end
local OWp=lra:FindFirstChild("VeesControllerPlaceNotice")
if OWp then OWp:Destroy()end
local xm6=Instance.new("ScreenGui")
xm6.Name="VeesControllerPlaceNotice"
xm6.ResetOnSpawn=false
xm6.DisplayOrder=65
local unY=Instance.new("Frame")
unY.AnchorPoint=Vector2.new(0.5,0.5)
unY.Position=UDim2.fromScale(0.5,0.5)
unY.Size=UDim2.new(1,-24,0,204)
unY.BackgroundColor3=Color3.fromHex("10332D")
unY.BorderSizePixel=0
local ONc=Instance.new("UISizeConstraint")
ONc.MaxSize=Vector2.new(400,204)
ONc.Parent=unY
local function RvC(m2r,bO8)
local kyM=Instance.new("UICorner")
kyM.CornerRadius=UDim.new(0,bO8)
kyM.Parent=m2r
end
RvC(unY,16)
local function YVc(Wo0,yFN,bKU,NtK,ziB,F2L)
local xnO=Instance.new(Wo0)
xnO.BackgroundTransparency=1
xnO.Position=UDim2.fromOffset(16,yFN)
xnO.Size=UDim2.new(1,-32,0,bKU)
xnO.Font=Enum.Font.BuilderSansBold
xnO.TextSize=ziB
xnO.TextColor3=Color3.fromHex(F2L)
xnO.TextWrapped=true
xnO.Text=NtK
xnO.Parent=unY
return xnO
end
YVc("TextLabel",10,26,"Vee’s Controller",16,"92E6B8")
local j8n=game.PlaceId==16116270224
YVc("TextLabel",36,32,j8n and"You’re in the lobby"or"Wrong place",23,"FFF9E9").Font=Enum.Font.FredokaOne
YVc("TextLabel",68,68,aJQ,16,"FFF9E9")
local WyL=YVc("TextButton",144,44,"Got it",18,"081E1A")
WyL.BackgroundColor3=Color3.fromHex("92E6B8")
WyL.BackgroundTransparency=0
WyL.BorderSizePixel=0
RvC(WyL,10)
WyL.Activated:Connect(function()xm6:Destroy()end)
unY.Parent=xm6
xm6.Parent=lra
end
task.spawn(function()
local u6K,AJn=pcall(AP7)
if not u6K then warn(aJQ,AJn)end
end)
return
end



if not CTN_OBFUSCATED then
CTN_NO_VIRTUALIZE=function(uz2)return uz2 end
end

local kf0


local kp2="session"
local function on4()
local function fcy(crm)
return type(crm)=="table"and(type(table.isfrozen)~="function"or not table.isfrozen(crm))
end
if type(getgenv)=="function"then
local So3,esr=pcall(getgenv)
if So3 and fcy(esr)then return esr end
end
if fcy(_G)then return _G end
return{},true
end
local QJt,PfC=on4()
local function iCn()
local eZZ=QJt.DandyHubStop
if type(eZZ)=="function"then
local k42,OJC=pcall(eZZ)
if not k42 then error("Previous session could not stop: "..tostring(OJC),0)end


if QJt.DandyHubStop==eZZ then
local S73=os.clock()+5
repeat
task.wait(0.05)
until QJt.DandyHubStop~=eZZ or os.clock()>=S73
if QJt.DandyHubStop==eZZ then error("Previous settings save is still pending. Retry after it finishes.",0)end
end

if QJt.DandyHubStop then return end
end
kp2="services"

local vDQ=game:GetService("Players")
local XDc=game:GetService("RunService")
local Qzo=game:GetService("TweenService")
local hMZ=game:GetService("ReplicatedStorage")
local HPP=game:GetService("CollectionService")
local rC7
pcall(function()rC7=game:GetService("VirtualInputManager")end)

local YTT=vDQ.LocalPlayer

local Xgl={
Autoplay=QJt.DandyHubBootAuto==true,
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

local iQW=true
local JJO={}
local GkJ="Idle"
local q4F=""
local function W1w(mJW)
if iQW then JJO[#JJO+1]=mJW else mJW:Disconnect()end
return mJW
end
local function c9A()return setmetatable({},{__mode="k"})end
local z4p={workers=c9A(),held={},generation=0}
z4p.defaults=table.clone(Xgl)
z4p.defaults.Autoplay=false

z4p.support={}
do
local cBY=z4p.support
local function kDn(DVu,meZ)
local I9N,Q5y=pcall(function()return DVu[meZ]end)
if I9N and type(Q5y)=="function"then return Q5y end
end
cBY.key=kDn(rC7,"SendKeyEvent")
cBY.mouse=kDn(rC7,"SendMouseButtonEvent")
cBY.files=type(readfile)=="function"and type(writefile)=="function"and type(listfiles)=="function"
and type(makefolder)=="function"and type(delfile)=="function"
cBY.power=type(setfpscap)=="function"and type(getfpscap)=="function"and kDn(XDc,"Set3dRenderingEnabled")~=nil
function z4p.fault(X0w,by1)
cBY.error=X0w.." · "..tostring(by1):sub(1,130)
cBY.untilTime=os.clock()+10
end
function z4p.supportStatus()
if cBY.error and os.clock()<cBY.untilTime then return"ERROR",cBY.error end
if not cBY.key and not cBY.esp and not cBY.mouse and not cBY.power then
return"GUI ONLY","Only the interface is available."
end
local lt9={}
if not cBY.key or cBY.keyboardFailed then table.insert(lt9,"keyboard")end
if not cBY.mouse or cBY.mouseFailed then table.insert(lt9,"mouse")end
if not cBY.esp then table.insert(lt9,"overlays")end
if not cBY.files then table.insert(lt9,"profiles")end
if not cBY.power then table.insert(lt9,"low power")end
if#lt9>0 then return"PARTIAL","Unavailable · "..table.concat(lt9,", ")end
return"FULL","Keyboard, mouse, overlays, profiles and low power APIs detected."
end
function z4p.sendKey(...)
if not cBY.key then return false end
local XJt,kfo=pcall(cBY.key,rC7,...)
if not XJt then
z4p.fault("Keyboard",kfo)
cBY.keyboardFailed=true
Xgl.Autoplay=false
elseif select(1,...)then
cBY.keyboardFailed=false
end
return XJt
end
function z4p.sendMouse(...)
if not cBY.mouse then return false end
local ujB,ym0=pcall(cBY.mouse,rC7,...)
if not ujB then z4p.fault("Mouse",ym0)end
cBY.mouseFailed=not ujB
return ujB
end
end
function z4p.spawn(JRF)
if not iQW then return end
local lKj=coroutine.create(JRF)
z4p.workers[lKj]=true
task.spawn(lKj)
return lKj
end
function z4p.cancel(SqU)
if SqU and coroutine.status(SqU)=="suspended"then pcall(task.cancel,SqU)end
end
z4p.react=function()end
local Ym1=function()return false end
local uQz={applied=false,cap=nil}
z4p.input=game:GetService("UserInputService")
z4p.stop=function()
if not iQW then return end
iQW=false


local vs5
local function s89(or7,cSb,...)
if not cSb then return end
local CqB,auS=pcall(cSb,...)
if not CqB and not vs5 then vs5=or7.." · "..tostring(auS)end
end
if z4p.waitingForPlayer then s89("Player wait",function()z4p.waitingForPlayer:Fire()end)end
s89("HUD",function()if z4p.stopLockIn then z4p.stopLockIn()end end)
s89("Manual",z4p.stopManual)
s89("Interface",z4p.stopDesk,true)
s89("Motion",z4p.stopThemeMotion)
s89("Lighting",function()if z4p.setFullbright then z4p.setFullbright(false)end end)
s89("Walls",z4p.clearWalls)
s89("Travel",z4p.cancelTrip)
for DkC in pairs(z4p.workers)do s89("Worker",z4p.cancel,DkC)end
for PPH,KdP in ipairs(JJO)do s89("Connection",function()KdP:Disconnect()end)end
table.clear(JJO)
if z4p.moveBound then s89("Movement",XDc.UnbindFromRenderStep,XDc,"DandyHubMove")end
if z4p.cameraBound then s89("Camera",XDc.UnbindFromRenderStep,XDc,"DandyHubCamera")end
s89("Boost",z4p.resetBoost)
s89("Trinkets",z4p.clearTrinkets)
s89("Stamina",z4p.restoreStamina)
s89("Inputs",z4p.releaseInputs)
s89("Power",uQz.restore)
if z4p.gui then s89("Menu",function()z4p.gui:Destroy()end)end
if z4p.espFolder then s89("Overlays",function()z4p.espFolder:Destroy()end)end


s89("Manual saves",z4p.flushManual)
s89("Preferences",z4p.flushDesk)
if z4p.owner and(z4p.writers or 0)==0 then s89("Session",function()z4p.owner:Destroy()end)end
if QJt.DandyHubStop==z4p.stop then
QJt.DandyHubMenu,QJt.DandyHubState,QJt.DandyHubDebug=nil,nil,nil
QJt.DandyHubCfg=nil


z4p.draining=(z4p.writers or 0)>0
if not z4p.draining then QJt.DandyHubStop=nil end
end
if vs5 then warn("[Vee's Controller] Cleanup · "..vs5)end
end
kf0=z4p.stop
QJt.DandyHubStop=z4p.stop
kp2="waiting for player"
if not YTT then

local Gv6=Instance.new("BindableEvent")
z4p.waitingForPlayer=Gv6
local j5k=vDQ:GetPropertyChangedSignal("LocalPlayer"):Connect(function()Gv6:Fire()end)
while iQW and not YTT do
Gv6.Event:Wait()
YTT=vDQ.LocalPlayer
end
j5k:Disconnect()
z4p.waitingForPlayer=nil
Gv6:Destroy()
if not iQW then return end
end


if PfC then
local Abr=YTT:FindFirstChildOfClass("PlayerGui")
if YTT:FindFirstChild("VeesControllerSession")or(Abr and
(Abr:FindFirstChild("VeesController")or Abr:FindFirstChild("VeesControllerWaiting")))then
z4p.stop()
return
end
local wKf=Instance.new("Folder")
z4p.owner=wKf
wKf.Name,wKf.Parent="VeesControllerSession",YTT
end
kp2="waiting for floor"
local Fsb=workspace:FindFirstChild("Info")
if not Fsb then

while iQW and not Fsb do
local eLz=YTT:FindFirstChildOfClass("PlayerGui")
if eLz and(not z4p.gui or z4p.gui.Parent~=eLz)then
if z4p.gui then z4p.gui:Destroy()end
local Fum=Instance.new("ScreenGui")
z4p.gui=Fum
Fum.Name,Fum.ResetOnSpawn,Fum.DisplayOrder="VeesControllerWaiting",false,65
local Hz4=Instance.new("TextLabel")
Hz4.Size=UDim2.new(1,-24,0,38)
local Ffc=Instance.new("UISizeConstraint")
Ffc.MaxSize,Ffc.Parent=Vector2.new(292,38),Hz4
Hz4.AnchorPoint=Vector2.new(0.5,0)
Hz4.Position=UDim2.new(0.5,0,0,12)
Hz4.BackgroundColor3=Color3.fromHex("10332D")
Hz4.TextColor3=Color3.fromHex("FFF9E9")
Hz4.Font,Hz4.TextSize=Enum.Font.BuilderSansBold,15
Hz4.Text="Vee’s Controller  ·  Waiting for game…"
Hz4.BorderSizePixel,Hz4.Parent=0,Fum
local pYU=Instance.new("UICorner")
pYU.CornerRadius,pYU.Parent=UDim.new(0,12),Hz4
Fum.Parent=eLz
end
Fsb=workspace:WaitForChild("Info",1)
end
if not iQW then return end
if z4p.gui then z4p.gui:Destroy()z4p.gui=nil end
end


local function VDX()return YTT.Character end
local function ABZ()local zIE=VDX()return zIE and zIE:FindFirstChildOfClass("Humanoid")end
local function DgA()local R6O=VDX()return R6O and R6O:FindFirstChild("HumanoidRootPart")end
local function nwt()local hX8=ABZ()return hX8~=nil and hX8.Health>0 end
local function Uhl()return workspace:FindFirstChild("InGamePlayers")end
local function lzw()local x1T=Uhl()return x1T and x1T:GetChildren()or{}end
local SW6,qMA,W4N


function z4p.rosterMember(g6N)
if not g6N:IsA("Model")or g6N.Name=="FakeCapsule"or g6N:GetAttribute("GigiHoardProp")
or g6N:GetAttribute("IsBlotHand")then return false end
if not z4p.knownRig or z4p.knownRig(g6N.Name)then return true end
local sUB=g6N:FindFirstChild("Chasing")
if sUB and sUB:IsA("BoolValue")then return true end
local yM0=g6N:FindFirstChild("ChasingValue")
return(yM0 and yM0:IsA("ObjectValue"))or type(g6N:GetAttribute("Chasing"))=="boolean"
end
function z4p.rosterFor(Svc)
if not Svc then return end
if Svc==SW6 and qMA and qMA.Parent==Svc and qMA.Name=="Monsters"then
return qMA
end
return Svc:FindFirstChild("Monsters")
end


function z4p.rosterQuality(vxu)
local jhI=vxu:FindFirstChildOfClass("Model")
if not jhI then return 0 end
local YiV=0
if z4p.rosterMember(jhI)then
local mCy=jhI:FindFirstChild("HumanoidRootPart")
if mCy and mCy:IsA("BasePart")then return 2 end
if jhI:FindFirstChildWhichIsA("BasePart",true)then YiV=1 end
end
for yIX,qGo in ipairs(vxu:GetChildren())do
if qGo~=jhI and z4p.rosterMember(qGo)then
local Jmr=qGo:FindFirstChild("HumanoidRootPart")
if Jmr and Jmr:IsA("BasePart")then return 2 end
if YiV==0 and qGo:FindFirstChildWhichIsA("BasePart",true)then YiV=1 end
end
end
return YiV
end
local function S3p()
local RSM=workspace:FindFirstChild("CurrentRoom")
if not RSM then SW6,qMA=nil,nil return nil end
local gTf=-1
if SW6 and SW6.Parent==RSM and qMA and qMA.Parent==SW6
and qMA.Name=="Monsters"then
if os.clock()<W4N then return SW6 end
W4N=os.clock()+0.25
gTf=z4p.rosterQuality(qMA)
if gTf==2 then return SW6 end
else SW6,qMA=nil,nil end
local Q92,nWW
for Jqt,FBc in ipairs(RSM:GetChildren())do
local yYJ=FBc:FindFirstChild("Monsters")
if yYJ then
local Zg7=yYJ==qMA and gTf or z4p.rosterQuality(yYJ)
if Zg7>gTf or gTf==0 then
SW6,qMA,W4N,gTf=FBc,yYJ,os.clock()+0.25,Zg7
end
if gTf==2 then break end

for Wk8,Pyx in ipairs(FBc:GetChildren())do
if Pyx~=yYJ and Pyx~=qMA and Pyx.Name=="Monsters"then
local hqD=z4p.rosterQuality(Pyx)
if hqD>gTf then
SW6,qMA,W4N,gTf=FBc,Pyx,os.clock()+0.25,hqD
if gTf==2 then return FBc end
end
end
end
end
if not Q92 and FBc:FindFirstChild("Generators")then Q92=FBc end
if not nWW and FBc:IsA("Model")then nWW=FBc end
end
return SW6 or Q92 or nWW
end
local function m5e(pGf)
if not Fsb or Fsb.Parent~=workspace then Fsb=workspace:FindFirstChild("Info")end
if not pGf then return Fsb end
local gOP=Fsb and Fsb:FindFirstChild(pGf)
return gOP and gOP.Value
end
local function xKN(zXf)
local Wxs=VDX()
local DHj=Wxs and Wxs:FindFirstChild("Stats")
local yYT=DHj and DHj:FindFirstChild(zXf)
return yYT and yYT.Value
end
local function TDG(IBl)
if IBl:IsA("BasePart")then return IBl.Position end
if IBl:IsA("Model")then return IBl:GetPivot().Position end
if IBl:IsA("Attachment")then return IBl.WorldPosition end
local G4j=IBl:FindFirstChildWhichIsA("BasePart",true)
return G4j and G4j.Position
end
local function a8g(DaN)return Vector3.new(DaN.X,0,DaN.Z)end
local function stH(iVU,XRV)
local CnU,Fcj=iVU.X-XRV.X,iVU.Z-XRV.Z
return math.sqrt(CnU*CnU+Fcj*Fcj)
end

local RdY,eIn,YsH,QWj=0,-1,{},false
W1w(XDc.Heartbeat:Connect(function()RdY+=1 end))
local function YWp()
if eIn==RdY then return YsH end
local CDe=S3p()
local O65=z4p.rosterFor(CDe)
local x5L={}
QWj=not O65
for Xz3,QLB in ipairs(O65 and O65:GetChildren()or{})do
if not z4p.rosterMember(QLB)then continue end
local D3B=QLB:FindFirstChild("HumanoidRootPart")
if D3B and D3B:IsA("BasePart")then
x5L[#x5L+1]=QLB
elseif not QWj then

QWj=true
end
end
eIn,YsH=RdY,x5L
return x5L
end
local function A2O(DUo)
local HEY=DUo:FindFirstChild("HumanoidRootPart")
return HEY and HEY:IsA("BasePart")and HEY.Position or DUo:GetPivot().Position
end

local function M47(DdQ)
local GZw=DdQ and DdQ:FindFirstChild("Stats")
local ERG,KlM=GZw and GZw:FindFirstChild("Stealth"),GZw and GZw:FindFirstChild("StealthModifier")
local xq8=(ERG and ERG.Value or 10)*(KlM and KlM.Value or 1)
return math.clamp(10/math.max(xq8,1),0.6,1.5)
end


local dEI
do
local zlI,zV4=-1,{}
dEI=function()
if zlI==RdY then return zV4 end
local FTy,g6F={},VDX()
for irM,BDp in ipairs(lzw())do
local KWI=BDp:FindFirstChildOfClass("Humanoid")
if BDp~=g6F and KWI and KWI.Health>0 then FTy[#FTy+1]={pos=BDp:GetPivot().Position,x=M47(BDp)}end
end
zlI,zV4=RdY,FTy
return FTy
end
end
local function bQl()
local AzL={}
for wUV,uSW in ipairs(dEI())do AzL[wUV]=uSW.pos end
return AzL
end

local function qZs(hva)
local diN=math.huge
for Lco,FBo in ipairs(dEI())do
diN=math.min(diN,stH(FBo.pos,hva)/FBo.x)
end
return diN
end
local function c3Z(Rsk)
local y8G=math.huge
for Jxm,tQV in ipairs(YWp())do y8G=math.min(y8G,stH(A2O(tQV),Rsk))end
return y8G
end



kp2="input"
local yN0={
SkillCheckTap=Enum.KeyCode.Space,Sprint=Enum.KeyCode.LeftShift,Interact=Enum.KeyCode.E,
GeneratorStop=Enum.KeyCode.E,Item1=Enum.KeyCode.One,Item2=Enum.KeyCode.Two,
Item3=Enum.KeyCode.Three,Item4=Enum.KeyCode.Four,UseAbility=Enum.KeyCode.F,
}
pcall(function()
local EHa=require(hMZ.SharedUtils.InputService)
if type(EHa.GetBoundKeyCode)~="function"then return end
z4p.manualReserved=function(cIv)
for h6R,ak0 in pairs(yN0)do
local tY3,q3P=pcall(EHa.GetBoundKeyCode,EHa,h6R,"Keyboard")
if not tY3 or typeof(q3P)~="EnumItem"or q3P==Enum.KeyCode.Unknown then q3P=ak0 end
if q3P==cIv then return true end
end
return false
end
for wa8 in pairs(yN0)do
local f2y,DVr=pcall(EHa.GetBoundKeyCode,EHa,wa8,"Keyboard")
if f2y and typeof(DVr)=="EnumItem"then yN0[wa8]=DVr end
end
end)
if not iQW then return end


local function xco(KI1,t7U,NRo)
if not iQW or(KI1 and z4p.input:GetFocusedTextBox())then return end
NRo=NRo or"sprint"
local UhC=z4p.held[t7U]
if KI1 then
if not UhC then
if not z4p.sendKey(true,t7U,false,game)then return end
UhC={}
z4p.held[t7U]=UhC
end
UhC[NRo]=true
elseif UhC and UhC[NRo]then
UhC[NRo]=nil
if not next(UhC)then
z4p.held[t7U]=nil
z4p.sendKey(false,t7U,false,game)
end
end
end
function z4p.releaseInputs()
for wWV in pairs(z4p.held)do z4p.sendKey(false,wWV,false,game)end
table.clear(z4p.held)
local JV7=z4p.mouse
z4p.mouse=nil
if JV7 then z4p.sendMouse(JV7.X,JV7.Y,0,false,game,1)end
end
local function mep(Aua,H2s)
local PoB={}
xco(true,Aua,PoB)
task.delay(H2s or(0.03+math.random()*0.04),xco,false,Aua,PoB)
end
local function ROF()mep(yN0.SkillCheckTap)end
local function O9z(ew2)
if not iQW or not Xgl.Autoplay then return end
local xWz={}
xco(true,yN0.Interact,xWz)
task.wait((tonumber(ew2)or 0)+0.06+math.random()*0.05)
xco(false,yN0.Interact,xWz)
end
local function ROB(wIC)
if not iQW or z4p.mouse or z4p.input:GetFocusedTextBox()then return end
local tdz=wIC.AbsolutePosition+wIC.AbsoluteSize/2
local vL3=game:GetService("GuiService"):GetGuiInset()
local NGe=wIC:FindFirstAncestorWhichIsA("ScreenGui")
if NGe and NGe.IgnoreGuiInset then vL3=Vector2.zero end
local UY9={X=tdz.X+vL3.X,Y=tdz.Y+vL3.Y}
if not z4p.sendMouse(UY9.X,UY9.Y,0,true,game,1)then return end
z4p.mouse=UY9
task.wait(0.05)
if z4p.mouse==UY9 then
z4p.mouse=nil
z4p.sendMouse(UY9.X,UY9.Y,0,false,game,1)
end
end
local eyi,I6D=false,0
local function gBJ(p9J)
if p9J==eyi then return end
eyi,I6D=p9J,os.clock()
xco(p9J,yN0.Sprint)
end


W1w(XDc.Heartbeat:Connect(function()
if eyi and os.clock()-I6D>0.6 and xKN("HoldingSprint")==false then
eyi=false
xco(false,yN0.Sprint)
end
end))


local ASx=function()return{}end
local P76=function()return{}end

local G23=0
local function Qkw()return os.clock()<G23 end



local OSA={points=nil,i=1,heading=nil,stuck=0,bumps={}}

OSA.isLabs=function()
local FeT=m5e()
return FeT~=nil and FeT:GetAttribute("Labs")==true
end


do
local HgZ,RbR=0,false
OSA.inElevator=function(Ele,a7d)
local tw9=workspace:FindFirstChild("Elevators")
local gK0=tw9 and tw9:FindFirstChild("Elevator")
local nou=gK0 and gK0:FindFirstChild("ElevatorHitBox")
if not(nou and nou:IsA("BasePart"))then return false end
local T2n=a7d or 4
local SHu=nou.CFrame:PointToObjectSpace(Vector3.new(Ele.X,nou.Position.Y,Ele.Z))
return math.abs(SHu.X)<=nou.Size.X*0.5+T2n and math.abs(SHu.Z)<=nou.Size.Z*0.5+T2n
end
OSA.inClosedElevator=function(KTb)
local D0J=workspace:FindFirstChild("Elevators")
local q0F=D0J and D0J:FindFirstChild("Elevator")
local jeR=q0F and q0F:FindFirstChild("ElevatorHitBox")
if not(jeR and jeR:IsA("BasePart"))then return false end

local FvB,NwO=m5e("GeneratorsCompleted"),m5e("RequiredGenerators")
local dD0=type(FvB)=="number"and type(NwO)=="number"and NwO>0 and FvB>=NwO
if not dD0 then
return OSA.inElevator(KTb,6)
end
if os.clock()-HgZ>0.5 then
HgZ=os.clock()
local RoP,CbQ=q0F:FindFirstChild("ElevatorDoor"),q0F:FindFirstChild("Positions")
local H9q,Vu6=CbQ and CbQ:FindFirstChild("DoorOpen"),CbQ and CbQ:FindFirstChild("DoorClose")
if RoP and RoP:IsA("Model")and H9q and Vu6 then
local DLW=RoP:GetPivot().Position
RbR=(DLW-Vu6.Position).Magnitude<(DLW-H9q.Position).Magnitude
else
RbR=false
end
end
if not RbR then return false end
return OSA.inElevator(KTb,2)
end
end


OSA.blockPart=function(tIs,kOP,ywO)
local VBP,hmY=kOP.Size/2,kOP.CFrame
local N1E=math.abs(hmY.RightVector.X)*VBP.X+math.abs(hmY.UpVector.X)*VBP.Y+math.abs(hmY.LookVector.X)*VBP.Z
local f9z=math.abs(hmY.RightVector.Z)*VBP.X+math.abs(hmY.UpVector.Z)*VBP.Y+math.abs(hmY.LookVector.Z)*VBP.Z
if N1E>40 or f9z>40 then return 0 end
local Jtk,T4B=0,1.5
local a0B=math.max(0,math.floor((kOP.Position.X-N1E-T4B-tIs.minX)/ywO))
local I1g=math.min(tIs.w-1,math.ceil((kOP.Position.X+N1E+T4B-tIs.minX)/ywO))
local g0I=math.max(0,math.floor((kOP.Position.Z-f9z-T4B-tIs.minZ)/ywO))
local biq=math.min(tIs.h-1,math.ceil((kOP.Position.Z+f9z+T4B-tIs.minZ)/ywO))
for v6V=a0B,I1g do
for Rjk=g0I,biq do
local Max=hmY:PointToObjectSpace(Vector3.new(tIs.minX+v6V*ywO,kOP.Position.Y,tIs.minZ+Rjk*ywO))
if math.abs(Max.X)<=VBP.X+T4B and math.abs(Max.Z)<=VBP.Z+T4B then
local Kgp=Rjk*tIs.w+v6V
if not tIs.solid[Kgp]then tIs.solid[Kgp]=true Jtk+=1 end
end
end
end
return Jtk
end



local KTF,Ws0,AzR=2,3,1.7
local dXE
local is1={DoorHitbox=1,ElevatorHitBox=1,ForceZone=1,MonsterBlocker=1,SpawnZones=1,InvisWall=1,DoorVisible=1}


local function ddm()
local Cvp={}
local j0z=workspace:FindFirstChild("Elevators")
local M1Q=j0z and j0z:FindFirstChild("Elevator")
if not M1Q then return Cvp end
for PUR,Ttb in ipairs({"ElevatorDoor","TrapDoorL","TrapDoorR"})do
local cZi=M1Q:FindFirstChild(Ttb)
if cZi then
if cZi:IsA("BasePart")then Cvp[cZi]=true end
for bfF,fNn in ipairs(cZi:GetDescendants())do Cvp[fNn]=true end
end
end
return Cvp
end



local AsB={}
local function S5N(c3c)
local fM2=c3c.CollisionGroup
local sP7=AsB[fM2]
if sP7==nil then
local W28,eqn=pcall(game:GetService("PhysicsService").CollisionGroupsAreCollidable,game:GetService("PhysicsService"),fM2,"Player")
sP7=not W28 or eqn==true
AsB[fM2]=sP7
end
return sP7
end


do
local i6T,C6c=-1,0
OSA.searchSlice=CTN_NO_VIRTUALIZE(function(ejN,CcO)
local LAY,lZr=z4p.generation,Xgl.Autoplay
local TpH=RdY
local q9E=CcO and CcO.revision
if RdY~=i6T then i6T,C6c=RdY,os.clock()end
return function()
local NU6=os.clock()
if RdY~=i6T then i6T,C6c=RdY,NU6 end
local x6l=math.clamp(tonumber(Xgl.ThinkBudgetMs)or 14,4,20)*0.001
local KQF=NU6-C6c>=(OSA.noPfs and(x6l*1.25)or x6l)
if KQF then
task.wait()
if RdY~=i6T then i6T,C6c=RdY,os.clock()end
end
if KQF or RdY~=TpH then
TpH=RdY
if not ejN.Parent or S3p()~=ejN then return false end
end
return iQW and LAY==z4p.generation and lZr==Xgl.Autoplay
and(not CcO or(dXE==CcO and CcO.revision==q9E))
end
end)
end
local function XP2(yYx,n9L,EEe,xPs)
if not n9L then return true end
local AJ0=n9L:FindFirstChild("Monsters")
for ncP,wJw in ipairs(n9L:GetDescendants())do
if ncP%64==0 and not xPs()then return false end
if wJw:IsA("BasePart")and wJw.CanCollide and not is1[wJw.Name]and not EEe[wJw]and S5N(wJw)
and not(AJ0 and wJw:IsDescendantOf(AJ0))then
yYx[#yYx+1]=wJw
end
end
return true
end





local lkW=2.6
local Q12=CTN_NO_VIRTUALIZE(function()
local Hsi,B9y=S3p(),DgA()
if not(Hsi and B9y)then return nil end
local VIC=B9y.Position.Y-3
local BKw,pu4={},ddm()


local G8t=workspace:FindFirstChild("Elevators")
local N4k=G8t and G8t:FindFirstChild("Elevator")
if N4k then
for BWj,XgG in ipairs({"TrapDoorL","TrapDoorR"})do
local Wi3=N4k:FindFirstChild(XgG)
if Wi3 then
if Wi3:IsA("BasePart")then pu4[Wi3]=nil end
for IGn,pQk in ipairs(Wi3:GetDescendants())do pu4[pQk]=nil end
end
end
end
local jvx=OSA.searchSlice(Hsi)
if not XP2(BKw,Hsi,pu4,jvx)
or not XP2(BKw,workspace:FindFirstChild("Borders"),pu4,jvx)
or not XP2(BKw,workspace:FindFirstChild("Elevators"),pu4,jvx)then return nil end
local qxx,M3c=B9y.Position.X-40,B9y.Position.Z-40
local I0T,ciO=B9y.Position.X+40,B9y.Position.Z+40



local nHA,Hbd,GCO=AzR,Ws0,5.5



do
local jUj=ABZ()
if jUj and jUj.HipHeight>0 then lkW=math.clamp(jUj.HipHeight+0.35,1.2,2.6)end
end
do
local KI4=VDX()
local u3R,ztp,l2Z=pcall(function()return KI4:GetBoundingBox()end)
if u3R and l2Z then
nHA=math.clamp(math.max(l2Z.X,l2Z.Z)/2*0.9+0.1,AzR,2.2)
Hbd=nHA+1.3
GCO=math.clamp(l2Z.Y+0.3,5.5,9)
end
end
local db0={}
for AqD,HF6 in ipairs(BKw)do
if AqD%32==0 and not jvx()then return nil end
local DsJ=HF6.Size/2
local Lca=HF6.CFrame
local HjU=math.abs(Lca.RightVector.X)*DsJ.X+math.abs(Lca.UpVector.X)*DsJ.Y+math.abs(Lca.LookVector.X)*DsJ.Z
local xii=math.abs(Lca.RightVector.Y)*DsJ.X+math.abs(Lca.UpVector.Y)*DsJ.Y+math.abs(Lca.LookVector.Y)*DsJ.Z
local Lqm=math.abs(Lca.RightVector.Z)*DsJ.X+math.abs(Lca.UpVector.Z)*DsJ.Y+math.abs(Lca.LookVector.Z)*DsJ.Z
if HF6.Position.Y+xii>VIC-14 and HF6.Position.Y-xii<VIC+20 and HjU<400 and Lqm<400 then
db0[#db0+1]={p=HF6,rx=HjU,ry=xii,rz=Lqm,half=DsJ}
qxx,I0T=math.min(qxx,HF6.Position.X-HjU),math.max(I0T,HF6.Position.X+HjU)
M3c,ciO=math.min(M3c,HF6.Position.Z-Lqm),math.max(ciO,HF6.Position.Z+Lqm)
end
end
local Q7U={room=Hsi,minX=qxx-4,minZ=M3c-4,y=B9y.Position.Y,solid={},soft={},gy={},hazard={}}
Q7U.w=math.ceil((I0T-qxx+8)/KTF)
Q7U.h=math.ceil((ciO-M3c+8)/KTF)


local zTh=RaycastParams.new()
zTh.FilterType=Enum.RaycastFilterType.Include
zTh.FilterDescendantsInstances=BKw
local izA,FK7=VIC+14,VIC-14
local BT9,k7l={},{}
local qgJ=0
for GXZ=0,Q7U.h-1 do
for nJV=0,Q7U.w-1 do
local FfH=GXZ*Q7U.w+nJV
local C2L,xm2=Q7U.minX+nJV*KTF,Q7U.minZ+GXZ*KTF
local JUc=izA
for pNW=1,4 do
local CbF=workspace:Raycast(Vector3.new(C2L,JUc,xm2),Vector3.new(0,FK7-JUc,0),zTh)
if not CbF then break end
if CbF.Position.Y>VIC+10 or CbF.Normal.Y<0.55 then
JUc=CbF.Position.Y-0.05
else
Q7U.gy[FfH],BT9[FfH]=CbF.Position.Y,CbF.Instance
k7l[CbF.Instance]=true
break
end
end
if not Q7U.gy[FfH]then Q7U.solid[FfH]=true end
qgJ+=1
if qgJ%32==0 and not jvx()then return nil end
end
end


for wUq,cK5 in ipairs(db0)do
local RYt=cK5.p
local WlA=k7l[RYt]and cK5.rx>=KTF*2 and cK5.rz>=KTF*2
if not WlA then
local Me4=RYt.CFrame
local gSs=math.floor((RYt.Position.X-cK5.rx-Hbd-Q7U.minX)/KTF)
local jGH=math.ceil((RYt.Position.X+cK5.rx+Hbd-Q7U.minX)/KTF)
local JH9=math.floor((RYt.Position.Z-cK5.rz-Hbd-Q7U.minZ)/KTF)
local V9r=math.ceil((RYt.Position.Z+cK5.rz+Hbd-Q7U.minZ)/KTF)
local zuo,ose=RYt.Position.Y-cK5.ry,RYt.Position.Y+cK5.ry
for vjz=math.max(0,gSs),math.min(Q7U.w-1,jGH)do
for bM3=math.max(0,JH9),math.min(Q7U.h-1,V9r)do
local aeQ=bM3*Q7U.w+vjz
qgJ+=1
if qgJ%128==0 and not jvx()then return nil end
local Iov=Q7U.gy[aeQ]
if Iov and BT9[aeQ]~=RYt and ose>Iov+1.2 and zuo<Iov+GCO then
local WiZ=Me4:PointToObjectSpace(Vector3.new(Q7U.minX+vjz*KTF,RYt.Position.Y,Q7U.minZ+bM3*KTF))
local JxX,HaY=math.abs(WiZ.X)-cK5.half.X,math.abs(WiZ.Z)-cK5.half.Z
if JxX<=nHA and HaY<=nHA then
Q7U.solid[aeQ]=true
elseif JxX<=Hbd and HaY<=Hbd then
Q7U.soft[aeQ]=true
end
end
end
end
end
if wUq%32==0 and not jvx()then return nil end
end
if not jvx()then return nil end

do
local iaB=math.clamp(math.round((B9y.Position.X-Q7U.minX)/KTF),0,Q7U.w-1)
local DYU=math.clamp(math.round((B9y.Position.Z-Q7U.minZ)/KTF),0,Q7U.h-1)
local XDO=DYU*Q7U.w+iaB
if not Q7U.gy[XDO]then
Q7U.gy[XDO]=VIC
Q7U.solid[XDO]=nil
end
end
Q7U.count=#db0
Q7U.built=os.clock()


local ah6=OSA.learnedWalls
if ah6 and ah6.room==Hsi then
for Eco,RjG in ipairs(ah6.list)do

local cS5=math.clamp(math.round((RjG.X-Q7U.minX)/KTF),0,Q7U.w-1)
local b3q=math.clamp(math.round((RjG.Z-Q7U.minZ)/KTF),0,Q7U.h-1)
local LSI=b3q*Q7U.w+cS5
if not Q7U.solid[LSI]then Q7U.solid[LSI]=true Q7U.learned=(Q7U.learned or 0)+1 end
end
for TfE in pairs(ah6.parts or{})do
if TfE.Parent then Q7U.learned=(Q7U.learned or 0)+OSA.blockPart(Q7U,TfE,KTF)end
end
end
local v81=OSA.pocketMemory
if v81 and v81.room==Hsi then
Q7U.chasePockets={}
for VV0,Fgj in ipairs(v81.cells)do
local Cx5,ppc=math.round((Fgj.X-Q7U.minX)/KTF),math.round((Fgj.Z-Q7U.minZ)/KTF)
local e4k=ppc*Q7U.w+Cx5
if Cx5>=0 and Cx5<Q7U.w and ppc>=0 and ppc<Q7U.h and Q7U.gy[e4k]and math.abs(Q7U.gy[e4k]-Fgj.Y)<=lkW then
Q7U.chasePockets[e4k]=true
end
end
end
dXE=Q7U
return Q7U
end)

local function va7(Xof,YfD)
return math.clamp(math.round((YfD.X-Xof.minX)/KTF),0,Xof.w-1),math.clamp(math.round((YfD.Z-Xof.minZ)/KTF),0,Xof.h-1)
end
local function Cyo(nH8,wOH,Oxb)
return Vector3.new(nH8.minX+(wOH%nH8.w)*KTF,(nH8.gy[wOH]or nH8.y-3)+(Oxb or 3),nH8.minZ+(wOH//nH8.w)*KTF)
end
local function urN(KWi,XU2,kGR)
local MDm,CDr=KWi.gy[XU2],KWi.gy[kGR]
return MDm~=nil and CDr~=nil and math.abs(MDm-CDr)<=lkW
end

local function vRw(FHy,EeB,htU,i10)
local AQY,GYo
local X3t,sGC,W8S,e0Z=FHy.w,FHy.h,FHy.solid,FHy.gy
for ZK2=0,14 do
for gUj=-ZK2,ZK2 do


local rcK=(gUj==-ZK2 or gUj==ZK2)and 1 or 2*ZK2
for m4m=-ZK2,ZK2,rcK do
local t2q,AHb=EeB+gUj,htU+m4m
local cxR=AHb*X3t+t2q
if t2q>=0 and AHb>=0 and t2q<X3t and AHb<sGC and not W8S[cxR]and e0Z[cxR]then
if not i10 or math.abs(e0Z[cxR]-i10)<=5 then return t2q,AHb end
if not AQY then AQY,GYo=t2q,AHb end
end
end
end
end
return AQY,GYo
end
local function MfC(gzw,uMP,Yqq,arj,VEB)
if next(OSA.blotHands)and OSA.handBlocked(Cyo(gzw,Yqq*gzw.w+uMP),Cyo(gzw,VEB*gzw.w+arj),1.5)then return false end
local avA=math.max(math.abs(arj-uMP),math.abs(VEB-Yqq))*2
local lRR=gzw.soft[Yqq*gzw.w+uMP]or gzw.soft[VEB*gzw.w+arj]
local VwJ=gzw.hazard[Yqq*gzw.w+uMP]or gzw.hazard[VEB*gzw.w+arj]
local UWm=Yqq*gzw.w+uMP
for zFw=0,avA do
local wH9=avA==0 and 0 or zFw/avA
local SeG,c49=math.round(uMP+(arj-uMP)*wH9),math.round(Yqq+(VEB-Yqq)*wH9)
local T2U=c49*gzw.w+SeG
if gzw.solid[T2U]or(not lRR and gzw.soft[T2U])or(not VwJ and gzw.hazard[T2U])then return false end
if T2U~=UWm then
local aJB,W7d=UWm%gzw.w,UWm//gzw.w
if gzw.solid[W7d*gzw.w+SeG]or gzw.solid[c49*gzw.w+aJB]or not urN(gzw,UWm,T2U)then return false end
end
UWm=T2U
end
return true
end





local G1j=CTN_NO_VIRTUALIZE(function(PYH)
local Ykp=DgA()
if not Ykp then return nil end
local uBs,kJ7=vRw(PYH,va7(PYH,Ykp.Position))
if not uBs then return nil end
local dW1,BaR,Ip6,bnw=PYH.w,PYH.h,PYH.solid,PYH.gy
local EMj=kJ7*dW1+uBs
if PYH.reach and PYH.reach[EMj]then return PYH.reach end
local lTw,Z5U=OSA.searchSlice(PYH.room,PYH),0
local ZyO,rn2,hmV={[EMj]=true},{EMj},1
while hmV>0 do
Z5U+=1
if Z5U%128==0 and not lTw()then return nil end
local Jl2=rn2[hmV]
rn2[hmV]=nil
hmV-=1
local LaT,WAS,acT=Jl2%dW1,Jl2//dW1,bnw[Jl2]
for gve=1,4 do
local Csm,zLN=LaT+(gve==1 and 1 or gve==2 and-1 or 0),WAS+(gve==3 and 1 or gve==4 and-1 or 0)
local RhO=zLN*dW1+Csm
if Csm>=0 and zLN>=0 and Csm<dW1 and zLN<BaR and not Ip6[RhO]and not ZyO[RhO]then
local ckg=bnw[RhO]
if acT and ckg and math.abs(acT-ckg)<=lkW then
ZyO[RhO]=true
hmV+=1
rn2[hmV]=RhO
end
end
end
end
PYH.reach=ZyO
return ZyO
end)


local function yWx(Oa9,aym)
local jxH,LdH={},0
local baw=HPP:GetTagged("IchorPuddleZone")
for QVb,Npx in ipairs(P76())do baw[#baw+1]=Npx end
for qqO,Ew9 in ipairs(baw)do
if Ew9:IsA("BasePart")and Ew9.Parent then
local kcg=Ew9.Size/2
local JiB=math.abs(Ew9.CFrame.RightVector.X)*kcg.X+math.abs(Ew9.CFrame.LookVector.X)*kcg.Z+2.5
local jbh=math.abs(Ew9.CFrame.RightVector.Z)*kcg.X+math.abs(Ew9.CFrame.LookVector.Z)*kcg.Z+2.5
local ge4,tNT=va7(Oa9,Ew9.Position-Vector3.new(JiB,0,jbh))
local UUg,SC1=va7(Oa9,Ew9.Position+Vector3.new(JiB,0,jbh))
for vuF=ge4,UUg do
for Gd0=tNT,SC1 do
LdH+=1
if LdH%64==0 and not aym()then return false end
local qKv=Ew9.CFrame:PointToObjectSpace(Vector3.new(Oa9.minX+vuF*KTF,Ew9.Position.Y,Oa9.minZ+Gd0*KTF))
if math.abs(qKv.X)<=kcg.X+2.5 and math.abs(qKv.Z)<=kcg.Z+2.5 then
jxH[Gd0*Oa9.w+vuF]=true
end
end
end
end
end
Oa9.hazard=jxH
return true
end

local uXv={{1,0,1},{-1,0,1},{0,1,1},{0,-1,1},{1,1,1.414},{1,-1,1.414},{-1,1,1.414},{-1,-1,1.414}}
local K8P=CTN_NO_VIRTUALIZE(function(noX)
local UEh=DgA()
if not(UEh and noX)then return nil end
local pFz=dXE
if not pFz or pFz.room~=S3p()or not pFz.room.Parent or math.abs(UEh.Position.Y-pFz.y)>20 then pFz=Q12()end
if not pFz then return nil end


local EGA=OSA.searchSlice(pFz.room,pFz)
local dNs,kLE=os.clock(),OSA.dangerScale or 1
if not pFz.hazardAt or dNs-pFz.hazardAt>0.5 then
if not yWx(pFz,EGA)then return nil end
dNs=os.clock()
pFz.hazardAt=dNs
end
if not pFz.dangerAt or dNs-pFz.dangerAt>0.15 or pFz.dangerScale~=kLE then


local b8C={}
for L6U,CNh in ipairs(ASx())do
b8C[#b8C+1]={(CNh[1]-pFz.minX)/KTF,(CNh[2]-pFz.minZ)/KTF,CNh[3]/KTF,CNh[4]*kLE}
end
pFz.srcs,pFz.dcache,pFz.dangerAt,pFz.dangerScale=b8C,{},dNs,kLE
end
local NQd,f5T=vRw(pFz,va7(pFz,UEh.Position))
local OO1,eBH=va7(pFz,noX)
local yvr,YQj=vRw(pFz,OO1,eBH,noX.Y-3)
if not(NQd and yvr)then return nil end
local epM,GaI,OQn,bNt,nTp,Yne=pFz.w,pFz.h,pFz.solid,pFz.soft,pFz.hazard,pFz.gy
local t5a,OlI=f5T*epM+NQd,YQj*epM+yvr
local yWT=OSA.thinkDepth and OSA.thinkDepth()or 3
local xqO=({1.65,1.4,1.28,1.1})[yWT]or 1.28
local r3C=({1400,2600,4200,7000})[yWT]or 4200
pFz.pCache=pFz.pCache or{}
local TtY=t5a*1048576+OlI
local kE7=pFz.pCache[TtY]
if kE7 and dNs-kE7.at<0.25 and kE7.dat==pFz.dangerAt and kE7.d==yWT then
return kE7.pts
end
local bNm,xpd,JT3=pFz.srcs,pFz.dcache,#pFz.srcs
local VDp=OSA.handZones()
local aV0=#VDp>0
local Ifs,guK=pFz.minX,pFz.minZ
local function c9D(qs1,nH4,JkG)
local iH2=xpd[qs1]
if iH2 then return iH2 end
iH2=0
for zjW=1,JT3 do
local cwb=bNm[zjW]
local duk,PM2=nH4-cwb[1],JkG-cwb[2]
local KjU,jb6=duk*duk+PM2*PM2,cwb[3]
local LuX=jb6*jb6
if KjU<LuX then iH2+=jb6*(1-KjU/LuX)*cwb[4]end
end
xpd[qs1]=iH2
return iH2
end

local UaA,WmW,ush={[t5a]=0},{},{}
local kJp,wSI,zFq={0},{t5a},1
local Xin,v7c=false,0
while zFq>0 do
if v7c%48==0 and not EGA()then return nil end
v7c+=1
if v7c>r3C then break end
local VSC=wSI[1]
local Etk,SUL=kJp[zFq],wSI[zFq]
kJp[zFq],wSI[zFq]=nil,nil
zFq-=1
if zFq>0 then
local wAv=1
while true do
local aMb=wAv*2
if aMb>zFq then break end
if aMb<zFq and kJp[aMb+1]<kJp[aMb]then aMb+=1 end
if kJp[aMb]>=Etk then break end
kJp[wAv],wSI[wAv]=kJp[aMb],wSI[aMb]
wAv=aMb
end
kJp[wAv],wSI[wAv]=Etk,SUL
end
if VSC==OlI then Xin=true break end
if not ush[VSC]then
ush[VSC]=true
local SNl,OaW,RtB,LHi=VSC%epM,VSC//epM,Yne[VSC],UaA[VSC]
for ceL=1,8 do
local di0=uXv[ceL]
local DlJ,aEB=SNl+di0[1],OaW+di0[2]
if DlJ>=0 and aEB>=0 and DlJ<epM and aEB<GaI then
local mQE=aEB*epM+DlJ
local GUP=Yne[mQE]
if not ush[mQE]and not OQn[mQE]and not OQn[OaW*epM+DlJ]and not OQn[aEB*epM+SNl]
and RtB and GUP and math.abs(RtB-GUP)<=lkW then
if aV0 then
local XPh,Jo0=Ifs+DlJ*KTF,guK+aEB*KTF
local flr=false
for ZYG=1,#VDp do
local tYa=VDp[ZYG]
local Aq1=tYa.radius+4
local N8w,o2U=XPh-tYa.pos.X,Jo0-tYa.pos.Z
if N8w*N8w+o2U*o2U<=Aq1*Aq1 then flr=true break end
end
if flr and OSA.handBlocked(Cyo(pFz,VSC),Cyo(pFz,mQE),1.5)then continue end
end
local Gb1=LHi+di0[3]+c9D(mQE,DlJ,aEB)+(bNt[mQE]and 4 or 0)+(nTp[mQE]and 30 or 0)
if Gb1<(UaA[mQE]or math.huge)then
UaA[mQE],WmW[mQE]=Gb1,VSC

local u21,q80=math.abs(DlJ-yvr),math.abs(aEB-YQj)
local Fsf=Gb1+(u21>q80 and u21+0.414*q80 or q80+0.414*u21)*xqO
zFq+=1
local Ux6=zFq
while Ux6>1 do
local kmo=Ux6//2
if kJp[kmo]<=Fsf then break end
kJp[Ux6],wSI[Ux6]=kJp[kmo],wSI[kmo]
Ux6=kmo
end
kJp[Ux6],wSI[Ux6]=Fsf,mQE
end
end
end
end
end
end
if not Xin then
if os.clock()-(pFz.built or 0)>5 then dXE=nil end
return nil
end
local GgE,sFb={},OlI
while sFb do GgE[#GgE+1]=sFb sFb=WmW[sFb]end
local wmN=#GgE
for Xw8=1,wmN//2 do GgE[Xw8],GgE[wmN+1-Xw8]=GgE[wmN+1-Xw8],GgE[Xw8]end



local fkf,gFF={{Position=Cyo(pFz,t5a)}},1
while gFF<wmN do
local HGm=math.min(wmN,gFF+50)
local LeC,RGS=GgE[gFF]%epM,GgE[gFF]//epM


while HGm>gFF+1 do
if(HGm-gFF)%5==0 and not EGA()then return nil end
local dqn,lvu=GgE[HGm]%epM,GgE[HGm]//epM
if MfC(pFz,LeC,RGS,dqn,lvu)then
local Og1=math.max(math.abs(dqn-LeC),math.abs(lvu-RGS))
local LAF=UaA[GgE[HGm]]-UaA[GgE[gFF]]-(HGm-gFF)+0.1
for CEF=1,Og1 do
local xGN,xbJ=math.round(LeC+(dqn-LeC)*CEF/Og1),math.round(RGS+(lvu-RGS)*CEF/Og1)
LAF-=c9D(xbJ*epM+xGN,xGN,xbJ)
if LAF<0 then break end
end
if LAF>=0 then break end
end
HGm-=1
end
fkf[#fkf+1]={Position=Cyo(pFz,GgE[HGm])}
gFF=HGm
end
if pFz.pCache then
pFz.pCacheN=(pFz.pCacheN or 0)+1
if pFz.pCacheN>=96 then
table.clear(pFz.pCache)
pFz.pCacheN=1
end
pFz.pCache[TtY]={at=dNs,dat=pFz.dangerAt,d=yWT,pts=fkf}
end
return fkf
end)




local K5t={}
do
local Fal,BYA=0,0
function OSA.cachePath(liD,K20,Cn2)
local XRP=os.clock()
if XRP>=BYA or Fal>=128 then
Fal=0
for T9v,D3M in pairs(K5t)do
if XRP-D3M.at>=3 then K5t[T9v]=nil else Fal+=1 end
end
if Fal>=128 then table.clear(K5t);Fal=0 end
BYA=XRP+3
end
if not K5t[liD]then Fal+=1 end
K5t[liD]={at=XRP,from=K20,pts=Cn2}
end
end
local function jmC(XTK)
local X1r,Qo1,YeN=z4p.generation,Xgl.Autoplay,S3p()
local TQ8=DgA()


local bWh=0
if TQ8 then
for XjZ,d37 in ipairs(OSA.bumps)do
if os.clock()-d37.t<8 and(d37.pos-TQ8.Position).Magnitude<10 then bWh+=1 end
end
end
local e8n=(bWh<3 or OSA.noPfs)and K8P(XTK)or nil
if not iQW or z4p.generation~=X1r or Qo1~=Xgl.Autoplay or S3p()~=YeN then return nil end
if e8n then return e8n end
if OSA.noPfs or not(TQ8 and XTK)then return nil end
local hOB=("%d,%d,%d"):format(math.round(XTK.X/4),math.round(XTK.Y/4),math.round(XTK.Z/4))
local YXB=K5t[hOB]
if YXB and os.clock()-YXB.at<3 and(YXB.from-TQ8.Position).Magnitude<6 then return YXB.pts or(bWh>=3 and K8P(XTK)or nil)end
local Z1H
local hUt=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=4})
local zoz=pcall(function()hUt:ComputeAsync(TQ8.Position,XTK)end)
if not iQW or z4p.generation~=X1r or Qo1~=Xgl.Autoplay or S3p()~=YeN then return nil end
if zoz and hUt.Status==Enum.PathStatus.Success then
Z1H={}
for ZDK,tc3 in ipairs(hUt:GetWaypoints())do Z1H[#Z1H+1]={Position=tc3.Position+Vector3.new(0,3,0)}end
if#Z1H==0 then Z1H=nil end
end
OSA.cachePath(hOB,TQ8.Position,Z1H)
if not Z1H and bWh>=3 then Z1H=K8P(XTK)end
return Z1H
end

local function wFP(B95)
local mZD=jmC(B95)
if not(mZD and next(OSA.blotHands))then return mZD end
local pm0=DgA()
if not pm0 then return nil end
local function YNT(bF3)
local Z2i=pm0.Position
for QoH,oCV in ipairs(bF3)do
if QoH==1 and stH(Z2i,oCV.Position)<2 then continue end
if OSA.handBlocked(Z2i,oCV.Position)then return false end
Z2i=oCV.Position
end
return true
end
if YNT(mZD)then return mZD end

local oV7=K8P(B95)
return oV7 and YNT(oV7)and oV7 or nil
end


OSA.legClear=function(zVv,qOC)
if OSA.handBlocked(zVv.Position,qOC)then return false end
local iPT=a8g(qOC-zVv.Position)
if iPT.Magnitude<0.1 then return true end
local sDn=RaycastParams.new()
sDn.FilterType=Enum.RaycastFilterType.Exclude
local kTO={zVv.Parent}
local tIN,wbS=Uhl(),S3p()
local mrU=wbS and wbS:FindFirstChild("Monsters")
if tIN then kTO[#kTO+1]=tIN end
if mrU then kTO[#kTO+1]=mrU end
sDn.FilterDescendantsInstances=kTO
sDn.RespectCanCollide=true
sDn.CollisionGroup=zVv.CollisionGroup
local Sst=CFrame.lookAt(zVv.Position,zVv.Position+iPT)
return workspace:Blockcast(Sst,Vector3.new(2.8,3,0.2),iPT,sDn)==nil
end

local function VSM(psb)
if not iQW then return end


local SyV,kTL=1,DgA()
if kTL and psb and#psb>=2 then
local gDR,QBC=math.huge,0
for q2R=1,#psb-1 do
local jI0,vWS=a8g(psb[q2R].Position),a8g(psb[q2R+1].Position)
local if1,ffM=vWS-jI0,a8g(kTL.Position)
if QBC>30 then break end
QBC+=if1.Magnitude
local go7=if1.Magnitude>0.01 and math.clamp((ffM-jI0):Dot(if1)/if1:Dot(if1),0,1)or 0
local gTy=(jI0+if1*go7-ffM).Magnitude
if gTy<gDR-0.01 then gDR,SyV=gTy,q2R+1 end
end
if gDR>6 or not OSA.legClear(kTL,psb[SyV].Position)then SyV=1 end
end


OSA.points,OSA.i=psb,SyV
end
local GaK=false

OSA.keys={}
local function jYa(zTB,UtQ,bg9,jke)
local ncy=OSA.keys
for urV,vAY in pairs({W=zTB,A=UtQ,S=bg9,D=jke})do
if(ncy[urV]or false)~=vAY then
ncy[urV]=vAY
xco(vAY,Enum.KeyCode[urV],"move")
end
end
GaK=zTB or UtQ or bg9 or jke
end
local function hEM(GBe)jYa(GBe,false,false,false)end



OSA.markBlocked=function(bhO,wOk)
local Zl2=dXE
if not(Zl2 and wOk)then return end
local ul3,Ggf=va7(Zl2,bhO)
local Toy=Ggf*Zl2.w+ul3
for yif,HgA in ipairs({1.6,3.2})do
local E6n,iB6=va7(Zl2,bhO+wOk*HgA)
local cIX=iB6*Zl2.w+E6n
if cIX~=Toy and not Zl2.solid[cIX]then
Zl2.solid[cIX]=true
Zl2.learned=(Zl2.learned or 0)+1
local trC=OSA.learnedWalls
if not trC or trC.room~=Zl2.room then trC={room=Zl2.room,list={}}OSA.learnedWalls=trC end
trC.list[#trC.list+1]=Vector3.new(Zl2.minX+E6n*KTF,0,Zl2.minZ+iB6*KTF)
end
end
Zl2.reach=nil
Zl2.revision=(Zl2.revision or 0)+1

local VWu=VDX()
local NsD=RaycastParams.new()
NsD.FilterType=Enum.RaycastFilterType.Exclude

local kP4,eou={VWu},Zl2.room and Zl2.room:FindFirstChild("Monsters")
if Uhl()then kP4[#kP4+1]=Uhl()end
if eou then kP4[#kP4+1]=eou end
NsD.FilterDescendantsInstances=kP4
NsD.RespectCanCollide=true
pcall(function()NsD.CollisionGroup=DgA().CollisionGroup end)
local BON=ABZ()and ABZ().HipHeight or 2
local vYj=workspace:Raycast(bhO,wOk*4,NsD)or workspace:Raycast(bhO-Vector3.new(0,2,0),wOk*4,NsD)
or workspace:Raycast(bhO-Vector3.new(0,BON+1.6,0),wOk*4,NsD)
if not vYj then

local GGu,hZU=Vector3.new(-wOk.Z,0,wOk.X)*1.7,Vector3.new(0,BON+1,0)
for SL9,mQ1 in ipairs({GGu,-GGu,GGu-hZU,-GGu-hZU})do
vYj=workspace:Raycast(bhO+mQ1,wOk*3.5,NsD)
if vYj then break end
end
end
local MzN=vYj and vYj.Instance


local XIH=workspace:FindFirstChild("Elevators")
if MzN and MzN:IsA("BasePart")and MzN.CanCollide and not MzN:IsDescendantOf(VWu)and not(XIH and MzN:IsDescendantOf(XIH))then
local SXD=OSA.learnedWalls
if not SXD or SXD.room~=Zl2.room then SXD={room=Zl2.room,list={}}OSA.learnedWalls=SXD end
SXD.parts=SXD.parts or{}
if not SXD.parts[MzN]then
SXD.parts[MzN]=true
Zl2.learned=(Zl2.learned or 0)+OSA.blockPart(Zl2,MzN,KTF)
end
end
local Xyu=os.clock()
OSA.bumps[#OSA.bumps+1]={t=Xyu,pos=bhO}
while#OSA.bumps>12 do table.remove(OSA.bumps,1)end
OSA.bumpAt=Xyu
q4F="Bumped "..(MzN and(MzN.Parent and MzN.Parent.Name.."."or"")..MzN.Name or"nothing (no ray hit)")
end
local function CNK()
OSA.points=nil
OSA.heading=nil
OSA.sector=nil
OSA.stuck=0
hEM(false)
end






local Vpu
local zry,VMS,G9W=0,0,os.clock()
local RyI=CTN_NO_VIRTUALIZE(function(WPZ)
VMS+=1
if os.clock()-G9W>=1 then zry,VMS,G9W=VMS,0,os.clock()end
local l2E,ZV4,Ccj=ABZ(),DgA(),workspace.CurrentCamera
if not(l2E and ZV4 and Ccj and OSA.points and l2E.Health>0)then hEM(false)return end
local VFn=OSA.points
if#VFn==0 then CNK()return end
while OSA.i<#VFn do
local wF5=stH(VFn[OSA.i].Position,ZV4.Position)
if wF5>=2.5 or(wF5>=1 and not OSA.legClear(ZV4,VFn[OSA.i+1].Position))then break end
OSA.i+=1
end
if OSA.handBlocked(ZV4.Position,VFn[OSA.i].Position)then
OSA.sideUntil=nil
CNK()
return
end
local tPG=a8g(VFn[OSA.i].Position-ZV4.Position)
if tPG.Magnitude<1 then CNK()return end
OSA.want=tPG.Unit
local yMJ=a8g(Ccj.CFrame.LookVector)
if yMJ.Magnitude<0.01 then hEM(false)return end
yMJ=yMJ.Unit
local SXy=Vector3.new(-yMJ.Z,0,yMJ.X)
local qE8=Vpu()
OSA.fastTurn=OSA.fleeing or Qkw()or qE8.chaser~=nil or qE8.seen or qE8.nearest<Xgl.FleeRange or OSA.stuck>0
or(OSA.isIced and OSA.isIced()and qE8.nearest<48)




local bLk=qE8.chaser
OSA.chaseLead=bLk and not Qkw()and OSA.stuck==0
and qE8.nearest>bLk.p.kill+math.max(18,bLk.speed*1.1)
local pmu=OSA.want
if not OSA.fastTurn and tPG.Magnitude>6 and OSA.heading and OSA.heading:Dot(pmu)>math.cos(math.rad(16))then
pmu=OSA.heading:Lerp(pmu,1-math.exp(-10*WPZ)).Unit
end
OSA.heading=pmu
local cKO=math.atan2(pmu:Dot(SXy),pmu:Dot(yMJ))
local s2Z=math.round(cKO/(math.pi/4))

local aeK=OSA.sector
if aeK then
local iQm=(cKO-aeK*math.pi/4+math.pi)%(2*math.pi)-math.pi
if math.abs(iQm)<math.rad(30)then s2Z=aeK end
end

local ygU=os.clock()





if GaK and not ZV4.Anchored and l2E.WalkSpeed>0.5 and not(VDX()and VDX():GetAttribute("IceSkatingMode"))then
local ohD,Wrc=OSA.keys,a8g(l2E.MoveDirection)
local fgm=yMJ*((ohD.W and 1 or 0)-(ohD.S and 1 or 0))+SXy*((ohD.D and 1 or 0)-(ohD.A and 1 or 0))
local w2s=Wrc.Magnitude<0.05 or(fgm.Magnitude>0.1 and Wrc.Unit:Dot(fgm.Unit)<0.8)
OSA.deadIn=w2s and(OSA.deadIn or 0)+WPZ or 0
if not w2s then OSA.rekeyN=0 end
if OSA.deadIn>0.3 and ygU>(OSA.rekeyHold or 0)then
OSA.deadIn,OSA.rekeys,OSA.rekeyN=0,(OSA.rekeys or 0)+1,(OSA.rekeyN or 0)+1

if OSA.rekeyN>=3 then OSA.rekeyN,OSA.rekeyHold=0,ygU+2 end
OSA.sector,OSA.stuck=nil,0
jYa(false,false,false,false)
return
end
else
OSA.deadIn=0
end
if OSA.stuck>1 and ygU>(OSA.sideUntil or 0)+0.6 then
OSA.sideUntil,OSA.sideDir=ygU+0.45,(math.random()<0.5 and-2 or 2)
end
if next(OSA.blotHands)then
local function hAP(xM6)
local Y6f=xM6*math.pi/4
local Fjh=yMJ*math.cos(Y6f)+SXy*math.sin(Y6f)
return OSA.handBlocked(ZV4.Position,ZV4.Position+Fjh*math.max(3,l2E.WalkSpeed*(WPZ+0.08)))
end
if ygU<(OSA.sideUntil or 0)and hAP(s2Z+OSA.sideDir)then OSA.sideUntil=nil end
if hAP(s2Z)then
local eHJ=cKO>s2Z*math.pi/4 and 1 or-1
if not hAP(s2Z+eHJ)then s2Z=(s2Z+eHJ+4)%8-4
elseif not hAP(s2Z-eHJ)then s2Z=(s2Z-eHJ+4)%8-4
else CNK()return end
OSA.sideUntil=nil
end
end
if ygU<(OSA.sideUntil or 0)then
s2Z=(s2Z+OSA.sideDir+4)%8-4
OSA.sector=nil
jYa(s2Z>=-1 and s2Z<=1,s2Z<=-1 and s2Z>=-3,s2Z>=3 or s2Z<=-3,s2Z>=1 and s2Z<=3)
OSA.stuck=a8g(ZV4.AssemblyLinearVelocity).Magnitude<2 and OSA.stuck+WPZ or 0
return
end
OSA.sector=s2Z
if not GaK then OSA.moveFrom=os.clock()end
jYa(s2Z>=-1 and s2Z<=1,s2Z<=-1 and s2Z>=-3,s2Z>=3 or s2Z<=-3,s2Z>=1 and s2Z<=3)


local oql=os.clock()-(OSA.moveFrom or 0)>0.5
OSA.stuck=(oql and a8g(ZV4.AssemblyLinearVelocity).Magnitude<2)and OSA.stuck+WPZ or 0

if OSA.stuck>(Vpu().chaser and 0.25 or 0.5)and os.clock()-(OSA.markedAt or 0)>0.4 and(OSA.deadIn or 0)<0.05 then
OSA.markedAt=os.clock()
pcall(OSA.markBlocked,ZV4.Position,OSA.want)
end
end)
do
local N9G
XDc:BindToRenderStep("DandyHubMove",Enum.RenderPriority.Input.Value+1,function(haB)
local VM0,W8Q=pcall(RyI,haB)
if not VM0 then z4p.fault("Movement",W8Q)end
if not VM0 and W8Q~=N9G then N9G=W8Q warn("[DandyHub] mover error:",W8Q)end
end)
z4p.moveBound=true
end

XDc:BindToRenderStep("DandyHubCamera",Enum.RenderPriority.Camera.Value+1,CTN_NO_VIRTUALIZE(function(IiA)
local wNy=DgA()
if not(OSA.points and OSA.want and wNy)then return end
local LFZ=workspace.CurrentCamera
if not LFZ or LFZ.CameraType==Enum.CameraType.Scriptable then return end
local xTF=LFZ.CFrame.LookVector
local EZW=a8g(xTF)
if EZW.Magnitude<0.01 then return end
local Yk7=math.atan2(EZW.X,EZW.Z)
local bqk=math.atan2(OSA.want.X,OSA.want.Z)
local w2L=(bqk-Yk7+math.pi)%(2*math.pi)-math.pi
local P9P
if OSA.fastTurn then
local Hh7=OSA.chaseLead and 7+4*math.clamp((math.abs(w2L)-math.rad(35))/math.rad(30),0,1)or 11
P9P=w2L*(1-math.exp(-Hh7*IiA))
else


local ZJb=math.min(IiA,0.1)
local X9b=math.rad(145)*ZJb
P9P=math.clamp(w2L*(1-math.exp(-4.5*ZJb)),-X9b,X9b)
end
local fDb=LFZ.Focus.Position
local kwV=LFZ.CFrame.Position-fDb

if kwV.Magnitude<0.5 then
LFZ.CFrame=CFrame.new(LFZ.CFrame.Position)*CFrame.Angles(0,P9P,0)*LFZ.CFrame.Rotation
return
end
LFZ.CFrame=CFrame.new(fDb+CFrame.Angles(0,P9P,0):VectorToWorldSpace(kwV),fDb)
end))
z4p.cameraBound=true


local function n0b(VAU,HM5,MFj,ZDs)
if not VAU then return false end
local wDA,aRI,Una=VDX(),S3p(),z4p.generation
local function VzJ()
return iQW and Xgl.Autoplay and z4p.generation==Una and VDX()==wDA and S3p()==aRI
end
if not VzJ()then return false end
local cxw=wFP(VAU)
if not VzJ()then return false end
OSA.lastPathOk,OSA.lastGoal=cxw~=nil,VAU
if not cxw then return false end
VSM(cxw)
local uXz,qyV=os.clock(),os.clock()
local bAB,zYB,Crs,TMZ=math.huge,os.clock(),false,false
while VzJ()do
local uJt=DgA()
if not uJt then break end
if Qkw()then task.wait(0.05)qyV=0 zYB=os.clock()continue end
local m61=stH(VAU,uJt.Position)
if m61<=HM5 then CNK()return true end
if MFj and MFj()then CNK()return false end

if ZDs and not OSA.points then
local qCs=m61<=ZDs
CNK()
return qCs
end

if not OSA.points and m61<25 and not TMZ and OSA.legClear(uJt,VAU)then
TMZ=true
VSM({{Position=VAU}})
qyV=os.clock()+2
end

if m61<bAB-1.5 then bAB,zYB=m61,os.clock()end
if os.clock()-zYB>3 and not Crs then
Crs,zYB,dXE=true,os.clock(),nil
qyV=0
TMZ=false
elseif os.clock()-zYB>3 and Crs then
break
end
if os.clock()-uXz>40 then break end
if(OSA.stuck>0.9 and os.clock()-qyV>0.4)or not OSA.points or os.clock()-qyV>1 then
qyV=os.clock()
local e2w=wFP(VAU)
if not VzJ()then break end
if e2w then VSM(e2w)elseif OSA.stuck>2.5 then break end
end
task.wait(0.05)
end
CNK()
return false
end






local WrA={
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

local H9i={
BobetteMonster={VisionRadius=80,InstantRadius=40,LineOfSight=0.5,HearingRadius=180,
WalkSpeed=8,RunSpeed=25,KillRadius=4,InterestTime=2.5},
CoalMonster={VisionRadius=70,InstantRadius=35,LineOfSight=0.6,HearingRadius=150,
WalkSpeed=8,RunSpeed=18,KillRadius=3.33,InterestTime=5},
GingerMonster={VisionRadius=65,InstantRadius=28,LineOfSight=0.45,HearingRadius=110,
WalkSpeed=7.5,RunSpeed=14,KillRadius=3.33,InterestTime=7},
RudieMonster={VisionRadius=60,InstantRadius=26,LineOfSight=0.4,HearingRadius=125,
WalkSpeed=10,RunSpeed=18,KillRadius=3.33,InterestTime=1.5},
}


local function E1O(SWr)
if type(SWr)~="string"then return end
if WrA[SWr]then return SWr end
local MXf=SWr:gsub("^Experimental ",""):gsub("^Twisted ",""):gsub("Monster$",""):gsub("[%s&]","")
if MXf=="Blot"then MXf="Blott"end
if MXf=="BlueBobette"or MXf=="GiantBobette"then return MXf end
local hxC=MXf.."Monster"
if WrA[hxC]then return hxC end
return nil
end
function z4p.knownRig(s4D)
if WrA[s4D]or E1O(s4D)then return true end
local gDd=hMZ:FindFirstChild("MonsterData")
local pv4=gDd and gDd:FindFirstChild(s4D)
return pv4 and pv4:IsA("ModuleScript")
end
local function cxk(TOw)
local LrR=tonumber(TOw)
return LrR and math.abs(LrR)<math.huge and LrR or nil
end




do
local aqs=c9A()
function z4p.definition(Stl)
local Pm9=aqs[Stl]
if not Pm9 or(Pm9.retry and os.clock()>=Pm9.retry)then
Pm9={}
aqs[Stl]=Pm9
z4p.spawn(function()
local OTR,Eyx=pcall(require,Stl)
if OTR and type(Eyx)=="table"then Pm9.data=Eyx
else Pm9.retry=os.clock()+1 end
end)
end
return Pm9.data
end
end
local y0f=c9A()
local function Nei(WZB,TTn)
if TTn=="gourdy"then return WZB:GetAttribute("IsStationary")==false end
if TTn=="glisten"then return WZB:GetAttribute("GlistenActivated")==true end
return false
end
local function d5R(bj7)
local UxV=bj7.Name
if UxV=="BobetteMonster"or UxV=="Bobette"or(UxV:find("Bobette",1,true)and E1O(UxV)=="BobetteMonster")then
local iSZ=bj7:GetAttribute("BobetteForm")
if iSZ=="Blue"or iSZ=="Giant"then UxV=iSZ.."Bobette"
elseif iSZ==nil and(UxV=="Experimental Twisted Bobette"or UxV=="Experimental Bobette")then
UxV="BlueBobette"
end
end
local t5w=y0f[bj7]
if t5w and t5w.rig==UxV and(not t5w.retryAt or os.clock()<t5w.retryAt)
and t5w.active==Nei(bj7,t5w.kind)
and(not t5w.parentSource or(t5w.parentSource.Parent==t5w.folder and t5w.parentSource.Name==t5w.parentName))
and(not t5w.source or(t5w.source.Parent==t5w.folder and t5w.source.Name==t5w.sourceName
and t5w.folder.Parent==hMZ and t5w.folder.Name=="MonsterData"))then return t5w end
local hg1=hMZ:FindFirstChild("MonsterData")
local function nFb(yQT)
local N6V=hg1 and hg1:FindFirstChild(yQT)
if N6V and N6V:IsA("ModuleScript")then
local wuZ=z4p.definition(N6V)
if wuZ then return wuZ,N6V end
end
return nil,nil
end
local esh,vlQ=nFb(UxV)
local LiS=E1O(UxV)or(esh and E1O(esh.Name))or UxV
local ZY2=WrA[LiS]or{kind=esh and esh.Christmas and"christmas"or"basic"}
local bzZ=ZY2.base or LiS
local off=H9i[bzZ]
local RqV
if bzZ~=UxV and(not esh or off)then
local bs8,QRs=nFb(bzZ)
if bs8 then
if esh then
RqV=QRs
local Znk=table.clone(bs8)
for V7y,c9U in pairs(esh)do Znk[V7y]=c9U end
esh=Znk
else
esh,vlQ=bs8,QRs
end
end
end
if off then
local oVA=table.clone(off)
for Ypa,eh8 in pairs(esh or{})do oVA[Ypa]=eh8 end
esh=oVA
end
esh=esh or{}
t5w={
rig=UxV,source=vlQ,folder=hg1,known=WrA[LiS]~=nil or vlQ~=nil,
name=ZY2.label or(off and LiS:gsub("Monster$",""))or(type(esh.Name)=="string"and esh.Name:gsub("^Twisted ",""))or LiS:gsub("Monster$",""),
vision=cxk(esh.VisionRadius)or 60,instant=cxk(esh.InstantRadius)or 26,
active=Nei(bj7,ZY2.kind),
los=cxk(esh.LineOfSight)or 0.4,hearing=cxk(esh.HearingRadius)or 125,
walk=cxk(esh.WalkSpeed)or 10,run=cxk(esh.RunSpeed)or 18,
kill=cxk(esh.KillRadius)or 3.5,interest=cxk(esh.InterestTime)or 2,
lethal=esh.Lethal==true or(cxk(esh.Damage)or 1)>=99 or ZY2.kind=="lethal",
noChase=esh.NoChase==true,suppressed=esh.SuppressChasingUntilActivated==true,
cd=cxk(esh.AbilityCooldown)or ZY2.cd or 0,blackout=type(esh.BlackoutStats)=="table"and esh.BlackoutStats or nil,
guideStats=("Run %s st/s  ·  Vision %s st"):format(
cxk(esh.RunSpeed)or"-",cxk(esh.VisionRadius)or"-"),
kind=ZY2.kind,note=ZY2.note or(esh.Christmas and"Christmas Twisted. Break line of sight."or"Basic chaser."),
}


if t5w.active and t5w.kind=="gourdy"then
t5w.vision=cxk(esh.EmergenceVisionRadius)or t5w.vision
t5w.instant=cxk(esh.EmergenceInstantRadius)or t5w.instant
t5w.walk=cxk(esh.EmergenceWalkSpeed)or t5w.walk
t5w.run=cxk(esh.EmergenceRunSpeed)or t5w.run
t5w.hearing=cxk(esh.EmergenceHearingRadius)or t5w.hearing
t5w.interest=cxk(esh.EmergenceInterestTime)or t5w.interest
t5w.activeStats=("Run %s st/s  ·  Vision %s st"):format(
cxk(esh.EmergenceRunSpeed)or"-",cxk(esh.EmergenceVisionRadius)or"-")
elseif t5w.active and t5w.kind=="glisten"then
t5w.walk=cxk(esh.ActivatedWalkSpeed)or t5w.walk
t5w.run=cxk(esh.ActivatedRunSpeed)or t5w.run
end
if t5w.kind=="zone"then t5w.zone=math.max(t5w.kill,t5w.instant)end
t5w.sourceName=vlQ and vlQ.Name
t5w.parentSource,t5w.parentName=RqV,bzZ
if not vlQ or vlQ.Name~=UxV or(bzZ~=UxV and off and not RqV)then t5w.retryAt=os.clock()+1 end
y0f[bj7]=t5w
return t5w
end


local function WKH()
local HFu=(xKN("Stealth")or 10)*(xKN("StealthModifier")or 1)
return math.clamp(1-(HFu/5*0.075-0.15),0.85,1.15)
end
local function U07(uGL)
if uGL:GetAttribute("Chasing")==true then return true end
local Sj8=uGL:FindFirstChild("Chasing")
return Sj8~=nil and Sj8:IsA("BoolValue")and Sj8.Value==true
end
function OSA.isIced()
local aDt=VDX()
if aDt and aDt:GetAttribute("IceSkatingMode")==true then return true end
return m5e()~=nil and m5e():GetAttribute("IcedOverFloor")==true
end
function OSA.empoweredTier(U7l)
local VYc=tonumber(U7l and U7l:GetAttribute("EmpoweredTier"))
if VYc and VYc>0 then return math.clamp(math.floor(VYc+0.5),1,3)end
local qt4=tonumber(U7l and U7l:GetAttribute("EyeBuffTint"))
if qt4 and qt4>0 then return math.clamp(math.floor(qt4+0.5),1,3)end
return 0
end
local function X7J(yW4,uyz,nIi)
local vkg=OSA.empoweredTier(yW4)

local J0U=vkg==3 and 1.18 or(vkg==2 and 1.12 or(vkg==1 and 1.05 or 1))

if yW4:GetAttribute("IceSkating")==true then J0U*=1.25 end


local lG1=yW4:FindFirstChildOfClass("Humanoid")
local x4s=lG1 and lG1.WalkSpeed or 0
if nIi then return math.max(x4s,uyz.run)*J0U end
if x4s<=0 then x4s=uyz.walk end
return x4s*J0U
end

local function zSP(f9Q,Z3k,jz6)
if Z3k.kind=="dioda"then

if f9Q:GetAttribute("DiodaSubject")==YTT.Name
or f9Q:GetAttribute("DiodaLockAt")~=nil
or f9Q:GetAttribute("DiodaBoltAt")~=nil
or f9Q:GetAttribute("DiodaSmashAt")~=nil
or(f9Q:GetAttribute("ShellPhase")and f9Q:GetAttribute("ShellPhase")~="Hover")then
return false
end
return f9Q:GetAttribute("NonThreat")==true
end
if Z3k.kind=="gourdy"then return f9Q:GetAttribute("IsStationary")~=false end
if jz6==nil and(Z3k.suppressed or Z3k.noChase)then jz6=U07(f9Q)end
if Z3k.suppressed then return not(f9Q:GetAttribute("GlistenActivated")or jz6)end
if Z3k.kind=="blot"or Z3k.kind=="squirm"then return true end


if Z3k.noChase and not Z3k.zone and not jz6 then return true end
return false
end
local H7Y={}
local function SAj(wwB,ebE)
local leo,KKi,NC4=ebE.vision,ebE.instant,ebE.los

local Toe=OSA.empoweredTier(wwB)
if Toe>0 then
local h98=Toe==3 and 1.28 or(Toe==2 and 1.16 or 1.08)
leo,KKi=leo*h98,KKi*h98
end
if ebE.blackout and m5e("BlackOut")then
leo,KKi,NC4=cxk(ebE.blackout.VisionRadius)or leo,cxk(ebE.blackout.InstantRadius)or KKi,cxk(ebE.blackout.LineOfSight)or NC4
end
if H7Y[1]then
local EIO=A2O(wwB)
for jDI,k0x in ipairs(H7Y)do
if k0x~=wwB and k0x.Parent and stH(A2O(k0x),EIO)<=60 then leo*=1.3 break end
end
end
local Z4x=WKH()
return leo*Z4x,KKi*Z4x,NC4
end

local e4K=RaycastParams.new()
e4K.FilterType=Enum.RaycastFilterType.Exclude
e4K.RespectCanCollide=true



local Duh={set=false}
local function UVg(KpZ)
local zZV=KpZ and KpZ.Name:lower()or""
return zZV:find("avalanche",1,true)~=nil or zZV:find("coalsnow",1,true)~=nil or zZV:find("snowtrail",1,true)~=nil
end
local function BOl(bCj,tuV)
local fga=S3p()
local zff,CEV,iLF,IEO=z4p.rosterFor(fga),Uhl(),workspace:FindFirstChild("Decoys"),workspace:FindFirstChild("CoalSnowShow")
if not Duh.set or zff~=Duh.mons or CEV~=Duh.toons or iLF~=Duh.decoys or IEO~=Duh.snow then
Duh.set,Duh.mons,Duh.toons,Duh.decoys,Duh.snow=true,zff,CEV,iLF,IEO
local DF6={}
if zff then DF6[#DF6+1]=zff end
if CEV then DF6[#DF6+1]=CEV end
if iLF then DF6[#DF6+1]=iLF end
if IEO then DF6[#DF6+1]=IEO end
e4K.FilterDescendantsInstances=DF6
end
local XdH=bCj
for Nbq=1,3 do
local KFO=tuV-XdH
if KFO.Magnitude<0.5 then return false end
local yvS=workspace:Raycast(XdH,KFO,e4K)
if not yvS then return false end
if not UVg(yvS.Instance)then return true end
XdH=yvS.Position+KFO.Unit*0.25
end
return false
end
local function ePY(DZv)
local k2m=DZv:FindFirstChild("HeadPart")
k2m=k2m and k2m:IsA("ObjectValue")and k2m.Value
if k2m and k2m:IsA("BasePart")then return k2m.Position end
return A2O(DZv)+Vector3.new(0,1.5,0)
end

local function qvx(WZV,fMC,HIM,Uso)
local jK0=Uso and Uso.p or d5R(WZV)
if zSP(WZV,jK0)or(tonumber(WZV:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local Md6,oTn,zGZ=SAj(WZV,jK0)

if Uso then Uso.vision=Md6 end
HIM=HIM or 1
local FAj=ePY(WZV)
local kud=stH(FAj,fMC)
if kud>Md6*HIM then return false end
if kud>oTn*HIM then
local ixe=a8g(fMC-FAj)
local PBX=a8g(WZV:GetPivot().LookVector)
if ixe.Magnitude>0.1 and PBX.Magnitude>0.1 and PBX.Unit:Dot(ixe.Unit)<zGZ-(HIM-1)then return false end
end
return not BOl(FAj,Vector3.new(fMC.X,fMC.Y+1.5,fMC.Z))
end
local function qA4(Mm2,khy)
for Lqz,sJr in ipairs(YWp())do
if qvx(sJr,Mm2,khy)then return sJr end
end
end





local Riy={frame=-1,at=0}
local EtB=c9A()
local function cD2(hSF,stJ)
local eHX=EtB[hSF]
local M7I=os.clock()
if not eHX then EtB[hSF]={d=stJ,at=M7I,rate=0}return 0 end
local v4t=M7I-eHX.at
if v4t>=0.1 then
local sa6=(eHX.d-stJ)/v4t
eHX.rate=eHX.rate*0.5+math.clamp(sa6,-40,40)*0.5
eHX.d,eHX.at=stJ,M7I
end
return eHX.rate
end
function Vpu()
if Riy.out and(Riy.frame==RdY or(os.clock()-Riy.at<1/30 and Riy.room==S3p()))then return Riy.out end
Riy.room=S3p()
local pQr=DgA()
local XEj={list={},chaser=nil,chaseD=math.huge,nearest=math.huge,seen=false}
if pQr then
local SAG=pQr.Position
H7Y={}
for PIH,EI7 in ipairs(YWp())do
if d5R(EI7).kind=="aura"then H7Y[#H7Y+1]=EI7 end
end
for J74,zt4 in ipairs(YWp())do

local N3U=zt4:FindFirstChild("HumanoidRootPart")
if not N3U or not N3U:IsA("BasePart")then QWj=true;continue end
local AS6=d5R(zt4)
local L1E=N3U.Position
local zol=stH(L1E,SAG)
local GEX=U07(zt4)
local VDY=zt4:FindFirstChild("ChasingValue")
local i7b=VDY and VDY:IsA("ObjectValue")and VDY.Value or nil
local ihs=i7b~=nil and(i7b==YTT or i7b==VDX())
local tEm=not zSP(zt4,AS6,GEX)

local Ls6=GEX and tEm and(ihs or(not i7b and zol<AS6.vision*1.2))
local ZQV=a8g(N3U.AssemblyLinearVelocity)
local UnO={m=zt4,p=AS6,pos=L1E,vel=ZQV,d=zol,chasing=Ls6,speed=X7J(zt4,AS6,GEX),rate=cD2(zt4,zol)}

local Rm5=a8g(SAG-L1E)
UnO.approach=(N3U and Rm5.Magnitude>0.1)and a8g(N3U.AssemblyLinearVelocity):Dot(Rm5.Unit)or 0





UnO.target=i7b
UnO.busy=GEX and typeof(i7b)=="Instance"and not ihs and i7b.Parent~=nil and tEm



UnO.ordered=(tonumber(zt4:GetAttribute("EyeGlowCommandStrength"))or 0)>0

local yWK=zt4:GetAttribute("DessaHuntTarget")or zt4:GetAttribute("DessaPreferTarget")
if type(yWK)=="string"and yWK~=""then
UnO.ordered=true
if yWK==YTT.Name then
UnO.huntsMe=true
UnO.busy=false
elseif not(GEX and ihs)then
UnO.busy=tEm
UnO.flip=true
end
end
UnO.recalled=(tonumber(zt4:GetAttribute("EyeGlowRecallStrength"))or 0)>0
if UnO.recalled then
UnO.busy,UnO.huntsMe,UnO.flip,UnO.ordered=true,false,false,false
XEj.recalling=true
if not XEj.recallNear or zol<XEj.recallNear.d then XEj.recallNear=UnO end
end
local YVn=zol<math.min(14,math.max(8,AS6.instant*WKH()*0.5))
if UnO.recalled then YVn=false elseif UnO.busy and UnO.ordered then YVn=zol<8 end
if UnO.busy then UnO.chasing=false end
if UnO.huntsMe and zol<90 and tEm then
UnO.chasing=true
UnO.speed=math.max(UnO.speed,AS6.run)
end
if not UnO.chasing and not UnO.busy and tEm and UnO.approach>8 and zol<math.min(AS6.vision,math.max(Xgl.FleeRange,20))then
UnO.chasing=true
UnO.speed=math.max(UnO.speed,AS6.run,UnO.approach)
end
if tEm then

UnO.sees=zol<AS6.vision*1.75 and qvx(zt4,SAG,nil,UnO)
if UnO.busy and not YVn then UnO.seesRaw,UnO.sees=UnO.sees,false end
if not UnO.busy or YVn then XEj.nearest=math.min(XEj.nearest,zol)end
XEj.seen=XEj.seen or UnO.sees
end
if UnO.chasing and zol<XEj.chaseD then XEj.chaser,XEj.chaseD=UnO,zol end
XEj.list[#XEj.list+1]=UnO
end
end
XEj.loading=not pQr or QWj
Riy.frame,Riy.out,Riy.at=RdY,XEj,os.clock()
return XEj
end



local function v3b(nyu)
local rgj=math.max(Xgl.FleeRange*1.25,30)
for GM3,pmO in ipairs(nyu.list)do
if not pmO.busy and pmO.approach>2 and(pmO.rate or 0)>4 and pmO.d<rgj and not zSP(pmO.m,pmO.p)then return pmO end
end
end





function OSA.thinkDepth()
return math.clamp(math.floor((tonumber(Xgl.ThinkDepth)or 3)+0.5),1,4)
end
function OSA.thinkHorizon()
local Orm=OSA.thinkDepth()
if Orm<=1 then return 0 end
if Orm==2 then return 0.85 end
if Orm==3 then return 1.25 end
return 1.65
end
function OSA.predictPos(N5S,X26)
local wqP=X26 or OSA.thinkHorizon()
if wqP<=0 or not N5S then return N5S and N5S.pos or Vector3.zero end
local NUg=OSA.thinkDepth()
local Axu=math.max(N5S.speed or 12,8)*wqP
if NUg>=3 then

if N5S.busy and typeof(N5S.target)=="Instance"and N5S.target.Parent then
local HVI=N5S.target:IsA("Model")and N5S.target or(N5S.target:IsA("Player")and N5S.target.Character)
local tT7=HVI and HVI:FindFirstChild("HumanoidRootPart")
if tT7 and tT7:IsA("BasePart")then
local nqI=tT7.Position+a8g(tT7.AssemblyLinearVelocity)*(wqP*0.65)
local cCd=a8g(nqI-N5S.pos)
if cCd.Magnitude>0.5 then
local gUu=math.min(cCd.Magnitude,Axu)
return N5S.pos+cCd.Unit*gUu
end
end
end

if N5S.chasing or N5S.huntsMe then
local iGh=DgA()
if iGh then
local vpY=a8g(iGh.Position+a8g(iGh.AssemblyLinearVelocity)*(wqP*0.5)-N5S.pos)
if vpY.Magnitude>0.5 then
return N5S.pos+vpY.Unit*math.min(vpY.Magnitude,Axu)
end
end
end
end
local yjj=N5S.vel
if yjj and yjj.Magnitude>1.5 then
local Wkf=yjj*wqP
if Wkf.Magnitude>Axu then Wkf=Wkf.Unit*Axu end
return N5S.pos+Wkf
end

local LiC=N5S.m and N5S.m.Parent and a8g(N5S.m:GetPivot().LookVector)
if LiC and LiC.Magnitude>0.1 then
return N5S.pos+LiC.Unit*(Axu*0.45)
end
return N5S.pos
end
function OSA.bestDistractor(BfT,shO)
if not Xgl.Handoff or OSA.thinkDepth()<3 then return nil end
local u2U={}
for ma3,t7n in ipairs(Vpu().list)do
if t7n.busy and t7n.target then u2U[t7n.target]=true end
end
local rP6,jAO,Kpq=nil,nil,shO or(OSA.thinkDepth()>=4 and 75 or 55)
for gj2,uji in ipairs(vDQ:GetPlayers())do
local xU9=uji~=YTT and uji.Character
local A2b=xU9 and xU9:FindFirstChildOfClass("Humanoid")
local js4=xU9 and xU9:FindFirstChild("HumanoidRootPart")
local ydF=xU9 and xU9:FindFirstChild("Decoding")
if A2b and js4 and A2b.Health>=2 and xU9.Parent==Uhl()and not(ydF and ydF.Value~=nil)
and(Xgl.Distractors[tostring(xU9:GetAttribute("ToonName"))]or u2U[xU9])then
local ezM=js4.Position+a8g(js4.AssemblyLinearVelocity)*(OSA.thinkHorizon()*0.5)
local Xs3=stH(BfT,ezM)
if Xs3<Kpq then
rP6,jAO,Kpq=xU9,ezM,Xs3
end
end
end
return rP6,jAO,Kpq
end




OSA.blotHands=c9A()
local function AWq(S1r)
if not S1r:IsA("BasePart")then return false end
if S1r.Name=="TriggerZone"then
local mwx=S1r.Parent
for yAj=1,2 do
if not mwx or mwx==workspace then break end
if mwx:GetAttribute("IsBlotHand")==true
or mwx:GetAttribute("IsBlotHandVisual")==true
or mwx.Name:find("BlotHand",1,true)~=nil then
return true
end
mwx=mwx.Parent
end
return false
end
return S1r:GetAttribute("IsBlotHand")==true or S1r.Name:find("BlotHandZone",1,true)~=nil
end
do
local K5R,wEW=-1,{}
local function PUu(tmp)
if AWq(tmp)then OSA.blotHands[tmp]=true K5R=-1 end
end
for VQ6,bDP in ipairs(workspace:GetDescendants())do PUu(bDP)end
W1w(workspace.DescendantAdded:Connect(function(DVJ)
if DVJ:IsA("BasePart")and(DVJ.Name=="TriggerZone"or DVJ.Name:find("BlotHandZone",1,true)~=nil or DVJ:GetAttribute("IsBlotHand")==true)then
PUu(DVJ)
if not OSA.blotHands[DVJ]then task.defer(PUu,DVJ)end
end
end))
W1w(workspace.DescendantRemoving:Connect(function(aPl)
if OSA.blotHands[aPl]then OSA.blotHands[aPl]=nil K5R=-1 end
end))


function OSA.handZones()
if K5R~=RdY then
table.clear(wEW)
local ZhA=ABZ()
local T98=ZhA and ZhA.Health<=1 and 8 or 4
local bU2={}
for mHl in pairs(OSA.blotHands)do
if mHl.Name=="TriggerZone"and mHl.Parent and mHl:IsDescendantOf(workspace)then
local DQy=mHl.Parent
for RZf=1,2 do
if not DQy or DQy==workspace then break end
if OSA.blotHands[DQy]then bU2[DQy]=true end
DQy=DQy.Parent
end
end
end
for omK in pairs(OSA.blotHands)do
if not bU2[omK]and omK.Parent and omK:IsDescendantOf(workspace)then
local WEx=omK.Size
local GoI=math.sqrt(WEx.X^2+WEx.Z^2)/2+T98
wEW[#wEW+1]={part=omK,pos=omK.Position,radius=GoI}
end
end
K5R=RdY
end
return wEW
end
function OSA.handNear(OO4,pgw)
for xTR,WN3 in ipairs(OSA.handZones())do
if stH(OO4,WN3.pos)<=WN3.radius+(pgw or 0)then return WN3.part end
end
end


function OSA.handBlocked(xyJ,wOx,Q8Z)
if not next(OSA.blotHands)then return false end
local HYV,pCv=wOx.X-xyJ.X,wOx.Z-xyJ.Z
local ou0=HYV*HYV+pCv*pCv
for mkK,rso in ipairs(OSA.handZones())do
local DWc,ZJ2=xyJ.X-rso.pos.X,xyJ.Z-rso.pos.Z
local lgk=DWc*HYV+ZJ2*pCv
local yqM=rso.radius+(Q8Z or 0)
local Sq5=yqM*yqM
if DWc*DWc+ZJ2*ZJ2<=Sq5 then

if ou0<0.0001 or(lgk<0 and lgk*lgk>0.04*(DWc*DWc+ZJ2*ZJ2)*ou0)then return true end
elseif lgk<0 then
local jbY=math.min(1,-lgk/ou0)
if(DWc+HYV*jbY)^2+(ZJ2+pCv*jbY)^2<=Sq5 then return true end
end
end
return false
end
end


ASx=function()
local k9L={}
for f86,wgN in ipairs(OSA.handZones())do
local BVE=wgN.part
if BVE and BVE.Parent and BVE:IsDescendantOf(workspace)then
k9L[#k9L+1]={wgN.pos.X,wgN.pos.Z,math.max(BVE.Size.X,BVE.Size.Z)/2+2,6}
end
end
local P5s=OSA.isIced()
for lZx,ctd in ipairs(Vpu().list)do
local B3F,QIW,QYE=ctd.p,ctd.pos.X,ctd.pos.Z
local PtT=OSA.empoweredTier(ctd.m)
local Dgt=P5s and 8 or 0
local WYa=PtT*4
if ctd.m:GetAttribute("DessaGoalStyle")=="Target"then
k9L[#k9L+1]={QIW,QYE,55+Dgt,4}
end
if B3F.zone then
k9L[#k9L+1]={QIW,QYE,B3F.zone+10+Dgt,8}
elseif B3F.kind=="blot"then
k9L[#k9L+1]={QIW,QYE,22+Dgt,3}
elseif B3F.kind=="dioda"then
local ikf=tonumber(ctd.m:GetAttribute("DiodaStrikeRadius"))or 8
k9L[#k9L+1]={QIW,QYE,math.max(26,ikf+18)+Dgt,5}
elseif ctd.busy then


if OSA.isLabs()then
k9L[#k9L+1]={QIW,QYE,(B3F.lethal and 28 or 22)+Dgt+WYa,4}
else
k9L[#k9L+1]={QIW,QYE,(B3F.lethal and 24 or 16)+Dgt+WYa,2}
end
elseif not zSP(ctd.m,B3F)then
local qP9=math.clamp(B3F.vision*0.68,28,55)
local hLd=ctd.m:FindFirstChild("HumanoidRootPart")
if hLd then
local cQs=a8g(hLd.AssemblyLinearVelocity)
if cQs.Magnitude>3 then
local xtb=cQs.Unit*math.min(cQs.Magnitude*0.85,18)
k9L[#k9L+1]={QIW+xtb.X,QYE+xtb.Z,math.min(30,qP9),2}
end
end
local UhP=B3F.lethal and 4 or(ctd.chasing and 3 or 2)
k9L[#k9L+1]={QIW,QYE,B3F.lethal and qP9+10 or qP9,UhP}
elseif B3F.kind=="gourdy"then
k9L[#k9L+1]={QIW,QYE,12,1}
elseif B3F.noChase then
k9L[#k9L+1]={QIW,QYE,12,1.5}
end
end
for Ulh,LOP in ipairs(bQl())do k9L[#k9L+1]={LOP.X,LOP.Z,30,1.5}end

local OBB=false
for eDC,HO0 in ipairs(Vpu().list)do if HO0.p.kind=="squirm"then OBB=true end end
if OBB then
for cnq,zUa in ipairs({"SquirmCeilingZone","CeilingZone_Center","CeilingZone","CeilingZone_Wall"})do
for fs9,xCZ in ipairs(HPP:GetTagged(zUa))do
if xCZ:IsA("BasePart")then k9L[#k9L+1]={xCZ.Position.X,xCZ.Position.Z,22,2.5}end
end
end
end
return k9L
end

P76=function()
local s31={}
local VVV=S3p()
for uV3,czd in ipairs(VVV and VVV:GetChildren()or{})do
if czd.Name=="FlowerField"then
local TMH=czd:FindFirstChild("TriggerZone")
if TMH and TMH:IsA("BasePart")then s31[#s31+1]=TMH end
end
end
for bAN,LAr in ipairs(workspace:GetChildren())do
if LAr:IsA("BasePart")and(LAr.Name=="BassieChunkSlowZone"or LAr.Name=="BassieChunk")then s31[#s31+1]=LAr end
end
for qPi in pairs(OSA.blotHands)do
if qPi.Parent and qPi:IsDescendantOf(workspace)then s31[#s31+1]=qPi end
end
return s31
end



local PGH=c9A()
local dfo=0
local vYu
local oEC,f3w=0,nil
local PUV
local function lsf(y2f,Ufi)
local HMh=hMZ:FindFirstChild("Events")
HMh=HMh and HMh:FindFirstChild(y2f)
if HMh and HMh:IsA("RemoteEvent")then W1w(HMh.OnClientEvent:Connect(function(...)pcall(Ufi,...)end))end
end
lsf("AnimateTower",function(zgL,YKE)
if typeof(zgL)=="Instance"and type(YKE)=="string"and(YKE=="Windup"or YKE=="Grab")then
PGH[zgL]={at=os.clock(),action=YKE}
end
end)
lsf("RenderObject",function(Ywm,VE4)
local x4z=typeof(Ywm)=="Instance"and Ywm.Name or tostring(Ywm)
if not x4z:find("Grab")then return end
local vLz,rCJ
if type(VE4)=="table"then
for afs,EZw in pairs(VE4)do
if typeof(EZw)=="Instance"then
if EZw==VDX()then rCJ=EZw elseif EZw:IsDescendantOf(workspace)and EZw:FindFirstChild("HumanoidRootPart")and not rCJ then vLz=vLz or EZw end
end
end
end
if rCJ and rCJ==VDX()then dfo,vYu=os.clock(),vLz end
end)
lsf("BassieVFX",function(smd)
if type(smd)=="table"and smd.action=="attack_start"then
oEC=os.clock()
for T6O,FNv in ipairs(Vpu().list)do if FNv.p.kind=="line"then f3w=FNv.m end end
end
end)
lsf("TwistedSquirmGrab",function(zhL)
if zhL=="GrabStart"then PUV=VDX()elseif zhL=="GrabEnd"then PUV=nil end
end)




do
local PzZ={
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
local Y4S={label="Odd-floor runner",runner=true,wide=true,fresh=-40}
local TDo={label="Even-floor extractor",fresh=65,shortDetour=true}
local kas={}
function OSA.toonStyle()
local JSY=VDX()
local tYR=tostring(JSY and JSY:GetAttribute("ToonName")or""):gsub("[%s&]",""):gsub("And","")
if tYR=="Blott"then tYR="Blot"end
if tYR:lower()=="razzleanddazzle"then tYR="RazzleDazzle"end
local Ufr=PzZ[tYR]or kas
if Ufr.alternates then Ufr=(tonumber(m5e("Floor"))or 1)%2==1 and Y4S or TDo end
return Ufr,tYR
end
OSA.lootTypes={
heals={HealthKit=true,Bandage=true},tapes={Tape=true},research={ResearchCapsule=true},
machine={JumperCable=true,Valve=true,Instructions=true,BonBon=true,ExtractionSpeedCandy=true},
stamina={Pop=true,PopBottle=true,ProteinBar=true,StaminaCandy=true},
escape={SmokeBomb=true,EjectButton=true,SpeedCandy=true},
supplies={HealthKit=true,Bandage=true,JumperCable=true,Valve=true},
}
end



local U6P={mode="none",untilT=0,on=false,reason=""}


function U6P.unlimited(dew)
return dew~=nil and dew:GetAttribute("InfiniteStamina")==true
end
local function Lif(eoF,jKn)

local vkC={none=0,treadmill=1,panic=2,flee=3,emergency=4}
if eoF=="panic"then U6P.panicUntil=os.clock()+(jKn or 0.35)end
if U6P.mode~="none"and os.clock()<U6P.untilT and(vkC[U6P.mode]or 0)>(vkC[eoF]or 0)then return end
U6P.mode,U6P.untilT=eoF,os.clock()+(jKn or 0.35)
end
local fqt=15


do
local pjV={walk=1,run=1,native={},active={}}
U6P.trinkets=pjV
local apB,Eso,cCX={},{},{}
local VRi,spB,tsM,uEQ
local Jhl,Bda=0,0
local i56={None=true,[""]=true,ChristmasPresent=true,Tape=true,Tapes=true,
ResearchCapsule=true,Capsule=true}
local function f2x()
for y9G,Ml0 in pairs(Eso)do Ml0:Disconnect()end
table.clear(Eso)
table.clear(apB)
table.clear(cCX)
end
function pjV.reset()
f2x()
VRi,spB,tsM,uEQ=nil,nil,nil,nil
Jhl,Bda=0,0
pjV.walk,pjV.run=1,1
table.clear(pjV.active)
table.clear(pjV.native)
end
local function XBc(LYj)
local zRn=LYj:FindFirstChild("Inventory")
for CEX=1,4 do
local g78=zRn and zRn:FindFirstChild("Slot"..CEX)
if apB[CEX]~=g78 then
if Eso[CEX]then Eso[CEX]:Disconnect();Eso[CEX]=nil end
apB[CEX]=g78
if g78 then
Eso[CEX]=g78.Changed:Connect(function(Iew)
if apB[CEX]~=g78 or not iQW or not Xgl.TrBone or VDX()~=LYj or not m5e("FloorActive")
or pjV.native.Bone or type(Iew)~="string"or i56[Iew]then return end

cCX[#cCX+1]={expires=os.clock()+4}
end)
end
end
end
end
local function KBf(Ok5)
local XZe=Ok5:FindFirstChild("Trinkets")
table.clear(pjV.native)
for CrJ=1,2 do
local FEx=XZe and XZe:FindFirstChild("Trinket"..CrJ)
local tPN=FEx and FEx.Value or Ok5:GetAttribute("EquippedTrinket"..CrJ)
if type(tPN)=="string"and tPN~=""and tPN~="None"then
tPN=tPN:gsub("%s+","")
pjV.native[tPN=="SpeedyShoes"and"SpeedShoes"or tPN]=true
end
end
end
function pjV.enabled()
return Xgl.TrPinkBow or Xgl.TrSpeedShoes or Xgl.TrDogPlush or Xgl.TrClownHorn or Xgl.TrRibbonSpool
or Xgl.TrVanityMirror or Xgl.TrPullToy or Xgl.TrAlarm or Xgl.TrBone
end
function pjV.update(EMp,QtB)
if not EMp or not pjV.enabled()then
if VRi then pjV.reset()end
return false
end
if VRi~=EMp then pjV.reset();VRi=EMp end
KBf(EMp)
local z8I=tonumber(m5e("Floor"))or 0
local y1D,bvA=m5e("FloorActive")==true,m5e("Panic")==true
if not y1D or uEQ~=z8I then
Jhl,Bda=0,0
table.clear(cCX)
end

if y1D and spB==false and Xgl.TrPullToy and not pjV.native.PullToy then Jhl=QtB+10 end
if y1D and bvA and tsM==false and Xgl.TrAlarm and not pjV.native.Alarm then Bda=QtB+10 end
spB,tsM,uEQ=y1D,bvA,z8I
if not Xgl.TrPullToy or pjV.native.PullToy then Jhl=0 end
if not Xgl.TrAlarm or pjV.native.Alarm then Bda=0 end
local jzT=y1D and Xgl.TrBone and not pjV.native.Bone
if jzT then XBc(EMp)elseif next(apB)or#cCX>0 then f2x()end
local Lke,pSv=pjV.active,pjV.native
table.clear(Lke)
pjV.walk,pjV.run=1,1
if not y1D then return false end
Lke.PinkBow=Xgl.TrPinkBow and not pSv.PinkBow
Lke.SpeedShoes=Xgl.TrSpeedShoes and not pSv.SpeedShoes
Lke.DogPlush=Xgl.TrDogPlush and not pSv.DogPlush
Lke.ClownHorn=Xgl.TrClownHorn and not pSv.ClownHorn and z8I>0 and z8I%2==1
Lke.RibbonSpool=Xgl.TrRibbonSpool and not pSv.RibbonSpool and z8I>0 and z8I%2==0
Lke.VanityMirror=Xgl.TrVanityMirror and not pSv.VanityMirror and bvA
Lke.PullToy=QtB<Jhl
Lke.Alarm=QtB<Bda
local aR6=(Lke.SpeedShoes and 1.05 or 1)*((Lke.ClownHorn or Lke.RibbonSpool)and 1.1 or 1)
if Lke.PullToy then aR6*=1.25 end
if Lke.Alarm then aR6*=1.25 end
local Wbv=aR6*(Lke.DogPlush and 1.1 or 1)
local TTL=aR6*(Lke.PinkBow and 1.075 or 1)*(Lke.VanityMirror and 1.3 or 1)
if#cCX>0 then
local lUb=(xKN("RunSpeed")or 0)*(xKN("RunSpeedModifier")or 1)*TTL
local Wp8=1
for LZW=#cCX,1,-1 do
if QtB>=cCX[LZW].expires then table.remove(cCX,LZW)end
end
for L2b,pbs in ipairs(cCX)do
if not pbs.factor then
local nDx=lUb*Wp8
pbs.factor=nDx>0 and math.clamp(40/nDx,1,1.25)or 1
end
Wp8*=pbs.factor
end
if lUb>0 then Wp8=math.min(Wp8,math.max(1,40/lUb))end
Lke.Bone=Wp8>1
Wbv*=Wp8
TTL*=Wp8
end
pjV.walk,pjV.run=Wbv,TTL
return Wbv>1 or TTL>1
end
end
function U6P.runSpeed()
return math.min(75,(xKN("RunSpeed")or 24)*(xKN("RunSpeedModifier")or 1)*U6P.trinkets.run)
end
z4p.clearTrinkets=U6P.trinkets.reset
local aBk=0
local function CPp()
if z4p.travelTween then return false,"travel"end
local VFF,Kno=xKN("CurrentStamina")or 0,xKN("Stamina")or 100
local x4P,nN6,sV4=VDX(),DgA(),ABZ()
if not(x4P and nN6 and sV4 and sV4.Health>0)then return false,"dead"end
if x4P:GetAttribute("StaminaFatigued")or x4P:GetAttribute("TreadmillDazed")then return false,"fatigued"end
if not eyi and not U6P.boosted and not xKN("Sprinting")and sV4.WalkSpeed>0 and not x4P:GetAttribute("IceSkatingMode")then
fqt=sV4.WalkSpeed
end
local CIw=os.clock()<U6P.untilT and U6P.mode or"none"
if z4p.input:GetFocusedTextBox()or(not Xgl.Autoplay and not(Xgl.AutoTreadmill and CIw=="treadmill"))then
return false,"manual"
end

local Kwx=a8g(nN6.AssemblyLinearVelocity).Magnitude>3 or GaK
if Kwx then aBk=os.clock()end
if CIw~="treadmill"and os.clock()-aBk>0.4 then return false,"still"end
if U6P.unlimited(x4P)then
local D7T=x4P:FindFirstChild("Decoding")
if CIw=="treadmill"or(Kwx and not(D7T and D7T.Value)and not xKN("InElevator"))then
return true,"infinite stamina"
end
return false,"idle"
end
if CIw=="emergency"then return VFF>1,"dodge"end
if os.clock()<(U6P.panicUntil or 0)then
local nZT=Vpu()
local Se8=nZT.chaseD<32 or(nZT.seen and nZT.nearest<24)
local rAz=math.min(Xgl.StaminaReserve,Kno*0.9)
if Se8 then return VFF>3,"elevator escape"end
if U6P.deadline then return VFF>6,"doors closing"end

if VFF<=rAz then U6P.saving=true
elseif VFF>=math.min(Kno,rAz+15)then U6P.saving=false end
if U6P.saving then return false,"saving stamina"end
return VFF>6,"to elevator"
end
if CIw=="flee"then
local Zmj=Vpu()
local fDv=Zmj.chaser or v3b(Zmj)
local lCr=fqt
if not fDv then

for f79,u0k in ipairs(Zmj.list)do
if u0k.sees and u0k.d<32 and u0k.p.run>lCr+0.5 then return VFF>1,"spotted"end
end
return false,"not chased"
end


local tx8=math.max(fDv.speed-lCr,fDv.rate or 0)
local c5p=fDv.d-fDv.p.kill-1.5
if c5p<4 then return VFF>1,"on top of us"end



local gsG=math.min(Xgl.StaminaReserve,Kno*0.8)
if fDv.p.run>lCr+0.5 then
if fDv.sees then U6P.seenAt=os.clock()end
local rcP=os.clock()-(U6P.seenAt or 0)<1.5

if rcP and c5p<(U6P.on and 55 or 40)and(VFF>gsG or(c5p<10 and VFF>2))then return true,"breaking away"end
end


local yXC=VFF>gsG or(c5p<10 and VFF>2)
if fDv.sees and c5p<24 and tx8>-1 then return yXC,"seen close"end
if fDv.sees and c5p<40 and(fDv.rate or 0)>2 then return yXC,"gaining"end
if tx8<=0.25 then return false,"outwalking"end
local vXF=c5p/tx8

local vdp=U6P.on and 8 or 5
if fDv.p.lethal then vdp+=3 end
if vXF>vdp then return false,("safe %.1fs"):format(vXF)end
if VFF<4 and vXF>1.2 then return false,"saving last stamina"end
return true,("closing %.1fs"):format(vXF)
end
if CIw=="panic"then return false,"walking"end
if CIw=="treadmill"then
local AuE=Vpu().nearest
local sT2=math.min(Kno*0.9,math.max(0,Xgl.StaminaReserve*(AuE<80 and 1 or 0.4)))
if U6P.resting then
if VFF>=math.min(Kno,sT2+35)then U6P.resting=false end
elseif VFF<=sT2 then
U6P.resting=true
end
return not U6P.resting,U6P.resting and"resting"or"treadmill"
end
return false,"walking"
end

do
local p4W,xG3=false,false
local zKe,NYL,zh0,sb1
local function FfP()
return math.min(75,(xKN("WalkSpeed")or 0)*(xKN("SpeedModifier")or 1)),
math.min(75,(xKN("RunSpeed")or 0)*(xKN("RunSpeedModifier")or 1))
end
local function Wa8(ytw,AE7)
if ytw:GetAttribute("StaminaFatigued")then return false end
local Its=ytw:GetAttribute("PredictedSprinting")
if type(Its)~="boolean"then Its=xKN("Sprinting")end
if type(Its)=="boolean"then return Its end
return AE7
end


local h1J,nRG,Cy4
local function nxf()
if Cy4 then Cy4:Disconnect()end
if nRG then nRG:Destroy()end
h1J,nRG,Cy4=nil,nil,nil
end
local function sn5()
local M05=YTT:FindFirstChild("PlayerGui")
local g0p=M05 and M05:FindFirstChild("ScreenGui")
local XXG=g0p and g0p:FindFirstChild("SprintIcon")
if XXG==h1J and(not XXG or nRG.Parent==g0p)then return end
nxf()
if not XXG or not XXG:IsA("GuiObject")then return end
local jNT=XXG:Clone()
if not jNT then return end
h1J,nRG=XXG,jNT
jNT.Name,jNT.Active,jNT.Selectable="VeeSprintIcon",false,false
jNT.Visible=not XXG.Visible
jNT.Parent=g0p
Cy4=XXG:GetPropertyChangedSignal("Visible"):Connect(function()
if nRG==jNT then jNT.Visible=not XXG.Visible end
end)
end
local function Wwd()
if nRG then nxf()end
if zKe and zKe.Parent and zKe.WalkSpeed==zh0 then


local A1J=zKe.Parent
if A1J==VDX()and not A1J:GetAttribute("IceSkatingMode")then
local kBJ,b5z=FfP()
local OAx=Wa8(A1J,sb1)and b5z or kBJ
if OAx>0 then NYL=OAx end
if kBJ>0 then fqt=kBJ end
end
zKe.WalkSpeed=NYL
end
zKe,NYL,zh0,sb1=nil,nil,nil,nil
U6P.boosted=false
end
function z4p.resetBoost()
p4W=false
Wwd()
end
W1w(z4p.input.WindowFocusReleased:Connect(function()
xG3=true
z4p.resetBoost()
end))
W1w(z4p.input.WindowFocused:Connect(function()xG3=false end))

function U6P.touch(zgz)
if not iQW or not Xgl.SprintBoost or not z4p.input.TouchEnabled
or not zgz or zgz.UserInputType~=Enum.UserInputType.Touch then return end
p4W=not p4W
if U6P.refreshTouch then U6P.refreshTouch()end
end
local function Npy()

if not eyi and z4p.input:IsKeyDown(Enum.KeyCode.LeftShift)then return true end
if Xgl.Autoplay and not(U6P.mode=="treadmill"and os.clock()<U6P.untilT)then
if os.clock()<U6P.untilT then return true end
local V21,xU0=VDX(),DgA()
local bBg=V21 and V21:FindFirstChild("Decoding")
if xU0 and not xKN("InElevator")and not(bBg and bBg.Value)
and(GaK or a8g(xU0.AssemblyLinearVelocity).Magnitude>3)then
return true
end
end
if not z4p.input.TouchEnabled then p4W=false;return false end
if p4W then return true end
local Ley=YTT:FindFirstChild("PlayerGui")
local AtV=Ley and Ley:FindFirstChild("HUD")
local p1T=AtV and AtV:FindFirstChild("MobileControls")
local KkW=p1T and p1T:FindFirstChild("Sprint")
return KkW and KkW.Visible and KkW:GetAttribute("Active")==true
end
function U6P.updateBoost()
local p8G=U6P.trinkets
local oXe=VDX()
local cQ7=p8G.update(oXe,os.clock())
local Bzt=not xG3 and not z4p.input:GetFocusedTextBox()
if not Xgl.SprintBoost or not Bzt then p4W=false end
local pxn=Xgl.SprintBoost and Bzt and Npy()
if not(cQ7 or pxn)or z4p.travelTween or not m5e("FloorActive")then Wwd();return false end
local g46,jpN=ABZ(),DgA()
if zKe~=g46 then Wwd()end
if not g46 or not jpN or not oXe or g46.Health<=0 or g46.Sit or g46.PlatformStand or jpN.Anchored
or g46.WalkSpeed<=0 or oXe:GetAttribute("IceSkatingMode")or oXe:GetAttribute("TreadmillDazed")
or oXe:FindFirstChild("BoxAbilityActive")or xKN("InElevator")
or(U6P.mode=="treadmill"and os.clock()<U6P.untilT)then
Wwd();return false
end
local cVh=oXe:FindFirstChild("Decoding")
if cVh and cVh.Value then Wwd();return false end
local tOI,ZmH=FfP()
if tOI<=0 or ZmH<=0 then Wwd();return false end
local wYR=g46.WalkSpeed
local Tkh
if zKe and wYR==zh0 then
Tkh=Wa8(oXe,sb1)
else

Wwd()
if math.abs(wYR-tOI)<=0.05 then Tkh=false
elseif math.abs(wYR-ZmH)<=0.05 then Tkh=true
else return false end
end
local sX9=Tkh and ZmH or tOI
local jBX=math.min(75,tOI*p8G.walk)
local pM0=math.min(75,ZmH*p8G.run)
local ZMn=pxn and not Tkh and pM0>jBX or false
local Qhh=(ZMn or Tkh)and pM0 or jBX
fqt=jBX
if Qhh==sX9 and not ZMn then
Wwd()
return false
end
zKe,NYL,sb1=g46,sX9,Tkh
if math.abs(wYR-Qhh)>0.0001 then g46.WalkSpeed=Qhh end
zh0=g46.WalkSpeed
U6P.boosted=ZMn
if ZMn then sn5()elseif nRG then nxf()end
return ZMn
end
function U6P.touchActive()return p4W end
end


do
local ha3,VYu,b8f
local ZRq="inf / inf"
local Hsx,U7y,SIi
local pPh={}
local function m9p(cyN)
local f1W=pPh[cyN]
if not f1W then return end
pPh[cyN]=nil
if f1W.copy.Parent then f1W.copy:Destroy()end
if f1W.fill.Parent then f1W.fill.Visible=f1W.visible end
end
local function zgY(QXe)
if not Hsx or QXe.Parent~=Hsx or not QXe.Name:match("^Bar%d+$")then return end
local EOX=QXe:FindFirstChild("Fill")
local A4Q=pPh[QXe]
if A4Q and A4Q.fill==EOX and A4Q.copy.Parent==QXe then return end
if A4Q then m9p(QXe)end
if not EOX or not EOX:IsA("GuiObject")then return end

local hwY=Hsx:FindFirstChild("Template")
local WUD=hwY and hwY:FindFirstChild("Fill")or EOX
local bUH=WUD:Clone()
if not bUH then return end
local fjr=bUH:FindFirstChild("Display")
for VBY,MOU in ipairs(fjr and fjr:GetDescendants()or{})do
local WTY=MOU:IsA("ImageLabel")and MOU:FindFirstChildOfClass("UIGradient")
if WTY then
WTY.Offset=Vector2.new(0.5,0)
MOU.Visible=true
bUH.Name,bUH.Visible="VeeFullStamina",true
pPh[QXe]={copy=bUH,fill=EOX,visible=EOX.Visible}
bUH.Parent=QXe
EOX.Visible=false
return
end
end
bUH:Destroy()
end
function z4p.restoreStamina()
if U7y then U7y:Disconnect();U7y=nil end
if SIi then SIi:Disconnect();SIi=nil end
Hsx=nil
for fQz in pairs(pPh)do m9p(fQz)end
if VYu then VYu:Disconnect();VYu=nil end
if ha3 and ha3.Parent and ha3.Text==ZRq then ha3.Text=b8f end
ha3,b8f=nil,nil
end
function U6P.syncStamina()
if not iQW or not Xgl.SprintBoost then
if ha3 or Hsx then z4p.restoreStamina()end
return
end
local fdu=YTT:FindFirstChild("PlayerGui")
local P7D=fdu and fdu:FindFirstChild("HUD")
local omP=P7D and P7D:FindFirstChild("LeftStatus")
local QDM=omP and omP:FindFirstChild("Stamina")
local SjK=QDM and QDM:FindFirstChild("Label")
local vuD=QDM and QDM:FindFirstChild("Bars")
if SjK and not SjK:IsA("TextLabel")then SjK=nil end
if SjK~=ha3 or vuD~=Hsx then
z4p.restoreStamina()
Hsx=vuD
if Hsx then
U7y=Hsx.ChildAdded:Connect(zgY)
SIi=Hsx.ChildRemoved:Connect(m9p)
end
if SjK then
ha3,b8f=SjK,SjK.Text
VYu=SjK:GetPropertyChangedSignal("Text"):Connect(function()
if ha3~=SjK or not iQW or not Xgl.SprintBoost or SjK.Text==ZRq then return end
b8f=SjK.Text
SjK.Text=ZRq
end)
SjK.Text=ZRq
end
end

if Hsx then
for Mdi,i4v in ipairs(Hsx:GetChildren())do zgY(i4v)end
end
end
end
do
local O1N=0
local I2b=0
W1w(XDc.Heartbeat:Connect(function()
if os.clock()-I2b<0.08 then return end
I2b=os.clock()
if I2b>=O1N then
O1N=I2b+0.25
U6P.syncStamina()
end
if U6P.refreshTouch then U6P.refreshTouch()end
if U6P.updateBoost()then
gBJ(false)
U6P.on,U6P.reason=true,"Infinite Stamina"
return
end
local GEm,FrF=CPp()
U6P.on,U6P.reason=GEm,FrF
gBJ(GEm)
end))
end



local W4f=CTN_NO_VIRTUALIZE(function(NVx,neB,n15)
local MHP,uzk=DgA(),dXE
if not(MHP and uzk and uzk.room==S3p())then return nil end
local C6v=ePY(NVx)
local lI5=MHP.Position
local ySV=G1j(uzk)
if not ySV then return nil end
local u4r,RhP=va7(uzk,lI5)
local Ety,iqA
for iFw=3,neB,2.5 do
for DR2=0,15 do
local QCD=DR2/16*math.pi*2
local ONn=Vector3.new(lI5.X+math.cos(QCD)*iFw,lI5.Y,lI5.Z+math.sin(QCD)*iFw)
local GWN,IlU=va7(uzk,ONn)
local Kw4=IlU*uzk.w+GWN
if ySV[Kw4]and not uzk.solid[Kw4]and MfC(uzk,u4r,RhP,GWN,IlU)then
local NyR=a8g(ONn-C6v)
local kdv=iFw-NyR.Magnitude*0.15
if n15 and NyR.Magnitude>0.1 and math.abs(NyR.Unit:Dot(n15))>0.8 then kdv+=6 end
if(not iqA or kdv<iqA)and BOl(C6v,Vector3.new(ONn.X,lI5.Y+1.5,ONn.Z))then
Ety,iqA=ONn,kdv
end
end
end
if Ety then return Ety end
end
end)
local function bJX(FMa,EUo,LIY)
if not FMa then return false end
G23=os.clock()+EUo
VSM({{Position=FMa}})
Lif("emergency",EUo)
q4F=LIY
return true
end

local jvR=function()end
local function Cym()
local N2x=VDX()
local iiZ=N2x and N2x:FindFirstChild("Decoding")

return iiZ~=nil and typeof(iiZ.Value)=="Instance"and iiZ.Value:IsDescendantOf(workspace)
end

local function yBu()
local V4j=VDX()
local QVk=V4j and V4j:FindFirstChild("Inventory")
local e0J={}
for iDo=1,4 do
local U8R=QVk and QVk:FindFirstChild("Slot"..iDo)
e0J[iDo]=U8R and U8R.Value~="None"and U8R.Value~=""and U8R.Value or nil
end
return e0J
end
local function ZUr()
for n1s,u6U in pairs(yBu())do if u6U then return true end end
return false
end

local jdw=c9A()
local function qMW(p6z,wts)
if not Xgl.MonsterAlerts then return end
if os.clock()-(jdw[p6z]or 0)<6 then return end
jdw[p6z]=os.clock()
Ym1(d5R(p6z).name,wts,"Threat")
end


do
local tYd,bOX=0,0
local function gZF()
local yix=DgA()
if not(yix and nwt())then return end
local Yb8=Xgl.Autoplay

local doK=VDX()
if Yb8 and doK and(PUV==doK or doK:GetAttribute("GrabbedBySquirm"))then
U6P.squirmSide=not U6P.squirmSide
mep(U6P.squirmSide and Enum.KeyCode.A or Enum.KeyCode.D,0.03)
GkJ="Escaping Squirm"
return
end
local zIh=os.clock()
if Yb8 and Vpu().chaser then Lif("flee",0.25)end
for Np2,Uuq in ipairs(Vpu().list)do
local rQu,a3m=Uuq.m,Uuq.p

if a3m.kind=="ranged"and Uuq.d<a3m.vision*1.25 then
local afv=PGH[rQu]
local jDu=afv and zIh-afv.at<1.4
local a6f=rQu:FindFirstChild("Grabbing")
local jxa=(a6f and a6f.Value)or(vYu==rQu and zIh-dfo<0.6)
if(jDu or jxa)and qvx(rQu,yix.Position,1.15)then
if rQu.Name~="GigiMonster"or ZUr()then
qMW(rQu,jxa and"Grab incoming - hiding!"or"Winding up - breaking LOS")
if Yb8 and zIh-bOX>0.4 then
bOX=zIh
if Cym()then jvR()end
bJX(W4f(rQu,jxa and 9 or 16),jxa and 0.7 or 1.4,"Breaking "..a3m.name.."'s line of sight")
end
end
end
elseif a3m.kind=="trap"and PGH[rQu]and zIh-PGH[rQu].at<0.7
and not Uuq.busy and(Uuq.target==nil or Uuq.target==YTT or Uuq.target==doK)
and(Uuq.chasing or(Uuq.sees and Uuq.d<math.min(a3m.vision,45)))then
qMW(rQu,"Tendril under you - move!")
if Yb8 and not Qkw()then
if Cym()then jvR()end
Lif("emergency",0.85)
local pQP=a8g(yix.Position-Uuq.pos)
pQP=pQP.Magnitude>0.1 and pQP.Unit or Vector3.new(1,0,0)
local U0e=Vector3.new(-pQP.Z,0,pQP.X)
local gyf=(pQP+U0e).Unit
bJX(yix.Position+gyf*8,0.75,"Stepping off Sprout's tendril")
end
elseif a3m.kind=="debuff"and PGH[rQu]and zIh-PGH[rQu].at<0.5 and Uuq.sees then
qMW(rQu,"Ability aimed at you")
if Yb8 and not Qkw()then bJX(W4f(rQu,12),1.0,"Hiding from "..a3m.name)end
elseif a3m.kind=="howl"and rQu:GetAttribute("_Howling")and Uuq.d<120 then
qMW(rQu,"Howled - everything is coming")
end
if rQu:GetAttribute("_LungeWindup")and Uuq.chasing then
if Yb8 then Lif("emergency",1.4)end
qMW(rQu,"Lunging!")
end
end

if zIh-oEC<0.9 and zIh-tYd>1 and f3w and f3w.Parent then
tYd=zIh
local dcr=A2O(f3w)
if stH(dcr,yix.Position)<75 then
qMW(f3w,"Vine attack - cutting sideways")
if Yb8 then
local jxX=a8g(yix.Position-dcr)
jxX=jxX.Magnitude>0.1 and jxX.Unit or Vector3.new(1,0,0)
local tjA
for l8t,z4j in ipairs({1,-1})do
local oKr=Vector3.new(-jxX.Z,0,jxX.X)*z4j
local ybW=yix.Position+oKr*9-jxX*2
local r97=dXE
if r97 then
local hn8,nI3=va7(r97,ybW)
local QIH,c44=va7(r97,yix.Position)
if not r97.solid[nI3*r97.w+hn8]and MfC(r97,QIH,c44,hn8,nI3)then
if not tjA or c3Z(ybW)>c3Z(tjA)then tjA=ybW end
end
end
end
bJX(tjA or W4f(f3w,12,jxX),1.1,"Dodging Bassie's vines")
end
end
end
end
z4p.spawn(function()
while iQW do
local fyl,UzY=pcall(gZF)
if not fyl then z4p.fault("Reflex",UzY)QJt.DandyHubReflexError=UzY end
task.wait(0.05)
end
end)
end


local function MYS(X1Q)
for uZX,cpU in ipairs(Vpu().list)do
if cpU.p.zone and stH(cpU.pos,X1Q)<cpU.p.zone+6 then return cpU end
end
end

local OdR=0
local function Zld()
local wzG=DgA()
if not wzG then return false end
local kcE=Vpu()
local o2Z=Xgl.FleeRange+(Xgl.PlayMode=="Survivalist"and 12 or 0)+(OSA.isIced()and 10 or 0)
if kcE.chaser or MYS(wzG.Position)then OdR=os.clock()return true end
if kcE.seen then
for dmB,K0G in ipairs(kcE.list)do
if K0G.sees and not K0G.busy and K0G.d<=math.max(o2Z,K0G.p.instant*WKH()+6)then
OdR=os.clock()
return true
end
end
end

local BWQ=YTT:FindFirstChildOfClass("PlayerGui")
local DGn=BWQ and BWQ:FindFirstChild("TwistedStareGui")
if kcE.recalling and not kcE.seen and not kcE.chaser then
OSA.staredAt,OdR,OSA.leaveFleeUntil=nil,-10,nil
elseif DGn and(not DGn:IsA("ScreenGui")or DGn.Enabled)and DGn~=OSA.lastStare then
OSA.staredAt=os.clock()
end
OSA.lastStare=DGn
if os.clock()-(OSA.staredAt or-9)<3 then OdR=os.clock()return true end
if kcE.recallNear and kcE.recallNear.d<18 then return true end
if OSA.handNear(wzG.Position,3)then return true end

if os.clock()-OdR<1.2 and kcE.nearest<o2Z*1.1 then return true end
for tEp,Uua in ipairs(kcE.list)do



if Uua.recalled then continue end
local raR=false
if Uua.busy then
if OSA.isLabs()then
local kNS=Uua.target
local YRv=typeof(kNS)=="Instance"and kNS:IsA("Model")and kNS:GetPivot().Position
if Uua.d<=math.min(16,o2Z)then raR=Uua.approach>4 or(YRv and stH(YRv,wzG.Position)<12)end

if Uua.flip and Uua.d<=math.min(26,o2Z)and Uua.approach>2 then raR=true end
else
raR=Uua.d<=12 or(Uua.d<=math.min(24,o2Z)and Uua.approach>14)
end
end
if not zSP(Uua.m,Uua.p)and(not Uua.busy or raR)then
if Uua.p.lethal and Uua.d<math.max(o2Z,35)then return true end
if Uua.p.kind=="dioda"and(Uua.m:GetAttribute("DiodaSubject")==YTT.Name or Uua.m:GetAttribute("DiodaLockAt")~=nil or Uua.m:GetAttribute("DiodaBoltAt")~=nil or Uua.m:GetAttribute("DiodaSmashAt")~=nil)then
local Esc=tonumber(Uua.m:GetAttribute("DiodaStrikeRadius"))or 8
if Uua.d<math.max(o2Z,Esc+22)then return true end
end

if Uua.d<o2Z*1.15 and Uua.approach>4 then return true end


if Uua.d<o2Z then
local YSL=a8g(Uua.m:GetPivot().LookVector)
local qZ5=a8g(wzG.Position-Uua.pos)
local ez4=qZ5.Magnitude<0.1 or YSL.Magnitude<0.1 or YSL.Unit:Dot(qZ5.Unit)>=(Uua.p.los or 0.2)
local ZIb=math.min(o2Z,Uua.p.instant*WKH()+4)
if ez4 or Uua.d<ZIb then return true end
end
end
end
return false
end

local function GCd(tJU,Wvl,y6d)
if next(OSA.blotHands)and OSA.handNear(tJU,3)then return-math.huge end
if OSA.inClosedElevator(tJU)then return-math.huge end
local BEq=OSA.thinkDepth()
local XxG=OSA.thinkHorizon()

local hRR=-stH(tJU,Wvl.Position)*0.25
local K3c=math.huge
for JC2,JDS in ipairs(Vpu().list)do
if JDS.busy then
local OPC=BEq>=2 and OSA.predictPos(JDS,XxG*0.7)or JDS.pos
if stH(JDS.pos,tJU)<12 or(BEq>=2 and stH(OPC,tJU)<12)then return-math.huge end
elseif not zSP(JDS.m,JDS.p)then
local dfB=stH(JDS.pos,tJU)
local uPb=BEq>=2 and stH(OSA.predictPos(JDS,XxG),tJU)or dfB
local e8f=math.min(dfB,uPb)
K3c=math.min(K3c,e8f/math.max(0.5,JDS.p.vision/60))
if JDS.p.zone and e8f<JDS.p.zone+8 then return-math.huge end
if qvx(JDS.m,tJU,1.05)then hRR-=JDS.p.lethal and 140 or 70 end
end
end
if K3c<16 then return-math.huge end
hRR+=math.min(K3c,90)*0.6
local tlI,RBN
if y6d then
if BEq>=3 and not y6d.ordered then
tlI,RBN=OSA.bestDistractor(Wvl.Position)
end


local rLH=BEq>=2 and OSA.predictPos(y6d,XxG*0.6)or y6d.pos
if stH(tJU,Wvl.Position)<10 or stH(tJU,y6d.pos)<y6d.d then return-math.huge end

if y6d.p.kind=="ranged"and y6d.d<36 and stH(tJU,y6d.pos)<math.max(y6d.d+6,26)then
return-math.huge
end
if BEq>=2 and stH(tJU,rLH)<math.min(y6d.d,16)then return-math.huge end
local Llw=a8g(tJU-Wvl.Position)
local DUe=a8g(rLH-Wvl.Position)
if Llw.Magnitude>0.1 and DUe.Magnitude>0.1 then
local HRa=Llw.Unit:Dot(DUe.Unit)

if y6d.d<55 and HRa>-0.1 then return-math.huge end
if HRa>0.35 then hRR-=90 end
end


if RBN then
local wij=stH(tJU,RBN)
if wij<=22 and stH(tJU,y6d.pos)>stH(RBN,y6d.pos)+1 then
hRR+=(26-wij)*5.5
elseif wij<stH(Wvl.Position,RBN)then
hRR+=math.min(35,(stH(Wvl.Position,RBN)-wij)*1.4)
end
end
end

if OSA.recentFlee then
local Tvg=os.clock()
for hgW,rY1 in ipairs(OSA.recentFlee)do
if Tvg-rY1.t<3.5 and stH(tJU,rY1.p)<12 then
hRR-=120
end
end
end
local qO5=qZs(tJU)
if qO5<35 and not(RBN and stH(tJU,RBN)<=22)then
hRR-=(35-qO5)*5
end
return hRR
end


local function X4S(lp6,z8k,tRD,fSy)
local u1D=a8g(tRD-z8k)
local JLi=a8g(lp6[2].Position-z8k)
local EvN=0
if JLi.Magnitude>0.5 and u1D.Magnitude>0.1 then EvN=math.max(0,JLi.Unit:Dot(u1D.Unit))end
local OcS,Ulq=0,z8k
local VZz=OSA.isIced()and 18 or 12
for vR9=2,#lp6 do
local fP8=lp6[vR9].Position
local VQG=a8g(fP8-Ulq)
local QZr=VQG.Magnitude
local qFW=math.max(1,math.ceil(QZr/3))
for lji=1,qFW do
local Z1R=Ulq+VQG*(lji/qFW)
local MkE=stH(Z1R,tRD)
EvN=math.max(EvN,(fSy-MkE)/math.max(fSy,8))
if MkE<VZz then return 1 end
end
OcS+=QZr
Ulq=Vector3.new(fP8.X,z8k.Y,fP8.Z)
if OcS>45 then break end
end
return EvN
end



function OSA.pocketCell(DmU,FCp)
local FRY=math.round((FCp.X-DmU.minX)/KTF)
local Hon=math.round((FCp.Z-DmU.minZ)/KTF)
if FRY<0 or Hon<0 or FRY>=DmU.w or Hon>=DmU.h then return end
local q6S=Hon*DmU.w+FRY
local NIs=DmU.gy[q6S]
if not NIs or math.abs(FCp.Y-NIs)>6 then return end
return q6S
end
function OSA.checkPocket(yp2,te9)
local gH9=dXE
if not gH9 or gH9.room~=S3p()then return end
local oND=OSA.pocketCell(gH9,yp2.Position)
if not oND or gH9.solid[oND]then return end
local Aiy,j40=oND%gH9.w,oND//gH9.w
local AwW=a8g(te9.pos-yp2.Position)
if AwW.Magnitude<1 then return end
AwW=AwW.Unit
local ayO,MNe={oND},{[oND]=true}
local mJk=1
while mJk<=#ayO do
local hA7=ayO[mJk]
mJk+=1
local jlk,DC6=hA7%gH9.w,hA7//gH9.w
for O37,TqH in ipairs(uXv)do
local g3E,xwy=jlk+TqH[1],DC6+TqH[2]
if g3E<0 or g3E>=gH9.w or xwy<0 or xwy>=gH9.h then continue end
local oQT=xwy*gH9.w+g3E
local WTj,pei=(g3E-Aiy)*KTF,(xwy-j40)*KTF
if MNe[oQT]or WTj*AwW.X+pei*AwW.Z>4 then continue end
if gH9.solid[oQT]or gH9.solid[DC6*gH9.w+g3E]or gH9.solid[xwy*gH9.w+jlk]or not urN(gH9,hA7,oQT)then continue end
if WTj*WTj+pei*pei>=144 then return end
MNe[oQT]=true
ayO[#ayO+1]=oQT
end
end
gH9.chasePockets=gH9.chasePockets or{}
local IcS=OSA.pocketMemory
if not IcS or IcS.room~=gH9.room then
IcS={room=gH9.room,cells={}}
OSA.pocketMemory=IcS
end
for AHp,T3I in ipairs(ayO)do
if not gH9.chasePockets[T3I]then
gH9.chasePockets[T3I]=true
table.insert(IcS.cells,Cyo(gH9,T3I,0))
end
end
end

function OSA.inPocket(SSi,zJR)
if not SSi or not SSi.chasePockets then return false end
local BLA=OSA.pocketCell(SSi,zJR)
return BLA~=nil and SSi.chasePockets[BLA]==true
end


local function fkE(dam)
local Vy7,OVC=dXE,DgA()
if not(Vy7 and OVC)then return nil end
local brq,gDl=vRw(Vy7,va7(Vy7,OVC.Position))
if not brq then return nil end
local I3G=gDl*Vy7.w+brq
local bv6,eMJ
for NWW=0,15 do
local T5v=NWW*math.pi/8
local TMi,rHM=math.cos(T5v),math.sin(T5v)
local ZzZ,ric=nil,I3G
for e9l=1,14 do
local Ik4,cTM=math.round(brq+TMi*e9l),math.round(gDl+rHM*e9l)
if Ik4<0 or cTM<0 or Ik4>=Vy7.w or cTM>=Vy7.h then break end
local EsP=cTM*Vy7.w+Ik4
if Vy7.solid[EsP]or(Vy7.reach and not Vy7.reach[EsP])or(EsP~=ric and not urN(Vy7,ric,EsP))then break end
ZzZ,ric=EsP,EsP
end
if ZzZ then
local SCd=Cyo(Vy7,ZzZ)
local Z0P=stH(SCd,OVC.Position)
if Z0P>=8 and MfC(Vy7,brq,gDl,ZzZ%Vy7.w,ZzZ//Vy7.w)and not OSA.inClosedElevator(SCd)then
local ksA=stH(SCd,dam)+Z0P*0.2-(OSA.inPocket(Vy7,SCd)and 8 or 0)
if not eMJ or ksA>eMJ then bv6,eMJ=SCd,ksA end
end
end
end
return bv6 and{{Position=Cyo(Vy7,I3G)},{Position=bv6}}
end












OSA.quickAway=function(TLV)
local aTR=DgA()
if not aTR then return false end
local RZK=dXE


if RZK and RZK.room==S3p()and not(next(OSA.blotHands)and OSA.handNear(aTR.Position,3))then
local HA0=fkE(TLV)
if HA0 then VSM(HA0)return true end
end
local Ecw=VDX()
local lAr=RaycastParams.new()
lAr.FilterType=Enum.RaycastFilterType.Exclude
local SbI={Ecw}
if Uhl()then SbI[#SbI+1]=Uhl()end
lAr.FilterDescendantsInstances=SbI
lAr.RespectCanCollide=true
local eiM=a8g(aTR.Position-TLV)
eiM=eiM.Magnitude>0.1 and eiM.Unit or Vector3.new(1,0,0)
local KpD,n7g
for GA1=0,15 do
local v16=GA1*math.pi/8
local b8c=Vector3.new(math.cos(v16),0,math.sin(v16))
local rwx=workspace:Raycast(aTR.Position,b8c*16,lAr)or workspace:Raycast(aTR.Position-Vector3.new(0,1.5,0),b8c*16,lAr)
local cB6=rwx and math.max(0,(rwx.Position-aTR.Position).Magnitude-2.5)or 16
if cB6>=6 and not OSA.handBlocked(aTR.Position,aTR.Position+b8c*cB6)then
local Vec=b8c:Dot(eiM)*10+cB6*0.4
if not n7g or Vec>n7g then KpD,n7g=aTR.Position+b8c*cB6,Vec end
end
end
if KpD then VSM({{Position=KpD}})return true end
return false
end
local qe4=CTN_NO_VIRTUALIZE(function(nV8)
local dM2,PTM=dXE,DgA()
if not(dM2 and PTM and dM2.room==S3p()and nV8 and nV8.m.Parent)then return nil end
local jf1,PVR=vRw(dM2,va7(dM2,PTM.Position))
if not jf1 then return nil end
local Gm9,Fas,cw4,Crh,jp0,Bji=dM2.w,dM2.h,dM2.solid,dM2.soft,dM2.hazard,dM2.gy
local nzV=(Xgl.SprintBoost or U6P.unlimited(VDX()))and math.huge or(xKN("CurrentStamina")or 0)
local W4M=U6P.runSpeed()
local Ke4=math.max(nzV>12 and W4M or fqt,8)
local nMX=math.max(nV8.speed,nV8.rate or 0,8)
local uG1,SmN,jtq=nV8.pos,ePY(nV8.m),nV8.p.kill+2.5
local NCl={}


local ga2={}
for s9Y,NLJ in ipairs(Vpu().list)do
if NLJ.m~=nV8.m and not zSP(NLJ.m,NLJ.p)and NLJ.d<150 then
NCl[#NCl+1]=NLJ
local wuA=OSA.isLabs()
local pzk=wuA and NLJ.busy and(NLJ.d<25 or(NLJ.flip and NLJ.d<45))
if pzk or(not NLJ.busy and NLJ.d<90 and(NLJ.chasing or NLJ.m:GetAttribute("_PackRole")or NLJ.m:GetAttribute("CutOffFlank")or(NLJ.rate or 0)>4))then
ga2[#ga2+1]={pos=NLJ.pos,s=math.max(NLJ.speed,NLJ.p.run,8),k=NLJ.p.kill+2.5}
end
end
end
local j8f=PVR*Gm9+jf1
local g0L=OSA.isLabs()
local yIJ,Rue,gVI={[j8f]=0},{},{}
local tgY,TmB,bad={0},{j8f},1
local Mzn={}
local ofR=OSA.toonStyle()
local Qhx=ABZ()
local NOC=ofR.runner and Qhx and Qhx.Health>=2 and nzV>35 and Ke4>nMX and#dEI()>0
local aox=OSA.thinkDepth()
local o42=({18,26,32,38})[aox]or 32
local UAn,bf1=OSA.searchSlice(dM2.room,dM2),0
while bad>0 do
if bf1%48==0 and not UAn()then return nil end
bf1+=1
local z2h=TmB[1]
local zr6,h91=tgY[bad],TmB[bad]
tgY[bad],TmB[bad]=nil,nil
bad-=1
if bad>0 then
local fo4=1
while true do
local Pr7=fo4*2
if Pr7>bad then break end
if Pr7<bad and tgY[Pr7+1]<tgY[Pr7]then Pr7+=1 end
if tgY[Pr7]>=zr6 then break end
tgY[fo4],TmB[fo4]=tgY[Pr7],TmB[Pr7]
fo4=Pr7
end
tgY[fo4],TmB[fo4]=zr6,h91
end
if not gVI[z2h]then
gVI[z2h]=true
local sRk=yIJ[z2h]
local hro,pnD=z2h%Gm9,z2h//Gm9
local Q1B=Vector3.new(dM2.minX+hro*KTF,Bji[z2h]or PTM.Position.Y-3,dM2.minZ+pnD*KTF)
local hok=sRk*KTF/Ke4
local PXP=(stH(Q1B,uG1)-jtq)/nMX-hok
for WVu,Bsz in ipairs(ga2)do
PXP=math.min(PXP,(stH(Q1B,Bsz.pos)-Bsz.k)/Bsz.s-hok)
end
local MlX=z2h==j8f or PXP>0.35

if MlX and z2h~=j8f and OSA.inClosedElevator(Q1B)then MlX=false end
if MlX and z2h~=j8f then
for lW7,jlG in ipairs(NCl)do
if stH(jlG.pos,Q1B)<(jlG.busy and(g0L and 13 or 8)or 16)then MlX=false break end
end
end
if MlX then
if sRk>=3 and not OSA.handNear(Q1B,1)then


local Sm6=0
local gPC=OSA.want
local xQy=a8g(Q1B-PTM.Position)
if gPC and xQy.Magnitude>0.5 then Sm6=(1-gPC:Dot(xQy.Unit))*0.25 end

Mzn[#Mzn+1]={id=z2h,p=Q1B,s=(NOC and math.max(0,30-qZs(Q1B))*0.06 or 0)+hok-math.min(PXP,3)*0.25+Sm6+(dM2.chasePockets and dM2.chasePockets[z2h]and 4 or 0)}
end
if sRk<o42 then
local hOa=Bji[z2h]
for Vrq=1,8 do
local cHk=uXv[Vrq]
local zpM,iUI=hro+cHk[1],pnD+cHk[2]
if zpM>=0 and iUI>=0 and zpM<Gm9 and iUI<Fas then
local V6K=iUI*Gm9+zpM
local Fmn=Bji[V6K]
if not gVI[V6K]and not cw4[V6K]and not cw4[pnD*Gm9+zpM]and not cw4[iUI*Gm9+hro]
and hOa and Fmn and math.abs(hOa-Fmn)<=lkW then
if next(OSA.blotHands)and OSA.handBlocked(Cyo(dM2,z2h),Cyo(dM2,V6K),1.5)then continue end
local Kug=sRk+cHk[3]+(Crh[V6K]and 1.5 or 0)+(jp0[V6K]and 15 or 0)
if Kug<(yIJ[V6K]or math.huge)then
yIJ[V6K],Rue[V6K]=Kug,z2h
bad+=1
local i29=bad
while i29>1 do
local b78=i29//2
if tgY[b78]<=Kug then break end
tgY[i29],TmB[i29]=tgY[b78],TmB[b78]
i29=b78
end
tgY[i29],TmB[i29]=Kug,V6K
end
end
end
end
end
end
end
end
if not UAn()then return nil end
table.sort(Mzn,function(sVr,x2L)return sVr.s<x2L.s end)


local function kY8(PtP)
local sH7,vfE=(SmN.X-dM2.minX)/KTF,(SmN.Z-dM2.minZ)/KTF
local qCt,F47=(PtP.X-dM2.minX)/KTF,(PtP.Z-dM2.minZ)/KTF
local FtU=math.ceil(math.max(math.abs(qCt-sH7),math.abs(F47-vfE))*1.5)
for RZL=1,FtU-1 do
local jBd=RZL/FtU
local lN3,fAB=math.round(sH7+(qCt-sH7)*jBd),math.round(vfE+(F47-vfE)*jBd)
if lN3>=0 and fAB>=0 and lN3<Gm9 and fAB<Fas and cw4[fAB*Gm9+lN3]and Bji[fAB*Gm9+lN3]~=nil then return true end
end
return false
end
local function A25(yqJ)
local QHa,E9g={},yqJ
while E9g do QHa[#QHa+1]=E9g E9g=Rue[E9g]end
local cab=#QHa
for R2J=1,cab//2 do QHa[R2J],QHa[cab+1-R2J]=QHa[cab+1-R2J],QHa[R2J]end
local OKP,YbS={{Position=Cyo(dM2,j8f)}},1
while YbS<cab do
local Maz=math.min(cab,YbS+50)
local aBn,SgS=QHa[YbS]%Gm9,QHa[YbS]//Gm9
while Maz>YbS+1 and not MfC(dM2,aBn,SgS,QHa[Maz]%Gm9,QHa[Maz]//Gm9)do Maz-=1 end
OKP[#OKP+1]={Position=Cyo(dM2,QHa[Maz])}
YbS=Maz
end
return Cyo(dM2,yqJ),OKP
end






local e61,ByM,Ngk=nil,0,false
local GGl=PTM.Position+Vector3.new(0,1.5,0)
local lKm=SmN:Lerp(GGl,0.5)
local function DT1(KgC)
if not BOl(SmN,KgC)then return false end

local PC5=a8g(KgC-SmN)
PC5=PC5.Magnitude>0.5 and PC5.Unit*math.min(8,PC5.Magnitude*0.5)or Vector3.zero
if not BOl(SmN+PC5,KgC)then return false end
for qzD,kto in ipairs(NCl)do
if qvx(kto.m,KgC,1.1)then return false end
end
return true
end


local Tio=OSA.jukeSpot
if Tio and not OSA.inPocket(dM2,Tio)and os.clock()-(OSA.jukeSpotAt or 0)<5 then
for CMC,yex in ipairs(Mzn)do
if CMC%16==0 and not UAn()then return nil end
if stH(yex.p,Tio)<1.5 then
if DT1(Vector3.new(yex.p.X,yex.p.Y+2.5,yex.p.Z))then e61,Ngk=yex,OSA.jukeDeep==true end
break
end
end
end
if not e61 then
local FPP=({28,56,90,130})[aox]or 90
for khh,Q6r in ipairs(Mzn)do
if khh%24==0 and not UAn()then return nil end
local iK5=Q6r.p
local vjM=Vector3.new(iK5.X,iK5.Y+2.5,iK5.Z)
if ByM>FPP then break end
local Qif=kY8(iK5)
if Qif then ByM+=1 end
if Qif and DT1(vjM)then
e61=e61 or Q6r
if BOl(GGl,vjM)and BOl(lKm,vjM)then e61,Ngk=Q6r,true break end
end
end
end


local znD
if Xgl.Handoff and not nV8.ordered and not NOC then
local o9u,u9b=OSA.bestDistractor(PTM.Position)
if o9u and u9b then
local eGz=aox>=4 and 18 or 14
for ulw,ZV3 in ipairs(Mzn)do
if ulw%24==0 and not UAn()then return nil end
if stH(ZV3.p,u9b)<=eGz and stH(ZV3.p,uG1)>stH(u9b,uG1)+1.5 then
znD=ZV3
break
end
end
end
end



if e61 and not Ngk and W4M>nMX+3 and nzV>40 then
e61=nil
OSA.jukeSpot=nil
end
local gte,V26=e61,Ngk and"deep"or"hide"
if znD and(not e61 or znD.s<=e61.s+1.5)then gte,V26=znD,"handoff"end
if gte then
if not(OSA.jukeSpot and stH(OSA.jukeSpot,gte.p)<1.5 and os.clock()-(OSA.jukeSpotAt or 0)<5)then OSA.jukeSpotAt=os.clock()end
OSA.jukeSpot,OSA.jukeDeep=gte.p,gte==e61 and Ngk
OSA.jukeDbg=("%s t%d/%d"):format(V26,ByM,#Mzn)
return A25(gte.id)
end
OSA.jukeDbg=("j0/%d"):format(#Mzn)
return nil
end)

local hTc
do
local function u5a(MOH)
local oXr=os.clock()
local iMO,gqg=S3p(),DgA()
if not(iMO and gqg)then return nil end
local OAt=Vpu()
MOH=MOH or OAt.chaser
local Azv=dXE
if not Azv or Azv.room~=iMO then Azv=Q12()end
local bLb=Azv and G1j(Azv)
if not bLb then return nil end
local onp=OSA.searchSlice(iMO,Azv)

if MOH and MOH.d<90 and(MOH.sees or os.clock()-(U6P.seenAt or 0)<2)then
local N5R,y0C=qe4(MOH)
if N5R then
OSA.plannedGoal,OSA.plannedPath,OSA.jukeAt=N5R,y0C,os.clock()
OSA.fleeDbg="juke "..tostring(OSA.jukeDbg)
return N5R
end
end
if not onp()then return nil end
local rJ5={}
for hbC,U82 in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local oPL=iMO:FindFirstChild(U82)
for rr4,EC5 in ipairs(oPL and oPL:GetChildren()or{})do
if rr4%16==0 and not onp()then return nil end
local fRr=TDG(EC5)
if fRr then
local JIS,O6F=vRw(Azv,va7(Azv,fRr))
if JIS and bLb[O6F*Azv.w+JIS]then rJ5[#rJ5+1]=fRr end
end
end
end
local uZv=OSA.thinkDepth()
local h14=({25,45,65,90})[uZv]or 65
local Z6P=({4,6,8,12})[uZv]or 8
local W0s=math.clamp((tonumber(Xgl.ThinkBudgetMs)or 14)*0.006,0.03,0.12)
for Jxk=1,h14 do
local BVS,bCP=math.random(0,Azv.w-1),math.random(0,Azv.h-1)
if bLb[bCP*Azv.w+BVS]then rJ5[#rJ5+1]=Cyo(Azv,bCP*Azv.w+BVS)end
end

local gU6=MOH and MOH.m or qA4(gqg.Position)
if gU6 then
local d4r=W4f(gU6,18)
if d4r then rJ5[#rJ5+1]=d4r end
end
local Nwd={}
for xlo,ObX in ipairs(rJ5)do
if xlo%8==0 and not onp()then return nil end
local JRZ=GCd(ObX,gqg,MOH)-(OSA.inPocket(Azv,ObX)and 90 or 0)
if JRZ>-math.huge then Nwd[#Nwd+1]={p=ObX,s=JRZ}end
end
table.sort(Nwd,function(KmV,cG3)return KmV.s>cG3.s end)
OSA.fleeDbg=("c%d s%d"):format(#rJ5,#Nwd)



local vmc=MOH
if not vmc then


for tX2,LL0 in ipairs(OAt.list)do
if LL0.sees and LL0.d<70 and(not vmc or LL0.d<vmc.d)then vmc=LL0 end
end
end
if vmc and vmc.d<70 then
local AJ7,MPM
for mkM=1,math.min(Z6P,#Nwd)do
if AJ7 and os.clock()-oXr>W0s then break end
local Fq8=wFP(Nwd[mkM].p)
if Fq8 and#Fq8>=2 then
local GAh=X4S(Fq8,gqg.Position,vmc.pos,vmc.d)
if GAh<0.2 then
OSA.plannedGoal,OSA.plannedPath=Nwd[mkM].p,Fq8
return Nwd[mkM].p
end
if not MPM or GAh<MPM then AJ7,MPM={Nwd[mkM].p,Fq8},GAh end
end
end


if(not AJ7 or MPM>0.25)and vmc.d<40 then
local CYE=fkE(vmc.pos)
if CYE then
OSA.plannedGoal,OSA.plannedPath=CYE[2].Position,CYE
OSA.fleeDbg="straight away"
return CYE[2].Position
end
end
if AJ7 then
OSA.plannedGoal,OSA.plannedPath=AJ7[1],AJ7[2]
return AJ7[1]
end
end
if#Nwd==0 and vmc then



local e0Y={}
for WlU,H3V in ipairs(rJ5)do
if WlU%8==0 and not onp()then return nil end
local yai=stH(H3V,vmc.pos)-vmc.d
if yai>4 and stH(H3V,gqg.Position)>8 and not OSA.inClosedElevator(H3V)then e0Y[#e0Y+1]={p=H3V,s=yai-stH(H3V,gqg.Position)*0.15-(OSA.inPocket(Azv,H3V)and 20 or 0)}end
end
table.sort(e0Y,function(y0J,HC8)return y0J.s>HC8.s end)
local Pwd,XQ3
for t8T=1,math.min(Z6P,#e0Y)do
if Pwd and os.clock()-oXr>W0s then break end
local p69=wFP(e0Y[t8T].p)
if p69 and#p69>=2 then
local QkS=X4S(p69,gqg.Position,vmc.pos,vmc.d)
if not XQ3 or QkS<XQ3 then Pwd,XQ3={e0Y[t8T].p,p69},QkS end
if QkS<0.2 then break end
end
end
if Pwd then
OSA.plannedGoal,OSA.plannedPath=Pwd[1],Pwd[2]
return Pwd[1]
end
end
return Nwd[1]and Nwd[1].p
end


hTc=function(V63)
local Jkj=os.clock()
OSA.noPfs=true
local TN7,lcz=pcall(u5a,V63)
OSA.noPfs=false
OSA.fleeMs=math.floor((os.clock()-Jkj)*1000)
if not TN7 then error(lcz,0)end
return lcz
end
end

local function Sh9()
local OUg,cWI=m5e("GeneratorsCompleted"),m5e("RequiredGenerators")
return type(OUg)=="number"and type(cWI)=="number"and cWI>0 and OUg>=cWI
end


local function ISu()
local l0h=ABZ()
if not l0h or l0h.Health<=1 then return false end
local H7n=Vpu()
local function GNR(EIx)
return not EIx.recalled and not zSP(EIx.m,EIx.p)and EIx.p.kind~="camper"and not EIx.p.zone
end
local Z7T=false
for ihP,PrJ in ipairs(H7n.list)do
if GNR(PrJ)then Z7T=true break end
end
if not Z7T then return false end
OSA.fleeing=true
local function Tpo(FCi,MwV,m1X,Ju8)
if not(FCi and#FCi>=2)then return false end
local yIh=a8g(m1X.pos-MwV)
local s2B=a8g(FCi[2].Position-MwV)
if s2B.Magnitude>0.5 and yIh.Magnitude>0.1 then
local TO7=m1X.d<16 and 0.15 or 0.35
if s2B.Unit:Dot(yIh.Unit)>TO7 then return false end
end
local eOr,zTI=0,MwV
local TjF=m1X.d<14 and math.max(m1X.d-1.5,6)or 12
for MA4=2,#FCi do
local Lri=FCi[MA4].Position
local rgM=a8g(Lri-zTI)
local zz4=rgM.Magnitude
local uKo=math.max(1,math.ceil(zz4/3))
for h8I=1,uKo do
local Fq6=zTI+rgM*(h8I/uKo)
local P2b=stH(Fq6,m1X.pos)
if P2b<TjF then return false end
if m1X.d>=14 and(m1X.d-P2b)/math.max(m1X.d,8)>0.28 then return false end
if m1X.d<14 and eOr+zz4*(h8I/uKo)>6 and P2b<m1X.d then return false end
for zqy,TIy in ipairs(Ju8)do
if TIy.m~=m1X.m and not TIy.recalled and not zSP(TIy.m,TIy.p)then
local TnH=math.max(13,TIy.p.kill+6)
local Awb=stH(Fq6,TIy.pos)
if Awb<TnH and Awb<TIy.d then return false end
end
end
end
eOr+=zz4
zTI=Vector3.new(Lri.X,MwV.Y,Lri.Z)
if eOr>45 then break end
end
return true
end
local function K88(pki,uFZ,Q4K)
local ogp=S3p()
local Zh5=ogp and ensureGrid(ogp)
if not Zh5 then return nil,nil end
local XhH,i2s=vRw(Zh5,va7(Zh5,pki.Position))
if not XhH then return nil,nil end
local D9Q=flood(Zh5,XhH,i2s)
local EC8={}
for xko,B31 in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local n93=ogp:FindFirstChild(B31)
for luu,CpA in ipairs(n93 and n93:GetChildren()or{})do
local KnK=TDG(CpA)
if KnK then
local bIP,Q4d=vRw(Zh5,va7(Zh5,KnK))
if bIP and D9Q[Q4d*Zh5.w+bIP]then EC8[#EC8+1]=KnK end
end
end
end
for lMg=1,60 do
local Eyd,BXp=math.random(0,Zh5.w-1),math.random(0,Zh5.h-1)
if D9Q[BXp*Zh5.w+Eyd]then EC8[#EC8+1]=Cyo(Zh5,BXp*Zh5.w+Eyd)end
end
local pxG=openGenerators()
local H95=a8g(pki.AssemblyLinearVelocity)
local Rx8=H95.Magnitude>3 and H95.Unit or nil
local iRz=a8g(uFZ.pos-pki.Position)
local QTi=iRz.Magnitude>0.5 and iRz.Unit or nil
local emL={}
for AOA,Hvw in ipairs(EC8)do
if OSA.handNear(Hvw,4)or OSA.inClosedElevator(Hvw)or MYS(Hvw)then continue end
local Prr=stH(Hvw,pki.Position)
if Prr<16 or Prr>68 then continue end
local Vub=stH(Hvw,uFZ.pos)
if Vub<math.max(18,uFZ.p.kill+11)then continue end
local URO=90
for EpY,ipk in ipairs(Q4K)do
if ipk.m~=uFZ.m and not ipk.recalled and not zSP(ipk.m,ipk.p)then
URO=math.min(URO,stH(Hvw,ipk.pos))
end
end
if URO<14 then continue end

local Jhw=math.min(qZs(Hvw),90)
local Voh=50
for ivP,A0H in ipairs(pxG)do
local XA1=genPrompt(A0H)
if XA1 then Voh=math.min(Voh,stH(Hvw,XA1.Position))end
end

local i2a=-math.abs(Vub-36)*1.2
local xgL=-math.abs(Prr-30)*0.5
local dMt=URO<26 and(26-URO)*4.5 or 0
local bt2=a8g(Hvw-pki.Position).Unit
local O99=Rx8 and(bt2:Dot(Rx8)*18)or 0
local b0E=QTi and(math.max(0,bt2:Dot(QTi))*35)or 0
local RML=Jhw*2.2+Voh*0.8+i2a+xgL+O99-dMt-b0E-(OSA.inPocket(Zh5,Hvw)and 140 or 0)
emL[#emL+1]={p=Hvw,s=RML}
end
table.sort(emL,function(VOi,BVt)return VOi.s>BVt.s end)
OSA.noPfs=true
local F59,zpu
for Opd=1,math.min(10,#emL)do
local ne8=wFP(emL[Opd].p)
if Tpo(ne8,pki.Position,uFZ,Q4K)then
F59,zpu=emL[Opd].p,ne8
break
end
end
OSA.noPfs=false
if F59 then return F59,zpu end
local Tyx=fkE(uFZ.pos)
if Tyx then return Tyx[2].Position,Tyx end
return nil,nil
end
local Upq,kjU,i93=nil,0,nil
local Vvv,CC6=nil,0
local xSf=math.random()<0.5 and 1 or-1
while iQW and Xgl.Autoplay and Xgl.PlayMode=="Distractor"do
local sWy,LtQ=DgA(),ABZ()
if not(sWy and LtQ and LtQ.Health>1)then break end
if Sh9()or OSA.departureSeconds()or xKN("InElevator")or not m5e("FloorActive")then break end
if Qkw()then task.wait(0.05)continue end
local SxX=OSA.handNear(sWy.Position,3)
if SxX then
GkJ="Avoiding Blot's hand"
CNK()
if OSA.quickAway(SxX.Position)then task.wait(0.25)end
continue
end
local MiW=os.clock()
local DVZ=Vpu()
local okW=DVZ.chaser or v3b(DVZ)


if not okW then
for PiY,agF in ipairs(DVZ.list)do
if not agF.recalled and not zSP(agF.m,agF.p)then
local FpS=agF.d<=math.max(19,agF.p.kill+11)
local BOm=not agF.busy and agF.sees and agF.d<math.max(32,agF.p.vision)
if(FpS or BOm)and(not okW or agF.d<okW.d)then
okW=agF
end
end
end
end
if okW then
Vvv,CC6=okW.m,MiW
elseif Vvv and MiW-CC6<2.2 then
for VOz,DR0 in ipairs(DVZ.list)do
if DR0.m==Vvv and GNR(DR0)and not DR0.busy and DR0.d<55 then
okW=DR0
break
end
end
end
if okW then
if i93~="kite"then
i93,Upq,kjU="kite",nil,0
if okW.d<22 then OSA.quickAway(okW.pos)end
end
GkJ="Distracting "..okW.p.name
q4F=("Kiting away from team (%d st)"):format(math.floor(okW.d))
if okW.d<math.max(15,okW.p.kill+8)then
Lif("emergency",0.35)
elseif okW.d<24 or okW.speed>fqt+0.5 or okW.approach>fqt-1 then
Lif("flee",0.35)
end
local r6b=Upq and stH(Upq,sWy.Position)<14
local U64=OSA.stuck>0.25 and MiW-kjU>0.25
if not Upq or r6b or U64 or MiW-kjU>0.5 or not OSA.points then
kjU=MiW
if r6b or U64 then OSA.checkPocket(sWy,okW)end
local AdQ,I34=K88(sWy,okW,DVZ.list)
if AdQ then
Upq=AdQ
VSM(I34 or{{Position=AdQ}})
else
Upq=nil
OSA.quickAway(okW.pos)
end
end

local zmv=OSA.points
local sVD=zmv and zmv[#zmv]and stH(zmv[#zmv].Position,sWy.Position)or 0
if sVD<5 then
Upq=nil
OSA.quickAway(okW.pos)
end
else
if i93~="pull"then
i93,Upq,kjU="pull",nil,0
end

local Sx2,ayY
local p38=dEI()
for MEK,dHB in ipairs(DVZ.list)do
if GNR(dHB)then
local rP2=120
for PNk,qy5 in ipairs(p38)do
rP2=math.min(rP2,stH(dHB.pos,qy5.pos))
end
local Fj3=(dHB.busy and 120 or 0)+(120-rP2)-dHB.d*0.45
if not ayY or Fj3>ayY then Sx2,ayY=dHB,Fj3 end
end
end
if not Sx2 then break end
GkJ="Pulling "..Sx2.p.name
q4F=Sx2.busy and"Taking aggro off teammate"or"Drawing Twisted attention"
if Sx2.d<24 then Lif("flee",0.3)end
local Tp5=OSA.stuck>0.3 and MiW-kjU>0.25
if Tp5 then xSf=-xSf end
local jTA=Upq and stH(Upq,sWy.Position)<6
if MiW-kjU>0.4 or not OSA.points or jTA or Tp5 then
kjU=MiW
local yNJ=a8g(sWy.Position-Sx2.pos)
local UjO=yNJ.Magnitude>0.1 and yNJ.Unit or Vector3.new(1,0,0)
local OeF
if Sx2.d>26 then

OeF=Sx2.pos+UjO*20
else

local W3e=Vector3.new(-UjO.Z,0,UjO.X)*xSf
OeF=Sx2.pos+UjO*20+W3e*14
end
OSA.noPfs=dXE~=nil and dXE.room==S3p()
local l9F=wFP(OeF)
OSA.noPfs=false
if l9F and#l9F>=2 then
Upq=l9F[#l9F].Position
VSM(l9F)
elseif Sx2.d<=26 then
xSf=-xSf
Upq=nil
OSA.quickAway(Sx2.pos)
else
Upq=OeF
VSM({{Position=OeF}})
end
end
end
task.wait(0.08)
end
CNK()
OSA.fleeing=false
return true
end


local function p6R()
OSA.fleeing=true
local DDG=Vpu()
local j2h=DDG.chaser or v3b(DDG)
local Gah=DgA()
local Egc=Gah and OSA.handNear(Gah.Position,3)
if Egc then
GkJ="Avoiding Blot’s hand"
CNK()
if OSA.quickAway(Egc.Position)then task.wait(0.25)end
OSA.fleeing=false
return
end
if OSA.soloReady and OSA.soloReady()and OSA.soloFlee and OSA.soloFlee()then
OSA.fleeing=false
return
end
if not j2h then
for TEL,jy9 in ipairs(DDG.list)do
if not jy9.recalled and not jy9.busy and not zSP(jy9.m,jy9.p)and jy9.d<Xgl.FleeRange and(not j2h or jy9.d<j2h.d)then j2h=jy9 end
end
end
if j2h and(j2h.chasing or j2h.sees or j2h.d<math.max(Xgl.FleeRange,35))then
OSA.quickAway(j2h.pos)
if j2h.chasing or j2h.sees then Lif("flee",0.6)end
end
if Gah and DDG.recallNear and not v3b(DDG)and not DDG.chaser and not DDG.seen and DDG.recallNear.d<18 and not MYS(Gah.Position)then
GkJ="Clearing recall route"
if OSA.quickAway(DDG.recallNear.pos)then task.wait(0.25)end
OSA.fleeing=false
return
end
local FrW,Bhl=hTc(DDG.chaser or v3b(DDG)),0
if not FrW and j2h and Gah then
local Ew4=fkE(j2h.pos)
if Ew4 then
VSM(Ew4)
task.wait(0.25)
else
OSA.quickAway(j2h.pos)
task.wait(0.2)
end
OSA.fleeing=false
return
end
local qle,GWq=0,os.clock()
local VKp=os.clock()
while iQW and Xgl.Autoplay and FrW do
local l7r=DgA()
if not l7r then break end
if Qkw()then task.wait(0.05)continue end
local caw=Vpu()
local GCa=caw.chaser or v3b(caw)
local saa,yYh=caw.seen,GCa~=nil
if OSA.handNear(l7r.Position,3)then break end
if caw.recalling and not saa and not yYh and not MYS(l7r.Position)then
if caw.recallNear.d<18 then
GkJ="Clearing recall route"
CNK()
if OSA.quickAway(caw.recallNear.pos)then task.wait(0.25)end
OSA.fleeing=false
return
elseif not Zld()then break end
end


if Sh9()and(not GCa or GCa.d>18 or os.clock()-GWq>2)then break end
if saa or yYh then VKp=os.clock()end
local JZS=stH(FrW,l7r.Position)<4
if JZS then
OSA.recentFlee=OSA.recentFlee or{}
table.insert(OSA.recentFlee,1,{p=l7r.Position,t=os.clock()})
while#OSA.recentFlee>5 do table.remove(OSA.recentFlee)end
end
GkJ=(JZS and not saa and not yYh)and"Hiding"or(yYh and"Escaping "..GCa.p.name or"Evading")
if yYh or(saa and caw.nearest<40)then Lif("flee",0.3)end

local Pnm=0
for xEB,VJc in ipairs(caw.list)do
if not zSP(VJc.m,VJc.p)and VJc.d<65 then
Pnm=math.max(Pnm,OSA.empoweredTier(VJc.m))
end
end
local FUK=1.2+Pnm*0.45+(OSA.isIced()and 0.4 or 0)
local Rlc=os.clock()-VKp
local xgF=caw.nearest
if not yYh and not saa and not MYS(l7r.Position)and(xgF>Xgl.FleeRange or Rlc>FUK)then
qle+=0.08
if qle>0.8 and Rlc>FUK then break end
else
qle=0
end
if not yYh and not saa and Rlc>FUK and not Zld()then break end
local Jil=OSA.handNear(FrW,1)or qA4(FrW,1.05)~=nil or c3Z(FrW)<(OSA.isIced()and 22 or 16)or qZs(FrW)<20
if JZS and not saa and not yYh and not Jil and Rlc<FUK then
CNK()
else


local bgo=yYh and OSA.jukeAt and os.clock()-OSA.jukeAt<3
local jvd=os.clock()-Bhl
local m2T=OSA.stuck>0.25 and jvd>0.25
if jvd>(bgo and 0.4 or 0.6)or not OSA.points or m2T then
Bhl=os.clock()


local rpI=yYh and stH(FrW,l7r.Position)<(bgo and 7 or 14)
if GCa and(rpI or m2T or JZS)then OSA.checkPocket(l7r,GCa)end
if Jil or JZS or rpI or m2T then
if GCa and GCa.p.kind=="ranged"and GCa.d<34 then
OSA.jukeSpot=nil
end
FrW=hTc(GCa)or FrW
end
local K6C=(OSA.plannedGoal==FrW and OSA.plannedPath)or wFP(FrW)
OSA.plannedGoal,OSA.plannedPath=nil,nil
if K6C and GCa and GCa.d<30 and#K6C>=2 then

local Swm=a8g(K6C[math.min(#K6C,2)].Position-l7r.Position)
local slW=a8g(GCa.pos-l7r.Position)
if Swm.Magnitude>1 and slW.Magnitude>0.5 and Swm.Unit:Dot(slW.Unit)>0.3 then
local yis=fkE(GCa.pos)
if yis then K6C,FrW=yis,yis[2].Position end
end
end
if K6C then VSM(K6C)else FrW=hTc(GCa)or FrW end
end
end

local Msx
for j0V,hoH in ipairs(caw.list)do
if not hoH.recalled and not zSP(hoH.m,hoH.p)and(not Msx or hoH.d<Msx.d)then Msx=hoH end
end
Msx=GCa or Msx
if Msx and Msx.d<(GCa and 35 or 20)then
local KhN=OSA.points
local RlE=KhN and KhN[#KhN]and stH(KhN[#KhN].Position,l7r.Position)or 0
if RlE<4 then
local EVj=fkE(Msx.pos)
if EVj then VSM(EVj)OSA.emergency=(OSA.emergency or 0)+1 end
end
end
task.wait(0.08)
end
OSA.fleeing=false
CNK()
end



do
local lDj={}
function z4p.logReport(LBJ,pMS)
if not Xgl.RecordDiagnostics or type(isfile)~="function"then return end
pcall(function()
if not isfile(LBJ)then lDj[LBJ]=0 end
if lDj[LBJ]==nil then lDj[LBJ]=#readfile(LBJ)end
local wWw=lDj[LBJ]
if wWw==false then return end
if wWw+#pMS>4*1024*1024 then
lDj[LBJ]=false
warn("[Vee's Controller] Log full: "..LBJ..". Move it to start a new log.")
return
end
if wWw==0 then writefile(LBJ,pMS)else appendfile(LBJ,pMS)end
lDj[LBJ]=wWw+#pMS
end)
end
end


z4p.spawn(function()
local RIR,spV,p0d,uH9={},nil,nil,nil


local uqf,KKj,gN6={},nil,os.clock()

OSA.focused=true
pcall(function()
local B0Z=game:GetService("UserInputService")
W1w(B0Z.WindowFocusReleased:Connect(function()OSA.focused=false end))
W1w(B0Z.WindowFocused:Connect(function()OSA.focused=true end))
end)
local BMv=0
local LII,a8W
while iQW do
pcall(function()
local cml,Fsr=ABZ(),DgA()
if VDX()~=uH9 then
uH9,spV,p0d=VDX(),nil,nil
table.clear(RIR)
BMv=0
end
if not(cml and Fsr)then spV,LII=nil,nil return end
local RU6=spV
local UaN=spV and cml.Health<spV and cml.Health>=0 and spV<=20
spV=cml.Health
if UaN then Ym1("Hit",("%d hearts left"):format(cml.Health),"Threat")end
local u9w=(Xgl.Autoplay or Xgl.RecordDiagnostics)and Vpu()
if UaN then
a8W=z4p.generation
LII=nil
z4p.react("hurt","Ouch. Cut to commercial!")
elseif not Xgl.Autoplay or cml.Health<=0 then
LII,a8W=nil,nil
elseif a8W==z4p.generation then
if not u9w.chaser or u9w.chaseD>u9w.chaser.p.kill+15 then a8W=nil end
else
local SUx,jnV=u9w.chaser,os.clock()
if LII and(LII.version~=z4p.generation or jnV-LII.at>8)then LII=nil end
if SUx and u9w.chaseD<SUx.p.kill+6 then
LII={at=jnV,version=z4p.generation,distance=SUx.p.kill+15}
elseif LII and u9w.nearest>LII.distance then
LII=nil
z4p.react("startled","That was WAY too close!")
end
end
if not Xgl.RecordDiagnostics then
table.clear(uqf)
table.clear(RIR)
p0d,KKj,OSA.travelFailure=nil,nil,nil
return
end
local ScY={}
for QZ2,Scj in ipairs(u9w.list)do
ScY[#ScY+1]=("%s d=%d v=%.0f ap=%.1f%s%s"):format(Scj.p.name,Scj.d,Scj.speed,Scj.approach or 0,Scj.chasing and" CHASE"or"",Scj.sees and" SEES"or"")..(Scj.busy and" BUSY"or"")
end
local VtX,Tyo=os.clock(),Fsr.Position
for NxB,Fu0 in ipairs(OSA.handZones())do
ScY[#ScY+1]=("Hand d=%.1f keepout=%.1f"):format(stH(Tyo,Fu0.pos),Fu0.radius)
end
local sJS=(p0d and VtX>p0d[1])and stH(Tyo,p0d[2])/(VtX-p0d[1])or 0
p0d={VtX,Tyo}
local GHF=OSA.points and#OSA.points or 0
local mGd=OSA.points and OSA.points[#OSA.points]and stH(OSA.points[#OSA.points].Position,Tyo)or-1
RIR[#RIR+1]=("%.1f pos=%d,%d hp=%d st=%d sprint=%s(%s) status=%s machine=%s mv=%.1f nav=%d/%d goal=%.0f stuck=%.1f mhz=%d fd=%s em=%d sec=%s lw=%d fps=%s | %s"):format(VtX,Tyo.X,Tyo.Z,cml.Health,xKN("CurrentStamina")or-1,
tostring(U6P.on),U6P.reason,GkJ,tostring(Cym()),sJS,OSA.i or 0,GHF,mGd,OSA.stuck or 0,zry,tostring(OSA.fleeDbg).."/"..tostring(OSA.fleeMs or 0).."ms",OSA.emergency or 0,tostring(OSA.sector),dXE and dXE.learned or 0,tostring(uQz and uQz.cap),table.concat(ScY,"; "))
if#RIR>40 then table.remove(RIR,1)end

if GaK and sJS<1 then BMv=(BMv or 0)+0.2 else BMv=0 end
if BMv>=0.6 and BMv<0.8 then
local mS9,En4=VDX(),{}
En4[#En4+1]=("ws=%.1f ps=%s anch=%s md=%.2f rekeys=%d sec=%s focus=%s"):format(cml.WalkSpeed,tostring(cml.PlatformStand),tostring(Fsr.Anchored),
cml.MoveDirection.Magnitude,OSA.rekeys or 0,tostring(OSA.sector),tostring(OSA.focused))
for Rsa,pZo in pairs(mS9 and mS9:GetAttributes()or{})do
local gRj=Rsa:lower()
if gRj:find("dessa")or gRj:find("grab")or gRj:find("stun")or gRj:find("freez")or gRj:find("slow")or gRj:find("daze")or gRj:find("caught")or gRj:find("cage")or gRj:find("lock")then
En4[#En4+1]=Rsa.."="..tostring(pZo)
end
end
uqf[#uqf+1]=("%.1f FROZE %s"):format(VtX,table.concat(En4," "))
end
if OSA.travelFailure then
uqf[#uqf+1]=("%.1f Solo Auto · %s"):format(VtX,OSA.travelFailure)
OSA.travelFailure=nil
end
local Ihd=GkJ.."|"..q4F
if Ihd~=KKj then
KKj=Ihd
uqf[#uqf+1]=("%.1f f%s pos=%d,%d hp=%d st=%d [%s] %s | %s"):format(VtX,tostring(m5e("Floor")),Tyo.X,Tyo.Z,cml.Health,
xKN("CurrentStamina")or-1,U6P.reason,GkJ,q4F)
end
if#uqf>0 and VtX-gN6>3 then
gN6=VtX
local ndv=table.concat(uqf,"\n").."\n"
uqf={}
pcall(function()
if not OSA.traceSize then OSA.traceSize=(isfile and isfile("dandy_trace.log"))and#readfile("dandy_trace.log")or 0 end
if appendfile and OSA.traceSize>0 and OSA.traceSize<400000 then
appendfile("dandy_trace.log",ndv)
OSA.traceSize+=#ndv
else
writefile("dandy_trace.log",ndv)
OSA.traceSize=#ndv
end
end)
end


local muX=u9w.chaser
if muX and u9w.chaseD<muX.p.kill+6 and VtX-(OSA.closeAt or-99)>15 then OSA.closeAt,OSA.closeWho=VtX,muX.p.name end
if OSA.closeAt and not OSA.closeDone and VtX-OSA.closeAt>2 then
OSA.closeDone=OSA.closeAt
local v9r=("==== CLOSE floor %s %s hp %d\n%s\n"):format(tostring(m5e("Floor")),tostring(OSA.closeWho),cml.Health,table.concat(RIR,"\n"))
z4p.logReport("dandy_hits.log",v9r)
end
if OSA.closeDone and OSA.closeDone~=OSA.closeAt then OSA.closeDone=nil end


if muX then OSA.chaseFrom=OSA.chaseFrom or VtX else OSA.chaseFrom,OSA.chaseDump=nil,nil end
if OSA.chaseFrom and VtX-(OSA.chaseDump or OSA.chaseFrom)>=8 then
OSA.chaseDump=VtX
local R06=("==== CHASE floor %s %s %ds in\n%s\n"):format(tostring(m5e("Floor")),muX.p.name,VtX-OSA.chaseFrom,table.concat(RIR,"\n"))
z4p.logReport("dandy_hits.log",R06)
end

if UaN then
local mlV=("==== HIT floor %s hp %d->%d\n%s\n"):format(tostring(m5e("Floor")),RU6,cml.Health,table.concat(RIR,"\n"))
z4p.logReport("dandy_hits.log",mlV)
end
end)
task.wait(0.2)
end
end)









local function LV0(iLP)
local ubw=YTT:FindFirstChildOfClass("PlayerGui")
return ubw and ubw:FindFirstChild(iLP)
end
local function K7F()
local ZzF=LV0("ScreenGui")
return ZzF and ZzF:FindFirstChild("Menu")
end
local NA3={barFired=false,barCur=nil,barAt=nil,
circFired=false,circLast=nil,circV=0,tapAt=0,
fishLastY=nil,fishV=0,jumpAt=0,result=""}
kp2="HUD"
pcall(function()
local lAj=require(hMZ.SharedUtils.HudPort)
if type(lAj.get)~="function"then return end
local function N2p(FQp)
local HV3,JbB=pcall(lAj.get,FQp)
if HV3 then return JbB end
return nil
end
NA3.hud,NA3.stopHud=N2p("Skillchecks"),N2p("StopGenerator")
end)
if not iQW then return end
local function Tez(t7o,l41)
if type(t7o)~="table"or type(t7o.get)~="function"then return nil end
local gWT,uEg=pcall(t7o.get,t7o,l41)
if gWT then return uEg end
return nil
end
local function oNc()
local N9M=Tez(NA3.hud,"horizontal")
return type(N9M)=="table"and N9M.sweepAt and N9M or nil
end


local tGb
do
local m96=c9A()
tGb=function(f6y,s95)
local mlv=m96[f6y]
local rka=mlv and mlv[s95]
if rka and rka.Parent and rka:IsDescendantOf(f6y)then return rka end
rka=f6y:FindFirstChild(s95,true)
if rka then
mlv=mlv or{}
mlv[s95]=rka
m96[f6y]=mlv
end
return rka
end
end
function NA3.visible(Qa3)
if not Qa3 then return false end
local JZW=Qa3
while JZW do
if JZW:IsA("GuiObject")and not JZW.Visible then return false end
if JZW:IsA("LayerCollector")then return JZW.Enabled end
JZW=JZW.Parent
end
return false
end
local function Npj()
local NPI=LV0("CircleSkillCheckGui")
local vhP=NPI and tGb(NPI,"SkillCheckFrame")
local Ws7=vhP and vhP.Visible and vhP:FindFirstChild("Container")
if not Ws7 then return nil end
local di7,v75,gn0=Ws7:FindFirstChild("ShrinkingCircle"),Ws7:FindFirstChild("YellowCircle"),Ws7:FindFirstChild("CenterHole")
if di7 and v75 and gn0 and NA3.visible(di7)then return di7,v75,gn0,Ws7:FindFirstChild("GreyCircle")end
end
local function vxt()
local Sed=LV0("TreadmillTapSkillCheckGui")
local IFI=Sed and tGb(Sed,"TapSkillCheckFrame")
return NA3.visible(IFI)and IFI or nil
end
local yQa
do
local UT8,AbD
yQa=function()
local DF1=YTT:FindFirstChildOfClass("PlayerGui")
if AbD and AbD.Parent and UT8.Parent==DF1 and UT8:GetAttribute("BarnabyArcadeSession")~=nil
and AbD:IsDescendantOf(UT8)and NA3.visible(AbD)then
return AbD
end
UT8,AbD=nil,nil



for M8W,tCW in ipairs(DF1 and DF1:GetChildren()or{})do
if tCW:GetAttribute("BarnabyArcadeSession")~=nil and(not tCW:IsA("LayerCollector")or tCW.Enabled)then
for dkA,mjR in ipairs(tCW:GetDescendants())do
if mjR:IsA("WorldModel")and NA3.visible(mjR)then
for OCy,Rm1 in ipairs(mjR:GetChildren())do
if Rm1:IsA("BasePart")and math.abs(Rm1.Position.X+13.5)<2 and Rm1.Size.Magnitude<2 then
UT8,AbD=tCW,mjR
return mjR
end
end
end
end
end
end
end
end


local function rBy()
local yhL=LV0("StealthLockGui")
if not yhL then return nil end
local Lgt,FLG=tGb(yhL,"Key"),tGb(yhL,"Pointer")
local GSn=Lgt and tGb(Lgt,"Tooth")
if Lgt and FLG and GSn and NA3.visible(FLG)and NA3.visible(GSn)then return GSn,FLG end
end
local function ZXh()
return oNc()~=nil or Npj()~=nil or vxt()~=nil or rBy()~=nil
end

local function jKP(Z3j)
local ik7=oNc()
if ik7~=NA3.barCur then NA3.barCur,NA3.barFired,NA3.barAt=ik7,false,nil end
if not ik7 or NA3.barFired then return end
if not NA3.barAt then
local ZlL,t64=tonumber(ik7.requiredStart),tonumber(ik7.requiredSize)
local HVq,YFv=tonumber(ik7.goldStart),tonumber(ik7.goldSize)
local qN9=(Xgl.PlayMode=="AbsoluteGrind")and 100 or Xgl.GoldRate
local BwJ
if HVq and YFv and math.random(100)<=qN9 then
BwJ=HVq+YFv*(0.42+math.random()*0.16)
elseif ZlL and t64 then

local lOm=0.08+math.random()*0.17
BwJ=ZlL+t64*(math.random()<0.5 and lOm or 1-lOm)
end
if not BwJ then return end
NA3.barAt=ik7.sweepAt+BwJ*(tonumber(ik7.sweepDuration)or 2)
end


local v8J=math.clamp(Z3j,1/240,0.25)
if os.clock()+v8J>=NA3.barAt-v8J*0.5 then
NA3.barFired=true
ROF()
end
end

local function Jak(x0C)
local rs1,sPE,wqW,lfX=Npj()
if not rs1 then NA3.circFired,NA3.circLast,NA3.circGood=false,nil,nil return end
local Hz1=rs1.Size.X.Offset/2
local nMR,NTe=sPE.Size.X.Offset/2,wqW.Size.X.Offset/2
if NA3.circLast and Hz1>NA3.circLast+15 then NA3.circFired,NA3.circGood=false,nil end
local xHX=(Xgl.PlayMode=="AbsoluteGrind")and 100 or Xgl.GoldRate
if NA3.circGood==nil then NA3.circGood=lfX~=nil and math.random(100)>xHX end
if NA3.circLast and Hz1<NA3.circLast and x0C>0 then NA3.circV=NA3.circV*0.5+((NA3.circLast-Hz1)/x0C)*0.5 end
NA3.circLast=Hz1
if NA3.circFired or Hz1<=0 then return end

local hml=(nMR+NTe-3)/2+0.5
if NA3.circGood and lfX then

local QSl=lfX.Size.X.Offset/2
if QSl>nMR+4 then hml=(nMR+QSl)/2 end
end
local wSL=math.clamp(x0C,1/240,0.25)

if Hz1-NA3.circV*wSL<=hml or(Hz1<=nMR and Hz1-NA3.circV*wSL*2<NTe-3)then
NA3.circFired=true
ROF()
end
end

local function B5X(SyH)
local XzE,Gyb=rBy()
if not XzE then NA3.lockX=nil return end
local gGX=XzE.AbsolutePosition.X+XzE.AbsoluteSize.X/2
local i30=Gyb.AbsolutePosition.X+Gyb.AbsoluteSize.X/2
local rX3=os.clock()
if NA3.lockX and SyH>0 then
local itJ=(gGX-NA3.lockX)/SyH

NA3.lockV=(NA3.lockV and(itJ>0)==(NA3.lockV>0))and NA3.lockV*0.5+itJ*0.5 or itJ
end
NA3.lockX=gGX
local GId=NA3.lockV
if not GId or math.abs(GId)<20 or rX3-(NA3.lockAt or 0)<0.15 then return end
local LzW=i30-gGX
local nlk=math.clamp(SyH,1/240,0.25)

local J1z=LzW/GId
if(J1z>=0 and J1z<=nlk*1.5)or math.abs(LzW)<=2 then
NA3.lockAt=rX3
ROF()
end
end

local function zaD()
if not vxt()then return false end
if os.clock()-NA3.tapAt>0.07+math.random()*0.03 then
NA3.tapAt=os.clock()
ROF()
end
return true
end



local function wrn()
local U8w=VDX()
if U8w and(U8w:GetAttribute("TreadmillMode")or U8w:GetAttribute("TreadmillForceMovement"))then return true end
local ols=U8w and U8w:FindFirstChild("Decoding")
local XwY=ols and ols.Value
local KlY=typeof(XwY)=="Instance"and XwY:GetAttribute("MinigameType")
return type(KlY)=="string"and KlY:lower():find("treadmill")~=nil
end










local rXU,YvO=-13.5,0.4
local function GcI(ng8,zB8,kdw,Rhr,zhm,vG1,evw)

local FhG=math.clamp(evw or 1/60,1/120,1/20)
local utk,w7q,cjZ=0,vG1 and 1 or-1,vG1 and 0 or-9
local xx6=3600/(2*kdw)
while utk<0.75 do
utk+=FhG
if w7q==0 then zB8=math.max(math.max(zB8,0)+48,60)w7q=-1
elseif w7q>0 then w7q-=1 end
zB8=math.max(-120,zB8-kdw*FhG)
ng8+=zB8*FhG
if ng8>14.6 or ng8<-14.6 then return utk end
local V8W=zhm*utk
local qRe,j1x,rLl
for Gkx,PMZ in ipairs(Rhr)do
local LOt=PMZ[1]-V8W
if math.abs(LOt-rXU)<PMZ[4]/2+YvO and(ng8-YvO<PMZ[2]or ng8+YvO>PMZ[3])then return utk end
if LOt+PMZ[4]/2>rXU-YvO and(not qRe or LOt<qRe)then qRe,j1x,rLl=LOt,PMZ[2],PMZ[3]end
end
local TXm=j1x and math.max(rLl-0.4-xx6,j1x+0.6)or-6
if w7q<0 and utk-cjZ>0.1 and zB8<=2 and ng8<=TXm then w7q,cjZ=1,utk end
end
return 99
end
local function Jfc(LxE)
local qXC=yQa()
if not qXC then NA3.fishLastY=nil return false end
local Fcr,Koj=nil,{}
for SiY,xO6 in ipairs(qXC:GetChildren())do
if xO6:IsA("Model")and xO6.Name=="ObstacleSet"then
local Prn={}
for eBr,y6O in ipairs(xO6:GetChildren())do
if y6O:IsA("BasePart")and y6O.CanQuery then Prn[#Prn+1]=y6O end
end
if#Prn>=2 then
table.sort(Prn,function(UyQ,hYM)return UyQ.Position.Y>hYM.Position.Y end)
local gUI,CeS=Prn[1],Prn[#Prn]
Koj[#Koj+1]={gUI.Position.X,CeS.Position.Y+CeS.Size.Y/2,gUI.Position.Y-gUI.Size.Y/2,gUI.Size.X,xO6}
end
elseif xO6:IsA("BasePart")and math.abs(xO6.Position.X-rXU)<2 and xO6.Size.Magnitude<2 then
Fcr=xO6
end
end
if not Fcr then return true end
local Mjl,LLz=Fcr.Position.Y,os.clock()
if NA3.fishLastY and LxE>0 then
local fIf=(Mjl-NA3.fishLastY)/LxE

if LLz-NA3.jumpAt>0.2 and NA3.fishPrevV and LxE<0.1 then
local GbB=(NA3.fishPrevV-fIf)/LxE
if GbB>40 and GbB<500 then NA3.fishA=(NA3.fishA or 225)*0.8+GbB*0.2 end
end
NA3.fishPrevV,NA3.fishV=fIf,fIf
end
NA3.fishLastY=Mjl

NA3.obsX=NA3.obsX or c9A()
for nBC,Owf in ipairs(Koj)do
local qZ2=NA3.obsX[Owf[5]]
if qZ2 and LxE>0 and qZ2>Owf[1]then
local ltm=(qZ2-Owf[1])/LxE
if ltm>3 and ltm<60 then NA3.obsSpeed=(NA3.obsSpeed or 13)*0.8+ltm*0.2 end
end
NA3.obsX[Owf[5]]=Owf[1]
end

local y8D={}
for ktL,KpT in ipairs(Koj)do
if KpT[1]+KpT[4]/2>rXU-3 then y8D[#y8D+1]=KpT end
end
table.sort(y8D,function(RIs,eXI)return RIs[1]<eXI[1]end)
while#y8D>4 do table.remove(y8D)end
if LLz-NA3.jumpAt<0.07 then return true end
local zfb,q74,Li1=NA3.fishA or 225,NA3.fishV or 0,NA3.obsSpeed or 13
local FEV=GcI(Mjl,q74,zfb,y8D,Li1,false,LxE)
if FEV<99 and GcI(Mjl,q74,zfb,y8D,Li1,true,LxE)>FEV then
NA3.jumpAt=LLz
ROF()
end
return true
end

do
local MsQ=os.clock()
W1w(XDc.RenderStepped:Connect(function()
local s7L=os.clock()
local QIj=s7L-MsQ
MsQ=s7L
if not iQW or game:GetService("UserInputService"):GetFocusedTextBox()then return end
if Xgl.AutoSkillCheck then
pcall(jKP,QIj)
pcall(Jak,QIj)
pcall(B5X,QIj)
end
if Xgl.AutoTreadmill then
pcall(zaD)
if wrn()then Lif("treadmill",0.3)end
end
if Xgl.AutoBarnaby then pcall(Jfc,QIj)end
end))
end


local function mvZ()
kp2="planner"

local function EJ2()
local k5o=S3p()
local pyb=k5o and k5o:FindFirstChild("Generators")
return pyb and pyb:GetChildren()or{}
end
local function Xef(fzw,ys7)
local nFs=fzw:FindFirstChild("Stats")
local rTB=nFs and nFs:FindFirstChild(ys7)
if not rTB then return nil end
if ys7=="Completed"then
if rTB:IsA("BoolValue")then return rTB.Value end
return nil
end
if ys7=="ActivePlayer"then return rTB:IsA("ObjectValue")and rTB.Value or nil end
if rTB:IsA("NumberValue")or rTB:IsA("IntValue")then
local ZgG=rTB.Value
if type(ZgG)=="number"and math.abs(ZgG)<math.huge then return ZgG end
end
return nil
end
local function zav(ZEd)
local pRa=ZEd:FindFirstChild("Prompt")
return pRa and pRa:IsA("BasePart")and pRa or nil
end

local function wXS(JFz)
local Ko1=DgA()
local Ns1,beq,pSU
for cfE,IaP in ipairs(JFz:GetChildren())do
if IaP:IsA("BasePart")and IaP.Name:match("^Prompt%d*$")then
local xmX=IaP:FindFirstChildWhichIsA("ProximityPrompt",true)
if xmX and xmX.Enabled then
local IaR=Ko1 and stH(IaP.Position,Ko1.Position)or 0
if not pSU or IaR<pSU then Ns1,beq,pSU=IaP,xmX,IaR end
end
end
end
return Ns1,beq
end
local function UJR(YG9)
local Wp4=YG9 and YG9:FindFirstChild("Stats")
local function yac(nWs)
local ivk=Wp4 and Wp4:FindFirstChild(nWs)
return ivk and ivk.Value or 0
end
local Z8L=yac("DecodeSpeedModifier")
return yac("DecodeSpeed")*(Z8L>0 and Z8L or 1)+yac("SkillCheckValue")*0.1
end
local function SpT(nNo)
for GXx,map in ipairs(EJ2())do
if Xef(map,"ActivePlayer")==nNo and not Xef(map,"Completed")then return map end
end
end

local function wxI(AQW)
if not Xgl.Yield then return false end
local Uin=zav(AQW)
if not Uin then return false end
local vrB=tostring(AQW:GetAttribute("MinigameType")or""):lower():find("treadmill",1,true)
local function d7V(bfR)
if not vrB then return UJR(bfR)end
local UHl=bfR and bfR:FindFirstChild("Stats")
local vd3=UHl and UHl:FindFirstChild("RunSpeed")
local vGc=UHl and UHl:FindFirstChild("RunSpeedModifier")
return vd3 and vd3.Value*(vGc and vGc.Value or 1)or 0
end
local gW0=d7V(VDX())
for sFA,e4l in ipairs(lzw())do
local fav=vDQ:GetPlayerFromCharacter(e4l)
local cY9=e4l:FindFirstChildOfClass("Humanoid")
if fav and fav~=YTT and cY9 and cY9.Health>0 and d7V(e4l)>gW0
and stH(e4l:GetPivot().Position,Uin.Position)<Xgl.YieldRange then
local zCQ=SpT(e4l)
if not zCQ or zCQ==AQW then return true end
end
end
return false
end
local function aFY(csu)
local Fq0=Xef(csu,"ActivePlayer")

if Fq0~=nil and Fq0~=VDX()and not csu:FindFirstChild("Prompt2")then return true end
return wxI(csu)
end
local function Nrf(qFg)
local wF7=VDX()
if not wF7 or not qFg then return false end
local sT5=wF7:FindFirstChild("Decoding")
return(sT5 and sT5.Value==qFg)or Xef(qFg,"ActivePlayer")==wF7
end


jvR=function()
if not Cym()then return true end



local FsM=os.clock()+6
local uX5=z4p.generation
while iQW and Xgl.Autoplay and uX5==z4p.generation and Cym()and os.clock()<FsM do
local t6a=os.clock()+1.5
while ZXh()and os.clock()<t6a do task.wait(0.03)end
if not iQW or not Xgl.Autoplay or uX5~=z4p.generation or not Cym()then break end
local iGL=K7F()
local wFE=iGL and iGL:FindFirstChild("StopGenerator")


local IRP=Tez(NA3.stopHud,"shown")
if wFE and wFE.Visible then ROB(wFE)
elseif IRP~=false then mep(yN0.GeneratorStop,0.06)end
task.wait(0.3)
end
return not Cym()
end

local zpa=c9A()


local function NPX(VTV)
local OkO,O1M=0,nil
if OSA.handNear(VTV,1)then OkO=600 end

for JUy,clt in ipairs(EJ2())do
local HEH=tonumber(clt:GetAttribute("DessaAlarmAt"))
local ZAU=clt:FindFirstChild("Prompt")
if HEH and ZAU and workspace:GetServerTimeNow()-HEH<20 and stH(ZAU.Position,VTV)<20 then OkO=math.max(OkO,650)end
end
for sxx,nE5 in ipairs(Vpu().list)do
local OwF=nE5.p
local ZK6=stH(nE5.pos,VTV)
if OwF.zone and ZK6<OwF.zone+12 then return 900,nE5 end
if OwF.kind=="camper"and ZK6<30 then return 700,nE5 end
if not zSP(nE5.m,OwF)then
local qgf=Xgl.GenAvoidRange*(Xgl.PlayMode=="Survivalist"and 1.25 or 1)
local N5Q=ZK6
if OSA.thinkDepth()>=2 then
local qvN=OSA.predictPos(nE5,OSA.thinkHorizon())
N5Q=math.min(ZK6,stH(qvN,VTV))
end
if OwF.lethal and N5Q<(nE5.busy and 20 or math.max(qgf,50))then return 900,nE5 end
local Sn3=qgf*(OwF.vision/60)
local CF2=N5Q<Sn3 and(Sn3-N5Q)/Sn3*400 or 0
if nE5.busy then CF2*=0.15 end
if(nE5.chasing or nE5.sees)and not nE5.busy and N5Q<Sn3+15 then CF2=math.max(CF2,300)end
if CF2>OkO then OkO,O1M=CF2,nE5 end
end
end
return OkO,O1M
end

local IRg=c9A()
local function fIj(xUq,Wrv)
local LP6=IRg[xUq]
if LP6 and os.clock()-LP6.at<4 then return LP6.len end
local CEe=DgA()
local azO=CEe and stH(Wrv,CEe.Position)or math.huge


local nf7
if CEe and OSA.thinkDepth()>=2 and dXE and dXE.room==S3p()then
local GfS=OSA.noPfs
OSA.noPfs=true
nf7=K8P(Wrv)
OSA.noPfs=GfS
end
if nf7 then
azO=0
local TOd=CEe.Position
for jzi,V90 in ipairs(nf7)do azO+=stH(TOd,V90.Position)TOd=V90.Position end
azO+=stH(TOd,Wrv)
else
azO*=1.35
end
IRg[xUq]={at=os.clock(),len=azO}
return azO
end



local function yth(EWe)
local idg,BpR=Xef(EWe,"CurrentAmount"),Xef(EWe,"RequiredAmount")
return(idg and BpR and BpR>0)and idg/BpR or 0
end
local function tmm()
local wl9=workspace:FindFirstChild("Elevators")
local GAx=wl9 and wl9:FindFirstChild("Elevator")
local aXa=GAx and GAx:FindFirstChild("Base")
if not aXa then return nil end
local Xuo,HwE=nil,100
for FS3,lYB in ipairs(EJ2())do
local li3=zav(lYB)
if li3 and Xef(lYB,"Completed")==false then
local kqG=stH(li3.Position,aXa.Position)
if kqG<HwE then Xuo,HwE=lYB,kqG end
end
end
return Xuo
end
local function PeU()
return(m5e("RequiredGenerators")or 0)-(m5e("GeneratorsCompleted")or 0)
end
local function sid(Ah1)
local n3T,ya3={},os.clock()
for YiZ,Nlu in ipairs(EJ2())do
if Xef(Nlu,"Completed")==false and select(2,wXS(Nlu))~=nil and(Ah1 or ya3>(zpa[Nlu]or 0))and not aFY(Nlu)then
n3T[#n3T+1]=Nlu
end
end
return n3T
end

function OSA.machineStyle()
local n6q=OSA.toonStyle()
local LvQ=math.max(1,U6P.runSpeed())
local Mxd=math.clamp((tonumber(xKN("CurrentStamina"))or 100)/150,0,1)
local r1D=UJR(VDX())
local aec=math.clamp(24/LvQ,0.65,1.65)
local q8e=workspace:FindFirstChild("Elevators")
local KiS=q8e and q8e:FindFirstChild("Elevator")
local GuI=KiS and KiS:FindFirstChild("Base")
local CKV=GuI and GuI.Position
local cZV=n6q.wide or(n6q.blackout and m5e("BlackOut"))or(n6q.lowHeart and ABZ()and ABZ().Health<=2)
local Izq=dEI()
local uy0=#Izq
local ODg=M47(VDX())*(n6q.quiet and 1.35 or 1)
return function(pMr,LTc,mFW,eWZ,OnZ,cZC)
local QrO={route=mFW*aec,threat=eWZ*ODg,crowd=cZC<25 and 600 or 0}
local XOo=n6q.fresh or 0
if n6q.groupWork and uy0==0 then XOo*=0.45 end
QrO.progress=(XOo-60)*OnZ-(n6q.untouched and OnZ==0 and 32 or 0)
if CKV then
local d8L=math.min(stH(CKV,LTc),180)
QrO.home=d8L*(n6q.home or 0)
if cZV and uy0>0 and Mxd>0.4 then QrO.range=-d8L*0.22 end
end
if n6q.reach then
for wvN,mdY in ipairs(Izq)do
if stH(LTc,mdY.pos)<=n6q.reach then QrO.support=-26;break end
end
end
local cTQ=tostring(pMr:GetAttribute("MinigameType")or""):lower()
if cTQ:find("treadmill",1,true)then
QrO.fit=math.clamp((r1D-1)*32+(24-LvQ)*3+(0.5-Mxd)*35,-55,55)
-(n6q.runner and 24 or 0)
else
QrO.fit=-math.clamp(r1D-1,-1,1)*24*(1-OnZ)
end
local cJw=0
for Wmg,edy in pairs(QrO)do cJw+=edy end
return cJw,QrO
end,n6q
end

function OSA.machineReason(kwJ,fno)
if not fno then return"Only available machine"end
local WJH,jUQ="Equally ranked machines",0
for qds,iig in ipairs({
{"route","Shorter route"},{"threat","Less Twisted exposure"},{"crowd","Less crowded"},
{"progress",kwJ.progress<0 and"Progress advantage"or"Fresh machine bonus"},
{"home","Closer to elevator"},{"range","Covers more of the floor"},
{"support","In support range"},{"fit","Better fit for Toon stats"},
{"reserve","Saving elevator machine"},
})do
local Mps=(fno[iig[1]]or 0)-(kwJ[iig[1]]or 0)
if Mps>jUQ then WJH,jUQ=iig[2],Mps end
end
return WJH
end
local function f9j()
local STp=DgA()
if not STp then return nil end
local M4X,WL2,TPn,Hbt=nil,math.huge,0,nil


local niL=sid()
if#niL==0 then niL=sid(true)end
local mix=OSA.soloReady()
local x6M=Xgl.PlayMode=="Survivalist"and 180 or 300
local bZo=not mix and tmm()or nil
local drJ,Rm7=OSA.machineStyle()
local Zey,tLy,f28=nil,nil,math.huge
for f32,QE8 in ipairs(niL)do
local FXy=zav(QE8)
if not FXy then continue end
local pO0=FXy.Position
local VMP,eeV=NPX(pO0)
local paX,py8=Xef(QE8,"CurrentAmount"),Xef(QE8,"RequiredAmount")
local sX8=(paX and py8 and py8>0)and paX/py8 or 0
local WxG,xUp=drJ(QE8,pO0,fIj(QE8,pO0),VMP,sX8,qZs(pO0))
if bZo and QE8==bZo and PeU()>1 and OSA.finishElev~=QE8 then
xUp.reserve=Rm7.prime and 0 or 400
WxG=sX8>=0.5 and math.huge or WxG+xUp.reserve
end
if VMP>=x6M then WxG+=10000;xUp.threat+=10000 end
if WxG<WL2 then
f28,tLy=WL2,Zey
M4X,WL2,TPn,Hbt,Zey=QE8,WxG,VMP,eeV,xUp
elseif WxG<f28 then
f28,tLy=WxG,xUp
end
end


if not M4X and bZo and table.find(niL,bZo)then
local y7I=false
for suJ,F6n in ipairs(EJ2())do
local WxZ=Xef(F6n,"ActivePlayer")
if F6n~=bZo and Xef(F6n,"Completed")==false and WxZ~=nil and WxZ~=VDX()then y7I=true break end
end
if y7I or OSA.primedMachine~=bZo then OSA.primedSince=nil end
OSA.primedMachine=bZo
if not y7I then OSA.primedSince=OSA.primedSince or os.clock()end
if OSA.primedSince and os.clock()-OSA.primedSince>6 then
OSA.finishElev=bZo
local rpJ,yDK=NPX(zav(bZo).Position)
return bZo,rpJ,yDK,"Team needs the primed machine"
end
else
OSA.primedSince,OSA.primedMachine=nil,nil
end
return M4X,TPn,Hbt,M4X and(f28==WL2 and"Equally ranked machines"or OSA.machineReason(Zey,tLy))
end


local function YCu(Rg7)
local ZPS,jwX=dXE,DgA()
if not(ZPS and jwX and ZPS.room==S3p())then ZPS=Q12()end
if not(ZPS and jwX)then return nil end
local Qbj=G1j(ZPS)
if not Qbj then return nil end
local XKF,gcM
for lSw=1,120 do
local FcZ,WGf=math.random(0,ZPS.w-1),math.random(0,ZPS.h-1)
local x16=WGf*ZPS.w+FcZ
if Qbj[x16]then
local D4X=Cyo(ZPS,x16)
local tvx=stH(D4X,Rg7)
if tvx>28 and tvx<55 then
local VBm=GCd(D4X,jwX,Vpu().chaser)
if VBm>-math.huge and(not gcM or VBm>gcM)then XKF,gcM=D4X,VBm end
end
end
end
return XKF
end
local function LYy(EnE,fpt)
local ih6=zav(EnE)
if not ih6 or not ih6:IsA("BasePart")then return end
local FPe=Xgl.PlayMode=="Survivalist"and 180 or 300

for Vq7,kSX in ipairs(sid())do
if kSX~=EnE then
local jcZ=zav(kSX)
if jcZ and NPX(jcZ.Position)<FPe then
zpa[EnE]=os.clock()+6
return
end
end
end
local udx=ih6.Position
GkJ="Waiting for "..(fpt and fpt.p.name or"Twisted").." to move off"
if not OSA.soloReady()then
local Z91=YCu(udx)
local IzJ=DgA()
if Z91 and IzJ and stH(Z91,IzJ.Position)>6 then n0b(Z91,4,Zld)end
end
local a0t=os.clock()+3
while iQW and Xgl.Autoplay and os.clock()<a0t do
if Zld()or Xef(EnE,"Completed")~=false then return end
if NPX(udx)<FPe then return end
for qDT,kjP in ipairs(sid())do
if kjP~=EnE then
local k4D=zav(kjP)
if k4D and NPX(k4D.Position)<FPe then
zpa[EnE]=os.clock()+6
return
end
end
end
task.wait(0.2)
end
zpa[EnE]=os.clock()+8
end



function z4p.cancelTrip()
local GJH=z4p.travelTween
z4p.travelTween=nil
if GJH then pcall(function()GJH:Cancel()end)end
if z4p.tweenNoclip and not z4p.hidingInProp then
z4p.tweenNoclip=false
z4p.tweenNoclipUntil=os.clock()+1.5
end
if z4p.releaseNoclip then z4p.releaseNoclip()end
end



do
local VRe,hDk,iy6,MwZ,Yid={},nil,nil,nil,nil
local inl=OverlapParams.new()
inl.FilterType=Enum.RaycastFilterType.Include
inl.RespectCanCollide=true
local Lf7={ForceZone=1,MonsterBlocker=1,SpawnZones=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local function STV(FuU)
for aXX,vmG in pairs(VRe[FuU])do vmG:Destroy()end
VRe[FuU]=nil
end
function z4p.clearWalls()
for sVx in pairs(VRe)do STV(sVx)end
hDk,iy6,MwZ,Yid=nil,nil,nil,nil
end
local Ldk=RaycastParams.new()
Ldk.FilterType=Enum.RaycastFilterType.Include
Ldk.RespectCanCollide=true
local function JXW(lWa,GCD,ALv,Gbl)
if lWa==Gbl or not lWa.Anchored or not lWa.CanCollide or Lf7[lWa.Name]then return false end
if lWa:IsA("WedgePart")or lWa:IsA("CornerWedgePart")or lWa:IsA("Terrain")then return false end

if math.max(lWa.Size.X,lWa.Size.Z)>=40 and lWa.Size.Y<=10 then return false end
local ub8,jJr=lWa.CFrame,lWa.Size*0.5
local ODz=math.abs(ub8.RightVector.Y)*jJr.X+math.abs(ub8.UpVector.Y)*jJr.Y+math.abs(ub8.LookVector.Y)*jJr.Z
local L75=lWa.Position.Y+ODz
local irt=lWa.Position.Y-ODz

if L75<=ALv+1.0 or(math.max(lWa.Size.X,lWa.Size.Z)>=14 and L75<=GCD.Y+0.5)then return false end

if(L75-irt)<=1.6 and L75<=ALv+1.8 then return false end

if math.abs(ub8.UpVector.Y)>=0.45 and jJr.Y<=2.5 then
local tGG=ub8:PointToObjectSpace(Vector3.new(GCD.X,ALv,GCD.Z))
if math.abs(tGG.X)<=jJr.X+2 and math.abs(tGG.Z)<=jJr.Z+2 and tGG.Y>=jJr.Y-1.2 then
return false
end
end

if irt>=GCD.Y+3.2 then return false end
return true
end
local function yX2()
local VZj,Pxm,axu,IC3=VDX(),S3p(),DgA(),ABZ()
local DcN=z4p.tweenNoclip or z4p.hidingInProp or(z4p.tweenNoclipUntil and os.clock()<z4p.tweenNoclipUntil)
if not(iQW and(Xgl.ManualNoclip or DcN)and VZj and Pxm and axu and IC3
and VZj.Parent==Uhl()and m5e("FloorActive")and IC3.Health>0)
or z4p.noclip or axu.Anchored or IC3.Sit or(xKN("InElevator")and not DcN)then
if hDk then z4p.clearWalls()end
return
end
local xOE=workspace:FindFirstChild("Borders")
local hEq=workspace:FindFirstChild("Elevators")
if VZj~=hDk or Pxm~=iy6 or xOE~=MwZ or hEq~=Yid then
if VZj~=hDk or Pxm~=iy6 then z4p.clearWalls()end
hDk,iy6,MwZ,Yid=VZj,Pxm,xOE,hEq
local o9A={Pxm}
if xOE then o9A[#o9A+1]=xOE end
if hEq then o9A[#o9A+1]=hEq end
inl.FilterDescendantsInstances=o9A
Ldk.FilterDescendantsInstances=o9A
end
local oKU=Pxm:FindFirstChild("Monsters")
local kc5=axu.Position.Y-(axu.Size.Y*0.5+math.max(0,IC3.HipHeight))
local wHE=workspace:Raycast(axu.Position,Vector3.new(0,-(axu.Size.Y*0.5+math.max(0,IC3.HipHeight)+1.5),0),Ldk)
local PkA=wHE and wHE.Instance or nil
local axO=DcN and Vector3.new(20,8,20)or Vector3.new(16,7,16)
local BCC,wTT={},nil
for UJv,B7E in ipairs(workspace:GetPartBoundsInBox(axu.CFrame,axO,inl))do
if not JXW(B7E,axu.Position,kc5,PkA)or(oKU and B7E:IsDescendantOf(oKU))then continue end
BCC[B7E]=true
local Jvr=VRe[B7E]or{}
VRe[B7E]=Jvr
wTT=wTT or VZj:GetDescendants()
for A8D,YMw in ipairs(wTT)do
if YMw:IsA("BasePart")and not Jvr[YMw]then
local mG5=Instance.new("NoCollisionConstraint")
mG5.Part0,mG5.Part1=YMw,B7E
mG5.Parent=YMw
Jvr[YMw]=mG5
end
end
for wlO,Ngp in pairs(Jvr)do
if not wlO:IsDescendantOf(VZj)then Ngp:Destroy();Jvr[wlO]=nil end
end
end
for qI7 in pairs(VRe)do if not BCC[qI7]then STV(qI7)end end
end
z4p.refreshWalls=function()
pcall(yX2)
end
W1w(XDc.Stepped:Connect(function()


local JyZ=z4p.hidePart
if JyZ then
local VHM=DgA()
local Tes=false
if VHM and JyZ.Parent then
local NMT,aU6=JyZ.CFrame:PointToObjectSpace(VHM.Position),JyZ.Size*0.5
Tes=math.abs(NMT.X)<=aU6.X+1.5 and math.abs(NMT.Y)<=aU6.Y+3 and math.abs(NMT.Z)<=aU6.Z+1.5
end
if Tes then
z4p.tweenNoclipUntil=os.clock()+0.5
elseif not z4p.hidingInProp then
z4p.hidePart=nil
end
end
local Pnn=z4p.tweenNoclip or z4p.hidingInProp or(z4p.tweenNoclipUntil and os.clock()<z4p.tweenNoclipUntil)
if not(Xgl.ManualNoclip or Pnn)then
if hDk then z4p.clearWalls()end
return
end
local F7N,Jen=pcall(yX2)
if not F7N then
z4p.clearWalls()
z4p.tweenNoclip,z4p.hidingInProp,z4p.tweenNoclipUntil=false,false,nil
Xgl.ManualNoclip=false
z4p.fault("Manual noclip",Jen)
end
end))
end



function z4p.endNoclip()
local vq1=z4p.noclip
if not vq1 then return end
z4p.noclip=nil
vq1.connection:Disconnect()
for kOD in pairs(vq1.parts)do
if kOD.Parent then kOD.CanCollide=true end
end
end
function z4p.startNoclip(Qf9,CC1)
if z4p.noclip then z4p.noclip.releaseAt=nil return end
local lnt={parts={},inside=CC1}
z4p.noclip=lnt
local function xEW()
for qrT,gew in ipairs(Qf9:GetDescendants())do
if gew:IsA("BasePart")and gew.CanCollide then lnt.parts[gew]=true gew.CanCollide=false end
end
end
lnt.connection=XDc.Stepped:Connect(function()
if lnt.releaseAt and(os.clock()>lnt.releaseAt or not lnt.inside())then z4p.endNoclip()return end
xEW()
end)
xEW()
end


function z4p.releaseNoclip()
local wcj=z4p.noclip
if not wcj then return end
if not iQW or not Xgl.Noclip then z4p.endNoclip()return end
wcj.releaseAt=wcj.releaseAt or os.clock()+3
end

function OSA.soloReady()
if not(iQW and Xgl.Autoplay and Xgl.SoloAuto)then return false,"Solo Auto off"end
local v0w=vDQ:GetPlayers()
if#v0w~=1 or v0w[1]~=YTT then return false,"Multiplayer"end
local u0V,NkW=Uhl(),VDX()
if not u0V or not NkW or NkW.Parent~=u0V then return false,"Not on floor"end
local WcZ=OSA.groundOnly
if WcZ then
local LTr=m5e("Floor")
if WcZ.room==S3p()and(not LTr or not WcZ.number or LTr==WcZ.number)then
return false,"Walking only"
end
OSA.groundOnly=nil
end


return true
end

do
local PuR=Vector3.new(0,1,0)
local hL2=18*0.85
local HNg=3

local function Dbw(dK9,tOe)
local dBU=dK9.Position.Y
local IGT=RaycastParams.new()
IGT.FilterType=Enum.RaycastFilterType.Exclude
IGT.FilterDescendantsInstances={dK9.Parent}
IGT.RespectCanCollide=true
local DcG=ABZ()
local o2P=DcG and(dK9.Size.Y*0.5+math.max(0,DcG.HipHeight))or 3

local Rcu=math.max(dBU,tOe.Y)+10
local T91=workspace:Raycast(Vector3.new(tOe.X,Rcu,tOe.Z),-PuR*32,IGT)
if T91 and T91.Normal.Y>=0.7 then
return T91.Position.Y+o2P+0.1
end
if math.abs(tOe.Y-dBU)<=1.2 then return dBU end
return tOe.Y
end

local function LjB(hy1,M5i,BnI,cTC)
local K2I=hy1.Position
if cTC and BnI and(K2I-BnI).Magnitude<=cTC.MaxActivationDistance then
return nil,"Already in range"
end
local rvB=Vector3.new(M5i.X,Dbw(hy1,M5i),M5i.Z)
if cTC and BnI and(rvB-BnI).Magnitude>cTC.MaxActivationDistance then
local i5N=a8g(BnI-rvB)
if i5N.Magnitude>0.1 then
local xJs=math.min(i5N.Magnitude,math.max(0,(rvB-BnI).Magnitude-cTC.MaxActivationDistance+1.5))
rvB=rvB+i5N.Unit*xJs
end
end
if(K2I-rvB).Magnitude<=1 then return nil,"Already in range"end
if OSA.handBlocked(K2I,rvB,2)or MYS(rvB)then return nil,"Hazard on path"end

local XXQ=rvB-K2I
local MNR=XXQ.X*XXQ.X+XXQ.Z*XXQ.Z
local lJZ
for Keh,VW4 in ipairs(Vpu().list)do
if not VW4.recalled and not zSP(VW4.m,VW4.p)then
local QFX=MNR>0 and math.clamp(((VW4.pos.X-K2I.X)*XXQ.X+(VW4.pos.Z-K2I.Z)*XXQ.Z)/MNR,0,1)or 0
local uCE=K2I+XXQ*QFX
if math.abs(VW4.pos.Y-uCE.Y)<9 and stH(VW4.pos,uCE)<15 then
lJZ=VW4
break
end
end
end
if lJZ then
local iCh=a8g(XXQ)
if iCh.Magnitude>1 then
local fj4=Vector3.new(-iCh.Unit.Z,0,iCh.Unit.X)
local t4I=(K2I.Y+rvB.Y)*0.5
local wWJ,h11=nil,-1
for uFl,VJH in ipairs({1,-1})do
for dqk,kPu in ipairs({22,32})do
local blc=Vector3.new(lJZ.pos.X,t4I,lJZ.pos.Z)+fj4*(VJH*kPu)
if not OSA.handBlocked(K2I,blc,2)and not OSA.handBlocked(blc,rvB,2)and not MYS(blc)and not OSA.inElevator(blc,6)then
local s71=c3Z(blc)
if s71>16 and s71>h11 then
wWJ,h11=blc,s71
end
end
end
end
if wWJ then
return{wWJ,rvB},nil,function(KBS,UEC)return not OSA.handBlocked(KBS,UEC,2)end
end
end
return nil,"Twisted on path"
end
return{rvB},nil,function(eLc,Qtw)return not OSA.handBlocked(eLc,Qtw,2)end
end

local function iii(sLc,sPK,jaK,f9p,wgu,RmG,ipY)
local pQY=sLc.Position
local bKQ=sPK.Health
CNK()
gBJ(false)
GkJ="Solo Auto · "..wgu
z4p.tweenNoclip=true
z4p.tweenNoclipUntil=nil
if z4p.refreshWalls then z4p.refreshWalls()end
local function HYM(fMJ,dYH,chX)
local f9f,uCu=sLc.Position,f9p[dYH]
OSA.travelFailure=("%s · %s · leg %d/%d · horizontal %.1f, vertical %+.1f"):format(
wgu,fMJ,dYH,#f9p,stH(f9f,uCu),f9f.Y-uCu.Y)
return chX and"recover"or"stalled",fMJ
end
for ICI,sNk in ipairs(f9p)do
if RmG()then return"stop"end
if not OSA.soloReady()then return"walk"end
if not ipY and(NPX(sNk)>=300 or MYS(sNk)or Zld())then return"stop"end
if OSA.handBlocked(sLc.Position,sNk,2)then return HYM("Hand on path",ICI)end
local VQP=sLc.Position
local cEs=(sNk-VQP).Magnitude
local ZGd=stH(VQP,sNk)
local drY=math.abs(sNk.Y-VQP.Y)
local JJJ=drY>0.5
local eyJ=math.max(0.05,ZGd/hL2,drY>0.3 and(drY/HNg)or 0)
local hOp=math.min(pQY.Y,VQP.Y,sNk.Y)-4.0
local OVh=JJJ and 0.25 or 0.4
local img=JJJ and 1.1 or 0.7
if z4p.refreshWalls then z4p.refreshWalls()end
local pzH=Qzo:Create(sLc,TweenInfo.new(eyJ,Enum.EasingStyle.Linear),
{CFrame=CFrame.new(sNk)*sLc.CFrame.Rotation})
z4p.travelTween=pzH
OSA.lastTweenAt=os.clock()
local hNY=OSA.lastTweenAt
local o32=hNY+eyJ+0.85
pzH:Play()
while true do
XDc.Heartbeat:Wait()
OSA.lastTweenAt=os.clock()
if z4p.travelTween~=pzH or RmG()then return"stop"end
if not OSA.soloReady()then return"walk"end

sLc.AssemblyLinearVelocity=Vector3.zero
local IhW,g8Q=sLc.Position,pzH.PlaybackState
if IhW.Y<hOp then
return HYM("Height lost",ICI,true)
end
if not ipY and sPK.Health<bKQ then return HYM("Hit during travel",ICI,true)end
if OSA.handBlocked(IhW,sNk,2)or(not ipY and Zld())then return"stop"end
local xLk=(sNk-IhW).Magnitude
local s5v=os.clock()
if xLk<cEs-OVh then cEs,hNY=xLk,s5v end
if g8Q==Enum.PlaybackState.Completed then
if xLk>2.2 then return HYM("Missed waypoint",ICI)end
break
end
if g8Q==Enum.PlaybackState.Cancelled then return HYM("Tween cancelled",ICI)end
if s5v>o32 then return HYM("Travel timeout",ICI)end
if s5v-hNY>img then return HYM("No progress",ICI)end
end
z4p.travelTween=nil
end
return"done",nil
end

local function vz5(w3V,Fts,r13,DhB,zSs)
local zZE,SCh,y74=DgA(),ABZ(),S3p()
if not zZE or not SCh or not y74 or zZE.Anchored or SCh.Sit or SCh.WalkSpeed<=0 then return"walk","Movement locked"end
local function vvu()
return DhB()or S3p()~=y74 or DgA()~=zZE or not m5e("FloorActive")
or zZE.Anchored or SCh.Sit or SCh.WalkSpeed<=0 or Cym()or Qkw()
or z4p.input:GetFocusedTextBox()or not Fts.Parent or not r13.Enabled
end
if vvu()or Zld()then return"stop"end
local bT2=TDG(Fts)
if not bT2 then return"stop"end
if SCh.FloorMaterial==Enum.Material.Air then return"walk","Not grounded"end
local yO7=zZE.Position
local sVA,FSm=LjB(zZE,w3V,bT2,r13)
if vvu()or Zld()then return"stop"end
if not sVA then return"walk",FSm end
if(yO7-zZE.Position).Magnitude>1.2 then return"walk","Start moved"end
local Gpn=sVA[#sVA]
local BkC=SCh.Health
local O4D,mOV=iii(zZE,SCh,y74,sVA,zSs,vvu,false)
if O4D~="done"then return O4D,mOV end
task.wait(0.1)
if vvu()then return"stop"end
if zZE.Position.Y<math.min(yO7.Y,Gpn.Y)-4.0 then return"recover","Height lost"end
if SCh.Health<BkC then return"recover","Hit during travel"end
if Zld()then return"stop"end
if(zZE.Position-Gpn).Magnitude>3 then return"stalled","Position shifted"end
local yGy=TDG(Fts)
if not yGy or(zZE.Position-yGy).Magnitude>r13.MaxActivationDistance then return"walk","Final approach"end
return"arrived"
end

function OSA.soloTrip(lii,RDk,cXE,xUB,LFd)
local gyk,npi=OSA.soloReady()
if not gyk then return"walk",npi end
if os.clock()<(OSA.retryTravelAt or 0)then return"walk","Tween cooldown"end
local ILY,DEM,evK=pcall(vz5,lii,RDk,cXE,xUB,LFd or"To machine")
z4p.cancelTrip()
if ILY and DEM=="recover"then

OSA.retryTravelAt=os.clock()+2.5
CNK()
gBJ(false)
Riy.out=nil
return"stop",evK
end
if not ILY or DEM=="stalled"then
OSA.retryTravelAt=os.clock()+2.5
if not ILY then z4p.fault("Solo Auto",DEM)end
return"walk",ILY and evK or"Tween error"
end
if DEM=="walk"and not evK then
local BxF,U0k=OSA.soloReady()
evK=U0k or"Mode changed"
end
return DEM,evK
end


function OSA.soloTweenPoint(OMg,ypb,Jvo,DLK,pnB)
local z0L,Tcg=OSA.soloReady()
if not z0L then return"walk",Tcg end
local k9T,hM2,VQt=DgA(),ABZ(),S3p()
if not k9T or not hM2 or not VQt or k9T.Anchored or hM2.Sit or hM2.WalkSpeed<=0 then return"walk","Movement locked"end


local v1m=pnB and OMg or Vector3.new(OMg.X,Dbw(k9T,OMg),OMg.Z)
if(k9T.Position-v1m).Magnitude<=1.5 then return"arrived"end
local function P7o()
return(ypb and ypb())or S3p()~=VQt or DgA()~=k9T or not m5e("FloorActive")
or k9T.Anchored or hM2.Sit or hM2.WalkSpeed<=0 or Qkw()
end
if P7o()then return"stop"end
local RPD,Cmx,Ooc=pcall(iii,k9T,hM2,VQt,{v1m},Jvo or"Tweening",P7o,DLK==true)
z4p.cancelTrip()
if not RPD then
OSA.retryTravelAt=os.clock()+2.5
z4p.fault("Solo Auto",Cmx)
return"walk","Tween error"
end
return Cmx=="done"and"arrived"or Cmx,Ooc
end



local function dFT(xBh,Ovd,YnK)
local ETp=S3p()
if not ETp then return nil end
local y1d=xBh.Position
local TZo=Ovd and ePY(Ovd.m)or nil
local rrE=RaycastParams.new()
rrE.FilterType=Enum.RaycastFilterType.Exclude
rrE.FilterDescendantsInstances={xBh.Parent}
rrE.RespectCanCollide=true
local Xbt=ETp:FindFirstChild("Monsters")
local FgJ={ForceZone=1,MonsterBlocker=1,SpawnZones=1,NoClip_Collider=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local fLf,BEZ=nil,-math.huge

local function Dke(Klo,Ju2,nGb,Zbn)
local Bch=stH(y1d,Klo)
if Bch<10 or Bch>60 then return end
if OSA.handNear(Klo,4)or OSA.handBlocked(y1d,Klo,2)or MYS(Klo)or OSA.inElevator(Klo,10)then return end
local dlg=math.huge
for oJu,JA5 in ipairs(YnK)do
if not JA5.recalled and not zSP(JA5.m,JA5.p)then
dlg=math.min(dlg,stH(Klo,JA5.pos))
end
end
if dlg<(Ju2 and 14 or 22)then return end
if not Ju2 then
local Aq5=workspace:Raycast(Klo+Vector3.new(0,2,0),Vector3.new(0,-14,0),rrE)
if not Aq5 then return end
end
local Qoz=(TZo~=nil)and BOl(Klo+Vector3.new(0,1.5,0),TZo)
local OBg=BOl(y1d+Vector3.new(0,1.5,0),Klo+Vector3.new(0,1.5,0))
if not Ju2 and not Qoz and not OBg and dlg<34 then return end
local UPe=math.min(dlg,65)*1.6
+(Qoz and 70 or 0)
+(OBg and 40 or 0)
+(nGb or 0)
-math.abs(Bch-34)*0.45
if UPe>BEZ then
BEZ=UPe
fLf={pos=Klo,isProp=Ju2,part=Zbn}
end
end


for hCk,P8x in ipairs(ETp:GetDescendants())do
if P8x:IsA("BasePart")and P8x.Anchored and P8x.CanCollide and not FgJ[P8x.Name]
and not P8x:IsA("WedgePart")and not P8x:IsA("CornerWedgePart")
and not(Xbt and P8x:IsDescendantOf(Xbt))then
local dWU,LIp,WFc=P8x.Size.X,P8x.Size.Y,P8x.Size.Z
local hfs,gzG=math.min(dWU,WFc),math.max(dWU,WFc)
if hfs>=6.5 and gzG<=28 and LIp>=4 and LIp<=24 then
local ZrB=P8x.Position.Y-LIp*0.5
local fKv=P8x.Position.Y+LIp*0.5
if ZrB<=y1d.Y+0.5 and fKv>=y1d.Y+2.2 then
local jJ5=Vector3.new(P8x.Position.X,y1d.Y,P8x.Position.Z)
Dke(jJ5,true,55+math.min(hfs,16)*3,P8x)
end
end
end
end


for SuN,Qeb in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local M7J=ETp:FindFirstChild(Qeb)
for lVk,Gpt in ipairs(M7J and M7J:GetChildren()or{})do
local Eg9=TDG(Gpt)
if Eg9 then Dke(Vector3.new(Eg9.X,y1d.Y,Eg9.Z),false,0)end
end
end

for Goi=0,15 do
local G11=Goi*math.pi/8
local cif,znP=math.cos(G11),math.sin(G11)
for CSO,IQt in ipairs({26,42})do
Dke(Vector3.new(y1d.X+cif*IQt,y1d.Y,y1d.Z+znP*IQt),false,0)
end
end
return fLf
end

function OSA.soloFlee()
local Z2U,IyX=DgA(),ABZ()
if not(Z2U and IyX and IyX.Health>0)then return false end
local wWE=Vpu()
local f9l=wWE.chaser or v3b(wWE)
if not f9l then
for z5W,nqK in ipairs(wWE.list)do
if not nqK.recalled and not nqK.busy and not zSP(nqK.m,nqK.p)and(not f9l or nqK.d<f9l.d)then f9l=nqK end
end
end
if not f9l then return false end
local eDX=os.clock()
while iQW and Xgl.Autoplay and OSA.soloReady()and os.clock()-eDX<12 do
Z2U,IyX=DgA(),ABZ()
if not(Z2U and IyX and IyX.Health>0)or not m5e("FloorActive")or(xKN("InElevator")and Sh9())then break end
if Qkw()then task.wait(0.05)continue end
local GDK=Vpu()
local xBJ=GDK.chaser or v3b(GDK)or f9l
if not GDK.chaser and not GDK.seen and GDK.nearest>math.max(Xgl.FleeRange,28)and not Zld()then break end
if Sh9()and(not GDK.chaser or GDK.chaseD>20 or os.clock()-eDX>2.5)then break end
local Rcw=dFT(Z2U,xBJ,GDK.list)
if not Rcw then return false end
local mXu=Rcw.isProp and"Hiding in object"or"Phasing through wall"
z4p.hidingInProp=Rcw.isProp
z4p.hidePart=Rcw.part or z4p.hidePart
local r9B=OSA.soloTweenPoint(Rcw.pos,function()
return not iQW or not Xgl.Autoplay or not m5e("FloorActive")or(xKN("InElevator")and Sh9())
end,mXu,true,true)
if r9B~="arrived"then
z4p.hidingInProp=false
task.wait(0.08)
continue
end

if Rcw.isProp then
z4p.tweenNoclip=true
z4p.hidingInProp=true
GkJ="Solo Auto · Safe in object"
else
GkJ="Solo Auto · Lost Twisted"
end
local vRZ=os.clock()+3.5
local R9I=0
while iQW and Xgl.Autoplay and OSA.soloReady()and os.clock()<vRZ do
Z2U=DgA()
if not Z2U or not m5e("FloorActive")or(xKN("InElevator")and Sh9())or Qkw()then break end
if Sh9()then break end
local G8z=Vpu()
if G8z.nearest<(Rcw.isProp and 11 or 16)then break end
if not G8z.chaser and not G8z.seen and G8z.nearest>22 then
R9I+=0.1
if R9I>=0.7 then
z4p.hidingInProp=false
z4p.tweenNoclip=false
z4p.tweenNoclipUntil=os.clock()+2.0
return true
end
else
R9I=0
end
task.wait(0.1)
end
z4p.hidingInProp=false
z4p.tweenNoclip=false
z4p.tweenNoclipUntil=os.clock()+2.0
end
z4p.hidingInProp=false
z4p.tweenNoclip=false
z4p.tweenNoclipUntil=os.clock()+1.8
return true
end
end

function OSA.approachPrompt(t9s,M7E,sx9,fiJ,XBC,G6a,V27)
local LBR,KVh
local I52=GkJ
while iQW and Xgl.Autoplay and not fiJ()do
local skR
LBR,skR=OSA.soloTrip(t9s,M7E,sx9,fiJ,XBC)
if LBR=="stop"or fiJ()then return false,"stop"end
if LBR=="arrived"then
KVh=true
break
end
GkJ=(Xgl.SoloAuto and skR and skR~="Multiplayer")and("Walk · "..skR)or I52
local AGX,tpP=false,os.clock()
local wA7=DgA()
local tJl=wA7 and wA7.Position
local V41=skR=="Elevator exit"and 18 or 12
KVh=n0b(t9s,G6a,function()
if fiJ()then return true end
local XLK=DgA()
if not(XLK and OSA.soloReady())then return false end
local hZn=os.clock()
if stH(t9s,XLK.Position)>10 and hZn>=(OSA.retryTravelAt or 0)then

if hZn-math.max(OSA.lastTweenAt or 0,tpP)>=2.5 then
AGX=true
elseif tJl and stH(tJl,XLK.Position)>=V41 and(skR=="Elevator exit"or skR=="Twisted on path"or skR=="Not grounded")then
AGX=true
end
end
return AGX
end,V27)
if not AGX then break end
end
return KVh,LBR
end

local B2j=function()end
local function pi5(Ma7)
GkJ="Walking to generator"
local WzM,n4i=wXS(Ma7)
if not n4i then zpa[Ma7]=os.clock()+15 return end
local aBK=z4p.generation
local function KY7()
return iQW and Xgl.Autoplay and aBK==z4p.generation and Ma7.Parent and n4i.Parent and nwt()
end
local ows=Ma7:FindFirstChild("TeleportPositions")
local lDS=WzM.Name:match("^Prompt(%d*)$")or""
local Z3t=ows and ows:FindFirstChild("TeleportPosition"..lDS)
local v7t=Z3t and Z3t:IsA("BasePart")and Z3t.Position or WzM.Position
local function YGl()
return not KY7()or Sh9()or Xef(Ma7,"Completed")~=false
end
local function A7k()
if YGl()or OSA.departureSeconds()then return true end
return Zld()or aFY(Ma7)or OSA.gifts.pressing()
end
local oS8,qVD=OSA.approachPrompt(v7t,WzM,n4i,A7k,"To machine",2.5,9)
if qVD=="stop"then return end
if YGl()then return end
if not oS8 or aFY(Ma7)then
if not Zld()and not aFY(Ma7)and not OSA.gifts.pressing()then zpa[Ma7]=os.clock()+12 end
return
end

local rT4=WzM.Position
if qVD~="arrived"then VSM({{Position=rT4}})end
local OKq=os.clock()+2.5
while KY7()and os.clock()<OKq and OSA.points and OSA.stuck<0.35 do
local gAk=DgA()
if not gAk or stH(rT4,gAk.Position)<=3 then break end
if YGl()or Zld()or aFY(Ma7)then CNK()return end
task.wait(0.03)
end
CNK()
for VTr=1,4 do
if YGl()or aFY(Ma7)then return end
if Zld()then return end
task.wait(0.12+math.random()*0.12)
local VBu=DgA()
if YGl()or not n4i.Enabled or not n4i:IsDescendantOf(Ma7)or not VBu
or(VBu.Position-WzM.Position).Magnitude>n4i.MaxActivationDistance
or aFY(Ma7)or Xef(Ma7,"Completed")or Zld()then
if not Zld()and not YGl()and not aFY(Ma7)then zpa[Ma7]=os.clock()+5 end
return
end
OSA.interacting=true
O9z(n4i.HoldDuration)
OSA.interacting=false
task.wait(0.45)
if not KY7()then return end
if Nrf(Ma7)then break end
if Zld()then return end
end
if not Nrf(Ma7)then
zpa[Ma7]=os.clock()+8
q4F="Machine prompt didn't take"
return
end
GkJ="Fixing generator"
local Z9R=0
while iQW and Xgl.Autoplay and Ma7.Parent and Xef(Ma7,"Completed")==false and Nrf(Ma7)do
if os.clock()>=Z9R then
Z9R=os.clock()+0.1
pcall(B2j,Ma7)
local SlL=Vpu()
local UmM=DgA()and DgA().Position or Vector3.zero
local qcY=(SlL.chaser and"chased by "..SlL.chaser.p.name)or(MYS(UmM)and"inside a zone")or nil
local saL=qcY~=nil
if not saL then
local HsN=Xgl.FleeRange+(Xgl.PlayMode=="Survivalist"and 12 or 0)+(OSA.isIced()and 10 or 0)
for eMO,EQ8 in ipairs(SlL.list)do


local iUB=EQ8.busy and(EQ8.d<=12 or(EQ8.d<=math.min(24,HsN)and EQ8.approach>14))
if not zSP(EQ8.m,EQ8.p)and(not EQ8.busy or iUB)then


local xNS=math.max(0,EQ8.d-EQ8.p.instant)/math.max(EQ8.speed,6)
if EQ8.p.lethal and EQ8.d<math.max(HsN,35)then saL,qcY=true,EQ8.p.name.." (lethal) near"end
if EQ8.sees and EQ8.d<=math.max(HsN,EQ8.p.instant*WKH()+6)then saL,qcY=true,EQ8.p.name.." sees us"end
if EQ8.approach>4 and EQ8.d<HsN*1.15 and(xNS<2.5 or EQ8.d<HsN)then saL,qcY=true,("%s coming (%d st)"):format(EQ8.p.name,EQ8.d)end
local M5H=math.min(HsN,EQ8.p.instant*WKH()+4)
if EQ8.d<M5H then saL,qcY=true,("%s too close (%d st)"):format(EQ8.p.name,EQ8.d)
elseif EQ8.d<HsN then
local VtT=a8g(EQ8.m:GetPivot().LookVector)
local eVF=a8g(UmM-EQ8.pos)
if eVF.Magnitude<0.1 or VtT.Magnitude<0.1 or VtT.Unit:Dot(eVF.Unit)>=(EQ8.p.los or 0.2)then
saL,qcY=true,("%s facing us (%d st)"):format(EQ8.p.name,EQ8.d)
end
end
end
end

local co9,icg=Xef(Ma7,"CurrentAmount"),Xef(Ma7,"RequiredAmount")
local yXw=(co9 and icg and icg>0)and co9/icg or 0
if saL and yXw>0.88 and SlL.nearest>22 then saL=false end

if not saL and not OSA.soloReady()and yXw>=0.9 and PeU()>1 and Ma7==tmm()and OSA.finishElev~=Ma7 then
saL=true
q4F="Left the elevator machine primed"
end
end
if not saL and OSA.glistenNeeds()then saL,qcY=true,"Glisten needs company"end
if not saL and yth(Ma7)<0.8 and OSA.gifts.pressing()then saL,qcY=true,"Cheer is low"end
if saL or(wxI(Ma7)and#sid()>0)then
q4F="Left machine: "..(saL and tostring(qcY or"primed")or"yielded to a stronger toon")
if saL and qcY and qcY~="Glisten needs company"and qcY~="Cheer is low"then OSA.leaveFleeUntil=os.clock()+2.5 end
GkJ="Leaving generator"
jvR()
return
end
end
task.wait()
end
if iQW and Xgl.Autoplay and z4p.generation==aBK and Xef(Ma7,"Completed")==true then
if OSA.gifts and OSA.gifts.onMachineDone then OSA.gifts.onMachineDone()end
if OSA.grind and OSA.grind.onMachineDone then OSA.grind.onMachineDone()end
z4p.react("proud","Another machine! Roll the credits.")
end
end


local www=c9A()

function OSA.nearSatchel(I28)
for UnN,QHP in ipairs(HPP:GetTagged("CoalSatchelPrompt"))do
local gt8=QHP.Parent and QHP:IsDescendantOf(workspace)and TDG(QHP.Parent)
if gt8 and stH(gt8,I28)<9 then return true end
end
return false
end
local JaV={
Tape=true,ResearchCapsule=true,ExperimentCapsule=true,
Ichor=true,IchorPickup=true,IchorCapsule=true,
Ornament=true,OrnamentCollectibleItem=true,
}
local WGz={"Ornament","ResearchCapsule","ExperimentCapsule","IchorPickup","Ichor","IchorCapsule"}
local function wcZ(oF5)
local nPT=oF5.Name
if nPT=="Ornament"or nPT=="OrnamentCollectibleItem"or nPT=="Ichor"or nPT=="IchorPickup"
or nPT=="IchorCapsule"or nPT=="ResearchCapsule"or nPT=="ExperimentCapsule"then
return true
end
return false
end
local GHu={
HealthKit=100,Bandage=90,SmokeBomb=85,EjectButton=80,
Valve=75,JumperCable=72,ChristmasCookie=70,ChocolateBox=65,
ProteinBar=60,PopBottle=55,Instructions=50,Stopwatch=48,
StealthCandy=45,SpeedCandy=42,ExtractionSpeedCandy=40,Chocolate=38,
SkillCheckCandy=35,Jawbreaker=30,BonBon=25,Pop=20,
Gumball=15,StaminaCandy=10,
}
local function Qus(UyV)
local Nvw=GHu[UyV]
if not Nvw then return nil end
local pg6,BPJ=nil,math.huge
for Ymt,LJX in pairs(yBu())do
local O8z=LJX and GHu[LJX]
if Ymt<=3 and O8z and O8z<50 and O8z<Nvw and O8z<BPJ then
pg6,BPJ=Ymt,O8z
end
end
return pg6
end
local QVO=function()return false end
local function weR()
local rhf,Ep4=S3p(),DgA()
if not(rhf and Ep4)then return nil end
local EHg=rhf:FindFirstChild("Items")
local lZ5=rhf:FindFirstChild("HolidayPickups")
local Fne=0
for Bul=1,3 do if not yBu()[Bul]then Fne+=1 end end
local d1M,umc=OSA.toonStyle()
local MwX=OSA.lootTypes[d1M.loot]
local DrK,wxG=nil,math.huge
local QCU=os.clock()

local a7A=0
for sPM,TyE in pairs(yBu())do if TyE=="HealthKit"then a7A+=1 end end
local nsT=false
for VzS,FQA in ipairs(vDQ:GetPlayers())do
if FQA~=YTT and FQA.Character and FQA.Character:GetAttribute("ToonName")=="Sprout"then nsT=true break end
end
local VnW,gRG={},{}
local function tej(qD9)
if qD9 and not gRG[qD9]and qD9.Parent and qD9:IsDescendantOf(workspace)then
gRG[qD9]=true
VnW[#VnW+1]=qD9
end
end
for yIN,rfN in ipairs(EHg and EHg:GetChildren()or{})do tej(rfN)end
for H3G,c2S in ipairs(lZ5 and lZ5:GetChildren()or{})do tej(c2S)end
for NYS,qPB in ipairs(WGz)do
for p5I,j5Z in ipairs(HPP:GetTagged(qPB))do
if j5Z:IsDescendantOf(rhf)then tej(j5Z)end
end
end
local aGl={
SpeedCandy=true,ExtractionSpeedCandy=true,SkillCheckCandy=true,
Valve=true,JumperCable=true,Instructions=true,Stopwatch=true,
BonBon=true,Pop=true,PopBottle=true,
Chocolate=true,ChocolateBox=true,ProteinBar=true,
}
local sj9=Xgl.PlayMode=="AbsoluteGrind"
if sj9 and Sh9()then return nil end
local O8H=tonumber(m5e("Floor"))or 1
local Lza=ABZ()and ABZ().Health or 3
for AnA,OCK in ipairs(VnW)do
local m4C=(lZ5~=nil and OCK.Parent==lZ5)or OCK.Name=="Ornament"or OCK.Name=="OrnamentCollectibleItem"
local ewv=OCK.Name=="ResearchCapsule"or OCK.Name=="ExperimentCapsule"or OCK.Name=="Ichor"or OCK.Name=="IchorPickup"or OCK.Name=="IchorCapsule"
local foq=JaV[OCK.Name]==true or wcZ(OCK)
local B4o=OCK.Name=="HealthKit"or OCK.Name=="Bandage"

if sj9 then
local Yoc=B4o and Lza<=1 and O8H>=10
if not ewv and not aGl[OCK.Name]and not Yoc then continue end
end


local mxD=Fne==0 and Xgl.UseItems and Qus(OCK.Name)~=nil
local cWf=foq or Fne>0 or mxD
local VFz=www[OCK]
local EOQ=not VFz or(type(VFz)=="number"and QCU>=VFz)

if(m4C or(cWf and(Xgl.WantedItems[OCK.Name]or foq)))and EOQ and not(nsT and umc~="Sprout"and OCK.Name=="Tape")and not(a7A>=2 and OCK.Name=="HealthKit")then
local uTN=TDG(OCK)
local h2P=uTN and stH(uTN,Ep4.Position)or math.huge
local FHV=#sid()>0
local p8U=Xgl.ItemDetour*(d1M.shortDetour and 0.55 or 1)
if sj9 then
p8U=ewv and 42 or 30
elseif B4o then
p8U=math.max(p8U,60)
elseif FHV and not m4C and Xgl.PlayMode~="Survivalist"then
p8U=math.min(p8U,Xgl.PlayMode=="Extractor"and 28 or 36)
end
local q67=B4o or(Xgl.PlayMode=="Survivalist"and(OCK.Name=="SmokeBomb"or OCK.Name=="EjectButton"or OCK.Name=="PopBottle"))
local Twq=sj9 and(ewv and 0.45 or 0.55)or nil
local BAP=h2P*(Twq or(B4o and 0.35 or(q67 and 0.4 or(MwX and MwX[OCK.Name]and 0.45 or(foq and 0.6 or 1)))))
local kT5=OCK:FindFirstChildWhichIsA("ProximityPrompt",true)~=nil
local vbK=OSA.soloReady()or not qA4(uTN,1.05)
if h2P<p8U and BAP<wxG and(m4C or foq or kT5)and NPX(uTN)<250 and vbK and not OSA.nearSatchel(uTN)then
DrK,wxG=OCK,BAP
end
end
end
return DrK
end
local function IfU(nje)
GkJ="Grabbing "..nje.Name
www[nje]=os.clock()+45
local VJy=JaV[nje.Name]==true or wcZ(nje)
local ivF=nje:FindFirstChildWhichIsA("ProximityPrompt",true)
local USO=TDG(nje)
if not USO then return end
local COl=z4p.generation
if not ivF then

local djq=(nje.Parent and nje.Parent.Name=="HolidayPickups")or JaV[nje.Name]==true
if djq then
n0b(USO,2,function()
return not iQW or not Xgl.Autoplay or not Xgl.Items or z4p.generation~=COl or not nje.Parent or Zld()
end)
end
return
end
local function pF8()
return not iQW or not Xgl.Autoplay or not Xgl.Items or z4p.generation~=COl
or not nje.Parent or not ivF:IsDescendantOf(nje)or not ivF.Enabled or Zld()
end
if ivF.Parent and OSA.approachPrompt(USO,ivF.Parent,ivF,pF8,"To item",math.max(3,ivF.MaxActivationDistance-2))then
if not VJy and Xgl.UseItems and not pF8()then
local LHQ=0
for q3f=1,3 do if not yBu()[q3f]then LHQ+=1 end end
if LHQ==0 and QVO(nje.Name)then
task.wait(0.2)
end
end
for UKm=1,3 do
task.wait(0.15+math.random()*0.15)
if pF8()then break end
local Qgy,DDX=DgA(),TDG(ivF.Parent)
if not Qgy or not DDX or(Qgy.Position-DDX).Magnitude>ivF.MaxActivationDistance then break end
OSA.interacting=true
O9z(ivF.HoldDuration)
OSA.interacting=false
if OSA.grind and OSA.grind.onCapsule and(nje.Name=="ResearchCapsule"or nje.Name=="ExperimentCapsule"or nje.Name=="Ichor"or nje.Name=="IchorPickup"or nje.Name=="IchorCapsule")then
OSA.grind.onCapsule(nje)
end
task.wait(0.25)
end
end
end

do
local xrp=c9A()
z4p.spawn(function()
while iQW do
task.wait(0.08)
if not(Xgl.Autoplay and Xgl.Items and m5e("FloorActive")and nwt())then continue end
if Cym()or Qkw()or OSA.fleeing or OSA.interacting
or xKN("InElevator")or z4p.input:GetFocusedTextBox()
or os.clock()<(ABILITY.holdingUntil or 0)then continue end
local l0G,aDw,X1l=VDX(),S3p(),DgA()
if not(l0G and l0G.Parent==Uhl()and aDw and X1l)then continue end
local nN5=l0G:GetAttribute("ToonName")
local Dok=false
if nN5~="Sprout"then
for CLM,C6D in ipairs(vDQ:GetPlayers())do
if C6D~=YTT and C6D.Character and C6D.Character:GetAttribute("ToonName")=="Sprout"then Dok=true break end
end
end
local zH9=os.clock()
local oxd=z4p.travelTween~=nil and 0.15 or 0.3
local AWs,Ni3=0,0
local MT9=yBu()
for NQW=1,3 do
if not MT9[NQW]then AWs+=1
elseif MT9[NQW]=="HealthKit"then Ni3+=1 end
end
local lcJ,k2a,jd9=nil,nil,math.huge
local function jzF(cnG)
if not(cnG and cnG.Parent and cnG:IsDescendantOf(workspace))then return end
local djy=JaV[cnG.Name]==true or wcZ(cnG)
local dZN=not djy and AWs>0 and(Xgl.WantedItems[cnG.Name]or cnG.Name=="HealthKit"or cnG.Name=="Bandage")
if not djy and not dZN then return end
if dZN and cnG.Name=="HealthKit"and Ni3>=2 then return end
if Dok and cnG.Name=="Tape"then return end
if xrp[cnG]and zH9<xrp[cnG]then return end
local L16=cnG:FindFirstChildWhichIsA("ProximityPrompt",true)
if not(L16 and L16.Enabled)or(tonumber(L16.HoldDuration)or 0)>oxd then return end
local NJR=TDG(L16.Parent or cnG)
if not NJR or OSA.nearSatchel(NJR)then return end
local JBZ=(X1l.Position-NJR).Magnitude
if JBZ<=L16.MaxActivationDistance and JBZ<jd9 then
lcJ,k2a,jd9=cnG,L16,JBZ
end
end
local Mx1=aDw:FindFirstChild("Items")
for Bkq,XBK in ipairs(Mx1 and Mx1:GetChildren()or{})do jzF(XBK)end
local x27=aDw:FindFirstChild("HolidayPickups")
for ocl,ELP in ipairs(x27 and x27:GetChildren()or{})do jzF(ELP)end
for SSZ,NUQ in ipairs(WGz)do
for oYP,kWu in ipairs(HPP:GetTagged(NUQ))do
if kWu:IsDescendantOf(aDw)then jzF(kWu)end
end
end
if lcJ and k2a and not OSA.interacting and not Cym()then
xrp[lcJ]=zH9+1.2
O9z(k2a.HoldDuration)
if OSA.grind and OSA.grind.onCapsule and(lcJ.Name=="ResearchCapsule"or lcJ.Name=="ExperimentCapsule"or lcJ.Name=="Ichor"or lcJ.Name=="IchorPickup"or lcJ.Name=="IchorCapsule")then
OSA.grind.onCapsule(lcJ)
end
end
end
end)
end


do
local u8s=3
local qWA=0

local Hlk={
Gumball=true,
StaminaCandy=true,
}
local function w5E(guV,y3v)
if os.clock()-qWA<1.2 or z4p.input:GetFocusedTextBox()then return false end
qWA=os.clock()
mep(yN0["Item"..guV],0.08)
q4F="Used "..y3v
return true
end
local function Z71(Jqw)
for gJO,Iwo in pairs(yBu())do
if gJO<=3 and Iwo and Jqw(Iwo)then return w5E(gJO,Iwo)end
end
return false
end
QVO=function(Bkz)
local fxJ=Qus(Bkz)
if not fxJ then return false end
return w5E(fxJ,yBu()[fxJ])
end
local IA5={BonBon=0,Valve=1,JumperCable=2,Instructions=3,ExtractionSpeedCandy=4,SkillCheckCandy=5,Stopwatch=6,Jawbreaker=7,Gumball=8}
B2j=function(LE4)
if not(Xgl.UseItems and Xgl.Autoplay)then return end
local hbd,mzS=Xef(LE4,"CurrentAmount"),Xef(LE4,"RequiredAmount")
if not(hbd and mzS and mzS>0)or hbd/mzS>0.75 then return end
local Pre,Dn7
for hie,zX0 in pairs(yBu())do
local KtZ=IA5[zX0]
if hie<=3 and KtZ and(not Dn7 or KtZ<Dn7)then Pre,Dn7=hie,KtZ end
end
if Pre then w5E(Pre,yBu()[Pre])end
end
local function GSO()
if not(Xgl.UseItems and Xgl.Autoplay and nwt())then return end
local HWS=ABZ()



local AXB=VDX()
local OIe=math.max(0,tonumber(AXB and AXB:GetAttribute("BonusHearts"))or 0)
u8s=math.max(1,HWS.MaxHealth-OIe)
local yFh,Zqv,mll=HWS.Health,xKN("CurrentStamina")or 0,xKN("Stamina")or 100
if Xgl.SprintBoost or U6P.unlimited(AXB)then Zqv=math.huge end

local QKn=OSA.healWatch
if QKn and os.clock()-QKn.at>2 then
if HWS.Health<=QKn.hp then OSA.healBlockUntil=os.clock()+20 end
OSA.healWatch=nil
end
local QvJ=Vpu()
local l08=QvJ.chaser
local feO=l08 and(l08.d-l08.p.kill)or math.huge
local cAH=l08 and l08.speed>fqt+0.5
local pvs=DgA()
for AIy,Fk4 in ipairs(dEI())do
if pvs and stH(Fk4.pos,pvs.Position)<13 and(Sh9()or l08 or c3Z(Fk4.pos)<35)
and Z71(function(Jxb)return Jxb=="ChristmasCookie"end)then return end
end
local NZm=Xgl.PlayMode=="AbsoluteGrind"
local rq3=tonumber(m5e("Floor"))or 1


if yFh<u8s and os.clock()>(OSA.healBlockUntil or 0)and(not NZm or(yFh<=1 and rq3>=10))then
if(u8s-yFh>=2 or yFh<=1)and Z71(function(Kpw)return Kpw=="HealthKit"end)then OSA.healWatch={at=os.clock(),hp=yFh}return end
if Z71(function(ptE)return ptE=="Bandage"end)then OSA.healWatch={at=os.clock(),hp=yFh}return end
end
if NZm and not xKN("InElevator")and m5e("FloorActive")and not Cym()and not OSA.interacting then

if Z71(function(VaA)return VaA=="SpeedCandy"or VaA=="Chocolate"or VaA=="ChocolateBox"or VaA=="PopBottle"or VaA=="Pop"end)then return end
end
if l08 then
if feO<9 and Z71(function(geF)return geF=="SmokeBomb"end)then return end
if feO<10 and Zqv<25 and Z71(function(K9K)return K9K=="EjectButton"end)then return end
if feO<14 and cAH and Z71(function(z7N)return z7N=="SpeedCandy"end)then return end
if Zqv<30 and Z71(function(iXS)return iXS=="PopBottle"or iXS=="Pop"or iXS=="Chocolate"or iXS=="ChocolateBox"end)then return end
elseif QvJ.seen and Z71(function(vly)return vly=="StealthCandy"end)then
return
end

if not xKN("InElevator")and m5e("FloorActive")and not l08 and QvJ.nearest>22
and not OSA.interacting and not(AXB and AXB:FindFirstChild("BoxAbilityActive"))
and Z71(function(QJ0)return Hlk[QJ0]==true end)then return end

if Zqv<mll*0.35 and QvJ.nearest>60 and Z71(function(i2D)return i2D=="ProteinBar"or i2D=="StaminaCandy"end)then return end
if Zqv<12 and Z71(function(uH8)return uH8=="Pop"or uH8=="PopBottle"end)then return end
end


local iky={}
local function Qw9()
if not(iQW and Xgl.Autoplay and Xgl.OpenPresents and nwt())then return end
local a7S=os.clock()
if a7S-qWA<1.2 or xKN("InElevator")or not m5e("FloorActive")then return end
local Xs8=VDX()
if not Xs8 or Xs8.Parent~=Uhl()or YTT:GetAttribute("DropMode")or Xs8:GetAttribute("DropMode")
or z4p.input:GetFocusedTextBox()then return end
local n7i=yBu()
for frd=1,4 do
if n7i[frd]~="ChristmasPresent"then
iky[frd]=nil
elseif a7S>=(iky[frd]or 0)then
local wRX=Vpu()
if wRX.chaser or wRX.seen or Zld()then return end
if w5E(frd,"ChristmasPresent")then
iky[frd]=a7S+5
q4F="Opening a present"
end
return
end
end
end
z4p.spawn(function()
while iQW do
pcall(GSO)
pcall(Qw9)
task.wait(0.25)
end
end)
end






local OiC={}
OSA.ability=OiC
do
local function sjY()
local cTt=VDX()
local UGV=cTt and cTt:FindFirstChild("Abilities")
local nkY=UGV and UGV:FindFirstChild("Ability1")
if not nkY then return false end
local rl4=nkY:FindFirstChild("CurrentCooldown")
return not rl4 or rl4.Value<=0
end

local function XVs()
local V9w=VDX()
local TDJ=V9w and V9w.Abilities:FindFirstChild("Ability1")
local CRD=TDJ and TDJ:FindFirstChild("AbilityCost")
return CRD and tonumber(CRD.Value)or 0
end
local function nFQ()
local Pp4=m5e()
local iKD=Pp4 and Pp4:FindFirstChild("PlayerStats")
local ee0=iKD and iKD:FindFirstChild(YTT.Name)
local wI1=ee0 and ee0:FindFirstChild("SurvivalPoints")
return wI1 and tonumber(wI1.Value)or 0
end

local function LDS()
local FV7={}
for acl,rtm in ipairs(vDQ:GetPlayers())do
local wIf=rtm~=YTT and rtm.Character
local tMM=wIf and wIf:FindFirstChildOfClass("Humanoid")
if tMM and tMM.Health>0 and wIf.Parent==Uhl()then
local X2P=wIf:GetPivot().Position

local SPW=math.huge
for VX2,P0e in ipairs(Vpu().list)do
if P0e.target==wIf then SPW=math.min(SPW,stH(P0e.pos,X2P))end
end
local iKM=wIf:FindFirstChild("Decoding")
FV7[#FV7+1]={c=wIf,hp=tMM.Health,maxHp=tMM.MaxHealth,pos=X2P,safe=c3Z(X2P),
chased=SPW,extracting=iKM~=nil and iKM.Value~=nil,treadmill=wIf:GetAttribute("TreadmillMode")or wIf:GetAttribute("TreadmillForceMovement"),d=DgA()and stH(X2P,DgA().Position)or math.huge}
end
end
return FV7
end
local function rMD()
local erf,RYX,ikI=DgA(),nil,math.huge
for PVh,M9u in ipairs(EJ2())do
local PIu=zav(M9u)
if erf and PIu and Xef(M9u,"Completed")==false then
local Rgb=stH(PIu.Position,erf.Position)
if Rgb<ikI then RYX,ikI=M9u,Rgb end
end
end
return RYX,ikI
end
local function tNQ()
local IVb=Vpu()
local Xpy=IVb.chaser
local FsZ=ABZ()
local zzG=DgA()
local ICb,RKb=rMD()
local EpM=0
for lch=1,3 do if not yBu()[lch]then EpM+=1 end end

local LSD=0
local HLA=false
for pfC,Wyh in ipairs(IVb.list)do
if not Wyh.recalled and not zSP(Wyh.m,Wyh.p)and not Wyh.busy then
if Wyh.d<26 then LSD+=1 end
if Wyh.p.lethal and Wyh.d<32 then HLA=true end
end
end
local ae2=dXE
local FCS=(zzG and ae2 and ae2.room==S3p()and OSA.inPocket and OSA.inPocket(ae2,zzG.Position))==true
local wE4=(FCS and IVb.nearest<32)
or((OSA.stuck or 0)>0.35 and IVb.nearest<26)
or(LSD>=2 and IVb.nearest<22)
return{
machineDist=RKb,freeSlots=EpM,cost=XVs(),tapes=nFQ(),mates=LDS,
th=IVb,chaser=Xpy,gap=Xpy and(Xpy.d-Xpy.p.kill)or math.huge,
seen=IVb.seen,nearest=IVb.nearest,onMachine=Cym(),
hp=FsZ and FsZ.Health or 0,maxHp=FsZ and FsZ.MaxHealth or 3,
stamina=xKN("CurrentStamina")or 0,maxStamina=xKN("Stamina")or 100,
status=GkJ,cornered=wE4,threatsClose=LSD,lethalClose=HLA,
}
end
local function KSn(K9Y,tYu)return K9Y.chaser~=nil and K9Y.gap<tYu end
local function Mv8(FUu)return FUu.cost<=0 or FUu.tapes>=FUu.cost end


OiC.policy={

Toodles=function()return true,"random buff"end,

Blott=function(gqn)
if not Mv8(gqn)then return false end
return KSn(gqn,16)or(gqn.cornered and gqn.nearest<26)or(gqn.threatsClose>=2 and gqn.nearest<24),"decoy"
end,

Bobette=function(fik)
if Xgl.AutoBox then return KSn(fik,10)or(fik.cornered and fik.nearest<22),"box"end
return(KSn(fik,6)or(fik.cornered and fik.nearest<20)or(KSn(fik,14)and fik.stamina<25))and fik.hp<=2,"box"
end,

Brightney=function()return m5e("BlackOut")==true,"night light"end,

Brusha=function(p29)return not p29.onMachine and p29.machineDist<9 and not p29.chaser,"paint machine"end,

Coal=function(Nq0)return KSn(Nq0,28)and Nq0.chaser.d-Nq0.chaser.p.kill>7,"avalanche"end,

Cocoa=function(kJe)return not kJe.onMachine and kJe.machineDist<9 and kJe.freeSlots>0 and not kJe.chaser,"bonbon"end,


Connie=function(eT2)
if eT2.chaser and eT2.chaser.p.lethal then return false end
if eT2.lethalClose and not eT2.chaser then return false end
local PkO=KSn(eT2,20)
local t2g=KSn(eT2,28)and eT2.stamina<30
local OSP=eT2.seen and eT2.nearest<18
local CSr=eT2.cornered and eT2.nearest<28
local TLo=eT2.threatsClose>=2 and eT2.nearest<24
return(PkO or t2g or OSP or CSr or TLo),"haunting escape"
end,

Cosmo=function(XSH)
if XSH.hp<3 then return false end
for S5j,gUa in ipairs(XSH.mates())do
if gUa.hp<=1 and gUa.hp<gUa.maxHp then return true,"heart to "..gUa.c.Name,gUa.c end
end
return false
end,

Flutter=function(cRb)
return KSn(cRb,12)or(cRb.cornered and cRb.nearest<20)or(KSn(cRb,20)and cRb.stamina<25),"dash"
end,

Flyte=function(Znw)
return KSn(Znw,25)or(Znw.threatsClose>=2 and Znw.nearest<26)or(Sh9()and Znw.chaser~=nil),"gust"
end,

Gigi=function(Eas)return Eas.freeSlots>0 and not Eas.chaser,"surprise item"end,

Glisten=function(NAG)
if not(KSn(NAG,10)or(NAG.cornered and NAG.nearest<20)or(NAG.threatsClose>=2 and KSn(NAG,18)))then return false end
for toR,vQN in ipairs(NAG.mates())do
if vQN.safe>45 and stH(vQN.pos,NAG.chaser and NAG.chaser.pos or vQN.pos)>45 and DgA()and stH(vQN.pos,DgA().Position)<78 then return true,"reflect to "..vQN.c.Name,vQN.c end
end
return false
end,
}
local function QBi(J42)
local VS2=DgA()
return VS2 and not BOl(VS2.Position,J42+Vector3.new(0,1.5,0))
end
local Yj6=OiC.policy

Yj6.Goob=function(I6B)
if I6B.chaser then return false end
for Czd,clF in ipairs(I6B.mates())do
if clF.d<72 and clF.chased<14 and not clF.extracting and QBi(clF.pos)then return true,"hug "..clF.c.Name,clF.c end
end
return false
end

Yj6.Gourdy=function(dxh)
for ayx,Ya9 in ipairs(dxh.mates())do if Ya9.d<12 then return true,"trick or treat"end end
return false
end

Yj6.Rudie=function(daz)
return KSn(daz,11)or(daz.cornered and daz.nearest<20)or(KSn(daz,20)and daz.stamina<25),"antler charge"
end

Yj6.Scraps=function(gYK)
if not(KSn(gYK,14)or(gYK.cornered and gYK.nearest<22)or(gYK.threatsClose>=2 and KSn(gYK,20)))then return false end
for CDQ,bSI in ipairs(gYK.mates())do
if bSI.d>25 and bSI.d<78 and bSI.safe>40 and stH(bSI.pos,gYK.chaser and gYK.chaser.pos or bSI.pos)>40 and QBi(bSI.pos)then return true,"grapple to "..bSI.c.Name,bSI.c end
end
return false
end

Yj6.Pebble=function(Ku4)
if Ku4.hp<=1 then return false end
if Xgl.PlayMode=="Distractor"and not Ku4.chaser and Ku4.nearest<55 then
return true,"speak (pull aggro)"
end
for lUV,iVA in ipairs(Ku4.mates())do
if iVA.hp<=1 and iVA.chased<18 and iVA.d<50 then return true,"speak (save "..iVA.c.Name..")"end
end
return false
end

Yj6.Shelly=function(DdA)
for K5G,WbP in ipairs(DdA.mates())do
if WbP.extracting and WbP.d<58 then return true,"inspire "..WbP.c.Name,WbP.c end
end
return false
end

Yj6.Soulvester=function(z5x)
if z5x.hp<2 then return false end
for ATy,tKC in ipairs(z5x.mates())do
if tKC.chased<10 and tKC.d<58 and not tKC.c:GetAttribute("GuardedBy")then return true,"shield "..tKC.c.Name,tKC.c end
end
return false
end

Yj6.Sprout=function(GO6)
if not Mv8(GO6)then return false end
local pvu
for LPL,vJd in ipairs(GO6.mates())do
if vJd.hp<vJd.maxHp and vJd.d<58 and(not pvu or vJd.hp<pvu.hp)then pvu=vJd end
end
if pvu then return true,"heal "..pvu.c.Name,pvu.c end
return false
end

Yj6.Teagan=function(S7j)return S7j.hp<S7j.maxHp and Mv8(S7j)and S7j.tapes>=75,"tea time"end

Yj6.Tisha=function(tuP)
for xt4,zOO in ipairs(tuP.mates())do if zOO.d<36 and(zOO.chased<25 or zOO.treadmill or Sh9())then return true,"tidy up"end end
return false
end
Yj6.Astro=function(EBq)
for HHV,Zpa in ipairs(EBq.mates())do
if Zpa.d<=50 then
local jKv=Zpa.c:FindFirstChild("Stats")
local mq6=jKv and jKv:FindFirstChild("CurrentStamina")
local Ewx=jKv and jKv:FindFirstChild("Stamina")
if mq6 and Ewx and Ewx.Value>0 then
local Eaj=mq6.Value/Ewx.Value
if Eaj<0.2 or(Eaj<0.5 and(Zpa.chased<35 or Sh9()))then
return true,"restore team stamina"
end
end
end
end
return false
end

local LC1,STU,v2J
Yj6.Vee=function(UZn)
if LC1~=S3p()or STU~=m5e("Floor")or v2J~=VDX()then return true,"opening mic check"end
return UZn.seen or UZn.chaser~=nil or(PeU()>1 and m5e("BlackOut")==true),"mic check"
end
Yj6.Blot=Yj6.Blott

Yj6.Waxwell=function()return true,"ignite"end


Yj6.Ginger=function(FeR)
if not Mv8(FeR)or KSn(FeR,25)then return false end
for Bci,KAu in ipairs(FeR.mates())do
local nqq=KAu.c:FindFirstChild("HumanoidRootPart")
local SZX=nqq and nqq:FindFirstChild("GingerHealPrompt")
local zIg=SZX and math.min(26,math.max(8,SZX.MaxActivationDistance-0.5))or 0
if KAu.hp<KAu.maxHp and SZX and SZX.Enabled and KAu.d<=zIg then
return true,"heal "..KAu.c.Name,KAu.c,SZX
end
end
return false
end

Yj6.Squirm=function(vJj)return not vJj.onMachine and vJj.machineDist<9 and not vJj.chaser,"book snack"end

OiC.hold={Astro=1,Squirm=4,Ginger=2.1}
OiC.allowOnMachine={Toodles=true}
local zIc=-math.huge
local n4E,Mmf,I7w
function OiC.tryUse()
if not((Xgl.AutoBox or(Xgl.UseAbility and Xgl.Autoplay))and nwt())then return end
if xKN("InElevator")or not m5e("FloorActive")then return end
local v8W=VDX()
local CDF=v8W and v8W:GetAttribute("ToonName")
local V9p=Xgl.UseAbility and Xgl.Autoplay
if not V9p and not(Xgl.AutoBox and CDF=="Bobette")then return end
if Xgl.AutoBox and CDF=="Bobette"and(z4p.input:GetFocusedTextBox()or z4p.travelTween)then return end

if v8W and v8W:FindFirstChild("BoxAbilityActive")then
OiC.pending=nil
if not V9p then return end
local EtI=Vpu()
if not EtI.chaser and EtI.nearest>30 and os.clock()-zIc>1.5 then
zIc=os.clock()
mep(yN0.UseAbility,0.08)
end
return
end
local ol2,p0j=S3p(),m5e("Floor")
if v8W~=n4E or ol2~=Mmf or p0j~=I7w then
n4E,Mmf,I7w=v8W,ol2,p0j
OiC.opening,OiC.pending,OiC.backoff=nil,nil,nil
end
local THl=CDF and OiC.policy[CDF]

if OiC.pending and os.clock()-OiC.pending>1.5 then
if sjY()then OiC.backoff=os.clock()+8
elseif OiC.opening then LC1,STU,v2J=OiC.opening[1],OiC.opening[2],OiC.opening[3]end
OiC.opening=nil
OiC.pending=nil
end
if os.clock()<(OiC.backoff or 0)or os.clock()<(OiC.holdingUntil or 0)then return end
if OiC.pending or not THl or not sjY()or os.clock()-zIc<1 then return end
if Cym()and not OiC.allowOnMachine[CDF]then return end
local Gja,CZs,fX3,FgN=THl(tNQ())
if Gja and FgN then
local Qgb=math.clamp(math.max(tonumber(FgN.HoldDuration)or 0,OiC.hold[CDF]or 0),0.15,5)
zIc=os.clock()
OiC.holdingUntil=zIc+Qgb+0.4
OiC.pending=zIc+Qgb
q4F="Ability: "..CZs
CNK()
local zsm=pcall(function()FgN:InputHoldBegin()end)
if zsm then
local w1L=os.clock()+Qgb+0.25
local YPg=fX3 and fX3:FindFirstChildOfClass("Humanoid")
local yc5=false
while iQW and Xgl.Autoplay and Xgl.UseAbility and nwt()and m5e("FloorActive")and not xKN("InElevator")and os.clock()<w1L do
task.wait(0.05)
if not FgN.Parent or not FgN.Enabled then break end
if YPg and YPg.Health>=YPg.MaxHealth then break end
local P2x,XmX=DgA(),TDG(FgN.Parent)
if not P2x or not XmX or(P2x.Position-XmX).Magnitude>FgN.MaxActivationDistance+1 then yc5=true;break end
if Zld()then yc5=true;break end
end
pcall(function()FgN:InputHoldEnd()end)
if yc5 then OiC.pending=nil end
end
OiC.holdingUntil=0
OiC.backoff=os.clock()+3
elseif Gja then
if fX3 then

local nos=YTT:GetMouse().Target
if not nos or not nos:IsDescendantOf(fX3)then return end
end
if game:GetService("UserInputService"):GetFocusedTextBox()then return end
zIc=os.clock()
local JOT=tonumber(v8W:GetAttribute("HoldAbilityDuration"))
local fiN=(JOT and JOT>0)and JOT or OiC.hold[CDF]
if fiN and fiN>0 then
OiC.holdingUntil=zIc+fiN+0.4
end

OiC.pending=zIc+(fiN or 0)
if CDF=="Vee"and CZs=="opening mic check"then
OiC.opening={S3p(),m5e("Floor"),v8W}
end
mep(yN0.UseAbility,(fiN and fiN>0)and(fiN+0.35)or 0.08)
q4F="Ability: "..tostring(CZs or CDF)
end
end
z4p.spawn(function()
while iQW do
pcall(OiC.tryUse)
task.wait(0.2)
end
end)
end





do
local dG5={}
OSA.gifts=dG5
local sCk=c9A()
local slT=-math.huge
local function oaq()
return iQW and Xgl.Presents and Xgl.Autoplay and nwt()and m5e()~=nil and Fsb:GetAttribute("Christmas26")==true
end

local function ovk()
return oaq()and m5e("FloorActive")==true and not xKN("InElevator")
end
local function u6x()
if not oaq()then return false end
if not xKN("InElevator")then return m5e("FloorActive")==true end
local MQT=workspace:FindFirstChild("Elevators")
local RUn=MQT and MQT:FindFirstChild("Elevator")
if not RUn then return false end


local eT7,mxr=RUn:FindFirstChild("ElevatorDoor"),RUn:FindFirstChild("Positions")
local q3J,zY2=mxr and mxr:FindFirstChild("DoorOpen"),mxr and mxr:FindFirstChild("DoorClose")
if eT7 and eT7:IsA("Model")and q3J and zY2 then
local Ssd=eT7:GetPivot().Position
return(Ssd-q3J.Position).Magnitude<(Ssd-zY2.Position).Magnitude
end
local u2B=RUn:FindFirstChild("Opened")
return u2B~=nil and u2B.Value==true
end
local function ILg()
local xRn=VDX()
return xRn~=nil and xRn:GetAttribute("Christmas26Present")~=nil
end




local srN={
[1]={low=0.50,mid=0.75,gifts=1,machines=1},
[2]={low=0.55,mid=0.80,gifts=2,machines=1},
[3]={low=0.55,mid=0.80,gifts=2,machines=1},
[4]={low=0.45,mid=0.70,gifts=1,machines=1},
[5]={low=0.45,mid=0.70,gifts=1,machines=1},
[6]={low=0.35,mid=0.65,gifts=1,machines=2},
[7]={low=0.35,mid=0.60,gifts=1,machines=2},
[8]={low=0.30,mid=0.55,gifts=1,machines=3},
}
local function Psl()
local lCl=0
for gCv,Taz in ipairs(lzw())do
local P5Q=Taz:FindFirstChildOfClass("Humanoid")
if P5Q and P5Q.Health>0 then lCl+=1 end
end
if lCl<=0 then lCl=#vDQ:GetPlayers()end
return math.clamp(lCl,1,8)
end
local function AEZ()
return srN[Psl()]
end
local function ZzC()
for Yv9,bVc in ipairs(Vpu().list)do
local xak=tostring(bVc.m and bVc.m.Name or"")
local u4d=tostring(bVc.p and bVc.p.name or"")
if xak=="BlueBobette"or u4d=="Blue Bobette"or xak:lower():find("bluebobette",1,true)then
return true
end
end
return false
end
local function prs()
local kmx,m1o=Fsb and Fsb:GetAttribute("Cheer"),Fsb and Fsb:GetAttribute("CheerMax")
if type(kmx)~="number"or type(m1o)~="number"or m1o<=0 then return nil end
return kmx/m1o
end
local jKZ,mC6=false,false
local function deg()
if not oaq()then return false end
local vhT=ZzC()
local Nn9=prs()
local ugr=Nn9~=nil and Nn9<0.25
if vhT and not mC6 then
mC6=true
if Xgl.MonsterAlerts then Ym1("Blue Bobette!","All effort on presents, grabbing Ichor on the way.","Threat")end
elseif not vhT then
mC6=false
end
if ugr and not jKZ then
jKZ=true
if Xgl.MonsterAlerts then Ym1("Cheer critical (<25%)!","Doubled urgency, presents ASAP until recovered.","Threat")end
elseif Nn9~=nil and Nn9>=0.30 then
jKZ=false
end
if vhT or ugr then
dG5.needMachine=false
dG5.machineQuota=0
return true
end
return false
end
dG5.urgent=deg
local function VZk()
local O5O=VDX()
if deg()then return 1 end
if O5O and HPP:HasTag(O5O,"BobetteNaughty")then return 1 end
local ZlK=prs()
if Xgl.PlayMode=="Survivalist"then
if ZlK~=nil and ZlK<0.85 then return 1 end
return 2
end
if ZlK==nil then return 2 end
local Yea=AEZ()
local I0j=Xgl.PlayMode=="Extractor"and math.max(0.25,Yea.low-0.10)or Yea.low
local GLe=Xgl.PlayMode=="Extractor"and math.max(I0j+0.15,Yea.mid-0.10)or Yea.mid
if ZlK<I0j then return 1 end
return ZlK<=GLe and 2 or 3
end
dG5.level=VZk
dG5.giftCount=0
dG5.machineQuota=0
dG5.needMachine=false
dG5.onMachineDone=function()
if dG5.machineQuota>0 then
dG5.machineQuota-=1
if dG5.machineQuota<=0 then
dG5.needMachine=false
end
else
dG5.needMachine=false
end
end
dG5.resetQuota=function()
dG5.giftCount=0
dG5.machineQuota=0
dG5.needMachine=false
jKZ=false
mC6=false
end
local function Mai(DHo,d4s)
local FtV,ID2,nZi=DgA(),nil,math.huge
for cj1,cA2 in ipairs(lzw())do
local T3g=cA2:FindFirstChildOfClass("Humanoid")
local d9P=cA2:FindFirstChild("HumanoidRootPart")
if FtV and cA2~=VDX()and T3g and T3g.Health>0 and d9P and(DHo or os.clock()>=(sCk[cA2]or 0))then
local i6G=d4s and(d9P.Position-FtV.Position).Magnitude or stH(d9P.Position,FtV.Position)
if i6G<nZi then ID2,nZi=cA2,i6G end
end
end
return ID2,nZi
end
local function ZpH(bUm)
local FrB=bUm and bUm:FindFirstChild("Config")
local U3N=FrB and FrB:FindFirstChild("ModuleName")
return U3N and U3N.Value or""
end
local function vUa(wfN,sZT,wwy)
local yFj=hMZ:FindFirstChild("Events")
yFj=yFj and yFj:FindFirstChild("Christmas26Gift")
if not yFj then return end

local QOM="Generic:1"
pcall(function()
local GSL=require(hMZ.Modules.Christmas26.Christmas26GiftLines)
if type(GSL.wheel)~="function"then return end
local lqh=GSL.wheel(ZpH(VDX()),ZpH(wfN))
if type(lqh)~="table"or#lqh==0 then return end
local HTC=lqh[math.random(#lqh)]
if type(HTC)=="table"and type(HTC.key)=="string"and HTC.key~=""then QOM=HTC.key end
end)

if z4p.generation~=wwy or sZT~=VDX()or not ILg()or not u6x()then return end
local lTX,jMY=Uhl(),DgA()
if not lTX or sZT.Parent~=lTX or wfN.Parent~=lTX or not jMY then return end
local wk5,eKf=wfN:FindFirstChildOfClass("Humanoid"),wfN:FindFirstChild("HumanoidRootPart")
if not wk5 or wk5.Health<=0 or not eKf then return end
local DDn=(eKf.Position-jMY.Position).Magnitude
if DDn>20 or(not xKN("InElevator")and DDn>=19)then return end
yFj:FireServer("Give",wfN,QOM)
slT=os.clock()

if deg()then
dG5.giftCount=0
dG5.machineQuota=0
dG5.needMachine=false
else

local Hfy=AEZ()
local VgS=Xgl.PlayMode=="Survivalist"and 2 or Hfy.gifts
local Hgg=Xgl.PlayMode=="Extractor"and math.max(Hfy.machines,2)or(Xgl.PlayMode=="Survivalist"and 1 or Hfy.machines)
local zNJ=prs()
dG5.giftCount+=1
if Xgl.PlayMode=="Survivalist"and(zNJ==nil or zNJ<0.85)then
dG5.needMachine=false
elseif dG5.giftCount>=VgS and#sid()>0 then
dG5.giftCount=0
dG5.machineQuota=Hgg
dG5.needMachine=true
end
end
q4F="Giving a present to "..wfN.Name
end

local function BCH()
if os.clock()-slT<2 or not ILg()or not u6x()then return end
local qt5,fvJ=VDX(),z4p.generation
local Lnl,BCV=Mai(true,true)
if not Lnl or BCV>20 then return end
if not xKN("InElevator")then
if BCV>=18 then return end
task.wait(0.4+math.random()*0.5)
end
vUa(Lnl,qt5,fvJ)
end
z4p.spawn(function()
while iQW do
pcall(BCH)
task.wait(0.3)
end
end)
local function Sra(YcL)
return NPX(YcL)==0 and not qA4(YcL,1.1)and not OSA.nearSatchel(YcL)
end
local function G81(r0f,vP0)
local bSw,yvc=S3p(),DgA()
local ydw=bSw and bSw:FindFirstChild("Christmas26Presents")
local xJt,yi7=nil,r0f
for Nj9,hEF in ipairs(ydw and ydw:GetChildren()or{})do

if hEF==vP0 then continue end
local trp=hEF:FindFirstChildWhichIsA("ProximityPrompt",true)
if yvc and trp and trp.Enabled and os.clock()>=(sCk[hEF]or 0)then
local bFN=TDG(trp.Parent)
local C7D=bFN and stH(bFN,yvc.Position)or math.huge
if C7D<yi7 and Sra(bFN)then xJt,yi7=hEF,C7D end
end
end
return xJt
end


local function Mmr(Hyh,UYi,hYP)
local iCZ=Hyh:FindFirstChildWhichIsA("ProximityPrompt",true)
local Hn5=iCZ and iCZ.Parent
local WBw=Hn5 and TDG(Hn5)
local function vog()
return hYP()or ILg()~=UYi or not Hyh.Parent
or iCZ.Parent~=Hn5 or not iCZ.Enabled or not iCZ:IsDescendantOf(Hyh)
end
if not WBw or vog()then return false end
local Fmi=math.clamp(iCZ.MaxActivationDistance-1,1,UYi and 8 or 6)
local AlX=UYi and"To tree"or"To present"
local tjE=DgA()
if not tjE then return false end
if(tjE.Position-WBw).Magnitude>iCZ.MaxActivationDistance then
if not OSA.approachPrompt(WBw,Hn5,iCZ,vog,AlX,Fmi)or vog()then return false end
end
local ARj=TDG(Hn5)
tjE=DgA()
if not tjE or not ARj or(tjE.Position-ARj).Magnitude>iCZ.MaxActivationDistance then return false end
OSA.interacting=true
O9z(iCZ.HoldDuration)
OSA.interacting=false
return true
end

dG5.next=function()
if not ovk()then return nil end
local YAi=DgA()
if not YAi then return nil end
local FSS=VZk()
local rSI=FSS==3 and Xgl.ItemDetour or(FSS==1 and 260 or(Xgl.PlayMode=="Extractor"and 110 or 160))
local yIo=HPP:GetTagged("Christmas26GiftTree")[1]
local ZoZ=yIo and yIo:IsDescendantOf(workspace)and TDG(yIo)
local T5w=z4p.generation
local function rBB()
return not ovk()or z4p.generation~=T5w or Sh9()or OSA.departureSeconds()~=nil
or Zld()
end
if ILg()then
local MAY,XgD=Mai()
if MAY then

if XgD<18 or XgD>rSI then return nil end
return function()
GkJ="Delivering a present"
local dEn=MAY:GetPivot().Position
local IoG=n0b(dEn,14,function()
return rBB()or not ILg()or MAY.Parent~=Uhl()or(MAY:GetPivot().Position-dEn).Magnitude>12
end,16)
if not IoG and(MAY:GetPivot().Position-dEn).Magnitude<=12 then sCk[MAY]=os.clock()+8 end
end
end
if not Mai(true)and ZoZ and os.clock()>=(sCk[yIo]or 0)and stH(ZoZ,YAi.Position)<rSI then
return function()
GkJ="Putting a present under the tree"
if Mmr(yIo,true,rBB)then
task.wait(0.6)
if not ILg()and not deg()then
local unl=AEZ()
local nEw=Xgl.PlayMode=="Survivalist"and 2 or unl.gifts
local XZO=Xgl.PlayMode=="Extractor"and math.max(unl.machines,2)or(Xgl.PlayMode=="Survivalist"and 1 or unl.machines)
local O1j=prs()
dG5.giftCount+=1
if Xgl.PlayMode=="Survivalist"and O1j~=nil and O1j<0.85 then
dG5.needMachine=false
elseif dG5.giftCount>=nEw and#sid()>0 then
dG5.giftCount=0
dG5.machineQuota=XZO
dG5.needMachine=true
end
end
end
if ILg()then sCk[yIo]=os.clock()+15 end
end
end
return nil
end
if not(Mai(true)or ZoZ)then return nil end
local yLb=G81(rSI,yIo)
if not yLb then return nil end
return function()
GkJ="Fetching a present"
sCk[yLb]=os.clock()+8
if Mmr(yLb,false,rBB)then task.wait(0.4)end
end
end
end


function OSA.gifts.run()
local yiN=OSA.gifts.next()
if yiN then yiN()return true end
return false
end

function OSA.gifts.pressing()
if Xgl.PlayMode=="AbsoluteGrind"then
return OSA.gifts.urgent()and OSA.gifts.next()~=nil
end
if not OSA.gifts.urgent()and OSA.gifts.needMachine and#sid()>0 then return false end
return OSA.gifts.level()==1 and OSA.gifts.next()~=nil
end



local function PiD()
for h9Q,abC in ipairs(Vpu().list)do
if abC.p.kind=="gourdy"and abC.m:GetAttribute("IsStationary")~=false then
local iBC=tonumber(abC.m:GetAttribute("GourdyRagePercent"))or 0
if iBC>=70 then return abC end
end
end
end
local function xyI(x1i)
local Qww=x1i.m:FindFirstChild("HumanoidRootPart")
local lCA=Qww and Qww:FindFirstChild("GourdyFeedPrompt",true)
if not(lCA and ZUr())then return false end
GkJ="Feeding Gourdy"
if n0b(Qww.Position,6,Zld)then
O9z(lCA.HoldDuration)
task.wait(0.4)
end
return true
end






do
local function SkI(CxS)
local LLc=CxS:FindFirstChild("HumanoidRootPart")
local DGD=LLc and LLc:FindFirstChild("RageGUI")
local Syf=DGD and DGD:FindFirstChild("MaxFrame")
Syf=Syf and Syf:FindFirstChild("CurrentFrame")
if Syf and Syf:IsA("GuiObject")then return Syf.Size.X.Scale end
return CxS:GetAttribute("GlistenRageTier")=="normal"and 0.5 or 0
end
local function wnN(Kq6)
for mo4,r9k in ipairs(dEI())do
if stH(r9k.pos,Kq6)<23 then return true end
end
return false
end


OSA.glistenNeeds=function()
if Xgl.Glisten==false then return nil end
for TNF,JNZ in ipairs(Vpu().list)do
if JNZ.p.kind=="glisten"and not JNZ.m:GetAttribute("GlistenActivated")then
local L6h=SkI(JNZ.m)
local UuO=OSA.glistenSit==JNZ.m
if L6h>=(UuO and 0.12 or 0.5)and not wnN(JNZ.pos)then return JNZ,L6h end
end
end
OSA.glistenSit=nil
return nil
end
OSA.babysitGlisten=function(x68)
local rGL=x68.m
OSA.glistenSit=rGL
local function l37()
return not Xgl.Glisten or Zld()or Sh9()or not rGL.Parent or rGL:GetAttribute("GlistenActivated")==true
end
local Ok9=os.clock()+30
while iQW and Xgl.Autoplay and os.clock()<Ok9 do
local gvu=DgA()
if not gvu or l37()then return end
local QfP=A2O(rGL)
local neE=SkI(rGL)
if neE<0.12 or wnN(QfP)then OSA.glistenSit=nil return end
local mKR=(QfP-gvu.Position).Magnitude
local Dcs=BOl(QfP+Vector3.new(0,1.5,0),gvu.Position)
GkJ=("Calming Glisten (%d%%)"):format(neE*100)
if mKR>20 or Dcs then

if not n0b(QfP,Dcs and 8 or 14,function()
return l37()or(A2O(rGL)-QfP).Magnitude>10
end,16)then task.wait(0.2)end
else
task.wait(0.2)
end
end
end
end







do
local NfA={spot=nil,spotAt=0,logged=nil}
OSA.event=NfA
NfA.goals=function()
local yW8={targets={},sites={}}
for wVr,SZo in ipairs(HPP:GetTagged("DessaGoal"))do
if SZo:IsDescendantOf(workspace)then
local WMf=TDG(SZo)
if WMf then
local gTr=SZo:GetAttribute("DessaGoalOwner")
local iHb=gTr==nil or gTr==YTT.UserId
if SZo:GetAttribute("DessaGoalStyle")=="Target"or SZo:GetAttribute("DessaProtected")~=nil then
yW8.targets[#yW8.targets+1]={inst=SZo,pos=WMf}
if iHb and not yW8.ownTarget then yW8.ownTarget=yW8.targets[#yW8.targets]end
else
yW8.sites[#yW8.sites+1]={inst=SZo,pos=WMf}
if iHb and not yW8.ownSite then yW8.ownSite=yW8.sites[#yW8.sites]end
end
end
end
end
yW8.any=#yW8.targets+#yW8.sites>0
return yW8
end

NfA.active=function()
if not m5e("FloorActive")then return false end
local QSg=NfA.goals()
if QSg.any then return true,QSg end
if OSA.floorActiveAt and os.clock()-OSA.floorActiveAt<2.5 then return false,QSg end

if OSA.isLabs()and#EJ2()==0 and#YWp()==0 and m5e()~=nil and(m5e():GetAttribute("ComboRound")==true or m5e():GetAttribute("IceHeadStomp")==true or string.find(tostring(m5e():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
return false,QSg
end
return#EJ2()==0 and(m5e("RequiredGenerators")or 0)>0 and not Sh9(),QSg
end

NfA.log=function(YJM)
if not Xgl.RecordDiagnostics then return end
local kfg=tostring(m5e("Message")or"")
local UZQ=tostring(m5e("Floor")).."|"..kfg
if NfA.logged==UZQ then return end
NfA.logged=UZQ
local OZm={("%s floor %s msg=%q"):format(os.date("%H:%M:%S"),tostring(m5e("Floor")),kfg)}
for LwS,xJd in ipairs(YJM.targets)do OZm[#OZm+1]="  target "..xJd.inst:GetFullName()end
for Ler,obf in ipairs(YJM.sites)do OZm[#OZm+1]="  site "..obf.inst:GetFullName().." ("..obf.inst.ClassName..")"end
local fyR=YTT:FindFirstChildOfClass("PlayerGui")
local LZ6={}
for Kzi,Amt in ipairs(fyR and fyR:GetChildren()or{})do if Amt:IsA("ScreenGui")and Amt.Enabled then LZ6[#LZ6+1]=Amt.Name end end
OZm[#OZm+1]="  guis "..table.concat(LZ6,",")
z4p.logReport("dandy_events.log",table.concat(OZm,"\n").."\n")
end

local function Hw6(KFK,kcc)
local GcM=0
for On1,BAe in ipairs(kcc.targets)do
local zgG=stH(KFK,BAe.pos)
if zgG<70 then GcM+=(70-zgG)*3 end
end
for EOs,gGa in ipairs(kcc.sites)do
local AgK=stH(KFK,gGa.pos)
if AgK<35 then GcM+=(35-AgK)*2 end
end
return GcM
end
local function YIB(AXj)
local bVy,GoK=dXE,DgA()
if not(bVy and GoK and bVy.room==S3p())then bVy=Q12()end
if not(bVy and GoK)then return nil end
local BZE=G1j(bVy)
if not BZE then return nil end
local iqL,azh
for VFg=1,160 do
local QEG,VAY=math.random(0,bVy.w-1),math.random(0,bVy.h-1)
local tq8=VAY*bVy.w+QEG
if BZE[tq8]then
local gVP=Cyo(bVy,tq8)
local hIG=GCd(gVP,GoK,nil)
if hIG>-math.huge then
hIG-=Hw6(gVP,AXj)


if not azh or hIG>azh then iqL,azh=gVP,hIG end
end
end
end
return iqL
end


local function nWq()return#dEI()==0 end
NfA.run=function(e3p)
NfA.log(e3p)
local hdn=DgA()
if not hdn then return end
if nWq()and e3p.ownTarget and e3p.ownSite then
local pY7,NbL=e3p.ownTarget,e3p.ownSite
local PtL=Vpu().chaser
GkJ="Event: leading the marked Twisted to the cage (last toon)"
if PtL and PtL.m==pY7.inst then


local Air,rXs=a8g(NbL.pos-hdn.Position),a8g(PtL.pos-hdn.Position)
if Air.Magnitude>4 and rXs.Magnitude>0.5 and Air.Unit:Dot(rXs.Unit)<0.2 and PtL.d>9 then
Lif("flee",0.5)
n0b(NbL.pos,4,function()
local MNY=Vpu().chaser
return not MNY or MNY.m~=pY7.inst or MNY.d<8 or m5e("ObjectiveComplete")==true
end)
return
end
p6R()
return
end

if stH(pY7.pos,hdn.Position)>45 then
n0b(pY7.pos,40,function()return Zld()end)
else
task.wait(0.2)
end
return
end
GkJ="Event: staying clear ("..(#e3p.targets>0 and"team is caging a Twisted"or tostring(m5e("Message")or"objective"))..")"
local P3H=os.clock()
local QXo=NfA.spot and(qA4(NfA.spot,1.05)~=nil or Hw6(NfA.spot,e3p)>60)
if not NfA.spot or QXo or P3H-NfA.spotAt>12 then
NfA.spot,NfA.spotAt=YIB(e3p),P3H
end
if NfA.spot and stH(NfA.spot,hdn.Position)>5 then
n0b(NfA.spot,4,function()return Zld()or not NfA.active()end)
else
task.wait(0.25)
end
end
end


local function ECD()
local nTm=workspace:FindFirstChild("Elevators")
return nTm and nTm:FindFirstChild("Elevator")
end
function OSA.departureSeconds()
local frM=tostring(m5e("Message")or""):lower():gsub("<[^>]+>","")
local abY=frM:match("leaves in%s+(%d+)")or frM:match("leaving in%s+(%d+)")
if not abY and Sh9()then abY=frM:match("closes in%s+(%d+)")end
return tonumber(abY)
end

function OSA.routeTooLate(Kqw,bCt,xjW,fBF,L5Q)
local pcJ,qkS=0,xjW
for N92=L5Q or 1,#(fBF or{})do
local tQM=fBF[N92].Position
pcJ+=stH(qkS,tQM)
qkS=tQM
end
pcJ+=stH(qkS,bCt)
local Zd5=math.max(1,fqt)
local MIh=math.max(Zd5,U6P.runSpeed())
local LQ6=math.max(0,(xKN("CurrentStamina")or 0)-3)
local bjt=(Xgl.SprintBoost or U6P.unlimited(VDX()))and pcJ or math.min(pcJ,LQ6/10*MIh)
local y3N=bjt/MIh+(pcJ-bjt)/Zd5
return y3N+2>=Kqw
end
local function oXq()
GkJ="Heading to elevator"
local JSe,ymM=ECD(),DgA()
local RzH,PQz=JSe and JSe:FindFirstChild("Base"),JSe and JSe:FindFirstChild("Opened")
local a0z=JSe and JSe:FindFirstChild("Positions")
local Tr6=a0z and a0z:FindFirstChild("DoorClose")
if not(RzH and ymM)then return end

local jZk=PQz~=nil and PQz.Value==true
local Iau,LGo=JSe:FindFirstChild("ElevatorDoor"),a0z and a0z:FindFirstChild("DoorOpen")
if not jZk and Iau and LGo and Tr6 and Iau:IsA("Model")then
local L4r=Iau:GetPivot().Position
jZk=(L4r-LGo.Position).Magnitude+1<(L4r-Tr6.Position).Magnitude
end
local Elk=Sh9()



if Elk or OSA.departureSeconds()then jZk=true end
local x47=RzH.Position
if not jZk and Tr6 then

local wyB=Tr6.Position
local wLh=a8g(wyB-RzH.Position)
wLh=wLh.Magnitude>0.5 and wLh.Unit or Vector3.new(0,0,-1)
x47=Vector3.new(wyB.X,RzH.Position.Y,wyB.Z)+wLh*8
end
if jZk or stH(x47,ymM.Position)>8 then

local function aUh()
local sWO=DgA()
if not sWO or stH(x47,sWO.Position)<6 then return end
local G0e=tostring(m5e("Message")or"")
local DhN=m5e("Panic")or m5e("HurryUp")or G0e:lower():find("leaves in",1,true)~=nil
if Sh9()or DhN then
local mMF=OSA.departureSeconds()
U6P.deadline=mMF and OSA.routeTooLate(mMF,x47,sWO.Position,OSA.points,OSA.i)or false
Lif("panic",0.5)
end
end

OSA.dangerScale=Elk and 0.35 or 1
local tKU,lTr=false,z4p.generation
local aZG,o22=false,false
local function Xjd()
if not iQW or not Xgl.Autoplay or lTr~=z4p.generation then return true end
aUh()
if xKN("InElevator")or(PQz and PQz.Value and not jZk)then return true end
local fbc=OSA.departureSeconds()
if Elk or fbc then
local Gxc=DgA()
if not aZG and fbc and Gxc and OSA.routeTooLate(fbc,x47,Gxc.Position,OSA.points,OSA.i)then
aZG=true
OSA.dangerScale=(xKN("CurrentStamina")or 0)<15 and 0.55 or 0.2
GkJ="Emergency · Sprinting to elevator"

return true
end


local Fjn,PYZ,vAC=Vpu().chaser,DgA(),OSA.points
if Fjn and PYZ and Fjn.d<20 and vAC and OSA.i and vAC[OSA.i]then
local DTc={{Position=PYZ.Position}}
for e1Q=OSA.i,#vAC do DTc[#DTc+1]=vAC[e1Q]end
if#DTc>=2 and X4S(DTc,PYZ.Position,Fjn.pos,Fjn.d)>0.3 then o22=true;return true end
end
return false
end
return Zld()
end
local function ErJ()
tKU=Xjd()
return tKU
end
local lN1=false
if OSA.soloReady()and OSA.soloTweenPoint and os.clock()>=(OSA.retryTravelAt or 0)then

local ouK=DgA()
local HTq=false
if ouK then
local sQu=x47-ouK.Position
local qCC=sQu.X*sQu.X+sQu.Z*sQu.Z
for i2P,Pql in ipairs(Vpu().list)do
if not Pql.recalled and not zSP(Pql.m,Pql.p)then
local xSZ=qCC>0 and math.clamp(((Pql.pos.X-ouK.Position.X)*sQu.X+(Pql.pos.Z-ouK.Position.Z)*sQu.Z)/qCC,0,1)or 0
if stH(Pql.pos,ouK.Position+sQu*xSZ)<15 then HTq=true break end
end
end
end
if HTq and RzH and Tr6 then
local IK2=a8g(Tr6.Position-RzH.Position)
IK2=IK2.Magnitude>0.5 and IK2.Unit or Vector3.new(0,0,-1)
local Knf=Vector3.new(-IK2.Z,0,IK2.X)
local Oc4={
RzH.Position-IK2*18,
RzH.Position+Knf*20,
RzH.Position-Knf*20,
}
local M9S,IMs=nil,-1
for zQi,qSY in ipairs(Oc4)do
local oO8=c3Z(qSY)
if oO8>IMs then M9S,IMs=qSY,oO8 end
end
if M9S and IMs>14 then
OSA.soloTweenPoint(M9S,ErJ,"Flanking elevator",true)
end
end
local dP1=OSA.soloTweenPoint(x47,ErJ,"To elevator",Elk or OSA.departureSeconds()~=nil)
lN1=dP1=="arrived"
end
if not lN1 and not tKU then
local LcE=os.clock()
local IfS=false
lN1=n0b(x47,jZk and 2.5 or 6,function()
if ErJ()then return true end
local HhS=DgA()
local BBl=os.clock()
if HhS and OSA.soloReady()and OSA.soloTweenPoint and stH(x47,HhS.Position)>10
and BBl>=(OSA.retryTravelAt or 0)and BBl-math.max(OSA.lastTweenAt or 0,LcE)>=2.5 then
IfS=true
return true
end
return false
end)
if IfS and not tKU and OSA.soloReady()and OSA.soloTweenPoint then
local hV2=OSA.soloTweenPoint(x47,ErJ,"To elevator",Elk or OSA.departureSeconds()~=nil)
lN1=hV2=="arrived"
end
end
if aZG and tKU and iQW and Xgl.Autoplay and lTr==z4p.generation and not xKN("InElevator")then
tKU=false
lN1=n0b(x47,2.5,ErJ)
end

if not lN1 and not tKU and iQW and Xgl.Autoplay and DgA()and not Xjd()and(Elk or not OSA.lastPathOk)and OSA.legClear(DgA(),x47)then
VSM({{Position=x47}})
local ero=os.clock()+1.5
while os.clock()<ero and iQW and Xgl.Autoplay and OSA.points and not Xjd()do task.wait(0.05)end
CNK()
end
if o22 and iQW and Xgl.Autoplay and lTr==z4p.generation then
OSA.dangerScale=1
p6R()
end
else
GkJ="Waiting by elevator"
end
OSA.dangerScale=1
end

local Yuq=c9A()
local function IiV(a1A)
local ACy=a1A.ActionText:lower():match("^%s*(%a+)")
return ACy=="buy"or ACy=="purchase"
end
local function dCw()
local IZ8={}
local PH2=workspace:FindFirstChild("Elevators")
for oVB,bbq in ipairs(PH2 and PH2:GetDescendants()or{})do
if bbq:IsA("ProximityPrompt")and bbq.Enabled and bbq.Parent and IiV(bbq)
and os.clock()>=(Yuq[bbq]or 0)then
IZ8[#IZ8+1]=bbq
end
end
return IZ8
end



local pKG={broken=false,snap=nil,floor=nil,who=nil}
z4p.spawn(function()
while iQW do
pcall(function()
local Hlo=tonumber(m5e("Floor"))
if pKG.floor and Hlo and Hlo<pKG.floor then pKG.broken,pKG.who=false,nil end
pKG.floor=Hlo or pKG.floor
if not m5e("DandyStoreOpen")then
if pKG.snap then table.clear(Yuq)end
pKG.snap=nil
return
end
local dxI={}
for IA4,zIM in ipairs(vDQ:GetPlayers())do
local zsv=zIM~=YTT and zIM.Character and zIM.Character:FindFirstChild("Inventory")
if zsv then
for p6D=1,4 do
local lZT=zsv:FindFirstChild("Slot"..p6D)
dxI[zIM.Name..":"..p6D]=lZT and tostring(lZT.Value)or"None"
end
end
end
if pKG.snap then
for c7v,JHm in pairs(dxI)do
local GMG=pKG.snap[c7v]
if GMG~=nil and JHm~=GMG and JHm~="None"and JHm~=""then
if not pKG.broken then Ym1("Shop",(c7v:match("^[^:]+")or"?").." bought - shopping is on","Activity")end
pKG.broken,pKG.who=true,c7v
end
end
end
pKG.snap=dxI
end)
task.wait(0.3)
end
end)
local function lDd()
GkJ="Shopping"
local LVq=dCw()[1]
if not LVq then return end
local OI4,Ibk=z4p.generation,workspace:FindFirstChild("Elevators")
local icM=TDG(LVq.Parent)
if not(Ibk and icM)then return end
local function KTw()
return not iQW or not Xgl.Autoplay or not Xgl.Shop or z4p.generation~=OI4
or not m5e("DandyStoreOpen")or not LVq:IsDescendantOf(Ibk)or not LVq.Enabled or not IiV(LVq)
end
Yuq[LVq]=os.clock()+4
if not n0b(icM,math.max(3,LVq.MaxActivationDistance-2),KTw)then return end
task.wait(0.25+math.random()*0.3)
if KTw()then return end
local t9X,cXz=DgA(),TDG(LVq.Parent)
if not t9X or not cXz or(t9X.Position-cXz).Magnitude>LVq.MaxActivationDistance then return end
Yuq[LVq]=math.huge
O9z(LVq.HoldDuration)
task.wait(0.5)
end

local function qsi()
if OSA.soloReady()then return Sh9()end
local Rcy,Juw=m5e("RequiredGenerators"),m5e("GeneratorsCompleted")
if type(Rcy)~="number"or type(Juw)~="number"or Rcy<=0 then return false end
local LgM=Rcy-Juw
if LgM<=0 then return true end
local ife=0
for dci,rZm in ipairs(EJ2())do
if Xef(rZm,"Completed")==false and aFY(rZm)then ife+=1 end
end
return ife>=LgM
end


do
local JRC
local DM6=c9A()


local function BS0()
return OSA.soloReady()and(tonumber(m5e("GeneratorsCompleted"))or 0)==0 and#sid()>0
end
local sx4={
ichor=0,runStart=0,floorStart=0,lastProgressAt=0,lastProgSum=0,
abilityDone=false,abilityRoom=nil,abilityTriedAt=0,
spotted=c9A(),spotSkip=c9A(),capsulesSeen=c9A(),floorBanked={},
resetting=false,resetNotified=false,
machinesRun=0,floorsRun=0,capsulesRun=0,spotsRun=0,abilitiesRun=0,
estIchorPerMin=0,
}
OSA.grind=sx4
do

local F2R={Cosmo=true,Soulvester=true,Goob=true,Scraps=true,Glisten=true,Ginger=true,Sprout=true}
function sx4.resetRun()
sx4.ichor,sx4.runStart,sx4.floorStart=0,os.clock(),os.clock()
sx4.lastProgressAt,sx4.lastProgSum=os.clock(),0
sx4.abilityDone,sx4.abilityRoom,sx4.abilityTriedAt=false,nil,0
sx4.resetting,sx4.resetNotified=false,false
sx4.machinesRun,sx4.floorsRun,sx4.capsulesRun,sx4.spotsRun,sx4.abilitiesRun=0,0,0,0,0
table.clear(sx4.floorBanked)
table.clear(sx4.spotted)
table.clear(sx4.spotSkip)
table.clear(sx4.capsulesSeen)
end
function sx4.onNewFloor(Df7)
local B2V=os.clock()
local bCd=tonumber(m5e("Floor"))or 1
if sx4.runStart<=0 or(bCd==1 and sx4.floorsRun>0)then sx4.resetRun()end
sx4.abilityDone,sx4.abilityRoom,sx4.abilityTriedAt=false,Df7,0
sx4.floorStart,sx4.lastProgressAt,sx4.lastProgSum=B2V,B2V,0
sx4.resetting,sx4.resetNotified=false,false
table.clear(sx4.spotted)
table.clear(sx4.spotSkip)
table.clear(sx4.capsulesSeen)
end
function sx4.onMachineDone()
sx4.ichor+=5
sx4.machinesRun+=1
sx4.lastProgressAt=os.clock()
end
function sx4.onCapsule(e4U)
if e4U and sx4.capsulesSeen[e4U]then return end
if e4U then sx4.capsulesSeen[e4U]=true end
sx4.ichor+=2
sx4.capsulesRun+=1
end
function sx4.onFloorCleared(EIt)
if not EIt or sx4.floorBanked[EIt]then return end
sx4.floorBanked[EIt]=true
sx4.ichor+=(EIt>=16)and 6 or 5
sx4.floorsRun+=1
end
function sx4.onAbility()
if sx4.abilityDone then return end
sx4.abilityDone=true
sx4.ichor+=5
sx4.abilitiesRun+=1
end
function sx4.onSpot(f4A)
if not f4A or sx4.spotted[f4A]then return end
sx4.spotted[f4A]=true
local pkQ=tonumber(m5e("Floor"))or 1
sx4.ichor+=(pkQ>=16)and 1.25 or 1
sx4.spotsRun+=1
end
function sx4.updateProgress()
local OE7=0
for xPS,vtU in ipairs(EJ2())do
OE7+=tonumber(Xef(vtU,"CurrentAmount"))or 0
end
if OE7>sx4.lastProgSum+0.5 then
sx4.lastProgSum=OE7
sx4.lastProgressAt=os.clock()
end
end
function sx4.updateTelemetry()
local H4i=os.clock()
local vkN=tonumber(m5e("Floor"))or 1
local X00=tonumber(m5e("RequiredGenerators"))or math.max(4,#EJ2())
local xtJ=0
local mud=S3p()
local Ui1=mud and mud:FindFirstChild("Items")
for P4b,oa7 in ipairs(Ui1 and Ui1:GetChildren()or{})do
if oa7.Name=="ResearchCapsule"or oa7.Name=="ExperimentCapsule"or oa7.Name=="Ichor"or oa7.Name=="IchorPickup"or oa7.Name=="IchorCapsule"then
xtJ+=1
end
end
local cKu=#YWp()
local ECX=(vkN>=16)and 1.25 or 1
local xVZ=(vkN>=16)and 6 or 5
local Z3E=X00*5+5+xVZ+math.min(xtJ,4)*2+cKu*ECX

local aml=X00*26+22+(vkN>10 and(vkN-10)*3 or 0)
local NaH=Z3E/math.max(0.5,aml/60)
local ryb=(sx4.runStart>0)and math.max(0.25,(H4i-sx4.runStart)/60)or 0.25
local XIu=sx4.ichor/ryb
sx4.estIchorPerMin=NaH
return XIu,NaH,Z3E
end
function sx4.summary()
local IVX,w0J=sx4.updateTelemetry()
local iup=sx4.abilityDone and"Abil OK"or"Abil..."
return("%.1f/m live · ~%.1f/m est · +%g (%s)"):format(IVX,w0J,math.floor(sx4.ichor+0.5),iup)
end
function sx4.fireFloorAbility()

if sx4.abilityDone or not nwt()then return false end
if xKN("InElevator")or not m5e("FloorActive")then return false end
local xEG=VDX()
if not xEG then return false end
local tr9=tostring(xEG:GetAttribute("ToonName")or"")
if F2R[tr9]then
sx4.abilityDone=true
return false
end
local cB9=xEG:FindFirstChild("Abilities")
local XVD=cB9 and cB9:FindFirstChild("Ability1")
if not XVD then
sx4.abilityDone=true
return false
end
local s2J=XVD:FindFirstChild("CurrentCooldown")
if s2J and s2J.Value>0 then
sx4.onAbility()
return true
end
if os.clock()-sx4.abilityTriedAt<1.2 or z4p.input:GetFocusedTextBox()then return false end
sx4.abilityTriedAt=os.clock()
local V0E=tonumber(xEG:GetAttribute("HoldAbilityDuration"))or OiC.hold[tr9]
mep(yN0.UseAbility,(V0E and V0E>0)and(V0E+0.25)or 0.08)
task.delay(0.45,function()
local Dkv=VDX()
local YDz=Dkv and Dkv:FindFirstChild("Abilities")
local bvP=YDz and YDz:FindFirstChild("Ability1")
local uqc=bvP and bvP:FindFirstChild("CurrentCooldown")
if uqc and uqc.Value>0 then sx4.onAbility()end
end)
q4F="ABSOLUTE GRIND · +5 Ichor ability"
return true
end
function sx4.scanSpots()
local TYv=tostring(YTT and YTT.UserId or"")
for UR6,JGL in ipairs(Vpu().list)do
if not sx4.spotted[JGL.m]then
local LMr=TYv~=""and JGL.m:GetAttribute("EncounterCredited_"..TYv)==true
if LMr or JGL.sees or JGL.chasing then
sx4.onSpot(JGL.m)
end
end
end
end
function sx4.trySpotTwisted()
if not OSA.soloReady()or os.clock()-sx4.floorStart>18 then return false end
local T2R,TyT=ABZ(),DgA()
if not(T2R and TyT and T2R.Health>1)then return false end
local poB=os.clock()
local KT6,JvR=nil,50
for ubK,SK5 in ipairs(Vpu().list)do
if not sx4.spotted[SK5.m]and(sx4.spotSkip[SK5.m]or 0)<=poB
and not SK5.recalled and not zSP(SK5.m,SK5.p)
and not SK5.p.lethal and SK5.p.kind~="camper"and not SK5.p.zone
and SK5.d>14 and SK5.d<JvR then
KT6,JvR=SK5,SK5.d
end
end
if not KT6 then return false end
sx4.spotSkip[KT6.m]=poB+60
GkJ="Grind · Spotting "..KT6.p.name.." (+1 Ichor)"
local P2Y=a8g(TyT.Position-KT6.pos)
local bLR=P2Y.Magnitude>0.1 and P2Y.Unit or Vector3.new(1,0,0)
local gI6=KT6.pos+bLR*26
local JlY=poB+1.8
OSA.soloTweenPoint(gI6,function()
sx4.scanSpots()
return not iQW or not Xgl.Autoplay or Xgl.PlayMode~="AbsoluteGrind"
or os.clock()>JlY or Zld()
or sx4.spotted[KT6.m]==true
end,"Spotting (+1 Ichor)",true)
sx4.scanSpots()
return true
end
function sx4.checkPaceReset()
local am4=tonumber(m5e("Floor"))or 1
if not OSA.soloReady()or am4<4 or PeU()<2 or sx4.resetting then return sx4.resetting end
if os.clock()-sx4.lastProgressAt>=60 then
sx4.resetting=true
if not sx4.resetNotified then
sx4.resetNotified=true
Ym1("ABSOLUTE GRIND · Pace stalled","Banking floor/encounter Ichor and resetting.","Activity")
end
return true
end
return false
end
end

local function k8b()
local x5o,fde=ABZ(),VDX()
local LGd=S3p()
if q4F:sub(1,6)=="Bumped"and os.clock()-(OSA.bumpAt or 0)>3 then q4F=""end
if LGd~=JRC then
JRC,dXE,OSA.retryTravelAt,OSA.lastTweenAt=LGd,nil,nil,0
OSA.groundOnly,OSA.recentFlee=nil,nil
z4p.hidingInProp,z4p.tweenNoclip,z4p.tweenNoclipUntil=false,false,nil
OSA.event.spot,OSA.primedSince,OSA.finishElev=nil,nil,nil
OSA.skateGoal,OSA.skateGoalAt,OSA.skateJumpAt=nil,nil,nil
OSA.exitedElevator,OSA.elevIdling,OSA.elevWaitAt,OSA.elevExitStarted=false,false,nil,nil
table.clear(K5t)
table.clear(zpa)
table.clear(DM6)
table.clear(www)
if OSA.gifts and OSA.gifts.resetQuota then OSA.gifts.resetQuota()end
if OSA.grind and OSA.grind.onNewFloor then OSA.grind.onNewFloor(LGd)end
end

for FSI,Ya7 in ipairs(Vpu().list)do
if not DM6[Ya7.m]then

if not Xgl.MonsterAlerts or Ym1(Ya7.p.name,Ya7.p.note,"Threat")~=false then DM6[Ya7.m]=true end
end
end
local KCp=x5o~=nil and x5o.Health>0
if Qkw()then return end


if Xgl.Autoplay and KCp and LGd and fde.Parent==Uhl()and m5e("FloorActive")and Cym()then
GkJ,q4F="Leaving generator","Still on the machine: stopping again"
jvR()
return
end
if not Xgl.Autoplay then
GkJ,q4F="Paused",""
elseif Xgl.Shop and pKG.broken and m5e("DandyStoreOpen")and KCp and#dCw()>0 then
lDd()
elseif not(KCp and fde.Parent~=nil and fde.Parent==Uhl()and LGd)then
GkJ=KCp and"Waiting for floor"or"Dead / spectating"
CNK()
if not m5e("DandyStoreOpen")then table.clear(Yuq)end
elseif not m5e("FloorActive")then
OSA.exitedElevator,OSA.elevWaitAt,OSA.elevExitStarted,OSA.floorActiveAt=false,nil,nil,nil
GkJ="Waiting in elevator"
local ATm=os.clock()
if ATm>=(OSA.elevIdleAt or 0)then
OSA.elevIdleAt=ATm+3.5+math.random()*4.0
local eBg=workspace:FindFirstChild("Elevators")
local CNe=eBg and eBg:FindFirstChild("Elevator")
local o0m=CNe and CNe:FindFirstChild("ElevatorHitBox")
local BtA=DgA()
if o0m and o0m:IsA("BasePart")and BtA and not z4p.input:GetFocusedTextBox()then
local qKc=math.max(1.5,o0m.Size.X*0.5-2.5)
local iTj=math.max(1.5,o0m.Size.Z*0.5-2.5)
local nnU=(math.random()*2-1)*qKc
local TdB=(math.random()*2-1)*iTj
local nPA=o0m.CFrame:PointToWorldSpace(Vector3.new(nnU,0,TdB))
OSA.elevIdling=true
VSM({{Position=Vector3.new(nPA.X,BtA.Position.Y,nPA.Z)}})
end
end
elseif(function()
OSA.floorActiveAt=OSA.floorActiveAt or os.clock()
if OSA.elevIdling then
OSA.elevIdling=false
CNK()
end
if OSA.exitedElevator or Sh9()or OSA.departureSeconds()then return false end
if OSA.elevExitStarted and os.clock()-OSA.elevExitStarted>4.5 then
OSA.exitedElevator=true
return false
end
local fKP=DgA()
if not fKP then return false end
local Giv=workspace:FindFirstChild("Elevators")
local eRf=Giv and Giv:FindFirstChild("Elevator")
local OH4=eRf and eRf:FindFirstChild("ElevatorHitBox")
local Azg=false
if OH4 and OH4:IsA("BasePart")then
local mRX=OH4.CFrame:PointToObjectSpace(Vector3.new(fKP.Position.X,OH4.Position.Y,fKP.Position.Z))
Azg=math.abs(mRX.X)<=OH4.Size.X*0.5+1.5 and math.abs(mRX.Z)<=OH4.Size.Z*0.5+1.5
end
if xKN("InElevator")or Azg then return true end
OSA.exitedElevator=true
return false
end)()then

local uaV=workspace:FindFirstChild("Elevators")
local kYC=uaV and uaV:FindFirstChild("Elevator")
local T4l=kYC and kYC:FindFirstChild("Base")
local Lqu=kYC and kYC:FindFirstChild("ElevatorHitBox")
local sqt=kYC and kYC:FindFirstChild("Positions")
local jc9=sqt and sqt:FindFirstChild("DoorClose")
local Kea=sqt and sqt:FindFirstChild("DoorOpen")
local csF=kYC and kYC:FindFirstChild("ElevatorDoor")
local Iim=DgA()
local io4=true
if csF and csF:IsA("Model")and Kea and jc9 then
local v7C=csF:GetPivot().Position
io4=(v7C-Kea.Position).Magnitude<=(v7C-jc9.Position).Magnitude+1
end
if not io4 then
OSA.elevWaitAt=OSA.elevWaitAt or os.clock()
if os.clock()-OSA.elevWaitAt<2.0 then
GkJ="Waiting for elevator door"
CNK()
return
end
end
if T4l and jc9 and Iim then
GkJ="Exiting elevator"
OSA.elevExitStarted=OSA.elevExitStarted or os.clock()
local xkN=a8g(jc9.Position-T4l.Position)
xkN=xkN.Magnitude>0.5 and xkN.Unit or Vector3.new(0,0,-1)
local rtr=Vector3.new(jc9.Position.X,Iim.Position.Y,jc9.Position.Z)+xkN*12
VSM({{Position=rtr}})
task.wait(0.1)
else
OSA.exitedElevator=true
end
elseif xKN("InElevator")and qsi()then
GkJ="Waiting in elevator"
CNK()
elseif(Sh9()or OSA.departureSeconds())and not xKN("InElevator")then
if Xgl.PlayMode=="AbsoluteGrind"and Sh9()and OSA.grind then
OSA.grind.onFloorCleared(tonumber(m5e("Floor"))or 1)
end


local y03=Vpu()
if y03.chaser and y03.chaseD<18 and not OSA.departureSeconds()then p6R()else oXq()end
elseif Xgl.PlayMode=="AbsoluteGrind"and OSA.grind and(function()
OSA.grind.updateProgress()
OSA.grind.scanSpots()
q4F=OSA.grind.summary()
if not OSA.grind.abilityDone then OSA.grind.fireFloorAbility()end
return OSA.grind.checkPaceReset()
end)()then

GkJ="Grind · Banking & resetting"
local jjC
for q3Y,P0t in ipairs(Vpu().list)do
if not zSP(P0t.m,P0t.p)and(not jjC or P0t.d<jjC.d)then jjC=P0t end
end
if jjC then
if OSA.soloReady()and OSA.soloTweenPoint then
OSA.soloTweenPoint(jjC.pos,function()return not iQW or not Xgl.Autoplay or Xgl.PlayMode~="AbsoluteGrind"end,"Resetting run",true)
else
VSM({{Position=jjC.pos}})
end
end
return
elseif Xgl.PlayMode=="Distractor"and x5o.Health>1 and ISu()then
return
elseif Zld()or(os.clock()<(OSA.leaveFleeUntil or 0)and Vpu().nearest<math.max(Xgl.FleeRange*1.3,35))then
p6R()
elseif OSA.groundOnly and os.clock()<OSA.groundOnly.settleUntil and x5o.FloorMaterial==Enum.Material.Air then
GkJ="Waiting for landing"
elseif os.clock()<(OiC.holdingUntil or 0)then
GkJ="Using ability"
CNK()
elseif Xgl.PlayMode~="AbsoluteGrind"and OSA.gifts.level()==1 and not(OSA.gifts.needMachine and#sid()>0)and OSA.gifts.run()then
return
elseif Xgl.PlayMode=="AbsoluteGrind"and OSA.gifts.urgent()and OSA.gifts.run()then
return
elseif Xgl.PlayMode=="AbsoluteGrind"and OSA.grind and OSA.grind.trySpotTwisted()then
return
elseif PiD()and ZUr()then
xyI(PiD())
elseif OSA.event.active()then
local Izd,kKY=OSA.event.active()
OSA.event.run(kKY or OSA.event.goals())
elseif OSA.glistenNeeds()then
OSA.babysitGlisten((OSA.glistenNeeds()))
elseif Xgl.PlayMode~="AbsoluteGrind"and(OSA.gifts.level()<=2 or not BS0())and not(OSA.gifts.needMachine and#sid()>0)and OSA.gifts.run()then
return
elseif OSA.isLabs()and#EJ2()==0 and#YWp()==0 and m5e()~=nil and(m5e():GetAttribute("ComboRound")==true or m5e():GetAttribute("IceHeadStomp")==true or string.find(tostring(m5e():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
GkJ="Skating Score Attack"
local OUu=DgA()
if OUu and LGd then
local ttb=os.clock()

if not OSA.skateGoal or stH(OSA.skateGoal,OUu.Position)<8 or ttb>=(OSA.skateGoalAt or 0)then
local pH9=LGd:FindFirstChild("Waypoints")
local Xuh=pH9 and pH9:GetChildren()or{}
local ynR
for dvM=1,6 do
if#Xuh>0 then
local q47=Xuh[math.random(#Xuh)]
local q4W=TDG(q47)
if q4W and stH(q4W,OUu.Position)>18 then ynR=q4W;break end
end
end
if not ynR then
local Avz=math.random()*math.pi*2
local PA7=28+math.random()*18
ynR=Vector3.new(OUu.Position.X+math.cos(Avz)*PA7,OUu.Position.Y,OUu.Position.Z+math.sin(Avz)*PA7)
end
OSA.skateGoal=ynR
OSA.skateGoalAt=ttb+3.5+math.random()*1.5
VSM({{Position=ynR}})
end

local YHO=a8g(OUu.AssemblyLinearVelocity).Magnitude
if YHO>10 and ttb>=(OSA.skateJumpAt or 0)and not z4p.input:GetFocusedTextBox()then
OSA.skateJumpAt=ttb+1.1+math.random()*0.7
mep(Enum.KeyCode.Space,0.06)
end
end
elseif qsi()then
oXq()
else
if fde:GetAttribute("ToonName")=="Vee"then OiC.tryUse()end
local ghT=Xgl.Items and weR()
if ghT then
OSA.routeItem=ghT
IfU(ghT)
OSA.routeItem=nil
else
local ua8,IVS,Tu6,br4=f9j()
local Kci=Xgl.PlayMode=="Survivalist"and 180 or 300
if not ua8 then
GkJ=OSA.primedSince and"Waiting for the team (last machine is primed)"or(#EJ2()>0 and"Re-routing to a machine"or"No machines yet")
elseif IVS>=Kci then
LYy(ua8,Tu6)
else
OSA.machineReasonText=br4
OSA.routeTarget=ua8
local FEe=tostring(ua8:GetAttribute("MinigameType")or""):lower()
OSA.routeTitle=FEe:find("treadmill",1,true)and"Treadmill"or(ua8==tmm()and"Elevator machine"or"Machine")
pi5(ua8)
OSA.machineReasonText,OSA.routeTarget,OSA.routeTitle,OSA.routeItem=nil,nil,nil,nil
end
end
end
end
local function UVY()
local I4C=z4p.generation
local u99,xvk=nil,0
while iQW and z4p.generation==I4C do
local a9m,TrW=pcall(k8b)
if not a9m then
z4p.fault("Planner",TrW)
OSA.machineReasonText,OSA.routeTarget,OSA.routeTitle,OSA.routeItem=nil,nil,nil,nil
OSA.fleeing,OSA.dangerScale,OSA.noPfs=false,1,false
CNK()
if TrW~=u99 or os.clock()-xvk>10 then
warn("[Vee's Controller] Planner",TrW)
u99,xvk=TrW,os.clock()
end
end
task.wait(0.1)
end
end
local m0g,Hvj,dlT,ypC=VDX(),S3p(),Xgl.Autoplay,nwt()
local pdy=z4p.input:GetFocusedTextBox()~=nil
function z4p.checkContext()
if not iQW then return end
local ShF,dOA,Ak7,Qtj=VDX(),S3p(),Xgl.Autoplay,nwt()
local KbS=z4p.input:GetFocusedTextBox()~=nil
if ShF==m0g and dOA==Hvj and Ak7==dlT and Qtj==ypC and KbS==pdy then return end
m0g,Hvj,dlT,ypC,pdy=ShF,dOA,Ak7,Qtj,KbS
z4p.generation+=1
if not Ak7 then OSA.retryTravelAt=nil end
OSA.machineReasonText,OSA.routeTarget,OSA.routeTitle,OSA.routeItem=nil,nil,nil,nil
z4p.cancelTrip()
z4p.clearWalls()
z4p.cancel(z4p.planner)
z4p.planner=nil
CNK()
gBJ(false)
z4p.resetBoost()
z4p.releaseInputs()
G23=0
U6P.on,U6P.mode,U6P.untilT,U6P.panicUntil=false,"none",0,nil
U6P.saving,U6P.deadline=false,false
OSA.fleeing,OSA.dangerScale,OSA.noPfs=false,1,false
OSA.plannedGoal,OSA.plannedPath,OSA.jukeSpot=nil,nil,nil
OSA.sideUntil,OSA.deadIn,OSA.rekeyN,OSA.rekeyHold=nil,0,0,nil
if not pdy then z4p.planner=z4p.spawn(UVY)end
end
W1w(XDc.Heartbeat:Connect(z4p.checkContext))
if not pdy then z4p.planner=z4p.spawn(UVY)end
end


z4p.spawn(function()
local RyX=false
local function V7X()
local rYD,S2C,lxi,kH5=0,0,0,0
for RHW,OnE in ipairs(vDQ:GetPlayers())do
local dB6=(Uhl()and Uhl():FindFirstChild(OnE.Name))or OnE.Character
local znG=dB6 and dB6:FindFirstChildOfClass("Humanoid")
if znG and znG.Health>0 and(not Uhl()or dB6.Parent==Uhl())then
rYD+=1
local VUm=math.max(0,tonumber(dB6:GetAttribute("BonusHearts"))or 0)
local Ehw=math.max(1,znG.MaxHealth-VUm)
local JWR=math.max(0,Ehw-znG.Health)
kH5+=JWR
if JWR>0 then S2C+=1 end
if znG.Health<=1 then lxi+=1 end
end
end
return rYD,S2C,lxi,kH5
end
local function vxa(HOy)
local xm9=tostring(HOy.Name or"")
if HOy:IsA("StringValue")then xm9=xm9.." "..tostring(HOy.Value or"")end
for SFq,goJ in ipairs({"Title","DisplayName","Description","Desc"})do
local yvl=HOy:GetAttribute(goJ)
if type(yvl)=="string"then xm9=xm9.." "..yvl end
end
return xm9:lower()
end
local function Pde(jZr)

if jZr:find("extra heart",1,true)or jZr:find("max heart",1,true)or jZr:find("spare heart",1,true)then
return false
end
if jZr:find("firstaid",1,true)or jZr:find("first aid",1,true)or jZr:find("medkit",1,true)
or jZr:find("heal all",1,true)or jZr:find("medical",1,true)or jZr:find("mending",1,true)
or jZr:find("restore",1,true)or(jZr:find("heal",1,true)and(jZr:find("team",1,true)or jZr:find("toon",1,true)or jZr:find("all",1,true)or jZr:find("heart",1,true)))
or(jZr:find("bandage",1,true)and jZr:find("all",1,true))then
return true
end
return false
end
local function xA8(XcW)
if Xgl.PreferFreshLegs then
for Q0e,C3B in ipairs(XcW)do
if C3B.Name=="RunningOnFumes"or C3B.Name=="FreshLegs"
or(C3B:IsA("StringValue")and C3B.Value=="Fresh Legs")then
return C3B
end
end
end
local A59,yYn,giv,H9C=V7X()
local oiH=H9C>=3 or yYn>=2 or(giv>=1 and A59<=2)or(A59>0 and yYn>=math.ceil(A59*0.5))
local Tm4,NJM={},{}
for gN7,P9R in ipairs(XcW)do
local SQk=vxa(P9R)
if Pde(SQk)then
if oiH then
Tm4[#Tm4+1]=P9R
else
NJM[#NJM+1]=P9R
end
else
Tm4[#Tm4+1]=P9R
end
end
local kuE=#Tm4>0 and Tm4 or NJM
return kuE[math.random(#kuE)]
end
while iQW do
pcall(function()
local Uev=m5e()
local Q6G=Uev and Uev:FindFirstChild("CardVote")
if not m5e("CardVoting")or(Q6G and Q6G:GetAttribute("Announcement"))then
RyX=false
elseif Xgl.Autoplay and Xgl.CardVote and not RyX and Q6G then
local Ynx=Q6G:GetChildren()
if#Ynx>0 then
RyX=true
local TiD=z4p.generation
task.wait(1+math.random()*1.5)
local BY7=hMZ:FindFirstChild("Events")
BY7=BY7 and BY7:FindFirstChild("CardVoteEvent")
Ynx=Q6G:GetChildren()
if iQW and Xgl.Autoplay and Xgl.CardVote and TiD==z4p.generation and BY7 and m5e("CardVoting")
and Fsb:FindFirstChild("CardVote")==Q6G and not Q6G:GetAttribute("Announcement")and#Ynx>0 then
BY7:FireServer(xA8(Ynx))
else
RyX=false
end
end
end
end)
task.wait(0.25)
end
end)




do
local function dSF(ARQ,mJG)
if not iQW or not Xgl.CloseAds or ARQ.Name~="TemporaryPopUp"or not ARQ:IsA("GuiObject")
or not ARQ:IsDescendantOf(mJG)then return end
local plS=ARQ:FindFirstAncestor("PopUpLayer")
if not(plS and plS:IsA("ScreenGui"))and not HPP:HasTag(ARQ,"PopUp")then return end
local i7e=ARQ:FindFirstChild("ExitButton",true)
if i7e and i7e:IsA("GuiButton")then ARQ:Destroy()end
end
z4p.spawn(function()
while iQW do
local Qjy,qY3=pcall(function()
local LEw=YTT:FindFirstChildOfClass("PlayerGui")
if not LEw or not Xgl.CloseAds then return end
for qLd,L7H in ipairs(LEw:GetChildren())do
if L7H.Name=="PopUpLayer"then
for MHR,RYk in ipairs(L7H:GetDescendants())do
if RYk.Name=="TemporaryPopUp"then dSF(RYk,LEw)end
end
end
end
for qaq,ejt in ipairs(HPP:GetTagged("PopUp"))do dSF(ejt,LEw)end
end)
if not Qjy then z4p.fault("Vee ads",qY3)end
task.wait(0.2)
end
end)
end







do
local function hut()
if z4p.travelTween or ZXh()or yQa()or Qkw()or Cym()or wrn()then return true end
local D0v=Vpu()
return D0v.chaser~=nil or D0v.seen or D0v.nearest<40
end


local OWT,bxN,Cow=0,0,0
local jv5=z4p.support.power
local EgE={}
local function s4c(J1u,cDE)
EgE[J1u]=true
z4p.support.power=false
z4p.fault(J1u,cDE or"Unavailable")
end
local function Cqc(d7h)
if not EgE[d7h]then return end
EgE[d7h]=nil
if not next(EgE)then z4p.support.power=jv5 end
end
local function BGc(azi)
return XDc:Set3dRenderingEnabled(azi)
end
local function Tw0()
local TXt,WMu=pcall(function()return XDc:Is3dRenderingEnabled()end)
if TXt and type(WMu)=="boolean"then uQz.previousRender=WMu
else s4c("3D rendering","Could not read the previous state.")end
local Aty,NIk=pcall(getfpscap)
if Aty and type(NIk)=="number"and NIk>=0 and NIk<math.huge and type(setfpscap)=="function"then
uQz.previousCap=NIk
else s4c("FPS cap","Could not preserve the previous cap.")end
uQz.applied=true
end
local function NYp(XuT,xVl)
if uQz.cap==XuT or xVl<OWT then return end
local xQD,rFj=pcall(setfpscap,XuT)
if xQD and rFj~=false then uQz.cap,uQz.changedCap=XuT,true;Cqc("FPS cap")
else
OWT=xVl+1
s4c("FPS cap",rFj)
end
end
uQz.restore=function()
if not uQz.applied then return end
local xbk=os.clock()
if iQW and xbk<bxN then return end


for Oe5=1,(iQW and 1 or 2)do
if uQz.changedRender then
local esq,PKu=pcall(BGc,uQz.previousRender)
if esq and PKu~=false then uQz.changedRender=false end
end
if uQz.changedCap then
local HwK,KqB=pcall(setfpscap,uQz.previousCap)
if HwK and KqB~=false then uQz.changedCap=false end
end
if not uQz.changedCap and not uQz.changedRender then
Cqc("Low power")
if uQz.previousCap~=nil and uQz.cap~=nil then Cqc("FPS cap")end
uQz.applied,uQz.cap=false,nil
uQz.previousRender,uQz.previousCap=nil,nil
OWT,bxN,Cow=0,0,0
return
end
end
if not iQW then error("Could not restore low power settings.")end
bxN=xbk+1
s4c("Low power","Restoration failed. Retrying.")
end
z4p.spawn(function()
while iQW do
local Ylc,Ivs=pcall(function()
if not Xgl.TrueAFK then uQz.restore()return end
local TE6=os.clock()
if not uQz.applied or TE6-Cow>1 or bxN>0 then
if not uQz.applied then Tw0()end
Cow,bxN=TE6,0
if uQz.previousRender~=nil then
local IjK,Ym8=pcall(BGc,false)
if IjK and Ym8~=false then uQz.changedRender=true;Cqc("3D rendering")
else s4c("3D rendering",Ym8)end
end
uQz.cap=nil
end
if uQz.previousCap~=nil and TE6>=OWT then
NYp(hut()and Xgl.BoostFps or Xgl.AFKFps,TE6)
end
end)
if not Ylc then s4c("Low power",Ivs)end
task.wait(Ylc and 0.05 or 1)
end
end)
end


kp2="overlays"
local gVf=Instance.new("Folder")
z4p.espFolder=gVf
gVf.Name="DandyHubESP"
local jW8=pcall(function()
gVf.Parent=(type(gethui)=="function"and gethui())or game:GetService("CoreGui")
end)
z4p.support.esp=jW8 and gVf.Parent~=nil
if not jW8 then warn("[Vee's Controller] The client did not allow the world overlay.")end
local H6I={}

local function NeX(itG)
if not itG.cone then return end
for FV6,j7G in ipairs(itG.cone)do j7G:Destroy()end
itG.cone=nil
itG.coneKey=nil
end
local function X1K(zxN)
local c0e=H6I[zxN]
if c0e then
if c0e.hl then c0e.hl:Destroy()end
if c0e.ring then c0e.ring:Destroy()end
NeX(c0e)
if c0e.bb then c0e.bb:Destroy()end
H6I[zxN]=nil
end
end

local function BLB(BeT,vOq)
local ZtX=H6I[BeT]


if ZtX and(ZtX.hl.Parent~=gVf or(ZtX.bb and(ZtX.bb.Parent~=gVf or ZtX.t.Parent~=ZtX.bb))
or(ZtX.ring and ZtX.ring.Parent~=gVf)
or(ZtX.cone and ZtX.cone[1]and ZtX.cone[1].Parent~=gVf))then
X1K(BeT)
ZtX=nil
end
if not ZtX then
local hZu=Instance.new("Highlight")
hZu.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
hZu.FillTransparency,hZu.OutlineTransparency=0.75,0.1
ZtX={hl=hZu,whole=BeT:IsA("Model")or BeT:IsA("BasePart")}
hZu.Adornee=ZtX.whole and BeT or vOq
hZu.Parent=gVf
H6I[BeT]=ZtX
end
local c9q=ZtX.whole and BeT or vOq
if ZtX.hl.Adornee~=c9q then ZtX.hl.Adornee=c9q end
if not ZtX.hl.Enabled then ZtX.hl.Enabled=true end
ZtX.part=vOq
if ZtX.bb and ZtX.bb.Adornee~=vOq then ZtX.bb.Adornee=vOq end
if ZtX.bb and Xgl.EspLabels and not Xgl.LockIn then
if not ZtX.bb.Enabled then ZtX.bb.Enabled=true end
if not ZtX.t.Visible then ZtX.t.Visible=true end
end
if Xgl.EspLabels and not Xgl.LockIn and not ZtX.bb then
local bgs=Instance.new("BillboardGui")
bgs.Size,bgs.StudsOffset=UDim2.fromOffset(190,36),Vector3.new(0,4,0)
bgs.AlwaysOnTop,bgs.Adornee,bgs.MaxDistance=true,vOq,1500
local btj=Instance.new("TextLabel")
btj.Size,btj.BackgroundTransparency=UDim2.fromScale(1,1),1
btj.Font,btj.TextSize=Enum.Font.GothamMedium,12
btj.TextColor3=ZtX.color or Color3.new(1,1,1)
btj.TextStrokeTransparency=0.45
btj.Parent=bgs
bgs.Parent=gVf
ZtX.bb,ZtX.t=bgs,btj
elseif(not Xgl.EspLabels or Xgl.LockIn)and ZtX.bb then
ZtX.bb:Destroy()
ZtX.bb,ZtX.t,ZtX.text=nil,nil,nil
end
return ZtX
end
local function iDa(Lfz,rTL,ubZ,CpU)
if not ubZ then
if Lfz.ring then Lfz.ring:Destroy()Lfz.ring=nil end
return
end
if Lfz.ring and not Lfz.ring.Visible then Lfz.ring.Visible=true end
if not Lfz.ring then
local chV=Instance.new("CylinderHandleAdornment")
chV.AlwaysOnTop,chV.ZIndex,chV.Transparency=false,0,0.82
chV.CFrame=CFrame.Angles(math.rad(90),0,0)*CFrame.new(0,0,2.6)
chV.Height=0.15
chV.Parent=gVf
Lfz.ring=chV
elseif Lfz.radius==ubZ and Lfz.ringColor==CpU and Lfz.ring.Adornee==rTL then
return
end
Lfz.radius,Lfz.ringColor=ubZ,CpU
Lfz.ring.Adornee,Lfz.ring.Radius,Lfz.ring.InnerRadius,Lfz.ring.Color3=rTL,ubZ,math.max(0,ubZ-0.6),CpU
end

local function gkF(fDQ,aoi,IRB,NkM,eFY)
if not IRB or IRB<=0 then
NeX(fDQ)
return
end
local gah=math.acos(math.clamp(NkM or 0.2,-0.99,0.99))
local jVa=("%s:%.1f:%.2f"):format(tostring(aoi),IRB,gah)
if fDQ.cone and fDQ.coneKey==jVa and fDQ.coneColor==eFY then return end
local oyz=6
local MWJ=2+oyz
if not fDQ.cone then
fDQ.cone={}
for Z5Z=1,MWJ do
local fE7=Instance.new("LineHandleAdornment")
fE7.AlwaysOnTop,fE7.ZIndex,fE7.Transparency,fE7.Thickness=false,0,0.72,2
fE7.Parent=gVf
fDQ.cone[Z5Z]=fE7
end
end
fDQ.coneKey,fDQ.coneColor=jVa,eFY
local RZU=-2.6
local yga=CFrame.new(0,RZU,0)*CFrame.Angles(0,gah,0)
local nNQ=CFrame.new(0,RZU,0)*CFrame.Angles(0,-gah,0)
local vfZ,w0V=fDQ.cone[1],fDQ.cone[2]
vfZ.Adornee,vfZ.CFrame,vfZ.Length,vfZ.Color3=aoi,yga,IRB,eFY
w0V.Adornee,w0V.CFrame,w0V.Length,w0V.Color3=aoi,nNQ,IRB,eFY
for LYE=1,oyz do
local ImT=-gah+(LYE-1)*(2*gah/oyz)
local cGD=-gah+LYE*(2*gah/oyz)
local goQ=Vector3.new(math.sin(ImT)*IRB,RZU,-math.cos(ImT)*IRB)
local HLr=Vector3.new(math.sin(cGD)*IRB,RZU,-math.cos(cGD)*IRB)
local t4n=fDQ.cone[2+LYE]
t4n.Adornee=aoi
t4n.CFrame=CFrame.lookAt(goQ,HLr)
t4n.Length=(HLr-goQ).Magnitude
t4n.Color3=eFY
end
end
local function zR0(m1b,VDc,RaY)
if m1b.color~=VDc then
if m1b.color==nil then

m1b.hl.FillColor,m1b.hl.OutlineColor=VDc,VDc
else
Qzo:Create(m1b.hl,TweenInfo.new(0.25),{FillColor=VDc,OutlineColor=VDc}):Play()
end
m1b.color=VDc
if m1b.t then m1b.t.TextColor3=VDc end
end
if m1b.t and m1b.text~=RaY then m1b.text=RaY m1b.t.Text=RaY end
end
local THb={}

local function c1c(q9t,lkm,exv)
if THb[q9t]~=nil then return end

THb[q9t]=false
if not lkm then return end
local aur=H6I[q9t]
local aqx=aur and aur.part
if not aqx or not(aqx==q9t or aqx:IsDescendantOf(q9t))then
aqx=q9t:IsA("BasePart")and q9t or q9t:FindFirstChildWhichIsA("BasePart",true)
end
if aqx then
THb[q9t]=true
zR0(BLB(q9t,aqx),lkm,Xgl.EspLabels and exv)
end
end



z4p.pickupNames={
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
local function AUK(AAs)
local h1o=Xgl.EspTapeSupplies and Xgl.ColTapeSupplies
local Om2=Xgl.EspChristmas and Xgl.ColChristmas
for I0U,d9Z in ipairs(HPP:GetTagged("Christmas26Token"))do
if d9Z:IsDescendantOf(workspace)then
local WCd=d9Z:FindFirstChild("TapeHolder")or d9Z:FindFirstChild("PaintBucket")or d9Z:FindFirstChild("Twine")
if WCd then THb[d9Z]=false end
local jCA=WCd or d9Z
if jCA.Name=="TapeHolder"then
c1c(jCA,h1o,"Tape Supplies")
else
c1c(jCA,Om2,jCA.Name=="PaintBucket"and"Paint Supplies"or(jCA.Name=="Twine"and"Twine"or"Christmas token"))
end
end
end
for sIo,xbb in ipairs(HPP:GetTagged("Ornament"))do
if xbb:IsDescendantOf(workspace)then
c1c(xbb,Om2,"Ornament")
end
end
local function K9o(ipD)
local kVa=AAs:FindFirstChild(ipD)
if not kVa then return end
for UOr,uiu in ipairs(kVa:GetChildren())do
if THb[uiu]~=nil then continue end
local EdH=uiu.Name
if EdH=="TapeHolder"or EdH=="Tape Supplies"or EdH=="Wrapping Tape"then
c1c(uiu,h1o,"Tape Supplies")
elseif EdH=="Ornament"or EdH=="OrnamentCollectibleItem"then
c1c(uiu,Om2,"Ornament")
elseif ipD=="Christmas26Presents"then
c1c(uiu,Om2,"Present")
elseif EdH=="ChristmasCookie"then
c1c(uiu,Om2,"Christmas Cookie")
elseif ipD=="HolidayPickups"or EdH=="PaintBucket"or EdH=="Twine"then
c1c(uiu,Om2,z4p.pickupNames[EdH]or EdH)
elseif Xgl.EspItems then
c1c(uiu,Xgl.ColItem,z4p.pickupNames[EdH]or EdH)
end
end
end
K9o("Items")
K9o("HolidayPickups")
if Om2 then K9o("Christmas26Presents")end
end



do
local Q6u={
twisted=Color3.fromHex("DFA9A4"),generator=Color3.fromHex("AAC4DC"),
ornament=Color3.fromHex("FF97BA"),ichor=Color3.fromHex("93A5FF"),rare=Color3.fromHex("69E4FF"),
machine=Color3.fromHex("32FFD1"),lethal=Color3.fromHex("FF2347"),
pebble=Color3.fromHex("FF941F"),glisten=Color3.fromHex("CB8AFF"),
chase=Color3.fromHex("FF644E"),special=Color3.fromHex("FFCA4D"),
}
local hce=Color3.fromHex("F5FFFD")
local Fjq,XND,XLo=nil,nil,0
local function HVj(TLR,eEL,Z5R,ngH)
local WoV=BLB(TLR,eEL)
THb[TLR]=true
if WoV.focus==Z5R and WoV.urgent==ngH then return end
WoV.focus,WoV.urgent=Z5R,ngH
local kA7=WoV.hl
kA7.FillColor=Q6u[Z5R]
kA7.OutlineColor=(Z5R=="machine"or ngH)and hce or Q6u[Z5R]
local CZu=Z5R=="twisted"or Z5R=="generator"
kA7.OutlineTransparency=CZu and 0.2 or 0
if CZu then kA7.FillTransparency=0.82
elseif Z5R=="ornament"or Z5R=="ichor"or Z5R=="rare"then kA7.FillTransparency=0.66
else kA7.FillTransparency=Z5R=="machine"and 0.22 or(ngH and 0.29 or(Z5R=="lethal"and 0.37 or 0.52))end
end


local K1J={Rare=true,VeryRare=true,UltraRare=true,Common=false,Uncommon=false}
local Jou={
Bandage=true,JumperCable=true,AirHorn=true,Jawbreaker=true,BonBon=true,
ChristmasCookie=true,DandyEasterEggs=true,DandyCorn=true,BallOfWax=true,
Cobweb=true,AlarmClock=true,GlitterGlue=true,HealthKit=true,PopBottle=true,
ChocolateBox=true,SmokeBomb=true,EjectButton=true,Valve=true,ExtraHeart=true,
}
local lJj=setmetatable({},{__mode="k"})
local function BIy(SEV,G8K)
local u87=SEV:GetAttribute("Rarity")or SEV:GetAttribute("ItemRarity")
if u87 and K1J[u87]~=nil then return K1J[u87]end
local NUZ=G8K and G8K:FindFirstChild(SEV.Name)
if not NUZ or not NUZ:IsA("ModuleScript")then return Jou[SEV.Name]end
local hk2=lJj[NUZ]
if hk2~=nil then return hk2 end
local oAa,jh0=pcall(require,NUZ)
local RVZ=oAa and type(jh0)=="table"and K1J[jh0.Rarity]
if not oAa or type(jh0)~="table"or RVZ==nil then RVZ=Jou[SEV.Name]==true end
lJj[NUZ]=RVZ
return RVZ
end
local cBH={
Ornament="ornament",OrnamentCollectibleItem="ornament",ResearchCapsule="ichor",
ExperimentCapsule="ichor",Ichor="ichor",IchorPickup="ichor",IchorCapsule="ichor",
}
local kUi={Ornament="ornament",ResearchCapsule="ichor",ExperimentCapsule="ichor",IchorPickup="ichor"}
local function Xdx(q9B,rHA,Fk3)
if THb[q9B]~=nil or q9B.Name=="FakeCapsule"or q9B:GetAttribute("GigiHoardProp")then return end
rHA=rHA or cBH[q9B.Name]
if not rHA and BIy(q9B,Fk3)then rHA="rare"end
if not rHA or not q9B.Parent then return end
local Uzw=H6I[q9B]
local Idr=Uzw and Uzw.part
if not Idr or not(Idr==q9B or Idr:IsDescendantOf(q9B))then
Idr=q9B:IsA("BasePart")and q9B or q9B:FindFirstChildWhichIsA("BasePart",true)
end
if Idr then HVj(q9B,Idr,rHA,false)end
end
local function WDD(OVu)
local sXu=hMZ:FindFirstChild("ItemModules")
for DOO,gjF in pairs(kUi)do
for C5t,zop in ipairs(HPP:GetTagged(DOO))do
if zop:IsDescendantOf(workspace)then Xdx(zop,gjF,sXu)end
end
end
for FQ6,POn in ipairs({"Items","HolidayPickups"})do
local q0l=OVu:FindFirstChild(POn)
if q0l then
for PGG,y8o in ipairs(q0l:GetChildren())do Xdx(y8o,nil,sXu)end
end
end
end



local function kNy(fTa,FXc)
local OzX,JDb=nil,math.huge
local tx5,OqR=OSA.machineStyle()
local URQ=PeU()>1 and tmm()
for FWu,BZ5 in ipairs(sid())do
local RkV=wXS(BZ5)
if not RkV then continue end
local wKo=RkV.Position
local cpK=NPX(wKo)
if cpK>=300 then continue end
local MvW=yth(BZ5)
local A6u=URQ==BZ5 and OSA.finishElev~=BZ5
if A6u and MvW>=0.5 then continue end
local vDa=IRg[BZ5]
local S0o=vDa and FXc-vDa.at<4 and vDa.len or stH(fTa.Position,wKo)
local VSm=tx5(BZ5,wKo,S0o,cpK,MvW,qZs(wKo))
if A6u and not OqR.prime then VSm+=400 end
if VSm<JDb then OzX,JDb=BZ5,VSm end
end
return OzX
end
local function dKK(E93,fZ3,trm,OPo)
if not m5e("FloorActive")or m5e("Panic")or PeU()<=0 then return end
local zhW=fZ3:FindFirstChild("Generators")
if not zhW then return end
local VL6=trm:FindFirstChild("Decoding")
local cVn=VL6 and VL6.Value
if typeof(cVn)=="Instance"and cVn.Parent==zhW and Xef(cVn,"Completed")==false then
return cVn,zav(cVn)
end
local sqP=OSA.routeTarget
if sqP and sqP.Parent==zhW and Xef(sqP,"Completed")==false then
if Nrf(sqP)then return sqP,zav(sqP)end
if not aFY(sqP)then
local fGr=wXS(sqP)
if fGr and NPX(fGr.Position)<300 then return sqP,fGr end
end
end
if XND~=fZ3 or OPo>=XLo or(Fjq and
(Fjq.Parent~=zhW or Xef(Fjq,"Completed")~=false or aFY(Fjq)))then
XND,XLo=fZ3,OPo+0.85
Fjq=kNy(E93,OPo)
end
if Fjq then
local IWv=wXS(Fjq)
if IWv and NPX(IWv.Position)<300 then return Fjq,IWv end
Fjq=nil
end
end
local function hr5(Dd3,ElQ,ZdQ,pic,oOP)
if ElQ.lethal or ElQ.kind=="lethal"then return"lethal"end
if ElQ.kind=="glisten"or ElQ.name=="Glisten"then return"glisten"end
if ElQ.name=="Pebble"or Dd3.Name=="PebbleMonster"then return"pebble"end
if pic then return"chase"end
if ZdQ>80 or(tonumber(Dd3:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return end
local qMr=PGH[Dd3]
if ElQ.kind=="fast"or(ElQ.kind=="gourdy"and(tonumber(Dd3:GetAttribute("GourdyRagePercent"))or 0)>=75)
or(qMr and oOP-qMr.at<1.5 and ElQ.kind~="basic")then return"special"end
end
function z4p.resetFocus()
Fjq,XND,XLo=nil,nil,0
end
function z4p.paintFocus(dCs,tPL)
local KTq,raP=VDX(),os.clock()
if not KTq or not nwt()then z4p.resetFocus();return end
for TY7,xk6 in ipairs(YWp())do
local Ep8=xk6:FindFirstChild("HumanoidRootPart")
if Ep8 then
local Q36=(Ep8.Position-dCs.Position).Magnitude
local iGq=Q36<50 and z4p.lockedBy(xk6,KTq)
local Hh8=hr5(xk6,d5R(xk6),Q36,iGq,raP)
HVj(xk6,Ep8,Hh8 or"twisted",iGq)
end
end
local t5m,Rsh=dKK(dCs,tPL,KTq,raP)
for uvh,jyw in ipairs(EJ2())do
if Xef(jyw,"Completed")==false then
local bq6=jyw==t5m and Rsh or zav(jyw)
if bq6 then HVj(jyw,bq6,jyw==t5m and"machine"or"generator",false)end
end
end
WDD(tPL)
end
end




function z4p.paintPartialRigs(Df6,nqL)
if not Df6 then return end
for RYq,EqE in ipairs(Df6:GetChildren())do
if THb[EqE]or not z4p.rosterMember(EqE)then continue end
local eY1=d5R(EqE)
if not eY1.known then continue end
local OqY=EqE.PrimaryPart
if not OqY or not OqY:IsDescendantOf(EqE)then OqY=EqE:FindFirstChild("Head")end
if not OqY or not OqY:IsA("BasePart")then
local LVP=H6I[EqE]and H6I[EqE].part
OqY=LVP and LVP:IsDescendantOf(EqE)and LVP or EqE:FindFirstChildWhichIsA("BasePart",true)
end
if OqY and EqE.Parent==Df6 then
THb[EqE]=true
local Euy=BLB(EqE,OqY)
local Xwc=Xgl.EspLabels and("%s  %d st"):format(eY1.name,math.floor(stH(OqY.Position,nqL.Position)))
zR0(Euy,Xgl.ColMonster,Xwc)
if Euy.ring then iDa(Euy,OqY,nil)end
if Euy.cone then NeX(Euy)end
end
end
end

local function E0P()
local f5e=Xgl.LockIn and Xgl.ESP and z4p.lockedBy~=nil
if z4p.focusActive~=f5e then
z4p.focusActive=f5e
z4p.resetFocus()
for Mhr in pairs(H6I)do X1K(Mhr)end
end
if not Xgl.ESP and not next(H6I)then return end
table.clear(THb)
local mxB,Js9=DgA(),S3p()
if f5e and mxB and Js9 then
z4p.paintFocus(mxB,Js9)
elseif Xgl.ESP and mxB and Js9 then
if Xgl.EspMonsters then
local i62=z4p.rosterFor(Js9)
for XKs,wbj in ipairs(Vpu().list)do
local OKg=i62 and wbj.m.Parent==i62 and z4p.rosterMember(wbj.m)and wbj.m:FindFirstChild("HumanoidRootPart")
if OKg and OKg:IsA("BasePart")then
THb[wbj.m]=true
local Zb9=PGH[wbj.m]
local YuK=(wbj.chasing or(Zb9 and os.clock()-Zb9.at<1.5))and Xgl.ColChase or Xgl.ColMonster
local Dix
if Xgl.EspLabels then
local xZw={}
if wbj.huntsMe then xZw[#xZw+1]="HUNTING YOU"elseif wbj.ordered then xZw[#xZw+1]="ORDERS"elseif wbj.recalled then xZw[#xZw+1]="recalled"end
if wbj.chasing then xZw[#xZw+1]="CHASING"
elseif wbj.busy then
local sHl=wbj.target
xZw[#xZw+1]="after "..tostring(sHl and(sHl:GetAttribute("ToonName")or sHl.Name)or"?")
elseif wbj.sees then xZw[#xZw+1]="sees you"end
if Zb9 and os.clock()-Zb9.at<1.5 then xZw[#xZw+1]="ABILITY"
elseif wbj.p.cd>0 and wbj.p.kind~="basic"then
local ho4=Zb9 and(Zb9.at+wbj.p.cd-os.clock())or 0
if ho4>0 then xZw[#xZw+1]=("cd %ds"):format(math.ceil(ho4))end
end
if wbj.p.kind=="gourdy"then xZw[#xZw+1]=("rage %d%%"):format(tonumber(wbj.m:GetAttribute("GourdyRagePercent"))or 0)end
if wbj.p.kind=="lethal"then xZw[#xZw+1]="LETHAL"end
Dix=("%s  %d st"):format(wbj.p.name,math.floor(wbj.d))
if#xZw>0 then Dix..="\n"..table.concat(xZw," · ")end
end
local iie=BLB(wbj.m,OKg)
zR0(iie,YuK,Dix)
local WUQ=Xgl.EspVision and not zSP(wbj.m,wbj.p)
local wo2,Mdl,x3E
if WUQ then wo2,Mdl,x3E=SAj(wbj.m,wbj.p)end
local gWi=wo2 and wbj.d<wo2*2.2
iDa(iie,OKg,gWi and Mdl or nil,YuK)
gkF(iie,OKg,gWi and wo2 or nil,x3E,YuK)
end
end
z4p.paintPartialRigs(i62,mxB)
end
if Xgl.EspGens then
for lDz,MPL in ipairs(EJ2())do
local Vv4=zav(MPL)
if Vv4 and Xef(MPL,"Completed")==false then
THb[MPL]=true
local r8E
if Xgl.EspLabels then
local wsQ,a3o=Xef(MPL,"CurrentAmount"),Xef(MPL,"RequiredAmount")
local MY9=wsQ and a3o and a3o>0 and math.floor(math.clamp(wsQ/a3o,0,1)*100)
r8E=("Machine %s  %d st"):format(MY9 and(MY9.."%")or"-",math.floor(stH(Vv4.Position,mxB.Position)))
end
zR0(BLB(MPL,Vv4),Xgl.ColGen,r8E)
end
end
end
if Xgl.EspItems or Xgl.EspTapeSupplies or Xgl.EspChristmas then
AUK(Js9)
end
if Xgl.EspToons then
for xT1,uLy in ipairs(lzw())do
local xUr=uLy:FindFirstChild("HumanoidRootPart")
local BPD=uLy:FindFirstChildOfClass("Humanoid")
if uLy~=VDX()and xUr and xUr:IsA("BasePart")and BPD and BPD.Health>0 then
THb[uLy]=true
local hT4=Xgl.EspLabels and("%s  %d♥"):format(uLy:GetAttribute("ToonName")or uLy.Name,BPD.Health)
zR0(BLB(uLy,xUr),Xgl.ColToon,hT4)
end
end
end
end
for lf1 in pairs(H6I)do
if not THb[lf1]then X1K(lf1)end
end
table.clear(THb)
end
z4p.spawn(function()
while iQW and jW8 do
local LjJ,Nz3=pcall(E0P)
if not LjJ then z4p.fault("Overlays",Nz3)QJt.DandyHubEspError=Nz3 end
task.wait(0.15)
end
end)



do
local uyb=game:GetService("Lighting")
local Dnn={
Ambient=Color3.fromRGB(200,200,200),OutdoorAmbient=Color3.fromRGB(200,200,200),
Brightness=2,ExposureCompensation=0,GlobalShadows=false,
FogEnd=100000,FogStart=99999,
}
local r2b={Density=0,Haze=0,Glare=0}
local v8V,r8N=false,{}
local function PNy(fVp)
local TXT=r8N[fVp]
if not TXT then return end
r8N[fVp]=nil
for B1K,NO1 in ipairs(TXT.connections)do NO1:Disconnect()end
for olG,vMV in pairs(TXT.original)do
pcall(function()
if fVp[olG]==TXT.targets[olG]then fVp[olG]=vMV end
end)
end
end
local function Fld(zSi,gwq)
if r8N[zSi]then return end
local Fnc={original={},connections={},targets=gwq}
r8N[zSi]=Fnc
for k0s,wQy in pairs(gwq)do
local function YpT()
if r8N[zSi]~=Fnc then return end
local Bm9=zSi[k0s]
if Bm9~=wQy then
Fnc.original[k0s]=Bm9
zSi[k0s]=wQy
end
end
table.insert(Fnc.connections,zSi:GetPropertyChangedSignal(k0s):Connect(YpT))
YpT()
end
end
local function kO4(grW)
if v8V and grW.Parent==uyb and grW:IsA("Atmosphere")then Fld(grW,r2b)end
end
function z4p.setFullbright(zPK)
if zPK==v8V then return end
v8V=zPK
if v8V then
Fld(uyb,Dnn)
for Tmq,xGK in ipairs(uyb:GetChildren())do kO4(xGK)end
else
for NRp in pairs(r8N)do PNy(NRp)end
end
end
W1w(uyb.ChildAdded:Connect(kO4))
W1w(uyb.ChildRemoved:Connect(PNy))
end



do
local Sf4=100
local RSf=game:GetService("GuiService")


local zGC={
box=Color3.fromRGB(42,42,46),slot=Color3.fromRGB(52,52,57),
edge=Color3.fromRGB(10,10,12),text=Color3.new(1,1,1),
fill=Color3.fromRGB(104,104,112),dim=Color3.fromRGB(170,170,176),
red=Color3.fromRGB(255,96,96),
}
local M6K,pGa=zGC.text,zGC.red
local function EQX(Jzf,I7x)return Jzf and Jzf:FindFirstChild(I7x)end
local function fs6(gPJ)
return gPJ and(gPJ:IsA("TextLabel")or gPJ:IsA("TextButton"))and gPJ.Text:gsub("<[^>]*>","")or""
end
local function rmh(RW2,vwd)
local XiP=Instance.new("UICorner")
XiP.CornerRadius,XiP.Parent=UDim.new(0,8),RW2
if vwd then
local pwZ=Instance.new("UIStroke")
pwZ.ApplyStrokeMode,pwZ.Thickness=Enum.ApplyStrokeMode.Border,3
pwZ.Color,pwZ.Parent=zGC.edge,RW2
end
end
local function Q8t(NZ4,q04,HoX)
local N93=Instance.new("TextLabel")
N93.Name,N93.Archivable,N93.Active=q04,false,false
N93.AutoLocalize=false
if q04=="LockInText"then rmh(N93,true)end
N93.BackgroundColor3,N93.BackgroundTransparency=zGC.box,HoX and 0 or 1
N93.TextColor3,N93.Font=M6K,Enum.Font.FredokaOne
N93.BorderSizePixel,N93.Text,N93.TextScaled=0,"",true
N93.TextWrapped,N93.RichText=false,false
local rBO=Instance.new("UITextSizeConstraint")
rBO.MinTextSize,rBO.MaxTextSize,rBO.Parent=1,16,N93
N93.Parent=NZ4
return N93
end
local function DGo(SBR,DP4)
local zXL=Instance.new("Frame")
zXL.Name,zXL.Active,zXL.ClipsDescendants=DP4,false,true
zXL.BorderSizePixel,zXL.BackgroundColor3,zXL.BackgroundTransparency=0,zGC.box,0.08
if DP4~="LockIn"then rmh(zXL,true)end
zXL.Parent=SBR
return zXL
end
local function MQN(iYc,SsQ)
if iYc.Text~=SsQ then iYc.Text=SsQ end
end

local function SJ1(Hu3,MjM)
local j2B=hMZ
for gpS in Hu3:gmatch("[^.]+")do j2B=EQX(j2B,gpS)end
local kkt=type(MjM)=="string"and MjM~=""and EQX(j2B,MjM)
local LIk=kkt and kkt:IsA("ModuleScript")and z4p.definition(kkt)
return LIk or nil
end
local function GZu(Llf,yNV,XnH)
local apv=SJ1(Llf,yNV)
local IE8=apv and apv[XnH or"Icon"]
return type(IE8)=="string"and IE8 or""
end
local function CGU(KEI,ldW)
local YQE=KEI:GetAttribute("MaskToon")
local Cj2=type(YQE)=="string"and YQE~=""and YQE or tostring(KEI:GetAttribute("ToonName")or"")
local sCR=GZu("SharedData.TowerData",Cj2,"AbilityIcon")
if sCR==""then sCR=GZu("SharedData.TowerData",(Cj2:gsub("[%s&]",""):gsub("And","")),"AbilityIcon")end
if sCR~=""then return sCR end
for AFB,kqu in ipairs(ldW:GetDescendants())do
if kqu:IsA("ImageLabel")and kqu.Name=="Icon"and kqu.Image~=""then return kqu.Image end
end
return""
end
local function dBB(p0o)
local awE,bEW=EQX(p0o,"ScreenGui"),EQX(p0o,"HUD")
for jTR,mmk in ipairs({EQX(EQX(awE,"Menu"),"Hearts")or false,
EQX(awE,"HealthFrame")or false,EQX(bEW,"LeftStatus")or false})do
for FqY,FBP in ipairs(mmk and mmk:GetDescendants()or{})do
if FBP:IsA("ImageLabel")and FBP.Image~=""and FBP.Name:match("^Heart%d*$")then return FBP.Image end
end
end
end
local function WvL(pij,qcG)
local XSc=Instance.new("ImageLabel")
XSc.Name,XSc.Archivable,XSc.Active=qcG,false,false
XSc.BackgroundTransparency,XSc.BorderSizePixel=1,0
XSc.ScaleType,XSc.Parent=Enum.ScaleType.Fit,pij
return XSc
end
local function q2y(Nwk,nGO)
if Nwk.Image~=nGO then Nwk.Image=nGO end
Nwk.Visible=nGO~=""
end



local function nnq(g2U,EwT)
if(tonumber(g2U:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local rYh=EQX(g2U,"ChasingValue")
local z3u=rYh and rYh:IsA("ObjectValue")and rYh.Value
if z3u then
if z3u~=EwT and z3u~=YTT then return false end
local rfm=EQX(g2U,"Chasing")
return g2U:GetAttribute("Chasing")==true or(rfm and rfm:IsA("BoolValue")and rfm.Value==true)or false
end
return g2U:GetAttribute("DessaHuntTarget")==YTT.Name
end
z4p.lockedBy=nnq
local function miS(z5i,JcI)
if z5i.alert~=JcI.alert then return z5i.alert end
if z5i.d~=JcI.d then return z5i.d<JcI.d end
return z5i.name<JcI.name
end
local function kfW(AyR,l8T,F9J)
local p6P,T3s=0,0
for fHj,moK in ipairs(YWp())do
local UEc=(A2O(moK)-F9J).Magnitude
if UEc<=Sf4 then
p6P+=1
local gfa=AyR[p6P]or{}
gfa.name,gfa.d=d5R(moK).name,UEc
gfa.icon=GZu("MonsterData",moK.Name)
gfa.alert=UEc<50 and nnq(moK,l8T)
if gfa.alert then T3s+=1 end
AyR[p6P]=gfa
end
end
for PcN=#AyR,p6P+1,-1 do AyR[PcN]=nil end
if p6P>1 then table.sort(AyR,miS)end
return T3s
end




local zkb={
Inventory={Margin={Slots={Slot1=1,Slot2=2,Slot3=3,Slot4=4}}},
Ability={AbilityButton="Ability",Trinkets=true},
}
local ioE={
HUD={LeftStatus=true,RightControls=zkb},
ScreenGui={HealthFrame=true,AbilityIcon=true,TrinketSlot1=true,TrinketSlot2=true,
Menu={Stamina=true,Hearts=true,Inventory=zkb.Inventory,Tapes=true,Trinkets=true}},
}

local NPK={}
local function L3z(ZUY)
local rJt=NPK[ZUY]
if rJt then return rJt.normal end
return ZUY.Visible
end

local function qqX(dl6,bpR,JH0,gI7)
if type(bpR)=="number"then
local aTq=EQX(gI7,"Slot"..bpR)
local RGH=aTq and aTq.Value
if not RGH or RGH==""or RGH=="None"then return"","",false end
RGH=tostring(RGH)
local zpg=EQX(dl6,"Charges")
local vNr=zpg and L3z(zpg)and fs6(zpg)or""
local fLv=GZu("ItemModules",RGH)
if fLv==""then return"",RGH:gsub("(%l)(%u)","%1 %2"),false end
return fLv,vNr,false
end
local N5B=dl6:GetAttribute("state")
local fkt=fs6(EQX(EQX(dl6,"Cooldown"),"Label"))
local brP=CGU(JH0,dl6)
if N5B=="Cooldown"and fkt~=""then return brP,fkt,true end
if N5B and N5B~="Ready"then return brP,tostring(N5B),true end
return brP,brP==""and"Ability"or"",false
end

local Dwr
local function BZw(xzn)
if xzn.closed then return end
xzn.closed=true
for s1e,wXv in ipairs(xzn.links)do wXv:Disconnect()end
for H78,azB in pairs(xzn.children)do BZw(azB)end
for LpT,gmD in ipairs(xzn.created)do gmD:Destroy()end
if xzn.button then xzn.owner.buttons[xzn.button]=nil end
for uog,Rpw in ipairs(xzn.changes)do
if NPK[Rpw.o]==Rpw then NPK[Rpw.o]=nil end
pcall(function()
if Rpw.o[Rpw.key]==Rpw.value then Rpw.o[Rpw.key]=Rpw.normal end
end)
end
end
local function ups(Ham)
return{owner=Ham,children={},links={},changes={},created={}}
end
local function jxu(u6I,K9p,kUH)
table.insert(u6I.links,K9p:Connect(function(...)
if u6I.closed then return end
local egx,pSN=pcall(kUH,...)
if not egx then
Xgl.LockIn=false
z4p.stopLockIn()
z4p.fault("Lock In",pSN)
end
end))
end
local function sfX(zll,ABi,Fe9,uyI)
local Uuc={o=ABi,key=Fe9,normal=ABi[Fe9],value=uyI}
table.insert(zll.changes,Uuc)
jxu(zll,ABi:GetPropertyChangedSignal(Fe9),function()
if ABi[Fe9]~=uyI then
Uuc.normal=ABi[Fe9]
ABi[Fe9]=uyI
end
end)
ABi[Fe9]=uyI
return Uuc
end


local function lCJ(ojR,blo)
if blo:IsA("GuiObject")then NPK[blo]=sfX(ojR,blo,"Visible",false)end
end
local function Pq9(qSw)
for Fmu,lDn in ipairs(qSw:GetChildren())do
if(lDn.Name=="LockInText"and lDn:IsA("TextLabel")or lDn.Name=="LockInScale"and lDn:IsA("UIScale"))
and not lDn.Archivable then lDn:Destroy()end
end
end
local function gNp(sAc,Xgq,DcF,s1u)
if Xgq:IsA("GuiObject")then Pq9(Xgq)end
if DcF==true then lCJ(sAc,Xgq);return end
local kwl=type(DcF)~="table"
if kwl and not Xgq:IsA("GuiButton")then return end
if s1u and Xgq:IsA("GuiObject")then
sfX(sAc,Xgq,"BackgroundTransparency",1)
if Xgq:IsA("ImageButton")or Xgq:IsA("ImageLabel")then sfX(sAc,Xgq,"ImageTransparency",1)end
if Xgq:IsA("TextButton")or Xgq:IsA("TextLabel")then
sfX(sAc,Xgq,"TextTransparency",1)
sfX(sAc,Xgq,"TextStrokeTransparency",1)
end
end
if kwl then
local ts2=Q8t(Xgq,"LockInText",true)
ts2.AnchorPoint,ts2.Position=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5)
ts2.Visible,ts2.ZIndex=false,Xgq.ZIndex+1
sAc.button=Xgq
local W08,boQ=WvL(ts2,"Art"),Q8t(ts2,"Note")
W08.Position,W08.Size=UDim2.fromScale(0.08,0.08),UDim2.fromScale(0.84,0.84)
boQ.ZIndex,W08.ZIndex=ts2.ZIndex+2,ts2.ZIndex+1
boQ.TextStrokeTransparency=0
if type(DcF)=="number"then ts2:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
sAc.owner.buttons[Xgq]={key=DcF,label=ts2,art=W08,note=boQ,
limit=boQ:FindFirstChildOfClass("UITextSizeConstraint")}
table.insert(sAc.created,ts2)
end
local function ohd(wGe)
if sAc.children[wGe]or wGe.Name=="Template"or wGe.Parent~=Xgq then return end
if wGe.Name=="LockInText"then
local pg3=sAc.owner.buttons[Xgq]
if pg3 and wGe~=pg3.label and wGe:IsA("TextLabel")and not wGe.Archivable then wGe:Destroy()end
return
end
local Yfk=not kwl and DcF[wGe.Name]
local TZr
if s1u and wGe:IsA("Folder")then


TZr=ups(sAc.owner)
sAc.children[wGe]=TZr
gNp(TZr,wGe,{},true)
elseif s1u and wGe:IsA("UIStroke")then
TZr=ups(sAc.owner)
sAc.children[wGe]=TZr
sfX(TZr,wGe,"Enabled",false)
elseif Yfk and(wGe:IsA("GuiObject")or wGe:IsA("ScreenGui"))then
TZr=ups(sAc.owner)
sAc.children[wGe]=TZr
gNp(TZr,wGe,Yfk,wGe:IsA("GuiObject")and Yfk~=ioE.ScreenGui.Menu)
elseif s1u and wGe:IsA("GuiObject")and(kwl or not wGe:IsA("GuiButton"))then
TZr=ups(sAc.owner)
sAc.children[wGe]=TZr
lCJ(TZr,wGe)
end
end
jxu(sAc,Xgq.ChildAdded,ohd)
jxu(sAc,Xgq.ChildRemoved,function(fLs)
local Zi9=sAc.children[fLs]
if Zi9 then BZw(Zi9);sAc.children[fLs]=nil end
end)
for Tuk,weM in ipairs(Xgq:GetChildren())do ohd(weM)end
end




local function HZR(q2v)
local r8C,aRB=q2v.Name,q2v.Parent
if not aRB then return false end
if r8C:sub(1,10)=="GiftToast_"then return true end
if r8C=="CheerSlot"or r8C=="HoverZone"then return aRB.Name=="Christmas26Cheer"end
if r8C=="Topbar"then return aRB.Name=="HUD"end
return false
end
local function CGJ(Ayl,MB9)
local V5h=ups(Ayl.owner)
Ayl.children.clutter=V5h
local function hlw(La8)
if V5h.children[La8]or not La8:IsA("GuiObject")or not HZR(La8)then return end
local Wbe=ups(Ayl.owner)
V5h.children[La8]=Wbe
lCJ(Wbe,La8)
end
jxu(V5h,MB9.DescendantAdded,hlw)
jxu(V5h,MB9.DescendantRemoving,function(OPy)
local r3u=V5h.children[OPy]
if r3u then BZw(r3u);V5h.children[OPy]=nil end
end)
for y9R,ffa in ipairs(MB9:GetDescendants())do hlw(ffa)end
end

local function AMY(VKc)
local zWB=ups(nil)
zWB.owner,zWB.pg,Dwr=zWB,VKc,zWB
zWB.buttons,zWB.list,zWB.rows={},{},{}


for cql,Gqi in ipairs(VKc:GetChildren())do
if Gqi.Name=="VeesLockIn"and Gqi:IsA("ScreenGui")and Gqi:GetAttribute("VeeOverlay")==true then
Gqi:Destroy()
end
end
local Yvo=Instance.new("ScreenGui")
zWB.gui=Yvo
table.insert(zWB.created,Yvo)
Yvo.Name,Yvo.Archivable,Yvo.ResetOnSpawn="VeesLockIn",false,false
Yvo:SetAttribute("VeeOverlay",true)
Yvo.DisplayOrder,Yvo.ZIndexBehavior=z4p.gui.DisplayOrder-1,Enum.ZIndexBehavior.Sibling
Yvo.IgnoreGuiInset=true
pcall(function()
Yvo.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
Yvo.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None
end)
Yvo.Parent=VKc
local WaV=DGo(Yvo,"LockIn")
WaV.BackgroundTransparency,WaV.ZIndex=1,0
WaV.Size=UDim2.fromScale(1,1)
zWB.layer=WaV
WaV.Visible=false

local function poh(AOC,SJo,nVn,sCb,j9L,PcV,vwO)
local F3z=DGo(AOC,SJo)
F3z.Position,F3z.Size=UDim2.fromOffset(nVn,sCb),UDim2.fromOffset(j9L,PcV)
if vwO then F3z:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
return F3z
end
local function Cp0(iIs,VFI,fMz,bcI,y1G,pd6,ARG)
local xDX=Q8t(iIs,VFI)
xDX.Position,xDX.Size=UDim2.fromOffset(fMz,bcI),UDim2.fromOffset(y1G,pd6)
xDX:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=ARG
xDX.TextStrokeTransparency=0.4
return xDX
end
zWB.status=Instance.new("Frame")
zWB.status.Name,zWB.status.Active,zWB.status.BackgroundTransparency="Status",false,1
zWB.status.AnchorPoint,zWB.status.Size=Vector2.new(0,1),UDim2.fromOffset(386,106)
zWB.status.Parent=WaV
zWB.scale=Instance.new("UIScale")
zWB.scale.Parent=zWB.status
local VpR=poh(zWB.status,"Tapes",0,0,114,60)
zWB.tapeArt=WvL(VpR,"Art")
zWB.tapeArt.Position,zWB.tapeArt.Size=UDim2.fromOffset(8,13),UDim2.fromOffset(36,34)
zWB.tapes=Cp0(VpR,"Count",46,9,62,42,36)
zWB.heartBox,zWB.hearts=poh(zWB.status,"Hearts",118,0,156,60),{}
zWB.staminaBox=poh(zWB.status,"Stamina",0,64,274,42)
zWB.fill=Instance.new("Frame")
zWB.fill.Name,zWB.fill.BorderSizePixel,zWB.fill.BackgroundColor3="Fill",0,zGC.fill
zWB.fill.Parent=zWB.staminaBox
rmh(zWB.fill)
zWB.stamina=Cp0(zWB.staminaBox,"Value",10,5,254,32,28)
zWB.stamina.TextXAlignment,zWB.stamina.ZIndex=Enum.TextXAlignment.Left,2
zWB.trinkets={}
for thc=1,2 do
local fJW=poh(zWB.status,"Trinket"..thc,280+(thc-1)*55,54,51,51,true)
local XFu=WvL(fJW,"Art")
XFu.Position,XFu.Size=UDim2.fromOffset(6,6),UDim2.fromOffset(39,39)
zWB.trinkets[thc]=XFu
end

zWB.top=Instance.new("Frame")
zWB.top.Name,zWB.top.Active,zWB.top.BackgroundTransparency="FloorBar",false,1
zWB.top.AnchorPoint,zWB.top.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,4)
zWB.top.Size=UDim2.fromOffset(480,72)
zWB.top.Visible=false
zWB.top.Parent=WaV
zWB.topScale=Instance.new("UIScale")
zWB.topScale.Parent=zWB.top
zWB.floor=Cp0(zWB.top,"Floor",0,0,480,20,19)
zWB.pill=poh(zWB.top,"Objective",0,22,480,26,true)
local cJx=Instance.new("UIGradient")
cJx.Rotation=90
cJx.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(150,150,150))
cJx.Parent=zWB.pill
zWB.objective=Cp0(zWB.pill,"Value",10,2,460,22,19)
zWB.message=Cp0(zWB.top,"Message",0,51,480,21,17)
zWB.floor.TextStrokeTransparency,zWB.message.TextStrokeTransparency=0,0
zWB.radar=DGo(WaV,"Nearby")
zWB.radar.AnchorPoint=Vector2.new(1,0)
zWB.head=Q8t(zWB.radar,"Heading",true)
zWB.head.Font=Enum.Font.FredokaOne
rmh(zWB.head)
zWB.headLimit=zWB.head:FindFirstChildOfClass("UITextSizeConstraint")
local zpe=Instance.new("ScrollingFrame")
zpe.Name,zpe.BorderSizePixel,zpe.BackgroundTransparency="Twisteds",0,1
zpe.ScrollingDirection,zpe.ScrollBarThickness=Enum.ScrollingDirection.Y,3
zpe.ScrollBarImageColor3,zpe.ClipsDescendants=M6K,true
zpe.Parent,zWB.scroll=zWB.radar,zpe
gNp(zWB,VKc,ioE,false)
CGJ(zWB,VKc)
return zWB
end
local function ETT(MUt,QkQ)
while MUt and MUt~=QkQ do
if MUt:IsA("GuiObject")and not MUt.Visible then return false end
if MUt:IsA("ScreenGui")and not MUt.Enabled then return false end
MUt=MUt.Parent
end
return MUt==QkQ
end
local function RZh(INz,UZ0,NoB,stu,AU2)
INz.scale.Scale=math.clamp(math.min(stu/1100,AU2/620),0.55,1.35)
INz.status.Position=UDim2.new(0,10,1,-10)
local H7W=EQX(EQX(Fsb,"PlayerStats"),YTT.Name)
local IFJ=EQX(H7W,"SurvivalPoints")
q2y(INz.tapeArt,GZu("ItemModules","Tape"))
MQN(INz.tapes,tostring(IFJ and IFJ.Value or"-"))
INz.heartImage=INz.heartImage or dBB(INz.pg)
local VzD=math.clamp(math.floor(NoB.MaxHealth),0,10)
local CUN=math.min(44,math.floor(146/math.max(1,VzD)))
for BIL=1,VzD do
local wnn=INz.hearts[BIL]
if not wnn then
wnn={art=WvL(INz.heartBox,"Heart"),glyph=Q8t(INz.heartBox,"Glyph")}
wnn.glyph:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=48
INz.hearts[BIL]=wnn
end
local shx,f0q=UDim2.fromOffset(8+(BIL-1)*CUN,math.floor((60-CUN)/2)),BIL<=NoB.Health
wnn.art.Position,wnn.art.Size=shx,UDim2.fromOffset(CUN-2,CUN)
wnn.glyph.Position,wnn.glyph.Size=shx,UDim2.fromOffset(CUN-2,CUN)
q2y(wnn.art,INz.heartImage or"")
wnn.art.ImageTransparency=f0q and 0 or 0.8
wnn.glyph.Visible=not INz.heartImage
MQN(wnn.glyph,"♥")
wnn.glyph.TextTransparency=f0q and 0 or 0.8
end
for THp=#INz.hearts,VzD+1,-1 do
local IRq=table.remove(INz.hearts)
IRq.art:Destroy()
IRq.glyph:Destroy()
end
INz.heartBox.BackgroundColor3=NoB.Health<=1 and Color3.fromRGB(120,36,40)or zGC.box
local EXs=Xgl.SprintBoost or U6P.unlimited(UZ0)
local Caw,FY7=xKN("CurrentStamina")or 0,xKN("Stamina")or 0
local fHi=EXs and 1 or FY7>0 and math.clamp(Caw/FY7,0,1)or 0
INz.fill.Size=UDim2.fromScale(fHi,1)
INz.fill.Visible=fHi>0
MQN(INz.stamina,EXs and"Stamina: INF"or("Stamina: %d/%d"):format(Caw,FY7))
local Ojd=EQX(UZ0,"Trinkets")
for qSh=1,2 do
local Azi=EQX(Ojd,"Trinket"..qSh)
local K6a=Azi and Azi.Value or UZ0:GetAttribute("EquippedTrinket"..qSh)
q2y(INz.trinkets[qSh],GZu("SharedData.TrinketData",K6a and tostring(K6a)))
end
end


local function LVF(HcI,X1L)
local ECC=EQX(EQX(HcI.pg,"HUD"),"Topbar")
HcI.top.Visible=ECC~=nil and L3z(ECC)
if not HcI.top.Visible then return end
HcI.topScale.Scale=math.min(math.clamp(X1L/900,0.7,1.35),X1L*0.56/480)
local function fMx(Awy)
local NzX=ECC:FindFirstChild(Awy,true)
local Qyz=NzX and(fs6(NzX))or""

local PFO=NzX~=nil and Qyz~=""and NzX.TextTransparency<1
while PFO and NzX~=ECC do
if NzX:IsA("GuiObject")and not NzX.Visible then PFO=false end
NzX=NzX.Parent
end
return Qyz,PFO
end
local function FOi(Vop)
if Vop~=Vop:upper()then return Vop end
return(Vop:gsub("(%a)(%a*)",function(fIu,Zm3)return fIu..Zm3:lower()end))
end
local bWy=fMx("FloorLabel")
local MQz=m5e("Floor")
MQN(HcI.floor,((bWy~=""and bWy or"FLOOR").." "..tostring(MQz or"-")):upper())
local yfS=FOi((fMx("MachineCount")))
MQN(HcI.objective,yfS)
HcI.pill.Visible=yfS~=""
local HE9,BeD=fMx("Message")
MQN(HcI.message,HE9)
HcI.message.Visible=BeD
end
local function sVT(P7y,yGH,Vcy,XQV,ix1)
local PZ7,rNH,qgt=#P7y.list,P7y.list,P7y.scroll
local p8i=math.min(PZ7,ix1)
P7y.radar.Size=UDim2.fromOffset(Vcy,(p8i+1)*XQV)
local gtT=math.max(1,math.floor(XQV*0.09))
P7y.head.Position=UDim2.fromOffset(gtT,gtT)
P7y.head.Size=UDim2.fromOffset(Vcy-2*gtT,XQV-2*gtT)
P7y.headLimit.MaxTextSize=math.clamp(math.floor(XQV*0.72),1,P7y.maxText)
local Bxd=yGH>0 and("%d ON YOU   /   %d NEAR"):format(yGH,PZ7)or("TWISTEDS   "..PZ7)
MQN(P7y.head,Bxd)
P7y.head.BackgroundColor3=yGH>0 and zGC.red or zGC.slot
P7y.head.TextColor3=yGH>0 and zGC.edge or zGC.text
qgt.Visible,qgt.ScrollingEnabled,qgt.Active=p8i>0,PZ7>p8i,PZ7>p8i
qgt.Position,qgt.Size=UDim2.fromOffset(0,XQV),UDim2.fromOffset(Vcy,p8i*XQV)
qgt.CanvasSize=UDim2.fromOffset(0,PZ7*XQV)
local jSI=yGH>0 and rNH[1].name
if jSI~=P7y.nearest or yGH~=P7y.warnings or PZ7<=p8i then qgt.CanvasPosition=Vector2.zero end
P7y.nearest,P7y.warnings=jSI,yGH
for CsR,y59 in ipairs(rNH)do
local Asq=P7y.rows[CsR]
if not Asq then
Asq={name=Q8t(qgt,"Name"),dist=Q8t(qgt,"Distance"),art=WvL(qgt,"Portrait")}
Asq.name.TextXAlignment=Enum.TextXAlignment.Left
Asq.dist.TextXAlignment=Enum.TextXAlignment.Right
Asq.nameLimit=Asq.name:FindFirstChildOfClass("UITextSizeConstraint")
Asq.distLimit=Asq.dist:FindFirstChildOfClass("UITextSizeConstraint")
P7y.rows[CsR]=Asq
end
local J22=(CsR-1)*XQV
Asq.name.Visible,Asq.dist.Visible=true,true
local Iin,PPI=math.max(5,math.round(XQV*0.42)),math.floor(Vcy*0.68)
q2y(Asq.art,y59.icon or"")
Asq.art.Position,Asq.art.Size=UDim2.fromOffset(gtT,J22+1),UDim2.fromOffset(XQV-2,XQV-2)
if Asq.art.Visible then Iin=XQV+gtT end
Asq.nameLimit.MaxTextSize,Asq.distLimit.MaxTextSize=P7y.maxText,P7y.maxText
Asq.name.Position,Asq.name.Size=UDim2.fromOffset(Iin,J22+gtT),UDim2.fromOffset(PPI-Iin-1,XQV-2*gtT)
Asq.dist.Position,Asq.dist.Size=UDim2.fromOffset(PPI,J22+gtT),UDim2.fromOffset(Vcy-PPI-Iin-1,XQV-2*gtT)
Asq.name.TextColor3,Asq.dist.TextColor3=y59.alert and pGa or M6K,y59.alert and pGa or zGC.dim
MQN(Asq.name,y59.name)
MQN(Asq.dist,math.floor(y59.d).." st")
end
for BxA=#P7y.rows,PZ7+1,-1 do
local NcU=table.remove(P7y.rows)
NcU.name:Destroy()
NcU.dist:Destroy()
NcU.art:Destroy()
end
end


local function sAo()
local h53=RSf:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
local UVB=RSf:GetInsetArea(Enum.ScreenInsets.TopbarSafeInsets)
return UVB.Min.X-h53.Min.X,UVB.Max.X-h53.Min.X,UVB.Min.Y-h53.Min.Y,UVB.Max.Y-h53.Min.Y
end
local function xDH()
local ugW=RSf.TopbarInset
return ugW.Min.X,ugW.Max.X,ugW.Min.Y,ugW.Max.Y
end
local function TUO(lWt,PAL,Pp2,Eks,AdI)
local jnH,ABT,zuA,q44,Yf4=pcall(sAo)
if not jnH then jnH,ABT,zuA,q44,Yf4=pcall(xDH)end
if not jnH then ABT,zuA,q44,Yf4=0,PAL,0,select(1,RSf:GetGuiInset()).Y end
local PHd=6
ABT,zuA=math.max(0,ABT),math.min(PAL,zuA)
local gGV,KQG=zuA-PHd,q44+PHd
if zuA-ABT<Eks+PHd*2 then gGV,KQG=PAL-PHd,Yf4+PHd end
local FYV=lWt.layer.AbsolutePosition
local oTo=EQX(EQX(lWt.pg,"HUD"),"TopNav")
for Vem,Q5Z in ipairs(oTo and oTo:GetDescendants()or{})do
if Q5Z:IsA("GuiButton")and ETT(Q5Z,lWt.pg)then
local NOa,V3n=Q5Z.AbsolutePosition,Q5Z.AbsoluteSize
local nMj,cn6=NOa.X-FYV.X,NOa.Y-FYV.Y
if nMj<gGV and nMj+V3n.X>gGV-Eks and cn6<KQG+AdI and cn6+V3n.Y>KQG then KQG=cn6+V3n.Y+3 end
end
end
lWt.radar.Position=UDim2.new(1,gGV-PAL,0,KQG)
end
local function YAD(isL,g67,daX,Yoh)
local v7G=isL.layer.AbsoluteSize
local O0k,tT8=v7G.X,v7G.Y
if O0k<1 or tT8<1 then isL.layer.Visible=false;return end
local n5Z=EQX(isL.pg,"HUD")
local AGN=not n5Z or n5Z.Enabled
isL.layer.Visible=AGN
local Hv0=z4p.input
local fQd=not Hv0.TouchEnabled or(Hv0.KeyboardEnabled and Hv0.MouseEnabled)
local aQ9=fQd and 1.5 or 1
isL.maxText=16*aQ9
isL.scroll.ScrollBarThickness=math.round(3*aQ9)
local O7i=EQX(g67,"Inventory")
for YRX,ElH in pairs(isL.buttons)do
local LWb=YRX.AbsoluteSize
local fOm=math.min(LWb.X,LWb.Y)
local lDL=fOm>0 and ETT(YRX,isL.pg)
ElH.label.Visible=lDL
if lDL then
local MhT,OXe,hWI=qqX(YRX,ElH.key,g67,O7i)
ElH.label.Size=UDim2.fromScale(fOm/LWb.X,fOm/LWb.Y)
ElH.label.BackgroundColor3=zGC.slot
q2y(ElH.art,MhT)
ElH.art.ImageTransparency=hWI and 0.65 or 0
MQN(ElH.note,OXe)

local gGB=type(ElH.key)=="number"and MhT~=""
ElH.note.Position=UDim2.fromScale(gGB and 0.45 or 0.05,gGB and 0.58 or 0.2)
ElH.note.Size=UDim2.fromScale(gGB and 0.55 or 0.9,gGB and 0.42 or 0.6)
ElH.limit.MaxTextSize=math.clamp(math.floor(fOm*0.42),1,40)
end
end
if not AGN then return end
RZh(isL,g67,daX,O0k,tT8)
LVF(isL,O0k)

local RIl=math.floor(O0k*tT8*0.05)
local dnX=math.clamp(math.floor(math.sqrt(RIl/(fQd and 45 or 55))),1,21*aQ9)
local KfS=math.min(math.floor(O0k*0.40),math.round(dnX*9))
local Bje=math.round(dnX)
if KfS<=0 then return end
local Z9z=kfW(isL.list,g67,Yoh.Position)
if isL.closed then return end
local OYr=math.max(1,math.floor(RIl/(KfS*Bje))-1)
TUO(isL,O0k,tT8,KfS,(math.min(#isL.list,OYr)+1)*Bje)
sVT(isL,Z9z,KfS,Bje,OYr)
end
local function Ptv()
if Dwr then
local Oe1=Dwr
Dwr=nil
BZw(Oe1)
end
end
local function K2W()
if not iQW or not Xgl.LockIn or not z4p.gui or not z4p.gui.Parent then Ptv();return end
local BFA,qJb,lpS,gvp=YTT:FindFirstChildOfClass("PlayerGui"),VDX(),ABZ(),DgA()
if not BFA or not qJb or not lpS or lpS.Health<=0 or not gvp or YTT:GetAttribute("isDead")==true then Ptv();return end
if Dwr and(Dwr.pg~=BFA or Dwr.gui.Parent~=BFA or Dwr.layer.Parent~=Dwr.gui)then Ptv()end
YAD(Dwr or AMY(BFA),qJb,lpS,gvp)
end
function z4p.lockIn()
if not zGC or(not Xgl.LockIn and not Dwr)then return end
local k6M,ZZH=pcall(K2W)
if not k6M then
Xgl.LockIn=false
Ptv()
z4p.fault("Lock In",ZZH)
end
end
z4p.stopLockIn=Ptv
end


function z4p.manualPreferences(zPa)
local q57=zPa.ui
local j6P=q57.desk
zPa.actions={}
zPa.order={}
local function IEm(HD9,J4d,dWa,v7B,P8u)
zPa.actions[HD9]={name=J4d,short=dWa,group=v7B,temporary=P8u}
table.insert(zPa.order,HD9)
end
IEm("fov","Custom FOV","FOV","Camera")
IEm("rear","Rear view","Rear","Camera",true)
IEm("shoulder","Shoulder view","Side","Camera")
IEm("steady","Reduce shake","Steady","Camera")
IEm("zoom","Quick zoom","Zoom","Camera",true)
IEm("aim","Crosshair","Aim","Visuals")
IEm("reduce","Reduce effects","Effects","Visuals")
IEm("light","Custom lighting","Light","Visuals")
IEm("fade","Character fade","Fade","Visuals")
IEm("ability","Ability cooldown","Ability","HUD")
IEm("energy","Stamina bar","Energy","HUD")
IEm("timer","Floor stopwatch","Floor","HUD")
IEm("chase","Chase timer","Chase","HUD")
IEm("pins","Waypoints","Pins","HUD")
IEm("mark","Drop marker","Mark","Action")
IEm("undo","Remove last pin","Undo","Action")
IEm("next","Next preset","Preset","Action")
IEm("wheel","Quick wheel","Wheel","Action")
local KFW={
angle={40,110,5,80},zoomAngle={15,60,5,35},side={-3,3,1,2},smooth={1,5,1,3},
shape={1,3,1,1},size={6,32,2,16},tint={1,5,1,1},opacity={10,100,5,60},
brightness={-50,50,5,10},contrast={-50,50,5,5},saturation={-100,100,10,10}
}
zPa.limits=KFW
local function R8p(mkH)return type(mkH)=="number"and math.abs(mkH)<math.huge end
local function aNZ(nev,EHp,u2t,dpN)return R8p(nev)and math.clamp(nev,EHp,u2t)or dpN end
local function FiR(TYT)return type(TYT)=="table"and TYT or{}end
local function W6i(Yt6)
Yt6=FiR(Yt6)
local DQU={}
for wrs,mVd in pairs(zPa.actions)do
if mVd.group~="Action"then DQU[wrs]=Yt6[wrs]==true and not mVd.temporary end
end
for vzp,vqd in pairs(KFW)do
DQU[vzp]=math.round(aNZ(Yt6[vzp],vqd[1],vqd[2],vqd[4])/vqd[3])*vqd[3]
end
if DQU.side==0 then DQU.side=2 end
return DQU
end
zPa.snapshot=W6i
local iXA,r8f=j6P.settingsFile("VeesController_Manual.json",function(VfT)
return VfT.Version==1 and type(VfT.view)=="table"and type(VfT.links)=="table"
and type(VfT.layout)=="table"and type(VfT.presets)=="table"
end)
local ASo=iXA or{}
local bxh={Version=1,skip=ASo.skip==true,wheelOnly=ASo.wheelOnly==true,view=W6i(ASo.view),links={},layout={},presets={},wheel={}}
zPa.p=bxh
function zPa.shortcutKey(Fnq)
if not z4p.manualReserved then return z4p.validKey(Fnq)end
return z4p.keyboardKey(Fnq)and not z4p.manualReserved(Fnq)
end
local iWG={}
local FT0={}
for SwJ,KjL in ipairs(zPa.order)do
local XP5=FiR(FiR(ASo.links)[KjL])
local VSr={hold=if type(XP5.hold)=="boolean"then XP5.hold else zPa.actions[KjL].temporary==true,
touch=XP5.touch==true or(XP5.touch==nil and KjL=="wheel"and q57.input.TouchEnabled==true)}
if type(XP5.key)=="string"and#XP5.key<32 and not iWG[XP5.key]then
local amN,Z6y=pcall(function()return Enum.KeyCode[XP5.key]end)
if amN and Z6y and zPa.shortcutKey(Z6y)and Z6y~=q57.keys.menukey and Z6y~=q57.keys.autokey then
VSr.key=Z6y.Name
iWG[Z6y.Name]=true
elseif amN and Z6y and z4p.keyboardKey and z4p.keyboardKey(Z6y)then
VSr.paused=Z6y.Name
iWG[Z6y.Name]=true
table.insert(FT0,Z6y.Name)
end
end
bxh.links[KjL]=VSr
end
if#FT0>0 and iQW then
Ym1("Shortcut conflict",table.concat(FT0,", ").." reserved at launch. Kept for the next launch.")
end
function zPa.keyName(NYD)
return NYD.key or(NYD.paused and NYD.paused.." (busy)")
end
function zPa.assignKey(e93,Qin)
for OgY,C7N in pairs(bxh.links)do
if C7N.paused==Qin then C7N.paused=nil end
end
bxh.links[e93].key,bxh.links[e93].paused=Qin,nil
zPa.dirty()
end
for vcl,Ldv in ipairs({"rear","zoom","shoulder","aim","mark","next"})do
local Adh=FiR(ASo.wheel)[tostring(vcl)]
bxh.wheel[tostring(vcl)]=zPa.actions[Adh]and Adh~="wheel"and Adh or Ldv
end
for oCo=1,4 do
local ZzH=tostring(oCo)
if type(FiR(ASo.presets)[ZzH])=="table"then bxh.presets[ZzH]=W6i(ASo.presets[ZzH])end
end
bxh.slot=math.floor(aNZ(ASo.slot,1,4,1))
for csS,pN4 in pairs(FiR(ASo.layout))do
if type(csS)=="string"and#csS<=36 and type(pN4)=="table"and
(csS:match("^hud%.")or csS:match("^touch%."))and zPa.actions[csS:match("%.(%w+)$")]then
bxh.layout[csS]={x=aNZ(pN4.x,0,1,0.5),y=aNZ(pN4.y,0,1,0.5),scale=aNZ(pN4.scale,0.8,1.6,1)}
end
end
local k1F,dhk=false,false
local NsZ=0
function zPa.retryPrefs()
if dhk and NsZ<3 then
NsZ+=1
zPa.flushPrefs()
end
end
function zPa.dirty()
NsZ=0
k1F=true
j6P.queueSave()
end
function zPa.flushPrefs()
if not k1F then return end
k1F=false
local h5b=table.clone(bxh)
h5b.view=W6i(bxh.view)
h5b.wheel=table.clone(bxh.wheel)
h5b.presets=table.clone(bxh.presets)
for Bo4,fVm in ipairs({"links","layout"})do
h5b[fVm]={}
for Dtl,IvJ in pairs(bxh[fVm])do h5b[fVm][Dtl]=table.clone(IvJ)end
end
for tnf,eKV in pairs(h5b.links)do
if eKV.paused then eKV.key,eKV.paused=eKV.paused,nil end
end
if r8f(h5b)then dhk=false;NsZ=0
else
k1F=true
if iQW and not dhk then
dhk=true
Ym1("Manual","Local save failed. Changes may only last this launch.")
end
end
end
end


function z4p.manualStats(jnO)
local KuY={
{"time","Play time",true},{"floors","Floors cleared"},{"machines","Team machines"},
{"fast","Fastest clear",true},{"high","Highest floor"},{"chasing","Chase time",true},
{"long","Longest chase",true},{"items","Inventory gains"},{"ichor","Ichor peak gains"}
}
jnO.metrics=KuY
local function qWg(bte)return type(bte)=="number"and bte>=0 and bte<1e12 end
local function oLf(MWZ)
if type(MWZ)~="table"then return false end
for rZo,RpX in ipairs(KuY)do if not qWg(MWZ[RpX[1]])then return false end end
return true
end
local function sV9()
local R9x={}
for Mkd,Bi1 in ipairs(KuY)do R9x[Bi1[1]]=0 end
return R9x
end
local dJc={"Session","Lifetime"}
local HkJ,RpM,fO5,OxR
local function TMF(G1m)
if G1m.Version~=1 then return false end
local oFn=oLf(G1m.Session)and oLf(G1m.Lifetime)
return type(G1m.Session)=="table"or type(G1m.Lifetime)=="table",not oFn
end
local nL7={Session={},Lifetime={}}
local q6I=false
if qWg(YTT.UserId)and YTT.UserId>0 then
local Pmc="VeesController_Stats_"..tostring(YTT.UserId)
local O7A=jnO.ui.desk.settingsFile
HkJ,RpM,fO5,OxR=O7A(Pmc..".json",TMF)
if OxR=="damaged"then


q6I=true
local ade,rzm,a9G,her=O7A(Pmc..".recovery.json",function(kXF)
local NMg,fF5=TMF(kXF)
if not NMg or fF5 or type(kXF.Missing)~="table"then return false end
for JcM,PrC in ipairs(dJc)do
local HaG=kXF.Missing[PrC]
if type(HaG)~="table"then return false end
for Fx1,GCb in ipairs(KuY)do
if type(HaG[GCb[1]])~="boolean"then return false end
end
end
return true
end)
RpM=not her and rzm or nil
if ade then HkJ,fO5=ade,a9G else fO5=false end
if her then OxR="protected"end
elseif OxR then RpM=nil end
end
local jiE={Version=1}
local Hhr=false
for A64,nDe in ipairs(dJc)do
local pE3=HkJ and HkJ[nDe]
local MVb=sV9()
for L9v in pairs(MVb)do
local bEB=type(pE3)=="table"and qWg(pE3[L9v])
if bEB then MVb[L9v]=pE3[L9v]end
local VBc=OxR~=nil and not bEB
if q6I and HkJ and type(HkJ.Missing)=="table"and type(HkJ.Missing[nDe])=="table"then
VBc=VBc or HkJ.Missing[nDe][L9v]==true
end
nL7[nDe][L9v]=VBc
if VBc then Hhr=true end
end
jiE[nDe]=MVb
end
jnO.stats,jnO.unknown=jiE,nL7
if OxR=="protected"and iQW then
Ym1("Statistics unavailable","Storage is unreadable or incompatible. Changes will stay in memory.")
elseif Hhr and iQW then
Ym1("Incomplete statistics","Original files preserved. + shows progress since recovery.")
end
if fO5 and iQW then
Ym1("Statistics restored","Loaded a backup. Recent changes or resets may be missing.")
end
local Iue,FnG=false,false
local B2q=RpM~=nil and type(writefile)=="function"
jnO.statStorage=B2q and"Local"or"Memory only"
jnO.resetPending={}
function jnO.storageNotice()
local gj0=jnO.resetPending.Session and(jnO.resetPending.Lifetime and"Both resets"or"Session reset")
or(jnO.resetPending.Lifetime and"Lifetime reset")
if jnO.statStorage=="Memory only"then
return gj0 and gj0.." in memory only. Relaunch may restore old totals."or"Memory only. These changes will not persist after relaunch."
end
if gj0 then return gj0.." pending. Relaunch may restore old totals until saved."end
if jnO.statStorage=="Unsaved"then return"Changes not saved. Retrying automatically. Relaunch may restore older totals."end
end
function jnO.flushStats()
if not Iue then return end
Iue=false
local m7J={Version=1,Session=table.clone(jiE.Session),Lifetime=table.clone(jiE.Lifetime)}
if q6I then
m7J.Missing={Session=table.clone(nL7.Session),Lifetime=table.clone(nL7.Lifetime)}
end
if not B2q then return end


if not FnG then jnO.statStorage="Saving"end
local Nfu,ubM=RpM(m7J)
if ubM then return end
if Nfu then
table.clear(jnO.resetPending)
jnO.statStorage="Local"
FnG=false
else
jnO.statStorage="Unsaved"
Iue=true
if iQW and not FnG then
FnG=true
Ym1("Statistics","Local records could not be saved.")
end
end
end
local function Kq2(xFc)
xFc(jiE.Session)
xFc(jiE.Lifetime)
Iue=true
end
local function tP6(ZMI,nqp)
if nqp>0 then Kq2(function(pR5)pR5[ZMI]+=nqp end)end
end
local vEz,iGd,zQn,SoK,AID,tKG,Ota,ALG
local cCD,vQ3,uhr,w2Q,kHG
local jIV
local GSi=0


local nL3={}
local function TAQ()
table.clear(nL3)
GSi=0
end
local A6V={Session=0,Lifetime=0}
local YvR={Session=false,Lifetime=false}
local arZ,uP7={},{}
local BOJ,HX5={},{}


local function U2Z(GIq,t91)
for dvZ,mvL in pairs(GIq)do
if mvL==false then GIq[dvZ]=t91 end
end
end
local function fqf(vdY)
local vEf=m5e()
local Ydt,Shk=jnO.read(vEf,"GeneratorsCompleted"),jnO.read(vEf,"RequiredGenerators")
local GWj=VDX()
local D7n=jnO.read(GWj and GWj:FindFirstChild("Stats"),"Ichor")
local FJX=qWg(Ydt)and qWg(Shk)and Shk>0 and Ydt<=Shk and Ydt or false
BOJ[vdY]=FJX
HX5[vdY]=qWg(D7n)and D7n or false
if jIV then
jIV.cuts[vdY]=FJX
jIV.ichorCuts[vdY]=HX5[vdY]
end
end
local function LEL(REd,QqS,m2J,rQG)
for T29 in pairs(YvR)do
local ZQd=m2J-math.max(QqS,rQG[T29]or 0)
if ZQd>0 then jiE[T29][REd]+=ZQd;Iue=true end
end
end
jnO.elapsed,jnO.chase=0,0
function jnO.resetStats(RUZ)


local rOR=os.clock()
if vEz then jnO.sample(rOR)end
if jIV then jIV[RUZ]=rOR end
fqf(RUZ)
for sKK,Mlb in pairs(uP7)do Mlb.cuts[RUZ]=Mlb.count end
jiE[RUZ]=sV9()
jnO.resetPending[RUZ]=true
for MHS in pairs(nL7[RUZ])do nL7[RUZ][MHS]=false end
A6V[RUZ]=0
YvR[RUZ]=false
Iue=true
jnO.flushStats()
end
function jnO.duration(cI1)
if not qWg(cI1)then return"N/A"end
local CxA=math.floor(cI1+1e-7)
return string.format("%02d:%02d:%02d",math.floor(CxA/3600),math.floor(CxA/60)%60,CxA%60)
end
function jnO.read(Yss,utO)
local p1y=Yss and Yss:FindFirstChild(utO)
if p1y and p1y:IsA("ValueBase")then return p1y.Value end
end
local L7i=0
local function GUJ(oWb)
local Vu8=oWb and oWb:FindFirstChild("Inventory")
if not Vu8 then return end
local qH9={}
local Gmv=0
for ehh=1,4 do
local ZpU=jnO.read(Vu8,"Slot"..ehh)
if type(ZpU)=="string"then
Gmv+=2^(ehh-1)
if ZpU~="None"and ZpU~=""then qH9[ZpU]=(qH9[ZpU]or 0)+1 end
end
end


local U5u=L7i~=Gmv
L7i=bit32.bor(L7i,Gmv)
if Gmv~=0 and Gmv==L7i then return qH9,U5u end
end


local function PjV(wsr,YO3,aXY,ZEK)
if aXY<=YO3 then uP7[wsr]=nil;return aXY end
local vGl=uP7[wsr]
if not vGl then
vGl={cuts={}}
uP7[wsr]=vGl
end
if vGl.count~=aXY then
for XtP,FHK in pairs(vGl.cuts)do
vGl.cuts[XtP]=math.min(FHK,aXY)
end
vGl.count,vGl.at=aXY,ZEK
end
if ZEK-vGl.at>1 then vGl.at=ZEK end
if ZEK-vGl.at<0.35 then return YO3 end
LEL("items",YO3,aXY,vGl.cuts)
uP7[wsr]=nil
return aXY
end
local function Vb8(O62,CZA,mer,DvF)
local cxS,ojO
if CZA then cxS,ojO=GUJ(O62)end
jnO.hasItems=cxS~=nil
if DvF and cxS and vQ3 and not ojO then


for hHp in pairs(uP7)do
if not cxS[hHp]then uP7[hHp]=nil end
end
for I0u,b6f in pairs(cxS)do
local aoC=vQ3[I0u]or 0
if aoC==0 then tP6("items",1);aoC=1 end
cxS[I0u]=PjV(I0u,aoC,b6f,mer)
end

for Ht6,g0F in pairs(vQ3)do
if(cxS[Ht6]or 0)<g0F then
arZ[Ht6]=arZ[Ht6]or mer
if mer-arZ[Ht6]<0.6 then cxS[Ht6]=g0F else arZ[Ht6]=nil end
else arZ[Ht6]=nil end
end
else table.clear(arZ);table.clear(uP7)end
vQ3=cxS
local Zoj=CZA and jnO.read(O62:FindFirstChild("Stats"),"Ichor")
jnO.hasIchor=qWg(Zoj)
if jnO.hasIchor then
U2Z(HX5,Zoj)
if uhr then
LEL("ichor",uhr,Zoj,HX5)
uhr=math.max(uhr,Zoj)
else uhr=Zoj end
end
end
local function a0C()
jnO.chase=0
jnO.chasing=false
A6V.Session,A6V.Lifetime=0,0
end
local function hIw(USh,qoq,Kcp)
local B5W
if Kcp then
local DX3=z4p.rosterFor(S3p())
if DX3 then
local esn=false
B5W=false
for RWZ,w23 in ipairs(DX3:GetChildren())do
if z4p.rosterMember(w23)then
esn=true
if z4p.lockedBy(w23,VDX())then B5W=true;break end
local QGY=w23:GetAttribute("Chasing")
if type(QGY)~="boolean"then QGY=jnO.read(w23,"Chasing")end
local EBs=jnO.read(w23,"ChasingValue")
if not w23:FindFirstChild("HumanoidRootPart")or type(QGY)~="boolean"or(QGY and not EBs)then
B5W=nil
end
end
end
if not esn then B5W=nil end
end
end
jnO.chaseKnown=B5W~=nil


if qoq>1.000001 then a0C()end


if not B5W then a0C();return end
if jnO.chasing then
jnO.chase+=qoq
tP6("chasing",qoq)
for OS1,rwq in pairs(A6V)do
A6V[OS1]=rwq+qoq
local Tzt=jiE[OS1]
Tzt.long=math.max(Tzt.long,A6V[OS1])
end
end
jnO.chasing=true
end


local function JCF(YUq,Y8w)
zQn=false
jnO.floorActive,jnO.hasFloor=false,false
jnO.hasItems,jnO.hasIchor,jnO.hasMachines=false,false,false
hIw(YUq,Y8w,false)
end
function jnO.statAvailable(crs)
if crs=="ichor"then return jnO.hasIchor end
if crs=="items"then return jnO.hasItems end
if crs=="machines"then return jnO.hasMachines end
if crs=="long"or crs=="chasing"then return jnO.chaseKnown end
return jnO.hasFloor
end
function jnO.sample(Z8F)
local a6i=vEz and math.max(0,Z8F-vEz)or 0
vEz=Z8F
local KXW=VDX()
local JKw=KXW and KXW:FindFirstChildOfClass("Humanoid")
local eCA=JKw and JKw.Health>0 and KXW.Parent~=nil and KXW.Parent==Uhl()
local l4O=m5e()
local V1m,quk=jnO.read(l4O,"Floor"),jnO.read(l4O,"FloorActive")
local k0f=qWg(V1m)and V1m>=1 and V1m%1==0 and type(quk)=="boolean"
jnO.hasFloor=k0f and eCA==true
local C1Q=jnO.hasFloor and quk
local x8T,jM0=jnO.read(l4O,"GeneratorsCompleted"),jnO.read(l4O,"RequiredGenerators")
local S0Q=eCA and kHG and kHG~=KXW
if S0Q then
TAQ()
jIV=nil
SoK,AID,tKG,iGd,uhr=nil,nil,false,nil,nil
jnO.clearPins()
jnO.elapsed=0
end
if eCA then kHG=KXW end


if not k0f or not eCA or a6i>1.000001 then
iGd=nil
if jIV then jIV.continuous=false end
if zQn then Ota=false end
end
if jIV and not jnO.hasFloor then
jIV.interrupted=true
return JCF(Z8F,a6i)
end


if k0f and SoK and V1m~=SoK then
if not jIV or jIV.f~=V1m then
if jIV then iGd=nil end
jIV={f=V1m,at=Z8F,n=x8T,on=quk,prior=iGd,cuts={},ichorCuts={},continuous=eCA==true}
end
if not eCA then
jIV.interrupted=true
return JCF(Z8F,a6i)
end
if jIV.interrupted then
jIV.at=Z8F
jIV.interrupted=nil
end
if V1m==1 and not quk then jIV.restart=true end


local zTf=0.4
if V1m<SoK then zTf=0.6
elseif jIV.prior or not jIV.on or not quk then zTf=0.12 end
if Z8F-jIV.at+1e-7<zTf then
return JCF(Z8F,a6i)
end
if V1m<SoK or not jIV.continuous then iGd=nil
elseif not jIV.on then iGd=jIV.at
else iGd=jIV.prior end
elseif jIV then
iGd=nil
end
local fue=k0f and V1m~=SoK
local bGm=jIV
jIV=nil
local Za2=cCD==KXW
local dgk=zQn and C1Q and not fue and Za2 and a6i<=1.000001
if fue then





if SoK then nL3[SoK]={machines=AID,ichor=uhr}end
if V1m==1 and bGm and bGm.restart then TAQ()end
local BN3=nL3[V1m]
if BN3 then iGd=nil end
if SoK and V1m==SoK+1 and V1m>GSi and tKG and eCA and Za2 then
for SYt in pairs(YvR)do
if not bGm or not bGm[SYt]then jiE[SYt].floors+=1;Iue=true end
end
if Ota and jnO.elapsed>0 then
for aPw,r1X in pairs(YvR)do
local Gyd=jiE[aPw]
if r1X and(Gyd.fast==0 or jnO.elapsed<Gyd.fast)then Gyd.fast=jnO.elapsed end
end
end
jnO.checkpoint=true
end
GSi=math.max(GSi,V1m)
tKG=false
ALG,uhr=SoK~=nil,nil
HX5=bGm and bGm.ichorCuts or{}
BOJ=bGm and bGm.cuts or{}
SoK,AID=V1m,nil
if bGm and bGm.on and qWg(bGm.n)and qWg(jM0)and bGm.n<=jM0 then
AID=bGm.n
if AID==0 then ALG=false end
end
if BN3 then
if BN3.machines then
AID=math.max(AID or 0,BN3.machines)
ALG=false
end
uhr=BN3.ichor
end
jnO.elapsed=0
jnO.clearPins()
end
if fue or S0Q then L7i=0 end
if fue or not Za2 then a0C()end
if tKG and(not Za2 or(JKw and JKw.Health<=0))then
Ota=false
if JKw and JKw.Health<=0 then tKG=false end
end
if C1Q then
if not tKG then
Ota=iGd~=nil and Z8F-iGd<=1.000001 and x8T==0
if fue and bGm and bGm.on then
Ota=iGd~=nil and bGm.at-iGd<=1.000001 and bGm.n==0 and Z8F-bGm.at<=1.000001
if Ota then
jnO.elapsed=math.max(0,Z8F-bGm.at)
for ipL in pairs(YvR)do
jiE[ipL].time+=math.max(0,Z8F-(bGm[ipL]or bGm.at))
end
Iue=true
end
end
tKG=true
for RMq in pairs(YvR)do
YvR[RMq]=not(fue and bGm and bGm.on and bGm[RMq])
end
elseif not dgk then Ota=false end
if dgk then
jnO.elapsed+=a6i
tP6("time",a6i)
end
if V1m>jiE.Session.high or V1m>jiE.Lifetime.high then
Kq2(function(yIR)yIR.high=math.max(yIR.high,V1m)end)
end
jnO.hasMachines=qWg(x8T)and qWg(jM0)and jM0>0 and x8T<=jM0
if jnO.hasMachines then
U2Z(BOJ,x8T)


if ALG and(x8T==0 or(AID and x8T<AID))then
AID,ALG=x8T,false
table.clear(BOJ)
elseif AID and x8T>AID then
ALG=false
LEL("machines",AID,x8T,BOJ)
end
AID=math.max(AID or 0,x8T)
end
w2Q=nil
else
jnO.hasMachines=false
if zQn then jnO.checkpoint=true end
if not k0f or not eCA then
w2Q=w2Q or Z8F
if Z8F-w2Q>1 then Ota=false end
end
end
if k0f and V1m==1 and not quk and GSi>1 then
TAQ()
GSi=1
AID,uhr,tKG,ALG=nil,nil,false,false
table.clear(BOJ)
table.clear(HX5)
jnO.elapsed=0
jnO.clearPins()
end
iGd=k0f and eCA and not quk and Z8F or nil
jnO.floorActive,jnO.partial=C1Q,not Ota
Vb8(KXW,C1Q,Z8F,dgk)
cCD,zQn=KXW,C1Q
hIw(Z8F,a6i,C1Q)
end
end



function z4p.manualEffects(nEb)
local UxR,D6N,sWl,ahv,fR1,QmU
local FcA
local VMG=false
local ybs,rhQ="VeeManualRestore","VeeManualView"
local function DSm()
if UxR then
if sWl and UxR.CFrame==sWl then UxR.CFrame=D6N end
if fR1 and UxR.FieldOfView==fR1 then UxR.FieldOfView=ahv end
end
sWl,fR1=nil,nil
end
local function yn8()
if VMG then
VMG=false
XDc:UnbindFromRenderStep(ybs)
XDc:UnbindFromRenderStep(rhQ)
end
DSm()
UxR,QmU,FcA=nil,nil,nil
end
local j3x=RaycastParams.new()
j3x.FilterType=Enum.RaycastFilterType.Exclude
j3x.RespectCanCollide=true
local DJN=OverlapParams.new()
DJN.FilterType=Enum.RaycastFilterType.Exclude
DJN.RespectCanCollide=true
DJN.MaxParts=1
local A4b=Vector3.new(.64,.64,.64)
local function b6o(j7g,kox)
if kox.Magnitude<1e-5 then return j7g end


if#workspace:GetPartBoundsInBox(j7g,A4b,DJN)>0 then return j7g end
local PAB=workspace:Spherecast(j7g.Position,0.32,kox,j3x)
if PAB then kox=kox.Unit*math.clamp(PAB.Distance-0.05,0,kox.Magnitude)end
return j7g+kox
end
local oEv
local function HT5(tH0)
if not iQW then return end
local rMs=workspace.CurrentCamera
if UxR~=rMs or oEv~=VDX()then
DSm()
UxR,QmU,oEv,FcA=rMs,nil,VDX(),nil
local IX5=oEv and{oEv}or{}
j3x.FilterDescendantsInstances=IX5
DJN.FilterDescendantsInstances=IX5
end
if not UxR or not oEv or UxR.CameraType==Enum.CameraType.Scriptable or Xgl.TrueAFK then
QmU,FcA=nil,nil
return
end
local BJt=nEb.p.view
if nEb.on("zoom")or nEb.on("fov")then
ahv=UxR.FieldOfView
local eoh=nEb.on("fov")and BJt.angle or ahv
UxR.FieldOfView=nEb.on("zoom")and math.clamp(math.min(eoh*0.85,BJt.zoomAngle),1,120)or eoh
fR1=UxR.FieldOfView
end
if not(nEb.on("steady")or nEb.on("shoulder")or nEb.on("rear"))then QmU,FcA=nil,nil;return end
D6N=UxR.CFrame
local gy3=D6N
if nEb.on("steady")then

local Jlk=D6N.Rotation
local VhZ=D6N.Position
if QmU and tH0<0.15 and(FcA-VhZ).Magnitude<1.25 and QmU.LookVector:Dot(Jlk.LookVector)>0.9 then
local znd=math.exp(-tH0*(64-10*BJt.smooth))
Jlk=QmU:Lerp(Jlk,1-znd)
local lwp=FcA-VhZ

VhZ=b6o(D6N,lwp*math.min(znd,0.22/math.max(lwp.Magnitude,0.001))).Position
end
QmU,FcA=Jlk,VhZ
gy3=CFrame.new(VhZ)*Jlk
else QmU,FcA=nil,nil end
if nEb.on("rear")then
local HTG=gy3.LookVector
local hUe=gy3.UpVector
gy3=CFrame.lookAt(gy3.Position,gy3.Position+Vector3.new(-HTG.X,HTG.Y,-HTG.Z),Vector3.new(-hUe.X,hUe.Y,-hUe.Z))
elseif nEb.on("shoulder")then
gy3=b6o(gy3,gy3.RightVector*BJt.side)
end
UxR.CFrame=gy3
sWl=UxR.CFrame
end
local function REG(DNb)
local vOJ,suX=pcall(HT5,DNb)
if not vOJ then
yn8()
if nEb.cameraFailure then nEb.cameraFailure()end
Ym1("Camera","Camera controls reset after a view error.")
warn("Vee manual view",suX)
end
end
local dPl=game:GetService("Lighting")
local RLd
local DiY,ILj={},{}
local function wC4(hqq,XkS,Ppe)
for HlC,GKf in pairs(hqq)do
if Ppe and Ppe(HlC)then continue end
if HlC[XkS]==GKf.last then HlC[XkS]=GKf.old end
hqq[HlC]=nil
end
end
local function iCc(CmG,Wsg,js1,E9p)
local zvs=CmG[Wsg]
if not zvs or Wsg[js1]~=zvs.last then
zvs=zvs or{}
zvs.old=Wsg[js1]
CmG[Wsg]=zvs
end
local GN7=Wsg[js1]
if type(E9p)=="number"then
if math.abs(GN7-E9p)>1e-6 then Wsg[js1]=E9p end
elseif GN7~=E9p then Wsg[js1]=E9p end
zvs.last=Wsg[js1]
end
local Th6
local liN={}
local function KQm()
for E7d,zM8 in ipairs(liN)do zM8:Disconnect()end
table.clear(liN)
wC4(ILj,"LocalTransparencyModifier")
Th6=nil
end
local function fm4(T7l)
if not T7l:IsA("BasePart")then return end
local yM9=ILj[T7l]
local vhU=T7l.LocalTransparencyModifier
local UL8=yM9 and vhU==yM9.last and yM9.old or vhU
iCc(ILj,T7l,"LocalTransparencyModifier",math.max(UL8,nEb.p.view.opacity/100))
end
local function bVn(ECt)
KQm()
Th6=ECt
liN[1]=ECt.DescendantAdded:Connect(function(m8o)
if Th6==ECt and m8o:IsDescendantOf(ECt)then fm4(m8o)end
end)
liN[2]=ECt.DescendantRemoving:Connect(function(V7S)
local PaF=ILj[V7S]
if not PaF then return end
if V7S.LocalTransparencyModifier==PaF.last then V7S.LocalTransparencyModifier=PaF.old end
ILj[V7S]=nil
end)
liN[3]=XDc.RenderStepped:Connect(function()
if Th6~=VDX()or not iQW then KQm();return end
for PVt in pairs(ILj)do
if PVt.Parent then fm4(PVt)else ILj[PVt]=nil end
end
end)
for be1,ZNl in ipairs(ECt:GetDescendants())do fm4(ZNl)end
end
local dSO,rm7=nil,{}
local function NBt(fOo)
local Uwy=DiY[fOo]
if not Uwy then return end
DiY[fOo]=nil
Uwy.link:Disconnect()
if fOo.Enabled==Uwy.last then fOo.Enabled=Uwy.old end
end
local function Vke(UVA)
if not iQW or DiY[UVA]or not nEb.on("reduce")then return end
if UVA.Parent~=dPl and UVA.Parent~=dSO then return end
if UVA:IsA("BloomEffect")or UVA:IsA("DepthOfFieldEffect")or UVA:IsA("SunRaysEffect")
or(UVA:IsA("BlurEffect")and UVA.Name~="VeeMenuBlur")then
iCc(DiY,UVA,"Enabled",false)
DiY[UVA].link=UVA:GetPropertyChangedSignal("Enabled"):Connect(function()
if DiY[UVA]and UVA.Enabled then iCc(DiY,UVA,"Enabled",false)end
end)
end
end
local function aGJ()
for tC1,kri in ipairs(rm7)do kri:Disconnect()end
table.clear(rm7)
for iXq in pairs(DiY)do NBt(iXq)end
dSO=nil
end
local function IXc(wU9)
table.insert(rm7,wU9.ChildAdded:Connect(Vke))
table.insert(rm7,wU9.ChildRemoved:Connect(NBt))
for Q6V,nEG in ipairs(wU9:GetChildren())do Vke(nEG)end
end
local function jNC()
if nEb.on("light")then
if not RLd or RLd.Parent~=dPl then
if RLd then RLd:Destroy()end
RLd=Instance.new("ColorCorrectionEffect")
RLd.Name="VeeManualGrade"
RLd.Parent=dPl
end
local QzQ=nEb.p.view
if not RLd.Enabled then RLd.Enabled=true end
if math.abs(RLd.Brightness-QzQ.brightness/100)>1e-6 then RLd.Brightness=QzQ.brightness/100 end
if math.abs(RLd.Contrast-QzQ.contrast/100)>1e-6 then RLd.Contrast=QzQ.contrast/100 end
if math.abs(RLd.Saturation-QzQ.saturation/100)>1e-6 then RLd.Saturation=QzQ.saturation/100 end
elseif RLd then RLd:Destroy();RLd=nil end
end
function nEb.scanEffects()
jNC()
local Oh9=VDX()
if nEb.on("fade")and Oh9 then
if Th6~=Oh9 then bVn(Oh9)end
elseif Th6 then KQm()end
local bfV=workspace.CurrentCamera
if nEb.on("reduce")then
if bfV~=dSO or#rm7==0 then
aGJ()
dSO=bfV
IXc(dPl)
if bfV then IXc(bfV)end
end
elseif#rm7>0 then aGJ()end
end
function nEb.effects()
if nEb.on("fov")or nEb.on("rear")or nEb.on("shoulder")or nEb.on("zoom")or nEb.on("steady")then
if not VMG then
VMG=true
XDc:BindToRenderStep(ybs,Enum.RenderPriority.Camera.Value-1,DSm)
XDc:BindToRenderStep(rhQ,Enum.RenderPriority.Camera.Value+5,REG)
end
else yn8()end
nEb.scanEffects()
end
function nEb.stopEffects()
yn8()
if RLd then RLd:Destroy();RLd=nil end
KQm()
aGJ()
end
end

function z4p.installManual(tHA)
local Vgb={ui=tHA}
z4p.manualPreferences(Vgb)
if not iQW then return end
local hHz=Vgb.p
local Z7h,XI1={},{}
local function Di7(lFu)return(XI1[lFu]or 0)>0 end
function Vgb.on(Y1t)
if Di7(Y1t)then return not hHz.view[Y1t]end
return hHz.view[Y1t]==true
end
function Vgb.changed(lEg,hlb)
if lEg then Vgb.dirty()end
Vgb.effects()
if hlb then Vgb.updateSwitch(hlb)else Vgb.arrange()end
if tHA.isOpen()then Vgb.paint()end
end
local function hOA()
table.clear(Z7h)
table.clear(XI1)
end
function Vgb.cameraFailure()
hOA()
for EKS,fRM in pairs(Vgb.actions)do
if fRM.group=="Camera"then hHz.view[EKS]=false end
end
Vgb.dirty()
Vgb.paint()
Vgb.arrange()
end
function Vgb.cancel(lEy)
Vgb.capture=nil
Vgb.confirm=nil
local v5z=Vgb.drag~=nil
Vgb.drag=nil
if Vgb.wheel then Vgb.wheel.Visible=false end
local air=next(Z7h)~=nil or(lEy and(hHz.view.zoom or hHz.view.rear))
hOA()
if lEy then hHz.view.zoom,hHz.view.rear=false,false end
if air then Vgb.changed(false)elseif v5z then Vgb.arrange()elseif Vgb.paint then Vgb.paint()end
end
function Vgb.load(NE6)
local Hif=hHz.presets[tostring(NE6)]
if not Hif then Ym1("Presets","Save a view to this slot first.");return end
Vgb.cancel()
hHz.slot=NE6
hHz.view=Vgb.snapshot(Hif)
Vgb.changed(true)
Ym1("Manual","Loaded preset "..NE6)
end
function Vgb.press(CZC,xjL)
if not iQW or not Vgb.actions[CZC]then return end
if CZC=="mark"then Vgb.drop();return end
if CZC=="undo"then Vgb.removePin();return end
if CZC=="wheel"then Vgb.toggleWheel();return end
if CZC=="next"then
for d4U=1,4 do
local RE1=(hHz.slot+d4U-1)%4+1
if hHz.presets[tostring(RE1)]then Vgb.load(RE1);return end
end
Ym1("Presets","Save a preset in Manual first.")
return
end
if xjL and hHz.links[CZC].hold then
if Z7h[xjL]then return end
Z7h[xjL]=CZC
XI1[CZC]=(XI1[CZC]or 0)+1
Vgb.changed(false,CZC)
else
hHz.view[CZC]=not hHz.view[CZC]
Vgb.changed(not Vgb.actions[CZC].temporary,CZC)
end
end
function Vgb.release(Kjp)
local kFg=Z7h[Kjp]
if not kFg then return end
Z7h[Kjp]=nil
XI1[kFg]-=1
Vgb.changed(false,kFg)
end
function Vgb.bound(ap6)
for jHL,w15 in pairs(hHz.links)do
if w15.key and ap6.Name==w15.key then return jHL end
end
end
local zQV,spa
function Vgb.reconcile()
local gDY,VzQ=tHA.keys.menukey,tHA.keys.autokey
if zQV==gDY and spa==VzQ then return end
zQV,spa=gDY,VzQ
for CIW,oqP in ipairs({gDY,VzQ})do
local umn=Vgb.bound(oqP)
if umn then
Vgb.release(oqP)
hHz.links[umn].key=nil
Vgb.dirty()
Vgb.paint()
Ym1("Shortcut",Vgb.actions[umn].name.." unbound. "..oqP.Name.." is reserved by Controls.")
end
end
end
local function Gg0(xum)
return not Vgb.shortcutKey(xum)
end
function Vgb.key(KHZ,I8X,lrg)
local zhF=KHZ.KeyCode
if Vgb.warning then
if zhF==Enum.KeyCode.Escape then Vgb.dismiss()end
return true
end
if lrg or tHA.blocked()then
if Vgb.capture then Vgb.capture=nil;Vgb.paint()end
return false
end
if Vgb.editing or Vgb.wheel.Visible then
if zhF==Enum.KeyCode.Escape or zhF==tHA.keys.menukey or Vgb.bound(zhF)=="wheel"then Vgb.finishOverlay()end
return true
end
if Vgb.capture then
local s9X=Vgb.capture
Vgb.capture=nil
if zhF==Enum.KeyCode.Escape then Vgb.paint();return true end
if I8X or Gg0(zhF)or zhF==tHA.keys.autokey or zhF==tHA.keys.menukey
or(Vgb.bound(zhF)and Vgb.bound(zhF)~=s9X)then
Ym1("Shortcut","Choose a free key outside chat and game controls.")
else
Vgb.assignKey(s9X,zhF.Name)
end
Vgb.paint()
return true
end
if I8X or zhF==tHA.keys.autokey or zhF==tHA.keys.menukey then return false end
local Q7K=Vgb.bound(zhF)
if not Q7K then return false end
if Gg0(zhF)then
Ym1("Shortcut",zhF.Name.." is in use. Choose another key in Manual.")
return true
end
Vgb.press(Q7K,zhF)
return true
end
function Vgb.page(UF6)
Vgb.capture,Vgb.confirm=nil,nil
if UF6=="Manual"then Vgb.paint()end
end
function Vgb.visibility(Eqf)
Vgb.cancel()
if Eqf then Vgb.editing=false;Vgb.paint()end
Vgb.arrange()
end
z4p.manualStats(Vgb)
if not iQW then return end
z4p.manualEffects(Vgb)
z4p.stopManual=function()
Vgb.stopEffects()
if Vgb.warning then Vgb.dismiss()end
end
z4p.flushManual=function()
Vgb.flushStats()
Vgb.flushPrefs()
end
z4p.manualOverlay(Vgb)
z4p.manualPanel(Vgb)
z4p.manualWarning(Vgb)
W1w(tHA.input.InputEnded:Connect(function(qp1)
if qp1.UserInputType==Enum.UserInputType.Keyboard then Vgb.release(qp1.KeyCode)
else Vgb.endPointer(qp1)end
end))
local function pv8()Vgb.cancel(true)end
W1w(tHA.input.WindowFocusReleased:Connect(pv8))
W1w(tHA.input.TextBoxFocused:Connect(function()Vgb.cancel()end))
W1w(YTT:GetPropertyChangedSignal("Character"):Connect(pv8))
local RTl={}
function Vgb.guard(iH4,yVA,...)
local E80,LzP=pcall(yVA,...)
if E80 then RTl[iH4]=nil
elseif not RTl[iH4]then
RTl[iH4]=true
warn("Vee manual "..iH4,LzP)
Ym1("Manual",iH4.." unavailable. Retrying.")
end
end
function Vgb.start()
Vgb.changed(false)
Vgb.notice()
local kQi=os.clock()
local Hyo=false

local function Xbz()
if Hyo then return end
Hyo=true
task.spawn(function()
Vgb.guard("Storage",Vgb.flushStats)
if iQW then Vgb.guard("Manual preferences",Vgb.retryPrefs)end
Hyo=false
end)
end
z4p.spawn(function()
while iQW do
local Wkl=os.clock()
Vgb.guard("Statistics",Vgb.sample,Wkl)
Vgb.guard("Effects",Vgb.scanEffects)
Vgb.guard("HUD",Vgb.tickHUD)
if tHA.isOpen()and tHA.here()=="Manual"and Vgb.category=="Statistics"then Vgb.guard("Records",Vgb.paint)end
if Vgb.checkpoint or Wkl-kQi>=5 then
Vgb.checkpoint=nil
kQi=Wkl
Xbz()
end
task.wait(0.2)
end
end)
end
return Vgb
end



function z4p.manualCooldown(s54,HP4)
local mqv=HP4 and HP4:FindFirstChild("Abilities")
local fZP=mqv and mqv:FindFirstChild("Ability1")
local ED4=s54.read(fZP,"CurrentCooldown")
if type(ED4)~="number"or not(ED4>=0 and ED4<86400)then ED4=nil end
return ED4
end
function z4p.manualOverlay(SO8)
local Os8,NPn=SO8.ui,SO8.p
local npq,bIH,mEO=Os8.rect,Os8.desk,Os8.input
local GFn=Enum.TextXAlignment.Center
local n4p=npq(Os8.gui,0,0,0,0)
n4p.Name="ManualDisplay"
n4p.Size=UDim2.fromScale(1,1)
n4p.ZIndex=3
n4p.Visible=false
local function ucK(Vg2,oo2,Pqt,Dij,tuA,sO3)
local n2y=Os8.label(Vg2,oo2,3,0,Pqt-6,Dij,tuA,sO3,nil,GFn)
bIH.fitLabel(n2y,11)
return n2y
end
local function Xop(ktd,C77,Sjm,wrf,DYZ,puG,Aid)
local Ais=npq(ktd,Sjm,wrf,DYZ,puG,Os8.row,10,1,"TextButton")
local CIp=ucK(Ais,C77,DYZ,puG,16,Os8.cream)
Ais.Activated:Connect(Aid)
return Ais,CIp
end
local function MN6(sVn)
sVn.AnchorPoint=Vector2.new(0.5,0.5)
sVn.Position=UDim2.fromScale(0.5,0.5)
end
local SJ9=npq(n4p,0,6,304,48,Os8.shell,10,1)
local uKU=Os8.new("UIScale",SJ9,{Scale=1})
SJ9.AnchorPoint=Vector2.new(0.5,0)
SJ9.Position=UDim2.new(0.5,0,0,5)
SJ9.ZIndex=6
local m51={}
local xsY
local SFk={energy={0.03,0.29},ability={0.03,0.47},timer={0.97,0.1},chase={0.97,0.28},pins={0.97,0.46}}
local function gAQ(d3a)
local RXN=n4p.AbsoluteSize
local pAs=math.min(d3a.data.scale,math.max(0.1,(RXN.X-8)/d3a.width),math.max(0.1,(RXN.Y-62)/d3a.height))
local wsk,aRO=d3a.width*pAs,d3a.height*pAs
local LvM=58
return pAs,math.max(0,RXN.X-wsk-8),math.max(0,RXN.Y-aRO-4-LvM),LvM
end
local WzT,Dro={},false


local function X1U()
local YUS=n4p.AbsoluteSize
local X8r=math.max(1,YUS.X-8)
local voG=math.max(1,YUS.Y-62)
local njm,lmW={},{}
for AuY,MZD in ipairs(WzT)do
local hgY=MZD[5]
table.insert(hgY.touch and njm or lmW,hgY)
end
local voy,WN4,Tqu=0,1,1
for t4O=1,math.max(1,#njm)do
for mM7=1,math.max(1,#lmW)do
local cOP=math.ceil(#njm/t4O)*52+math.ceil(#lmW/mM7)*46
local gpe=math.min(1,X8r/math.max(#njm>0 and t4O*66 or 0,#lmW>0 and mM7*158 or 0),voG/cOP)
if gpe>voy then voy,WN4,Tqu=gpe,t4O,mM7 end
end
end
local function Kvf(M1h,rnA,h8u,lZl,cKd)
for sUU,IyO in ipairs(M1h)do
local imx=(sUU-1)%rnA
local tRo=math.min(#M1h-sUU+1+imx,rnA)
local pri=(YUS.X-tRo*h8u*voy)/2+(imx*h8u+2)*voy
local Cnx=cKd+(math.floor((sUU-1)/rnA)*lZl+2)*voy
IyO.obj.Position=UDim2.fromOffset(pri,Cnx)
IyO.scale.Scale=voy
end
end
Kvf(lmW,Tqu,158,46,58)
Kvf(njm,WN4,66,52,58+voG-math.ceil(#njm/WN4)*52*voy)
end
local function c7B(dcL,LPe,DFV,aDE)
for XWc,ZKf in ipairs(WzT)do
if dcL<ZKf[3]+3 and LPe<ZKf[4]+3 and dcL+DFV+3>ZKf[1]and LPe+aDE+3>ZKf[2]then return false end
end
return true
end
local function vdQ(RK4)
local RsR=SO8.editing and xsY==RK4 or(not SO8.editing and RK4.touch and SO8.on(RK4.id))
Os8.theme.set(RK4.obj,"BackgroundColor3",RsR and Os8.mint or Os8.shell)
Os8.theme.set(RK4.text,"TextColor3",RsR and Os8.ink or Os8.cream)
end
local function KKH(vc7,qni)
local AHi,YLT,fXY,KYD=gAQ(vc7)
vc7.scale.Scale=AHi
local QD0,nkj=4+YLT*vc7.data.x,KYD+fXY*vc7.data.y
if qni then
local txv,SWg=AHi*vc7.width,AHi*vc7.height
if not Dro and not c7B(QD0,nkj,txv,SWg)then
local dep=math.huge
local lhe,rmU=QD0,nkj


local ZuU,Z4J={QD0,4,4+YLT},{nkj,KYD,KYD+fXY}
for rvJ,Zpn in ipairs(WzT)do
table.insert(ZuU,Zpn[1]-txv-4)
table.insert(ZuU,Zpn[3]+4)
table.insert(Z4J,Zpn[2]-SWg-4)
table.insert(Z4J,Zpn[4]+4)
end
for YQB,vGK in ipairs(ZuU)do
if vGK<4 or vGK>4+YLT or(vGK-lhe)^2>=dep then continue end
for ISU,gNn in ipairs(Z4J)do
if gNn<KYD or gNn>KYD+fXY then continue end
local kPU=(vGK-lhe)^2+(gNn-rmU)^2
if kPU<dep and c7B(vGK,gNn,txv,SWg)then QD0,nkj,dep=vGK,gNn,kPU end
end
end
if dep==math.huge then Dro=true end
end
table.insert(WzT,{QD0,nkj,QD0+txv,nkj+SWg,vc7})
end
vc7.obj.Position=UDim2.fromOffset(QD0,nkj)
vdQ(vc7)
end
local function ru6(LxF)
if not xsY then Ym1("Layout","Tap a widget or button first.");return end
local Y7N=xsY.data
local AsR=math.clamp(Y7N.scale+LxF,xsY.touch and 1 or 0.8,1.6)
if math.abs(Y7N.scale-AsR)<1e-6 then
if Dro and LxF<0 then Ym1("Minimum size","Select an on-screen button and tap Hide to free space.")end
return
end
Y7N.scale=AsR
SO8.arrange()
SO8.dirty()
end
Xop(SJ9,"−",2,2,44,44,function()ru6(-0.1)end)
Xop(SJ9,"+",50,2,44,44,function()ru6(0.1)end)
Xop(SJ9,"Reset",98,2,72,44,function()
for t6I,SMS in pairs(m51)do
SMS.data.x,SMS.data.y,SMS.data.scale=SMS.x,SMS.y,1
end
SO8.arrange()
SO8.dirty()
end)
Xop(SJ9,"Hide",174,2,58,44,function()
if not xsY or not xsY.touch then
Ym1("Layout","Select a shortcut button to hide. Restore it in Shortcuts.")
return
end
if NPn.wheelOnly and xsY.id=="wheel"then
Ym1("Wheel only","Turn off Wheel only in Shortcuts before hiding this button.")
return
end
local KXi=NPn.links[xsY.id]
KXi.touch=false
xsY,SO8.drag=nil,nil
SO8.dirty()
SO8.arrange()
end)
Xop(SJ9,"Done",236,2,66,44,function()SO8.finishOverlay()end)
local function SKi(dZk)return dZk.UserInputType==Enum.UserInputType.Touch end
local function Eaz(LSo)return LSo.UserInputType==Enum.UserInputType.MouseButton1 end
local function qZK(l3t,riT)
return l3t==riT or(Eaz(riT)and(l3t.UserInputType==Enum.UserInputType.MouseMovement or Eaz(l3t)))
end
local function S0J(n7U,Gpw,uBE,qDw)
local jL9=(Gpw and"touch."or"hud.")..n7U
if m51[jL9]then return m51[jL9]end
local SfD,cSm=Gpw and 62 or 154,Gpw and 48 or 42
local GNZ=npq(n4p,0,0,SfD,cSm,Os8.shell,10,1,"TextButton")
GNZ.Name=jL9
local n5G=ucK(GNZ,SO8.actions[n7U].short,SfD,n7U=="energy"and 31 or cSm,15,Os8.cream)
local xmd=NPn.layout[jL9]or{x=uBE,y=qDw,scale=1}
if Gpw then xmd.scale=math.max(1,xmd.scale)end
NPn.layout[jL9]=xmd
local o6g={obj=GNZ,text=n5G,id=n7U,key=jL9,data=xmd,touch=Gpw,width=SfD,height=cSm,x=uBE,y=qDw,scale=Os8.new("UIScale",GNZ,{Scale=1})}
m51[jL9]=o6g
if n7U=="energy"and not Gpw then
local Dpa=npq(GNZ,9,31,SfD-18,5,Os8.ink,3)
o6g.bar=npq(Dpa,0,0,0,5,Os8.mint,3)
end
GNZ.InputBegan:Connect(function(vVH)
if not(SKi(vVH)or Eaz(vVH))or SO8.drag or SO8.wheel.Visible or Os8.blocked()then return end
if SO8.editing then
local aw1=xsY
xsY=o6g
if aw1 then vdQ(aw1)end
vdQ(o6g)
if Dro then return end
local m25,Jux,zkL,M19=gAQ(o6g)
local veL=GNZ.Position
local JLL=math.clamp((veL.X.Offset-4)/math.max(1,Jux),0,1)
local Dmc=math.clamp((veL.Y.Offset-M19)/math.max(1,zkL),0,1)
SO8.drag={input=vVH,origin=vVH.Position,tile=o6g,x=JLL,y=Dmc}
elseif Gpw and not Os8.isOpen()then
SO8.press(n7U,Eaz(vVH)and"mouse"or vVH)
end
end)
return o6g
end
W1w(mEO.InputChanged:Connect(function(WuE)
local RHt=SO8.drag
if not RHt or not qZK(WuE,RHt.input)then return end


local T3q,BcG=WuE.Position.X-RHt.origin.X,WuE.Position.Y-RHt.origin.Y
if not RHt.moved and T3q*T3q+BcG*BcG<9 then return end
RHt.moved=true
local Wss,wBx,MK5=gAQ(RHt.tile)
local oS3=RHt.tile.data
oS3.x=math.clamp(RHt.x+T3q/math.max(1,wBx),0,1)
oS3.y=math.clamp(RHt.y+BcG/math.max(1,MK5),0,1)
KKH(RHt.tile)
SO8.dirty()
end))
function SO8.endPointer(i24)
if SO8.drag and qZK(i24,SO8.drag.input)then SO8.drag=nil;SO8.arrange()end
SO8.release(Eaz(i24)and"mouse"or i24)
end
local YO4=npq(n4p,0,0,0,0)
SO8.wheel=YO4
YO4.Name="QuickWheel"
YO4.Size=UDim2.fromScale(1,1)
YO4.ZIndex=8
YO4.Active=true
YO4.Visible=false


local B76=npq(YO4,0,0,0,0,Os8.ink)
B76.Name="WheelBackdrop"
B76.BackgroundTransparency=0.27

local function wh9(GzJ,YP5,YWT,doh,uhH,Haf,Cxr,NDs,rcV)
local Ozv=npq(GzJ,YP5,YWT,doh,uhH,Haf,0,NDs,rcV)
local XpA=Instance.new("UICorner")
XpA.CornerRadius=UDim.new(0,Cxr)
XpA.Parent=Ozv
return Ozv
end
local ixX=wh9(YO4,0,0,364,364,Os8.ink,182,2)
MN6(ixX)
ixX.ZIndex=2
local HhD=Os8.new("UIScale",ixX,{Scale=1})
local function BCF()
local RP8,ad3=Os8.selection:GetGuiInset()
B76.Position=UDim2.fromOffset(-RP8.X,-RP8.Y)
B76.Size=UDim2.new(1,RP8.X+ad3.X,1,RP8.Y+ad3.Y)
local qSy=n4p.AbsoluteSize
HhD.Scale=math.max(0.1,math.min(1,(qSy.X-12)/364,(qSy.Y-12)/364))
end
W1w(Os8.selection:GetPropertyChangedSignal("TopbarInset"):Connect(BCF))
W1w(n4p:GetPropertyChangedSignal("AbsoluteSize"):Connect(BCF))
wh9(ixX,4,4,356,356,Os8.mint,178)
wh9(ixX,7,7,350,350,Os8.shell,175)
wh9(ixX,14,14,336,336,Os8.card,168)
wh9(ixX,18,18,328,328,Os8.shell,164)
local Qfu={Os8.mint,Os8.blue,Os8.lilac,Os8.pink,Os8.gold,Os8.peach}
local dNo={fov="eye",rear="eye",shoulder="offset-arrows",steady="sliders-horizontal",zoom="search",
aim="radar",reduce="moon",light="palette",fade="ghost",ability="zap",energy="battery-charging",
timer="radio",chase="heart",pins="radar",mark="gem",undo="minus",next="layers"}
local bQO={}
for uoa=1,6 do
local o81=tostring(uoa)
local bDd=math.pi*(uoa-1)/3
local ZgO,H4J=math.round(182+math.sin(bDd)*112),math.round(182-math.cos(bDd)*112)
local nSw=Qfu[uoa]
local SSn=bDd+math.pi/6
for LyO=-1,1 do
local GzX=SSn+LyO*0.062
local rUT=LyO==0 and 6 or 3
wh9(ixX,182+math.sin(GzX)*147-rUT/2,182-math.cos(GzX)*147-rUT/2,rUT,rUT,LyO==0 and nSw or Os8.quiet,rUT/2)
end
wh9(ixX,ZgO-54,H4J-42,108,92,Os8.ink,35)
local dzV=wh9(ixX,ZgO-52,H4J-44,104,86,nSw,33,2,"TextButton")
dzV.Name="WheelSlot"..o81
local tg8=wh9(dzV,3,3,98,80,Os8.row,30)
local mvK,bqN=Os8.icon(tg8,"tv",35,9,28,nSw)
local ZMX=Os8.label(tg8,"",2,40,94,26,18,Os8.cream,Os8.display,GFn)
bIH.fitLabel(ZMX,12)
local IDu=wh9(tg8,40,69,18,4,nSw,2)
Os8.click(dzV,function()
if not YO4.Visible then return end
YO4.Visible=false
SO8.press(NPn.wheel[o81])
end,true)
bQO[o81]={face=tg8,label=ZMX,draw=bqN,led=IDu,tone=nSw}
end
local o3N=wh9(ixX,134,134,96,96,Os8.ink,48,2,"TextButton")
wh9(o3N,4,4,88,88,Os8.mint,44)
wh9(o3N,7,7,82,82,Os8.ink,41)
Os8.icon(o3N,"tv",29,14,38,Os8.mint)
Os8.label(o3N,"Close",4,52,88,24,16,Os8.cream,Os8.display,GFn)
Os8.click(o3N,function()YO4.Visible=false end,true)
function SO8.toggleWheel()
if YO4.Visible then YO4.Visible=false;return end
if Os8.isOpen()then Os8.menu(false)end
if Os8.isOpen()then return end
SO8.cancel()
BCF()
for FE5,Hig in pairs(bQO)do
local auE=NPn.wheel[FE5]
local eWE=SO8.on(auE)
Hig.label.Text=SO8.actions[auE].short
Hig.draw(dNo[auE]or"tv")
Hig.led.Visible=eWE
Os8.theme.set(Hig.face,"BackgroundColor3",eWE and Os8.ink or Os8.row)
Os8.theme.set(Hig.label,"TextColor3",eWE and Hig.tone or Os8.cream)
end
YO4.Visible=true
end
function SO8.edit()
Os8.menu(false)
if Os8.isOpen()then return end
SO8.editing=true
xsY=nil
SO8.arrange()

end
function SO8.finishOverlay()
SO8.drag=nil
YO4.Visible=false
if SO8.editing then
SO8.editing=false
Os8.menu(true)
end
end
local ZP3=npq(n4p,0,0,0,0)
MN6(ZP3)
ZP3.Name="Crosshair"

ZP3.ZIndex=5
ZP3.Interactable=false
ZP3.Active=false
local Ujn={npq(ZP3,0,0,0,0,Os8.mint,0),npq(ZP3,0,0,0,0,Os8.mint,0),npq(ZP3,0,0,0,0,Os8.mint,40)}
local Pyd=npq(ZP3,0,0,0,0,nil,40)
MN6(Pyd)
local rob=Os8.new("UIStroke",Pyd,{Thickness=2,Color=Os8.mint})
for djT,gFL in ipairs(Ujn)do MN6(gFL)end
local zJu={"92E6B8","FFFFFF","FFD477","FF7089","9DDFF4"}

local function d4X()
local FGb=NPn.view
ZP3.Visible=SO8.on("aim")
local KhA,Rpt=Os8.selection:GetGuiInset()
ZP3.Position=UDim2.new(0.5,(Rpt.X-KhA.X)/2,0.5,(Rpt.Y-KhA.Y)/2)
local BIb=Color3.fromHex(zJu[FGb.tint])
for qL4,Y3P in ipairs(Ujn)do
Y3P.Visible=(qL4==3 and FGb.shape==2)or(qL4~=3 and FGb.shape==1)
Os8.theme.bindings[Y3P]=nil
Y3P.BackgroundColor3=BIb
Y3P.Size=UDim2.fromOffset(qL4==2 and 2 or FGb.size,qL4==1 and 2 or FGb.size)
end
Pyd.Visible=FGb.shape==3
Pyd.Size=UDim2.fromOffset(FGb.size,FGb.size)
Os8.theme.bindings[rob]=nil
rob.Color=BIb
end
W1w(Os8.selection:GetPropertyChangedSignal("TopbarInset"):Connect(d4X))
W1w(YO4:GetPropertyChangedSignal("Visible"):Connect(function()
if iQW and bIH.wheelAlerts then bIH.wheelAlerts(YO4.Visible)end
end))
local EVR={}
function SO8.clearPins()
for CBa,HsJ in ipairs(EVR)do HsJ.obj:Destroy()end
table.clear(EVR)
end
function SO8.removePin()
local he4=table.remove(EVR)
if he4 then he4.obj:Destroy()else Ym1("Waypoints","No markers on this floor.")end
end
function SO8.drop()
local iX8=DgA()
if not iX8 or not SO8.floorActive then Ym1("Waypoints","Wait for an active floor.");return end
if#EVR>=6 then Ym1("Waypoints","Remove a marker first. Six per floor.");return end
local LFo=npq(n4p,0,0,98,26,Os8.ink,8)
LFo.AnchorPoint=Vector2.new(0.5,1)
table.insert(EVR,{obj=LFo,label=ucK(LFo,"",98,26,14,Os8.mint),at=iX8.Position})
NPn.view.pins=true
SO8.changed(true)
Ym1("Waypoints","Marked position "..#EVR)
end
local function h8J(bhR,e3k,lWN,pvy,i8Y,Yt9,wm3)
local UGw,zWw=lWN.X/2+ZP3.Position.X.Offset,lWN.Y/2+ZP3.Position.Y.Offset
local lqT=NPn.view.size/2+3
local zyP=math.clamp(e3k.X,49,math.max(49,lWN.X-49))
local BRB=math.clamp(e3k.Y,26,math.max(26,lWN.Y))
for E4C,I8Y in ipairs({0,-102,102})do
local ZkQ=zyP+I8Y
if ZkQ<49 or ZkQ>lWN.X-49 then continue end
for zJ4=0,18 do
local JLQ=BRB+(zJ4%2==0 and-1 or 1)*math.ceil(zJ4/2)*28
if JLQ<26 or JLQ>lWN.Y or not c7B(ZkQ-49,JLQ-26,98,26)then continue end
if pvy and ZkQ+49>pvy-4 and ZkQ-49<pvy+Yt9+4
and JLQ>i8Y-4 and JLQ-26<i8Y+wm3+4 then continue end
if ZP3.Visible and math.abs(ZkQ-UGw)<49+lqT and math.abs(JLQ-13-zWw)<13+lqT then continue end
local Nay=true
for BGX=1,bhR-1 do
local otD=EVR[BGX].obj
local n97=otD.Position
if otD.Visible and math.abs(n97.X.Offset-ZkQ)<100 and math.abs(n97.Y.Offset-JLQ)<28 then Nay=false;break end
end
if Nay then return UDim2.fromOffset(ZkQ,JLQ)end
end
end

return nil
end
local aLh=0
local function yHM()
if not iQW or not n4p.Visible or#EVR==0 then return end
local Ou1=os.clock()
if Ou1<aLh then return end
aLh=Ou1+1/30
local oS2,Bqb=workspace.CurrentCamera,DgA()


local Fcw,w4I,Iio,zML
if Os8.reopen.Visible then
local bD6=Os8.reopen.AbsolutePosition-n4p.AbsolutePosition
local yQc=Os8.reopen.AbsoluteSize
Fcw,w4I,Iio,zML=bD6.X,bD6.Y,yQc.X,yQc.Y
end
for UOt,Efk in ipairs(EVR)do
local cnV=false
if not SO8.editing and oS2 and Bqb and SO8.floorActive and SO8.on("pins")then
local Tch,mtK=oS2:WorldToScreenPoint(Efk.at)
if mtK then
local Ujr=n4p.AbsoluteSize
local k94=h8J(UOt,Tch,Ujr,Fcw,w4I,Iio,zML)
if not k94 then Efk.obj.Visible=false;continue end
Efk.obj.Position=k94
local QLb="P"..UOt.." · "..math.round((Bqb.Position-Efk.at).Magnitude).." st"
if Efk.label.Text~=QLb then Efk.label.Text=QLb end
cnV=true
end
end
Efk.obj.Visible=cnV
end
end
W1w(XDc.RenderStepped:Connect(yHM))
function SO8.tickHUD()
if not n4p.Visible then return end
local F85=VDX()
local zay=F85 and F85:FindFirstChild("Stats")
local hC5,skB=SO8.read(zay,"CurrentStamina"),SO8.read(zay,"Stamina")
local kyX=z4p.manualCooldown(SO8,F85)
local wAS="Waypoints"
if not SO8.editing then
local RDA=SO8.floorActive and DgA()
wAS=RDA and"No markers"or"Pins   N/A"
if RDA and SO8.on("pins")then
local zwo,Evb=math.huge,nil
for e2N,XEF in ipairs(EVR)do
local OIQ=(RDA.Position-XEF.at).Magnitude
if OIQ<zwo then zwo,Evb=OIQ,e2N end
end
if Evb then wAS="Nearest P"..Evb.." · "..math.round(zwo).." st"end
end
end
local YTU={
pins=wAS,
timer=(SO8.partial and SO8.floorActive and"Partial   "or"Floor   ")..(SO8.floorActive and SO8.duration(SO8.elapsed)or"N/A"),
chase="Chase   "..(SO8.chaseKnown and(SO8.chasing and SO8.duration(SO8.chase)or"Idle")or"N/A"),
ability="Cooldown   "..(kyX and string.format("%.4g",kyX)or"N/A"),
energy="Stamina   N/A"
}
local fFw=0
if type(hC5)=="number"and type(skB)=="number"and hC5>=0 and hC5<1e9 and skB>0 and skB<1e9 then
YTU.energy=string.format("Stamina  %g / %g",math.round(hC5*10)/10,math.round(skB*10)/10)
fFw=math.clamp(hC5/skB,0,1)
end
for UQP,Wze in pairs(YTU)do
local uT2=m51["hud."..UQP]
if uT2 and uT2.obj.Visible then
if uT2.text.Text~=Wze then uT2.text.Text=Wze end
if uT2.bar and uT2.ratio~=fFw then uT2.ratio=fFw;uT2.bar.Size=UDim2.fromScale(fFw,1)end
end
end
end
function SO8.updateSwitch(qm4)

if SFk[qm4]then SO8.arrange();return end
if qm4=="aim"then d4X()end
local YXP=m51["touch."..qm4]
if YXP then vdQ(YXP)end
end

local dKE={}
local CnP=false



function SO8.alertCorner(ICz,G9b,mYb,SjA,lvL)
local lv6=math.huge
local you,ZTL,FZC,uDL
for Hyj,A8f in ipairs({G9b,not G9b})do
for nGE,SuL in ipairs({mYb,not mYb})do
local Ayv=A8f and 12 or ICz.X-SjA-12
local l26=SO8.editing or Ayv<66
local xsC=l26 and 66 or 12
local eVM=math.max(1,ICz.Y-xsC-12)
local IJ8=math.min(lvL,eVM)
local Bg5=SuL and xsC or ICz.Y-12-IJ8
local PKK=0
for Q2s,zwb in ipairs(WzT)do
local Un4=math.max(0,math.min(Ayv+SjA,zwb[3])-math.max(Ayv,zwb[1]))
PKK+=Un4*math.max(0,math.min(Bg5+IJ8,zwb[4])-math.max(Bg5,zwb[2]))
end
if PKK<lv6 then
lv6,you,ZTL=PKK,A8f,SuL
FZC=SuL and xsC or 12
uDL=FZC+eVM
end
end
end
return you,ZTL,FZC,uDL
end
function SO8.arrange()
n4p.Visible=not Os8.isOpen()
SJ9.Visible=SO8.editing==true
local ShU=n4p.AbsoluteSize.X
local Edi=Os8.reopen.Position.X.Offset+Os8.reopen.Size.X.Offset+5
local ZDo=math.clamp((ShU-Edi-4)/304,0.1,1)
uKU.Scale=ZDo
SJ9.Position=UDim2.fromOffset(math.max(ShU/2,Edi+152*ZDo),5)
BCF()
d4X()
for YaO,Yw8 in pairs(m51)do Yw8.shown=false end
local h50={}
local RGE=n4p.AbsoluteSize
local Bj5={RGE.X,RGE.Y}
table.clear(WzT)
Dro=false
local function FSw(YyI)
YyI.shown=true
YyI.obj.Interactable=SO8.editing==true or YyI.touch
YyI.obj.Active=YyI.obj.Interactable
YyI.obj.Selectable=false
table.insert(h50,YyI)
table.insert(Bj5,YyI.key)
table.insert(Bj5,YyI.data.x)
table.insert(Bj5,YyI.data.y)
table.insert(Bj5,YyI.data.scale)
end
local uqR=0
for iMV,S5b in ipairs(SO8.order)do
if(NPn.wheelOnly and S5b=="wheel")or(not NPn.wheelOnly and NPn.links[S5b].touch)then
FSw(S0J(S5b,true,math.max(0,0.96-0.23*math.floor(uqR/4)),0.16+(uqR%4)*0.21))
uqR+=1
end
end
for QBx,eqB in ipairs({"energy","ability","timer","chase","pins"})do
local Va3=SFk[eqB]
if SO8.editing or SO8.on(eqB)then FSw(S0J(eqB,false,Va3[1],Va3[2]))end
end
for kNw,A4R in pairs(m51)do
if A4R.obj.Visible~=A4R.shown then A4R.obj.Visible=A4R.shown end
end
local lti=table.concat(Bj5,"/")
local BTU
for qit,UEF in ipairs(dKE)do
if UEF.key==lti then BTU=UEF;break end
end
if BTU then
Dro=BTU.packed
for FD4,Cgb in ipairs(h50)do
local rPJ=BTU[FD4][1]
local SPJ=Cgb.obj.Position
if SPJ.X.Offset~=rPJ.X.Offset or SPJ.Y.Offset~=rPJ.Y.Offset then Cgb.obj.Position=rPJ end
if Cgb.scale.Scale~=BTU[FD4][2]then Cgb.scale.Scale=BTU[FD4][2]end
vdQ(Cgb)
end
else
for h2G,dA6 in ipairs(h50)do KKH(dA6,true)end
if Dro then X1U()end
BTU={key=lti,packed=Dro}
for icP,N0u in ipairs(h50)do BTU[icP]={N0u.obj.Position,N0u.scale.Scale}end
if#dKE>=8 then table.remove(dKE,1)end
table.insert(dKE,BTU)
end
if SO8.editing and Dro and not CnP then
Ym1("Layout packed","Drag paused. Shrink or hide tiles, or choose Wheel only in Shortcuts.")
elseif SO8.editing and not Dro and CnP then
Ym1("Layout","All tiles fit. Drag to move them.")
end
CnP=SO8.editing and Dro

table.clear(WzT)
for PDl,ZUF in ipairs(h50)do
local utK,qEq,AVC=ZUF.obj.Position.X.Offset,ZUF.obj.Position.Y.Offset,ZUF.scale.Scale
table.insert(WzT,{utK,qEq,utK+ZUF.width*AVC,qEq+ZUF.height*AVC,ZUF})
end
if bIH.layoutAlerts then bIH.layoutAlerts()end
SO8.guard("HUD",SO8.tickHUD)
end
W1w(n4p:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()SO8.drag=nil;SO8.arrange()end))
end

function z4p.manualPanel(aT7)
local lsa,iuR=aT7.ui,aT7.p
local dRG,sSU=lsa.lists[1],lsa.lists[2]
local aIT=lsa.desk

local wpq,IKd={},{}
local M8g="Session"
local B4l,tRk=1,1
local function MHJ(qTk,OYl,JGK,Bdf,VZm,jhw,lMx)
local lDJ=lsa.label(qTk,OYl,JGK,0,Bdf,46,VZm,jhw,nil,lMx)
aIT.fitLabel(lDJ,11)
return lDJ
end
local function NR7(gk4)
table.insert(wpq,gk4)
end
function aT7.paint()
for rd7,Bso in ipairs(wpq)do Bso()end
end
local function Qyx(vEW,JWw,lCW)
local qgl=lsa.slot(sSU,46,lsa.row,lCW and"TextButton"or"Frame")
qgl.Name="Manual_"..vEW
MHJ(qgl,vEW,9,JWw and 155 or 265,16,lsa.cream)
if JWw then
local WJw=MHJ(qgl,"",166,107,15,lsa.mint,Enum.TextXAlignment.Right)
NR7(function()
local Odo=JWw()
local ml9=type(Odo)=="boolean"and(Odo and"On"or"Off")or tostring(Odo)
if WJw.Text~=ml9 then WJw.Text=ml9 end
if type(Odo)=="boolean"then lsa.theme.set(WJw,"TextColor3",Odo and lsa.mint or lsa.quiet)end
end)
end
if lCW then lsa.click(qgl,lCW)end
return qgl
end
local function LGG(x6Y)
local jzV=lsa.slot(sSU,58,nil)
local qqi=lsa.label(jzV,x6Y,7,0,268,58,14,lsa.quiet)
qqi.TextWrapped=true
aIT.fitLabel(qqi,12)
return qqi
end
local function yBf(xPd,FU2,qmD)
local qgX=lsa.slot(sSU,46,lsa.row)
MHJ(qgX,xPd,8,113,15,lsa.cream)
local F9M=MHJ(qgX,"",168,70,15,lsa.mint,Enum.TextXAlignment.Center)
NR7(function()
local ONs=tostring(FU2())
if F9M.Text~=ONs then F9M.Text=ONs end
end)
for UgE,XZp in ipairs({-1,1})do
local Xxc=lsa.rect(qgX,XZp<0 and 123 or 239,1,44,44,lsa.ink,9,0,"TextButton")
Xxc.Name=xPd..(XZp<0 and"Less"or"More")
MHJ(Xxc,XZp<0 and"−"or"+",0,44,21,lsa.cream,Enum.TextXAlignment.Center)
lsa.click(Xxc,function()qmD(XZp);aT7.paint()end)
end
end
local function bhi(c7n,SvT,bCR,gCQ)
local C7a=aT7.limits[c7n]
yBf(SvT,function()
local Bui=iuR.view[c7n]
return gCQ and gCQ[Bui]or tostring(Bui)..(bCR or"")
end,function(A8L)
local g7Q=iuR.view[c7n]+C7a[3]*A8L
if c7n=="side"and g7Q==0 then g7Q=A8L end
iuR.view[c7n]=math.clamp(g7Q,C7a[1],C7a[2])
aT7.changed(true)
end)
end
local function CoD(m9t)
Qyx(aT7.actions[m9t].name,function()return aT7.on(m9t)end,function()aT7.press(m9t)end)
end
local function jVH(Qfg,PeB)
Qyx(Qfg,function()return aT7.confirm==Qfg and"Confirm?"or"›"end,function()
if aT7.confirm==Qfg then
aT7.confirm=nil
PeB()
else aT7.confirm=Qfg end
aT7.paint()
end)
end
local t73={}
function t73.Camera()
CoD("fov")
bhi("angle","Field of view","°")
CoD("rear")
CoD("shoulder")
bhi("side","Offset"," st")
CoD("steady")
bhi("smooth","Smoothing"," / 5")
CoD("zoom")
bhi("zoomAngle","Zoom FOV","°")
LGG("Negative offsets move left. Rear view overrides shoulder view. Zoom stays below the current FOV.")
end
function t73.Visuals()
CoD("aim")
bhi("shape","Shape","",{"Plus","Dot","Ring"})
bhi("size","Size"," px")
bhi("tint","Color","",{"Mint","White","Gold","Pink","Blue"})
CoD("reduce")
LGG("Reduces bloom, sun rays, depth of field and scene blur. Menu blur stays available.")
CoD("light")
bhi("brightness","Brightness","%")
bhi("contrast","Contrast","%")
bhi("saturation","Saturation","%")
CoD("fade")
bhi("opacity","Fade","%")
end
function t73.HUD()
Qyx("Edit HUD & buttons",nil,aT7.edit)
LGG("Drag a tile and use + or − to resize. Hide removes a shortcut button until restored in Shortcuts.")
for Fe2,oiM in ipairs({"energy","ability","timer","chase","pins"})do CoD(oiM)end
Qyx("Mark current position",nil,aT7.drop)
Qyx("Remove last marker",nil,aT7.removePin)
Qyx("Clear markers",nil,aT7.clearPins)
LGG("Cooldown shows the first slot’s value as reported. Zero alone does not guarantee availability.")
LGG("Move or resize the nearest pin widget in Edit HUD. Your markers clear on the next floor.")
end
function t73.Shortcuts()
local function PtK()return aT7.order[B4l]end
local function UGR()return iuR.links[PtK()]end
yBf("Shortcut",function()return B4l.." / "..#aT7.order end,function(ryB)
B4l=(B4l-1+ryB)%#aT7.order+1
aT7.capture=nil
end)
Qyx("Selected action",function()return aT7.actions[PtK()].name end)
Qyx("Assign key",function()return aT7.capture and"Press key"or aT7.keyName(UGR())or"None"end,function()
aT7.capture=not aT7.capture and PtK()or nil
aT7.paint()
end)
Qyx("Clear key",nil,function()
aT7.cancel()
aT7.assignKey(PtK(),nil)
aT7.paint()
end)
Qyx("Input mode",function()
if aT7.actions[PtK()].group=="Action"then return"Press"end
return UGR().hold and"Hold"or"Toggle"
end,function()
aT7.cancel()
if aT7.actions[PtK()].group~="Action"then UGR().hold=not UGR().hold;aT7.dirty();aT7.paint()end
end)
Qyx("Wheel only",function()return iuR.wheelOnly end,function()
aT7.cancel()
iuR.wheelOnly=not iuR.wheelOnly
aT7.changed(true)
end)
LGG("Wheel only hides individual buttons. Turn it off to restore their saved positions.")
Qyx("On-screen button",function()return UGR().touch end,function()
aT7.cancel()
UGR().touch=not UGR().touch
aT7.changed(true)
end)
Qyx("Edit HUD & buttons",nil,aT7.edit)
LGG("Hold temporarily reverses a switch. Tap a name below to select its shortcut.")
for JbY,nM5 in ipairs(aT7.order)do
Qyx(aT7.actions[nM5].name,function()return aT7.keyName(iuR.links[nM5])or"›"end,function()
aT7.capture=nil
B4l=JbY
sSU.body.CanvasPosition=Vector2.zero
aT7.paint()
end)
end
end
function t73.Wheel()
Qyx("Open quick wheel",nil,aT7.toggleWheel)
LGG("Six slots run clockwise from the top. Tap to toggle. Repeats allowed. Bind the wheel in Shortcuts.")
for PmF=1,6 do
local nTa=tostring(PmF)
yBf("Slot "..nTa,function()return aT7.actions[iuR.wheel[nTa]].short end,function(efV)
local VEu=table.find(aT7.order,iuR.wheel[nTa])
iuR.wheel[nTa]=aT7.order[(VEu-1+efV)%(#aT7.order-1)+1]
aT7.dirty()
end)
end
end
function t73.Presets()
LGG("Saves camera, visual and HUD switches. Rear view and zoom are temporary. Layout and keys stay put.")
yBf("Save slot",function()return tRk end,function(Zrc)
aT7.confirm=nil
tRk=(tRk-1+Zrc)%4+1
end)
jVH("Save view",function()
iuR.presets[tostring(tRk)]=aT7.snapshot(iuR.view)
iuR.slot=tRk
aT7.dirty()
Ym1("Manual","Saved preset "..tRk)
end)
for JGV=1,4 do
Qyx("Load preset "..JGV,function()return iuR.presets[tostring(JGV)]and(iuR.slot==JGV and"Last used"or"Load")or"Empty"end,function()aT7.load(JGV)end)
end
Qyx("Next saved preset",nil,function()aT7.press("next")end)
end
function t73.Statistics()
local AoP=lsa.slot(sSU,48,nil)
for gut,qJP in ipairs({"Session","Lifetime"})do
local zv3=lsa.rect(AoP,(gut-1)*143,1,139,46,lsa.row,9,0,"TextButton")
local wQs=MHJ(zv3,qJP,0,139,16,lsa.cream,Enum.TextXAlignment.Center)
NR7(function()
lsa.theme.set(zv3,"BackgroundColor3",M8g==qJP and lsa.mint or lsa.row)
lsa.theme.set(wQs,"TextColor3",M8g==qJP and lsa.ink or lsa.cream)
end)
lsa.click(zv3,function()M8g=qJP;aT7.confirm=nil;aT7.paint()end)
end
Qyx("Storage",function()return aT7.statStorage end)
local Vee=LGG("")
NR7(function()
local kok="Both tabs persist across launches. Tap Reset twice to clear only this tab."
for hDM,pOq in pairs(aT7.unknown[M8g])do
if pOq then kok="Incomplete history. + shows values since recovery. Reset clears only this tab.";break end
end
kok=aT7.storageNotice()or kok
if Vee.Text~=kok then Vee.Text=kok end
end)
for RiG,jTY in ipairs(aT7.metrics)do
local IwT=jTY[1]
Qyx(jTY[2],function()
local p3F=aT7.stats[M8g][IwT]
local eTe=not aT7.statAvailable(IwT)
local mTV=aT7.unknown[M8g][IwT]
if p3F==0 and(mTV or eTe or IwT=="fast")then return"N/A"end
return(mTV and"+"or"")..(jTY[3]and aT7.duration(p3F)or tostring(p3F))..(eTe and" *"or"")
end)
end
LGG("* Live data unavailable. + Tracked since recovery. Clears count on the next floor.")
Qyx("Reset records",function()
if aT7.confirm==M8g then return"Clear "..M8g.."?"end
if aT7.resetPending[M8g]then return aT7.statStorage=="Memory only"and"Memory only"or"Not saved"end
return M8g
end,function()
if aT7.confirm==M8g then
aT7.confirm=nil
aT7.resetStats(M8g)
else aT7.confirm=M8g end
aT7.paint()
end)
end
local function Hza(CDS)
aT7.confirm,aT7.capture=nil,nil
aT7.category=CDS
for mTL,Y2O in pairs(IKd)do
lsa.theme.set(Y2O[1],"BackgroundColor3",CDS==mTL and lsa.mint or lsa.row)
lsa.theme.set(Y2O[2],"TextColor3",CDS==mTL and lsa.ink or lsa.cream)
end
aIT.releaseFeedback(sSU.body)
sSU.body:ClearAllChildren()
table.clear(wpq)
sSU.y=0
sSU.body.CanvasPosition=Vector2.zero
t73[CDS]()
aT7.paint()
end
for tgf,qHr in ipairs({"Camera","Visuals","HUD","Shortcuts","Wheel","Presets","Statistics"})do
local dn6=lsa.slot(dRG,46,lsa.row,"TextButton")
dn6.Name="Manual"..qHr
local nKS=MHJ(dn6,qHr=="HUD"and"HUD & waypoints"or qHr,12,252,17,lsa.cream)
IKd[qHr]={dn6,nKS}
lsa.click(dn6,function()Hza(qHr)end)
end
Hza("Camera")
end

function z4p.smallView(eLU)
return eLU.X<720 or eLU.Y<456
end
function z4p.manualWarning(XUC)
local rsH=XUC.ui
local AL8,R5i=rsH.surface,rsH.desk
local function IJu()return z4p.smallView(AL8.AbsoluteSize)end
local function guR()return IJu()and not XUC.p.skip end
function XUC.initialMode()
if guR()then
R5i.resumeAdvanced=R5i.startSimple==false
return true
end
return R5i.startSimple~=false
end
local Vh5=false
function XUC.notice()
local Oh4=AL8.AbsoluteSize
if not Vh5 and Oh4.X>0 and Oh4.Y>0 and guR()then
Vh5=true
Ym1("Small screen detected","The full Advanced menu may not fit on your screen.")
end
end
function XUC.resetWarnings()
XUC.p.skip=false
XUC.dirty()
Ym1("Interface","Small-screen warnings are on.")
end
local function NjN()
if not XUC.warning then return end
local Djx=AL8.AbsoluteSize
XUC.warning.scale.Scale=math.max(0.01,math.min(1,(Djx.X-12)/316,(Djx.Y-12)/268))
end
W1w(AL8:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
NjN()
if AL8.Visible then XUC.notice()end
end))
function XUC.dismiss()
local CHx=XUC.warning
if not CHx then return end
XUC.warning=nil
if iQW then
AL8.Interactable=true
R5i.refocus(CHx.layer,CHx.focus)
end
CHx.layer:Destroy()
end
function XUC.requestAdvanced()
if XUC.warning or not AL8.Interactable then return end
if not guR()then rsH.openAdvanced();return end
XUC.cancel()
R5i.endGesture()
R5i.cancelDialogs()
local qCd=rsH.rect(rsH.gui,0,0,0,0,rsH.ink,0)
qCd.Name="SmallScreenWarning"
qCd.Active=true
qCd.Size=UDim2.fromScale(1,1)
qCd.ZIndex=30
qCd.BackgroundTransparency=0.22
local kaC=rsH.rect(qCd,0,0,316,268,rsH.shell,16,2)
kaC.AnchorPoint=Vector2.new(0.5,0.5)
kaC.Position=UDim2.fromScale(0.5,0.5)
local zc5=Enum.TextXAlignment.Center
local tLj={layer=qCd,scale=rsH.new("UIScale",kaC,{Scale=1})}
XUC.warning=tLj
local function bMn(JpA,iWX,Jaq,eoZ,kpG,SyP,RP4,Lo8)
local xFy=rsH.label(JpA,iWX,Jaq,eoZ,kpG,SyP,RP4,Lo8,nil,zc5)
R5i.fitLabel(xFy,12)
return xFy
end
bMn(kaC,"Open Advanced mode?",12,10,292,30,21,rsH.cream)
local C3I=bMn(kaC,"Some controls may be hard to see or reach on this screen.",20,42,276,47,16,rsH.quiet)
C3I.TextWrapped=true
for Ha0,s3D in ipairs({"Open","Open, do not show again.","Don't open"})do
local Aat=rsH.rect(kaC,16,96+(Ha0-1)*54,284,46,Ha0==1 and rsH.mint or rsH.row,10,0,"TextButton")
bMn(Aat,s3D,6,0,272,46,16,Ha0==1 and rsH.ink or rsH.cream)
if Ha0==3 then tLj.focus=R5i.refocus(AL8,Aat)or rsH.fallback end
Aat.Activated:Connect(function()
if XUC.warning~=tLj or not iQW then return end
XUC.dismiss()
if Ha0==2 then XUC.p.skip=true;XUC.dirty()end
if Ha0~=3 then rsH.openAdvanced()end
end)
end
AL8.Interactable=false
NjN()
end
end

kp2="menu"
local MJG
;(function()
local hc9=game:GetService("UserInputService")
local hvG=game:GetService("HttpService")
local m6O=Color3.fromHex
local Alq,PsU,eKZ,FoQ=m6O("081E1A"),m6O("10332D"),m6O("19423B"),m6O("245249")
local TGg,AkL,GuE=m6O("FFF9E9"),m6O("C4DFD6"),m6O("92E6B8")
local Kqd,KgR,zhk,UXn,tQD=m6O("FF9189"),m6O("FFD477"),m6O("9DDFF4"),m6O("BCD1FF"),m6O("FFA6B8")
local y8c,LEe,vuO=Enum.Font.FredokaOne,Enum.Font.BuilderSansBold,Enum.Font.Code


local QqD={
fit=c9A(),text=c9A(),corners=c9A(),borders=c9A(),symbols=c9A(),virtual=c9A(),panels=c9A(),
index={},known={},sections={},controls={},favorites={},revert={},
}


function QqD.refocus(rrS,XMN)
local bK9=QqD.selectionService
local cky=bK9 and bK9.SelectedObject
if not cky or not(cky==rrS or cky:IsDescendantOf(rrS))then return end
bK9.SelectedObject=XMN
return cky
end


function QqD.listFolder(LRM)
local ChR,h1R=pcall(listfiles,LRM)
if not ChR then return false end
if type(h1R)~="table"or getmetatable(h1R)~=nil then return false,nil,true end
local cx0,lec,xJS=0,0,false
for fMs,pe3 in next,h1R do
if type(fMs)~="number"or fMs<1 or fMs%1~=0 then return false,nil,true end
if type(pe3)~="string"or pe3:find("%z")or not pe3:match("[^/\\]+$")then xJS=true end
cx0+=1
lec=math.max(lec,fMs)
end
if cx0~=lec then return false,nil,true end

return true,h1R,xJS
end


function QqD.settingsFile(uPZ,gmM)
local EXv=uPZ..".bak"
local function EqA()
return not z4p.stop or QJt.DandyHubStop==z4p.stop
end
local function UO0(vpw)
if type(vpw)~="string"or#vpw>32768 then return nil end
local obm,n7e=pcall(hvG.JSONDecode,hvG,vpw)
if not obm or type(n7e)~="table"then return nil end
if(n7e.Version~=nil and n7e.Version~=1)or(n7e.version~=nil and n7e.version~=1)then
return nil,true
end
local Qed,MyU=gmM(n7e)
if Qed then return n7e,nil,MyU end
return nil
end
local function Lsw(LKE)
if type(isfile)=="function"then
local DuY,xoB=pcall(isfile,LKE)
if DuY and type(xoB)=="boolean"then return not xoB end
end
if type(listfiles)=="function"then
for S7N,vZ7 in ipairs({".",""})do
local Mku,adJ,mB5=QqD.listFolder(vZ7)
if mB5 then return false end
if Mku then
for mKz,zKT in ipairs(adJ)do
local zos=type(zKT)=="string"and zKT:match("([^/\\]+)$")
if zos and zos:lower()==LKE:lower()then return false end
end
return true
end
end
end
return false
end
local function h7n(RZ0)
if type(readfile)~="function"then return nil,nil,true end
local O5L,wYm=pcall(readfile,RZ0)
if not O5L or type(wYm)~="string"then return nil,nil,not Lsw(RZ0)end
if#wYm>32768 then return nil,nil,true end
local AVt,eUZ,klh=UO0(wYm)
return AVt,wYm,eUZ,klh
end
local i1X,Qgr,Sbr,fJq=h7n(uPZ)
local gLM,pYs,XC1,Hjc
if not i1X or fJq then
local SR8,tzI
SR8,gLM,pYs,tzI=h7n(EXv)


if not i1X or(SR8 and not tzI)then i1X=SR8;XC1=SR8~=nil;fJq=tzI end
if Sbr or pYs then Hjc="protected"
elseif fJq or(not i1X and(Qgr or gLM))then Hjc="damaged"end
end
local function PG4(niX,Oyh)
if not EqA()or not pcall(writefile,niX,Oyh)then return false end
local mk4,plM=pcall(readfile,niX)
return mk4 and plM==Oyh and EqA()
end
local function bFW(sb2)
if not EqA()or type(writefile)~="function"or type(readfile)~="function"then return false end
local mu6=hvG:JSONEncode(sb2)
if not UO0(mu6)then return false end
local h0S,Xkv,P8z,nQS=h7n(uPZ)
if nQS then


local Yv4,vF9,UkJ=h7n(EXv)
if UkJ or pYs or(vF9~=gLM and vF9~=Xkv)then return false end
if vF9 and vF9~=Xkv then h0S=nil end
end
if P8z or Xkv~=Qgr then return false end
if Xkv==mu6 then return true end
if not h0S then


local Rs9,Vq0,btB=h7n(EXv)
if pYs or btB or Vq0~=gLM then return false end
local aeP,WxA,jUC=h7n(uPZ)
if WxA~=Xkv or jUC then return false end
end
if h0S then
local mzi,N8F,H5N=h7n(EXv)
if H5N or(N8F~=Xkv and not PG4(EXv,Xkv))then return false end

local v2l,U5V,NFW=h7n(uPZ)
if NFW or U5V~=Xkv then return false end
end
if PG4(uPZ,mu6)then Qgr=mu6;return true end
if not EqA()then return false end


local UhI,IPh,s7F=h7n(uPZ)
if UhI and IPh==mu6 then Qgr=mu6;return true end
if not UhI and not s7F then
if not h0S or not PG4(uPZ,Xkv)then Qgr=IPh end
end
return false
end


local uxq,Gq1=false,nil
return i1X,function(hdd)
Gq1=hdd
if uxq then return true,"queued"end
uxq=true
z4p.writers=(z4p.writers or 0)+1
local Fgr,fPi
repeat
local wad=Gq1
Gq1=nil
Fgr,fPi=pcall(bFW,wad)
until not Gq1
uxq=false
QqD.writerDone()
return Fgr and fPi
end,XC1,Hjc
end



function QqD.writerDone()
z4p.writers-=1
if z4p.draining and z4p.writers==0 then
if QJt.DandyHubStop==z4p.stop then QJt.DandyHubStop=nil end
if z4p.owner then z4p.owner:Destroy()end
end
end
do
local Zfk="VeesController_Desk.json"
local rXr={
Scale=100,X=0,Y=0,Density="Standard",Sidebar="Labels",Typeface="Builder",
Text=100,Motion="Full",Speed=100,Rounding="Soft",Outline="Fine",Shadow=25,
Transparency=0,Alerts="All",Position="Bottom right",Duration=4,Width=320,
Stack=3,Blur=0,Chime=0,Hints=true,Trivia=true,Route=true,Contrast=true,
}
local zFM={
Scale={75,160},X={-1000,1000},Y={-1000,1000},Speed={50,175},Text={90,120},
Transparency={0,35},Shadow={0,70},Duration={2,12},Width={260,420},Stack={1,4},Blur={0,16},Chime={0,100},
}
local M3g={
Density={"Compact","Standard","Comfortable"},Sidebar={"Labels","Icons"},
Typeface={"Builder","Gotham","Source Sans"},Motion={"Full","Reduced","Off"},
Rounding={"Square","Soft","Round"},Outline={"None","Fine","Bold"},
Alerts={"All","Threats","Quiet"},Position={"Bottom right","Bottom left","Top right","Top left"},
}
QqD.defaults,QqD.options,QqD.limits=rXr,M3g,zFM
QqD.steps={}
QqD.hintNames=c9A()
local function Lbn(JxS,eb7,QTf)
local pIi=table.clone(eb7 and QqD.values or rXr)
local jt1=false
if type(JxS)~="table"then return pIi,{}end
for uBc,Vxh in pairs(rXr)do
local W9C=JxS[uBc]
if W9C==nil then continue end
if type(W9C)~=type(Vxh)then jt1=true;continue end
local XHZ=zFM[uBc]
if XHZ then
if W9C==W9C and math.abs(W9C)<math.huge then
pIi[uBc]=math.clamp(math.round(W9C),XHZ[1],XHZ[2])
if pIi[uBc]~=W9C then jt1=true end
else jt1=true end
elseif not M3g[uBc]or table.find(M3g[uBc],W9C)then pIi[uBc]=W9C
else jt1=true end
end
local x2M={}
local QUv=JxS.Favorites
if type(QUv)=="table"then
local iCp,opw=true,0
for qIR,RTG in pairs(QUv)do
opw+=1
if opw>96 or type(qIR)~="number"or qIR<1 or qIR>96 or qIR%1~=0 then iCp=false;break end
if type(RTG)=="string"and#RTG<=48 and RTG:match("^[%w_]+$")and(QTf or#QqD.index==0 or QqD.known[RTG])then x2M[RTG]=true
else iCp=false end
end
for qsN=1,opw do if QUv[qsN]==nil then iCp=false;break end end
if not iCp then
jt1=true
if eb7 then x2M=table.clone(QqD.favorites)end
end
else
if eb7 then x2M=table.clone(QqD.favorites)end
if QUv~=nil then jt1=true end
end
return pIi,x2M,jt1
end
QqD.validatePreferences=Lbn
function QqD.validSettings(A44)
return type(A44)=="table"and A44.Version==1 and(A44.version==nil or A44.version==1)
and type(A44.Scale)=="number"and math.abs(A44.Scale)<math.huge
end
local wpk,Hr6=QqD.settingsFile(Zfk,function(r4t)
if not QqD.validSettings(r4t)then return false end


local vZj,ZQi,AG8=Lbn(r4t,false,true)
return true,AG8
end)
QqD.values,QqD.favorites=Lbn(wpk,false,true)
function z4p.snapshotPreferences()
local fyn=table.clone(QqD.values)
fyn.Version,fyn.Favorites=1,{}
for EfN in pairs(QqD.favorites)do
if QqD.known[EfN]or#QqD.index==0 then table.insert(fyn.Favorites,EfN)end
end
table.sort(fyn.Favorites)
return fyn
end
local Zth,PTf,RFq=false,nil,false
local function wMX()
if not Zth then return end
Zth=false
local SzU=Hr6(z4p.snapshotPreferences())
if SzU then RFq=false end
if not SzU and iQW and not RFq then
RFq=true
Ym1("Interface","Changes apply to this session. Local saving is unavailable.")
end
end
function QqD.save()
Zth=true
QqD.queueSave()
end
function QqD.queueSave()
if PTf then return end
PTf=task.delay(0.35,function()
PTf=nil
if iQW then z4p.flushDesk()end
end)
end
function z4p.flushDesk()
if QqD.flushControls then QqD.flushControls()end
if QqD.manual then QqD.manual.flushPrefs()end
wMX()
if QqD.savePalette then QqD.savePalette()end
end
function z4p.stopDesk(AIn)
if QqD.clearBlur then QqD.clearBlur()end
if PTf then pcall(task.cancel,PTf);PTf=nil end
if not AIn then z4p.flushDesk()end
if QqD.stopAlerts then QqD.stopAlerts()end
if QqD.stopMotion then QqD.stopMotion()end
end
function z4p.restorePreferences(Ef7,OIF)
if not QqD.validSettings(Ef7)then return false end
local qfE
QqD.values,QqD.favorites,qfE=Lbn(Ef7,OIF)
QqD.apply()
QqD.save()
return true,qfE
end
function z4p.resetPreferences()
QqD.values,QqD.favorites=Lbn(nil)
QqD.apply()
QqD.save()
end
end

local Kee={caps=c9A(),bindings=c9A(),name="Studio",fixed=false}
do
Kee.roles={"Ink","Window","Cards","Rows","Text","Muted text","Accent","Coral","Gold","Blue","Lilac","Pink",
"Header","Subtitle","Farm panel","Halftone","Sparkles","Cue"}
Kee.order={"Studio","Original","Christmas","Halloween","Easter","Inverse","Midnight","Paper Scraps","Contrast","Signal","Custom"}
local pSz={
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
Kee.presets={}
for IDN,D9H in pairs(pSz)do
Kee.presets[IDN]=D9H:split(" ")
end
local HPo={}
for auh,JB8 in ipairs(Kee.presets.Christmas)do HPo[JB8]=auh end
local function Q8C(lOi)
return type(lOi)=="string"and lOi:match("^%x%x%x%x%x%x$")
end
function Kee.validSnapshot(oyc)
if type(oyc)~="table"or not Kee.presets[oyc.name]then return false end
if(oyc.Version~=nil and oyc.Version~=1)or(oyc.version~=nil and oyc.version~=1)then return false end
if oyc.edited~=nil and type(oyc.edited)~="boolean"then return false end
if oyc.custom==nil then return not oyc.edited end
if oyc.base~=nil and not Kee.presets[oyc.base]then return false end
if type(oyc.custom)~="table"or#oyc.custom~=#Kee.roles then return false end
for is5 in pairs(oyc.custom)do
if type(is5)~="number"or is5<1 or is5>#Kee.roles or is5%1~=0 then return false end
end
for YmJ=1,#Kee.roles do if not Q8C(oyc.custom[YmJ])then return false end end
return true
end
local function dQH(ydq)
if not Kee.validSnapshot(ydq)then return false end
if ydq.custom~=nil then
local QdA={}
for y4i=1,#Kee.roles do QdA[y4i]=ydq.custom[y4i]:upper()end
Kee.custom=QdA
Kee.base=Kee.presets[ydq.base]and ydq.base or ydq.name
else

Kee.custom,Kee.base=nil,nil
end
Kee.name,Kee.edited=ydq.name,ydq.custom~=nil and ydq.edited~=false
return true
end
function Kee.snapshot()
return{name=Kee.name,base=Kee.base,edited=Kee.edited==true,custom=Kee.custom and table.clone(Kee.custom)or nil}
end
local Dkt="VeesController_Theme.json"
local jrY,YUY=QqD.settingsFile(Dkt,Kee.validSnapshot)
dQH(jrY)
function Kee.save()
local x3b=YUY(Kee.snapshot())
if x3b then Kee.warned=false end
if not x3b and iQW and not Kee.warned then
Kee.warned=true
Ym1("Themes","Theme applied for this session only.")
end
return x3b
end
function Kee.colors()
return Kee.edited and Kee.custom or Kee.presets[Kee.name]
end
function Kee.rebuild()
local Ydg={}
for FN2,lp1 in ipairs(Kee.colors())do Ydg[FN2]=m6O(lp1)end
Kee.values=Ydg
end
Kee.rebuild()


local I3g,fEi=m6O("FFFFFF"),m6O("000000")
local Dsc={}
local function TfF(R8F)
if Dsc[R8F]then return Dsc[R8F]end
local function aWb(rFe)
return rFe<=0.04045 and rFe/12.92 or((rFe+0.055)/1.055)^2.4
end
local qya=0.2126*aWb(R8F.R)+0.7152*aWb(R8F.G)+0.0722*aWb(R8F.B)+0.05
Dsc[R8F]=qya
return qya
end
local function L2t(Pw5,W6B,vRS)
local JKy,Bmu=TfF(Pw5),TfF(W6B)
if math.max(JKy,Bmu)>=math.min(JKy,Bmu)*vRS then return Pw5 end
return Bmu>0.229 and fEi or I3g
end
local function hLg(qjb)
local sBV=qjb
while sBV and sBV~=MJG do
if QqD.virtual[sBV]or(sBV.BackgroundTransparency and sBV.BackgroundTransparency<0.9)then
local tDt=Kee.bindings[sBV]
local DNh=tDt and tDt.BackgroundColor3
return DNh and Kee.values[DNh]or sBV.BackgroundColor3,DNh
end
sBV=sBV.Parent
end
return nil
end
function Kee.protect(UY3,rxu,A9x)
if not QqD.values.Contrast then return A9x end
local LGW=rxu=="TextColor3"or rxu=="PlaceholderColor3"
local nyC=QqD.symbols[UY3]
if not LGW and rxu~="ScrollBarImageColor3"and not nyC then return A9x end
local NFm=hLg(nyC or UY3)
if not NFm then return A9x end
if nyC and QqD.symbols[nyC]then
local qXG=hLg(QqD.symbols[nyC])
if qXG then NFm=L2t(NFm,qXG,3)end
end
return L2t(A9x,NFm,LGW and 4.5 or 3)
end


local R9s,GJM=nil,c9A()
local function nxK(Bap,AnO,RzW)
for Jr3,gzt in pairs(AnO)do if gzt==RzW then return true end end
if not QqD.values.Contrast then return false end
local mVK=QqD.symbols[Bap]
if not mVK and not AnO.TextColor3 and not AnO.PlaceholderColor3 and not AnO.ScrollBarImageColor3 then return false end
local OYz,tj0=hLg(mVK or Bap)
if tj0==RzW then return true end
if mVK and QqD.symbols[mVK]then
local LgD,jJ7=hLg(QqD.symbols[mVK])
return jJ7==RzW
end
return false
end
local function WHX(jWQ)
if not jWQ then R9s=nil;table.clear(GJM);return Kee.bindings end
if R9s~=jWQ then
table.clear(GJM)
for HOV,u0H in pairs(Kee.bindings)do
if HOV.Parent and nxK(HOV,u0H,jWQ)then GJM[HOV]=u0H end
end
R9s=jWQ
end
return GJM
end
function Kee.bind(rHu,YMy,nQm)
if Kee.fixed then return nQm end
local mdC=HPo[nQm:ToHex():upper()]
local tzM=Kee.bindings[rHu]
if mdC and not tzM then tzM={};Kee.bindings[rHu]=tzM end
if tzM and tzM[YMy]~=mdC then tzM[YMy]=mdC;R9s=nil end
return Kee.values[mdC]or nQm
end
function Kee.set(z3k,mKX,CTJ)
z3k[mKX]=Kee.protect(z3k,mKX,Kee.bind(z3k,mKX,CTJ))
end
function Kee.refresh(fLl,gNP)
for Lrf,VcK in pairs(gNP)do
local ar3=Kee.protect(fLl,Lrf,Kee.values[VcK])
if fLl[Lrf]~=ar3 then fLl[Lrf]=ar3 end
end
end
function Kee.apply(JAn)
table.clear(Dsc)
if JAn then Kee.values[JAn]=m6O(Kee.custom[JAn])else Kee.rebuild()end
for gf5,Oye in pairs(WHX(JAn))do
if not gf5.Parent or Kee.bindings[gf5]~=Oye then continue end
if Kee.headerParts and Kee.headerParts[gf5]then
gf5.BackgroundColor3=Kee.values[13]
else
Kee.refresh(gf5,Oye)
end
end
if not JAn and Kee.decorate then Kee.decorate()end
if not JAn then for n7D in pairs(Kee.caps)do n7D.Visible=Kee.name=="Christmas"end end
if Kee.redraw then Kee.redraw(JAn)end
end
function Kee.choose(q91)
if q91=="Custom"then
if not Kee.custom then Kee.custom=table.clone(Kee.presets[Kee.name]);Kee.base=Kee.name end
Kee.name=Kee.base
Kee.edited=true
elseif Kee.presets[q91]then
Kee.name,Kee.edited=q91,false
else return end
Kee.apply()
end
function Kee.edit(gKx,NAJ)
if not Q8C(NAJ)or not Kee.roles[gKx]then return false end
if not Kee.edited then Kee.custom=table.clone(Kee.presets[Kee.name]);Kee.base=Kee.name end
Kee.edited=true
Kee.custom[gKx]=NAJ:upper()
Kee.apply(gKx)
return true
end
function Kee.load(F4f,bg2)
if dQH(F4f.vee_theme)then Kee.apply()
elseif Q8C(F4f.vee_accent)then Kee.edit(7,F4f.vee_accent)
else return false end
if bg2 then return true end
return Kee.save()
end
end

function QqD.type(fwb,iR7)
local vV6=QqD.values
fwb.Font=({Gotham=Enum.Font.GothamMedium,["Source Sans"]=Enum.Font.SourceSansSemibold})[vV6.Typeface]or LEe
fwb.TextSize=math.round(iR7*vV6.Text/100)
local Rx6=QqD.fit[fwb]
if Rx6 then Rx6.MaxTextSize=math.max(Rx6.MinTextSize,fwb.TextSize)end
end
function QqD.fitLabel(pIg,QZB)
if QqD.fit[pIg]then return end
pIg.TextScaled=true
local eTX=Instance.new("UITextSizeConstraint")
eTX.MinTextSize,eTX.MaxTextSize,eTX.Parent=QZB or 11,pIg.TextSize,pIg
QqD.fit[pIg]=eTX
end
function QqD.stylePart(mVH,pFl,nCR)
local zL3=QqD.values
if nCR=="UICorner"then
mVH.CornerRadius=UDim.new(0,zL3.Rounding=="Square"and 2 or(zL3.Rounding=="Round"and pFl or math.min(9,pFl)))
else
mVH.Thickness=zL3.Outline=="Bold"and pFl or 1
mVH.Enabled=zL3.Outline~="None"
end
end
function QqD.observe(joz,cBz,CEG)
if Kee.fixed then return end
if cBz=="TextLabel"and CEG.Font==LEe then
QqD.text[joz]=CEG.TextSize
if CEG.Size.X and CEG.Size.X.Offset>0 and(CEG.Text=="Paper Scraps"
or CEG.Text=="Advanced"or CEG.Text=="Simple"or CEG.Text=="Name"
or CEG.Text=="Ribbon Spool"or CEG.Text=="Shop after teammate buys"
or CEG.Text=="Speedy Shoes"or CEG.Text=="Tape supplies"or CEG.Text=="Machine avoid range"
or CEG.Text:find("Pickup ·",1,true)or CEG.Text:find("Community",1,true)
or CEG.Text:find("both +",1,true))then
QqD.fitLabel(joz)
end
QqD.type(joz,CEG.TextSize)
elseif cBz=="UICorner"and CEG.CornerRadius.Offset>=6 and joz.Parent.Size.X.Offset>=32 and joz.Parent.Size.Y.Offset>=28 then
QqD.corners[joz]=CEG.CornerRadius.Offset
QqD.stylePart(joz,CEG.CornerRadius.Offset,cBz)
elseif cBz=="UIStroke"and joz.Parent.Size.X.Offset>=32 and joz.Parent.Size.Y.Offset>=28 then
QqD.borders[joz]=CEG.Thickness
QqD.stylePart(joz,CEG.Thickness,cBz)
end
end
local function U6E(lff,VBs,BGY)
local AWj=Instance.new(lff)
for A3O,fZJ in pairs(BGY)do
if typeof(fZJ)=="Color3"then fZJ=Kee.bind(AWj,A3O,fZJ)end
AWj[A3O]=fZJ
end
AWj.Parent=VBs
QqD.observe(AWj,lff,BGY)
if not Kee.fixed and BGY.TextColor3 then
AWj.TextColor3=Kee.protect(AWj,"TextColor3",AWj.TextColor3)
end
if not Kee.fixed and BGY.ScrollBarImageColor3 then
AWj.ScrollBarImageColor3=Kee.protect(AWj,"ScrollBarImageColor3",AWj.ScrollBarImageColor3)
end
return AWj
end
local function Rgv(Eku,JAY,po0,JCX)
if JAY>0 then U6E("UICorner",Eku,{CornerRadius=UDim.new(0,JAY)})end
if po0 and po0>0 then
U6E("UIStroke",Eku,{Color=JCX or Alq,Thickness=po0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
return Eku
end
local function h8S(OHI,WmY,MQK,gQr,wIz,KHT,W4L,VSw,yZe)
local FXH={Position=UDim2.fromOffset(WmY,MQK),Size=UDim2.fromOffset(gQr,wIz),
BorderSizePixel=0,BackgroundTransparency=KHT and 0 or 1,BackgroundColor3=KHT or Alq}
if yZe=="TextButton"then FXH.Text="";FXH.AutoButtonColor=false end
return Rgv(U6E(yZe or"Frame",OHI,FXH),W4L or 0,VSw)
end
local function X2U(CsM,lH2,YSO,YKC,LVE,RNj,xmr,DsY,GBo,CHr)
return U6E("TextLabel",CsM,{Position=UDim2.fromOffset(YSO,YKC),Size=UDim2.fromOffset(LVE,RNj),
BackgroundTransparency=1,Text=lH2,Font=GBo or LEe,TextSize=xmr,
TextColor3=DsY or TGg,TextXAlignment=CHr or Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BorderSizePixel=0})
end


local function TTo(r8X,FV3,wyt,U8m,Zvs,ebA,Q6E)
local ZnK=h8S(r8X,wyt,U8m,Zvs,Zvs)
if Q6E then

QqD.virtual[ZnK]=true
Kee.set(ZnK,"BackgroundColor3",Q6E)
end
local a5t,W19=Zvs/24,ebA or TGg
local Jqx=math.max(1.5,2.2*a5t)
local function Hyn(d8g,Pmw)
if Kee.fixed or not d8g then return end
QqD.symbols[d8g]=Q6E and ZnK or r8X
d8g[Pmw]=Kee.protect(d8g,Pmw,d8g[Pmw])
end
local function TB3(...)
local fOQ,U3t=...
for yHR=3,select("#",...),2 do
local AqA,tvH=select(yHR,...)
local UlH,hMU=(AqA-fOQ)*a5t,(tvH-U3t)*a5t
local mQV=math.sqrt(UlH*UlH+hMU*hMU)+Jqx*0.85
local dVf=h8S(ZnK,((fOQ+AqA)*a5t-mQV)/2,((U3t+tvH)*a5t-Jqx)/2,mQV,Jqx,W19,Jqx/2)
Hyn(dVf,"BackgroundColor3")
dVf.Rotation=math.deg(math.atan2(hMU,UlH))
fOQ,U3t=AqA,tvH
end
end
local function iL9(zSI,weX,YoJ,jl9,X44,Rvk)
local wjG=h8S(ZnK,zSI*a5t,weX*a5t,YoJ*a5t,jl9*a5t,Rvk and W19 or nil)
Rgv(wjG,X44*a5t,not Rvk and Jqx or nil,W19)
if Rvk then Hyn(wjG,"BackgroundColor3")
elseif wjG.FindFirstChildOfClass then Hyn(wjG:FindFirstChildOfClass("UIStroke"),"Color")end
end
local function WuQ(D1R,q4d,IlB)iL9(D1R-IlB,q4d-IlB,2*IlB,2*IlB,IlB,true)end
local function Es0(A3R,vkd,CGi)
TB3(A3R-CGi,vkd,A3R+CGi,vkd)
TB3(A3R,vkd-CGi,A3R,vkd+CGi)
end
local function H76(YM4)
if YM4=="tv"then
iL9(3,7,18,14,3)
TB3(8,3,12,7,16,3)
TB3(9,12,9,15)TB3(15,12,15,15)
elseif YM4=="offset-arrows"then
TB3(3,8,20,8)TB3(15,3,20,8,15,13)
TB3(21,16,4,16)TB3(9,11,4,16,9,21)
elseif YM4=="search"then
iL9(3,3,13,13,7)
TB3(14,14,21,21)
elseif YM4=="minus"then
TB3(4,12,20,12)
elseif YM4=="chevron-right"then
TB3(9,5,16,12,9,19)
elseif YM4=="sliders-horizontal"then
TB3(3,7,21,7)TB3(3,17,21,17)
WuQ(8,7,3)WuQ(16,17,3)
elseif YM4=="zap"then
TB3(14,2,4,14,11,14,10,22,20,10,13,10,14,2)
elseif YM4=="eye"then
TB3(2,12,6,7,12,5,18,7,22,12,18,17,12,19,6,17,2,12)
WuQ(12,12,3)
elseif YM4=="gem"then
TB3(6,3,18,3,22,9,12,21,2,9,6,3)
TB3(2,9,22,9)TB3(10,3,8,9,12,21,16,9,14,3)
elseif YM4=="ghost"then
TB3(4,20,4,10,6,5,10,3,14,3,18,5,20,10,20,20,16,17,12,21,8,17,4,20)
WuQ(9,10,1.5)WuQ(15,10,1.5)
elseif YM4=="paint-roller"then
iL9(3,3,15,7,2)
TB3(18,6.5,21,6.5,21,12,11,14,11,16)
iL9(9,16,4,6,1)
elseif YM4=="settings"then
iL9(5,5,14,14,7)WuQ(12,12,2.8)
for Gqb=0,7 do
local Y05=Gqb*math.pi/4
local hKt,Od8=math.cos(Y05),math.sin(Y05)
TB3(12+hKt*7,12+Od8*7,12+hKt*9.5,12+Od8*9.5)
end
elseif YM4=="snow"then
for S0n=0,5 do
local Roz=S0n*math.pi/3
local qV1,jO3=math.cos(Roz),math.sin(Roz)
TB3(12,12,12+10*qV1,12+10*jO3)
for KCY,jez in ipairs({-1,1})do
TB3(12+6*qV1,12+6*jO3,12+8*qV1+jez*2*jO3,12+8*jO3-jez*2*qV1)
end
end
elseif YM4=="heart"then
TB3(12,21,3,12,3,7,6,4,9,4,12,7,15,4,18,4,21,7,21,12,12,21)
elseif YM4=="egg"then
TB3(12,2,8,4,5,10,5,16,8,20,12,21,16,20,19,16,19,10,16,4,12,2)
TB3(5,12,9,10,12,13,15,10,19,12)
elseif YM4=="moon"then
TB3(18,19,12,21,6,18,3,12,5,6,11,3,10,9,13,14,21,15,18,19)
Es0(18,6,2.5)
elseif YM4=="sparkles"or YM4=="sparkle"then
TB3(10,4,12,10,18,12,12,14,10,20,8,14,2,12,8,10,10,4)
if YM4=="sparkles"then Es0(19,5,2)end
elseif YM4=="play"then
TB3(6,4,20,12,6,20,6,4)
elseif YM4=="square"then
iL9(5,5,14,14,2,true)
elseif YM4=="list-checks"then
for ivp,B5c in ipairs({7,17})do TB3(3,B5c,5,B5c+2,9,B5c-2)TB3(13,B5c,21,B5c)end
elseif YM4=="radio"then
WuQ(12,12,3)
TB3(6,5,3,9,3,15,6,19)TB3(18,5,21,9,21,15,18,19)
elseif YM4=="layers"then
TB3(3,8,12,3,21,8,12,13,3,8)TB3(3,15,12,20,21,15)
elseif YM4=="cpu"then
iL9(5,5,14,14,2)iL9(9,9,6,6,1,true)
for stI,ja1 in ipairs({9,15})do TB3(ja1,3,ja1,5)TB3(ja1,19,ja1,21)TB3(3,ja1,5,ja1)TB3(19,ja1,21,ja1)end
elseif YM4=="battery-charging"then
iL9(2,6,17,12,2)TB3(22,10,22,14)
iL9(5,9,7,6,1,true)
elseif YM4=="shield"then
TB3(12,3,20,6,19,15,16,19,12,21,8,19,5,15,4,6,12,3)
TB3(9,12,11,14,15,10)
elseif YM4=="bell"then
TB3(4,17,6,13,6,9,8,5,12,4,16,5,18,9,18,13,20,17,4,17)
TB3(10,20,14,20)
elseif YM4=="palette"then
TB3(12,21,6,19,3,14,4,8,8,4,14,3,19,6,21,11,19,14,14,14,15,19,12,21)
WuQ(8,12,1.5)WuQ(11,8,1.5)WuQ(16,9,1.5)
elseif YM4=="mic"then
iL9(9,3,6,11,3,true)
TB3(5,11,6,15,9,17,15,17,18,15,19,11)
TB3(12,17,12,21)TB3(9,21,15,21)
elseif YM4=="radar"then
iL9(3,3,18,18,9)TB3(12,12,18,6)WuQ(12,12,2)WuQ(8,9,1.4)
elseif YM4=="book-open"then
iL9(3,5,18,14,2)TB3(12,5,12,20)
elseif YM4=="keyboard"then
iL9(2,5,20,14,2)TB3(8,15,16,15)
for jet=6,18,4 do WuQ(jet,10,1.3)end
elseif YM4=="save"then
TB3(4,4,16,4,20,8,20,20,4,20,4,4)
TB3(8,20,8,13,16,13,16,20)TB3(9,4,9,8,14,8,14,4)
end
end
local function cIV(wQR)
if ZnK.Name==wQR then return end
ZnK:ClearAllChildren()
ZnK.Name=wQR
H76(wQR)
end
cIV(FV3)
return ZnK,cIV
end
local yx8=game:GetService("GuiService")
QqD.selectionService=yx8
function QqD.reduced()
return yx8.ReducedMotionEnabled or QqD.values.Motion~="Full"
end
local YBH=setmetatable({},{__mode="k"})
local function zvS(rtd,CHh,UAU,j4N,oct,NPV)
for Qru,Si9 in pairs(UAU)do
if not NPV and typeof(Si9)=="Color3"then UAU[Qru]=Kee.protect(rtd,Qru,Kee.bind(rtd,Qru,Si9))end
end
local qHP=YBH[rtd]
if qHP then
YBH[rtd]=nil
qHP.tween:Cancel()
end
if yx8.ReducedMotionEnabled or QqD.values.Motion=="Off"or CHh==0 then
for aRm,vGP in pairs(UAU)do rtd[aRm]=vGP end
if j4N then j4N()end
return
end
if QqD.values.Motion=="Reduced"then
for XuU,ylm in pairs(UAU)do
if XuU=="Position"or XuU=="Size"or XuU=="Value"or XuU=="Rotation"or XuU=="AnchorPoint"then
rtd[XuU]=ylm
UAU[XuU]=nil
end
end
if not next(UAU)then
if j4N then j4N()end
return
end
CHh=math.min(CHh,0.09)
end
CHh*=100/QqD.values.Speed
local VFr=TweenInfo.new(CHh,Enum.EasingStyle.Cubic,oct or Enum.EasingDirection.Out)
local EMJ=Qzo:Create(rtd,VFr,UAU)
YBH[rtd]={tween=EMJ,goals=UAU,finished=j4N}
EMJ.Completed:Once(function(fOS)
if not YBH[rtd]or YBH[rtd].tween~=EMJ then return end
YBH[rtd]=nil
if Kee.bindings[rtd]and rtd.Parent then Kee.refresh(rtd,Kee.bindings[rtd])end
if iQW and j4N and fOS==Enum.PlaybackState.Completed then j4N()end
end)
EMJ:Play()
end



function QqD.stopMotion(xCK)
local f3G=xCK and table.clone(YBH)or YBH
for O89,c7d in pairs(f3G)do
if YBH[O89]~=c7d then continue end
YBH[O89]=nil
c7d.tween:Cancel()
if xCK and iQW and O89.Parent then
for Hsv,WWe in pairs(c7d.goals)do O89[Hsv]=WWe end
if Kee.bindings[O89]then Kee.refresh(O89,Kee.bindings[O89])end
if c7d.finished then c7d.finished()end
end
end
end


do
local HAr,Iso={},0
local function Moa(Q7n)
local QAn=U6E("Frame",MJG,{Name="ButtonFeedback",BorderSizePixel=0,
Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2})
local F6y=U6E("UICorner",QAn,{CornerRadius=UDim.new(0,0)})
local r9W={frame=QAn,corner=F6y,stamp=0}
HAr[Q7n]=r9W
return r9W
end


function QqD.releaseFeedback(lfg)
for b0X,jRo in pairs(YBH)do
if b0X:IsDescendantOf(lfg)then
YBH[b0X]=nil
jRo.tween:Cancel()
end
end
for RxZ,Dc0 in ipairs(HAr)do
local q1P=Dc0.frame
if q1P:IsDescendantOf(lfg)then
q1P.Visible=false
q1P.Parent=MJG
Dc0.down=false
end
end
end
function QqD.prepareFeedback()
for wl8=1,4 do Moa(wl8)end
end
function QqD.feedback(wXP,YzT,eLk)
local czP,elT,QQ4=nil,math.huge,1
for k1P,Nm1 in ipairs(HAr)do
if Nm1.frame.Parent==wXP then czP=Nm1;break end
local UTG=not Nm1.frame.Visible and 0 or Nm1.stamp+(Nm1.down and Iso or 0)
if UTG<elT then elT,QQ4=UTG,k1P end
end
if not czP and not(YzT or eLk)then return end
local rmX=czP or HAr[QQ4]
if not rmX or not rmX.frame.Parent then rmX=Moa(QQ4)end
local gZl=rmX.frame
Iso+=1
rmX.stamp,rmX.down=Iso,YzT
if YzT or eLk then
if not czP then gZl.BackgroundTransparency=1 end
local NjD=wXP:FindFirstChildOfClass("UICorner")
rmX.corner.CornerRadius=NjD and NjD.CornerRadius or UDim.new(0,0)
gZl.BackgroundColor3=Kee.protect(wXP,"TextColor3",Kee.values[5])
gZl.Parent=wXP
gZl.Visible=true
zvS(gZl,YzT and 0.06 or 0.12,{BackgroundTransparency=YzT and 0.8 or 0.91})
else
zvS(gZl,0.12,{BackgroundTransparency=1},function()
if gZl.Parent==wXP then
gZl.Visible=false
gZl.Parent=MJG
end
end)
end
end
end
local function sQR(x6F,owo,uae)
local Hlv=x6F.Position
x6F:GetPropertyChangedSignal("GuiState"):Connect(function()
local Dz6=x6F.GuiState
local IBT,fjE=Dz6==Enum.GuiState.Press,Dz6==Enum.GuiState.Hover
if QqD.hint and QqD.hintNames[x6F]then QqD.hint(x6F,fjE)end
QqD.feedback(x6F,IBT,fjE)
if uae then
local k67=not QqD.reduced()and(IBT and 2 or(fjE and-1 or 0))or 0
zvS(x6F,0.09,{Position=Hlv+UDim2.fromOffset(0,k67)})
end
end)
x6F.Activated:Connect(function(...)
if QqD.beforeClick then QqD.beforeClick(x6F)end
owo(...)
end)
end

function Kee.glide(Na3,two,FeK,vBK)
zvS(Na3,two,FeK,vBK,nil,true)
end
function Kee.symbol()
if Kee.edited then return"palette"end
return({Christmas="snow",Halloween="ghost",Easter="egg",Inverse="zap",
Midnight="moon",["Paper Scraps"]="heart"})[Kee.name]or"sparkles"
end
local function qV5(eB3,ZPu,bZm,wwi,Wdl,j1V,E9n)
local Wgi,oxq=wwi-ZPu,Wdl-bZm
local OTJ=math.sqrt(Wgi*Wgi+oxq*oxq)
local wYE=h8S(eB3,(ZPu+wwi-OTJ)/2,(bZm+Wdl-E9n)/2,OTJ,E9n,j1V,E9n/2)
wYE.Rotation=math.deg(math.atan2(oxq,Wgi))
end


do
local function yyl()
local F4Z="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"
local soi,ycr=pcall(function()
return buffer.tostring(game:GetService("EncodingService"):Base64Decode(buffer.fromstring(F4Z)))
end)
if soi and#ycr==22270 then return ycr end
local zlX="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local MF5,Sfz={},{}
for em0=1,64 do MF5[zlX:byte(em0)]=em0-1 end
for BOb=1,#F4Z,4 do
local KMQ,SXQ,VDB,a1q=F4Z:byte(BOb,BOb+3)
local qTg=MF5[KMQ]*262144+MF5[SXQ]*4096+(MF5[VDB]or 0)*64+(MF5[a1q]or 0)
Sfz[#Sfz+1]=string.char(math.floor(qTg/65536),math.floor(qTg/256)%256,qTg%256)
end
return table.concat(Sfz):sub(1,22270)
end
local function toe()
local zkW=type(getcustomasset)=="function"and getcustomasset or getsynasset
if type(zkW)~="function"then return end
local oGs="VeesController_Paper_01b503ce5c.png"
local wnU=yyl()
local pXH,RyM=pcall(readfile,oGs)
if not pXH or RyM~=wnU then writefile(oGs,wnU)end
return zkW(oGs)
end
function Kee.loadPaper()
if Kee.paperRequested or not task then return end
Kee.paperRequested=true
task.defer(function()
local Iz9,svm=pcall(toe)
if Iz9 and iQW and type(svm)=="string"and svm~=""then
Kee.paperImage=svm
Kee.decorate()
end
end)
end
end

function Kee.drawPaper(JTe)
local SgE=h8S(JTe,0,0,155,126)
SgE.Name="PaperDrawing"
local nIb,Gda=m6O("110D13"),m6O("FFFFFF")
local FsY,S1H,F5Y=m6O("E64C87"),m6O("FFE38D"),m6O("FFE1AD")
local function pN9(Wc0,SSa,tAv,nHQ,VqZ,zCS)
return h8S(Wc0,SSa-nHQ/2,tAv-VqZ/2,nHQ,VqZ,zCS,math.min(nHQ,VqZ)/2)
end
local function gH7(t76,Rv9,J6J,x31)
for LlZ,Jn6 in ipairs({-1,1})do
local QCC=Rv9+Jn6*15
if x31 then
qV5(t76,QCC+Jn6*8,J6J-10,QCC+Jn6*10,J6J-15,nIb,1.5)
qV5(t76,QCC+Jn6*10,J6J-7,QCC+Jn6*13,J6J-11,nIb,1.5)
h8S(t76,QCC-1,J6J-17,2,35,nIb,1).Rotation=-5
end
pN9(t76,QCC,J6J,25,30,nIb)
pN9(t76,QCC,J6J,22,27,Gda)
pN9(t76,QCC-Jn6*1.4,J6J+0.7,18,23,nIb)
end
qV5(t76,Rv9-2.5,J6J+21.5,Rv9-0.8,J6J+23,nIb,1.6)
h8S(t76,Rv9-1.6,J6J+22.1,3.2,1.75,nIb,0.8)
qV5(t76,Rv9+0.8,J6J+23,Rv9+2.5,J6J+21.5,nIb,1.6)
end

local function bI6(L7k,vyx,Cp9,Ix8)
for TRs=1,2 do
for r42,OPO in ipairs(vyx)do
local QuC=vyx[r42%#vyx+1]
local MMp,eMA=OPO[1],OPO[2]
local KVR,eVR=QuC[1]-MMp,QuC[2]-eMA
local CDx=math.sqrt(KVR*KVR+eVR*eVR)
if TRs==1 then
local Wf1=OPO[3]or Ix8
local tfA,Lp1=MMp+KVR/2-eVR*Wf1/(2*CDx),eMA+eVR/2+KVR*Wf1/(2*CDx)
h8S(L7k,tfA-CDx/2,Lp1-Wf1/2,CDx,Wf1,Cp9).Rotation=math.deg(math.atan2(eVR,KVR))
else
qV5(L7k,MMp-KVR/CDx*0.55,eMA-eVR/CDx*0.55,QuC[1]+KVR/CDx*0.55,QuC[2]+eVR/CDx*0.55,nIb,1.7)
end
end
end
end
local aVf=h8S(SgE,5,10,84,76)
aVf.Name,aVf.Rotation="Scraps",-10
for d7j,VbM in ipairs({-1,1})do
local COJ=h8S(aVf,0,0,84,76)
local aDq={{2,44,10},{1,25,12},{5,10,11},{10,2,8},{34,18,12},{12,49,8}}
if VbM==1 then
local KjI={}
for ECQ=#aDq,1,-1 do table.insert(KjI,{84-aDq[ECQ][1],aDq[ECQ][2],aDq[(ECQ-2)%#aDq+1][3]})end
aDq=KjI
end
h8S(COJ,VbM<0 and 6 or 59,13,19,23,FsY,4)
bI6(COJ,aDq,FsY,10)
qV5(COJ,42+VbM*32,3,42+VbM*22,19,nIb,1.6)
end
h8S(aVf,16,25,52,42,S1H)
bI6(aVf,{{20,18},{62,18},{78,48},{64,73},{15,73},{5,47}},S1H,18)
gH7(aVf,42,44,true)
local Udc=h8S(SgE,67,43,84,76)
Udc.Name,Udc.Rotation="Goob",10

for axm=1.6,0,-1.6 do
local GdU=axm>0 and nIb or F5Y
for VqK,phg in ipairs({{42,69,37,10},{47,71,14,8},{34,71,11,7},
{10,49,17,8},{11,55,14,8},{74,50,17,8},{73,55,14,8}})do
pN9(Udc,phg[1],phg[2],phg[3]+2*axm,phg[4]+2*axm,GdU)
end
h8S(Udc,12-axm,10-axm,60+2*axm,55+2*axm,GdU,6+axm)
pN9(Udc,44,10,14+2*axm,18+2*axm,GdU)
end
pN9(Udc,41,21,13,14,nIb)
pN9(Udc,40,20,12,13,F5Y)
h8S(Udc,34,13,14,8,F5Y)
qV5(Udc,46,18,50,15,nIb,1.5)
qV5(Udc,50,15,51,10,nIb,1.5)
qV5(Udc,46,18,47,22,nIb,1.5)
for KQi,fLD in ipairs({-1,1})do
local tLW=42+fLD*20
local yWU=fLD<0 and m6O("FF4338")or m6O("583AFF")
pN9(Udc,tLW,52,10,8,m6O("DCBA80"))
pN9(Udc,tLW-2,51,2,2,yWU)
pN9(Udc,tLW+2,51,2,2,yWU)
pN9(Udc,tLW,54,2,2,yWU)
end
gH7(Udc,42,36,false)
return SgE
end
Kee.portraits={}
function Kee.decorate()
local b2f=Kee.fixed
Kee.fixed=true
local ExI=Kee.name=="Paper Scraps"
for DcI,fxE in ipairs(Kee.portraits)do
fxE.tv.Visible=not ExI
fxE.paper.Visible=ExI
if ExI and not fxE.badge then
fxE.badge=Kee.drawPaper(fxE.paper)
end
if ExI and Kee.paperImage and not fxE.image then
local JjP=U6E("ImageLabel",fxE.paper,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
ScaleType=Enum.ScaleType.Fit,Image=Kee.paperImage})
fxE.image=JjP
local function R0P()
fxE.badge.Visible=not JjP.IsLoaded
end
JjP:GetPropertyChangedSignal("IsLoaded"):Connect(R0P)
R0P()
end
end
Kee.fixed=b2f
if ExI then Kee.loadPaper()end
end
local function rdb(Jmc,TyF,a9Q)
Kee.fixed=true
local rgb=h8S(Jmc,TyF,a9Q,155,126)
local DGy=h8S(rgb,0,0,155,126)
local c3m,ZIO=m6O("BDF47E"),m6O("232C2A")

qV5(DGy,50,40,40,25,Alq,4);qV5(DGy,40,25,47,19,Alq,4);qV5(DGy,47,19,31,7,Alq,4)
qV5(DGy,62,40,70,7,Alq,4)
h8S(DGy,26,2,10,10,TGg,5,2);h8S(DGy,65,2,10,10,TGg,5,2)
local uxd=h8S(DGy,12,35,125,75,m6O("7DAB56"),17,3)
uxd.Rotation=-5
h8S(uxd,0,0,120,70,m6O("C2E98D"),15,2)
h8S(uxd,7,6,104,58,ZIO,12,2)
local sy4=h8S(uxd,21,24,19,17,c3m,6);sy4.Rotation=-6
local eTO=h8S(uxd,69,22,19,16,c3m,6);eTO.Rotation=-9
qV5(uxd,19,18,42,21,c3m,3);qV5(uxd,67,17,88,13,c3m,3)
qV5(uxd,47,44,52,49,c3m,3);qV5(uxd,52,49,60,49,c3m,3);qV5(uxd,60,49,68,42,c3m,3)
for jO8=0,2 do qV5(uxd,12+jO8*4,43,10+jO8*4,48,m6O("83AE72"),2)end
for XZA=0,2 do qV5(uxd,91+XZA*4,40,89+XZA*4,45,m6O("83AE72"),2)end

local Uk0=h8S(uxd,66,-21,56,28)
Uk0.Name="SantaHat"
Uk0.Rotation=9
h8S(Uk0,5,0,41,26,m6O("E83848"),13,2)
local P17=h8S(Uk0,32,3,27,14,m6O("AB2037"),7,2)
P17.Rotation=34
h8S(Uk0,26,2,15,15,m6O("E83848"),7)
qV5(Uk0,11,13,15,7,m6O("FF8982"),3)
h8S(Uk0,0,18,51,11,TGg,6,2)
h8S(Uk0,49,10,15,15,TGg,8,2)
local TFC=h8S(DGy,51,107,16,13,m6O("E83848"),3,2);TFC.Rotation=20
local VC3=h8S(DGy,70,105,16,13,m6O("E83848"),3,2);VC3.Rotation=-22
h8S(DGy,65,108,7,8,m6O("FFD477"),2,1)
local function fmo(mpN)
local rEn=mpN=="startled"or mpN=="hurt"
local J6Z=mpN=="proud"
local qUF=rEn and 24 or(J6Z and 7 or 17)
zvS(sy4,0.13,{Size=UDim2.fromOffset(rEn and 13 or 19,qUF),Position=UDim2.fromOffset(21,32-qUF/2)})
zvS(eTO,0.13,{Size=UDim2.fromOffset(rEn and 13 or 19,qUF-1),Position=UDim2.fromOffset(69,30-qUF/2)})
zvS(uxd,0.16,{Rotation=rEn and 3 or(J6Z and-10 or-5)})
end
Kee.fixed=false
Kee.caps[Uk0]=true
Uk0.Visible=Kee.name=="Christmas"
table.insert(Kee.portraits,{tv=DGy,paper=h8S(rgb,0,0,155,126)})
Kee.decorate()
return rgb,fmo
end

if not iQW then return end
MJG=U6E("ScreenGui",nil,{Name="VeesController",ResetOnSpawn=false,
DisplayOrder=65,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
z4p.gui=MJG
local Osk=YTT:FindFirstChild("PlayerGui")
while iQW and not Osk do Osk=YTT:WaitForChild("PlayerGui",1)end
if not iQW then return end
MJG.Parent=Osk
QqD.prepareFeedback()

W1w(MJG.Destroying:Connect(function()
if not iQW then return end
z4p.gui=nil
z4p.stop()
end))
local function oxf()
if not iQW or(MJG.Parent==Osk and Osk.Parent==YTT)then return end


task.defer(function()
if iQW and(MJG.Parent~=Osk or Osk.Parent~=YTT)then z4p.stop()end
end)
end
W1w(MJG:GetPropertyChangedSignal("Parent"):Connect(oxf))
W1w(Osk:GetPropertyChangedSignal("Parent"):Connect(oxf))
local vXI=U6E("Frame",MJG,{Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
local afe=true
local D1t,MJO=664,581
local u8G=h8S(vXI,0,0,D1t,MJO,Alq,18)
u8G.Name="WindowShadow"
local Fwk=h8S(vXI,0,0,D1t,MJO,PsU,18,3)
Fwk.Name="Controller"
local iYK=U6E("UIScale",Fwk,{Scale=1})
local mqy=U6E("NumberValue",Fwk,{Name="OpenAmount",Value=1})
local aqq=true
local JfV=Vector2.zero
local wIj=U6E("NumberValue",Fwk,{Value=0})
local gD1,WdM,WMv,Am4
local function ViP()
local Tlf=vXI.AbsoluteSize
if Tlf.X<1 or Tlf.Y<1 then return end
local zSh=D1t+wIj.Value
Fwk.Size=UDim2.fromOffset(zSh,MJO)
if QqD.grip then QqD.grip.Position=UDim2.fromOffset(zSh-32,MJO-32)end
local UeY=(QqD.tight or QqD.micro)and 4 or 16
local jUX=math.min(QqD.values.Scale/100,(Tlf.X-UeY)/zSh,(Tlf.Y-UeY)/MJO)
local urJ=math.max(0.01,jUX)
local KcA=mqy.Value
local buJ=math.min(urJ,48/zSh)
iYK.Scale=buJ+(urJ-buJ)*KcA
local jjq,rDs=math.max(0,(Tlf.X-zSh*urJ)/2),math.max(0,(Tlf.Y-MJO*urJ)/2)
local Dpp,lQ6=math.max(0,jjq-4),math.max(0,rDs-4)
QqD.limitX,QqD.limitY=Dpp,lQ6
if not QqD.dragging then
JfV=Vector2.new(Dpp*QqD.values.X/1000,lQ6*QqD.values.Y/1000)
end
JfV=Vector2.new(math.clamp(JfV.X,-Dpp,Dpp),math.clamp(JfV.Y,-lQ6,lQ6))
if Am4 then Am4(Tlf.Y-rDs-JfV.Y-MJO*urJ)end

local QKq,OID=37-zSh*buJ/2,34-MJO*buJ/2
Fwk.Position=UDim2.fromOffset(QKq+(jjq+JfV.X-QKq)*KcA,OID+(rDs+JfV.Y-OID)*KcA)
u8G.Visible=KcA>0 and QqD.values.Shadow>0
u8G.BackgroundTransparency=1-KcA*QqD.values.Shadow/100
u8G.Position=Fwk.Position+UDim2.fromOffset(0,math.round(4*KcA))
u8G.Size=UDim2.fromOffset(zSh*iYK.Scale,MJO*iYK.Scale)
if QqD.alertGuard then QqD.layoutAlerts()end


if WdM then

local B8R=Tlf.Y-(Xgl.TrueAFK and 122 or 80)
local p9K=math.max(0.01,math.min(0.8,(Tlf.X-78)/266,(B8R-8)/280))
local a5C=Tlf.X-8-266*p9K
local MtS=math.clamp(Tlf.Y*0.45-140*p9K,8,math.max(8,B8R-280*p9K))
local nYe,Fwm=jjq+JfV.X+D1t*urJ,rDs+JfV.Y+(MJO-280)*urJ/2
WdM.Scale=p9K+(urJ-p9K)*KcA
gD1.Position=UDim2.fromOffset(a5C+(nYe-a5C)*KcA,MtS+(Fwm-MtS)*KcA)
end
end
W1w(mqy.Changed:Connect(ViP))
W1w(wIj.Changed:Connect(ViP))
local e02={}


do
local o7J,G1t,Pix
local IzD=-math.huge
local function Hyq()
if o7J then o7J:Destroy();o7J=nil end
end
function QqD.refreshBlur()
local zYm=QqD.values.Blur
if not iQW or zYm==0 or not aqq or Xgl.TrueAFK then
if o7J then Hyq()end
return
end
if G1t or(o7J and o7J.Parent and o7J.Size==zYm)then return end
local Pod=pcall(function()
if o7J and not o7J.Parent then Hyq()end
if not o7J then
o7J=Instance.new("BlurEffect")
o7J.Name="VeeMenuBlur"
end
o7J.Size=zYm
o7J.Parent=game:GetService("Lighting")
end)
if not Pod then
G1t=true
Hyq()
Ym1("Interface","Background blur is unavailable here.")
end
end
function QqD.chime(MyQ)
local g2V=QqD.values.Chime
if not iQW or g2V==0 or Pix then return end
local V8c=os.clock()
if not MyQ and V8c-IzD<1.25 then return end
IzD=V8c
local jzE
local Rcg=pcall(function()
jzE=Instance.new("Sound")
jzE.SoundId="rbxasset://sounds/volume_slider.ogg"
jzE.Volume=g2V/100
game:GetService("SoundService"):PlayLocalSound(jzE)
end)
if jzE then jzE:Destroy()end
if not Rcg then
Pix=true
Ym1("Interface","Alert sounds are unavailable here.")
end
end
function QqD.refreshEffects(PU8)
if not PU8 or PU8=="Blur"then G1t=nil;QqD.refreshBlur()end
if not PU8 or PU8=="Chime"then Pix=nil end
end
QqD.clearBlur=Hyq
table.insert(e02,QqD.refreshBlur)
end
local function hwN()
if QqD.manual then QqD.manual.reconcile()end
for wG2,V12 in ipairs(e02)do V12()end
end
local xuV,vFh
QqD.keyButtons={}
function QqD.cancelBinding()
if vFh then vFh=nil;hwN()end
end


function QqD.onScreen(MNg)
local UwO,TRY=MNg.AbsolutePosition,MNg.AbsoluteSize
local q2z=MNg
while q2z and q2z~=MJG do
if not q2z.Visible or not q2z.Interactable then return false end
if q2z:IsA("ScrollingFrame")then
local dPY,qe7=q2z.AbsolutePosition,q2z.AbsoluteSize
if UwO.Y+TRY.Y<=dPY.Y or UwO.Y>=dPY.Y+qe7.Y or UwO.X+TRY.X<=dPY.X or UwO.X>=dPY.X+qe7.X then return false end
end
q2z=q2z.Parent
end
return q2z~=nil
end
function QqD.beforeClick(ylL)
if QqD.manual and QqD.manual.capture and ylL.Name~="Manual_Assign key"then
QqD.manual.capture=nil;QqD.manual.paint()
end
QqD.blurred=false
if xuV or QqD.dragging or QqD.resize then QqD.endGesture()end
if QqD.hint then QqD.hint(nil,false)end
if vFh and not QqD.keyButtons[ylL]then
vFh=nil
hwN()
end
end
local function llC()
ViP()
Fwk.Visible=aqq
end
W1w(vXI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if QqD.redraw then QqD.redraw()else ViP()end
end));ViP()
local bKf=h8S(Fwk,0,0,D1t,71,m6O("A32139"),17)
local yGX=h8S(bKf,0,52,D1t,19,m6O("A32139"))
Kee.headerParts={[bKf]=true,[yGX]=true}
local N8m=h8S(bKf,0,69,D1t,3,Alq)

local fLR=h8S(bKf,0,0,0,69)
fLR.Name="TitleDragArea"
fLR.Size=UDim2.new(1,-390,0,69)
fLR.Active=true
fLR.ZIndex=2
local oJT,aJa,I7n
fLR.InputBegan:Connect(function(igT)
if QqD.gestureBusy()then return end
if igT.UserInputType==Enum.UserInputType.MouseButton1 or igT.UserInputType==Enum.UserInputType.Touch then
QqD.cancelBinding()
oJT,aJa,I7n=igT,Vector2.new(igT.Position.X,igT.Position.Y),JfV
QqD.dragging=true
end
end)

function QqD.endGesture()
xuV=nil
if QqD.dragging then
if QqD.limitX>0 then QqD.values.X=math.round(1000*JfV.X/QqD.limitX)end
if QqD.limitY>0 then QqD.values.Y=math.round(1000*JfV.Y/QqD.limitY)end
end
if QqD.dragging or QqD.resize then QqD.save()end
QqD.dragging,QqD.resize,oJT=false,nil,nil
end
function QqD.gestureBusy()
local jQ0=oJT or(xuV and xuV.input)or(QqD.resize and QqD.resize.input)
if not jQ0 then return false end
if jQ0.UserInputState==Enum.UserInputState.Cancel or jQ0.UserInputState==Enum.UserInputState.End then
QqD.endGesture()
return false
end
return true
end
do
local ajp=h8S(Fwk,0,0,32,32,nil,0,0,"TextButton")
QqD.grip=ajp
ajp.Name="ResizeWindow"
ajp.ZIndex=9
ajp.Selectable=false
qV5(ajp,16,28,28,16,AkL,2)
qV5(ajp,22,28,28,22,AkL,2)
ajp.InputBegan:Connect(function(CxJ)
if CxJ.UserInputType~=Enum.UserInputType.Touch and CxJ.UserInputType~=Enum.UserInputType.MouseButton1 then return end
if QqD.gestureBusy()then return end
QqD.cancelBinding()
QqD.resize={input=CxJ,x=CxJ.Position.X,y=CxJ.Position.Y,start=iYK.Scale}
end)
end
local cKz=h8S(bKf,17,12,48,45,GuE,12,2)
TTo(cKz,"tv",9,7,30,Alq)
local Vul=X2U(bKf,"Vee's Controller",78,6,375,37,31,TGg,y8c)
local RXx=X2U(bKf,"DANDY’S WORLD",79,43,350,15,13,m6O("FFE1A2"),vuO)
local V3f=h8S(bKf,635,19,101,32,Alq,14,0,"TextButton")
local O3X=h8S(V3f,8,11,9,9,KgR,5)
local gp2=X2U(V3f,"STANDBY",19,2,78,28,13,TGg,LEe,Enum.TextXAlignment.Center)
gp2.TextScaled=true
U6E("UITextSizeConstraint",gp2,{MinTextSize=9,MaxTextSize=13})
local rCU={FULL="Full Support",PARTIAL="Partial Support",["GUI ONLY"]="UI only",ERROR="Support Error"}
V3f.Name="SupportBadge"
sQR(V3f,function()
local qA5,pNS=z4p.supportStatus()
Ym1("Executor · "..rCU[qA5],pNS)
end)
local E31=h8S(bKf,790,17,38,36,Kqd,10,2,"TextButton")
QqD.hintNames[E31]="Minimize"
QqD.hintNames[V3f]="Support details"
TTo(E31,"minus",8,7,22,Alq)
local oxB=h8S(vXI,12,12,50,44,GuE,12,2,"TextButton")
TTo(oxB,"tv",12,8,26,Alq)
local DXI=h8S(oxB,36,6,8,8,KgR,4,1)
oxB.Visible=false
function QqD.cancelDialogs()
if QqD.closeModeMenu then QqD.closeModeMenu()end
if QqD.hint then QqD.hint(nil,false)end
if QqD.cancelSearch then QqD.cancelSearch()end
if z4p.cancelProfile then z4p.cancelProfile()end
end
local function Ygf(uuj)
local XN7=hc9:GetFocusedTextBox()
if XN7 and XN7:IsDescendantOf(uuj)then XN7:ReleaseFocus(false)end
end
local RWT
local function lCb(BH0)
if not vXI.Visible or not vXI.Interactable then return end
if type(BH0)~="boolean"then BH0=not aqq end
if aqq==BH0 then return end
if not BH0 then
if Kee.close then Kee.close(true)end
QqD.cancelDialogs()
end
aqq=BH0
if QqD.manual then QqD.manual.visibility(BH0)end
QqD.refreshBlur()
if QqD.arrangeAlerts then QqD.arrangeAlerts()end
if Kee.motion then Kee.motion()end
if WMv then WMv()end
if not BH0 then Ygf(Fwk)end
QqD.endGesture()
xuV,vFh=nil,nil
oxB.Visible=not BH0
oxB.ZIndex=2
Fwk.Visible=true
Fwk.Interactable=BH0
if BH0 then
QqD.refocus(oxB,QqD.menuReturn or E31)
QqD.menuReturn=nil
else
QqD.menuReturn=QqD.refocus(Fwk,oxB)
end
if RWT then RWT()end
zvS(mqy,BH0 and 0.27 or 0.21,{Value=BH0 and 1 or 0},llC,
BH0 and Enum.EasingDirection.Out or Enum.EasingDirection.In)
if not BH0 and QqD.savePalette then QqD.savePalette()end
end
sQR(E31,function()lCb(false)end);sQR(oxB,function()lCb(true)end)
QJt.DandyHubMenu=lCb

Fwk.ClipsDescendants=true
local p09=U6E("ScrollingFrame",Fwk,{Name="Channels",Position=UDim2.fromOffset(0,73),
Size=UDim2.fromOffset(184,443),BackgroundTransparency=0,BackgroundColor3=Alq,BorderSizePixel=0,
Active=true,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,
ScrollBarThickness=4,ScrollBarImageColor3=AkL,ScrollBarImageTransparency=0.25,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,516)})
Kee.set(p09,"BackgroundColor3",PsU)
local huW=h8S(Fwk,184,73,2,443,Alq)
huW.Name="ChannelsEdge"
local uWt=h8S(Fwk,0,0,0,0)
local G3n,nci,TYW={},{},{}
local GzR={
{"Farm","tv",GuE},{"Tuning","sliders-horizontal",Kqd},{"Assist","zap",KgR},
{"Visuals","eye",zhk},{"Twisteds","ghost",UXn},{"Trinkets","gem",KgR},
{"Manual","keyboard",GuE},{"Find","search",zhk},{"Interface","palette",GuE},{"Settings","settings",tQD},
}


do
local AjW=h8S(Fwk,0,0,171,31,Alq,7,1)
AjW.Name="ControlHint"
AjW.Visible,AjW.ZIndex=false,22
local iCz=X2U(AjW,"",7,0,157,31,14,TGg,LEe,Enum.TextXAlignment.Center)
iCz.TextScaled=true
QqD.fit[iCz]=U6E("UITextSizeConstraint",iCz,{MinTextSize=11,MaxTextSize=15})
local X3B
function QqD.hint(CET,Avo)
if not Avo then
if not CET or CET==X3B then AjW.Visible=false;X3B=nil end
return
end
local U1R=QqD.hintNames[CET]
if Kee.editorOpen and QqD.editor and not CET:IsDescendantOf(QqD.editor.layer)then return end
if not U1R or not QqD.values.Hints or not aqq or not vXI.Interactable then return end
if CET.Parent==p09 and(not QqD.compact or afe or Kee.editorOpen)then return end
local wd0=CET
while wd0 and wd0~=Fwk do
if not wd0.Visible or not wd0.Interactable then return end
wd0=wd0.Parent
end
if not wd0 then return end
local CIM=math.max(0.01,iYK.Scale)
local mIy=(CET.AbsolutePosition-Fwk.AbsolutePosition)
local ZNx=CET.AbsoluteSize
local gTS,p4f=mIy.X/CIM,mIy.Y/CIM
if CET.Parent==p09 then
gTS,p4f=gTS+ZNx.X/CIM+5,p4f+(ZNx.Y/CIM-31)*0.5
else
gTS=gTS+ZNx.X/(CIM*2)-85
p4f=p4f>=42 and p4f-36 or p4f+ZNx.Y/CIM+5
end
X3B=CET
iCz.Text=U1R
AjW.Position=UDim2.fromOffset(math.clamp(gTS,4,D1t-175),math.clamp(p4f,4,MJO-35))
AjW.Visible=true
end
W1w(yx8:GetPropertyChangedSignal("SelectedObject"):Connect(function()
QqD.hint(nil,false)
local CBU=yx8.SelectedObject
if CBU and QqD.hintNames[CBU]then QqD.hint(CBU,true)end
end))
end
local Hyx
function QqD.location()
local og2="DANDY’S WORLD"
if QqD.modeCaption then

local qSo=QqD.micro and not afe and Hyx and("· "..Hyx)or"Advanced"
if QqD.modeCaption.Text~=qSo then QqD.modeCaption.Text=qSo end
end
if not afe and Hyx and not Kee.editorOpen then
if QqD.compact then
og2=QqD.tight and Hyx:upper()or og2.." / "..Hyx:upper()
elseif RXx.Size.X.Offset>=250 then
og2..="  /  BROADCAST DESK"
end
end
RXx.Text=og2
end
local function rPl(ckL)
if Hyx==ckL then return end
if QqD.destination then QqD.destination.Visible=false end
local C81=Hyx
if C81 then
Ygf(G3n[C81])
QqD.cancelDialogs()
end
xuV=nil
if vFh then vFh=nil;hwN()end
Hyx=ckL
if QqD.manual then QqD.manual.page(ckL)end
if not afe then
QqD.lastPage=ckL
if C81 then QqD.saveControls()end
end
QqD.location()
if Kee.motion then Kee.motion()end
if ckL=="Find"and QqD.enterSearch then QqD.enterSearch()end
if QqD.revealTab then QqD.revealTab()end
if WMv then WMv()end
local R48=UDim2.fromOffset(13,83)
local jCD=C81 and TYW[ckL].index<TYW[C81].index and-1 or 1
for NLs,cDn in pairs(nci)do
local arg=NLs==ckL
if C81 and NLs~=C81 and not arg then
if cDn.Visible then cDn.Visible=false end
continue
end
local GID=TYW[NLs]
GID.mark.Visible=arg
Kee.set(GID.button,"BackgroundColor3",arg and GID.color or eKZ)
Kee.set(GID.title,"TextColor3",arg and Alq or TGg)
if arg then Kee.set(GID.mark,"BackgroundColor3",Alq)end
GID.active.Visible=arg
GID.idle.Visible=not arg
cDn.Interactable=arg
if arg then
if not cDn.Visible and C81 then
cDn.Position=R48+UDim2.fromOffset(jCD*18,0)
cDn.GroupTransparency=1
end
cDn.ZIndex=2
cDn.Visible=true
zvS(cDn,C81 and 0.19 or 0,{Position=R48,GroupTransparency=0})
elseif C81==NLs then
cDn.ZIndex=1
zvS(cDn,0.13,{Position=R48+UDim2.fromOffset(-jCD*12,0),GroupTransparency=1},function()
if Hyx~=NLs then cDn.Visible=false end
end)
else
cDn.Visible=false
end
end
end
local J6a={[4]=true,[7]=true}
local function vFp(RMf)
local pts=0
if RMf>=4 then pts+=14 end
if RMf>=7 then pts+=14 end
return 12+(RMf-1)*44+pts
end
local ZZx={}
for mWU,mPb in ipairs(GzR)do
local CR2,J0N,tXf=mPb[1],mPb[2],mPb[3]
local CLr=vFp(mWU)
if J6a[mWU]then
local bTu=h8S(p09,18,CLr-11,148,2,FoQ,1)
bTu.Name="SidebarSplit"..mWU
ZZx[#ZZx+1]={bar=bTu,index=mWU}
end
local GZI=h8S(p09,14,CLr,154,38,eKZ,9,0,"TextButton")
GZI.Name=CR2
local JGc=h8S(GZI,10,9,20,20)
QqD.hintNames[GZI]=CR2
local rAR=TTo(JGc,J0N,0,0,20,tXf,eKZ)
local aNq=TTo(JGc,J0N,0,0,20,Alq,tXf)
local ZsL=X2U(GZI,CR2,39,0,101,38,16,TGg,LEe)
local ffV=h8S(GZI,143,10,3,18,Alq,2)
QqD.symbols[ffV]=GZI
TYW[CR2]={button=GZI,title=ZsL,index=mWU,mark=ffV,icon=JGc,idle=rAR,active=aNq,color=tXf}

local fAg=h8S(uWt,13,83,638,489,nil,0,0,"CanvasGroup")
fAg.Name,fAg.Visible=CR2.."Channel",false
nci[CR2]=fAg
G3n[CR2]=h8S(fAg,4,4,630,415)
sQR(GZI,function()rPl(CR2)end)
end
local OgL=X2U(p09,"[K] Hide menu",14,vFp(#GzR)+46,154,24,12,AkL,vuO,Enum.TextXAlignment.Center)
OgL.BackgroundTransparency=0
Kee.set(OgL,"BackgroundColor3",PsU)
Kee.set(OgL,"TextColor3",AkL)


function QqD.revealTab()
if not Hyx or afe then return end
local BQs=TYW[Hyx].button.Position.Y.Offset
local QCz=p09.CanvasPosition.Y
local YzC=p09.Size.Y.Offset
if BQs<QCz+4 or BQs+41>QCz+YzC then
p09.CanvasPosition=Vector2.new(0,math.max(0,BQs-math.floor(YzC/2)))
end
end
local function Qtg(Bmc,kLs,nKC,QVF,ue1,eid,f27,mbF)
local jGI=h8S(Bmc,kLs,nKC,QVF,ue1,eKZ,13,2)
TTo(jGI,f27,14,12,20,mbF);X2U(jGI,eid,42,6,QVF-55,32,21,TGg,y8c)
h8S(jGI,12,43,QVF-24,2,Alq)
local m0O=U6E("ScrollingFrame",jGI,{Position=UDim2.fromOffset(9,52),Size=UDim2.fromOffset(QVF-18,ue1-60),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=AkL,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0)})
local Tfi={body=m0O,w=QVF-25,y=0,box=jGI,baseHeight=ue1,title=eid}
Tfi.slots={}
for ZjX,AVm in pairs(G3n)do
if Bmc==AVm then Tfi.page=ZjX end
end
Tfi.page=Tfi.page or"Farm"
Tfi.dense=Tfi.page~="Manual"and Tfi.page~="Twisteds"and Tfi.page~="Find"and Tfi.page~="Interface"and eid~="Profiles"
QqD.panels[jGI]=Tfi
return Tfi
end
local function QHE(Sw0,BzG,M9Z,Uo9)
local rnW=h8S(Sw0.body,1,Sw0.y+1,Sw0.w-1,BzG,M9Z,7,0,Uo9)
if Sw0.dense then table.insert(Sw0.slots,rnW)end
Sw0.y+=BzG+(Sw0.gap or 6);Sw0.body.CanvasSize=UDim2.fromOffset(0,Sw0.y)
return rnW
end
QqD.help={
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
function QqD.register(gw4,P7V,BzT,x4g,lJu,tn1,yCl)
local zAa=tn1 and tn1.title or gw4.title
local UuW={key=x4g,title=BzT,page=gw4.page,row=P7V,list=gw4,section=zAa,pref=tn1}
UuW.help=lJu or QqD.help[x4g]or("Open "..gw4.page.." to adjust this setting.")
UuW.match=(BzT.." "..x4g.." "..gw4.page.." "..zAa):lower()
UuW.compact=UuW.match:gsub("%s+","")
UuW.suffix=yCl
if x4g=="autokey"or x4g=="menukey"then UuW.match..=" keybind keyboard shortcut"end
table.insert(QqD.index,UuW)
QqD.known[x4g]=true
end
local function b44(OUv)
if OUv and not z4p.support.key then
Ym1("Keyboard unavailable","This executor cannot drive the character.")
return
end
Xgl.Autoplay=OUv
z4p.checkContext()
end
local function D8r(fPt)
Xgl[fPt]=not Xgl[fPt]
QqD.saveControls()
if fPt=="SprintBoost"then
if not Xgl.SprintBoost then z4p.resetBoost()end
U6P.syncStamina()
end
hwN()
end
local function SL1(gjz,ZVQ,JiP,tzy)
local Mc3=gjz.toggleHeight or 36
local z4Y=QHE(gjz,Mc3,FoQ,"TextButton")
QqD.register(gjz,z4Y,ZVQ,JiP,tzy)
if tzy then
X2U(z4Y,ZVQ,11,5,137,25,17,TGg,LEe)
X2U(z4Y,tzy,11,32,gjz.w-20,23,14,AkL,LEe)
else
X2U(z4Y,ZVQ,10,0,gjz.w-62,Mc3,15)
end
local TCp=h8S(z4Y,gjz.w-45,tzy and 9 or(Mc3-18)/2,34,18,Alq,9,1)
local tPD=h8S(TCp,3,3,12,12,AkL,6)
QqD.symbols[TCp]=z4Y
QqD.symbols[tPD]=TCp
local Go7
table.insert(e02,function()
local iQ3=Xgl[JiP]
if iQ3==Go7 then return end
local hoa=Go7~=nil and aqq and 0.15 or 0
Go7=iQ3
zvS(TCp,hoa,{BackgroundColor3=iQ3 and GuE or Alq})
zvS(tPD,hoa,{BackgroundColor3=iQ3 and Alq or AkL,Position=UDim2.fromOffset(iQ3 and 19 or 3,3)})
end)
sQR(z4Y,function()D8r(JiP)end)
return z4Y
end

local JFq={autokey=Enum.KeyCode.P,menukey=Enum.KeyCode.K}
local DYs=G3n.Farm
local TYP=h8S(DYs,0,0,630,141,m6O("C8EEDC"),15,2)

for MAJ=0,9 do
for flT=0,5 do
local m4o=MAJ<4 and 2 or 3
h8S(TYP,371+MAJ*24+(flT%2)*7,10+flT*23,m4o,m4o,m6O("8BC9B0"),2)
end
end
do
local XrD,btK=TTo(TYP,Kee.symbol(),427,30,28,m6O("347059"))
local ihw,Ull=TTo(TYP,"sparkle",597,95,18,m6O("347059"))
QqD.heroLeft,QqD.heroRight=XrD,ihw
local m2F={}
local RFr
local function QYN()
for Ypj,zTt in ipairs(m2F)do zTt:Cancel()end
table.clear(m2F)
XrD.Position,XrD.Rotation=UDim2.fromOffset(427,30),0
ihw.Position,ihw.Rotation=UDim2.fromOffset(597,95),0
end
local function n4c(XnX,zXV,Mwm,SWV,oVf)
local gLy=Qzo:Create(XnX,TweenInfo.new(oVf*100/QqD.values.Speed,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
{Position=UDim2.fromOffset(zXV,Mwm),Rotation=SWV})
table.insert(m2F,gLy)
gLy:Play()
end
function Kee.motion()
local CON=Kee.symbol()
if CON~=RFr then
QYN()
RFr=CON
btK(CON)
Ull(CON=="heart"and"heart"or CON=="snow"and"snow"or"sparkle")
end
local YU1=iQW and XrD.Visible and aqq and Hyx=="Farm"and uWt.Visible and not Xgl.TrueAFK and not QqD.reduced()
if YU1 and#m2F==0 then
n4c(XrD,430,CON=="snow"and 41 or 22,CON=="snow"and 58 or-14,1.65)
n4c(ihw,594,102,24,1.28)
elseif not YU1 and#m2F>0 then QYN()end
end
z4p.stopThemeMotion=QYN
table.insert(e02,Kee.motion)
end
local T2H,LrQ=rdb(TYP,450,5)
local mSd=h8S(TYP,17,9,63,21,m6O("17483B"),7)
TTo(mSd,"mic",6,3,15,GuE)
X2U(mSd,"CUE",26,0,34,21,14,TGg,vuO)
local eig=X2U(TYP,"Standby",234,9,180,21,15,m6O("17483B"),LEe)

local function oGe(Kgc,ZM5,ZLU,owF)
local zbg=h8S(Kgc,ZM5,ZLU,12,12)
qV5(zbg,2,4,6,8,owF,1.8)
qV5(zbg,6,8,10,4,owF,1.8)
return zbg
end
local function s1v(coQ,ZnO,J5x,Ius)
local Tht=h8S(coQ,ZnO,J5x,14,14)
qV5(Tht,2,8,5.5,11.5,Ius,2)
qV5(Tht,5.5,11.5,12,3.5,Ius,2)
return Tht
end
local IfP={
{id="Extractor",label="Extractor",color=GuE,desc="Mainly machines, light gifting"},
{id="Distractor",label="Distractor",color=Kqd,desc="Pull & kite Twisteds off team"},
{id="Survivalist",label="Survivalist",color=KgR,desc="Survive, mainly gifts + safe gens"},
{id="AbsoluteGrind",label="ABSOLUTE GRIND",color=UXn,desc="Solo max Ichor/min · speed & capsules"},
}
local function qvd(MwA)
for K4M,cbU in ipairs(IfP)do if cbU.id==MwA then return cbU end end
return IfP[1]
end
local sME=h8S(Fwk,0,0,0,0,nil,0,0,"TextButton")
sME.Name="PlayModeBackdrop"
sME.Size=UDim2.fromScale(1,1)
sME.Visible=false
sME.ZIndex=29
local kON=8+#IfP*45+4
local FUN=h8S(Fwk,0,0,234,kON,Alq,12,2,"CanvasGroup")
FUN.Name="PlayModeMenu"
FUN.Visible=false
FUN.GroupTransparency=1
FUN.ZIndex=30
local pSy={}
local vJn,xt9,b3b=false,nil,0
local function CdG(MzW)
if not vJn and not FUN.Visible then return end
vJn=false
sME.Visible=false
local t0b=(MzW or QqD.reduced())and 0 or 0.13
if xt9 then
zvS(xt9,t0b,{Rotation=0})
xt9=nil
end
if t0b==0 then
FUN.GroupTransparency=1
FUN.Visible=false
else
zvS(FUN,t0b,{GroupTransparency=1,Position=UDim2.fromOffset(FUN.Position.X.Offset,b3b-6)},function()
if not vJn then FUN.Visible=false end
end,Enum.EasingDirection.In)
end
end
QqD.closeModeMenu=CdG
sQR(sME,function()CdG(false)end)
local function u8I(ZwV,hGC)
if vJn and FUN:GetAttribute("Anchor")==ZwV.Name then
CdG(false)
return
end
if xt9 and xt9~=hGC then
zvS(xt9,QqD.reduced()and 0 or 0.12,{Rotation=0})
end
local ajl=math.max(0.01,iYK.Scale)
local moR=(ZwV.AbsolutePosition-Fwk.AbsolutePosition)/ajl
local FV0=ZwV.AbsoluteSize/ajl

local BiJ=math.clamp(moR.X,8,math.max(8,D1t-242))
local BYF=moR.Y+FV0.Y+6
local XHL=false
if BYF+kON>MJO-8 then
BYF=math.max(8,moR.Y-(kON+6))
XHL=true
end
vJn=true
xt9=hGC
b3b=BYF
FUN:SetAttribute("Anchor",ZwV.Name)
sME.Visible=true
FUN.Visible=true
local Yz2=QqD.reduced()and 0 or 0.18
if Yz2==0 then
FUN.Position=UDim2.fromOffset(BiJ,BYF)
FUN.GroupTransparency=0
if hGC then hGC.Rotation=180 end
else
FUN.Position=UDim2.fromOffset(BiJ,BYF+(XHL and 8 or-8))
FUN.GroupTransparency=1
zvS(FUN,Yz2,{Position=UDim2.fromOffset(BiJ,BYF),GroupTransparency=0},nil,Enum.EasingDirection.Out)
if hGC then zvS(hGC,Yz2,{Rotation=180},nil,Enum.EasingDirection.Out)end
end
end
for ksQ,sAt in ipairs(IfP)do
local l2e=h8S(FUN,8,8+(ksQ-1)*45,218,41,eKZ,8,1,"TextButton")
l2e.Name="ModeOpt_"..sAt.id
l2e.ZIndex=31
local PAy=h8S(l2e,10,15,10,10,sAt.color,5)
PAy.ZIndex=32
local Juv=X2U(l2e,sAt.label or sAt.id,28,3,156,19,14,TGg,LEe)
Juv.ZIndex=32
local QNw=X2U(l2e,sAt.desc,28,21,178,16,11,AkL,LEe)
QNw.ZIndex=32
local kCK=s1v(l2e,194,14,sAt.color)
kCK.ZIndex=32
for nT7,m3W in ipairs(kCK:GetChildren())do if m3W:IsA("GuiObject")then m3W.ZIndex=32 end end
pSy[sAt.id]={btn=l2e,check=kCK,color=sAt.color}
l2e.MouseEnter:Connect(function()
if Xgl.PlayMode~=sAt.id then zvS(l2e,QqD.reduced()and 0 or 0.1,{BackgroundColor3=FoQ})end
end)
l2e.MouseLeave:Connect(function()
if Xgl.PlayMode~=sAt.id then zvS(l2e,QqD.reduced()and 0 or 0.1,{BackgroundColor3=eKZ})end
end)
sQR(l2e,function()
Xgl.PlayMode=sAt.id
QqD.saveControls()
CdG(false)
hwN()
end)
end
local P59=h8S(TYP,86,9,140,21,m6O("17483B"),7,0,"TextButton")
P59.Name="HeroPlayMode"
local wuS=h8S(P59,8,7,7,7,GuE,4)
local EcB=X2U(P59,"Extractor",20,0,100,21,12,TGg,LEe)
EcB.TextScaled=true
U6E("UITextSizeConstraint",EcB,{MinTextSize=8,MaxTextSize=12})
local cnN=oGe(P59,122,5,AkL)
QqD.hintNames[P59]="Autoplay mode"
sQR(P59,function()u8I(P59,cnN)end)
QqD.heroModeBtn=P59
local ltC=X2U(TYP,"Farm paused",16,30,405,48,41,Alq,y8c)
local V8G=h8S(TYP,18,86,164,42,Alq,9,1,"TextButton")
local fOF,l2w=TTo(V8G,"play",10,12,17,GuE)
local iWx=X2U(V8G,"Start farm",34,4,85,33,16,TGg)
iWx.TextScaled=true
U6E("UITextSizeConstraint",iWx,{MinTextSize=11,MaxTextSize=16})
local zNV=X2U(V8G,"[P]",122,4,36,33,14,AkL,vuO,Enum.TextXAlignment.Center)

local yGT
do
QqD.decisionHost=h8S(TYP,198,86,245,42)
local rhG=X2U(QqD.decisionHost,"Detecting Toon…",0,10,245,22,17,Alq,LEe)
local JAK=X2U(QqD.decisionHost,"",0,22,245,18,14,m6O("17483B"),LEe)
QqD.decision={rhG,JAK}
for UOC,V0T in ipairs({{rhG,17},{JAK,14},{zNV,14}})do
V0T[1].TextScaled=true
U6E("UITextSizeConstraint",V0T[1],{MinTextSize=8,MaxTextSize=V0T[2]})
end
JAK.Visible=false
local function IG9(FoV,Nuv,u2r)
FoV.Text=Nuv
FoV.Visible=true
zvS(FoV,0,{TextTransparency=1,Position=UDim2.fromOffset(0,u2r+4)})
zvS(FoV,0.22,{TextTransparency=0,Position=UDim2.fromOffset(0,u2r)})
end
local iMz,Dje
yGT=function(ViS,OE8)
if iMz==ViS and Dje==OE8 then return end
local ux9=OE8==""and 10 or 0
if iMz~=ViS then
IG9(rhG,ViS,ux9)
elseif(Dje=="")~=(OE8=="")then
zvS(rhG,0.22,{Position=UDim2.fromOffset(0,ux9),TextTransparency=0})
end
if OE8~=""and(Dje~=OE8 or iMz~=ViS)then
IG9(JAK,OE8,22)
elseif OE8==""and JAK.Visible then
zvS(JAK,0.12,{TextTransparency=1},function()JAK.Visible=false end)
end
iMz,Dje=ViS,OE8
end
end
sQR(V8G,function()b44(not Xgl.Autoplay);hwN()end)
local Kt6
function QqD.shortKey(uEP)
local yrf=uEP.Name
if yrf:sub(1,6)=="Keypad"then
for b3G,wMR in ipairs({"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"})do
if yrf=="Keypad"..wMR then return"Num"..(b3G-1)end
end
end
local BGD=({LeftControl="LCtrl",RightControl="RCtrl",RightShift="RShft",LeftShift="LShft",
CapsLock="Caps",PageUp="PgUp",PageDown="PgDn",BackSlash="\\",Backquote="`",Semicolon=";",
LeftBracket="[",RightBracket="]",Period=".",Comma=",",Equals="=",Minus="-",Slash="/"})[yrf]
return BGD or(#yrf>5 and yrf:sub(1,4).."…"or yrf)
end
table.insert(e02,function()
if Xgl.Autoplay~=Kt6 then
if Kt6~=nil and aqq and Hyx=="Farm"and not QqD.reduced()then
zvS(T2H,0.10,{Rotation=Xgl.Autoplay and-5 or 3},function()
zvS(T2H,0.19,{Rotation=0})
end)
end
Kee.set(DXI,"BackgroundColor3",Xgl.Autoplay and GuE or KgR)
Kt6=Xgl.Autoplay
ltC.Text=Xgl.Autoplay and"Farm running"or"Farm paused"
iWx.Text=Xgl.Autoplay and"Stop farm"or"Start farm"
l2w(Xgl.Autoplay and"square"or"play")
end
local FC7=z4p.supportStatus()
if QqD.level~=FC7 then
QqD.level=FC7
gp2.Text=rCU[FC7]or FC7
local oVy=FC7=="FULL"and GuE or(FC7=="PARTIAL"and KgR or Kqd)
Kee.set(O3X,"BackgroundColor3",oVy)
end
if QqD.menuKey~=JFq.menukey or QqD.farmKey~=JFq.autokey then
QqD.menuKey,QqD.farmKey=JFq.menukey,JFq.autokey
OgL.Text="["..QqD.shortKey(JFq.menukey).."] Hide menu"
zNV.Text="["..QqD.shortKey(JFq.autokey).."]"
end
end)

local kHv={
{depth=1,label="Low",budget=6,color=AkL,desc="Depth 1 · Live only"},
{depth=2,label="Medium",budget=10,color=zhk,desc="Depth 2 · 0.85s lookahead"},
{depth=3,label="High",budget=14,color=GuE,desc="Depth 3 · 1.25s + handoff"},
{depth=4,label="Ultra",budget=20,color=KgR,desc="Depth 4 · 1.65s deep"},
}
local QkM=h8S(DYs,0,155,630,54,eKZ,12,2)
QkM.Name="ThinkEffortBar"
local xil=QkM:FindFirstChildOfClass("UIStroke")

local itt=h8S(QkM,0,0,630,54,nil,12,0)
itt.ClipsDescendants=true
itt.ZIndex=1
local zYZ=Instance.new("Frame")
zYZ.Name="UltraSweep"
zYZ.BorderSizePixel=0
zYZ.BackgroundColor3=m6O("FFE999")
zYZ.BackgroundTransparency=1
zYZ.Size=UDim2.new(0,170,1,24)
zYZ.Position=UDim2.new(0,-190,0,-12)
zYZ.Rotation=16
zYZ.ZIndex=1
zYZ.Parent=itt
local rgo=Instance.new("UIGradient")
rgo.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.45,0.72),
NumberSequenceKeypoint.new(0.55,0.62),
NumberSequenceKeypoint.new(1,1),
})
rgo.Parent=zYZ

local dkE=TTo(QkM,"cpu",16,11,16,GuE)
dkE.ZIndex=2
local VXt=X2U(QkM,"Thinking effort",38,7,112,22,14,TGg,LEe)
VXt.ZIndex=2
local BY0=X2U(QkM,"Depth 3 · 1.25s + handoff",148,7,260,22,12,AkL,LEe)
BY0.ZIndex=2
local pAb=h8S(QkM,502,7,112,22,m6O("17483B"),7,0)
pAb.ZIndex=2
local pL0=U6E("UIScale",pAb,{Scale=1})
local r3h=h8S(pAb,9,7,8,8,GuE,4)
r3h.ZIndex=3
local edd=X2U(pAb,"High · 14ms",22,0,84,22,12,TGg,vuO)
edd.ZIndex=3

local J2Q=598
local TE5=h8S(QkM,16,38,J2Q,5,Alq,3)
TE5.ZIndex=2
local fK7=h8S(TE5,0,0,1,5,GuE,3)
fK7.ZIndex=2
local VgO={}
for KoP=1,4 do
local mHw=(KoP-1)/3
local QxR=math.round(mHw*J2Q)-1
local yCw=h8S(TE5,math.clamp(QxR,0,J2Q-2),-2,2,9,FoQ,1)
yCw.ZIndex=2
VgO[KoP]=yCw
end
local iMW=h8S(TE5,-6,-4,13,13,KgR,99,0)
iMW.AnchorPoint=Vector2.new(0.5,0.5)
iMW.BackgroundTransparency=1
iMW.ZIndex=2
local gT9=Instance.new("UIStroke")
gT9.Thickness=2
gT9.Color=KgR
gT9.Transparency=1
gT9.Parent=iMW
local tbV=h8S(TE5,-6,-4,13,13,TGg,7,2)
tbV.ZIndex=3
QqD.symbols[TE5]=QkM
QqD.symbols[fK7]=TE5
QqD.symbols[tbV]=QkM
QqD.symbols[tbV:FindFirstChildOfClass("UIStroke")]=tbV
local oMX=h8S(QkM,10,29,610,24,nil,0,0,"TextButton")
oMX.Name="ThinkEffortSlider"
oMX.Selectable=true
oMX.ZIndex=4
QqD.smallInputs=QqD.smallInputs or c9A()
QqD.smallInputs[oMX]=24
local function KOU(J3E)
local cEU=kHv[math.clamp(math.floor(J3E+0.5),1,4)]
Xgl.ThinkDepth=cEU.depth
Xgl.ThinkBudgetMs=cEU.budget
QqD.saveControls()
hwN()
end
local elA=false
local function Iaq(nfb)
local VUx=math.clamp((nfb-TE5.AbsolutePosition.X)/math.max(TE5.AbsoluteSize.X,1),0,1)
local uws=math.floor(VUx*3+0.5)+1
if kHv[uws].depth~=Xgl.ThinkDepth or kHv[uws].budget~=Xgl.ThinkBudgetMs then
KOU(uws)
end
end
oMX.InputBegan:Connect(function(N0W)
if N0W.UserInputType==Enum.UserInputType.MouseButton1 or N0W.UserInputType==Enum.UserInputType.Touch then
elA=true
Iaq(N0W.Position.X)
end
end)
W1w(z4p.input.InputChanged:Connect(function(zCm)
if elA and(zCm.UserInputType==Enum.UserInputType.MouseMovement or zCm.UserInputType==Enum.UserInputType.Touch)then
Iaq(zCm.Position.X)
end
end))
W1w(z4p.input.InputEnded:Connect(function(vbk)
if elA and(vbk.UserInputType==Enum.UserInputType.MouseButton1 or vbk.UserInputType==Enum.UserInputType.Touch)then
elA=false
end
end))
QqD.steps[oMX]=function(i5t)KOU((tonumber(Xgl.ThinkDepth)or 3)+i5t)end
local function NST(yH8)
if QqD.reduced()or not aqq then return end

zYZ.Position=UDim2.new(0,-190,0,-12)
zYZ.BackgroundTransparency=0.08
local HyK=Qzo:Create(zYZ,TweenInfo.new(0.58,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Position=UDim2.new(0,itt.Size.X.Offset+40,0,-12),
BackgroundTransparency=1,
})
HyK:Play()

if xil then
xil.Color=KgR
xil.Thickness=2.6
Qzo:Create(xil,TweenInfo.new(0.65,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=m6O("786428"),
Thickness=2,
}):Play()
end

pL0.Scale=1
local iZJ=Qzo:Create(pL0,TweenInfo.new(0.14,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.09})
iZJ:Play()
iZJ.Completed:Once(function()
Qzo:Create(pL0,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
end)

iMW.Position=UDim2.fromOffset(yH8,2.5)
iMW.Size=UDim2.fromOffset(13,13)
gT9.Transparency=0.15
Qzo:Create(iMW,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Size=UDim2.fromOffset(38,38),
}):Play()
Qzo:Create(gT9,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Transparency=1,
}):Play()
end
local Kxl,eUH
table.insert(e02,function()
local NRm=math.clamp(math.floor((tonumber(Xgl.ThinkDepth)or 3)+0.5),1,4)
local G2k=math.clamp(tonumber(Xgl.ThinkBudgetMs)or kHv[NRm].budget,4,20)
local xgm=NRm..":"..G2k
if xgm==Kxl then return end
local rne=eUH
local Byh=Kxl==nil
local udQ=(not Byh and aqq and not QqD.reduced())and 0.18 or 0
Kxl,eUH=xgm,NRm
local Ac5=kHv[NRm]
local RW4=(NRm-1)/3
local ehF=math.round(RW4*TE5.Size.X.Offset)
zvS(fK7,udQ,{Size=UDim2.fromOffset(math.max(1,ehF),5),BackgroundColor3=Ac5.color})
zvS(tbV,udQ,{Position=UDim2.fromOffset(ehF-6,-4)})
Kee.set(r3h,"BackgroundColor3",Ac5.color)
Kee.set(pAb,"BackgroundColor3",NRm==4 and m6O("3A3014")or m6O("17483B"))
for qzy,Ubl in ipairs(dkE:GetDescendants())do
if Ubl:IsA("UIStroke")then Kee.set(Ubl,"Color",Ac5.color)
elseif Ubl:IsA("Frame")and Ubl.BackgroundTransparency<1 then Kee.set(Ubl,"BackgroundColor3",Ac5.color)end
end
edd.Text=("%s · %dms"):format(Ac5.label,G2k)
BY0.Text=Ac5.desc
if NRm==4 and rne and rne<4 then
NST(ehF)
elseif NRm<4 and xil then
if udQ>0 then
Qzo:Create(xil,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=Alq,
Thickness=2,
}):Play()
else
xil.Color=Alq
xil.Thickness=2
end
end
end)
QqD.thinkBar,QqD.thinkFxClip,QqD.thinkTrack,QqD.thinkPill,QqD.thinkMeta,QqD.thinkHit,QqD.thinkTicks=
QkM,itt,TE5,pAb,BY0,oMX,VgO
QqD.panels=QqD.panels or{}

local B59=h8S(DYs,-3,223,636,269,nil,0,0,"CanvasGroup")
local Fui=Qtg(B59,3,4,321,260,"Floor routine","list-checks",Kqd)
local o8t=QHE(Fui,36,FoQ)
X2U(o8t,"Play mode",10,0,130,36,15,TGg)
local pPB=h8S(o8t,Fui.w-166,5,158,26,Alq,8,1,"TextButton")
pPB.Name="AdvancedPlayMode"
local GsN=h8S(pPB,9,8,9,9,GuE,5)
local wGP=X2U(pPB,"Extractor",24,0,112,26,12,TGg,LEe)
wGP.TextScaled=true
U6E("UITextSizeConstraint",wGP,{MinTextSize=9,MaxTextSize=12})
local JjO=oGe(pPB,138,7,AkL)
sQR(pPB,function()u8I(pPB,JjO)end)
do
local Bf2
table.insert(e02,function()
local dkG=Xgl.PlayMode or"Extractor"
if dkG==Bf2 then return end
Bf2=dkG
local BJb=qvd(dkG)
EcB.Text=BJb.label or BJb.id
wGP.Text=BJb.label or BJb.id
Kee.set(wuS,"BackgroundColor3",BJb.color)
Kee.set(GsN,"BackgroundColor3",BJb.color)
for rCE,pik in pairs(pSy)do
local I3o=rCE==BJb.id
pik.check.Visible=I3o
Kee.set(pik.btn,"BackgroundColor3",I3o and FoQ or eKZ)
end
end)
end
for KGy,rOp in ipairs({{"Pick up items","Items"},{"Use items","UseItems"},{"Deliver presents","Presents"},{"Open presents","OpenPresents"},{"Use ability","UseAbility"},
{"Low power · 3D off","TrueAFK"},{"Yield to stronger toons","Yield"},{"Hand off chasers","Handoff"},
{"Keep Glisten company","Glisten"},{"Shop after teammate buys","Shop"},{"Vote on cards","CardVote"},{"Prefer Fresh Legs","PreferFreshLegs"}})do SL1(Fui,rOp[1],rOp[2])end
local A3l=Qtg(B59,337,4,296,260,"Live feed","radio",GuE)
local function x11(FQK,cwm,YDN)
local uIC=QHE(A3l,30,FoQ)
TTo(uIC,cwm,8,7,16,YDN);X2U(uIC,FQK,32,0,91,30,14,AkL)
return X2U(uIC,"-",117,0,A3l.w-129,30,15,TGg,LEe,Enum.TextXAlignment.Right)
end
local zBZ=x11("Floor","layers",UXn)
local cc3=x11("Machines","cpu",KgR)
local RJC=x11("Stamina","battery-charging",GuE)
local fx1=x11("Twisteds","ghost",Kqd)
local CCj=QHE(A3l,49,nil)
local deG=X2U(CCj,"Idle",3,0,A3l.w-7,22,16,GuE)
local UrO=X2U(CCj,"",3,23,A3l.w-7,22,13,AkL)

local function k8F(mln,fox,kZj,gFV,EHS,x2O)
return Qtg(mln,0,0,309,415,fox,kZj,x2O),Qtg(mln,321,0,309,415,gFV,EHS,x2O)
end

;(function()
local gZD,A3x=k8F(G3n.Trinkets,"Movement","gem","Triggered","zap",KgR)
gZD.toggleHeight,A3x.toggleHeight=64,64
local y2Y=U6P.trinkets
local function dBw(k9Z,iEo,PkG,JDk)
local m8j=SL1(k9Z,iEo,"Tr"..PkG,JDk)
local ZiI=X2U(m8j,"",147,6,79,23,13,GuE,LEe,Enum.TextXAlignment.Right)
QqD.fitLabel(ZiI)
table.insert(e02,function()
if Hyx~="Trinkets"then return end
local TNs=y2Y.native[PkG]and"Equipped"or(Xgl["Tr"..PkG]and(y2Y.active[PkG]and"Active"or"Waiting")or"")
if ZiI.Text~=TNs then ZiI.Text=TNs end
end)
end
dBw(gZD,"Pink Bow","PinkBow","Run +7.5%")
dBw(gZD,"Speedy Shoes","SpeedShoes","Walk and run +5%")
dBw(gZD,"Dog Plush","DogPlush","Walk +10%")
dBw(gZD,"Clown Horn","ClownHorn","Odd floors · both +10%")
dBw(gZD,"Ribbon Spool","RibbonSpool","Even floors · both +10%")
dBw(A3x,"Vanity Mirror","VanityMirror","Panic · run +30%")
dBw(A3x,"Alarm","Alarm","Panic starts · both +25% for 10s")
dBw(A3x,"Pull Toy","PullToy","Floor starts · both +25% for 10s")
dBw(A3x,"Bone","Bone","Pickup · both +25% for 4s · cap 40")
local EB0=QHE(A3x,64,Alq)
X2U(EB0,"Extra speed",12,5,250,22,15,AkL)
local Wca=X2U(EB0,"",12,28,260,28,17,GuE,LEe)
QqD.fitLabel(Wca)
table.insert(e02,function()
if Hyx=="Trinkets"then
Wca.Text=("Walk +%.1f%%    Run +%.1f%%"):format((y2Y.walk-1)*100,(y2Y.run-1)*100)
end
end)
end)()
QqD.smallInputs=QqD.smallInputs or c9A()
local a0P={}
local function bd4(Mc7,gmF)
local L08=a0P[Mc7]
return math.clamp(L08[1]+math.round((gmF-L08[1])/L08[3])*L08[3],L08[1],L08[2])
end
local function CTW(Tic,JXF)
local UXV=math.clamp((JXF-Tic.bar.AbsolutePosition.X)/math.max(Tic.bar.AbsoluteSize.X,1),0,1)
if Tic.channel then Kee.channel(Tic.channel,UXV);return end
Xgl[Tic.key]=bd4(Tic.key,Tic.low+UXV*(Tic.high-Tic.low));QqD.saveControls();hwN()
end
local function Pxi(v2L,Erx,Gny,FMW,khw,ahL,sm0)
a0P[Gny]={FMW,khw,ahL}
local PQW=QHE(v2L,62,FoQ)
QqD.register(v2L,PQW,Erx,Gny,("Range · %d to %d%s"):format(FMW,khw,sm0),nil,sm0)
X2U(PQW,Erx,10,1,v2L.w-99,28,15)
local vQK=X2U(PQW,"",v2L.w-84,1,73,28,15,KgR,vuO,Enum.TextXAlignment.Right)
local c41=v2L.w-34
local yqF=h8S(PQW,16,41,c41,5,Alq,3)
local VBa=h8S(yqF,0,0,1,5,KgR,3)
QqD.symbols[yqF]=PQW
QqD.symbols[VBa]=yqF
local has=h8S(yqF,0,-4,13,13,TGg,7,2)
QqD.symbols[has]=PQW


QqD.symbols[has:FindFirstChildOfClass("UIStroke")]=has
local kJb=h8S(PQW,7,29,v2L.w-15,32,nil,0,0,"TextButton")
QqD.smallInputs[kJb]=32
kJb.Name="Slider"..Gny
kJb.Selectable=true
QqD.steps[kJb]=function(Mgc)
Xgl[Gny]=bd4(Gny,Xgl[Gny]+Mgc*ahL)
QqD.saveControls()
hwN()
end
kJb.InputBegan:Connect(function(jaV)
if QqD.gestureBusy()then return end
if jaV.UserInputType==Enum.UserInputType.MouseButton1 or jaV.UserInputType==Enum.UserInputType.Touch then
xuV={key=Gny,bar=yqF,low=FMW,high=khw,input=jaV}


if jaV.UserInputType==Enum.UserInputType.Touch then
xuV.start=Vector2.new(jaV.Position.X,jaV.Position.Y)
else CTW(xuV,jaV.Position.X)end
end
end)
local NiM
table.insert(e02,function()
if NiM==Xgl[Gny]then return end
NiM=Xgl[Gny]
local tyh=math.round(c41*math.clamp((Xgl[Gny]-FMW)/(khw-FMW),0,1))
VBa.Size=UDim2.fromOffset(tyh,5);has.Position=UDim2.fromOffset(tyh-6,-4)
vQK.Text=tostring(Xgl[Gny])..sm0
end)
end
local UBs,ehg=k8F(G3n.Tuning,"Evasion","shield","Machines","cpu",Kqd)
Pxi(UBs,"Flee range","FleeRange",15,70,1," st")
Pxi(UBs,"Machine avoid range","GenAvoidRange",20,90,1," st")
Pxi(UBs,"Stamina reserve","StaminaReserve",0,100,5,"")
Pxi(UBs,"Think depth","ThinkDepth",1,4,1,"")
Pxi(UBs,"Think time budget","ThinkBudgetMs",4,20,1," ms")
SL1(UBs,"Infinite Stamina","SprintBoost")
SL1(UBs,"Manual noclip","ManualNoclip")
SL1(UBs,"Auto Box (Bobette)","AutoBox")
do
local iY7=h8S(vXI,0,0,108,46,eKZ,13,2,"TextButton")
iY7.Name="SprintBoost"
iY7.AnchorPoint=Vector2.new(1,0.5)
iY7.Position=UDim2.new(1,-12,0.42,0)
iY7.Visible=false
local sst=X2U(iY7,"Infinite Stamina\nOFF",4,2,100,42,13,TGg,LEe,Enum.TextXAlignment.Center)
sst.TextScaled=true
U6E("UITextSizeConstraint",sst,{MinTextSize=10,MaxTextSize=13})
iY7.Activated:Connect(U6P.touch)
U6P.refreshTouch=function()
local ffI=Xgl.SprintBoost and z4p.input.TouchEnabled and not aqq
if iY7.Visible~=ffI then iY7.Visible=ffI end
if ffI then
local Uu5=U6P.touchActive()
local JAO="Infinite Stamina\n"..(Uu5 and"ON"or"OFF")
if sst.Text~=JAO then
sst.Text=JAO
Kee.set(sst,"TextColor3",Uu5 and Alq or TGg)
Kee.set(iY7,"BackgroundColor3",Uu5 and GuE or eKZ)
end
end
end
end
SL1(ehg,"Solo Auto","SoloAuto")
SL1(ehg,"Solo Auto noclip","Noclip")


local function ICZ(kzj)
Kee.fixed=true
local tMU=QHE(kzj,36,Alq,"TextButton")
tMU.Name="MachineMove"
tMU.Active,tMU.Selectable,tMU.Interactable=false,false,false
local eGn=kzj.w-9
local fpf=h8S(tMU,4,6,eGn,24,m6O("FFD447"),2,1)
fpf.Name,fpf.Rotation="CautionTape",-1.8

local V9g=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.37,1),
NumberSequenceKeypoint.new(0.39,0),NumberSequenceKeypoint.new(0.61,0),
NumberSequenceKeypoint.new(0.63,1),NumberSequenceKeypoint.new(1,1),
})
for CxY=0,2 do
local Zj9=CxY*15
for RtK,uaK in ipairs({Zj9,eGn-Zj9-24})do
local xGU=h8S(fpf,uaK,0,24,24,Alq)
U6E("UIGradient",xGU,{Rotation=20,Transparency=V9g})
end
end
local Yzg=X2U(fpf,"Move while extracting",58,0,eGn-116,24,15,Alq,LEe,Enum.TextXAlignment.Center)
Yzg.TextScaled=true
U6E("UITextSizeConstraint",Yzg,{MinTextSize=10,MaxTextSize=15})
Kee.fixed=false
end
Pxi(ehg,"Gold hit rate","GoldRate",0,100,5,"%")
Pxi(ehg,"Yield distance","YieldRange",4,30,1," st")
Pxi(ehg,"Item detour","ItemDetour",0,120,5," st")

local tlV,gUm=k8F(G3n.Assist,"Minigames","zap","Alerts","bell",KgR)
SL1(tlV,"Auto skill check","AutoSkillCheck");SL1(tlV,"Auto treadmill","AutoTreadmill")
SL1(tlV,"Auto Barnaby","AutoBarnaby");SL1(tlV,"Close Vee ads","CloseAds")
SL1(gUm,"Twisted alerts","MonsterAlerts")
SL1(gUm,"Lock In","LockIn")
do
local function yzo(YX3,nM0)
local WjR=X2U(QHE(YX3,72),nM0,9,1,YX3.w-19,70,14,AkL)
WjR.TextWrapped=true
end
yzo(tlV,"Assists work with the farm paused. Typing pauses input.")
yzo(gUm,"Show warnings and introduce Twisteds on each floor.")
local LMT=QHE(gUm,42,FoQ,"TextButton")
TTo(LMT,"bell",10,10,21,KgR)
X2U(LMT,"Notification settings  ›",40,0,230,42,15)
sQR(LMT,function()rPl("Interface");QqD.showAlerts(LMT)end)
end

local function KsE(pk7,sY7,sgV,mxo,VQO)
local yhS=h8S(pk7,sY7,sgV,mxo,32,Alq,6,0,"TextBox")
QqD.smallInputs[yhS]=32
if yhS.Focused then
yhS.Focused:Connect(function()
QqD.endGesture()
QqD.cancelBinding()
end)
end
yhS.Selectable=true
yhS.ClearTextOnFocus=false;yhS.Font=vuO;Kee.set(yhS,"TextColor3",TGg);yhS.TextSize=15;yhS.Text=VQO
return yhS
end
local Vd7,WIK=k8F(G3n.Visuals,"Overlays","eye","Colors","palette",zhk)
Vd7.gap,Vd7.toggleHeight=3,32
table.insert(e02,function()z4p.setFullbright(Xgl.Fullbright)end)
SL1(Vd7,"Fullbright / No Fog","Fullbright")
for K0a,WGB in ipairs({{"Enable ESP","ESP"},{"Twisteds","EspMonsters"},{"Vision rings (est.)","EspVision"},
{"Machines","EspGens"},{"Items","EspItems"},{"Tape supplies","EspTapeSupplies"},
{"Christmas","EspChristmas"},{"Toons","EspToons"},{"Labels","EspLabels"}})do SL1(Vd7,WGB[1],WGB[2])end
for fxA,fz9 in ipairs({{"Twisteds","ColMonster"},{"Chasing","ColChase"},{"Machines","ColGen"},{"Items","ColItem"},
{"Tape supplies","ColTapeSupplies"},{"Christmas","ColChristmas"},{"Toons","ColToon"}})do
local uTL,aYr=fz9[1],fz9[2]
local il6=QHE(WIK,44,FoQ)
QqD.register(WIK,il6,uTL.." color",aYr,"Enter a six-digit hex color under Visuals.")
local wt5=h8S(il6,10,12,20,20,nil,6,1);Kee.bindings[wt5]=nil;wt5.BackgroundTransparency=0;X2U(il6,uTL,40,0,117,44,15)
local aKv=KsE(il6,WIK.w-98,8,85,"")
QqD.revert[aKv]=function()aKv.Text="#"..Xgl[aYr]:ToHex():upper()end
aKv.FocusLost:Connect(function()
local WiA=aKv.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if WiA then Xgl[aYr]=m6O(WiA);QqD.saveControls()else Ym1("Colors","Enter six hex digits, like #92E6B8.")end
aKv.Text="#"..Xgl[aYr]:ToHex():upper();hwN()
end)
local jsY
table.insert(e02,function()
if jsY==Xgl[aYr]or aKv:IsFocused()then return end
jsY=Xgl[aYr]
wt5.BackgroundColor3=jsY
aKv.Text="#"..jsY:ToHex():upper()
end)
end



local LN9=h8S(vXI,0,0,0,0)
LN9.Name="Bulletins"
LN9.Visible=false
LN9.ZIndex=15
LN9.Size=UDim2.fromScale(1,1)
do
local QVM,yjY={},{}
local hWN=false
local function s8C()
local osg,r9Q=vXI.AbsoluteSize,QqD.values
local OPG=not aqq and QqD.manual and QqD.manual.alertCorner
local mUf=OPG and MJG or vXI
if LN9.Parent~=mUf then LN9.Parent=mUf end
local eqk=r9Q.Position:find("left",1,true)~=nil
local WSV=r9Q.Position:find("Top",1,true)~=nil
local kqZ=math.max(1,math.min(r9Q.Width,osg.X-24))
local t0T,T1E=12,osg.Y-6


local Nta=QqD.alertGuard
if Nta then
local vd1=Nta.AbsolutePosition-vXI.AbsolutePosition
local l7c=Nta.AbsoluteSize
local Xze=osg.X-vd1.X-l7c.X
if(eqk and vd1.X or Xze)<kqZ+24 then
if math.max(vd1.X,Xze)>=268 then
eqk=vd1.X>=Xze
kqZ=math.min(kqZ,math.floor(math.max(vd1.X,Xze))-24)
else
local bke=osg.Y-vd1.Y-l7c.Y
WSV=vd1.Y>=bke
T1E=math.max(46,math.floor(math.max(vd1.Y,bke))-6)
end
end
end

if WSV and(eqk or osg.X-kqZ<74)and not aqq then t0T=66 end
if OPG and#QVM>0 then
local x21=0
for Io8=1,#QVM do
local kgh=yjY[Io8]
if kgh then x21+=math.max(62,42+kgh.body.AbsoluteSize.Y)+9 end
end
eqk,WSV,t0T,T1E=OPG(osg,eqk,WSV,kqZ,math.max(62,x21-9))
end
for bcz,ejX in ipairs(yjY)do
local hHA=QVM[bcz]
if not hHA then ejX.box.Visible=false;continue end
local w2e=math.max(62,42+ejX.body.AbsoluteSize.Y)
local diG=t0T+w2e<=T1E or bcz==1
ejX.box.Visible=diG
ejX.box.Size=UDim2.fromOffset(kqZ,math.min(w2e,math.max(1,T1E-t0T)))
ejX.box.Position=UDim2.new(eqk and 0 or 1,eqk and 12 or-kqZ-12,WSV and 0 or 1,WSV and t0T or-t0T)
ejX.box.AnchorPoint=Vector2.new(0,WSV and 0 or 1)
t0T+=w2e+9
end
end
QqD.layoutAlerts=s8C
local function mwC()
local sF5=h8S(LN9,0,0,320,64,eKZ,10,1,"CanvasGroup")
sF5.Name="Bulletin"
sF5.Active=true
sF5.ClipsDescendants=true
local VjE=h8S(sF5,9,11,4,16,GuE,2)
local kcY=X2U(sF5,"",22,5,260,26,17,GuE,y8c)
kcY.Size=UDim2.new(1,-54,0,26)
local c4P=X2U(sF5,"",12,32,296,18,14,TGg)
c4P.Size=UDim2.new(1,-24,0,18)
c4P.AutomaticSize=Enum.AutomaticSize.Y
c4P.TextWrapped=true
c4P.TextTruncate=Enum.TextTruncate.None
c4P:GetPropertyChangedSignal("AbsoluteSize"):Connect(s8C)
local IFB=h8S(sF5,0,0,32,32,nil,0,0,"TextButton")
IFB.Name="DismissBulletin"
IFB.Position=UDim2.new(1,-32,0,0)
X2U(IFB,"×",0,0,32,32,20,AkL,LEe,Enum.TextXAlignment.Center)
local FO0={box=sF5,title=kcY,body=c4P,stripe=VjE}
sQR(IFB,function()if FO0.message then QqD.dismiss(FO0.message)end end)
return FO0
end
local function UG0()
while#yjY<#QVM do table.insert(yjY,mwC())end
for UNl,bIu in ipairs(yjY)do
local cnH=QVM[UNl]
if cnH and cnH~=bIu.message then
bIu.title.Text,bIu.body.Text=cnH.title,cnH.body
Kee.set(bIu.stripe,"BackgroundColor3",cnH.category=="Threat"and Kqd or GuE)
if UNl==1 then
zvS(bIu.box,0,{GroupTransparency=0.8})
zvS(bIu.box,0.14,{GroupTransparency=0})
else zvS(bIu.box,0,{GroupTransparency=0})end
end
bIu.message=cnH
end
LN9.Visible=#QVM>0 and not hWN
s8C()
end
local function SRQ(Kf1)
local XNF=table.remove(QVM,Kf1)
if XNF.job then pcall(task.cancel,XNF.job);XNF.job=nil end
end
function QqD.dismiss(nO3)
local IIq=table.find(QVM,nO3)
if IIq then SRQ(IIq);UG0()end
end
local function lOq(O7l)
local Enk=QqD.values.Alerts

return not O7l or Enk=="All"or(Enk=="Threats"and O7l=="Threat")
end
function QqD.arrangeAlerts()
for PHb=#QVM,1,-1 do
if not lOq(QVM[PHb].category)then SRQ(PHb)end
end
while#QVM>QqD.values.Stack do SRQ(#QVM)end
UG0()
end
function QqD.stopAlerts()
while#QVM>0 do SRQ(#QVM)end
end
function QqD.overAlert(aXT,yJT)
if not LN9.Visible then return false end
for Hhx,SVs in ipairs(yjY)do
local Rw8,TXV=SVs.box.AbsolutePosition,SVs.box.AbsoluteSize
if SVs.box.Visible and aXT>=Rw8.X and aXT<=Rw8.X+TXV.X and yJT>=Rw8.Y and yJT<=Rw8.Y+TXV.Y then return true end
end
return false
end
W1w(vXI:GetPropertyChangedSignal("AbsoluteSize"):Connect(s8C))
local function QAh(d3l)
if hWN then return end
d3l.job=task.delay(QqD.values.Duration,function()
d3l.job=nil
if iQW then QqD.dismiss(d3l)end
end)
end
function QqD.wheelAlerts(NoW)
if hWN==NoW then return end
hWN=NoW
for uIw,yae in ipairs(QVM)do
if yae.job then pcall(task.cancel,yae.job);yae.job=nil end
QAh(yae)
end
LN9.Visible=not NoW and#QVM>0
if LN9.Visible then s8C()end
end
Ym1=function(b5X,D3a,kCa)
if not iQW or not lOq(kCa)then return end
if kCa=="Threat"then QqD.chime(false)end
local xzh={title=tostring(b5X),body=tostring(D3a),category=kCa}
for l8K=#QVM,1,-1 do
local r01=QVM[l8K]
if r01.title==xzh.title and r01.body==xzh.body then SRQ(l8K)end
end
table.insert(QVM,1,xzh)
if#QVM>QqD.values.Stack then SRQ(#QVM)end
QAh(xzh)
UG0()
end
end
local L0U,Wvw=k8F(G3n.Twisteds,"On this floor","radar","Field guide","book-open",UXn)
local function WbM(zGs,qus,Wsx,DFi,d8D)
local nAy=QHE(zGs,36,FoQ,"TextButton")
if zGs==Wvw or zGs==L0U then
X2U(nAy,qus,10,0,zGs.w-47,36,15)
X2U(nAy,"›",zGs.w-32,0,25,36,18,DFi,LEe,Enum.TextXAlignment.Center)
else
TTo(nAy,Wsx,9,9,18,DFi)
X2U(nAy,qus,37,0,zGs.w-47,36,15)
end
sQR(nAy,d8D)
return nAy
end

local PFf=KsE(Wvw.body.Parent,13,51,Wvw.w-2,"")
PFf.PlaceholderText="Find a Twisted…"
Kee.set(PFf,"PlaceholderColor3",AkL)
PFf.TextXAlignment=Enum.TextXAlignment.Left
U6E("UIPadding",PFf,{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)})
Wvw.body.Position=UDim2.fromOffset(9,89)
Wvw.body.Size=UDim2.fromOffset(291,318)
local imr={}
for Vyt in pairs(WrA)do table.insert(imr,Vyt)end
table.sort(imr)
local function qu1(bY7)
return(bY7:lower():gsub("^%s*twisted%s+",""):gsub("monster%s*$",""):gsub("%s+and%s+",""):gsub("[%s&]",""))
end
local e0L={}
for ooL,YkC in ipairs(imr)do
local qug=WrA[YkC].label or YkC:gsub("Monster$","")
local b64=WbM(Wvw,qug,"book-open",UXn,function()Ym1(qug,WrA[YkC].note)end)
local nsW=qu1(YkC)
if YkC=="BlueBobette"then nsW..=" experimentalbobette experimentaltwistedbobette hm-001-ex-01"end
table.insert(e0L,{name=qu1(qug),alias=nsW,button=b64})
end
local z7L=X2U(Wvw.body,"No matching Twisteds",10,0,Wvw.w-20,36,15,AkL)
z7L.Visible=false
PFf:GetPropertyChangedSignal("Text"):Connect(function()
local YC9=qu1(PFf.Text)
local byP=0
for ftJ,xh1 in ipairs(e0L)do
local H0j=YC9==""or xh1.name:find(YC9,1,true)~=nil or xh1.alias:find(YC9,1,true)~=nil
if xh1.visible~=H0j then xh1.button.Visible=H0j;xh1.visible=H0j end
if H0j then
if xh1.y~=byP then
xh1.y=byP
xh1.button.Position=UDim2.fromOffset(1,byP+1)
end
byP+=42
end
end
z7L.Visible=byP==0
Wvw.body.CanvasPosition=Vector2.zero
Wvw.body.CanvasSize=UDim2.fromOffset(0,byP)
end)
local function XGR(Nzn)
QqD.releaseFeedback(Nzn.body)
Nzn.body:ClearAllChildren();Nzn.y=0;Nzn.body.CanvasPosition=Vector2.zero
end
local GFF
local function kZ7(ITy)
local MU7,zDh,aQf={},{},{}
for fn4,loS in ipairs(ITy.list)do
aQf[loS.p.name]=(aQf[loS.p.name]or 0)+1
if not zDh[loS.p.name]then table.insert(MU7,loS.p.name)end
zDh[loS.p.name]=loS.p.note or""
end
table.sort(MU7)
for oC3,qKL in ipairs(MU7)do
if aQf[qKL]>1 then
local KJP=qKL.." ×"..aQf[qKL]
MU7[oC3],zDh[KJP]=KJP,zDh[qKL]
end
end
local MAm=table.concat(MU7,"|")..(ITy.loading and"?"or"")
if GFF==MAm then return end
GFF=MAm;XGR(L0U)
if ITy.loading or#MU7==0 then
X2U(QHE(L0U,34,FoQ),ITy.loading and"Waiting for rig data…"or"No Twisteds",10,0,260,34,15,AkL)
end
for qwI,KV7 in ipairs(MU7)do WbM(L0U,KV7,"ghost",UXn,function()Ym1(KV7,zDh[KV7])end)end
end

local UHQ,imI=k8F(G3n.Settings,"Controls","keyboard","Profiles","save",tQD)
UHQ.body:GetPropertyChangedSignal("CanvasPosition"):Connect(QqD.cancelBinding)
for LJt,dZg in ipairs({{"Farm key","autokey"},{"Menu key","menukey"}})do
local ni0,Zou=dZg[1],dZg[2]
local uFd=QHE(UHQ,38,FoQ,"TextButton")
QqD.register(UHQ,uFd,ni0,Zou,"Choose a key in Settings. Escape cancels.")
X2U(uFd,ni0,10,0,139,38,15)
local IXV=X2U(uFd,"",143,0,UHQ.w-154,38,15,tQD,vuO,Enum.TextXAlignment.Right)
QqD.keyButtons[uFd]=true
sQR(uFd,function()
if z4p.profileOpen and z4p.profileOpen()then return end
vFh=vFh~=Zou and Zou or nil
hwN()
end)
table.insert(e02,function()
local r7u=vFh==Zou and(hc9.TouchEnabled and not hc9.KeyboardEnabled and"Use keyboard"or"Press a key")or JFq[Zou].Name
if IXV.Text~=r7u then IXV.Text=r7u end
end)
end
SL1(UHQ,"Record diagnostics","RecordDiagnostics")

;(function()
local XfU=h8S(bKf,0,17,36,36,GuE,10,2,"TextButton")
XfU.Name="ThemeSettings"
QqD.hintNames[XfU]="Themes and colors"
TTo(XfU,"paint-roller",7,7,22,Alq)
Kee.shortcut=XfU
local yQy=QHE(UHQ,48,FoQ,"TextButton")
TTo(yQy,"palette",10,13,22,GuE)
X2U(yQy,"Themes",40,0,92,48,18,TGg,y8c)
local Auv=X2U(yQy,"",114,0,137,48,15,GuE,LEe,Enum.TextXAlignment.Right)
Auv.TextScaled=true
QqD.fit[Auv]=U6E("UITextSizeConstraint",Auv,{MinTextSize=10,MaxTextSize=Auv.TextSize})
TTo(yQy,"chevron-right",254,15,18,AkL)

local function JYn(CKM)
Kee.bindings[CKM]=nil
return CKM
end
local uvM=h8S(Fwk,0,73,0,0,PsU,14,0,"CanvasGroup")
uvM.Name="ThemeEditor"
uvM.Size=UDim2.new(1,0,1,-73)
uvM.ZIndex=12
uvM.Active,uvM.Visible=true,false
local BrP=h8S(uvM,0,0,630,415)
BrP.Position=UDim2.new(.5,-315,.5,-208)
TTo(BrP,"palette",2,10,26,GuE)
local SNP=X2U(BrP,"Settings  /  Themes",39,0,315,45,25,TGg,y8c)
local VhE=U6E("ScrollingFrame",BrP,{
Name="PresetList",Position=UDim2.fromOffset(0,53),Size=UDim2.fromOffset(205,362),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=AkL,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,#Kee.order*45+3)})
local ALm=h8S(VhE,194,12,4,20,GuE,2)
ALm.Name="ThemeCursor"
local fie=JYn(h8S(BrP,349,2,42,41,eKZ,11,1))
local uX6,olJ=TTo(fie,Kee.symbol(),8,7,26,Alq)
local DXf=h8S(BrP,410,2,101,41,FoQ,10,1,"TextButton")
local h0p=X2U(DXf,"Reset",0,0,101,41,17,TGg,LEe,Enum.TextXAlignment.Center)
local skH=h8S(BrP,520,2,110,41,GuE,10,1,"TextButton")
local o7j=X2U(skH,"Done",0,0,110,41,18,Alq,LEe,Enum.TextXAlignment.Center)
local kX1,DgC,tjS={},{},{}
local mH1=7
local UVV,ENa=false,nil
local function ZTp()
if ENa then ENa=nil;h0p.Text="Reset"end
end
function QqD.savePalette()
if not UVV then return end

UVV=false
Kee.save()
end
local ErK=h8S(BrP,212,55,418,359,eKZ,13,2)
QqD.editor={presets=kX1,panel=BrP,layer=uvM,picker=VhE,right=ErK,heading=SNP,emblem=fie,
reset=DXf,done=skH,fit=U6E("UIScale",BrP,{Scale=1})}
BrP.AnchorPoint=Vector2.new(0.5,0.5)
BrP.Position=UDim2.fromScale(0.5,0.5)
local GU0=JYn(h8S(ErK,14,12,40,40,GuE,9,2))
local jic=X2U(ErK,"",65,9,202,45,21,TGg,y8c)
local nxO=KsE(ErK,271,12,133,"")
nxO.Size=UDim2.fromOffset(133,40)
QqD.smallInputs[nxO],QqD.smallInputs[DXf],QqD.smallInputs[skH]=42,42,42
nxO.TextSize=18
local function pne()
local mGJ=nxO.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if mGJ and mGJ:upper()~=Kee.colors()[mH1]then
ZTp()
Kee.edit(mH1,mGJ)
UVV=true;QqD.queueSave()
elseif not mGJ then
Ym1("Themes","Enter six hex digits, like #92E6B8.")
end
nxO.Text="#"..Kee.colors()[mH1]
end
QqD.revert[nxO]=function()nxO.Text="#"..Kee.colors()[mH1]end
nxO.FocusLost:Connect(pne)
for EyV,U9O in ipairs(Kee.order)do
local Pwj=JYn(h8S(VhE,2,2+(EyV-1)*45,189,40,eKZ,10,1,"TextButton"))
QqD.smallInputs[Pwj]=42
local aMC=JYn(X2U(Pwj,U9O,9,0,110,40,15,TGg))
local MT0={}
for CjI=1,3 do MT0[CjI]=JYn(h8S(Pwj,118+(CjI-1)*22,10,19,20,Alq,5,1))end
kX1[EyV]={button=Pwj,title=aMC,chips=MT0}
sQR(Pwj,function()
Ygf(uvM)
ZTp()
Kee.choose(U9O)
UVV=true;QqD.queueSave()
end)
end
for bDY,NVo in ipairs(Kee.roles)do
local wQJ=JYn(h8S(ErK,14+(bDY-1)%6*66,64+math.floor((bDY-1)/6)*48,60,42,Alq,8,1,"TextButton"))
wQJ.Name=NVo
QqD.hintNames[wQJ]=NVo
local fLI=JYn(h8S(wQJ,4,4,52,34,GuE,5))
local ilF=wQJ.FindFirstChildOfClass and wQJ:FindFirstChildOfClass("UIStroke")
if ilF then JYn(ilF)end
DgC[bDY]={tile=wQJ,patch=fLI,edge=ilF}
sQR(wQJ,function()
Ygf(uvM)
mH1=bDY
Kee.redraw()
end)
end
for FZ0,JTo in ipairs({"R","G","B"})do
local DLc=({Kqd,GuE,zhk})[FZ0]
local pTS=211+(FZ0-1)*47
local SLE=X2U(ErK,JTo,16,pTS,28,43,18,DLc,vuO)
local At7=h8S(ErK,54,pTS+18,279,7,Alq,4)
local UVN=h8S(At7,0,0,0,7,DLc,4)
local Mze=h8S(At7,-9,-6,19,19,TGg,10,2)
local kbI=JYn(Mze:FindFirstChildOfClass("UIStroke"))
local orI=X2U(ErK,"",354,pTS,46,43,18,TGg,vuO,Enum.TextXAlignment.Right)
tjS[FZ0]={value=orI,fill=JYn(UVN),knob=JYn(Mze),edge=kbI,caption=SLE,bar=At7,role=({8,7,10})[FZ0]}
local yZP=h8S(ErK,40,pTS,309,43,nil,0,0,"TextButton")
yZP.Name="Channel"..JTo
yZP.Selectable=true
QqD.steps[yZP]=function(SaY)
local eSq=Kee.colors()[mH1]
local gIw=tonumber(eSq:sub(FZ0*2-1,FZ0*2),16)
Kee.channel(FZ0,(gIw+SaY)/255)
end
yZP.InputBegan:Connect(function(Oqb)
if QqD.gestureBusy()then return end
if Oqb.UserInputType~=Enum.UserInputType.MouseButton1 and Oqb.UserInputType~=Enum.UserInputType.Touch then return end
Ygf(uvM)
xuV={input=Oqb,bar=At7,channel=FZ0}
CTW(xuV,Oqb.Position.X)
end)
end
function Kee.channel(mSR,gy4)
local N8H=Kee.colors()[mH1]
local YaW=mSR*2-1
local YTV=N8H:sub(1,YaW-1)..string.format("%02X",math.round(255*math.clamp(gy4,0,1)))..N8H:sub(YaW+2)
if YTV~=N8H then ZTp();Kee.edit(mH1,YTV);UVV=true;QqD.queueSave()end
end
local uvg,hrz=m6O("000000"),m6O("FFFFFF")
local function jV7(XVg)
return XVg<=0.04045 and XVg/12.92 or((XVg+0.055)/1.055)^2.4
end
local function Moq(JRY)
return 0.2126*jV7(JRY.R)+0.7152*jV7(JRY.G)+0.0722*jV7(JRY.B)+0.05
end
local function go6(uWd,EbS,yJo)
if not Kee.edited and not QqD.values.Contrast then return uWd end
local U2A,GuJ=Moq(uWd),Moq(EbS)
if math.max(U2A,GuJ)>=math.min(U2A,GuJ)*(yJo or 4.5)then return uWd end
return GuJ>0.229 and uvg or hrz
end
local vPj,g9O,AJu,w1o,yl5,aS1
function Kee.positionPreset(uPI,rAe)
local BDR=QqD.inPortrait and math.floor((uPI-1)/2)or uPI-1
local gRH=BDR*45
local LOX=194+(QqD.inPortrait and(uPI-1)%2*205 or 0)
Kee.glide(ALm,rAe,{Position=UDim2.fromOffset(LOX,12+gRH)})
local tnh,nSD=VhE.CanvasPosition.Y,VhE.Size.Y.Offset
if gRH<tnh or gRH+44>tnh+nSD then VhE.CanvasPosition=Vector2.new(0,math.max(0,gRH-math.floor(nSD/2)+22))end
end
function Kee.redraw(b3j)
local JhJ=Kee.edited and"Custom"or Kee.name
if vPj~=JhJ then Auv.Text=JhJ end
local ADS=vPj~=JhJ
local i5G=uvM.Visible and(ADS or mH1~=g9O)and not xuV and 0.24 or 0
if ADS then
olJ(Kee.symbol())
uX6.Rotation=-32
Kee.glide(uX6,i5G>0 and 0.34 or 0,{Rotation=0})
end
local YGh=Kee.values
local Gc8=go6(YGh[7],YGh[3],3)
local WMO,fn9=go6(YGh[5],YGh[3]),go6(YGh[1],Gc8)
SNP.TextColor3=go6(YGh[5],YGh[2])
h0p.TextColor3=go6(YGh[5],YGh[4])
skH.BackgroundColor3=Gc8
o7j.TextColor3=fn9
ALm.BackgroundColor3=go6(YGh[7],YGh[2],3)
jic.TextColor3=WMO
nxO.TextColor3=go6(YGh[5],YGh[1])
local BoR=ADS or Gc8~=AJu or YGh[3]~=w1o or WMO~=yl5 or fn9~=aS1
if BoR then
fie.BackgroundColor3=Gc8
if uX6.GetDescendants and(ADS or Gc8~=AJu or fn9~=aS1)then
for HCA,oiC in ipairs(uX6:GetDescendants())do
local Xgg=Kee.bindings[oiC]
if Xgg and QqD.symbols[oiC]==fie then Kee.refresh(oiC,Xgg)end
end
end
end
for Qf1,VVP in ipairs(kX1)do
local RZk=Kee.order[Qf1]
if BoR then
if ADS and RZk==JhJ then
Kee.positionPreset(Qf1,i5G)
end


VVP.button.BackgroundColor3=RZk==JhJ and Gc8 or YGh[3]
VVP.title.TextColor3=RZk==JhJ and fn9 or WMO
end

if not vPj or RZk=="Custom"then
local eKA=Kee.presets[RZk]or Kee.custom or Kee.colors()
for MOw,fB5 in ipairs({13,7,15})do
if not b3j or ADS or b3j==fB5 then VVP.chips[MOw].BackgroundColor3=m6O(eKA[fB5])end
end
end
end


local VKt=not b3j or ADS or mH1~=g9O or b3j==1 or b3j==3 or b3j==5
for e74,Uij in ipairs(DgC)do
if not VKt and e74~=b3j then continue end
if VKt and Uij.edge then
Uij.edge.Enabled=true
Uij.edge.Color=go6(e74==mH1 and YGh[5]or YGh[1],YGh[3],3)
Uij.edge.Thickness=e74==mH1 and 2 or 1
Uij.edge.Transparency=e74==mH1 and 0 or 0.35
end
if VKt then Uij.tile.BackgroundColor3=e74==mH1 and go6(YGh[5],YGh[1],3)or YGh[1]end
if ADS or(not b3j and Uij.patch.BackgroundColor3~=Kee.values[e74])or b3j==e74 then
Kee.glide(Uij.patch,i5G,{BackgroundColor3=Kee.values[e74]})
end
end
local WkX=Kee.colors()[mH1]
if not nxO:IsFocused()then nxO.Text="#"..WkX end
Kee.glide(GU0,i5G,{BackgroundColor3=Kee.values[mH1]})
if mH1~=g9O then jic.Text=Kee.roles[mH1]end
for X9L,d4G in ipairs(tjS)do
local pfV=tonumber(WkX:sub(X9L*2-1,X9L*2),16)
local VA2=math.round(pfV/255*279)
d4G.value.Text=tostring(pfV)
d4G.value.TextColor3=WMO
d4G.caption.TextColor3=go6(YGh[d4G.role],YGh[3])
d4G.bar.BackgroundColor3=YGh[1]
d4G.fill.BackgroundColor3=go6(YGh[d4G.role],YGh[1],3)
d4G.knob.BackgroundColor3=go6(YGh[5],YGh[1],3)
d4G.edge.Color=go6(YGh[1],d4G.knob.BackgroundColor3,3)
Kee.glide(d4G.fill,i5G,{Size=UDim2.fromOffset(VA2,7)})
Kee.glide(d4G.knob,i5G,{Position=UDim2.fromOffset(VA2-9,-6)})
end
if(ADS or not b3j)and Kee.motion then Kee.motion()end
vPj,g9O=JhJ,mH1
AJu,w1o,yl5,aS1=Gc8,YGh[3],WMO,fn9
end
local Jjc
Kee.editorOpen=false
function Kee.close(hoM)
if not Kee.editorOpen then return end
Kee.editorOpen=false
ZTp()
Ygf(uvM)
xuV=nil
uvM.Interactable=false
Kee.glide(uvM,QqD.fullEditor and 0 or 0.18,{GroupTransparency=1,Position=UDim2.fromOffset(0,89)},function()
if not Kee.editorOpen then uvM.Visible=false end
end)
uWt.Visible=true
if Kee.motion then Kee.motion()end
p09.Visible=not afe
if QqD.redraw then QqD.redraw()end
QqD.refocus(uvM,Jjc or XfU)
Jjc=nil
if hoM~=true then QqD.savePalette()end
end
local function SBM()
if Kee.editorOpen then Kee.close();return end
Kee.editorOpen=true
QqD.cancelDialogs()
Ygf(Fwk)
xuV,vFh=nil,nil
uWt.Visible,p09.Visible=false,false
if not uvM.Visible then
uvM.GroupTransparency=1
uvM.Position=UDim2.fromOffset(0,94)
end
uvM.Visible,uvM.Interactable=true,true
Jjc=QqD.refocus(Fwk,skH)
if QqD.redraw then QqD.redraw()end
Kee.glide(uvM,QqD.fullEditor and 0 or 0.26,{GroupTransparency=0,Position=UDim2.fromOffset(0,73)})
Kee.redraw()
end
sQR(XfU,SBM)
sQR(yQy,SBM)
Kee.open=SBM
sQR(skH,Kee.close)
sQR(DXf,function()
Ygf(uvM)
if ENa then
Kee.custom,Kee.base=ENa.custom,ENa.base or ENa.name
ZTp()
Kee.choose("Custom")
UVV=true;QqD.queueSave()
return
end
if not Kee.edited then
Ym1("Themes","This preset is unchanged. Select Custom to reset your edits.")
return
end
ENa=Kee.snapshot()
h0p.Text="Undo"
Kee.custom,Kee.base=nil,nil
Kee.choose(Kee.name)
UVV=true;QqD.queueSave()
end)
Kee.redraw()
end)()
W1w(hc9.InputChanged:Connect(function(hkL)
local Run=hkL.UserInputType==Enum.UserInputType.MouseMovement
if hkL.UserInputState==Enum.UserInputState.Cancel then
if hkL==oJT or(xuV and xuV.input==hkL)or(QqD.resize and QqD.resize.input==hkL)then QqD.endGesture()end
return
end
local C18=QqD.resize
if C18 and(hkL==C18.input or(Run and C18.input.UserInputType==Enum.UserInputType.MouseButton1))then
local Xa2=((hkL.Position.X-C18.x)*D1t+(hkL.Position.Y-C18.y)*MJO)/(D1t*D1t+MJO*MJO)
QqD.values.Scale=math.clamp(math.round(100*(C18.start+2*Xa2)),75,160)
if QqD.updateControls then QqD.updateControls()end
ViP()
elseif xuV and(hkL==xuV.input or(Run and xuV.input.UserInputType==Enum.UserInputType.MouseButton1))then
if xuV.start then
local RWc,cUH=math.abs(hkL.Position.X-xuV.start.X),math.abs(hkL.Position.Y-xuV.start.Y)
if math.max(RWc,cUH)<6 then return end
if cUH>RWc then xuV=nil;return end
xuV.start=nil
end
if not xuV.channel and not QqD.onScreen(xuV.bar)then xuV=nil;return end
CTW(xuV,hkL.Position.X)
elseif oJT and(hkL==oJT or(Run and oJT.UserInputType==Enum.UserInputType.MouseButton1))then
JfV=I7n+Vector2.new(hkL.Position.X,hkL.Position.Y)-aJa;ViP()
end
end))
W1w(hc9.InputEnded:Connect(function(EGv)
local LNK=oJT or(QqD.resize and QqD.resize.input)
if LNK and(EGv==LNK or(EGv.UserInputType==Enum.UserInputType.MouseButton1 and LNK.UserInputType==EGv.UserInputType))then QqD.endGesture()end
if xuV and(EGv==xuV.input or(EGv.UserInputType==Enum.UserInputType.MouseButton1 and xuV.input.UserInputType==EGv.UserInputType))then
local ZOj=xuV
xuV=nil
if ZOj.start and EGv.UserInputState~=Enum.UserInputState.Cancel and QqD.onScreen(ZOj.bar)
and math.abs(EGv.Position.Y-ZOj.start.Y)<6 then CTW(ZOj,EGv.Position.X)end
end
end))
W1w(hc9.WindowFocusReleased:Connect(function()
QqD.cancelDialogs()
QqD.blurred=true
QqD.endGesture()
xuV,vFh=nil,nil
if aqq then hwN()end
end))
W1w(hc9.WindowFocused:Connect(function()QqD.blurred=false end))
function z4p.validKey(u29)
if not z4p.keyboardKey(u29)then return false end
for XQm,P9v in pairs(yN0)do if P9v==u29 then return false end end
return true
end
function z4p.keyboardKey(DKm)
if typeof(DKm)~="EnumItem"or DKm.EnumType~=Enum.KeyCode then return false end
local qTD=DKm.Name
if DKm==Enum.KeyCode.Unknown or DKm==Enum.KeyCode.Escape or qTD:match("^Button")
or qTD:match("^DPad")or qTD:match("^Thumbstick")or qTD:match("^World")
or DKm==Enum.KeyCode.W or DKm==Enum.KeyCode.A or DKm==Enum.KeyCode.S or DKm==Enum.KeyCode.D
or qTD=="Left"or qTD=="Right"or qTD=="Up"or qTD=="Down"
or DKm==Enum.KeyCode.Return or DKm==Enum.KeyCode.Backspace or DKm==Enum.KeyCode.Tab then return false end
return true
end


do
local function umx(wj9,u4V)
if z4p.validKey(wj9)and wj9~=u4V then return wj9 end
for MSI in("J L U I O N B M H G Y T V X Z"):gmatch("%u")do
local xgS=Enum.KeyCode[MSI]
if xgS~=u4V and z4p.validKey(xgS)then return xgS end
end
return nil
end
local V7W=umx(Enum.KeyCode.P,Enum.KeyCode.K)
QqD.defaultKeys={autokey=V7W,menukey=umx(Enum.KeyCode.K,V7W)}
JFq.autokey,JFq.menukey=QqD.defaultKeys.autokey,QqD.defaultKeys.menukey
end
W1w(hc9.InputBegan:Connect(function(Iu5,fON)
if QqD.blurred or Iu5.UserInputType~=Enum.UserInputType.Keyboard then return end
if QqD.manual and QqD.manual.key(Iu5,fON,vFh)then return end
if QqD.closeCommunity and Iu5.KeyCode==Enum.KeyCode.Escape then QqD.closeCommunity();return end
if not vXI.Visible or not vXI.Interactable then return end
local jjm=Iu5.KeyCode
local L3P=hc9:GetFocusedTextBox()
if L3P then
QqD.cancelBinding()
if jjm==Enum.KeyCode.Escape and L3P:IsDescendantOf(Fwk)then
if z4p.profileOpen()then z4p.cancelProfile()else
if QqD.revert[L3P]then QqD.revert[L3P]()end
L3P:ReleaseFocus(false)
end
end
return
end
if vFh then
if fON and jjm~=Enum.KeyCode.Escape then vFh=nil;hwN();return end
if jjm~=Enum.KeyCode.Escape and jjm~=Enum.KeyCode.Unknown then
local zcp=vFh=="menukey"and"autokey"or"menukey"
if QqD.manual and QqD.manual.bound(jjm)then Ym1("Controls","That key has a manual shortcut.")
elseif JFq[zcp]==jjm then Ym1("Controls","That key is already assigned.")
elseif not z4p.validKey(jjm)then Ym1("Controls","Choose a key outside movement and game controls.")
else JFq[vFh]=jjm;QqD.saveControls()end
end
vFh=nil;hwN()
elseif jjm==Enum.KeyCode.Escape and(QqD.cancelSearch()or z4p.cancelProfile())then return
elseif not fON then
if aqq and(jjm==Enum.KeyCode.Left or jjm==Enum.KeyCode.Right)then
local Rmx=yx8.SelectedObject
local BBJ=QqD.steps[Rmx]
if BBJ then
if QqD.onScreen(Rmx)then BBJ(jjm==Enum.KeyCode.Left and-1 or 1);return end
end
end
if jjm==Enum.KeyCode.Escape and Kee.editorOpen then Kee.close()
elseif jjm==JFq.menukey then lCb()elseif jjm==JFq.autokey and not Kee.editorOpen and not(z4p.profileOpen and z4p.profileOpen())and not QqD.confirming then b44(not Xgl.Autoplay);hwN()end
end
end))


;(function()
local b6r,v1P=k8F(G3n.Interface,"Appearance","palette","Motion & alerts","bell",GuE)
local ftU=Enum.TextXAlignment.Center
local function uLF(FCh,jIB)
local iQL=QHE(FCh,36,nil,"TextButton")
local QRR=X2U(iQL,"−",FCh.w-38,0,36,35,19,GuE,LEe,ftU)
X2U(iQL,jIB,5,0,FCh.w-44,35,15,GuE)
local u15={head=iQL,items={},list=FCh,title=jIB}
table.insert(QqD.sections,u15)
FCh.section=u15
sQR(iQL,function()
u15.closed=not u15.closed
QqD.reflow()
end)
u15.arrow=QRR
end
local tKd={["Bottom right"]="Lower R",["Bottom left"]="Lower L",["Top right"]="Upper R",["Top left"]="Upper L"}
function QqD.displayPreference(sHZ)
local pwR=QqD.values[sHZ]
if sHZ=="Sidebar"and QqD.small and pwR=="Labels"then return"Auto"end
if sHZ=="Position"and QqD.small then return tKd[pwR]or pwR end
return pwR
end
local function aUG(MXI,q6X,EJW,iPX,b1s,bWr)
local YEq=MXI.section
local Zsb=QHE(MXI,42,FoQ,"Frame")
Zsb.Name="Preference"..EJW
local UV1=X2U(Zsb,q6X,10,0,108,42,15,TGg)
local P1R=X2U(Zsb,"",161,0,83,42,14,GuE,LEe,ftU)
for xIS,RZ6 in ipairs({UV1,P1R})do
RZ6.TextScaled=true
QqD.fit[RZ6]=U6E("UITextSizeConstraint",RZ6,{MinTextSize=11,MaxTextSize=RZ6.TextSize})
end
local function xuT(KPv)
local MwW=QqD.values[EJW]
local vG9=QqD.options[EJW]
local gkW=QqD.limits[EJW]
local gT4
if gkW then gT4=math.clamp(MwW+KPv*iPX,gkW[1],gkW[2])
elseif vG9 then gT4=vG9[(table.find(vG9,MwW)-1+KPv)%#vG9+1]
else gT4=not MwW end
if gT4==MwW then return end
QqD.values[EJW]=gT4
QqD.apply(EJW)
QqD.save()
end
local mrc={}
for kXx,wSi in ipairs({-1,1})do
local CVo=h8S(Zsb,kXx==1 and 123 or 246,3,36,36,Alq,7,0,"TextButton")
CVo.Name=(kXx==1 and"Previous"or"Next")..EJW
local bpV=QqD.limits[EJW]and(kXx==1 and"−"or"+")or(kXx==1 and"‹"or"›")
local JAf=X2U(CVo,bpV,0,-1,36,36,19,TGg,LEe,ftU)
mrc[kXx]={button=CVo,sign=JAf,glyph=bpV}
sQR(CVo,function()xuT(wSi)end)
end
local BMb=h8S(Zsb,0,0,122,42,nil,0,0,"TextButton")
BMb.Name="Adjust"..EJW
sQR(BMb,function()xuT(1)end)
QqD.controls[EJW]=function()
local T4L=QqD.displayPreference(EJW)
P1R.Text=type(T4L)=="boolean"and(T4L and"On"or"Off")or tostring(T4L)..(b1s or"")
local RYT=QqD.limits[EJW]
for F4z,NpY in ipairs(mrc)do
local Zqk=not RYT or T4L~=RYT[F4z]
if not Zqk then
local FV2=mrc[3-F4z].button
FV2.Selectable=true
FV2.Interactable=true
QqD.refocus(NpY.button,FV2)
end
NpY.button.Interactable=Zqk
NpY.button.Selectable=Zqk
NpY.sign.Text=Zqk and NpY.glyph or"·"
end
end
table.insert(YEq.items,Zsb)
QqD.register(MXI,Zsb,q6X,EJW,bWr,YEq,b1s)
end
local function IwO(N1Q,O6R,wDv,EVB)
local oUq=WbM(N1Q,O6R,wDv,GuE,EVB)
table.insert(N1Q.section.items,oUq)
end
uLF(b6r,"Window")
aUG(b6r,"Scale","Scale",5,"%","Fit to the viewport, up to the selected scale. Drag the lower right corner on desktop.")
aUG(b6r,"Density","Density",nil,nil,"Change spacing between controls in settings lists.")
aUG(b6r,"Sidebar","Sidebar",nil,nil,"Choose labels on wide screens or icons everywhere. Small screens use icons.")
function QqD.resetWindow()
for dNB,uBP in ipairs({"Scale","Density","Sidebar","X","Y"})do QqD.values[uBP]=QqD.defaults[uBP]end
end
IwO(b6r,"Reset window layout","layers",function()
QqD.resetWindow()
QqD.apply()
QqD.save()
Ym1("Interface","Window centered at the default scale.")
end)
uLF(b6r,"Reading")
IwO(b6r,"Reset screen warnings","bell",function()
if QqD.manual then QqD.manual.resetWarnings()end
end)
aUG(b6r,"Body font","Typeface",nil,nil,"Choose the typeface for controls and body copy.")
aUG(b6r,"Text size","Text",5,"%","Adjust reading text. Short labels fit the available space.")
aUG(b6r,"Auto contrast","Contrast",nil,nil,"Protect text against low-contrast colors without rewriting saved swatches.")
uLF(b6r,"Surfaces")
IwO(b6r,"Themes & colors","palette",Kee.open)
aUG(b6r,"Corners","Rounding",nil,nil,"Change corners on panels and buttons.")
aUG(b6r,"Borders","Outline",nil,nil,"Adjust panel keylines without changing icon strokes.")
aUG(b6r,"Shadow","Shadow",5,"%","Set the opacity of the window shadow.")
aUG(b6r,"Transparency","Transparency",5,"%","See through the window backing. Reading surfaces stay solid.")
aUG(b6r,"Scene blur","Blur",4," px","Soften the 3D background only while the menu is open. Low power pauses blur.")
uLF(v1P,"Movement")
aUG(v1P,"Animation","Motion",nil,nil,"Reduced keeps short fades. Off stops transitions. System reduced motion takes priority.")
aUG(v1P,"Speed","Speed",25,"%","Set transition speed. Higher values make transitions shorter.")
uLF(v1P,"Notifications")
aUG(v1P,"Show","Alerts",nil,nil,"Quiet hides automatic messages. Requests and errors still receive feedback.")
aUG(v1P,"Position","Position",nil,nil,"Choose a corner for messages.")
aUG(v1P,"Duration","Duration",1," s","Set how long new messages stay visible.")
aUG(v1P,"Width","Width",20," px","Limit message width. Narrow screens always fit.")
aUG(v1P,"Stack","Stack",1,nil,"Limit concurrent notifications. Newer messages appear first.")
aUG(v1P,"Alert sound","Chime",10,"%","Volume for Twisted warnings. Use Preview to listen. Zero is silent.")
IwO(v1P,"Preview notifications","bell",function()
QqD.chime(true)
Ym1("Preview","Your messages appear in this corner.")
if QqD.values.Stack>1 then Ym1("Second message","Use × to dismiss a message early.")end
end)
uLF(v1P,"On screen")
aUG(v1P,"Hover tips","Hints",nil,nil,"Show Twisted details, compact channel names and color hints.")
aUG(v1P,"Trivia","Trivia",nil,nil,"Show Gardenview trivia while farming.")
aUG(v1P,"Route panel","Route",nil,nil,"Show the route on the Farm page when space allows and when minimized.")

function QqD.showAlerts(xuK)
for SYq,Nqr in ipairs(QqD.sections)do
if Nqr.title=="Notifications"then
Nqr.closed=false
QqD.reflow()
v1P.body.CanvasPosition=Vector2.new(0,math.max(0,Nqr.head.Position.Y.Offset-1))
QqD.refocus(xuK,Nqr.head)
break
end
end
end
function QqD.updateControls()
for CAz,rKQ in pairs(QqD.controls)do rKQ()end
end
function QqD.reflow()
local awk=({Compact=2,Comfortable=10})[QqD.values.Density]or 6
for vJs,vhs in ipairs({b6r,v1P})do
local gnk=0
for Qvj,LWU in ipairs(QqD.sections)do
if LWU.list~=vhs then continue end
LWU.head.Position=UDim2.fromOffset(1,gnk+1)
LWU.arrow.Text=LWU.closed and"+"or"−"
gnk+=36
for jQm,Imy in ipairs(LWU.items)do
Imy.Visible=not LWU.closed
if LWU.closed then continue end
Imy.Position=UDim2.fromOffset(1,gnk+1)
gnk+=Imy.Size.Y.Offset+awk
end
end
vhs.body.CanvasSize=UDim2.fromOffset(0,gnk+4)
end
for qpI,HSF in pairs(QqD.panels)do
if not HSF.dense then continue end
local DMZ=0
for IjL,GDo in ipairs(HSF.slots)do
GDo.Position=UDim2.fromOffset(1,DMZ+1)
DMZ+=GDo.Size.Y.Offset+math.min(awk,HSF.gap or awk)
if awk>6 and HSF.gap then DMZ+=awk-6 end
end
HSF.body.CanvasSize=UDim2.fromOffset(0,DMZ+3)
end
end
function QqD.apply(AU0)
if not AU0 or AU0=="Typeface"or AU0=="Text"then
for G8P,jL5 in pairs(QqD.text)do if G8P.Parent then QqD.type(G8P,jL5)end end
end
if not AU0 or AU0=="Rounding"or AU0=="Outline"then
for KxR,QaS in pairs(QqD.corners)do if KxR.Parent then QqD.stylePart(KxR,QaS,"UICorner")end end
for Q85,yNn in pairs(QqD.borders)do if Q85.Parent then QqD.stylePart(Q85,yNn,"UIStroke")end end
end
if not AU0 or AU0=="Motion"or AU0=="Speed"then
z4p.stopThemeMotion()
if QqD.reduced()then QqD.stopMotion(true)end
Kee.motion()
end
QqD.refreshEffects(AU0)
if not AU0 or AU0=="Contrast"then Kee.apply()end
if not AU0 or AU0=="Density"then QqD.reflow()end
if not AU0 or AU0=="Route"then WMv()end
Fwk.BackgroundTransparency=QqD.values.Transparency/100
QqD.updateControls()
QqD.arrangeAlerts()
if QqD.redraw then QqD.redraw()end
if QqD.find and Hyx=="Find"then QqD.find()end
end
end)()


;(function()
local rqg,ozr=k8F(G3n.Find,"Find a setting","search","Details","book-open",zhk)
local mIG=QHE(rqg,42)
local eY2=KsE(mIG,0,2,198,"")
eY2.Name="SettingsSearch"
eY2.Size=UDim2.fromOffset(198,38)
eY2.PlaceholderText="Search settings…"
Kee.set(eY2,"PlaceholderColor3",AkL)
local hT2=h8S(mIG,204,2,77,38,FoQ,7,0,"TextButton")
local QYc=X2U(hT2,"Pinned",0,0,77,38,14,GuE,LEe,Enum.TextXAlignment.Center)
local G1K=h8S(hT2,27,32,23,2,Alq,1)
QqD.symbols[G1K]=hT2
local xeM,sY9={},{}
local Xds,vHJ,gSk,tS2=nil,false,false,1
local ahV=6
local function KNd(zo5,O9t,R6Y,Dkq,KTJ,J5w,R6m)
local Khd=X2U(zo5,O9t,9,R6Y,ozr.w-20,Dkq,KTJ,J5w,R6m or LEe)
Khd.TextWrapped=true
return Khd
end
local YeC=QHE(ozr,138,FoQ)
local zr5=KNd(YeC,"",5,30,18,TGg,y8c)
local GRn=KNd(YeC,"",36,26,14,GuE)
local b85=KNd(YeC,"",62,71,14,AkL)
b85.TextScaled=true
U6E("UITextSizeConstraint",b85,{MinTextSize=11,MaxTextSize=15})
local function yfz(Rlw)
if Rlw.pref then QqD.values[Rlw.key]=QqD.defaults[Rlw.key]
elseif Rlw.key=="menukey"or Rlw.key=="autokey"then
local StR=QqD.defaultKeys[Rlw.key]
if JFq[Rlw.key=="menukey"and"autokey"or"menukey"]==StR then
Ym1("Controls","That key is already assigned. Reset both keys in Profiles.")
return false
end
JFq[Rlw.key]=StR
else
Xgl[Rlw.key]=z4p.defaults[Rlw.key]
if Rlw.key=="SprintBoost"then z4p.resetBoost();U6P.syncStamina()end
end
return true
end
local function xkQ(BS6)
if not Xds then return end
if BS6 and not gSk then
gSk=true
QqD.find()
return
end
if BS6 and Xds.section=="Window"then QqD.resetWindow()
elseif BS6 then
for B06,Cgm in ipairs(QqD.index)do
if Cgm.section==Xds.section and Cgm.page==Xds.page then
if Cgm.key=="menukey"or Cgm.key=="autokey"then JFq.menukey,JFq.autokey=QqD.defaultKeys.menukey,QqD.defaultKeys.autokey
else yfz(Cgm)end
end
end
elseif not yfz(Xds)then return end
gSk=false
if Xds.pref then QqD.apply();QqD.save()end
QqD.saveControls()
hwN()
Ym1("Reset",BS6 and Xds.section.." restored."or Xds.title.." restored.")
QqD.find()
end
local spN=h8S(ozr.body,1,4,4,22,GuE,2)
spN.Name="SearchDestination"
spN.Visible=false
QqD.destination=spN
local Tcu=WbM(ozr,"Show in menu","chevron-right",GuE,function()
if not Xds then return end
local mA0=Xds
if mA0.pref then mA0.pref.closed=false;QqD.reflow()end
rPl(mA0.page)
mA0.list.body.CanvasPosition=Vector2.new(0,math.max(0,mA0.row.Position.Y.Offset-5))
spN.Parent=mA0.row
spN.Position=UDim2.fromOffset(1,math.floor((mA0.row.Size.Y.Offset-22)/2))
QqD.symbols[spN]=mA0.row
Kee.set(spN,"BackgroundColor3",GuE)
spN.Visible=true
if yx8.SelectedObject and yx8.SelectedObject:IsDescendantOf(Fwk)then
local LRg=mA0.row:IsA("GuiButton")and mA0.row or nil
if not LRg then
for G80,Bqp in ipairs(mA0.row:GetChildren())do
if(Bqp:IsA("GuiButton")or Bqp:IsA("TextBox"))and Bqp.Visible
and Bqp.Interactable and Bqp.Selectable~=false then
LRg=Bqp
break
end
end
end
yx8.SelectedObject=LRg
end
end)
local bZx=WbM(ozr,"Pin setting","sparkle",KgR,function()
if not Xds then return end
QqD.favorites[Xds.key]=not QqD.favorites[Xds.key]or nil
QqD.save()
gSk=false
QqD.find()
end)
local CXD=WbM(ozr,"Restore setting","sliders-horizontal",zhk,function()
if gSk then xkQ(true)else xkQ(false)end
end)
local dVU=WbM(ozr,"Reset section","layers",Kqd,function()

if gSk then gSk=false;QqD.find()else xkQ(true)end
end)
local function BrB()
Tcu.Visible,bZx.Visible=Xds~=nil and not gSk,Xds~=nil and not gSk
local MRi=gSk and ozr.body.Size.Y.Offset<ozr.y
if gSk then


local HlP=math.max(0,ozr.y-ozr.body.Size.Y.Offset)
if ozr.body.CanvasPosition.Y~=HlP then ozr.body.CanvasPosition=Vector2.new(0,HlP)end
end
zr5.Visible,GRn.Visible=not MRi,not MRi
YeC.Position=UDim2.fromOffset(1,MRi and 191 or 1)
YeC.Size=UDim2.fromOffset(ozr.w-1,MRi and 32 or 138)
b85.Position=UDim2.fromOffset(9,MRi and 0 or 62)
b85.Size=UDim2.fromOffset(ozr.w-20,MRi and 32 or 71)
end
QqD.placeConfirmation=BrB
for cWF=1,ahV do
local gHR=QHE(rqg,36,FoQ,"TextButton")
local c9H=X2U(gHR,"",9,0,243,36,15,TGg)
QqD.fitLabel(c9H)
local Jjm=X2U(gHR,"›",253,0,24,36,18,AkL,LEe,Enum.TextXAlignment.Center)
local EU3=h8S(gHR,2,8,3,20,Alq,1)
QqD.symbols[EU3]=gHR
sY9[cWF]={button=gHR,title=c9H,mark=Jjm,indicator=EU3}
sQR(gHR,function()
Xds=xeM[tS2+cWF-1]
ozr.body.CanvasPosition=Vector2.zero
gSk=false
QqD.find()
end)
end
local Ilh=QHE(rqg,40)
local InX=X2U(Ilh,"",50,0,181,40,14,AkL,vuO,Enum.TextXAlignment.Center)
local w24={}
for Kfo,ZVp in ipairs({-1,1})do
local gHC=h8S(Ilh,Kfo==1 and 0 or 237,0,44,40,FoQ,7,0,"TextButton")
X2U(gHC,Kfo==1 and"‹"or"›",0,0,44,40,20,TGg,LEe,Enum.TextXAlignment.Center)
w24[Kfo]=gHC
sQR(gHC,function()
ozr.body.CanvasPosition=Vector2.zero
tS2+=ZVp*ahV
rqg.body.CanvasPosition=Vector2.zero
Xds,gSk=nil,false
QqD.find()
if yx8.SelectedObject==gHC then yx8.SelectedObject=sY9[1].button end
end)
end
function QqD.find()
QqD.confirming=gSk
if gSk then
QqD.alertGuard=ozr.body
QqD.layoutAlerts()
elseif QqD.alertGuard==ozr.body then
QqD.alertGuard=nil
QqD.layoutAlerts()
end
local dbb=eY2.Text:lower():match("^%s*(.-)%s*$")
local y5A=dbb:gsub("%s+","")
table.clear(xeM)
for f63,wUr in ipairs(QqD.index)do
if(not vHJ or QqD.favorites[wUr.key])and(wUr.match:find(dbb,1,true)or wUr.compact:find(y5A,1,true))then table.insert(xeM,wUr)end
end
if tS2>#xeM or tS2<1 then tS2=1 end
if not Xds or not table.find(xeM,Xds)then Xds=xeM[tS2]end
Kee.set(hT2,"BackgroundColor3",vHJ and GuE or FoQ)
Kee.set(QYc,"TextColor3",vHJ and Alq or GuE)
G1K.Visible=vHJ
if vHJ then Kee.set(G1K,"BackgroundColor3",Alq)end
local XrQ=49
for Rk7,E8c in ipairs(sY9)do
local GCC=xeM[tS2+Rk7-1]
E8c.button.Visible=GCC~=nil
if not GCC then continue end
E8c.title.Text=GCC.title
E8c.mark.Text=QqD.favorites[GCC.key]and"★"or"›"
Kee.set(E8c.button,"BackgroundColor3",GCC==Xds and GuE or FoQ)
E8c.indicator.Visible=GCC==Xds
if GCC==Xds then Kee.set(E8c.indicator,"BackgroundColor3",Alq)end
Kee.set(E8c.title,"TextColor3",GCC==Xds and Alq or TGg)
Kee.set(E8c.mark,"TextColor3",GCC==Xds and Alq or KgR)
XrQ+=42
end
Ilh.Position=UDim2.fromOffset(1,XrQ)
rqg.body.CanvasSize=UDim2.fromOffset(0,XrQ+43)
InX.Text=#xeM>0 and("%d-%d / %d"):format(tS2,math.min(tS2+ahV-1,#xeM),#xeM)or"No results"
w24[1].Visible=tS2>1
w24[2].Visible=tS2+ahV<=#xeM
CXD.Visible,dVU.Visible=Xds~=nil,Xds~=nil
BrB()
if not Xds then
QqD.refocus(ozr.body,hT2)
ozr.body.CanvasSize=UDim2.fromOffset(0,145)
zr5.Text=vHJ and"No pinned matches"or"No matches"
GRn.Text=""
b85.Text=vHJ and"Select Pinned again to browse every setting."
or(dbb:find("theme",1,true)or dbb:find("accent",1,true))and"Open the palette in the title bar to edit themes and colors."
or dbb:find("profile",1,true)and"Open Settings → Profiles to save, load or manage your settings."
or dbb:find("favor",1,true)and"Clear the search, choose a setting, then select Pin setting. Use Pinned to see favorites."
or dbb:find("autoplay",1,true)and"Open Farm to start or pause the farm."
or"Try a shorter word or a channel name."
return
end
ozr.body.CanvasSize=UDim2.fromOffset(0,ozr.y)
zr5.Text=Xds.title
GRn.Text=Xds.page.."  /  "..Xds.section
local RgI=Xds.pref and QqD.displayPreference(Xds.key)
if not Xds.pref then RgI=Xgl[Xds.key]end
if JFq[Xds.key]then RgI=JFq[Xds.key].Name end
if typeof(RgI)=="Color3"then RgI="#"..RgI:ToHex()end
if Xds.suffix and type(RgI)=="number"then RgI=tostring(RgI)..Xds.suffix end
CXD:FindFirstChildOfClass("TextLabel").Text=gSk and"Confirm section reset"or"Restore setting"
b85.Text=gSk and"Reset all settings in "..Xds.section.."?"or
("Current · "..(type(RgI)=="boolean"and(RgI and"On"or"Off")or tostring(RgI)).."\n"..Xds.help)
bZx:FindFirstChildOfClass("TextLabel").Text=QqD.favorites[Xds.key]and"Unpin setting"or"Pin setting"
dVU:FindFirstChildOfClass("TextLabel").Text=gSk and"Cancel · "..Xds.section or"Reset "..Xds.section
end
local function iZg()
ozr.body.CanvasPosition=Vector2.zero
tS2,Xds,gSk=1,nil,false
rqg.body.CanvasPosition=Vector2.zero
QqD.find()
end
sQR(hT2,function()vHJ=not vHJ;iZg()end)
eY2:GetPropertyChangedSignal("Text"):Connect(iZg)
QqD.enterSearch=function()gSk=false;QqD.find()end
function QqD.cancelSearch()
if not gSk then return false end
gSk=false
QqD.find()
return true
end
QqD.find()
end)()

local o5V
;(function()
local Wpm,Dcx="fxhub_dandy/configs","fxhub_dandy/recovery"
local mB6,qbG,yOL={},{},{}
local function fTI(wBT)
local xSm={vee_version=2}
if not wBT then
xSm.vee_accent,xSm.vee_theme=Kee.colors()[7],Kee.snapshot()
if z4p.snapshotPreferences then xSm.vee_ui=z4p.snapshotPreferences()end
end
for ruV,jXV in pairs(z4p.defaults)do
if ruV=="MachineMove"or ruV=="MoveOnMachine"or(wBT and ruV=="Autoplay")then continue end
local wlB=Xgl[ruV]
if typeof(jXV)=="Color3"then xSm["dh_"..ruV]={Color=wlB:ToHex(),Transparency=0}
elseif type(jXV)=="boolean"or a0P[ruV]or type(jXV)=="string"then xSm["dh_"..ruV]=wlB end
end
for gDw,pBK in pairs(JFq)do xSm["dh_"..gDw]={key="Enum.KeyCode."..pBK.Name}end
return xSm
end
local function FMd(hWi)
return type(hWi)=="string"and hWi:match("^%x%x%x%x%x%x$")
end
local function udk(iGC,U5M,pDm)
if iGC==nil then return U5M end
local cJp=type(iGC)=="table"and type(iGC.key)=="string"and iGC.key:match("^Enum%.KeyCode%.(%w+)$")
if not cJp then return end
local xq0,DAW=pcall(function()return Enum.KeyCode[cJp]end)
if xq0 and DAW and(pDm and z4p.keyboardKey(DAW)or z4p.validKey(DAW))then return DAW end
return nil
end


local function cla(j57,DWF)
if type(j57)~="string"or#j57>65536 then return end
local dG1,sDd=pcall(hvG.JSONDecode,hvG,j57)
if not dG1 then return end
return QqD.parseProfile(sDd,DWF)
end
function QqD.parseProfile(OC6,miy)
if type(OC6)~="table"or(OC6.vee_version~=nil and OC6.vee_version~=2)then return end
local hrC,XqA={},false
local zG0={values=hrC}
for Aqx,tcx in pairs(z4p.defaults)do
local Uib=OC6["dh_"..Aqx]
if Uib==nil or Aqx=="MachineMove"or Aqx=="MoveOnMachine"then continue end
if type(tcx)=="boolean"and type(Uib)=="boolean"then hrC[Aqx]=Uib
elseif a0P[Aqx]and type(Uib)=="number"and math.abs(Uib)<math.huge then
hrC[Aqx]=bd4(Aqx,Uib)
if hrC[Aqx]~=Uib then XqA=true end
elseif typeof(tcx)=="Color3"and type(Uib)=="table"and FMd(Uib.Color)then hrC[Aqx]=m6O(Uib.Color)
elseif Aqx=="PlayMode"and(Uib=="Extractor"or Uib=="Distractor"or Uib=="Survivalist"or Uib=="AbsoluteGrind")then hrC[Aqx]=Uib
else XqA=true end
end
if OC6.dh_autokey~=nil or OC6.dh_menukey~=nil then
local Oei=udk(OC6.dh_autokey,JFq.autokey,miy)
local KVW=udk(OC6.dh_menukey,JFq.menukey,miy)
if Oei and KVW and Oei~=KVW then
zG0.farm,zG0.menu=Oei,KVW
else
XqA=true
if Oei and not KVW and Oei~=JFq.menukey then zG0.farm,zG0.menu=Oei,JFq.menukey
elseif KVW and not Oei and KVW~=JFq.autokey then zG0.farm,zG0.menu=JFq.autokey,KVW end
end
end
if Kee.validSnapshot(OC6.vee_theme)then zG0.theme={vee_theme=OC6.vee_theme}
elseif OC6.vee_theme~=nil then XqA=true
elseif FMd(OC6.vee_accent)then zG0.theme={vee_accent=OC6.vee_accent}
elseif OC6.vee_accent~=nil then XqA=true end
if OC6.vee_ui~=nil then
if QqD.validSettings(OC6.vee_ui)then
zG0.ui=OC6.vee_ui
local fPX,VKu,Rae=QqD.validatePreferences(zG0.ui,false)
if Rae then XqA=true end
else XqA=true end
end
if not next(hrC)and not zG0.farm and not zG0.theme and not zG0.ui then return end
zG0.skipped=XqA
return zG0
end
local function NdZ(xm3,FRK,u0j)
local jtE=xm3.values
if FRK and jtE.Autoplay~=nil and not(xm3.farm or xm3.ui or xm3.theme)then
local WGQ=false
for d0M in pairs(jtE)do if d0M~="Autoplay"then WGQ=true;break end end
if not WGQ then return"No settings applied. Imports skip farm state."end
end
local HuS=xm3.skipped
vFh,xuV=nil,nil
if xm3.ui then
local dmo,JBV=z4p.restorePreferences(xm3.ui,true)
if dmo==false or JBV then HuS=true end
end


local spf=xm3.theme and Kee.load(xm3.theme,true)
if xm3.farm then JFq.autokey,JFq.menukey=xm3.farm,xm3.menu end
local dEE=Xgl.SprintBoost
for jYF,B3i in pairs(jtE)do if jYF~="Autoplay"then Xgl[jYF]=B3i end end
if dEE~=Xgl.SprintBoost then
if not Xgl.SprintBoost then z4p.resetBoost()end
U6P.syncStamina()
end

if jtE.Autoplay~=nil and not FRK then
b44(jtE.Autoplay)
if Xgl.Autoplay~=jtE.Autoplay then HuS=true end
end
if u0j then return end
QqD.saveControls()
hwN()
if xm3.theme and(not spf or not Kee.save())then return"Theme is temporary. Check file access."end
return HuS and"Some settings could not be applied."or(FRK and"Imported. Farm state unchanged."or"Profile loaded.")
end

function QqD.loadControls()
local function pOC(URY)
if URY.Version~=1 or URY.vee_version~=2 or URY.dh_Autoplay~=nil
or URY.vee_theme~=nil or URY.vee_accent~=nil or URY.vee_ui~=nil then return end
local OFs=QqD.parseProfile(URY)
if not OFs or not next(OFs.values)then return end
return OFs
end
local xJE,XIF=QqD.settingsFile("VeesController_Controls.json",function(pII)
local FAQ=pOC(pII)
return FAQ~=nil,FAQ and(FAQ.skipped or not FAQ.farm)
end)
if not iQW then return end
if xJE then
local LKm=pOC(xJE)
if LKm then NdZ(LKm,true,true)end
if type(xJE.Simple)=="boolean"then QqD.startSimple=xJE.Simple end
if type(xJE.Page)=="string"and TYW[xJE.Page]then QqD.lastPage=xJE.Page end
end
local syu,ZCz=false,false
function QqD.saveControls()
syu=true
QqD.queueSave()
end
function QqD.flushControls()
if not syu then return end
syu=false
local sW4=fTI(true)
sW4.Version,sW4.Simple,sW4.Page=1,afe and not QqD.resumeAdvanced,QqD.lastPage or"Farm"
if XIF(sW4)then
ZCz=false
else
syu=true
if iQW and not ZCz then
ZCz=true
Ym1("Autosave","Could not save controls locally. Check file access.")
end
end
end
end
local function BTV(rVE)
local g8y=rVE=="Factory"
vFh,xuV=nil,nil
if g8y or rVE=="Controls"then
JFq.autokey,JFq.menukey=QqD.defaultKeys.autokey,QqD.defaultKeys.menukey
Xgl.RecordDiagnostics=z4p.defaults.RecordDiagnostics
end
if g8y or rVE=="Theme"then Kee.load({vee_theme={name="Studio"}},true)end
if g8y or rVE=="Interface"then z4p.resetPreferences()end
if g8y then
b44(false)
for HJW,HwG in pairs(z4p.defaults)do
Xgl[HJW]=typeof(HwG)=="table"and table.clone(HwG)or HwG
end
z4p.resetBoost()
U6P.syncStamina()
end
hwN()
if g8y or rVE=="Controls"then QqD.saveControls()end
if g8y or rVE=="Theme"then return Kee.save()end
return nil
end



local function hTD(l3O,nFw)
if(utf8.len(l3O)or 0)<=nFw then return l3O end
local nHE=math.floor(nFw*0.5)
return l3O:sub(1,utf8.offset(l3O,nHE+1)-1).."…"..l3O:sub(utf8.offset(l3O,nHE-nFw+1))
end

local function ngp(vkH,CYj)
return#vkH>0 and#vkH<=(CYj and 255 or 251)and utf8.len(vkH)and not vkH:find("[/\\:%c]")
and vkH~="."and vkH~=".."and not vkH:find("^%s")and not vkH:find("%s$")
end
local function sJC(GPZ)
local qQp,SCI=pcall(readfile,GPZ)
if qQp and type(SCI)=="string"then return SCI end
return nil
end


local function MNb(DmC)
return not DmC:lower():match("^.+%.cfg$")
end
local function tf7(Xwh)
return Dcx.."/"..Xwh:match("[^/]+$")
end


local bp7,twe,F6q=false,0,0
local PL6,McE=false,nil
local function ntK()return iQW and twe==F6q end
local function bbX(tz7,...)
if not ntK()then return false end

if not PL6 and McE then
PL6=true
McE(true)
end
z4p.writers=(z4p.writers or 0)+1
local I4T=pcall(tz7,...)
QqD.writerDone()
return I4T and iQW
end
local function WcE(jwz,RZG)
return bbX(writefile,jwz,RZG)and sJC(jwz)==RZG and iQW
end
local function avy(nqi)
local KVU=nqi:match("^(.*)/[^/]+$")
local ChG,dPK=pcall(isfile,nqi)
if ChG and type(dPK)=="boolean"then return not dPK and sJC(nqi)==nil end


local hbE,jjV,MvC=QqD.listFolder(KVU)
if not hbE or MvC or sJC(nqi)~=nil then return false end
for he3,QRi in ipairs(jjV)do
local Sy8=type(QRi)=="string"and QRi:match("([^/\\]+)$")
if Sy8 and(KVU.."/"..Sy8):lower()==nqi:lower()then return false end
end
return true
end


local function LUp(DZ1)
return DZ1 and#DZ1<=65536 and not pcall(hvG.JSONDecode,hvG,DZ1)
end
local BPe,tCy
local function zYz(llg,slD)
if not cla(slD)then return"Could not encode profile."end
if not ngp(llg)then return"Enter a valid profile name."end
pcall(makefolder,"fxhub_dandy")
pcall(makefolder,Wpm)
local CPj=Wpm.."/"..llg..".cfg"
pcall(makefolder,Dcx)
if yOL[llg]or(MNb(llg)and cla(sJC(Dcx.."/"..llg)))then
return"Name in use by recovery. Choose a new name."
end
if MNb(llg)and cla(sJC(Wpm.."/"..llg))then return"Name in use. Choose a new name."end
if mB6[llg]or not avy(tf7(CPj))or not avy(CPj)then
return"Name in use or folder unavailable."
end
if not WcE(CPj,slD)then
local NA8=sJC(CPj)
if LUp(NA8)then BPe,tCy=CPj,NA8 end
return"Save unverified. Retry or use a new name."
end
return nil
end
local Mip,ifL
local function FbN(sTG,YeS,y7s,Usi)
local RHZ=cla(YeS)
if not RHZ or RHZ.skipped then return"Could not encode profile."end
if not y7s or sJC(sTG)~=y7s then return"File changed. Refresh and try again."end
if sTG==BPe and y7s==tCy and avy(tf7(sTG))then
if sJC(sTG)~=y7s or not WcE(sTG,YeS)then return"Could not verify the new file."end
BPe,tCy=nil,nil
return
end

local uoA=cla(y7s,true)
if not uoA or uoA.skipped then return"Invalid file. Save under a new name."end
pcall(makefolder,Dcx)
local siZ=tf7(sTG)
local E75=sJC(siZ)
if E75~=Usi then return"Backup changed. Refresh and try again."end
if E75 then
local b1c=cla(E75,true)
if(not b1c or b1c.skipped)and not(siZ==Mip and E75==ifL)then
return"Backup protected. Use a new name."
end
elseif not avy(siZ)then return"Backup unavailable. Original unchanged."end
if not ntK()then return end
if not WcE(siZ,y7s)then
local EoF=sJC(siZ)
if LUp(EoF)then
if E75 then WcE(siZ,E75)
else Mip,ifL=siZ,EoF end
end
return"Backup failed. Original unchanged."
end
Mip,ifL=nil,nil
if sJC(sTG)~=y7s then return"File changed. Refresh and try again."end
if not ntK()then return end
if not WcE(sTG,YeS)then
local Ji6=sJC(sTG)
if Ji6==y7s then return"Write failed. Original unchanged."end
if LUp(Ji6)and sJC(sTG)==Ji6 and WcE(sTG,y7s)then
return"Write failed. Original restored."
end
return"Write not verified. Check file and backup."
end
return nil
end
local function jaM(yGW,HzQ,uCl)
local sD9=tf7(yGW)
if not HzQ or sJC(sD9)~=uCl or sJC(yGW)~=HzQ or not ntK()then
return"File changed. Refresh and try again."
end
if not bbX(delfile,yGW)or not avy(yGW)then return"Could not verify deletion."end
if uCl then
if sJC(sD9)~=uCl or not bbX(delfile,sD9)or not avy(sD9)then
return"Profile removed. Backup may remain.",true
end
elseif not avy(sD9)then return"Profile removed. Check backup access.",true end
return nil
end



local MCB=imI.w-1
local H9h=QHE(imI,170)
local B01=h8S(H9h,0,0,MCB,170)
local nat=h8S(H9h,0,0,MCB,170,FoQ,8)
nat.Visible=false
local dfD=h8S(B01,0,0,MCB,40,FoQ,8)
X2U(dfD,"Name",10,0,52,40,15)
local Ky1=KsE(dfD,61,5,MCB-67,"Default")
Ky1.Name="ProfileName"
local mzb=X2U(nat,"",10,6,MCB-20,26,18,TGg,y8c)
local T2m=X2U(nat,"",10,34,MCB-20,45,14,AkL)
T2m.TextScaled=true
QqD.fit[T2m]=U6E("UITextSizeConstraint",T2m,{MinTextSize=11,MaxTextSize=16})
T2m.TextWrapped=true
local tSe=KsE(nat,10,84,MCB-20,"")
tSe.Name="ProfileInput"
for jY0,oLV in ipairs({Ky1,tSe})do
oLV.ClipsDescendants=true
oLV.TextXAlignment=Enum.TextXAlignment.Left
Kee.set(oLV,"PlaceholderColor3",AkL)
U6E("UIPadding",oLV,{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})
end
function z4p.profileOpen()return nat.Visible or(bp7 and ntK())end
local function auy(cxm)
if bp7 or not iQW then return end
bp7,F6q=true,twe
local V5r,FOb=pcall(cxm)
bp7=false
if PL6 then
PL6=false
if iQW then McE(false)end
end
if not ntK()then return end
if not V5r then Ym1("Profiles","Operation failed. Check file access.")
elseif FOb then Ym1("Profiles",FOb)end
end
local function Cge(gtq,d4v,zpv,DpH,g1y,qX1,BGR)
local FqB=h8S(gtq,d4v,zpv,DpH,36,qX1,7,1,"TextButton")
FqB.Name="Profile"..g1y
local dyg=X2U(FqB,g1y,3,0,DpH-6,36,15,(qX1==FoQ or qX1==eKZ)and TGg or Alq,LEe,Enum.TextXAlignment.Center)

if BGR==z4p.cancelProfile then sQR(FqB,BGR)
else sQR(FqB,function()auy(BGR)end)end
return FqB,dyg
end
local l8m,v7F,y5K
local Ncc=Cge(nat,10,82,MCB-20,"Use backup",eKZ,function()
if y5K then return y5K()end
return nil
end)
Ncc.Visible=false
local hBQ=h8S(nat,10,36,MCB-20,81)
local function UY4()
l8m,y5K=nil,nil
Ncc.Visible=false
Ygf(nat)
tSe.Text=""
nat.Visible,B01.Visible=false,true
QqD.refocus(nat,v7F or Ky1)
v7F=nil
QqD.alertGuard=nil
QqD.layoutAlerts()
end
function z4p.cancelProfile()
if PL6 then return true end
twe+=1
if not nat.Visible then return false end
UY4()
return true
end
local sIs,MsT=Cge(nat,10,124,126,"Confirm",GuE,function()
if l8m then return l8m(tSe.Text)end
return nil
end)
local OMc,GUt=Cge(nat,MCB-136,124,126,"Cancel",eKZ,z4p.cancelProfile)
McE=function(Cxv)
OMc.Interactable=not Cxv
sIs.Interactable=not Cxv
GUt.Text=Cxv and"Working…"or"Cancel"
end
local function h8C(XG0,gzB,klW,aOv,OOD,L6a,hEc)
if not ntK()then return end
l8m=aOv
hBQ.Visible=false
y5K=nil
Ncc.Visible=false
T2m.Visible=true
mzb.Text,T2m.Text=XG0,gzB
tSe.Visible=OOD~=nil
tSe.TextEditable=not hEc
tSe.Text,tSe.PlaceholderText=OOD or"",L6a or""
T2m.Size=UDim2.fromOffset(MCB-20,tSe.Visible and 45 or 80)
sIs.Visible=aOv~=nil
MsT.Text,GUt.Text=klW,aOv and"Cancel"or"Done"
Kee.set(sIs,"BackgroundColor3",(klW=="Delete"or klW=="Reset")and Kqd or GuE)
nat.Visible=true
local wPI=QqD.refocus(B01,OMc)
if wPI then v7F=wPI end
QqD.refocus(nat,OMc)
B01.Visible=false
imI.body.CanvasPosition=Vector2.zero
QqD.alertGuard=imI.body
QqD.layoutAlerts()
if tSe.Visible and not hEc then
tSe:CaptureFocus()
tSe.CursorPosition=(utf8.len(tSe.Text)or 0)+1
tSe.SelectionStart=1
end
end
local function H8s()
h8C("Restore defaults","","",nil)
T2m.Visible,hBQ.Visible=false,true
end
for glk,vAe in ipairs({"Controls","Theme","Interface","Factory"})do
local UxW=({
Controls="Restore the farm and menu keys and the diagnostics switch?",
Theme="Restore the Studio theme and clear your custom colors?",
Interface="Restore default interface preferences?",
Factory="Stop farming and restore all settings, including custom colors? Saved profiles stay intact.",
})[vAe]
Cge(hBQ,((glk-1)%2)*135,math.floor((glk-1)/2)*43,126,vAe,vAe=="Factory"and Kqd or eKZ,function()
h8C("Reset "..vAe:lower().." settings?",UxW,"Reset",function()
local bDH=BTV(vAe)
if not ntK()then return end
UY4()
if bDH==false then return"Defaults applied. Theme is temporary."end
return vAe.." defaults restored."
end)
end)
end
local oym,RvP=1,6
local UHj=QHE(imI,36)
local Ksn=X2U(UHj,"Reading saves…",5,0,MCB-95,36,15,AkL)
local cfH={}
local G96=imI.y
local Nxc,ucy,bCe,oPa,FMx
local function o2j(IQW)
local bcw=math.max(1,math.ceil(#qbG/RvP))
oym=math.clamp(oym,1,bcw)
for EPQ,zxW in ipairs(cfH)do
local c6c=qbG[(oym-1)*RvP+EPQ]
zxW[1].Visible=c6c~=nil
zxW[2].Text=c6c and((yOL[c6c]and"Recover · "or"")..hTD(c6c,yOL[c6c]and 8 or 14))or""
zxW.name=c6c
end
Ksn.Text="Saved · "..#qbG
imI.body.CanvasPosition=Vector2.new(0,IQW and G96-42 or 0)
local ELT=math.min(RvP,#qbG-(oym-1)*RvP)
local mfZ=G96+ELT*(36+(imI.gap or 6))
Nxc.Visible=bcw>1
Nxc.Position=UDim2.fromOffset(1,mfZ+1)
bCe.Visible,oPa.Visible=oym>1,oym<bcw
ucy.Text=oym.." / "..bcw
imI.body.CanvasSize=UDim2.fromOffset(0,math.min(FMx,mfZ+(bcw>1 and 42 or 0)))
end
Cge(UHj,MCB-86,0,86,"Refresh",FoQ,function()
if QqD.readingProfiles then return"Still reading saves."end
z4p.spawn(o5V)
return nil
end)
for khi=1,RvP do
local C2d=QHE(imI,36,FoQ,"TextButton")
local kNV=X2U(C2d,"",10,0,MCB-20,36,15,TGg)
QqD.fitLabel(kNV)
cfH[khi]={C2d,kNV}
sQR(C2d,function()
if bp7 then return end
UY4()
Ky1.Text=cfH[khi].name or""
imI.body.CanvasPosition=Vector2.zero
end)
end
Nxc=QHE(imI,36)
ucy=X2U(Nxc,"",87,0,MCB-174,36,15,AkL,vuO,Enum.TextXAlignment.Center)
bCe=Cge(Nxc,0,0,83,"Previous",FoQ,function()oym-=1;o2j(true)end)
oPa=Cge(Nxc,MCB-83,0,83,"Next",FoQ,function()oym+=1;o2j(true)end)
FMx=imI.y
o2j()
Ksn.Text="Reading saves…"
local function ab0()
local kJw,yUd,RqA=QqD.listFolder(Wpm)
if not iQW then return end
local eXe,Xuf,WCk={},{},{}
if kJw then
for EIs,bkp in ipairs(yUd)do
local oJh=type(bkp)=="string"and bkp:match("([^/\\]+)$")
if not oJh then continue end
local nb0=oJh:match("^(.+)%.cfg$")
local NvT=nb0 or oJh
if not ngp(NvT,not nb0)then continue end
local uc7=Wpm.."/"..oJh
if not nb0 then

local i1F=cla(sJC(uc7))
if not iQW then return end
if not i1F or i1F.values.Autoplay==nil then continue end
elseif type(isfile)=="function"then
local oc6,N8I=pcall(isfile,uc7)
if oc6 and not N8I then continue end
end
if not Xuf[NvT]then table.insert(eXe,NvT)end
if nb0 or not Xuf[NvT]then Xuf[NvT]=uc7 end
end
end
if not iQW then return end
local Jyc,pev=QqD.listFolder(Dcx)
if not iQW then return end
if Jyc then
for a7M,iHq in ipairs(pev)do
if not iQW then return end
local ews=type(iHq)=="string"and iHq:match("([^/\\]+)$")
local CwB=ews and ews:match("^(.+)%.cfg$")
local du7=CwB or ews
if du7 and ngp(du7,not CwB)and not Xuf[du7]and not WCk[du7]then
if not CwB and not cla(sJC(Dcx.."/"..ews))then continue end
WCk[du7]=ews
table.insert(eXe,du7)
end
end
end
table.sort(eXe)
if not iQW then return end
mB6,qbG,yOL=Xuf,eXe,WCk
o2j()

if not kJw or RqA and#qbG==0 then Ksn.Text="List unavailable"
elseif#qbG==0 then Ksn.Text="No saves yet"end
end
o5V=function()
if QqD.readingProfiles or not iQW then return end
QqD.readingProfiles=true
Ksn.Text="Reading saves…"
local k80=pcall(ab0)
QqD.readingProfiles=false
if iQW and not k80 then Ksn.Text="Refresh to retry"end
end
QqD.indexProfiles=o5V
local function B34(C4b,NAq)
if not ntK()then return end
UY4()
Ky1.Text=C4b
z4p.spawn(o5V)
return NAq
end
local function QmV(HMv)
vFh=nil
Ygf(B01)
if HMv=="Export"then
local Zgb=hvG:JSONEncode(fTI())
h8C("Export current settings","Copy the selected JSON to transfer your current settings.","",nil,Zgb)
return
elseif HMv=="Import"then
h8C("Import settings","Applies settings. Keeps saved profiles.","Apply",function(W3i)
local fHn=cla(W3i)
if not fHn then return"Invalid or unsupported profile."end
local Yhj=NdZ(fHn,true)
if ntK()then UY4()end
return Yhj
end,"","Paste JSON here")
return
elseif HMv=="Reset"then
H8s()
return
end
if QqD.readingProfiles then return"Reading saves. Try again shortly."end
local pmd=Ky1.Text:match("^%s*(.-)%s*$")
if not ngp(pmd,MNb(pmd))then return"Enter a valid profile name."end
local obt=mB6[pmd]
if not obt and yOL[pmd]and HMv=="Load"then
obt=Wpm.."/"..yOL[pmd]
elseif not obt and not yOL[pmd]then
local rFK=Wpm.."/"..pmd..".cfg"
if#pmd<=251 and sJC(rFK)then obt=rFK
elseif(HMv=="Load"or HMv=="Save")and MNb(pmd)then

local qIL=Wpm.."/"..pmd
local yEj=cla(sJC(qIL))
if yEj and yEj.values.Autoplay~=nil then obt=qIL end
end
if not ntK()then return end
end
if HMv=="Save"and not obt then
local oQf=zYz(pmd,hvG:JSONEncode(fTI()))
if oQf then return oQf end
return B34(pmd,"Profile created.")
end


if not obt and HMv=="Load"then obt=Wpm.."/"..pmd..(#pmd<=251 and".cfg"or"")end
if not obt then return"Select a saved profile first."end
local wjx=sJC(obt)
if HMv=="Load"then
if not ntK()then return end
local Lnp=cla(wjx)
if Lnp and not Lnp.skipped then return NdZ(Lnp)end
local iOI=cla(sJC(tf7(obt)))
if not ntK()then return end
if Lnp then
if not iOI or iOI.skipped then return NdZ(Lnp)end
local function jyj(JBP)
local LkQ=NdZ(JBP)
if ntK()then UY4()end
return LkQ
end
h8C("Incomplete profile","Load valid settings only or use the last complete backup. Files stay intact.","Load valid",function()
return jyj(Lnp)
end)
T2m.Size=UDim2.fromOffset(MCB-20,45)
y5K=function()return jyj(iOI)end
Ncc.Visible=true
return
end
if not iOI and not wjx and not mB6[pmd]and not yOL[pmd]and MNb(pmd)then
iOI=cla(sJC(Dcx.."/"..pmd))
end
if not iOI then return"Invalid or unreadable profile."end
h8C("Recover settings?","The current file could not be read. Load its last backup and save under a new name.","Recover",function()
local uYA=NdZ(iOI)
if ntK()then UY4()end
return uYA
end)
return
end
if not wjx or#wjx>65536 then return"Unreadable or oversized profile."end
if HMv=="Save"or HMv=="Delete"then
local cCx=sJC(tf7(obt))
local Z3Z=hTD(pmd,14)
local d14=Z3Z~=pmd and pmd or nil
h8C(HMv=="Save"and"Replace profile?"or"Delete profile?",Z3Z,HMv=="Save"and"Replace"or"Delete",function()
local KrZ,SVr
if HMv=="Save"then
if sJC(tf7(obt))~=cCx then return"Backup changed. Refresh and try again."end
KrZ=FbN(obt,hvG:JSONEncode(fTI()),wjx,cCx)
else KrZ,SVr=jaM(obt,wjx,cCx)end
if SVr then return B34(pmd,KrZ)end
if KrZ then return KrZ end
return B34(HMv=="Delete"and""or pmd,HMv=="Delete"and"Profile deleted."or"Profile saved.")
end,d14,nil,d14~=nil)
return
end
if not cla(wjx)then return"Invalid profile. Try Load to recover."end
h8C(HMv.." profile",hTD(pmd,14),HMv,function(ZKI)
local lW6=ZKI:match("^%s*(.-)%s*$")
if sJC(obt)~=wjx then return"File changed. Refresh and try again."end
local z4E=zYz(lW6,wjx)
if z4E then return z4E end
if HMv=="Rename"then


local dPA=tf7(obt)
local qhs=sJC(dPA)
local X5j=Dcx.."/"..lW6..".cfg"
if qhs then
pcall(makefolder,Dcx)
if not avy(X5j)or not WcE(X5j,qhs)or sJC(dPA)~=qhs then
return B34(lW6,"Copy saved. Kept original and backup.")
end
elseif not avy(dPA)then
return B34(lW6,"Copy saved. Cannot verify backup access.")
end
if sJC(Wpm.."/"..lW6..".cfg")~=wjx or(qhs and sJC(X5j)~=qhs)then
return B34(pmd,"Copy changed. Kept original and backup.")
end
local uB2,aqZ=jaM(obt,wjx,qhs)
if aqZ then return B34(lW6,"Renamed. Check original backup.")end
if uB2 then return B34(lW6,"Copy saved. Original could not be removed.")end
end
return B34(lW6,HMv=="Rename"and"Profile renamed."or"Profile duplicated.")
end,HMv=="Rename"and pmd or pmd.." copy","New profile name")
return nil
end
for x4I,xDu in ipairs({{"Save","Load","Delete"},{"Duplicate","Rename"},{"Import","Export","Reset"}})do
local MBl=math.floor((MCB+7)/#xDu)-7
for Zxn,m8T in ipairs(xDu)do
Cge(B01,(Zxn-1)*(MBl+7),45+(x4I-1)*44,MBl,m8T,m8T=="Save"and GuE or FoQ,function()return QmV(m8T)end)
end
end
nci.Settings:GetPropertyChangedSignal("Visible"):Connect(function()
if not nci.Settings.Visible then UY4()end
end)
end)()
local nv8=h8S(DYs,-3,223,636,209,nil,0,0,"CanvasGroup")
local mGy=h8S(nv8,3,4,630,203)
QqD.quick,QqD.readings={},{}

do
local function udo(UGL,LO0,dJL,Bil,c8J)
local X5B=202
local B6v=h8S(mGy,UGL*(X5B+12),0,X5B,105,eKZ,11,2,"TextButton")
B6v.Name=dJL
local eGW=TTo(B6v,Bil,15,14,31,c8J)
local gcY=X2U(B6v,LO0,15,54,X5B-30,37,22,TGg,y8c)
gcY.TextScaled=true
U6E("UITextSizeConstraint",gcY,{MinTextSize=12,MaxTextSize=22})
local MwG=h8S(B6v,X5B-54,18,39,23,Alq,12,1)
QqD.quick[UGL+1]={button=B6v,caption=gcY,track=MwG,glyph=eGW}
local xU3=h8S(MwG,3,3,17,17,AkL,9)
QqD.symbols[MwG]=B6v
QqD.symbols[xU3]=MwG
local jwd
table.insert(e02,function()
local xNl=Xgl[dJL]
if xNl==jwd then return end
local UnF=jwd~=nil and aqq and 0.15 or 0
jwd=xNl
zvS(MwG,UnF,{BackgroundColor3=xNl and GuE or Alq})
zvS(xU3,UnF,{BackgroundColor3=xNl and Alq or AkL,Position=UDim2.fromOffset(xNl and 19 or 3,3)})
end)
sQR(B6v,function()D8r(dJL)end)
end
udo(0,"Infinite Stamina","SprintBoost","zap",KgR)
udo(1,"Noclip","ManualNoclip","ghost",UXn)
udo(2,"Low power","TrueAFK","battery-charging",GuE)
end
local mke=h8S(mGy,0,119,630,82,eKZ,12,2)

local Jya={}
local function qiw(btF,Vk9,MkO)
local FhR=Jya[btF]
local STc=0
if type(Vk9)=="number"and type(MkO)=="number"and MkO>0 then
STc=math.round(132*math.clamp(Vk9/MkO,0,1))
end
if FhR.width~=STc then
zvS(FhR.fill,FhR.width and 0.18 or 0,{Size=UDim2.fromOffset(STc,4)})
FhR.width=STc
end
end
for avF,jHr in ipairs({{"Floor","layers",UXn,zBZ},{"Machines","cpu",KgR,cc3},
{"Stamina","battery-charging",GuE,RJC},{"Twisteds","ghost",Kqd,fx1}})do
local jwE=13+(avF-1)*156
local RZs={}
QqD.readings[avF]=RZs
if avF>1 then RZs.divider=h8S(mke,jwE-8,13,1,56,FoQ)end
RZs.icon=TTo(mke,jHr[2],jwE,13,17,jHr[3])
RZs.title=X2U(mke,jHr[1],jwE+24,8,117,26,15,AkL)
local kij=X2U(mke,jHr[4].Text,jwE,36,144,33,17,TGg)
RZs.value=kij
if avF==2 or avF==3 then
local V1V=h8S(mke,jwE,70,132,4,Alq,2)
RZs.bar=V1V
Jya[avF]={fill=h8S(V1V,0,0,0,4,jHr[3],2)}
QqD.symbols[Jya[avF].fill]=V1V
Kee.set(V1V,"BackgroundColor3",Alq)
Kee.set(Jya[avF].fill,"BackgroundColor3",jHr[3])
end

if avF==3 then
Jya[avF].value=kij
else
jHr[4]:GetPropertyChangedSignal("Text"):Connect(function()kij.Text=jHr[4].Text end)
end
end

local function IL6()
gD1=h8S(vXI,0,0,266,280,Alq,14,0,"CanvasGroup")
gD1.ZIndex=3
gD1.GroupTransparency=1
WdM=U6E("UIScale",gD1,{Scale=1})
ViP()
gD1.Name="RouteOverview"
gD1.Visible=false
local zLt=X2U(gD1,"",12,13,242,35,23,GuE,y8c,Enum.TextXAlignment.Center)
local jn8=m6O("50796B")
local i8o,rMc=133,157
for Row,TL2 in ipairs({57,209})do h8S(gD1,TL2-5,84,10,148,jn8,4)end
h8S(gD1,57,rMc-5,152,10,jn8)
local bwZ={
{{{-16,11},{-16,-8},{9,-8},{13,-4},{13,11},{-16,11}},{{-10,-9},{-10,-13},{3,-13},{3,-9}},{{-10,12},{-10,15}},{{8,12},{8,15}},{{1,-6},{-3,1},{2,1},{-2,8}}},
{{{-16,8},{11,8},{16,12},{12,15},{-13,15},{-17,12},{-16,8}},{{7,8},{13,-11},{7,-11}},{{9,-14},{17,-14},{17,-10},{9,-10},{9,-14}}},
{{{-14,14},{-14,-13},{14,-13},{14,14},{-14,14}},{{0,-12},{0,14}},{{-10,-1},{-7,-4},{-4,-1}},{{4,-2},{7,1},{10,-2}}},
{{{2.0,-6.0},{1.2,-3.0},{-1.0,-0.8},{-4.0,0.0},{-7.0,-0.8},{-9.2,-3.0},{-10.0,-6.0},{-9.2,-9.0},{-7.0,-11.2},{-4.0,-12.0},{-1.0,-11.2},{1.2,-9.0},{2.0,-6.0}},{{-16,13},{-16,9},{-13,5},{-8,3},{0,3},{5,5},{8,9},{8,13}},{{7,-12},{11,-11},{14,-8},{14,-4},{11,-1}},{{10,4},{14,6},{17,10},{17,13}}},
}
for LNp,rg7 in ipairs(bwZ)do
local tAs=LNp%2==1 and 57 or 209
local cHD=LNp<=2 and 87 or 227
local z9p=h8S(gD1,tAs-42,cHD-26,84,52,eKZ,9,1)
for pDP,qJv in ipairs(rg7)do
for Z6M=2,#qJv do
local yQ8,afC=qJv[Z6M-1],qJv[Z6M]
qV5(z9p,42+yQ8[1],26+yQ8[2],42+afC[1],26+afC[2],TGg,2.5)
end
end
end
local hoD={}
for gCD=1,10 do hoD[gCD]=h8S(gD1,0,0,0,3,GuE,2)end
local zMR=h8S(gD1,i8o,rMc,1,1,GuE,20)
zMR.AnchorPoint=Vector2.new(0.5,0.5)
zMR.Visible=false
local kgd=0
local dtt=h8S(gD1,0,0,9,9,TGg,5,1)
dtt.AnchorPoint=Vector2.new(0.5,0.5)
local VGm=U6E("NumberValue",gD1,{Value=0})
local lov,q9A=0,0
local hM3=h8S(gD1,0,0,266,280)
local CuR=h8S(hM3,0,0,0,3,GuE,1)
local zxq={}
for zOH,XUB in ipairs({117,149})do
local D3w=h8S(hM3,0,0,0,2,AkL,1)
local MdM=h8S(hM3,XUB,65,16,16,Alq,8,1)
MdM.AnchorPoint=Vector2.new(0.5,0.5)
zxq[zOH]={x=XUB,arm=D3w,well=MdM,scale=U6E("UIScale",MdM,{Scale=1}),node=h8S(MdM,4,4,8,8,AkL,4)}
end
local function M5J(Q78,XIT,RGz,hXw,wYn,QkJ)
Q78.AnchorPoint=Vector2.new(0.5,0.5)
Q78.Position=UDim2.fromOffset((XIT+hXw)/2,(RGz+wYn)/2)
Q78.Size=UDim2.fromOffset(math.sqrt((hXw-XIT)^2+(wYn-RGz)^2)+1,QkJ)
Q78.Rotation=math.deg(math.atan2(wYn-RGz,hXw-XIT))
end
local function RNv(Rks)
if Rks<=68 then return i8o+lov*Rks,rMc end
local Uhk=math.pi*4
if Rks<68+Uhk then
local KBr=(Rks-68)/8
return i8o+lov*(68+8*math.sin(KBr)),rMc+q9A*(8-8*math.cos(KBr))
end
return i8o+lov*76,rMc+q9A*(8+Rks-68-Uhk)
end
local function N0i()
local Ebm=math.pi*4
local VXa=68+Ebm+36

local ImR=VXa*math.min(VGm.Value,1)
for XR8,ekX in ipairs(hoD)do
local hNi=XR8==1 and 0 or 68+(XR8-2)*Ebm/8
local GQP=XR8==1 and 68 or(XR8==10 and VXa or hNi+Ebm/8)
ekX.Visible=ImR>hNi
if ekX.Visible then
local kxC,VnM=RNv(hNi)
local uak,Mrl=RNv(math.min(GQP,ImR))
M5J(ekX,kxC,VnM,uak,Mrl,3)
end
end
local VUN,rLn=RNv(ImR)
dtt.Position=UDim2.fromOffset(VUN,rLn)
local J73=VGm.Value-1
hM3.Visible=J73>0
if hM3.Visible then
local vJ2=i8o+lov*34
M5J(CuR,vJ2,87,vJ2-lov*34*math.min(J73/0.5,1),87,3)
local UF0=math.clamp((J73-0.5)/0.4,0,1)
for ogU,dHE in ipairs(zxq)do
dHE.arm.Visible=UF0>0
if dHE.arm.Visible then
M5J(dHE.arm,i8o,87,i8o+(dHE.x-i8o)*UF0,87-22*UF0,2)
end
dHE.well.Visible=J73>0.9
if dHE.well.Visible then dHE.scale.Scale=math.min((J73-0.9)*10,1)end
end
end
end
W1w(VGm.Changed:Connect(N0i))
N0i()
local function xSl()
if xKN("InElevator")then return"In elevator",-1,1,zhk end
if not Xgl.Autoplay then return"Paused",0,0,AkL end
if OSA.routeTarget and OSA.routeTarget.Parent then
local PFA=OSA.routeTitle=="Treadmill"
local Zwl=Nrf(OSA.routeTarget)
local rw8=Zwl and(PFA and"Running treadmill"or"Extracting")or OSA.routeTitle
return rw8 or"Machine",PFA and 1 or-1,-1,PFA and UXn or GuE,Zwl,OSA.routeTarget
end
if OSA.routeItem and OSA.routeItem.Parent then
local WxK=OSA.routeItem.Name
local Ch7=WxK:lower():find("candy",1,true)~=nil or WxK=="BonBon"
return Ch7 and"Going to candy"or"Picking up "..WxK:gsub("(%l)(%u)","%1 %2"),0,0,Ch7 and tQD or KgR
end
if GkJ:lower():find("elevator",1,true)then return GkJ,-1,1,zhk end
if GkJ=="Shopping"then return"Shopping",-1,1,KgR end
if GkJ=="Waiting for floor"or GkJ=="Dead / spectating"then return GkJ,0,0,AkL end
if OSA.fleeing then return"Evading",0,0,Kqd end
return"Exploring",0,0,GuE
end
local YmD=false
local J3M,m7Q,Ezx
local mFV=0
local function Osa(U6K)
if mFV==U6K then return end
mFV=U6K
local D9V=VGm.Value
local d7x=math.abs(math.min(U6K,1)-math.min(D9V,1))
local uTv=math.abs(math.max(U6K-1,0)-math.max(D9V-1,0))
local h2N=d7x*(U6K>D9V and 0.75 or 0.45)+uTv*0.4
zvS(VGm,h2N,{Value=U6K},WMv,Enum.EasingDirection.InOut)
end
WMv=function()
local zKG=QqD.values.Route and Xgl.Autoplay and(not aqq or(Hyx=="Farm"and not Kee.editorOpen and not QqD.small))
if zKG~=YmD then
YmD=zKG
gD1.Visible=true
zvS(wIj,0.24,{Value=zKG and 278 or 0})
zvS(gD1,0.18,{GroupTransparency=zKG and 0 or 1},function()
gD1.Visible=YmD
end)
end
if not zKG then return end
local VNe,Wm5,D8L,VIB,sEM,uYN=xSl()
local dwq=Wm5~=lov or D8L~=q9A or uYN~=m7Q or(uYN==nil and VNe~=J3M)
if dwq and VGm.Value>0 then
Osa(0)
return
end
if dwq or VNe~=J3M then
J3M,m7Q,Ezx=VNe,uYN,nil
zLt.Text=VNe;Kee.set(zLt,"TextColor3",VIB)
lov,q9A=Wm5,D8L
Kee.set(CuR,"BackgroundColor3",VIB)
for Crw,ZY4 in ipairs(hoD)do Kee.set(ZY4,"BackgroundColor3",VIB)end
end
zMR.Visible=VNe=="Exploring"and not QqD.reduced()
if zMR.Visible and os.clock()>=kgd then
kgd=os.clock()+2
zvS(zMR,0,{Size=UDim2.fromOffset(8,8),BackgroundTransparency=0.45})
zvS(zMR,1,{Size=UDim2.fromOffset(30,30),BackgroundTransparency=1})
end
if sEM then
local QDk=math.clamp(yth(uYN),0,1)
if QDk~=Ezx then
Ezx=QDk
for TKU,bUK in ipairs(zxq)do
zvS(bUK.node,0.18,{BackgroundColor3=AkL:Lerp(VIB,math.clamp(QDk*2-TKU+1,0,1))})
end
end
end
if sEM and VGm.Value>=1 then
Osa(2)
else
Osa(Wm5==0 and 0 or 1)
end
end
table.insert(e02,WMv)
end
IL6()
local yp8=h8S(bKf,0,17,163,36,Alq,10,1)
local u8m,W7k,xlL={},{},{}
QqD.lastPage="Farm"
local LEs=U6E("NumberValue",Fwk,{Name="AdvancedAmount",Value=0})
local BFL="discord.gg/4vmQzwzvUD"

local WIE=h8S(Fwk,14,84,636,49,nil,0,0,"CanvasGroup")
local yjL=h8S(WIE,3,3,432,43,eKZ,10,1,"TextButton")
local Czs=h8S(WIE,447,3,186,43,eKZ,10,1,"TextButton")
Czs.Name="DiscordBanner"
TTo(yjL,"sliders-horizontal",14,11,21,GuE)
TTo(Czs,"radio",12,11,21,KgR)
QqD.exploreText=X2U(yjL,"Explore advanced controls  ›",46,0,375,43,16,TGg)
QqD.hintNames[yjL]="Open Advanced"
QqD.communityText=X2U(Czs,"Community  ›",41,0,135,43,16,GuE,LEe,Enum.TextXAlignment.Center)
QqD.farmFit=U6E("UIScale",G3n.Farm,{Scale=1})
QqD.routine=Fui
QqD.feed=A3l


function QqD.layout(b6T,z0r)
local P5n=z4p.smallView(z0r)
local CU7=P5n or QqD.values.Sidebar=="Icons"
local VJE=QqD.tight and 50 or CU7 and 64 or 184
local GIf=QqD.slim and 328 or P5n and math.clamp(math.floor((z0r.Y-14)/0.9),370,581)or 581
QqD.compact=CU7
if QqD.small~=P5n then
QqD.small=P5n
QqD.controls.Sidebar()
QqD.controls.Position()
if Hyx=="Find"and QqD.find then QqD.find()end
end
D1t,MJO=664+(VJE-2)*b6T,GIf+(QqD.slim and 0 or 3*b6T)
if QqD.inPortrait then return end
if QqD.lastHeight==GIf and QqD.lastCompact==CU7 then return end
QqD.lastHeight,QqD.lastCompact=GIf,CU7
p09.Size=UDim2.fromOffset(VJE,GIf-(QqD.slim and 54 or 72))
huW.Size=UDim2.fromOffset(2,GIf-(QqD.slim and 54 or 72))
OgL.Visible=not CU7
for eQq,bi5 in ipairs(ZZx)do
bi5.bar.Visible=true
bi5.bar.Position=UDim2.fromOffset(CU7 and 12 or 18,vFp(bi5.index)-11)
bi5.bar.Size=UDim2.fromOffset(CU7 and VJE-24 or 148,2)
end
for Lbt,wRy in pairs(TYW)do
local nKV=vFp(wRy.index)
wRy.button.Size=UDim2.fromOffset(QqD.tight and 40 or CU7 and 44 or 154,38)
wRy.button.Position=UDim2.fromOffset(QqD.tight and 4 or CU7 and 9 or 14,nKV)
wRy.title.Visible=not CU7
wRy.mark.Position=UDim2.fromOffset(CU7 and 0 or 143,10)
wRy.icon.Position=UDim2.fromOffset(QqD.tight and 10 or CU7 and 12 or 10,9)
end
p09.CanvasSize=UDim2.fromOffset(0,vFp(#GzR)+38+(CU7 and 14 or 42))
QqD.revealTab()
local QPk=581-GIf-(QqD.slim and 26 or 0)
for Oo7,fmq in pairs(nci)do
fmq.Size=UDim2.fromOffset(638,489-QPk)
end
for WUS,uiM in pairs(QqD.panels)do
local qAs=uiM.baseHeight-QPk+((QqD.slim and uiM.page=="Farm")and 52 or 0)
WUS.Size=UDim2.fromOffset(WUS.Size.X.Offset,qAs)
uiM.body.Size=UDim2.fromOffset(uiM.body.Size.X.Offset,qAs-uiM.body.Position.Y.Offset-8)
end
B59.Size=UDim2.fromOffset(636,269-QPk+(QqD.slim and 52 or 0))


local dup=GIf>=490
local jog=math.min(1,(GIf-(QqD.slim and 70 or 102)-(dup and 56 or 0))/359)
QqD.deckRatio=QqD.shortWide and 1 or jog
QqD.hasHint=dup
local lzX=GIf<408 or QqD.tight
QqD.fullEditor=lzX
QqD.editor.fit.Scale=math.min(1,(GIf-(lzX and 4 or 76))/((QqD.shortWide or QqD.tight)and 359 or 415))
QqD.editor.layer.AnchorPoint=Vector2.new(0,lzX and 73/GIf or 0)
QqD.editor.layer.Size=UDim2.new(1,0,1,lzX and 0 or-73)
if QqD.reflow then QqD.reflow()end
end



;(function()
local yEo={}
local lSQ=U6E("UIScale",yp8,{Scale=1})
local wiz=U6E("UIScale",V3f,{Scale=1})
local y2n=U6E("UIScale",T2H,{Scale=1})
local function v2k(Mhv,tzx,h4Q)
local xNT=yEo[Mhv]
if not xNT then xNT={};yEo[Mhv]=xNT end
if xNT[tzx]==nil then xNT[tzx]=Mhv[tzx]end
Mhv[tzx]=h4Q
end
local function iS4(a3h,z2Y,GOl,wmy,fyo)
if z2Y then v2k(a3h,"Position",UDim2.fromOffset(z2Y,GOl))end
if wmy then v2k(a3h,"Size",UDim2.fromOffset(wmy,fyo))end
end
local function sWK(hlV)
return hlV.X>0 and hlV.X<620
and(hlV.Y>hlV.X or(hlV.X<480 and(hlV.Y-4)*712>=(hlV.X-4)*464)or(hlV.X<561 and hlV.Y>=418))
end


local oFz={height=728,step=69,quick=58,meters=162,pitch=77,value=36,bar=70,tabs=61,tab=51,hint=55,divider=56,mark=16}
local UQg={height=632,step=51,quick=45,meters=128,pitch=62,value=23,bar=56,tabs=53,tab=46,hint=47,divider=48,mark=14}
local rfY={height=540,step=47,quick=42,meters=100,pitch=50,value=17,bar=45,tabs=43,tab=38,hint=0,divider=38,mark=10}
local function Fn2(uKg)
if uKg.Y<490 then return rfY end
return uKg.Y<590 and UQg or oFz
end
local function bHL()
local R23=table.find(Kee.order,Kee.edited and"Custom"or Kee.name)
if R23 then Kee.positionPreset(R23,0)end
end
local function qJV()
for YHc,B5U in pairs(QqD.smallInputs)do
local cJJ=YHc.Size
local KCC=(QqD.tight or QqD.micro)and B5U==32 and 36 or B5U
if YHc.Parent and(QqD.slim or QqD.micro or B5U==32)and cJJ.Y.Offset<KCC then
if KCC==36 then
local gLz=YHc.Position
v2k(YHc,"Position",UDim2.new(gLz.X.Scale,gLz.X.Offset,gLz.Y.Scale,gLz.Y.Offset-2))
end
v2k(YHc,"Size",UDim2.new(cJJ.X.Scale,cJJ.X.Offset,0,KCC))
end
end
end
local function qBk()
v2k(lSQ,"Scale",1.07)
v2k(wiz,"Scale",1.11)
iS4(cKz,17,4)
iS4(Vul,78,-2)
iS4(RXx,79,34)
iS4(yGX,0,34)
iS4(N8m,0,52)
v2k(fLR,"Size",UDim2.new(1,-409,0,52))
iS4(V8G,18,84,164,46)
qJV()
end



local function cAn(sww)
local RvM=sww and 46 or 57
local fqA=sww and 54 or 61
local w5g=RvM+9
iS4(nv8,-3,219,636,w5g+fqA+8)
iS4(mGy,3,4,630,w5g+fqA)
for APm,b6A in ipairs(QqD.quick)do
iS4(b6A.button,(APm-1)*214,0,202,RvM)
v2k(b6A.glyph,"Visible",false)
iS4(b6A.caption,11,math.floor((RvM-37)/2),136,37)
iS4(b6A.track,153,math.floor((RvM-23)/2))
end
iS4(mke,0,w5g,630,fqA)
for vLG,Sxg in ipairs(QqD.readings)do
local Lxy=13+(vLG-1)*156
iS4(Sxg.icon,Lxy,sww and 5 or 8)
iS4(Sxg.title,Lxy+24,sww and 1 or 4,117,24)
iS4(Sxg.value,Lxy,sww and 20 or 24,144,26)
if Sxg.bar then iS4(Sxg.bar,Lxy,fqA-8)end
if Sxg.divider then iS4(Sxg.divider,Lxy-8,6,1,fqA-12)end
end
end
function QqD.shortFarm(Ohm)
if not QqD.slim then return end
local xMa=Ohm>=0.5
if xMa==QqD.shortHero then return end
QqD.shortHero=xMa
v2k(QqD.heroLeft,"Visible",not xMa)
v2k(QqD.heroRight,"Visible",not xMa)
if xMa then
iS4(TYP,nil,nil,630,89)
v2k(TYP,"ClipsDescendants",true)
v2k(y2n,"Scale",0.64)
iS4(T2H,501,1)
iS4(eig,234,9,160,21)
if QqD.heroModeBtn then iS4(QqD.heroModeBtn,86,9,140,21)end
iS4(ltC,nil,nil,251,48)
v2k(ltC,"TextSize",32)
iS4(V8G,290,4,164,42)
iS4(QqD.decisionHost,290,46,205,42)
for kqB,QmH in ipairs(QqD.decision)do iS4(QmH,nil,nil,204,QmH.Size.Y.Offset)end
iS4(QqD.thinkBar,0,95,630,44)
iS4(QqD.thinkFxClip,0,0,630,44)
iS4(B59,-3,147)
else
iS4(TYP,nil,nil,630,141)
v2k(TYP,"ClipsDescendants",false)
v2k(y2n,"Scale",1)
iS4(T2H,450,5)
iS4(eig,234,9,180,21)
if QqD.heroModeBtn then iS4(QqD.heroModeBtn,86,9,140,21)end
iS4(ltC,nil,nil,405,48)
v2k(ltC,"TextSize",41)
iS4(V8G,18,84,164,46)
iS4(QqD.decisionHost,198,86,245,42)
for dZD,ttm in ipairs(QqD.decision)do iS4(ttm,nil,nil,245,ttm.Size.Y.Offset)end
iS4(QqD.thinkBar,0,155,630,54)
iS4(QqD.thinkFxClip,0,0,630,54)
v2k(QqD.thinkMeta,"Visible",true)
iS4(QqD.thinkMeta,148,7,260,22)
iS4(QqD.thinkPill,502,7,112,22)
iS4(QqD.thinkTrack,16,38,598,5)
iS4(QqD.thinkHit,10,29,610,24)
for QHU,o5T in ipairs(QqD.thinkTicks)do
local XTe=math.round(((QHU-1)/3)*598)-1
iS4(o5T,math.clamp(XTe,0,596),-2,2,9)
end
iS4(B59,-3,223)
end
end
function QqD.prepareLayout(SI2)
local p3D=sWK(SI2)and SI2.Y<421
local h8H=not p3D and SI2.Y<384 and SI2.X>SI2.Y
local D7F=h8H and SI2.Y<330
local Iy5=SI2.X<562 and SI2.X>SI2.Y and not sWK(SI2)
if QqD.inPortrait and sWK(SI2)and QqD.micro==p3D and QqD.phoneLayout==Fn2(SI2)then return end
if not QqD.inPortrait and D7F==(QqD.slim==true)and QqD.shortWide==h8H and QqD.tight==Iy5 and QqD.micro==p3D then return end
QqD.slim,QqD.shortWide,QqD.tight=D7F,h8H,Iy5
QqD.micro=p3D
QqD.shortHero=nil
QqD.inPortrait,QqD.phoneLayout=false,nil
for Gzy,Yke in pairs(yEo)do
for Qd1,Er3 in pairs(Yke)do Gzy[Qd1]=Er3 end
end
table.clear(yEo)
QqD.lastHeight=nil
if D7F then qBk()end
if Iy5 then

v2k(lSQ,"Scale",1.14)
v2k(wiz,"Scale",1.14)
v2k(RXx,"TextSize",15)
end
if Iy5 or p3D then
for MbE,oaF in ipairs(Vd7.slots)do
iS4(oaF,nil,nil,oaF.Size.X.Offset,36)
for u8P,y3O in ipairs(oaF:GetChildren())do
if y3O:IsA("GuiObject")then
local uRc=y3O.Position
v2k(y3O,"Position",UDim2.new(uRc.X.Scale,uRc.X.Offset,uRc.Y.Scale,uRc.Y.Offset+2))
end
end
end
if Iy5 and not D7F then qJV()end
end
if h8H then cAn(D7F)end
if h8H or Iy5 then


local jYX=QqD.editor
iS4(jYX.panel,nil,nil,630,359)
iS4(jYX.heading,nil,nil,162,45)
v2k(jYX.heading,"Text","Themes")
v2k(jYX.emblem,"Visible",false)
iS4(jYX.picker,0,51,205,253)
iS4(jYX.right,212,0)
iS4(jYX.reset,1,315,96,42)
iS4(jYX.done,105,315,96,42)
for NxG,QU9 in ipairs({jYX.reset,jYX.done})do
iS4(QU9:FindFirstChildOfClass("TextLabel"),0,0,96,42)
end
end
bHL()
end
local function Ngu(fVc)
local Fxb=QqD.editor
QqD.fullEditor=false
Fxb.layer.AnchorPoint=Vector2.zero
Fxb.layer.Size=UDim2.new(1,0,1,-73)
iS4(Fxb.panel,nil,nil,418,fVc==rfY and 512 or 626)
v2k(Fxb.fit,"Scale",fVc==rfY and 0.86 or 0.89)
iS4(Fxb.heading,nil,nil,172,45)
v2k(Fxb.heading,"Text","Themes")
v2k(Fxb.emblem,"Visible",false)
iS4(Fxb.reset,202,2)
iS4(Fxb.done,308,2)
iS4(Fxb.picker,3,53,412,fVc==rfY and 91 or 184)
v2k(Fxb.picker,"CanvasSize",UDim2.fromOffset(0,math.ceil(#Kee.order/2)*45+3))
for EbZ,P8K in ipairs(Fxb.presets)do
iS4(P8K.button,2+(EbZ-1)%2*205,2+math.floor((EbZ-1)/2)*45)
if fVc==rfY then
iS4(P8K.title,nil,nil,128,40)
for XlZ,D3H in ipairs(P8K.chips)do iS4(D3H,136+(XlZ-1)*16,11,13,18)end
end
end
iS4(Fxb.right,0,fVc==rfY and 151 or 252)
bHL()
end
local function gY8(pQ2)
local WbY=pQ2~=oFz
iS4(WIE,14,WbY and 130 or 137,372,49)
iS4(yjL,nil,nil,198,43)
iS4(Czs,212,3,157,43)
v2k(QqD.exploreText,"Text","All controls  ›")
iS4(QqD.exploreText,nil,nil,145,43)
iS4(QqD.communityText,36,0,119,43)
local uow=pQ2.step
local ul9=uow*3+pQ2.meters
if QqD.thinkBar then
iS4(QqD.thinkBar,0,151,366,48)
iS4(QqD.thinkFxClip,0,0,366,48)
iS4(QqD.thinkMeta,0,0,0,0)
v2k(QqD.thinkMeta,"Visible",false)
iS4(QqD.thinkPill,248,6,106,22)
iS4(QqD.thinkTrack,14,35,338,5)
iS4(QqD.thinkHit,8,25,350,22)
for AXW,UH3 in ipairs(QqD.thinkTicks)do
local xic=math.round(((AXW-1)/3)*338)-1
iS4(UH3,math.clamp(xic,0,336),-2,2,9)
end
end
iS4(nv8,-3,211,372,ul9+8)
iS4(mGy,3,4,366,ul9)
for M5z,zdt in ipairs(QqD.quick)do
iS4(zdt.button,0,(M5z-1)*uow,366,pQ2.quick)
iS4(zdt.caption,60,math.floor((pQ2.quick-37)/2),232,37)
iS4(zdt.track,309,math.floor((pQ2.quick-23)/2))
if WbY then iS4(zdt.glyph,15,math.floor((pQ2.quick-31)/2))end
end
iS4(mke,0,uow*3,366,pQ2.meters)
for yK8,mVQ in ipairs(QqD.readings)do
local KeQ=21+(yK8-1)%2*179
local eQi=math.floor((yK8-1)/2)*pQ2.pitch
iS4(mVQ.icon,KeQ,eQi+(WbY and 6 or 13))
iS4(mVQ.title,KeQ+24,eQi+(WbY and 1 or 8))
iS4(mVQ.value,KeQ,eQi+pQ2.value)
if mVQ.divider then
v2k(mVQ.divider,"Visible",yK8%2==0)
iS4(mVQ.divider,KeQ-18,eQi+(WbY and 6 or 13),1,pQ2.divider)
end
if mVQ.bar then iS4(mVQ.bar,KeQ,eQi+pQ2.bar)end
end
v2k(TYP,"ClipsDescendants",true)
v2k(y2n,"Scale",0.58)
v2k(QqD.heroLeft,"Visible",false)
v2k(QqD.heroRight,"Visible",false)
v2k(ltC,"TextSize",25)
iS4(ltC,nil,nil,192,48)
iS4(eig,228,9,92,21)
if QqD.heroModeBtn then iS4(QqD.heroModeBtn,86,9,134,21)end
if QqD.fact then iS4(QqD.fact,nil,nil,188,52)end
end
local function f7L(oIa)
local lTM=(oFz.height-oIa.height)/2
for NTq,Wy3 in pairs(nci)do
if NTq~="Farm"then Wy3.Size=UDim2.fromOffset(320,588-lTM*2)end
end
for x5S,I1a in pairs(QqD.panels)do
local X6L=x5S.Parent==B59
local eRp=x5S.Position.X.Offset>200
local JHq=X6L and(eRp and 219-lTM or 4)or(eRp and 294-lTM or 0)
local k8M=(X6L and 203 or 282)-lTM

if oIa==rfY and I1a.page=="Settings"then
k8M+=eRp and 44 or-44
if eRp then JHq-=44 end
end
local t7t=X6L and(eRp and 12 or 0)or 0
iS4(x5S,t7t,JHq,x5S.Size.X.Offset,k8M)
I1a.body.Size=UDim2.fromOffset(I1a.body.Size.X.Offset,k8M-I1a.body.Position.Y.Offset-8)
end
iS4(B59,-3,211,326,422-lTM*2)
p09.Size=UDim2.fromOffset(64,586-lTM*2)
huW.Size=UDim2.fromOffset(2,586-lTM*2)
p09.CanvasSize=UDim2.fromOffset(0,oIa.tabs*(#GzR-1)+oIa.tab+16)
p09.CanvasPosition=Vector2.zero
v2k(OgL,"Visible",false)
for rMj,kFx in ipairs(ZZx)do v2k(kFx.bar,"Visible",false)end
for n16,HE0 in pairs(TYW)do
local sGk=8+(HE0.index-1)*oIa.tabs
HE0.button.Size=UDim2.fromOffset(49,oIa.tab)
HE0.button.Position=UDim2.fromOffset(8,sGk)
v2k(HE0.title,"Visible",false)
HE0.icon.Position=UDim2.fromOffset(14,math.floor((oIa.tab-19)/2))
HE0.mark.Position=UDim2.fromOffset(0,oIa.mark)
end
end
function QqD.portrait(WEh,smi)
if not sWK(smi)then return end


local a4y=Fn2(smi)
local Uvl=QqD.micro
D1t,MJO=400,a4y.height-(Uvl and 76 or 0)
if not QqD.inPortrait then
QqD.inPortrait,QqD.phoneLayout=true,a4y
QqD.endGesture()
v2k(lSQ,"Scale",Uvl and 1.06 or 1.26)
v2k(wiz,"Scale",Uvl and 1.07 or 1.28)
if Uvl then

for hab,Aw8 in ipairs({cKz,Vul,RXx})do v2k(Aw8,"Visible",false)end
iS4(yGX,0,34)
iS4(N8m,0,52)
iS4(fLR,nil,nil,21,53)
iS4(V3f,nil,nil,101,34)
for Y8x,dYJ in ipairs(u8m)do
iS4(dYJ,dYJ.Position.X.Offset,1,dYJ.Size.X.Offset,34)
end
else iS4(fLR,nil,nil,284,69)end
gY8(a4y)
f7L(a4y)
qJV()
Ngu(a4y)
if Uvl then
QqD.fullEditor=true
QqD.editor.layer.AnchorPoint=Vector2.new(0,73/MJO)
QqD.editor.layer.Size=UDim2.fromScale(1,1)
end
end
QqD.farmFit.Scale=1
Vul.TextSize=23
Vul.Size=UDim2.fromOffset(210,37)
RXx.Size=UDim2.fromOffset(210,15)
bKf.Size=UDim2.fromOffset(D1t,Uvl and 53 or 71)
yGX.Size=UDim2.fromOffset(D1t,19)
N8m.Size=UDim2.fromOffset(D1t,3)
yp8.Position=Uvl and UDim2.fromOffset(22,7)or UDim2.fromOffset(17,82)
V3f.Position=Uvl and UDim2.fromOffset(200,9)or UDim2.fromOffset(253,84)
Kee.shortcut.Position=Uvl and UDim2.fromOffset(314,8)or UDim2.fromOffset(D1t-102,17)
E31.Position=Uvl and UDim2.fromOffset(356,8)or UDim2.fromOffset(D1t-56,17)
WIE.Visible=a4y~=rfY and WEh<0.5 and not Kee.editorOpen
local qAk=a4y.hint
uWt.Position=UDim2.fromOffset(63*WEh,(Uvl and-26 or 50)+qAk*(1-WEh))
p09.Position=UDim2.fromOffset(-64*(1-WEh),Uvl and 54 or 129)
huW.Position=UDim2.fromOffset(64*WEh-2,Uvl and 54 or 129)
nci.Farm.Size=UDim2.fromOffset(374-48*WEh,a4y.height-140-qAk*(1-WEh))
G3n.Farm.Position=UDim2.fromOffset(4,4)
local I7P=366-52*WEh
iS4(TYP,nil,nil,I7P,141)
iS4(T2H,I7P-100,8)
for PRN,XkX in ipairs(QqD.decision)do
iS4(XkX,nil,nil,I7P-208,XkX.Size.Y.Offset)
end
end
end)()
local function GCp()
QqD.hint(nil,false)
local dkk=LEs.Value
local kfB=vXI.AbsoluteSize
QqD.prepareLayout(kfB)
QqD.layout(dkk,kfB)
QqD.shortFarm(dkk)
local DLH=QqD.tight and 50 or QqD.compact and 64 or 184
local A6s=QqD.deckRatio+(1-QqD.deckRatio)*dkk
QqD.farmFit.Scale=A6s
G3n.Farm.Position=UDim2.fromOffset(4+315*(1-A6s),4)
nci.Farm.Size=UDim2.fromOffset(638,math.max(489-(584-MJO)+(QqD.slim and 29 or 0),(QqD.shortWide and 344 or 425)*A6s+8))
WIE.GroupTransparency=math.min(1,dkk*2)
WIE.Visible=dkk<0.5 and QqD.hasHint
Vul.TextSize=math.round((QqD.tight and 18 or QqD.slim and 20 or 22)+(QqD.tight and 5 or QqD.compact and 3 or 7)*dkk)
Fwk.Size=UDim2.fromOffset(D1t,MJO)
bKf.Size=UDim2.fromOffset(D1t,QqD.slim and 53 or 71)
yGX.Size=UDim2.fromOffset(D1t,19)
N8m.Size=UDim2.fromOffset(D1t,3)
local l1k=D1t-(QqD.tight and 421 or QqD.slim and 404 or 382)
local A9m=l1k-14
if not QqD.inPortrait then
fLR.Size=UDim2.fromOffset(math.max(0,l1k-8),QqD.slim and 52 or 69)
end
Vul.Size=UDim2.fromOffset(A9m-78,37)
RXx.Size=UDim2.fromOffset(A9m-79,15)
yp8.Position=UDim2.fromOffset(l1k,QqD.slim and 7 or 17)
V3f.Position=UDim2.fromOffset(D1t-(QqD.tight and 225 or QqD.slim and 221 or 211),QqD.slim and 9 or 19)
Kee.shortcut.Position=UDim2.fromOffset(D1t-102,QqD.slim and 8 or 17)
E31.Position=UDim2.fromOffset(D1t-56,QqD.slim and 8 or 17)
uWt.Position=UDim2.fromOffset((DLH-1)*dkk,QqD.slim and-26 or(QqD.hasHint and 56 or 0)*(1-dkk))
p09.Position=UDim2.fromOffset(-DLH*(1-dkk),QqD.slim and 55 or 73)
p09.Visible=dkk>0 and not Kee.editorOpen
huW.Position=UDim2.fromOffset(DLH*dkk-2,QqD.slim and 55 or 73)
huW.Visible=p09.Visible
p09.ScrollBarImageTransparency=dkk>0 and 0.25 or 1
B59.Visible=dkk>0
B59.GroupTransparency=math.min(1,(1-dkk)*2)
nv8.Visible=dkk<1
nv8.GroupTransparency=math.min(1,dkk*2)
QqD.grip.Visible=not QqD.small and not Kee.editorOpen
if QqD.portrait then QqD.portrait(dkk,kfB)end


local t82=Kee.editorOpen and QqD.inPortrait
local mjW=Kee.editorOpen and QqD.fullEditor
if mjW then
QqD.refocus(bKf,QqD.editor.done)
elseif t82 then
QqD.refocus(yp8,QqD.editor.done)
QqD.refocus(V3f,QqD.editor.done)
end
bKf.Interactable=not mjW
yp8.Interactable=not t82
V3f.Interactable=not t82
if QqD.confirming then QqD.placeConfirmation()end
QqD.location()
ViP()
end
QqD.redraw=GCp
W1w(LEs.Changed:Connect(GCp))
local function ze7(kBL)
Kee.close(true)
if Hyx and afe==kBL then QqD.savePalette();return end
local LDv=Hyx==nil
if not LDv then QqD.resumeAdvanced=nil end
afe=kBL
vFh,xuV=nil,nil
p09.Interactable=not afe
B59.Interactable=not afe
nv8.Interactable=afe
rPl(afe and"Farm"or QqD.lastPage)
if not LDv then QqD.saveControls()end
zvS(LEs,LDv and 0 or 0.36,{Value=afe and 0 or 1},GCp)
for zpZ,Oki in ipairs(u8m)do
local cuM=(zpZ==1)==afe
Kee.set(Oki,"BackgroundColor3",cuM and GuE or Alq)
Kee.set(W7k[zpZ],"TextColor3",cuM and Alq or TGg)
xlL[zpZ].Visible=cuM
if cuM then Kee.set(xlL[zpZ],"BackgroundColor3",Alq)end
end
ViP()
QqD.savePalette()
end
function QqD.switchMode(CPY)
if not CPY and afe and QqD.manual then
QqD.manual.requestAdvanced()
else
ze7(CPY)
end
end
sQR(yjL,function()QqD.switchMode(false);QqD.refocus(yjL,u8m[2])end)
for EIL,MRN in ipairs({"Simple","Advanced"})do
local O8r,zVo=EIL==1 and 3 or 75,EIL==1 and 69 or 85
local dMe=h8S(yp8,O8r,2,zVo,32,Alq,7,0,"TextButton")
u8m[EIL]=dMe
local vUM=h8S(dMe,math.floor(zVo/2)-8,27,16,2,Alq,1)
QqD.symbols[vUM]=dMe
xlL[EIL]=vUM
W7k[EIL]=X2U(dMe,MRN,3,1,zVo-6,30,15,TGg,LEe,Enum.TextXAlignment.Center)
if EIL==2 then QqD.modeCaption=W7k[EIL];dMe.Name="Advanced"end
sQR(dMe,function()QqD.switchMode(EIL==1)end)
end

local function XRv()
if not vXI.Interactable then return end
vXI.Interactable=false
Ygf(vXI)
local isl=h8S(MJG,0,0,460,214,PsU,18,3,"CanvasGroup")
isl.ZIndex=2
isl.Name="DiscordPrompt"
isl.AnchorPoint=Vector2.new(0.5,0.5)
isl.Position=UDim2.fromScale(0.5,0.5)
local LOi=U6E("UIScale",isl,{Scale=1})

local function jiR()
local tXI=vXI.AbsoluteSize
LOi.Scale=math.max(0.01,math.min(1,(tXI.X-16)/460,(tXI.Y-16)/214))
end
local by2=vXI:GetPropertyChangedSignal("AbsoluteSize"):Connect(jiR)
jiR()
local fuS=Enum.TextXAlignment.Center
local t9G=h8S(isl,0,0,460,49,m6O("A32139"),17)
h8S(t9G,0,29,460,20,m6O("A32139"))
h8S(t9G,0,48,460,3,Alq)
local Neh=h8S(t9G,14,8,35,32,GuE,9,2)
TTo(Neh,"tv",6,4,23,Alq)
X2U(t9G,"Vee's Controller",60,0,380,49,24,TGg,y8c)
local dtL=X2U(isl,"Join the community",8,58,444,34,20,TGg,LEe,fuS)
local ne0=h8S(isl,86,98,288,39,Alq,10)
X2U(ne0,BFL,0,0,288,39,20,GuE,vuO,fuS)
local YB4
local function KmA()
if not isl.Interactable then return end
QqD.closeCommunity=nil
Ygf(isl)
isl.Interactable=false
zvS(isl,0.14,{GroupTransparency=1},function()
by2:Disconnect()
QqD.releaseFeedback(isl)
vXI.Interactable=true
QqD.refocus(isl,YB4 or E31)
isl:Destroy()
end)
end
QqD.closeCommunity=KmA
local LkB="https://"..BFL
local vjP={}
local Z4m=false
local function yIE()
for fXJ,i0q in ipairs(vjP)do i0q.Visible=false end
ne0.Visible=false
dtL.Text="Select and copy the Discord invite"
local G5J=KsE(isl,42,98,376,LkB)
G5J.Name="DiscordInvite"
G5J.Size=UDim2.fromOffset(376,39)
G5J.TextSize,G5J.TextXAlignment=18,fuS
G5J.Focused:Connect(function()
task.defer(function()
if G5J.Parent and G5J:IsFocused()then
G5J.CursorPosition=#LkB+1
G5J.SelectionStart=1
end
end)
end)
G5J.FocusLost:Connect(function()G5J.Text=LkB end)
local kjZ=h8S(isl,124,153,212,45,GuE,10,2,"TextButton")
X2U(kjZ,"Continue",0,0,212,45,17,Alq,LEe,fuS)
QqD.refocus(isl,kjZ)
sQR(kjZ,function()
if not kjZ.Interactable then return end
kjZ.Interactable=false
G5J:ReleaseFocus(false)
KmA()
end,true)
pcall(function()G5J:CaptureFocus()end)
end
local function i8t(YhV)
if type(YhV)~="function"then return false end
local Uey,wXe,XsY=pcall(YhV,LkB)

return Uey and wXe~=false and not(wXe==nil and XsY~=nil)
end
local function H9Y(Rmo,t9x,AQC,mQh,NsX,ayy)
local hO1=h8S(isl,t9x,153,AQC,45,mQh,10,2,"TextButton")
table.insert(vjP,hO1)
X2U(hO1,Rmo,0,0,AQC,45,17,NsX,LEe,fuS)
sQR(hO1,function(Ray)
if Z4m then return end
Z4m=true
if ayy then
local BPb=(Ray and Ray.UserInputType==Enum.UserInputType.Touch)
or(hc9.TouchEnabled and not hc9.MouseEnabled)
if not BPb and(i8t(openurl)or i8t(open_url)or i8t(openbrowser))then
KmA()
elseif i8t(setclipboard)or i8t(toclipboard)or i8t(set_clipboard)then
KmA()
Ym1("Discord","Discord invite copied!")
else
yIE()
end
return
end
KmA()
end,true)
end
H9Y("Open or copy invite",16,248,GuE,Alq,true)
H9Y("Back",274,170,FoQ,TGg,false)
YB4=QqD.refocus(vXI,vjP[2])
end
sQR(Czs,XRv)
WbM(UHQ,"Community","radio",GuE,function()
QqD.cancelDialogs()
XRv()
end)
local function ekW()

local Tot={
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
local k6y=Random.new()
local WvT,sZG,bPH=#Tot,0,nil
local function XAY(zae)
WvT+=1
if WvT>#Tot then
for F1U=#Tot,2,-1 do
local npf=k6y:NextInteger(1,F1U)
Tot[F1U],Tot[npf]=Tot[npf],Tot[F1U]
end
if Tot[1]==bPH then Tot[1],Tot[2]=Tot[2],Tot[1]end
WvT=1
end
bPH=Tot[WvT]
sZG=zae+k6y:NextInteger(5,10)
end

local wti=h8S(vXI,0,0,0,0)
wti.Size=UDim2.fromScale(1,1)
local t9K=0
local function pNs()
local UIa=tostring(QqD.values and QqD.values.Position or"")
local LnK=LN9.Visible and UIa:find("Top",1,true)==nil
wti.Visible=not LnK and(not aqq or t9K>=80)
end
Am4=function(lMM)t9K=lMM;pNs()end
W1w(LN9:GetPropertyChangedSignal("Visible"):Connect(pNs))
ViP()
local zEy=h8S(wti,0,0,400,54,eKZ,12,2,"CanvasGroup")
zEy.Name="VeeIntermission"
zEy.AnchorPoint=Vector2.new(0.5,1)
zEy.Position=UDim2.new(0.5,0,1,6)
zEy.GroupTransparency=1
zEy.Visible=false
local KjR,EMR=rdb(zEy,5,3)
local VRW=U6E("UIScale",KjR,{Scale=0.37})
local ilt=X2U(zEy,"GARDENVIEW TRIVIA",11,3,280,17,12,GuE,vuO)

local function n0M(rCX,QXQ,HcU,LnX,cYl,YOX,QzJ)
local t6j=h8S(rCX,QXQ,HcU,LnX,cYl,nil,0,0,rCX==TYP and"CanvasGroup"or"Frame")
t6j.ClipsDescendants=true
local Eup=h8S(t6j,0,0,LnX,cYl)
Eup.Size=UDim2.fromScale(1,1)
local Grl=X2U(Eup,"",0,0,LnX,cYl,YOX,QzJ,LEe)
local qMv=X2U(Eup,"",0,0,LnX,cYl,YOX,QzJ,LEe)
for nPr,K1V in ipairs({Grl,qMv})do
K1V.Size=UDim2.fromScale(1,1)
K1V.TextWrapped=true
K1V.TextScaled=true
U6E("UITextSizeConstraint",K1V,{MinTextSize=10,MaxTextSize=YOX})
end
qMv.Position=UDim2.fromScale(0,1)
local erW
local function Gc4(f0g)
if erW==f0g then return end
zvS(Eup,0,{Position=UDim2.fromScale(0,0)})
Grl.Text=erW or f0g or""
qMv.Text=f0g or""
if erW and f0g then
zvS(Eup,0.48,{Position=UDim2.fromScale(0,-1)})
end
erW=f0g
end
return t6j,Gc4,function(tT5)
Grl:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(tT5)
qMv:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(tT5)
end
end
local pAj,eZt,aAt=n0M(zEy,11,20,380,35,15,TGg)
local uhv,b50=n0M(TYP,17,30,393,52,20,Alq)
QqD.fact=uhv
uhv.Visible=false
uhv.GroupTransparency=1

local function Cr3(gJE,IL7,Kas,i6E)
local Dfl=false
return function(PIL)
if Dfl==PIL then return end
Dfl=PIL
gJE.Visible=true
local OyX=Kas and Kas(PIL)or{}
OyX.GroupTransparency=PIL and 0 or 1
zvS(gJE,IL7,OyX,function()
if not PIL then
gJE.Visible=false
if i6E then i6E()end
end
end)
end
end
local FVu=Cr3(zEy,0.24,function(OP8)
return{Position=UDim2.new(0.5,0,1,OP8 and-14 or 6)}
end,function()eZt(nil)end)
local aC9=Cr3(uhv,0.2,function(OHi)
return{Position=UDim2.fromOffset(17,OHi and 30 or 37)}
end,function()b50(nil)end)
uhv.Position=UDim2.fromOffset(17,37)
local yPg=false

do
local Q3S=h8S(vXI,0,0,280,115,eKZ,12,2,"CanvasGroup")
Q3S.Name="TwistedHover"
Q3S.Visible=false
Q3S.GroupTransparency=1
local QZL=Cr3(Q3S,0.12)
Q3S.ZIndex=10
TTo(Q3S,"ghost",12,9,22,UXn)
local igM=X2U(Q3S,"",40,6,226,26,19,TGg,y8c)
local IpM=X2U(Q3S,"",12,32,256,34,14,AkL)
IpM.TextWrapped=true
local YMz=X2U(Q3S,"",12,66,256,20,14,TGg,vuO)
local PZp=X2U(Q3S,"",12,87,256,20,15,Kqd)
for Nwj,KaG in ipairs({igM,IpM,YMz,PZp})do QqD.fitLabel(KaG,10)end
local function gtF(xJK,oVS,exD)
local EdQ,Kgi=xJK.AbsolutePosition,xJK.AbsoluteSize
return xJK.Visible and oVS>=EdQ.X and oVS<EdQ.X+Kgi.X and exD>=EdQ.Y and exD<EdQ.Y+Kgi.Y
end
local mQe=0
W1w(XDc.Heartbeat:Connect(function(OWh)
if Xgl.TrueAFK or not QqD.values.Hints or not hc9.MouseEnabled then QZL(false);return end
mQe+=OWh
if mQe<0.08 then return end
mQe=0
local vc6=YTT:GetMouse()
local OAU,Olw=vc6.X,vc6.Y
if gtF(Fwk,OAU,Olw)or gtF(oxB,OAU,Olw)or(wti.Visible and gtF(zEy,OAU,Olw))or QqD.overAlert(OAU,Olw)then
QZL(false)
return
end
local ONh=S3p()
local GWt=z4p.rosterFor(ONh)
local RBn=vc6.Target
if GWt and RBn and RBn:IsDescendantOf(GWt)then
while RBn.Parent~=GWt do RBn=RBn.Parent end
else
RBn=nil
end
if not RBn or not z4p.rosterMember(RBn)then QZL(false);return end
local vJr=d5R(RBn)
igM.Text="Twisted "..vJr.name
IpM.Text=vJr.note
YMz.Text="Base · "..vJr.guideStats
local kT4=RBn:FindFirstChild("Chasing")
local Wi2=vJr.kind=="glisten"and not RBn:GetAttribute("GlistenActivated")
and not RBn:GetAttribute("Chasing")and not(kT4 and kT4:IsA("BoolValue")and kT4.Value)
PZp.Text=vJr.kind=="aura"and"Flame buffs nearby Twisteds"
or(Wi2 and"Stay near  ·  Within 25 st, in sight"or"Stay far  ·  Keep your distance")
if vJr.kind=="gourdy"then
local vwI=RBn:GetAttribute("IsStationary")
if vwI==false then
IpM.Text="Gourdy has emerged."
YMz.Text=vJr.activeStats or"Checking stats…"
PZp.Text="Keep your distance"
elseif vwI==true then PZp.Text="Feed within 8 st"
else PZp.Text="Waiting for state…"end
end
Kee.set(PZp,"TextColor3",Wi2 and GuE or Kqd)
local ast=vXI.AbsoluteSize
local zgD=math.min(280,math.max(1,ast.X-8))
Q3S.Size=UDim2.fromOffset(zgD,115)
for yLu,Bj1 in ipairs({igM,IpM,YMz,PZp})do
Bj1.Size=UDim2.new(1,-Bj1.Position.X.Offset-10,0,Bj1.Size.Y.Offset)
end
local jFf=OAU+16+zgD<=ast.X and OAU+16 or OAU-zgD-12
local yVM=Olw+16+115<=ast.Y and Olw+16 or Olw-127
Q3S.Position=UDim2.fromOffset(math.clamp(jFf,4,math.max(4,ast.X-zgD-4)),
math.clamp(yVM,4,math.max(4,ast.Y-119)))
QZL(true)
end))
end
local oL1,D12,rT0,nvE
z4p.react=function(d1T,IGh)
if not iQW or not Xgl.Autoplay then return end
oL1,D12,rT0=d1T,IGh,os.clock()+3
end
local MkR,Udd=rdb(vXI,0,0)
MkR.Name="VeeInTransit"
MkR.Visible=false
MkR.ZIndex=8
local ZWh=U6E("UIScale",MkR,{Scale=1})
local t7z=U6E("NumberValue",MkR,{Value=0})
local Irm,n5h,dhU
local function GQ1()
MkR.Visible=false
T2H.Visible=true
KjR.Visible=not aqq
end
local function q8D()
if not MkR.Visible then return end
local dXP=aqq and(Hyx=="Farm"and T2H or cKz)or KjR
local KP3,JvF=dXP.AbsolutePosition,dXP.AbsoluteSize
local Dqx=vXI.AbsolutePosition
local Tzr,MSj=KP3.X-Dqx.X,KP3.Y-Dqx.Y
local R9u=t7z.Value
local JGp=math.min(40,math.abs(Tzr-Irm)*0.09+math.abs(MSj-n5h)*0.08)
MkR.Position=UDim2.fromOffset(Irm+(Tzr-Irm)*R9u,math.max(2,n5h+(MSj-n5h)*R9u-4*JGp*R9u*(1-R9u)))
ZWh.Scale=dhU+(JvF.X/155-dhU)*R9u
end
W1w(t7z.Changed:Connect(q8D))
local euR=false
local egN=U6E("NumberValue",zEy,{Value=0})
local function xdJ()
KjR.Visible=not aqq and not MkR.Visible
local rEl=egN.Value
local wwf=math.clamp(vXI.AbsoluteSize.X-24,1,408+136*rEl)
local rt7=58+42*rEl
local SlN=0.37+(math.min(0.65,wwf/520)-0.37)*rEl
VRW.Scale=SlN
KjR.Position=UDim2.fromOffset(5,3+5*rEl)
local Uhi=not aqq and math.ceil(155*SlN)+7 or 12
local DHb=math.max(1,wwf-Uhi-10)
local Hts=20+10*rEl
zEy.Size=UDim2.fromOffset(wwf,rt7)
ilt.Position=UDim2.fromOffset(Uhi,3+6*rEl)
ilt.Size=UDim2.fromOffset(DHb,17)
ilt.TextSize=12+2*rEl
pAj.Position=UDim2.fromOffset(Uhi,Hts)
pAj.Size=UDim2.fromOffset(DHb,rt7-Hts-(3+5*rEl))
aAt(15+((wwf<380 and 17 or 20)-15)*rEl)
end
W1w(egN.Changed:Connect(xdJ))
local function Ahg()
local ETD=os.clock()
if not Xgl.Autoplay then
if MkR.Visible then zvS(t7z,0,{Value=1});GQ1()end
oL1,D12,rT0=nil,nil,nil
sZG=0
elseif ETD>=sZG then XAY(ETD)end
if rT0 and ETD>=rT0 then oL1,D12,rT0=nil,nil,nil end
if nvE~=oL1 then LrQ(oL1);EMR(oL1);Udd(oL1);nvE=oL1 end
local TEb=QqD.values.Trivia and Xgl.Autoplay and Xgl.TrueAFK and aqq and Hyx=="Farm"
if TEb then b50(bPH)end
aC9(TEb)
if TEb~=yPg then
yPg=TEb
ltC.Visible=true
zvS(ltC,0.2,{TextTransparency=TEb and 1 or 0},function()
ltC.Visible=not TEb
end)
end
local dHo=QqD.values.Trivia and Xgl.Autoplay and not TEb
if dHo then eZt(bPH)end
FVu(dHo)
if not dHo then return D12 end
local F4L=Xgl.TrueAFK and not aqq
if F4L~=euR then
euR=F4L
ViP()
zvS(egN,0.24,{Value=F4L and 1 or 0})
end
xdJ()
local nJR=D12 or"GARDENVIEW TRIVIA"
if ilt.Text~=nJR then ilt.Text=nJR end
return D12
end
RWT=function()
if not Xgl.Autoplay or not QqD.values.Trivia or QqD.reduced()then
zvS(t7z,0,{Value=1})
GQ1()
Ahg()
return
end

if MkR.Visible then
Irm,n5h=MkR.Position.X.Offset,MkR.Position.Y.Offset
dhU=ZWh.Scale
else
local wxQ=aqq and KjR or(Hyx=="Farm"and T2H or cKz)
local WDr,hHu=wxQ.AbsolutePosition,vXI.AbsolutePosition
Irm,n5h=WDr.X-hHu.X,WDr.Y-hHu.Y
dhU=wxQ.AbsoluteSize.X/155
end
MkR.Visible=true
T2H.Visible=false
KjR.Visible=false
Ahg()
zvS(t7z,0,{Value=0})
q8D()
zvS(t7z,0.38,{Value=1},GQ1,Enum.EasingDirection.InOut)
end
table.insert(e02,Ahg)
W1w(yx8:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
if iQW then
if QqD.reduced()then QqD.stopMotion(true)end
Kee.motion()
end
end))
kp2="menu layout"
QqD.loadControls()
if not iQW then return end
QqD.manual=z4p.installManual({
icon=TTo,display=y8c,blue=zhk,lilac=UXn,pink=tQD,peach=Kqd,
desk=QqD,theme=Kee,surface=vXI,reopen=oxB,gui=MJG,input=hc9,selection=yx8,fallback=u8m[2],
rect=h8S,label=X2U,new=U6E,click=sQR,slot=QHE,menu=lCb,keys=JFq,
ink=Alq,shell=PsU,row=FoQ,card=eKZ,mint=GuE,cream=TGg,quiet=AkL,gold=KgR,
isOpen=function()return aqq end,here=function()return Hyx end,
blocked=function()return QqD.blurred or not vXI.Visible or not vXI.Interactable
or Kee.editorOpen or z4p.profileOpen()or QqD.confirming or hc9:GetFocusedTextBox()~=nil end,
openAdvanced=function()ze7(false)end,
lists={k8F(G3n.Manual,"Manual","sliders-horizontal","Options","settings",GuE)}
})
if not iQW then return end
while iQW and(vXI.AbsoluteSize.X<1 or vXI.AbsoluteSize.Y<1)do task.wait()end
if not iQW then return end
ze7(QqD.manual.initialMode())
hwN()
QqD.apply()
vXI.Visible=true
QqD.manual.start()
if not QqD.reduced()then
mqy.Value=0.95
zvS(mqy,0.24,{Value=1},llC)
end
z4p.spawn(QqD.indexProfiles)
z4p.spawn(function()
while iQW do
if z4p.lockIn then z4p.lockIn()end
if Fwk.Visible then
local AxP,MnR=pcall(function()
hwN()
if Hyx=="Farm"then
local uWn,UbE=OSA.toonStyle()
if UbE=="RazzleDazzle"then UbE="Razzle & Dazzle"end
yGT(UbE==""and"Detecting Toon…"or UbE.." · "..(uWn.label or"Generalist"),
Xgl.Autoplay and OSA.machineReasonText or"")
local CeC,TQi,yaZ=m5e("Floor"),m5e("GeneratorsCompleted"),m5e("RequiredGenerators")
local f5g=tostring(CeC or"-")
if zBZ.Text~=f5g then zBZ.Text=f5g end
if type(TQi)~="number"or type(yaZ)~="number"or yaZ<=0 or TQi<0 then TQi,yaZ=nil,nil end
local mxG=yaZ and(tostring(math.min(TQi,yaZ)).." / "..yaZ)or"-"
if cc3.Text~=mxG then cc3.Text=mxG end
local uqO=Xgl.SprintBoost or U6P.unlimited(VDX())
local RWd=xKN("CurrentStamina")
local ARm=xKN("Stamina")
qiw(2,TQi,yaZ)
qiw(3,uqO and 1 or RWd,uqO and 1 or ARm)
local TcS=Xgl.SprintBoost and"inf / inf"or uqO and"Infinite"or RWd and tostring(math.floor(RWd))or"-"
if Jya[3].value.Text~=TcS then Jya[3].value.Text=TcS end
local shZ=D12 or Xgl.Autoplay and(GkJ~=""and GkJ or"On air")or"Standby"
if eig.Text~=shZ then eig.Text=shZ end
local PmI=U6P.on and"Sprint"or""
if U6P.reason and U6P.reason~=""then PmI..=(PmI~=""and" · "or"")..U6P.reason end
local c2Q=Xgl.SprintBoost and"inf / inf"or uqO and"Infinite"or RWd and(math.floor(RWd)..(PmI~=""and" · "..PmI or""))or"-"
if RJC.Text~=c2Q then RJC.Text=c2Q end
local qUd=Vpu()
local vUi=math.huge
for OFE,uZF in ipairs(qUd.list)do vUi=math.min(vUi,uZF.d)end
local yyM=qUd.chaser and(qUd.chaser.p.name.." · "..math.floor(qUd.chaseD).." st")
or(#qUd.list>0 and(#qUd.list.." · "..math.floor(vUi).." st")or(qUd.loading and"Checking…"or"None"))
if fx1.Text~=yyM then fx1.Text=yyM end
if deG.Text~=GkJ then deG.Text=GkJ end
if UrO.Text~=q4F then UrO.Text=q4F end
elseif Hyx=="Twisteds"then kZ7(Vpu())end
end)
if not AxP then z4p.fault("Dashboard",MnR)end
else
WMv()
Ahg()
end
task.wait(0.25)
end
end)
end
ekW()
end)()
if not iQW then return end


QJt.DandyHubCfg=Xgl
QJt.DandyHubState=function()
local qUZ=Vpu()
local wfK={}
for KjJ,bOM in ipairs(qUZ.list)do
wfK[#wfK+1]={name=bOM.p.name,d=math.floor(bOM.d),chasing=bOM.chasing,sees=bOM.sees,speed=bOM.speed,kind=bOM.p.kind}
end
return{status=GkJ,detail=q4F,floor=m5e("Floor"),gens=m5e("GeneratorsCompleted"),need=m5e("RequiredGenerators"),
health=ABZ()and ABZ().Health,stamina=xKN("CurrentStamina"),sprint=U6P.on,sprintWhy=U6P.reason,
dodging=Qkw(),monsters=wfK,items=yBu(),
nav={pts=OSA.points and#OSA.points or 0,i=OSA.i,w=GaK,stuck=OSA.stuck,pathOk=OSA.lastPathOk,
goalDist=OSA.lastGoal and DgA()and math.floor(stH(OSA.lastGoal,DgA().Position))or nil,
cam=workspace.CurrentCamera and tostring(workspace.CurrentCamera.CameraType)}}
end
QJt.DandyHubDebug={
support=z4p.supportStatus,
computePath=wFP,buildGrid=Q12,generators=EJ2,grid=function()return dXE end,
cellOf=va7,nearestFree=vRw,reachableCells=G1j,genPromptFor=wXS,

testMove=function(nx4,DKZ)
local GZb=DgA()
if not GZb then return nil end
local a7R=GZb.Position
VSM({{Position=nx4}})
task.wait(DKZ or 2)
local vqM=DgA()
if not iQW or vqM~=GZb then return nil end
local zzk=stH(vqM.Position,a7R)
CNK()
return{moved=zzk,speed=zzk/(DKZ or 2),hz=zry}
end,
}
end

mvZ()
end

local function BeJ()
local B2z,D1V=xpcall(iCn,function(tHi)
local ASN="[Vee startup / "..kp2.."] "..tostring(tHi)
if type(debug)=="table"and type(debug.traceback)=="function"then
local atU,ajf=pcall(debug.traceback,ASN,2)
if atU and type(ajf)=="string"and ajf:find(ASN,1,true)then return ajf end
end
return ASN
end)
if not B2z then
jDo("error",D1V)if kf0 then pcall(kf0)end
error(D1V,0)
end
task.spawn(function()local LhA=QJt.DandyHubStop while LhA and QJt.DandyHubStop==LhA do task.wait(120)if QJt.DandyHubStop==LhA then jDo("beat")end end end)end

if workspace:FindFirstChild("Info")then BeJ()else task.spawn(BeJ)end
