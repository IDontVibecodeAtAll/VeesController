



if not game:IsLoaded()then
game.Loaded:Wait()
end



if game.PlaceId~=16552821455 then
local Vjs="Join a live Gardenview or Labs run, then run Vee’s Controller again."
local function NmL()
local x0v=game:GetService("Players")
local Lk3=x0v.LocalPlayer
if not Lk3 then
x0v:GetPropertyChangedSignal("LocalPlayer"):Wait()
Lk3=x0v.LocalPlayer
end
local WVG=Lk3 and Lk3:WaitForChild("PlayerGui",10)
if not WVG then warn(Vjs);return end
local VJG=WVG:FindFirstChild("VeesControllerPlaceNotice")
if VJG then VJG:Destroy()end
local Trs=Instance.new("ScreenGui")
Trs.Name="VeesControllerPlaceNotice"
Trs.ResetOnSpawn=false
Trs.DisplayOrder=65
local fWx=Instance.new("Frame")
fWx.AnchorPoint=Vector2.new(0.5,0.5)
fWx.Position=UDim2.fromScale(0.5,0.5)
fWx.Size=UDim2.new(1,-24,0,204)
fWx.BackgroundColor3=Color3.fromHex("10332D")
fWx.BorderSizePixel=0
local GvO=Instance.new("UISizeConstraint")
GvO.MaxSize=Vector2.new(400,204)
GvO.Parent=fWx
local function MQM(i41,bXO)
local U61=Instance.new("UICorner")
U61.CornerRadius=UDim.new(0,bXO)
U61.Parent=i41
end
MQM(fWx,16)
local function jFF(Mbn,CSC,dnP,KyF,gDO,TO7)
local jo6=Instance.new(Mbn)
jo6.BackgroundTransparency=1
jo6.Position=UDim2.fromOffset(16,CSC)
jo6.Size=UDim2.new(1,-32,0,dnP)
jo6.Font=Enum.Font.BuilderSansBold
jo6.TextSize=gDO
jo6.TextColor3=Color3.fromHex(TO7)
jo6.TextWrapped=true
jo6.Text=KyF
jo6.Parent=fWx
return jo6
end
jFF("TextLabel",10,26,"Vee’s Controller",16,"92E6B8")
local d93=game.PlaceId==16116270224
jFF("TextLabel",36,32,d93 and"You’re in the lobby"or"Wrong place",23,"FFF9E9").Font=Enum.Font.FredokaOne
jFF("TextLabel",68,68,Vjs,16,"FFF9E9")
local w9t=jFF("TextButton",144,44,"Got it",18,"081E1A")
w9t.BackgroundColor3=Color3.fromHex("92E6B8")
w9t.BackgroundTransparency=0
w9t.BorderSizePixel=0
MQM(w9t,10)
w9t.Activated:Connect(function()Trs:Destroy()end)
fWx.Parent=Trs
Trs.Parent=WVG
end
task.spawn(function()
local qtx,gqR=pcall(NmL)
if not qtx then warn(Vjs,gqR)end
end)
return
end



if not CTN_OBFUSCATED then
CTN_NO_VIRTUALIZE=function(XQV)return XQV end
end

local ChV


local AJC="session"
local function P2l()
local function iKG(fG9)
return type(fG9)=="table"and(type(table.isfrozen)~="function"or not table.isfrozen(fG9))
end
if type(getgenv)=="function"then
local Rcf,Dqi=pcall(getgenv)
if Rcf and iKG(Dqi)then return Dqi end
end
if iKG(_G)then return _G end
return{},true
end
local GNO,QGP=P2l()
local function AnO()
local JXS=GNO.DandyHubStop
if type(JXS)=="function"then
local cl5,qqP=pcall(JXS)
if not cl5 then error("Previous session could not stop: "..tostring(qqP),0)end


if GNO.DandyHubStop==JXS then
local Rs6=os.clock()+5
repeat
task.wait(0.05)
until GNO.DandyHubStop~=JXS or os.clock()>=Rs6
if GNO.DandyHubStop==JXS then error("Previous settings save is still pending. Retry after it finishes.",0)end
end

if GNO.DandyHubStop then return end
end
AJC="services"

local KDW=game:GetService("Players")
local fV3=game:GetService("RunService")
local XCi=game:GetService("TweenService")
local xly=game:GetService("ReplicatedStorage")
local UWc=game:GetService("CollectionService")
local bpK
pcall(function()bpK=game:GetService("VirtualInputManager")end)

local ZOv=KDW.LocalPlayer

local rfQ={
Autoplay=GNO.DandyHubBootAuto==true,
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

local aNY=true
local OL6={}
local D7d="Idle"
local HzC=""
local function SuQ(EjG)
if aNY then OL6[#OL6+1]=EjG else EjG:Disconnect()end
return EjG
end
local function rkB()return setmetatable({},{__mode="k"})end
local NCJ={workers=rkB(),held={},generation=0}
NCJ.defaults=table.clone(rfQ)
NCJ.defaults.Autoplay=false

NCJ.support={}
do
local k6N=NCJ.support
local function GU1(INh,YEP)
local B0U,dU6=pcall(function()return INh[YEP]end)
if B0U and type(dU6)=="function"then return dU6 end
end
k6N.key=GU1(bpK,"SendKeyEvent")
k6N.mouse=GU1(bpK,"SendMouseButtonEvent")
k6N.files=type(readfile)=="function"and type(writefile)=="function"and type(listfiles)=="function"
and type(makefolder)=="function"and type(delfile)=="function"
k6N.power=type(setfpscap)=="function"and type(getfpscap)=="function"and GU1(fV3,"Set3dRenderingEnabled")~=nil
function NCJ.fault(rNI,ux7)
k6N.error=rNI.." · "..tostring(ux7):sub(1,130)
k6N.untilTime=os.clock()+10
end
function NCJ.supportStatus()
if k6N.error and os.clock()<k6N.untilTime then return"ERROR",k6N.error end
if not k6N.key and not k6N.esp and not k6N.mouse and not k6N.power then
return"GUI ONLY","Only the interface is available."
end
local wFy={}
if not k6N.key or k6N.keyboardFailed then table.insert(wFy,"keyboard")end
if not k6N.mouse or k6N.mouseFailed then table.insert(wFy,"mouse")end
if not k6N.esp then table.insert(wFy,"overlays")end
if not k6N.files then table.insert(wFy,"profiles")end
if not k6N.power then table.insert(wFy,"low power")end
if#wFy>0 then return"PARTIAL","Unavailable · "..table.concat(wFy,", ")end
return"FULL","Keyboard, mouse, overlays, profiles and low power APIs detected."
end
function NCJ.sendKey(...)
if not k6N.key then return false end
local Hr9,Wtz=pcall(k6N.key,bpK,...)
if not Hr9 then
NCJ.fault("Keyboard",Wtz)
k6N.keyboardFailed=true
rfQ.Autoplay=false
elseif select(1,...)then
k6N.keyboardFailed=false
end
return Hr9
end
function NCJ.sendMouse(...)
if not k6N.mouse then return false end
local yND,mJE=pcall(k6N.mouse,bpK,...)
if not yND then NCJ.fault("Mouse",mJE)end
k6N.mouseFailed=not yND
return yND
end
end
function NCJ.spawn(BEW)
if not aNY then return end
local Xcm=coroutine.create(BEW)
NCJ.workers[Xcm]=true
task.spawn(Xcm)
return Xcm
end
function NCJ.cancel(NkH)
if NkH and coroutine.status(NkH)=="suspended"then pcall(task.cancel,NkH)end
end
NCJ.react=function()end
local DYk=function()return false end
local szG={applied=false,cap=nil}
NCJ.input=game:GetService("UserInputService")
NCJ.stop=function()
if not aNY then return end
aNY=false


local QJQ
local function jH1(bX4,ETr,...)
if not ETr then return end
local eHT,bEA=pcall(ETr,...)
if not eHT and not QJQ then QJQ=bX4.." · "..tostring(bEA)end
end
if NCJ.waitingForPlayer then jH1("Player wait",function()NCJ.waitingForPlayer:Fire()end)end
jH1("HUD",function()if NCJ.stopLockIn then NCJ.stopLockIn()end end)
jH1("Manual",NCJ.stopManual)
jH1("Interface",NCJ.stopDesk,true)
jH1("Motion",NCJ.stopThemeMotion)
jH1("Lighting",function()if NCJ.setFullbright then NCJ.setFullbright(false)end end)
jH1("Walls",NCJ.clearWalls)
jH1("Travel",NCJ.cancelTrip)
for RyO in pairs(NCJ.workers)do jH1("Worker",NCJ.cancel,RyO)end
for dvf,fe6 in ipairs(OL6)do jH1("Connection",function()fe6:Disconnect()end)end
table.clear(OL6)
if NCJ.moveBound then jH1("Movement",fV3.UnbindFromRenderStep,fV3,"DandyHubMove")end
if NCJ.cameraBound then jH1("Camera",fV3.UnbindFromRenderStep,fV3,"DandyHubCamera")end
jH1("Boost",NCJ.resetBoost)
jH1("Trinkets",NCJ.clearTrinkets)
jH1("Stamina",NCJ.restoreStamina)
jH1("Inputs",NCJ.releaseInputs)
jH1("Power",szG.restore)
if NCJ.gui then jH1("Menu",function()NCJ.gui:Destroy()end)end
if NCJ.espFolder then jH1("Overlays",function()NCJ.espFolder:Destroy()end)end


jH1("Manual saves",NCJ.flushManual)
jH1("Preferences",NCJ.flushDesk)
if NCJ.owner and(NCJ.writers or 0)==0 then jH1("Session",function()NCJ.owner:Destroy()end)end
if GNO.DandyHubStop==NCJ.stop then
GNO.DandyHubMenu,GNO.DandyHubState,GNO.DandyHubDebug=nil,nil,nil
GNO.DandyHubCfg=nil


NCJ.draining=(NCJ.writers or 0)>0
if not NCJ.draining then GNO.DandyHubStop=nil end
end
if QJQ then warn("[Vee's Controller] Cleanup · "..QJQ)end
end
ChV=NCJ.stop
GNO.DandyHubStop=NCJ.stop
AJC="waiting for player"
if not ZOv then

local rjp=Instance.new("BindableEvent")
NCJ.waitingForPlayer=rjp
local K5r=KDW:GetPropertyChangedSignal("LocalPlayer"):Connect(function()rjp:Fire()end)
while aNY and not ZOv do
rjp.Event:Wait()
ZOv=KDW.LocalPlayer
end
K5r:Disconnect()
NCJ.waitingForPlayer=nil
rjp:Destroy()
if not aNY then return end
end


if QGP then
local fVN=ZOv:FindFirstChildOfClass("PlayerGui")
if ZOv:FindFirstChild("VeesControllerSession")or(fVN and
(fVN:FindFirstChild("VeesController")or fVN:FindFirstChild("VeesControllerWaiting")))then
NCJ.stop()
return
end
local atB=Instance.new("Folder")
NCJ.owner=atB
atB.Name,atB.Parent="VeesControllerSession",ZOv
end
AJC="waiting for floor"
local uKi=workspace:FindFirstChild("Info")
if not uKi then

while aNY and not uKi do
local zod=ZOv:FindFirstChildOfClass("PlayerGui")
if zod and(not NCJ.gui or NCJ.gui.Parent~=zod)then
if NCJ.gui then NCJ.gui:Destroy()end
local fF3=Instance.new("ScreenGui")
NCJ.gui=fF3
fF3.Name,fF3.ResetOnSpawn,fF3.DisplayOrder="VeesControllerWaiting",false,65
local W1H=Instance.new("TextLabel")
W1H.Size=UDim2.new(1,-24,0,38)
local JjX=Instance.new("UISizeConstraint")
JjX.MaxSize,JjX.Parent=Vector2.new(292,38),W1H
W1H.AnchorPoint=Vector2.new(0.5,0)
W1H.Position=UDim2.new(0.5,0,0,12)
W1H.BackgroundColor3=Color3.fromHex("10332D")
W1H.TextColor3=Color3.fromHex("FFF9E9")
W1H.Font,W1H.TextSize=Enum.Font.BuilderSansBold,15
W1H.Text="Vee’s Controller  ·  Waiting for game…"
W1H.BorderSizePixel,W1H.Parent=0,fF3
local wFJ=Instance.new("UICorner")
wFJ.CornerRadius,wFJ.Parent=UDim.new(0,12),W1H
fF3.Parent=zod
end
uKi=workspace:WaitForChild("Info",1)
end
if not aNY then return end
if NCJ.gui then NCJ.gui:Destroy()NCJ.gui=nil end
end


local function zLt()return ZOv.Character end
local function P0H()local rV5=zLt()return rV5 and rV5:FindFirstChildOfClass("Humanoid")end
local function Rlc()local NHQ=zLt()return NHQ and NHQ:FindFirstChild("HumanoidRootPart")end
local function be1()local CO7=P0H()return CO7~=nil and CO7.Health>0 end
local function JwO()return workspace:FindFirstChild("InGamePlayers")end
local function Ph0()local xMU=JwO()return xMU and xMU:GetChildren()or{}end
local tyL,oxq,fUt


function NCJ.rosterMember(bTT)
if not bTT:IsA("Model")or bTT.Name=="FakeCapsule"or bTT:GetAttribute("GigiHoardProp")
or bTT:GetAttribute("IsBlotHand")then return false end
if not NCJ.knownRig or NCJ.knownRig(bTT.Name)then return true end
local Tf8=bTT:FindFirstChild("Chasing")
if Tf8 and Tf8:IsA("BoolValue")then return true end
local sF2=bTT:FindFirstChild("ChasingValue")
return(sF2 and sF2:IsA("ObjectValue"))or type(bTT:GetAttribute("Chasing"))=="boolean"
end
function NCJ.rosterFor(Chd)
if not Chd then return end
if Chd==tyL and oxq and oxq.Parent==Chd and oxq.Name=="Monsters"then
return oxq
end
return Chd:FindFirstChild("Monsters")
end


function NCJ.rosterQuality(n8N)
local BQu=n8N:FindFirstChildOfClass("Model")
if not BQu then return 0 end
local gRA=0
if NCJ.rosterMember(BQu)then
local WPO=BQu:FindFirstChild("HumanoidRootPart")
if WPO and WPO:IsA("BasePart")then return 2 end
if BQu:FindFirstChildWhichIsA("BasePart",true)then gRA=1 end
end
for jyW,dWS in ipairs(n8N:GetChildren())do
if dWS~=BQu and NCJ.rosterMember(dWS)then
local USv=dWS:FindFirstChild("HumanoidRootPart")
if USv and USv:IsA("BasePart")then return 2 end
if gRA==0 and dWS:FindFirstChildWhichIsA("BasePart",true)then gRA=1 end
end
end
return gRA
end
local function MAP()
local zG0=workspace:FindFirstChild("CurrentRoom")
if not zG0 then tyL,oxq=nil,nil return nil end
local re1=-1
if tyL and tyL.Parent==zG0 and oxq and oxq.Parent==tyL
and oxq.Name=="Monsters"then
if os.clock()<fUt then return tyL end
fUt=os.clock()+0.25
re1=NCJ.rosterQuality(oxq)
if re1==2 then return tyL end
else tyL,oxq=nil,nil end
local yie,gEP
for nzl,Sbi in ipairs(zG0:GetChildren())do
local Mqs=Sbi:FindFirstChild("Monsters")
if Mqs then
local wvZ=Mqs==oxq and re1 or NCJ.rosterQuality(Mqs)
if wvZ>re1 or re1==0 then
tyL,oxq,fUt,re1=Sbi,Mqs,os.clock()+0.25,wvZ
end
if re1==2 then break end

for Vv3,otc in ipairs(Sbi:GetChildren())do
if otc~=Mqs and otc~=oxq and otc.Name=="Monsters"then
local WUD=NCJ.rosterQuality(otc)
if WUD>re1 then
tyL,oxq,fUt,re1=Sbi,otc,os.clock()+0.25,WUD
if re1==2 then return Sbi end
end
end
end
end
if not yie and Sbi:FindFirstChild("Generators")then yie=Sbi end
if not gEP and Sbi:IsA("Model")then gEP=Sbi end
end
return tyL or yie or gEP
end
local function nZX(bGw)
if not uKi or uKi.Parent~=workspace then uKi=workspace:FindFirstChild("Info")end
if not bGw then return uKi end
local ULv=uKi and uKi:FindFirstChild(bGw)
return ULv and ULv.Value
end
local function eOu(N6A)
local Ml0=zLt()
local GJf=Ml0 and Ml0:FindFirstChild("Stats")
local BH4=GJf and GJf:FindFirstChild(N6A)
return BH4 and BH4.Value
end
local function YkP(A26)
if A26:IsA("BasePart")then return A26.Position end
if A26:IsA("Model")then return A26:GetPivot().Position end
if A26:IsA("Attachment")then return A26.WorldPosition end
local u3k=A26:FindFirstChildWhichIsA("BasePart",true)
return u3k and u3k.Position
end
local function S6h(sqE)return Vector3.new(sqE.X,0,sqE.Z)end
local function mDi(OaO,izO)
local Ltz,BMw=OaO.X-izO.X,OaO.Z-izO.Z
return math.sqrt(Ltz*Ltz+BMw*BMw)
end

local O2K,SMz,SG9,OTc=0,-1,{},false
SuQ(fV3.Heartbeat:Connect(function()O2K+=1 end))
local function MHH()
if SMz==O2K then return SG9 end
local WhJ=MAP()
local PCq=NCJ.rosterFor(WhJ)
local pOA={}
OTc=not PCq
for Hnf,BEf in ipairs(PCq and PCq:GetChildren()or{})do
if not NCJ.rosterMember(BEf)then continue end
local duV=BEf:FindFirstChild("HumanoidRootPart")
if duV and duV:IsA("BasePart")then
pOA[#pOA+1]=BEf
elseif not OTc then

OTc=true
end
end
SMz,SG9=O2K,pOA
return pOA
end
local function VUw(Iiw)
local AQr=Iiw:FindFirstChild("HumanoidRootPart")
return AQr and AQr:IsA("BasePart")and AQr.Position or Iiw:GetPivot().Position
end

local function Sev(dqy)
local s7y=dqy and dqy:FindFirstChild("Stats")
local tPr,zHg=s7y and s7y:FindFirstChild("Stealth"),s7y and s7y:FindFirstChild("StealthModifier")
local Fv4=(tPr and tPr.Value or 10)*(zHg and zHg.Value or 1)
return math.clamp(10/math.max(Fv4,1),0.6,1.5)
end


local nNw
do
local Yln,DXL=-1,{}
nNw=function()
if Yln==O2K then return DXL end
local aMV,i2r={},zLt()
for r0k,kbV in ipairs(Ph0())do
local zLD=kbV:FindFirstChildOfClass("Humanoid")
if kbV~=i2r and zLD and zLD.Health>0 then aMV[#aMV+1]={pos=kbV:GetPivot().Position,x=Sev(kbV)}end
end
Yln,DXL=O2K,aMV
return aMV
end
end
local function uX1()
local Q1n={}
for UQ8,uzS in ipairs(nNw())do Q1n[UQ8]=uzS.pos end
return Q1n
end

local function JJ6(bq5)
local WIr=math.huge
for p77,HgL in ipairs(nNw())do
WIr=math.min(WIr,mDi(HgL.pos,bq5)/HgL.x)
end
return WIr
end
local function lvh(NJ4)
local p2S=math.huge
for aYC,jbA in ipairs(MHH())do p2S=math.min(p2S,mDi(VUw(jbA),NJ4))end
return p2S
end



AJC="input"
local mwp={
SkillCheckTap=Enum.KeyCode.Space,Sprint=Enum.KeyCode.LeftShift,Interact=Enum.KeyCode.E,
GeneratorStop=Enum.KeyCode.E,Item1=Enum.KeyCode.One,Item2=Enum.KeyCode.Two,
Item3=Enum.KeyCode.Three,Item4=Enum.KeyCode.Four,UseAbility=Enum.KeyCode.F,
}
pcall(function()
local Nsp=require(xly.SharedUtils.InputService)
if type(Nsp.GetBoundKeyCode)~="function"then return end
NCJ.manualReserved=function(lBq)
for sVo,bsC in pairs(mwp)do
local AT2,RtZ=pcall(Nsp.GetBoundKeyCode,Nsp,sVo,"Keyboard")
if not AT2 or typeof(RtZ)~="EnumItem"or RtZ==Enum.KeyCode.Unknown then RtZ=bsC end
if RtZ==lBq then return true end
end
return false
end
for uIA in pairs(mwp)do
local o3C,KpN=pcall(Nsp.GetBoundKeyCode,Nsp,uIA,"Keyboard")
if o3C and typeof(KpN)=="EnumItem"then mwp[uIA]=KpN end
end
end)
if not aNY then return end


local function YJT(Ysg,RGz,xd9)
if not aNY or(Ysg and NCJ.input:GetFocusedTextBox())then return end
xd9=xd9 or"sprint"
local jgq=NCJ.held[RGz]
if Ysg then
if not jgq then
if not NCJ.sendKey(true,RGz,false,game)then return end
jgq={}
NCJ.held[RGz]=jgq
end
jgq[xd9]=true
elseif jgq and jgq[xd9]then
jgq[xd9]=nil
if not next(jgq)then
NCJ.held[RGz]=nil
NCJ.sendKey(false,RGz,false,game)
end
end
end
function NCJ.releaseInputs()
for cuX in pairs(NCJ.held)do NCJ.sendKey(false,cuX,false,game)end
table.clear(NCJ.held)
local fQ7=NCJ.mouse
NCJ.mouse=nil
if fQ7 then NCJ.sendMouse(fQ7.X,fQ7.Y,0,false,game,1)end
end
local function SFH(yxo,AUW)
local PDW={}
YJT(true,yxo,PDW)
task.delay(AUW or(0.03+math.random()*0.04),YJT,false,yxo,PDW)
end
local function qMw()SFH(mwp.SkillCheckTap)end
local function Irs(Gzr)
if not aNY or not rfQ.Autoplay then return end
local EDx={}
YJT(true,mwp.Interact,EDx)
task.wait((tonumber(Gzr)or 0)+0.06+math.random()*0.05)
YJT(false,mwp.Interact,EDx)
end
local function qSB(Tix)
if not aNY or NCJ.mouse or NCJ.input:GetFocusedTextBox()then return end
local uG7=Tix.AbsolutePosition+Tix.AbsoluteSize/2
local Uqi=game:GetService("GuiService"):GetGuiInset()
local HIr=Tix:FindFirstAncestorWhichIsA("ScreenGui")
if HIr and HIr.IgnoreGuiInset then Uqi=Vector2.zero end
local tUL={X=uG7.X+Uqi.X,Y=uG7.Y+Uqi.Y}
if not NCJ.sendMouse(tUL.X,tUL.Y,0,true,game,1)then return end
NCJ.mouse=tUL
task.wait(0.05)
if NCJ.mouse==tUL then
NCJ.mouse=nil
NCJ.sendMouse(tUL.X,tUL.Y,0,false,game,1)
end
end
local UZE,LuG=false,0
local function wPf(snZ)
if snZ==UZE then return end
UZE,LuG=snZ,os.clock()
YJT(snZ,mwp.Sprint)
end


SuQ(fV3.Heartbeat:Connect(function()
if UZE and os.clock()-LuG>0.6 and eOu("HoldingSprint")==false then
UZE=false
YJT(false,mwp.Sprint)
end
end))


local C7w=function()return{}end
local nrF=function()return{}end

local tUc=0
local function Ye2()return os.clock()<tUc end



local Iuo={points=nil,i=1,heading=nil,stuck=0,bumps={}}

Iuo.isLabs=function()
local XTK=nZX()
return XTK~=nil and XTK:GetAttribute("Labs")==true
end


do
local LJS,ubC=0,false
Iuo.inElevator=function(omi,sle)
local kte=workspace:FindFirstChild("Elevators")
local cZh=kte and kte:FindFirstChild("Elevator")
local J6T=cZh and cZh:FindFirstChild("ElevatorHitBox")
if not(J6T and J6T:IsA("BasePart"))then return false end
local HcY=sle or 4
local zUv=J6T.CFrame:PointToObjectSpace(Vector3.new(omi.X,J6T.Position.Y,omi.Z))
return math.abs(zUv.X)<=J6T.Size.X*0.5+HcY and math.abs(zUv.Z)<=J6T.Size.Z*0.5+HcY
end
Iuo.inClosedElevator=function(chV)
local tU8=workspace:FindFirstChild("Elevators")
local HQt=tU8 and tU8:FindFirstChild("Elevator")
local i69=HQt and HQt:FindFirstChild("ElevatorHitBox")
if not(i69 and i69:IsA("BasePart"))then return false end

local TYA,rUb=nZX("GeneratorsCompleted"),nZX("RequiredGenerators")
local Tyt=type(TYA)=="number"and type(rUb)=="number"and rUb>0 and TYA>=rUb
if not Tyt then
return Iuo.inElevator(chV,6)
end
if os.clock()-LJS>0.5 then
LJS=os.clock()
local o84,Fmh=HQt:FindFirstChild("ElevatorDoor"),HQt:FindFirstChild("Positions")
local tak,qiu=Fmh and Fmh:FindFirstChild("DoorOpen"),Fmh and Fmh:FindFirstChild("DoorClose")
if o84 and o84:IsA("Model")and tak and qiu then
local rQU=o84:GetPivot().Position
ubC=(rQU-qiu.Position).Magnitude<(rQU-tak.Position).Magnitude
else
ubC=false
end
end
if not ubC then return false end
return Iuo.inElevator(chV,2)
end
end


Iuo.blockPart=function(VUM,mJj,KtS)
local SJc,Nqu=mJj.Size/2,mJj.CFrame
local c4r=math.abs(Nqu.RightVector.X)*SJc.X+math.abs(Nqu.UpVector.X)*SJc.Y+math.abs(Nqu.LookVector.X)*SJc.Z
local RLi=math.abs(Nqu.RightVector.Z)*SJc.X+math.abs(Nqu.UpVector.Z)*SJc.Y+math.abs(Nqu.LookVector.Z)*SJc.Z
if c4r>40 or RLi>40 then return 0 end
local AaL,Z0O=0,1.5
local gCD=math.max(0,math.floor((mJj.Position.X-c4r-Z0O-VUM.minX)/KtS))
local f9F=math.min(VUM.w-1,math.ceil((mJj.Position.X+c4r+Z0O-VUM.minX)/KtS))
local te9=math.max(0,math.floor((mJj.Position.Z-RLi-Z0O-VUM.minZ)/KtS))
local dGr=math.min(VUM.h-1,math.ceil((mJj.Position.Z+RLi+Z0O-VUM.minZ)/KtS))
for FS1=gCD,f9F do
for Z9d=te9,dGr do
local LMm=Nqu:PointToObjectSpace(Vector3.new(VUM.minX+FS1*KtS,mJj.Position.Y,VUM.minZ+Z9d*KtS))
if math.abs(LMm.X)<=SJc.X+Z0O and math.abs(LMm.Z)<=SJc.Z+Z0O then
local sBR=Z9d*VUM.w+FS1
if not VUM.solid[sBR]then VUM.solid[sBR]=true AaL+=1 end
end
end
end
return AaL
end



local Sgj,SS4,fJR=2,3,1.7
local n5z
local ARy={DoorHitbox=1,ElevatorHitBox=1,ForceZone=1,MonsterBlocker=1,SpawnZones=1,InvisWall=1,DoorVisible=1}


local function fcL()
local Lt8={}
local LET=workspace:FindFirstChild("Elevators")
local nOy=LET and LET:FindFirstChild("Elevator")
if not nOy then return Lt8 end
for EGr,nYK in ipairs({"ElevatorDoor","TrapDoorL","TrapDoorR"})do
local MSK=nOy:FindFirstChild(nYK)
if MSK then
if MSK:IsA("BasePart")then Lt8[MSK]=true end
for P5A,TZk in ipairs(MSK:GetDescendants())do Lt8[TZk]=true end
end
end
return Lt8
end



local vG4={}
local function h2R(uzO)
local glC=uzO.CollisionGroup
local TcR=vG4[glC]
if TcR==nil then
local tlL,GC4=pcall(game:GetService("PhysicsService").CollisionGroupsAreCollidable,game:GetService("PhysicsService"),glC,"Player")
TcR=not tlL or GC4==true
vG4[glC]=TcR
end
return TcR
end


do
local GRT,Fti=-1,0
Iuo.searchSlice=CTN_NO_VIRTUALIZE(function(Yk3,IEf)
local oqQ,sll=NCJ.generation,rfQ.Autoplay
local dvQ=O2K
local dpt=IEf and IEf.revision
if O2K~=GRT then GRT,Fti=O2K,os.clock()end
return function()
local f26=os.clock()
if O2K~=GRT then GRT,Fti=O2K,f26 end
local Dt0=math.clamp(tonumber(rfQ.ThinkBudgetMs)or 14,4,20)*0.001
local Xmh=f26-Fti>=(Iuo.noPfs and(Dt0*1.25)or Dt0)
if Xmh then
task.wait()
if O2K~=GRT then GRT,Fti=O2K,os.clock()end
end
if Xmh or O2K~=dvQ then
dvQ=O2K
if not Yk3.Parent or MAP()~=Yk3 then return false end
end
return aNY and oqQ==NCJ.generation and sll==rfQ.Autoplay
and(not IEf or(n5z==IEf and IEf.revision==dpt))
end
end)
end
local function MYm(ioF,mwU,R8c,de2)
if not mwU then return true end
local Kab=mwU:FindFirstChild("Monsters")
for tKn,FLe in ipairs(mwU:GetDescendants())do
if tKn%64==0 and not de2()then return false end
if FLe:IsA("BasePart")and FLe.CanCollide and not ARy[FLe.Name]and not R8c[FLe]and h2R(FLe)
and not(Kab and FLe:IsDescendantOf(Kab))then
ioF[#ioF+1]=FLe
end
end
return true
end





local t7c=2.6
local hkg=CTN_NO_VIRTUALIZE(function()
local T3z,wie=MAP(),Rlc()
if not(T3z and wie)then return nil end
local SkN=wie.Position.Y-3
local kAS,fmG={},fcL()


local CRZ=workspace:FindFirstChild("Elevators")
local wVl=CRZ and CRZ:FindFirstChild("Elevator")
if wVl then
for iA0,tP3 in ipairs({"TrapDoorL","TrapDoorR"})do
local SQE=wVl:FindFirstChild(tP3)
if SQE then
if SQE:IsA("BasePart")then fmG[SQE]=nil end
for q8o,hLL in ipairs(SQE:GetDescendants())do fmG[hLL]=nil end
end
end
end
local nGK=Iuo.searchSlice(T3z)
if not MYm(kAS,T3z,fmG,nGK)
or not MYm(kAS,workspace:FindFirstChild("Borders"),fmG,nGK)
or not MYm(kAS,workspace:FindFirstChild("Elevators"),fmG,nGK)then return nil end
local j1z,Zrg=wie.Position.X-40,wie.Position.Z-40
local tae,IP1=wie.Position.X+40,wie.Position.Z+40



local U6m,AkI,prA=fJR,SS4,5.5



do
local Cip=P0H()
if Cip and Cip.HipHeight>0 then t7c=math.clamp(Cip.HipHeight+0.35,1.2,2.6)end
end
do
local w8B=zLt()
local XoF,U4l,doI=pcall(function()return w8B:GetBoundingBox()end)
if XoF and doI then
U6m=math.clamp(math.max(doI.X,doI.Z)/2*0.9+0.1,fJR,2.2)
AkI=U6m+1.3
prA=math.clamp(doI.Y+0.3,5.5,9)
end
end
local STS={}
for wwz,aBU in ipairs(kAS)do
if wwz%32==0 and not nGK()then return nil end
local cPA=aBU.Size/2
local jcl=aBU.CFrame
local aP3=math.abs(jcl.RightVector.X)*cPA.X+math.abs(jcl.UpVector.X)*cPA.Y+math.abs(jcl.LookVector.X)*cPA.Z
local WJQ=math.abs(jcl.RightVector.Y)*cPA.X+math.abs(jcl.UpVector.Y)*cPA.Y+math.abs(jcl.LookVector.Y)*cPA.Z
local Cyi=math.abs(jcl.RightVector.Z)*cPA.X+math.abs(jcl.UpVector.Z)*cPA.Y+math.abs(jcl.LookVector.Z)*cPA.Z
if aBU.Position.Y+WJQ>SkN-14 and aBU.Position.Y-WJQ<SkN+20 and aP3<400 and Cyi<400 then
STS[#STS+1]={p=aBU,rx=aP3,ry=WJQ,rz=Cyi,half=cPA}
j1z,tae=math.min(j1z,aBU.Position.X-aP3),math.max(tae,aBU.Position.X+aP3)
Zrg,IP1=math.min(Zrg,aBU.Position.Z-Cyi),math.max(IP1,aBU.Position.Z+Cyi)
end
end
local HMx={room=T3z,minX=j1z-4,minZ=Zrg-4,y=wie.Position.Y,solid={},soft={},gy={},hazard={}}
HMx.w=math.ceil((tae-j1z+8)/Sgj)
HMx.h=math.ceil((IP1-Zrg+8)/Sgj)


local IgA=RaycastParams.new()
IgA.FilterType=Enum.RaycastFilterType.Include
IgA.FilterDescendantsInstances=kAS
local kFS,lXC=SkN+14,SkN-14
local Hvi,zSj={},{}
local ttZ=0
for eMu=0,HMx.h-1 do
for AbT=0,HMx.w-1 do
local MJS=eMu*HMx.w+AbT
local n0j,Iv1=HMx.minX+AbT*Sgj,HMx.minZ+eMu*Sgj
local oIe=kFS
for jct=1,4 do
local Vls=workspace:Raycast(Vector3.new(n0j,oIe,Iv1),Vector3.new(0,lXC-oIe,0),IgA)
if not Vls then break end
if Vls.Position.Y>SkN+10 or Vls.Normal.Y<0.55 then
oIe=Vls.Position.Y-0.05
else
HMx.gy[MJS],Hvi[MJS]=Vls.Position.Y,Vls.Instance
zSj[Vls.Instance]=true
break
end
end
if not HMx.gy[MJS]then HMx.solid[MJS]=true end
ttZ+=1
if ttZ%32==0 and not nGK()then return nil end
end
end


for Hxo,EdK in ipairs(STS)do
local l38=EdK.p
local iTk=zSj[l38]and EdK.rx>=Sgj*2 and EdK.rz>=Sgj*2
if not iTk then
local M6p=l38.CFrame
local F0M=math.floor((l38.Position.X-EdK.rx-AkI-HMx.minX)/Sgj)
local ikp=math.ceil((l38.Position.X+EdK.rx+AkI-HMx.minX)/Sgj)
local s1s=math.floor((l38.Position.Z-EdK.rz-AkI-HMx.minZ)/Sgj)
local bqc=math.ceil((l38.Position.Z+EdK.rz+AkI-HMx.minZ)/Sgj)
local UTZ,Lf0=l38.Position.Y-EdK.ry,l38.Position.Y+EdK.ry
for RPN=math.max(0,F0M),math.min(HMx.w-1,ikp)do
for QnX=math.max(0,s1s),math.min(HMx.h-1,bqc)do
local COp=QnX*HMx.w+RPN
ttZ+=1
if ttZ%128==0 and not nGK()then return nil end
local atp=HMx.gy[COp]
if atp and Hvi[COp]~=l38 and Lf0>atp+1.2 and UTZ<atp+prA then
local QgI=M6p:PointToObjectSpace(Vector3.new(HMx.minX+RPN*Sgj,l38.Position.Y,HMx.minZ+QnX*Sgj))
local YgA,p6t=math.abs(QgI.X)-EdK.half.X,math.abs(QgI.Z)-EdK.half.Z
if YgA<=U6m and p6t<=U6m then
HMx.solid[COp]=true
elseif YgA<=AkI and p6t<=AkI then
HMx.soft[COp]=true
end
end
end
end
end
if Hxo%32==0 and not nGK()then return nil end
end
if not nGK()then return nil end

do
local iBd=math.clamp(math.round((wie.Position.X-HMx.minX)/Sgj),0,HMx.w-1)
local O0F=math.clamp(math.round((wie.Position.Z-HMx.minZ)/Sgj),0,HMx.h-1)
local RbP=O0F*HMx.w+iBd
if not HMx.gy[RbP]then
HMx.gy[RbP]=SkN
HMx.solid[RbP]=nil
end
end
HMx.count=#STS
HMx.built=os.clock()


local XSr=Iuo.learnedWalls
if XSr and XSr.room==T3z then
for i4N,SdM in ipairs(XSr.list)do

local SNS=math.clamp(math.round((SdM.X-HMx.minX)/Sgj),0,HMx.w-1)
local kBs=math.clamp(math.round((SdM.Z-HMx.minZ)/Sgj),0,HMx.h-1)
local L7g=kBs*HMx.w+SNS
if not HMx.solid[L7g]then HMx.solid[L7g]=true HMx.learned=(HMx.learned or 0)+1 end
end
for VxY in pairs(XSr.parts or{})do
if VxY.Parent then HMx.learned=(HMx.learned or 0)+Iuo.blockPart(HMx,VxY,Sgj)end
end
end
local z3p=Iuo.pocketMemory
if z3p and z3p.room==T3z then
HMx.chasePockets={}
for arJ,bdS in ipairs(z3p.cells)do
local RnZ,aDX=math.round((bdS.X-HMx.minX)/Sgj),math.round((bdS.Z-HMx.minZ)/Sgj)
local ZFd=aDX*HMx.w+RnZ
if RnZ>=0 and RnZ<HMx.w and aDX>=0 and aDX<HMx.h and HMx.gy[ZFd]and math.abs(HMx.gy[ZFd]-bdS.Y)<=t7c then
HMx.chasePockets[ZFd]=true
end
end
end
n5z=HMx
return HMx
end)

local function AMA(eZt,kjt)
return math.clamp(math.round((kjt.X-eZt.minX)/Sgj),0,eZt.w-1),math.clamp(math.round((kjt.Z-eZt.minZ)/Sgj),0,eZt.h-1)
end
local function IJa(Wji,dY4,hym)
return Vector3.new(Wji.minX+(dY4%Wji.w)*Sgj,(Wji.gy[dY4]or Wji.y-3)+(hym or 3),Wji.minZ+(dY4//Wji.w)*Sgj)
end
local function NX6(za5,Bsr,gYd)
local lIQ,EOX=za5.gy[Bsr],za5.gy[gYd]
return lIQ~=nil and EOX~=nil and math.abs(lIQ-EOX)<=t7c
end

local function VaH(sI5,s7o,VF7,zzy)
local YOP,g4n
local Hj2,Qbf,UIL,Ovc=sI5.w,sI5.h,sI5.solid,sI5.gy
for XbD=0,14 do
for Dl5=-XbD,XbD do


local W9L=(Dl5==-XbD or Dl5==XbD)and 1 or 2*XbD
for obX=-XbD,XbD,W9L do
local leh,ocg=s7o+Dl5,VF7+obX
local aku=ocg*Hj2+leh
if leh>=0 and ocg>=0 and leh<Hj2 and ocg<Qbf and not UIL[aku]and Ovc[aku]then
if not zzy or math.abs(Ovc[aku]-zzy)<=5 then return leh,ocg end
if not YOP then YOP,g4n=leh,ocg end
end
end
end
end
return YOP,g4n
end
local function sfQ(nV8,ehB,lBs,oiA,GSu)
if next(Iuo.blotHands)and Iuo.handBlocked(IJa(nV8,lBs*nV8.w+ehB),IJa(nV8,GSu*nV8.w+oiA),1.5)then return false end
local QYw=math.max(math.abs(oiA-ehB),math.abs(GSu-lBs))*2
local xxG=nV8.soft[lBs*nV8.w+ehB]or nV8.soft[GSu*nV8.w+oiA]
local lQe=nV8.hazard[lBs*nV8.w+ehB]or nV8.hazard[GSu*nV8.w+oiA]
local On8=lBs*nV8.w+ehB
for Mrc=0,QYw do
local ehx=QYw==0 and 0 or Mrc/QYw
local o0u,cu9=math.round(ehB+(oiA-ehB)*ehx),math.round(lBs+(GSu-lBs)*ehx)
local HWr=cu9*nV8.w+o0u
if nV8.solid[HWr]or(not xxG and nV8.soft[HWr])or(not lQe and nV8.hazard[HWr])then return false end
if HWr~=On8 then
local h1w,IMW=On8%nV8.w,On8//nV8.w
if nV8.solid[IMW*nV8.w+o0u]or nV8.solid[cu9*nV8.w+h1w]or not NX6(nV8,On8,HWr)then return false end
end
On8=HWr
end
return true
end





local uGi=CTN_NO_VIRTUALIZE(function(STb)
local V84=Rlc()
if not V84 then return nil end
local K7m,uUA=VaH(STb,AMA(STb,V84.Position))
if not K7m then return nil end
local wWf,qNt,vlo,htf=STb.w,STb.h,STb.solid,STb.gy
local mra=uUA*wWf+K7m
if STb.reach and STb.reach[mra]then return STb.reach end
local DKa,YAf=Iuo.searchSlice(STb.room,STb),0
local RJt,dMC,d4Z={[mra]=true},{mra},1
while d4Z>0 do
YAf+=1
if YAf%128==0 and not DKa()then return nil end
local MDD=dMC[d4Z]
dMC[d4Z]=nil
d4Z-=1
local bXq,sHr,zl3=MDD%wWf,MDD//wWf,htf[MDD]
for SUv=1,4 do
local ICh,T31=bXq+(SUv==1 and 1 or SUv==2 and-1 or 0),sHr+(SUv==3 and 1 or SUv==4 and-1 or 0)
local zyQ=T31*wWf+ICh
if ICh>=0 and T31>=0 and ICh<wWf and T31<qNt and not vlo[zyQ]and not RJt[zyQ]then
local UJD=htf[zyQ]
if zl3 and UJD and math.abs(zl3-UJD)<=t7c then
RJt[zyQ]=true
d4Z+=1
dMC[d4Z]=zyQ
end
end
end
end
STb.reach=RJt
return RJt
end)


local function JnK(fXV,I4p)
local uk3,CTG={},0
local eIl=UWc:GetTagged("IchorPuddleZone")
for Grw,oDt in ipairs(nrF())do eIl[#eIl+1]=oDt end
for wUX,jW6 in ipairs(eIl)do
if jW6:IsA("BasePart")and jW6.Parent then
local CHg=jW6.Size/2
local blf=math.abs(jW6.CFrame.RightVector.X)*CHg.X+math.abs(jW6.CFrame.LookVector.X)*CHg.Z+2.5
local WX9=math.abs(jW6.CFrame.RightVector.Z)*CHg.X+math.abs(jW6.CFrame.LookVector.Z)*CHg.Z+2.5
local NV4,FwA=AMA(fXV,jW6.Position-Vector3.new(blf,0,WX9))
local QwX,Hpo=AMA(fXV,jW6.Position+Vector3.new(blf,0,WX9))
for fb4=NV4,QwX do
for fmX=FwA,Hpo do
CTG+=1
if CTG%64==0 and not I4p()then return false end
local Nq7=jW6.CFrame:PointToObjectSpace(Vector3.new(fXV.minX+fb4*Sgj,jW6.Position.Y,fXV.minZ+fmX*Sgj))
if math.abs(Nq7.X)<=CHg.X+2.5 and math.abs(Nq7.Z)<=CHg.Z+2.5 then
uk3[fmX*fXV.w+fb4]=true
end
end
end
end
end
fXV.hazard=uk3
return true
end

local HtJ={{1,0,1},{-1,0,1},{0,1,1},{0,-1,1},{1,1,1.414},{1,-1,1.414},{-1,1,1.414},{-1,-1,1.414}}
local KIa=CTN_NO_VIRTUALIZE(function(h4U)
local PNb=Rlc()
if not(PNb and h4U)then return nil end
local tLv=n5z
if not tLv or tLv.room~=MAP()or not tLv.room.Parent or math.abs(PNb.Position.Y-tLv.y)>20 then tLv=hkg()end
if not tLv then return nil end


local GKz=Iuo.searchSlice(tLv.room,tLv)
local o2h,rzQ=os.clock(),Iuo.dangerScale or 1
if not tLv.hazardAt or o2h-tLv.hazardAt>0.5 then
if not JnK(tLv,GKz)then return nil end
o2h=os.clock()
tLv.hazardAt=o2h
end
if not tLv.dangerAt or o2h-tLv.dangerAt>0.15 or tLv.dangerScale~=rzQ then


local Of0={}
for cTO,Htp in ipairs(C7w())do
Of0[#Of0+1]={(Htp[1]-tLv.minX)/Sgj,(Htp[2]-tLv.minZ)/Sgj,Htp[3]/Sgj,Htp[4]*rzQ}
end
tLv.srcs,tLv.dcache,tLv.dangerAt,tLv.dangerScale=Of0,{},o2h,rzQ
end
local WgL,B6H=VaH(tLv,AMA(tLv,PNb.Position))
local QiO,PMT=AMA(tLv,h4U)
local ROn,wr0=VaH(tLv,QiO,PMT,h4U.Y-3)
if not(WgL and ROn)then return nil end
local SAC,zoq,nhk,qnK,K00,WoY=tLv.w,tLv.h,tLv.solid,tLv.soft,tLv.hazard,tLv.gy
local qj8,PIx=B6H*SAC+WgL,wr0*SAC+ROn
local WDD=Iuo.thinkDepth and Iuo.thinkDepth()or 3
local tWH=({1.65,1.4,1.28,1.1})[WDD]or 1.28
local tJu=({1400,2600,4200,7000})[WDD]or 4200
tLv.pCache=tLv.pCache or{}
local XIY=qj8*1048576+PIx
local BSh=tLv.pCache[XIY]
if BSh and o2h-BSh.at<0.25 and BSh.dat==tLv.dangerAt and BSh.d==WDD then
return BSh.pts
end
local n2V,OH1,P7c=tLv.srcs,tLv.dcache,#tLv.srcs
local m4l=Iuo.handZones()
local vxT=#m4l>0
local WBr,Q4o=tLv.minX,tLv.minZ
local function sVW(uHj,Z1i,ypD)
local lyD=OH1[uHj]
if lyD then return lyD end
lyD=0
for w4W=1,P7c do
local tUd=n2V[w4W]
local LzE,iMF=Z1i-tUd[1],ypD-tUd[2]
local Z5z,hVT=LzE*LzE+iMF*iMF,tUd[3]
local E3O=hVT*hVT
if Z5z<E3O then lyD+=hVT*(1-Z5z/E3O)*tUd[4]end
end
OH1[uHj]=lyD
return lyD
end

local Rzw,ffx,NUl={[qj8]=0},{},{}
local GYx,riW,IUI={0},{qj8},1
local CyX,mjW=false,0
while IUI>0 do
if mjW%48==0 and not GKz()then return nil end
mjW+=1
if mjW>tJu then break end
local hJH=riW[1]
local JGb,Sgn=GYx[IUI],riW[IUI]
GYx[IUI],riW[IUI]=nil,nil
IUI-=1
if IUI>0 then
local wS4=1
while true do
local mUM=wS4*2
if mUM>IUI then break end
if mUM<IUI and GYx[mUM+1]<GYx[mUM]then mUM+=1 end
if GYx[mUM]>=JGb then break end
GYx[wS4],riW[wS4]=GYx[mUM],riW[mUM]
wS4=mUM
end
GYx[wS4],riW[wS4]=JGb,Sgn
end
if hJH==PIx then CyX=true break end
if not NUl[hJH]then
NUl[hJH]=true
local eiz,jah,wnA,kJn=hJH%SAC,hJH//SAC,WoY[hJH],Rzw[hJH]
for sy0=1,8 do
local Ov9=HtJ[sy0]
local lXL,pbT=eiz+Ov9[1],jah+Ov9[2]
if lXL>=0 and pbT>=0 and lXL<SAC and pbT<zoq then
local ozd=pbT*SAC+lXL
local yUh=WoY[ozd]
if not NUl[ozd]and not nhk[ozd]and not nhk[jah*SAC+lXL]and not nhk[pbT*SAC+eiz]
and wnA and yUh and math.abs(wnA-yUh)<=t7c then
if vxT then
local Dh5,wxJ=WBr+lXL*Sgj,Q4o+pbT*Sgj
local l3J=false
for KAe=1,#m4l do
local E1q=m4l[KAe]
local xRZ=E1q.radius+4
local t0o,xMo=Dh5-E1q.pos.X,wxJ-E1q.pos.Z
if t0o*t0o+xMo*xMo<=xRZ*xRZ then l3J=true break end
end
if l3J and Iuo.handBlocked(IJa(tLv,hJH),IJa(tLv,ozd),1.5)then continue end
end
local dfZ=kJn+Ov9[3]+sVW(ozd,lXL,pbT)+(qnK[ozd]and 4 or 0)+(K00[ozd]and 30 or 0)
if dfZ<(Rzw[ozd]or math.huge)then
Rzw[ozd],ffx[ozd]=dfZ,hJH

local g5D,aBE=math.abs(lXL-ROn),math.abs(pbT-wr0)
local s0v=dfZ+(g5D>aBE and g5D+0.414*aBE or aBE+0.414*g5D)*tWH
IUI+=1
local jFu=IUI
while jFu>1 do
local pty=jFu//2
if GYx[pty]<=s0v then break end
GYx[jFu],riW[jFu]=GYx[pty],riW[pty]
jFu=pty
end
GYx[jFu],riW[jFu]=s0v,ozd
end
end
end
end
end
end
if not CyX then
if os.clock()-(tLv.built or 0)>5 then n5z=nil end
return nil
end
local MP9,rlc={},PIx
while rlc do MP9[#MP9+1]=rlc rlc=ffx[rlc]end
local B9p=#MP9
for PNd=1,B9p//2 do MP9[PNd],MP9[B9p+1-PNd]=MP9[B9p+1-PNd],MP9[PNd]end



local zHv,Lze={{Position=IJa(tLv,qj8)}},1
while Lze<B9p do
local qkJ=math.min(B9p,Lze+50)
local uIx,FKI=MP9[Lze]%SAC,MP9[Lze]//SAC


while qkJ>Lze+1 do
if(qkJ-Lze)%5==0 and not GKz()then return nil end
local dMg,Zrn=MP9[qkJ]%SAC,MP9[qkJ]//SAC
if sfQ(tLv,uIx,FKI,dMg,Zrn)then
local NFw=math.max(math.abs(dMg-uIx),math.abs(Zrn-FKI))
local ift=Rzw[MP9[qkJ]]-Rzw[MP9[Lze]]-(qkJ-Lze)+0.1
for uYE=1,NFw do
local mHs,lnl=math.round(uIx+(dMg-uIx)*uYE/NFw),math.round(FKI+(Zrn-FKI)*uYE/NFw)
ift-=sVW(lnl*SAC+mHs,mHs,lnl)
if ift<0 then break end
end
if ift>=0 then break end
end
qkJ-=1
end
zHv[#zHv+1]={Position=IJa(tLv,MP9[qkJ])}
Lze=qkJ
end
if tLv.pCache then
tLv.pCacheN=(tLv.pCacheN or 0)+1
if tLv.pCacheN>=96 then
table.clear(tLv.pCache)
tLv.pCacheN=1
end
tLv.pCache[XIY]={at=o2h,dat=tLv.dangerAt,d=WDD,pts=zHv}
end
return zHv
end)




local b4b={}
do
local FCb,TQ9=0,0
function Iuo.cachePath(lsI,NS8,Yyi)
local n7A=os.clock()
if n7A>=TQ9 or FCb>=128 then
FCb=0
for yHf,Lkd in pairs(b4b)do
if n7A-Lkd.at>=3 then b4b[yHf]=nil else FCb+=1 end
end
if FCb>=128 then table.clear(b4b);FCb=0 end
TQ9=n7A+3
end
if not b4b[lsI]then FCb+=1 end
b4b[lsI]={at=n7A,from=NS8,pts=Yyi}
end
end
local function Wog(UvX)
local SdK,xCt,U7S=NCJ.generation,rfQ.Autoplay,MAP()
local oZ2=Rlc()


local e76=0
if oZ2 then
for SKB,d0v in ipairs(Iuo.bumps)do
if os.clock()-d0v.t<8 and(d0v.pos-oZ2.Position).Magnitude<10 then e76+=1 end
end
end
local OHC=(e76<3 or Iuo.noPfs)and KIa(UvX)or nil
if not aNY or NCJ.generation~=SdK or xCt~=rfQ.Autoplay or MAP()~=U7S then return nil end
if OHC then return OHC end
if Iuo.noPfs or not(oZ2 and UvX)then return nil end
local CdJ=("%d,%d,%d"):format(math.round(UvX.X/4),math.round(UvX.Y/4),math.round(UvX.Z/4))
local SWI=b4b[CdJ]
if SWI and os.clock()-SWI.at<3 and(SWI.from-oZ2.Position).Magnitude<6 then return SWI.pts or(e76>=3 and KIa(UvX)or nil)end
local aK6
local ZHe=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=4})
local aiR=pcall(function()ZHe:ComputeAsync(oZ2.Position,UvX)end)
if not aNY or NCJ.generation~=SdK or xCt~=rfQ.Autoplay or MAP()~=U7S then return nil end
if aiR and ZHe.Status==Enum.PathStatus.Success then
aK6={}
for s3J,t2J in ipairs(ZHe:GetWaypoints())do aK6[#aK6+1]={Position=t2J.Position+Vector3.new(0,3,0)}end
if#aK6==0 then aK6=nil end
end
Iuo.cachePath(CdJ,oZ2.Position,aK6)
if not aK6 and e76>=3 then aK6=KIa(UvX)end
return aK6
end

local function sVR(mEi)
local q4T=Wog(mEi)
if not(q4T and next(Iuo.blotHands))then return q4T end
local Bh5=Rlc()
if not Bh5 then return nil end
local function q1y(vP3)
local rSt=Bh5.Position
for mZI,WVT in ipairs(vP3)do
if mZI==1 and mDi(rSt,WVT.Position)<2 then continue end
if Iuo.handBlocked(rSt,WVT.Position)then return false end
rSt=WVT.Position
end
return true
end
if q1y(q4T)then return q4T end

local ss8=KIa(mEi)
return ss8 and q1y(ss8)and ss8 or nil
end


Iuo.legClear=function(qAo,jGu)
if Iuo.handBlocked(qAo.Position,jGu)then return false end
local bi5=S6h(jGu-qAo.Position)
if bi5.Magnitude<0.1 then return true end
local Nm3=RaycastParams.new()
Nm3.FilterType=Enum.RaycastFilterType.Exclude
local u4H={qAo.Parent}
local mON,d2T=JwO(),MAP()
local uBc=d2T and d2T:FindFirstChild("Monsters")
if mON then u4H[#u4H+1]=mON end
if uBc then u4H[#u4H+1]=uBc end
Nm3.FilterDescendantsInstances=u4H
Nm3.RespectCanCollide=true
Nm3.CollisionGroup=qAo.CollisionGroup
local PRu=CFrame.lookAt(qAo.Position,qAo.Position+bi5)
return workspace:Blockcast(PRu,Vector3.new(2.8,3,0.2),bi5,Nm3)==nil
end

local function kpR(Ejt)
if not aNY then return end


local zQs,Bpo=1,Rlc()
if Bpo and Ejt and#Ejt>=2 then
local iMx,abv=math.huge,0
for s4H=1,#Ejt-1 do
local dJ1,JeV=S6h(Ejt[s4H].Position),S6h(Ejt[s4H+1].Position)
local s9U,L75=JeV-dJ1,S6h(Bpo.Position)
if abv>30 then break end
abv+=s9U.Magnitude
local C3H=s9U.Magnitude>0.01 and math.clamp((L75-dJ1):Dot(s9U)/s9U:Dot(s9U),0,1)or 0
local chZ=(dJ1+s9U*C3H-L75).Magnitude
if chZ<iMx-0.01 then iMx,zQs=chZ,s4H+1 end
end
if iMx>6 or not Iuo.legClear(Bpo,Ejt[zQs].Position)then zQs=1 end
end


Iuo.points,Iuo.i=Ejt,zQs
end
local WwG=false

Iuo.keys={}
local function tI9(TiQ,F2Y,cMl,vvV)
local Egv=Iuo.keys
for CTK,dZ1 in pairs({W=TiQ,A=F2Y,S=cMl,D=vvV})do
if(Egv[CTK]or false)~=dZ1 then
Egv[CTK]=dZ1
YJT(dZ1,Enum.KeyCode[CTK],"move")
end
end
WwG=TiQ or F2Y or cMl or vvV
end
local function nY5(YmG)tI9(YmG,false,false,false)end



Iuo.markBlocked=function(L8k,YEJ)
local AKl=n5z
if not(AKl and YEJ)then return end
local wYV,S6e=AMA(AKl,L8k)
local JGe=S6e*AKl.w+wYV
for Ldn,AKU in ipairs({1.6,3.2})do
local w0f,FCJ=AMA(AKl,L8k+YEJ*AKU)
local Yrr=FCJ*AKl.w+w0f
if Yrr~=JGe and not AKl.solid[Yrr]then
AKl.solid[Yrr]=true
AKl.learned=(AKl.learned or 0)+1
local e4y=Iuo.learnedWalls
if not e4y or e4y.room~=AKl.room then e4y={room=AKl.room,list={}}Iuo.learnedWalls=e4y end
e4y.list[#e4y.list+1]=Vector3.new(AKl.minX+w0f*Sgj,0,AKl.minZ+FCJ*Sgj)
end
end
AKl.reach=nil
AKl.revision=(AKl.revision or 0)+1

local Mpi=zLt()
local N60=RaycastParams.new()
N60.FilterType=Enum.RaycastFilterType.Exclude

local NZA,IF8={Mpi},AKl.room and AKl.room:FindFirstChild("Monsters")
if JwO()then NZA[#NZA+1]=JwO()end
if IF8 then NZA[#NZA+1]=IF8 end
N60.FilterDescendantsInstances=NZA
N60.RespectCanCollide=true
pcall(function()N60.CollisionGroup=Rlc().CollisionGroup end)
local Wyk=P0H()and P0H().HipHeight or 2
local qoM=workspace:Raycast(L8k,YEJ*4,N60)or workspace:Raycast(L8k-Vector3.new(0,2,0),YEJ*4,N60)
or workspace:Raycast(L8k-Vector3.new(0,Wyk+1.6,0),YEJ*4,N60)
if not qoM then

local wvT,d6k=Vector3.new(-YEJ.Z,0,YEJ.X)*1.7,Vector3.new(0,Wyk+1,0)
for GFR,C7k in ipairs({wvT,-wvT,wvT-d6k,-wvT-d6k})do
qoM=workspace:Raycast(L8k+C7k,YEJ*3.5,N60)
if qoM then break end
end
end
local eGu=qoM and qoM.Instance


local Gjf=workspace:FindFirstChild("Elevators")
if eGu and eGu:IsA("BasePart")and eGu.CanCollide and not eGu:IsDescendantOf(Mpi)and not(Gjf and eGu:IsDescendantOf(Gjf))then
local ZZz=Iuo.learnedWalls
if not ZZz or ZZz.room~=AKl.room then ZZz={room=AKl.room,list={}}Iuo.learnedWalls=ZZz end
ZZz.parts=ZZz.parts or{}
if not ZZz.parts[eGu]then
ZZz.parts[eGu]=true
AKl.learned=(AKl.learned or 0)+Iuo.blockPart(AKl,eGu,Sgj)
end
end
local sj5=os.clock()
Iuo.bumps[#Iuo.bumps+1]={t=sj5,pos=L8k}
while#Iuo.bumps>12 do table.remove(Iuo.bumps,1)end
Iuo.bumpAt=sj5
HzC="Bumped "..(eGu and(eGu.Parent and eGu.Parent.Name.."."or"")..eGu.Name or"nothing (no ray hit)")
end
local function WER()
Iuo.points=nil
Iuo.heading=nil
Iuo.sector=nil
Iuo.stuck=0
nY5(false)
end






local OCa
local w7b,ehn,HgI=0,0,os.clock()
local eOK=CTN_NO_VIRTUALIZE(function(UAv)
ehn+=1
if os.clock()-HgI>=1 then w7b,ehn,HgI=ehn,0,os.clock()end
local IEP,tCU,xNI=P0H(),Rlc(),workspace.CurrentCamera
if not(IEP and tCU and xNI and Iuo.points and IEP.Health>0)then nY5(false)return end
local hbK=Iuo.points
if#hbK==0 then WER()return end
while Iuo.i<#hbK do
local Usq=mDi(hbK[Iuo.i].Position,tCU.Position)
if Usq>=2.5 or(Usq>=1 and not Iuo.legClear(tCU,hbK[Iuo.i+1].Position))then break end
Iuo.i+=1
end
if Iuo.handBlocked(tCU.Position,hbK[Iuo.i].Position)then
Iuo.sideUntil=nil
WER()
return
end
local q6N=S6h(hbK[Iuo.i].Position-tCU.Position)
if q6N.Magnitude<1 then WER()return end
Iuo.want=q6N.Unit
local J0V=S6h(xNI.CFrame.LookVector)
if J0V.Magnitude<0.01 then nY5(false)return end
J0V=J0V.Unit
local idg=Vector3.new(-J0V.Z,0,J0V.X)
local Ofb=OCa()
Iuo.fastTurn=Iuo.fleeing or Ye2()or Ofb.chaser~=nil or Ofb.seen or Ofb.nearest<rfQ.FleeRange or Iuo.stuck>0
or(Iuo.isIced and Iuo.isIced()and Ofb.nearest<48)




local dmA=Ofb.chaser
Iuo.chaseLead=dmA and not Ye2()and Iuo.stuck==0
and Ofb.nearest>dmA.p.kill+math.max(18,dmA.speed*1.1)
local Kal=Iuo.want
if not Iuo.fastTurn and q6N.Magnitude>6 and Iuo.heading and Iuo.heading:Dot(Kal)>math.cos(math.rad(16))then
Kal=Iuo.heading:Lerp(Kal,1-math.exp(-10*UAv)).Unit
end
Iuo.heading=Kal
local aY5=math.atan2(Kal:Dot(idg),Kal:Dot(J0V))
local pla=math.round(aY5/(math.pi/4))

local QRX=Iuo.sector
if QRX then
local uaB=(aY5-QRX*math.pi/4+math.pi)%(2*math.pi)-math.pi
if math.abs(uaB)<math.rad(30)then pla=QRX end
end

local VzV=os.clock()





if WwG and not tCU.Anchored and IEP.WalkSpeed>0.5 and not(zLt()and zLt():GetAttribute("IceSkatingMode"))then
local ObT,HMY=Iuo.keys,S6h(IEP.MoveDirection)
local VPw=J0V*((ObT.W and 1 or 0)-(ObT.S and 1 or 0))+idg*((ObT.D and 1 or 0)-(ObT.A and 1 or 0))
local CcJ=HMY.Magnitude<0.05 or(VPw.Magnitude>0.1 and HMY.Unit:Dot(VPw.Unit)<0.8)
Iuo.deadIn=CcJ and(Iuo.deadIn or 0)+UAv or 0
if not CcJ then Iuo.rekeyN=0 end
if Iuo.deadIn>0.3 and VzV>(Iuo.rekeyHold or 0)then
Iuo.deadIn,Iuo.rekeys,Iuo.rekeyN=0,(Iuo.rekeys or 0)+1,(Iuo.rekeyN or 0)+1

if Iuo.rekeyN>=3 then Iuo.rekeyN,Iuo.rekeyHold=0,VzV+2 end
Iuo.sector,Iuo.stuck=nil,0
tI9(false,false,false,false)
return
end
else
Iuo.deadIn=0
end
if Iuo.stuck>1 and VzV>(Iuo.sideUntil or 0)+0.6 then
Iuo.sideUntil,Iuo.sideDir=VzV+0.45,(math.random()<0.5 and-2 or 2)
end
if next(Iuo.blotHands)then
local function aiY(YH4)
local vpp=YH4*math.pi/4
local TrA=J0V*math.cos(vpp)+idg*math.sin(vpp)
return Iuo.handBlocked(tCU.Position,tCU.Position+TrA*math.max(3,IEP.WalkSpeed*(UAv+0.08)))
end
if VzV<(Iuo.sideUntil or 0)and aiY(pla+Iuo.sideDir)then Iuo.sideUntil=nil end
if aiY(pla)then
local vZo=aY5>pla*math.pi/4 and 1 or-1
if not aiY(pla+vZo)then pla=(pla+vZo+4)%8-4
elseif not aiY(pla-vZo)then pla=(pla-vZo+4)%8-4
else WER()return end
Iuo.sideUntil=nil
end
end
if VzV<(Iuo.sideUntil or 0)then
pla=(pla+Iuo.sideDir+4)%8-4
Iuo.sector=nil
tI9(pla>=-1 and pla<=1,pla<=-1 and pla>=-3,pla>=3 or pla<=-3,pla>=1 and pla<=3)
Iuo.stuck=S6h(tCU.AssemblyLinearVelocity).Magnitude<2 and Iuo.stuck+UAv or 0
return
end
Iuo.sector=pla
if not WwG then Iuo.moveFrom=os.clock()end
tI9(pla>=-1 and pla<=1,pla<=-1 and pla>=-3,pla>=3 or pla<=-3,pla>=1 and pla<=3)


local Hh3=os.clock()-(Iuo.moveFrom or 0)>0.5
Iuo.stuck=(Hh3 and S6h(tCU.AssemblyLinearVelocity).Magnitude<2)and Iuo.stuck+UAv or 0

if Iuo.stuck>(OCa().chaser and 0.25 or 0.5)and os.clock()-(Iuo.markedAt or 0)>0.4 and(Iuo.deadIn or 0)<0.05 then
Iuo.markedAt=os.clock()
pcall(Iuo.markBlocked,tCU.Position,Iuo.want)
end
end)
do
local Qwn
fV3:BindToRenderStep("DandyHubMove",Enum.RenderPriority.Input.Value+1,function(gtO)
local s3c,MKl=pcall(eOK,gtO)
if not s3c then NCJ.fault("Movement",MKl)end
if not s3c and MKl~=Qwn then Qwn=MKl warn("[DandyHub] mover error:",MKl)end
end)
NCJ.moveBound=true
end

fV3:BindToRenderStep("DandyHubCamera",Enum.RenderPriority.Camera.Value+1,CTN_NO_VIRTUALIZE(function(g8R)
local leI=Rlc()
if not(Iuo.points and Iuo.want and leI)then return end
local mrB=workspace.CurrentCamera
if not mrB or mrB.CameraType==Enum.CameraType.Scriptable then return end
local vLb=mrB.CFrame.LookVector
local lvy=S6h(vLb)
if lvy.Magnitude<0.01 then return end
local EuN=math.atan2(lvy.X,lvy.Z)
local apY=math.atan2(Iuo.want.X,Iuo.want.Z)
local K5L=(apY-EuN+math.pi)%(2*math.pi)-math.pi
local N6a
if Iuo.fastTurn then
local oVX=Iuo.chaseLead and 7+4*math.clamp((math.abs(K5L)-math.rad(35))/math.rad(30),0,1)or 11
N6a=K5L*(1-math.exp(-oVX*g8R))
else


local cf8=math.min(g8R,0.1)
local vJX=math.rad(145)*cf8
N6a=math.clamp(K5L*(1-math.exp(-4.5*cf8)),-vJX,vJX)
end
local Wvt=mrB.Focus.Position
local MJg=mrB.CFrame.Position-Wvt

if MJg.Magnitude<0.5 then
mrB.CFrame=CFrame.new(mrB.CFrame.Position)*CFrame.Angles(0,N6a,0)*mrB.CFrame.Rotation
return
end
mrB.CFrame=CFrame.new(Wvt+CFrame.Angles(0,N6a,0):VectorToWorldSpace(MJg),Wvt)
end))
NCJ.cameraBound=true


local function qQM(xe6,sCv,dBb,pgC)
if not xe6 then return false end
local Owb,yDl,lnn=zLt(),MAP(),NCJ.generation
local function gDP()
return aNY and rfQ.Autoplay and NCJ.generation==lnn and zLt()==Owb and MAP()==yDl
end
if not gDP()then return false end
local bur=sVR(xe6)
if not gDP()then return false end
Iuo.lastPathOk,Iuo.lastGoal=bur~=nil,xe6
if not bur then return false end
kpR(bur)
local eSE,dtz=os.clock(),os.clock()
local oNo,oo7,zmX,pDe=math.huge,os.clock(),false,false
while gDP()do
local wxZ=Rlc()
if not wxZ then break end
if Ye2()then task.wait(0.05)dtz=0 oo7=os.clock()continue end
local C4D=mDi(xe6,wxZ.Position)
if C4D<=sCv then WER()return true end
if dBb and dBb()then WER()return false end

if pgC and not Iuo.points then
local PXZ=C4D<=pgC
WER()
return PXZ
end

if not Iuo.points and C4D<25 and not pDe and Iuo.legClear(wxZ,xe6)then
pDe=true
kpR({{Position=xe6}})
dtz=os.clock()+2
end

if C4D<oNo-1.5 then oNo,oo7=C4D,os.clock()end
if os.clock()-oo7>3 and not zmX then
zmX,oo7,n5z=true,os.clock(),nil
dtz=0
pDe=false
elseif os.clock()-oo7>3 and zmX then
break
end
if os.clock()-eSE>40 then break end
if(Iuo.stuck>0.9 and os.clock()-dtz>0.4)or not Iuo.points or os.clock()-dtz>1 then
dtz=os.clock()
local JYy=sVR(xe6)
if not gDP()then break end
if JYy then kpR(JYy)elseif Iuo.stuck>2.5 then break end
end
task.wait(0.05)
end
WER()
return false
end






local TUE={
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

local ni5={
BobetteMonster={VisionRadius=80,InstantRadius=40,LineOfSight=0.5,HearingRadius=180,
WalkSpeed=8,RunSpeed=25,KillRadius=4,InterestTime=2.5},
CoalMonster={VisionRadius=70,InstantRadius=35,LineOfSight=0.6,HearingRadius=150,
WalkSpeed=8,RunSpeed=18,KillRadius=3.33,InterestTime=5},
GingerMonster={VisionRadius=65,InstantRadius=28,LineOfSight=0.45,HearingRadius=110,
WalkSpeed=7.5,RunSpeed=14,KillRadius=3.33,InterestTime=7},
RudieMonster={VisionRadius=60,InstantRadius=26,LineOfSight=0.4,HearingRadius=125,
WalkSpeed=10,RunSpeed=18,KillRadius=3.33,InterestTime=1.5},
}


local function TZN(qKN)
if type(qKN)~="string"then return end
if TUE[qKN]then return qKN end
local f7m=qKN:gsub("^Experimental ",""):gsub("^Twisted ",""):gsub("Monster$",""):gsub("[%s&]","")
if f7m=="Blot"then f7m="Blott"end
if f7m=="BlueBobette"or f7m=="GiantBobette"then return f7m end
local Gr6=f7m.."Monster"
if TUE[Gr6]then return Gr6 end
return nil
end
function NCJ.knownRig(GBT)
if TUE[GBT]or TZN(GBT)then return true end
local tbl=xly:FindFirstChild("MonsterData")
local rGk=tbl and tbl:FindFirstChild(GBT)
return rGk and rGk:IsA("ModuleScript")
end
local function jiH(jBb)
local Ucp=tonumber(jBb)
return Ucp and math.abs(Ucp)<math.huge and Ucp or nil
end




do
local JXy=rkB()
function NCJ.definition(ZzF)
local WhQ=JXy[ZzF]
if not WhQ or(WhQ.retry and os.clock()>=WhQ.retry)then
WhQ={}
JXy[ZzF]=WhQ
NCJ.spawn(function()
local jGH,Gkh=pcall(require,ZzF)
if jGH and type(Gkh)=="table"then WhQ.data=Gkh
else WhQ.retry=os.clock()+1 end
end)
end
return WhQ.data
end
end
local NTI=rkB()
local function nae(EX8,B7g)
if B7g=="gourdy"then return EX8:GetAttribute("IsStationary")==false end
if B7g=="glisten"then return EX8:GetAttribute("GlistenActivated")==true end
return false
end
local function HLp(NtM)
local J1h=NtM.Name
if J1h=="BobetteMonster"or J1h=="Bobette"or(J1h:find("Bobette",1,true)and TZN(J1h)=="BobetteMonster")then
local RMa=NtM:GetAttribute("BobetteForm")
if RMa=="Blue"or RMa=="Giant"then J1h=RMa.."Bobette"
elseif RMa==nil and(J1h=="Experimental Twisted Bobette"or J1h=="Experimental Bobette")then
J1h="BlueBobette"
end
end
local Lma=NTI[NtM]
if Lma and Lma.rig==J1h and(not Lma.retryAt or os.clock()<Lma.retryAt)
and Lma.active==nae(NtM,Lma.kind)
and(not Lma.parentSource or(Lma.parentSource.Parent==Lma.folder and Lma.parentSource.Name==Lma.parentName))
and(not Lma.source or(Lma.source.Parent==Lma.folder and Lma.source.Name==Lma.sourceName
and Lma.folder.Parent==xly and Lma.folder.Name=="MonsterData"))then return Lma end
local E1v=xly:FindFirstChild("MonsterData")
local function glL(Xm9)
local JBV=E1v and E1v:FindFirstChild(Xm9)
if JBV and JBV:IsA("ModuleScript")then
local ECA=NCJ.definition(JBV)
if ECA then return ECA,JBV end
end
return nil,nil
end
local J7x,c1Z=glL(J1h)
local CjX=TZN(J1h)or(J7x and TZN(J7x.Name))or J1h
local OBz=TUE[CjX]or{kind=J7x and J7x.Christmas and"christmas"or"basic"}
local I2R=OBz.base or CjX
local Ckw=ni5[I2R]
local BJe
if I2R~=J1h and(not J7x or Ckw)then
local Qfi,MPE=glL(I2R)
if Qfi then
if J7x then
BJe=MPE
local jfr=table.clone(Qfi)
for q4B,uff in pairs(J7x)do jfr[q4B]=uff end
J7x=jfr
else
J7x,c1Z=Qfi,MPE
end
end
end
if Ckw then
local ksm=table.clone(Ckw)
for HiP,Jr2 in pairs(J7x or{})do ksm[HiP]=Jr2 end
J7x=ksm
end
J7x=J7x or{}
Lma={
rig=J1h,source=c1Z,folder=E1v,known=TUE[CjX]~=nil or c1Z~=nil,
name=OBz.label or(Ckw and CjX:gsub("Monster$",""))or(type(J7x.Name)=="string"and J7x.Name:gsub("^Twisted ",""))or CjX:gsub("Monster$",""),
vision=jiH(J7x.VisionRadius)or 60,instant=jiH(J7x.InstantRadius)or 26,
active=nae(NtM,OBz.kind),
los=jiH(J7x.LineOfSight)or 0.4,hearing=jiH(J7x.HearingRadius)or 125,
walk=jiH(J7x.WalkSpeed)or 10,run=jiH(J7x.RunSpeed)or 18,
kill=jiH(J7x.KillRadius)or 3.5,interest=jiH(J7x.InterestTime)or 2,
lethal=J7x.Lethal==true or(jiH(J7x.Damage)or 1)>=99 or OBz.kind=="lethal",
noChase=J7x.NoChase==true,suppressed=J7x.SuppressChasingUntilActivated==true,
cd=jiH(J7x.AbilityCooldown)or OBz.cd or 0,blackout=type(J7x.BlackoutStats)=="table"and J7x.BlackoutStats or nil,
guideStats=("Run %s st/s  ·  Vision %s st"):format(
jiH(J7x.RunSpeed)or"-",jiH(J7x.VisionRadius)or"-"),
kind=OBz.kind,note=OBz.note or(J7x.Christmas and"Christmas Twisted. Break line of sight."or"Basic chaser."),
}


if Lma.active and Lma.kind=="gourdy"then
Lma.vision=jiH(J7x.EmergenceVisionRadius)or Lma.vision
Lma.instant=jiH(J7x.EmergenceInstantRadius)or Lma.instant
Lma.walk=jiH(J7x.EmergenceWalkSpeed)or Lma.walk
Lma.run=jiH(J7x.EmergenceRunSpeed)or Lma.run
Lma.hearing=jiH(J7x.EmergenceHearingRadius)or Lma.hearing
Lma.interest=jiH(J7x.EmergenceInterestTime)or Lma.interest
Lma.activeStats=("Run %s st/s  ·  Vision %s st"):format(
jiH(J7x.EmergenceRunSpeed)or"-",jiH(J7x.EmergenceVisionRadius)or"-")
elseif Lma.active and Lma.kind=="glisten"then
Lma.walk=jiH(J7x.ActivatedWalkSpeed)or Lma.walk
Lma.run=jiH(J7x.ActivatedRunSpeed)or Lma.run
end
if Lma.kind=="zone"then Lma.zone=math.max(Lma.kill,Lma.instant)end
Lma.sourceName=c1Z and c1Z.Name
Lma.parentSource,Lma.parentName=BJe,I2R
if not c1Z or c1Z.Name~=J1h or(I2R~=J1h and Ckw and not BJe)then Lma.retryAt=os.clock()+1 end
NTI[NtM]=Lma
return Lma
end


local function fpm()
local ej0=(eOu("Stealth")or 10)*(eOu("StealthModifier")or 1)
return math.clamp(1-(ej0/5*0.075-0.15),0.85,1.15)
end
local function rbM(Z2k)
if Z2k:GetAttribute("Chasing")==true then return true end
local z2k=Z2k:FindFirstChild("Chasing")
return z2k~=nil and z2k:IsA("BoolValue")and z2k.Value==true
end
function Iuo.isIced()
local EgP=zLt()
if EgP and EgP:GetAttribute("IceSkatingMode")==true then return true end
return nZX()~=nil and nZX():GetAttribute("IcedOverFloor")==true
end
function Iuo.empoweredTier(NZs)
local bnR=tonumber(NZs and NZs:GetAttribute("EmpoweredTier"))
if bnR and bnR>0 then return math.clamp(math.floor(bnR+0.5),1,3)end
local EZq=tonumber(NZs and NZs:GetAttribute("EyeBuffTint"))
if EZq and EZq>0 then return math.clamp(math.floor(EZq+0.5),1,3)end
return 0
end
local function ctD(iJG,MpM,EH5)
local I6s=Iuo.empoweredTier(iJG)

local G00=I6s==3 and 1.18 or(I6s==2 and 1.12 or(I6s==1 and 1.05 or 1))

if iJG:GetAttribute("IceSkating")==true then G00*=1.25 end


local RNu=iJG:FindFirstChildOfClass("Humanoid")
local aA9=RNu and RNu.WalkSpeed or 0
if EH5 then return math.max(aA9,MpM.run)*G00 end
if aA9<=0 then aA9=MpM.walk end
return aA9*G00
end

local function lsY(LMG,uym,NUj)
if uym.kind=="dioda"then

if LMG:GetAttribute("DiodaSubject")==ZOv.Name
or LMG:GetAttribute("DiodaLockAt")~=nil
or LMG:GetAttribute("DiodaBoltAt")~=nil
or LMG:GetAttribute("DiodaSmashAt")~=nil
or(LMG:GetAttribute("ShellPhase")and LMG:GetAttribute("ShellPhase")~="Hover")then
return false
end
return LMG:GetAttribute("NonThreat")==true
end
if uym.kind=="gourdy"then return LMG:GetAttribute("IsStationary")~=false end
if NUj==nil and(uym.suppressed or uym.noChase)then NUj=rbM(LMG)end
if uym.suppressed then return not(LMG:GetAttribute("GlistenActivated")or NUj)end
if uym.kind=="blot"or uym.kind=="squirm"then return true end


if uym.noChase and not uym.zone and not NUj then return true end
return false
end
local ciV={}
local function mOl(Zbi,kMx)
local MMT,y0k,Nim=kMx.vision,kMx.instant,kMx.los

local ebw=Iuo.empoweredTier(Zbi)
if ebw>0 then
local SdC=ebw==3 and 1.28 or(ebw==2 and 1.16 or 1.08)
MMT,y0k=MMT*SdC,y0k*SdC
end
if kMx.blackout and nZX("BlackOut")then
MMT,y0k,Nim=jiH(kMx.blackout.VisionRadius)or MMT,jiH(kMx.blackout.InstantRadius)or y0k,jiH(kMx.blackout.LineOfSight)or Nim
end
if ciV[1]then
local tAV=VUw(Zbi)
for sq7,roN in ipairs(ciV)do
if roN~=Zbi and roN.Parent and mDi(VUw(roN),tAV)<=60 then MMT*=1.3 break end
end
end
local npe=fpm()
return MMT*npe,y0k*npe,Nim
end

local mOa=RaycastParams.new()
mOa.FilterType=Enum.RaycastFilterType.Exclude
mOa.RespectCanCollide=true



local Wss={set=false}
local function htw(IEn)
local F9G=IEn and IEn.Name:lower()or""
return F9G:find("avalanche",1,true)~=nil or F9G:find("coalsnow",1,true)~=nil or F9G:find("snowtrail",1,true)~=nil
end
local function Buu(Z3d,QY0)
local O13=MAP()
local xoG,Tys,XPY,oX2=NCJ.rosterFor(O13),JwO(),workspace:FindFirstChild("Decoys"),workspace:FindFirstChild("CoalSnowShow")
if not Wss.set or xoG~=Wss.mons or Tys~=Wss.toons or XPY~=Wss.decoys or oX2~=Wss.snow then
Wss.set,Wss.mons,Wss.toons,Wss.decoys,Wss.snow=true,xoG,Tys,XPY,oX2
local BS9={}
if xoG then BS9[#BS9+1]=xoG end
if Tys then BS9[#BS9+1]=Tys end
if XPY then BS9[#BS9+1]=XPY end
if oX2 then BS9[#BS9+1]=oX2 end
mOa.FilterDescendantsInstances=BS9
end
local czR=Z3d
for cnp=1,3 do
local J36=QY0-czR
if J36.Magnitude<0.5 then return false end
local jmK=workspace:Raycast(czR,J36,mOa)
if not jmK then return false end
if not htw(jmK.Instance)then return true end
czR=jmK.Position+J36.Unit*0.25
end
return false
end
local function bbZ(imr)
local Crv=imr:FindFirstChild("HeadPart")
Crv=Crv and Crv:IsA("ObjectValue")and Crv.Value
if Crv and Crv:IsA("BasePart")then return Crv.Position end
return VUw(imr)+Vector3.new(0,1.5,0)
end

local function DQQ(SQ3,GaL,sIz,HDD)
local LnC=HDD and HDD.p or HLp(SQ3)
if lsY(SQ3,LnC)or(tonumber(SQ3:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local vlh,s74,Z97=mOl(SQ3,LnC)

if HDD then HDD.vision=vlh end
sIz=sIz or 1
local Kty=bbZ(SQ3)
local qDf=mDi(Kty,GaL)
if qDf>vlh*sIz then return false end
if qDf>s74*sIz then
local LlN=S6h(GaL-Kty)
local PM7=S6h(SQ3:GetPivot().LookVector)
if LlN.Magnitude>0.1 and PM7.Magnitude>0.1 and PM7.Unit:Dot(LlN.Unit)<Z97-(sIz-1)then return false end
end
return not Buu(Kty,Vector3.new(GaL.X,GaL.Y+1.5,GaL.Z))
end
local function L1J(Hnu,OXn)
for PPO,SnE in ipairs(MHH())do
if DQQ(SnE,Hnu,OXn)then return SnE end
end
end





local mrG={frame=-1,at=0}
local ciM=rkB()
local function FTc(zGT,cPB)
local TK2=ciM[zGT]
local FUy=os.clock()
if not TK2 then ciM[zGT]={d=cPB,at=FUy,rate=0}return 0 end
local zqq=FUy-TK2.at
if zqq>=0.1 then
local nmT=(TK2.d-cPB)/zqq
TK2.rate=TK2.rate*0.5+math.clamp(nmT,-40,40)*0.5
TK2.d,TK2.at=cPB,FUy
end
return TK2.rate
end
function OCa()
if mrG.out and(mrG.frame==O2K or(os.clock()-mrG.at<1/30 and mrG.room==MAP()))then return mrG.out end
mrG.room=MAP()
local PzB=Rlc()
local PyQ={list={},chaser=nil,chaseD=math.huge,nearest=math.huge,seen=false}
if PzB then
local o3f=PzB.Position
ciV={}
for bqT,RW6 in ipairs(MHH())do
if HLp(RW6).kind=="aura"then ciV[#ciV+1]=RW6 end
end
for M89,Ltn in ipairs(MHH())do

local WMH=Ltn:FindFirstChild("HumanoidRootPart")
if not WMH or not WMH:IsA("BasePart")then OTc=true;continue end
local Aph=HLp(Ltn)
local mWI=WMH.Position
local OJN=mDi(mWI,o3f)
local rz0=rbM(Ltn)
local TrM=Ltn:FindFirstChild("ChasingValue")
local kpS=TrM and TrM:IsA("ObjectValue")and TrM.Value or nil
local Odw=kpS~=nil and(kpS==ZOv or kpS==zLt())
local MXc=not lsY(Ltn,Aph,rz0)

local e8S=rz0 and MXc and(Odw or(not kpS and OJN<Aph.vision*1.2))
local NWP=S6h(WMH.AssemblyLinearVelocity)
local lEy={m=Ltn,p=Aph,pos=mWI,vel=NWP,d=OJN,chasing=e8S,speed=ctD(Ltn,Aph,rz0),rate=FTc(Ltn,OJN)}

local egG=S6h(o3f-mWI)
lEy.approach=(WMH and egG.Magnitude>0.1)and S6h(WMH.AssemblyLinearVelocity):Dot(egG.Unit)or 0





lEy.target=kpS
lEy.busy=rz0 and typeof(kpS)=="Instance"and not Odw and kpS.Parent~=nil and MXc



lEy.ordered=(tonumber(Ltn:GetAttribute("EyeGlowCommandStrength"))or 0)>0

local E7h=Ltn:GetAttribute("DessaHuntTarget")or Ltn:GetAttribute("DessaPreferTarget")
if type(E7h)=="string"and E7h~=""then
lEy.ordered=true
if E7h==ZOv.Name then
lEy.huntsMe=true
lEy.busy=false
elseif not(rz0 and Odw)then
lEy.busy=MXc
lEy.flip=true
end
end
lEy.recalled=(tonumber(Ltn:GetAttribute("EyeGlowRecallStrength"))or 0)>0
if lEy.recalled then
lEy.busy,lEy.huntsMe,lEy.flip,lEy.ordered=true,false,false,false
PyQ.recalling=true
if not PyQ.recallNear or OJN<PyQ.recallNear.d then PyQ.recallNear=lEy end
end
local ft6=OJN<math.min(14,math.max(8,Aph.instant*fpm()*0.5))
if lEy.recalled then ft6=false elseif lEy.busy and lEy.ordered then ft6=OJN<8 end
if lEy.busy then lEy.chasing=false end
if lEy.huntsMe and OJN<90 and MXc then
lEy.chasing=true
lEy.speed=math.max(lEy.speed,Aph.run)
end
if not lEy.chasing and not lEy.busy and MXc and lEy.approach>8 and OJN<math.min(Aph.vision,math.max(rfQ.FleeRange,20))then
lEy.chasing=true
lEy.speed=math.max(lEy.speed,Aph.run,lEy.approach)
end
if MXc then

lEy.sees=OJN<Aph.vision*1.75 and DQQ(Ltn,o3f,nil,lEy)
if lEy.busy and not ft6 then lEy.seesRaw,lEy.sees=lEy.sees,false end
if not lEy.busy or ft6 then PyQ.nearest=math.min(PyQ.nearest,OJN)end
PyQ.seen=PyQ.seen or lEy.sees
end
if lEy.chasing and OJN<PyQ.chaseD then PyQ.chaser,PyQ.chaseD=lEy,OJN end
PyQ.list[#PyQ.list+1]=lEy
end
end
PyQ.loading=not PzB or OTc
mrG.frame,mrG.out,mrG.at=O2K,PyQ,os.clock()
return PyQ
end



local function HUi(iah)
local QtH=math.max(rfQ.FleeRange*1.25,30)
for v3Y,oar in ipairs(iah.list)do
if not oar.busy and oar.approach>2 and(oar.rate or 0)>4 and oar.d<QtH and not lsY(oar.m,oar.p)then return oar end
end
end





function Iuo.thinkDepth()
return math.clamp(math.floor((tonumber(rfQ.ThinkDepth)or 3)+0.5),1,4)
end
function Iuo.thinkHorizon()
local uXl=Iuo.thinkDepth()
if uXl<=1 then return 0 end
if uXl==2 then return 0.85 end
if uXl==3 then return 1.25 end
return 1.65
end
function Iuo.predictPos(xZk,uTm)
local fuW=uTm or Iuo.thinkHorizon()
if fuW<=0 or not xZk then return xZk and xZk.pos or Vector3.zero end
local dXV=Iuo.thinkDepth()
local Jru=math.max(xZk.speed or 12,8)*fuW
if dXV>=3 then

if xZk.busy and typeof(xZk.target)=="Instance"and xZk.target.Parent then
local tZP=xZk.target:IsA("Model")and xZk.target or(xZk.target:IsA("Player")and xZk.target.Character)
local yzo=tZP and tZP:FindFirstChild("HumanoidRootPart")
if yzo and yzo:IsA("BasePart")then
local RWz=yzo.Position+S6h(yzo.AssemblyLinearVelocity)*(fuW*0.65)
local klg=S6h(RWz-xZk.pos)
if klg.Magnitude>0.5 then
local I9D=math.min(klg.Magnitude,Jru)
return xZk.pos+klg.Unit*I9D
end
end
end

if xZk.chasing or xZk.huntsMe then
local Q5A=Rlc()
if Q5A then
local mPI=S6h(Q5A.Position+S6h(Q5A.AssemblyLinearVelocity)*(fuW*0.5)-xZk.pos)
if mPI.Magnitude>0.5 then
return xZk.pos+mPI.Unit*math.min(mPI.Magnitude,Jru)
end
end
end
end
local A79=xZk.vel
if A79 and A79.Magnitude>1.5 then
local hmL=A79*fuW
if hmL.Magnitude>Jru then hmL=hmL.Unit*Jru end
return xZk.pos+hmL
end

local Cxo=xZk.m and xZk.m.Parent and S6h(xZk.m:GetPivot().LookVector)
if Cxo and Cxo.Magnitude>0.1 then
return xZk.pos+Cxo.Unit*(Jru*0.45)
end
return xZk.pos
end
function Iuo.bestDistractor(Xji,OHz)
if not rfQ.Handoff or Iuo.thinkDepth()<3 then return nil end
local gUS={}
for pBd,kxB in ipairs(OCa().list)do
if kxB.busy and kxB.target then gUS[kxB.target]=true end
end
local Syu,BLV,qXH=nil,nil,OHz or(Iuo.thinkDepth()>=4 and 75 or 55)
for dBD,Otp in ipairs(KDW:GetPlayers())do
local k7z=Otp~=ZOv and Otp.Character
local F2W=k7z and k7z:FindFirstChildOfClass("Humanoid")
local eTu=k7z and k7z:FindFirstChild("HumanoidRootPart")
local Opx=k7z and k7z:FindFirstChild("Decoding")
if F2W and eTu and F2W.Health>=2 and k7z.Parent==JwO()and not(Opx and Opx.Value~=nil)
and(rfQ.Distractors[tostring(k7z:GetAttribute("ToonName"))]or gUS[k7z])then
local eJD=eTu.Position+S6h(eTu.AssemblyLinearVelocity)*(Iuo.thinkHorizon()*0.5)
local Iru=mDi(Xji,eJD)
if Iru<qXH then
Syu,BLV,qXH=k7z,eJD,Iru
end
end
end
return Syu,BLV,qXH
end




Iuo.blotHands=rkB()
local function FV6(b2G)
if not b2G:IsA("BasePart")then return false end
if b2G.Name=="TriggerZone"then
local bfb=b2G.Parent
for z50=1,2 do
if not bfb or bfb==workspace then break end
if bfb:GetAttribute("IsBlotHand")==true
or bfb:GetAttribute("IsBlotHandVisual")==true
or bfb.Name:find("BlotHand",1,true)~=nil then
return true
end
bfb=bfb.Parent
end
return false
end
return b2G:GetAttribute("IsBlotHand")==true or b2G.Name:find("BlotHandZone",1,true)~=nil
end
do
local TBF,zwA=-1,{}
local function aJB(hJt)
if FV6(hJt)then Iuo.blotHands[hJt]=true TBF=-1 end
end
for Zra,wQl in ipairs(workspace:GetDescendants())do aJB(wQl)end
SuQ(workspace.DescendantAdded:Connect(function(oCB)
if oCB:IsA("BasePart")and(oCB.Name=="TriggerZone"or oCB.Name:find("BlotHandZone",1,true)~=nil or oCB:GetAttribute("IsBlotHand")==true)then
aJB(oCB)
if not Iuo.blotHands[oCB]then task.defer(aJB,oCB)end
end
end))
SuQ(workspace.DescendantRemoving:Connect(function(nMS)
if Iuo.blotHands[nMS]then Iuo.blotHands[nMS]=nil TBF=-1 end
end))


function Iuo.handZones()
if TBF~=O2K then
table.clear(zwA)
local vR7=P0H()
local AXx=vR7 and vR7.Health<=1 and 8 or 4
local RMr={}
for QA5 in pairs(Iuo.blotHands)do
if QA5.Name=="TriggerZone"and QA5.Parent and QA5:IsDescendantOf(workspace)then
local pdL=QA5.Parent
for mSW=1,2 do
if not pdL or pdL==workspace then break end
if Iuo.blotHands[pdL]then RMr[pdL]=true end
pdL=pdL.Parent
end
end
end
for bLy in pairs(Iuo.blotHands)do
if not RMr[bLy]and bLy.Parent and bLy:IsDescendantOf(workspace)then
local kjk=bLy.Size
local rvw=math.sqrt(kjk.X^2+kjk.Z^2)/2+AXx
zwA[#zwA+1]={part=bLy,pos=bLy.Position,radius=rvw}
end
end
TBF=O2K
end
return zwA
end
function Iuo.handNear(PfO,L0C)
for OAE,Ppw in ipairs(Iuo.handZones())do
if mDi(PfO,Ppw.pos)<=Ppw.radius+(L0C or 0)then return Ppw.part end
end
end


function Iuo.handBlocked(MkT,aIA,hm8)
if not next(Iuo.blotHands)then return false end
local eW6,mlI=aIA.X-MkT.X,aIA.Z-MkT.Z
local nFe=eW6*eW6+mlI*mlI
for WUO,neI in ipairs(Iuo.handZones())do
local kkv,iPK=MkT.X-neI.pos.X,MkT.Z-neI.pos.Z
local M5t=kkv*eW6+iPK*mlI
local uXv=neI.radius+(hm8 or 0)
local tla=uXv*uXv
if kkv*kkv+iPK*iPK<=tla then

if nFe<0.0001 or(M5t<0 and M5t*M5t>0.04*(kkv*kkv+iPK*iPK)*nFe)then return true end
elseif M5t<0 then
local v9J=math.min(1,-M5t/nFe)
if(kkv+eW6*v9J)^2+(iPK+mlI*v9J)^2<=tla then return true end
end
end
return false
end
end


C7w=function()
local eNi={}
for ZfY,BZ7 in ipairs(Iuo.handZones())do
local Wwj=BZ7.part
if Wwj and Wwj.Parent and Wwj:IsDescendantOf(workspace)then
eNi[#eNi+1]={BZ7.pos.X,BZ7.pos.Z,math.max(Wwj.Size.X,Wwj.Size.Z)/2+2,6}
end
end
local QVB=Iuo.isIced()
for QEo,l0T in ipairs(OCa().list)do
local See,JcY,I2z=l0T.p,l0T.pos.X,l0T.pos.Z
local mOO=Iuo.empoweredTier(l0T.m)
local leb=QVB and 8 or 0
local P2u=mOO*4
if l0T.m:GetAttribute("DessaGoalStyle")=="Target"then
eNi[#eNi+1]={JcY,I2z,55+leb,4}
end
if See.zone then
eNi[#eNi+1]={JcY,I2z,See.zone+10+leb,8}
elseif See.kind=="blot"then
eNi[#eNi+1]={JcY,I2z,22+leb,3}
elseif See.kind=="dioda"then
local cye=tonumber(l0T.m:GetAttribute("DiodaStrikeRadius"))or 8
eNi[#eNi+1]={JcY,I2z,math.max(26,cye+18)+leb,5}
elseif l0T.busy then


if Iuo.isLabs()then
eNi[#eNi+1]={JcY,I2z,(See.lethal and 28 or 22)+leb+P2u,4}
else
eNi[#eNi+1]={JcY,I2z,(See.lethal and 24 or 16)+leb+P2u,2}
end
elseif not lsY(l0T.m,See)then
local svJ=math.clamp(See.vision*0.68,28,55)
local hXx=l0T.m:FindFirstChild("HumanoidRootPart")
if hXx then
local qbA=S6h(hXx.AssemblyLinearVelocity)
if qbA.Magnitude>3 then
local SjZ=qbA.Unit*math.min(qbA.Magnitude*0.85,18)
eNi[#eNi+1]={JcY+SjZ.X,I2z+SjZ.Z,math.min(30,svJ),2}
end
end
local bxO=See.lethal and 4 or(l0T.chasing and 3 or 2)
eNi[#eNi+1]={JcY,I2z,See.lethal and svJ+10 or svJ,bxO}
elseif See.kind=="gourdy"then
eNi[#eNi+1]={JcY,I2z,12,1}
elseif See.noChase then
eNi[#eNi+1]={JcY,I2z,12,1.5}
end
end
for gUJ,oe2 in ipairs(uX1())do eNi[#eNi+1]={oe2.X,oe2.Z,30,1.5}end

local M9z=false
for uMU,Z2T in ipairs(OCa().list)do if Z2T.p.kind=="squirm"then M9z=true end end
if M9z then
for gY6,qcb in ipairs({"SquirmCeilingZone","CeilingZone_Center","CeilingZone","CeilingZone_Wall"})do
for BmR,pT6 in ipairs(UWc:GetTagged(qcb))do
if pT6:IsA("BasePart")then eNi[#eNi+1]={pT6.Position.X,pT6.Position.Z,22,2.5}end
end
end
end
return eNi
end

nrF=function()
local d3s={}
local r57=MAP()
for Xvt,AZi in ipairs(r57 and r57:GetChildren()or{})do
if AZi.Name=="FlowerField"then
local nBn=AZi:FindFirstChild("TriggerZone")
if nBn and nBn:IsA("BasePart")then d3s[#d3s+1]=nBn end
end
end
for WHr,iGm in ipairs(workspace:GetChildren())do
if iGm:IsA("BasePart")and(iGm.Name=="BassieChunkSlowZone"or iGm.Name=="BassieChunk")then d3s[#d3s+1]=iGm end
end
for MtL in pairs(Iuo.blotHands)do
if MtL.Parent and MtL:IsDescendantOf(workspace)then d3s[#d3s+1]=MtL end
end
return d3s
end



local KYE=rkB()
local JZV=0
local Bjd
local IjE,A0M=0,nil
local g1c
local function C23(eRk,c7R)
local PqX=xly:FindFirstChild("Events")
PqX=PqX and PqX:FindFirstChild(eRk)
if PqX and PqX:IsA("RemoteEvent")then SuQ(PqX.OnClientEvent:Connect(function(...)pcall(c7R,...)end))end
end
C23("AnimateTower",function(fns,qUY)
if typeof(fns)=="Instance"and type(qUY)=="string"and(qUY=="Windup"or qUY=="Grab")then
KYE[fns]={at=os.clock(),action=qUY}
end
end)
C23("RenderObject",function(VVN,sg7)
local TcL=typeof(VVN)=="Instance"and VVN.Name or tostring(VVN)
if not TcL:find("Grab")then return end
local k9A,aHF
if type(sg7)=="table"then
for Jr8,JXK in pairs(sg7)do
if typeof(JXK)=="Instance"then
if JXK==zLt()then aHF=JXK elseif JXK:IsDescendantOf(workspace)and JXK:FindFirstChild("HumanoidRootPart")and not aHF then k9A=k9A or JXK end
end
end
end
if aHF and aHF==zLt()then JZV,Bjd=os.clock(),k9A end
end)
C23("BassieVFX",function(Axw)
if type(Axw)=="table"and Axw.action=="attack_start"then
IjE=os.clock()
for tFG,FBC in ipairs(OCa().list)do if FBC.p.kind=="line"then A0M=FBC.m end end
end
end)
C23("TwistedSquirmGrab",function(SNm)
if SNm=="GrabStart"then g1c=zLt()elseif SNm=="GrabEnd"then g1c=nil end
end)




do
local FAA={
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
local lzV={label="Odd-floor runner",runner=true,wide=true,fresh=-40}
local BLT={label="Even-floor extractor",fresh=65,shortDetour=true}
local rsa={}
function Iuo.toonStyle()
local AvY=zLt()
local sNI=tostring(AvY and AvY:GetAttribute("ToonName")or""):gsub("[%s&]",""):gsub("And","")
if sNI=="Blott"then sNI="Blot"end
if sNI:lower()=="razzleanddazzle"then sNI="RazzleDazzle"end
local Y5F=FAA[sNI]or rsa
if Y5F.alternates then Y5F=(tonumber(nZX("Floor"))or 1)%2==1 and lzV or BLT end
return Y5F,sNI
end
Iuo.lootTypes={
heals={HealthKit=true,Bandage=true},tapes={Tape=true},research={ResearchCapsule=true},
machine={JumperCable=true,Valve=true,Instructions=true,BonBon=true,ExtractionSpeedCandy=true},
stamina={Pop=true,PopBottle=true,ProteinBar=true,StaminaCandy=true},
escape={SmokeBomb=true,EjectButton=true,SpeedCandy=true},
supplies={HealthKit=true,Bandage=true,JumperCable=true,Valve=true},
}
end



local kbR={mode="none",untilT=0,on=false,reason=""}


function kbR.unlimited(D9I)
return D9I~=nil and D9I:GetAttribute("InfiniteStamina")==true
end
local function kjT(bof,TIc)

local DW2={none=0,treadmill=1,panic=2,flee=3,emergency=4}
if bof=="panic"then kbR.panicUntil=os.clock()+(TIc or 0.35)end
if kbR.mode~="none"and os.clock()<kbR.untilT and(DW2[kbR.mode]or 0)>(DW2[bof]or 0)then return end
kbR.mode,kbR.untilT=bof,os.clock()+(TIc or 0.35)
end
local t12=15


do
local NO0={walk=1,run=1,native={},active={}}
kbR.trinkets=NO0
local Cll,OiP,E5W={},{},{}
local poQ,QA9,e0t,FEv
local y5x,mCs=0,0
local rbg={None=true,[""]=true,ChristmasPresent=true,Tape=true,Tapes=true,
ResearchCapsule=true,Capsule=true}
local function moI()
for ZuS,iQG in pairs(OiP)do iQG:Disconnect()end
table.clear(OiP)
table.clear(Cll)
table.clear(E5W)
end
function NO0.reset()
moI()
poQ,QA9,e0t,FEv=nil,nil,nil,nil
y5x,mCs=0,0
NO0.walk,NO0.run=1,1
table.clear(NO0.active)
table.clear(NO0.native)
end
local function CzO(hM2)
local HmJ=hM2:FindFirstChild("Inventory")
for UBn=1,4 do
local JfI=HmJ and HmJ:FindFirstChild("Slot"..UBn)
if Cll[UBn]~=JfI then
if OiP[UBn]then OiP[UBn]:Disconnect();OiP[UBn]=nil end
Cll[UBn]=JfI
if JfI then
OiP[UBn]=JfI.Changed:Connect(function(XD8)
if Cll[UBn]~=JfI or not aNY or not rfQ.TrBone or zLt()~=hM2 or not nZX("FloorActive")
or NO0.native.Bone or type(XD8)~="string"or rbg[XD8]then return end

E5W[#E5W+1]={expires=os.clock()+4}
end)
end
end
end
end
local function VOq(Q7w)
local tFE=Q7w:FindFirstChild("Trinkets")
table.clear(NO0.native)
for itu=1,2 do
local ugo=tFE and tFE:FindFirstChild("Trinket"..itu)
local f0q=ugo and ugo.Value or Q7w:GetAttribute("EquippedTrinket"..itu)
if type(f0q)=="string"and f0q~=""and f0q~="None"then
f0q=f0q:gsub("%s+","")
NO0.native[f0q=="SpeedyShoes"and"SpeedShoes"or f0q]=true
end
end
end
function NO0.enabled()
return rfQ.TrPinkBow or rfQ.TrSpeedShoes or rfQ.TrDogPlush or rfQ.TrClownHorn or rfQ.TrRibbonSpool
or rfQ.TrVanityMirror or rfQ.TrPullToy or rfQ.TrAlarm or rfQ.TrBone
end
function NO0.update(ahH,gFr)
if not ahH or not NO0.enabled()then
if poQ then NO0.reset()end
return false
end
if poQ~=ahH then NO0.reset();poQ=ahH end
VOq(ahH)
local EDG=tonumber(nZX("Floor"))or 0
local itA,agW=nZX("FloorActive")==true,nZX("Panic")==true
if not itA or FEv~=EDG then
y5x,mCs=0,0
table.clear(E5W)
end

if itA and QA9==false and rfQ.TrPullToy and not NO0.native.PullToy then y5x=gFr+10 end
if itA and agW and e0t==false and rfQ.TrAlarm and not NO0.native.Alarm then mCs=gFr+10 end
QA9,e0t,FEv=itA,agW,EDG
if not rfQ.TrPullToy or NO0.native.PullToy then y5x=0 end
if not rfQ.TrAlarm or NO0.native.Alarm then mCs=0 end
local ndE=itA and rfQ.TrBone and not NO0.native.Bone
if ndE then CzO(ahH)elseif next(Cll)or#E5W>0 then moI()end
local pdM,Ch3=NO0.active,NO0.native
table.clear(pdM)
NO0.walk,NO0.run=1,1
if not itA then return false end
pdM.PinkBow=rfQ.TrPinkBow and not Ch3.PinkBow
pdM.SpeedShoes=rfQ.TrSpeedShoes and not Ch3.SpeedShoes
pdM.DogPlush=rfQ.TrDogPlush and not Ch3.DogPlush
pdM.ClownHorn=rfQ.TrClownHorn and not Ch3.ClownHorn and EDG>0 and EDG%2==1
pdM.RibbonSpool=rfQ.TrRibbonSpool and not Ch3.RibbonSpool and EDG>0 and EDG%2==0
pdM.VanityMirror=rfQ.TrVanityMirror and not Ch3.VanityMirror and agW
pdM.PullToy=gFr<y5x
pdM.Alarm=gFr<mCs
local YQc=(pdM.SpeedShoes and 1.05 or 1)*((pdM.ClownHorn or pdM.RibbonSpool)and 1.1 or 1)
if pdM.PullToy then YQc*=1.25 end
if pdM.Alarm then YQc*=1.25 end
local SOs=YQc*(pdM.DogPlush and 1.1 or 1)
local Wwx=YQc*(pdM.PinkBow and 1.075 or 1)*(pdM.VanityMirror and 1.3 or 1)
if#E5W>0 then
local KnU=(eOu("RunSpeed")or 0)*(eOu("RunSpeedModifier")or 1)*Wwx
local TiK=1
for Pjo=#E5W,1,-1 do
if gFr>=E5W[Pjo].expires then table.remove(E5W,Pjo)end
end
for qWV,IpN in ipairs(E5W)do
if not IpN.factor then
local aOW=KnU*TiK
IpN.factor=aOW>0 and math.clamp(40/aOW,1,1.25)or 1
end
TiK*=IpN.factor
end
if KnU>0 then TiK=math.min(TiK,math.max(1,40/KnU))end
pdM.Bone=TiK>1
SOs*=TiK
Wwx*=TiK
end
NO0.walk,NO0.run=SOs,Wwx
return SOs>1 or Wwx>1
end
end
function kbR.runSpeed()
return math.min(75,(eOu("RunSpeed")or 24)*(eOu("RunSpeedModifier")or 1)*kbR.trinkets.run)
end
NCJ.clearTrinkets=kbR.trinkets.reset
local pnB=0
local function Lfx()
if NCJ.travelTween then return false,"travel"end
local Bfw,Ykh=eOu("CurrentStamina")or 0,eOu("Stamina")or 100
local Rwq,q2w,WxA=zLt(),Rlc(),P0H()
if not(Rwq and q2w and WxA and WxA.Health>0)then return false,"dead"end
if Rwq:GetAttribute("StaminaFatigued")or Rwq:GetAttribute("TreadmillDazed")then return false,"fatigued"end
if not UZE and not kbR.boosted and not eOu("Sprinting")and WxA.WalkSpeed>0 and not Rwq:GetAttribute("IceSkatingMode")then
t12=WxA.WalkSpeed
end
local Ca5=os.clock()<kbR.untilT and kbR.mode or"none"
if NCJ.input:GetFocusedTextBox()or(not rfQ.Autoplay and not(rfQ.AutoTreadmill and Ca5=="treadmill"))then
return false,"manual"
end

local YcJ=S6h(q2w.AssemblyLinearVelocity).Magnitude>3 or WwG
if YcJ then pnB=os.clock()end
if Ca5~="treadmill"and os.clock()-pnB>0.4 then return false,"still"end
if kbR.unlimited(Rwq)then
local kWP=Rwq:FindFirstChild("Decoding")
if Ca5=="treadmill"or(YcJ and not(kWP and kWP.Value)and not eOu("InElevator"))then
return true,"infinite stamina"
end
return false,"idle"
end
if Ca5=="emergency"then return Bfw>1,"dodge"end
if os.clock()<(kbR.panicUntil or 0)then
local ryj=OCa()
local Keh=ryj.chaseD<32 or(ryj.seen and ryj.nearest<24)
local qrn=math.min(rfQ.StaminaReserve,Ykh*0.9)
if Keh then return Bfw>3,"elevator escape"end
if kbR.deadline then return Bfw>6,"doors closing"end

if Bfw<=qrn then kbR.saving=true
elseif Bfw>=math.min(Ykh,qrn+15)then kbR.saving=false end
if kbR.saving then return false,"saving stamina"end
return Bfw>6,"to elevator"
end
if Ca5=="flee"then
local Qgx=OCa()
local qLk=Qgx.chaser or HUi(Qgx)
local Dqn=t12
if not qLk then

for cPR,ckp in ipairs(Qgx.list)do
if ckp.sees and ckp.d<32 and ckp.p.run>Dqn+0.5 then return Bfw>1,"spotted"end
end
return false,"not chased"
end


local ICR=math.max(qLk.speed-Dqn,qLk.rate or 0)
local VPv=qLk.d-qLk.p.kill-1.5
if VPv<4 then return Bfw>1,"on top of us"end



local xPi=math.min(rfQ.StaminaReserve,Ykh*0.8)
if qLk.p.run>Dqn+0.5 then
if qLk.sees then kbR.seenAt=os.clock()end
local jph=os.clock()-(kbR.seenAt or 0)<1.5

if jph and VPv<(kbR.on and 55 or 40)and(Bfw>xPi or(VPv<10 and Bfw>2))then return true,"breaking away"end
end


local b2v=Bfw>xPi or(VPv<10 and Bfw>2)
if qLk.sees and VPv<24 and ICR>-1 then return b2v,"seen close"end
if qLk.sees and VPv<40 and(qLk.rate or 0)>2 then return b2v,"gaining"end
if ICR<=0.25 then return false,"outwalking"end
local lKR=VPv/ICR

local IfY=kbR.on and 8 or 5
if qLk.p.lethal then IfY+=3 end
if lKR>IfY then return false,("safe %.1fs"):format(lKR)end
if Bfw<4 and lKR>1.2 then return false,"saving last stamina"end
return true,("closing %.1fs"):format(lKR)
end
if Ca5=="panic"then return false,"walking"end
if Ca5=="treadmill"then
local qVD=OCa().nearest
local Z44=math.min(Ykh*0.9,math.max(0,rfQ.StaminaReserve*(qVD<80 and 1 or 0.4)))
if kbR.resting then
if Bfw>=math.min(Ykh,Z44+35)then kbR.resting=false end
elseif Bfw<=Z44 then
kbR.resting=true
end
return not kbR.resting,kbR.resting and"resting"or"treadmill"
end
return false,"walking"
end

do
local YiR,Rjx=false,false
local XfH,uwM,v6e,xhI
local function UN6()
return math.min(75,(eOu("WalkSpeed")or 0)*(eOu("SpeedModifier")or 1)),
math.min(75,(eOu("RunSpeed")or 0)*(eOu("RunSpeedModifier")or 1))
end
local function a4T(Fdu,mdb)
if Fdu:GetAttribute("StaminaFatigued")then return false end
local xmj=Fdu:GetAttribute("PredictedSprinting")
if type(xmj)~="boolean"then xmj=eOu("Sprinting")end
if type(xmj)=="boolean"then return xmj end
return mdb
end


local kLi,Cap,JbD
local function BpV()
if JbD then JbD:Disconnect()end
if Cap then Cap:Destroy()end
kLi,Cap,JbD=nil,nil,nil
end
local function dfG()
local ePf=ZOv:FindFirstChild("PlayerGui")
local RaP=ePf and ePf:FindFirstChild("ScreenGui")
local EpQ=RaP and RaP:FindFirstChild("SprintIcon")
if EpQ==kLi and(not EpQ or Cap.Parent==RaP)then return end
BpV()
if not EpQ or not EpQ:IsA("GuiObject")then return end
local U6B=EpQ:Clone()
if not U6B then return end
kLi,Cap=EpQ,U6B
U6B.Name,U6B.Active,U6B.Selectable="VeeSprintIcon",false,false
U6B.Visible=not EpQ.Visible
U6B.Parent=RaP
JbD=EpQ:GetPropertyChangedSignal("Visible"):Connect(function()
if Cap==U6B then U6B.Visible=not EpQ.Visible end
end)
end
local function gA2()
if Cap then BpV()end
if XfH and XfH.Parent and XfH.WalkSpeed==v6e then


local HTJ=XfH.Parent
if HTJ==zLt()and not HTJ:GetAttribute("IceSkatingMode")then
local krI,moo=UN6()
local iRe=a4T(HTJ,xhI)and moo or krI
if iRe>0 then uwM=iRe end
if krI>0 then t12=krI end
end
XfH.WalkSpeed=uwM
end
XfH,uwM,v6e,xhI=nil,nil,nil,nil
kbR.boosted=false
end
function NCJ.resetBoost()
YiR=false
gA2()
end
SuQ(NCJ.input.WindowFocusReleased:Connect(function()
Rjx=true
NCJ.resetBoost()
end))
SuQ(NCJ.input.WindowFocused:Connect(function()Rjx=false end))

function kbR.touch(li8)
if not aNY or not rfQ.SprintBoost or not NCJ.input.TouchEnabled
or not li8 or li8.UserInputType~=Enum.UserInputType.Touch then return end
YiR=not YiR
if kbR.refreshTouch then kbR.refreshTouch()end
end
local function ofu()

if not UZE and NCJ.input:IsKeyDown(Enum.KeyCode.LeftShift)then return true end
if rfQ.Autoplay and not(kbR.mode=="treadmill"and os.clock()<kbR.untilT)then
if os.clock()<kbR.untilT then return true end
local oPg,kOO=zLt(),Rlc()
local mJ0=oPg and oPg:FindFirstChild("Decoding")
if kOO and not eOu("InElevator")and not(mJ0 and mJ0.Value)
and(WwG or S6h(kOO.AssemblyLinearVelocity).Magnitude>3)then
return true
end
end
if not NCJ.input.TouchEnabled then YiR=false;return false end
if YiR then return true end
local NcF=ZOv:FindFirstChild("PlayerGui")
local E9E=NcF and NcF:FindFirstChild("HUD")
local XOO=E9E and E9E:FindFirstChild("MobileControls")
local N9s=XOO and XOO:FindFirstChild("Sprint")
return N9s and N9s.Visible and N9s:GetAttribute("Active")==true
end
function kbR.updateBoost()
local GrV=kbR.trinkets
local nW9=zLt()
local q28=GrV.update(nW9,os.clock())
local F2C=not Rjx and not NCJ.input:GetFocusedTextBox()
if not rfQ.SprintBoost or not F2C then YiR=false end
local hSA=rfQ.SprintBoost and F2C and ofu()
if not(q28 or hSA)or NCJ.travelTween or not nZX("FloorActive")then gA2();return false end
local LQU,CtW=P0H(),Rlc()
if XfH~=LQU then gA2()end
if not LQU or not CtW or not nW9 or LQU.Health<=0 or LQU.Sit or LQU.PlatformStand or CtW.Anchored
or LQU.WalkSpeed<=0 or nW9:GetAttribute("IceSkatingMode")or nW9:GetAttribute("TreadmillDazed")
or nW9:FindFirstChild("BoxAbilityActive")or eOu("InElevator")
or(kbR.mode=="treadmill"and os.clock()<kbR.untilT)then
gA2();return false
end
local mtk=nW9:FindFirstChild("Decoding")
if mtk and mtk.Value then gA2();return false end
local WC1,RWF=UN6()
if WC1<=0 or RWF<=0 then gA2();return false end
local TU0=LQU.WalkSpeed
local heB
if XfH and TU0==v6e then
heB=a4T(nW9,xhI)
else

gA2()
if math.abs(TU0-WC1)<=0.05 then heB=false
elseif math.abs(TU0-RWF)<=0.05 then heB=true
else return false end
end
local bFl=heB and RWF or WC1
local I19=math.min(75,WC1*GrV.walk)
local en1=math.min(75,RWF*GrV.run)
local aPO=hSA and not heB and en1>I19 or false
local EC3=(aPO or heB)and en1 or I19
t12=I19
if EC3==bFl and not aPO then
gA2()
return false
end
XfH,uwM,xhI=LQU,bFl,heB
if math.abs(TU0-EC3)>0.0001 then LQU.WalkSpeed=EC3 end
v6e=LQU.WalkSpeed
kbR.boosted=aPO
if aPO then dfG()elseif Cap then BpV()end
return aPO
end
function kbR.touchActive()return YiR end
end


do
local yF4,x1v,sZs
local PYR="inf / inf"
local dt5,glA,uz4
local vk4={}
local function VzA(Kdy)
local iBg=vk4[Kdy]
if not iBg then return end
vk4[Kdy]=nil
if iBg.copy.Parent then iBg.copy:Destroy()end
if iBg.fill.Parent then iBg.fill.Visible=iBg.visible end
end
local function Egi(sGA)
if not dt5 or sGA.Parent~=dt5 or not sGA.Name:match("^Bar%d+$")then return end
local REW=sGA:FindFirstChild("Fill")
local uIh=vk4[sGA]
if uIh and uIh.fill==REW and uIh.copy.Parent==sGA then return end
if uIh then VzA(sGA)end
if not REW or not REW:IsA("GuiObject")then return end

local sEI=dt5:FindFirstChild("Template")
local ycE=sEI and sEI:FindFirstChild("Fill")or REW
local YzI=ycE:Clone()
if not YzI then return end
local WqX=YzI:FindFirstChild("Display")
for NRa,jxO in ipairs(WqX and WqX:GetDescendants()or{})do
local Dr1=jxO:IsA("ImageLabel")and jxO:FindFirstChildOfClass("UIGradient")
if Dr1 then
Dr1.Offset=Vector2.new(0.5,0)
jxO.Visible=true
YzI.Name,YzI.Visible="VeeFullStamina",true
vk4[sGA]={copy=YzI,fill=REW,visible=REW.Visible}
YzI.Parent=sGA
REW.Visible=false
return
end
end
YzI:Destroy()
end
function NCJ.restoreStamina()
if glA then glA:Disconnect();glA=nil end
if uz4 then uz4:Disconnect();uz4=nil end
dt5=nil
for sOC in pairs(vk4)do VzA(sOC)end
if x1v then x1v:Disconnect();x1v=nil end
if yF4 and yF4.Parent and yF4.Text==PYR then yF4.Text=sZs end
yF4,sZs=nil,nil
end
function kbR.syncStamina()
if not aNY or not rfQ.SprintBoost then
if yF4 or dt5 then NCJ.restoreStamina()end
return
end
local m0x=ZOv:FindFirstChild("PlayerGui")
local Riq=m0x and m0x:FindFirstChild("HUD")
local WGh=Riq and Riq:FindFirstChild("LeftStatus")
local yxg=WGh and WGh:FindFirstChild("Stamina")
local tba=yxg and yxg:FindFirstChild("Label")
local I0m=yxg and yxg:FindFirstChild("Bars")
if tba and not tba:IsA("TextLabel")then tba=nil end
if tba~=yF4 or I0m~=dt5 then
NCJ.restoreStamina()
dt5=I0m
if dt5 then
glA=dt5.ChildAdded:Connect(Egi)
uz4=dt5.ChildRemoved:Connect(VzA)
end
if tba then
yF4,sZs=tba,tba.Text
x1v=tba:GetPropertyChangedSignal("Text"):Connect(function()
if yF4~=tba or not aNY or not rfQ.SprintBoost or tba.Text==PYR then return end
sZs=tba.Text
tba.Text=PYR
end)
tba.Text=PYR
end
end

if dt5 then
for rtv,dqp in ipairs(dt5:GetChildren())do Egi(dqp)end
end
end
end
do
local W9X=0
local A8F=0
SuQ(fV3.Heartbeat:Connect(function()
if os.clock()-A8F<0.08 then return end
A8F=os.clock()
if A8F>=W9X then
W9X=A8F+0.25
kbR.syncStamina()
end
if kbR.refreshTouch then kbR.refreshTouch()end
if kbR.updateBoost()then
wPf(false)
kbR.on,kbR.reason=true,"Infinite Stamina"
return
end
local DZM,j4d=Lfx()
kbR.on,kbR.reason=DZM,j4d
wPf(DZM)
end))
end



local NFG=CTN_NO_VIRTUALIZE(function(tPq,Tbg,Krn)
local VS9,m0Y=Rlc(),n5z
if not(VS9 and m0Y and m0Y.room==MAP())then return nil end
local JBO=bbZ(tPq)
local tEC=VS9.Position
local mAm=uGi(m0Y)
if not mAm then return nil end
local t5u,vSw=AMA(m0Y,tEC)
local H5C,Mpr
for xYQ=3,Tbg,2.5 do
for q8l=0,15 do
local drk=q8l/16*math.pi*2
local NGC=Vector3.new(tEC.X+math.cos(drk)*xYQ,tEC.Y,tEC.Z+math.sin(drk)*xYQ)
local tro,iDy=AMA(m0Y,NGC)
local nmv=iDy*m0Y.w+tro
if mAm[nmv]and not m0Y.solid[nmv]and sfQ(m0Y,t5u,vSw,tro,iDy)then
local tEH=S6h(NGC-JBO)
local kYG=xYQ-tEH.Magnitude*0.15
if Krn and tEH.Magnitude>0.1 and math.abs(tEH.Unit:Dot(Krn))>0.8 then kYG+=6 end
if(not Mpr or kYG<Mpr)and Buu(JBO,Vector3.new(NGC.X,tEC.Y+1.5,NGC.Z))then
H5C,Mpr=NGC,kYG
end
end
end
if H5C then return H5C end
end
end)
local function jnl(f7K,dAL,aJU)
if not f7K then return false end
tUc=os.clock()+dAL
kpR({{Position=f7K}})
kjT("emergency",dAL)
HzC=aJU
return true
end

local xXM=function()end
local function SBy()
local KnO=zLt()
local u4v=KnO and KnO:FindFirstChild("Decoding")

return u4v~=nil and typeof(u4v.Value)=="Instance"and u4v.Value:IsDescendantOf(workspace)
end

local function V5s()
local HkC=zLt()
local PLm=HkC and HkC:FindFirstChild("Inventory")
local LwX={}
for r1H=1,4 do
local aRz=PLm and PLm:FindFirstChild("Slot"..r1H)
LwX[r1H]=aRz and aRz.Value~="None"and aRz.Value~=""and aRz.Value or nil
end
return LwX
end
local function b3t()
for ry6,xSA in pairs(V5s())do if xSA then return true end end
return false
end

local UW3=rkB()
local function CSB(JrJ,CQS)
if not rfQ.MonsterAlerts then return end
if os.clock()-(UW3[JrJ]or 0)<6 then return end
UW3[JrJ]=os.clock()
DYk(HLp(JrJ).name,CQS,"Threat")
end


do
local NjI,lZd=0,0
local function Ukw()
local pqE=Rlc()
if not(pqE and be1())then return end
local So3=rfQ.Autoplay

local q9w=zLt()
if So3 and q9w and(g1c==q9w or q9w:GetAttribute("GrabbedBySquirm"))then
kbR.squirmSide=not kbR.squirmSide
SFH(kbR.squirmSide and Enum.KeyCode.A or Enum.KeyCode.D,0.03)
D7d="Escaping Squirm"
return
end
local haT=os.clock()
if So3 and OCa().chaser then kjT("flee",0.25)end
for rex,AsV in ipairs(OCa().list)do
local Z3F,os4=AsV.m,AsV.p

if os4.kind=="ranged"and AsV.d<os4.vision*1.25 then
local F0D=KYE[Z3F]
local MmH=F0D and haT-F0D.at<1.4
local XcA=Z3F:FindFirstChild("Grabbing")
local vf7=(XcA and XcA.Value)or(Bjd==Z3F and haT-JZV<0.6)
if(MmH or vf7)and DQQ(Z3F,pqE.Position,1.15)then
if Z3F.Name~="GigiMonster"or b3t()then
CSB(Z3F,vf7 and"Grab incoming - hiding!"or"Winding up - breaking LOS")
if So3 and haT-lZd>0.4 then
lZd=haT
if SBy()then xXM()end
jnl(NFG(Z3F,vf7 and 9 or 16),vf7 and 0.7 or 1.4,"Breaking "..os4.name.."'s line of sight")
end
end
end
elseif os4.kind=="trap"and KYE[Z3F]and haT-KYE[Z3F].at<0.7
and not AsV.busy and(AsV.target==nil or AsV.target==ZOv or AsV.target==q9w)
and(AsV.chasing or(AsV.sees and AsV.d<math.min(os4.vision,45)))then
CSB(Z3F,"Tendril under you - move!")
if So3 and not Ye2()then
if SBy()then xXM()end
kjT("emergency",0.85)
local ytk=S6h(pqE.Position-AsV.pos)
ytk=ytk.Magnitude>0.1 and ytk.Unit or Vector3.new(1,0,0)
local wN0=Vector3.new(-ytk.Z,0,ytk.X)
local C2X=(ytk+wN0).Unit
jnl(pqE.Position+C2X*8,0.75,"Stepping off Sprout's tendril")
end
elseif os4.kind=="debuff"and KYE[Z3F]and haT-KYE[Z3F].at<0.5 and AsV.sees then
CSB(Z3F,"Ability aimed at you")
if So3 and not Ye2()then jnl(NFG(Z3F,12),1.0,"Hiding from "..os4.name)end
elseif os4.kind=="howl"and Z3F:GetAttribute("_Howling")and AsV.d<120 then
CSB(Z3F,"Howled - everything is coming")
end
if Z3F:GetAttribute("_LungeWindup")and AsV.chasing then
if So3 then kjT("emergency",1.4)end
CSB(Z3F,"Lunging!")
end
end

if haT-IjE<0.9 and haT-NjI>1 and A0M and A0M.Parent then
NjI=haT
local JMT=VUw(A0M)
if mDi(JMT,pqE.Position)<75 then
CSB(A0M,"Vine attack - cutting sideways")
if So3 then
local ZIW=S6h(pqE.Position-JMT)
ZIW=ZIW.Magnitude>0.1 and ZIW.Unit or Vector3.new(1,0,0)
local eMq
for f7J,LO2 in ipairs({1,-1})do
local qYg=Vector3.new(-ZIW.Z,0,ZIW.X)*LO2
local Mfx=pqE.Position+qYg*9-ZIW*2
local JUI=n5z
if JUI then
local IcP,MZf=AMA(JUI,Mfx)
local JIS,V9s=AMA(JUI,pqE.Position)
if not JUI.solid[MZf*JUI.w+IcP]and sfQ(JUI,JIS,V9s,IcP,MZf)then
if not eMq or lvh(Mfx)>lvh(eMq)then eMq=Mfx end
end
end
end
jnl(eMq or NFG(A0M,12,ZIW),1.1,"Dodging Bassie's vines")
end
end
end
end
NCJ.spawn(function()
while aNY do
local EJJ,ag3=pcall(Ukw)
if not EJJ then NCJ.fault("Reflex",ag3)GNO.DandyHubReflexError=ag3 end
task.wait(0.05)
end
end)
end


local function xGw(dL6)
for enI,GR5 in ipairs(OCa().list)do
if GR5.p.zone and mDi(GR5.pos,dL6)<GR5.p.zone+6 then return GR5 end
end
end

local pIx=0
local function Z2h()
local w7t=Rlc()
if not w7t then return false end
local ZAF=OCa()
local Geg=rfQ.FleeRange+(rfQ.PlayMode=="Survivalist"and 12 or 0)+(Iuo.isIced()and 10 or 0)
if ZAF.chaser or xGw(w7t.Position)then pIx=os.clock()return true end
if ZAF.seen then
for Jzp,E21 in ipairs(ZAF.list)do
if E21.sees and not E21.busy and E21.d<=math.max(Geg,E21.p.instant*fpm()+6)then
pIx=os.clock()
return true
end
end
end

local EUp=ZOv:FindFirstChildOfClass("PlayerGui")
local vbv=EUp and EUp:FindFirstChild("TwistedStareGui")
if ZAF.recalling and not ZAF.seen and not ZAF.chaser then
Iuo.staredAt,pIx,Iuo.leaveFleeUntil=nil,-10,nil
elseif vbv and(not vbv:IsA("ScreenGui")or vbv.Enabled)and vbv~=Iuo.lastStare then
Iuo.staredAt=os.clock()
end
Iuo.lastStare=vbv
if os.clock()-(Iuo.staredAt or-9)<3 then pIx=os.clock()return true end
if ZAF.recallNear and ZAF.recallNear.d<18 then return true end
if Iuo.handNear(w7t.Position,3)then return true end

if os.clock()-pIx<1.2 and ZAF.nearest<Geg*1.1 then return true end
for CmM,rXC in ipairs(ZAF.list)do



if rXC.recalled then continue end
local MUJ=false
if rXC.busy then
if Iuo.isLabs()then
local nCM=rXC.target
local o4Y=typeof(nCM)=="Instance"and nCM:IsA("Model")and nCM:GetPivot().Position
if rXC.d<=math.min(16,Geg)then MUJ=rXC.approach>4 or(o4Y and mDi(o4Y,w7t.Position)<12)end

if rXC.flip and rXC.d<=math.min(26,Geg)and rXC.approach>2 then MUJ=true end
else
MUJ=rXC.d<=12 or(rXC.d<=math.min(24,Geg)and rXC.approach>14)
end
end
if not lsY(rXC.m,rXC.p)and(not rXC.busy or MUJ)then
if rXC.p.lethal and rXC.d<math.max(Geg,35)then return true end
if rXC.p.kind=="dioda"and(rXC.m:GetAttribute("DiodaSubject")==ZOv.Name or rXC.m:GetAttribute("DiodaLockAt")~=nil or rXC.m:GetAttribute("DiodaBoltAt")~=nil or rXC.m:GetAttribute("DiodaSmashAt")~=nil)then
local r46=tonumber(rXC.m:GetAttribute("DiodaStrikeRadius"))or 8
if rXC.d<math.max(Geg,r46+22)then return true end
end

if rXC.d<Geg*1.15 and rXC.approach>4 then return true end


if rXC.d<Geg then
local DJW=S6h(rXC.m:GetPivot().LookVector)
local ojp=S6h(w7t.Position-rXC.pos)
local fX1=ojp.Magnitude<0.1 or DJW.Magnitude<0.1 or DJW.Unit:Dot(ojp.Unit)>=(rXC.p.los or 0.2)
local oQ2=math.min(Geg,rXC.p.instant*fpm()+4)
if fX1 or rXC.d<oQ2 then return true end
end
end
end
return false
end

local function aVL(RmZ,R32,yVX)
if next(Iuo.blotHands)and Iuo.handNear(RmZ,3)then return-math.huge end
if Iuo.inClosedElevator(RmZ)then return-math.huge end
local jXG=Iuo.thinkDepth()
local zwB=Iuo.thinkHorizon()

local g9u=-mDi(RmZ,R32.Position)*0.25
local fVZ=math.huge
for xBE,FjR in ipairs(OCa().list)do
if FjR.busy then
local SwS=jXG>=2 and Iuo.predictPos(FjR,zwB*0.7)or FjR.pos
if mDi(FjR.pos,RmZ)<12 or(jXG>=2 and mDi(SwS,RmZ)<12)then return-math.huge end
elseif not lsY(FjR.m,FjR.p)then
local Grj=mDi(FjR.pos,RmZ)
local DvV=jXG>=2 and mDi(Iuo.predictPos(FjR,zwB),RmZ)or Grj
local dha=math.min(Grj,DvV)
fVZ=math.min(fVZ,dha/math.max(0.5,FjR.p.vision/60))
if FjR.p.zone and dha<FjR.p.zone+8 then return-math.huge end
if DQQ(FjR.m,RmZ,1.05)then g9u-=FjR.p.lethal and 140 or 70 end
end
end
if fVZ<16 then return-math.huge end
g9u+=math.min(fVZ,90)*0.6
local IsY,nE3
if yVX then
if jXG>=3 and not yVX.ordered then
IsY,nE3=Iuo.bestDistractor(R32.Position)
end


local SDo=jXG>=2 and Iuo.predictPos(yVX,zwB*0.6)or yVX.pos
if mDi(RmZ,R32.Position)<10 or mDi(RmZ,yVX.pos)<yVX.d then return-math.huge end

if yVX.p.kind=="ranged"and yVX.d<36 and mDi(RmZ,yVX.pos)<math.max(yVX.d+6,26)then
return-math.huge
end
if jXG>=2 and mDi(RmZ,SDo)<math.min(yVX.d,16)then return-math.huge end
local S2x=S6h(RmZ-R32.Position)
local xX3=S6h(SDo-R32.Position)
if S2x.Magnitude>0.1 and xX3.Magnitude>0.1 then
local qM5=S2x.Unit:Dot(xX3.Unit)

if yVX.d<55 and qM5>-0.1 then return-math.huge end
if qM5>0.35 then g9u-=90 end
end


if nE3 then
local ykd=mDi(RmZ,nE3)
if ykd<=22 and mDi(RmZ,yVX.pos)>mDi(nE3,yVX.pos)+1 then
g9u+=(26-ykd)*5.5
elseif ykd<mDi(R32.Position,nE3)then
g9u+=math.min(35,(mDi(R32.Position,nE3)-ykd)*1.4)
end
end
end

if Iuo.recentFlee then
local VtR=os.clock()
for YUt,tV5 in ipairs(Iuo.recentFlee)do
if VtR-tV5.t<3.5 and mDi(RmZ,tV5.p)<12 then
g9u-=120
end
end
end
local NSn=JJ6(RmZ)
if NSn<35 and not(nE3 and mDi(RmZ,nE3)<=22)then
g9u-=(35-NSn)*5
end
return g9u
end


local function U3F(G50,iX9,bSf,eQ3)
local tI4=S6h(bSf-iX9)
local TrF=S6h(G50[2].Position-iX9)
local M4H=0
if TrF.Magnitude>0.5 and tI4.Magnitude>0.1 then M4H=math.max(0,TrF.Unit:Dot(tI4.Unit))end
local jCj,nc2=0,iX9
local W4F=Iuo.isIced()and 18 or 12
for PSF=2,#G50 do
local TKG=G50[PSF].Position
local UTx=S6h(TKG-nc2)
local Zlz=UTx.Magnitude
local oaj=math.max(1,math.ceil(Zlz/3))
for xlY=1,oaj do
local kM0=nc2+UTx*(xlY/oaj)
local ZPQ=mDi(kM0,bSf)
M4H=math.max(M4H,(eQ3-ZPQ)/math.max(eQ3,8))
if ZPQ<W4F then return 1 end
end
jCj+=Zlz
nc2=Vector3.new(TKG.X,iX9.Y,TKG.Z)
if jCj>45 then break end
end
return M4H
end



function Iuo.pocketCell(Ceo,DNL)
local zIf=math.round((DNL.X-Ceo.minX)/Sgj)
local Eo8=math.round((DNL.Z-Ceo.minZ)/Sgj)
if zIf<0 or Eo8<0 or zIf>=Ceo.w or Eo8>=Ceo.h then return end
local DQC=Eo8*Ceo.w+zIf
local eZl=Ceo.gy[DQC]
if not eZl or math.abs(DNL.Y-eZl)>6 then return end
return DQC
end
function Iuo.checkPocket(Zhq,GmV)
local c3r=n5z
if not c3r or c3r.room~=MAP()then return end
local fbq=Iuo.pocketCell(c3r,Zhq.Position)
if not fbq or c3r.solid[fbq]then return end
local XbT,UPR=fbq%c3r.w,fbq//c3r.w
local wa9=S6h(GmV.pos-Zhq.Position)
if wa9.Magnitude<1 then return end
wa9=wa9.Unit
local ZIL,E9b={fbq},{[fbq]=true}
local d0B=1
while d0B<=#ZIL do
local FOc=ZIL[d0B]
d0B+=1
local PGe,Tx0=FOc%c3r.w,FOc//c3r.w
for XeU,Ner in ipairs(HtJ)do
local SZT,T5d=PGe+Ner[1],Tx0+Ner[2]
if SZT<0 or SZT>=c3r.w or T5d<0 or T5d>=c3r.h then continue end
local vux=T5d*c3r.w+SZT
local KDV,UB9=(SZT-XbT)*Sgj,(T5d-UPR)*Sgj
if E9b[vux]or KDV*wa9.X+UB9*wa9.Z>4 then continue end
if c3r.solid[vux]or c3r.solid[Tx0*c3r.w+SZT]or c3r.solid[T5d*c3r.w+PGe]or not NX6(c3r,FOc,vux)then continue end
if KDV*KDV+UB9*UB9>=144 then return end
E9b[vux]=true
ZIL[#ZIL+1]=vux
end
end
c3r.chasePockets=c3r.chasePockets or{}
local NuW=Iuo.pocketMemory
if not NuW or NuW.room~=c3r.room then
NuW={room=c3r.room,cells={}}
Iuo.pocketMemory=NuW
end
for NvF,tjG in ipairs(ZIL)do
if not c3r.chasePockets[tjG]then
c3r.chasePockets[tjG]=true
table.insert(NuW.cells,IJa(c3r,tjG,0))
end
end
end

function Iuo.inPocket(VUL,oKN)
if not VUL or not VUL.chasePockets then return false end
local hSt=Iuo.pocketCell(VUL,oKN)
return hSt~=nil and VUL.chasePockets[hSt]==true
end


local function zW4(LiW)
local ou7,whK=n5z,Rlc()
if not(ou7 and whK)then return nil end
local jRM,Lp9=VaH(ou7,AMA(ou7,whK.Position))
if not jRM then return nil end
local OpF=Lp9*ou7.w+jRM
local GxP,fQD
for r3m=0,15 do
local iQ7=r3m*math.pi/8
local evN,BJP=math.cos(iQ7),math.sin(iQ7)
local vjW,wIi=nil,OpF
for xSj=1,14 do
local Ur4,vFJ=math.round(jRM+evN*xSj),math.round(Lp9+BJP*xSj)
if Ur4<0 or vFJ<0 or Ur4>=ou7.w or vFJ>=ou7.h then break end
local Xnn=vFJ*ou7.w+Ur4
if ou7.solid[Xnn]or(ou7.reach and not ou7.reach[Xnn])or(Xnn~=wIi and not NX6(ou7,wIi,Xnn))then break end
vjW,wIi=Xnn,Xnn
end
if vjW then
local BKv=IJa(ou7,vjW)
local XpO=mDi(BKv,whK.Position)
if XpO>=8 and sfQ(ou7,jRM,Lp9,vjW%ou7.w,vjW//ou7.w)and not Iuo.inClosedElevator(BKv)then
local QPd=mDi(BKv,LiW)+XpO*0.2-(Iuo.inPocket(ou7,BKv)and 8 or 0)
if not fQD or QPd>fQD then GxP,fQD=BKv,QPd end
end
end
end
return GxP and{{Position=IJa(ou7,OpF)},{Position=GxP}}
end












Iuo.quickAway=function(sY6)
local B1W=Rlc()
if not B1W then return false end
local En9=n5z


if En9 and En9.room==MAP()and not(next(Iuo.blotHands)and Iuo.handNear(B1W.Position,3))then
local bCS=zW4(sY6)
if bCS then kpR(bCS)return true end
end
local mIz=zLt()
local tb7=RaycastParams.new()
tb7.FilterType=Enum.RaycastFilterType.Exclude
local HXN={mIz}
if JwO()then HXN[#HXN+1]=JwO()end
tb7.FilterDescendantsInstances=HXN
tb7.RespectCanCollide=true
local vz6=S6h(B1W.Position-sY6)
vz6=vz6.Magnitude>0.1 and vz6.Unit or Vector3.new(1,0,0)
local pn9,ymA
for azN=0,15 do
local o6A=azN*math.pi/8
local m2T=Vector3.new(math.cos(o6A),0,math.sin(o6A))
local Npo=workspace:Raycast(B1W.Position,m2T*16,tb7)or workspace:Raycast(B1W.Position-Vector3.new(0,1.5,0),m2T*16,tb7)
local EoP=Npo and math.max(0,(Npo.Position-B1W.Position).Magnitude-2.5)or 16
if EoP>=6 and not Iuo.handBlocked(B1W.Position,B1W.Position+m2T*EoP)then
local NBs=m2T:Dot(vz6)*10+EoP*0.4
if not ymA or NBs>ymA then pn9,ymA=B1W.Position+m2T*EoP,NBs end
end
end
if pn9 then kpR({{Position=pn9}})return true end
return false
end
local Ma5=CTN_NO_VIRTUALIZE(function(eT0)
local cL6,Amz=n5z,Rlc()
if not(cL6 and Amz and cL6.room==MAP()and eT0 and eT0.m.Parent)then return nil end
local QF7,iCc=VaH(cL6,AMA(cL6,Amz.Position))
if not QF7 then return nil end
local ZYm,FwT,Nng,XVd,gHN,fwt=cL6.w,cL6.h,cL6.solid,cL6.soft,cL6.hazard,cL6.gy
local Dgc=(rfQ.SprintBoost or kbR.unlimited(zLt()))and math.huge or(eOu("CurrentStamina")or 0)
local srk=kbR.runSpeed()
local EKK=math.max(Dgc>12 and srk or t12,8)
local xil=math.max(eT0.speed,eT0.rate or 0,8)
local DPP,oOI,rd3=eT0.pos,bbZ(eT0.m),eT0.p.kill+2.5
local ORR={}


local Sm8={}
for WR7,I8x in ipairs(OCa().list)do
if I8x.m~=eT0.m and not lsY(I8x.m,I8x.p)and I8x.d<150 then
ORR[#ORR+1]=I8x
local bqM=Iuo.isLabs()
local iJ3=bqM and I8x.busy and(I8x.d<25 or(I8x.flip and I8x.d<45))
if iJ3 or(not I8x.busy and I8x.d<90 and(I8x.chasing or I8x.m:GetAttribute("_PackRole")or I8x.m:GetAttribute("CutOffFlank")or(I8x.rate or 0)>4))then
Sm8[#Sm8+1]={pos=I8x.pos,s=math.max(I8x.speed,I8x.p.run,8),k=I8x.p.kill+2.5}
end
end
end
local gjH=iCc*ZYm+QF7
local gre=Iuo.isLabs()
local ans,MbN,GV7={[gjH]=0},{},{}
local TbT,pp8,jqp={0},{gjH},1
local dhR={}
local nvY=Iuo.toonStyle()
local d6b=P0H()
local XNS=nvY.runner and d6b and d6b.Health>=2 and Dgc>35 and EKK>xil and#nNw()>0
local ZvN=Iuo.thinkDepth()
local f4s=({18,26,32,38})[ZvN]or 32
local PYi,r9z=Iuo.searchSlice(cL6.room,cL6),0
while jqp>0 do
if r9z%48==0 and not PYi()then return nil end
r9z+=1
local bpP=pp8[1]
local dbV,FEl=TbT[jqp],pp8[jqp]
TbT[jqp],pp8[jqp]=nil,nil
jqp-=1
if jqp>0 then
local v3M=1
while true do
local WIt=v3M*2
if WIt>jqp then break end
if WIt<jqp and TbT[WIt+1]<TbT[WIt]then WIt+=1 end
if TbT[WIt]>=dbV then break end
TbT[v3M],pp8[v3M]=TbT[WIt],pp8[WIt]
v3M=WIt
end
TbT[v3M],pp8[v3M]=dbV,FEl
end
if not GV7[bpP]then
GV7[bpP]=true
local jnA=ans[bpP]
local T3C,nlo=bpP%ZYm,bpP//ZYm
local J4s=Vector3.new(cL6.minX+T3C*Sgj,fwt[bpP]or Amz.Position.Y-3,cL6.minZ+nlo*Sgj)
local LvX=jnA*Sgj/EKK
local avb=(mDi(J4s,DPP)-rd3)/xil-LvX
for J2F,bk3 in ipairs(Sm8)do
avb=math.min(avb,(mDi(J4s,bk3.pos)-bk3.k)/bk3.s-LvX)
end
local Tv6=bpP==gjH or avb>0.35

if Tv6 and bpP~=gjH and Iuo.inClosedElevator(J4s)then Tv6=false end
if Tv6 and bpP~=gjH then
for Xfz,Mzv in ipairs(ORR)do
if mDi(Mzv.pos,J4s)<(Mzv.busy and(gre and 13 or 8)or 16)then Tv6=false break end
end
end
if Tv6 then
if jnA>=3 and not Iuo.handNear(J4s,1)then


local vrn=0
local M5R=Iuo.want
local nNg=S6h(J4s-Amz.Position)
if M5R and nNg.Magnitude>0.5 then vrn=(1-M5R:Dot(nNg.Unit))*0.25 end

dhR[#dhR+1]={id=bpP,p=J4s,s=(XNS and math.max(0,30-JJ6(J4s))*0.06 or 0)+LvX-math.min(avb,3)*0.25+vrn+(cL6.chasePockets and cL6.chasePockets[bpP]and 4 or 0)}
end
if jnA<f4s then
local zVi=fwt[bpP]
for Ab0=1,8 do
local SA1=HtJ[Ab0]
local C5x,ePV=T3C+SA1[1],nlo+SA1[2]
if C5x>=0 and ePV>=0 and C5x<ZYm and ePV<FwT then
local TgB=ePV*ZYm+C5x
local SsF=fwt[TgB]
if not GV7[TgB]and not Nng[TgB]and not Nng[nlo*ZYm+C5x]and not Nng[ePV*ZYm+T3C]
and zVi and SsF and math.abs(zVi-SsF)<=t7c then
if next(Iuo.blotHands)and Iuo.handBlocked(IJa(cL6,bpP),IJa(cL6,TgB),1.5)then continue end
local yW3=jnA+SA1[3]+(XVd[TgB]and 1.5 or 0)+(gHN[TgB]and 15 or 0)
if yW3<(ans[TgB]or math.huge)then
ans[TgB],MbN[TgB]=yW3,bpP
jqp+=1
local pGs=jqp
while pGs>1 do
local gbr=pGs//2
if TbT[gbr]<=yW3 then break end
TbT[pGs],pp8[pGs]=TbT[gbr],pp8[gbr]
pGs=gbr
end
TbT[pGs],pp8[pGs]=yW3,TgB
end
end
end
end
end
end
end
end
if not PYi()then return nil end
table.sort(dhR,function(ido,YH5)return ido.s<YH5.s end)


local function uPk(pwj)
local JDc,K4F=(oOI.X-cL6.minX)/Sgj,(oOI.Z-cL6.minZ)/Sgj
local RCV,TFX=(pwj.X-cL6.minX)/Sgj,(pwj.Z-cL6.minZ)/Sgj
local sjp=math.ceil(math.max(math.abs(RCV-JDc),math.abs(TFX-K4F))*1.5)
for IYn=1,sjp-1 do
local G3c=IYn/sjp
local vXZ,hCK=math.round(JDc+(RCV-JDc)*G3c),math.round(K4F+(TFX-K4F)*G3c)
if vXZ>=0 and hCK>=0 and vXZ<ZYm and hCK<FwT and Nng[hCK*ZYm+vXZ]and fwt[hCK*ZYm+vXZ]~=nil then return true end
end
return false
end
local function oTs(n8P)
local zJA,jzT={},n8P
while jzT do zJA[#zJA+1]=jzT jzT=MbN[jzT]end
local s8U=#zJA
for jHC=1,s8U//2 do zJA[jHC],zJA[s8U+1-jHC]=zJA[s8U+1-jHC],zJA[jHC]end
local v6I,RQh={{Position=IJa(cL6,gjH)}},1
while RQh<s8U do
local N7l=math.min(s8U,RQh+50)
local KlO,R2d=zJA[RQh]%ZYm,zJA[RQh]//ZYm
while N7l>RQh+1 and not sfQ(cL6,KlO,R2d,zJA[N7l]%ZYm,zJA[N7l]//ZYm)do N7l-=1 end
v6I[#v6I+1]={Position=IJa(cL6,zJA[N7l])}
RQh=N7l
end
return IJa(cL6,n8P),v6I
end






local Tlw,HvM,pZu=nil,0,false
local Le2=Amz.Position+Vector3.new(0,1.5,0)
local ijF=oOI:Lerp(Le2,0.5)
local function eKL(rZW)
if not Buu(oOI,rZW)then return false end

local pkf=S6h(rZW-oOI)
pkf=pkf.Magnitude>0.5 and pkf.Unit*math.min(8,pkf.Magnitude*0.5)or Vector3.zero
if not Buu(oOI+pkf,rZW)then return false end
for YtA,JG9 in ipairs(ORR)do
if DQQ(JG9.m,rZW,1.1)then return false end
end
return true
end


local Skr=Iuo.jukeSpot
if Skr and not Iuo.inPocket(cL6,Skr)and os.clock()-(Iuo.jukeSpotAt or 0)<5 then
for jfb,Q5u in ipairs(dhR)do
if jfb%16==0 and not PYi()then return nil end
if mDi(Q5u.p,Skr)<1.5 then
if eKL(Vector3.new(Q5u.p.X,Q5u.p.Y+2.5,Q5u.p.Z))then Tlw,pZu=Q5u,Iuo.jukeDeep==true end
break
end
end
end
if not Tlw then
local EVC=({28,56,90,130})[ZvN]or 90
for dBz,iVm in ipairs(dhR)do
if dBz%24==0 and not PYi()then return nil end
local JBc=iVm.p
local aUH=Vector3.new(JBc.X,JBc.Y+2.5,JBc.Z)
if HvM>EVC then break end
local zP1=uPk(JBc)
if zP1 then HvM+=1 end
if zP1 and eKL(aUH)then
Tlw=Tlw or iVm
if Buu(Le2,aUH)and Buu(ijF,aUH)then Tlw,pZu=iVm,true break end
end
end
end


local AM6
if rfQ.Handoff and not eT0.ordered and not XNS then
local rY9,kEl=Iuo.bestDistractor(Amz.Position)
if rY9 and kEl then
local EIW=ZvN>=4 and 18 or 14
for xfo,hf8 in ipairs(dhR)do
if xfo%24==0 and not PYi()then return nil end
if mDi(hf8.p,kEl)<=EIW and mDi(hf8.p,DPP)>mDi(kEl,DPP)+1.5 then
AM6=hf8
break
end
end
end
end



if Tlw and not pZu and srk>xil+3 and Dgc>40 then
Tlw=nil
Iuo.jukeSpot=nil
end
local tsx,aUS=Tlw,pZu and"deep"or"hide"
if AM6 and(not Tlw or AM6.s<=Tlw.s+1.5)then tsx,aUS=AM6,"handoff"end
if tsx then
if not(Iuo.jukeSpot and mDi(Iuo.jukeSpot,tsx.p)<1.5 and os.clock()-(Iuo.jukeSpotAt or 0)<5)then Iuo.jukeSpotAt=os.clock()end
Iuo.jukeSpot,Iuo.jukeDeep=tsx.p,tsx==Tlw and pZu
Iuo.jukeDbg=("%s t%d/%d"):format(aUS,HvM,#dhR)
return oTs(tsx.id)
end
Iuo.jukeDbg=("j0/%d"):format(#dhR)
return nil
end)

local w6T
do
local function mZQ(K2F)
local Xtv=os.clock()
local xf5,Y00=MAP(),Rlc()
if not(xf5 and Y00)then return nil end
local tVM=OCa()
K2F=K2F or tVM.chaser
local DHv=n5z
if not DHv or DHv.room~=xf5 then DHv=hkg()end
local tEm=DHv and uGi(DHv)
if not tEm then return nil end
local Xlf=Iuo.searchSlice(xf5,DHv)

if K2F and K2F.d<90 and(K2F.sees or os.clock()-(kbR.seenAt or 0)<2)then
local N88,d0u=Ma5(K2F)
if N88 then
Iuo.plannedGoal,Iuo.plannedPath,Iuo.jukeAt=N88,d0u,os.clock()
Iuo.fleeDbg="juke "..tostring(Iuo.jukeDbg)
return N88
end
end
if not Xlf()then return nil end
local nHz={}
for pgp,iyF in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local jHy=xf5:FindFirstChild(iyF)
for v9M,Wxt in ipairs(jHy and jHy:GetChildren()or{})do
if v9M%16==0 and not Xlf()then return nil end
local EI8=YkP(Wxt)
if EI8 then
local YKw,KUT=VaH(DHv,AMA(DHv,EI8))
if YKw and tEm[KUT*DHv.w+YKw]then nHz[#nHz+1]=EI8 end
end
end
end
local NeJ=Iuo.thinkDepth()
local MSd=({25,45,65,90})[NeJ]or 65
local QmC=({4,6,8,12})[NeJ]or 8
local neV=math.clamp((tonumber(rfQ.ThinkBudgetMs)or 14)*0.006,0.03,0.12)
for BVI=1,MSd do
local paC,AgI=math.random(0,DHv.w-1),math.random(0,DHv.h-1)
if tEm[AgI*DHv.w+paC]then nHz[#nHz+1]=IJa(DHv,AgI*DHv.w+paC)end
end

local uWj=K2F and K2F.m or L1J(Y00.Position)
if uWj then
local evZ=NFG(uWj,18)
if evZ then nHz[#nHz+1]=evZ end
end
local kTc={}
for GSR,N46 in ipairs(nHz)do
if GSR%8==0 and not Xlf()then return nil end
local BjH=aVL(N46,Y00,K2F)-(Iuo.inPocket(DHv,N46)and 90 or 0)
if BjH>-math.huge then kTc[#kTc+1]={p=N46,s=BjH}end
end
table.sort(kTc,function(w0z,OPK)return w0z.s>OPK.s end)
Iuo.fleeDbg=("c%d s%d"):format(#nHz,#kTc)



local vq5=K2F
if not vq5 then


for RSw,zCF in ipairs(tVM.list)do
if zCF.sees and zCF.d<70 and(not vq5 or zCF.d<vq5.d)then vq5=zCF end
end
end
if vq5 and vq5.d<70 then
local y07,egL
for i9H=1,math.min(QmC,#kTc)do
if y07 and os.clock()-Xtv>neV then break end
local hfW=sVR(kTc[i9H].p)
if hfW and#hfW>=2 then
local rks=U3F(hfW,Y00.Position,vq5.pos,vq5.d)
if rks<0.2 then
Iuo.plannedGoal,Iuo.plannedPath=kTc[i9H].p,hfW
return kTc[i9H].p
end
if not egL or rks<egL then y07,egL={kTc[i9H].p,hfW},rks end
end
end


if(not y07 or egL>0.25)and vq5.d<40 then
local v4e=zW4(vq5.pos)
if v4e then
Iuo.plannedGoal,Iuo.plannedPath=v4e[2].Position,v4e
Iuo.fleeDbg="straight away"
return v4e[2].Position
end
end
if y07 then
Iuo.plannedGoal,Iuo.plannedPath=y07[1],y07[2]
return y07[1]
end
end
if#kTc==0 and vq5 then



local z2b={}
for uxV,PRG in ipairs(nHz)do
if uxV%8==0 and not Xlf()then return nil end
local VhQ=mDi(PRG,vq5.pos)-vq5.d
if VhQ>4 and mDi(PRG,Y00.Position)>8 and not Iuo.inClosedElevator(PRG)then z2b[#z2b+1]={p=PRG,s=VhQ-mDi(PRG,Y00.Position)*0.15-(Iuo.inPocket(DHv,PRG)and 20 or 0)}end
end
table.sort(z2b,function(sZZ,pHz)return sZZ.s>pHz.s end)
local G3M,xqj
for ndD=1,math.min(QmC,#z2b)do
if G3M and os.clock()-Xtv>neV then break end
local k1E=sVR(z2b[ndD].p)
if k1E and#k1E>=2 then
local GIs=U3F(k1E,Y00.Position,vq5.pos,vq5.d)
if not xqj or GIs<xqj then G3M,xqj={z2b[ndD].p,k1E},GIs end
if GIs<0.2 then break end
end
end
if G3M then
Iuo.plannedGoal,Iuo.plannedPath=G3M[1],G3M[2]
return G3M[1]
end
end
return kTc[1]and kTc[1].p
end


w6T=function(K2k)
local cXA=os.clock()
Iuo.noPfs=true
local MRy,klS=pcall(mZQ,K2k)
Iuo.noPfs=false
Iuo.fleeMs=math.floor((os.clock()-cXA)*1000)
if not MRy then error(klS,0)end
return klS
end
end

local function I40()
local Aqu,at2=nZX("GeneratorsCompleted"),nZX("RequiredGenerators")
return type(Aqu)=="number"and type(at2)=="number"and at2>0 and Aqu>=at2
end


local function uFt()
local B7z=P0H()
if not B7z or B7z.Health<=1 then return false end
local e96=OCa()
local function WpC(Zis)
return not Zis.recalled and not lsY(Zis.m,Zis.p)and Zis.p.kind~="camper"and not Zis.p.zone
end
local jr2=false
for yd0,uI4 in ipairs(e96.list)do
if WpC(uI4)then jr2=true break end
end
if not jr2 then return false end
Iuo.fleeing=true
local function oTV(TD5,GjB,EAw,poa)
if not(TD5 and#TD5>=2)then return false end
local bEF=S6h(EAw.pos-GjB)
local sZI=S6h(TD5[2].Position-GjB)
if sZI.Magnitude>0.5 and bEF.Magnitude>0.1 then
local P47=EAw.d<16 and 0.15 or 0.35
if sZI.Unit:Dot(bEF.Unit)>P47 then return false end
end
local Ccp,aM8=0,GjB
local awp=EAw.d<14 and math.max(EAw.d-1.5,6)or 12
for l0O=2,#TD5 do
local f9Z=TD5[l0O].Position
local npt=S6h(f9Z-aM8)
local dFC=npt.Magnitude
local kKL=math.max(1,math.ceil(dFC/3))
for rYl=1,kKL do
local qqU=aM8+npt*(rYl/kKL)
local N6q=mDi(qqU,EAw.pos)
if N6q<awp then return false end
if EAw.d>=14 and(EAw.d-N6q)/math.max(EAw.d,8)>0.28 then return false end
if EAw.d<14 and Ccp+dFC*(rYl/kKL)>6 and N6q<EAw.d then return false end
for elo,UUX in ipairs(poa)do
if UUX.m~=EAw.m and not UUX.recalled and not lsY(UUX.m,UUX.p)then
local xXG=math.max(13,UUX.p.kill+6)
local VmY=mDi(qqU,UUX.pos)
if VmY<xXG and VmY<UUX.d then return false end
end
end
end
Ccp+=dFC
aM8=Vector3.new(f9Z.X,GjB.Y,f9Z.Z)
if Ccp>45 then break end
end
return true
end
local function R4a(uEu,oHS,yY6)
local YeL=MAP()
local oA2=YeL and ensureGrid(YeL)
if not oA2 then return nil,nil end
local tyl,gNB=VaH(oA2,AMA(oA2,uEu.Position))
if not tyl then return nil,nil end
local zWf=flood(oA2,tyl,gNB)
local kj8={}
for bc4,hZF in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local gRy=YeL:FindFirstChild(hZF)
for n0v,Clm in ipairs(gRy and gRy:GetChildren()or{})do
local oXm=YkP(Clm)
if oXm then
local XRV,vp7=VaH(oA2,AMA(oA2,oXm))
if XRV and zWf[vp7*oA2.w+XRV]then kj8[#kj8+1]=oXm end
end
end
end
for vAp=1,60 do
local UHX,ZOP=math.random(0,oA2.w-1),math.random(0,oA2.h-1)
if zWf[ZOP*oA2.w+UHX]then kj8[#kj8+1]=IJa(oA2,ZOP*oA2.w+UHX)end
end
local gMm=openGenerators()
local QeB=S6h(uEu.AssemblyLinearVelocity)
local Xx2=QeB.Magnitude>3 and QeB.Unit or nil
local kX0=S6h(oHS.pos-uEu.Position)
local gLc=kX0.Magnitude>0.5 and kX0.Unit or nil
local pEz={}
for eIt,MX8 in ipairs(kj8)do
if Iuo.handNear(MX8,4)or Iuo.inClosedElevator(MX8)or xGw(MX8)then continue end
local Fs0=mDi(MX8,uEu.Position)
if Fs0<16 or Fs0>68 then continue end
local mfB=mDi(MX8,oHS.pos)
if mfB<math.max(18,oHS.p.kill+11)then continue end
local Pbd=90
for HGK,HQc in ipairs(yY6)do
if HQc.m~=oHS.m and not HQc.recalled and not lsY(HQc.m,HQc.p)then
Pbd=math.min(Pbd,mDi(MX8,HQc.pos))
end
end
if Pbd<14 then continue end

local r5T=math.min(JJ6(MX8),90)
local N3C=50
for w8s,krj in ipairs(gMm)do
local jLa=genPrompt(krj)
if jLa then N3C=math.min(N3C,mDi(MX8,jLa.Position))end
end

local RYq=-math.abs(mfB-36)*1.2
local CUh=-math.abs(Fs0-30)*0.5
local Y8A=Pbd<26 and(26-Pbd)*4.5 or 0
local c0a=S6h(MX8-uEu.Position).Unit
local pci=Xx2 and(c0a:Dot(Xx2)*18)or 0
local ORl=gLc and(math.max(0,c0a:Dot(gLc))*35)or 0
local tJG=r5T*2.2+N3C*0.8+RYq+CUh+pci-Y8A-ORl-(Iuo.inPocket(oA2,MX8)and 140 or 0)
pEz[#pEz+1]={p=MX8,s=tJG}
end
table.sort(pEz,function(ywI,cn9)return ywI.s>cn9.s end)
Iuo.noPfs=true
local JWe,TOx
for ImG=1,math.min(10,#pEz)do
local awe=sVR(pEz[ImG].p)
if oTV(awe,uEu.Position,oHS,yY6)then
JWe,TOx=pEz[ImG].p,awe
break
end
end
Iuo.noPfs=false
if JWe then return JWe,TOx end
local EgY=zW4(oHS.pos)
if EgY then return EgY[2].Position,EgY end
return nil,nil
end
local Hxu,p4t,Q7I=nil,0,nil
local HkH,kW9=nil,0
local Cug=math.random()<0.5 and 1 or-1
while aNY and rfQ.Autoplay and rfQ.PlayMode=="Distractor"do
local Zea,tmS=Rlc(),P0H()
if not(Zea and tmS and tmS.Health>1)then break end
if I40()or Iuo.departureSeconds()or eOu("InElevator")or not nZX("FloorActive")then break end
if Ye2()then task.wait(0.05)continue end
local cCW=Iuo.handNear(Zea.Position,3)
if cCW then
D7d="Avoiding Blot's hand"
WER()
if Iuo.quickAway(cCW.Position)then task.wait(0.25)end
continue
end
local v8b=os.clock()
local lFz=OCa()
local O9s=lFz.chaser or HUi(lFz)


if not O9s then
for FFd,O9T in ipairs(lFz.list)do
if not O9T.recalled and not lsY(O9T.m,O9T.p)then
local lDL=O9T.d<=math.max(19,O9T.p.kill+11)
local Y4S=not O9T.busy and O9T.sees and O9T.d<math.max(32,O9T.p.vision)
if(lDL or Y4S)and(not O9s or O9T.d<O9s.d)then
O9s=O9T
end
end
end
end
if O9s then
HkH,kW9=O9s.m,v8b
elseif HkH and v8b-kW9<2.2 then
for Yxt,jUD in ipairs(lFz.list)do
if jUD.m==HkH and WpC(jUD)and not jUD.busy and jUD.d<55 then
O9s=jUD
break
end
end
end
if O9s then
if Q7I~="kite"then
Q7I,Hxu,p4t="kite",nil,0
if O9s.d<22 then Iuo.quickAway(O9s.pos)end
end
D7d="Distracting "..O9s.p.name
HzC=("Kiting away from team (%d st)"):format(math.floor(O9s.d))
if O9s.d<math.max(15,O9s.p.kill+8)then
kjT("emergency",0.35)
elseif O9s.d<24 or O9s.speed>t12+0.5 or O9s.approach>t12-1 then
kjT("flee",0.35)
end
local JvJ=Hxu and mDi(Hxu,Zea.Position)<14
local VzK=Iuo.stuck>0.25 and v8b-p4t>0.25
if not Hxu or JvJ or VzK or v8b-p4t>0.5 or not Iuo.points then
p4t=v8b
if JvJ or VzK then Iuo.checkPocket(Zea,O9s)end
local F1b,IBg=R4a(Zea,O9s,lFz.list)
if F1b then
Hxu=F1b
kpR(IBg or{{Position=F1b}})
else
Hxu=nil
Iuo.quickAway(O9s.pos)
end
end

local rtV=Iuo.points
local FY5=rtV and rtV[#rtV]and mDi(rtV[#rtV].Position,Zea.Position)or 0
if FY5<5 then
Hxu=nil
Iuo.quickAway(O9s.pos)
end
else
if Q7I~="pull"then
Q7I,Hxu,p4t="pull",nil,0
end

local d9O,n0m
local WDz=nNw()
for iuS,Klo in ipairs(lFz.list)do
if WpC(Klo)then
local Iyx=120
for DiZ,gZN in ipairs(WDz)do
Iyx=math.min(Iyx,mDi(Klo.pos,gZN.pos))
end
local ffv=(Klo.busy and 120 or 0)+(120-Iyx)-Klo.d*0.45
if not n0m or ffv>n0m then d9O,n0m=Klo,ffv end
end
end
if not d9O then break end
D7d="Pulling "..d9O.p.name
HzC=d9O.busy and"Taking aggro off teammate"or"Drawing Twisted attention"
if d9O.d<24 then kjT("flee",0.3)end
local zcc=Iuo.stuck>0.3 and v8b-p4t>0.25
if zcc then Cug=-Cug end
local yq8=Hxu and mDi(Hxu,Zea.Position)<6
if v8b-p4t>0.4 or not Iuo.points or yq8 or zcc then
p4t=v8b
local ehN=S6h(Zea.Position-d9O.pos)
local y9N=ehN.Magnitude>0.1 and ehN.Unit or Vector3.new(1,0,0)
local wGe
if d9O.d>26 then

wGe=d9O.pos+y9N*20
else

local qYO=Vector3.new(-y9N.Z,0,y9N.X)*Cug
wGe=d9O.pos+y9N*20+qYO*14
end
Iuo.noPfs=n5z~=nil and n5z.room==MAP()
local R7C=sVR(wGe)
Iuo.noPfs=false
if R7C and#R7C>=2 then
Hxu=R7C[#R7C].Position
kpR(R7C)
elseif d9O.d<=26 then
Cug=-Cug
Hxu=nil
Iuo.quickAway(d9O.pos)
else
Hxu=wGe
kpR({{Position=wGe}})
end
end
end
task.wait(0.08)
end
WER()
Iuo.fleeing=false
return true
end


local function SPE()
Iuo.fleeing=true
local Rqp=OCa()
local SEC=Rqp.chaser or HUi(Rqp)
local UPP=Rlc()
local xJZ=UPP and Iuo.handNear(UPP.Position,3)
if xJZ then
D7d="Avoiding Blot’s hand"
WER()
if Iuo.quickAway(xJZ.Position)then task.wait(0.25)end
Iuo.fleeing=false
return
end
if Iuo.soloReady and Iuo.soloReady()and Iuo.soloFlee and Iuo.soloFlee()then
Iuo.fleeing=false
return
end
if not SEC then
for JF3,UVA in ipairs(Rqp.list)do
if not UVA.recalled and not UVA.busy and not lsY(UVA.m,UVA.p)and UVA.d<rfQ.FleeRange and(not SEC or UVA.d<SEC.d)then SEC=UVA end
end
end
if SEC and(SEC.chasing or SEC.sees or SEC.d<math.max(rfQ.FleeRange,35))then
Iuo.quickAway(SEC.pos)
if SEC.chasing or SEC.sees then kjT("flee",0.6)end
end
if UPP and Rqp.recallNear and not HUi(Rqp)and not Rqp.chaser and not Rqp.seen and Rqp.recallNear.d<18 and not xGw(UPP.Position)then
D7d="Clearing recall route"
if Iuo.quickAway(Rqp.recallNear.pos)then task.wait(0.25)end
Iuo.fleeing=false
return
end
local XvY,ZSG=w6T(Rqp.chaser or HUi(Rqp)),0
if not XvY and SEC and UPP then
local PXb=zW4(SEC.pos)
if PXb then
kpR(PXb)
task.wait(0.25)
else
Iuo.quickAway(SEC.pos)
task.wait(0.2)
end
Iuo.fleeing=false
return
end
local bN3,Xbk=0,os.clock()
local YX9=os.clock()
while aNY and rfQ.Autoplay and XvY do
local iyx=Rlc()
if not iyx then break end
if Ye2()then task.wait(0.05)continue end
local RY3=OCa()
local mEJ=RY3.chaser or HUi(RY3)
local yET,SlL=RY3.seen,mEJ~=nil
if Iuo.handNear(iyx.Position,3)then break end
if RY3.recalling and not yET and not SlL and not xGw(iyx.Position)then
if RY3.recallNear.d<18 then
D7d="Clearing recall route"
WER()
if Iuo.quickAway(RY3.recallNear.pos)then task.wait(0.25)end
Iuo.fleeing=false
return
elseif not Z2h()then break end
end


if I40()and(not mEJ or mEJ.d>18 or os.clock()-Xbk>2)then break end
if yET or SlL then YX9=os.clock()end
local asw=mDi(XvY,iyx.Position)<4
if asw then
Iuo.recentFlee=Iuo.recentFlee or{}
table.insert(Iuo.recentFlee,1,{p=iyx.Position,t=os.clock()})
while#Iuo.recentFlee>5 do table.remove(Iuo.recentFlee)end
end
D7d=(asw and not yET and not SlL)and"Hiding"or(SlL and"Escaping "..mEJ.p.name or"Evading")
if SlL or(yET and RY3.nearest<40)then kjT("flee",0.3)end

local KyD=0
for UCf,OMb in ipairs(RY3.list)do
if not lsY(OMb.m,OMb.p)and OMb.d<65 then
KyD=math.max(KyD,Iuo.empoweredTier(OMb.m))
end
end
local zn7=1.2+KyD*0.45+(Iuo.isIced()and 0.4 or 0)
local u70=os.clock()-YX9
local rVF=RY3.nearest
if not SlL and not yET and not xGw(iyx.Position)and(rVF>rfQ.FleeRange or u70>zn7)then
bN3+=0.08
if bN3>0.8 and u70>zn7 then break end
else
bN3=0
end
if not SlL and not yET and u70>zn7 and not Z2h()then break end
local VWO=Iuo.handNear(XvY,1)or L1J(XvY,1.05)~=nil or lvh(XvY)<(Iuo.isIced()and 22 or 16)or JJ6(XvY)<20
if asw and not yET and not SlL and not VWO and u70<zn7 then
WER()
else


local mAY=SlL and Iuo.jukeAt and os.clock()-Iuo.jukeAt<3
local VMD=os.clock()-ZSG
local lSX=Iuo.stuck>0.25 and VMD>0.25
if VMD>(mAY and 0.4 or 0.6)or not Iuo.points or lSX then
ZSG=os.clock()


local Wrr=SlL and mDi(XvY,iyx.Position)<(mAY and 7 or 14)
if mEJ and(Wrr or lSX or asw)then Iuo.checkPocket(iyx,mEJ)end
if VWO or asw or Wrr or lSX then
if mEJ and mEJ.p.kind=="ranged"and mEJ.d<34 then
Iuo.jukeSpot=nil
end
XvY=w6T(mEJ)or XvY
end
local skN=(Iuo.plannedGoal==XvY and Iuo.plannedPath)or sVR(XvY)
Iuo.plannedGoal,Iuo.plannedPath=nil,nil
if skN and mEJ and mEJ.d<30 and#skN>=2 then

local iQa=S6h(skN[math.min(#skN,2)].Position-iyx.Position)
local TOC=S6h(mEJ.pos-iyx.Position)
if iQa.Magnitude>1 and TOC.Magnitude>0.5 and iQa.Unit:Dot(TOC.Unit)>0.3 then
local n55=zW4(mEJ.pos)
if n55 then skN,XvY=n55,n55[2].Position end
end
end
if skN then kpR(skN)else XvY=w6T(mEJ)or XvY end
end
end

local DEi
for tyV,ZKD in ipairs(RY3.list)do
if not ZKD.recalled and not lsY(ZKD.m,ZKD.p)and(not DEi or ZKD.d<DEi.d)then DEi=ZKD end
end
DEi=mEJ or DEi
if DEi and DEi.d<(mEJ and 35 or 20)then
local rQr=Iuo.points
local LNt=rQr and rQr[#rQr]and mDi(rQr[#rQr].Position,iyx.Position)or 0
if LNt<4 then
local kZh=zW4(DEi.pos)
if kZh then kpR(kZh)Iuo.emergency=(Iuo.emergency or 0)+1 end
end
end
task.wait(0.08)
end
Iuo.fleeing=false
WER()
end



do
local Wlv={}
function NCJ.logReport(Wsf,IXs)
if not rfQ.RecordDiagnostics or type(isfile)~="function"then return end
pcall(function()
if not isfile(Wsf)then Wlv[Wsf]=0 end
if Wlv[Wsf]==nil then Wlv[Wsf]=#readfile(Wsf)end
local VVE=Wlv[Wsf]
if VVE==false then return end
if VVE+#IXs>4*1024*1024 then
Wlv[Wsf]=false
warn("[Vee's Controller] Log full: "..Wsf..". Move it to start a new log.")
return
end
if VVE==0 then writefile(Wsf,IXs)else appendfile(Wsf,IXs)end
Wlv[Wsf]=VVE+#IXs
end)
end
end


NCJ.spawn(function()
local OXL,VqF,BO9,iaD={},nil,nil,nil


local Cue,zMa,zQ3={},nil,os.clock()

Iuo.focused=true
pcall(function()
local W8l=game:GetService("UserInputService")
SuQ(W8l.WindowFocusReleased:Connect(function()Iuo.focused=false end))
SuQ(W8l.WindowFocused:Connect(function()Iuo.focused=true end))
end)
local ALi=0
local mKG,bzM
while aNY do
pcall(function()
local UrF,AcK=P0H(),Rlc()
if zLt()~=iaD then
iaD,VqF,BO9=zLt(),nil,nil
table.clear(OXL)
ALi=0
end
if not(UrF and AcK)then VqF,mKG=nil,nil return end
local zBC=VqF
local qv9=VqF and UrF.Health<VqF and UrF.Health>=0 and VqF<=20
VqF=UrF.Health
if qv9 then DYk("Hit",("%d hearts left"):format(UrF.Health),"Threat")end
local dsV=(rfQ.Autoplay or rfQ.RecordDiagnostics)and OCa()
if qv9 then
bzM=NCJ.generation
mKG=nil
NCJ.react("hurt","Ouch. Cut to commercial!")
elseif not rfQ.Autoplay or UrF.Health<=0 then
mKG,bzM=nil,nil
elseif bzM==NCJ.generation then
if not dsV.chaser or dsV.chaseD>dsV.chaser.p.kill+15 then bzM=nil end
else
local t2R,EGO=dsV.chaser,os.clock()
if mKG and(mKG.version~=NCJ.generation or EGO-mKG.at>8)then mKG=nil end
if t2R and dsV.chaseD<t2R.p.kill+6 then
mKG={at=EGO,version=NCJ.generation,distance=t2R.p.kill+15}
elseif mKG and dsV.nearest>mKG.distance then
mKG=nil
NCJ.react("startled","That was WAY too close!")
end
end
if not rfQ.RecordDiagnostics then
table.clear(Cue)
table.clear(OXL)
BO9,zMa,Iuo.travelFailure=nil,nil,nil
return
end
local R07={}
for yQu,mSa in ipairs(dsV.list)do
R07[#R07+1]=("%s d=%d v=%.0f ap=%.1f%s%s"):format(mSa.p.name,mSa.d,mSa.speed,mSa.approach or 0,mSa.chasing and" CHASE"or"",mSa.sees and" SEES"or"")..(mSa.busy and" BUSY"or"")
end
local rBL,Ybx=os.clock(),AcK.Position
for ZGS,d0l in ipairs(Iuo.handZones())do
R07[#R07+1]=("Hand d=%.1f keepout=%.1f"):format(mDi(Ybx,d0l.pos),d0l.radius)
end
local y8L=(BO9 and rBL>BO9[1])and mDi(Ybx,BO9[2])/(rBL-BO9[1])or 0
BO9={rBL,Ybx}
local tFC=Iuo.points and#Iuo.points or 0
local XhH=Iuo.points and Iuo.points[#Iuo.points]and mDi(Iuo.points[#Iuo.points].Position,Ybx)or-1
OXL[#OXL+1]=("%.1f pos=%d,%d hp=%d st=%d sprint=%s(%s) status=%s machine=%s mv=%.1f nav=%d/%d goal=%.0f stuck=%.1f mhz=%d fd=%s em=%d sec=%s lw=%d fps=%s | %s"):format(rBL,Ybx.X,Ybx.Z,UrF.Health,eOu("CurrentStamina")or-1,
tostring(kbR.on),kbR.reason,D7d,tostring(SBy()),y8L,Iuo.i or 0,tFC,XhH,Iuo.stuck or 0,w7b,tostring(Iuo.fleeDbg).."/"..tostring(Iuo.fleeMs or 0).."ms",Iuo.emergency or 0,tostring(Iuo.sector),n5z and n5z.learned or 0,tostring(szG and szG.cap),table.concat(R07,"; "))
if#OXL>40 then table.remove(OXL,1)end

if WwG and y8L<1 then ALi=(ALi or 0)+0.2 else ALi=0 end
if ALi>=0.6 and ALi<0.8 then
local JTP,wpj=zLt(),{}
wpj[#wpj+1]=("ws=%.1f ps=%s anch=%s md=%.2f rekeys=%d sec=%s focus=%s"):format(UrF.WalkSpeed,tostring(UrF.PlatformStand),tostring(AcK.Anchored),
UrF.MoveDirection.Magnitude,Iuo.rekeys or 0,tostring(Iuo.sector),tostring(Iuo.focused))
for orS,cWI in pairs(JTP and JTP:GetAttributes()or{})do
local AOl=orS:lower()
if AOl:find("dessa")or AOl:find("grab")or AOl:find("stun")or AOl:find("freez")or AOl:find("slow")or AOl:find("daze")or AOl:find("caught")or AOl:find("cage")or AOl:find("lock")then
wpj[#wpj+1]=orS.."="..tostring(cWI)
end
end
Cue[#Cue+1]=("%.1f FROZE %s"):format(rBL,table.concat(wpj," "))
end
if Iuo.travelFailure then
Cue[#Cue+1]=("%.1f Solo Auto · %s"):format(rBL,Iuo.travelFailure)
Iuo.travelFailure=nil
end
local qvp=D7d.."|"..HzC
if qvp~=zMa then
zMa=qvp
Cue[#Cue+1]=("%.1f f%s pos=%d,%d hp=%d st=%d [%s] %s | %s"):format(rBL,tostring(nZX("Floor")),Ybx.X,Ybx.Z,UrF.Health,
eOu("CurrentStamina")or-1,kbR.reason,D7d,HzC)
end
if#Cue>0 and rBL-zQ3>3 then
zQ3=rBL
local zQ1=table.concat(Cue,"\n").."\n"
Cue={}
pcall(function()
if not Iuo.traceSize then Iuo.traceSize=(isfile and isfile("dandy_trace.log"))and#readfile("dandy_trace.log")or 0 end
if appendfile and Iuo.traceSize>0 and Iuo.traceSize<400000 then
appendfile("dandy_trace.log",zQ1)
Iuo.traceSize+=#zQ1
else
writefile("dandy_trace.log",zQ1)
Iuo.traceSize=#zQ1
end
end)
end


local gr2=dsV.chaser
if gr2 and dsV.chaseD<gr2.p.kill+6 and rBL-(Iuo.closeAt or-99)>15 then Iuo.closeAt,Iuo.closeWho=rBL,gr2.p.name end
if Iuo.closeAt and not Iuo.closeDone and rBL-Iuo.closeAt>2 then
Iuo.closeDone=Iuo.closeAt
local IQ8=("==== CLOSE floor %s %s hp %d\n%s\n"):format(tostring(nZX("Floor")),tostring(Iuo.closeWho),UrF.Health,table.concat(OXL,"\n"))
NCJ.logReport("dandy_hits.log",IQ8)
end
if Iuo.closeDone and Iuo.closeDone~=Iuo.closeAt then Iuo.closeDone=nil end


if gr2 then Iuo.chaseFrom=Iuo.chaseFrom or rBL else Iuo.chaseFrom,Iuo.chaseDump=nil,nil end
if Iuo.chaseFrom and rBL-(Iuo.chaseDump or Iuo.chaseFrom)>=8 then
Iuo.chaseDump=rBL
local T9V=("==== CHASE floor %s %s %ds in\n%s\n"):format(tostring(nZX("Floor")),gr2.p.name,rBL-Iuo.chaseFrom,table.concat(OXL,"\n"))
NCJ.logReport("dandy_hits.log",T9V)
end

if qv9 then
local hed=("==== HIT floor %s hp %d->%d\n%s\n"):format(tostring(nZX("Floor")),zBC,UrF.Health,table.concat(OXL,"\n"))
NCJ.logReport("dandy_hits.log",hed)
end
end)
task.wait(0.2)
end
end)









local function qTu(wus)
local wIx=ZOv:FindFirstChildOfClass("PlayerGui")
return wIx and wIx:FindFirstChild(wus)
end
local function NXg()
local jFz=qTu("ScreenGui")
return jFz and jFz:FindFirstChild("Menu")
end
local zUk={barFired=false,barCur=nil,barAt=nil,
circFired=false,circLast=nil,circV=0,tapAt=0,
fishLastY=nil,fishV=0,jumpAt=0,result=""}
AJC="HUD"
pcall(function()
local vZI=require(xly.SharedUtils.HudPort)
if type(vZI.get)~="function"then return end
local function DS6(luP)
local yqk,Oja=pcall(vZI.get,luP)
if yqk then return Oja end
return nil
end
zUk.hud,zUk.stopHud=DS6("Skillchecks"),DS6("StopGenerator")
end)
if not aNY then return end
local function xCn(otK,boA)
if type(otK)~="table"or type(otK.get)~="function"then return nil end
local Esw,gm5=pcall(otK.get,otK,boA)
if Esw then return gm5 end
return nil
end
local function zSF()
local VGe=xCn(zUk.hud,"horizontal")
return type(VGe)=="table"and VGe.sweepAt and VGe or nil
end


local HI9
do
local dJx=rkB()
HI9=function(Z1N,Txc)
local k9l=dJx[Z1N]
local rUy=k9l and k9l[Txc]
if rUy and rUy.Parent and rUy:IsDescendantOf(Z1N)then return rUy end
rUy=Z1N:FindFirstChild(Txc,true)
if rUy then
k9l=k9l or{}
k9l[Txc]=rUy
dJx[Z1N]=k9l
end
return rUy
end
end
function zUk.visible(ih5)
if not ih5 then return false end
local Qzc=ih5
while Qzc do
if Qzc:IsA("GuiObject")and not Qzc.Visible then return false end
if Qzc:IsA("LayerCollector")then return Qzc.Enabled end
Qzc=Qzc.Parent
end
return false
end
local function fvg()
local vH4=qTu("CircleSkillCheckGui")
local a63=vH4 and HI9(vH4,"SkillCheckFrame")
local Tnv=a63 and a63.Visible and a63:FindFirstChild("Container")
if not Tnv then return nil end
local pJh,LfV,STE=Tnv:FindFirstChild("ShrinkingCircle"),Tnv:FindFirstChild("YellowCircle"),Tnv:FindFirstChild("CenterHole")
if pJh and LfV and STE and zUk.visible(pJh)then return pJh,LfV,STE,Tnv:FindFirstChild("GreyCircle")end
end
local function XBX()
local Wj9=qTu("TreadmillTapSkillCheckGui")
local GVE=Wj9 and HI9(Wj9,"TapSkillCheckFrame")
return zUk.visible(GVE)and GVE or nil
end
local QBy
do
local pMx,Rt4
QBy=function()
local B0v=ZOv:FindFirstChildOfClass("PlayerGui")
if Rt4 and Rt4.Parent and pMx.Parent==B0v and pMx:GetAttribute("BarnabyArcadeSession")~=nil
and Rt4:IsDescendantOf(pMx)and zUk.visible(Rt4)then
return Rt4
end
pMx,Rt4=nil,nil



for SqG,J1q in ipairs(B0v and B0v:GetChildren()or{})do
if J1q:GetAttribute("BarnabyArcadeSession")~=nil and(not J1q:IsA("LayerCollector")or J1q.Enabled)then
for GA7,FTe in ipairs(J1q:GetDescendants())do
if FTe:IsA("WorldModel")and zUk.visible(FTe)then
for Oem,f49 in ipairs(FTe:GetChildren())do
if f49:IsA("BasePart")and math.abs(f49.Position.X+13.5)<2 and f49.Size.Magnitude<2 then
pMx,Rt4=J1q,FTe
return FTe
end
end
end
end
end
end
end
end


local function keQ()
local tvm=qTu("StealthLockGui")
if not tvm then return nil end
local EqJ,bRx=HI9(tvm,"Key"),HI9(tvm,"Pointer")
local arM=EqJ and HI9(EqJ,"Tooth")
if EqJ and bRx and arM and zUk.visible(bRx)and zUk.visible(arM)then return arM,bRx end
end
local function Llv()
return zSF()~=nil or fvg()~=nil or XBX()~=nil or keQ()~=nil
end

local function bBn(wOE)
local DMs=zSF()
if DMs~=zUk.barCur then zUk.barCur,zUk.barFired,zUk.barAt=DMs,false,nil end
if not DMs or zUk.barFired then return end
if not zUk.barAt then
local QiI,FiN=tonumber(DMs.requiredStart),tonumber(DMs.requiredSize)
local X6G,NP6=tonumber(DMs.goldStart),tonumber(DMs.goldSize)
local Mbl=(rfQ.PlayMode=="AbsoluteGrind")and 100 or rfQ.GoldRate
local RZF
if X6G and NP6 and math.random(100)<=Mbl then
RZF=X6G+NP6*(0.42+math.random()*0.16)
elseif QiI and FiN then

local atI=0.08+math.random()*0.17
RZF=QiI+FiN*(math.random()<0.5 and atI or 1-atI)
end
if not RZF then return end
zUk.barAt=DMs.sweepAt+RZF*(tonumber(DMs.sweepDuration)or 2)
end


local KI5=math.clamp(wOE,1/240,0.25)
if os.clock()+KI5>=zUk.barAt-KI5*0.5 then
zUk.barFired=true
qMw()
end
end

local function Yl6(uAU)
local E3H,pPR,GIr,aVy=fvg()
if not E3H then zUk.circFired,zUk.circLast,zUk.circGood=false,nil,nil return end
local cJJ=E3H.Size.X.Offset/2
local Ac6,Nxm=pPR.Size.X.Offset/2,GIr.Size.X.Offset/2
if zUk.circLast and cJJ>zUk.circLast+15 then zUk.circFired,zUk.circGood=false,nil end
local wHR=(rfQ.PlayMode=="AbsoluteGrind")and 100 or rfQ.GoldRate
if zUk.circGood==nil then zUk.circGood=aVy~=nil and math.random(100)>wHR end
if zUk.circLast and cJJ<zUk.circLast and uAU>0 then zUk.circV=zUk.circV*0.5+((zUk.circLast-cJJ)/uAU)*0.5 end
zUk.circLast=cJJ
if zUk.circFired or cJJ<=0 then return end

local y58=(Ac6+Nxm-3)/2+0.5
if zUk.circGood and aVy then

local pEZ=aVy.Size.X.Offset/2
if pEZ>Ac6+4 then y58=(Ac6+pEZ)/2 end
end
local aqO=math.clamp(uAU,1/240,0.25)

if cJJ-zUk.circV*aqO<=y58 or(cJJ<=Ac6 and cJJ-zUk.circV*aqO*2<Nxm-3)then
zUk.circFired=true
qMw()
end
end

local function hpe(h38)
local Fim,xvj=keQ()
if not Fim then zUk.lockX=nil return end
local PPT=Fim.AbsolutePosition.X+Fim.AbsoluteSize.X/2
local IbU=xvj.AbsolutePosition.X+xvj.AbsoluteSize.X/2
local whx=os.clock()
if zUk.lockX and h38>0 then
local grP=(PPT-zUk.lockX)/h38

zUk.lockV=(zUk.lockV and(grP>0)==(zUk.lockV>0))and zUk.lockV*0.5+grP*0.5 or grP
end
zUk.lockX=PPT
local Ze7=zUk.lockV
if not Ze7 or math.abs(Ze7)<20 or whx-(zUk.lockAt or 0)<0.15 then return end
local dWC=IbU-PPT
local d9J=math.clamp(h38,1/240,0.25)

local JiL=dWC/Ze7
if(JiL>=0 and JiL<=d9J*1.5)or math.abs(dWC)<=2 then
zUk.lockAt=whx
qMw()
end
end

local function PTA()
if not XBX()then return false end
if os.clock()-zUk.tapAt>0.07+math.random()*0.03 then
zUk.tapAt=os.clock()
qMw()
end
return true
end



local function Cx8()
local muG=zLt()
if muG and(muG:GetAttribute("TreadmillMode")or muG:GetAttribute("TreadmillForceMovement"))then return true end
local TVO=muG and muG:FindFirstChild("Decoding")
local dgJ=TVO and TVO.Value
local GGN=typeof(dgJ)=="Instance"and dgJ:GetAttribute("MinigameType")
return type(GGN)=="string"and GGN:lower():find("treadmill")~=nil
end










local bb3,wTM=-13.5,0.4
local function AFX(Plc,y4n,jEv,R3z,xZR,kns,GKD)

local zf2=math.clamp(GKD or 1/60,1/120,1/20)
local Eku,gwW,bHo=0,kns and 1 or-1,kns and 0 or-9
local hA1=3600/(2*jEv)
while Eku<0.75 do
Eku+=zf2
if gwW==0 then y4n=math.max(math.max(y4n,0)+48,60)gwW=-1
elseif gwW>0 then gwW-=1 end
y4n=math.max(-120,y4n-jEv*zf2)
Plc+=y4n*zf2
if Plc>14.6 or Plc<-14.6 then return Eku end
local OdP=xZR*Eku
local UVW,Fo9,T72
for p1S,VNw in ipairs(R3z)do
local Py6=VNw[1]-OdP
if math.abs(Py6-bb3)<VNw[4]/2+wTM and(Plc-wTM<VNw[2]or Plc+wTM>VNw[3])then return Eku end
if Py6+VNw[4]/2>bb3-wTM and(not UVW or Py6<UVW)then UVW,Fo9,T72=Py6,VNw[2],VNw[3]end
end
local oM7=Fo9 and math.max(T72-0.4-hA1,Fo9+0.6)or-6
if gwW<0 and Eku-bHo>0.1 and y4n<=2 and Plc<=oM7 then gwW,bHo=1,Eku end
end
return 99
end
local function PSG(tpP)
local PGX=QBy()
if not PGX then zUk.fishLastY=nil return false end
local nLj,B6N=nil,{}
for q0V,h9k in ipairs(PGX:GetChildren())do
if h9k:IsA("Model")and h9k.Name=="ObstacleSet"then
local p8J={}
for KHv,ywp in ipairs(h9k:GetChildren())do
if ywp:IsA("BasePart")and ywp.CanQuery then p8J[#p8J+1]=ywp end
end
if#p8J>=2 then
table.sort(p8J,function(W4K,QLv)return W4K.Position.Y>QLv.Position.Y end)
local kBX,vmj=p8J[1],p8J[#p8J]
B6N[#B6N+1]={kBX.Position.X,vmj.Position.Y+vmj.Size.Y/2,kBX.Position.Y-kBX.Size.Y/2,kBX.Size.X,h9k}
end
elseif h9k:IsA("BasePart")and math.abs(h9k.Position.X-bb3)<2 and h9k.Size.Magnitude<2 then
nLj=h9k
end
end
if not nLj then return true end
local qsz,xiB=nLj.Position.Y,os.clock()
if zUk.fishLastY and tpP>0 then
local wu1=(qsz-zUk.fishLastY)/tpP

if xiB-zUk.jumpAt>0.2 and zUk.fishPrevV and tpP<0.1 then
local Z9K=(zUk.fishPrevV-wu1)/tpP
if Z9K>40 and Z9K<500 then zUk.fishA=(zUk.fishA or 225)*0.8+Z9K*0.2 end
end
zUk.fishPrevV,zUk.fishV=wu1,wu1
end
zUk.fishLastY=qsz

zUk.obsX=zUk.obsX or rkB()
for gUx,Q1g in ipairs(B6N)do
local kYF=zUk.obsX[Q1g[5]]
if kYF and tpP>0 and kYF>Q1g[1]then
local VRr=(kYF-Q1g[1])/tpP
if VRr>3 and VRr<60 then zUk.obsSpeed=(zUk.obsSpeed or 13)*0.8+VRr*0.2 end
end
zUk.obsX[Q1g[5]]=Q1g[1]
end

local Z6r={}
for zPK,gD1 in ipairs(B6N)do
if gD1[1]+gD1[4]/2>bb3-3 then Z6r[#Z6r+1]=gD1 end
end
table.sort(Z6r,function(D8B,q50)return D8B[1]<q50[1]end)
while#Z6r>4 do table.remove(Z6r)end
if xiB-zUk.jumpAt<0.07 then return true end
local q7J,h8P,yyM=zUk.fishA or 225,zUk.fishV or 0,zUk.obsSpeed or 13
local RK8=AFX(qsz,h8P,q7J,Z6r,yyM,false,tpP)
if RK8<99 and AFX(qsz,h8P,q7J,Z6r,yyM,true,tpP)>RK8 then
zUk.jumpAt=xiB
qMw()
end
return true
end

do
local rSg=os.clock()
SuQ(fV3.RenderStepped:Connect(function()
local A14=os.clock()
local t8h=A14-rSg
rSg=A14
if not aNY or game:GetService("UserInputService"):GetFocusedTextBox()then return end
if rfQ.AutoSkillCheck then
pcall(bBn,t8h)
pcall(Yl6,t8h)
pcall(hpe,t8h)
end
if rfQ.AutoTreadmill then
pcall(PTA)
if Cx8()then kjT("treadmill",0.3)end
end
if rfQ.AutoBarnaby then pcall(PSG,t8h)end
end))
end


local function Ngp()
AJC="planner"

local function b4T()
local STz=MAP()
local IrD=STz and STz:FindFirstChild("Generators")
return IrD and IrD:GetChildren()or{}
end
local function DLv(x8Y,Bt5)
local MUM=x8Y:FindFirstChild("Stats")
local hpQ=MUM and MUM:FindFirstChild(Bt5)
if not hpQ then return nil end
if Bt5=="Completed"then
if hpQ:IsA("BoolValue")then return hpQ.Value end
return nil
end
if Bt5=="ActivePlayer"then return hpQ:IsA("ObjectValue")and hpQ.Value or nil end
if hpQ:IsA("NumberValue")or hpQ:IsA("IntValue")then
local adZ=hpQ.Value
if type(adZ)=="number"and math.abs(adZ)<math.huge then return adZ end
end
return nil
end
local function oIy(dib)
local RTF=dib:FindFirstChild("Prompt")
return RTF and RTF:IsA("BasePart")and RTF or nil
end

local function BKx(IJE)
local Sbd=Rlc()
local jvI,gXy,haB
for SQZ,lv5 in ipairs(IJE:GetChildren())do
if lv5:IsA("BasePart")and lv5.Name:match("^Prompt%d*$")then
local Rjk=lv5:FindFirstChildWhichIsA("ProximityPrompt",true)
if Rjk and Rjk.Enabled then
local bQB=Sbd and mDi(lv5.Position,Sbd.Position)or 0
if not haB or bQB<haB then jvI,gXy,haB=lv5,Rjk,bQB end
end
end
end
return jvI,gXy
end
local function DTR(Jgj)
local F5v=Jgj and Jgj:FindFirstChild("Stats")
local function cvg(Fte)
local mql=F5v and F5v:FindFirstChild(Fte)
return mql and mql.Value or 0
end
local okC=cvg("DecodeSpeedModifier")
return cvg("DecodeSpeed")*(okC>0 and okC or 1)+cvg("SkillCheckValue")*0.1
end
local function ugq(Jpq)
for L2H,hOO in ipairs(b4T())do
if DLv(hOO,"ActivePlayer")==Jpq and not DLv(hOO,"Completed")then return hOO end
end
end

local function emw(dhk)
if not rfQ.Yield then return false end
local DGo=oIy(dhk)
if not DGo then return false end
local UE1=tostring(dhk:GetAttribute("MinigameType")or""):lower():find("treadmill",1,true)
local function iDC(FBK)
if not UE1 then return DTR(FBK)end
local Q1X=FBK and FBK:FindFirstChild("Stats")
local Zyk=Q1X and Q1X:FindFirstChild("RunSpeed")
local DL2=Q1X and Q1X:FindFirstChild("RunSpeedModifier")
return Zyk and Zyk.Value*(DL2 and DL2.Value or 1)or 0
end
local oEW=iDC(zLt())
for F8Z,aVx in ipairs(Ph0())do
local JAa=KDW:GetPlayerFromCharacter(aVx)
local Txy=aVx:FindFirstChildOfClass("Humanoid")
if JAa and JAa~=ZOv and Txy and Txy.Health>0 and iDC(aVx)>oEW
and mDi(aVx:GetPivot().Position,DGo.Position)<rfQ.YieldRange then
local Ie8=ugq(aVx)
if not Ie8 or Ie8==dhk then return true end
end
end
return false
end
local function X5V(ooi)
local RMF=DLv(ooi,"ActivePlayer")

if RMF~=nil and RMF~=zLt()and not ooi:FindFirstChild("Prompt2")then return true end
return emw(ooi)
end
local function zEF(MFh)
local HBU=zLt()
if not HBU or not MFh then return false end
local sib=HBU:FindFirstChild("Decoding")
return(sib and sib.Value==MFh)or DLv(MFh,"ActivePlayer")==HBU
end


xXM=function()
if not SBy()then return true end



local hJY=os.clock()+6
local rd7=NCJ.generation
while aNY and rfQ.Autoplay and rd7==NCJ.generation and SBy()and os.clock()<hJY do
local msT=os.clock()+1.5
while Llv()and os.clock()<msT do task.wait(0.03)end
if not aNY or not rfQ.Autoplay or rd7~=NCJ.generation or not SBy()then break end
local rXP=NXg()
local CDy=rXP and rXP:FindFirstChild("StopGenerator")


local CFU=xCn(zUk.stopHud,"shown")
if CDy and CDy.Visible then qSB(CDy)
elseif CFU~=false then SFH(mwp.GeneratorStop,0.06)end
task.wait(0.3)
end
return not SBy()
end

local GDQ=rkB()


local function DrK(Avi)
local d8u,QBI=0,nil
if Iuo.handNear(Avi,1)then d8u=600 end

for wsk,MlU in ipairs(b4T())do
local qOG=tonumber(MlU:GetAttribute("DessaAlarmAt"))
local CqZ=MlU:FindFirstChild("Prompt")
if qOG and CqZ and workspace:GetServerTimeNow()-qOG<20 and mDi(CqZ.Position,Avi)<20 then d8u=math.max(d8u,650)end
end
for ge8,Lf2 in ipairs(OCa().list)do
local eB4=Lf2.p
local BLk=mDi(Lf2.pos,Avi)
if eB4.zone and BLk<eB4.zone+12 then return 900,Lf2 end
if eB4.kind=="camper"and BLk<30 then return 700,Lf2 end
if not lsY(Lf2.m,eB4)then
local Dcu=rfQ.GenAvoidRange*(rfQ.PlayMode=="Survivalist"and 1.25 or 1)
local FdW=BLk
if Iuo.thinkDepth()>=2 then
local XZS=Iuo.predictPos(Lf2,Iuo.thinkHorizon())
FdW=math.min(BLk,mDi(XZS,Avi))
end
if eB4.lethal and FdW<(Lf2.busy and 20 or math.max(Dcu,50))then return 900,Lf2 end
local vFC=Dcu*(eB4.vision/60)
local cvk=FdW<vFC and(vFC-FdW)/vFC*400 or 0
if Lf2.busy then cvk*=0.15 end
if(Lf2.chasing or Lf2.sees)and not Lf2.busy and FdW<vFC+15 then cvk=math.max(cvk,300)end
if cvk>d8u then d8u,QBI=cvk,Lf2 end
end
end
return d8u,QBI
end

local T3c=rkB()
local function lbO(m5l,PFY)
local YBy=T3c[m5l]
if YBy and os.clock()-YBy.at<4 then return YBy.len end
local r0j=Rlc()
local KfC=r0j and mDi(PFY,r0j.Position)or math.huge


local PVs
if r0j and Iuo.thinkDepth()>=2 and n5z and n5z.room==MAP()then
local kc9=Iuo.noPfs
Iuo.noPfs=true
PVs=KIa(PFY)
Iuo.noPfs=kc9
end
if PVs then
KfC=0
local yy8=r0j.Position
for O2v,XKV in ipairs(PVs)do KfC+=mDi(yy8,XKV.Position)yy8=XKV.Position end
KfC+=mDi(yy8,PFY)
else
KfC*=1.35
end
T3c[m5l]={at=os.clock(),len=KfC}
return KfC
end



local function WzX(gbI)
local Kqq,EJl=DLv(gbI,"CurrentAmount"),DLv(gbI,"RequiredAmount")
return(Kqq and EJl and EJl>0)and Kqq/EJl or 0
end
local function zSi()
local oNC=workspace:FindFirstChild("Elevators")
local kqE=oNC and oNC:FindFirstChild("Elevator")
local O9z=kqE and kqE:FindFirstChild("Base")
if not O9z then return nil end
local FUj,Hmy=nil,100
for vCr,f34 in ipairs(b4T())do
local oEl=oIy(f34)
if oEl and DLv(f34,"Completed")==false then
local XwO=mDi(oEl.Position,O9z.Position)
if XwO<Hmy then FUj,Hmy=f34,XwO end
end
end
return FUj
end
local function mkm()
return(nZX("RequiredGenerators")or 0)-(nZX("GeneratorsCompleted")or 0)
end
local function om3(ohD)
local b0W,IOr={},os.clock()
for YR2,mZq in ipairs(b4T())do
if DLv(mZq,"Completed")==false and select(2,BKx(mZq))~=nil and(ohD or IOr>(GDQ[mZq]or 0))and not X5V(mZq)then
b0W[#b0W+1]=mZq
end
end
return b0W
end

function Iuo.machineStyle()
local C0u=Iuo.toonStyle()
local YA6=math.max(1,kbR.runSpeed())
local ZR4=math.clamp((tonumber(eOu("CurrentStamina"))or 100)/150,0,1)
local nD3=DTR(zLt())
local lEb=math.clamp(24/YA6,0.65,1.65)
local VLJ=workspace:FindFirstChild("Elevators")
local Td5=VLJ and VLJ:FindFirstChild("Elevator")
local wmQ=Td5 and Td5:FindFirstChild("Base")
local Alc=wmQ and wmQ.Position
local RO1=C0u.wide or(C0u.blackout and nZX("BlackOut"))or(C0u.lowHeart and P0H()and P0H().Health<=2)
local N94=nNw()
local ZCx=#N94
local M8e=Sev(zLt())*(C0u.quiet and 1.35 or 1)
return function(Tfb,dC4,lUz,mqN,jcO,y3o)
local Tfo={route=lUz*lEb,threat=mqN*M8e,crowd=y3o<25 and 600 or 0}
local VWV=C0u.fresh or 0
if C0u.groupWork and ZCx==0 then VWV*=0.45 end
Tfo.progress=(VWV-60)*jcO-(C0u.untouched and jcO==0 and 32 or 0)
if Alc then
local pwa=math.min(mDi(Alc,dC4),180)
Tfo.home=pwa*(C0u.home or 0)
if RO1 and ZCx>0 and ZR4>0.4 then Tfo.range=-pwa*0.22 end
end
if C0u.reach then
for AUJ,tOO in ipairs(N94)do
if mDi(dC4,tOO.pos)<=C0u.reach then Tfo.support=-26;break end
end
end
local HgK=tostring(Tfb:GetAttribute("MinigameType")or""):lower()
if HgK:find("treadmill",1,true)then
Tfo.fit=math.clamp((nD3-1)*32+(24-YA6)*3+(0.5-ZR4)*35,-55,55)
-(C0u.runner and 24 or 0)
else
Tfo.fit=-math.clamp(nD3-1,-1,1)*24*(1-jcO)
end
local RhM=0
for FCZ,qHT in pairs(Tfo)do RhM+=qHT end
return RhM,Tfo
end,C0u
end

function Iuo.machineReason(AdG,JF5)
if not JF5 then return"Only available machine"end
local wGX,zYI="Equally ranked machines",0
for u1I,Kqa in ipairs({
{"route","Shorter route"},{"threat","Less Twisted exposure"},{"crowd","Less crowded"},
{"progress",AdG.progress<0 and"Progress advantage"or"Fresh machine bonus"},
{"home","Closer to elevator"},{"range","Covers more of the floor"},
{"support","In support range"},{"fit","Better fit for Toon stats"},
{"reserve","Saving elevator machine"},
})do
local IYw=(JF5[Kqa[1]]or 0)-(AdG[Kqa[1]]or 0)
if IYw>zYI then wGX,zYI=Kqa[2],IYw end
end
return wGX
end
local function j2O()
local qpK=Rlc()
if not qpK then return nil end
local DYq,f8P,Y6Q,GX0=nil,math.huge,0,nil


local UwD=om3()
if#UwD==0 then UwD=om3(true)end
local POL=Iuo.soloReady()
local kNE=rfQ.PlayMode=="Survivalist"and 180 or 300
local Gmw=not POL and zSi()or nil
local I5L,GWr=Iuo.machineStyle()
local GdK,zas,aKN=nil,nil,math.huge
for vwg,rcG in ipairs(UwD)do
local Zwp=oIy(rcG)
if not Zwp then continue end
local rsK=Zwp.Position
local X8c,amu=DrK(rsK)
local jd0,Ypv=DLv(rcG,"CurrentAmount"),DLv(rcG,"RequiredAmount")
local opc=(jd0 and Ypv and Ypv>0)and jd0/Ypv or 0
local baR,w9z=I5L(rcG,rsK,lbO(rcG,rsK),X8c,opc,JJ6(rsK))
if Gmw and rcG==Gmw and mkm()>1 and Iuo.finishElev~=rcG then
w9z.reserve=GWr.prime and 0 or 400
baR=opc>=0.5 and math.huge or baR+w9z.reserve
end
if X8c>=kNE then baR+=10000;w9z.threat+=10000 end
if baR<f8P then
aKN,zas=f8P,GdK
DYq,f8P,Y6Q,GX0,GdK=rcG,baR,X8c,amu,w9z
elseif baR<aKN then
aKN,zas=baR,w9z
end
end


if not DYq and Gmw and table.find(UwD,Gmw)then
local Smu=false
for agL,IGN in ipairs(b4T())do
local Ic4=DLv(IGN,"ActivePlayer")
if IGN~=Gmw and DLv(IGN,"Completed")==false and Ic4~=nil and Ic4~=zLt()then Smu=true break end
end
if Smu or Iuo.primedMachine~=Gmw then Iuo.primedSince=nil end
Iuo.primedMachine=Gmw
if not Smu then Iuo.primedSince=Iuo.primedSince or os.clock()end
if Iuo.primedSince and os.clock()-Iuo.primedSince>6 then
Iuo.finishElev=Gmw
local syF,s1A=DrK(oIy(Gmw).Position)
return Gmw,syF,s1A,"Team needs the primed machine"
end
else
Iuo.primedSince,Iuo.primedMachine=nil,nil
end
return DYq,Y6Q,GX0,DYq and(aKN==f8P and"Equally ranked machines"or Iuo.machineReason(GdK,zas))
end


local function prz(Pmo)
local g2X,ZwY=n5z,Rlc()
if not(g2X and ZwY and g2X.room==MAP())then g2X=hkg()end
if not(g2X and ZwY)then return nil end
local XTn=uGi(g2X)
if not XTn then return nil end
local TaY,qVE
for wip=1,120 do
local ch4,USi=math.random(0,g2X.w-1),math.random(0,g2X.h-1)
local yGi=USi*g2X.w+ch4
if XTn[yGi]then
local lYG=IJa(g2X,yGi)
local R5P=mDi(lYG,Pmo)
if R5P>28 and R5P<55 then
local dZa=aVL(lYG,ZwY,OCa().chaser)
if dZa>-math.huge and(not qVE or dZa>qVE)then TaY,qVE=lYG,dZa end
end
end
end
return TaY
end
local function TKW(UeH,Vpc)
local IWG=oIy(UeH)
if not IWG or not IWG:IsA("BasePart")then return end
local ILb=rfQ.PlayMode=="Survivalist"and 180 or 300

for ktD,Avl in ipairs(om3())do
if Avl~=UeH then
local eGg=oIy(Avl)
if eGg and DrK(eGg.Position)<ILb then
GDQ[UeH]=os.clock()+6
return
end
end
end
local KnT=IWG.Position
D7d="Waiting for "..(Vpc and Vpc.p.name or"Twisted").." to move off"
if not Iuo.soloReady()then
local Yh3=prz(KnT)
local cpT=Rlc()
if Yh3 and cpT and mDi(Yh3,cpT.Position)>6 then qQM(Yh3,4,Z2h)end
end
local PJg=os.clock()+3
while aNY and rfQ.Autoplay and os.clock()<PJg do
if Z2h()or DLv(UeH,"Completed")~=false then return end
if DrK(KnT)<ILb then return end
for q5o,iJ4 in ipairs(om3())do
if iJ4~=UeH then
local Obp=oIy(iJ4)
if Obp and DrK(Obp.Position)<ILb then
GDQ[UeH]=os.clock()+6
return
end
end
end
task.wait(0.2)
end
GDQ[UeH]=os.clock()+8
end



function NCJ.cancelTrip()
local MRP=NCJ.travelTween
NCJ.travelTween=nil
if MRP then pcall(function()MRP:Cancel()end)end
if NCJ.tweenNoclip and not NCJ.hidingInProp then
NCJ.tweenNoclip=false
NCJ.tweenNoclipUntil=os.clock()+1.5
end
if NCJ.releaseNoclip then NCJ.releaseNoclip()end
end



do
local eHr,x3n,zGk,NCL,nWV={},nil,nil,nil,nil
local Un7=OverlapParams.new()
Un7.FilterType=Enum.RaycastFilterType.Include
Un7.RespectCanCollide=true
local csF={ForceZone=1,MonsterBlocker=1,SpawnZones=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local function pHU(Dn8)
for yml,XNq in pairs(eHr[Dn8])do XNq:Destroy()end
eHr[Dn8]=nil
end
function NCJ.clearWalls()
for pn1 in pairs(eHr)do pHU(pn1)end
x3n,zGk,NCL,nWV=nil,nil,nil,nil
end
local qqr=RaycastParams.new()
qqr.FilterType=Enum.RaycastFilterType.Include
qqr.RespectCanCollide=true
local function Nl5(mMy,ea3,Exa,mrv)
if mMy==mrv or not mMy.Anchored or not mMy.CanCollide or csF[mMy.Name]then return false end
if mMy:IsA("WedgePart")or mMy:IsA("CornerWedgePart")or mMy:IsA("Terrain")then return false end

if math.max(mMy.Size.X,mMy.Size.Z)>=40 and mMy.Size.Y<=10 then return false end
local S0K,J2X=mMy.CFrame,mMy.Size*0.5
local ebu=math.abs(S0K.RightVector.Y)*J2X.X+math.abs(S0K.UpVector.Y)*J2X.Y+math.abs(S0K.LookVector.Y)*J2X.Z
local rHI=mMy.Position.Y+ebu
local DcS=mMy.Position.Y-ebu

if rHI<=Exa+1.0 or(math.max(mMy.Size.X,mMy.Size.Z)>=14 and rHI<=ea3.Y+0.5)then return false end

if(rHI-DcS)<=1.6 and rHI<=Exa+1.8 then return false end

if math.abs(S0K.UpVector.Y)>=0.45 and J2X.Y<=2.5 then
local qZb=S0K:PointToObjectSpace(Vector3.new(ea3.X,Exa,ea3.Z))
if math.abs(qZb.X)<=J2X.X+2 and math.abs(qZb.Z)<=J2X.Z+2 and qZb.Y>=J2X.Y-1.2 then
return false
end
end

if DcS>=ea3.Y+3.2 then return false end
return true
end
local function wUE()
local C9O,XAH,tyQ,BZh=zLt(),MAP(),Rlc(),P0H()
local vud=NCJ.tweenNoclip or NCJ.hidingInProp or(NCJ.tweenNoclipUntil and os.clock()<NCJ.tweenNoclipUntil)
if not(aNY and(rfQ.ManualNoclip or vud)and C9O and XAH and tyQ and BZh
and C9O.Parent==JwO()and nZX("FloorActive")and BZh.Health>0)
or NCJ.noclip or tyQ.Anchored or BZh.Sit or(eOu("InElevator")and not vud)then
if x3n then NCJ.clearWalls()end
return
end
local qPa=workspace:FindFirstChild("Borders")
local fnG=workspace:FindFirstChild("Elevators")
if C9O~=x3n or XAH~=zGk or qPa~=NCL or fnG~=nWV then
if C9O~=x3n or XAH~=zGk then NCJ.clearWalls()end
x3n,zGk,NCL,nWV=C9O,XAH,qPa,fnG
local uXe={XAH}
if qPa then uXe[#uXe+1]=qPa end
if fnG then uXe[#uXe+1]=fnG end
Un7.FilterDescendantsInstances=uXe
qqr.FilterDescendantsInstances=uXe
end
local BeY=XAH:FindFirstChild("Monsters")
local EjX=tyQ.Position.Y-(tyQ.Size.Y*0.5+math.max(0,BZh.HipHeight))
local rgu=workspace:Raycast(tyQ.Position,Vector3.new(0,-(tyQ.Size.Y*0.5+math.max(0,BZh.HipHeight)+1.5),0),qqr)
local R6h=rgu and rgu.Instance or nil
local P9c=vud and Vector3.new(20,8,20)or Vector3.new(16,7,16)
local t2z,qIR={},nil
for zPc,DwR in ipairs(workspace:GetPartBoundsInBox(tyQ.CFrame,P9c,Un7))do
if not Nl5(DwR,tyQ.Position,EjX,R6h)or(BeY and DwR:IsDescendantOf(BeY))then continue end
t2z[DwR]=true
local hlM=eHr[DwR]or{}
eHr[DwR]=hlM
qIR=qIR or C9O:GetDescendants()
for Lmw,EC1 in ipairs(qIR)do
if EC1:IsA("BasePart")and not hlM[EC1]then
local gpp=Instance.new("NoCollisionConstraint")
gpp.Part0,gpp.Part1=EC1,DwR
gpp.Parent=EC1
hlM[EC1]=gpp
end
end
for Iw7,NFk in pairs(hlM)do
if not Iw7:IsDescendantOf(C9O)then NFk:Destroy();hlM[Iw7]=nil end
end
end
for vEO in pairs(eHr)do if not t2z[vEO]then pHU(vEO)end end
end
NCJ.refreshWalls=function()
pcall(wUE)
end
SuQ(fV3.Stepped:Connect(function()


local Bf1=NCJ.hidePart
if Bf1 then
local dMq=Rlc()
local PSK=false
if dMq and Bf1.Parent then
local chA,qrh=Bf1.CFrame:PointToObjectSpace(dMq.Position),Bf1.Size*0.5
PSK=math.abs(chA.X)<=qrh.X+1.5 and math.abs(chA.Y)<=qrh.Y+3 and math.abs(chA.Z)<=qrh.Z+1.5
end
if PSK then
NCJ.tweenNoclipUntil=os.clock()+0.5
elseif not NCJ.hidingInProp then
NCJ.hidePart=nil
end
end
local TA2=NCJ.tweenNoclip or NCJ.hidingInProp or(NCJ.tweenNoclipUntil and os.clock()<NCJ.tweenNoclipUntil)
if not(rfQ.ManualNoclip or TA2)then
if x3n then NCJ.clearWalls()end
return
end
local CR0,UJm=pcall(wUE)
if not CR0 then
NCJ.clearWalls()
NCJ.tweenNoclip,NCJ.hidingInProp,NCJ.tweenNoclipUntil=false,false,nil
rfQ.ManualNoclip=false
NCJ.fault("Manual noclip",UJm)
end
end))
end



function NCJ.endNoclip()
local ocv=NCJ.noclip
if not ocv then return end
NCJ.noclip=nil
ocv.connection:Disconnect()
for f0x in pairs(ocv.parts)do
if f0x.Parent then f0x.CanCollide=true end
end
end
function NCJ.startNoclip(Ni3,N7G)
if NCJ.noclip then NCJ.noclip.releaseAt=nil return end
local OvN={parts={},inside=N7G}
NCJ.noclip=OvN
local function IUx()
for kO1,T1p in ipairs(Ni3:GetDescendants())do
if T1p:IsA("BasePart")and T1p.CanCollide then OvN.parts[T1p]=true T1p.CanCollide=false end
end
end
OvN.connection=fV3.Stepped:Connect(function()
if OvN.releaseAt and(os.clock()>OvN.releaseAt or not OvN.inside())then NCJ.endNoclip()return end
IUx()
end)
IUx()
end


function NCJ.releaseNoclip()
local g3p=NCJ.noclip
if not g3p then return end
if not aNY or not rfQ.Noclip then NCJ.endNoclip()return end
g3p.releaseAt=g3p.releaseAt or os.clock()+3
end

function Iuo.soloReady()
if not(aNY and rfQ.Autoplay and rfQ.SoloAuto)then return false,"Solo Auto off"end
local B9h=KDW:GetPlayers()
if#B9h~=1 or B9h[1]~=ZOv then return false,"Multiplayer"end
local kPn,k0g=JwO(),zLt()
if not kPn or not k0g or k0g.Parent~=kPn then return false,"Not on floor"end
local gbM=Iuo.groundOnly
if gbM then
local lq7=nZX("Floor")
if gbM.room==MAP()and(not lq7 or not gbM.number or lq7==gbM.number)then
return false,"Walking only"
end
Iuo.groundOnly=nil
end


return true
end

do
local v4k=Vector3.new(0,1,0)
local eFh=18*0.85
local KEO=3

local function Pbh(C5O,oo5)
local NIa=C5O.Position.Y
local YLf=RaycastParams.new()
YLf.FilterType=Enum.RaycastFilterType.Exclude
YLf.FilterDescendantsInstances={C5O.Parent}
YLf.RespectCanCollide=true
local VLi=P0H()
local URS=VLi and(C5O.Size.Y*0.5+math.max(0,VLi.HipHeight))or 3

local zJv=math.max(NIa,oo5.Y)+10
local OVB=workspace:Raycast(Vector3.new(oo5.X,zJv,oo5.Z),-v4k*32,YLf)
if OVB and OVB.Normal.Y>=0.7 then
return OVB.Position.Y+URS+0.1
end
if math.abs(oo5.Y-NIa)<=1.2 then return NIa end
return oo5.Y
end

local function DzZ(E8U,IFh,IF6,Ixw)
local yNV=E8U.Position
if Ixw and IF6 and(yNV-IF6).Magnitude<=Ixw.MaxActivationDistance then
return nil,"Already in range"
end
local vZG=Vector3.new(IFh.X,Pbh(E8U,IFh),IFh.Z)
if Ixw and IF6 and(vZG-IF6).Magnitude>Ixw.MaxActivationDistance then
local CnI=S6h(IF6-vZG)
if CnI.Magnitude>0.1 then
local d4A=math.min(CnI.Magnitude,math.max(0,(vZG-IF6).Magnitude-Ixw.MaxActivationDistance+1.5))
vZG=vZG+CnI.Unit*d4A
end
end
if(yNV-vZG).Magnitude<=1 then return nil,"Already in range"end
if Iuo.handBlocked(yNV,vZG,2)or xGw(vZG)then return nil,"Hazard on path"end

local LBt=vZG-yNV
local DQ9=LBt.X*LBt.X+LBt.Z*LBt.Z
local SvY
for vfb,UfW in ipairs(OCa().list)do
if not UfW.recalled and not lsY(UfW.m,UfW.p)then
local xlS=DQ9>0 and math.clamp(((UfW.pos.X-yNV.X)*LBt.X+(UfW.pos.Z-yNV.Z)*LBt.Z)/DQ9,0,1)or 0
local wbx=yNV+LBt*xlS
if math.abs(UfW.pos.Y-wbx.Y)<9 and mDi(UfW.pos,wbx)<15 then
SvY=UfW
break
end
end
end
if SvY then
local sbd=S6h(LBt)
if sbd.Magnitude>1 then
local sUy=Vector3.new(-sbd.Unit.Z,0,sbd.Unit.X)
local KSF=(yNV.Y+vZG.Y)*0.5
local C01,qXa=nil,-1
for Azx,Njm in ipairs({1,-1})do
for xLA,BeS in ipairs({22,32})do
local v5K=Vector3.new(SvY.pos.X,KSF,SvY.pos.Z)+sUy*(Njm*BeS)
if not Iuo.handBlocked(yNV,v5K,2)and not Iuo.handBlocked(v5K,vZG,2)and not xGw(v5K)and not Iuo.inElevator(v5K,6)then
local PID=lvh(v5K)
if PID>16 and PID>qXa then
C01,qXa=v5K,PID
end
end
end
end
if C01 then
return{C01,vZG},nil,function(O1N,RYF)return not Iuo.handBlocked(O1N,RYF,2)end
end
end
return nil,"Twisted on path"
end
return{vZG},nil,function(S78,JIQ)return not Iuo.handBlocked(S78,JIQ,2)end
end

local function K8J(by6,ESa,VJF,Yd3,Nop,lTE,HVz)
local dUW=by6.Position
local WDh=ESa.Health
WER()
wPf(false)
D7d="Solo Auto · "..Nop
NCJ.tweenNoclip=true
NCJ.tweenNoclipUntil=nil
if NCJ.refreshWalls then NCJ.refreshWalls()end
local function fy5(dlU,b59,rXD)
local w84,dYl=by6.Position,Yd3[b59]
Iuo.travelFailure=("%s · %s · leg %d/%d · horizontal %.1f, vertical %+.1f"):format(
Nop,dlU,b59,#Yd3,mDi(w84,dYl),w84.Y-dYl.Y)
return rXD and"recover"or"stalled",dlU
end
for x2L,F60 in ipairs(Yd3)do
if lTE()then return"stop"end
if not Iuo.soloReady()then return"walk"end
if not HVz and(DrK(F60)>=300 or xGw(F60)or Z2h())then return"stop"end
if Iuo.handBlocked(by6.Position,F60,2)then return fy5("Hand on path",x2L)end
local qon=by6.Position
local lnw=(F60-qon).Magnitude
local dL4=mDi(qon,F60)
local VW3=math.abs(F60.Y-qon.Y)
local BuX=VW3>0.5
local to6=math.max(0.05,dL4/eFh,VW3>0.3 and(VW3/KEO)or 0)
local fRS=math.min(dUW.Y,qon.Y,F60.Y)-4.0
local IE1=BuX and 0.25 or 0.4
local otf=BuX and 1.1 or 0.7
if NCJ.refreshWalls then NCJ.refreshWalls()end
local wtM=XCi:Create(by6,TweenInfo.new(to6,Enum.EasingStyle.Linear),
{CFrame=CFrame.new(F60)*by6.CFrame.Rotation})
NCJ.travelTween=wtM
Iuo.lastTweenAt=os.clock()
local kiG=Iuo.lastTweenAt
local on0=kiG+to6+0.85
wtM:Play()
while true do
fV3.Heartbeat:Wait()
Iuo.lastTweenAt=os.clock()
if NCJ.travelTween~=wtM or lTE()then return"stop"end
if not Iuo.soloReady()then return"walk"end

by6.AssemblyLinearVelocity=Vector3.zero
local HyR,SSJ=by6.Position,wtM.PlaybackState
if HyR.Y<fRS then
return fy5("Height lost",x2L,true)
end
if not HVz and ESa.Health<WDh then return fy5("Hit during travel",x2L,true)end
if Iuo.handBlocked(HyR,F60,2)or(not HVz and Z2h())then return"stop"end
local a6b=(F60-HyR).Magnitude
local wdZ=os.clock()
if a6b<lnw-IE1 then lnw,kiG=a6b,wdZ end
if SSJ==Enum.PlaybackState.Completed then
if a6b>2.2 then return fy5("Missed waypoint",x2L)end
break
end
if SSJ==Enum.PlaybackState.Cancelled then return fy5("Tween cancelled",x2L)end
if wdZ>on0 then return fy5("Travel timeout",x2L)end
if wdZ-kiG>otf then return fy5("No progress",x2L)end
end
NCJ.travelTween=nil
end
return"done",nil
end

local function ag6(Tpx,KRA,MmF,iX1,gSS)
local ify,JMR,RIQ=Rlc(),P0H(),MAP()
if not ify or not JMR or not RIQ or ify.Anchored or JMR.Sit or JMR.WalkSpeed<=0 then return"walk","Movement locked"end
local function Ez5()
return iX1()or MAP()~=RIQ or Rlc()~=ify or not nZX("FloorActive")
or ify.Anchored or JMR.Sit or JMR.WalkSpeed<=0 or SBy()or Ye2()
or NCJ.input:GetFocusedTextBox()or not KRA.Parent or not MmF.Enabled
end
if Ez5()or Z2h()then return"stop"end
local CsC=YkP(KRA)
if not CsC then return"stop"end
if JMR.FloorMaterial==Enum.Material.Air then return"walk","Not grounded"end
local uI6=ify.Position
local grh,ZYH=DzZ(ify,Tpx,CsC,MmF)
if Ez5()or Z2h()then return"stop"end
if not grh then return"walk",ZYH end
if(uI6-ify.Position).Magnitude>1.2 then return"walk","Start moved"end
local Qih=grh[#grh]
local TaW=JMR.Health
local mdi,jak=K8J(ify,JMR,RIQ,grh,gSS,Ez5,false)
if mdi~="done"then return mdi,jak end
task.wait(0.1)
if Ez5()then return"stop"end
if ify.Position.Y<math.min(uI6.Y,Qih.Y)-4.0 then return"recover","Height lost"end
if JMR.Health<TaW then return"recover","Hit during travel"end
if Z2h()then return"stop"end
if(ify.Position-Qih).Magnitude>3 then return"stalled","Position shifted"end
local cuN=YkP(KRA)
if not cuN or(ify.Position-cuN).Magnitude>MmF.MaxActivationDistance then return"walk","Final approach"end
return"arrived"
end

function Iuo.soloTrip(An2,Q8c,tR0,OBH,HG7)
local mfN,zbg=Iuo.soloReady()
if not mfN then return"walk",zbg end
if os.clock()<(Iuo.retryTravelAt or 0)then return"walk","Tween cooldown"end
local QW0,G81,Dyl=pcall(ag6,An2,Q8c,tR0,OBH,HG7 or"To machine")
NCJ.cancelTrip()
if QW0 and G81=="recover"then

Iuo.retryTravelAt=os.clock()+2.5
WER()
wPf(false)
mrG.out=nil
return"stop",Dyl
end
if not QW0 or G81=="stalled"then
Iuo.retryTravelAt=os.clock()+2.5
if not QW0 then NCJ.fault("Solo Auto",G81)end
return"walk",QW0 and Dyl or"Tween error"
end
if G81=="walk"and not Dyl then
local nr0,wrD=Iuo.soloReady()
Dyl=wrD or"Mode changed"
end
return G81,Dyl
end


function Iuo.soloTweenPoint(gPv,axw,f5L,YCW,tey)
local S5j,fEf=Iuo.soloReady()
if not S5j then return"walk",fEf end
local MVC,TmL,NEu=Rlc(),P0H(),MAP()
if not MVC or not TmL or not NEu or MVC.Anchored or TmL.Sit or TmL.WalkSpeed<=0 then return"walk","Movement locked"end


local MlE=tey and gPv or Vector3.new(gPv.X,Pbh(MVC,gPv),gPv.Z)
if(MVC.Position-MlE).Magnitude<=1.5 then return"arrived"end
local function oT5()
return(axw and axw())or MAP()~=NEu or Rlc()~=MVC or not nZX("FloorActive")
or MVC.Anchored or TmL.Sit or TmL.WalkSpeed<=0 or Ye2()
end
if oT5()then return"stop"end
local vIk,Vtr,V4U=pcall(K8J,MVC,TmL,NEu,{MlE},f5L or"Tweening",oT5,YCW==true)
NCJ.cancelTrip()
if not vIk then
Iuo.retryTravelAt=os.clock()+2.5
NCJ.fault("Solo Auto",Vtr)
return"walk","Tween error"
end
return Vtr=="done"and"arrived"or Vtr,V4U
end



local function nid(ujl,K1Q,oT7)
local LO8=MAP()
if not LO8 then return nil end
local tEG=ujl.Position
local UcG=K1Q and bbZ(K1Q.m)or nil
local CQC=RaycastParams.new()
CQC.FilterType=Enum.RaycastFilterType.Exclude
CQC.FilterDescendantsInstances={ujl.Parent}
CQC.RespectCanCollide=true
local LBE=LO8:FindFirstChild("Monsters")
local BBX={ForceZone=1,MonsterBlocker=1,SpawnZones=1,NoClip_Collider=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local NL5,Xmp=nil,-math.huge

local function TFN(qFU,h6H,eMN,Bnk)
local Khe=mDi(tEG,qFU)
if Khe<10 or Khe>60 then return end
if Iuo.handNear(qFU,4)or Iuo.handBlocked(tEG,qFU,2)or xGw(qFU)or Iuo.inElevator(qFU,10)then return end
local iG8=math.huge
for lml,ccp in ipairs(oT7)do
if not ccp.recalled and not lsY(ccp.m,ccp.p)then
iG8=math.min(iG8,mDi(qFU,ccp.pos))
end
end
if iG8<(h6H and 14 or 22)then return end
if not h6H then
local Lb0=workspace:Raycast(qFU+Vector3.new(0,2,0),Vector3.new(0,-14,0),CQC)
if not Lb0 then return end
end
local mkb=(UcG~=nil)and Buu(qFU+Vector3.new(0,1.5,0),UcG)
local Yte=Buu(tEG+Vector3.new(0,1.5,0),qFU+Vector3.new(0,1.5,0))
if not h6H and not mkb and not Yte and iG8<34 then return end
local BU8=math.min(iG8,65)*1.6
+(mkb and 70 or 0)
+(Yte and 40 or 0)
+(eMN or 0)
-math.abs(Khe-34)*0.45
if BU8>Xmp then
Xmp=BU8
NL5={pos=qFU,isProp=h6H,part=Bnk}
end
end


for poY,Zlf in ipairs(LO8:GetDescendants())do
if Zlf:IsA("BasePart")and Zlf.Anchored and Zlf.CanCollide and not BBX[Zlf.Name]
and not Zlf:IsA("WedgePart")and not Zlf:IsA("CornerWedgePart")
and not(LBE and Zlf:IsDescendantOf(LBE))then
local n7o,VVY,vCF=Zlf.Size.X,Zlf.Size.Y,Zlf.Size.Z
local FSL,PRq=math.min(n7o,vCF),math.max(n7o,vCF)
if FSL>=6.5 and PRq<=28 and VVY>=4 and VVY<=24 then
local Ysu=Zlf.Position.Y-VVY*0.5
local q61=Zlf.Position.Y+VVY*0.5
if Ysu<=tEG.Y+0.5 and q61>=tEG.Y+2.2 then
local xtu=Vector3.new(Zlf.Position.X,tEG.Y,Zlf.Position.Z)
TFN(xtu,true,55+math.min(FSL,16)*3,Zlf)
end
end
end
end


for TDB,qHV in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local alj=LO8:FindFirstChild(qHV)
for TEC,FwV in ipairs(alj and alj:GetChildren()or{})do
local D1J=YkP(FwV)
if D1J then TFN(Vector3.new(D1J.X,tEG.Y,D1J.Z),false,0)end
end
end

for q2q=0,15 do
local YHz=q2q*math.pi/8
local lkJ,eDL=math.cos(YHz),math.sin(YHz)
for ABo,Z4W in ipairs({26,42})do
TFN(Vector3.new(tEG.X+lkJ*Z4W,tEG.Y,tEG.Z+eDL*Z4W),false,0)
end
end
return NL5
end

function Iuo.soloFlee()
local iBl,xTh=Rlc(),P0H()
if not(iBl and xTh and xTh.Health>0)then return false end
local fC8=OCa()
local Bhl=fC8.chaser or HUi(fC8)
if not Bhl then
for vP1,inc in ipairs(fC8.list)do
if not inc.recalled and not inc.busy and not lsY(inc.m,inc.p)and(not Bhl or inc.d<Bhl.d)then Bhl=inc end
end
end
if not Bhl then return false end
local FA5=os.clock()
while aNY and rfQ.Autoplay and Iuo.soloReady()and os.clock()-FA5<12 do
iBl,xTh=Rlc(),P0H()
if not(iBl and xTh and xTh.Health>0)or not nZX("FloorActive")or(eOu("InElevator")and I40())then break end
if Ye2()then task.wait(0.05)continue end
local UhZ=OCa()
local E4p=UhZ.chaser or HUi(UhZ)or Bhl
if not UhZ.chaser and not UhZ.seen and UhZ.nearest>math.max(rfQ.FleeRange,28)and not Z2h()then break end
if I40()and(not UhZ.chaser or UhZ.chaseD>20 or os.clock()-FA5>2.5)then break end
local lVq=nid(iBl,E4p,UhZ.list)
if not lVq then return false end
local nHW=lVq.isProp and"Hiding in object"or"Phasing through wall"
NCJ.hidingInProp=lVq.isProp
NCJ.hidePart=lVq.part or NCJ.hidePart
local SKP=Iuo.soloTweenPoint(lVq.pos,function()
return not aNY or not rfQ.Autoplay or not nZX("FloorActive")or(eOu("InElevator")and I40())
end,nHW,true,true)
if SKP~="arrived"then
NCJ.hidingInProp=false
task.wait(0.08)
continue
end

if lVq.isProp then
NCJ.tweenNoclip=true
NCJ.hidingInProp=true
D7d="Solo Auto · Safe in object"
else
D7d="Solo Auto · Lost Twisted"
end
local ExX=os.clock()+3.5
local ej8=0
while aNY and rfQ.Autoplay and Iuo.soloReady()and os.clock()<ExX do
iBl=Rlc()
if not iBl or not nZX("FloorActive")or(eOu("InElevator")and I40())or Ye2()then break end
if I40()then break end
local G03=OCa()
if G03.nearest<(lVq.isProp and 11 or 16)then break end
if not G03.chaser and not G03.seen and G03.nearest>22 then
ej8+=0.1
if ej8>=0.7 then
NCJ.hidingInProp=false
NCJ.tweenNoclip=false
NCJ.tweenNoclipUntil=os.clock()+2.0
return true
end
else
ej8=0
end
task.wait(0.1)
end
NCJ.hidingInProp=false
NCJ.tweenNoclip=false
NCJ.tweenNoclipUntil=os.clock()+2.0
end
NCJ.hidingInProp=false
NCJ.tweenNoclip=false
NCJ.tweenNoclipUntil=os.clock()+1.8
return true
end
end

function Iuo.approachPrompt(JUJ,WjW,jaM,z7W,A9O,KDH,A7R)
local wub,WC2
local rWQ=D7d
while aNY and rfQ.Autoplay and not z7W()do
local dqQ
wub,dqQ=Iuo.soloTrip(JUJ,WjW,jaM,z7W,A9O)
if wub=="stop"or z7W()then return false,"stop"end
if wub=="arrived"then
WC2=true
break
end
D7d=(rfQ.SoloAuto and dqQ and dqQ~="Multiplayer")and("Walk · "..dqQ)or rWQ
local rvH,Hms=false,os.clock()
local Nhu=Rlc()
local BXH=Nhu and Nhu.Position
local SD1=dqQ=="Elevator exit"and 18 or 12
WC2=qQM(JUJ,KDH,function()
if z7W()then return true end
local aQw=Rlc()
if not(aQw and Iuo.soloReady())then return false end
local SDZ=os.clock()
if mDi(JUJ,aQw.Position)>10 and SDZ>=(Iuo.retryTravelAt or 0)then

if SDZ-math.max(Iuo.lastTweenAt or 0,Hms)>=2.5 then
rvH=true
elseif BXH and mDi(BXH,aQw.Position)>=SD1 and(dqQ=="Elevator exit"or dqQ=="Twisted on path"or dqQ=="Not grounded")then
rvH=true
end
end
return rvH
end,A7R)
if not rvH then break end
end
return WC2,wub
end

local vlF=function()end
local function NgO(Z4o)
D7d="Walking to generator"
local nb9,X56=BKx(Z4o)
if not X56 then GDQ[Z4o]=os.clock()+15 return end
local sRq=NCJ.generation
local function X4Y()
return aNY and rfQ.Autoplay and sRq==NCJ.generation and Z4o.Parent and X56.Parent and be1()
end
local NUh=Z4o:FindFirstChild("TeleportPositions")
local wDc=nb9.Name:match("^Prompt(%d*)$")or""
local Bj9=NUh and NUh:FindFirstChild("TeleportPosition"..wDc)
local OMs=Bj9 and Bj9:IsA("BasePart")and Bj9.Position or nb9.Position
local function TtW()
return not X4Y()or I40()or DLv(Z4o,"Completed")~=false
end
local function KuX()
if TtW()or Iuo.departureSeconds()then return true end
return Z2h()or X5V(Z4o)or Iuo.gifts.pressing()
end
local A1F,bd6=Iuo.approachPrompt(OMs,nb9,X56,KuX,"To machine",2.5,9)
if bd6=="stop"then return end
if TtW()then return end
if not A1F or X5V(Z4o)then
if not Z2h()and not X5V(Z4o)and not Iuo.gifts.pressing()then GDQ[Z4o]=os.clock()+12 end
return
end

local LFW=nb9.Position
if bd6~="arrived"then kpR({{Position=LFW}})end
local K9B=os.clock()+2.5
while X4Y()and os.clock()<K9B and Iuo.points and Iuo.stuck<0.35 do
local gb2=Rlc()
if not gb2 or mDi(LFW,gb2.Position)<=3 then break end
if TtW()or Z2h()or X5V(Z4o)then WER()return end
task.wait(0.03)
end
WER()
for ODs=1,4 do
if TtW()or X5V(Z4o)then return end
if Z2h()then return end
task.wait(0.12+math.random()*0.12)
local wlI=Rlc()
if TtW()or not X56.Enabled or not X56:IsDescendantOf(Z4o)or not wlI
or(wlI.Position-nb9.Position).Magnitude>X56.MaxActivationDistance
or X5V(Z4o)or DLv(Z4o,"Completed")or Z2h()then
if not Z2h()and not TtW()and not X5V(Z4o)then GDQ[Z4o]=os.clock()+5 end
return
end
Iuo.interacting=true
Irs(X56.HoldDuration)
Iuo.interacting=false
task.wait(0.45)
if not X4Y()then return end
if zEF(Z4o)then break end
if Z2h()then return end
end
if not zEF(Z4o)then
GDQ[Z4o]=os.clock()+8
HzC="Machine prompt didn't take"
return
end
D7d="Fixing generator"
local Jir=0
while aNY and rfQ.Autoplay and Z4o.Parent and DLv(Z4o,"Completed")==false and zEF(Z4o)do
if os.clock()>=Jir then
Jir=os.clock()+0.1
pcall(vlF,Z4o)
local K8o=OCa()
local tyO=Rlc()and Rlc().Position or Vector3.zero
local d4O=(K8o.chaser and"chased by "..K8o.chaser.p.name)or(xGw(tyO)and"inside a zone")or nil
local f5I=d4O~=nil
if not f5I then
local qSF=rfQ.FleeRange+(rfQ.PlayMode=="Survivalist"and 12 or 0)+(Iuo.isIced()and 10 or 0)
for Zw6,RhK in ipairs(K8o.list)do


local nWD=RhK.busy and(RhK.d<=12 or(RhK.d<=math.min(24,qSF)and RhK.approach>14))
if not lsY(RhK.m,RhK.p)and(not RhK.busy or nWD)then


local gxL=math.max(0,RhK.d-RhK.p.instant)/math.max(RhK.speed,6)
if RhK.p.lethal and RhK.d<math.max(qSF,35)then f5I,d4O=true,RhK.p.name.." (lethal) near"end
if RhK.sees and RhK.d<=math.max(qSF,RhK.p.instant*fpm()+6)then f5I,d4O=true,RhK.p.name.." sees us"end
if RhK.approach>4 and RhK.d<qSF*1.15 and(gxL<2.5 or RhK.d<qSF)then f5I,d4O=true,("%s coming (%d st)"):format(RhK.p.name,RhK.d)end
local YSD=math.min(qSF,RhK.p.instant*fpm()+4)
if RhK.d<YSD then f5I,d4O=true,("%s too close (%d st)"):format(RhK.p.name,RhK.d)
elseif RhK.d<qSF then
local Wqo=S6h(RhK.m:GetPivot().LookVector)
local xL5=S6h(tyO-RhK.pos)
if xL5.Magnitude<0.1 or Wqo.Magnitude<0.1 or Wqo.Unit:Dot(xL5.Unit)>=(RhK.p.los or 0.2)then
f5I,d4O=true,("%s facing us (%d st)"):format(RhK.p.name,RhK.d)
end
end
end
end

local RWx,HrU=DLv(Z4o,"CurrentAmount"),DLv(Z4o,"RequiredAmount")
local SzS=(RWx and HrU and HrU>0)and RWx/HrU or 0
if f5I and SzS>0.88 and K8o.nearest>22 then f5I=false end

if not f5I and not Iuo.soloReady()and SzS>=0.9 and mkm()>1 and Z4o==zSi()and Iuo.finishElev~=Z4o then
f5I=true
HzC="Left the elevator machine primed"
end
end
if not f5I and Iuo.glistenNeeds()then f5I,d4O=true,"Glisten needs company"end
if not f5I and WzX(Z4o)<0.8 and Iuo.gifts.pressing()then f5I,d4O=true,"Cheer is low"end
if f5I or(emw(Z4o)and#om3()>0)then
HzC="Left machine: "..(f5I and tostring(d4O or"primed")or"yielded to a stronger toon")
if f5I and d4O and d4O~="Glisten needs company"and d4O~="Cheer is low"then Iuo.leaveFleeUntil=os.clock()+2.5 end
D7d="Leaving generator"
xXM()
return
end
end
task.wait()
end
if aNY and rfQ.Autoplay and NCJ.generation==sRq and DLv(Z4o,"Completed")==true then
if Iuo.gifts and Iuo.gifts.onMachineDone then Iuo.gifts.onMachineDone()end
if Iuo.grind and Iuo.grind.onMachineDone then Iuo.grind.onMachineDone()end
NCJ.react("proud","Another machine! Roll the credits.")
end
end


local R2w=rkB()

function Iuo.nearSatchel(cKl)
for Ue2,KVc in ipairs(UWc:GetTagged("CoalSatchelPrompt"))do
local zn2=KVc.Parent and KVc:IsDescendantOf(workspace)and YkP(KVc.Parent)
if zn2 and mDi(zn2,cKl)<9 then return true end
end
return false
end
local Bso={
Tape=true,ResearchCapsule=true,ExperimentCapsule=true,
Ichor=true,IchorPickup=true,IchorCapsule=true,
Ornament=true,OrnamentCollectibleItem=true,
}
local UYW={"Ornament","ResearchCapsule","ExperimentCapsule","IchorPickup","Ichor","IchorCapsule"}
local function hcG(VGU)
local QFw=VGU.Name
if QFw=="Ornament"or QFw=="OrnamentCollectibleItem"or QFw=="Ichor"or QFw=="IchorPickup"
or QFw=="IchorCapsule"or QFw=="ResearchCapsule"or QFw=="ExperimentCapsule"then
return true
end
return false
end
local qYC={
HealthKit=100,Bandage=90,SmokeBomb=85,EjectButton=80,
Valve=75,JumperCable=72,ChristmasCookie=70,ChocolateBox=65,
ProteinBar=60,PopBottle=55,Instructions=50,Stopwatch=48,
StealthCandy=45,SpeedCandy=42,ExtractionSpeedCandy=40,Chocolate=38,
SkillCheckCandy=35,Jawbreaker=30,BonBon=25,Pop=20,
Gumball=15,StaminaCandy=10,
}
local function x0b(hKx)
local vrX=qYC[hKx]
if not vrX then return nil end
local wZv,m1t=nil,math.huge
for mFS,s6E in pairs(V5s())do
local WWz=s6E and qYC[s6E]
if mFS<=3 and WWz and WWz<50 and WWz<vrX and WWz<m1t then
wZv,m1t=mFS,WWz
end
end
return wZv
end
local tI3=function()return false end
local function fTH()
local Wiv,J0T=MAP(),Rlc()
if not(Wiv and J0T)then return nil end
local Qi5=Wiv:FindFirstChild("Items")
local Y1U=Wiv:FindFirstChild("HolidayPickups")
local AfB=0
for Nhl=1,3 do if not V5s()[Nhl]then AfB+=1 end end
local kOt,Rnt=Iuo.toonStyle()
local jC2=Iuo.lootTypes[kOt.loot]
local EKC,D5T=nil,math.huge
local Xl5=os.clock()

local whJ=0
for QxE,c2s in pairs(V5s())do if c2s=="HealthKit"then whJ+=1 end end
local FM7=false
for fbH,TCL in ipairs(KDW:GetPlayers())do
if TCL~=ZOv and TCL.Character and TCL.Character:GetAttribute("ToonName")=="Sprout"then FM7=true break end
end
local LeX,yyA={},{}
local function jim(xee)
if xee and not yyA[xee]and xee.Parent and xee:IsDescendantOf(workspace)then
yyA[xee]=true
LeX[#LeX+1]=xee
end
end
for b9s,RJM in ipairs(Qi5 and Qi5:GetChildren()or{})do jim(RJM)end
for uuf,bEM in ipairs(Y1U and Y1U:GetChildren()or{})do jim(bEM)end
for cHY,WDs in ipairs(UYW)do
for jLS,w1R in ipairs(UWc:GetTagged(WDs))do
if w1R:IsDescendantOf(Wiv)then jim(w1R)end
end
end
local EBX={
SpeedCandy=true,ExtractionSpeedCandy=true,SkillCheckCandy=true,
Valve=true,JumperCable=true,Instructions=true,Stopwatch=true,
BonBon=true,Pop=true,PopBottle=true,
Chocolate=true,ChocolateBox=true,ProteinBar=true,
}
local Aoe=rfQ.PlayMode=="AbsoluteGrind"
if Aoe and I40()then return nil end
local qYj=tonumber(nZX("Floor"))or 1
local JX0=P0H()and P0H().Health or 3
for Bvy,i5a in ipairs(LeX)do
local XPg=(Y1U~=nil and i5a.Parent==Y1U)or i5a.Name=="Ornament"or i5a.Name=="OrnamentCollectibleItem"
local aWt=i5a.Name=="ResearchCapsule"or i5a.Name=="ExperimentCapsule"or i5a.Name=="Ichor"or i5a.Name=="IchorPickup"or i5a.Name=="IchorCapsule"
local tgE=Bso[i5a.Name]==true or hcG(i5a)
local YDq=i5a.Name=="HealthKit"or i5a.Name=="Bandage"

if Aoe then
local uRb=YDq and JX0<=1 and qYj>=10
if not aWt and not EBX[i5a.Name]and not uRb then continue end
end


local IF4=AfB==0 and rfQ.UseItems and x0b(i5a.Name)~=nil
local m3d=tgE or AfB>0 or IF4
local Txv=R2w[i5a]
local K8u=not Txv or(type(Txv)=="number"and Xl5>=Txv)

if(XPg or(m3d and(rfQ.WantedItems[i5a.Name]or tgE)))and K8u and not(FM7 and Rnt~="Sprout"and i5a.Name=="Tape")and not(whJ>=2 and i5a.Name=="HealthKit")then
local cz4=YkP(i5a)
local HJg=cz4 and mDi(cz4,J0T.Position)or math.huge
local bUy=#om3()>0
local Uqy=rfQ.ItemDetour*(kOt.shortDetour and 0.55 or 1)
if Aoe then
Uqy=aWt and 42 or 30
elseif YDq then
Uqy=math.max(Uqy,60)
elseif bUy and not XPg and rfQ.PlayMode~="Survivalist"then
Uqy=math.min(Uqy,rfQ.PlayMode=="Extractor"and 28 or 36)
end
local mRQ=YDq or(rfQ.PlayMode=="Survivalist"and(i5a.Name=="SmokeBomb"or i5a.Name=="EjectButton"or i5a.Name=="PopBottle"))
local J3Y=Aoe and(aWt and 0.45 or 0.55)or nil
local Nv4=HJg*(J3Y or(YDq and 0.35 or(mRQ and 0.4 or(jC2 and jC2[i5a.Name]and 0.45 or(tgE and 0.6 or 1)))))
local X0L=i5a:FindFirstChildWhichIsA("ProximityPrompt",true)~=nil
local ZBy=Iuo.soloReady()or not L1J(cz4,1.05)
if HJg<Uqy and Nv4<D5T and(XPg or tgE or X0L)and DrK(cz4)<250 and ZBy and not Iuo.nearSatchel(cz4)then
EKC,D5T=i5a,Nv4
end
end
end
return EKC
end
local function gpP(O1F)
D7d="Grabbing "..O1F.Name
R2w[O1F]=os.clock()+45
local alw=Bso[O1F.Name]==true or hcG(O1F)
local nlF=O1F:FindFirstChildWhichIsA("ProximityPrompt",true)
local mSV=YkP(O1F)
if not mSV then return end
local pAB=NCJ.generation
if not nlF then

local onX=(O1F.Parent and O1F.Parent.Name=="HolidayPickups")or Bso[O1F.Name]==true
if onX then
qQM(mSV,2,function()
return not aNY or not rfQ.Autoplay or not rfQ.Items or NCJ.generation~=pAB or not O1F.Parent or Z2h()
end)
end
return
end
local function HNq()
return not aNY or not rfQ.Autoplay or not rfQ.Items or NCJ.generation~=pAB
or not O1F.Parent or not nlF:IsDescendantOf(O1F)or not nlF.Enabled or Z2h()
end
if nlF.Parent and Iuo.approachPrompt(mSV,nlF.Parent,nlF,HNq,"To item",math.max(3,nlF.MaxActivationDistance-2))then
if not alw and rfQ.UseItems and not HNq()then
local crX=0
for evf=1,3 do if not V5s()[evf]then crX+=1 end end
if crX==0 and tI3(O1F.Name)then
task.wait(0.2)
end
end
for B92=1,3 do
task.wait(0.15+math.random()*0.15)
if HNq()then break end
local Vr2,Ecz=Rlc(),YkP(nlF.Parent)
if not Vr2 or not Ecz or(Vr2.Position-Ecz).Magnitude>nlF.MaxActivationDistance then break end
Iuo.interacting=true
Irs(nlF.HoldDuration)
Iuo.interacting=false
if Iuo.grind and Iuo.grind.onCapsule and(O1F.Name=="ResearchCapsule"or O1F.Name=="ExperimentCapsule"or O1F.Name=="Ichor"or O1F.Name=="IchorPickup"or O1F.Name=="IchorCapsule")then
Iuo.grind.onCapsule(O1F)
end
task.wait(0.25)
end
end
end

do
local POe=rkB()
NCJ.spawn(function()
while aNY do
task.wait(0.08)
if not(rfQ.Autoplay and rfQ.Items and nZX("FloorActive")and be1())then continue end
if SBy()or Ye2()or Iuo.fleeing or Iuo.interacting
or eOu("InElevator")or NCJ.input:GetFocusedTextBox()
or os.clock()<(ABILITY.holdingUntil or 0)then continue end
local lqM,MwV,nsh=zLt(),MAP(),Rlc()
if not(lqM and lqM.Parent==JwO()and MwV and nsh)then continue end
local A6F=lqM:GetAttribute("ToonName")
local brP=false
if A6F~="Sprout"then
for FFM,Bt2 in ipairs(KDW:GetPlayers())do
if Bt2~=ZOv and Bt2.Character and Bt2.Character:GetAttribute("ToonName")=="Sprout"then brP=true break end
end
end
local HeO=os.clock()
local YSt=NCJ.travelTween~=nil and 0.15 or 0.3
local oJO,LP9=0,0
local y89=V5s()
for lHs=1,3 do
if not y89[lHs]then oJO+=1
elseif y89[lHs]=="HealthKit"then LP9+=1 end
end
local keb,se6,xFE=nil,nil,math.huge
local function XqQ(fYQ)
if not(fYQ and fYQ.Parent and fYQ:IsDescendantOf(workspace))then return end
local WjJ=Bso[fYQ.Name]==true or hcG(fYQ)
local vIN=not WjJ and oJO>0 and(rfQ.WantedItems[fYQ.Name]or fYQ.Name=="HealthKit"or fYQ.Name=="Bandage")
if not WjJ and not vIN then return end
if vIN and fYQ.Name=="HealthKit"and LP9>=2 then return end
if brP and fYQ.Name=="Tape"then return end
if POe[fYQ]and HeO<POe[fYQ]then return end
local yUW=fYQ:FindFirstChildWhichIsA("ProximityPrompt",true)
if not(yUW and yUW.Enabled)or(tonumber(yUW.HoldDuration)or 0)>YSt then return end
local YJf=YkP(yUW.Parent or fYQ)
if not YJf or Iuo.nearSatchel(YJf)then return end
local bua=(nsh.Position-YJf).Magnitude
if bua<=yUW.MaxActivationDistance and bua<xFE then
keb,se6,xFE=fYQ,yUW,bua
end
end
local vkI=MwV:FindFirstChild("Items")
for QZf,Hiz in ipairs(vkI and vkI:GetChildren()or{})do XqQ(Hiz)end
local DKO=MwV:FindFirstChild("HolidayPickups")
for DjE,TBS in ipairs(DKO and DKO:GetChildren()or{})do XqQ(TBS)end
for gFg,bnv in ipairs(UYW)do
for i0Q,Mkd in ipairs(UWc:GetTagged(bnv))do
if Mkd:IsDescendantOf(MwV)then XqQ(Mkd)end
end
end
if keb and se6 and not Iuo.interacting and not SBy()then
POe[keb]=HeO+1.2
Irs(se6.HoldDuration)
if Iuo.grind and Iuo.grind.onCapsule and(keb.Name=="ResearchCapsule"or keb.Name=="ExperimentCapsule"or keb.Name=="Ichor"or keb.Name=="IchorPickup"or keb.Name=="IchorCapsule")then
Iuo.grind.onCapsule(keb)
end
end
end
end)
end


do
local Ynd=3
local rC2=0

local Lh3={
Gumball=true,
StaminaCandy=true,
}
local function sz1(oEb,sJa)
if os.clock()-rC2<1.2 or NCJ.input:GetFocusedTextBox()then return false end
rC2=os.clock()
SFH(mwp["Item"..oEb],0.08)
HzC="Used "..sJa
return true
end
local function lO8(qzh)
for XDw,M7F in pairs(V5s())do
if XDw<=3 and M7F and qzh(M7F)then return sz1(XDw,M7F)end
end
return false
end
tI3=function(iOG)
local PFL=x0b(iOG)
if not PFL then return false end
return sz1(PFL,V5s()[PFL])
end
local qx2={BonBon=0,Valve=1,JumperCable=2,Instructions=3,ExtractionSpeedCandy=4,SkillCheckCandy=5,Stopwatch=6,Jawbreaker=7,Gumball=8}
vlF=function(dSa)
if not(rfQ.UseItems and rfQ.Autoplay)then return end
local Ngc,NuH=DLv(dSa,"CurrentAmount"),DLv(dSa,"RequiredAmount")
if not(Ngc and NuH and NuH>0)or Ngc/NuH>0.75 then return end
local Y9W,EPd
for prB,K2T in pairs(V5s())do
local bxg=qx2[K2T]
if prB<=3 and bxg and(not EPd or bxg<EPd)then Y9W,EPd=prB,bxg end
end
if Y9W then sz1(Y9W,V5s()[Y9W])end
end
local function WL4()
if not(rfQ.UseItems and rfQ.Autoplay and be1())then return end
local pFt=P0H()



local TgL=zLt()
local NGx=math.max(0,tonumber(TgL and TgL:GetAttribute("BonusHearts"))or 0)
Ynd=math.max(1,pFt.MaxHealth-NGx)
local YwF,cnL,p12=pFt.Health,eOu("CurrentStamina")or 0,eOu("Stamina")or 100
if rfQ.SprintBoost or kbR.unlimited(TgL)then cnL=math.huge end

local HvJ=Iuo.healWatch
if HvJ and os.clock()-HvJ.at>2 then
if pFt.Health<=HvJ.hp then Iuo.healBlockUntil=os.clock()+20 end
Iuo.healWatch=nil
end
local VcB=OCa()
local mDT=VcB.chaser
local WV1=mDT and(mDT.d-mDT.p.kill)or math.huge
local XoO=mDT and mDT.speed>t12+0.5
local nQB=Rlc()
for b4o,Vcv in ipairs(nNw())do
if nQB and mDi(Vcv.pos,nQB.Position)<13 and(I40()or mDT or lvh(Vcv.pos)<35)
and lO8(function(r7q)return r7q=="ChristmasCookie"end)then return end
end
local b7A=rfQ.PlayMode=="AbsoluteGrind"
local pb6=tonumber(nZX("Floor"))or 1


if YwF<Ynd and os.clock()>(Iuo.healBlockUntil or 0)and(not b7A or(YwF<=1 and pb6>=10))then
if(Ynd-YwF>=2 or YwF<=1)and lO8(function(W1a)return W1a=="HealthKit"end)then Iuo.healWatch={at=os.clock(),hp=YwF}return end
if lO8(function(dnz)return dnz=="Bandage"end)then Iuo.healWatch={at=os.clock(),hp=YwF}return end
end
if b7A and not eOu("InElevator")and nZX("FloorActive")and not SBy()and not Iuo.interacting then

if lO8(function(jlF)return jlF=="SpeedCandy"or jlF=="Chocolate"or jlF=="ChocolateBox"or jlF=="PopBottle"or jlF=="Pop"end)then return end
end
if mDT then
if WV1<9 and lO8(function(lNq)return lNq=="SmokeBomb"end)then return end
if WV1<10 and cnL<25 and lO8(function(dyN)return dyN=="EjectButton"end)then return end
if WV1<14 and XoO and lO8(function(PoQ)return PoQ=="SpeedCandy"end)then return end
if cnL<30 and lO8(function(pmh)return pmh=="PopBottle"or pmh=="Pop"or pmh=="Chocolate"or pmh=="ChocolateBox"end)then return end
elseif VcB.seen and lO8(function(H0V)return H0V=="StealthCandy"end)then
return
end

if not eOu("InElevator")and nZX("FloorActive")and not mDT and VcB.nearest>22
and not Iuo.interacting and not(TgL and TgL:FindFirstChild("BoxAbilityActive"))
and lO8(function(C0Z)return Lh3[C0Z]==true end)then return end

if cnL<p12*0.35 and VcB.nearest>60 and lO8(function(nxz)return nxz=="ProteinBar"or nxz=="StaminaCandy"end)then return end
if cnL<12 and lO8(function(nhf)return nhf=="Pop"or nhf=="PopBottle"end)then return end
end


local coH={}
local function wJ6()
if not(aNY and rfQ.Autoplay and rfQ.OpenPresents and be1())then return end
local qvG=os.clock()
if qvG-rC2<1.2 or eOu("InElevator")or not nZX("FloorActive")then return end
local rSz=zLt()
if not rSz or rSz.Parent~=JwO()or ZOv:GetAttribute("DropMode")or rSz:GetAttribute("DropMode")
or NCJ.input:GetFocusedTextBox()then return end
local uWy=V5s()
for Gxr=1,4 do
if uWy[Gxr]~="ChristmasPresent"then
coH[Gxr]=nil
elseif qvG>=(coH[Gxr]or 0)then
local yYF=OCa()
if yYF.chaser or yYF.seen or Z2h()then return end
if sz1(Gxr,"ChristmasPresent")then
coH[Gxr]=qvG+5
HzC="Opening a present"
end
return
end
end
end
NCJ.spawn(function()
while aNY do
pcall(WL4)
pcall(wJ6)
task.wait(0.25)
end
end)
end






local Pws={}
Iuo.ability=Pws
do
local function i6h()
local d5d=zLt()
local N35=d5d and d5d:FindFirstChild("Abilities")
local lZZ=N35 and N35:FindFirstChild("Ability1")
if not lZZ then return false end
local FJB=lZZ:FindFirstChild("CurrentCooldown")
return not FJB or FJB.Value<=0
end

local function E68()
local f2H=zLt()
local oDb=f2H and f2H.Abilities:FindFirstChild("Ability1")
local lcb=oDb and oDb:FindFirstChild("AbilityCost")
return lcb and tonumber(lcb.Value)or 0
end
local function vvl()
local YV4=nZX()
local BuO=YV4 and YV4:FindFirstChild("PlayerStats")
local lOT=BuO and BuO:FindFirstChild(ZOv.Name)
local bMg=lOT and lOT:FindFirstChild("SurvivalPoints")
return bMg and tonumber(bMg.Value)or 0
end

local function fKo()
local OjC={}
for tNd,jBj in ipairs(KDW:GetPlayers())do
local R2W=jBj~=ZOv and jBj.Character
local gq5=R2W and R2W:FindFirstChildOfClass("Humanoid")
if gq5 and gq5.Health>0 and R2W.Parent==JwO()then
local agw=R2W:GetPivot().Position

local sAx=math.huge
for EGE,trY in ipairs(OCa().list)do
if trY.target==R2W then sAx=math.min(sAx,mDi(trY.pos,agw))end
end
local I0D=R2W:FindFirstChild("Decoding")
OjC[#OjC+1]={c=R2W,hp=gq5.Health,maxHp=gq5.MaxHealth,pos=agw,safe=lvh(agw),
chased=sAx,extracting=I0D~=nil and I0D.Value~=nil,treadmill=R2W:GetAttribute("TreadmillMode")or R2W:GetAttribute("TreadmillForceMovement"),d=Rlc()and mDi(agw,Rlc().Position)or math.huge}
end
end
return OjC
end
local function vo4()
local kYI,voc,im0=Rlc(),nil,math.huge
for Mkc,xe8 in ipairs(b4T())do
local xl3=oIy(xe8)
if kYI and xl3 and DLv(xe8,"Completed")==false then
local izK=mDi(xl3.Position,kYI.Position)
if izK<im0 then voc,im0=xe8,izK end
end
end
return voc,im0
end
local function NMH()
local U5d=OCa()
local FVs=U5d.chaser
local Q2h=P0H()
local mVq=Rlc()
local NAy,s2R=vo4()
local qAQ=0
for CKw=1,3 do if not V5s()[CKw]then qAQ+=1 end end

local My9=0
local CE8=false
for W3Q,BN7 in ipairs(U5d.list)do
if not BN7.recalled and not lsY(BN7.m,BN7.p)and not BN7.busy then
if BN7.d<26 then My9+=1 end
if BN7.p.lethal and BN7.d<32 then CE8=true end
end
end
local KDN=n5z
local oIj=(mVq and KDN and KDN.room==MAP()and Iuo.inPocket and Iuo.inPocket(KDN,mVq.Position))==true
local pSR=(oIj and U5d.nearest<32)
or((Iuo.stuck or 0)>0.35 and U5d.nearest<26)
or(My9>=2 and U5d.nearest<22)
return{
machineDist=s2R,freeSlots=qAQ,cost=E68(),tapes=vvl(),mates=fKo,
th=U5d,chaser=FVs,gap=FVs and(FVs.d-FVs.p.kill)or math.huge,
seen=U5d.seen,nearest=U5d.nearest,onMachine=SBy(),
hp=Q2h and Q2h.Health or 0,maxHp=Q2h and Q2h.MaxHealth or 3,
stamina=eOu("CurrentStamina")or 0,maxStamina=eOu("Stamina")or 100,
status=D7d,cornered=pSR,threatsClose=My9,lethalClose=CE8,
}
end
local function M9o(Z9g,uAH)return Z9g.chaser~=nil and Z9g.gap<uAH end
local function fr0(GvL)return GvL.cost<=0 or GvL.tapes>=GvL.cost end


Pws.policy={

Toodles=function()return true,"random buff"end,

Blott=function(X64)
if not fr0(X64)then return false end
return M9o(X64,16)or(X64.cornered and X64.nearest<26)or(X64.threatsClose>=2 and X64.nearest<24),"decoy"
end,

Bobette=function(kyg)
if rfQ.AutoBox then return M9o(kyg,10)or(kyg.cornered and kyg.nearest<22),"box"end
return(M9o(kyg,6)or(kyg.cornered and kyg.nearest<20)or(M9o(kyg,14)and kyg.stamina<25))and kyg.hp<=2,"box"
end,

Brightney=function()return nZX("BlackOut")==true,"night light"end,

Brusha=function(Lmt)return not Lmt.onMachine and Lmt.machineDist<9 and not Lmt.chaser,"paint machine"end,

Coal=function(OAJ)return M9o(OAJ,28)and OAJ.chaser.d-OAJ.chaser.p.kill>7,"avalanche"end,

Cocoa=function(QML)return not QML.onMachine and QML.machineDist<9 and QML.freeSlots>0 and not QML.chaser,"bonbon"end,


Connie=function(oU4)
if oU4.chaser and oU4.chaser.p.lethal then return false end
if oU4.lethalClose and not oU4.chaser then return false end
local uYR=M9o(oU4,20)
local zwl=M9o(oU4,28)and oU4.stamina<30
local uzz=oU4.seen and oU4.nearest<18
local y3u=oU4.cornered and oU4.nearest<28
local DoO=oU4.threatsClose>=2 and oU4.nearest<24
return(uYR or zwl or uzz or y3u or DoO),"haunting escape"
end,

Cosmo=function(Zar)
if Zar.hp<3 then return false end
for kWk,pSS in ipairs(Zar.mates())do
if pSS.hp<=1 and pSS.hp<pSS.maxHp then return true,"heart to "..pSS.c.Name,pSS.c end
end
return false
end,

Flutter=function(G5y)
return M9o(G5y,12)or(G5y.cornered and G5y.nearest<20)or(M9o(G5y,20)and G5y.stamina<25),"dash"
end,

Flyte=function(qm8)
return M9o(qm8,25)or(qm8.threatsClose>=2 and qm8.nearest<26)or(I40()and qm8.chaser~=nil),"gust"
end,

Gigi=function(p0F)return p0F.freeSlots>0 and not p0F.chaser,"surprise item"end,

Glisten=function(cQR)
if not(M9o(cQR,10)or(cQR.cornered and cQR.nearest<20)or(cQR.threatsClose>=2 and M9o(cQR,18)))then return false end
for BHI,zvp in ipairs(cQR.mates())do
if zvp.safe>45 and mDi(zvp.pos,cQR.chaser and cQR.chaser.pos or zvp.pos)>45 and Rlc()and mDi(zvp.pos,Rlc().Position)<78 then return true,"reflect to "..zvp.c.Name,zvp.c end
end
return false
end,
}
local function b2Q(Z5E)
local akL=Rlc()
return akL and not Buu(akL.Position,Z5E+Vector3.new(0,1.5,0))
end
local l1z=Pws.policy

l1z.Goob=function(ohK)
if ohK.chaser then return false end
for nng,GrE in ipairs(ohK.mates())do
if GrE.d<72 and GrE.chased<14 and not GrE.extracting and b2Q(GrE.pos)then return true,"hug "..GrE.c.Name,GrE.c end
end
return false
end

l1z.Gourdy=function(qYD)
for CLw,tUX in ipairs(qYD.mates())do if tUX.d<12 then return true,"trick or treat"end end
return false
end

l1z.Rudie=function(THL)
return M9o(THL,11)or(THL.cornered and THL.nearest<20)or(M9o(THL,20)and THL.stamina<25),"antler charge"
end

l1z.Scraps=function(AOy)
if not(M9o(AOy,14)or(AOy.cornered and AOy.nearest<22)or(AOy.threatsClose>=2 and M9o(AOy,20)))then return false end
for Her,uw2 in ipairs(AOy.mates())do
if uw2.d>25 and uw2.d<78 and uw2.safe>40 and mDi(uw2.pos,AOy.chaser and AOy.chaser.pos or uw2.pos)>40 and b2Q(uw2.pos)then return true,"grapple to "..uw2.c.Name,uw2.c end
end
return false
end

l1z.Pebble=function(eGM)
if eGM.hp<=1 then return false end
if rfQ.PlayMode=="Distractor"and not eGM.chaser and eGM.nearest<55 then
return true,"speak (pull aggro)"
end
for cGO,rlH in ipairs(eGM.mates())do
if rlH.hp<=1 and rlH.chased<18 and rlH.d<50 then return true,"speak (save "..rlH.c.Name..")"end
end
return false
end

l1z.Shelly=function(dd6)
for mna,Jrd in ipairs(dd6.mates())do
if Jrd.extracting and Jrd.d<58 then return true,"inspire "..Jrd.c.Name,Jrd.c end
end
return false
end

l1z.Soulvester=function(PEN)
if PEN.hp<2 then return false end
for Ndg,SWy in ipairs(PEN.mates())do
if SWy.chased<10 and SWy.d<58 and not SWy.c:GetAttribute("GuardedBy")then return true,"shield "..SWy.c.Name,SWy.c end
end
return false
end

l1z.Sprout=function(swb)
if not fr0(swb)then return false end
local fK3
for pY8,nNI in ipairs(swb.mates())do
if nNI.hp<nNI.maxHp and nNI.d<58 and(not fK3 or nNI.hp<fK3.hp)then fK3=nNI end
end
if fK3 then return true,"heal "..fK3.c.Name,fK3.c end
return false
end

l1z.Teagan=function(uXm)return uXm.hp<uXm.maxHp and fr0(uXm)and uXm.tapes>=75,"tea time"end

l1z.Tisha=function(ufz)
for CcP,Zgb in ipairs(ufz.mates())do if Zgb.d<36 and(Zgb.chased<25 or Zgb.treadmill or I40())then return true,"tidy up"end end
return false
end
l1z.Astro=function(ugO)
for TYn,y9g in ipairs(ugO.mates())do
if y9g.d<=50 then
local UoI=y9g.c:FindFirstChild("Stats")
local UwN=UoI and UoI:FindFirstChild("CurrentStamina")
local AH5=UoI and UoI:FindFirstChild("Stamina")
if UwN and AH5 and AH5.Value>0 then
local xyt=UwN.Value/AH5.Value
if xyt<0.2 or(xyt<0.5 and(y9g.chased<35 or I40()))then
return true,"restore team stamina"
end
end
end
end
return false
end

local iCq,Cd7,UFs
l1z.Vee=function(TCq)
if iCq~=MAP()or Cd7~=nZX("Floor")or UFs~=zLt()then return true,"opening mic check"end
return TCq.seen or TCq.chaser~=nil or(mkm()>1 and nZX("BlackOut")==true),"mic check"
end
l1z.Blot=l1z.Blott

l1z.Waxwell=function()return true,"ignite"end


l1z.Ginger=function(A56)
if not fr0(A56)or M9o(A56,25)then return false end
for MXW,juI in ipairs(A56.mates())do
local fm1=juI.c:FindFirstChild("HumanoidRootPart")
local keI=fm1 and fm1:FindFirstChild("GingerHealPrompt")
local Krh=keI and math.min(26,math.max(8,keI.MaxActivationDistance-0.5))or 0
if juI.hp<juI.maxHp and keI and keI.Enabled and juI.d<=Krh then
return true,"heal "..juI.c.Name,juI.c,keI
end
end
return false
end

l1z.Squirm=function(gi7)return not gi7.onMachine and gi7.machineDist<9 and not gi7.chaser,"book snack"end

Pws.hold={Astro=1,Squirm=4,Ginger=2.1}
Pws.allowOnMachine={Toodles=true}
local bcG=-math.huge
local ldI,Nua,XzN
function Pws.tryUse()
if not((rfQ.AutoBox or(rfQ.UseAbility and rfQ.Autoplay))and be1())then return end
if eOu("InElevator")or not nZX("FloorActive")then return end
local txt=zLt()
local Fg7=txt and txt:GetAttribute("ToonName")
local Snt=rfQ.UseAbility and rfQ.Autoplay
if not Snt and not(rfQ.AutoBox and Fg7=="Bobette")then return end
if rfQ.AutoBox and Fg7=="Bobette"and(NCJ.input:GetFocusedTextBox()or NCJ.travelTween)then return end

if txt and txt:FindFirstChild("BoxAbilityActive")then
Pws.pending=nil
if not Snt then return end
local iIx=OCa()
if not iIx.chaser and iIx.nearest>30 and os.clock()-bcG>1.5 then
bcG=os.clock()
SFH(mwp.UseAbility,0.08)
end
return
end
local eKo,GzL=MAP(),nZX("Floor")
if txt~=ldI or eKo~=Nua or GzL~=XzN then
ldI,Nua,XzN=txt,eKo,GzL
Pws.opening,Pws.pending,Pws.backoff=nil,nil,nil
end
local uJj=Fg7 and Pws.policy[Fg7]

if Pws.pending and os.clock()-Pws.pending>1.5 then
if i6h()then Pws.backoff=os.clock()+8
elseif Pws.opening then iCq,Cd7,UFs=Pws.opening[1],Pws.opening[2],Pws.opening[3]end
Pws.opening=nil
Pws.pending=nil
end
if os.clock()<(Pws.backoff or 0)or os.clock()<(Pws.holdingUntil or 0)then return end
if Pws.pending or not uJj or not i6h()or os.clock()-bcG<1 then return end
if SBy()and not Pws.allowOnMachine[Fg7]then return end
local cVI,VFV,Mxl,X5r=uJj(NMH())
if cVI and X5r then
local Fsa=math.clamp(math.max(tonumber(X5r.HoldDuration)or 0,Pws.hold[Fg7]or 0),0.15,5)
bcG=os.clock()
Pws.holdingUntil=bcG+Fsa+0.4
Pws.pending=bcG+Fsa
HzC="Ability: "..VFV
WER()
local cIH=pcall(function()X5r:InputHoldBegin()end)
if cIH then
local MF8=os.clock()+Fsa+0.25
local mkV=Mxl and Mxl:FindFirstChildOfClass("Humanoid")
local ByW=false
while aNY and rfQ.Autoplay and rfQ.UseAbility and be1()and nZX("FloorActive")and not eOu("InElevator")and os.clock()<MF8 do
task.wait(0.05)
if not X5r.Parent or not X5r.Enabled then break end
if mkV and mkV.Health>=mkV.MaxHealth then break end
local wq6,Gvh=Rlc(),YkP(X5r.Parent)
if not wq6 or not Gvh or(wq6.Position-Gvh).Magnitude>X5r.MaxActivationDistance+1 then ByW=true;break end
if Z2h()then ByW=true;break end
end
pcall(function()X5r:InputHoldEnd()end)
if ByW then Pws.pending=nil end
end
Pws.holdingUntil=0
Pws.backoff=os.clock()+3
elseif cVI then
if Mxl then

local LzR=ZOv:GetMouse().Target
if not LzR or not LzR:IsDescendantOf(Mxl)then return end
end
if game:GetService("UserInputService"):GetFocusedTextBox()then return end
bcG=os.clock()
local Iay=tonumber(txt:GetAttribute("HoldAbilityDuration"))
local Zds=(Iay and Iay>0)and Iay or Pws.hold[Fg7]
if Zds and Zds>0 then
Pws.holdingUntil=bcG+Zds+0.4
end

Pws.pending=bcG+(Zds or 0)
if Fg7=="Vee"and VFV=="opening mic check"then
Pws.opening={MAP(),nZX("Floor"),txt}
end
SFH(mwp.UseAbility,(Zds and Zds>0)and(Zds+0.35)or 0.08)
HzC="Ability: "..tostring(VFV or Fg7)
end
end
NCJ.spawn(function()
while aNY do
pcall(Pws.tryUse)
task.wait(0.2)
end
end)
end





do
local Wuw={}
Iuo.gifts=Wuw
local nua=rkB()
local wHo=-math.huge
local function XSL()
return aNY and rfQ.Presents and rfQ.Autoplay and be1()and nZX()~=nil and uKi:GetAttribute("Christmas26")==true
end

local function pzX()
return XSL()and nZX("FloorActive")==true and not eOu("InElevator")
end
local function L9M()
if not XSL()then return false end
if not eOu("InElevator")then return nZX("FloorActive")==true end
local Z6f=workspace:FindFirstChild("Elevators")
local xcs=Z6f and Z6f:FindFirstChild("Elevator")
if not xcs then return false end


local mEQ,pij=xcs:FindFirstChild("ElevatorDoor"),xcs:FindFirstChild("Positions")
local x94,tpV=pij and pij:FindFirstChild("DoorOpen"),pij and pij:FindFirstChild("DoorClose")
if mEQ and mEQ:IsA("Model")and x94 and tpV then
local bGs=mEQ:GetPivot().Position
return(bGs-x94.Position).Magnitude<(bGs-tpV.Position).Magnitude
end
local rsC=xcs:FindFirstChild("Opened")
return rsC~=nil and rsC.Value==true
end
local function Wiw()
local JYB=zLt()
return JYB~=nil and JYB:GetAttribute("Christmas26Present")~=nil
end




local p0E={
[1]={low=0.50,mid=0.75,gifts=1,machines=1},
[2]={low=0.55,mid=0.80,gifts=2,machines=1},
[3]={low=0.55,mid=0.80,gifts=2,machines=1},
[4]={low=0.45,mid=0.70,gifts=1,machines=1},
[5]={low=0.45,mid=0.70,gifts=1,machines=1},
[6]={low=0.35,mid=0.65,gifts=1,machines=2},
[7]={low=0.35,mid=0.60,gifts=1,machines=2},
[8]={low=0.30,mid=0.55,gifts=1,machines=3},
}
local function tr4()
local Bvg=0
for CKN,PGH in ipairs(Ph0())do
local ICk=PGH:FindFirstChildOfClass("Humanoid")
if ICk and ICk.Health>0 then Bvg+=1 end
end
if Bvg<=0 then Bvg=#KDW:GetPlayers()end
return math.clamp(Bvg,1,8)
end
local function dVV()
return p0E[tr4()]
end
local function Lyy()
for pWt,gGi in ipairs(OCa().list)do
local kFP=tostring(gGi.m and gGi.m.Name or"")
local SjJ=tostring(gGi.p and gGi.p.name or"")
if kFP=="BlueBobette"or SjJ=="Blue Bobette"or kFP:lower():find("bluebobette",1,true)then
return true
end
end
return false
end
local function krd()
local NCu,a2B=uKi and uKi:GetAttribute("Cheer"),uKi and uKi:GetAttribute("CheerMax")
if type(NCu)~="number"or type(a2B)~="number"or a2B<=0 then return nil end
return NCu/a2B
end
local Epq,Igw=false,false
local function fMl()
if not XSL()then return false end
local JJq=Lyy()
local iNz=krd()
local QW3=iNz~=nil and iNz<0.25
if JJq and not Igw then
Igw=true
if rfQ.MonsterAlerts then DYk("Blue Bobette!","All effort on presents, grabbing Ichor on the way.","Threat")end
elseif not JJq then
Igw=false
end
if QW3 and not Epq then
Epq=true
if rfQ.MonsterAlerts then DYk("Cheer critical (<25%)!","Doubled urgency, presents ASAP until recovered.","Threat")end
elseif iNz~=nil and iNz>=0.30 then
Epq=false
end
if JJq or QW3 then
Wuw.needMachine=false
Wuw.machineQuota=0
return true
end
return false
end
Wuw.urgent=fMl
local function pMo()
local C5a=zLt()
if fMl()then return 1 end
if C5a and UWc:HasTag(C5a,"BobetteNaughty")then return 1 end
local oNX=krd()
if rfQ.PlayMode=="Survivalist"then
if oNX~=nil and oNX<0.85 then return 1 end
return 2
end
if oNX==nil then return 2 end
local hgb=dVV()
local j4R=rfQ.PlayMode=="Extractor"and math.max(0.25,hgb.low-0.10)or hgb.low
local mU4=rfQ.PlayMode=="Extractor"and math.max(j4R+0.15,hgb.mid-0.10)or hgb.mid
if oNX<j4R then return 1 end
return oNX<=mU4 and 2 or 3
end
Wuw.level=pMo
Wuw.giftCount=0
Wuw.machineQuota=0
Wuw.needMachine=false
Wuw.onMachineDone=function()
if Wuw.machineQuota>0 then
Wuw.machineQuota-=1
if Wuw.machineQuota<=0 then
Wuw.needMachine=false
end
else
Wuw.needMachine=false
end
end
Wuw.resetQuota=function()
Wuw.giftCount=0
Wuw.machineQuota=0
Wuw.needMachine=false
Epq=false
Igw=false
end
local function ZKK(pZ8,kTV)
local Z7O,M3k,m92=Rlc(),nil,math.huge
for Hof,dNp in ipairs(Ph0())do
local hoG=dNp:FindFirstChildOfClass("Humanoid")
local bQv=dNp:FindFirstChild("HumanoidRootPart")
if Z7O and dNp~=zLt()and hoG and hoG.Health>0 and bQv and(pZ8 or os.clock()>=(nua[dNp]or 0))then
local KMT=kTV and(bQv.Position-Z7O.Position).Magnitude or mDi(bQv.Position,Z7O.Position)
if KMT<m92 then M3k,m92=dNp,KMT end
end
end
return M3k,m92
end
local function bVU(viW)
local hAy=viW and viW:FindFirstChild("Config")
local DlZ=hAy and hAy:FindFirstChild("ModuleName")
return DlZ and DlZ.Value or""
end
local function Qb4(n8I,UV8,udo)
local OF3=xly:FindFirstChild("Events")
OF3=OF3 and OF3:FindFirstChild("Christmas26Gift")
if not OF3 then return end

local Fkx="Generic:1"
pcall(function()
local AxZ=require(xly.Modules.Christmas26.Christmas26GiftLines)
if type(AxZ.wheel)~="function"then return end
local sgw=AxZ.wheel(bVU(zLt()),bVU(n8I))
if type(sgw)~="table"or#sgw==0 then return end
local P8u=sgw[math.random(#sgw)]
if type(P8u)=="table"and type(P8u.key)=="string"and P8u.key~=""then Fkx=P8u.key end
end)

if NCJ.generation~=udo or UV8~=zLt()or not Wiw()or not L9M()then return end
local pD6,Ghp=JwO(),Rlc()
if not pD6 or UV8.Parent~=pD6 or n8I.Parent~=pD6 or not Ghp then return end
local hTJ,RL9=n8I:FindFirstChildOfClass("Humanoid"),n8I:FindFirstChild("HumanoidRootPart")
if not hTJ or hTJ.Health<=0 or not RL9 then return end
local cX1=(RL9.Position-Ghp.Position).Magnitude
if cX1>20 or(not eOu("InElevator")and cX1>=19)then return end
OF3:FireServer("Give",n8I,Fkx)
wHo=os.clock()

if fMl()then
Wuw.giftCount=0
Wuw.machineQuota=0
Wuw.needMachine=false
else

local l5Q=dVV()
local Vg9=rfQ.PlayMode=="Survivalist"and 2 or l5Q.gifts
local QTy=rfQ.PlayMode=="Extractor"and math.max(l5Q.machines,2)or(rfQ.PlayMode=="Survivalist"and 1 or l5Q.machines)
local LG1=krd()
Wuw.giftCount+=1
if rfQ.PlayMode=="Survivalist"and(LG1==nil or LG1<0.85)then
Wuw.needMachine=false
elseif Wuw.giftCount>=Vg9 and#om3()>0 then
Wuw.giftCount=0
Wuw.machineQuota=QTy
Wuw.needMachine=true
end
end
HzC="Giving a present to "..n8I.Name
end

local function Ts7()
if os.clock()-wHo<2 or not Wiw()or not L9M()then return end
local ulP,ZoK=zLt(),NCJ.generation
local Pwt,ySk=ZKK(true,true)
if not Pwt or ySk>20 then return end
if not eOu("InElevator")then
if ySk>=18 then return end
task.wait(0.4+math.random()*0.5)
end
Qb4(Pwt,ulP,ZoK)
end
NCJ.spawn(function()
while aNY do
pcall(Ts7)
task.wait(0.3)
end
end)
local function mYP(W4v)
return DrK(W4v)==0 and not L1J(W4v,1.1)and not Iuo.nearSatchel(W4v)
end
local function uE4(urR,oos)
local uok,H6e=MAP(),Rlc()
local bge=uok and uok:FindFirstChild("Christmas26Presents")
local vMR,hP3=nil,urR
for KAB,VuJ in ipairs(bge and bge:GetChildren()or{})do

if VuJ==oos then continue end
local M3h=VuJ:FindFirstChildWhichIsA("ProximityPrompt",true)
if H6e and M3h and M3h.Enabled and os.clock()>=(nua[VuJ]or 0)then
local reI=YkP(M3h.Parent)
local GsA=reI and mDi(reI,H6e.Position)or math.huge
if GsA<hP3 and mYP(reI)then vMR,hP3=VuJ,GsA end
end
end
return vMR
end


local function ZMu(Usk,FFn,bQQ)
local qCE=Usk:FindFirstChildWhichIsA("ProximityPrompt",true)
local o65=qCE and qCE.Parent
local Ndt=o65 and YkP(o65)
local function huN()
return bQQ()or Wiw()~=FFn or not Usk.Parent
or qCE.Parent~=o65 or not qCE.Enabled or not qCE:IsDescendantOf(Usk)
end
if not Ndt or huN()then return false end
local Tip=math.clamp(qCE.MaxActivationDistance-1,1,FFn and 8 or 6)
local Ea3=FFn and"To tree"or"To present"
local bxJ=Rlc()
if not bxJ then return false end
if(bxJ.Position-Ndt).Magnitude>qCE.MaxActivationDistance then
if not Iuo.approachPrompt(Ndt,o65,qCE,huN,Ea3,Tip)or huN()then return false end
end
local mp3=YkP(o65)
bxJ=Rlc()
if not bxJ or not mp3 or(bxJ.Position-mp3).Magnitude>qCE.MaxActivationDistance then return false end
Iuo.interacting=true
Irs(qCE.HoldDuration)
Iuo.interacting=false
return true
end

Wuw.next=function()
if not pzX()then return nil end
local VD6=Rlc()
if not VD6 then return nil end
local iAS=pMo()
local Fyu=iAS==3 and rfQ.ItemDetour or(iAS==1 and 260 or(rfQ.PlayMode=="Extractor"and 110 or 160))
local nrO=UWc:GetTagged("Christmas26GiftTree")[1]
local l0d=nrO and nrO:IsDescendantOf(workspace)and YkP(nrO)
local RaQ=NCJ.generation
local function fDm()
return not pzX()or NCJ.generation~=RaQ or I40()or Iuo.departureSeconds()~=nil
or Z2h()
end
if Wiw()then
local zeQ,J12=ZKK()
if zeQ then

if J12<18 or J12>Fyu then return nil end
return function()
D7d="Delivering a present"
local mbZ=zeQ:GetPivot().Position
local n9c=qQM(mbZ,14,function()
return fDm()or not Wiw()or zeQ.Parent~=JwO()or(zeQ:GetPivot().Position-mbZ).Magnitude>12
end,16)
if not n9c and(zeQ:GetPivot().Position-mbZ).Magnitude<=12 then nua[zeQ]=os.clock()+8 end
end
end
if not ZKK(true)and l0d and os.clock()>=(nua[nrO]or 0)and mDi(l0d,VD6.Position)<Fyu then
return function()
D7d="Putting a present under the tree"
if ZMu(nrO,true,fDm)then
task.wait(0.6)
if not Wiw()and not fMl()then
local GHO=dVV()
local nOq=rfQ.PlayMode=="Survivalist"and 2 or GHO.gifts
local xVO=rfQ.PlayMode=="Extractor"and math.max(GHO.machines,2)or(rfQ.PlayMode=="Survivalist"and 1 or GHO.machines)
local Hdg=krd()
Wuw.giftCount+=1
if rfQ.PlayMode=="Survivalist"and Hdg~=nil and Hdg<0.85 then
Wuw.needMachine=false
elseif Wuw.giftCount>=nOq and#om3()>0 then
Wuw.giftCount=0
Wuw.machineQuota=xVO
Wuw.needMachine=true
end
end
end
if Wiw()then nua[nrO]=os.clock()+15 end
end
end
return nil
end
if not(ZKK(true)or l0d)then return nil end
local p39=uE4(Fyu,nrO)
if not p39 then return nil end
return function()
D7d="Fetching a present"
nua[p39]=os.clock()+8
if ZMu(p39,false,fDm)then task.wait(0.4)end
end
end
end


function Iuo.gifts.run()
local taa=Iuo.gifts.next()
if taa then taa()return true end
return false
end

function Iuo.gifts.pressing()
if rfQ.PlayMode=="AbsoluteGrind"then
return Iuo.gifts.urgent()and Iuo.gifts.next()~=nil
end
if not Iuo.gifts.urgent()and Iuo.gifts.needMachine and#om3()>0 then return false end
return Iuo.gifts.level()==1 and Iuo.gifts.next()~=nil
end



local function lA4()
for Jwd,Mc3 in ipairs(OCa().list)do
if Mc3.p.kind=="gourdy"and Mc3.m:GetAttribute("IsStationary")~=false then
local YDh=tonumber(Mc3.m:GetAttribute("GourdyRagePercent"))or 0
if YDh>=70 then return Mc3 end
end
end
end
local function Up1(duK)
local xkS=duK.m:FindFirstChild("HumanoidRootPart")
local igC=xkS and xkS:FindFirstChild("GourdyFeedPrompt",true)
if not(igC and b3t())then return false end
D7d="Feeding Gourdy"
if qQM(xkS.Position,6,Z2h)then
Irs(igC.HoldDuration)
task.wait(0.4)
end
return true
end






do
local function Tup(Rvo)
local FUB=Rvo:FindFirstChild("HumanoidRootPart")
local ErU=FUB and FUB:FindFirstChild("RageGUI")
local d0m=ErU and ErU:FindFirstChild("MaxFrame")
d0m=d0m and d0m:FindFirstChild("CurrentFrame")
if d0m and d0m:IsA("GuiObject")then return d0m.Size.X.Scale end
return Rvo:GetAttribute("GlistenRageTier")=="normal"and 0.5 or 0
end
local function S5e(f7d)
for TlC,C1F in ipairs(nNw())do
if mDi(C1F.pos,f7d)<23 then return true end
end
return false
end


Iuo.glistenNeeds=function()
if rfQ.Glisten==false then return nil end
for ihD,UX6 in ipairs(OCa().list)do
if UX6.p.kind=="glisten"and not UX6.m:GetAttribute("GlistenActivated")then
local cYx=Tup(UX6.m)
local hlO=Iuo.glistenSit==UX6.m
if cYx>=(hlO and 0.12 or 0.5)and not S5e(UX6.pos)then return UX6,cYx end
end
end
Iuo.glistenSit=nil
return nil
end
Iuo.babysitGlisten=function(Ryj)
local nNf=Ryj.m
Iuo.glistenSit=nNf
local function WDN()
return not rfQ.Glisten or Z2h()or I40()or not nNf.Parent or nNf:GetAttribute("GlistenActivated")==true
end
local TZi=os.clock()+30
while aNY and rfQ.Autoplay and os.clock()<TZi do
local F08=Rlc()
if not F08 or WDN()then return end
local H1P=VUw(nNf)
local drr=Tup(nNf)
if drr<0.12 or S5e(H1P)then Iuo.glistenSit=nil return end
local VZU=(H1P-F08.Position).Magnitude
local lM7=Buu(H1P+Vector3.new(0,1.5,0),F08.Position)
D7d=("Calming Glisten (%d%%)"):format(drr*100)
if VZU>20 or lM7 then

if not qQM(H1P,lM7 and 8 or 14,function()
return WDN()or(VUw(nNf)-H1P).Magnitude>10
end,16)then task.wait(0.2)end
else
task.wait(0.2)
end
end
end
end







do
local Zri={spot=nil,spotAt=0,logged=nil}
Iuo.event=Zri
Zri.goals=function()
local Sid={targets={},sites={}}
for Qx4,OJB in ipairs(UWc:GetTagged("DessaGoal"))do
if OJB:IsDescendantOf(workspace)then
local dAJ=YkP(OJB)
if dAJ then
local huH=OJB:GetAttribute("DessaGoalOwner")
local PdC=huH==nil or huH==ZOv.UserId
if OJB:GetAttribute("DessaGoalStyle")=="Target"or OJB:GetAttribute("DessaProtected")~=nil then
Sid.targets[#Sid.targets+1]={inst=OJB,pos=dAJ}
if PdC and not Sid.ownTarget then Sid.ownTarget=Sid.targets[#Sid.targets]end
else
Sid.sites[#Sid.sites+1]={inst=OJB,pos=dAJ}
if PdC and not Sid.ownSite then Sid.ownSite=Sid.sites[#Sid.sites]end
end
end
end
end
Sid.any=#Sid.targets+#Sid.sites>0
return Sid
end

Zri.active=function()
if not nZX("FloorActive")then return false end
local bR7=Zri.goals()
if bR7.any then return true,bR7 end
if Iuo.floorActiveAt and os.clock()-Iuo.floorActiveAt<2.5 then return false,bR7 end

if Iuo.isLabs()and#b4T()==0 and#MHH()==0 and nZX()~=nil and(nZX():GetAttribute("ComboRound")==true or nZX():GetAttribute("IceHeadStomp")==true or string.find(tostring(nZX():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
return false,bR7
end
return#b4T()==0 and(nZX("RequiredGenerators")or 0)>0 and not I40(),bR7
end

Zri.log=function(xHZ)
if not rfQ.RecordDiagnostics then return end
local aA1=tostring(nZX("Message")or"")
local CZD=tostring(nZX("Floor")).."|"..aA1
if Zri.logged==CZD then return end
Zri.logged=CZD
local I2Y={("%s floor %s msg=%q"):format(os.date("%H:%M:%S"),tostring(nZX("Floor")),aA1)}
for tdd,lfI in ipairs(xHZ.targets)do I2Y[#I2Y+1]="  target "..lfI.inst:GetFullName()end
for RXM,mL7 in ipairs(xHZ.sites)do I2Y[#I2Y+1]="  site "..mL7.inst:GetFullName().." ("..mL7.inst.ClassName..")"end
local oKX=ZOv:FindFirstChildOfClass("PlayerGui")
local Zbw={}
for Be5,ueN in ipairs(oKX and oKX:GetChildren()or{})do if ueN:IsA("ScreenGui")and ueN.Enabled then Zbw[#Zbw+1]=ueN.Name end end
I2Y[#I2Y+1]="  guis "..table.concat(Zbw,",")
NCJ.logReport("dandy_events.log",table.concat(I2Y,"\n").."\n")
end

local function F8W(g5W,dJc)
local u17=0
for xIe,smt in ipairs(dJc.targets)do
local jvq=mDi(g5W,smt.pos)
if jvq<70 then u17+=(70-jvq)*3 end
end
for SgL,h2t in ipairs(dJc.sites)do
local vv2=mDi(g5W,h2t.pos)
if vv2<35 then u17+=(35-vv2)*2 end
end
return u17
end
local function qWi(OhI)
local XEX,S6P=n5z,Rlc()
if not(XEX and S6P and XEX.room==MAP())then XEX=hkg()end
if not(XEX and S6P)then return nil end
local wou=uGi(XEX)
if not wou then return nil end
local tof,dXu
for hBn=1,160 do
local vi5,oUp=math.random(0,XEX.w-1),math.random(0,XEX.h-1)
local B0K=oUp*XEX.w+vi5
if wou[B0K]then
local bPQ=IJa(XEX,B0K)
local yz8=aVL(bPQ,S6P,nil)
if yz8>-math.huge then
yz8-=F8W(bPQ,OhI)


if not dXu or yz8>dXu then tof,dXu=bPQ,yz8 end
end
end
end
return tof
end


local function fuq()return#nNw()==0 end
Zri.run=function(mUv)
Zri.log(mUv)
local Jhi=Rlc()
if not Jhi then return end
if fuq()and mUv.ownTarget and mUv.ownSite then
local dgf,a3V=mUv.ownTarget,mUv.ownSite
local Hj4=OCa().chaser
D7d="Event: leading the marked Twisted to the cage (last toon)"
if Hj4 and Hj4.m==dgf.inst then


local us0,aB5=S6h(a3V.pos-Jhi.Position),S6h(Hj4.pos-Jhi.Position)
if us0.Magnitude>4 and aB5.Magnitude>0.5 and us0.Unit:Dot(aB5.Unit)<0.2 and Hj4.d>9 then
kjT("flee",0.5)
qQM(a3V.pos,4,function()
local c5f=OCa().chaser
return not c5f or c5f.m~=dgf.inst or c5f.d<8 or nZX("ObjectiveComplete")==true
end)
return
end
SPE()
return
end

if mDi(dgf.pos,Jhi.Position)>45 then
qQM(dgf.pos,40,function()return Z2h()end)
else
task.wait(0.2)
end
return
end
D7d="Event: staying clear ("..(#mUv.targets>0 and"team is caging a Twisted"or tostring(nZX("Message")or"objective"))..")"
local CYb=os.clock()
local JFE=Zri.spot and(L1J(Zri.spot,1.05)~=nil or F8W(Zri.spot,mUv)>60)
if not Zri.spot or JFE or CYb-Zri.spotAt>12 then
Zri.spot,Zri.spotAt=qWi(mUv),CYb
end
if Zri.spot and mDi(Zri.spot,Jhi.Position)>5 then
qQM(Zri.spot,4,function()return Z2h()or not Zri.active()end)
else
task.wait(0.25)
end
end
end


local function jqa()
local Llu=workspace:FindFirstChild("Elevators")
return Llu and Llu:FindFirstChild("Elevator")
end
function Iuo.departureSeconds()
local FID=tostring(nZX("Message")or""):lower():gsub("<[^>]+>","")
local hv5=FID:match("leaves in%s+(%d+)")or FID:match("leaving in%s+(%d+)")
if not hv5 and I40()then hv5=FID:match("closes in%s+(%d+)")end
return tonumber(hv5)
end

function Iuo.routeTooLate(Zst,vVE,Muz,fke,OqL)
local mfC,mHF=0,Muz
for Hel=OqL or 1,#(fke or{})do
local FC9=fke[Hel].Position
mfC+=mDi(mHF,FC9)
mHF=FC9
end
mfC+=mDi(mHF,vVE)
local rqm=math.max(1,t12)
local Oqz=math.max(rqm,kbR.runSpeed())
local BQe=math.max(0,(eOu("CurrentStamina")or 0)-3)
local dK9=(rfQ.SprintBoost or kbR.unlimited(zLt()))and mfC or math.min(mfC,BQe/10*Oqz)
local Ug1=dK9/Oqz+(mfC-dK9)/rqm
return Ug1+2>=Zst
end
local function Aez()
D7d="Heading to elevator"
local MNY,vqT=jqa(),Rlc()
local cEO,BsQ=MNY and MNY:FindFirstChild("Base"),MNY and MNY:FindFirstChild("Opened")
local tcA=MNY and MNY:FindFirstChild("Positions")
local xwZ=tcA and tcA:FindFirstChild("DoorClose")
if not(cEO and vqT)then return end

local Jue=BsQ~=nil and BsQ.Value==true
local Pfo,IxF=MNY:FindFirstChild("ElevatorDoor"),tcA and tcA:FindFirstChild("DoorOpen")
if not Jue and Pfo and IxF and xwZ and Pfo:IsA("Model")then
local PtL=Pfo:GetPivot().Position
Jue=(PtL-IxF.Position).Magnitude+1<(PtL-xwZ.Position).Magnitude
end
local xyh=I40()



if xyh or Iuo.departureSeconds()then Jue=true end
local WvJ=cEO.Position
if not Jue and xwZ then

local Kwo=xwZ.Position
local B4q=S6h(Kwo-cEO.Position)
B4q=B4q.Magnitude>0.5 and B4q.Unit or Vector3.new(0,0,-1)
WvJ=Vector3.new(Kwo.X,cEO.Position.Y,Kwo.Z)+B4q*8
end
if Jue or mDi(WvJ,vqT.Position)>8 then

local function c2m()
local pnM=Rlc()
if not pnM or mDi(WvJ,pnM.Position)<6 then return end
local T8k=tostring(nZX("Message")or"")
local prv=nZX("Panic")or nZX("HurryUp")or T8k:lower():find("leaves in",1,true)~=nil
if I40()or prv then
local rtB=Iuo.departureSeconds()
kbR.deadline=rtB and Iuo.routeTooLate(rtB,WvJ,pnM.Position,Iuo.points,Iuo.i)or false
kjT("panic",0.5)
end
end

Iuo.dangerScale=xyh and 0.35 or 1
local stE,Ean=false,NCJ.generation
local eFy,t5T=false,false
local function Dtl()
if not aNY or not rfQ.Autoplay or Ean~=NCJ.generation then return true end
c2m()
if eOu("InElevator")or(BsQ and BsQ.Value and not Jue)then return true end
local FJe=Iuo.departureSeconds()
if xyh or FJe then
local RAm=Rlc()
if not eFy and FJe and RAm and Iuo.routeTooLate(FJe,WvJ,RAm.Position,Iuo.points,Iuo.i)then
eFy=true
Iuo.dangerScale=(eOu("CurrentStamina")or 0)<15 and 0.55 or 0.2
D7d="Emergency · Sprinting to elevator"

return true
end


local qN9,Doy,OSi=OCa().chaser,Rlc(),Iuo.points
if qN9 and Doy and qN9.d<20 and OSi and Iuo.i and OSi[Iuo.i]then
local mVd={{Position=Doy.Position}}
for NNG=Iuo.i,#OSi do mVd[#mVd+1]=OSi[NNG]end
if#mVd>=2 and U3F(mVd,Doy.Position,qN9.pos,qN9.d)>0.3 then t5T=true;return true end
end
return false
end
return Z2h()
end
local function UNl()
stE=Dtl()
return stE
end
local hqc=false
if Iuo.soloReady()and Iuo.soloTweenPoint and os.clock()>=(Iuo.retryTravelAt or 0)then

local SoH=Rlc()
local YUI=false
if SoH then
local TWb=WvJ-SoH.Position
local PDD=TWb.X*TWb.X+TWb.Z*TWb.Z
for yHb,hzN in ipairs(OCa().list)do
if not hzN.recalled and not lsY(hzN.m,hzN.p)then
local o9p=PDD>0 and math.clamp(((hzN.pos.X-SoH.Position.X)*TWb.X+(hzN.pos.Z-SoH.Position.Z)*TWb.Z)/PDD,0,1)or 0
if mDi(hzN.pos,SoH.Position+TWb*o9p)<15 then YUI=true break end
end
end
end
if YUI and cEO and xwZ then
local gYH=S6h(xwZ.Position-cEO.Position)
gYH=gYH.Magnitude>0.5 and gYH.Unit or Vector3.new(0,0,-1)
local MON=Vector3.new(-gYH.Z,0,gYH.X)
local gAH={
cEO.Position-gYH*18,
cEO.Position+MON*20,
cEO.Position-MON*20,
}
local SvW,tta=nil,-1
for FTg,Vdo in ipairs(gAH)do
local yxA=lvh(Vdo)
if yxA>tta then SvW,tta=Vdo,yxA end
end
if SvW and tta>14 then
Iuo.soloTweenPoint(SvW,UNl,"Flanking elevator",true)
end
end
local Nzm=Iuo.soloTweenPoint(WvJ,UNl,"To elevator",xyh or Iuo.departureSeconds()~=nil)
hqc=Nzm=="arrived"
end
if not hqc and not stE then
local BBh=os.clock()
local zv5=false
hqc=qQM(WvJ,Jue and 2.5 or 6,function()
if UNl()then return true end
local T3Q=Rlc()
local lPo=os.clock()
if T3Q and Iuo.soloReady()and Iuo.soloTweenPoint and mDi(WvJ,T3Q.Position)>10
and lPo>=(Iuo.retryTravelAt or 0)and lPo-math.max(Iuo.lastTweenAt or 0,BBh)>=2.5 then
zv5=true
return true
end
return false
end)
if zv5 and not stE and Iuo.soloReady()and Iuo.soloTweenPoint then
local AvN=Iuo.soloTweenPoint(WvJ,UNl,"To elevator",xyh or Iuo.departureSeconds()~=nil)
hqc=AvN=="arrived"
end
end
if eFy and stE and aNY and rfQ.Autoplay and Ean==NCJ.generation and not eOu("InElevator")then
stE=false
hqc=qQM(WvJ,2.5,UNl)
end

if not hqc and not stE and aNY and rfQ.Autoplay and Rlc()and not Dtl()and(xyh or not Iuo.lastPathOk)and Iuo.legClear(Rlc(),WvJ)then
kpR({{Position=WvJ}})
local iqO=os.clock()+1.5
while os.clock()<iqO and aNY and rfQ.Autoplay and Iuo.points and not Dtl()do task.wait(0.05)end
WER()
end
if t5T and aNY and rfQ.Autoplay and Ean==NCJ.generation then
Iuo.dangerScale=1
SPE()
end
else
D7d="Waiting by elevator"
end
Iuo.dangerScale=1
end

local Vma=rkB()
local function ZO7(Gvr)
local vll=Gvr.ActionText:lower():match("^%s*(%a+)")
return vll=="buy"or vll=="purchase"
end
local function UHe()
local V98={}
local xHJ=workspace:FindFirstChild("Elevators")
for u5i,g0f in ipairs(xHJ and xHJ:GetDescendants()or{})do
if g0f:IsA("ProximityPrompt")and g0f.Enabled and g0f.Parent and ZO7(g0f)
and os.clock()>=(Vma[g0f]or 0)then
V98[#V98+1]=g0f
end
end
return V98
end



local hN4={broken=false,snap=nil,floor=nil,who=nil}
NCJ.spawn(function()
while aNY do
pcall(function()
local N3Y=tonumber(nZX("Floor"))
if hN4.floor and N3Y and N3Y<hN4.floor then hN4.broken,hN4.who=false,nil end
hN4.floor=N3Y or hN4.floor
if not nZX("DandyStoreOpen")then
if hN4.snap then table.clear(Vma)end
hN4.snap=nil
return
end
local tF5={}
for Xgd,IA9 in ipairs(KDW:GetPlayers())do
local UIC=IA9~=ZOv and IA9.Character and IA9.Character:FindFirstChild("Inventory")
if UIC then
for sEp=1,4 do
local TVu=UIC:FindFirstChild("Slot"..sEp)
tF5[IA9.Name..":"..sEp]=TVu and tostring(TVu.Value)or"None"
end
end
end
if hN4.snap then
for j6D,AiG in pairs(tF5)do
local YvJ=hN4.snap[j6D]
if YvJ~=nil and AiG~=YvJ and AiG~="None"and AiG~=""then
if not hN4.broken then DYk("Shop",(j6D:match("^[^:]+")or"?").." bought - shopping is on","Activity")end
hN4.broken,hN4.who=true,j6D
end
end
end
hN4.snap=tF5
end)
task.wait(0.3)
end
end)
local function yOG()
D7d="Shopping"
local cOh=UHe()[1]
if not cOh then return end
local nBS,UMK=NCJ.generation,workspace:FindFirstChild("Elevators")
local dVD=YkP(cOh.Parent)
if not(UMK and dVD)then return end
local function A1O()
return not aNY or not rfQ.Autoplay or not rfQ.Shop or NCJ.generation~=nBS
or not nZX("DandyStoreOpen")or not cOh:IsDescendantOf(UMK)or not cOh.Enabled or not ZO7(cOh)
end
Vma[cOh]=os.clock()+4
if not qQM(dVD,math.max(3,cOh.MaxActivationDistance-2),A1O)then return end
task.wait(0.25+math.random()*0.3)
if A1O()then return end
local bT8,Jj5=Rlc(),YkP(cOh.Parent)
if not bT8 or not Jj5 or(bT8.Position-Jj5).Magnitude>cOh.MaxActivationDistance then return end
Vma[cOh]=math.huge
Irs(cOh.HoldDuration)
task.wait(0.5)
end

local function Sbs()
if Iuo.soloReady()then return I40()end
local NjQ,fCz=nZX("RequiredGenerators"),nZX("GeneratorsCompleted")
if type(NjQ)~="number"or type(fCz)~="number"or NjQ<=0 then return false end
local ief=NjQ-fCz
if ief<=0 then return true end
local TSY=0
for GYi,rxR in ipairs(b4T())do
if DLv(rxR,"Completed")==false and X5V(rxR)then TSY+=1 end
end
return TSY>=ief
end


do
local nUq
local Mqc=rkB()


local function rFv()
return Iuo.soloReady()and(tonumber(nZX("GeneratorsCompleted"))or 0)==0 and#om3()>0
end
local qTr={
ichor=0,runStart=0,floorStart=0,lastProgressAt=0,lastProgSum=0,
abilityDone=false,abilityRoom=nil,abilityTriedAt=0,
spotted=rkB(),spotSkip=rkB(),capsulesSeen=rkB(),floorBanked={},
resetting=false,resetNotified=false,
machinesRun=0,floorsRun=0,capsulesRun=0,spotsRun=0,abilitiesRun=0,
estIchorPerMin=0,
}
Iuo.grind=qTr
do

local pHV={Cosmo=true,Soulvester=true,Goob=true,Scraps=true,Glisten=true,Ginger=true,Sprout=true}
function qTr.resetRun()
qTr.ichor,qTr.runStart,qTr.floorStart=0,os.clock(),os.clock()
qTr.lastProgressAt,qTr.lastProgSum=os.clock(),0
qTr.abilityDone,qTr.abilityRoom,qTr.abilityTriedAt=false,nil,0
qTr.resetting,qTr.resetNotified=false,false
qTr.machinesRun,qTr.floorsRun,qTr.capsulesRun,qTr.spotsRun,qTr.abilitiesRun=0,0,0,0,0
table.clear(qTr.floorBanked)
table.clear(qTr.spotted)
table.clear(qTr.spotSkip)
table.clear(qTr.capsulesSeen)
end
function qTr.onNewFloor(lbo)
local mM4=os.clock()
local ncU=tonumber(nZX("Floor"))or 1
if qTr.runStart<=0 or(ncU==1 and qTr.floorsRun>0)then qTr.resetRun()end
qTr.abilityDone,qTr.abilityRoom,qTr.abilityTriedAt=false,lbo,0
qTr.floorStart,qTr.lastProgressAt,qTr.lastProgSum=mM4,mM4,0
qTr.resetting,qTr.resetNotified=false,false
table.clear(qTr.spotted)
table.clear(qTr.spotSkip)
table.clear(qTr.capsulesSeen)
end
function qTr.onMachineDone()
qTr.ichor+=5
qTr.machinesRun+=1
qTr.lastProgressAt=os.clock()
end
function qTr.onCapsule(ngH)
if ngH and qTr.capsulesSeen[ngH]then return end
if ngH then qTr.capsulesSeen[ngH]=true end
qTr.ichor+=2
qTr.capsulesRun+=1
end
function qTr.onFloorCleared(i5I)
if not i5I or qTr.floorBanked[i5I]then return end
qTr.floorBanked[i5I]=true
qTr.ichor+=(i5I>=16)and 6 or 5
qTr.floorsRun+=1
end
function qTr.onAbility()
if qTr.abilityDone then return end
qTr.abilityDone=true
qTr.ichor+=5
qTr.abilitiesRun+=1
end
function qTr.onSpot(p4G)
if not p4G or qTr.spotted[p4G]then return end
qTr.spotted[p4G]=true
local odj=tonumber(nZX("Floor"))or 1
qTr.ichor+=(odj>=16)and 1.25 or 1
qTr.spotsRun+=1
end
function qTr.updateProgress()
local B0R=0
for UJX,kcd in ipairs(b4T())do
B0R+=tonumber(DLv(kcd,"CurrentAmount"))or 0
end
if B0R>qTr.lastProgSum+0.5 then
qTr.lastProgSum=B0R
qTr.lastProgressAt=os.clock()
end
end
function qTr.updateTelemetry()
local hug=os.clock()
local DYT=tonumber(nZX("Floor"))or 1
local iJe=tonumber(nZX("RequiredGenerators"))or math.max(4,#b4T())
local QHC=0
local XlR=MAP()
local p3N=XlR and XlR:FindFirstChild("Items")
for Ac3,fcN in ipairs(p3N and p3N:GetChildren()or{})do
if fcN.Name=="ResearchCapsule"or fcN.Name=="ExperimentCapsule"or fcN.Name=="Ichor"or fcN.Name=="IchorPickup"or fcN.Name=="IchorCapsule"then
QHC+=1
end
end
local znb=#MHH()
local aNR=(DYT>=16)and 1.25 or 1
local B91=(DYT>=16)and 6 or 5
local eMk=iJe*5+5+B91+math.min(QHC,4)*2+znb*aNR

local Tfs=iJe*26+22+(DYT>10 and(DYT-10)*3 or 0)
local jPE=eMk/math.max(0.5,Tfs/60)
local ITN=(qTr.runStart>0)and math.max(0.25,(hug-qTr.runStart)/60)or 0.25
local bzh=qTr.ichor/ITN
qTr.estIchorPerMin=jPE
return bzh,jPE,eMk
end
function qTr.summary()
local LCR,f8n=qTr.updateTelemetry()
local XiL=qTr.abilityDone and"Abil OK"or"Abil..."
return("%.1f/m live · ~%.1f/m est · +%g (%s)"):format(LCR,f8n,math.floor(qTr.ichor+0.5),XiL)
end
function qTr.fireFloorAbility()

if qTr.abilityDone or not be1()then return false end
if eOu("InElevator")or not nZX("FloorActive")then return false end
local jgZ=zLt()
if not jgZ then return false end
local Tk5=tostring(jgZ:GetAttribute("ToonName")or"")
if pHV[Tk5]then
qTr.abilityDone=true
return false
end
local rD4=jgZ:FindFirstChild("Abilities")
local ar5=rD4 and rD4:FindFirstChild("Ability1")
if not ar5 then
qTr.abilityDone=true
return false
end
local Sxz=ar5:FindFirstChild("CurrentCooldown")
if Sxz and Sxz.Value>0 then
qTr.onAbility()
return true
end
if os.clock()-qTr.abilityTriedAt<1.2 or NCJ.input:GetFocusedTextBox()then return false end
qTr.abilityTriedAt=os.clock()
local D49=tonumber(jgZ:GetAttribute("HoldAbilityDuration"))or Pws.hold[Tk5]
SFH(mwp.UseAbility,(D49 and D49>0)and(D49+0.25)or 0.08)
task.delay(0.45,function()
local Ja3=zLt()
local cRe=Ja3 and Ja3:FindFirstChild("Abilities")
local kH9=cRe and cRe:FindFirstChild("Ability1")
local ny6=kH9 and kH9:FindFirstChild("CurrentCooldown")
if ny6 and ny6.Value>0 then qTr.onAbility()end
end)
HzC="ABSOLUTE GRIND · +5 Ichor ability"
return true
end
function qTr.scanSpots()
local pde=tostring(ZOv and ZOv.UserId or"")
for quO,jga in ipairs(OCa().list)do
if not qTr.spotted[jga.m]then
local YqS=pde~=""and jga.m:GetAttribute("EncounterCredited_"..pde)==true
if YqS or jga.sees or jga.chasing then
qTr.onSpot(jga.m)
end
end
end
end
function qTr.trySpotTwisted()
if not Iuo.soloReady()or os.clock()-qTr.floorStart>18 then return false end
local SGE,wew=P0H(),Rlc()
if not(SGE and wew and SGE.Health>1)then return false end
local OUd=os.clock()
local Miz,F1r=nil,50
for akO,IMF in ipairs(OCa().list)do
if not qTr.spotted[IMF.m]and(qTr.spotSkip[IMF.m]or 0)<=OUd
and not IMF.recalled and not lsY(IMF.m,IMF.p)
and not IMF.p.lethal and IMF.p.kind~="camper"and not IMF.p.zone
and IMF.d>14 and IMF.d<F1r then
Miz,F1r=IMF,IMF.d
end
end
if not Miz then return false end
qTr.spotSkip[Miz.m]=OUd+60
D7d="Grind · Spotting "..Miz.p.name.." (+1 Ichor)"
local lsD=S6h(wew.Position-Miz.pos)
local Dxc=lsD.Magnitude>0.1 and lsD.Unit or Vector3.new(1,0,0)
local mnT=Miz.pos+Dxc*26
local EvZ=OUd+1.8
Iuo.soloTweenPoint(mnT,function()
qTr.scanSpots()
return not aNY or not rfQ.Autoplay or rfQ.PlayMode~="AbsoluteGrind"
or os.clock()>EvZ or Z2h()
or qTr.spotted[Miz.m]==true
end,"Spotting (+1 Ichor)",true)
qTr.scanSpots()
return true
end
function qTr.checkPaceReset()
local UoJ=tonumber(nZX("Floor"))or 1
if not Iuo.soloReady()or UoJ<4 or mkm()<2 or qTr.resetting then return qTr.resetting end
if os.clock()-qTr.lastProgressAt>=60 then
qTr.resetting=true
if not qTr.resetNotified then
qTr.resetNotified=true
DYk("ABSOLUTE GRIND · Pace stalled","Banking floor/encounter Ichor and resetting.","Activity")
end
return true
end
return false
end
end

local function LmS()
local uN3,Csy=P0H(),zLt()
local PIH=MAP()
if HzC:sub(1,6)=="Bumped"and os.clock()-(Iuo.bumpAt or 0)>3 then HzC=""end
if PIH~=nUq then
nUq,n5z,Iuo.retryTravelAt,Iuo.lastTweenAt=PIH,nil,nil,0
Iuo.groundOnly,Iuo.recentFlee=nil,nil
NCJ.hidingInProp,NCJ.tweenNoclip,NCJ.tweenNoclipUntil=false,false,nil
Iuo.event.spot,Iuo.primedSince,Iuo.finishElev=nil,nil,nil
Iuo.skateGoal,Iuo.skateGoalAt,Iuo.skateJumpAt=nil,nil,nil
Iuo.exitedElevator,Iuo.elevIdling,Iuo.elevWaitAt,Iuo.elevExitStarted=false,false,nil,nil
table.clear(b4b)
table.clear(GDQ)
table.clear(Mqc)
table.clear(R2w)
if Iuo.gifts and Iuo.gifts.resetQuota then Iuo.gifts.resetQuota()end
if Iuo.grind and Iuo.grind.onNewFloor then Iuo.grind.onNewFloor(PIH)end
end

for rJb,G5F in ipairs(OCa().list)do
if not Mqc[G5F.m]then

if not rfQ.MonsterAlerts or DYk(G5F.p.name,G5F.p.note,"Threat")~=false then Mqc[G5F.m]=true end
end
end
local aKp=uN3~=nil and uN3.Health>0
if Ye2()then return end


if rfQ.Autoplay and aKp and PIH and Csy.Parent==JwO()and nZX("FloorActive")and SBy()then
D7d,HzC="Leaving generator","Still on the machine: stopping again"
xXM()
return
end
if not rfQ.Autoplay then
D7d,HzC="Paused",""
elseif rfQ.Shop and hN4.broken and nZX("DandyStoreOpen")and aKp and#UHe()>0 then
yOG()
elseif not(aKp and Csy.Parent~=nil and Csy.Parent==JwO()and PIH)then
D7d=aKp and"Waiting for floor"or"Dead / spectating"
WER()
if not nZX("DandyStoreOpen")then table.clear(Vma)end
elseif not nZX("FloorActive")then
Iuo.exitedElevator,Iuo.elevWaitAt,Iuo.elevExitStarted,Iuo.floorActiveAt=false,nil,nil,nil
D7d="Waiting in elevator"
local xlc=os.clock()
if xlc>=(Iuo.elevIdleAt or 0)then
Iuo.elevIdleAt=xlc+3.5+math.random()*4.0
local i8J=workspace:FindFirstChild("Elevators")
local lUW=i8J and i8J:FindFirstChild("Elevator")
local Xdi=lUW and lUW:FindFirstChild("ElevatorHitBox")
local Zj1=Rlc()
if Xdi and Xdi:IsA("BasePart")and Zj1 and not NCJ.input:GetFocusedTextBox()then
local cFf=math.max(1.5,Xdi.Size.X*0.5-2.5)
local r1x=math.max(1.5,Xdi.Size.Z*0.5-2.5)
local OKI=(math.random()*2-1)*cFf
local Tq7=(math.random()*2-1)*r1x
local yHc=Xdi.CFrame:PointToWorldSpace(Vector3.new(OKI,0,Tq7))
Iuo.elevIdling=true
kpR({{Position=Vector3.new(yHc.X,Zj1.Position.Y,yHc.Z)}})
end
end
elseif(function()
Iuo.floorActiveAt=Iuo.floorActiveAt or os.clock()
if Iuo.elevIdling then
Iuo.elevIdling=false
WER()
end
if Iuo.exitedElevator or I40()or Iuo.departureSeconds()then return false end
if Iuo.elevExitStarted and os.clock()-Iuo.elevExitStarted>4.5 then
Iuo.exitedElevator=true
return false
end
local Zbd=Rlc()
if not Zbd then return false end
local ndF=workspace:FindFirstChild("Elevators")
local jxY=ndF and ndF:FindFirstChild("Elevator")
local sqB=jxY and jxY:FindFirstChild("ElevatorHitBox")
local Tna=false
if sqB and sqB:IsA("BasePart")then
local jta=sqB.CFrame:PointToObjectSpace(Vector3.new(Zbd.Position.X,sqB.Position.Y,Zbd.Position.Z))
Tna=math.abs(jta.X)<=sqB.Size.X*0.5+1.5 and math.abs(jta.Z)<=sqB.Size.Z*0.5+1.5
end
if eOu("InElevator")or Tna then return true end
Iuo.exitedElevator=true
return false
end)()then

local Vio=workspace:FindFirstChild("Elevators")
local WZk=Vio and Vio:FindFirstChild("Elevator")
local GMp=WZk and WZk:FindFirstChild("Base")
local ILu=WZk and WZk:FindFirstChild("ElevatorHitBox")
local FNd=WZk and WZk:FindFirstChild("Positions")
local v0U=FNd and FNd:FindFirstChild("DoorClose")
local Y93=FNd and FNd:FindFirstChild("DoorOpen")
local tEV=WZk and WZk:FindFirstChild("ElevatorDoor")
local EZM=Rlc()
local r59=true
if tEV and tEV:IsA("Model")and Y93 and v0U then
local j2B=tEV:GetPivot().Position
r59=(j2B-Y93.Position).Magnitude<=(j2B-v0U.Position).Magnitude+1
end
if not r59 then
Iuo.elevWaitAt=Iuo.elevWaitAt or os.clock()
if os.clock()-Iuo.elevWaitAt<2.0 then
D7d="Waiting for elevator door"
WER()
return
end
end
if GMp and v0U and EZM then
D7d="Exiting elevator"
Iuo.elevExitStarted=Iuo.elevExitStarted or os.clock()
local lgq=S6h(v0U.Position-GMp.Position)
lgq=lgq.Magnitude>0.5 and lgq.Unit or Vector3.new(0,0,-1)
local gCP=Vector3.new(v0U.Position.X,EZM.Position.Y,v0U.Position.Z)+lgq*12
kpR({{Position=gCP}})
task.wait(0.1)
else
Iuo.exitedElevator=true
end
elseif eOu("InElevator")and Sbs()then
D7d="Waiting in elevator"
WER()
elseif(I40()or Iuo.departureSeconds())and not eOu("InElevator")then
if rfQ.PlayMode=="AbsoluteGrind"and I40()and Iuo.grind then
Iuo.grind.onFloorCleared(tonumber(nZX("Floor"))or 1)
end


local gCF=OCa()
if gCF.chaser and gCF.chaseD<18 and not Iuo.departureSeconds()then SPE()else Aez()end
elseif rfQ.PlayMode=="AbsoluteGrind"and Iuo.grind and(function()
Iuo.grind.updateProgress()
Iuo.grind.scanSpots()
HzC=Iuo.grind.summary()
if not Iuo.grind.abilityDone then Iuo.grind.fireFloorAbility()end
return Iuo.grind.checkPaceReset()
end)()then

D7d="Grind · Banking & resetting"
local KD7
for pTM,gwU in ipairs(OCa().list)do
if not lsY(gwU.m,gwU.p)and(not KD7 or gwU.d<KD7.d)then KD7=gwU end
end
if KD7 then
if Iuo.soloReady()and Iuo.soloTweenPoint then
Iuo.soloTweenPoint(KD7.pos,function()return not aNY or not rfQ.Autoplay or rfQ.PlayMode~="AbsoluteGrind"end,"Resetting run",true)
else
kpR({{Position=KD7.pos}})
end
end
return
elseif rfQ.PlayMode=="Distractor"and uN3.Health>1 and uFt()then
return
elseif Z2h()or(os.clock()<(Iuo.leaveFleeUntil or 0)and OCa().nearest<math.max(rfQ.FleeRange*1.3,35))then
SPE()
elseif Iuo.groundOnly and os.clock()<Iuo.groundOnly.settleUntil and uN3.FloorMaterial==Enum.Material.Air then
D7d="Waiting for landing"
elseif os.clock()<(Pws.holdingUntil or 0)then
D7d="Using ability"
WER()
elseif rfQ.PlayMode~="AbsoluteGrind"and Iuo.gifts.level()==1 and not(Iuo.gifts.needMachine and#om3()>0)and Iuo.gifts.run()then
return
elseif rfQ.PlayMode=="AbsoluteGrind"and Iuo.gifts.urgent()and Iuo.gifts.run()then
return
elseif rfQ.PlayMode=="AbsoluteGrind"and Iuo.grind and Iuo.grind.trySpotTwisted()then
return
elseif lA4()and b3t()then
Up1(lA4())
elseif Iuo.event.active()then
local VYr,C5R=Iuo.event.active()
Iuo.event.run(C5R or Iuo.event.goals())
elseif Iuo.glistenNeeds()then
Iuo.babysitGlisten((Iuo.glistenNeeds()))
elseif rfQ.PlayMode~="AbsoluteGrind"and(Iuo.gifts.level()<=2 or not rFv())and not(Iuo.gifts.needMachine and#om3()>0)and Iuo.gifts.run()then
return
elseif Iuo.isLabs()and#b4T()==0 and#MHH()==0 and nZX()~=nil and(nZX():GetAttribute("ComboRound")==true or nZX():GetAttribute("IceHeadStomp")==true or string.find(tostring(nZX():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
D7d="Skating Score Attack"
local SLD=Rlc()
if SLD and PIH then
local WdR=os.clock()

if not Iuo.skateGoal or mDi(Iuo.skateGoal,SLD.Position)<8 or WdR>=(Iuo.skateGoalAt or 0)then
local sO7=PIH:FindFirstChild("Waypoints")
local KH4=sO7 and sO7:GetChildren()or{}
local tND
for B7J=1,6 do
if#KH4>0 then
local UVp=KH4[math.random(#KH4)]
local gVy=YkP(UVp)
if gVy and mDi(gVy,SLD.Position)>18 then tND=gVy;break end
end
end
if not tND then
local lzo=math.random()*math.pi*2
local o7S=28+math.random()*18
tND=Vector3.new(SLD.Position.X+math.cos(lzo)*o7S,SLD.Position.Y,SLD.Position.Z+math.sin(lzo)*o7S)
end
Iuo.skateGoal=tND
Iuo.skateGoalAt=WdR+3.5+math.random()*1.5
kpR({{Position=tND}})
end

local uLs=S6h(SLD.AssemblyLinearVelocity).Magnitude
if uLs>10 and WdR>=(Iuo.skateJumpAt or 0)and not NCJ.input:GetFocusedTextBox()then
Iuo.skateJumpAt=WdR+1.1+math.random()*0.7
SFH(Enum.KeyCode.Space,0.06)
end
end
elseif Sbs()then
Aez()
else
if Csy:GetAttribute("ToonName")=="Vee"then Pws.tryUse()end
local yiJ=rfQ.Items and fTH()
if yiJ then
Iuo.routeItem=yiJ
gpP(yiJ)
Iuo.routeItem=nil
else
local z37,qGU,iLv,tg0=j2O()
local u12=rfQ.PlayMode=="Survivalist"and 180 or 300
if not z37 then
D7d=Iuo.primedSince and"Waiting for the team (last machine is primed)"or(#b4T()>0 and"Re-routing to a machine"or"No machines yet")
elseif qGU>=u12 then
TKW(z37,iLv)
else
Iuo.machineReasonText=tg0
Iuo.routeTarget=z37
local Gan=tostring(z37:GetAttribute("MinigameType")or""):lower()
Iuo.routeTitle=Gan:find("treadmill",1,true)and"Treadmill"or(z37==zSi()and"Elevator machine"or"Machine")
NgO(z37)
Iuo.machineReasonText,Iuo.routeTarget,Iuo.routeTitle,Iuo.routeItem=nil,nil,nil,nil
end
end
end
end
local function x49()
local kjh=NCJ.generation
local hE8,LzF=nil,0
while aNY and NCJ.generation==kjh do
local zvl,dBm=pcall(LmS)
if not zvl then
NCJ.fault("Planner",dBm)
Iuo.machineReasonText,Iuo.routeTarget,Iuo.routeTitle,Iuo.routeItem=nil,nil,nil,nil
Iuo.fleeing,Iuo.dangerScale,Iuo.noPfs=false,1,false
WER()
if dBm~=hE8 or os.clock()-LzF>10 then
warn("[Vee's Controller] Planner",dBm)
hE8,LzF=dBm,os.clock()
end
end
task.wait(0.1)
end
end
local FL8,eCR,zpl,vnz=zLt(),MAP(),rfQ.Autoplay,be1()
local coR=NCJ.input:GetFocusedTextBox()~=nil
function NCJ.checkContext()
if not aNY then return end
local GCT,mVk,MRE,Bmq=zLt(),MAP(),rfQ.Autoplay,be1()
local a0R=NCJ.input:GetFocusedTextBox()~=nil
if GCT==FL8 and mVk==eCR and MRE==zpl and Bmq==vnz and a0R==coR then return end
FL8,eCR,zpl,vnz,coR=GCT,mVk,MRE,Bmq,a0R
NCJ.generation+=1
if not MRE then Iuo.retryTravelAt=nil end
Iuo.machineReasonText,Iuo.routeTarget,Iuo.routeTitle,Iuo.routeItem=nil,nil,nil,nil
NCJ.cancelTrip()
NCJ.clearWalls()
NCJ.cancel(NCJ.planner)
NCJ.planner=nil
WER()
wPf(false)
NCJ.resetBoost()
NCJ.releaseInputs()
tUc=0
kbR.on,kbR.mode,kbR.untilT,kbR.panicUntil=false,"none",0,nil
kbR.saving,kbR.deadline=false,false
Iuo.fleeing,Iuo.dangerScale,Iuo.noPfs=false,1,false
Iuo.plannedGoal,Iuo.plannedPath,Iuo.jukeSpot=nil,nil,nil
Iuo.sideUntil,Iuo.deadIn,Iuo.rekeyN,Iuo.rekeyHold=nil,0,0,nil
if not coR then NCJ.planner=NCJ.spawn(x49)end
end
SuQ(fV3.Heartbeat:Connect(NCJ.checkContext))
if not coR then NCJ.planner=NCJ.spawn(x49)end
end


NCJ.spawn(function()
local mgR=false
local function gC8()
local D73,gQh,PXK,Uix=0,0,0,0
for RAX,dNR in ipairs(KDW:GetPlayers())do
local RMq=(JwO()and JwO():FindFirstChild(dNR.Name))or dNR.Character
local qZo=RMq and RMq:FindFirstChildOfClass("Humanoid")
if qZo and qZo.Health>0 and(not JwO()or RMq.Parent==JwO())then
D73+=1
local OqK=math.max(0,tonumber(RMq:GetAttribute("BonusHearts"))or 0)
local Jkm=math.max(1,qZo.MaxHealth-OqK)
local D53=math.max(0,Jkm-qZo.Health)
Uix+=D53
if D53>0 then gQh+=1 end
if qZo.Health<=1 then PXK+=1 end
end
end
return D73,gQh,PXK,Uix
end
local function rcC(xQt)
local ttm=tostring(xQt.Name or"")
if xQt:IsA("StringValue")then ttm=ttm.." "..tostring(xQt.Value or"")end
for kmo,IRy in ipairs({"Title","DisplayName","Description","Desc"})do
local xTj=xQt:GetAttribute(IRy)
if type(xTj)=="string"then ttm=ttm.." "..xTj end
end
return ttm:lower()
end
local function L29(geB)

if geB:find("extra heart",1,true)or geB:find("max heart",1,true)or geB:find("spare heart",1,true)then
return false
end
if geB:find("firstaid",1,true)or geB:find("first aid",1,true)or geB:find("medkit",1,true)
or geB:find("heal all",1,true)or geB:find("medical",1,true)or geB:find("mending",1,true)
or geB:find("restore",1,true)or(geB:find("heal",1,true)and(geB:find("team",1,true)or geB:find("toon",1,true)or geB:find("all",1,true)or geB:find("heart",1,true)))
or(geB:find("bandage",1,true)and geB:find("all",1,true))then
return true
end
return false
end
local function zo7(cwe)
if rfQ.PreferFreshLegs then
for Xjg,qM9 in ipairs(cwe)do
if qM9.Name=="RunningOnFumes"or qM9.Name=="FreshLegs"
or(qM9:IsA("StringValue")and qM9.Value=="Fresh Legs")then
return qM9
end
end
end
local nt3,U2W,f23,UVM=gC8()
local v8D=UVM>=3 or U2W>=2 or(f23>=1 and nt3<=2)or(nt3>0 and U2W>=math.ceil(nt3*0.5))
local Ey5,bUj={},{}
for Mxn,TSM in ipairs(cwe)do
local FY6=rcC(TSM)
if L29(FY6)then
if v8D then
Ey5[#Ey5+1]=TSM
else
bUj[#bUj+1]=TSM
end
else
Ey5[#Ey5+1]=TSM
end
end
local zvI=#Ey5>0 and Ey5 or bUj
return zvI[math.random(#zvI)]
end
while aNY do
pcall(function()
local nbC=nZX()
local ul1=nbC and nbC:FindFirstChild("CardVote")
if not nZX("CardVoting")or(ul1 and ul1:GetAttribute("Announcement"))then
mgR=false
elseif rfQ.Autoplay and rfQ.CardVote and not mgR and ul1 then
local HNC=ul1:GetChildren()
if#HNC>0 then
mgR=true
local t1r=NCJ.generation
task.wait(1+math.random()*1.5)
local VsS=xly:FindFirstChild("Events")
VsS=VsS and VsS:FindFirstChild("CardVoteEvent")
HNC=ul1:GetChildren()
if aNY and rfQ.Autoplay and rfQ.CardVote and t1r==NCJ.generation and VsS and nZX("CardVoting")
and uKi:FindFirstChild("CardVote")==ul1 and not ul1:GetAttribute("Announcement")and#HNC>0 then
VsS:FireServer(zo7(HNC))
else
mgR=false
end
end
end
end)
task.wait(0.25)
end
end)




do
local function Oj5(CgO,V0t)
if not aNY or not rfQ.CloseAds or CgO.Name~="TemporaryPopUp"or not CgO:IsA("GuiObject")
or not CgO:IsDescendantOf(V0t)then return end
local MTU=CgO:FindFirstAncestor("PopUpLayer")
if not(MTU and MTU:IsA("ScreenGui"))and not UWc:HasTag(CgO,"PopUp")then return end
local CUj=CgO:FindFirstChild("ExitButton",true)
if CUj and CUj:IsA("GuiButton")then CgO:Destroy()end
end
NCJ.spawn(function()
while aNY do
local atw,wMZ=pcall(function()
local Yjy=ZOv:FindFirstChildOfClass("PlayerGui")
if not Yjy or not rfQ.CloseAds then return end
for q32,ncE in ipairs(Yjy:GetChildren())do
if ncE.Name=="PopUpLayer"then
for Deg,shy in ipairs(ncE:GetDescendants())do
if shy.Name=="TemporaryPopUp"then Oj5(shy,Yjy)end
end
end
end
for lT3,c7p in ipairs(UWc:GetTagged("PopUp"))do Oj5(c7p,Yjy)end
end)
if not atw then NCJ.fault("Vee ads",wMZ)end
task.wait(0.2)
end
end)
end







do
local function HZv()
if NCJ.travelTween or Llv()or QBy()or Ye2()or SBy()or Cx8()then return true end
local dDj=OCa()
return dDj.chaser~=nil or dDj.seen or dDj.nearest<40
end


local LXW,RBB,PKi=0,0,0
local e0i=NCJ.support.power
local Ioi={}
local function cpL(io3,INs)
Ioi[io3]=true
NCJ.support.power=false
NCJ.fault(io3,INs or"Unavailable")
end
local function H1d(scY)
if not Ioi[scY]then return end
Ioi[scY]=nil
if not next(Ioi)then NCJ.support.power=e0i end
end
local function I1l(sm4)
return fV3:Set3dRenderingEnabled(sm4)
end
local function mpr()
local Tik,Cdv=pcall(function()return fV3:Is3dRenderingEnabled()end)
if Tik and type(Cdv)=="boolean"then szG.previousRender=Cdv
else cpL("3D rendering","Could not read the previous state.")end
local GHj,K9I=pcall(getfpscap)
if GHj and type(K9I)=="number"and K9I>=0 and K9I<math.huge and type(setfpscap)=="function"then
szG.previousCap=K9I
else cpL("FPS cap","Could not preserve the previous cap.")end
szG.applied=true
end
local function hP0(Sgz,SV0)
if szG.cap==Sgz or SV0<LXW then return end
local PRO,prL=pcall(setfpscap,Sgz)
if PRO and prL~=false then szG.cap,szG.changedCap=Sgz,true;H1d("FPS cap")
else
LXW=SV0+1
cpL("FPS cap",prL)
end
end
szG.restore=function()
if not szG.applied then return end
local PZS=os.clock()
if aNY and PZS<RBB then return end


for unJ=1,(aNY and 1 or 2)do
if szG.changedRender then
local Tno,oBQ=pcall(I1l,szG.previousRender)
if Tno and oBQ~=false then szG.changedRender=false end
end
if szG.changedCap then
local iPQ,EDA=pcall(setfpscap,szG.previousCap)
if iPQ and EDA~=false then szG.changedCap=false end
end
if not szG.changedCap and not szG.changedRender then
H1d("Low power")
if szG.previousCap~=nil and szG.cap~=nil then H1d("FPS cap")end
szG.applied,szG.cap=false,nil
szG.previousRender,szG.previousCap=nil,nil
LXW,RBB,PKi=0,0,0
return
end
end
if not aNY then error("Could not restore low power settings.")end
RBB=PZS+1
cpL("Low power","Restoration failed. Retrying.")
end
NCJ.spawn(function()
while aNY do
local N4V,Upp=pcall(function()
if not rfQ.TrueAFK then szG.restore()return end
local evD=os.clock()
if not szG.applied or evD-PKi>1 or RBB>0 then
if not szG.applied then mpr()end
PKi,RBB=evD,0
if szG.previousRender~=nil then
local XLK,HJf=pcall(I1l,false)
if XLK and HJf~=false then szG.changedRender=true;H1d("3D rendering")
else cpL("3D rendering",HJf)end
end
szG.cap=nil
end
if szG.previousCap~=nil and evD>=LXW then
hP0(HZv()and rfQ.BoostFps or rfQ.AFKFps,evD)
end
end)
if not N4V then cpL("Low power",Upp)end
task.wait(N4V and 0.05 or 1)
end
end)
end


AJC="overlays"
local Omg=Instance.new("Folder")
NCJ.espFolder=Omg
Omg.Name="DandyHubESP"
local yci=pcall(function()
Omg.Parent=(type(gethui)=="function"and gethui())or game:GetService("CoreGui")
end)
NCJ.support.esp=yci and Omg.Parent~=nil
if not yci then warn("[Vee's Controller] The client did not allow the world overlay.")end
local XVr={}

local function mJw(NnX)
if not NnX.cone then return end
for LFB,Vl9 in ipairs(NnX.cone)do Vl9:Destroy()end
NnX.cone=nil
NnX.coneKey=nil
end
local function yGw(NvE)
local DlC=XVr[NvE]
if DlC then
if DlC.hl then DlC.hl:Destroy()end
if DlC.ring then DlC.ring:Destroy()end
mJw(DlC)
if DlC.bb then DlC.bb:Destroy()end
XVr[NvE]=nil
end
end

local function xnw(Tef,rNz)
local lWf=XVr[Tef]


if lWf and(lWf.hl.Parent~=Omg or(lWf.bb and(lWf.bb.Parent~=Omg or lWf.t.Parent~=lWf.bb))
or(lWf.ring and lWf.ring.Parent~=Omg)
or(lWf.cone and lWf.cone[1]and lWf.cone[1].Parent~=Omg))then
yGw(Tef)
lWf=nil
end
if not lWf then
local lBQ=Instance.new("Highlight")
lBQ.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
lBQ.FillTransparency,lBQ.OutlineTransparency=0.75,0.1
lWf={hl=lBQ,whole=Tef:IsA("Model")or Tef:IsA("BasePart")}
lBQ.Adornee=lWf.whole and Tef or rNz
lBQ.Parent=Omg
XVr[Tef]=lWf
end
local X4m=lWf.whole and Tef or rNz
if lWf.hl.Adornee~=X4m then lWf.hl.Adornee=X4m end
if not lWf.hl.Enabled then lWf.hl.Enabled=true end
lWf.part=rNz
if lWf.bb and lWf.bb.Adornee~=rNz then lWf.bb.Adornee=rNz end
if lWf.bb and rfQ.EspLabels and not rfQ.LockIn then
if not lWf.bb.Enabled then lWf.bb.Enabled=true end
if not lWf.t.Visible then lWf.t.Visible=true end
end
if rfQ.EspLabels and not rfQ.LockIn and not lWf.bb then
local Z7T=Instance.new("BillboardGui")
Z7T.Size,Z7T.StudsOffset=UDim2.fromOffset(190,36),Vector3.new(0,4,0)
Z7T.AlwaysOnTop,Z7T.Adornee,Z7T.MaxDistance=true,rNz,1500
local PWO=Instance.new("TextLabel")
PWO.Size,PWO.BackgroundTransparency=UDim2.fromScale(1,1),1
PWO.Font,PWO.TextSize=Enum.Font.GothamMedium,12
PWO.TextColor3=lWf.color or Color3.new(1,1,1)
PWO.TextStrokeTransparency=0.45
PWO.Parent=Z7T
Z7T.Parent=Omg
lWf.bb,lWf.t=Z7T,PWO
elseif(not rfQ.EspLabels or rfQ.LockIn)and lWf.bb then
lWf.bb:Destroy()
lWf.bb,lWf.t,lWf.text=nil,nil,nil
end
return lWf
end
local function aeW(kVL,dkF,uZD,Yu9)
if not uZD then
if kVL.ring then kVL.ring:Destroy()kVL.ring=nil end
return
end
if kVL.ring and not kVL.ring.Visible then kVL.ring.Visible=true end
if not kVL.ring then
local Ovi=Instance.new("CylinderHandleAdornment")
Ovi.AlwaysOnTop,Ovi.ZIndex,Ovi.Transparency=false,0,0.82
Ovi.CFrame=CFrame.Angles(math.rad(90),0,0)*CFrame.new(0,0,2.6)
Ovi.Height=0.15
Ovi.Parent=Omg
kVL.ring=Ovi
elseif kVL.radius==uZD and kVL.ringColor==Yu9 and kVL.ring.Adornee==dkF then
return
end
kVL.radius,kVL.ringColor=uZD,Yu9
kVL.ring.Adornee,kVL.ring.Radius,kVL.ring.InnerRadius,kVL.ring.Color3=dkF,uZD,math.max(0,uZD-0.6),Yu9
end

local function G82(YW5,c7w,Ckb,KIR,nUa)
if not Ckb or Ckb<=0 then
mJw(YW5)
return
end
local OtV=math.acos(math.clamp(KIR or 0.2,-0.99,0.99))
local xsL=("%s:%.1f:%.2f"):format(tostring(c7w),Ckb,OtV)
if YW5.cone and YW5.coneKey==xsL and YW5.coneColor==nUa then return end
local YlK=6
local sLs=2+YlK
if not YW5.cone then
YW5.cone={}
for sou=1,sLs do
local a5b=Instance.new("LineHandleAdornment")
a5b.AlwaysOnTop,a5b.ZIndex,a5b.Transparency,a5b.Thickness=false,0,0.72,2
a5b.Parent=Omg
YW5.cone[sou]=a5b
end
end
YW5.coneKey,YW5.coneColor=xsL,nUa
local htB=-2.6
local x4J=CFrame.new(0,htB,0)*CFrame.Angles(0,OtV,0)
local TNv=CFrame.new(0,htB,0)*CFrame.Angles(0,-OtV,0)
local eB9,fsH=YW5.cone[1],YW5.cone[2]
eB9.Adornee,eB9.CFrame,eB9.Length,eB9.Color3=c7w,x4J,Ckb,nUa
fsH.Adornee,fsH.CFrame,fsH.Length,fsH.Color3=c7w,TNv,Ckb,nUa
for vIF=1,YlK do
local U8D=-OtV+(vIF-1)*(2*OtV/YlK)
local S1T=-OtV+vIF*(2*OtV/YlK)
local ohg=Vector3.new(math.sin(U8D)*Ckb,htB,-math.cos(U8D)*Ckb)
local xaI=Vector3.new(math.sin(S1T)*Ckb,htB,-math.cos(S1T)*Ckb)
local cQz=YW5.cone[2+vIF]
cQz.Adornee=c7w
cQz.CFrame=CFrame.lookAt(ohg,xaI)
cQz.Length=(xaI-ohg).Magnitude
cQz.Color3=nUa
end
end
local function zBL(Z7g,JEN,B3L)
if Z7g.color~=JEN then
if Z7g.color==nil then

Z7g.hl.FillColor,Z7g.hl.OutlineColor=JEN,JEN
else
XCi:Create(Z7g.hl,TweenInfo.new(0.25),{FillColor=JEN,OutlineColor=JEN}):Play()
end
Z7g.color=JEN
if Z7g.t then Z7g.t.TextColor3=JEN end
end
if Z7g.t and Z7g.text~=B3L then Z7g.text=B3L Z7g.t.Text=B3L end
end
local Tbf={}

local function MRw(HkB,PlY,XMA)
if Tbf[HkB]~=nil then return end

Tbf[HkB]=false
if not PlY then return end
local RxN=XVr[HkB]
local S1K=RxN and RxN.part
if not S1K or not(S1K==HkB or S1K:IsDescendantOf(HkB))then
S1K=HkB:IsA("BasePart")and HkB or HkB:FindFirstChildWhichIsA("BasePart",true)
end
if S1K then
Tbf[HkB]=true
zBL(xnw(HkB,S1K),PlY,rfQ.EspLabels and XMA)
end
end



NCJ.pickupNames={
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
local function W3c(HKV)
local VDA=rfQ.EspTapeSupplies and rfQ.ColTapeSupplies
local rHA=rfQ.EspChristmas and rfQ.ColChristmas
for siR,t0h in ipairs(UWc:GetTagged("Christmas26Token"))do
if t0h:IsDescendantOf(workspace)then
local ndw=t0h:FindFirstChild("TapeHolder")or t0h:FindFirstChild("PaintBucket")or t0h:FindFirstChild("Twine")
if ndw then Tbf[t0h]=false end
local RgX=ndw or t0h
if RgX.Name=="TapeHolder"then
MRw(RgX,VDA,"Tape Supplies")
else
MRw(RgX,rHA,RgX.Name=="PaintBucket"and"Paint Supplies"or(RgX.Name=="Twine"and"Twine"or"Christmas token"))
end
end
end
for bcC,qsY in ipairs(UWc:GetTagged("Ornament"))do
if qsY:IsDescendantOf(workspace)then
MRw(qsY,rHA,"Ornament")
end
end
local function eJT(bFK)
local Sp4=HKV:FindFirstChild(bFK)
if not Sp4 then return end
for U6O,whE in ipairs(Sp4:GetChildren())do
if Tbf[whE]~=nil then continue end
local Lu0=whE.Name
if Lu0=="TapeHolder"or Lu0=="Tape Supplies"or Lu0=="Wrapping Tape"then
MRw(whE,VDA,"Tape Supplies")
elseif Lu0=="Ornament"or Lu0=="OrnamentCollectibleItem"then
MRw(whE,rHA,"Ornament")
elseif bFK=="Christmas26Presents"then
MRw(whE,rHA,"Present")
elseif Lu0=="ChristmasCookie"then
MRw(whE,rHA,"Christmas Cookie")
elseif bFK=="HolidayPickups"or Lu0=="PaintBucket"or Lu0=="Twine"then
MRw(whE,rHA,NCJ.pickupNames[Lu0]or Lu0)
elseif rfQ.EspItems then
MRw(whE,rfQ.ColItem,NCJ.pickupNames[Lu0]or Lu0)
end
end
end
eJT("Items")
eJT("HolidayPickups")
if rHA then eJT("Christmas26Presents")end
end



do
local YOh={
twisted=Color3.fromHex("DFA9A4"),generator=Color3.fromHex("AAC4DC"),
ornament=Color3.fromHex("FF97BA"),ichor=Color3.fromHex("93A5FF"),rare=Color3.fromHex("69E4FF"),
machine=Color3.fromHex("32FFD1"),lethal=Color3.fromHex("FF2347"),
pebble=Color3.fromHex("FF941F"),glisten=Color3.fromHex("CB8AFF"),
chase=Color3.fromHex("FF644E"),special=Color3.fromHex("FFCA4D"),
}
local u2o=Color3.fromHex("F5FFFD")
local PXJ,Viw,eA4=nil,nil,0
local function PMj(Hlx,Jgc,qJd,J5K)
local r2A=xnw(Hlx,Jgc)
Tbf[Hlx]=true
if r2A.focus==qJd and r2A.urgent==J5K then return end
r2A.focus,r2A.urgent=qJd,J5K
local Mkl=r2A.hl
Mkl.FillColor=YOh[qJd]
Mkl.OutlineColor=(qJd=="machine"or J5K)and u2o or YOh[qJd]
local C16=qJd=="twisted"or qJd=="generator"
Mkl.OutlineTransparency=C16 and 0.2 or 0
if C16 then Mkl.FillTransparency=0.82
elseif qJd=="ornament"or qJd=="ichor"or qJd=="rare"then Mkl.FillTransparency=0.66
else Mkl.FillTransparency=qJd=="machine"and 0.22 or(J5K and 0.29 or(qJd=="lethal"and 0.37 or 0.52))end
end


local Ws6={Rare=true,VeryRare=true,UltraRare=true,Common=false,Uncommon=false}
local lny={
Bandage=true,JumperCable=true,AirHorn=true,Jawbreaker=true,BonBon=true,
ChristmasCookie=true,DandyEasterEggs=true,DandyCorn=true,BallOfWax=true,
Cobweb=true,AlarmClock=true,GlitterGlue=true,HealthKit=true,PopBottle=true,
ChocolateBox=true,SmokeBomb=true,EjectButton=true,Valve=true,ExtraHeart=true,
}
local Rdm=setmetatable({},{__mode="k"})
local function Fw9(s8N,IqL)
local APu=s8N:GetAttribute("Rarity")or s8N:GetAttribute("ItemRarity")
if APu and Ws6[APu]~=nil then return Ws6[APu]end
local ABV=IqL and IqL:FindFirstChild(s8N.Name)
if not ABV or not ABV:IsA("ModuleScript")then return lny[s8N.Name]end
local tmP=Rdm[ABV]
if tmP~=nil then return tmP end
local CHp,rxb=pcall(require,ABV)
local f16=CHp and type(rxb)=="table"and Ws6[rxb.Rarity]
if not CHp or type(rxb)~="table"or f16==nil then f16=lny[s8N.Name]==true end
Rdm[ABV]=f16
return f16
end
local jki={
Ornament="ornament",OrnamentCollectibleItem="ornament",ResearchCapsule="ichor",
ExperimentCapsule="ichor",Ichor="ichor",IchorPickup="ichor",IchorCapsule="ichor",
}
local sKw={Ornament="ornament",ResearchCapsule="ichor",ExperimentCapsule="ichor",IchorPickup="ichor"}
local function gMl(fTi,Qr5,w8j)
if Tbf[fTi]~=nil or fTi.Name=="FakeCapsule"or fTi:GetAttribute("GigiHoardProp")then return end
Qr5=Qr5 or jki[fTi.Name]
if not Qr5 and Fw9(fTi,w8j)then Qr5="rare"end
if not Qr5 or not fTi.Parent then return end
local k3e=XVr[fTi]
local oR5=k3e and k3e.part
if not oR5 or not(oR5==fTi or oR5:IsDescendantOf(fTi))then
oR5=fTi:IsA("BasePart")and fTi or fTi:FindFirstChildWhichIsA("BasePart",true)
end
if oR5 then PMj(fTi,oR5,Qr5,false)end
end
local function GdJ(m3a)
local ruM=xly:FindFirstChild("ItemModules")
for P9J,fpe in pairs(sKw)do
for X62,OAp in ipairs(UWc:GetTagged(P9J))do
if OAp:IsDescendantOf(workspace)then gMl(OAp,fpe,ruM)end
end
end
for GyA,Rok in ipairs({"Items","HolidayPickups"})do
local Bq8=m3a:FindFirstChild(Rok)
if Bq8 then
for lJu,zl8 in ipairs(Bq8:GetChildren())do gMl(zl8,nil,ruM)end
end
end
end



local function qyN(oVr,t9B)
local AdL,oKw=nil,math.huge
local lFl,POd=Iuo.machineStyle()
local qXP=mkm()>1 and zSi()
for tB8,n3t in ipairs(om3())do
local OIg=BKx(n3t)
if not OIg then continue end
local CbX=OIg.Position
local cHg=DrK(CbX)
if cHg>=300 then continue end
local mKu=WzX(n3t)
local PpI=qXP==n3t and Iuo.finishElev~=n3t
if PpI and mKu>=0.5 then continue end
local P5o=T3c[n3t]
local gqe=P5o and t9B-P5o.at<4 and P5o.len or mDi(oVr.Position,CbX)
local fCM=lFl(n3t,CbX,gqe,cHg,mKu,JJ6(CbX))
if PpI and not POd.prime then fCM+=400 end
if fCM<oKw then AdL,oKw=n3t,fCM end
end
return AdL
end
local function FNl(XAk,rfD,zUN,Mkt)
if not nZX("FloorActive")or nZX("Panic")or mkm()<=0 then return end
local gG5=rfD:FindFirstChild("Generators")
if not gG5 then return end
local PiS=zUN:FindFirstChild("Decoding")
local eii=PiS and PiS.Value
if typeof(eii)=="Instance"and eii.Parent==gG5 and DLv(eii,"Completed")==false then
return eii,oIy(eii)
end
local uJr=Iuo.routeTarget
if uJr and uJr.Parent==gG5 and DLv(uJr,"Completed")==false then
if zEF(uJr)then return uJr,oIy(uJr)end
if not X5V(uJr)then
local VFj=BKx(uJr)
if VFj and DrK(VFj.Position)<300 then return uJr,VFj end
end
end
if Viw~=rfD or Mkt>=eA4 or(PXJ and
(PXJ.Parent~=gG5 or DLv(PXJ,"Completed")~=false or X5V(PXJ)))then
Viw,eA4=rfD,Mkt+0.85
PXJ=qyN(XAk,Mkt)
end
if PXJ then
local P6W=BKx(PXJ)
if P6W and DrK(P6W.Position)<300 then return PXJ,P6W end
PXJ=nil
end
end
local function JPa(vh2,Wf6,xjX,kRm,HjH)
if Wf6.lethal or Wf6.kind=="lethal"then return"lethal"end
if Wf6.kind=="glisten"or Wf6.name=="Glisten"then return"glisten"end
if Wf6.name=="Pebble"or vh2.Name=="PebbleMonster"then return"pebble"end
if kRm then return"chase"end
if xjX>80 or(tonumber(vh2:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return end
local WJa=KYE[vh2]
if Wf6.kind=="fast"or(Wf6.kind=="gourdy"and(tonumber(vh2:GetAttribute("GourdyRagePercent"))or 0)>=75)
or(WJa and HjH-WJa.at<1.5 and Wf6.kind~="basic")then return"special"end
end
function NCJ.resetFocus()
PXJ,Viw,eA4=nil,nil,0
end
function NCJ.paintFocus(Bl5,f46)
local uTf,Bc7=zLt(),os.clock()
if not uTf or not be1()then NCJ.resetFocus();return end
for d3v,V3k in ipairs(MHH())do
local o3u=V3k:FindFirstChild("HumanoidRootPart")
if o3u then
local uGk=(o3u.Position-Bl5.Position).Magnitude
local s6I=uGk<50 and NCJ.lockedBy(V3k,uTf)
local Lpa=JPa(V3k,HLp(V3k),uGk,s6I,Bc7)
PMj(V3k,o3u,Lpa or"twisted",s6I)
end
end
local fjy,Wdh=FNl(Bl5,f46,uTf,Bc7)
for MuM,Rsc in ipairs(b4T())do
if DLv(Rsc,"Completed")==false then
local cR1=Rsc==fjy and Wdh or oIy(Rsc)
if cR1 then PMj(Rsc,cR1,Rsc==fjy and"machine"or"generator",false)end
end
end
GdJ(f46)
end
end




function NCJ.paintPartialRigs(VvQ,lin)
if not VvQ then return end
for vab,hbB in ipairs(VvQ:GetChildren())do
if Tbf[hbB]or not NCJ.rosterMember(hbB)then continue end
local ijQ=HLp(hbB)
if not ijQ.known then continue end
local pcd=hbB.PrimaryPart
if not pcd or not pcd:IsDescendantOf(hbB)then pcd=hbB:FindFirstChild("Head")end
if not pcd or not pcd:IsA("BasePart")then
local UeS=XVr[hbB]and XVr[hbB].part
pcd=UeS and UeS:IsDescendantOf(hbB)and UeS or hbB:FindFirstChildWhichIsA("BasePart",true)
end
if pcd and hbB.Parent==VvQ then
Tbf[hbB]=true
local siG=xnw(hbB,pcd)
local wWV=rfQ.EspLabels and("%s  %d st"):format(ijQ.name,math.floor(mDi(pcd.Position,lin.Position)))
zBL(siG,rfQ.ColMonster,wWV)
if siG.ring then aeW(siG,pcd,nil)end
if siG.cone then mJw(siG)end
end
end
end

local function u9Z()
local aSZ=rfQ.LockIn and rfQ.ESP and NCJ.lockedBy~=nil
if NCJ.focusActive~=aSZ then
NCJ.focusActive=aSZ
NCJ.resetFocus()
for kw0 in pairs(XVr)do yGw(kw0)end
end
if not rfQ.ESP and not next(XVr)then return end
table.clear(Tbf)
local qgx,yJW=Rlc(),MAP()
if aSZ and qgx and yJW then
NCJ.paintFocus(qgx,yJW)
elseif rfQ.ESP and qgx and yJW then
if rfQ.EspMonsters then
local uGP=NCJ.rosterFor(yJW)
for rgQ,WjU in ipairs(OCa().list)do
local zMs=uGP and WjU.m.Parent==uGP and NCJ.rosterMember(WjU.m)and WjU.m:FindFirstChild("HumanoidRootPart")
if zMs and zMs:IsA("BasePart")then
Tbf[WjU.m]=true
local uoj=KYE[WjU.m]
local DYv=(WjU.chasing or(uoj and os.clock()-uoj.at<1.5))and rfQ.ColChase or rfQ.ColMonster
local SFl
if rfQ.EspLabels then
local caV={}
if WjU.huntsMe then caV[#caV+1]="HUNTING YOU"elseif WjU.ordered then caV[#caV+1]="ORDERS"elseif WjU.recalled then caV[#caV+1]="recalled"end
if WjU.chasing then caV[#caV+1]="CHASING"
elseif WjU.busy then
local rZj=WjU.target
caV[#caV+1]="after "..tostring(rZj and(rZj:GetAttribute("ToonName")or rZj.Name)or"?")
elseif WjU.sees then caV[#caV+1]="sees you"end
if uoj and os.clock()-uoj.at<1.5 then caV[#caV+1]="ABILITY"
elseif WjU.p.cd>0 and WjU.p.kind~="basic"then
local kOa=uoj and(uoj.at+WjU.p.cd-os.clock())or 0
if kOa>0 then caV[#caV+1]=("cd %ds"):format(math.ceil(kOa))end
end
if WjU.p.kind=="gourdy"then caV[#caV+1]=("rage %d%%"):format(tonumber(WjU.m:GetAttribute("GourdyRagePercent"))or 0)end
if WjU.p.kind=="lethal"then caV[#caV+1]="LETHAL"end
SFl=("%s  %d st"):format(WjU.p.name,math.floor(WjU.d))
if#caV>0 then SFl..="\n"..table.concat(caV," · ")end
end
local vTf=xnw(WjU.m,zMs)
zBL(vTf,DYv,SFl)
local iXi=rfQ.EspVision and not lsY(WjU.m,WjU.p)
local Wcu,maj,jnH
if iXi then Wcu,maj,jnH=mOl(WjU.m,WjU.p)end
local nR9=Wcu and WjU.d<Wcu*2.2
aeW(vTf,zMs,nR9 and maj or nil,DYv)
G82(vTf,zMs,nR9 and Wcu or nil,jnH,DYv)
end
end
NCJ.paintPartialRigs(uGP,qgx)
end
if rfQ.EspGens then
for J9j,HnC in ipairs(b4T())do
local Hhc=oIy(HnC)
if Hhc and DLv(HnC,"Completed")==false then
Tbf[HnC]=true
local Vh9
if rfQ.EspLabels then
local ktt,FNA=DLv(HnC,"CurrentAmount"),DLv(HnC,"RequiredAmount")
local PKg=ktt and FNA and FNA>0 and math.floor(math.clamp(ktt/FNA,0,1)*100)
Vh9=("Machine %s  %d st"):format(PKg and(PKg.."%")or"-",math.floor(mDi(Hhc.Position,qgx.Position)))
end
zBL(xnw(HnC,Hhc),rfQ.ColGen,Vh9)
end
end
end
if rfQ.EspItems or rfQ.EspTapeSupplies or rfQ.EspChristmas then
W3c(yJW)
end
if rfQ.EspToons then
for WZS,tHF in ipairs(Ph0())do
local VOJ=tHF:FindFirstChild("HumanoidRootPart")
local y1l=tHF:FindFirstChildOfClass("Humanoid")
if tHF~=zLt()and VOJ and VOJ:IsA("BasePart")and y1l and y1l.Health>0 then
Tbf[tHF]=true
local H9N=rfQ.EspLabels and("%s  %d♥"):format(tHF:GetAttribute("ToonName")or tHF.Name,y1l.Health)
zBL(xnw(tHF,VOJ),rfQ.ColToon,H9N)
end
end
end
end
for Sya in pairs(XVr)do
if not Tbf[Sya]then yGw(Sya)end
end
table.clear(Tbf)
end
NCJ.spawn(function()
while aNY and yci do
local lKV,awU=pcall(u9Z)
if not lKV then NCJ.fault("Overlays",awU)GNO.DandyHubEspError=awU end
task.wait(0.15)
end
end)



do
local pzp=game:GetService("Lighting")
local YS6={
Ambient=Color3.fromRGB(200,200,200),OutdoorAmbient=Color3.fromRGB(200,200,200),
Brightness=2,ExposureCompensation=0,GlobalShadows=false,
FogEnd=100000,FogStart=99999,
}
local X0Z={Density=0,Haze=0,Glare=0}
local T3U,hm4=false,{}
local function fYw(VuR)
local VTp=hm4[VuR]
if not VTp then return end
hm4[VuR]=nil
for li7,EKa in ipairs(VTp.connections)do EKa:Disconnect()end
for Pq5,dmo in pairs(VTp.original)do
pcall(function()
if VuR[Pq5]==VTp.targets[Pq5]then VuR[Pq5]=dmo end
end)
end
end
local function gck(VxD,PpQ)
if hm4[VxD]then return end
local pB0={original={},connections={},targets=PpQ}
hm4[VxD]=pB0
for cUt,aNJ in pairs(PpQ)do
local function aAw()
if hm4[VxD]~=pB0 then return end
local lp3=VxD[cUt]
if lp3~=aNJ then
pB0.original[cUt]=lp3
VxD[cUt]=aNJ
end
end
table.insert(pB0.connections,VxD:GetPropertyChangedSignal(cUt):Connect(aAw))
aAw()
end
end
local function bdr(by2)
if T3U and by2.Parent==pzp and by2:IsA("Atmosphere")then gck(by2,X0Z)end
end
function NCJ.setFullbright(vhu)
if vhu==T3U then return end
T3U=vhu
if T3U then
gck(pzp,YS6)
for M1R,His in ipairs(pzp:GetChildren())do bdr(His)end
else
for vgq in pairs(hm4)do fYw(vgq)end
end
end
SuQ(pzp.ChildAdded:Connect(bdr))
SuQ(pzp.ChildRemoved:Connect(fYw))
end



do
local Xgx=100
local ByZ=game:GetService("GuiService")


local ORw={
box=Color3.fromRGB(42,42,46),slot=Color3.fromRGB(52,52,57),
edge=Color3.fromRGB(10,10,12),text=Color3.new(1,1,1),
fill=Color3.fromRGB(104,104,112),dim=Color3.fromRGB(170,170,176),
red=Color3.fromRGB(255,96,96),
}
local Ok9,Svc=ORw.text,ORw.red
local function BD8(ZFG,cHZ)return ZFG and ZFG:FindFirstChild(cHZ)end
local function fmu(IWM)
return IWM and(IWM:IsA("TextLabel")or IWM:IsA("TextButton"))and IWM.Text:gsub("<[^>]*>","")or""
end
local function Xxs(Lqj,jcX)
local xne=Instance.new("UICorner")
xne.CornerRadius,xne.Parent=UDim.new(0,8),Lqj
if jcX then
local eQP=Instance.new("UIStroke")
eQP.ApplyStrokeMode,eQP.Thickness=Enum.ApplyStrokeMode.Border,3
eQP.Color,eQP.Parent=ORw.edge,Lqj
end
end
local function E1K(eNB,vUS,tY5)
local qXp=Instance.new("TextLabel")
qXp.Name,qXp.Archivable,qXp.Active=vUS,false,false
qXp.AutoLocalize=false
if vUS=="LockInText"then Xxs(qXp,true)end
qXp.BackgroundColor3,qXp.BackgroundTransparency=ORw.box,tY5 and 0 or 1
qXp.TextColor3,qXp.Font=Ok9,Enum.Font.FredokaOne
qXp.BorderSizePixel,qXp.Text,qXp.TextScaled=0,"",true
qXp.TextWrapped,qXp.RichText=false,false
local D5F=Instance.new("UITextSizeConstraint")
D5F.MinTextSize,D5F.MaxTextSize,D5F.Parent=1,16,qXp
qXp.Parent=eNB
return qXp
end
local function D7a(Q7M,KLN)
local Vxz=Instance.new("Frame")
Vxz.Name,Vxz.Active,Vxz.ClipsDescendants=KLN,false,true
Vxz.BorderSizePixel,Vxz.BackgroundColor3,Vxz.BackgroundTransparency=0,ORw.box,0.08
if KLN~="LockIn"then Xxs(Vxz,true)end
Vxz.Parent=Q7M
return Vxz
end
local function OPL(Q7m,kbN)
if Q7m.Text~=kbN then Q7m.Text=kbN end
end

local function AV2(TL3,JTm)
local hir=xly
for NNp in TL3:gmatch("[^.]+")do hir=BD8(hir,NNp)end
local aYJ=type(JTm)=="string"and JTm~=""and BD8(hir,JTm)
local tep=aYJ and aYJ:IsA("ModuleScript")and NCJ.definition(aYJ)
return tep or nil
end
local function Tlv(aYD,tt4,pBm)
local DV9=AV2(aYD,tt4)
local X8H=DV9 and DV9[pBm or"Icon"]
return type(X8H)=="string"and X8H or""
end
local function q8r(sgl,GHk)
local gCV=sgl:GetAttribute("MaskToon")
local ULH=type(gCV)=="string"and gCV~=""and gCV or tostring(sgl:GetAttribute("ToonName")or"")
local VDr=Tlv("SharedData.TowerData",ULH,"AbilityIcon")
if VDr==""then VDr=Tlv("SharedData.TowerData",(ULH:gsub("[%s&]",""):gsub("And","")),"AbilityIcon")end
if VDr~=""then return VDr end
for nwS,zu5 in ipairs(GHk:GetDescendants())do
if zu5:IsA("ImageLabel")and zu5.Name=="Icon"and zu5.Image~=""then return zu5.Image end
end
return""
end
local function zF6(a4G)
local NJ0,pG6=BD8(a4G,"ScreenGui"),BD8(a4G,"HUD")
for Ru6,kCt in ipairs({BD8(BD8(NJ0,"Menu"),"Hearts")or false,
BD8(NJ0,"HealthFrame")or false,BD8(pG6,"LeftStatus")or false})do
for MKB,zux in ipairs(kCt and kCt:GetDescendants()or{})do
if zux:IsA("ImageLabel")and zux.Image~=""and zux.Name:match("^Heart%d*$")then return zux.Image end
end
end
end
local function jBU(hr7,Del)
local dDB=Instance.new("ImageLabel")
dDB.Name,dDB.Archivable,dDB.Active=Del,false,false
dDB.BackgroundTransparency,dDB.BorderSizePixel=1,0
dDB.ScaleType,dDB.Parent=Enum.ScaleType.Fit,hr7
return dDB
end
local function PWp(w8i,p44)
if w8i.Image~=p44 then w8i.Image=p44 end
w8i.Visible=p44~=""
end



local function Ii4(tsC,MIH)
if(tonumber(tsC:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local yRu=BD8(tsC,"ChasingValue")
local FDZ=yRu and yRu:IsA("ObjectValue")and yRu.Value
if FDZ then
if FDZ~=MIH and FDZ~=ZOv then return false end
local Pe8=BD8(tsC,"Chasing")
return tsC:GetAttribute("Chasing")==true or(Pe8 and Pe8:IsA("BoolValue")and Pe8.Value==true)or false
end
return tsC:GetAttribute("DessaHuntTarget")==ZOv.Name
end
NCJ.lockedBy=Ii4
local function KxO(e8Y,wua)
if e8Y.alert~=wua.alert then return e8Y.alert end
if e8Y.d~=wua.d then return e8Y.d<wua.d end
return e8Y.name<wua.name
end
local function qQg(mEh,kb4,c81)
local Uy1,TZn=0,0
for G8n,tYP in ipairs(MHH())do
local OiV=(VUw(tYP)-c81).Magnitude
if OiV<=Xgx then
Uy1+=1
local NCc=mEh[Uy1]or{}
NCc.name,NCc.d=HLp(tYP).name,OiV
NCc.icon=Tlv("MonsterData",tYP.Name)
NCc.alert=OiV<50 and Ii4(tYP,kb4)
if NCc.alert then TZn+=1 end
mEh[Uy1]=NCc
end
end
for s5S=#mEh,Uy1+1,-1 do mEh[s5S]=nil end
if Uy1>1 then table.sort(mEh,KxO)end
return TZn
end




local ZZL={
Inventory={Margin={Slots={Slot1=1,Slot2=2,Slot3=3,Slot4=4}}},
Ability={AbilityButton="Ability",Trinkets=true},
}
local IKC={
HUD={LeftStatus=true,RightControls=ZZL},
ScreenGui={HealthFrame=true,AbilityIcon=true,TrinketSlot1=true,TrinketSlot2=true,
Menu={Stamina=true,Hearts=true,Inventory=ZZL.Inventory,Tapes=true,Trinkets=true}},
}

local Mb6={}
local function l9A(GKw)
local F0r=Mb6[GKw]
if F0r then return F0r.normal end
return GKw.Visible
end

local function ryU(r9k,CKa,lpY,a6Q)
if type(CKa)=="number"then
local Z0P=BD8(a6Q,"Slot"..CKa)
local d34=Z0P and Z0P.Value
if not d34 or d34==""or d34=="None"then return"","",false end
d34=tostring(d34)
local gFp=BD8(r9k,"Charges")
local KY0=gFp and l9A(gFp)and fmu(gFp)or""
local kjB=Tlv("ItemModules",d34)
if kjB==""then return"",d34:gsub("(%l)(%u)","%1 %2"),false end
return kjB,KY0,false
end
local gnq=r9k:GetAttribute("state")
local zoS=fmu(BD8(BD8(r9k,"Cooldown"),"Label"))
local YUE=q8r(lpY,r9k)
if gnq=="Cooldown"and zoS~=""then return YUE,zoS,true end
if gnq and gnq~="Ready"then return YUE,tostring(gnq),true end
return YUE,YUE==""and"Ability"or"",false
end

local F9Z
local function uWs(ngz)
if ngz.closed then return end
ngz.closed=true
for mmx,rcn in ipairs(ngz.links)do rcn:Disconnect()end
for uqn,KyT in pairs(ngz.children)do uWs(KyT)end
for kEp,wRF in ipairs(ngz.created)do wRF:Destroy()end
if ngz.button then ngz.owner.buttons[ngz.button]=nil end
for Ilm,gFN in ipairs(ngz.changes)do
if Mb6[gFN.o]==gFN then Mb6[gFN.o]=nil end
pcall(function()
if gFN.o[gFN.key]==gFN.value then gFN.o[gFN.key]=gFN.normal end
end)
end
end
local function B2O(wUb)
return{owner=wUb,children={},links={},changes={},created={}}
end
local function qeK(ipe,Sr0,SXs)
table.insert(ipe.links,Sr0:Connect(function(...)
if ipe.closed then return end
local cT8,WyJ=pcall(SXs,...)
if not cT8 then
rfQ.LockIn=false
NCJ.stopLockIn()
NCJ.fault("Lock In",WyJ)
end
end))
end
local function uvM(HMm,swg,w0E,Ya7)
local Hgo={o=swg,key=w0E,normal=swg[w0E],value=Ya7}
table.insert(HMm.changes,Hgo)
qeK(HMm,swg:GetPropertyChangedSignal(w0E),function()
if swg[w0E]~=Ya7 then
Hgo.normal=swg[w0E]
swg[w0E]=Ya7
end
end)
swg[w0E]=Ya7
return Hgo
end


local function Z2s(HZW,YL1)
if YL1:IsA("GuiObject")then Mb6[YL1]=uvM(HZW,YL1,"Visible",false)end
end
local function HaZ(iam)
for E47,h70 in ipairs(iam:GetChildren())do
if(h70.Name=="LockInText"and h70:IsA("TextLabel")or h70.Name=="LockInScale"and h70:IsA("UIScale"))
and not h70.Archivable then h70:Destroy()end
end
end
local function Ouo(Wbh,phk,Hit,c7b)
if phk:IsA("GuiObject")then HaZ(phk)end
if Hit==true then Z2s(Wbh,phk);return end
local e9d=type(Hit)~="table"
if e9d and not phk:IsA("GuiButton")then return end
if c7b and phk:IsA("GuiObject")then
uvM(Wbh,phk,"BackgroundTransparency",1)
if phk:IsA("ImageButton")or phk:IsA("ImageLabel")then uvM(Wbh,phk,"ImageTransparency",1)end
if phk:IsA("TextButton")or phk:IsA("TextLabel")then
uvM(Wbh,phk,"TextTransparency",1)
uvM(Wbh,phk,"TextStrokeTransparency",1)
end
end
if e9d then
local tlN=E1K(phk,"LockInText",true)
tlN.AnchorPoint,tlN.Position=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5)
tlN.Visible,tlN.ZIndex=false,phk.ZIndex+1
Wbh.button=phk
local rYY,ead=jBU(tlN,"Art"),E1K(tlN,"Note")
rYY.Position,rYY.Size=UDim2.fromScale(0.08,0.08),UDim2.fromScale(0.84,0.84)
ead.ZIndex,rYY.ZIndex=tlN.ZIndex+2,tlN.ZIndex+1
ead.TextStrokeTransparency=0
if type(Hit)=="number"then tlN:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
Wbh.owner.buttons[phk]={key=Hit,label=tlN,art=rYY,note=ead,
limit=ead:FindFirstChildOfClass("UITextSizeConstraint")}
table.insert(Wbh.created,tlN)
end
local function FL9(Gzt)
if Wbh.children[Gzt]or Gzt.Name=="Template"or Gzt.Parent~=phk then return end
if Gzt.Name=="LockInText"then
local X2T=Wbh.owner.buttons[phk]
if X2T and Gzt~=X2T.label and Gzt:IsA("TextLabel")and not Gzt.Archivable then Gzt:Destroy()end
return
end
local FH9=not e9d and Hit[Gzt.Name]
local qEq
if c7b and Gzt:IsA("Folder")then


qEq=B2O(Wbh.owner)
Wbh.children[Gzt]=qEq
Ouo(qEq,Gzt,{},true)
elseif c7b and Gzt:IsA("UIStroke")then
qEq=B2O(Wbh.owner)
Wbh.children[Gzt]=qEq
uvM(qEq,Gzt,"Enabled",false)
elseif FH9 and(Gzt:IsA("GuiObject")or Gzt:IsA("ScreenGui"))then
qEq=B2O(Wbh.owner)
Wbh.children[Gzt]=qEq
Ouo(qEq,Gzt,FH9,Gzt:IsA("GuiObject")and FH9~=IKC.ScreenGui.Menu)
elseif c7b and Gzt:IsA("GuiObject")and(e9d or not Gzt:IsA("GuiButton"))then
qEq=B2O(Wbh.owner)
Wbh.children[Gzt]=qEq
Z2s(qEq,Gzt)
end
end
qeK(Wbh,phk.ChildAdded,FL9)
qeK(Wbh,phk.ChildRemoved,function(Ia7)
local s5F=Wbh.children[Ia7]
if s5F then uWs(s5F);Wbh.children[Ia7]=nil end
end)
for Jf1,fSX in ipairs(phk:GetChildren())do FL9(fSX)end
end




local function mTc(a1L)
local as0,Lhs=a1L.Name,a1L.Parent
if not Lhs then return false end
if as0:sub(1,10)=="GiftToast_"then return true end
if as0=="CheerSlot"or as0=="HoverZone"then return Lhs.Name=="Christmas26Cheer"end
if as0=="Topbar"then return Lhs.Name=="HUD"end
return false
end
local function o4Q(jUZ,Sdz)
local ytF=B2O(jUZ.owner)
jUZ.children.clutter=ytF
local function xrZ(eue)
if ytF.children[eue]or not eue:IsA("GuiObject")or not mTc(eue)then return end
local Wc4=B2O(jUZ.owner)
ytF.children[eue]=Wc4
Z2s(Wc4,eue)
end
qeK(ytF,Sdz.DescendantAdded,xrZ)
qeK(ytF,Sdz.DescendantRemoving,function(hBO)
local Uzt=ytF.children[hBO]
if Uzt then uWs(Uzt);ytF.children[hBO]=nil end
end)
for wNb,wRq in ipairs(Sdz:GetDescendants())do xrZ(wRq)end
end

local function S98(HOG)
local iVx=B2O(nil)
iVx.owner,iVx.pg,F9Z=iVx,HOG,iVx
iVx.buttons,iVx.list,iVx.rows={},{},{}


for dy2,RSC in ipairs(HOG:GetChildren())do
if RSC.Name=="VeesLockIn"and RSC:IsA("ScreenGui")and RSC:GetAttribute("VeeOverlay")==true then
RSC:Destroy()
end
end
local WWc=Instance.new("ScreenGui")
iVx.gui=WWc
table.insert(iVx.created,WWc)
WWc.Name,WWc.Archivable,WWc.ResetOnSpawn="VeesLockIn",false,false
WWc:SetAttribute("VeeOverlay",true)
WWc.DisplayOrder,WWc.ZIndexBehavior=NCJ.gui.DisplayOrder-1,Enum.ZIndexBehavior.Sibling
WWc.IgnoreGuiInset=true
pcall(function()
WWc.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
WWc.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None
end)
WWc.Parent=HOG
local Gx4=D7a(WWc,"LockIn")
Gx4.BackgroundTransparency,Gx4.ZIndex=1,0
Gx4.Size=UDim2.fromScale(1,1)
iVx.layer=Gx4
Gx4.Visible=false

local function YZj(mEz,HAN,DqZ,du1,pOW,bMH,WHQ)
local NSR=D7a(mEz,HAN)
NSR.Position,NSR.Size=UDim2.fromOffset(DqZ,du1),UDim2.fromOffset(pOW,bMH)
if WHQ then NSR:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
return NSR
end
local function Kcc(p0X,Kiw,RsI,Aoa,rj6,mqz,Q7N)
local dRJ=E1K(p0X,Kiw)
dRJ.Position,dRJ.Size=UDim2.fromOffset(RsI,Aoa),UDim2.fromOffset(rj6,mqz)
dRJ:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=Q7N
dRJ.TextStrokeTransparency=0.4
return dRJ
end
iVx.status=Instance.new("Frame")
iVx.status.Name,iVx.status.Active,iVx.status.BackgroundTransparency="Status",false,1
iVx.status.AnchorPoint,iVx.status.Size=Vector2.new(0,1),UDim2.fromOffset(386,106)
iVx.status.Parent=Gx4
iVx.scale=Instance.new("UIScale")
iVx.scale.Parent=iVx.status
local yH9=YZj(iVx.status,"Tapes",0,0,114,60)
iVx.tapeArt=jBU(yH9,"Art")
iVx.tapeArt.Position,iVx.tapeArt.Size=UDim2.fromOffset(8,13),UDim2.fromOffset(36,34)
iVx.tapes=Kcc(yH9,"Count",46,9,62,42,36)
iVx.heartBox,iVx.hearts=YZj(iVx.status,"Hearts",118,0,156,60),{}
iVx.staminaBox=YZj(iVx.status,"Stamina",0,64,274,42)
iVx.fill=Instance.new("Frame")
iVx.fill.Name,iVx.fill.BorderSizePixel,iVx.fill.BackgroundColor3="Fill",0,ORw.fill
iVx.fill.Parent=iVx.staminaBox
Xxs(iVx.fill)
iVx.stamina=Kcc(iVx.staminaBox,"Value",10,5,254,32,28)
iVx.stamina.TextXAlignment,iVx.stamina.ZIndex=Enum.TextXAlignment.Left,2
iVx.trinkets={}
for foG=1,2 do
local CwP=YZj(iVx.status,"Trinket"..foG,280+(foG-1)*55,54,51,51,true)
local zaC=jBU(CwP,"Art")
zaC.Position,zaC.Size=UDim2.fromOffset(6,6),UDim2.fromOffset(39,39)
iVx.trinkets[foG]=zaC
end

iVx.top=Instance.new("Frame")
iVx.top.Name,iVx.top.Active,iVx.top.BackgroundTransparency="FloorBar",false,1
iVx.top.AnchorPoint,iVx.top.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,4)
iVx.top.Size=UDim2.fromOffset(480,72)
iVx.top.Visible=false
iVx.top.Parent=Gx4
iVx.topScale=Instance.new("UIScale")
iVx.topScale.Parent=iVx.top
iVx.floor=Kcc(iVx.top,"Floor",0,0,480,20,19)
iVx.pill=YZj(iVx.top,"Objective",0,22,480,26,true)
local Iir=Instance.new("UIGradient")
Iir.Rotation=90
Iir.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(150,150,150))
Iir.Parent=iVx.pill
iVx.objective=Kcc(iVx.pill,"Value",10,2,460,22,19)
iVx.message=Kcc(iVx.top,"Message",0,51,480,21,17)
iVx.floor.TextStrokeTransparency,iVx.message.TextStrokeTransparency=0,0
iVx.radar=D7a(Gx4,"Nearby")
iVx.radar.AnchorPoint=Vector2.new(1,0)
iVx.head=E1K(iVx.radar,"Heading",true)
iVx.head.Font=Enum.Font.FredokaOne
Xxs(iVx.head)
iVx.headLimit=iVx.head:FindFirstChildOfClass("UITextSizeConstraint")
local eMd=Instance.new("ScrollingFrame")
eMd.Name,eMd.BorderSizePixel,eMd.BackgroundTransparency="Twisteds",0,1
eMd.ScrollingDirection,eMd.ScrollBarThickness=Enum.ScrollingDirection.Y,3
eMd.ScrollBarImageColor3,eMd.ClipsDescendants=Ok9,true
eMd.Parent,iVx.scroll=iVx.radar,eMd
Ouo(iVx,HOG,IKC,false)
o4Q(iVx,HOG)
return iVx
end
local function kF8(vvx,Noo)
while vvx and vvx~=Noo do
if vvx:IsA("GuiObject")and not vvx.Visible then return false end
if vvx:IsA("ScreenGui")and not vvx.Enabled then return false end
vvx=vvx.Parent
end
return vvx==Noo
end
local function Hin(LPh,a1J,soZ,lxS,WKJ)
LPh.scale.Scale=math.clamp(math.min(lxS/1100,WKJ/620),0.55,1.35)
LPh.status.Position=UDim2.new(0,10,1,-10)
local Zbh=BD8(BD8(uKi,"PlayerStats"),ZOv.Name)
local njF=BD8(Zbh,"SurvivalPoints")
PWp(LPh.tapeArt,Tlv("ItemModules","Tape"))
OPL(LPh.tapes,tostring(njF and njF.Value or"-"))
LPh.heartImage=LPh.heartImage or zF6(LPh.pg)
local RvM=math.clamp(math.floor(soZ.MaxHealth),0,10)
local f8O=math.min(44,math.floor(146/math.max(1,RvM)))
for UTa=1,RvM do
local Xer=LPh.hearts[UTa]
if not Xer then
Xer={art=jBU(LPh.heartBox,"Heart"),glyph=E1K(LPh.heartBox,"Glyph")}
Xer.glyph:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=48
LPh.hearts[UTa]=Xer
end
local Af0,tM4=UDim2.fromOffset(8+(UTa-1)*f8O,math.floor((60-f8O)/2)),UTa<=soZ.Health
Xer.art.Position,Xer.art.Size=Af0,UDim2.fromOffset(f8O-2,f8O)
Xer.glyph.Position,Xer.glyph.Size=Af0,UDim2.fromOffset(f8O-2,f8O)
PWp(Xer.art,LPh.heartImage or"")
Xer.art.ImageTransparency=tM4 and 0 or 0.8
Xer.glyph.Visible=not LPh.heartImage
OPL(Xer.glyph,"♥")
Xer.glyph.TextTransparency=tM4 and 0 or 0.8
end
for QW4=#LPh.hearts,RvM+1,-1 do
local Rbi=table.remove(LPh.hearts)
Rbi.art:Destroy()
Rbi.glyph:Destroy()
end
LPh.heartBox.BackgroundColor3=soZ.Health<=1 and Color3.fromRGB(120,36,40)or ORw.box
local HWd=rfQ.SprintBoost or kbR.unlimited(a1J)
local Xpp,HZb=eOu("CurrentStamina")or 0,eOu("Stamina")or 0
local UKO=HWd and 1 or HZb>0 and math.clamp(Xpp/HZb,0,1)or 0
LPh.fill.Size=UDim2.fromScale(UKO,1)
LPh.fill.Visible=UKO>0
OPL(LPh.stamina,HWd and"Stamina: INF"or("Stamina: %d/%d"):format(Xpp,HZb))
local Uzz=BD8(a1J,"Trinkets")
for CA1=1,2 do
local AEt=BD8(Uzz,"Trinket"..CA1)
local ClI=AEt and AEt.Value or a1J:GetAttribute("EquippedTrinket"..CA1)
PWp(LPh.trinkets[CA1],Tlv("SharedData.TrinketData",ClI and tostring(ClI)))
end
end


local function pIV(nwK,n4m)
local i3F=BD8(BD8(nwK.pg,"HUD"),"Topbar")
nwK.top.Visible=i3F~=nil and l9A(i3F)
if not nwK.top.Visible then return end
nwK.topScale.Scale=math.min(math.clamp(n4m/900,0.7,1.35),n4m*0.56/480)
local function Imw(kzx)
local Qze=i3F:FindFirstChild(kzx,true)
local Jk2=Qze and(fmu(Qze))or""

local i2i=Qze~=nil and Jk2~=""and Qze.TextTransparency<1
while i2i and Qze~=i3F do
if Qze:IsA("GuiObject")and not Qze.Visible then i2i=false end
Qze=Qze.Parent
end
return Jk2,i2i
end
local function tqU(aeS)
if aeS~=aeS:upper()then return aeS end
return(aeS:gsub("(%a)(%a*)",function(FMO,HNv)return FMO..HNv:lower()end))
end
local Fmr=Imw("FloorLabel")
local IDa=nZX("Floor")
OPL(nwK.floor,((Fmr~=""and Fmr or"FLOOR").." "..tostring(IDa or"-")):upper())
local LqO=tqU((Imw("MachineCount")))
OPL(nwK.objective,LqO)
nwK.pill.Visible=LqO~=""
local cLh,SUr=Imw("Message")
OPL(nwK.message,cLh)
nwK.message.Visible=SUr
end
local function ng4(lu4,bu3,VpT,OJw,oLa)
local N3d,cXu,xYt=#lu4.list,lu4.list,lu4.scroll
local H0e=math.min(N3d,oLa)
lu4.radar.Size=UDim2.fromOffset(VpT,(H0e+1)*OJw)
local Swg=math.max(1,math.floor(OJw*0.09))
lu4.head.Position=UDim2.fromOffset(Swg,Swg)
lu4.head.Size=UDim2.fromOffset(VpT-2*Swg,OJw-2*Swg)
lu4.headLimit.MaxTextSize=math.clamp(math.floor(OJw*0.72),1,lu4.maxText)
local UGL=bu3>0 and("%d ON YOU   /   %d NEAR"):format(bu3,N3d)or("TWISTEDS   "..N3d)
OPL(lu4.head,UGL)
lu4.head.BackgroundColor3=bu3>0 and ORw.red or ORw.slot
lu4.head.TextColor3=bu3>0 and ORw.edge or ORw.text
xYt.Visible,xYt.ScrollingEnabled,xYt.Active=H0e>0,N3d>H0e,N3d>H0e
xYt.Position,xYt.Size=UDim2.fromOffset(0,OJw),UDim2.fromOffset(VpT,H0e*OJw)
xYt.CanvasSize=UDim2.fromOffset(0,N3d*OJw)
local oVw=bu3>0 and cXu[1].name
if oVw~=lu4.nearest or bu3~=lu4.warnings or N3d<=H0e then xYt.CanvasPosition=Vector2.zero end
lu4.nearest,lu4.warnings=oVw,bu3
for PL8,wSC in ipairs(cXu)do
local Oqv=lu4.rows[PL8]
if not Oqv then
Oqv={name=E1K(xYt,"Name"),dist=E1K(xYt,"Distance"),art=jBU(xYt,"Portrait")}
Oqv.name.TextXAlignment=Enum.TextXAlignment.Left
Oqv.dist.TextXAlignment=Enum.TextXAlignment.Right
Oqv.nameLimit=Oqv.name:FindFirstChildOfClass("UITextSizeConstraint")
Oqv.distLimit=Oqv.dist:FindFirstChildOfClass("UITextSizeConstraint")
lu4.rows[PL8]=Oqv
end
local q4l=(PL8-1)*OJw
Oqv.name.Visible,Oqv.dist.Visible=true,true
local lAG,gj4=math.max(5,math.round(OJw*0.42)),math.floor(VpT*0.68)
PWp(Oqv.art,wSC.icon or"")
Oqv.art.Position,Oqv.art.Size=UDim2.fromOffset(Swg,q4l+1),UDim2.fromOffset(OJw-2,OJw-2)
if Oqv.art.Visible then lAG=OJw+Swg end
Oqv.nameLimit.MaxTextSize,Oqv.distLimit.MaxTextSize=lu4.maxText,lu4.maxText
Oqv.name.Position,Oqv.name.Size=UDim2.fromOffset(lAG,q4l+Swg),UDim2.fromOffset(gj4-lAG-1,OJw-2*Swg)
Oqv.dist.Position,Oqv.dist.Size=UDim2.fromOffset(gj4,q4l+Swg),UDim2.fromOffset(VpT-gj4-lAG-1,OJw-2*Swg)
Oqv.name.TextColor3,Oqv.dist.TextColor3=wSC.alert and Svc or Ok9,wSC.alert and Svc or ORw.dim
OPL(Oqv.name,wSC.name)
OPL(Oqv.dist,math.floor(wSC.d).." st")
end
for Yfc=#lu4.rows,N3d+1,-1 do
local zIC=table.remove(lu4.rows)
zIC.name:Destroy()
zIC.dist:Destroy()
zIC.art:Destroy()
end
end


local function DEZ()
local IQS=ByZ:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
local wfJ=ByZ:GetInsetArea(Enum.ScreenInsets.TopbarSafeInsets)
return wfJ.Min.X-IQS.Min.X,wfJ.Max.X-IQS.Min.X,wfJ.Min.Y-IQS.Min.Y,wfJ.Max.Y-IQS.Min.Y
end
local function bTY()
local ZbV=ByZ.TopbarInset
return ZbV.Min.X,ZbV.Max.X,ZbV.Min.Y,ZbV.Max.Y
end
local function qEr(GDx,b3u,fDn,PVL,YXH)
local WCA,BmN,z9c,irQ,MCP=pcall(DEZ)
if not WCA then WCA,BmN,z9c,irQ,MCP=pcall(bTY)end
if not WCA then BmN,z9c,irQ,MCP=0,b3u,0,select(1,ByZ:GetGuiInset()).Y end
local cSn=6
BmN,z9c=math.max(0,BmN),math.min(b3u,z9c)
local w3G,YI8=z9c-cSn,irQ+cSn
if z9c-BmN<PVL+cSn*2 then w3G,YI8=b3u-cSn,MCP+cSn end
local Z6V=GDx.layer.AbsolutePosition
local jda=BD8(BD8(GDx.pg,"HUD"),"TopNav")
for mJD,Pz3 in ipairs(jda and jda:GetDescendants()or{})do
if Pz3:IsA("GuiButton")and kF8(Pz3,GDx.pg)then
local RO5,XUj=Pz3.AbsolutePosition,Pz3.AbsoluteSize
local vOL,G3k=RO5.X-Z6V.X,RO5.Y-Z6V.Y
if vOL<w3G and vOL+XUj.X>w3G-PVL and G3k<YI8+YXH and G3k+XUj.Y>YI8 then YI8=G3k+XUj.Y+3 end
end
end
GDx.radar.Position=UDim2.new(1,w3G-b3u,0,YI8)
end
local function uKC(yJx,BeA,h89,PIg)
local lFJ=yJx.layer.AbsoluteSize
local fVK,qkj=lFJ.X,lFJ.Y
if fVK<1 or qkj<1 then yJx.layer.Visible=false;return end
local ngt=BD8(yJx.pg,"HUD")
local cXX=not ngt or ngt.Enabled
yJx.layer.Visible=cXX
local KNg=NCJ.input
local zYv=not KNg.TouchEnabled or(KNg.KeyboardEnabled and KNg.MouseEnabled)
local ffn=zYv and 1.5 or 1
yJx.maxText=16*ffn
yJx.scroll.ScrollBarThickness=math.round(3*ffn)
local Wpz=BD8(BeA,"Inventory")
for oVE,HwN in pairs(yJx.buttons)do
local hns=oVE.AbsoluteSize
local QDQ=math.min(hns.X,hns.Y)
local awO=QDQ>0 and kF8(oVE,yJx.pg)
HwN.label.Visible=awO
if awO then
local JFo,mJn,JL4=ryU(oVE,HwN.key,BeA,Wpz)
HwN.label.Size=UDim2.fromScale(QDQ/hns.X,QDQ/hns.Y)
HwN.label.BackgroundColor3=ORw.slot
PWp(HwN.art,JFo)
HwN.art.ImageTransparency=JL4 and 0.65 or 0
OPL(HwN.note,mJn)

local pTh=type(HwN.key)=="number"and JFo~=""
HwN.note.Position=UDim2.fromScale(pTh and 0.45 or 0.05,pTh and 0.58 or 0.2)
HwN.note.Size=UDim2.fromScale(pTh and 0.55 or 0.9,pTh and 0.42 or 0.6)
HwN.limit.MaxTextSize=math.clamp(math.floor(QDQ*0.42),1,40)
end
end
if not cXX then return end
Hin(yJx,BeA,h89,fVK,qkj)
pIV(yJx,fVK)

local WUG=math.floor(fVK*qkj*0.05)
local UWN=math.clamp(math.floor(math.sqrt(WUG/(zYv and 45 or 55))),1,21*ffn)
local gFc=math.min(math.floor(fVK*0.40),math.round(UWN*9))
local rus=math.round(UWN)
if gFc<=0 then return end
local ugh=qQg(yJx.list,BeA,PIg.Position)
if yJx.closed then return end
local aoz=math.max(1,math.floor(WUG/(gFc*rus))-1)
qEr(yJx,fVK,qkj,gFc,(math.min(#yJx.list,aoz)+1)*rus)
ng4(yJx,ugh,gFc,rus,aoz)
end
local function JM1()
if F9Z then
local UiL=F9Z
F9Z=nil
uWs(UiL)
end
end
local function Lec()
if not aNY or not rfQ.LockIn or not NCJ.gui or not NCJ.gui.Parent then JM1();return end
local eSb,PWm,GAb,JSz=ZOv:FindFirstChildOfClass("PlayerGui"),zLt(),P0H(),Rlc()
if not eSb or not PWm or not GAb or GAb.Health<=0 or not JSz or ZOv:GetAttribute("isDead")==true then JM1();return end
if F9Z and(F9Z.pg~=eSb or F9Z.gui.Parent~=eSb or F9Z.layer.Parent~=F9Z.gui)then JM1()end
uKC(F9Z or S98(eSb),PWm,GAb,JSz)
end
function NCJ.lockIn()
if not ORw or(not rfQ.LockIn and not F9Z)then return end
local Rqa,ojU=pcall(Lec)
if not Rqa then
rfQ.LockIn=false
JM1()
NCJ.fault("Lock In",ojU)
end
end
NCJ.stopLockIn=JM1
end


function NCJ.manualPreferences(X6X)
local EXX=X6X.ui
local KLh=EXX.desk
X6X.actions={}
X6X.order={}
local function EXO(FU5,Kg1,yxF,Qfh,zDQ)
X6X.actions[FU5]={name=Kg1,short=yxF,group=Qfh,temporary=zDQ}
table.insert(X6X.order,FU5)
end
EXO("fov","Custom FOV","FOV","Camera")
EXO("rear","Rear view","Rear","Camera",true)
EXO("shoulder","Shoulder view","Side","Camera")
EXO("steady","Reduce shake","Steady","Camera")
EXO("zoom","Quick zoom","Zoom","Camera",true)
EXO("aim","Crosshair","Aim","Visuals")
EXO("reduce","Reduce effects","Effects","Visuals")
EXO("light","Custom lighting","Light","Visuals")
EXO("fade","Character fade","Fade","Visuals")
EXO("ability","Ability cooldown","Ability","HUD")
EXO("energy","Stamina bar","Energy","HUD")
EXO("timer","Floor stopwatch","Floor","HUD")
EXO("chase","Chase timer","Chase","HUD")
EXO("pins","Waypoints","Pins","HUD")
EXO("mark","Drop marker","Mark","Action")
EXO("undo","Remove last pin","Undo","Action")
EXO("next","Next preset","Preset","Action")
EXO("wheel","Quick wheel","Wheel","Action")
local B0h={
angle={40,110,5,80},zoomAngle={15,60,5,35},side={-3,3,1,2},smooth={1,5,1,3},
shape={1,3,1,1},size={6,32,2,16},tint={1,5,1,1},opacity={10,100,5,60},
brightness={-50,50,5,10},contrast={-50,50,5,5},saturation={-100,100,10,10}
}
X6X.limits=B0h
local function FDd(wYS)return type(wYS)=="number"and math.abs(wYS)<math.huge end
local function uEQ(UcL,Rx0,j4p,dAq)return FDd(UcL)and math.clamp(UcL,Rx0,j4p)or dAq end
local function JDQ(c7i)return type(c7i)=="table"and c7i or{}end
local function IAE(KNJ)
KNJ=JDQ(KNJ)
local nEh={}
for S5d,GMI in pairs(X6X.actions)do
if GMI.group~="Action"then nEh[S5d]=KNJ[S5d]==true and not GMI.temporary end
end
for wQE,h3D in pairs(B0h)do
nEh[wQE]=math.round(uEQ(KNJ[wQE],h3D[1],h3D[2],h3D[4])/h3D[3])*h3D[3]
end
if nEh.side==0 then nEh.side=2 end
return nEh
end
X6X.snapshot=IAE
local koS,rqi=KLh.settingsFile("VeesController_Manual.json",function(mGi)
return mGi.Version==1 and type(mGi.view)=="table"and type(mGi.links)=="table"
and type(mGi.layout)=="table"and type(mGi.presets)=="table"
end)
local Hs6=koS or{}
local xJs={Version=1,skip=Hs6.skip==true,wheelOnly=Hs6.wheelOnly==true,view=IAE(Hs6.view),links={},layout={},presets={},wheel={}}
X6X.p=xJs
function X6X.shortcutKey(lbv)
if not NCJ.manualReserved then return NCJ.validKey(lbv)end
return NCJ.keyboardKey(lbv)and not NCJ.manualReserved(lbv)
end
local pOX={}
local Hhv={}
for kZN,ogg in ipairs(X6X.order)do
local FLS=JDQ(JDQ(Hs6.links)[ogg])
local YQW={hold=if type(FLS.hold)=="boolean"then FLS.hold else X6X.actions[ogg].temporary==true,
touch=FLS.touch==true or(FLS.touch==nil and ogg=="wheel"and EXX.input.TouchEnabled==true)}
if type(FLS.key)=="string"and#FLS.key<32 and not pOX[FLS.key]then
local eHx,tcj=pcall(function()return Enum.KeyCode[FLS.key]end)
if eHx and tcj and X6X.shortcutKey(tcj)and tcj~=EXX.keys.menukey and tcj~=EXX.keys.autokey then
YQW.key=tcj.Name
pOX[tcj.Name]=true
elseif eHx and tcj and NCJ.keyboardKey and NCJ.keyboardKey(tcj)then
YQW.paused=tcj.Name
pOX[tcj.Name]=true
table.insert(Hhv,tcj.Name)
end
end
xJs.links[ogg]=YQW
end
if#Hhv>0 and aNY then
DYk("Shortcut conflict",table.concat(Hhv,", ").." reserved at launch. Kept for the next launch.")
end
function X6X.keyName(bFz)
return bFz.key or(bFz.paused and bFz.paused.." (busy)")
end
function X6X.assignKey(hoH,KJv)
for zej,DnC in pairs(xJs.links)do
if DnC.paused==KJv then DnC.paused=nil end
end
xJs.links[hoH].key,xJs.links[hoH].paused=KJv,nil
X6X.dirty()
end
for jhb,SIg in ipairs({"rear","zoom","shoulder","aim","mark","next"})do
local kxD=JDQ(Hs6.wheel)[tostring(jhb)]
xJs.wheel[tostring(jhb)]=X6X.actions[kxD]and kxD~="wheel"and kxD or SIg
end
for RDS=1,4 do
local rDO=tostring(RDS)
if type(JDQ(Hs6.presets)[rDO])=="table"then xJs.presets[rDO]=IAE(Hs6.presets[rDO])end
end
xJs.slot=math.floor(uEQ(Hs6.slot,1,4,1))
for bhI,KlJ in pairs(JDQ(Hs6.layout))do
if type(bhI)=="string"and#bhI<=36 and type(KlJ)=="table"and
(bhI:match("^hud%.")or bhI:match("^touch%."))and X6X.actions[bhI:match("%.(%w+)$")]then
xJs.layout[bhI]={x=uEQ(KlJ.x,0,1,0.5),y=uEQ(KlJ.y,0,1,0.5),scale=uEQ(KlJ.scale,0.8,1.6,1)}
end
end
local Aeg,uYG=false,false
local EPs=0
function X6X.retryPrefs()
if uYG and EPs<3 then
EPs+=1
X6X.flushPrefs()
end
end
function X6X.dirty()
EPs=0
Aeg=true
KLh.queueSave()
end
function X6X.flushPrefs()
if not Aeg then return end
Aeg=false
local efs=table.clone(xJs)
efs.view=IAE(xJs.view)
efs.wheel=table.clone(xJs.wheel)
efs.presets=table.clone(xJs.presets)
for Tkz,qtp in ipairs({"links","layout"})do
efs[qtp]={}
for eej,fEF in pairs(xJs[qtp])do efs[qtp][eej]=table.clone(fEF)end
end
for NLi,Lu3 in pairs(efs.links)do
if Lu3.paused then Lu3.key,Lu3.paused=Lu3.paused,nil end
end
if rqi(efs)then uYG=false;EPs=0
else
Aeg=true
if aNY and not uYG then
uYG=true
DYk("Manual","Local save failed. Changes may only last this launch.")
end
end
end
end


function NCJ.manualStats(H2I)
local qzV={
{"time","Play time",true},{"floors","Floors cleared"},{"machines","Team machines"},
{"fast","Fastest clear",true},{"high","Highest floor"},{"chasing","Chase time",true},
{"long","Longest chase",true},{"items","Inventory gains"},{"ichor","Ichor peak gains"}
}
H2I.metrics=qzV
local function cwL(Vqv)return type(Vqv)=="number"and Vqv>=0 and Vqv<1e12 end
local function elf(Dje)
if type(Dje)~="table"then return false end
for dGA,Zyz in ipairs(qzV)do if not cwL(Dje[Zyz[1]])then return false end end
return true
end
local function u1s()
local kDt={}
for YYu,Ne2 in ipairs(qzV)do kDt[Ne2[1]]=0 end
return kDt
end
local fkR={"Session","Lifetime"}
local X9K,RMX,FJf,sHZ
local function IAv(ZEZ)
if ZEZ.Version~=1 then return false end
local syK=elf(ZEZ.Session)and elf(ZEZ.Lifetime)
return type(ZEZ.Session)=="table"or type(ZEZ.Lifetime)=="table",not syK
end
local iYN={Session={},Lifetime={}}
local w97=false
if cwL(ZOv.UserId)and ZOv.UserId>0 then
local czO="VeesController_Stats_"..tostring(ZOv.UserId)
local hBs=H2I.ui.desk.settingsFile
X9K,RMX,FJf,sHZ=hBs(czO..".json",IAv)
if sHZ=="damaged"then


w97=true
local SO7,LEc,kRc,xtm=hBs(czO..".recovery.json",function(Zr8)
local bfm,YsN=IAv(Zr8)
if not bfm or YsN or type(Zr8.Missing)~="table"then return false end
for Zns,CiV in ipairs(fkR)do
local DmO=Zr8.Missing[CiV]
if type(DmO)~="table"then return false end
for Hwe,bOG in ipairs(qzV)do
if type(DmO[bOG[1]])~="boolean"then return false end
end
end
return true
end)
RMX=not xtm and LEc or nil
if SO7 then X9K,FJf=SO7,kRc else FJf=false end
if xtm then sHZ="protected"end
elseif sHZ then RMX=nil end
end
local Ghm={Version=1}
local Z2t=false
for bv5,KCt in ipairs(fkR)do
local BD5=X9K and X9K[KCt]
local fWV=u1s()
for d6Q in pairs(fWV)do
local k45=type(BD5)=="table"and cwL(BD5[d6Q])
if k45 then fWV[d6Q]=BD5[d6Q]end
local RTm=sHZ~=nil and not k45
if w97 and X9K and type(X9K.Missing)=="table"and type(X9K.Missing[KCt])=="table"then
RTm=RTm or X9K.Missing[KCt][d6Q]==true
end
iYN[KCt][d6Q]=RTm
if RTm then Z2t=true end
end
Ghm[KCt]=fWV
end
H2I.stats,H2I.unknown=Ghm,iYN
if sHZ=="protected"and aNY then
DYk("Statistics unavailable","Storage is unreadable or incompatible. Changes will stay in memory.")
elseif Z2t and aNY then
DYk("Incomplete statistics","Original files preserved. + shows progress since recovery.")
end
if FJf and aNY then
DYk("Statistics restored","Loaded a backup. Recent changes or resets may be missing.")
end
local RZI,GnE=false,false
local zU0=RMX~=nil and type(writefile)=="function"
H2I.statStorage=zU0 and"Local"or"Memory only"
H2I.resetPending={}
function H2I.storageNotice()
local KOq=H2I.resetPending.Session and(H2I.resetPending.Lifetime and"Both resets"or"Session reset")
or(H2I.resetPending.Lifetime and"Lifetime reset")
if H2I.statStorage=="Memory only"then
return KOq and KOq.." in memory only. Relaunch may restore old totals."or"Memory only. These changes will not persist after relaunch."
end
if KOq then return KOq.." pending. Relaunch may restore old totals until saved."end
if H2I.statStorage=="Unsaved"then return"Changes not saved. Retrying automatically. Relaunch may restore older totals."end
end
function H2I.flushStats()
if not RZI then return end
RZI=false
local My6={Version=1,Session=table.clone(Ghm.Session),Lifetime=table.clone(Ghm.Lifetime)}
if w97 then
My6.Missing={Session=table.clone(iYN.Session),Lifetime=table.clone(iYN.Lifetime)}
end
if not zU0 then return end


if not GnE then H2I.statStorage="Saving"end
local VMk,uu5=RMX(My6)
if uu5 then return end
if VMk then
table.clear(H2I.resetPending)
H2I.statStorage="Local"
GnE=false
else
H2I.statStorage="Unsaved"
RZI=true
if aNY and not GnE then
GnE=true
DYk("Statistics","Local records could not be saved.")
end
end
end
local function xu4(oHq)
oHq(Ghm.Session)
oHq(Ghm.Lifetime)
RZI=true
end
local function dKh(eJ3,UHG)
if UHG>0 then xu4(function(hcr)hcr[eJ3]+=UHG end)end
end
local bWz,QLC,YGE,gze,TOL,yiW,Q0Z,STH
local OaC,yPV,u8R,u3x,bkQ
local D6k
local M31=0


local voj={}
local function cpk()
table.clear(voj)
M31=0
end
local bZI={Session=0,Lifetime=0}
local MvM={Session=false,Lifetime=false}
local zis,lc7={},{}
local Ttk,Yz9={},{}


local function JG0(Nk9,nHh)
for ZpT,qQL in pairs(Nk9)do
if qQL==false then Nk9[ZpT]=nHh end
end
end
local function LPd(UT6)
local fPv=nZX()
local ThQ,LLV=H2I.read(fPv,"GeneratorsCompleted"),H2I.read(fPv,"RequiredGenerators")
local L2z=zLt()
local NMe=H2I.read(L2z and L2z:FindFirstChild("Stats"),"Ichor")
local ujP=cwL(ThQ)and cwL(LLV)and LLV>0 and ThQ<=LLV and ThQ or false
Ttk[UT6]=ujP
Yz9[UT6]=cwL(NMe)and NMe or false
if D6k then
D6k.cuts[UT6]=ujP
D6k.ichorCuts[UT6]=Yz9[UT6]
end
end
local function nx5(vJF,E03,o6Q,WNZ)
for Hgu in pairs(MvM)do
local iwT=o6Q-math.max(E03,WNZ[Hgu]or 0)
if iwT>0 then Ghm[Hgu][vJF]+=iwT;RZI=true end
end
end
H2I.elapsed,H2I.chase=0,0
function H2I.resetStats(zSk)


local k3E=os.clock()
if bWz then H2I.sample(k3E)end
if D6k then D6k[zSk]=k3E end
LPd(zSk)
for ZrN,yCp in pairs(lc7)do yCp.cuts[zSk]=yCp.count end
Ghm[zSk]=u1s()
H2I.resetPending[zSk]=true
for pOw in pairs(iYN[zSk])do iYN[zSk][pOw]=false end
bZI[zSk]=0
MvM[zSk]=false
RZI=true
H2I.flushStats()
end
function H2I.duration(W7p)
if not cwL(W7p)then return"N/A"end
local G4V=math.floor(W7p+1e-7)
return string.format("%02d:%02d:%02d",math.floor(G4V/3600),math.floor(G4V/60)%60,G4V%60)
end
function H2I.read(UdF,LqE)
local J0G=UdF and UdF:FindFirstChild(LqE)
if J0G and J0G:IsA("ValueBase")then return J0G.Value end
end
local lEo=0
local function RHM(GWa)
local Coa=GWa and GWa:FindFirstChild("Inventory")
if not Coa then return end
local Frm={}
local ZMs=0
for KdR=1,4 do
local eU1=H2I.read(Coa,"Slot"..KdR)
if type(eU1)=="string"then
ZMs+=2^(KdR-1)
if eU1~="None"and eU1~=""then Frm[eU1]=(Frm[eU1]or 0)+1 end
end
end


local lG1=lEo~=ZMs
lEo=bit32.bor(lEo,ZMs)
if ZMs~=0 and ZMs==lEo then return Frm,lG1 end
end


local function Tl8(Ktv,dho,f1s,czF)
if f1s<=dho then lc7[Ktv]=nil;return f1s end
local xsq=lc7[Ktv]
if not xsq then
xsq={cuts={}}
lc7[Ktv]=xsq
end
if xsq.count~=f1s then
for pZv,SW6 in pairs(xsq.cuts)do
xsq.cuts[pZv]=math.min(SW6,f1s)
end
xsq.count,xsq.at=f1s,czF
end
if czF-xsq.at>1 then xsq.at=czF end
if czF-xsq.at<0.35 then return dho end
nx5("items",dho,f1s,xsq.cuts)
lc7[Ktv]=nil
return f1s
end
local function yw6(mZA,OSn,RRA,VBg)
local oei,HtC
if OSn then oei,HtC=RHM(mZA)end
H2I.hasItems=oei~=nil
if VBg and oei and yPV and not HtC then


for num in pairs(lc7)do
if not oei[num]then lc7[num]=nil end
end
for MQ4,q9E in pairs(oei)do
local VKm=yPV[MQ4]or 0
if VKm==0 then dKh("items",1);VKm=1 end
oei[MQ4]=Tl8(MQ4,VKm,q9E,RRA)
end

for YnK,a97 in pairs(yPV)do
if(oei[YnK]or 0)<a97 then
zis[YnK]=zis[YnK]or RRA
if RRA-zis[YnK]<0.6 then oei[YnK]=a97 else zis[YnK]=nil end
else zis[YnK]=nil end
end
else table.clear(zis);table.clear(lc7)end
yPV=oei
local P5K=OSn and H2I.read(mZA:FindFirstChild("Stats"),"Ichor")
H2I.hasIchor=cwL(P5K)
if H2I.hasIchor then
JG0(Yz9,P5K)
if u8R then
nx5("ichor",u8R,P5K,Yz9)
u8R=math.max(u8R,P5K)
else u8R=P5K end
end
end
local function JCU()
H2I.chase=0
H2I.chasing=false
bZI.Session,bZI.Lifetime=0,0
end
local function IhE(aEo,kBD,KN5)
local RRR
if KN5 then
local iuo=NCJ.rosterFor(MAP())
if iuo then
local r9e=false
RRR=false
for BYn,ueS in ipairs(iuo:GetChildren())do
if NCJ.rosterMember(ueS)then
r9e=true
if NCJ.lockedBy(ueS,zLt())then RRR=true;break end
local zPM=ueS:GetAttribute("Chasing")
if type(zPM)~="boolean"then zPM=H2I.read(ueS,"Chasing")end
local FA7=H2I.read(ueS,"ChasingValue")
if not ueS:FindFirstChild("HumanoidRootPart")or type(zPM)~="boolean"or(zPM and not FA7)then
RRR=nil
end
end
end
if not r9e then RRR=nil end
end
end
H2I.chaseKnown=RRR~=nil


if kBD>1.000001 then JCU()end


if not RRR then JCU();return end
if H2I.chasing then
H2I.chase+=kBD
dKh("chasing",kBD)
for xRh,pvI in pairs(bZI)do
bZI[xRh]=pvI+kBD
local mdn=Ghm[xRh]
mdn.long=math.max(mdn.long,bZI[xRh])
end
end
H2I.chasing=true
end


local function UzX(o2j,ld5)
YGE=false
H2I.floorActive,H2I.hasFloor=false,false
H2I.hasItems,H2I.hasIchor,H2I.hasMachines=false,false,false
IhE(o2j,ld5,false)
end
function H2I.statAvailable(XnO)
if XnO=="ichor"then return H2I.hasIchor end
if XnO=="items"then return H2I.hasItems end
if XnO=="machines"then return H2I.hasMachines end
if XnO=="long"or XnO=="chasing"then return H2I.chaseKnown end
return H2I.hasFloor
end
function H2I.sample(STD)
local Abe=bWz and math.max(0,STD-bWz)or 0
bWz=STD
local rYc=zLt()
local Pey=rYc and rYc:FindFirstChildOfClass("Humanoid")
local wlX=Pey and Pey.Health>0 and rYc.Parent~=nil and rYc.Parent==JwO()
local pjD=nZX()
local tJ0,skn=H2I.read(pjD,"Floor"),H2I.read(pjD,"FloorActive")
local UUJ=cwL(tJ0)and tJ0>=1 and tJ0%1==0 and type(skn)=="boolean"
H2I.hasFloor=UUJ and wlX==true
local DoL=H2I.hasFloor and skn
local YO0,yep=H2I.read(pjD,"GeneratorsCompleted"),H2I.read(pjD,"RequiredGenerators")
local ulZ=wlX and bkQ and bkQ~=rYc
if ulZ then
cpk()
D6k=nil
gze,TOL,yiW,QLC,u8R=nil,nil,false,nil,nil
H2I.clearPins()
H2I.elapsed=0
end
if wlX then bkQ=rYc end


if not UUJ or not wlX or Abe>1.000001 then
QLC=nil
if D6k then D6k.continuous=false end
if YGE then Q0Z=false end
end
if D6k and not H2I.hasFloor then
D6k.interrupted=true
return UzX(STD,Abe)
end


if UUJ and gze and tJ0~=gze then
if not D6k or D6k.f~=tJ0 then
if D6k then QLC=nil end
D6k={f=tJ0,at=STD,n=YO0,on=skn,prior=QLC,cuts={},ichorCuts={},continuous=wlX==true}
end
if not wlX then
D6k.interrupted=true
return UzX(STD,Abe)
end
if D6k.interrupted then
D6k.at=STD
D6k.interrupted=nil
end
if tJ0==1 and not skn then D6k.restart=true end


local dBG=0.4
if tJ0<gze then dBG=0.6
elseif D6k.prior or not D6k.on or not skn then dBG=0.12 end
if STD-D6k.at+1e-7<dBG then
return UzX(STD,Abe)
end
if tJ0<gze or not D6k.continuous then QLC=nil
elseif not D6k.on then QLC=D6k.at
else QLC=D6k.prior end
elseif D6k then
QLC=nil
end
local lFh=UUJ and tJ0~=gze
local snT=D6k
D6k=nil
local vTY=OaC==rYc
local ZyF=YGE and DoL and not lFh and vTY and Abe<=1.000001
if lFh then





if gze then voj[gze]={machines=TOL,ichor=u8R}end
if tJ0==1 and snT and snT.restart then cpk()end
local LLQ=voj[tJ0]
if LLQ then QLC=nil end
if gze and tJ0==gze+1 and tJ0>M31 and yiW and wlX and vTY then
for mFz in pairs(MvM)do
if not snT or not snT[mFz]then Ghm[mFz].floors+=1;RZI=true end
end
if Q0Z and H2I.elapsed>0 then
for dpl,Ir6 in pairs(MvM)do
local bd9=Ghm[dpl]
if Ir6 and(bd9.fast==0 or H2I.elapsed<bd9.fast)then bd9.fast=H2I.elapsed end
end
end
H2I.checkpoint=true
end
M31=math.max(M31,tJ0)
yiW=false
STH,u8R=gze~=nil,nil
Yz9=snT and snT.ichorCuts or{}
Ttk=snT and snT.cuts or{}
gze,TOL=tJ0,nil
if snT and snT.on and cwL(snT.n)and cwL(yep)and snT.n<=yep then
TOL=snT.n
if TOL==0 then STH=false end
end
if LLQ then
if LLQ.machines then
TOL=math.max(TOL or 0,LLQ.machines)
STH=false
end
u8R=LLQ.ichor
end
H2I.elapsed=0
H2I.clearPins()
end
if lFh or ulZ then lEo=0 end
if lFh or not vTY then JCU()end
if yiW and(not vTY or(Pey and Pey.Health<=0))then
Q0Z=false
if Pey and Pey.Health<=0 then yiW=false end
end
if DoL then
if not yiW then
Q0Z=QLC~=nil and STD-QLC<=1.000001 and YO0==0
if lFh and snT and snT.on then
Q0Z=QLC~=nil and snT.at-QLC<=1.000001 and snT.n==0 and STD-snT.at<=1.000001
if Q0Z then
H2I.elapsed=math.max(0,STD-snT.at)
for Jnr in pairs(MvM)do
Ghm[Jnr].time+=math.max(0,STD-(snT[Jnr]or snT.at))
end
RZI=true
end
end
yiW=true
for pyS in pairs(MvM)do
MvM[pyS]=not(lFh and snT and snT.on and snT[pyS])
end
elseif not ZyF then Q0Z=false end
if ZyF then
H2I.elapsed+=Abe
dKh("time",Abe)
end
if tJ0>Ghm.Session.high or tJ0>Ghm.Lifetime.high then
xu4(function(bId)bId.high=math.max(bId.high,tJ0)end)
end
H2I.hasMachines=cwL(YO0)and cwL(yep)and yep>0 and YO0<=yep
if H2I.hasMachines then
JG0(Ttk,YO0)


if STH and(YO0==0 or(TOL and YO0<TOL))then
TOL,STH=YO0,false
table.clear(Ttk)
elseif TOL and YO0>TOL then
STH=false
nx5("machines",TOL,YO0,Ttk)
end
TOL=math.max(TOL or 0,YO0)
end
u3x=nil
else
H2I.hasMachines=false
if YGE then H2I.checkpoint=true end
if not UUJ or not wlX then
u3x=u3x or STD
if STD-u3x>1 then Q0Z=false end
end
end
if UUJ and tJ0==1 and not skn and M31>1 then
cpk()
M31=1
TOL,u8R,yiW,STH=nil,nil,false,false
table.clear(Ttk)
table.clear(Yz9)
H2I.elapsed=0
H2I.clearPins()
end
QLC=UUJ and wlX and not skn and STD or nil
H2I.floorActive,H2I.partial=DoL,not Q0Z
yw6(rYc,DoL,STD,ZyF)
OaC,YGE=rYc,DoL
IhE(STD,Abe,DoL)
end
end



function NCJ.manualEffects(TQ5)
local XY9,We5,QHp,NWa,hd0,Azz
local Hmw
local RT5=false
local XBg,dWc="VeeManualRestore","VeeManualView"
local function dFN()
if XY9 then
if QHp and XY9.CFrame==QHp then XY9.CFrame=We5 end
if hd0 and XY9.FieldOfView==hd0 then XY9.FieldOfView=NWa end
end
QHp,hd0=nil,nil
end
local function Gs7()
if RT5 then
RT5=false
fV3:UnbindFromRenderStep(XBg)
fV3:UnbindFromRenderStep(dWc)
end
dFN()
XY9,Azz,Hmw=nil,nil,nil
end
local u3C=RaycastParams.new()
u3C.FilterType=Enum.RaycastFilterType.Exclude
u3C.RespectCanCollide=true
local C45=OverlapParams.new()
C45.FilterType=Enum.RaycastFilterType.Exclude
C45.RespectCanCollide=true
C45.MaxParts=1
local zRa=Vector3.new(.64,.64,.64)
local function RfA(dtO,wIj)
if wIj.Magnitude<1e-5 then return dtO end


if#workspace:GetPartBoundsInBox(dtO,zRa,C45)>0 then return dtO end
local UDf=workspace:Spherecast(dtO.Position,0.32,wIj,u3C)
if UDf then wIj=wIj.Unit*math.clamp(UDf.Distance-0.05,0,wIj.Magnitude)end
return dtO+wIj
end
local AOR
local function nev(AZz)
if not aNY then return end
local P2I=workspace.CurrentCamera
if XY9~=P2I or AOR~=zLt()then
dFN()
XY9,Azz,AOR,Hmw=P2I,nil,zLt(),nil
local LMI=AOR and{AOR}or{}
u3C.FilterDescendantsInstances=LMI
C45.FilterDescendantsInstances=LMI
end
if not XY9 or not AOR or XY9.CameraType==Enum.CameraType.Scriptable or rfQ.TrueAFK then
Azz,Hmw=nil,nil
return
end
local aLi=TQ5.p.view
if TQ5.on("zoom")or TQ5.on("fov")then
NWa=XY9.FieldOfView
local vUP=TQ5.on("fov")and aLi.angle or NWa
XY9.FieldOfView=TQ5.on("zoom")and math.clamp(math.min(vUP*0.85,aLi.zoomAngle),1,120)or vUP
hd0=XY9.FieldOfView
end
if not(TQ5.on("steady")or TQ5.on("shoulder")or TQ5.on("rear"))then Azz,Hmw=nil,nil;return end
We5=XY9.CFrame
local N7Z=We5
if TQ5.on("steady")then

local YOZ=We5.Rotation
local aAo=We5.Position
if Azz and AZz<0.15 and(Hmw-aAo).Magnitude<1.25 and Azz.LookVector:Dot(YOZ.LookVector)>0.9 then
local LNU=math.exp(-AZz*(64-10*aLi.smooth))
YOZ=Azz:Lerp(YOZ,1-LNU)
local Ln0=Hmw-aAo

aAo=RfA(We5,Ln0*math.min(LNU,0.22/math.max(Ln0.Magnitude,0.001))).Position
end
Azz,Hmw=YOZ,aAo
N7Z=CFrame.new(aAo)*YOZ
else Azz,Hmw=nil,nil end
if TQ5.on("rear")then
local jSB=N7Z.LookVector
local L0R=N7Z.UpVector
N7Z=CFrame.lookAt(N7Z.Position,N7Z.Position+Vector3.new(-jSB.X,jSB.Y,-jSB.Z),Vector3.new(-L0R.X,L0R.Y,-L0R.Z))
elseif TQ5.on("shoulder")then
N7Z=RfA(N7Z,N7Z.RightVector*aLi.side)
end
XY9.CFrame=N7Z
QHp=XY9.CFrame
end
local function Dok(wbD)
local Don,t88=pcall(nev,wbD)
if not Don then
Gs7()
if TQ5.cameraFailure then TQ5.cameraFailure()end
DYk("Camera","Camera controls reset after a view error.")
warn("Vee manual view",t88)
end
end
local hkk=game:GetService("Lighting")
local RSd
local zeW,yso={},{}
local function Gvw(rEu,LNE,lD7)
for EbW,Qz0 in pairs(rEu)do
if lD7 and lD7(EbW)then continue end
if EbW[LNE]==Qz0.last then EbW[LNE]=Qz0.old end
rEu[EbW]=nil
end
end
local function QDN(ySJ,d0Z,VQL,F1a)
local wE5=ySJ[d0Z]
if not wE5 or d0Z[VQL]~=wE5.last then
wE5=wE5 or{}
wE5.old=d0Z[VQL]
ySJ[d0Z]=wE5
end
local fqu=d0Z[VQL]
if type(F1a)=="number"then
if math.abs(fqu-F1a)>1e-6 then d0Z[VQL]=F1a end
elseif fqu~=F1a then d0Z[VQL]=F1a end
wE5.last=d0Z[VQL]
end
local YWP
local MbI={}
local function FYr()
for OCh,d66 in ipairs(MbI)do d66:Disconnect()end
table.clear(MbI)
Gvw(yso,"LocalTransparencyModifier")
YWP=nil
end
local function Jyc(oLq)
if not oLq:IsA("BasePart")then return end
local RRq=yso[oLq]
local D0j=oLq.LocalTransparencyModifier
local yx0=RRq and D0j==RRq.last and RRq.old or D0j
QDN(yso,oLq,"LocalTransparencyModifier",math.max(yx0,TQ5.p.view.opacity/100))
end
local function kOE(YVt)
FYr()
YWP=YVt
MbI[1]=YVt.DescendantAdded:Connect(function(pm2)
if YWP==YVt and pm2:IsDescendantOf(YVt)then Jyc(pm2)end
end)
MbI[2]=YVt.DescendantRemoving:Connect(function(tpD)
local O1c=yso[tpD]
if not O1c then return end
if tpD.LocalTransparencyModifier==O1c.last then tpD.LocalTransparencyModifier=O1c.old end
yso[tpD]=nil
end)
MbI[3]=fV3.RenderStepped:Connect(function()
if YWP~=zLt()or not aNY then FYr();return end
for LH1 in pairs(yso)do
if LH1.Parent then Jyc(LH1)else yso[LH1]=nil end
end
end)
for hgs,Zgy in ipairs(YVt:GetDescendants())do Jyc(Zgy)end
end
local RMJ,fW8=nil,{}
local function Zbf(R9q)
local WrC=zeW[R9q]
if not WrC then return end
zeW[R9q]=nil
WrC.link:Disconnect()
if R9q.Enabled==WrC.last then R9q.Enabled=WrC.old end
end
local function FCE(kDx)
if not aNY or zeW[kDx]or not TQ5.on("reduce")then return end
if kDx.Parent~=hkk and kDx.Parent~=RMJ then return end
if kDx:IsA("BloomEffect")or kDx:IsA("DepthOfFieldEffect")or kDx:IsA("SunRaysEffect")
or(kDx:IsA("BlurEffect")and kDx.Name~="VeeMenuBlur")then
QDN(zeW,kDx,"Enabled",false)
zeW[kDx].link=kDx:GetPropertyChangedSignal("Enabled"):Connect(function()
if zeW[kDx]and kDx.Enabled then QDN(zeW,kDx,"Enabled",false)end
end)
end
end
local function NMb()
for a04,nfP in ipairs(fW8)do nfP:Disconnect()end
table.clear(fW8)
for ERn in pairs(zeW)do Zbf(ERn)end
RMJ=nil
end
local function o0M(Bdq)
table.insert(fW8,Bdq.ChildAdded:Connect(FCE))
table.insert(fW8,Bdq.ChildRemoved:Connect(Zbf))
for nYP,sdz in ipairs(Bdq:GetChildren())do FCE(sdz)end
end
local function Ft2()
if TQ5.on("light")then
if not RSd or RSd.Parent~=hkk then
if RSd then RSd:Destroy()end
RSd=Instance.new("ColorCorrectionEffect")
RSd.Name="VeeManualGrade"
RSd.Parent=hkk
end
local oSj=TQ5.p.view
if not RSd.Enabled then RSd.Enabled=true end
if math.abs(RSd.Brightness-oSj.brightness/100)>1e-6 then RSd.Brightness=oSj.brightness/100 end
if math.abs(RSd.Contrast-oSj.contrast/100)>1e-6 then RSd.Contrast=oSj.contrast/100 end
if math.abs(RSd.Saturation-oSj.saturation/100)>1e-6 then RSd.Saturation=oSj.saturation/100 end
elseif RSd then RSd:Destroy();RSd=nil end
end
function TQ5.scanEffects()
Ft2()
local WqI=zLt()
if TQ5.on("fade")and WqI then
if YWP~=WqI then kOE(WqI)end
elseif YWP then FYr()end
local u4Y=workspace.CurrentCamera
if TQ5.on("reduce")then
if u4Y~=RMJ or#fW8==0 then
NMb()
RMJ=u4Y
o0M(hkk)
if u4Y then o0M(u4Y)end
end
elseif#fW8>0 then NMb()end
end
function TQ5.effects()
if TQ5.on("fov")or TQ5.on("rear")or TQ5.on("shoulder")or TQ5.on("zoom")or TQ5.on("steady")then
if not RT5 then
RT5=true
fV3:BindToRenderStep(XBg,Enum.RenderPriority.Camera.Value-1,dFN)
fV3:BindToRenderStep(dWc,Enum.RenderPriority.Camera.Value+5,Dok)
end
else Gs7()end
TQ5.scanEffects()
end
function TQ5.stopEffects()
Gs7()
if RSd then RSd:Destroy();RSd=nil end
FYr()
NMb()
end
end

function NCJ.installManual(Iuq)
local H6g={ui=Iuq}
NCJ.manualPreferences(H6g)
if not aNY then return end
local aIr=H6g.p
local OWm,yaa={},{}
local function zF7(fqh)return(yaa[fqh]or 0)>0 end
function H6g.on(qSu)
if zF7(qSu)then return not aIr.view[qSu]end
return aIr.view[qSu]==true
end
function H6g.changed(B4y,n9o)
if B4y then H6g.dirty()end
H6g.effects()
if n9o then H6g.updateSwitch(n9o)else H6g.arrange()end
if Iuq.isOpen()then H6g.paint()end
end
local function roq()
table.clear(OWm)
table.clear(yaa)
end
function H6g.cameraFailure()
roq()
for Pbj,Flu in pairs(H6g.actions)do
if Flu.group=="Camera"then aIr.view[Pbj]=false end
end
H6g.dirty()
H6g.paint()
H6g.arrange()
end
function H6g.cancel(Ayb)
H6g.capture=nil
H6g.confirm=nil
local ovv=H6g.drag~=nil
H6g.drag=nil
if H6g.wheel then H6g.wheel.Visible=false end
local zLX=next(OWm)~=nil or(Ayb and(aIr.view.zoom or aIr.view.rear))
roq()
if Ayb then aIr.view.zoom,aIr.view.rear=false,false end
if zLX then H6g.changed(false)elseif ovv then H6g.arrange()elseif H6g.paint then H6g.paint()end
end
function H6g.load(Rfv)
local hzI=aIr.presets[tostring(Rfv)]
if not hzI then DYk("Presets","Save a view to this slot first.");return end
H6g.cancel()
aIr.slot=Rfv
aIr.view=H6g.snapshot(hzI)
H6g.changed(true)
DYk("Manual","Loaded preset "..Rfv)
end
function H6g.press(Q3S,icP)
if not aNY or not H6g.actions[Q3S]then return end
if Q3S=="mark"then H6g.drop();return end
if Q3S=="undo"then H6g.removePin();return end
if Q3S=="wheel"then H6g.toggleWheel();return end
if Q3S=="next"then
for xdh=1,4 do
local zkW=(aIr.slot+xdh-1)%4+1
if aIr.presets[tostring(zkW)]then H6g.load(zkW);return end
end
DYk("Presets","Save a preset in Manual first.")
return
end
if icP and aIr.links[Q3S].hold then
if OWm[icP]then return end
OWm[icP]=Q3S
yaa[Q3S]=(yaa[Q3S]or 0)+1
H6g.changed(false,Q3S)
else
aIr.view[Q3S]=not aIr.view[Q3S]
H6g.changed(not H6g.actions[Q3S].temporary,Q3S)
end
end
function H6g.release(RBH)
local c9E=OWm[RBH]
if not c9E then return end
OWm[RBH]=nil
yaa[c9E]-=1
H6g.changed(false,c9E)
end
function H6g.bound(gZz)
for T3t,jSl in pairs(aIr.links)do
if jSl.key and gZz.Name==jSl.key then return T3t end
end
end
local KBi,iSB
function H6g.reconcile()
local Ixn,mdj=Iuq.keys.menukey,Iuq.keys.autokey
if KBi==Ixn and iSB==mdj then return end
KBi,iSB=Ixn,mdj
for uve,lmZ in ipairs({Ixn,mdj})do
local ACM=H6g.bound(lmZ)
if ACM then
H6g.release(lmZ)
aIr.links[ACM].key=nil
H6g.dirty()
H6g.paint()
DYk("Shortcut",H6g.actions[ACM].name.." unbound. "..lmZ.Name.." is reserved by Controls.")
end
end
end
local function xrg(AqT)
return not H6g.shortcutKey(AqT)
end
function H6g.key(iHk,Edb,Bsb)
local eDX=iHk.KeyCode
if H6g.warning then
if eDX==Enum.KeyCode.Escape then H6g.dismiss()end
return true
end
if Bsb or Iuq.blocked()then
if H6g.capture then H6g.capture=nil;H6g.paint()end
return false
end
if H6g.editing or H6g.wheel.Visible then
if eDX==Enum.KeyCode.Escape or eDX==Iuq.keys.menukey or H6g.bound(eDX)=="wheel"then H6g.finishOverlay()end
return true
end
if H6g.capture then
local VLt=H6g.capture
H6g.capture=nil
if eDX==Enum.KeyCode.Escape then H6g.paint();return true end
if Edb or xrg(eDX)or eDX==Iuq.keys.autokey or eDX==Iuq.keys.menukey
or(H6g.bound(eDX)and H6g.bound(eDX)~=VLt)then
DYk("Shortcut","Choose a free key outside chat and game controls.")
else
H6g.assignKey(VLt,eDX.Name)
end
H6g.paint()
return true
end
if Edb or eDX==Iuq.keys.autokey or eDX==Iuq.keys.menukey then return false end
local qvL=H6g.bound(eDX)
if not qvL then return false end
if xrg(eDX)then
DYk("Shortcut",eDX.Name.." is in use. Choose another key in Manual.")
return true
end
H6g.press(qvL,eDX)
return true
end
function H6g.page(ZQl)
H6g.capture,H6g.confirm=nil,nil
if ZQl=="Manual"then H6g.paint()end
end
function H6g.visibility(AKR)
H6g.cancel()
if AKR then H6g.editing=false;H6g.paint()end
H6g.arrange()
end
NCJ.manualStats(H6g)
if not aNY then return end
NCJ.manualEffects(H6g)
NCJ.stopManual=function()
H6g.stopEffects()
if H6g.warning then H6g.dismiss()end
end
NCJ.flushManual=function()
H6g.flushStats()
H6g.flushPrefs()
end
NCJ.manualOverlay(H6g)
NCJ.manualPanel(H6g)
NCJ.manualWarning(H6g)
SuQ(Iuq.input.InputEnded:Connect(function(BbF)
if BbF.UserInputType==Enum.UserInputType.Keyboard then H6g.release(BbF.KeyCode)
else H6g.endPointer(BbF)end
end))
local function EV6()H6g.cancel(true)end
SuQ(Iuq.input.WindowFocusReleased:Connect(EV6))
SuQ(Iuq.input.TextBoxFocused:Connect(function()H6g.cancel()end))
SuQ(ZOv:GetPropertyChangedSignal("Character"):Connect(EV6))
local y2O={}
function H6g.guard(HlB,tim,...)
local mSQ,nbd=pcall(tim,...)
if mSQ then y2O[HlB]=nil
elseif not y2O[HlB]then
y2O[HlB]=true
warn("Vee manual "..HlB,nbd)
DYk("Manual",HlB.." unavailable. Retrying.")
end
end
function H6g.start()
H6g.changed(false)
H6g.notice()
local ewn=os.clock()
local clt=false

local function Osk()
if clt then return end
clt=true
task.spawn(function()
H6g.guard("Storage",H6g.flushStats)
if aNY then H6g.guard("Manual preferences",H6g.retryPrefs)end
clt=false
end)
end
NCJ.spawn(function()
while aNY do
local qdL=os.clock()
H6g.guard("Statistics",H6g.sample,qdL)
H6g.guard("Effects",H6g.scanEffects)
H6g.guard("HUD",H6g.tickHUD)
if Iuq.isOpen()and Iuq.here()=="Manual"and H6g.category=="Statistics"then H6g.guard("Records",H6g.paint)end
if H6g.checkpoint or qdL-ewn>=5 then
H6g.checkpoint=nil
ewn=qdL
Osk()
end
task.wait(0.2)
end
end)
end
return H6g
end



function NCJ.manualCooldown(bU6,qAz)
local Mg5=qAz and qAz:FindFirstChild("Abilities")
local sse=Mg5 and Mg5:FindFirstChild("Ability1")
local YwQ=bU6.read(sse,"CurrentCooldown")
if type(YwQ)~="number"or not(YwQ>=0 and YwQ<86400)then YwQ=nil end
return YwQ
end
function NCJ.manualOverlay(q5M)
local pCr,r33=q5M.ui,q5M.p
local VOi,qUU,R0L=pCr.rect,pCr.desk,pCr.input
local kbt=Enum.TextXAlignment.Center
local kkb=VOi(pCr.gui,0,0,0,0)
kkb.Name="ManualDisplay"
kkb.Size=UDim2.fromScale(1,1)
kkb.ZIndex=3
kkb.Visible=false
local function rlJ(bhW,COs,Lo4,HT3,Du2,jtt)
local IjV=pCr.label(bhW,COs,3,0,Lo4-6,HT3,Du2,jtt,nil,kbt)
qUU.fitLabel(IjV,11)
return IjV
end
local function WZH(G9i,ZMA,KU7,FZF,OlW,Fej,CXr)
local o2q=VOi(G9i,KU7,FZF,OlW,Fej,pCr.row,10,1,"TextButton")
local ooL=rlJ(o2q,ZMA,OlW,Fej,16,pCr.cream)
o2q.Activated:Connect(CXr)
return o2q,ooL
end
local function wD6(OOQ)
OOQ.AnchorPoint=Vector2.new(0.5,0.5)
OOQ.Position=UDim2.fromScale(0.5,0.5)
end
local kI7=VOi(kkb,0,6,304,48,pCr.shell,10,1)
local kaI=pCr.new("UIScale",kI7,{Scale=1})
kI7.AnchorPoint=Vector2.new(0.5,0)
kI7.Position=UDim2.new(0.5,0,0,5)
kI7.ZIndex=6
local OIW={}
local XRA
local IRK={energy={0.03,0.29},ability={0.03,0.47},timer={0.97,0.1},chase={0.97,0.28},pins={0.97,0.46}}
local function HzK(l0z)
local oyO=kkb.AbsoluteSize
local QuZ=math.min(l0z.data.scale,math.max(0.1,(oyO.X-8)/l0z.width),math.max(0.1,(oyO.Y-62)/l0z.height))
local iQS,rgT=l0z.width*QuZ,l0z.height*QuZ
local ots=58
return QuZ,math.max(0,oyO.X-iQS-8),math.max(0,oyO.Y-rgT-4-ots),ots
end
local mDx,LuC={},false


local function QIN()
local dZl=kkb.AbsoluteSize
local EjZ=math.max(1,dZl.X-8)
local cxb=math.max(1,dZl.Y-62)
local ocP,QyO={},{}
for cTG,G2P in ipairs(mDx)do
local ycO=G2P[5]
table.insert(ycO.touch and ocP or QyO,ycO)
end
local EKz,uqc,Y9A=0,1,1
for PJe=1,math.max(1,#ocP)do
for XGk=1,math.max(1,#QyO)do
local QjR=math.ceil(#ocP/PJe)*52+math.ceil(#QyO/XGk)*46
local gZG=math.min(1,EjZ/math.max(#ocP>0 and PJe*66 or 0,#QyO>0 and XGk*158 or 0),cxb/QjR)
if gZG>EKz then EKz,uqc,Y9A=gZG,PJe,XGk end
end
end
local function Ffr(Fnf,rHn,Js6,cUK,vwF)
for Ol4,bRu in ipairs(Fnf)do
local md9=(Ol4-1)%rHn
local dCF=math.min(#Fnf-Ol4+1+md9,rHn)
local F2H=(dZl.X-dCF*Js6*EKz)/2+(md9*Js6+2)*EKz
local fKW=vwF+(math.floor((Ol4-1)/rHn)*cUK+2)*EKz
bRu.obj.Position=UDim2.fromOffset(F2H,fKW)
bRu.scale.Scale=EKz
end
end
Ffr(QyO,Y9A,158,46,58)
Ffr(ocP,uqc,66,52,58+cxb-math.ceil(#ocP/uqc)*52*EKz)
end
local function Ev1(R5k,h1x,X5A,FNm)
for blw,C3G in ipairs(mDx)do
if R5k<C3G[3]+3 and h1x<C3G[4]+3 and R5k+X5A+3>C3G[1]and h1x+FNm+3>C3G[2]then return false end
end
return true
end
local function Uvz(o2z)
local pGr=q5M.editing and XRA==o2z or(not q5M.editing and o2z.touch and q5M.on(o2z.id))
pCr.theme.set(o2z.obj,"BackgroundColor3",pGr and pCr.mint or pCr.shell)
pCr.theme.set(o2z.text,"TextColor3",pGr and pCr.ink or pCr.cream)
end
local function uLc(F5A,rhe)
local QY8,nS2,YVb,hUD=HzK(F5A)
F5A.scale.Scale=QY8
local w8Z,iY3=4+nS2*F5A.data.x,hUD+YVb*F5A.data.y
if rhe then
local Goz,sZh=QY8*F5A.width,QY8*F5A.height
if not LuC and not Ev1(w8Z,iY3,Goz,sZh)then
local Zh6=math.huge
local XPf,pyo=w8Z,iY3


local yC7,QET={w8Z,4,4+nS2},{iY3,hUD,hUD+YVb}
for bPq,Ls6 in ipairs(mDx)do
table.insert(yC7,Ls6[1]-Goz-4)
table.insert(yC7,Ls6[3]+4)
table.insert(QET,Ls6[2]-sZh-4)
table.insert(QET,Ls6[4]+4)
end
for P3l,sbp in ipairs(yC7)do
if sbp<4 or sbp>4+nS2 or(sbp-XPf)^2>=Zh6 then continue end
for xbg,rw4 in ipairs(QET)do
if rw4<hUD or rw4>hUD+YVb then continue end
local K7Y=(sbp-XPf)^2+(rw4-pyo)^2
if K7Y<Zh6 and Ev1(sbp,rw4,Goz,sZh)then w8Z,iY3,Zh6=sbp,rw4,K7Y end
end
end
if Zh6==math.huge then LuC=true end
end
table.insert(mDx,{w8Z,iY3,w8Z+Goz,iY3+sZh,F5A})
end
F5A.obj.Position=UDim2.fromOffset(w8Z,iY3)
Uvz(F5A)
end
local function MSr(eEZ)
if not XRA then DYk("Layout","Tap a widget or button first.");return end
local FXL=XRA.data
local Gxa=math.clamp(FXL.scale+eEZ,XRA.touch and 1 or 0.8,1.6)
if math.abs(FXL.scale-Gxa)<1e-6 then
if LuC and eEZ<0 then DYk("Minimum size","Select an on-screen button and tap Hide to free space.")end
return
end
FXL.scale=Gxa
q5M.arrange()
q5M.dirty()
end
WZH(kI7,"−",2,2,44,44,function()MSr(-0.1)end)
WZH(kI7,"+",50,2,44,44,function()MSr(0.1)end)
WZH(kI7,"Reset",98,2,72,44,function()
for JDM,yC5 in pairs(OIW)do
yC5.data.x,yC5.data.y,yC5.data.scale=yC5.x,yC5.y,1
end
q5M.arrange()
q5M.dirty()
end)
WZH(kI7,"Hide",174,2,58,44,function()
if not XRA or not XRA.touch then
DYk("Layout","Select a shortcut button to hide. Restore it in Shortcuts.")
return
end
if r33.wheelOnly and XRA.id=="wheel"then
DYk("Wheel only","Turn off Wheel only in Shortcuts before hiding this button.")
return
end
local q3q=r33.links[XRA.id]
q3q.touch=false
XRA,q5M.drag=nil,nil
q5M.dirty()
q5M.arrange()
end)
WZH(kI7,"Done",236,2,66,44,function()q5M.finishOverlay()end)
local function vSe(IT7)return IT7.UserInputType==Enum.UserInputType.Touch end
local function Gow(W1U)return W1U.UserInputType==Enum.UserInputType.MouseButton1 end
local function dS4(BEv,Y0l)
return BEv==Y0l or(Gow(Y0l)and(BEv.UserInputType==Enum.UserInputType.MouseMovement or Gow(BEv)))
end
local function g8Q(zxb,XWK,K8O,oYd)
local Tft=(XWK and"touch."or"hud.")..zxb
if OIW[Tft]then return OIW[Tft]end
local iR7,UKf=XWK and 62 or 154,XWK and 48 or 42
local iLY=VOi(kkb,0,0,iR7,UKf,pCr.shell,10,1,"TextButton")
iLY.Name=Tft
local AQ3=rlJ(iLY,q5M.actions[zxb].short,iR7,zxb=="energy"and 31 or UKf,15,pCr.cream)
local Fts=r33.layout[Tft]or{x=K8O,y=oYd,scale=1}
if XWK then Fts.scale=math.max(1,Fts.scale)end
r33.layout[Tft]=Fts
local tAz={obj=iLY,text=AQ3,id=zxb,key=Tft,data=Fts,touch=XWK,width=iR7,height=UKf,x=K8O,y=oYd,scale=pCr.new("UIScale",iLY,{Scale=1})}
OIW[Tft]=tAz
if zxb=="energy"and not XWK then
local MiS=VOi(iLY,9,31,iR7-18,5,pCr.ink,3)
tAz.bar=VOi(MiS,0,0,0,5,pCr.mint,3)
end
iLY.InputBegan:Connect(function(dLh)
if not(vSe(dLh)or Gow(dLh))or q5M.drag or q5M.wheel.Visible or pCr.blocked()then return end
if q5M.editing then
local lb0=XRA
XRA=tAz
if lb0 then Uvz(lb0)end
Uvz(tAz)
if LuC then return end
local YGW,o2S,aZb,ff1=HzK(tAz)
local tKW=iLY.Position
local p7K=math.clamp((tKW.X.Offset-4)/math.max(1,o2S),0,1)
local Uhn=math.clamp((tKW.Y.Offset-ff1)/math.max(1,aZb),0,1)
q5M.drag={input=dLh,origin=dLh.Position,tile=tAz,x=p7K,y=Uhn}
elseif XWK and not pCr.isOpen()then
q5M.press(zxb,Gow(dLh)and"mouse"or dLh)
end
end)
return tAz
end
SuQ(R0L.InputChanged:Connect(function(i0m)
local Yrj=q5M.drag
if not Yrj or not dS4(i0m,Yrj.input)then return end


local FLh,t9o=i0m.Position.X-Yrj.origin.X,i0m.Position.Y-Yrj.origin.Y
if not Yrj.moved and FLh*FLh+t9o*t9o<9 then return end
Yrj.moved=true
local b22,eZY,bMb=HzK(Yrj.tile)
local Ur9=Yrj.tile.data
Ur9.x=math.clamp(Yrj.x+FLh/math.max(1,eZY),0,1)
Ur9.y=math.clamp(Yrj.y+t9o/math.max(1,bMb),0,1)
uLc(Yrj.tile)
q5M.dirty()
end))
function q5M.endPointer(JE9)
if q5M.drag and dS4(JE9,q5M.drag.input)then q5M.drag=nil;q5M.arrange()end
q5M.release(Gow(JE9)and"mouse"or JE9)
end
local T5Q=VOi(kkb,0,0,0,0)
q5M.wheel=T5Q
T5Q.Name="QuickWheel"
T5Q.Size=UDim2.fromScale(1,1)
T5Q.ZIndex=8
T5Q.Active=true
T5Q.Visible=false


local bOO=VOi(T5Q,0,0,0,0,pCr.ink)
bOO.Name="WheelBackdrop"
bOO.BackgroundTransparency=0.27

local function XG9(sED,baH,CkC,hn6,Ein,JQ8,s5N,jnb,CEa)
local kn1=VOi(sED,baH,CkC,hn6,Ein,JQ8,0,jnb,CEa)
local eDf=Instance.new("UICorner")
eDf.CornerRadius=UDim.new(0,s5N)
eDf.Parent=kn1
return kn1
end
local Zk6=XG9(T5Q,0,0,364,364,pCr.ink,182,2)
wD6(Zk6)
Zk6.ZIndex=2
local eSD=pCr.new("UIScale",Zk6,{Scale=1})
local function KhD()
local Hcp,Gyf=pCr.selection:GetGuiInset()
bOO.Position=UDim2.fromOffset(-Hcp.X,-Hcp.Y)
bOO.Size=UDim2.new(1,Hcp.X+Gyf.X,1,Hcp.Y+Gyf.Y)
local RlY=kkb.AbsoluteSize
eSD.Scale=math.max(0.1,math.min(1,(RlY.X-12)/364,(RlY.Y-12)/364))
end
SuQ(pCr.selection:GetPropertyChangedSignal("TopbarInset"):Connect(KhD))
SuQ(kkb:GetPropertyChangedSignal("AbsoluteSize"):Connect(KhD))
XG9(Zk6,4,4,356,356,pCr.mint,178)
XG9(Zk6,7,7,350,350,pCr.shell,175)
XG9(Zk6,14,14,336,336,pCr.card,168)
XG9(Zk6,18,18,328,328,pCr.shell,164)
local jDo={pCr.mint,pCr.blue,pCr.lilac,pCr.pink,pCr.gold,pCr.peach}
local Fbw={fov="eye",rear="eye",shoulder="offset-arrows",steady="sliders-horizontal",zoom="search",
aim="radar",reduce="moon",light="palette",fade="ghost",ability="zap",energy="battery-charging",
timer="radio",chase="heart",pins="radar",mark="gem",undo="minus",next="layers"}
local Wfk={}
for Bfg=1,6 do
local Brc=tostring(Bfg)
local Tdj=math.pi*(Bfg-1)/3
local Mkx,s7u=math.round(182+math.sin(Tdj)*112),math.round(182-math.cos(Tdj)*112)
local gDJ=jDo[Bfg]
local T0m=Tdj+math.pi/6
for Fw0=-1,1 do
local vWJ=T0m+Fw0*0.062
local Ckn=Fw0==0 and 6 or 3
XG9(Zk6,182+math.sin(vWJ)*147-Ckn/2,182-math.cos(vWJ)*147-Ckn/2,Ckn,Ckn,Fw0==0 and gDJ or pCr.quiet,Ckn/2)
end
XG9(Zk6,Mkx-54,s7u-42,108,92,pCr.ink,35)
local Qkn=XG9(Zk6,Mkx-52,s7u-44,104,86,gDJ,33,2,"TextButton")
Qkn.Name="WheelSlot"..Brc
local Qd6=XG9(Qkn,3,3,98,80,pCr.row,30)
local cJZ,nFc=pCr.icon(Qd6,"tv",35,9,28,gDJ)
local fRp=pCr.label(Qd6,"",2,40,94,26,18,pCr.cream,pCr.display,kbt)
qUU.fitLabel(fRp,12)
local lQt=XG9(Qd6,40,69,18,4,gDJ,2)
pCr.click(Qkn,function()
if not T5Q.Visible then return end
T5Q.Visible=false
q5M.press(r33.wheel[Brc])
end,true)
Wfk[Brc]={face=Qd6,label=fRp,draw=nFc,led=lQt,tone=gDJ}
end
local QzA=XG9(Zk6,134,134,96,96,pCr.ink,48,2,"TextButton")
XG9(QzA,4,4,88,88,pCr.mint,44)
XG9(QzA,7,7,82,82,pCr.ink,41)
pCr.icon(QzA,"tv",29,14,38,pCr.mint)
pCr.label(QzA,"Close",4,52,88,24,16,pCr.cream,pCr.display,kbt)
pCr.click(QzA,function()T5Q.Visible=false end,true)
function q5M.toggleWheel()
if T5Q.Visible then T5Q.Visible=false;return end
if pCr.isOpen()then pCr.menu(false)end
if pCr.isOpen()then return end
q5M.cancel()
KhD()
for WYg,xPr in pairs(Wfk)do
local JpG=r33.wheel[WYg]
local YoC=q5M.on(JpG)
xPr.label.Text=q5M.actions[JpG].short
xPr.draw(Fbw[JpG]or"tv")
xPr.led.Visible=YoC
pCr.theme.set(xPr.face,"BackgroundColor3",YoC and pCr.ink or pCr.row)
pCr.theme.set(xPr.label,"TextColor3",YoC and xPr.tone or pCr.cream)
end
T5Q.Visible=true
end
function q5M.edit()
pCr.menu(false)
if pCr.isOpen()then return end
q5M.editing=true
XRA=nil
q5M.arrange()

end
function q5M.finishOverlay()
q5M.drag=nil
T5Q.Visible=false
if q5M.editing then
q5M.editing=false
pCr.menu(true)
end
end
local HvV=VOi(kkb,0,0,0,0)
wD6(HvV)
HvV.Name="Crosshair"

HvV.ZIndex=5
HvV.Interactable=false
HvV.Active=false
local hQz={VOi(HvV,0,0,0,0,pCr.mint,0),VOi(HvV,0,0,0,0,pCr.mint,0),VOi(HvV,0,0,0,0,pCr.mint,40)}
local Ijo=VOi(HvV,0,0,0,0,nil,40)
wD6(Ijo)
local ULn=pCr.new("UIStroke",Ijo,{Thickness=2,Color=pCr.mint})
for yic,k2o in ipairs(hQz)do wD6(k2o)end
local PwY={"92E6B8","FFFFFF","FFD477","FF7089","9DDFF4"}

local function L3K()
local s0t=r33.view
HvV.Visible=q5M.on("aim")
local i9I,Dwr=pCr.selection:GetGuiInset()
HvV.Position=UDim2.new(0.5,(Dwr.X-i9I.X)/2,0.5,(Dwr.Y-i9I.Y)/2)
local hHK=Color3.fromHex(PwY[s0t.tint])
for KCB,JoQ in ipairs(hQz)do
JoQ.Visible=(KCB==3 and s0t.shape==2)or(KCB~=3 and s0t.shape==1)
pCr.theme.bindings[JoQ]=nil
JoQ.BackgroundColor3=hHK
JoQ.Size=UDim2.fromOffset(KCB==2 and 2 or s0t.size,KCB==1 and 2 or s0t.size)
end
Ijo.Visible=s0t.shape==3
Ijo.Size=UDim2.fromOffset(s0t.size,s0t.size)
pCr.theme.bindings[ULn]=nil
ULn.Color=hHK
end
SuQ(pCr.selection:GetPropertyChangedSignal("TopbarInset"):Connect(L3K))
SuQ(T5Q:GetPropertyChangedSignal("Visible"):Connect(function()
if aNY and qUU.wheelAlerts then qUU.wheelAlerts(T5Q.Visible)end
end))
local ZN1={}
function q5M.clearPins()
for wbv,zZr in ipairs(ZN1)do zZr.obj:Destroy()end
table.clear(ZN1)
end
function q5M.removePin()
local KPF=table.remove(ZN1)
if KPF then KPF.obj:Destroy()else DYk("Waypoints","No markers on this floor.")end
end
function q5M.drop()
local oge=Rlc()
if not oge or not q5M.floorActive then DYk("Waypoints","Wait for an active floor.");return end
if#ZN1>=6 then DYk("Waypoints","Remove a marker first. Six per floor.");return end
local qP0=VOi(kkb,0,0,98,26,pCr.ink,8)
qP0.AnchorPoint=Vector2.new(0.5,1)
table.insert(ZN1,{obj=qP0,label=rlJ(qP0,"",98,26,14,pCr.mint),at=oge.Position})
r33.view.pins=true
q5M.changed(true)
DYk("Waypoints","Marked position "..#ZN1)
end
local function qNi(XVn,ap7,ZQs,WUZ,Rf2,H2A,iDx)
local lSg,Zk5=ZQs.X/2+HvV.Position.X.Offset,ZQs.Y/2+HvV.Position.Y.Offset
local BYj=r33.view.size/2+3
local IC4=math.clamp(ap7.X,49,math.max(49,ZQs.X-49))
local Z9A=math.clamp(ap7.Y,26,math.max(26,ZQs.Y))
for jaJ,pFy in ipairs({0,-102,102})do
local R9j=IC4+pFy
if R9j<49 or R9j>ZQs.X-49 then continue end
for LGj=0,18 do
local Qc8=Z9A+(LGj%2==0 and-1 or 1)*math.ceil(LGj/2)*28
if Qc8<26 or Qc8>ZQs.Y or not Ev1(R9j-49,Qc8-26,98,26)then continue end
if WUZ and R9j+49>WUZ-4 and R9j-49<WUZ+H2A+4
and Qc8>Rf2-4 and Qc8-26<Rf2+iDx+4 then continue end
if HvV.Visible and math.abs(R9j-lSg)<49+BYj and math.abs(Qc8-13-Zk5)<13+BYj then continue end
local UCs=true
for H88=1,XVn-1 do
local IVC=ZN1[H88].obj
local pKG=IVC.Position
if IVC.Visible and math.abs(pKG.X.Offset-R9j)<100 and math.abs(pKG.Y.Offset-Qc8)<28 then UCs=false;break end
end
if UCs then return UDim2.fromOffset(R9j,Qc8)end
end
end

return nil
end
local MFH=0
local function Tpe()
if not aNY or not kkb.Visible or#ZN1==0 then return end
local eLj=os.clock()
if eLj<MFH then return end
MFH=eLj+1/30
local qah,NDC=workspace.CurrentCamera,Rlc()


local NAP,Z8l,Dta,voR
if pCr.reopen.Visible then
local G7I=pCr.reopen.AbsolutePosition-kkb.AbsolutePosition
local Kat=pCr.reopen.AbsoluteSize
NAP,Z8l,Dta,voR=G7I.X,G7I.Y,Kat.X,Kat.Y
end
for WsW,Hhp in ipairs(ZN1)do
local VTh=false
if not q5M.editing and qah and NDC and q5M.floorActive and q5M.on("pins")then
local Dcz,sSn=qah:WorldToScreenPoint(Hhp.at)
if sSn then
local Gah=kkb.AbsoluteSize
local DIl=qNi(WsW,Dcz,Gah,NAP,Z8l,Dta,voR)
if not DIl then Hhp.obj.Visible=false;continue end
Hhp.obj.Position=DIl
local jaz="P"..WsW.." · "..math.round((NDC.Position-Hhp.at).Magnitude).." st"
if Hhp.label.Text~=jaz then Hhp.label.Text=jaz end
VTh=true
end
end
Hhp.obj.Visible=VTh
end
end
SuQ(fV3.RenderStepped:Connect(Tpe))
function q5M.tickHUD()
if not kkb.Visible then return end
local Pxd=zLt()
local leJ=Pxd and Pxd:FindFirstChild("Stats")
local uf0,yKJ=q5M.read(leJ,"CurrentStamina"),q5M.read(leJ,"Stamina")
local JHF=NCJ.manualCooldown(q5M,Pxd)
local gea="Waypoints"
if not q5M.editing then
local K3t=q5M.floorActive and Rlc()
gea=K3t and"No markers"or"Pins   N/A"
if K3t and q5M.on("pins")then
local raL,K6I=math.huge,nil
for P4s,Uan in ipairs(ZN1)do
local Cwq=(K3t.Position-Uan.at).Magnitude
if Cwq<raL then raL,K6I=Cwq,P4s end
end
if K6I then gea="Nearest P"..K6I.." · "..math.round(raL).." st"end
end
end
local olV={
pins=gea,
timer=(q5M.partial and q5M.floorActive and"Partial   "or"Floor   ")..(q5M.floorActive and q5M.duration(q5M.elapsed)or"N/A"),
chase="Chase   "..(q5M.chaseKnown and(q5M.chasing and q5M.duration(q5M.chase)or"Idle")or"N/A"),
ability="Cooldown   "..(JHF and string.format("%.4g",JHF)or"N/A"),
energy="Stamina   N/A"
}
local N8v=0
if type(uf0)=="number"and type(yKJ)=="number"and uf0>=0 and uf0<1e9 and yKJ>0 and yKJ<1e9 then
olV.energy=string.format("Stamina  %g / %g",math.round(uf0*10)/10,math.round(yKJ*10)/10)
N8v=math.clamp(uf0/yKJ,0,1)
end
for B0I,TB9 in pairs(olV)do
local Qee=OIW["hud."..B0I]
if Qee and Qee.obj.Visible then
if Qee.text.Text~=TB9 then Qee.text.Text=TB9 end
if Qee.bar and Qee.ratio~=N8v then Qee.ratio=N8v;Qee.bar.Size=UDim2.fromScale(N8v,1)end
end
end
end
function q5M.updateSwitch(NL2)

if IRK[NL2]then q5M.arrange();return end
if NL2=="aim"then L3K()end
local N9D=OIW["touch."..NL2]
if N9D then Uvz(N9D)end
end

local JSw={}
local RFf=false



function q5M.alertCorner(vkj,LOz,oX8,Tcc,Tva)
local k4D=math.huge
local mt6,cLD,OJC,IFs
for ulR,q4n in ipairs({LOz,not LOz})do
for dVl,MNz in ipairs({oX8,not oX8})do
local APl=q4n and 12 or vkj.X-Tcc-12
local XH0=q5M.editing or APl<66
local slf=XH0 and 66 or 12
local k9c=math.max(1,vkj.Y-slf-12)
local a0P=math.min(Tva,k9c)
local BwA=MNz and slf or vkj.Y-12-a0P
local Egu=0
for UCO,nQK in ipairs(mDx)do
local L6P=math.max(0,math.min(APl+Tcc,nQK[3])-math.max(APl,nQK[1]))
Egu+=L6P*math.max(0,math.min(BwA+a0P,nQK[4])-math.max(BwA,nQK[2]))
end
if Egu<k4D then
k4D,mt6,cLD=Egu,q4n,MNz
OJC=MNz and slf or 12
IFs=OJC+k9c
end
end
end
return mt6,cLD,OJC,IFs
end
function q5M.arrange()
kkb.Visible=not pCr.isOpen()
kI7.Visible=q5M.editing==true
local z8a=kkb.AbsoluteSize.X
local dJV=pCr.reopen.Position.X.Offset+pCr.reopen.Size.X.Offset+5
local MqC=math.clamp((z8a-dJV-4)/304,0.1,1)
kaI.Scale=MqC
kI7.Position=UDim2.fromOffset(math.max(z8a/2,dJV+152*MqC),5)
KhD()
L3K()
for c6c,JHR in pairs(OIW)do JHR.shown=false end
local JRA={}
local swF=kkb.AbsoluteSize
local uQv={swF.X,swF.Y}
table.clear(mDx)
LuC=false
local function ioV(d9M)
d9M.shown=true
d9M.obj.Interactable=q5M.editing==true or d9M.touch
d9M.obj.Active=d9M.obj.Interactable
d9M.obj.Selectable=false
table.insert(JRA,d9M)
table.insert(uQv,d9M.key)
table.insert(uQv,d9M.data.x)
table.insert(uQv,d9M.data.y)
table.insert(uQv,d9M.data.scale)
end
local pVE=0
for haj,Jk7 in ipairs(q5M.order)do
if(r33.wheelOnly and Jk7=="wheel")or(not r33.wheelOnly and r33.links[Jk7].touch)then
ioV(g8Q(Jk7,true,math.max(0,0.96-0.23*math.floor(pVE/4)),0.16+(pVE%4)*0.21))
pVE+=1
end
end
for fKx,aXr in ipairs({"energy","ability","timer","chase","pins"})do
local zvY=IRK[aXr]
if q5M.editing or q5M.on(aXr)then ioV(g8Q(aXr,false,zvY[1],zvY[2]))end
end
for RYR,HTV in pairs(OIW)do
if HTV.obj.Visible~=HTV.shown then HTV.obj.Visible=HTV.shown end
end
local tIM=table.concat(uQv,"/")
local m4g
for AFt,SCy in ipairs(JSw)do
if SCy.key==tIM then m4g=SCy;break end
end
if m4g then
LuC=m4g.packed
for OpO,t4D in ipairs(JRA)do
local r0S=m4g[OpO][1]
local JMF=t4D.obj.Position
if JMF.X.Offset~=r0S.X.Offset or JMF.Y.Offset~=r0S.Y.Offset then t4D.obj.Position=r0S end
if t4D.scale.Scale~=m4g[OpO][2]then t4D.scale.Scale=m4g[OpO][2]end
Uvz(t4D)
end
else
for XhR,YNV in ipairs(JRA)do uLc(YNV,true)end
if LuC then QIN()end
m4g={key=tIM,packed=LuC}
for hqO,ZiD in ipairs(JRA)do m4g[hqO]={ZiD.obj.Position,ZiD.scale.Scale}end
if#JSw>=8 then table.remove(JSw,1)end
table.insert(JSw,m4g)
end
if q5M.editing and LuC and not RFf then
DYk("Layout packed","Drag paused. Shrink or hide tiles, or choose Wheel only in Shortcuts.")
elseif q5M.editing and not LuC and RFf then
DYk("Layout","All tiles fit. Drag to move them.")
end
RFf=q5M.editing and LuC

table.clear(mDx)
for h10,AUU in ipairs(JRA)do
local UPM,fIX,AW3=AUU.obj.Position.X.Offset,AUU.obj.Position.Y.Offset,AUU.scale.Scale
table.insert(mDx,{UPM,fIX,UPM+AUU.width*AW3,fIX+AUU.height*AW3,AUU})
end
if qUU.layoutAlerts then qUU.layoutAlerts()end
q5M.guard("HUD",q5M.tickHUD)
end
SuQ(kkb:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()q5M.drag=nil;q5M.arrange()end))
end

function NCJ.manualPanel(LhL)
local avx,eBd=LhL.ui,LhL.p
local w1d,DI4=avx.lists[1],avx.lists[2]
local FHP=avx.desk

local fkA,fgw={},{}
local QI5="Session"
local pcW,pL4=1,1
local function YjR(SFh,l4B,aeO,RWh,SwB,lyz,OO1)
local p1s=avx.label(SFh,l4B,aeO,0,RWh,46,SwB,lyz,nil,OO1)
FHP.fitLabel(p1s,11)
return p1s
end
local function owO(ic4)
table.insert(fkA,ic4)
end
function LhL.paint()
for TPa,L6g in ipairs(fkA)do L6g()end
end
local function TRm(wBV,km8,bFX)
local UM3=avx.slot(DI4,46,avx.row,bFX and"TextButton"or"Frame")
UM3.Name="Manual_"..wBV
YjR(UM3,wBV,9,km8 and 155 or 265,16,avx.cream)
if km8 then
local WX5=YjR(UM3,"",166,107,15,avx.mint,Enum.TextXAlignment.Right)
owO(function()
local bPa=km8()
local LPs=type(bPa)=="boolean"and(bPa and"On"or"Off")or tostring(bPa)
if WX5.Text~=LPs then WX5.Text=LPs end
if type(bPa)=="boolean"then avx.theme.set(WX5,"TextColor3",bPa and avx.mint or avx.quiet)end
end)
end
if bFX then avx.click(UM3,bFX)end
return UM3
end
local function qpZ(D7V)
local Hgc=avx.slot(DI4,58,nil)
local oYc=avx.label(Hgc,D7V,7,0,268,58,14,avx.quiet)
oYc.TextWrapped=true
FHP.fitLabel(oYc,12)
return oYc
end
local function D0z(Khy,vXb,RpF)
local hRb=avx.slot(DI4,46,avx.row)
YjR(hRb,Khy,8,113,15,avx.cream)
local TB6=YjR(hRb,"",168,70,15,avx.mint,Enum.TextXAlignment.Center)
owO(function()
local cCv=tostring(vXb())
if TB6.Text~=cCv then TB6.Text=cCv end
end)
for uUt,WlH in ipairs({-1,1})do
local xx6=avx.rect(hRb,WlH<0 and 123 or 239,1,44,44,avx.ink,9,0,"TextButton")
xx6.Name=Khy..(WlH<0 and"Less"or"More")
YjR(xx6,WlH<0 and"−"or"+",0,44,21,avx.cream,Enum.TextXAlignment.Center)
avx.click(xx6,function()RpF(WlH);LhL.paint()end)
end
end
local function qTh(uYd,bwC,IpC,V4b)
local V23=LhL.limits[uYd]
D0z(bwC,function()
local pzl=eBd.view[uYd]
return V4b and V4b[pzl]or tostring(pzl)..(IpC or"")
end,function(mli)
local CQe=eBd.view[uYd]+V23[3]*mli
if uYd=="side"and CQe==0 then CQe=mli end
eBd.view[uYd]=math.clamp(CQe,V23[1],V23[2])
LhL.changed(true)
end)
end
local function XWR(yxd)
TRm(LhL.actions[yxd].name,function()return LhL.on(yxd)end,function()LhL.press(yxd)end)
end
local function di4(kBH,mds)
TRm(kBH,function()return LhL.confirm==kBH and"Confirm?"or"›"end,function()
if LhL.confirm==kBH then
LhL.confirm=nil
mds()
else LhL.confirm=kBH end
LhL.paint()
end)
end
local ezj={}
function ezj.Camera()
XWR("fov")
qTh("angle","Field of view","°")
XWR("rear")
XWR("shoulder")
qTh("side","Offset"," st")
XWR("steady")
qTh("smooth","Smoothing"," / 5")
XWR("zoom")
qTh("zoomAngle","Zoom FOV","°")
qpZ("Negative offsets move left. Rear view overrides shoulder view. Zoom stays below the current FOV.")
end
function ezj.Visuals()
XWR("aim")
qTh("shape","Shape","",{"Plus","Dot","Ring"})
qTh("size","Size"," px")
qTh("tint","Color","",{"Mint","White","Gold","Pink","Blue"})
XWR("reduce")
qpZ("Reduces bloom, sun rays, depth of field and scene blur. Menu blur stays available.")
XWR("light")
qTh("brightness","Brightness","%")
qTh("contrast","Contrast","%")
qTh("saturation","Saturation","%")
XWR("fade")
qTh("opacity","Fade","%")
end
function ezj.HUD()
TRm("Edit HUD & buttons",nil,LhL.edit)
qpZ("Drag a tile and use + or − to resize. Hide removes a shortcut button until restored in Shortcuts.")
for X7Z,JFB in ipairs({"energy","ability","timer","chase","pins"})do XWR(JFB)end
TRm("Mark current position",nil,LhL.drop)
TRm("Remove last marker",nil,LhL.removePin)
TRm("Clear markers",nil,LhL.clearPins)
qpZ("Cooldown shows the first slot’s value as reported. Zero alone does not guarantee availability.")
qpZ("Move or resize the nearest pin widget in Edit HUD. Your markers clear on the next floor.")
end
function ezj.Shortcuts()
local function Ikt()return LhL.order[pcW]end
local function ckk()return eBd.links[Ikt()]end
D0z("Shortcut",function()return pcW.." / "..#LhL.order end,function(BGj)
pcW=(pcW-1+BGj)%#LhL.order+1
LhL.capture=nil
end)
TRm("Selected action",function()return LhL.actions[Ikt()].name end)
TRm("Assign key",function()return LhL.capture and"Press key"or LhL.keyName(ckk())or"None"end,function()
LhL.capture=not LhL.capture and Ikt()or nil
LhL.paint()
end)
TRm("Clear key",nil,function()
LhL.cancel()
LhL.assignKey(Ikt(),nil)
LhL.paint()
end)
TRm("Input mode",function()
if LhL.actions[Ikt()].group=="Action"then return"Press"end
return ckk().hold and"Hold"or"Toggle"
end,function()
LhL.cancel()
if LhL.actions[Ikt()].group~="Action"then ckk().hold=not ckk().hold;LhL.dirty();LhL.paint()end
end)
TRm("Wheel only",function()return eBd.wheelOnly end,function()
LhL.cancel()
eBd.wheelOnly=not eBd.wheelOnly
LhL.changed(true)
end)
qpZ("Wheel only hides individual buttons. Turn it off to restore their saved positions.")
TRm("On-screen button",function()return ckk().touch end,function()
LhL.cancel()
ckk().touch=not ckk().touch
LhL.changed(true)
end)
TRm("Edit HUD & buttons",nil,LhL.edit)
qpZ("Hold temporarily reverses a switch. Tap a name below to select its shortcut.")
for DNq,G3N in ipairs(LhL.order)do
TRm(LhL.actions[G3N].name,function()return LhL.keyName(eBd.links[G3N])or"›"end,function()
LhL.capture=nil
pcW=DNq
DI4.body.CanvasPosition=Vector2.zero
LhL.paint()
end)
end
end
function ezj.Wheel()
TRm("Open quick wheel",nil,LhL.toggleWheel)
qpZ("Six slots run clockwise from the top. Tap to toggle. Repeats allowed. Bind the wheel in Shortcuts.")
for BeJ=1,6 do
local WVS=tostring(BeJ)
D0z("Slot "..WVS,function()return LhL.actions[eBd.wheel[WVS]].short end,function(iLI)
local rDB=table.find(LhL.order,eBd.wheel[WVS])
eBd.wheel[WVS]=LhL.order[(rDB-1+iLI)%(#LhL.order-1)+1]
LhL.dirty()
end)
end
end
function ezj.Presets()
qpZ("Saves camera, visual and HUD switches. Rear view and zoom are temporary. Layout and keys stay put.")
D0z("Save slot",function()return pL4 end,function(zqn)
LhL.confirm=nil
pL4=(pL4-1+zqn)%4+1
end)
di4("Save view",function()
eBd.presets[tostring(pL4)]=LhL.snapshot(eBd.view)
eBd.slot=pL4
LhL.dirty()
DYk("Manual","Saved preset "..pL4)
end)
for DMz=1,4 do
TRm("Load preset "..DMz,function()return eBd.presets[tostring(DMz)]and(eBd.slot==DMz and"Last used"or"Load")or"Empty"end,function()LhL.load(DMz)end)
end
TRm("Next saved preset",nil,function()LhL.press("next")end)
end
function ezj.Statistics()
local Rcl=avx.slot(DI4,48,nil)
for li2,eKP in ipairs({"Session","Lifetime"})do
local FP4=avx.rect(Rcl,(li2-1)*143,1,139,46,avx.row,9,0,"TextButton")
local RXB=YjR(FP4,eKP,0,139,16,avx.cream,Enum.TextXAlignment.Center)
owO(function()
avx.theme.set(FP4,"BackgroundColor3",QI5==eKP and avx.mint or avx.row)
avx.theme.set(RXB,"TextColor3",QI5==eKP and avx.ink or avx.cream)
end)
avx.click(FP4,function()QI5=eKP;LhL.confirm=nil;LhL.paint()end)
end
TRm("Storage",function()return LhL.statStorage end)
local ldm=qpZ("")
owO(function()
local FFH="Both tabs persist across launches. Tap Reset twice to clear only this tab."
for U7V,a8t in pairs(LhL.unknown[QI5])do
if a8t then FFH="Incomplete history. + shows values since recovery. Reset clears only this tab.";break end
end
FFH=LhL.storageNotice()or FFH
if ldm.Text~=FFH then ldm.Text=FFH end
end)
for CXF,xh1 in ipairs(LhL.metrics)do
local qV8=xh1[1]
TRm(xh1[2],function()
local DFD=LhL.stats[QI5][qV8]
local k2v=not LhL.statAvailable(qV8)
local nH1=LhL.unknown[QI5][qV8]
if DFD==0 and(nH1 or k2v or qV8=="fast")then return"N/A"end
return(nH1 and"+"or"")..(xh1[3]and LhL.duration(DFD)or tostring(DFD))..(k2v and" *"or"")
end)
end
qpZ("* Live data unavailable. + Tracked since recovery. Clears count on the next floor.")
TRm("Reset records",function()
if LhL.confirm==QI5 then return"Clear "..QI5.."?"end
if LhL.resetPending[QI5]then return LhL.statStorage=="Memory only"and"Memory only"or"Not saved"end
return QI5
end,function()
if LhL.confirm==QI5 then
LhL.confirm=nil
LhL.resetStats(QI5)
else LhL.confirm=QI5 end
LhL.paint()
end)
end
local function V3r(G2n)
LhL.confirm,LhL.capture=nil,nil
LhL.category=G2n
for LYh,CId in pairs(fgw)do
avx.theme.set(CId[1],"BackgroundColor3",G2n==LYh and avx.mint or avx.row)
avx.theme.set(CId[2],"TextColor3",G2n==LYh and avx.ink or avx.cream)
end
FHP.releaseFeedback(DI4.body)
DI4.body:ClearAllChildren()
table.clear(fkA)
DI4.y=0
DI4.body.CanvasPosition=Vector2.zero
ezj[G2n]()
LhL.paint()
end
for wgw,dgs in ipairs({"Camera","Visuals","HUD","Shortcuts","Wheel","Presets","Statistics"})do
local hQx=avx.slot(w1d,46,avx.row,"TextButton")
hQx.Name="Manual"..dgs
local kTq=YjR(hQx,dgs=="HUD"and"HUD & waypoints"or dgs,12,252,17,avx.cream)
fgw[dgs]={hQx,kTq}
avx.click(hQx,function()V3r(dgs)end)
end
V3r("Camera")
end

function NCJ.smallView(bgS)
return bgS.X<720 or bgS.Y<456
end
function NCJ.manualWarning(SIp)
local qLi=SIp.ui
local pzq,PdM=qLi.surface,qLi.desk
local function PEw()return NCJ.smallView(pzq.AbsoluteSize)end
local function pIS()return PEw()and not SIp.p.skip end
function SIp.initialMode()
if pIS()then
PdM.resumeAdvanced=PdM.startSimple==false
return true
end
return PdM.startSimple~=false
end
local FIb=false
function SIp.notice()
local Xkl=pzq.AbsoluteSize
if not FIb and Xkl.X>0 and Xkl.Y>0 and pIS()then
FIb=true
DYk("Small screen detected","The full Advanced menu may not fit on your screen.")
end
end
function SIp.resetWarnings()
SIp.p.skip=false
SIp.dirty()
DYk("Interface","Small-screen warnings are on.")
end
local function C9l()
if not SIp.warning then return end
local bAJ=pzq.AbsoluteSize
SIp.warning.scale.Scale=math.max(0.01,math.min(1,(bAJ.X-12)/316,(bAJ.Y-12)/268))
end
SuQ(pzq:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
C9l()
if pzq.Visible then SIp.notice()end
end))
function SIp.dismiss()
local svq=SIp.warning
if not svq then return end
SIp.warning=nil
if aNY then
pzq.Interactable=true
PdM.refocus(svq.layer,svq.focus)
end
svq.layer:Destroy()
end
function SIp.requestAdvanced()
if SIp.warning or not pzq.Interactable then return end
if not pIS()then qLi.openAdvanced();return end
SIp.cancel()
PdM.endGesture()
PdM.cancelDialogs()
local xml=qLi.rect(qLi.gui,0,0,0,0,qLi.ink,0)
xml.Name="SmallScreenWarning"
xml.Active=true
xml.Size=UDim2.fromScale(1,1)
xml.ZIndex=30
xml.BackgroundTransparency=0.22
local MeA=qLi.rect(xml,0,0,316,268,qLi.shell,16,2)
MeA.AnchorPoint=Vector2.new(0.5,0.5)
MeA.Position=UDim2.fromScale(0.5,0.5)
local x93=Enum.TextXAlignment.Center
local KCA={layer=xml,scale=qLi.new("UIScale",MeA,{Scale=1})}
SIp.warning=KCA
local function Vup(xkD,GH9,wqF,u9c,XsO,Z2S,qKv,yxm)
local rT8=qLi.label(xkD,GH9,wqF,u9c,XsO,Z2S,qKv,yxm,nil,x93)
PdM.fitLabel(rT8,12)
return rT8
end
Vup(MeA,"Open Advanced mode?",12,10,292,30,21,qLi.cream)
local Whj=Vup(MeA,"Some controls may be hard to see or reach on this screen.",20,42,276,47,16,qLi.quiet)
Whj.TextWrapped=true
for o76,K29 in ipairs({"Open","Open, do not show again.","Don't open"})do
local em9=qLi.rect(MeA,16,96+(o76-1)*54,284,46,o76==1 and qLi.mint or qLi.row,10,0,"TextButton")
Vup(em9,K29,6,0,272,46,16,o76==1 and qLi.ink or qLi.cream)
if o76==3 then KCA.focus=PdM.refocus(pzq,em9)or qLi.fallback end
em9.Activated:Connect(function()
if SIp.warning~=KCA or not aNY then return end
SIp.dismiss()
if o76==2 then SIp.p.skip=true;SIp.dirty()end
if o76~=3 then qLi.openAdvanced()end
end)
end
pzq.Interactable=false
C9l()
end
end

AJC="menu"
local v0B
;(function()
local AB3=game:GetService("UserInputService")
local XMD=game:GetService("HttpService")
local dP7=Color3.fromHex
local GX8,GK7,dvE,s0y=dP7("081E1A"),dP7("10332D"),dP7("19423B"),dP7("245249")
local B4M,oiq,MTV=dP7("FFF9E9"),dP7("C4DFD6"),dP7("92E6B8")
local pr6,GIe,RrQ,gSF,cWl=dP7("FF9189"),dP7("FFD477"),dP7("9DDFF4"),dP7("BCD1FF"),dP7("FFA6B8")
local SdF,GVd,K8C=Enum.Font.FredokaOne,Enum.Font.BuilderSansBold,Enum.Font.Code


local tRG={
fit=rkB(),text=rkB(),corners=rkB(),borders=rkB(),symbols=rkB(),virtual=rkB(),panels=rkB(),
index={},known={},sections={},controls={},favorites={},revert={},
}


function tRG.refocus(tdX,Iz2)
local Uoc=tRG.selectionService
local YTz=Uoc and Uoc.SelectedObject
if not YTz or not(YTz==tdX or YTz:IsDescendantOf(tdX))then return end
Uoc.SelectedObject=Iz2
return YTz
end


function tRG.listFolder(tEN)
local OLw,AjI=pcall(listfiles,tEN)
if not OLw then return false end
if type(AjI)~="table"or getmetatable(AjI)~=nil then return false,nil,true end
local NIM,Oua,C59=0,0,false
for tiw,Kx1 in next,AjI do
if type(tiw)~="number"or tiw<1 or tiw%1~=0 then return false,nil,true end
if type(Kx1)~="string"or Kx1:find("%z")or not Kx1:match("[^/\\]+$")then C59=true end
NIM+=1
Oua=math.max(Oua,tiw)
end
if NIM~=Oua then return false,nil,true end

return true,AjI,C59
end


function tRG.settingsFile(fE0,ciK)
local Kkd=fE0..".bak"
local function bwV()
return not NCJ.stop or GNO.DandyHubStop==NCJ.stop
end
local function cOx(kTU)
if type(kTU)~="string"or#kTU>32768 then return nil end
local MnJ,L8J=pcall(XMD.JSONDecode,XMD,kTU)
if not MnJ or type(L8J)~="table"then return nil end
if(L8J.Version~=nil and L8J.Version~=1)or(L8J.version~=nil and L8J.version~=1)then
return nil,true
end
local oGr,Igm=ciK(L8J)
if oGr then return L8J,nil,Igm end
return nil
end
local function C6B(tB1)
if type(isfile)=="function"then
local eiS,wQU=pcall(isfile,tB1)
if eiS and type(wQU)=="boolean"then return not wQU end
end
if type(listfiles)=="function"then
for bEU,YG6 in ipairs({".",""})do
local zqb,mJN,GIC=tRG.listFolder(YG6)
if GIC then return false end
if zqb then
for A4d,wtG in ipairs(mJN)do
local bNQ=type(wtG)=="string"and wtG:match("([^/\\]+)$")
if bNQ and bNQ:lower()==tB1:lower()then return false end
end
return true
end
end
end
return false
end
local function JQS(aiK)
if type(readfile)~="function"then return nil,nil,true end
local UaW,l4P=pcall(readfile,aiK)
if not UaW or type(l4P)~="string"then return nil,nil,not C6B(aiK)end
if#l4P>32768 then return nil,nil,true end
local caH,AEr,Tzk=cOx(l4P)
return caH,l4P,AEr,Tzk
end
local aS5,GTR,fyY,wpm=JQS(fE0)
local Jb4,Hqq,j4I,tw6
if not aS5 or wpm then
local nv3,Rwu
nv3,Jb4,Hqq,Rwu=JQS(Kkd)


if not aS5 or(nv3 and not Rwu)then aS5=nv3;j4I=nv3~=nil;wpm=Rwu end
if fyY or Hqq then tw6="protected"
elseif wpm or(not aS5 and(GTR or Jb4))then tw6="damaged"end
end
local function f9y(VCk,C3K)
if not bwV()or not pcall(writefile,VCk,C3K)then return false end
local nmA,rkt=pcall(readfile,VCk)
return nmA and rkt==C3K and bwV()
end
local function ICE(IZn)
if not bwV()or type(writefile)~="function"or type(readfile)~="function"then return false end
local UDr=XMD:JSONEncode(IZn)
if not cOx(UDr)then return false end
local oTn,WOd,BIF,CrL=JQS(fE0)
if CrL then


local Zrq,KSW,DC7=JQS(Kkd)
if DC7 or Hqq or(KSW~=Jb4 and KSW~=WOd)then return false end
if KSW and KSW~=WOd then oTn=nil end
end
if BIF or WOd~=GTR then return false end
if WOd==UDr then return true end
if not oTn then


local Zd0,OHy,usN=JQS(Kkd)
if Hqq or usN or OHy~=Jb4 then return false end
local hXX,JYE,ne9=JQS(fE0)
if JYE~=WOd or ne9 then return false end
end
if oTn then
local jCr,K1b,Tuu=JQS(Kkd)
if Tuu or(K1b~=WOd and not f9y(Kkd,WOd))then return false end

local J0v,xj5,MR8=JQS(fE0)
if MR8 or xj5~=WOd then return false end
end
if f9y(fE0,UDr)then GTR=UDr;return true end
if not bwV()then return false end


local pCn,fAJ,RvJ=JQS(fE0)
if pCn and fAJ==UDr then GTR=UDr;return true end
if not pCn and not RvJ then
if not oTn or not f9y(fE0,WOd)then GTR=fAJ end
end
return false
end


local HMN,iJp=false,nil
return aS5,function(FaW)
iJp=FaW
if HMN then return true,"queued"end
HMN=true
NCJ.writers=(NCJ.writers or 0)+1
local Ppq,KGh
repeat
local s4B=iJp
iJp=nil
Ppq,KGh=pcall(ICE,s4B)
until not iJp
HMN=false
tRG.writerDone()
return Ppq and KGh
end,j4I,tw6
end



function tRG.writerDone()
NCJ.writers-=1
if NCJ.draining and NCJ.writers==0 then
if GNO.DandyHubStop==NCJ.stop then GNO.DandyHubStop=nil end
if NCJ.owner then NCJ.owner:Destroy()end
end
end
do
local ZYa="VeesController_Desk.json"
local tED={
Scale=100,X=0,Y=0,Density="Standard",Sidebar="Labels",Typeface="Builder",
Text=100,Motion="Full",Speed=100,Rounding="Soft",Outline="Fine",Shadow=25,
Transparency=0,Alerts="All",Position="Bottom right",Duration=4,Width=320,
Stack=3,Blur=0,Chime=0,Hints=true,Trivia=true,Route=true,Contrast=true,
}
local uJV={
Scale={75,160},X={-1000,1000},Y={-1000,1000},Speed={50,175},Text={90,120},
Transparency={0,35},Shadow={0,70},Duration={2,12},Width={260,420},Stack={1,4},Blur={0,16},Chime={0,100},
}
local s2Y={
Density={"Compact","Standard","Comfortable"},Sidebar={"Labels","Icons"},
Typeface={"Builder","Gotham","Source Sans"},Motion={"Full","Reduced","Off"},
Rounding={"Square","Soft","Round"},Outline={"None","Fine","Bold"},
Alerts={"All","Threats","Quiet"},Position={"Bottom right","Bottom left","Top right","Top left"},
}
tRG.defaults,tRG.options,tRG.limits=tED,s2Y,uJV
tRG.steps={}
tRG.hintNames=rkB()
local function mjB(P10,y6m,MBC)
local mK0=table.clone(y6m and tRG.values or tED)
local VAB=false
if type(P10)~="table"then return mK0,{}end
for Q3E,fw6 in pairs(tED)do
local ZxR=P10[Q3E]
if ZxR==nil then continue end
if type(ZxR)~=type(fw6)then VAB=true;continue end
local RiA=uJV[Q3E]
if RiA then
if ZxR==ZxR and math.abs(ZxR)<math.huge then
mK0[Q3E]=math.clamp(math.round(ZxR),RiA[1],RiA[2])
if mK0[Q3E]~=ZxR then VAB=true end
else VAB=true end
elseif not s2Y[Q3E]or table.find(s2Y[Q3E],ZxR)then mK0[Q3E]=ZxR
else VAB=true end
end
local T1K={}
local FuD=P10.Favorites
if type(FuD)=="table"then
local BcH,oYh=true,0
for JhP,dfD in pairs(FuD)do
oYh+=1
if oYh>96 or type(JhP)~="number"or JhP<1 or JhP>96 or JhP%1~=0 then BcH=false;break end
if type(dfD)=="string"and#dfD<=48 and dfD:match("^[%w_]+$")and(MBC or#tRG.index==0 or tRG.known[dfD])then T1K[dfD]=true
else BcH=false end
end
for gG9=1,oYh do if FuD[gG9]==nil then BcH=false;break end end
if not BcH then
VAB=true
if y6m then T1K=table.clone(tRG.favorites)end
end
else
if y6m then T1K=table.clone(tRG.favorites)end
if FuD~=nil then VAB=true end
end
return mK0,T1K,VAB
end
tRG.validatePreferences=mjB
function tRG.validSettings(ACk)
return type(ACk)=="table"and ACk.Version==1 and(ACk.version==nil or ACk.version==1)
and type(ACk.Scale)=="number"and math.abs(ACk.Scale)<math.huge
end
local kBa,Asb=tRG.settingsFile(ZYa,function(N1t)
if not tRG.validSettings(N1t)then return false end


local Bcy,yHC,Qld=mjB(N1t,false,true)
return true,Qld
end)
tRG.values,tRG.favorites=mjB(kBa,false,true)
function NCJ.snapshotPreferences()
local tRc=table.clone(tRG.values)
tRc.Version,tRc.Favorites=1,{}
for qLx in pairs(tRG.favorites)do
if tRG.known[qLx]or#tRG.index==0 then table.insert(tRc.Favorites,qLx)end
end
table.sort(tRc.Favorites)
return tRc
end
local kly,gLP,MyJ=false,nil,false
local function EsM()
if not kly then return end
kly=false
local Rvr=Asb(NCJ.snapshotPreferences())
if Rvr then MyJ=false end
if not Rvr and aNY and not MyJ then
MyJ=true
DYk("Interface","Changes apply to this session. Local saving is unavailable.")
end
end
function tRG.save()
kly=true
tRG.queueSave()
end
function tRG.queueSave()
if gLP then return end
gLP=task.delay(0.35,function()
gLP=nil
if aNY then NCJ.flushDesk()end
end)
end
function NCJ.flushDesk()
if tRG.flushControls then tRG.flushControls()end
if tRG.manual then tRG.manual.flushPrefs()end
EsM()
if tRG.savePalette then tRG.savePalette()end
end
function NCJ.stopDesk(t9S)
if tRG.clearBlur then tRG.clearBlur()end
if gLP then pcall(task.cancel,gLP);gLP=nil end
if not t9S then NCJ.flushDesk()end
if tRG.stopAlerts then tRG.stopAlerts()end
if tRG.stopMotion then tRG.stopMotion()end
end
function NCJ.restorePreferences(sQZ,wqN)
if not tRG.validSettings(sQZ)then return false end
local kbB
tRG.values,tRG.favorites,kbB=mjB(sQZ,wqN)
tRG.apply()
tRG.save()
return true,kbB
end
function NCJ.resetPreferences()
tRG.values,tRG.favorites=mjB(nil)
tRG.apply()
tRG.save()
end
end

local Yox={caps=rkB(),bindings=rkB(),name="Studio",fixed=false}
do
Yox.roles={"Ink","Window","Cards","Rows","Text","Muted text","Accent","Coral","Gold","Blue","Lilac","Pink",
"Header","Subtitle","Farm panel","Halftone","Sparkles","Cue"}
Yox.order={"Studio","Original","Christmas","Halloween","Easter","Inverse","Midnight","Paper Scraps","Contrast","Signal","Custom"}
local AAg={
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
Yox.presets={}
for XfW,upx in pairs(AAg)do
Yox.presets[XfW]=upx:split(" ")
end
local BgA={}
for J8s,XXq in ipairs(Yox.presets.Christmas)do BgA[XXq]=J8s end
local function ptc(twJ)
return type(twJ)=="string"and twJ:match("^%x%x%x%x%x%x$")
end
function Yox.validSnapshot(K3K)
if type(K3K)~="table"or not Yox.presets[K3K.name]then return false end
if(K3K.Version~=nil and K3K.Version~=1)or(K3K.version~=nil and K3K.version~=1)then return false end
if K3K.edited~=nil and type(K3K.edited)~="boolean"then return false end
if K3K.custom==nil then return not K3K.edited end
if K3K.base~=nil and not Yox.presets[K3K.base]then return false end
if type(K3K.custom)~="table"or#K3K.custom~=#Yox.roles then return false end
for Kav in pairs(K3K.custom)do
if type(Kav)~="number"or Kav<1 or Kav>#Yox.roles or Kav%1~=0 then return false end
end
for qd5=1,#Yox.roles do if not ptc(K3K.custom[qd5])then return false end end
return true
end
local function WnR(A9F)
if not Yox.validSnapshot(A9F)then return false end
if A9F.custom~=nil then
local Hsi={}
for jwB=1,#Yox.roles do Hsi[jwB]=A9F.custom[jwB]:upper()end
Yox.custom=Hsi
Yox.base=Yox.presets[A9F.base]and A9F.base or A9F.name
else

Yox.custom,Yox.base=nil,nil
end
Yox.name,Yox.edited=A9F.name,A9F.custom~=nil and A9F.edited~=false
return true
end
function Yox.snapshot()
return{name=Yox.name,base=Yox.base,edited=Yox.edited==true,custom=Yox.custom and table.clone(Yox.custom)or nil}
end
local oNT="VeesController_Theme.json"
local AFf,mWx=tRG.settingsFile(oNT,Yox.validSnapshot)
WnR(AFf)
function Yox.save()
local CzS=mWx(Yox.snapshot())
if CzS then Yox.warned=false end
if not CzS and aNY and not Yox.warned then
Yox.warned=true
DYk("Themes","Theme applied for this session only.")
end
return CzS
end
function Yox.colors()
return Yox.edited and Yox.custom or Yox.presets[Yox.name]
end
function Yox.rebuild()
local n3M={}
for dYw,cCk in ipairs(Yox.colors())do n3M[dYw]=dP7(cCk)end
Yox.values=n3M
end
Yox.rebuild()


local j38,aiB=dP7("FFFFFF"),dP7("000000")
local CT0={}
local function EsH(rTg)
if CT0[rTg]then return CT0[rTg]end
local function Ldc(Wgw)
return Wgw<=0.04045 and Wgw/12.92 or((Wgw+0.055)/1.055)^2.4
end
local V5a=0.2126*Ldc(rTg.R)+0.7152*Ldc(rTg.G)+0.0722*Ldc(rTg.B)+0.05
CT0[rTg]=V5a
return V5a
end
local function Tbt(iWU,GfK,GHG)
local paO,Sxi=EsH(iWU),EsH(GfK)
if math.max(paO,Sxi)>=math.min(paO,Sxi)*GHG then return iWU end
return Sxi>0.229 and aiB or j38
end
local function QEZ(q6X)
local KuJ=q6X
while KuJ and KuJ~=v0B do
if tRG.virtual[KuJ]or(KuJ.BackgroundTransparency and KuJ.BackgroundTransparency<0.9)then
local zTz=Yox.bindings[KuJ]
local vTF=zTz and zTz.BackgroundColor3
return vTF and Yox.values[vTF]or KuJ.BackgroundColor3,vTF
end
KuJ=KuJ.Parent
end
return nil
end
function Yox.protect(Shy,sQi,zHe)
if not tRG.values.Contrast then return zHe end
local gGR=sQi=="TextColor3"or sQi=="PlaceholderColor3"
local VP5=tRG.symbols[Shy]
if not gGR and sQi~="ScrollBarImageColor3"and not VP5 then return zHe end
local JZi=QEZ(VP5 or Shy)
if not JZi then return zHe end
if VP5 and tRG.symbols[VP5]then
local qEX=QEZ(tRG.symbols[VP5])
if qEX then JZi=Tbt(JZi,qEX,3)end
end
return Tbt(zHe,JZi,gGR and 4.5 or 3)
end


local klb,t8m=nil,rkB()
local function lIx(zPU,Xiy,Nkw)
for MQd,DQO in pairs(Xiy)do if DQO==Nkw then return true end end
if not tRG.values.Contrast then return false end
local o4z=tRG.symbols[zPU]
if not o4z and not Xiy.TextColor3 and not Xiy.PlaceholderColor3 and not Xiy.ScrollBarImageColor3 then return false end
local B9r,NI9=QEZ(o4z or zPU)
if NI9==Nkw then return true end
if o4z and tRG.symbols[o4z]then
local XCY,yAQ=QEZ(tRG.symbols[o4z])
return yAQ==Nkw
end
return false
end
local function HpF(OFd)
if not OFd then klb=nil;table.clear(t8m);return Yox.bindings end
if klb~=OFd then
table.clear(t8m)
for RjQ,uAg in pairs(Yox.bindings)do
if RjQ.Parent and lIx(RjQ,uAg,OFd)then t8m[RjQ]=uAg end
end
klb=OFd
end
return t8m
end
function Yox.bind(t5C,gwA,EeR)
if Yox.fixed then return EeR end
local S9x=BgA[EeR:ToHex():upper()]
local F5r=Yox.bindings[t5C]
if S9x and not F5r then F5r={};Yox.bindings[t5C]=F5r end
if F5r and F5r[gwA]~=S9x then F5r[gwA]=S9x;klb=nil end
return Yox.values[S9x]or EeR
end
function Yox.set(tKN,YMA,w36)
tKN[YMA]=Yox.protect(tKN,YMA,Yox.bind(tKN,YMA,w36))
end
function Yox.refresh(DYE,vtC)
for PQ1,WSP in pairs(vtC)do
local UuN=Yox.protect(DYE,PQ1,Yox.values[WSP])
if DYE[PQ1]~=UuN then DYE[PQ1]=UuN end
end
end
function Yox.apply(uRP)
table.clear(CT0)
if uRP then Yox.values[uRP]=dP7(Yox.custom[uRP])else Yox.rebuild()end
for rmU,paG in pairs(HpF(uRP))do
if not rmU.Parent or Yox.bindings[rmU]~=paG then continue end
if Yox.headerParts and Yox.headerParts[rmU]then
rmU.BackgroundColor3=Yox.values[13]
else
Yox.refresh(rmU,paG)
end
end
if not uRP and Yox.decorate then Yox.decorate()end
if not uRP then for eSM in pairs(Yox.caps)do eSM.Visible=Yox.name=="Christmas"end end
if Yox.redraw then Yox.redraw(uRP)end
end
function Yox.choose(n6W)
if n6W=="Custom"then
if not Yox.custom then Yox.custom=table.clone(Yox.presets[Yox.name]);Yox.base=Yox.name end
Yox.name=Yox.base
Yox.edited=true
elseif Yox.presets[n6W]then
Yox.name,Yox.edited=n6W,false
else return end
Yox.apply()
end
function Yox.edit(vXK,UNw)
if not ptc(UNw)or not Yox.roles[vXK]then return false end
if not Yox.edited then Yox.custom=table.clone(Yox.presets[Yox.name]);Yox.base=Yox.name end
Yox.edited=true
Yox.custom[vXK]=UNw:upper()
Yox.apply(vXK)
return true
end
function Yox.load(JXg,u3S)
if WnR(JXg.vee_theme)then Yox.apply()
elseif ptc(JXg.vee_accent)then Yox.edit(7,JXg.vee_accent)
else return false end
if u3S then return true end
return Yox.save()
end
end

function tRG.type(Sea,pQf)
local fSJ=tRG.values
Sea.Font=({Gotham=Enum.Font.GothamMedium,["Source Sans"]=Enum.Font.SourceSansSemibold})[fSJ.Typeface]or GVd
Sea.TextSize=math.round(pQf*fSJ.Text/100)
local P4J=tRG.fit[Sea]
if P4J then P4J.MaxTextSize=math.max(P4J.MinTextSize,Sea.TextSize)end
end
function tRG.fitLabel(Yb5,Acr)
if tRG.fit[Yb5]then return end
Yb5.TextScaled=true
local pVO=Instance.new("UITextSizeConstraint")
pVO.MinTextSize,pVO.MaxTextSize,pVO.Parent=Acr or 11,Yb5.TextSize,Yb5
tRG.fit[Yb5]=pVO
end
function tRG.stylePart(iUD,QUI,UB4)
local YD0=tRG.values
if UB4=="UICorner"then
iUD.CornerRadius=UDim.new(0,YD0.Rounding=="Square"and 2 or(YD0.Rounding=="Round"and QUI or math.min(9,QUI)))
else
iUD.Thickness=YD0.Outline=="Bold"and QUI or 1
iUD.Enabled=YD0.Outline~="None"
end
end
function tRG.observe(g8c,Pre,keC)
if Yox.fixed then return end
if Pre=="TextLabel"and keC.Font==GVd then
tRG.text[g8c]=keC.TextSize
if keC.Size.X and keC.Size.X.Offset>0 and(keC.Text=="Paper Scraps"
or keC.Text=="Advanced"or keC.Text=="Simple"or keC.Text=="Name"
or keC.Text=="Ribbon Spool"or keC.Text=="Shop after teammate buys"
or keC.Text=="Speedy Shoes"or keC.Text=="Tape supplies"or keC.Text=="Machine avoid range"
or keC.Text:find("Pickup ·",1,true)or keC.Text:find("Community",1,true)
or keC.Text:find("both +",1,true))then
tRG.fitLabel(g8c)
end
tRG.type(g8c,keC.TextSize)
elseif Pre=="UICorner"and keC.CornerRadius.Offset>=6 and g8c.Parent.Size.X.Offset>=32 and g8c.Parent.Size.Y.Offset>=28 then
tRG.corners[g8c]=keC.CornerRadius.Offset
tRG.stylePart(g8c,keC.CornerRadius.Offset,Pre)
elseif Pre=="UIStroke"and g8c.Parent.Size.X.Offset>=32 and g8c.Parent.Size.Y.Offset>=28 then
tRG.borders[g8c]=keC.Thickness
tRG.stylePart(g8c,keC.Thickness,Pre)
end
end
local function rQn(CoD,Dij,yfA)
local kVt=Instance.new(CoD)
for yak,Q3g in pairs(yfA)do
if typeof(Q3g)=="Color3"then Q3g=Yox.bind(kVt,yak,Q3g)end
kVt[yak]=Q3g
end
kVt.Parent=Dij
tRG.observe(kVt,CoD,yfA)
if not Yox.fixed and yfA.TextColor3 then
kVt.TextColor3=Yox.protect(kVt,"TextColor3",kVt.TextColor3)
end
if not Yox.fixed and yfA.ScrollBarImageColor3 then
kVt.ScrollBarImageColor3=Yox.protect(kVt,"ScrollBarImageColor3",kVt.ScrollBarImageColor3)
end
return kVt
end
local function YZy(dCe,Dpq,Woi,AGF)
if Dpq>0 then rQn("UICorner",dCe,{CornerRadius=UDim.new(0,Dpq)})end
if Woi and Woi>0 then
rQn("UIStroke",dCe,{Color=AGF or GX8,Thickness=Woi,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
return dCe
end
local function rWo(Hr5,VVD,fPM,uFX,tqT,NNk,Rj1,yOJ,k1n)
local j0V={Position=UDim2.fromOffset(VVD,fPM),Size=UDim2.fromOffset(uFX,tqT),
BorderSizePixel=0,BackgroundTransparency=NNk and 0 or 1,BackgroundColor3=NNk or GX8}
if k1n=="TextButton"then j0V.Text="";j0V.AutoButtonColor=false end
return YZy(rQn(k1n or"Frame",Hr5,j0V),Rj1 or 0,yOJ)
end
local function osb(uqp,JqH,jQ3,jPn,j2G,rd0,VxJ,yHI,ZUb,TqS)
return rQn("TextLabel",uqp,{Position=UDim2.fromOffset(jQ3,jPn),Size=UDim2.fromOffset(j2G,rd0),
BackgroundTransparency=1,Text=JqH,Font=ZUb or GVd,TextSize=VxJ,
TextColor3=yHI or B4M,TextXAlignment=TqS or Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BorderSizePixel=0})
end


local function jX2(Kdw,rQL,Vqm,mCq,GtA,JDF,geo)
local q3G=rWo(Kdw,Vqm,mCq,GtA,GtA)
if geo then

tRG.virtual[q3G]=true
Yox.set(q3G,"BackgroundColor3",geo)
end
local Ojc,RWD=GtA/24,JDF or B4M
local qRp=math.max(1.5,2.2*Ojc)
local function e8F(hCJ,nNi)
if Yox.fixed or not hCJ then return end
tRG.symbols[hCJ]=geo and q3G or Kdw
hCJ[nNi]=Yox.protect(hCJ,nNi,hCJ[nNi])
end
local function xJ4(...)
local cTR,u6g=...
for iQB=3,select("#",...),2 do
local UIl,uZX=select(iQB,...)
local f66,f3l=(UIl-cTR)*Ojc,(uZX-u6g)*Ojc
local mnk=math.sqrt(f66*f66+f3l*f3l)+qRp*0.85
local AUo=rWo(q3G,((cTR+UIl)*Ojc-mnk)/2,((u6g+uZX)*Ojc-qRp)/2,mnk,qRp,RWD,qRp/2)
e8F(AUo,"BackgroundColor3")
AUo.Rotation=math.deg(math.atan2(f3l,f66))
cTR,u6g=UIl,uZX
end
end
local function mfE(Z1H,Ck5,bih,Ceu,pA7,rLT)
local RCa=rWo(q3G,Z1H*Ojc,Ck5*Ojc,bih*Ojc,Ceu*Ojc,rLT and RWD or nil)
YZy(RCa,pA7*Ojc,not rLT and qRp or nil,RWD)
if rLT then e8F(RCa,"BackgroundColor3")
elseif RCa.FindFirstChildOfClass then e8F(RCa:FindFirstChildOfClass("UIStroke"),"Color")end
end
local function zyL(bvo,ZDM,Tmz)mfE(bvo-Tmz,ZDM-Tmz,2*Tmz,2*Tmz,Tmz,true)end
local function mcc(kK9,QRK,bCm)
xJ4(kK9-bCm,QRK,kK9+bCm,QRK)
xJ4(kK9,QRK-bCm,kK9,QRK+bCm)
end
local function E1i(Y0S)
if Y0S=="tv"then
mfE(3,7,18,14,3)
xJ4(8,3,12,7,16,3)
xJ4(9,12,9,15)xJ4(15,12,15,15)
elseif Y0S=="offset-arrows"then
xJ4(3,8,20,8)xJ4(15,3,20,8,15,13)
xJ4(21,16,4,16)xJ4(9,11,4,16,9,21)
elseif Y0S=="search"then
mfE(3,3,13,13,7)
xJ4(14,14,21,21)
elseif Y0S=="minus"then
xJ4(4,12,20,12)
elseif Y0S=="chevron-right"then
xJ4(9,5,16,12,9,19)
elseif Y0S=="sliders-horizontal"then
xJ4(3,7,21,7)xJ4(3,17,21,17)
zyL(8,7,3)zyL(16,17,3)
elseif Y0S=="zap"then
xJ4(14,2,4,14,11,14,10,22,20,10,13,10,14,2)
elseif Y0S=="eye"then
xJ4(2,12,6,7,12,5,18,7,22,12,18,17,12,19,6,17,2,12)
zyL(12,12,3)
elseif Y0S=="gem"then
xJ4(6,3,18,3,22,9,12,21,2,9,6,3)
xJ4(2,9,22,9)xJ4(10,3,8,9,12,21,16,9,14,3)
elseif Y0S=="ghost"then
xJ4(4,20,4,10,6,5,10,3,14,3,18,5,20,10,20,20,16,17,12,21,8,17,4,20)
zyL(9,10,1.5)zyL(15,10,1.5)
elseif Y0S=="paint-roller"then
mfE(3,3,15,7,2)
xJ4(18,6.5,21,6.5,21,12,11,14,11,16)
mfE(9,16,4,6,1)
elseif Y0S=="settings"then
mfE(5,5,14,14,7)zyL(12,12,2.8)
for F3t=0,7 do
local xkL=F3t*math.pi/4
local ggB,aNo=math.cos(xkL),math.sin(xkL)
xJ4(12+ggB*7,12+aNo*7,12+ggB*9.5,12+aNo*9.5)
end
elseif Y0S=="snow"then
for O8c=0,5 do
local FfZ=O8c*math.pi/3
local hVU,AM4=math.cos(FfZ),math.sin(FfZ)
xJ4(12,12,12+10*hVU,12+10*AM4)
for vhM,mdw in ipairs({-1,1})do
xJ4(12+6*hVU,12+6*AM4,12+8*hVU+mdw*2*AM4,12+8*AM4-mdw*2*hVU)
end
end
elseif Y0S=="heart"then
xJ4(12,21,3,12,3,7,6,4,9,4,12,7,15,4,18,4,21,7,21,12,12,21)
elseif Y0S=="egg"then
xJ4(12,2,8,4,5,10,5,16,8,20,12,21,16,20,19,16,19,10,16,4,12,2)
xJ4(5,12,9,10,12,13,15,10,19,12)
elseif Y0S=="moon"then
xJ4(18,19,12,21,6,18,3,12,5,6,11,3,10,9,13,14,21,15,18,19)
mcc(18,6,2.5)
elseif Y0S=="sparkles"or Y0S=="sparkle"then
xJ4(10,4,12,10,18,12,12,14,10,20,8,14,2,12,8,10,10,4)
if Y0S=="sparkles"then mcc(19,5,2)end
elseif Y0S=="play"then
xJ4(6,4,20,12,6,20,6,4)
elseif Y0S=="square"then
mfE(5,5,14,14,2,true)
elseif Y0S=="list-checks"then
for dqN,Ipe in ipairs({7,17})do xJ4(3,Ipe,5,Ipe+2,9,Ipe-2)xJ4(13,Ipe,21,Ipe)end
elseif Y0S=="radio"then
zyL(12,12,3)
xJ4(6,5,3,9,3,15,6,19)xJ4(18,5,21,9,21,15,18,19)
elseif Y0S=="layers"then
xJ4(3,8,12,3,21,8,12,13,3,8)xJ4(3,15,12,20,21,15)
elseif Y0S=="cpu"then
mfE(5,5,14,14,2)mfE(9,9,6,6,1,true)
for erR,amd in ipairs({9,15})do xJ4(amd,3,amd,5)xJ4(amd,19,amd,21)xJ4(3,amd,5,amd)xJ4(19,amd,21,amd)end
elseif Y0S=="battery-charging"then
mfE(2,6,17,12,2)xJ4(22,10,22,14)
mfE(5,9,7,6,1,true)
elseif Y0S=="shield"then
xJ4(12,3,20,6,19,15,16,19,12,21,8,19,5,15,4,6,12,3)
xJ4(9,12,11,14,15,10)
elseif Y0S=="bell"then
xJ4(4,17,6,13,6,9,8,5,12,4,16,5,18,9,18,13,20,17,4,17)
xJ4(10,20,14,20)
elseif Y0S=="palette"then
xJ4(12,21,6,19,3,14,4,8,8,4,14,3,19,6,21,11,19,14,14,14,15,19,12,21)
zyL(8,12,1.5)zyL(11,8,1.5)zyL(16,9,1.5)
elseif Y0S=="mic"then
mfE(9,3,6,11,3,true)
xJ4(5,11,6,15,9,17,15,17,18,15,19,11)
xJ4(12,17,12,21)xJ4(9,21,15,21)
elseif Y0S=="radar"then
mfE(3,3,18,18,9)xJ4(12,12,18,6)zyL(12,12,2)zyL(8,9,1.4)
elseif Y0S=="book-open"then
mfE(3,5,18,14,2)xJ4(12,5,12,20)
elseif Y0S=="keyboard"then
mfE(2,5,20,14,2)xJ4(8,15,16,15)
for mbx=6,18,4 do zyL(mbx,10,1.3)end
elseif Y0S=="save"then
xJ4(4,4,16,4,20,8,20,20,4,20,4,4)
xJ4(8,20,8,13,16,13,16,20)xJ4(9,4,9,8,14,8,14,4)
end
end
local function oEY(eRh)
if q3G.Name==eRh then return end
q3G:ClearAllChildren()
q3G.Name=eRh
E1i(eRh)
end
oEY(rQL)
return q3G,oEY
end
local lPN=game:GetService("GuiService")
tRG.selectionService=lPN
function tRG.reduced()
return lPN.ReducedMotionEnabled or tRG.values.Motion~="Full"
end
local zEe=setmetatable({},{__mode="k"})
local function aOM(ZxV,BXn,hNF,uV9,p58,FAh)
for PTd,Sjv in pairs(hNF)do
if not FAh and typeof(Sjv)=="Color3"then hNF[PTd]=Yox.protect(ZxV,PTd,Yox.bind(ZxV,PTd,Sjv))end
end
local F9b=zEe[ZxV]
if F9b then
zEe[ZxV]=nil
F9b.tween:Cancel()
end
if lPN.ReducedMotionEnabled or tRG.values.Motion=="Off"or BXn==0 then
for O0Z,uBn in pairs(hNF)do ZxV[O0Z]=uBn end
if uV9 then uV9()end
return
end
if tRG.values.Motion=="Reduced"then
for P1O,ruI in pairs(hNF)do
if P1O=="Position"or P1O=="Size"or P1O=="Value"or P1O=="Rotation"or P1O=="AnchorPoint"then
ZxV[P1O]=ruI
hNF[P1O]=nil
end
end
if not next(hNF)then
if uV9 then uV9()end
return
end
BXn=math.min(BXn,0.09)
end
BXn*=100/tRG.values.Speed
local qn8=TweenInfo.new(BXn,Enum.EasingStyle.Cubic,p58 or Enum.EasingDirection.Out)
local Aqo=XCi:Create(ZxV,qn8,hNF)
zEe[ZxV]={tween=Aqo,goals=hNF,finished=uV9}
Aqo.Completed:Once(function(hw7)
if not zEe[ZxV]or zEe[ZxV].tween~=Aqo then return end
zEe[ZxV]=nil
if Yox.bindings[ZxV]and ZxV.Parent then Yox.refresh(ZxV,Yox.bindings[ZxV])end
if aNY and uV9 and hw7==Enum.PlaybackState.Completed then uV9()end
end)
Aqo:Play()
end



function tRG.stopMotion(HPk)
local D0b=HPk and table.clone(zEe)or zEe
for p6B,B1C in pairs(D0b)do
if zEe[p6B]~=B1C then continue end
zEe[p6B]=nil
B1C.tween:Cancel()
if HPk and aNY and p6B.Parent then
for YRH,yqu in pairs(B1C.goals)do p6B[YRH]=yqu end
if Yox.bindings[p6B]then Yox.refresh(p6B,Yox.bindings[p6B])end
if B1C.finished then B1C.finished()end
end
end
end


do
local Y1h,xfE={},0
local function siy(ewQ)
local DBz=rQn("Frame",v0B,{Name="ButtonFeedback",BorderSizePixel=0,
Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2})
local On3=rQn("UICorner",DBz,{CornerRadius=UDim.new(0,0)})
local kQr={frame=DBz,corner=On3,stamp=0}
Y1h[ewQ]=kQr
return kQr
end


function tRG.releaseFeedback(zMQ)
for RC7,VDZ in pairs(zEe)do
if RC7:IsDescendantOf(zMQ)then
zEe[RC7]=nil
VDZ.tween:Cancel()
end
end
for CLE,c0I in ipairs(Y1h)do
local Bfo=c0I.frame
if Bfo:IsDescendantOf(zMQ)then
Bfo.Visible=false
Bfo.Parent=v0B
c0I.down=false
end
end
end
function tRG.prepareFeedback()
for QLH=1,4 do siy(QLH)end
end
function tRG.feedback(Eoa,gb4,sAS)
local CCu,jOY,Pel=nil,math.huge,1
for qyR,yam in ipairs(Y1h)do
if yam.frame.Parent==Eoa then CCu=yam;break end
local EsC=not yam.frame.Visible and 0 or yam.stamp+(yam.down and xfE or 0)
if EsC<jOY then jOY,Pel=EsC,qyR end
end
if not CCu and not(gb4 or sAS)then return end
local e8d=CCu or Y1h[Pel]
if not e8d or not e8d.frame.Parent then e8d=siy(Pel)end
local LlW=e8d.frame
xfE+=1
e8d.stamp,e8d.down=xfE,gb4
if gb4 or sAS then
if not CCu then LlW.BackgroundTransparency=1 end
local of8=Eoa:FindFirstChildOfClass("UICorner")
e8d.corner.CornerRadius=of8 and of8.CornerRadius or UDim.new(0,0)
LlW.BackgroundColor3=Yox.protect(Eoa,"TextColor3",Yox.values[5])
LlW.Parent=Eoa
LlW.Visible=true
aOM(LlW,gb4 and 0.06 or 0.12,{BackgroundTransparency=gb4 and 0.8 or 0.91})
else
aOM(LlW,0.12,{BackgroundTransparency=1},function()
if LlW.Parent==Eoa then
LlW.Visible=false
LlW.Parent=v0B
end
end)
end
end
end
local function p75(E2n,JsY,HsS)
local vo3=E2n.Position
E2n:GetPropertyChangedSignal("GuiState"):Connect(function()
local hqH=E2n.GuiState
local xXi,yxw=hqH==Enum.GuiState.Press,hqH==Enum.GuiState.Hover
if tRG.hint and tRG.hintNames[E2n]then tRG.hint(E2n,yxw)end
tRG.feedback(E2n,xXi,yxw)
if HsS then
local ViL=not tRG.reduced()and(xXi and 2 or(yxw and-1 or 0))or 0
aOM(E2n,0.09,{Position=vo3+UDim2.fromOffset(0,ViL)})
end
end)
E2n.Activated:Connect(function(...)
if tRG.beforeClick then tRG.beforeClick(E2n)end
JsY(...)
end)
end

function Yox.glide(B56,kps,Y0W,jpY)
aOM(B56,kps,Y0W,jpY,nil,true)
end
function Yox.symbol()
if Yox.edited then return"palette"end
return({Christmas="snow",Halloween="ghost",Easter="egg",Inverse="zap",
Midnight="moon",["Paper Scraps"]="heart"})[Yox.name]or"sparkles"
end
local function bmt(SfV,wpF,ptY,Q0N,SJt,FPx,zeS)
local vbp,qbI=Q0N-wpF,SJt-ptY
local GRt=math.sqrt(vbp*vbp+qbI*qbI)
local wGn=rWo(SfV,(wpF+Q0N-GRt)/2,(ptY+SJt-zeS)/2,GRt,zeS,FPx,zeS/2)
wGn.Rotation=math.deg(math.atan2(qbI,vbp))
end


do
local function sZy()
local OiL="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"
local jIQ,FUt=pcall(function()
return buffer.tostring(game:GetService("EncodingService"):Base64Decode(buffer.fromstring(OiL)))
end)
if jIQ and#FUt==22270 then return FUt end
local Rfq="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local nGU,mAI={},{}
for Xxo=1,64 do nGU[Rfq:byte(Xxo)]=Xxo-1 end
for Odu=1,#OiL,4 do
local cCS,xvE,Mb7,gjW=OiL:byte(Odu,Odu+3)
local CyV=nGU[cCS]*262144+nGU[xvE]*4096+(nGU[Mb7]or 0)*64+(nGU[gjW]or 0)
mAI[#mAI+1]=string.char(math.floor(CyV/65536),math.floor(CyV/256)%256,CyV%256)
end
return table.concat(mAI):sub(1,22270)
end
local function m4A()
local MDl=type(getcustomasset)=="function"and getcustomasset or getsynasset
if type(MDl)~="function"then return end
local VqB="VeesController_Paper_01b503ce5c.png"
local Beh=sZy()
local LdG,nhg=pcall(readfile,VqB)
if not LdG or nhg~=Beh then writefile(VqB,Beh)end
return MDl(VqB)
end
function Yox.loadPaper()
if Yox.paperRequested or not task then return end
Yox.paperRequested=true
task.defer(function()
local SQi,rkw=pcall(m4A)
if SQi and aNY and type(rkw)=="string"and rkw~=""then
Yox.paperImage=rkw
Yox.decorate()
end
end)
end
end

function Yox.drawPaper(z8x)
local cki=rWo(z8x,0,0,155,126)
cki.Name="PaperDrawing"
local Xpu,VDP=dP7("110D13"),dP7("FFFFFF")
local jgV,xLV,UZj=dP7("E64C87"),dP7("FFE38D"),dP7("FFE1AD")
local function FHm(HBG,su3,xRs,xbw,R9R,b49)
return rWo(HBG,su3-xbw/2,xRs-R9R/2,xbw,R9R,b49,math.min(xbw,R9R)/2)
end
local function dHX(ZLe,pcF,U6x,Tj5)
for r0O,sHK in ipairs({-1,1})do
local sjl=pcF+sHK*15
if Tj5 then
bmt(ZLe,sjl+sHK*8,U6x-10,sjl+sHK*10,U6x-15,Xpu,1.5)
bmt(ZLe,sjl+sHK*10,U6x-7,sjl+sHK*13,U6x-11,Xpu,1.5)
rWo(ZLe,sjl-1,U6x-17,2,35,Xpu,1).Rotation=-5
end
FHm(ZLe,sjl,U6x,25,30,Xpu)
FHm(ZLe,sjl,U6x,22,27,VDP)
FHm(ZLe,sjl-sHK*1.4,U6x+0.7,18,23,Xpu)
end
bmt(ZLe,pcF-2.5,U6x+21.5,pcF-0.8,U6x+23,Xpu,1.6)
rWo(ZLe,pcF-1.6,U6x+22.1,3.2,1.75,Xpu,0.8)
bmt(ZLe,pcF+0.8,U6x+23,pcF+2.5,U6x+21.5,Xpu,1.6)
end

local function m5g(OcT,TqQ,EQh,iHE)
for fcP=1,2 do
for yJr,HWg in ipairs(TqQ)do
local Tjj=TqQ[yJr%#TqQ+1]
local kwm,Rtm=HWg[1],HWg[2]
local uWm,Yf7=Tjj[1]-kwm,Tjj[2]-Rtm
local e5K=math.sqrt(uWm*uWm+Yf7*Yf7)
if fcP==1 then
local RrM=HWg[3]or iHE
local jbn,ZKr=kwm+uWm/2-Yf7*RrM/(2*e5K),Rtm+Yf7/2+uWm*RrM/(2*e5K)
rWo(OcT,jbn-e5K/2,ZKr-RrM/2,e5K,RrM,EQh).Rotation=math.deg(math.atan2(Yf7,uWm))
else
bmt(OcT,kwm-uWm/e5K*0.55,Rtm-Yf7/e5K*0.55,Tjj[1]+uWm/e5K*0.55,Tjj[2]+Yf7/e5K*0.55,Xpu,1.7)
end
end
end
end
local N1g=rWo(cki,5,10,84,76)
N1g.Name,N1g.Rotation="Scraps",-10
for DnA,wOl in ipairs({-1,1})do
local YIs=rWo(N1g,0,0,84,76)
local g3T={{2,44,10},{1,25,12},{5,10,11},{10,2,8},{34,18,12},{12,49,8}}
if wOl==1 then
local CLG={}
for XBa=#g3T,1,-1 do table.insert(CLG,{84-g3T[XBa][1],g3T[XBa][2],g3T[(XBa-2)%#g3T+1][3]})end
g3T=CLG
end
rWo(YIs,wOl<0 and 6 or 59,13,19,23,jgV,4)
m5g(YIs,g3T,jgV,10)
bmt(YIs,42+wOl*32,3,42+wOl*22,19,Xpu,1.6)
end
rWo(N1g,16,25,52,42,xLV)
m5g(N1g,{{20,18},{62,18},{78,48},{64,73},{15,73},{5,47}},xLV,18)
dHX(N1g,42,44,true)
local z44=rWo(cki,67,43,84,76)
z44.Name,z44.Rotation="Goob",10

for Kxr=1.6,0,-1.6 do
local CI7=Kxr>0 and Xpu or UZj
for zw7,iiF in ipairs({{42,69,37,10},{47,71,14,8},{34,71,11,7},
{10,49,17,8},{11,55,14,8},{74,50,17,8},{73,55,14,8}})do
FHm(z44,iiF[1],iiF[2],iiF[3]+2*Kxr,iiF[4]+2*Kxr,CI7)
end
rWo(z44,12-Kxr,10-Kxr,60+2*Kxr,55+2*Kxr,CI7,6+Kxr)
FHm(z44,44,10,14+2*Kxr,18+2*Kxr,CI7)
end
FHm(z44,41,21,13,14,Xpu)
FHm(z44,40,20,12,13,UZj)
rWo(z44,34,13,14,8,UZj)
bmt(z44,46,18,50,15,Xpu,1.5)
bmt(z44,50,15,51,10,Xpu,1.5)
bmt(z44,46,18,47,22,Xpu,1.5)
for ulN,xvn in ipairs({-1,1})do
local rji=42+xvn*20
local lRV=xvn<0 and dP7("FF4338")or dP7("583AFF")
FHm(z44,rji,52,10,8,dP7("DCBA80"))
FHm(z44,rji-2,51,2,2,lRV)
FHm(z44,rji+2,51,2,2,lRV)
FHm(z44,rji,54,2,2,lRV)
end
dHX(z44,42,36,false)
return cki
end
Yox.portraits={}
function Yox.decorate()
local ucc=Yox.fixed
Yox.fixed=true
local U2z=Yox.name=="Paper Scraps"
for ztR,fnC in ipairs(Yox.portraits)do
fnC.tv.Visible=not U2z
fnC.paper.Visible=U2z
if U2z and not fnC.badge then
fnC.badge=Yox.drawPaper(fnC.paper)
end
if U2z and Yox.paperImage and not fnC.image then
local Lfc=rQn("ImageLabel",fnC.paper,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
ScaleType=Enum.ScaleType.Fit,Image=Yox.paperImage})
fnC.image=Lfc
local function ak4()
fnC.badge.Visible=not Lfc.IsLoaded
end
Lfc:GetPropertyChangedSignal("IsLoaded"):Connect(ak4)
ak4()
end
end
Yox.fixed=ucc
if U2z then Yox.loadPaper()end
end
local function eYs(AKL,dSh,nRf)
Yox.fixed=true
local noQ=rWo(AKL,dSh,nRf,155,126)
local XUo=rWo(noQ,0,0,155,126)
local SZs,cVX=dP7("BDF47E"),dP7("232C2A")

bmt(XUo,50,40,40,25,GX8,4);bmt(XUo,40,25,47,19,GX8,4);bmt(XUo,47,19,31,7,GX8,4)
bmt(XUo,62,40,70,7,GX8,4)
rWo(XUo,26,2,10,10,B4M,5,2);rWo(XUo,65,2,10,10,B4M,5,2)
local MPg=rWo(XUo,12,35,125,75,dP7("7DAB56"),17,3)
MPg.Rotation=-5
rWo(MPg,0,0,120,70,dP7("C2E98D"),15,2)
rWo(MPg,7,6,104,58,cVX,12,2)
local oZt=rWo(MPg,21,24,19,17,SZs,6);oZt.Rotation=-6
local uVv=rWo(MPg,69,22,19,16,SZs,6);uVv.Rotation=-9
bmt(MPg,19,18,42,21,SZs,3);bmt(MPg,67,17,88,13,SZs,3)
bmt(MPg,47,44,52,49,SZs,3);bmt(MPg,52,49,60,49,SZs,3);bmt(MPg,60,49,68,42,SZs,3)
for JcO=0,2 do bmt(MPg,12+JcO*4,43,10+JcO*4,48,dP7("83AE72"),2)end
for oqJ=0,2 do bmt(MPg,91+oqJ*4,40,89+oqJ*4,45,dP7("83AE72"),2)end

local VDa=rWo(MPg,66,-21,56,28)
VDa.Name="SantaHat"
VDa.Rotation=9
rWo(VDa,5,0,41,26,dP7("E83848"),13,2)
local Q0f=rWo(VDa,32,3,27,14,dP7("AB2037"),7,2)
Q0f.Rotation=34
rWo(VDa,26,2,15,15,dP7("E83848"),7)
bmt(VDa,11,13,15,7,dP7("FF8982"),3)
rWo(VDa,0,18,51,11,B4M,6,2)
rWo(VDa,49,10,15,15,B4M,8,2)
local CKh=rWo(XUo,51,107,16,13,dP7("E83848"),3,2);CKh.Rotation=20
local O0B=rWo(XUo,70,105,16,13,dP7("E83848"),3,2);O0B.Rotation=-22
rWo(XUo,65,108,7,8,dP7("FFD477"),2,1)
local function Mol(pRT)
local U3G=pRT=="startled"or pRT=="hurt"
local Ag8=pRT=="proud"
local OEx=U3G and 24 or(Ag8 and 7 or 17)
aOM(oZt,0.13,{Size=UDim2.fromOffset(U3G and 13 or 19,OEx),Position=UDim2.fromOffset(21,32-OEx/2)})
aOM(uVv,0.13,{Size=UDim2.fromOffset(U3G and 13 or 19,OEx-1),Position=UDim2.fromOffset(69,30-OEx/2)})
aOM(MPg,0.16,{Rotation=U3G and 3 or(Ag8 and-10 or-5)})
end
Yox.fixed=false
Yox.caps[VDa]=true
VDa.Visible=Yox.name=="Christmas"
table.insert(Yox.portraits,{tv=XUo,paper=rWo(noQ,0,0,155,126)})
Yox.decorate()
return noQ,Mol
end

if not aNY then return end
v0B=rQn("ScreenGui",nil,{Name="VeesController",ResetOnSpawn=false,
DisplayOrder=65,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
NCJ.gui=v0B
local gpN=ZOv:FindFirstChild("PlayerGui")
while aNY and not gpN do gpN=ZOv:WaitForChild("PlayerGui",1)end
if not aNY then return end
v0B.Parent=gpN
tRG.prepareFeedback()

SuQ(v0B.Destroying:Connect(function()
if not aNY then return end
NCJ.gui=nil
NCJ.stop()
end))
local function sYf()
if not aNY or(v0B.Parent==gpN and gpN.Parent==ZOv)then return end


task.defer(function()
if aNY and(v0B.Parent~=gpN or gpN.Parent~=ZOv)then NCJ.stop()end
end)
end
SuQ(v0B:GetPropertyChangedSignal("Parent"):Connect(sYf))
SuQ(gpN:GetPropertyChangedSignal("Parent"):Connect(sYf))
local rtG=rQn("Frame",v0B,{Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
local aTO=true
local zp7,G3x=664,581
local MU8=rWo(rtG,0,0,zp7,G3x,GX8,18)
MU8.Name="WindowShadow"
local nNW=rWo(rtG,0,0,zp7,G3x,GK7,18,3)
nNW.Name="Controller"
local Oz6=rQn("UIScale",nNW,{Scale=1})
local phU=rQn("NumberValue",nNW,{Name="OpenAmount",Value=1})
local XWF=true
local bT0=Vector2.zero
local ATP=rQn("NumberValue",nNW,{Value=0})
local EVf,Q6a,XJJ,k7V
local function HRQ()
local LeE=rtG.AbsoluteSize
if LeE.X<1 or LeE.Y<1 then return end
local ffV=zp7+ATP.Value
nNW.Size=UDim2.fromOffset(ffV,G3x)
if tRG.grip then tRG.grip.Position=UDim2.fromOffset(ffV-32,G3x-32)end
local eUt=(tRG.tight or tRG.micro)and 4 or 16
local tKE=math.min(tRG.values.Scale/100,(LeE.X-eUt)/ffV,(LeE.Y-eUt)/G3x)
local Ox4=math.max(0.01,tKE)
local ens=phU.Value
local tx1=math.min(Ox4,48/ffV)
Oz6.Scale=tx1+(Ox4-tx1)*ens
local mRL,fkY=math.max(0,(LeE.X-ffV*Ox4)/2),math.max(0,(LeE.Y-G3x*Ox4)/2)
local Mmf,oTO=math.max(0,mRL-4),math.max(0,fkY-4)
tRG.limitX,tRG.limitY=Mmf,oTO
if not tRG.dragging then
bT0=Vector2.new(Mmf*tRG.values.X/1000,oTO*tRG.values.Y/1000)
end
bT0=Vector2.new(math.clamp(bT0.X,-Mmf,Mmf),math.clamp(bT0.Y,-oTO,oTO))
if k7V then k7V(LeE.Y-fkY-bT0.Y-G3x*Ox4)end

local Rzc,KR8=37-ffV*tx1/2,34-G3x*tx1/2
nNW.Position=UDim2.fromOffset(Rzc+(mRL+bT0.X-Rzc)*ens,KR8+(fkY+bT0.Y-KR8)*ens)
MU8.Visible=ens>0 and tRG.values.Shadow>0
MU8.BackgroundTransparency=1-ens*tRG.values.Shadow/100
MU8.Position=nNW.Position+UDim2.fromOffset(0,math.round(4*ens))
MU8.Size=UDim2.fromOffset(ffV*Oz6.Scale,G3x*Oz6.Scale)
if tRG.alertGuard then tRG.layoutAlerts()end


if Q6a then

local Tnw=LeE.Y-(rfQ.TrueAFK and 122 or 80)
local lSx=math.max(0.01,math.min(0.8,(LeE.X-78)/266,(Tnw-8)/280))
local WiY=LeE.X-8-266*lSx
local v2V=math.clamp(LeE.Y*0.45-140*lSx,8,math.max(8,Tnw-280*lSx))
local F2e,xHX=mRL+bT0.X+zp7*Ox4,fkY+bT0.Y+(G3x-280)*Ox4/2
Q6a.Scale=lSx+(Ox4-lSx)*ens
EVf.Position=UDim2.fromOffset(WiY+(F2e-WiY)*ens,v2V+(xHX-v2V)*ens)
end
end
SuQ(phU.Changed:Connect(HRQ))
SuQ(ATP.Changed:Connect(HRQ))
local VX6={}


do
local tb4,ol0,fHO
local bkH=-math.huge
local function Lxf()
if tb4 then tb4:Destroy();tb4=nil end
end
function tRG.refreshBlur()
local N5q=tRG.values.Blur
if not aNY or N5q==0 or not XWF or rfQ.TrueAFK then
if tb4 then Lxf()end
return
end
if ol0 or(tb4 and tb4.Parent and tb4.Size==N5q)then return end
local vhg=pcall(function()
if tb4 and not tb4.Parent then Lxf()end
if not tb4 then
tb4=Instance.new("BlurEffect")
tb4.Name="VeeMenuBlur"
end
tb4.Size=N5q
tb4.Parent=game:GetService("Lighting")
end)
if not vhg then
ol0=true
Lxf()
DYk("Interface","Background blur is unavailable here.")
end
end
function tRG.chime(YIK)
local sxG=tRG.values.Chime
if not aNY or sxG==0 or fHO then return end
local TKs=os.clock()
if not YIK and TKs-bkH<1.25 then return end
bkH=TKs
local sKh
local EW8=pcall(function()
sKh=Instance.new("Sound")
sKh.SoundId="rbxasset://sounds/volume_slider.ogg"
sKh.Volume=sxG/100
game:GetService("SoundService"):PlayLocalSound(sKh)
end)
if sKh then sKh:Destroy()end
if not EW8 then
fHO=true
DYk("Interface","Alert sounds are unavailable here.")
end
end
function tRG.refreshEffects(uUf)
if not uUf or uUf=="Blur"then ol0=nil;tRG.refreshBlur()end
if not uUf or uUf=="Chime"then fHO=nil end
end
tRG.clearBlur=Lxf
table.insert(VX6,tRG.refreshBlur)
end
local function lRk()
if tRG.manual then tRG.manual.reconcile()end
for RW3,UCn in ipairs(VX6)do UCn()end
end
local klq,T8q
tRG.keyButtons={}
function tRG.cancelBinding()
if T8q then T8q=nil;lRk()end
end


function tRG.onScreen(Hsv)
local eV6,e2I=Hsv.AbsolutePosition,Hsv.AbsoluteSize
local zsn=Hsv
while zsn and zsn~=v0B do
if not zsn.Visible or not zsn.Interactable then return false end
if zsn:IsA("ScrollingFrame")then
local bMi,DiL=zsn.AbsolutePosition,zsn.AbsoluteSize
if eV6.Y+e2I.Y<=bMi.Y or eV6.Y>=bMi.Y+DiL.Y or eV6.X+e2I.X<=bMi.X or eV6.X>=bMi.X+DiL.X then return false end
end
zsn=zsn.Parent
end
return zsn~=nil
end
function tRG.beforeClick(QBi)
if tRG.manual and tRG.manual.capture and QBi.Name~="Manual_Assign key"then
tRG.manual.capture=nil;tRG.manual.paint()
end
tRG.blurred=false
if klq or tRG.dragging or tRG.resize then tRG.endGesture()end
if tRG.hint then tRG.hint(nil,false)end
if T8q and not tRG.keyButtons[QBi]then
T8q=nil
lRk()
end
end
local function X6U()
HRQ()
nNW.Visible=XWF
end
SuQ(rtG:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if tRG.redraw then tRG.redraw()else HRQ()end
end));HRQ()
local fnt=rWo(nNW,0,0,zp7,71,dP7("A32139"),17)
local Ynl=rWo(fnt,0,52,zp7,19,dP7("A32139"))
Yox.headerParts={[fnt]=true,[Ynl]=true}
local GyW=rWo(fnt,0,69,zp7,3,GX8)

local Lq9=rWo(fnt,0,0,0,69)
Lq9.Name="TitleDragArea"
Lq9.Size=UDim2.new(1,-390,0,69)
Lq9.Active=true
Lq9.ZIndex=2
local rxC,ZaN,XXu
Lq9.InputBegan:Connect(function(VOt)
if tRG.gestureBusy()then return end
if VOt.UserInputType==Enum.UserInputType.MouseButton1 or VOt.UserInputType==Enum.UserInputType.Touch then
tRG.cancelBinding()
rxC,ZaN,XXu=VOt,Vector2.new(VOt.Position.X,VOt.Position.Y),bT0
tRG.dragging=true
end
end)

function tRG.endGesture()
klq=nil
if tRG.dragging then
if tRG.limitX>0 then tRG.values.X=math.round(1000*bT0.X/tRG.limitX)end
if tRG.limitY>0 then tRG.values.Y=math.round(1000*bT0.Y/tRG.limitY)end
end
if tRG.dragging or tRG.resize then tRG.save()end
tRG.dragging,tRG.resize,rxC=false,nil,nil
end
function tRG.gestureBusy()
local SsV=rxC or(klq and klq.input)or(tRG.resize and tRG.resize.input)
if not SsV then return false end
if SsV.UserInputState==Enum.UserInputState.Cancel or SsV.UserInputState==Enum.UserInputState.End then
tRG.endGesture()
return false
end
return true
end
do
local la6=rWo(nNW,0,0,32,32,nil,0,0,"TextButton")
tRG.grip=la6
la6.Name="ResizeWindow"
la6.ZIndex=9
la6.Selectable=false
bmt(la6,16,28,28,16,oiq,2)
bmt(la6,22,28,28,22,oiq,2)
la6.InputBegan:Connect(function(FAt)
if FAt.UserInputType~=Enum.UserInputType.Touch and FAt.UserInputType~=Enum.UserInputType.MouseButton1 then return end
if tRG.gestureBusy()then return end
tRG.cancelBinding()
tRG.resize={input=FAt,x=FAt.Position.X,y=FAt.Position.Y,start=Oz6.Scale}
end)
end
local Eqi=rWo(fnt,17,12,48,45,MTV,12,2)
jX2(Eqi,"tv",9,7,30,GX8)
local nzV=osb(fnt,"Vee's Controller",78,6,375,37,31,B4M,SdF)
local rtj=osb(fnt,"DANDY’S WORLD",79,43,350,15,13,dP7("FFE1A2"),K8C)
local CWm=rWo(fnt,635,19,101,32,GX8,14,0,"TextButton")
local KDn=rWo(CWm,8,11,9,9,GIe,5)
local sY8=osb(CWm,"STANDBY",19,2,78,28,13,B4M,GVd,Enum.TextXAlignment.Center)
sY8.TextScaled=true
rQn("UITextSizeConstraint",sY8,{MinTextSize=9,MaxTextSize=13})
local jxs={FULL="Full Support",PARTIAL="Partial Support",["GUI ONLY"]="UI only",ERROR="Support Error"}
CWm.Name="SupportBadge"
p75(CWm,function()
local zhr,zm0=NCJ.supportStatus()
DYk("Executor · "..jxs[zhr],zm0)
end)
local jL9=rWo(fnt,790,17,38,36,pr6,10,2,"TextButton")
tRG.hintNames[jL9]="Minimize"
tRG.hintNames[CWm]="Support details"
jX2(jL9,"minus",8,7,22,GX8)
local kLj=rWo(rtG,12,12,50,44,MTV,12,2,"TextButton")
jX2(kLj,"tv",12,8,26,GX8)
local AG3=rWo(kLj,36,6,8,8,GIe,4,1)
kLj.Visible=false
function tRG.cancelDialogs()
if tRG.closeModeMenu then tRG.closeModeMenu()end
if tRG.hint then tRG.hint(nil,false)end
if tRG.cancelSearch then tRG.cancelSearch()end
if NCJ.cancelProfile then NCJ.cancelProfile()end
end
local function viL(HR0)
local bhF=AB3:GetFocusedTextBox()
if bhF and bhF:IsDescendantOf(HR0)then bhF:ReleaseFocus(false)end
end
local va2
local function lUs(VHz)
if not rtG.Visible or not rtG.Interactable then return end
if type(VHz)~="boolean"then VHz=not XWF end
if XWF==VHz then return end
if not VHz then
if Yox.close then Yox.close(true)end
tRG.cancelDialogs()
end
XWF=VHz
if tRG.manual then tRG.manual.visibility(VHz)end
tRG.refreshBlur()
if tRG.arrangeAlerts then tRG.arrangeAlerts()end
if Yox.motion then Yox.motion()end
if XJJ then XJJ()end
if not VHz then viL(nNW)end
tRG.endGesture()
klq,T8q=nil,nil
kLj.Visible=not VHz
kLj.ZIndex=2
nNW.Visible=true
nNW.Interactable=VHz
if VHz then
tRG.refocus(kLj,tRG.menuReturn or jL9)
tRG.menuReturn=nil
else
tRG.menuReturn=tRG.refocus(nNW,kLj)
end
if va2 then va2()end
aOM(phU,VHz and 0.27 or 0.21,{Value=VHz and 1 or 0},X6U,
VHz and Enum.EasingDirection.Out or Enum.EasingDirection.In)
if not VHz and tRG.savePalette then tRG.savePalette()end
end
p75(jL9,function()lUs(false)end);p75(kLj,function()lUs(true)end)
GNO.DandyHubMenu=lUs

nNW.ClipsDescendants=true
local mZd=rQn("ScrollingFrame",nNW,{Name="Channels",Position=UDim2.fromOffset(0,73),
Size=UDim2.fromOffset(184,443),BackgroundTransparency=0,BackgroundColor3=GX8,BorderSizePixel=0,
Active=true,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,
ScrollBarThickness=4,ScrollBarImageColor3=oiq,ScrollBarImageTransparency=0.25,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,516)})
Yox.set(mZd,"BackgroundColor3",GK7)
local pm3=rWo(nNW,184,73,2,443,GX8)
pm3.Name="ChannelsEdge"
local l6Q=rWo(nNW,0,0,0,0)
local CfS,GD5,jh2={},{},{}
local AcW={
{"Farm","tv",MTV},{"Tuning","sliders-horizontal",pr6},{"Assist","zap",GIe},
{"Visuals","eye",RrQ},{"Twisteds","ghost",gSF},{"Trinkets","gem",GIe},
{"Manual","keyboard",MTV},{"Find","search",RrQ},{"Interface","palette",MTV},{"Settings","settings",cWl},
}


do
local XWC=rWo(nNW,0,0,171,31,GX8,7,1)
XWC.Name="ControlHint"
XWC.Visible,XWC.ZIndex=false,22
local ubX=osb(XWC,"",7,0,157,31,14,B4M,GVd,Enum.TextXAlignment.Center)
ubX.TextScaled=true
tRG.fit[ubX]=rQn("UITextSizeConstraint",ubX,{MinTextSize=11,MaxTextSize=15})
local G33
function tRG.hint(Pf9,lcJ)
if not lcJ then
if not Pf9 or Pf9==G33 then XWC.Visible=false;G33=nil end
return
end
local X9x=tRG.hintNames[Pf9]
if Yox.editorOpen and tRG.editor and not Pf9:IsDescendantOf(tRG.editor.layer)then return end
if not X9x or not tRG.values.Hints or not XWF or not rtG.Interactable then return end
if Pf9.Parent==mZd and(not tRG.compact or aTO or Yox.editorOpen)then return end
local IPr=Pf9
while IPr and IPr~=nNW do
if not IPr.Visible or not IPr.Interactable then return end
IPr=IPr.Parent
end
if not IPr then return end
local nQT=math.max(0.01,Oz6.Scale)
local hKD=(Pf9.AbsolutePosition-nNW.AbsolutePosition)
local PY9=Pf9.AbsoluteSize
local VWy,AnP=hKD.X/nQT,hKD.Y/nQT
if Pf9.Parent==mZd then
VWy,AnP=VWy+PY9.X/nQT+5,AnP+(PY9.Y/nQT-31)*0.5
else
VWy=VWy+PY9.X/(nQT*2)-85
AnP=AnP>=42 and AnP-36 or AnP+PY9.Y/nQT+5
end
G33=Pf9
ubX.Text=X9x
XWC.Position=UDim2.fromOffset(math.clamp(VWy,4,zp7-175),math.clamp(AnP,4,G3x-35))
XWC.Visible=true
end
SuQ(lPN:GetPropertyChangedSignal("SelectedObject"):Connect(function()
tRG.hint(nil,false)
local j6O=lPN.SelectedObject
if j6O and tRG.hintNames[j6O]then tRG.hint(j6O,true)end
end))
end
local WN2
function tRG.location()
local lLo="DANDY’S WORLD"
if tRG.modeCaption then

local YvK=tRG.micro and not aTO and WN2 and("· "..WN2)or"Advanced"
if tRG.modeCaption.Text~=YvK then tRG.modeCaption.Text=YvK end
end
if not aTO and WN2 and not Yox.editorOpen then
if tRG.compact then
lLo=tRG.tight and WN2:upper()or lLo.." / "..WN2:upper()
elseif rtj.Size.X.Offset>=250 then
lLo..="  /  BROADCAST DESK"
end
end
rtj.Text=lLo
end
local function VSw(K8H)
if WN2==K8H then return end
if tRG.destination then tRG.destination.Visible=false end
local JD6=WN2
if JD6 then
viL(CfS[JD6])
tRG.cancelDialogs()
end
klq=nil
if T8q then T8q=nil;lRk()end
WN2=K8H
if tRG.manual then tRG.manual.page(K8H)end
if not aTO then
tRG.lastPage=K8H
if JD6 then tRG.saveControls()end
end
tRG.location()
if Yox.motion then Yox.motion()end
if K8H=="Find"and tRG.enterSearch then tRG.enterSearch()end
if tRG.revealTab then tRG.revealTab()end
if XJJ then XJJ()end
local cUe=UDim2.fromOffset(13,83)
local Z34=JD6 and jh2[K8H].index<jh2[JD6].index and-1 or 1
for CYP,I4Y in pairs(GD5)do
local YBZ=CYP==K8H
if JD6 and CYP~=JD6 and not YBZ then
if I4Y.Visible then I4Y.Visible=false end
continue
end
local cI8=jh2[CYP]
cI8.mark.Visible=YBZ
Yox.set(cI8.button,"BackgroundColor3",YBZ and cI8.color or dvE)
Yox.set(cI8.title,"TextColor3",YBZ and GX8 or B4M)
if YBZ then Yox.set(cI8.mark,"BackgroundColor3",GX8)end
cI8.active.Visible=YBZ
cI8.idle.Visible=not YBZ
I4Y.Interactable=YBZ
if YBZ then
if not I4Y.Visible and JD6 then
I4Y.Position=cUe+UDim2.fromOffset(Z34*18,0)
I4Y.GroupTransparency=1
end
I4Y.ZIndex=2
I4Y.Visible=true
aOM(I4Y,JD6 and 0.19 or 0,{Position=cUe,GroupTransparency=0})
elseif JD6==CYP then
I4Y.ZIndex=1
aOM(I4Y,0.13,{Position=cUe+UDim2.fromOffset(-Z34*12,0),GroupTransparency=1},function()
if WN2~=CYP then I4Y.Visible=false end
end)
else
I4Y.Visible=false
end
end
end
local y3B={[4]=true,[7]=true}
local function O65(zMJ)
local R1K=0
if zMJ>=4 then R1K+=14 end
if zMJ>=7 then R1K+=14 end
return 12+(zMJ-1)*44+R1K
end
local rhD={}
for kAq,Zk1 in ipairs(AcW)do
local wIb,p5X,cNh=Zk1[1],Zk1[2],Zk1[3]
local Tps=O65(kAq)
if y3B[kAq]then
local Kwu=rWo(mZd,18,Tps-11,148,2,s0y,1)
Kwu.Name="SidebarSplit"..kAq
rhD[#rhD+1]={bar=Kwu,index=kAq}
end
local B1y=rWo(mZd,14,Tps,154,38,dvE,9,0,"TextButton")
B1y.Name=wIb
local Wc5=rWo(B1y,10,9,20,20)
tRG.hintNames[B1y]=wIb
local dO8=jX2(Wc5,p5X,0,0,20,cNh,dvE)
local Jys=jX2(Wc5,p5X,0,0,20,GX8,cNh)
local Jvy=osb(B1y,wIb,39,0,101,38,16,B4M,GVd)
local Dl1=rWo(B1y,143,10,3,18,GX8,2)
tRG.symbols[Dl1]=B1y
jh2[wIb]={button=B1y,title=Jvy,index=kAq,mark=Dl1,icon=Wc5,idle=dO8,active=Jys,color=cNh}

local KPc=rWo(l6Q,13,83,638,489,nil,0,0,"CanvasGroup")
KPc.Name,KPc.Visible=wIb.."Channel",false
GD5[wIb]=KPc
CfS[wIb]=rWo(KPc,4,4,630,415)
p75(B1y,function()VSw(wIb)end)
end
local olw=osb(mZd,"[K] Hide menu",14,O65(#AcW)+46,154,24,12,oiq,K8C,Enum.TextXAlignment.Center)
olw.BackgroundTransparency=0
Yox.set(olw,"BackgroundColor3",GK7)
Yox.set(olw,"TextColor3",oiq)


function tRG.revealTab()
if not WN2 or aTO then return end
local Pr1=jh2[WN2].button.Position.Y.Offset
local vVB=mZd.CanvasPosition.Y
local lIT=mZd.Size.Y.Offset
if Pr1<vVB+4 or Pr1+41>vVB+lIT then
mZd.CanvasPosition=Vector2.new(0,math.max(0,Pr1-math.floor(lIT/2)))
end
end
local function gBg(da8,Jd3,mow,ofm,hHD,rAr,Isy,Zq9)
local Mh1=rWo(da8,Jd3,mow,ofm,hHD,dvE,13,2)
jX2(Mh1,Isy,14,12,20,Zq9);osb(Mh1,rAr,42,6,ofm-55,32,21,B4M,SdF)
rWo(Mh1,12,43,ofm-24,2,GX8)
local VFZ=rQn("ScrollingFrame",Mh1,{Position=UDim2.fromOffset(9,52),Size=UDim2.fromOffset(ofm-18,hHD-60),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=oiq,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0)})
local ZhO={body=VFZ,w=ofm-25,y=0,box=Mh1,baseHeight=hHD,title=rAr}
ZhO.slots={}
for pm8,boZ in pairs(CfS)do
if da8==boZ then ZhO.page=pm8 end
end
ZhO.page=ZhO.page or"Farm"
ZhO.dense=ZhO.page~="Manual"and ZhO.page~="Twisteds"and ZhO.page~="Find"and ZhO.page~="Interface"and rAr~="Profiles"
tRG.panels[Mh1]=ZhO
return ZhO
end
local function e32(SqT,Nab,ijV,ZWo)
local W7Z=rWo(SqT.body,1,SqT.y+1,SqT.w-1,Nab,ijV,7,0,ZWo)
if SqT.dense then table.insert(SqT.slots,W7Z)end
SqT.y+=Nab+(SqT.gap or 6);SqT.body.CanvasSize=UDim2.fromOffset(0,SqT.y)
return W7Z
end
tRG.help={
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
function tRG.register(cGY,TF5,Zng,C8U,PO7,NEP,toH)
local erN=NEP and NEP.title or cGY.title
local XA4={key=C8U,title=Zng,page=cGY.page,row=TF5,list=cGY,section=erN,pref=NEP}
XA4.help=PO7 or tRG.help[C8U]or("Open "..cGY.page.." to adjust this setting.")
XA4.match=(Zng.." "..C8U.." "..cGY.page.." "..erN):lower()
XA4.compact=XA4.match:gsub("%s+","")
XA4.suffix=toH
if C8U=="autokey"or C8U=="menukey"then XA4.match..=" keybind keyboard shortcut"end
table.insert(tRG.index,XA4)
tRG.known[C8U]=true
end
local function nxf(mU9)
if mU9 and not NCJ.support.key then
DYk("Keyboard unavailable","This executor cannot drive the character.")
return
end
rfQ.Autoplay=mU9
NCJ.checkContext()
end
local function cGF(FgB)
rfQ[FgB]=not rfQ[FgB]
tRG.saveControls()
if FgB=="SprintBoost"then
if not rfQ.SprintBoost then NCJ.resetBoost()end
kbR.syncStamina()
end
lRk()
end
local function ocV(wSm,IhM,mSh,IUu)
local RXd=wSm.toggleHeight or 36
local O6v=e32(wSm,RXd,s0y,"TextButton")
tRG.register(wSm,O6v,IhM,mSh,IUu)
if IUu then
osb(O6v,IhM,11,5,137,25,17,B4M,GVd)
osb(O6v,IUu,11,32,wSm.w-20,23,14,oiq,GVd)
else
osb(O6v,IhM,10,0,wSm.w-62,RXd,15)
end
local TAK=rWo(O6v,wSm.w-45,IUu and 9 or(RXd-18)/2,34,18,GX8,9,1)
local dLc=rWo(TAK,3,3,12,12,oiq,6)
tRG.symbols[TAK]=O6v
tRG.symbols[dLc]=TAK
local JdP
table.insert(VX6,function()
local m1m=rfQ[mSh]
if m1m==JdP then return end
local mOv=JdP~=nil and XWF and 0.15 or 0
JdP=m1m
aOM(TAK,mOv,{BackgroundColor3=m1m and MTV or GX8})
aOM(dLc,mOv,{BackgroundColor3=m1m and GX8 or oiq,Position=UDim2.fromOffset(m1m and 19 or 3,3)})
end)
p75(O6v,function()cGF(mSh)end)
return O6v
end

local pQE={autokey=Enum.KeyCode.P,menukey=Enum.KeyCode.K}
local lxy=CfS.Farm
local QJe=rWo(lxy,0,0,630,141,dP7("C8EEDC"),15,2)

for Tmh=0,9 do
for ALH=0,5 do
local JP2=Tmh<4 and 2 or 3
rWo(QJe,371+Tmh*24+(ALH%2)*7,10+ALH*23,JP2,JP2,dP7("8BC9B0"),2)
end
end
do
local A3R,mIj=jX2(QJe,Yox.symbol(),427,30,28,dP7("347059"))
local GeO,qiY=jX2(QJe,"sparkle",597,95,18,dP7("347059"))
tRG.heroLeft,tRG.heroRight=A3R,GeO
local MxR={}
local N5r
local function dZv()
for eQJ,EKw in ipairs(MxR)do EKw:Cancel()end
table.clear(MxR)
A3R.Position,A3R.Rotation=UDim2.fromOffset(427,30),0
GeO.Position,GeO.Rotation=UDim2.fromOffset(597,95),0
end
local function NoK(LvN,Zxt,YPR,yug,JuS)
local sq6=XCi:Create(LvN,TweenInfo.new(JuS*100/tRG.values.Speed,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
{Position=UDim2.fromOffset(Zxt,YPR),Rotation=yug})
table.insert(MxR,sq6)
sq6:Play()
end
function Yox.motion()
local ZdN=Yox.symbol()
if ZdN~=N5r then
dZv()
N5r=ZdN
mIj(ZdN)
qiY(ZdN=="heart"and"heart"or ZdN=="snow"and"snow"or"sparkle")
end
local eZj=aNY and A3R.Visible and XWF and WN2=="Farm"and l6Q.Visible and not rfQ.TrueAFK and not tRG.reduced()
if eZj and#MxR==0 then
NoK(A3R,430,ZdN=="snow"and 41 or 22,ZdN=="snow"and 58 or-14,1.65)
NoK(GeO,594,102,24,1.28)
elseif not eZj and#MxR>0 then dZv()end
end
NCJ.stopThemeMotion=dZv
table.insert(VX6,Yox.motion)
end
local Qa8,USb=eYs(QJe,450,5)
local brj=rWo(QJe,17,9,63,21,dP7("17483B"),7)
jX2(brj,"mic",6,3,15,MTV)
osb(brj,"CUE",26,0,34,21,14,B4M,K8C)
local k4Q=osb(QJe,"Standby",234,9,180,21,15,dP7("17483B"),GVd)

local function GpR(mdt,rB7,QLX,brO)
local qUy=rWo(mdt,rB7,QLX,12,12)
bmt(qUy,2,4,6,8,brO,1.8)
bmt(qUy,6,8,10,4,brO,1.8)
return qUy
end
local function jVh(m3K,aY4,E5L,Yu7)
local N54=rWo(m3K,aY4,E5L,14,14)
bmt(N54,2,8,5.5,11.5,Yu7,2)
bmt(N54,5.5,11.5,12,3.5,Yu7,2)
return N54
end
local EY2={
{id="Extractor",label="Extractor",color=MTV,desc="Mainly machines, light gifting"},
{id="Distractor",label="Distractor",color=pr6,desc="Pull & kite Twisteds off team"},
{id="Survivalist",label="Survivalist",color=GIe,desc="Survive, mainly gifts + safe gens"},
{id="AbsoluteGrind",label="ABSOLUTE GRIND",color=gSF,desc="Solo max Ichor/min · speed & capsules"},
}
local function r31(x0s)
for Xlb,DsG in ipairs(EY2)do if DsG.id==x0s then return DsG end end
return EY2[1]
end
local YHL=rWo(nNW,0,0,0,0,nil,0,0,"TextButton")
YHL.Name="PlayModeBackdrop"
YHL.Size=UDim2.fromScale(1,1)
YHL.Visible=false
YHL.ZIndex=29
local mTs=8+#EY2*45+4
local ggc=rWo(nNW,0,0,234,mTs,GX8,12,2,"CanvasGroup")
ggc.Name="PlayModeMenu"
ggc.Visible=false
ggc.GroupTransparency=1
ggc.ZIndex=30
local u5a={}
local H3A,PoE,Mhk=false,nil,0
local function EWA(Dwq)
if not H3A and not ggc.Visible then return end
H3A=false
YHL.Visible=false
local YQb=(Dwq or tRG.reduced())and 0 or 0.13
if PoE then
aOM(PoE,YQb,{Rotation=0})
PoE=nil
end
if YQb==0 then
ggc.GroupTransparency=1
ggc.Visible=false
else
aOM(ggc,YQb,{GroupTransparency=1,Position=UDim2.fromOffset(ggc.Position.X.Offset,Mhk-6)},function()
if not H3A then ggc.Visible=false end
end,Enum.EasingDirection.In)
end
end
tRG.closeModeMenu=EWA
p75(YHL,function()EWA(false)end)
local function k53(uu9,E4Q)
if H3A and ggc:GetAttribute("Anchor")==uu9.Name then
EWA(false)
return
end
if PoE and PoE~=E4Q then
aOM(PoE,tRG.reduced()and 0 or 0.12,{Rotation=0})
end
local eEs=math.max(0.01,Oz6.Scale)
local DH6=(uu9.AbsolutePosition-nNW.AbsolutePosition)/eEs
local vYU=uu9.AbsoluteSize/eEs

local abp=math.clamp(DH6.X,8,math.max(8,zp7-242))
local uvp=DH6.Y+vYU.Y+6
local Czu=false
if uvp+mTs>G3x-8 then
uvp=math.max(8,DH6.Y-(mTs+6))
Czu=true
end
H3A=true
PoE=E4Q
Mhk=uvp
ggc:SetAttribute("Anchor",uu9.Name)
YHL.Visible=true
ggc.Visible=true
local Jh0=tRG.reduced()and 0 or 0.18
if Jh0==0 then
ggc.Position=UDim2.fromOffset(abp,uvp)
ggc.GroupTransparency=0
if E4Q then E4Q.Rotation=180 end
else
ggc.Position=UDim2.fromOffset(abp,uvp+(Czu and 8 or-8))
ggc.GroupTransparency=1
aOM(ggc,Jh0,{Position=UDim2.fromOffset(abp,uvp),GroupTransparency=0},nil,Enum.EasingDirection.Out)
if E4Q then aOM(E4Q,Jh0,{Rotation=180},nil,Enum.EasingDirection.Out)end
end
end
for W5Q,T0p in ipairs(EY2)do
local h2a=rWo(ggc,8,8+(W5Q-1)*45,218,41,dvE,8,1,"TextButton")
h2a.Name="ModeOpt_"..T0p.id
h2a.ZIndex=31
local eDC=rWo(h2a,10,15,10,10,T0p.color,5)
eDC.ZIndex=32
local zpt=osb(h2a,T0p.label or T0p.id,28,3,156,19,14,B4M,GVd)
zpt.ZIndex=32
local HCt=osb(h2a,T0p.desc,28,21,178,16,11,oiq,GVd)
HCt.ZIndex=32
local rUO=jVh(h2a,194,14,T0p.color)
rUO.ZIndex=32
for IDG,vbl in ipairs(rUO:GetChildren())do if vbl:IsA("GuiObject")then vbl.ZIndex=32 end end
u5a[T0p.id]={btn=h2a,check=rUO,color=T0p.color}
h2a.MouseEnter:Connect(function()
if rfQ.PlayMode~=T0p.id then aOM(h2a,tRG.reduced()and 0 or 0.1,{BackgroundColor3=s0y})end
end)
h2a.MouseLeave:Connect(function()
if rfQ.PlayMode~=T0p.id then aOM(h2a,tRG.reduced()and 0 or 0.1,{BackgroundColor3=dvE})end
end)
p75(h2a,function()
rfQ.PlayMode=T0p.id
tRG.saveControls()
EWA(false)
lRk()
end)
end
local Hfs=rWo(QJe,86,9,140,21,dP7("17483B"),7,0,"TextButton")
Hfs.Name="HeroPlayMode"
local fvM=rWo(Hfs,8,7,7,7,MTV,4)
local OM3=osb(Hfs,"Extractor",20,0,100,21,12,B4M,GVd)
OM3.TextScaled=true
rQn("UITextSizeConstraint",OM3,{MinTextSize=8,MaxTextSize=12})
local yJj=GpR(Hfs,122,5,oiq)
tRG.hintNames[Hfs]="Autoplay mode"
p75(Hfs,function()k53(Hfs,yJj)end)
tRG.heroModeBtn=Hfs
local r9m=osb(QJe,"Farm paused",16,30,405,48,41,GX8,SdF)
local lgf=rWo(QJe,18,86,164,42,GX8,9,1,"TextButton")
local PUe,Zs7=jX2(lgf,"play",10,12,17,MTV)
local uPF=osb(lgf,"Start farm",34,4,85,33,16,B4M)
uPF.TextScaled=true
rQn("UITextSizeConstraint",uPF,{MinTextSize=11,MaxTextSize=16})
local OL4=osb(lgf,"[P]",122,4,36,33,14,oiq,K8C,Enum.TextXAlignment.Center)

local Kjw
do
tRG.decisionHost=rWo(QJe,198,86,245,42)
local VKV=osb(tRG.decisionHost,"Detecting Toon…",0,10,245,22,17,GX8,GVd)
local mnW=osb(tRG.decisionHost,"",0,22,245,18,14,dP7("17483B"),GVd)
tRG.decision={VKV,mnW}
for GUp,Khp in ipairs({{VKV,17},{mnW,14},{OL4,14}})do
Khp[1].TextScaled=true
rQn("UITextSizeConstraint",Khp[1],{MinTextSize=8,MaxTextSize=Khp[2]})
end
mnW.Visible=false
local function yY9(mlu,zbU,VoG)
mlu.Text=zbU
mlu.Visible=true
aOM(mlu,0,{TextTransparency=1,Position=UDim2.fromOffset(0,VoG+4)})
aOM(mlu,0.22,{TextTransparency=0,Position=UDim2.fromOffset(0,VoG)})
end
local EoU,gUZ
Kjw=function(H0f,whV)
if EoU==H0f and gUZ==whV then return end
local a5T=whV==""and 10 or 0
if EoU~=H0f then
yY9(VKV,H0f,a5T)
elseif(gUZ=="")~=(whV=="")then
aOM(VKV,0.22,{Position=UDim2.fromOffset(0,a5T),TextTransparency=0})
end
if whV~=""and(gUZ~=whV or EoU~=H0f)then
yY9(mnW,whV,22)
elseif whV==""and mnW.Visible then
aOM(mnW,0.12,{TextTransparency=1},function()mnW.Visible=false end)
end
EoU,gUZ=H0f,whV
end
end
p75(lgf,function()nxf(not rfQ.Autoplay);lRk()end)
local x3N
function tRG.shortKey(HMA)
local x8b=HMA.Name
if x8b:sub(1,6)=="Keypad"then
for uJE,aKv in ipairs({"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"})do
if x8b=="Keypad"..aKv then return"Num"..(uJE-1)end
end
end
local dGQ=({LeftControl="LCtrl",RightControl="RCtrl",RightShift="RShft",LeftShift="LShft",
CapsLock="Caps",PageUp="PgUp",PageDown="PgDn",BackSlash="\\",Backquote="`",Semicolon=";",
LeftBracket="[",RightBracket="]",Period=".",Comma=",",Equals="=",Minus="-",Slash="/"})[x8b]
return dGQ or(#x8b>5 and x8b:sub(1,4).."…"or x8b)
end
table.insert(VX6,function()
if rfQ.Autoplay~=x3N then
if x3N~=nil and XWF and WN2=="Farm"and not tRG.reduced()then
aOM(Qa8,0.10,{Rotation=rfQ.Autoplay and-5 or 3},function()
aOM(Qa8,0.19,{Rotation=0})
end)
end
Yox.set(AG3,"BackgroundColor3",rfQ.Autoplay and MTV or GIe)
x3N=rfQ.Autoplay
r9m.Text=rfQ.Autoplay and"Farm running"or"Farm paused"
uPF.Text=rfQ.Autoplay and"Stop farm"or"Start farm"
Zs7(rfQ.Autoplay and"square"or"play")
end
local y72=NCJ.supportStatus()
if tRG.level~=y72 then
tRG.level=y72
sY8.Text=jxs[y72]or y72
local lPL=y72=="FULL"and MTV or(y72=="PARTIAL"and GIe or pr6)
Yox.set(KDn,"BackgroundColor3",lPL)
end
if tRG.menuKey~=pQE.menukey or tRG.farmKey~=pQE.autokey then
tRG.menuKey,tRG.farmKey=pQE.menukey,pQE.autokey
olw.Text="["..tRG.shortKey(pQE.menukey).."] Hide menu"
OL4.Text="["..tRG.shortKey(pQE.autokey).."]"
end
end)

local Ozb={
{depth=1,label="Low",budget=6,color=oiq,desc="Depth 1 · Live only"},
{depth=2,label="Medium",budget=10,color=RrQ,desc="Depth 2 · 0.85s lookahead"},
{depth=3,label="High",budget=14,color=MTV,desc="Depth 3 · 1.25s + handoff"},
{depth=4,label="Ultra",budget=20,color=GIe,desc="Depth 4 · 1.65s deep"},
}
local aa4=rWo(lxy,0,155,630,54,dvE,12,2)
aa4.Name="ThinkEffortBar"
local USm=aa4:FindFirstChildOfClass("UIStroke")

local gVZ=rWo(aa4,0,0,630,54,nil,12,0)
gVZ.ClipsDescendants=true
gVZ.ZIndex=1
local MIO=Instance.new("Frame")
MIO.Name="UltraSweep"
MIO.BorderSizePixel=0
MIO.BackgroundColor3=dP7("FFE999")
MIO.BackgroundTransparency=1
MIO.Size=UDim2.new(0,170,1,24)
MIO.Position=UDim2.new(0,-190,0,-12)
MIO.Rotation=16
MIO.ZIndex=1
MIO.Parent=gVZ
local jMh=Instance.new("UIGradient")
jMh.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.45,0.72),
NumberSequenceKeypoint.new(0.55,0.62),
NumberSequenceKeypoint.new(1,1),
})
jMh.Parent=MIO

local i9U=jX2(aa4,"cpu",16,11,16,MTV)
i9U.ZIndex=2
local Y4F=osb(aa4,"Thinking effort",38,7,112,22,14,B4M,GVd)
Y4F.ZIndex=2
local vxm=osb(aa4,"Depth 3 · 1.25s + handoff",148,7,260,22,12,oiq,GVd)
vxm.ZIndex=2
local rlU=rWo(aa4,502,7,112,22,dP7("17483B"),7,0)
rlU.ZIndex=2
local Eru=rQn("UIScale",rlU,{Scale=1})
local MVt=rWo(rlU,9,7,8,8,MTV,4)
MVt.ZIndex=3
local BDE=osb(rlU,"High · 14ms",22,0,84,22,12,B4M,K8C)
BDE.ZIndex=3

local jUw=598
local K1r=rWo(aa4,16,38,jUw,5,GX8,3)
K1r.ZIndex=2
local Gjo=rWo(K1r,0,0,1,5,MTV,3)
Gjo.ZIndex=2
local baJ={}
for KKZ=1,4 do
local SrR=(KKZ-1)/3
local Xyz=math.round(SrR*jUw)-1
local ugF=rWo(K1r,math.clamp(Xyz,0,jUw-2),-2,2,9,s0y,1)
ugF.ZIndex=2
baJ[KKZ]=ugF
end
local Z5N=rWo(K1r,-6,-4,13,13,GIe,99,0)
Z5N.AnchorPoint=Vector2.new(0.5,0.5)
Z5N.BackgroundTransparency=1
Z5N.ZIndex=2
local jWp=Instance.new("UIStroke")
jWp.Thickness=2
jWp.Color=GIe
jWp.Transparency=1
jWp.Parent=Z5N
local Y6J=rWo(K1r,-6,-4,13,13,B4M,7,2)
Y6J.ZIndex=3
tRG.symbols[K1r]=aa4
tRG.symbols[Gjo]=K1r
tRG.symbols[Y6J]=aa4
tRG.symbols[Y6J:FindFirstChildOfClass("UIStroke")]=Y6J
local pS1=rWo(aa4,10,29,610,24,nil,0,0,"TextButton")
pS1.Name="ThinkEffortSlider"
pS1.Selectable=true
pS1.ZIndex=4
tRG.smallInputs=tRG.smallInputs or rkB()
tRG.smallInputs[pS1]=24
local function q0i(qf3)
local gzl=Ozb[math.clamp(math.floor(qf3+0.5),1,4)]
rfQ.ThinkDepth=gzl.depth
rfQ.ThinkBudgetMs=gzl.budget
tRG.saveControls()
lRk()
end
local yxi=false
local function Mrn(yQO)
local rjK=math.clamp((yQO-K1r.AbsolutePosition.X)/math.max(K1r.AbsoluteSize.X,1),0,1)
local iNY=math.floor(rjK*3+0.5)+1
if Ozb[iNY].depth~=rfQ.ThinkDepth or Ozb[iNY].budget~=rfQ.ThinkBudgetMs then
q0i(iNY)
end
end
pS1.InputBegan:Connect(function(F5s)
if F5s.UserInputType==Enum.UserInputType.MouseButton1 or F5s.UserInputType==Enum.UserInputType.Touch then
yxi=true
Mrn(F5s.Position.X)
end
end)
SuQ(NCJ.input.InputChanged:Connect(function(WPV)
if yxi and(WPV.UserInputType==Enum.UserInputType.MouseMovement or WPV.UserInputType==Enum.UserInputType.Touch)then
Mrn(WPV.Position.X)
end
end))
SuQ(NCJ.input.InputEnded:Connect(function(V6V)
if yxi and(V6V.UserInputType==Enum.UserInputType.MouseButton1 or V6V.UserInputType==Enum.UserInputType.Touch)then
yxi=false
end
end))
tRG.steps[pS1]=function(mjs)q0i((tonumber(rfQ.ThinkDepth)or 3)+mjs)end
local function n5W(Zms)
if tRG.reduced()or not XWF then return end

MIO.Position=UDim2.new(0,-190,0,-12)
MIO.BackgroundTransparency=0.08
local Pd3=XCi:Create(MIO,TweenInfo.new(0.58,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Position=UDim2.new(0,gVZ.Size.X.Offset+40,0,-12),
BackgroundTransparency=1,
})
Pd3:Play()

if USm then
USm.Color=GIe
USm.Thickness=2.6
XCi:Create(USm,TweenInfo.new(0.65,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=dP7("786428"),
Thickness=2,
}):Play()
end

Eru.Scale=1
local FYj=XCi:Create(Eru,TweenInfo.new(0.14,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.09})
FYj:Play()
FYj.Completed:Once(function()
XCi:Create(Eru,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
end)

Z5N.Position=UDim2.fromOffset(Zms,2.5)
Z5N.Size=UDim2.fromOffset(13,13)
jWp.Transparency=0.15
XCi:Create(Z5N,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Size=UDim2.fromOffset(38,38),
}):Play()
XCi:Create(jWp,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Transparency=1,
}):Play()
end
local Bb3,eys
table.insert(VX6,function()
local ZRR=math.clamp(math.floor((tonumber(rfQ.ThinkDepth)or 3)+0.5),1,4)
local HK0=math.clamp(tonumber(rfQ.ThinkBudgetMs)or Ozb[ZRR].budget,4,20)
local wQD=ZRR..":"..HK0
if wQD==Bb3 then return end
local myK=eys
local ggx=Bb3==nil
local myh=(not ggx and XWF and not tRG.reduced())and 0.18 or 0
Bb3,eys=wQD,ZRR
local iWd=Ozb[ZRR]
local xIz=(ZRR-1)/3
local CTI=math.round(xIz*K1r.Size.X.Offset)
aOM(Gjo,myh,{Size=UDim2.fromOffset(math.max(1,CTI),5),BackgroundColor3=iWd.color})
aOM(Y6J,myh,{Position=UDim2.fromOffset(CTI-6,-4)})
Yox.set(MVt,"BackgroundColor3",iWd.color)
Yox.set(rlU,"BackgroundColor3",ZRR==4 and dP7("3A3014")or dP7("17483B"))
for u8Y,gCH in ipairs(i9U:GetDescendants())do
if gCH:IsA("UIStroke")then Yox.set(gCH,"Color",iWd.color)
elseif gCH:IsA("Frame")and gCH.BackgroundTransparency<1 then Yox.set(gCH,"BackgroundColor3",iWd.color)end
end
BDE.Text=("%s · %dms"):format(iWd.label,HK0)
vxm.Text=iWd.desc
if ZRR==4 and myK and myK<4 then
n5W(CTI)
elseif ZRR<4 and USm then
if myh>0 then
XCi:Create(USm,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=GX8,
Thickness=2,
}):Play()
else
USm.Color=GX8
USm.Thickness=2
end
end
end)
tRG.thinkBar,tRG.thinkFxClip,tRG.thinkTrack,tRG.thinkPill,tRG.thinkMeta,tRG.thinkHit,tRG.thinkTicks=
aa4,gVZ,K1r,rlU,vxm,pS1,baJ
tRG.panels=tRG.panels or{}

local zTX=rWo(lxy,-3,223,636,269,nil,0,0,"CanvasGroup")
local MOQ=gBg(zTX,3,4,321,260,"Floor routine","list-checks",pr6)
local k7T=e32(MOQ,36,s0y)
osb(k7T,"Play mode",10,0,130,36,15,B4M)
local Jbi=rWo(k7T,MOQ.w-166,5,158,26,GX8,8,1,"TextButton")
Jbi.Name="AdvancedPlayMode"
local MqF=rWo(Jbi,9,8,9,9,MTV,5)
local Y4t=osb(Jbi,"Extractor",24,0,112,26,12,B4M,GVd)
Y4t.TextScaled=true
rQn("UITextSizeConstraint",Y4t,{MinTextSize=9,MaxTextSize=12})
local zeY=GpR(Jbi,138,7,oiq)
p75(Jbi,function()k53(Jbi,zeY)end)
do
local s8y
table.insert(VX6,function()
local GW4=rfQ.PlayMode or"Extractor"
if GW4==s8y then return end
s8y=GW4
local adN=r31(GW4)
OM3.Text=adN.label or adN.id
Y4t.Text=adN.label or adN.id
Yox.set(fvM,"BackgroundColor3",adN.color)
Yox.set(MqF,"BackgroundColor3",adN.color)
for aGB,vM3 in pairs(u5a)do
local XPR=aGB==adN.id
vM3.check.Visible=XPR
Yox.set(vM3.btn,"BackgroundColor3",XPR and s0y or dvE)
end
end)
end
for TYc,vmB in ipairs({{"Pick up items","Items"},{"Use items","UseItems"},{"Deliver presents","Presents"},{"Open presents","OpenPresents"},{"Use ability","UseAbility"},
{"Low power · 3D off","TrueAFK"},{"Yield to stronger toons","Yield"},{"Hand off chasers","Handoff"},
{"Keep Glisten company","Glisten"},{"Shop after teammate buys","Shop"},{"Vote on cards","CardVote"},{"Prefer Fresh Legs","PreferFreshLegs"}})do ocV(MOQ,vmB[1],vmB[2])end
local eHS=gBg(zTX,337,4,296,260,"Live feed","radio",MTV)
local function FyR(JSI,sEV,qrY)
local FS0=e32(eHS,30,s0y)
jX2(FS0,sEV,8,7,16,qrY);osb(FS0,JSI,32,0,91,30,14,oiq)
return osb(FS0,"-",117,0,eHS.w-129,30,15,B4M,GVd,Enum.TextXAlignment.Right)
end
local yMm=FyR("Floor","layers",gSF)
local Vce=FyR("Machines","cpu",GIe)
local BLP=FyR("Stamina","battery-charging",MTV)
local N6g=FyR("Twisteds","ghost",pr6)
local mTH=e32(eHS,49,nil)
local DBE=osb(mTH,"Idle",3,0,eHS.w-7,22,16,MTV)
local diI=osb(mTH,"",3,23,eHS.w-7,22,13,oiq)

local function xsU(Pu3,q4Q,B3D,YAT,KvY,h7u)
return gBg(Pu3,0,0,309,415,q4Q,B3D,h7u),gBg(Pu3,321,0,309,415,YAT,KvY,h7u)
end

;(function()
local jlU,bZL=xsU(CfS.Trinkets,"Movement","gem","Triggered","zap",GIe)
jlU.toggleHeight,bZL.toggleHeight=64,64
local pPa=kbR.trinkets
local function nAV(Oye,WqJ,HLe,mcg)
local qEx=ocV(Oye,WqJ,"Tr"..HLe,mcg)
local Q63=osb(qEx,"",147,6,79,23,13,MTV,GVd,Enum.TextXAlignment.Right)
tRG.fitLabel(Q63)
table.insert(VX6,function()
if WN2~="Trinkets"then return end
local Oz1=pPa.native[HLe]and"Equipped"or(rfQ["Tr"..HLe]and(pPa.active[HLe]and"Active"or"Waiting")or"")
if Q63.Text~=Oz1 then Q63.Text=Oz1 end
end)
end
nAV(jlU,"Pink Bow","PinkBow","Run +7.5%")
nAV(jlU,"Speedy Shoes","SpeedShoes","Walk and run +5%")
nAV(jlU,"Dog Plush","DogPlush","Walk +10%")
nAV(jlU,"Clown Horn","ClownHorn","Odd floors · both +10%")
nAV(jlU,"Ribbon Spool","RibbonSpool","Even floors · both +10%")
nAV(bZL,"Vanity Mirror","VanityMirror","Panic · run +30%")
nAV(bZL,"Alarm","Alarm","Panic starts · both +25% for 10s")
nAV(bZL,"Pull Toy","PullToy","Floor starts · both +25% for 10s")
nAV(bZL,"Bone","Bone","Pickup · both +25% for 4s · cap 40")
local Bko=e32(bZL,64,GX8)
osb(Bko,"Extra speed",12,5,250,22,15,oiq)
local YNU=osb(Bko,"",12,28,260,28,17,MTV,GVd)
tRG.fitLabel(YNU)
table.insert(VX6,function()
if WN2=="Trinkets"then
YNU.Text=("Walk +%.1f%%    Run +%.1f%%"):format((pPa.walk-1)*100,(pPa.run-1)*100)
end
end)
end)()
tRG.smallInputs=tRG.smallInputs or rkB()
local ReM={}
local function zIS(hSz,hjf)
local fhF=ReM[hSz]
return math.clamp(fhF[1]+math.round((hjf-fhF[1])/fhF[3])*fhF[3],fhF[1],fhF[2])
end
local function D72(pT3,ts2)
local DNM=math.clamp((ts2-pT3.bar.AbsolutePosition.X)/math.max(pT3.bar.AbsoluteSize.X,1),0,1)
if pT3.channel then Yox.channel(pT3.channel,DNM);return end
rfQ[pT3.key]=zIS(pT3.key,pT3.low+DNM*(pT3.high-pT3.low));tRG.saveControls();lRk()
end
local function CW1(xUA,lWY,KKd,u5e,Omt,ax9,sT6)
ReM[KKd]={u5e,Omt,ax9}
local zWe=e32(xUA,62,s0y)
tRG.register(xUA,zWe,lWY,KKd,("Range · %d to %d%s"):format(u5e,Omt,sT6),nil,sT6)
osb(zWe,lWY,10,1,xUA.w-99,28,15)
local RN0=osb(zWe,"",xUA.w-84,1,73,28,15,GIe,K8C,Enum.TextXAlignment.Right)
local qro=xUA.w-34
local V3o=rWo(zWe,16,41,qro,5,GX8,3)
local Xsw=rWo(V3o,0,0,1,5,GIe,3)
tRG.symbols[V3o]=zWe
tRG.symbols[Xsw]=V3o
local tAC=rWo(V3o,0,-4,13,13,B4M,7,2)
tRG.symbols[tAC]=zWe


tRG.symbols[tAC:FindFirstChildOfClass("UIStroke")]=tAC
local vSo=rWo(zWe,7,29,xUA.w-15,32,nil,0,0,"TextButton")
tRG.smallInputs[vSo]=32
vSo.Name="Slider"..KKd
vSo.Selectable=true
tRG.steps[vSo]=function(EWp)
rfQ[KKd]=zIS(KKd,rfQ[KKd]+EWp*ax9)
tRG.saveControls()
lRk()
end
vSo.InputBegan:Connect(function(Y4j)
if tRG.gestureBusy()then return end
if Y4j.UserInputType==Enum.UserInputType.MouseButton1 or Y4j.UserInputType==Enum.UserInputType.Touch then
klq={key=KKd,bar=V3o,low=u5e,high=Omt,input=Y4j}


if Y4j.UserInputType==Enum.UserInputType.Touch then
klq.start=Vector2.new(Y4j.Position.X,Y4j.Position.Y)
else D72(klq,Y4j.Position.X)end
end
end)
local lMK
table.insert(VX6,function()
if lMK==rfQ[KKd]then return end
lMK=rfQ[KKd]
local QlI=math.round(qro*math.clamp((rfQ[KKd]-u5e)/(Omt-u5e),0,1))
Xsw.Size=UDim2.fromOffset(QlI,5);tAC.Position=UDim2.fromOffset(QlI-6,-4)
RN0.Text=tostring(rfQ[KKd])..sT6
end)
end
local Qi3,Al3=xsU(CfS.Tuning,"Evasion","shield","Machines","cpu",pr6)
CW1(Qi3,"Flee range","FleeRange",15,70,1," st")
CW1(Qi3,"Machine avoid range","GenAvoidRange",20,90,1," st")
CW1(Qi3,"Stamina reserve","StaminaReserve",0,100,5,"")
CW1(Qi3,"Think depth","ThinkDepth",1,4,1,"")
CW1(Qi3,"Think time budget","ThinkBudgetMs",4,20,1," ms")
ocV(Qi3,"Infinite Stamina","SprintBoost")
ocV(Qi3,"Manual noclip","ManualNoclip")
ocV(Qi3,"Auto Box (Bobette)","AutoBox")
do
local TYV=rWo(rtG,0,0,108,46,dvE,13,2,"TextButton")
TYV.Name="SprintBoost"
TYV.AnchorPoint=Vector2.new(1,0.5)
TYV.Position=UDim2.new(1,-12,0.42,0)
TYV.Visible=false
local svP=osb(TYV,"Infinite Stamina\nOFF",4,2,100,42,13,B4M,GVd,Enum.TextXAlignment.Center)
svP.TextScaled=true
rQn("UITextSizeConstraint",svP,{MinTextSize=10,MaxTextSize=13})
TYV.Activated:Connect(kbR.touch)
kbR.refreshTouch=function()
local lgS=rfQ.SprintBoost and NCJ.input.TouchEnabled and not XWF
if TYV.Visible~=lgS then TYV.Visible=lgS end
if lgS then
local ooa=kbR.touchActive()
local GIJ="Infinite Stamina\n"..(ooa and"ON"or"OFF")
if svP.Text~=GIJ then
svP.Text=GIJ
Yox.set(svP,"TextColor3",ooa and GX8 or B4M)
Yox.set(TYV,"BackgroundColor3",ooa and MTV or dvE)
end
end
end
end
ocV(Al3,"Solo Auto","SoloAuto")
ocV(Al3,"Solo Auto noclip","Noclip")


local function nAw(KUJ)
Yox.fixed=true
local YLc=e32(KUJ,36,GX8,"TextButton")
YLc.Name="MachineMove"
YLc.Active,YLc.Selectable,YLc.Interactable=false,false,false
local vMw=KUJ.w-9
local FzI=rWo(YLc,4,6,vMw,24,dP7("FFD447"),2,1)
FzI.Name,FzI.Rotation="CautionTape",-1.8

local wJr=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.37,1),
NumberSequenceKeypoint.new(0.39,0),NumberSequenceKeypoint.new(0.61,0),
NumberSequenceKeypoint.new(0.63,1),NumberSequenceKeypoint.new(1,1),
})
for VYw=0,2 do
local kgu=VYw*15
for MYY,N5R in ipairs({kgu,vMw-kgu-24})do
local NyZ=rWo(FzI,N5R,0,24,24,GX8)
rQn("UIGradient",NyZ,{Rotation=20,Transparency=wJr})
end
end
local k05=osb(FzI,"Move while extracting",58,0,vMw-116,24,15,GX8,GVd,Enum.TextXAlignment.Center)
k05.TextScaled=true
rQn("UITextSizeConstraint",k05,{MinTextSize=10,MaxTextSize=15})
Yox.fixed=false
end
CW1(Al3,"Gold hit rate","GoldRate",0,100,5,"%")
CW1(Al3,"Yield distance","YieldRange",4,30,1," st")
CW1(Al3,"Item detour","ItemDetour",0,120,5," st")

local tp7,eaF=xsU(CfS.Assist,"Minigames","zap","Alerts","bell",GIe)
ocV(tp7,"Auto skill check","AutoSkillCheck");ocV(tp7,"Auto treadmill","AutoTreadmill")
ocV(tp7,"Auto Barnaby","AutoBarnaby");ocV(tp7,"Close Vee ads","CloseAds")
ocV(eaF,"Twisted alerts","MonsterAlerts")
ocV(eaF,"Lock In","LockIn")
do
local function ZTm(pC7,Gjl)
local FQI=osb(e32(pC7,72),Gjl,9,1,pC7.w-19,70,14,oiq)
FQI.TextWrapped=true
end
ZTm(tp7,"Assists work with the farm paused. Typing pauses input.")
ZTm(eaF,"Show warnings and introduce Twisteds on each floor.")
local hEd=e32(eaF,42,s0y,"TextButton")
jX2(hEd,"bell",10,10,21,GIe)
osb(hEd,"Notification settings  ›",40,0,230,42,15)
p75(hEd,function()VSw("Interface");tRG.showAlerts(hEd)end)
end

local function cj7(S2I,HnT,uwg,LZf,EFF)
local dY8=rWo(S2I,HnT,uwg,LZf,32,GX8,6,0,"TextBox")
tRG.smallInputs[dY8]=32
if dY8.Focused then
dY8.Focused:Connect(function()
tRG.endGesture()
tRG.cancelBinding()
end)
end
dY8.Selectable=true
dY8.ClearTextOnFocus=false;dY8.Font=K8C;Yox.set(dY8,"TextColor3",B4M);dY8.TextSize=15;dY8.Text=EFF
return dY8
end
local fAt,N0i=xsU(CfS.Visuals,"Overlays","eye","Colors","palette",RrQ)
fAt.gap,fAt.toggleHeight=3,32
table.insert(VX6,function()NCJ.setFullbright(rfQ.Fullbright)end)
ocV(fAt,"Fullbright / No Fog","Fullbright")
for Ah8,lUI in ipairs({{"Enable ESP","ESP"},{"Twisteds","EspMonsters"},{"Vision rings (est.)","EspVision"},
{"Machines","EspGens"},{"Items","EspItems"},{"Tape supplies","EspTapeSupplies"},
{"Christmas","EspChristmas"},{"Toons","EspToons"},{"Labels","EspLabels"}})do ocV(fAt,lUI[1],lUI[2])end
for FTM,fEc in ipairs({{"Twisteds","ColMonster"},{"Chasing","ColChase"},{"Machines","ColGen"},{"Items","ColItem"},
{"Tape supplies","ColTapeSupplies"},{"Christmas","ColChristmas"},{"Toons","ColToon"}})do
local mbR,TV8=fEc[1],fEc[2]
local TYB=e32(N0i,44,s0y)
tRG.register(N0i,TYB,mbR.." color",TV8,"Enter a six-digit hex color under Visuals.")
local Tze=rWo(TYB,10,12,20,20,nil,6,1);Yox.bindings[Tze]=nil;Tze.BackgroundTransparency=0;osb(TYB,mbR,40,0,117,44,15)
local Myk=cj7(TYB,N0i.w-98,8,85,"")
tRG.revert[Myk]=function()Myk.Text="#"..rfQ[TV8]:ToHex():upper()end
Myk.FocusLost:Connect(function()
local MWo=Myk.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if MWo then rfQ[TV8]=dP7(MWo);tRG.saveControls()else DYk("Colors","Enter six hex digits, like #92E6B8.")end
Myk.Text="#"..rfQ[TV8]:ToHex():upper();lRk()
end)
local c9T
table.insert(VX6,function()
if c9T==rfQ[TV8]or Myk:IsFocused()then return end
c9T=rfQ[TV8]
Tze.BackgroundColor3=c9T
Myk.Text="#"..c9T:ToHex():upper()
end)
end



local C5Y=rWo(rtG,0,0,0,0)
C5Y.Name="Bulletins"
C5Y.Visible=false
C5Y.ZIndex=15
C5Y.Size=UDim2.fromScale(1,1)
do
local QIG,EBQ={},{}
local KFP=false
local function KBt()
local F4L,Idm=rtG.AbsoluteSize,tRG.values
local Vat=not XWF and tRG.manual and tRG.manual.alertCorner
local SIl=Vat and v0B or rtG
if C5Y.Parent~=SIl then C5Y.Parent=SIl end
local UkV=Idm.Position:find("left",1,true)~=nil
local aab=Idm.Position:find("Top",1,true)~=nil
local hOf=math.max(1,math.min(Idm.Width,F4L.X-24))
local VOZ,Vbq=12,F4L.Y-6


local teX=tRG.alertGuard
if teX then
local xif=teX.AbsolutePosition-rtG.AbsolutePosition
local fHr=teX.AbsoluteSize
local bHN=F4L.X-xif.X-fHr.X
if(UkV and xif.X or bHN)<hOf+24 then
if math.max(xif.X,bHN)>=268 then
UkV=xif.X>=bHN
hOf=math.min(hOf,math.floor(math.max(xif.X,bHN))-24)
else
local rHo=F4L.Y-xif.Y-fHr.Y
aab=xif.Y>=rHo
Vbq=math.max(46,math.floor(math.max(xif.Y,rHo))-6)
end
end
end

if aab and(UkV or F4L.X-hOf<74)and not XWF then VOZ=66 end
if Vat and#QIG>0 then
local PRW=0
for TZG=1,#QIG do
local oUQ=EBQ[TZG]
if oUQ then PRW+=math.max(62,42+oUQ.body.AbsoluteSize.Y)+9 end
end
UkV,aab,VOZ,Vbq=Vat(F4L,UkV,aab,hOf,math.max(62,PRW-9))
end
for XWM,rBx in ipairs(EBQ)do
local bzC=QIG[XWM]
if not bzC then rBx.box.Visible=false;continue end
local nru=math.max(62,42+rBx.body.AbsoluteSize.Y)
local AkZ=VOZ+nru<=Vbq or XWM==1
rBx.box.Visible=AkZ
rBx.box.Size=UDim2.fromOffset(hOf,math.min(nru,math.max(1,Vbq-VOZ)))
rBx.box.Position=UDim2.new(UkV and 0 or 1,UkV and 12 or-hOf-12,aab and 0 or 1,aab and VOZ or-VOZ)
rBx.box.AnchorPoint=Vector2.new(0,aab and 0 or 1)
VOZ+=nru+9
end
end
tRG.layoutAlerts=KBt
local function jIA()
local LRF=rWo(C5Y,0,0,320,64,dvE,10,1,"CanvasGroup")
LRF.Name="Bulletin"
LRF.Active=true
LRF.ClipsDescendants=true
local Q1m=rWo(LRF,9,11,4,16,MTV,2)
local d6W=osb(LRF,"",22,5,260,26,17,MTV,SdF)
d6W.Size=UDim2.new(1,-54,0,26)
local td3=osb(LRF,"",12,32,296,18,14,B4M)
td3.Size=UDim2.new(1,-24,0,18)
td3.AutomaticSize=Enum.AutomaticSize.Y
td3.TextWrapped=true
td3.TextTruncate=Enum.TextTruncate.None
td3:GetPropertyChangedSignal("AbsoluteSize"):Connect(KBt)
local XGQ=rWo(LRF,0,0,32,32,nil,0,0,"TextButton")
XGQ.Name="DismissBulletin"
XGQ.Position=UDim2.new(1,-32,0,0)
osb(XGQ,"×",0,0,32,32,20,oiq,GVd,Enum.TextXAlignment.Center)
local RT0={box=LRF,title=d6W,body=td3,stripe=Q1m}
p75(XGQ,function()if RT0.message then tRG.dismiss(RT0.message)end end)
return RT0
end
local function R6q()
while#EBQ<#QIG do table.insert(EBQ,jIA())end
for nDF,uOi in ipairs(EBQ)do
local iGU=QIG[nDF]
if iGU and iGU~=uOi.message then
uOi.title.Text,uOi.body.Text=iGU.title,iGU.body
Yox.set(uOi.stripe,"BackgroundColor3",iGU.category=="Threat"and pr6 or MTV)
if nDF==1 then
aOM(uOi.box,0,{GroupTransparency=0.8})
aOM(uOi.box,0.14,{GroupTransparency=0})
else aOM(uOi.box,0,{GroupTransparency=0})end
end
uOi.message=iGU
end
C5Y.Visible=#QIG>0 and not KFP
KBt()
end
local function Elp(jV7)
local xEz=table.remove(QIG,jV7)
if xEz.job then pcall(task.cancel,xEz.job);xEz.job=nil end
end
function tRG.dismiss(gEL)
local K9O=table.find(QIG,gEL)
if K9O then Elp(K9O);R6q()end
end
local function hoW(x2D)
local haG=tRG.values.Alerts

return not x2D or haG=="All"or(haG=="Threats"and x2D=="Threat")
end
function tRG.arrangeAlerts()
for Qv8=#QIG,1,-1 do
if not hoW(QIG[Qv8].category)then Elp(Qv8)end
end
while#QIG>tRG.values.Stack do Elp(#QIG)end
R6q()
end
function tRG.stopAlerts()
while#QIG>0 do Elp(#QIG)end
end
function tRG.overAlert(PN9,nZc)
if not C5Y.Visible then return false end
for CyE,TRj in ipairs(EBQ)do
local Fcr,Qwy=TRj.box.AbsolutePosition,TRj.box.AbsoluteSize
if TRj.box.Visible and PN9>=Fcr.X and PN9<=Fcr.X+Qwy.X and nZc>=Fcr.Y and nZc<=Fcr.Y+Qwy.Y then return true end
end
return false
end
SuQ(rtG:GetPropertyChangedSignal("AbsoluteSize"):Connect(KBt))
local function yFa(L7L)
if KFP then return end
L7L.job=task.delay(tRG.values.Duration,function()
L7L.job=nil
if aNY then tRG.dismiss(L7L)end
end)
end
function tRG.wheelAlerts(nUI)
if KFP==nUI then return end
KFP=nUI
for Nw9,huw in ipairs(QIG)do
if huw.job then pcall(task.cancel,huw.job);huw.job=nil end
yFa(huw)
end
C5Y.Visible=not nUI and#QIG>0
if C5Y.Visible then KBt()end
end
DYk=function(h8U,suY,Pso)
if not aNY or not hoW(Pso)then return end
if Pso=="Threat"then tRG.chime(false)end
local PAC={title=tostring(h8U),body=tostring(suY),category=Pso}
for Uzo=#QIG,1,-1 do
local q7h=QIG[Uzo]
if q7h.title==PAC.title and q7h.body==PAC.body then Elp(Uzo)end
end
table.insert(QIG,1,PAC)
if#QIG>tRG.values.Stack then Elp(#QIG)end
yFa(PAC)
R6q()
end
end
local g30,umB=xsU(CfS.Twisteds,"On this floor","radar","Field guide","book-open",gSF)
local function Mrr(Hzr,EZV,T5i,LKM,YuC)
local I90=e32(Hzr,36,s0y,"TextButton")
if Hzr==umB or Hzr==g30 then
osb(I90,EZV,10,0,Hzr.w-47,36,15)
osb(I90,"›",Hzr.w-32,0,25,36,18,LKM,GVd,Enum.TextXAlignment.Center)
else
jX2(I90,T5i,9,9,18,LKM)
osb(I90,EZV,37,0,Hzr.w-47,36,15)
end
p75(I90,YuC)
return I90
end

local TDA=cj7(umB.body.Parent,13,51,umB.w-2,"")
TDA.PlaceholderText="Find a Twisted…"
Yox.set(TDA,"PlaceholderColor3",oiq)
TDA.TextXAlignment=Enum.TextXAlignment.Left
rQn("UIPadding",TDA,{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)})
umB.body.Position=UDim2.fromOffset(9,89)
umB.body.Size=UDim2.fromOffset(291,318)
local rTw={}
for sgJ in pairs(TUE)do table.insert(rTw,sgJ)end
table.sort(rTw)
local function MjS(P4X)
return(P4X:lower():gsub("^%s*twisted%s+",""):gsub("monster%s*$",""):gsub("%s+and%s+",""):gsub("[%s&]",""))
end
local ksh={}
for slF,riZ in ipairs(rTw)do
local kUW=TUE[riZ].label or riZ:gsub("Monster$","")
local cRZ=Mrr(umB,kUW,"book-open",gSF,function()DYk(kUW,TUE[riZ].note)end)
local Yef=MjS(riZ)
if riZ=="BlueBobette"then Yef..=" experimentalbobette experimentaltwistedbobette hm-001-ex-01"end
table.insert(ksh,{name=MjS(kUW),alias=Yef,button=cRZ})
end
local bvx=osb(umB.body,"No matching Twisteds",10,0,umB.w-20,36,15,oiq)
bvx.Visible=false
TDA:GetPropertyChangedSignal("Text"):Connect(function()
local Y8a=MjS(TDA.Text)
local zyV=0
for wxB,cvV in ipairs(ksh)do
local ZmK=Y8a==""or cvV.name:find(Y8a,1,true)~=nil or cvV.alias:find(Y8a,1,true)~=nil
if cvV.visible~=ZmK then cvV.button.Visible=ZmK;cvV.visible=ZmK end
if ZmK then
if cvV.y~=zyV then
cvV.y=zyV
cvV.button.Position=UDim2.fromOffset(1,zyV+1)
end
zyV+=42
end
end
bvx.Visible=zyV==0
umB.body.CanvasPosition=Vector2.zero
umB.body.CanvasSize=UDim2.fromOffset(0,zyV)
end)
local function ZjL(w3z)
tRG.releaseFeedback(w3z.body)
w3z.body:ClearAllChildren();w3z.y=0;w3z.body.CanvasPosition=Vector2.zero
end
local pYN
local function HN5(oRB)
local sy4,fXL,qBV={},{},{}
for oEX,g82 in ipairs(oRB.list)do
qBV[g82.p.name]=(qBV[g82.p.name]or 0)+1
if not fXL[g82.p.name]then table.insert(sy4,g82.p.name)end
fXL[g82.p.name]=g82.p.note or""
end
table.sort(sy4)
for LP5,Y6u in ipairs(sy4)do
if qBV[Y6u]>1 then
local QDH=Y6u.." ×"..qBV[Y6u]
sy4[LP5],fXL[QDH]=QDH,fXL[Y6u]
end
end
local qkV=table.concat(sy4,"|")..(oRB.loading and"?"or"")
if pYN==qkV then return end
pYN=qkV;ZjL(g30)
if oRB.loading or#sy4==0 then
osb(e32(g30,34,s0y),oRB.loading and"Waiting for rig data…"or"No Twisteds",10,0,260,34,15,oiq)
end
for Z61,f0c in ipairs(sy4)do Mrr(g30,f0c,"ghost",gSF,function()DYk(f0c,fXL[f0c])end)end
end

local dZd,Q6Z=xsU(CfS.Settings,"Controls","keyboard","Profiles","save",cWl)
dZd.body:GetPropertyChangedSignal("CanvasPosition"):Connect(tRG.cancelBinding)
for BnV,DpL in ipairs({{"Farm key","autokey"},{"Menu key","menukey"}})do
local Zpt,b4n=DpL[1],DpL[2]
local bSD=e32(dZd,38,s0y,"TextButton")
tRG.register(dZd,bSD,Zpt,b4n,"Choose a key in Settings. Escape cancels.")
osb(bSD,Zpt,10,0,139,38,15)
local RII=osb(bSD,"",143,0,dZd.w-154,38,15,cWl,K8C,Enum.TextXAlignment.Right)
tRG.keyButtons[bSD]=true
p75(bSD,function()
if NCJ.profileOpen and NCJ.profileOpen()then return end
T8q=T8q~=b4n and b4n or nil
lRk()
end)
table.insert(VX6,function()
local irs=T8q==b4n and(AB3.TouchEnabled and not AB3.KeyboardEnabled and"Use keyboard"or"Press a key")or pQE[b4n].Name
if RII.Text~=irs then RII.Text=irs end
end)
end
ocV(dZd,"Record diagnostics","RecordDiagnostics")

;(function()
local zkP=rWo(fnt,0,17,36,36,MTV,10,2,"TextButton")
zkP.Name="ThemeSettings"
tRG.hintNames[zkP]="Themes and colors"
jX2(zkP,"paint-roller",7,7,22,GX8)
Yox.shortcut=zkP
local NHj=e32(dZd,48,s0y,"TextButton")
jX2(NHj,"palette",10,13,22,MTV)
osb(NHj,"Themes",40,0,92,48,18,B4M,SdF)
local KID=osb(NHj,"",114,0,137,48,15,MTV,GVd,Enum.TextXAlignment.Right)
KID.TextScaled=true
tRG.fit[KID]=rQn("UITextSizeConstraint",KID,{MinTextSize=10,MaxTextSize=KID.TextSize})
jX2(NHj,"chevron-right",254,15,18,oiq)

local function vF3(AO9)
Yox.bindings[AO9]=nil
return AO9
end
local GGn=rWo(nNW,0,73,0,0,GK7,14,0,"CanvasGroup")
GGn.Name="ThemeEditor"
GGn.Size=UDim2.new(1,0,1,-73)
GGn.ZIndex=12
GGn.Active,GGn.Visible=true,false
local qO6=rWo(GGn,0,0,630,415)
qO6.Position=UDim2.new(.5,-315,.5,-208)
jX2(qO6,"palette",2,10,26,MTV)
local rzB=osb(qO6,"Settings  /  Themes",39,0,315,45,25,B4M,SdF)
local n5K=rQn("ScrollingFrame",qO6,{
Name="PresetList",Position=UDim2.fromOffset(0,53),Size=UDim2.fromOffset(205,362),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=oiq,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,#Yox.order*45+3)})
local CXx=rWo(n5K,194,12,4,20,MTV,2)
CXx.Name="ThemeCursor"
local NdB=vF3(rWo(qO6,349,2,42,41,dvE,11,1))
local AYt,jZX=jX2(NdB,Yox.symbol(),8,7,26,GX8)
local rSZ=rWo(qO6,410,2,101,41,s0y,10,1,"TextButton")
local lcO=osb(rSZ,"Reset",0,0,101,41,17,B4M,GVd,Enum.TextXAlignment.Center)
local hLY=rWo(qO6,520,2,110,41,MTV,10,1,"TextButton")
local Cna=osb(hLY,"Done",0,0,110,41,18,GX8,GVd,Enum.TextXAlignment.Center)
local nSx,LLp,E9f={},{},{}
local nA5=7
local bVZ,x5F=false,nil
local function We6()
if x5F then x5F=nil;lcO.Text="Reset"end
end
function tRG.savePalette()
if not bVZ then return end

bVZ=false
Yox.save()
end
local XFK=rWo(qO6,212,55,418,359,dvE,13,2)
tRG.editor={presets=nSx,panel=qO6,layer=GGn,picker=n5K,right=XFK,heading=rzB,emblem=NdB,
reset=rSZ,done=hLY,fit=rQn("UIScale",qO6,{Scale=1})}
qO6.AnchorPoint=Vector2.new(0.5,0.5)
qO6.Position=UDim2.fromScale(0.5,0.5)
local qHh=vF3(rWo(XFK,14,12,40,40,MTV,9,2))
local OA1=osb(XFK,"",65,9,202,45,21,B4M,SdF)
local XXS=cj7(XFK,271,12,133,"")
XXS.Size=UDim2.fromOffset(133,40)
tRG.smallInputs[XXS],tRG.smallInputs[rSZ],tRG.smallInputs[hLY]=42,42,42
XXS.TextSize=18
local function oQ9()
local zA5=XXS.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if zA5 and zA5:upper()~=Yox.colors()[nA5]then
We6()
Yox.edit(nA5,zA5)
bVZ=true;tRG.queueSave()
elseif not zA5 then
DYk("Themes","Enter six hex digits, like #92E6B8.")
end
XXS.Text="#"..Yox.colors()[nA5]
end
tRG.revert[XXS]=function()XXS.Text="#"..Yox.colors()[nA5]end
XXS.FocusLost:Connect(oQ9)
for Krb,aw4 in ipairs(Yox.order)do
local RmU=vF3(rWo(n5K,2,2+(Krb-1)*45,189,40,dvE,10,1,"TextButton"))
tRG.smallInputs[RmU]=42
local mUQ=vF3(osb(RmU,aw4,9,0,110,40,15,B4M))
local YJ7={}
for gPz=1,3 do YJ7[gPz]=vF3(rWo(RmU,118+(gPz-1)*22,10,19,20,GX8,5,1))end
nSx[Krb]={button=RmU,title=mUQ,chips=YJ7}
p75(RmU,function()
viL(GGn)
We6()
Yox.choose(aw4)
bVZ=true;tRG.queueSave()
end)
end
for qlj,iSV in ipairs(Yox.roles)do
local oE6=vF3(rWo(XFK,14+(qlj-1)%6*66,64+math.floor((qlj-1)/6)*48,60,42,GX8,8,1,"TextButton"))
oE6.Name=iSV
tRG.hintNames[oE6]=iSV
local oZ1=vF3(rWo(oE6,4,4,52,34,MTV,5))
local DGq=oE6.FindFirstChildOfClass and oE6:FindFirstChildOfClass("UIStroke")
if DGq then vF3(DGq)end
LLp[qlj]={tile=oE6,patch=oZ1,edge=DGq}
p75(oE6,function()
viL(GGn)
nA5=qlj
Yox.redraw()
end)
end
for VT9,EYW in ipairs({"R","G","B"})do
local fFn=({pr6,MTV,RrQ})[VT9]
local uFs=211+(VT9-1)*47
local sKG=osb(XFK,EYW,16,uFs,28,43,18,fFn,K8C)
local ajG=rWo(XFK,54,uFs+18,279,7,GX8,4)
local BxW=rWo(ajG,0,0,0,7,fFn,4)
local mKp=rWo(ajG,-9,-6,19,19,B4M,10,2)
local vjJ=vF3(mKp:FindFirstChildOfClass("UIStroke"))
local r3y=osb(XFK,"",354,uFs,46,43,18,B4M,K8C,Enum.TextXAlignment.Right)
E9f[VT9]={value=r3y,fill=vF3(BxW),knob=vF3(mKp),edge=vjJ,caption=sKG,bar=ajG,role=({8,7,10})[VT9]}
local NGl=rWo(XFK,40,uFs,309,43,nil,0,0,"TextButton")
NGl.Name="Channel"..EYW
NGl.Selectable=true
tRG.steps[NGl]=function(QRz)
local dzV=Yox.colors()[nA5]
local Sif=tonumber(dzV:sub(VT9*2-1,VT9*2),16)
Yox.channel(VT9,(Sif+QRz)/255)
end
NGl.InputBegan:Connect(function(cTw)
if tRG.gestureBusy()then return end
if cTw.UserInputType~=Enum.UserInputType.MouseButton1 and cTw.UserInputType~=Enum.UserInputType.Touch then return end
viL(GGn)
klq={input=cTw,bar=ajG,channel=VT9}
D72(klq,cTw.Position.X)
end)
end
function Yox.channel(RaE,Uef)
local dLp=Yox.colors()[nA5]
local pTK=RaE*2-1
local IHP=dLp:sub(1,pTK-1)..string.format("%02X",math.round(255*math.clamp(Uef,0,1)))..dLp:sub(pTK+2)
if IHP~=dLp then We6();Yox.edit(nA5,IHP);bVZ=true;tRG.queueSave()end
end
local Nar,EAt=dP7("000000"),dP7("FFFFFF")
local function i4z(MCV)
return MCV<=0.04045 and MCV/12.92 or((MCV+0.055)/1.055)^2.4
end
local function bxq(xP0)
return 0.2126*i4z(xP0.R)+0.7152*i4z(xP0.G)+0.0722*i4z(xP0.B)+0.05
end
local function a9v(M9x,WEO,YQt)
if not Yox.edited and not tRG.values.Contrast then return M9x end
local Hw8,qXl=bxq(M9x),bxq(WEO)
if math.max(Hw8,qXl)>=math.min(Hw8,qXl)*(YQt or 4.5)then return M9x end
return qXl>0.229 and Nar or EAt
end
local m6B,GOL,tIV,wzI,hzp,xFG
function Yox.positionPreset(gvr,QIp)
local Y53=tRG.inPortrait and math.floor((gvr-1)/2)or gvr-1
local wPm=Y53*45
local iBQ=194+(tRG.inPortrait and(gvr-1)%2*205 or 0)
Yox.glide(CXx,QIp,{Position=UDim2.fromOffset(iBQ,12+wPm)})
local RlS,C7d=n5K.CanvasPosition.Y,n5K.Size.Y.Offset
if wPm<RlS or wPm+44>RlS+C7d then n5K.CanvasPosition=Vector2.new(0,math.max(0,wPm-math.floor(C7d/2)+22))end
end
function Yox.redraw(CUt)
local iG4=Yox.edited and"Custom"or Yox.name
if m6B~=iG4 then KID.Text=iG4 end
local nPq=m6B~=iG4
local zNW=GGn.Visible and(nPq or nA5~=GOL)and not klq and 0.24 or 0
if nPq then
jZX(Yox.symbol())
AYt.Rotation=-32
Yox.glide(AYt,zNW>0 and 0.34 or 0,{Rotation=0})
end
local PIy=Yox.values
local JpA=a9v(PIy[7],PIy[3],3)
local BKM,ltV=a9v(PIy[5],PIy[3]),a9v(PIy[1],JpA)
rzB.TextColor3=a9v(PIy[5],PIy[2])
lcO.TextColor3=a9v(PIy[5],PIy[4])
hLY.BackgroundColor3=JpA
Cna.TextColor3=ltV
CXx.BackgroundColor3=a9v(PIy[7],PIy[2],3)
OA1.TextColor3=BKM
XXS.TextColor3=a9v(PIy[5],PIy[1])
local vzb=nPq or JpA~=tIV or PIy[3]~=wzI or BKM~=hzp or ltV~=xFG
if vzb then
NdB.BackgroundColor3=JpA
if AYt.GetDescendants and(nPq or JpA~=tIV or ltV~=xFG)then
for LsA,YJu in ipairs(AYt:GetDescendants())do
local htg=Yox.bindings[YJu]
if htg and tRG.symbols[YJu]==NdB then Yox.refresh(YJu,htg)end
end
end
end
for P02,FZw in ipairs(nSx)do
local DBT=Yox.order[P02]
if vzb then
if nPq and DBT==iG4 then
Yox.positionPreset(P02,zNW)
end


FZw.button.BackgroundColor3=DBT==iG4 and JpA or PIy[3]
FZw.title.TextColor3=DBT==iG4 and ltV or BKM
end

if not m6B or DBT=="Custom"then
local jpg=Yox.presets[DBT]or Yox.custom or Yox.colors()
for gL3,Ju7 in ipairs({13,7,15})do
if not CUt or nPq or CUt==Ju7 then FZw.chips[gL3].BackgroundColor3=dP7(jpg[Ju7])end
end
end
end


local QhZ=not CUt or nPq or nA5~=GOL or CUt==1 or CUt==3 or CUt==5
for ENw,sXv in ipairs(LLp)do
if not QhZ and ENw~=CUt then continue end
if QhZ and sXv.edge then
sXv.edge.Enabled=true
sXv.edge.Color=a9v(ENw==nA5 and PIy[5]or PIy[1],PIy[3],3)
sXv.edge.Thickness=ENw==nA5 and 2 or 1
sXv.edge.Transparency=ENw==nA5 and 0 or 0.35
end
if QhZ then sXv.tile.BackgroundColor3=ENw==nA5 and a9v(PIy[5],PIy[1],3)or PIy[1]end
if nPq or(not CUt and sXv.patch.BackgroundColor3~=Yox.values[ENw])or CUt==ENw then
Yox.glide(sXv.patch,zNW,{BackgroundColor3=Yox.values[ENw]})
end
end
local vot=Yox.colors()[nA5]
if not XXS:IsFocused()then XXS.Text="#"..vot end
Yox.glide(qHh,zNW,{BackgroundColor3=Yox.values[nA5]})
if nA5~=GOL then OA1.Text=Yox.roles[nA5]end
for xtN,DpZ in ipairs(E9f)do
local rek=tonumber(vot:sub(xtN*2-1,xtN*2),16)
local Mpn=math.round(rek/255*279)
DpZ.value.Text=tostring(rek)
DpZ.value.TextColor3=BKM
DpZ.caption.TextColor3=a9v(PIy[DpZ.role],PIy[3])
DpZ.bar.BackgroundColor3=PIy[1]
DpZ.fill.BackgroundColor3=a9v(PIy[DpZ.role],PIy[1],3)
DpZ.knob.BackgroundColor3=a9v(PIy[5],PIy[1],3)
DpZ.edge.Color=a9v(PIy[1],DpZ.knob.BackgroundColor3,3)
Yox.glide(DpZ.fill,zNW,{Size=UDim2.fromOffset(Mpn,7)})
Yox.glide(DpZ.knob,zNW,{Position=UDim2.fromOffset(Mpn-9,-6)})
end
if(nPq or not CUt)and Yox.motion then Yox.motion()end
m6B,GOL=iG4,nA5
tIV,wzI,hzp,xFG=JpA,PIy[3],BKM,ltV
end
local xGW
Yox.editorOpen=false
function Yox.close(JlE)
if not Yox.editorOpen then return end
Yox.editorOpen=false
We6()
viL(GGn)
klq=nil
GGn.Interactable=false
Yox.glide(GGn,tRG.fullEditor and 0 or 0.18,{GroupTransparency=1,Position=UDim2.fromOffset(0,89)},function()
if not Yox.editorOpen then GGn.Visible=false end
end)
l6Q.Visible=true
if Yox.motion then Yox.motion()end
mZd.Visible=not aTO
if tRG.redraw then tRG.redraw()end
tRG.refocus(GGn,xGW or zkP)
xGW=nil
if JlE~=true then tRG.savePalette()end
end
local function F4k()
if Yox.editorOpen then Yox.close();return end
Yox.editorOpen=true
tRG.cancelDialogs()
viL(nNW)
klq,T8q=nil,nil
l6Q.Visible,mZd.Visible=false,false
if not GGn.Visible then
GGn.GroupTransparency=1
GGn.Position=UDim2.fromOffset(0,94)
end
GGn.Visible,GGn.Interactable=true,true
xGW=tRG.refocus(nNW,hLY)
if tRG.redraw then tRG.redraw()end
Yox.glide(GGn,tRG.fullEditor and 0 or 0.26,{GroupTransparency=0,Position=UDim2.fromOffset(0,73)})
Yox.redraw()
end
p75(zkP,F4k)
p75(NHj,F4k)
Yox.open=F4k
p75(hLY,Yox.close)
p75(rSZ,function()
viL(GGn)
if x5F then
Yox.custom,Yox.base=x5F.custom,x5F.base or x5F.name
We6()
Yox.choose("Custom")
bVZ=true;tRG.queueSave()
return
end
if not Yox.edited then
DYk("Themes","This preset is unchanged. Select Custom to reset your edits.")
return
end
x5F=Yox.snapshot()
lcO.Text="Undo"
Yox.custom,Yox.base=nil,nil
Yox.choose(Yox.name)
bVZ=true;tRG.queueSave()
end)
Yox.redraw()
end)()
SuQ(AB3.InputChanged:Connect(function(hWH)
local OBT=hWH.UserInputType==Enum.UserInputType.MouseMovement
if hWH.UserInputState==Enum.UserInputState.Cancel then
if hWH==rxC or(klq and klq.input==hWH)or(tRG.resize and tRG.resize.input==hWH)then tRG.endGesture()end
return
end
local rJ2=tRG.resize
if rJ2 and(hWH==rJ2.input or(OBT and rJ2.input.UserInputType==Enum.UserInputType.MouseButton1))then
local C1h=((hWH.Position.X-rJ2.x)*zp7+(hWH.Position.Y-rJ2.y)*G3x)/(zp7*zp7+G3x*G3x)
tRG.values.Scale=math.clamp(math.round(100*(rJ2.start+2*C1h)),75,160)
if tRG.updateControls then tRG.updateControls()end
HRQ()
elseif klq and(hWH==klq.input or(OBT and klq.input.UserInputType==Enum.UserInputType.MouseButton1))then
if klq.start then
local AVG,rbb=math.abs(hWH.Position.X-klq.start.X),math.abs(hWH.Position.Y-klq.start.Y)
if math.max(AVG,rbb)<6 then return end
if rbb>AVG then klq=nil;return end
klq.start=nil
end
if not klq.channel and not tRG.onScreen(klq.bar)then klq=nil;return end
D72(klq,hWH.Position.X)
elseif rxC and(hWH==rxC or(OBT and rxC.UserInputType==Enum.UserInputType.MouseButton1))then
bT0=XXu+Vector2.new(hWH.Position.X,hWH.Position.Y)-ZaN;HRQ()
end
end))
SuQ(AB3.InputEnded:Connect(function(wmo)
local BtR=rxC or(tRG.resize and tRG.resize.input)
if BtR and(wmo==BtR or(wmo.UserInputType==Enum.UserInputType.MouseButton1 and BtR.UserInputType==wmo.UserInputType))then tRG.endGesture()end
if klq and(wmo==klq.input or(wmo.UserInputType==Enum.UserInputType.MouseButton1 and klq.input.UserInputType==wmo.UserInputType))then
local Jdv=klq
klq=nil
if Jdv.start and wmo.UserInputState~=Enum.UserInputState.Cancel and tRG.onScreen(Jdv.bar)
and math.abs(wmo.Position.Y-Jdv.start.Y)<6 then D72(Jdv,wmo.Position.X)end
end
end))
SuQ(AB3.WindowFocusReleased:Connect(function()
tRG.cancelDialogs()
tRG.blurred=true
tRG.endGesture()
klq,T8q=nil,nil
if XWF then lRk()end
end))
SuQ(AB3.WindowFocused:Connect(function()tRG.blurred=false end))
function NCJ.validKey(l2r)
if not NCJ.keyboardKey(l2r)then return false end
for v4v,ZXG in pairs(mwp)do if ZXG==l2r then return false end end
return true
end
function NCJ.keyboardKey(bt0)
if typeof(bt0)~="EnumItem"or bt0.EnumType~=Enum.KeyCode then return false end
local SAW=bt0.Name
if bt0==Enum.KeyCode.Unknown or bt0==Enum.KeyCode.Escape or SAW:match("^Button")
or SAW:match("^DPad")or SAW:match("^Thumbstick")or SAW:match("^World")
or bt0==Enum.KeyCode.W or bt0==Enum.KeyCode.A or bt0==Enum.KeyCode.S or bt0==Enum.KeyCode.D
or SAW=="Left"or SAW=="Right"or SAW=="Up"or SAW=="Down"
or bt0==Enum.KeyCode.Return or bt0==Enum.KeyCode.Backspace or bt0==Enum.KeyCode.Tab then return false end
return true
end


do
local function gP2(ykl,XGp)
if NCJ.validKey(ykl)and ykl~=XGp then return ykl end
for eda in("J L U I O N B M H G Y T V X Z"):gmatch("%u")do
local keU=Enum.KeyCode[eda]
if keU~=XGp and NCJ.validKey(keU)then return keU end
end
return nil
end
local BWi=gP2(Enum.KeyCode.P,Enum.KeyCode.K)
tRG.defaultKeys={autokey=BWi,menukey=gP2(Enum.KeyCode.K,BWi)}
pQE.autokey,pQE.menukey=tRG.defaultKeys.autokey,tRG.defaultKeys.menukey
end
SuQ(AB3.InputBegan:Connect(function(RvQ,rd2)
if tRG.blurred or RvQ.UserInputType~=Enum.UserInputType.Keyboard then return end
if tRG.manual and tRG.manual.key(RvQ,rd2,T8q)then return end
if tRG.closeCommunity and RvQ.KeyCode==Enum.KeyCode.Escape then tRG.closeCommunity();return end
if not rtG.Visible or not rtG.Interactable then return end
local NZz=RvQ.KeyCode
local wXn=AB3:GetFocusedTextBox()
if wXn then
tRG.cancelBinding()
if NZz==Enum.KeyCode.Escape and wXn:IsDescendantOf(nNW)then
if NCJ.profileOpen()then NCJ.cancelProfile()else
if tRG.revert[wXn]then tRG.revert[wXn]()end
wXn:ReleaseFocus(false)
end
end
return
end
if T8q then
if rd2 and NZz~=Enum.KeyCode.Escape then T8q=nil;lRk();return end
if NZz~=Enum.KeyCode.Escape and NZz~=Enum.KeyCode.Unknown then
local SQX=T8q=="menukey"and"autokey"or"menukey"
if tRG.manual and tRG.manual.bound(NZz)then DYk("Controls","That key has a manual shortcut.")
elseif pQE[SQX]==NZz then DYk("Controls","That key is already assigned.")
elseif not NCJ.validKey(NZz)then DYk("Controls","Choose a key outside movement and game controls.")
else pQE[T8q]=NZz;tRG.saveControls()end
end
T8q=nil;lRk()
elseif NZz==Enum.KeyCode.Escape and(tRG.cancelSearch()or NCJ.cancelProfile())then return
elseif not rd2 then
if XWF and(NZz==Enum.KeyCode.Left or NZz==Enum.KeyCode.Right)then
local esH=lPN.SelectedObject
local aon=tRG.steps[esH]
if aon then
if tRG.onScreen(esH)then aon(NZz==Enum.KeyCode.Left and-1 or 1);return end
end
end
if NZz==Enum.KeyCode.Escape and Yox.editorOpen then Yox.close()
elseif NZz==pQE.menukey then lUs()elseif NZz==pQE.autokey and not Yox.editorOpen and not(NCJ.profileOpen and NCJ.profileOpen())and not tRG.confirming then nxf(not rfQ.Autoplay);lRk()end
end
end))


;(function()
local DqF,IOt=xsU(CfS.Interface,"Appearance","palette","Motion & alerts","bell",MTV)
local bzw=Enum.TextXAlignment.Center
local function NRS(DQp,NSW)
local qV9=e32(DQp,36,nil,"TextButton")
local MAk=osb(qV9,"−",DQp.w-38,0,36,35,19,MTV,GVd,bzw)
osb(qV9,NSW,5,0,DQp.w-44,35,15,MTV)
local xbA={head=qV9,items={},list=DQp,title=NSW}
table.insert(tRG.sections,xbA)
DQp.section=xbA
p75(qV9,function()
xbA.closed=not xbA.closed
tRG.reflow()
end)
xbA.arrow=MAk
end
local yHe={["Bottom right"]="Lower R",["Bottom left"]="Lower L",["Top right"]="Upper R",["Top left"]="Upper L"}
function tRG.displayPreference(g2G)
local pYc=tRG.values[g2G]
if g2G=="Sidebar"and tRG.small and pYc=="Labels"then return"Auto"end
if g2G=="Position"and tRG.small then return yHe[pYc]or pYc end
return pYc
end
local function avP(SYy,hp9,AN7,ysh,DIz,HCb)
local qZ1=SYy.section
local d7s=e32(SYy,42,s0y,"Frame")
d7s.Name="Preference"..AN7
local uLJ=osb(d7s,hp9,10,0,108,42,15,B4M)
local iLm=osb(d7s,"",161,0,83,42,14,MTV,GVd,bzw)
for ViF,kEu in ipairs({uLJ,iLm})do
kEu.TextScaled=true
tRG.fit[kEu]=rQn("UITextSizeConstraint",kEu,{MinTextSize=11,MaxTextSize=kEu.TextSize})
end
local function Nzn(Gij)
local SDM=tRG.values[AN7]
local j22=tRG.options[AN7]
local jks=tRG.limits[AN7]
local qWM
if jks then qWM=math.clamp(SDM+Gij*ysh,jks[1],jks[2])
elseif j22 then qWM=j22[(table.find(j22,SDM)-1+Gij)%#j22+1]
else qWM=not SDM end
if qWM==SDM then return end
tRG.values[AN7]=qWM
tRG.apply(AN7)
tRG.save()
end
local U7b={}
for Umw,dU9 in ipairs({-1,1})do
local CiW=rWo(d7s,Umw==1 and 123 or 246,3,36,36,GX8,7,0,"TextButton")
CiW.Name=(Umw==1 and"Previous"or"Next")..AN7
local uF9=tRG.limits[AN7]and(Umw==1 and"−"or"+")or(Umw==1 and"‹"or"›")
local UYN=osb(CiW,uF9,0,-1,36,36,19,B4M,GVd,bzw)
U7b[Umw]={button=CiW,sign=UYN,glyph=uF9}
p75(CiW,function()Nzn(dU9)end)
end
local m5L=rWo(d7s,0,0,122,42,nil,0,0,"TextButton")
m5L.Name="Adjust"..AN7
p75(m5L,function()Nzn(1)end)
tRG.controls[AN7]=function()
local Mhz=tRG.displayPreference(AN7)
iLm.Text=type(Mhz)=="boolean"and(Mhz and"On"or"Off")or tostring(Mhz)..(DIz or"")
local jXF=tRG.limits[AN7]
for z8N,AAy in ipairs(U7b)do
local LRJ=not jXF or Mhz~=jXF[z8N]
if not LRJ then
local tFN=U7b[3-z8N].button
tFN.Selectable=true
tFN.Interactable=true
tRG.refocus(AAy.button,tFN)
end
AAy.button.Interactable=LRJ
AAy.button.Selectable=LRJ
AAy.sign.Text=LRJ and AAy.glyph or"·"
end
end
table.insert(qZ1.items,d7s)
tRG.register(SYy,d7s,hp9,AN7,HCb,qZ1,DIz)
end
local function ER8(cGk,PvZ,Kyc,EBn)
local PeR=Mrr(cGk,PvZ,Kyc,MTV,EBn)
table.insert(cGk.section.items,PeR)
end
NRS(DqF,"Window")
avP(DqF,"Scale","Scale",5,"%","Fit to the viewport, up to the selected scale. Drag the lower right corner on desktop.")
avP(DqF,"Density","Density",nil,nil,"Change spacing between controls in settings lists.")
avP(DqF,"Sidebar","Sidebar",nil,nil,"Choose labels on wide screens or icons everywhere. Small screens use icons.")
function tRG.resetWindow()
for FiP,VfN in ipairs({"Scale","Density","Sidebar","X","Y"})do tRG.values[VfN]=tRG.defaults[VfN]end
end
ER8(DqF,"Reset window layout","layers",function()
tRG.resetWindow()
tRG.apply()
tRG.save()
DYk("Interface","Window centered at the default scale.")
end)
NRS(DqF,"Reading")
ER8(DqF,"Reset screen warnings","bell",function()
if tRG.manual then tRG.manual.resetWarnings()end
end)
avP(DqF,"Body font","Typeface",nil,nil,"Choose the typeface for controls and body copy.")
avP(DqF,"Text size","Text",5,"%","Adjust reading text. Short labels fit the available space.")
avP(DqF,"Auto contrast","Contrast",nil,nil,"Protect text against low-contrast colors without rewriting saved swatches.")
NRS(DqF,"Surfaces")
ER8(DqF,"Themes & colors","palette",Yox.open)
avP(DqF,"Corners","Rounding",nil,nil,"Change corners on panels and buttons.")
avP(DqF,"Borders","Outline",nil,nil,"Adjust panel keylines without changing icon strokes.")
avP(DqF,"Shadow","Shadow",5,"%","Set the opacity of the window shadow.")
avP(DqF,"Transparency","Transparency",5,"%","See through the window backing. Reading surfaces stay solid.")
avP(DqF,"Scene blur","Blur",4," px","Soften the 3D background only while the menu is open. Low power pauses blur.")
NRS(IOt,"Movement")
avP(IOt,"Animation","Motion",nil,nil,"Reduced keeps short fades. Off stops transitions. System reduced motion takes priority.")
avP(IOt,"Speed","Speed",25,"%","Set transition speed. Higher values make transitions shorter.")
NRS(IOt,"Notifications")
avP(IOt,"Show","Alerts",nil,nil,"Quiet hides automatic messages. Requests and errors still receive feedback.")
avP(IOt,"Position","Position",nil,nil,"Choose a corner for messages.")
avP(IOt,"Duration","Duration",1," s","Set how long new messages stay visible.")
avP(IOt,"Width","Width",20," px","Limit message width. Narrow screens always fit.")
avP(IOt,"Stack","Stack",1,nil,"Limit concurrent notifications. Newer messages appear first.")
avP(IOt,"Alert sound","Chime",10,"%","Volume for Twisted warnings. Use Preview to listen. Zero is silent.")
ER8(IOt,"Preview notifications","bell",function()
tRG.chime(true)
DYk("Preview","Your messages appear in this corner.")
if tRG.values.Stack>1 then DYk("Second message","Use × to dismiss a message early.")end
end)
NRS(IOt,"On screen")
avP(IOt,"Hover tips","Hints",nil,nil,"Show Twisted details, compact channel names and color hints.")
avP(IOt,"Trivia","Trivia",nil,nil,"Show Gardenview trivia while farming.")
avP(IOt,"Route panel","Route",nil,nil,"Show the route on the Farm page when space allows and when minimized.")

function tRG.showAlerts(cOC)
for mpt,ADG in ipairs(tRG.sections)do
if ADG.title=="Notifications"then
ADG.closed=false
tRG.reflow()
IOt.body.CanvasPosition=Vector2.new(0,math.max(0,ADG.head.Position.Y.Offset-1))
tRG.refocus(cOC,ADG.head)
break
end
end
end
function tRG.updateControls()
for YGB,lCY in pairs(tRG.controls)do lCY()end
end
function tRG.reflow()
local qfU=({Compact=2,Comfortable=10})[tRG.values.Density]or 6
for Xa9,FHQ in ipairs({DqF,IOt})do
local EjW=0
for IN8,UBW in ipairs(tRG.sections)do
if UBW.list~=FHQ then continue end
UBW.head.Position=UDim2.fromOffset(1,EjW+1)
UBW.arrow.Text=UBW.closed and"+"or"−"
EjW+=36
for PcC,QVV in ipairs(UBW.items)do
QVV.Visible=not UBW.closed
if UBW.closed then continue end
QVV.Position=UDim2.fromOffset(1,EjW+1)
EjW+=QVV.Size.Y.Offset+qfU
end
end
FHQ.body.CanvasSize=UDim2.fromOffset(0,EjW+4)
end
for rQE,a3q in pairs(tRG.panels)do
if not a3q.dense then continue end
local QMM=0
for xBU,G7X in ipairs(a3q.slots)do
G7X.Position=UDim2.fromOffset(1,QMM+1)
QMM+=G7X.Size.Y.Offset+math.min(qfU,a3q.gap or qfU)
if qfU>6 and a3q.gap then QMM+=qfU-6 end
end
a3q.body.CanvasSize=UDim2.fromOffset(0,QMM+3)
end
end
function tRG.apply(zA4)
if not zA4 or zA4=="Typeface"or zA4=="Text"then
for ynF,qXB in pairs(tRG.text)do if ynF.Parent then tRG.type(ynF,qXB)end end
end
if not zA4 or zA4=="Rounding"or zA4=="Outline"then
for qiZ,DMw in pairs(tRG.corners)do if qiZ.Parent then tRG.stylePart(qiZ,DMw,"UICorner")end end
for rd1,uYb in pairs(tRG.borders)do if rd1.Parent then tRG.stylePart(rd1,uYb,"UIStroke")end end
end
if not zA4 or zA4=="Motion"or zA4=="Speed"then
NCJ.stopThemeMotion()
if tRG.reduced()then tRG.stopMotion(true)end
Yox.motion()
end
tRG.refreshEffects(zA4)
if not zA4 or zA4=="Contrast"then Yox.apply()end
if not zA4 or zA4=="Density"then tRG.reflow()end
if not zA4 or zA4=="Route"then XJJ()end
nNW.BackgroundTransparency=tRG.values.Transparency/100
tRG.updateControls()
tRG.arrangeAlerts()
if tRG.redraw then tRG.redraw()end
if tRG.find and WN2=="Find"then tRG.find()end
end
end)()


;(function()
local LT6,OaI=xsU(CfS.Find,"Find a setting","search","Details","book-open",RrQ)
local nVB=e32(LT6,42)
local dBj=cj7(nVB,0,2,198,"")
dBj.Name="SettingsSearch"
dBj.Size=UDim2.fromOffset(198,38)
dBj.PlaceholderText="Search settings…"
Yox.set(dBj,"PlaceholderColor3",oiq)
local q7Y=rWo(nVB,204,2,77,38,s0y,7,0,"TextButton")
local TNd=osb(q7Y,"Pinned",0,0,77,38,14,MTV,GVd,Enum.TextXAlignment.Center)
local tFR=rWo(q7Y,27,32,23,2,GX8,1)
tRG.symbols[tFR]=q7Y
local UJU,JS1={},{}
local WHa,Cjw,Egs,fCH=nil,false,false,1
local Bkd=6
local function fs3(ujy,fLs,nqa,Zvq,kKk,ixZ,Ihz)
local Zwa=osb(ujy,fLs,9,nqa,OaI.w-20,Zvq,kKk,ixZ,Ihz or GVd)
Zwa.TextWrapped=true
return Zwa
end
local d0L=e32(OaI,138,s0y)
local zAr=fs3(d0L,"",5,30,18,B4M,SdF)
local qNC=fs3(d0L,"",36,26,14,MTV)
local vuw=fs3(d0L,"",62,71,14,oiq)
vuw.TextScaled=true
rQn("UITextSizeConstraint",vuw,{MinTextSize=11,MaxTextSize=15})
local function JaN(Msh)
if Msh.pref then tRG.values[Msh.key]=tRG.defaults[Msh.key]
elseif Msh.key=="menukey"or Msh.key=="autokey"then
local CLA=tRG.defaultKeys[Msh.key]
if pQE[Msh.key=="menukey"and"autokey"or"menukey"]==CLA then
DYk("Controls","That key is already assigned. Reset both keys in Profiles.")
return false
end
pQE[Msh.key]=CLA
else
rfQ[Msh.key]=NCJ.defaults[Msh.key]
if Msh.key=="SprintBoost"then NCJ.resetBoost();kbR.syncStamina()end
end
return true
end
local function TaV(MEL)
if not WHa then return end
if MEL and not Egs then
Egs=true
tRG.find()
return
end
if MEL and WHa.section=="Window"then tRG.resetWindow()
elseif MEL then
for Kx6,O3V in ipairs(tRG.index)do
if O3V.section==WHa.section and O3V.page==WHa.page then
if O3V.key=="menukey"or O3V.key=="autokey"then pQE.menukey,pQE.autokey=tRG.defaultKeys.menukey,tRG.defaultKeys.autokey
else JaN(O3V)end
end
end
elseif not JaN(WHa)then return end
Egs=false
if WHa.pref then tRG.apply();tRG.save()end
tRG.saveControls()
lRk()
DYk("Reset",MEL and WHa.section.." restored."or WHa.title.." restored.")
tRG.find()
end
local Pc5=rWo(OaI.body,1,4,4,22,MTV,2)
Pc5.Name="SearchDestination"
Pc5.Visible=false
tRG.destination=Pc5
local FO3=Mrr(OaI,"Show in menu","chevron-right",MTV,function()
if not WHa then return end
local zDH=WHa
if zDH.pref then zDH.pref.closed=false;tRG.reflow()end
VSw(zDH.page)
zDH.list.body.CanvasPosition=Vector2.new(0,math.max(0,zDH.row.Position.Y.Offset-5))
Pc5.Parent=zDH.row
Pc5.Position=UDim2.fromOffset(1,math.floor((zDH.row.Size.Y.Offset-22)/2))
tRG.symbols[Pc5]=zDH.row
Yox.set(Pc5,"BackgroundColor3",MTV)
Pc5.Visible=true
if lPN.SelectedObject and lPN.SelectedObject:IsDescendantOf(nNW)then
local jSj=zDH.row:IsA("GuiButton")and zDH.row or nil
if not jSj then
for lTX,DMX in ipairs(zDH.row:GetChildren())do
if(DMX:IsA("GuiButton")or DMX:IsA("TextBox"))and DMX.Visible
and DMX.Interactable and DMX.Selectable~=false then
jSj=DMX
break
end
end
end
lPN.SelectedObject=jSj
end
end)
local dMU=Mrr(OaI,"Pin setting","sparkle",GIe,function()
if not WHa then return end
tRG.favorites[WHa.key]=not tRG.favorites[WHa.key]or nil
tRG.save()
Egs=false
tRG.find()
end)
local j1F=Mrr(OaI,"Restore setting","sliders-horizontal",RrQ,function()
if Egs then TaV(true)else TaV(false)end
end)
local LMy=Mrr(OaI,"Reset section","layers",pr6,function()

if Egs then Egs=false;tRG.find()else TaV(true)end
end)
local function v61()
FO3.Visible,dMU.Visible=WHa~=nil and not Egs,WHa~=nil and not Egs
local aWV=Egs and OaI.body.Size.Y.Offset<OaI.y
if Egs then


local cwb=math.max(0,OaI.y-OaI.body.Size.Y.Offset)
if OaI.body.CanvasPosition.Y~=cwb then OaI.body.CanvasPosition=Vector2.new(0,cwb)end
end
zAr.Visible,qNC.Visible=not aWV,not aWV
d0L.Position=UDim2.fromOffset(1,aWV and 191 or 1)
d0L.Size=UDim2.fromOffset(OaI.w-1,aWV and 32 or 138)
vuw.Position=UDim2.fromOffset(9,aWV and 0 or 62)
vuw.Size=UDim2.fromOffset(OaI.w-20,aWV and 32 or 71)
end
tRG.placeConfirmation=v61
for Ram=1,Bkd do
local vh9=e32(LT6,36,s0y,"TextButton")
local dJL=osb(vh9,"",9,0,243,36,15,B4M)
tRG.fitLabel(dJL)
local JGh=osb(vh9,"›",253,0,24,36,18,oiq,GVd,Enum.TextXAlignment.Center)
local KPj=rWo(vh9,2,8,3,20,GX8,1)
tRG.symbols[KPj]=vh9
JS1[Ram]={button=vh9,title=dJL,mark=JGh,indicator=KPj}
p75(vh9,function()
WHa=UJU[fCH+Ram-1]
OaI.body.CanvasPosition=Vector2.zero
Egs=false
tRG.find()
end)
end
local PjN=e32(LT6,40)
local hrk=osb(PjN,"",50,0,181,40,14,oiq,K8C,Enum.TextXAlignment.Center)
local Com={}
for Frl,QTU in ipairs({-1,1})do
local oSV=rWo(PjN,Frl==1 and 0 or 237,0,44,40,s0y,7,0,"TextButton")
osb(oSV,Frl==1 and"‹"or"›",0,0,44,40,20,B4M,GVd,Enum.TextXAlignment.Center)
Com[Frl]=oSV
p75(oSV,function()
OaI.body.CanvasPosition=Vector2.zero
fCH+=QTU*Bkd
LT6.body.CanvasPosition=Vector2.zero
WHa,Egs=nil,false
tRG.find()
if lPN.SelectedObject==oSV then lPN.SelectedObject=JS1[1].button end
end)
end
function tRG.find()
tRG.confirming=Egs
if Egs then
tRG.alertGuard=OaI.body
tRG.layoutAlerts()
elseif tRG.alertGuard==OaI.body then
tRG.alertGuard=nil
tRG.layoutAlerts()
end
local xCf=dBj.Text:lower():match("^%s*(.-)%s*$")
local m5e=xCf:gsub("%s+","")
table.clear(UJU)
for N4b,Y4B in ipairs(tRG.index)do
if(not Cjw or tRG.favorites[Y4B.key])and(Y4B.match:find(xCf,1,true)or Y4B.compact:find(m5e,1,true))then table.insert(UJU,Y4B)end
end
if fCH>#UJU or fCH<1 then fCH=1 end
if not WHa or not table.find(UJU,WHa)then WHa=UJU[fCH]end
Yox.set(q7Y,"BackgroundColor3",Cjw and MTV or s0y)
Yox.set(TNd,"TextColor3",Cjw and GX8 or MTV)
tFR.Visible=Cjw
if Cjw then Yox.set(tFR,"BackgroundColor3",GX8)end
local tY7=49
for Ar0,pGv in ipairs(JS1)do
local XHc=UJU[fCH+Ar0-1]
pGv.button.Visible=XHc~=nil
if not XHc then continue end
pGv.title.Text=XHc.title
pGv.mark.Text=tRG.favorites[XHc.key]and"★"or"›"
Yox.set(pGv.button,"BackgroundColor3",XHc==WHa and MTV or s0y)
pGv.indicator.Visible=XHc==WHa
if XHc==WHa then Yox.set(pGv.indicator,"BackgroundColor3",GX8)end
Yox.set(pGv.title,"TextColor3",XHc==WHa and GX8 or B4M)
Yox.set(pGv.mark,"TextColor3",XHc==WHa and GX8 or GIe)
tY7+=42
end
PjN.Position=UDim2.fromOffset(1,tY7)
LT6.body.CanvasSize=UDim2.fromOffset(0,tY7+43)
hrk.Text=#UJU>0 and("%d-%d / %d"):format(fCH,math.min(fCH+Bkd-1,#UJU),#UJU)or"No results"
Com[1].Visible=fCH>1
Com[2].Visible=fCH+Bkd<=#UJU
j1F.Visible,LMy.Visible=WHa~=nil,WHa~=nil
v61()
if not WHa then
tRG.refocus(OaI.body,q7Y)
OaI.body.CanvasSize=UDim2.fromOffset(0,145)
zAr.Text=Cjw and"No pinned matches"or"No matches"
qNC.Text=""
vuw.Text=Cjw and"Select Pinned again to browse every setting."
or(xCf:find("theme",1,true)or xCf:find("accent",1,true))and"Open the palette in the title bar to edit themes and colors."
or xCf:find("profile",1,true)and"Open Settings → Profiles to save, load or manage your settings."
or xCf:find("favor",1,true)and"Clear the search, choose a setting, then select Pin setting. Use Pinned to see favorites."
or xCf:find("autoplay",1,true)and"Open Farm to start or pause the farm."
or"Try a shorter word or a channel name."
return
end
OaI.body.CanvasSize=UDim2.fromOffset(0,OaI.y)
zAr.Text=WHa.title
qNC.Text=WHa.page.."  /  "..WHa.section
local x2V=WHa.pref and tRG.displayPreference(WHa.key)
if not WHa.pref then x2V=rfQ[WHa.key]end
if pQE[WHa.key]then x2V=pQE[WHa.key].Name end
if typeof(x2V)=="Color3"then x2V="#"..x2V:ToHex()end
if WHa.suffix and type(x2V)=="number"then x2V=tostring(x2V)..WHa.suffix end
j1F:FindFirstChildOfClass("TextLabel").Text=Egs and"Confirm section reset"or"Restore setting"
vuw.Text=Egs and"Reset all settings in "..WHa.section.."?"or
("Current · "..(type(x2V)=="boolean"and(x2V and"On"or"Off")or tostring(x2V)).."\n"..WHa.help)
dMU:FindFirstChildOfClass("TextLabel").Text=tRG.favorites[WHa.key]and"Unpin setting"or"Pin setting"
LMy:FindFirstChildOfClass("TextLabel").Text=Egs and"Cancel · "..WHa.section or"Reset "..WHa.section
end
local function ynd()
OaI.body.CanvasPosition=Vector2.zero
fCH,WHa,Egs=1,nil,false
LT6.body.CanvasPosition=Vector2.zero
tRG.find()
end
p75(q7Y,function()Cjw=not Cjw;ynd()end)
dBj:GetPropertyChangedSignal("Text"):Connect(ynd)
tRG.enterSearch=function()Egs=false;tRG.find()end
function tRG.cancelSearch()
if not Egs then return false end
Egs=false
tRG.find()
return true
end
tRG.find()
end)()

local kB5
;(function()
local MVe,Ltq="fxhub_dandy/configs","fxhub_dandy/recovery"
local AaU,aQp,vLB={},{},{}
local function DKB(Ds2)
local QUg={vee_version=2}
if not Ds2 then
QUg.vee_accent,QUg.vee_theme=Yox.colors()[7],Yox.snapshot()
if NCJ.snapshotPreferences then QUg.vee_ui=NCJ.snapshotPreferences()end
end
for zWx,ioU in pairs(NCJ.defaults)do
if zWx=="MachineMove"or zWx=="MoveOnMachine"or(Ds2 and zWx=="Autoplay")then continue end
local GNS=rfQ[zWx]
if typeof(ioU)=="Color3"then QUg["dh_"..zWx]={Color=GNS:ToHex(),Transparency=0}
elseif type(ioU)=="boolean"or ReM[zWx]or type(ioU)=="string"then QUg["dh_"..zWx]=GNS end
end
for Qqc,MTY in pairs(pQE)do QUg["dh_"..Qqc]={key="Enum.KeyCode."..MTY.Name}end
return QUg
end
local function NzU(Sdf)
return type(Sdf)=="string"and Sdf:match("^%x%x%x%x%x%x$")
end
local function Suq(Jky,Qo6,maE)
if Jky==nil then return Qo6 end
local M13=type(Jky)=="table"and type(Jky.key)=="string"and Jky.key:match("^Enum%.KeyCode%.(%w+)$")
if not M13 then return end
local C57,WO7=pcall(function()return Enum.KeyCode[M13]end)
if C57 and WO7 and(maE and NCJ.keyboardKey(WO7)or NCJ.validKey(WO7))then return WO7 end
return nil
end


local function TAh(P74,MzF)
if type(P74)~="string"or#P74>65536 then return end
local AVS,bXG=pcall(XMD.JSONDecode,XMD,P74)
if not AVS then return end
return tRG.parseProfile(bXG,MzF)
end
function tRG.parseProfile(IlZ,ofM)
if type(IlZ)~="table"or(IlZ.vee_version~=nil and IlZ.vee_version~=2)then return end
local eKQ,lwX={},false
local xiz={values=eKQ}
for yNJ,r0K in pairs(NCJ.defaults)do
local TFx=IlZ["dh_"..yNJ]
if TFx==nil or yNJ=="MachineMove"or yNJ=="MoveOnMachine"then continue end
if type(r0K)=="boolean"and type(TFx)=="boolean"then eKQ[yNJ]=TFx
elseif ReM[yNJ]and type(TFx)=="number"and math.abs(TFx)<math.huge then
eKQ[yNJ]=zIS(yNJ,TFx)
if eKQ[yNJ]~=TFx then lwX=true end
elseif typeof(r0K)=="Color3"and type(TFx)=="table"and NzU(TFx.Color)then eKQ[yNJ]=dP7(TFx.Color)
elseif yNJ=="PlayMode"and(TFx=="Extractor"or TFx=="Distractor"or TFx=="Survivalist"or TFx=="AbsoluteGrind")then eKQ[yNJ]=TFx
else lwX=true end
end
if IlZ.dh_autokey~=nil or IlZ.dh_menukey~=nil then
local VhC=Suq(IlZ.dh_autokey,pQE.autokey,ofM)
local QYm=Suq(IlZ.dh_menukey,pQE.menukey,ofM)
if VhC and QYm and VhC~=QYm then
xiz.farm,xiz.menu=VhC,QYm
else
lwX=true
if VhC and not QYm and VhC~=pQE.menukey then xiz.farm,xiz.menu=VhC,pQE.menukey
elseif QYm and not VhC and QYm~=pQE.autokey then xiz.farm,xiz.menu=pQE.autokey,QYm end
end
end
if Yox.validSnapshot(IlZ.vee_theme)then xiz.theme={vee_theme=IlZ.vee_theme}
elseif IlZ.vee_theme~=nil then lwX=true
elseif NzU(IlZ.vee_accent)then xiz.theme={vee_accent=IlZ.vee_accent}
elseif IlZ.vee_accent~=nil then lwX=true end
if IlZ.vee_ui~=nil then
if tRG.validSettings(IlZ.vee_ui)then
xiz.ui=IlZ.vee_ui
local Bn4,gAy,Zyo=tRG.validatePreferences(xiz.ui,false)
if Zyo then lwX=true end
else lwX=true end
end
if not next(eKQ)and not xiz.farm and not xiz.theme and not xiz.ui then return end
xiz.skipped=lwX
return xiz
end
local function qMT(AnY,ztS,KnL)
local E9g=AnY.values
if ztS and E9g.Autoplay~=nil and not(AnY.farm or AnY.ui or AnY.theme)then
local ZZH=false
for PCv in pairs(E9g)do if PCv~="Autoplay"then ZZH=true;break end end
if not ZZH then return"No settings applied. Imports skip farm state."end
end
local x8A=AnY.skipped
T8q,klq=nil,nil
if AnY.ui then
local Z8h,c5S=NCJ.restorePreferences(AnY.ui,true)
if Z8h==false or c5S then x8A=true end
end


local sIN=AnY.theme and Yox.load(AnY.theme,true)
if AnY.farm then pQE.autokey,pQE.menukey=AnY.farm,AnY.menu end
local nRs=rfQ.SprintBoost
for yGG,XsD in pairs(E9g)do if yGG~="Autoplay"then rfQ[yGG]=XsD end end
if nRs~=rfQ.SprintBoost then
if not rfQ.SprintBoost then NCJ.resetBoost()end
kbR.syncStamina()
end

if E9g.Autoplay~=nil and not ztS then
nxf(E9g.Autoplay)
if rfQ.Autoplay~=E9g.Autoplay then x8A=true end
end
if KnL then return end
tRG.saveControls()
lRk()
if AnY.theme and(not sIN or not Yox.save())then return"Theme is temporary. Check file access."end
return x8A and"Some settings could not be applied."or(ztS and"Imported. Farm state unchanged."or"Profile loaded.")
end

function tRG.loadControls()
local function jaQ(wtm)
if wtm.Version~=1 or wtm.vee_version~=2 or wtm.dh_Autoplay~=nil
or wtm.vee_theme~=nil or wtm.vee_accent~=nil or wtm.vee_ui~=nil then return end
local Z2B=tRG.parseProfile(wtm)
if not Z2B or not next(Z2B.values)then return end
return Z2B
end
local lgN,l4m=tRG.settingsFile("VeesController_Controls.json",function(Zf5)
local kz7=jaQ(Zf5)
return kz7~=nil,kz7 and(kz7.skipped or not kz7.farm)
end)
if not aNY then return end
if lgN then
local uow=jaQ(lgN)
if uow then qMT(uow,true,true)end
if type(lgN.Simple)=="boolean"then tRG.startSimple=lgN.Simple end
if type(lgN.Page)=="string"and jh2[lgN.Page]then tRG.lastPage=lgN.Page end
end
local PkO,zZ9=false,false
function tRG.saveControls()
PkO=true
tRG.queueSave()
end
function tRG.flushControls()
if not PkO then return end
PkO=false
local O40=DKB(true)
O40.Version,O40.Simple,O40.Page=1,aTO and not tRG.resumeAdvanced,tRG.lastPage or"Farm"
if l4m(O40)then
zZ9=false
else
PkO=true
if aNY and not zZ9 then
zZ9=true
DYk("Autosave","Could not save controls locally. Check file access.")
end
end
end
end
local function tUl(qQa)
local Xnu=qQa=="Factory"
T8q,klq=nil,nil
if Xnu or qQa=="Controls"then
pQE.autokey,pQE.menukey=tRG.defaultKeys.autokey,tRG.defaultKeys.menukey
rfQ.RecordDiagnostics=NCJ.defaults.RecordDiagnostics
end
if Xnu or qQa=="Theme"then Yox.load({vee_theme={name="Studio"}},true)end
if Xnu or qQa=="Interface"then NCJ.resetPreferences()end
if Xnu then
nxf(false)
for wsR,ZTe in pairs(NCJ.defaults)do
rfQ[wsR]=typeof(ZTe)=="table"and table.clone(ZTe)or ZTe
end
NCJ.resetBoost()
kbR.syncStamina()
end
lRk()
if Xnu or qQa=="Controls"then tRG.saveControls()end
if Xnu or qQa=="Theme"then return Yox.save()end
return nil
end



local function HHk(mwj,vU7)
if(utf8.len(mwj)or 0)<=vU7 then return mwj end
local NFY=math.floor(vU7*0.5)
return mwj:sub(1,utf8.offset(mwj,NFY+1)-1).."…"..mwj:sub(utf8.offset(mwj,NFY-vU7+1))
end

local function E7L(sDE,BTk)
return#sDE>0 and#sDE<=(BTk and 255 or 251)and utf8.len(sDE)and not sDE:find("[/\\:%c]")
and sDE~="."and sDE~=".."and not sDE:find("^%s")and not sDE:find("%s$")
end
local function ynk(PzI)
local XRj,rHb=pcall(readfile,PzI)
if XRj and type(rHb)=="string"then return rHb end
return nil
end


local function emZ(bkT)
return not bkT:lower():match("^.+%.cfg$")
end
local function m6c(cTm)
return Ltq.."/"..cTm:match("[^/]+$")
end


local NVK,U7U,HzV=false,0,0
local E50,Tbi=false,nil
local function xdn()return aNY and U7U==HzV end
local function B9k(yNn,...)
if not xdn()then return false end

if not E50 and Tbi then
E50=true
Tbi(true)
end
NCJ.writers=(NCJ.writers or 0)+1
local TR0=pcall(yNn,...)
tRG.writerDone()
return TR0 and aNY
end
local function Lmj(uFC,IAD)
return B9k(writefile,uFC,IAD)and ynk(uFC)==IAD and aNY
end
local function i9w(clx)
local pbb=clx:match("^(.*)/[^/]+$")
local LVu,pHi=pcall(isfile,clx)
if LVu and type(pHi)=="boolean"then return not pHi and ynk(clx)==nil end


local Dd1,grQ,To1=tRG.listFolder(pbb)
if not Dd1 or To1 or ynk(clx)~=nil then return false end
for Bho,zRE in ipairs(grQ)do
local jlv=type(zRE)=="string"and zRE:match("([^/\\]+)$")
if jlv and(pbb.."/"..jlv):lower()==clx:lower()then return false end
end
return true
end


local function vGM(eYf)
return eYf and#eYf<=65536 and not pcall(XMD.JSONDecode,XMD,eYf)
end
local epk,ezK
local function CPe(f0g,tcs)
if not TAh(tcs)then return"Could not encode profile."end
if not E7L(f0g)then return"Enter a valid profile name."end
pcall(makefolder,"fxhub_dandy")
pcall(makefolder,MVe)
local MHs=MVe.."/"..f0g..".cfg"
pcall(makefolder,Ltq)
if vLB[f0g]or(emZ(f0g)and TAh(ynk(Ltq.."/"..f0g)))then
return"Name in use by recovery. Choose a new name."
end
if emZ(f0g)and TAh(ynk(MVe.."/"..f0g))then return"Name in use. Choose a new name."end
if AaU[f0g]or not i9w(m6c(MHs))or not i9w(MHs)then
return"Name in use or folder unavailable."
end
if not Lmj(MHs,tcs)then
local uL1=ynk(MHs)
if vGM(uL1)then epk,ezK=MHs,uL1 end
return"Save unverified. Retry or use a new name."
end
return nil
end
local mqC,hiH
local function mDW(NkV,dhZ,OEI,op9)
local Lyq=TAh(dhZ)
if not Lyq or Lyq.skipped then return"Could not encode profile."end
if not OEI or ynk(NkV)~=OEI then return"File changed. Refresh and try again."end
if NkV==epk and OEI==ezK and i9w(m6c(NkV))then
if ynk(NkV)~=OEI or not Lmj(NkV,dhZ)then return"Could not verify the new file."end
epk,ezK=nil,nil
return
end

local wuT=TAh(OEI,true)
if not wuT or wuT.skipped then return"Invalid file. Save under a new name."end
pcall(makefolder,Ltq)
local Ij9=m6c(NkV)
local wcW=ynk(Ij9)
if wcW~=op9 then return"Backup changed. Refresh and try again."end
if wcW then
local qwb=TAh(wcW,true)
if(not qwb or qwb.skipped)and not(Ij9==mqC and wcW==hiH)then
return"Backup protected. Use a new name."
end
elseif not i9w(Ij9)then return"Backup unavailable. Original unchanged."end
if not xdn()then return end
if not Lmj(Ij9,OEI)then
local U5v=ynk(Ij9)
if vGM(U5v)then
if wcW then Lmj(Ij9,wcW)
else mqC,hiH=Ij9,U5v end
end
return"Backup failed. Original unchanged."
end
mqC,hiH=nil,nil
if ynk(NkV)~=OEI then return"File changed. Refresh and try again."end
if not xdn()then return end
if not Lmj(NkV,dhZ)then
local feH=ynk(NkV)
if feH==OEI then return"Write failed. Original unchanged."end
if vGM(feH)and ynk(NkV)==feH and Lmj(NkV,OEI)then
return"Write failed. Original restored."
end
return"Write not verified. Check file and backup."
end
return nil
end
local function Fwl(mht,MsI,OEa)
local KgQ=m6c(mht)
if not MsI or ynk(KgQ)~=OEa or ynk(mht)~=MsI or not xdn()then
return"File changed. Refresh and try again."
end
if not B9k(delfile,mht)or not i9w(mht)then return"Could not verify deletion."end
if OEa then
if ynk(KgQ)~=OEa or not B9k(delfile,KgQ)or not i9w(KgQ)then
return"Profile removed. Backup may remain.",true
end
elseif not i9w(KgQ)then return"Profile removed. Check backup access.",true end
return nil
end



local tuX=Q6Z.w-1
local qHS=e32(Q6Z,170)
local hqY=rWo(qHS,0,0,tuX,170)
local wcH=rWo(qHS,0,0,tuX,170,s0y,8)
wcH.Visible=false
local UTS=rWo(hqY,0,0,tuX,40,s0y,8)
osb(UTS,"Name",10,0,52,40,15)
local YIC=cj7(UTS,61,5,tuX-67,"Default")
YIC.Name="ProfileName"
local oyA=osb(wcH,"",10,6,tuX-20,26,18,B4M,SdF)
local iU2=osb(wcH,"",10,34,tuX-20,45,14,oiq)
iU2.TextScaled=true
tRG.fit[iU2]=rQn("UITextSizeConstraint",iU2,{MinTextSize=11,MaxTextSize=16})
iU2.TextWrapped=true
local w4v=cj7(wcH,10,84,tuX-20,"")
w4v.Name="ProfileInput"
for MSx,j1M in ipairs({YIC,w4v})do
j1M.ClipsDescendants=true
j1M.TextXAlignment=Enum.TextXAlignment.Left
Yox.set(j1M,"PlaceholderColor3",oiq)
rQn("UIPadding",j1M,{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})
end
function NCJ.profileOpen()return wcH.Visible or(NVK and xdn())end
local function LNW(uzD)
if NVK or not aNY then return end
NVK,HzV=true,U7U
local Zw5,cYX=pcall(uzD)
NVK=false
if E50 then
E50=false
if aNY then Tbi(false)end
end
if not xdn()then return end
if not Zw5 then DYk("Profiles","Operation failed. Check file access.")
elseif cYX then DYk("Profiles",cYX)end
end
local function XkK(Uqp,God,tUb,zPa,tAR,cYK,dRK)
local F4z=rWo(Uqp,God,tUb,zPa,36,cYK,7,1,"TextButton")
F4z.Name="Profile"..tAR
local aMo=osb(F4z,tAR,3,0,zPa-6,36,15,(cYK==s0y or cYK==dvE)and B4M or GX8,GVd,Enum.TextXAlignment.Center)

if dRK==NCJ.cancelProfile then p75(F4z,dRK)
else p75(F4z,function()LNW(dRK)end)end
return F4z,aMo
end
local hbx,x1E,yFF
local IBO=XkK(wcH,10,82,tuX-20,"Use backup",dvE,function()
if yFF then return yFF()end
return nil
end)
IBO.Visible=false
local kMS=rWo(wcH,10,36,tuX-20,81)
local function QkR()
hbx,yFF=nil,nil
IBO.Visible=false
viL(wcH)
w4v.Text=""
wcH.Visible,hqY.Visible=false,true
tRG.refocus(wcH,x1E or YIC)
x1E=nil
tRG.alertGuard=nil
tRG.layoutAlerts()
end
function NCJ.cancelProfile()
if E50 then return true end
U7U+=1
if not wcH.Visible then return false end
QkR()
return true
end
local nPp,we7=XkK(wcH,10,124,126,"Confirm",MTV,function()
if hbx then return hbx(w4v.Text)end
return nil
end)
local FDD,UMS=XkK(wcH,tuX-136,124,126,"Cancel",dvE,NCJ.cancelProfile)
Tbi=function(iiU)
FDD.Interactable=not iiU
nPp.Interactable=not iiU
UMS.Text=iiU and"Working…"or"Cancel"
end
local function VBe(dMn,qpU,bXb,BJS,ZJG,PDw,N1c)
if not xdn()then return end
hbx=BJS
kMS.Visible=false
yFF=nil
IBO.Visible=false
iU2.Visible=true
oyA.Text,iU2.Text=dMn,qpU
w4v.Visible=ZJG~=nil
w4v.TextEditable=not N1c
w4v.Text,w4v.PlaceholderText=ZJG or"",PDw or""
iU2.Size=UDim2.fromOffset(tuX-20,w4v.Visible and 45 or 80)
nPp.Visible=BJS~=nil
we7.Text,UMS.Text=bXb,BJS and"Cancel"or"Done"
Yox.set(nPp,"BackgroundColor3",(bXb=="Delete"or bXb=="Reset")and pr6 or MTV)
wcH.Visible=true
local OvH=tRG.refocus(hqY,FDD)
if OvH then x1E=OvH end
tRG.refocus(wcH,FDD)
hqY.Visible=false
Q6Z.body.CanvasPosition=Vector2.zero
tRG.alertGuard=Q6Z.body
tRG.layoutAlerts()
if w4v.Visible and not N1c then
w4v:CaptureFocus()
w4v.CursorPosition=(utf8.len(w4v.Text)or 0)+1
w4v.SelectionStart=1
end
end
local function f3y()
VBe("Restore defaults","","",nil)
iU2.Visible,kMS.Visible=false,true
end
for PaA,V7z in ipairs({"Controls","Theme","Interface","Factory"})do
local AGH=({
Controls="Restore the farm and menu keys and the diagnostics switch?",
Theme="Restore the Studio theme and clear your custom colors?",
Interface="Restore default interface preferences?",
Factory="Stop farming and restore all settings, including custom colors? Saved profiles stay intact.",
})[V7z]
XkK(kMS,((PaA-1)%2)*135,math.floor((PaA-1)/2)*43,126,V7z,V7z=="Factory"and pr6 or dvE,function()
VBe("Reset "..V7z:lower().." settings?",AGH,"Reset",function()
local Eol=tUl(V7z)
if not xdn()then return end
QkR()
if Eol==false then return"Defaults applied. Theme is temporary."end
return V7z.." defaults restored."
end)
end)
end
local czV,qJV=1,6
local Ren=e32(Q6Z,36)
local qkw=osb(Ren,"Reading saves…",5,0,tuX-95,36,15,oiq)
local dDY={}
local cRS=Q6Z.y
local K8a,Iyt,gaH,ehw,jrq
local function Gsd(uWf)
local KFx=math.max(1,math.ceil(#aQp/qJV))
czV=math.clamp(czV,1,KFx)
for k4s,GkF in ipairs(dDY)do
local Z7w=aQp[(czV-1)*qJV+k4s]
GkF[1].Visible=Z7w~=nil
GkF[2].Text=Z7w and((vLB[Z7w]and"Recover · "or"")..HHk(Z7w,vLB[Z7w]and 8 or 14))or""
GkF.name=Z7w
end
qkw.Text="Saved · "..#aQp
Q6Z.body.CanvasPosition=Vector2.new(0,uWf and cRS-42 or 0)
local Erv=math.min(qJV,#aQp-(czV-1)*qJV)
local aeA=cRS+Erv*(36+(Q6Z.gap or 6))
K8a.Visible=KFx>1
K8a.Position=UDim2.fromOffset(1,aeA+1)
gaH.Visible,ehw.Visible=czV>1,czV<KFx
Iyt.Text=czV.." / "..KFx
Q6Z.body.CanvasSize=UDim2.fromOffset(0,math.min(jrq,aeA+(KFx>1 and 42 or 0)))
end
XkK(Ren,tuX-86,0,86,"Refresh",s0y,function()
if tRG.readingProfiles then return"Still reading saves."end
NCJ.spawn(kB5)
return nil
end)
for MjF=1,qJV do
local OkA=e32(Q6Z,36,s0y,"TextButton")
local lXN=osb(OkA,"",10,0,tuX-20,36,15,B4M)
tRG.fitLabel(lXN)
dDY[MjF]={OkA,lXN}
p75(OkA,function()
if NVK then return end
QkR()
YIC.Text=dDY[MjF].name or""
Q6Z.body.CanvasPosition=Vector2.zero
end)
end
K8a=e32(Q6Z,36)
Iyt=osb(K8a,"",87,0,tuX-174,36,15,oiq,K8C,Enum.TextXAlignment.Center)
gaH=XkK(K8a,0,0,83,"Previous",s0y,function()czV-=1;Gsd(true)end)
ehw=XkK(K8a,tuX-83,0,83,"Next",s0y,function()czV+=1;Gsd(true)end)
jrq=Q6Z.y
Gsd()
qkw.Text="Reading saves…"
local function IHZ()
local m5r,SqB,uqV=tRG.listFolder(MVe)
if not aNY then return end
local Q1i,obw,mWg={},{},{}
if m5r then
for g3L,imJ in ipairs(SqB)do
local m7j=type(imJ)=="string"and imJ:match("([^/\\]+)$")
if not m7j then continue end
local NC9=m7j:match("^(.+)%.cfg$")
local kVD=NC9 or m7j
if not E7L(kVD,not NC9)then continue end
local S0H=MVe.."/"..m7j
if not NC9 then

local SNx=TAh(ynk(S0H))
if not aNY then return end
if not SNx or SNx.values.Autoplay==nil then continue end
elseif type(isfile)=="function"then
local KET,LZD=pcall(isfile,S0H)
if KET and not LZD then continue end
end
if not obw[kVD]then table.insert(Q1i,kVD)end
if NC9 or not obw[kVD]then obw[kVD]=S0H end
end
end
if not aNY then return end
local C9C,ISy=tRG.listFolder(Ltq)
if not aNY then return end
if C9C then
for wtY,YQR in ipairs(ISy)do
if not aNY then return end
local KZQ=type(YQR)=="string"and YQR:match("([^/\\]+)$")
local vke=KZQ and KZQ:match("^(.+)%.cfg$")
local tjt=vke or KZQ
if tjt and E7L(tjt,not vke)and not obw[tjt]and not mWg[tjt]then
if not vke and not TAh(ynk(Ltq.."/"..KZQ))then continue end
mWg[tjt]=KZQ
table.insert(Q1i,tjt)
end
end
end
table.sort(Q1i)
if not aNY then return end
AaU,aQp,vLB=obw,Q1i,mWg
Gsd()

if not m5r or uqV and#aQp==0 then qkw.Text="List unavailable"
elseif#aQp==0 then qkw.Text="No saves yet"end
end
kB5=function()
if tRG.readingProfiles or not aNY then return end
tRG.readingProfiles=true
qkw.Text="Reading saves…"
local ABb=pcall(IHZ)
tRG.readingProfiles=false
if aNY and not ABb then qkw.Text="Refresh to retry"end
end
tRG.indexProfiles=kB5
local function nbs(HLR,F28)
if not xdn()then return end
QkR()
YIC.Text=HLR
NCJ.spawn(kB5)
return F28
end
local function uNi(OvK)
T8q=nil
viL(hqY)
if OvK=="Export"then
local lqv=XMD:JSONEncode(DKB())
VBe("Export current settings","Copy the selected JSON to transfer your current settings.","",nil,lqv)
return
elseif OvK=="Import"then
VBe("Import settings","Applies settings. Keeps saved profiles.","Apply",function(tKA)
local uq5=TAh(tKA)
if not uq5 then return"Invalid or unsupported profile."end
local JmK=qMT(uq5,true)
if xdn()then QkR()end
return JmK
end,"","Paste JSON here")
return
elseif OvK=="Reset"then
f3y()
return
end
if tRG.readingProfiles then return"Reading saves. Try again shortly."end
local go6=YIC.Text:match("^%s*(.-)%s*$")
if not E7L(go6,emZ(go6))then return"Enter a valid profile name."end
local BfD=AaU[go6]
if not BfD and vLB[go6]and OvK=="Load"then
BfD=MVe.."/"..vLB[go6]
elseif not BfD and not vLB[go6]then
local jnM=MVe.."/"..go6..".cfg"
if#go6<=251 and ynk(jnM)then BfD=jnM
elseif(OvK=="Load"or OvK=="Save")and emZ(go6)then

local P9n=MVe.."/"..go6
local oom=TAh(ynk(P9n))
if oom and oom.values.Autoplay~=nil then BfD=P9n end
end
if not xdn()then return end
end
if OvK=="Save"and not BfD then
local VW6=CPe(go6,XMD:JSONEncode(DKB()))
if VW6 then return VW6 end
return nbs(go6,"Profile created.")
end


if not BfD and OvK=="Load"then BfD=MVe.."/"..go6..(#go6<=251 and".cfg"or"")end
if not BfD then return"Select a saved profile first."end
local qJ0=ynk(BfD)
if OvK=="Load"then
if not xdn()then return end
local RIb=TAh(qJ0)
if RIb and not RIb.skipped then return qMT(RIb)end
local cug=TAh(ynk(m6c(BfD)))
if not xdn()then return end
if RIb then
if not cug or cug.skipped then return qMT(RIb)end
local function yFd(ic9)
local slX=qMT(ic9)
if xdn()then QkR()end
return slX
end
VBe("Incomplete profile","Load valid settings only or use the last complete backup. Files stay intact.","Load valid",function()
return yFd(RIb)
end)
iU2.Size=UDim2.fromOffset(tuX-20,45)
yFF=function()return yFd(cug)end
IBO.Visible=true
return
end
if not cug and not qJ0 and not AaU[go6]and not vLB[go6]and emZ(go6)then
cug=TAh(ynk(Ltq.."/"..go6))
end
if not cug then return"Invalid or unreadable profile."end
VBe("Recover settings?","The current file could not be read. Load its last backup and save under a new name.","Recover",function()
local K5l=qMT(cug)
if xdn()then QkR()end
return K5l
end)
return
end
if not qJ0 or#qJ0>65536 then return"Unreadable or oversized profile."end
if OvK=="Save"or OvK=="Delete"then
local H0H=ynk(m6c(BfD))
local tUK=HHk(go6,14)
local TpP=tUK~=go6 and go6 or nil
VBe(OvK=="Save"and"Replace profile?"or"Delete profile?",tUK,OvK=="Save"and"Replace"or"Delete",function()
local pey,O0m
if OvK=="Save"then
if ynk(m6c(BfD))~=H0H then return"Backup changed. Refresh and try again."end
pey=mDW(BfD,XMD:JSONEncode(DKB()),qJ0,H0H)
else pey,O0m=Fwl(BfD,qJ0,H0H)end
if O0m then return nbs(go6,pey)end
if pey then return pey end
return nbs(OvK=="Delete"and""or go6,OvK=="Delete"and"Profile deleted."or"Profile saved.")
end,TpP,nil,TpP~=nil)
return
end
if not TAh(qJ0)then return"Invalid profile. Try Load to recover."end
VBe(OvK.." profile",HHk(go6,14),OvK,function(mje)
local MMd=mje:match("^%s*(.-)%s*$")
if ynk(BfD)~=qJ0 then return"File changed. Refresh and try again."end
local QNH=CPe(MMd,qJ0)
if QNH then return QNH end
if OvK=="Rename"then


local Zni=m6c(BfD)
local iqM=ynk(Zni)
local lmA=Ltq.."/"..MMd..".cfg"
if iqM then
pcall(makefolder,Ltq)
if not i9w(lmA)or not Lmj(lmA,iqM)or ynk(Zni)~=iqM then
return nbs(MMd,"Copy saved. Kept original and backup.")
end
elseif not i9w(Zni)then
return nbs(MMd,"Copy saved. Cannot verify backup access.")
end
if ynk(MVe.."/"..MMd..".cfg")~=qJ0 or(iqM and ynk(lmA)~=iqM)then
return nbs(go6,"Copy changed. Kept original and backup.")
end
local hY7,bqG=Fwl(BfD,qJ0,iqM)
if bqG then return nbs(MMd,"Renamed. Check original backup.")end
if hY7 then return nbs(MMd,"Copy saved. Original could not be removed.")end
end
return nbs(MMd,OvK=="Rename"and"Profile renamed."or"Profile duplicated.")
end,OvK=="Rename"and go6 or go6.." copy","New profile name")
return nil
end
for hn4,OgM in ipairs({{"Save","Load","Delete"},{"Duplicate","Rename"},{"Import","Export","Reset"}})do
local tkw=math.floor((tuX+7)/#OgM)-7
for Oie,W0q in ipairs(OgM)do
XkK(hqY,(Oie-1)*(tkw+7),45+(hn4-1)*44,tkw,W0q,W0q=="Save"and MTV or s0y,function()return uNi(W0q)end)
end
end
GD5.Settings:GetPropertyChangedSignal("Visible"):Connect(function()
if not GD5.Settings.Visible then QkR()end
end)
end)()
local YIa=rWo(lxy,-3,223,636,209,nil,0,0,"CanvasGroup")
local gp1=rWo(YIa,3,4,630,203)
tRG.quick,tRG.readings={},{}

do
local function zBP(aED,Brx,XVf,A0u,g1n)
local GQM=202
local QCz=rWo(gp1,aED*(GQM+12),0,GQM,105,dvE,11,2,"TextButton")
QCz.Name=XVf
local OJ8=jX2(QCz,A0u,15,14,31,g1n)
local LVz=osb(QCz,Brx,15,54,GQM-30,37,22,B4M,SdF)
LVz.TextScaled=true
rQn("UITextSizeConstraint",LVz,{MinTextSize=12,MaxTextSize=22})
local wLt=rWo(QCz,GQM-54,18,39,23,GX8,12,1)
tRG.quick[aED+1]={button=QCz,caption=LVz,track=wLt,glyph=OJ8}
local gts=rWo(wLt,3,3,17,17,oiq,9)
tRG.symbols[wLt]=QCz
tRG.symbols[gts]=wLt
local TB4
table.insert(VX6,function()
local isM=rfQ[XVf]
if isM==TB4 then return end
local Vxs=TB4~=nil and XWF and 0.15 or 0
TB4=isM
aOM(wLt,Vxs,{BackgroundColor3=isM and MTV or GX8})
aOM(gts,Vxs,{BackgroundColor3=isM and GX8 or oiq,Position=UDim2.fromOffset(isM and 19 or 3,3)})
end)
p75(QCz,function()cGF(XVf)end)
end
zBP(0,"Infinite Stamina","SprintBoost","zap",GIe)
zBP(1,"Noclip","ManualNoclip","ghost",gSF)
zBP(2,"Low power","TrueAFK","battery-charging",MTV)
end
local SoF=rWo(gp1,0,119,630,82,dvE,12,2)

local vbw={}
local function ms4(Rny,tId,YMd)
local qAN=vbw[Rny]
local puz=0
if type(tId)=="number"and type(YMd)=="number"and YMd>0 then
puz=math.round(132*math.clamp(tId/YMd,0,1))
end
if qAN.width~=puz then
aOM(qAN.fill,qAN.width and 0.18 or 0,{Size=UDim2.fromOffset(puz,4)})
qAN.width=puz
end
end
for LR9,mpm in ipairs({{"Floor","layers",gSF,yMm},{"Machines","cpu",GIe,Vce},
{"Stamina","battery-charging",MTV,BLP},{"Twisteds","ghost",pr6,N6g}})do
local eCF=13+(LR9-1)*156
local rAV={}
tRG.readings[LR9]=rAV
if LR9>1 then rAV.divider=rWo(SoF,eCF-8,13,1,56,s0y)end
rAV.icon=jX2(SoF,mpm[2],eCF,13,17,mpm[3])
rAV.title=osb(SoF,mpm[1],eCF+24,8,117,26,15,oiq)
local o1m=osb(SoF,mpm[4].Text,eCF,36,144,33,17,B4M)
rAV.value=o1m
if LR9==2 or LR9==3 then
local NAB=rWo(SoF,eCF,70,132,4,GX8,2)
rAV.bar=NAB
vbw[LR9]={fill=rWo(NAB,0,0,0,4,mpm[3],2)}
tRG.symbols[vbw[LR9].fill]=NAB
Yox.set(NAB,"BackgroundColor3",GX8)
Yox.set(vbw[LR9].fill,"BackgroundColor3",mpm[3])
end

if LR9==3 then
vbw[LR9].value=o1m
else
mpm[4]:GetPropertyChangedSignal("Text"):Connect(function()o1m.Text=mpm[4].Text end)
end
end

local function L4Z()
EVf=rWo(rtG,0,0,266,280,GX8,14,0,"CanvasGroup")
EVf.ZIndex=3
EVf.GroupTransparency=1
Q6a=rQn("UIScale",EVf,{Scale=1})
HRQ()
EVf.Name="RouteOverview"
EVf.Visible=false
local W94=osb(EVf,"",12,13,242,35,23,MTV,SdF,Enum.TextXAlignment.Center)
local TNR=dP7("50796B")
local D0N,J13=133,157
for Rl2,Ycd in ipairs({57,209})do rWo(EVf,Ycd-5,84,10,148,TNR,4)end
rWo(EVf,57,J13-5,152,10,TNR)
local LBA={
{{{-16,11},{-16,-8},{9,-8},{13,-4},{13,11},{-16,11}},{{-10,-9},{-10,-13},{3,-13},{3,-9}},{{-10,12},{-10,15}},{{8,12},{8,15}},{{1,-6},{-3,1},{2,1},{-2,8}}},
{{{-16,8},{11,8},{16,12},{12,15},{-13,15},{-17,12},{-16,8}},{{7,8},{13,-11},{7,-11}},{{9,-14},{17,-14},{17,-10},{9,-10},{9,-14}}},
{{{-14,14},{-14,-13},{14,-13},{14,14},{-14,14}},{{0,-12},{0,14}},{{-10,-1},{-7,-4},{-4,-1}},{{4,-2},{7,1},{10,-2}}},
{{{2.0,-6.0},{1.2,-3.0},{-1.0,-0.8},{-4.0,0.0},{-7.0,-0.8},{-9.2,-3.0},{-10.0,-6.0},{-9.2,-9.0},{-7.0,-11.2},{-4.0,-12.0},{-1.0,-11.2},{1.2,-9.0},{2.0,-6.0}},{{-16,13},{-16,9},{-13,5},{-8,3},{0,3},{5,5},{8,9},{8,13}},{{7,-12},{11,-11},{14,-8},{14,-4},{11,-1}},{{10,4},{14,6},{17,10},{17,13}}},
}
for CxF,MRB in ipairs(LBA)do
local sui=CxF%2==1 and 57 or 209
local Fir=CxF<=2 and 87 or 227
local ni1=rWo(EVf,sui-42,Fir-26,84,52,dvE,9,1)
for Lz4,c03 in ipairs(MRB)do
for XEN=2,#c03 do
local rdD,Gp2=c03[XEN-1],c03[XEN]
bmt(ni1,42+rdD[1],26+rdD[2],42+Gp2[1],26+Gp2[2],B4M,2.5)
end
end
end
local dp9={}
for Mwj=1,10 do dp9[Mwj]=rWo(EVf,0,0,0,3,MTV,2)end
local zH7=rWo(EVf,D0N,J13,1,1,MTV,20)
zH7.AnchorPoint=Vector2.new(0.5,0.5)
zH7.Visible=false
local K8q=0
local qaD=rWo(EVf,0,0,9,9,B4M,5,1)
qaD.AnchorPoint=Vector2.new(0.5,0.5)
local EBC=rQn("NumberValue",EVf,{Value=0})
local VdV,ARt=0,0
local nwY=rWo(EVf,0,0,266,280)
local vwI=rWo(nwY,0,0,0,3,MTV,1)
local uIn={}
for HmV,FKg in ipairs({117,149})do
local Ryf=rWo(nwY,0,0,0,2,oiq,1)
local v0o=rWo(nwY,FKg,65,16,16,GX8,8,1)
v0o.AnchorPoint=Vector2.new(0.5,0.5)
uIn[HmV]={x=FKg,arm=Ryf,well=v0o,scale=rQn("UIScale",v0o,{Scale=1}),node=rWo(v0o,4,4,8,8,oiq,4)}
end
local function bDz(vsP,Mi0,MGT,Aa9,Vwq,yQ2)
vsP.AnchorPoint=Vector2.new(0.5,0.5)
vsP.Position=UDim2.fromOffset((Mi0+Aa9)/2,(MGT+Vwq)/2)
vsP.Size=UDim2.fromOffset(math.sqrt((Aa9-Mi0)^2+(Vwq-MGT)^2)+1,yQ2)
vsP.Rotation=math.deg(math.atan2(Vwq-MGT,Aa9-Mi0))
end
local function lPs(Kh5)
if Kh5<=68 then return D0N+VdV*Kh5,J13 end
local PAF=math.pi*4
if Kh5<68+PAF then
local eiy=(Kh5-68)/8
return D0N+VdV*(68+8*math.sin(eiy)),J13+ARt*(8-8*math.cos(eiy))
end
return D0N+VdV*76,J13+ARt*(8+Kh5-68-PAF)
end
local function r1C()
local pAw=math.pi*4
local UOo=68+pAw+36

local abX=UOo*math.min(EBC.Value,1)
for AKp,CAx in ipairs(dp9)do
local JaM=AKp==1 and 0 or 68+(AKp-2)*pAw/8
local dnn=AKp==1 and 68 or(AKp==10 and UOo or JaM+pAw/8)
CAx.Visible=abX>JaM
if CAx.Visible then
local yE3,IDN=lPs(JaM)
local At6,QzP=lPs(math.min(dnn,abX))
bDz(CAx,yE3,IDN,At6,QzP,3)
end
end
local zLc,jRU=lPs(abX)
qaD.Position=UDim2.fromOffset(zLc,jRU)
local zYz=EBC.Value-1
nwY.Visible=zYz>0
if nwY.Visible then
local Qji=D0N+VdV*34
bDz(vwI,Qji,87,Qji-VdV*34*math.min(zYz/0.5,1),87,3)
local hYB=math.clamp((zYz-0.5)/0.4,0,1)
for Ga2,mqo in ipairs(uIn)do
mqo.arm.Visible=hYB>0
if mqo.arm.Visible then
bDz(mqo.arm,D0N,87,D0N+(mqo.x-D0N)*hYB,87-22*hYB,2)
end
mqo.well.Visible=zYz>0.9
if mqo.well.Visible then mqo.scale.Scale=math.min((zYz-0.9)*10,1)end
end
end
end
SuQ(EBC.Changed:Connect(r1C))
r1C()
local function yTD()
if eOu("InElevator")then return"In elevator",-1,1,RrQ end
if not rfQ.Autoplay then return"Paused",0,0,oiq end
if Iuo.routeTarget and Iuo.routeTarget.Parent then
local r4j=Iuo.routeTitle=="Treadmill"
local OZ0=zEF(Iuo.routeTarget)
local cau=OZ0 and(r4j and"Running treadmill"or"Extracting")or Iuo.routeTitle
return cau or"Machine",r4j and 1 or-1,-1,r4j and gSF or MTV,OZ0,Iuo.routeTarget
end
if Iuo.routeItem and Iuo.routeItem.Parent then
local zND=Iuo.routeItem.Name
local Z5d=zND:lower():find("candy",1,true)~=nil or zND=="BonBon"
return Z5d and"Going to candy"or"Picking up "..zND:gsub("(%l)(%u)","%1 %2"),0,0,Z5d and cWl or GIe
end
if D7d:lower():find("elevator",1,true)then return D7d,-1,1,RrQ end
if D7d=="Shopping"then return"Shopping",-1,1,GIe end
if D7d=="Waiting for floor"or D7d=="Dead / spectating"then return D7d,0,0,oiq end
if Iuo.fleeing then return"Evading",0,0,pr6 end
return"Exploring",0,0,MTV
end
local Ddq=false
local tZN,Fdq,wfz
local dcK=0
local function y3F(tJv)
if dcK==tJv then return end
dcK=tJv
local N4Q=EBC.Value
local ozc=math.abs(math.min(tJv,1)-math.min(N4Q,1))
local Dfg=math.abs(math.max(tJv-1,0)-math.max(N4Q-1,0))
local YUz=ozc*(tJv>N4Q and 0.75 or 0.45)+Dfg*0.4
aOM(EBC,YUz,{Value=tJv},XJJ,Enum.EasingDirection.InOut)
end
XJJ=function()
local R7d=tRG.values.Route and rfQ.Autoplay and(not XWF or(WN2=="Farm"and not Yox.editorOpen and not tRG.small))
if R7d~=Ddq then
Ddq=R7d
EVf.Visible=true
aOM(ATP,0.24,{Value=R7d and 278 or 0})
aOM(EVf,0.18,{GroupTransparency=R7d and 0 or 1},function()
EVf.Visible=Ddq
end)
end
if not R7d then return end
local Hpa,EQ3,YvS,IeF,fDt,d6f=yTD()
local ggC=EQ3~=VdV or YvS~=ARt or d6f~=Fdq or(d6f==nil and Hpa~=tZN)
if ggC and EBC.Value>0 then
y3F(0)
return
end
if ggC or Hpa~=tZN then
tZN,Fdq,wfz=Hpa,d6f,nil
W94.Text=Hpa;Yox.set(W94,"TextColor3",IeF)
VdV,ARt=EQ3,YvS
Yox.set(vwI,"BackgroundColor3",IeF)
for ala,aio in ipairs(dp9)do Yox.set(aio,"BackgroundColor3",IeF)end
end
zH7.Visible=Hpa=="Exploring"and not tRG.reduced()
if zH7.Visible and os.clock()>=K8q then
K8q=os.clock()+2
aOM(zH7,0,{Size=UDim2.fromOffset(8,8),BackgroundTransparency=0.45})
aOM(zH7,1,{Size=UDim2.fromOffset(30,30),BackgroundTransparency=1})
end
if fDt then
local rqs=math.clamp(WzX(d6f),0,1)
if rqs~=wfz then
wfz=rqs
for zeE,XaV in ipairs(uIn)do
aOM(XaV.node,0.18,{BackgroundColor3=oiq:Lerp(IeF,math.clamp(rqs*2-zeE+1,0,1))})
end
end
end
if fDt and EBC.Value>=1 then
y3F(2)
else
y3F(EQ3==0 and 0 or 1)
end
end
table.insert(VX6,XJJ)
end
L4Z()
local Atp=rWo(fnt,0,17,163,36,GX8,10,1)
local a7j,WGu,q9d={},{},{}
tRG.lastPage="Farm"
local rFp=rQn("NumberValue",nNW,{Name="AdvancedAmount",Value=0})
local Wxk="discord.gg/4vmQzwzvUD"

local seB=rWo(nNW,14,84,636,49,nil,0,0,"CanvasGroup")
local EWa=rWo(seB,3,3,432,43,dvE,10,1,"TextButton")
local GXV=rWo(seB,447,3,186,43,dvE,10,1,"TextButton")
GXV.Name="DiscordBanner"
jX2(EWa,"sliders-horizontal",14,11,21,MTV)
jX2(GXV,"radio",12,11,21,GIe)
tRG.exploreText=osb(EWa,"Explore advanced controls  ›",46,0,375,43,16,B4M)
tRG.hintNames[EWa]="Open Advanced"
tRG.communityText=osb(GXV,"Community  ›",41,0,135,43,16,MTV,GVd,Enum.TextXAlignment.Center)
tRG.farmFit=rQn("UIScale",CfS.Farm,{Scale=1})
tRG.routine=MOQ
tRG.feed=eHS


function tRG.layout(xKc,XqU)
local sM3=NCJ.smallView(XqU)
local DJO=sM3 or tRG.values.Sidebar=="Icons"
local Y0H=tRG.tight and 50 or DJO and 64 or 184
local H7B=tRG.slim and 328 or sM3 and math.clamp(math.floor((XqU.Y-14)/0.9),370,581)or 581
tRG.compact=DJO
if tRG.small~=sM3 then
tRG.small=sM3
tRG.controls.Sidebar()
tRG.controls.Position()
if WN2=="Find"and tRG.find then tRG.find()end
end
zp7,G3x=664+(Y0H-2)*xKc,H7B+(tRG.slim and 0 or 3*xKc)
if tRG.inPortrait then return end
if tRG.lastHeight==H7B and tRG.lastCompact==DJO then return end
tRG.lastHeight,tRG.lastCompact=H7B,DJO
mZd.Size=UDim2.fromOffset(Y0H,H7B-(tRG.slim and 54 or 72))
pm3.Size=UDim2.fromOffset(2,H7B-(tRG.slim and 54 or 72))
olw.Visible=not DJO
for pXJ,sDN in ipairs(rhD)do
sDN.bar.Visible=true
sDN.bar.Position=UDim2.fromOffset(DJO and 12 or 18,O65(sDN.index)-11)
sDN.bar.Size=UDim2.fromOffset(DJO and Y0H-24 or 148,2)
end
for f8q,QAC in pairs(jh2)do
local XHE=O65(QAC.index)
QAC.button.Size=UDim2.fromOffset(tRG.tight and 40 or DJO and 44 or 154,38)
QAC.button.Position=UDim2.fromOffset(tRG.tight and 4 or DJO and 9 or 14,XHE)
QAC.title.Visible=not DJO
QAC.mark.Position=UDim2.fromOffset(DJO and 0 or 143,10)
QAC.icon.Position=UDim2.fromOffset(tRG.tight and 10 or DJO and 12 or 10,9)
end
mZd.CanvasSize=UDim2.fromOffset(0,O65(#AcW)+38+(DJO and 14 or 42))
tRG.revealTab()
local zYp=581-H7B-(tRG.slim and 26 or 0)
for o11,DAk in pairs(GD5)do
DAk.Size=UDim2.fromOffset(638,489-zYp)
end
for Oin,ghC in pairs(tRG.panels)do
local xh5=ghC.baseHeight-zYp+((tRG.slim and ghC.page=="Farm")and 52 or 0)
Oin.Size=UDim2.fromOffset(Oin.Size.X.Offset,xh5)
ghC.body.Size=UDim2.fromOffset(ghC.body.Size.X.Offset,xh5-ghC.body.Position.Y.Offset-8)
end
zTX.Size=UDim2.fromOffset(636,269-zYp+(tRG.slim and 52 or 0))


local dr4=H7B>=490
local Yt5=math.min(1,(H7B-(tRG.slim and 70 or 102)-(dr4 and 56 or 0))/359)
tRG.deckRatio=tRG.shortWide and 1 or Yt5
tRG.hasHint=dr4
local AAp=H7B<408 or tRG.tight
tRG.fullEditor=AAp
tRG.editor.fit.Scale=math.min(1,(H7B-(AAp and 4 or 76))/((tRG.shortWide or tRG.tight)and 359 or 415))
tRG.editor.layer.AnchorPoint=Vector2.new(0,AAp and 73/H7B or 0)
tRG.editor.layer.Size=UDim2.new(1,0,1,AAp and 0 or-73)
if tRG.reflow then tRG.reflow()end
end



;(function()
local SFj={}
local ANs=rQn("UIScale",Atp,{Scale=1})
local Fw3=rQn("UIScale",CWm,{Scale=1})
local WU1=rQn("UIScale",Qa8,{Scale=1})
local function SL8(CqQ,QxU,yzY)
local IRP=SFj[CqQ]
if not IRP then IRP={};SFj[CqQ]=IRP end
if IRP[QxU]==nil then IRP[QxU]=CqQ[QxU]end
CqQ[QxU]=yzY
end
local function Vfq(z6P,iWk,SKI,DIu,WdF)
if iWk then SL8(z6P,"Position",UDim2.fromOffset(iWk,SKI))end
if DIu then SL8(z6P,"Size",UDim2.fromOffset(DIu,WdF))end
end
local function vrg(HOa)
return HOa.X>0 and HOa.X<620
and(HOa.Y>HOa.X or(HOa.X<480 and(HOa.Y-4)*712>=(HOa.X-4)*464)or(HOa.X<561 and HOa.Y>=418))
end


local KQl={height=728,step=69,quick=58,meters=162,pitch=77,value=36,bar=70,tabs=61,tab=51,hint=55,divider=56,mark=16}
local vt9={height=632,step=51,quick=45,meters=128,pitch=62,value=23,bar=56,tabs=53,tab=46,hint=47,divider=48,mark=14}
local o9a={height=540,step=47,quick=42,meters=100,pitch=50,value=17,bar=45,tabs=43,tab=38,hint=0,divider=38,mark=10}
local function rHu(Koa)
if Koa.Y<490 then return o9a end
return Koa.Y<590 and vt9 or KQl
end
local function qTQ()
local Wde=table.find(Yox.order,Yox.edited and"Custom"or Yox.name)
if Wde then Yox.positionPreset(Wde,0)end
end
local function fkx()
for tsO,oPE in pairs(tRG.smallInputs)do
local niu=tsO.Size
local JqP=(tRG.tight or tRG.micro)and oPE==32 and 36 or oPE
if tsO.Parent and(tRG.slim or tRG.micro or oPE==32)and niu.Y.Offset<JqP then
if JqP==36 then
local FZp=tsO.Position
SL8(tsO,"Position",UDim2.new(FZp.X.Scale,FZp.X.Offset,FZp.Y.Scale,FZp.Y.Offset-2))
end
SL8(tsO,"Size",UDim2.new(niu.X.Scale,niu.X.Offset,0,JqP))
end
end
end
local function GHB()
SL8(ANs,"Scale",1.07)
SL8(Fw3,"Scale",1.11)
Vfq(Eqi,17,4)
Vfq(nzV,78,-2)
Vfq(rtj,79,34)
Vfq(Ynl,0,34)
Vfq(GyW,0,52)
SL8(Lq9,"Size",UDim2.new(1,-409,0,52))
Vfq(lgf,18,84,164,46)
fkx()
end



local function Y6H(CqU)
local yWM=CqU and 46 or 57
local Si6=CqU and 54 or 61
local tPL=yWM+9
Vfq(YIa,-3,219,636,tPL+Si6+8)
Vfq(gp1,3,4,630,tPL+Si6)
for Lx1,B5t in ipairs(tRG.quick)do
Vfq(B5t.button,(Lx1-1)*214,0,202,yWM)
SL8(B5t.glyph,"Visible",false)
Vfq(B5t.caption,11,math.floor((yWM-37)/2),136,37)
Vfq(B5t.track,153,math.floor((yWM-23)/2))
end
Vfq(SoF,0,tPL,630,Si6)
for dci,u18 in ipairs(tRG.readings)do
local iBK=13+(dci-1)*156
Vfq(u18.icon,iBK,CqU and 5 or 8)
Vfq(u18.title,iBK+24,CqU and 1 or 4,117,24)
Vfq(u18.value,iBK,CqU and 20 or 24,144,26)
if u18.bar then Vfq(u18.bar,iBK,Si6-8)end
if u18.divider then Vfq(u18.divider,iBK-8,6,1,Si6-12)end
end
end
function tRG.shortFarm(ZDv)
if not tRG.slim then return end
local rqA=ZDv>=0.5
if rqA==tRG.shortHero then return end
tRG.shortHero=rqA
SL8(tRG.heroLeft,"Visible",not rqA)
SL8(tRG.heroRight,"Visible",not rqA)
if rqA then
Vfq(QJe,nil,nil,630,89)
SL8(QJe,"ClipsDescendants",true)
SL8(WU1,"Scale",0.64)
Vfq(Qa8,501,1)
Vfq(k4Q,234,9,160,21)
if tRG.heroModeBtn then Vfq(tRG.heroModeBtn,86,9,140,21)end
Vfq(r9m,nil,nil,251,48)
SL8(r9m,"TextSize",32)
Vfq(lgf,290,4,164,42)
Vfq(tRG.decisionHost,290,46,205,42)
for olj,i1q in ipairs(tRG.decision)do Vfq(i1q,nil,nil,204,i1q.Size.Y.Offset)end
Vfq(tRG.thinkBar,0,95,630,44)
Vfq(tRG.thinkFxClip,0,0,630,44)
Vfq(zTX,-3,147)
else
Vfq(QJe,nil,nil,630,141)
SL8(QJe,"ClipsDescendants",false)
SL8(WU1,"Scale",1)
Vfq(Qa8,450,5)
Vfq(k4Q,234,9,180,21)
if tRG.heroModeBtn then Vfq(tRG.heroModeBtn,86,9,140,21)end
Vfq(r9m,nil,nil,405,48)
SL8(r9m,"TextSize",41)
Vfq(lgf,18,84,164,46)
Vfq(tRG.decisionHost,198,86,245,42)
for alk,e6d in ipairs(tRG.decision)do Vfq(e6d,nil,nil,245,e6d.Size.Y.Offset)end
Vfq(tRG.thinkBar,0,155,630,54)
Vfq(tRG.thinkFxClip,0,0,630,54)
SL8(tRG.thinkMeta,"Visible",true)
Vfq(tRG.thinkMeta,148,7,260,22)
Vfq(tRG.thinkPill,502,7,112,22)
Vfq(tRG.thinkTrack,16,38,598,5)
Vfq(tRG.thinkHit,10,29,610,24)
for GG4,X8s in ipairs(tRG.thinkTicks)do
local OLG=math.round(((GG4-1)/3)*598)-1
Vfq(X8s,math.clamp(OLG,0,596),-2,2,9)
end
Vfq(zTX,-3,223)
end
end
function tRG.prepareLayout(KX1)
local Zvs=vrg(KX1)and KX1.Y<421
local nGx=not Zvs and KX1.Y<384 and KX1.X>KX1.Y
local R5d=nGx and KX1.Y<330
local AdU=KX1.X<562 and KX1.X>KX1.Y and not vrg(KX1)
if tRG.inPortrait and vrg(KX1)and tRG.micro==Zvs and tRG.phoneLayout==rHu(KX1)then return end
if not tRG.inPortrait and R5d==(tRG.slim==true)and tRG.shortWide==nGx and tRG.tight==AdU and tRG.micro==Zvs then return end
tRG.slim,tRG.shortWide,tRG.tight=R5d,nGx,AdU
tRG.micro=Zvs
tRG.shortHero=nil
tRG.inPortrait,tRG.phoneLayout=false,nil
for iWz,sJ8 in pairs(SFj)do
for KNd,GvG in pairs(sJ8)do iWz[KNd]=GvG end
end
table.clear(SFj)
tRG.lastHeight=nil
if R5d then GHB()end
if AdU then

SL8(ANs,"Scale",1.14)
SL8(Fw3,"Scale",1.14)
SL8(rtj,"TextSize",15)
end
if AdU or Zvs then
for guZ,JG5 in ipairs(fAt.slots)do
Vfq(JG5,nil,nil,JG5.Size.X.Offset,36)
for RgF,VqI in ipairs(JG5:GetChildren())do
if VqI:IsA("GuiObject")then
local r0Z=VqI.Position
SL8(VqI,"Position",UDim2.new(r0Z.X.Scale,r0Z.X.Offset,r0Z.Y.Scale,r0Z.Y.Offset+2))
end
end
end
if AdU and not R5d then fkx()end
end
if nGx then Y6H(R5d)end
if nGx or AdU then


local bU3=tRG.editor
Vfq(bU3.panel,nil,nil,630,359)
Vfq(bU3.heading,nil,nil,162,45)
SL8(bU3.heading,"Text","Themes")
SL8(bU3.emblem,"Visible",false)
Vfq(bU3.picker,0,51,205,253)
Vfq(bU3.right,212,0)
Vfq(bU3.reset,1,315,96,42)
Vfq(bU3.done,105,315,96,42)
for qvc,jTj in ipairs({bU3.reset,bU3.done})do
Vfq(jTj:FindFirstChildOfClass("TextLabel"),0,0,96,42)
end
end
qTQ()
end
local function qEv(kkl)
local LAF=tRG.editor
tRG.fullEditor=false
LAF.layer.AnchorPoint=Vector2.zero
LAF.layer.Size=UDim2.new(1,0,1,-73)
Vfq(LAF.panel,nil,nil,418,kkl==o9a and 512 or 626)
SL8(LAF.fit,"Scale",kkl==o9a and 0.86 or 0.89)
Vfq(LAF.heading,nil,nil,172,45)
SL8(LAF.heading,"Text","Themes")
SL8(LAF.emblem,"Visible",false)
Vfq(LAF.reset,202,2)
Vfq(LAF.done,308,2)
Vfq(LAF.picker,3,53,412,kkl==o9a and 91 or 184)
SL8(LAF.picker,"CanvasSize",UDim2.fromOffset(0,math.ceil(#Yox.order/2)*45+3))
for xd4,nye in ipairs(LAF.presets)do
Vfq(nye.button,2+(xd4-1)%2*205,2+math.floor((xd4-1)/2)*45)
if kkl==o9a then
Vfq(nye.title,nil,nil,128,40)
for Wqz,Z3o in ipairs(nye.chips)do Vfq(Z3o,136+(Wqz-1)*16,11,13,18)end
end
end
Vfq(LAF.right,0,kkl==o9a and 151 or 252)
qTQ()
end
local function Qqw(faZ)
local vGK=faZ~=KQl
Vfq(seB,14,vGK and 130 or 137,372,49)
Vfq(EWa,nil,nil,198,43)
Vfq(GXV,212,3,157,43)
SL8(tRG.exploreText,"Text","All controls  ›")
Vfq(tRG.exploreText,nil,nil,145,43)
Vfq(tRG.communityText,36,0,119,43)
local rry=faZ.step
local tvf=rry*3+faZ.meters
if tRG.thinkBar then
Vfq(tRG.thinkBar,0,151,366,48)
Vfq(tRG.thinkFxClip,0,0,366,48)
Vfq(tRG.thinkMeta,0,0,0,0)
SL8(tRG.thinkMeta,"Visible",false)
Vfq(tRG.thinkPill,248,6,106,22)
Vfq(tRG.thinkTrack,14,35,338,5)
Vfq(tRG.thinkHit,8,25,350,22)
for N7w,Dz2 in ipairs(tRG.thinkTicks)do
local DIX=math.round(((N7w-1)/3)*338)-1
Vfq(Dz2,math.clamp(DIX,0,336),-2,2,9)
end
end
Vfq(YIa,-3,211,372,tvf+8)
Vfq(gp1,3,4,366,tvf)
for f0d,S9b in ipairs(tRG.quick)do
Vfq(S9b.button,0,(f0d-1)*rry,366,faZ.quick)
Vfq(S9b.caption,60,math.floor((faZ.quick-37)/2),232,37)
Vfq(S9b.track,309,math.floor((faZ.quick-23)/2))
if vGK then Vfq(S9b.glyph,15,math.floor((faZ.quick-31)/2))end
end
Vfq(SoF,0,rry*3,366,faZ.meters)
for NID,qk0 in ipairs(tRG.readings)do
local eXH=21+(NID-1)%2*179
local nbT=math.floor((NID-1)/2)*faZ.pitch
Vfq(qk0.icon,eXH,nbT+(vGK and 6 or 13))
Vfq(qk0.title,eXH+24,nbT+(vGK and 1 or 8))
Vfq(qk0.value,eXH,nbT+faZ.value)
if qk0.divider then
SL8(qk0.divider,"Visible",NID%2==0)
Vfq(qk0.divider,eXH-18,nbT+(vGK and 6 or 13),1,faZ.divider)
end
if qk0.bar then Vfq(qk0.bar,eXH,nbT+faZ.bar)end
end
SL8(QJe,"ClipsDescendants",true)
SL8(WU1,"Scale",0.58)
SL8(tRG.heroLeft,"Visible",false)
SL8(tRG.heroRight,"Visible",false)
SL8(r9m,"TextSize",25)
Vfq(r9m,nil,nil,192,48)
Vfq(k4Q,228,9,92,21)
if tRG.heroModeBtn then Vfq(tRG.heroModeBtn,86,9,134,21)end
if tRG.fact then Vfq(tRG.fact,nil,nil,188,52)end
end
local function LfO(FIp)
local lPE=(KQl.height-FIp.height)/2
for jSp,dA4 in pairs(GD5)do
if jSp~="Farm"then dA4.Size=UDim2.fromOffset(320,588-lPE*2)end
end
for vzt,QIA in pairs(tRG.panels)do
local Tvj=vzt.Parent==zTX
local kw7=vzt.Position.X.Offset>200
local U4c=Tvj and(kw7 and 219-lPE or 4)or(kw7 and 294-lPE or 0)
local uuk=(Tvj and 203 or 282)-lPE

if FIp==o9a and QIA.page=="Settings"then
uuk+=kw7 and 44 or-44
if kw7 then U4c-=44 end
end
local Cis=Tvj and(kw7 and 12 or 0)or 0
Vfq(vzt,Cis,U4c,vzt.Size.X.Offset,uuk)
QIA.body.Size=UDim2.fromOffset(QIA.body.Size.X.Offset,uuk-QIA.body.Position.Y.Offset-8)
end
Vfq(zTX,-3,211,326,422-lPE*2)
mZd.Size=UDim2.fromOffset(64,586-lPE*2)
pm3.Size=UDim2.fromOffset(2,586-lPE*2)
mZd.CanvasSize=UDim2.fromOffset(0,FIp.tabs*(#AcW-1)+FIp.tab+16)
mZd.CanvasPosition=Vector2.zero
SL8(olw,"Visible",false)
for bRO,VXc in ipairs(rhD)do SL8(VXc.bar,"Visible",false)end
for uQ4,nik in pairs(jh2)do
local v0Q=8+(nik.index-1)*FIp.tabs
nik.button.Size=UDim2.fromOffset(49,FIp.tab)
nik.button.Position=UDim2.fromOffset(8,v0Q)
SL8(nik.title,"Visible",false)
nik.icon.Position=UDim2.fromOffset(14,math.floor((FIp.tab-19)/2))
nik.mark.Position=UDim2.fromOffset(0,FIp.mark)
end
end
function tRG.portrait(nxL,oee)
if not vrg(oee)then return end


local V8c=rHu(oee)
local fdv=tRG.micro
zp7,G3x=400,V8c.height-(fdv and 76 or 0)
if not tRG.inPortrait then
tRG.inPortrait,tRG.phoneLayout=true,V8c
tRG.endGesture()
SL8(ANs,"Scale",fdv and 1.06 or 1.26)
SL8(Fw3,"Scale",fdv and 1.07 or 1.28)
if fdv then

for fwS,eMX in ipairs({Eqi,nzV,rtj})do SL8(eMX,"Visible",false)end
Vfq(Ynl,0,34)
Vfq(GyW,0,52)
Vfq(Lq9,nil,nil,21,53)
Vfq(CWm,nil,nil,101,34)
for sW7,DRg in ipairs(a7j)do
Vfq(DRg,DRg.Position.X.Offset,1,DRg.Size.X.Offset,34)
end
else Vfq(Lq9,nil,nil,284,69)end
Qqw(V8c)
LfO(V8c)
fkx()
qEv(V8c)
if fdv then
tRG.fullEditor=true
tRG.editor.layer.AnchorPoint=Vector2.new(0,73/G3x)
tRG.editor.layer.Size=UDim2.fromScale(1,1)
end
end
tRG.farmFit.Scale=1
nzV.TextSize=23
nzV.Size=UDim2.fromOffset(210,37)
rtj.Size=UDim2.fromOffset(210,15)
fnt.Size=UDim2.fromOffset(zp7,fdv and 53 or 71)
Ynl.Size=UDim2.fromOffset(zp7,19)
GyW.Size=UDim2.fromOffset(zp7,3)
Atp.Position=fdv and UDim2.fromOffset(22,7)or UDim2.fromOffset(17,82)
CWm.Position=fdv and UDim2.fromOffset(200,9)or UDim2.fromOffset(253,84)
Yox.shortcut.Position=fdv and UDim2.fromOffset(314,8)or UDim2.fromOffset(zp7-102,17)
jL9.Position=fdv and UDim2.fromOffset(356,8)or UDim2.fromOffset(zp7-56,17)
seB.Visible=V8c~=o9a and nxL<0.5 and not Yox.editorOpen
local dns=V8c.hint
l6Q.Position=UDim2.fromOffset(63*nxL,(fdv and-26 or 50)+dns*(1-nxL))
mZd.Position=UDim2.fromOffset(-64*(1-nxL),fdv and 54 or 129)
pm3.Position=UDim2.fromOffset(64*nxL-2,fdv and 54 or 129)
GD5.Farm.Size=UDim2.fromOffset(374-48*nxL,V8c.height-140-dns*(1-nxL))
CfS.Farm.Position=UDim2.fromOffset(4,4)
local r9F=366-52*nxL
Vfq(QJe,nil,nil,r9F,141)
Vfq(Qa8,r9F-100,8)
for Wyw,fge in ipairs(tRG.decision)do
Vfq(fge,nil,nil,r9F-208,fge.Size.Y.Offset)
end
end
end)()
local function pow()
tRG.hint(nil,false)
local f24=rFp.Value
local skz=rtG.AbsoluteSize
tRG.prepareLayout(skz)
tRG.layout(f24,skz)
tRG.shortFarm(f24)
local LUI=tRG.tight and 50 or tRG.compact and 64 or 184
local L7z=tRG.deckRatio+(1-tRG.deckRatio)*f24
tRG.farmFit.Scale=L7z
CfS.Farm.Position=UDim2.fromOffset(4+315*(1-L7z),4)
GD5.Farm.Size=UDim2.fromOffset(638,math.max(489-(584-G3x)+(tRG.slim and 29 or 0),(tRG.shortWide and 344 or 425)*L7z+8))
seB.GroupTransparency=math.min(1,f24*2)
seB.Visible=f24<0.5 and tRG.hasHint
nzV.TextSize=math.round((tRG.tight and 18 or tRG.slim and 20 or 22)+(tRG.tight and 5 or tRG.compact and 3 or 7)*f24)
nNW.Size=UDim2.fromOffset(zp7,G3x)
fnt.Size=UDim2.fromOffset(zp7,tRG.slim and 53 or 71)
Ynl.Size=UDim2.fromOffset(zp7,19)
GyW.Size=UDim2.fromOffset(zp7,3)
local sEz=zp7-(tRG.tight and 421 or tRG.slim and 404 or 382)
local j6S=sEz-14
if not tRG.inPortrait then
Lq9.Size=UDim2.fromOffset(math.max(0,sEz-8),tRG.slim and 52 or 69)
end
nzV.Size=UDim2.fromOffset(j6S-78,37)
rtj.Size=UDim2.fromOffset(j6S-79,15)
Atp.Position=UDim2.fromOffset(sEz,tRG.slim and 7 or 17)
CWm.Position=UDim2.fromOffset(zp7-(tRG.tight and 225 or tRG.slim and 221 or 211),tRG.slim and 9 or 19)
Yox.shortcut.Position=UDim2.fromOffset(zp7-102,tRG.slim and 8 or 17)
jL9.Position=UDim2.fromOffset(zp7-56,tRG.slim and 8 or 17)
l6Q.Position=UDim2.fromOffset((LUI-1)*f24,tRG.slim and-26 or(tRG.hasHint and 56 or 0)*(1-f24))
mZd.Position=UDim2.fromOffset(-LUI*(1-f24),tRG.slim and 55 or 73)
mZd.Visible=f24>0 and not Yox.editorOpen
pm3.Position=UDim2.fromOffset(LUI*f24-2,tRG.slim and 55 or 73)
pm3.Visible=mZd.Visible
mZd.ScrollBarImageTransparency=f24>0 and 0.25 or 1
zTX.Visible=f24>0
zTX.GroupTransparency=math.min(1,(1-f24)*2)
YIa.Visible=f24<1
YIa.GroupTransparency=math.min(1,f24*2)
tRG.grip.Visible=not tRG.small and not Yox.editorOpen
if tRG.portrait then tRG.portrait(f24,skz)end


local f1y=Yox.editorOpen and tRG.inPortrait
local dkQ=Yox.editorOpen and tRG.fullEditor
if dkQ then
tRG.refocus(fnt,tRG.editor.done)
elseif f1y then
tRG.refocus(Atp,tRG.editor.done)
tRG.refocus(CWm,tRG.editor.done)
end
fnt.Interactable=not dkQ
Atp.Interactable=not f1y
CWm.Interactable=not f1y
if tRG.confirming then tRG.placeConfirmation()end
tRG.location()
HRQ()
end
tRG.redraw=pow
SuQ(rFp.Changed:Connect(pow))
local function sCl(BTL)
Yox.close(true)
if WN2 and aTO==BTL then tRG.savePalette();return end
local TTg=WN2==nil
if not TTg then tRG.resumeAdvanced=nil end
aTO=BTL
T8q,klq=nil,nil
mZd.Interactable=not aTO
zTX.Interactable=not aTO
YIa.Interactable=aTO
VSw(aTO and"Farm"or tRG.lastPage)
if not TTg then tRG.saveControls()end
aOM(rFp,TTg and 0 or 0.36,{Value=aTO and 0 or 1},pow)
for Dg8,Umy in ipairs(a7j)do
local joS=(Dg8==1)==aTO
Yox.set(Umy,"BackgroundColor3",joS and MTV or GX8)
Yox.set(WGu[Dg8],"TextColor3",joS and GX8 or B4M)
q9d[Dg8].Visible=joS
if joS then Yox.set(q9d[Dg8],"BackgroundColor3",GX8)end
end
HRQ()
tRG.savePalette()
end
function tRG.switchMode(PVf)
if not PVf and aTO and tRG.manual then
tRG.manual.requestAdvanced()
else
sCl(PVf)
end
end
p75(EWa,function()tRG.switchMode(false);tRG.refocus(EWa,a7j[2])end)
for q5B,lE3 in ipairs({"Simple","Advanced"})do
local Hur,vAs=q5B==1 and 3 or 75,q5B==1 and 69 or 85
local elN=rWo(Atp,Hur,2,vAs,32,GX8,7,0,"TextButton")
a7j[q5B]=elN
local awk=rWo(elN,math.floor(vAs/2)-8,27,16,2,GX8,1)
tRG.symbols[awk]=elN
q9d[q5B]=awk
WGu[q5B]=osb(elN,lE3,3,1,vAs-6,30,15,B4M,GVd,Enum.TextXAlignment.Center)
if q5B==2 then tRG.modeCaption=WGu[q5B];elN.Name="Advanced"end
p75(elN,function()tRG.switchMode(q5B==1)end)
end

local function Qyi()
if not rtG.Interactable then return end
rtG.Interactable=false
viL(rtG)
local H2g=rWo(v0B,0,0,460,214,GK7,18,3,"CanvasGroup")
H2g.ZIndex=2
H2g.Name="DiscordPrompt"
H2g.AnchorPoint=Vector2.new(0.5,0.5)
H2g.Position=UDim2.fromScale(0.5,0.5)
local iwD=rQn("UIScale",H2g,{Scale=1})

local function Dej()
local c1O=rtG.AbsoluteSize
iwD.Scale=math.max(0.01,math.min(1,(c1O.X-16)/460,(c1O.Y-16)/214))
end
local kAN=rtG:GetPropertyChangedSignal("AbsoluteSize"):Connect(Dej)
Dej()
local Z8V=Enum.TextXAlignment.Center
local W0I=rWo(H2g,0,0,460,49,dP7("A32139"),17)
rWo(W0I,0,29,460,20,dP7("A32139"))
rWo(W0I,0,48,460,3,GX8)
local X6I=rWo(W0I,14,8,35,32,MTV,9,2)
jX2(X6I,"tv",6,4,23,GX8)
osb(W0I,"Vee's Controller",60,0,380,49,24,B4M,SdF)
local rDR=osb(H2g,"Join the community",8,58,444,34,20,B4M,GVd,Z8V)
local WYP=rWo(H2g,86,98,288,39,GX8,10)
osb(WYP,Wxk,0,0,288,39,20,MTV,K8C,Z8V)
local dIb
local function nz5()
if not H2g.Interactable then return end
tRG.closeCommunity=nil
viL(H2g)
H2g.Interactable=false
aOM(H2g,0.14,{GroupTransparency=1},function()
kAN:Disconnect()
tRG.releaseFeedback(H2g)
rtG.Interactable=true
tRG.refocus(H2g,dIb or jL9)
H2g:Destroy()
end)
end
tRG.closeCommunity=nz5
local OFs="https://"..Wxk
local A5N={}
local OVL=false
local function p52()
for kkT,wBi in ipairs(A5N)do wBi.Visible=false end
WYP.Visible=false
rDR.Text="Select and copy the Discord invite"
local YA0=cj7(H2g,42,98,376,OFs)
YA0.Name="DiscordInvite"
YA0.Size=UDim2.fromOffset(376,39)
YA0.TextSize,YA0.TextXAlignment=18,Z8V
YA0.Focused:Connect(function()
task.defer(function()
if YA0.Parent and YA0:IsFocused()then
YA0.CursorPosition=#OFs+1
YA0.SelectionStart=1
end
end)
end)
YA0.FocusLost:Connect(function()YA0.Text=OFs end)
local qD4=rWo(H2g,124,153,212,45,MTV,10,2,"TextButton")
osb(qD4,"Continue",0,0,212,45,17,GX8,GVd,Z8V)
tRG.refocus(H2g,qD4)
p75(qD4,function()
if not qD4.Interactable then return end
qD4.Interactable=false
YA0:ReleaseFocus(false)
nz5()
end,true)
pcall(function()YA0:CaptureFocus()end)
end
local function doT(PRe)
if type(PRe)~="function"then return false end
local HuX,bRh,L4K=pcall(PRe,OFs)

return HuX and bRh~=false and not(bRh==nil and L4K~=nil)
end
local function d4p(fQ5,SyL,TSr,PBR,Jzz,O16)
local Ckv=rWo(H2g,SyL,153,TSr,45,PBR,10,2,"TextButton")
table.insert(A5N,Ckv)
osb(Ckv,fQ5,0,0,TSr,45,17,Jzz,GVd,Z8V)
p75(Ckv,function(DQj)
if OVL then return end
OVL=true
if O16 then
local cAN=(DQj and DQj.UserInputType==Enum.UserInputType.Touch)
or(AB3.TouchEnabled and not AB3.MouseEnabled)
if not cAN and(doT(openurl)or doT(open_url)or doT(openbrowser))then
nz5()
elseif doT(setclipboard)or doT(toclipboard)or doT(set_clipboard)then
nz5()
DYk("Discord","Discord invite copied!")
else
p52()
end
return
end
nz5()
end,true)
end
d4p("Open or copy invite",16,248,MTV,GX8,true)
d4p("Back",274,170,s0y,B4M,false)
dIb=tRG.refocus(rtG,A5N[2])
end
p75(GXV,Qyi)
Mrr(dZd,"Community","radio",MTV,function()
tRG.cancelDialogs()
Qyi()
end)
local function bHO()

local anM={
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
local mKi=Random.new()
local GnB,w0N,rmy=#anM,0,nil
local function Hl1(XgS)
GnB+=1
if GnB>#anM then
for NF6=#anM,2,-1 do
local Q45=mKi:NextInteger(1,NF6)
anM[NF6],anM[Q45]=anM[Q45],anM[NF6]
end
if anM[1]==rmy then anM[1],anM[2]=anM[2],anM[1]end
GnB=1
end
rmy=anM[GnB]
w0N=XgS+mKi:NextInteger(5,10)
end

local Xlt=rWo(rtG,0,0,0,0)
Xlt.Size=UDim2.fromScale(1,1)
local VHY=0
local function MKI()
local iwZ=tostring(tRG.values and tRG.values.Position or"")
local pkp=C5Y.Visible and iwZ:find("Top",1,true)==nil
Xlt.Visible=not pkp and(not XWF or VHY>=80)
end
k7V=function(R9o)VHY=R9o;MKI()end
SuQ(C5Y:GetPropertyChangedSignal("Visible"):Connect(MKI))
HRQ()
local KMe=rWo(Xlt,0,0,400,54,dvE,12,2,"CanvasGroup")
KMe.Name="VeeIntermission"
KMe.AnchorPoint=Vector2.new(0.5,1)
KMe.Position=UDim2.new(0.5,0,1,6)
KMe.GroupTransparency=1
KMe.Visible=false
local wBq,ENC=eYs(KMe,5,3)
local AY0=rQn("UIScale",wBq,{Scale=0.37})
local cET=osb(KMe,"GARDENVIEW TRIVIA",11,3,280,17,12,MTV,K8C)

local function AMh(JjC,ZXQ,ES1,AXk,cDC,pJY,qmF)
local Njz=rWo(JjC,ZXQ,ES1,AXk,cDC,nil,0,0,JjC==QJe and"CanvasGroup"or"Frame")
Njz.ClipsDescendants=true
local bBk=rWo(Njz,0,0,AXk,cDC)
bBk.Size=UDim2.fromScale(1,1)
local xOg=osb(bBk,"",0,0,AXk,cDC,pJY,qmF,GVd)
local pP4=osb(bBk,"",0,0,AXk,cDC,pJY,qmF,GVd)
for Gjd,svv in ipairs({xOg,pP4})do
svv.Size=UDim2.fromScale(1,1)
svv.TextWrapped=true
svv.TextScaled=true
rQn("UITextSizeConstraint",svv,{MinTextSize=10,MaxTextSize=pJY})
end
pP4.Position=UDim2.fromScale(0,1)
local M4z
local function BPx(AAE)
if M4z==AAE then return end
aOM(bBk,0,{Position=UDim2.fromScale(0,0)})
xOg.Text=M4z or AAE or""
pP4.Text=AAE or""
if M4z and AAE then
aOM(bBk,0.48,{Position=UDim2.fromScale(0,-1)})
end
M4z=AAE
end
return Njz,BPx,function(PTN)
xOg:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(PTN)
pP4:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(PTN)
end
end
local Pdt,NLX,G1b=AMh(KMe,11,20,380,35,15,B4M)
local IgC,uMS=AMh(QJe,17,30,393,52,20,GX8)
tRG.fact=IgC
IgC.Visible=false
IgC.GroupTransparency=1

local function e4r(xao,a1f,Nkl,PUI)
local Ght=false
return function(okT)
if Ght==okT then return end
Ght=okT
xao.Visible=true
local DVu=Nkl and Nkl(okT)or{}
DVu.GroupTransparency=okT and 0 or 1
aOM(xao,a1f,DVu,function()
if not okT then
xao.Visible=false
if PUI then PUI()end
end
end)
end
end
local uu4=e4r(KMe,0.24,function(Ddy)
return{Position=UDim2.new(0.5,0,1,Ddy and-14 or 6)}
end,function()NLX(nil)end)
local k74=e4r(IgC,0.2,function(oob)
return{Position=UDim2.fromOffset(17,oob and 30 or 37)}
end,function()uMS(nil)end)
IgC.Position=UDim2.fromOffset(17,37)
local FJ0=false

do
local x7n=rWo(rtG,0,0,280,115,dvE,12,2,"CanvasGroup")
x7n.Name="TwistedHover"
x7n.Visible=false
x7n.GroupTransparency=1
local VOD=e4r(x7n,0.12)
x7n.ZIndex=10
jX2(x7n,"ghost",12,9,22,gSF)
local Mj5=osb(x7n,"",40,6,226,26,19,B4M,SdF)
local dtc=osb(x7n,"",12,32,256,34,14,oiq)
dtc.TextWrapped=true
local iKN=osb(x7n,"",12,66,256,20,14,B4M,K8C)
local Tul=osb(x7n,"",12,87,256,20,15,pr6)
for qzQ,luV in ipairs({Mj5,dtc,iKN,Tul})do tRG.fitLabel(luV,10)end
local function HTo(EYN,iwh,N2n)
local JgN,kMJ=EYN.AbsolutePosition,EYN.AbsoluteSize
return EYN.Visible and iwh>=JgN.X and iwh<JgN.X+kMJ.X and N2n>=JgN.Y and N2n<JgN.Y+kMJ.Y
end
local iMv=0
SuQ(fV3.Heartbeat:Connect(function(w0d)
if rfQ.TrueAFK or not tRG.values.Hints or not AB3.MouseEnabled then VOD(false);return end
iMv+=w0d
if iMv<0.08 then return end
iMv=0
local J0N=ZOv:GetMouse()
local aFC,F7G=J0N.X,J0N.Y
if HTo(nNW,aFC,F7G)or HTo(kLj,aFC,F7G)or(Xlt.Visible and HTo(KMe,aFC,F7G))or tRG.overAlert(aFC,F7G)then
VOD(false)
return
end
local FjP=MAP()
local qVp=NCJ.rosterFor(FjP)
local kQ1=J0N.Target
if qVp and kQ1 and kQ1:IsDescendantOf(qVp)then
while kQ1.Parent~=qVp do kQ1=kQ1.Parent end
else
kQ1=nil
end
if not kQ1 or not NCJ.rosterMember(kQ1)then VOD(false);return end
local vxg=HLp(kQ1)
Mj5.Text="Twisted "..vxg.name
dtc.Text=vxg.note
iKN.Text="Base · "..vxg.guideStats
local gzg=kQ1:FindFirstChild("Chasing")
local M6c=vxg.kind=="glisten"and not kQ1:GetAttribute("GlistenActivated")
and not kQ1:GetAttribute("Chasing")and not(gzg and gzg:IsA("BoolValue")and gzg.Value)
Tul.Text=vxg.kind=="aura"and"Flame buffs nearby Twisteds"
or(M6c and"Stay near  ·  Within 25 st, in sight"or"Stay far  ·  Keep your distance")
if vxg.kind=="gourdy"then
local Ncf=kQ1:GetAttribute("IsStationary")
if Ncf==false then
dtc.Text="Gourdy has emerged."
iKN.Text=vxg.activeStats or"Checking stats…"
Tul.Text="Keep your distance"
elseif Ncf==true then Tul.Text="Feed within 8 st"
else Tul.Text="Waiting for state…"end
end
Yox.set(Tul,"TextColor3",M6c and MTV or pr6)
local clR=rtG.AbsoluteSize
local UCV=math.min(280,math.max(1,clR.X-8))
x7n.Size=UDim2.fromOffset(UCV,115)
for iNa,tWd in ipairs({Mj5,dtc,iKN,Tul})do
tWd.Size=UDim2.new(1,-tWd.Position.X.Offset-10,0,tWd.Size.Y.Offset)
end
local OJo=aFC+16+UCV<=clR.X and aFC+16 or aFC-UCV-12
local F8H=F7G+16+115<=clR.Y and F7G+16 or F7G-127
x7n.Position=UDim2.fromOffset(math.clamp(OJo,4,math.max(4,clR.X-UCV-4)),
math.clamp(F8H,4,math.max(4,clR.Y-119)))
VOD(true)
end))
end
local lJU,jGd,GRR,nCI
NCJ.react=function(jXH,bvN)
if not aNY or not rfQ.Autoplay then return end
lJU,jGd,GRR=jXH,bvN,os.clock()+3
end
local w6V,j2e=eYs(rtG,0,0)
w6V.Name="VeeInTransit"
w6V.Visible=false
w6V.ZIndex=8
local gCa=rQn("UIScale",w6V,{Scale=1})
local Xho=rQn("NumberValue",w6V,{Value=0})
local W5b,DNl,R2D
local function cfl()
w6V.Visible=false
Qa8.Visible=true
wBq.Visible=not XWF
end
local function yZg()
if not w6V.Visible then return end
local Mm8=XWF and(WN2=="Farm"and Qa8 or Eqi)or wBq
local OxG,Y2T=Mm8.AbsolutePosition,Mm8.AbsoluteSize
local YGd=rtG.AbsolutePosition
local ItG,Bp3=OxG.X-YGd.X,OxG.Y-YGd.Y
local Hti=Xho.Value
local WZa=math.min(40,math.abs(ItG-W5b)*0.09+math.abs(Bp3-DNl)*0.08)
w6V.Position=UDim2.fromOffset(W5b+(ItG-W5b)*Hti,math.max(2,DNl+(Bp3-DNl)*Hti-4*WZa*Hti*(1-Hti)))
gCa.Scale=R2D+(Y2T.X/155-R2D)*Hti
end
SuQ(Xho.Changed:Connect(yZg))
local ylx=false
local xCL=rQn("NumberValue",KMe,{Value=0})
local function fPC()
wBq.Visible=not XWF and not w6V.Visible
local joW=xCL.Value
local CJH=math.clamp(rtG.AbsoluteSize.X-24,1,408+136*joW)
local YON=58+42*joW
local Nsj=0.37+(math.min(0.65,CJH/520)-0.37)*joW
AY0.Scale=Nsj
wBq.Position=UDim2.fromOffset(5,3+5*joW)
local POU=not XWF and math.ceil(155*Nsj)+7 or 12
local zkK=math.max(1,CJH-POU-10)
local Cmq=20+10*joW
KMe.Size=UDim2.fromOffset(CJH,YON)
cET.Position=UDim2.fromOffset(POU,3+6*joW)
cET.Size=UDim2.fromOffset(zkK,17)
cET.TextSize=12+2*joW
Pdt.Position=UDim2.fromOffset(POU,Cmq)
Pdt.Size=UDim2.fromOffset(zkK,YON-Cmq-(3+5*joW))
G1b(15+((CJH<380 and 17 or 20)-15)*joW)
end
SuQ(xCL.Changed:Connect(fPC))
local function Ylw()
local nxs=os.clock()
if not rfQ.Autoplay then
if w6V.Visible then aOM(Xho,0,{Value=1});cfl()end
lJU,jGd,GRR=nil,nil,nil
w0N=0
elseif nxs>=w0N then Hl1(nxs)end
if GRR and nxs>=GRR then lJU,jGd,GRR=nil,nil,nil end
if nCI~=lJU then USb(lJU);ENC(lJU);j2e(lJU);nCI=lJU end
local JTp=tRG.values.Trivia and rfQ.Autoplay and rfQ.TrueAFK and XWF and WN2=="Farm"
if JTp then uMS(rmy)end
k74(JTp)
if JTp~=FJ0 then
FJ0=JTp
r9m.Visible=true
aOM(r9m,0.2,{TextTransparency=JTp and 1 or 0},function()
r9m.Visible=not JTp
end)
end
local wA3=tRG.values.Trivia and rfQ.Autoplay and not JTp
if wA3 then NLX(rmy)end
uu4(wA3)
if not wA3 then return jGd end
local QXY=rfQ.TrueAFK and not XWF
if QXY~=ylx then
ylx=QXY
HRQ()
aOM(xCL,0.24,{Value=QXY and 1 or 0})
end
fPC()
local o7r=jGd or"GARDENVIEW TRIVIA"
if cET.Text~=o7r then cET.Text=o7r end
return jGd
end
va2=function()
if not rfQ.Autoplay or not tRG.values.Trivia or tRG.reduced()then
aOM(Xho,0,{Value=1})
cfl()
Ylw()
return
end

if w6V.Visible then
W5b,DNl=w6V.Position.X.Offset,w6V.Position.Y.Offset
R2D=gCa.Scale
else
local ISN=XWF and wBq or(WN2=="Farm"and Qa8 or Eqi)
local k5R,cnR=ISN.AbsolutePosition,rtG.AbsolutePosition
W5b,DNl=k5R.X-cnR.X,k5R.Y-cnR.Y
R2D=ISN.AbsoluteSize.X/155
end
w6V.Visible=true
Qa8.Visible=false
wBq.Visible=false
Ylw()
aOM(Xho,0,{Value=0})
yZg()
aOM(Xho,0.38,{Value=1},cfl,Enum.EasingDirection.InOut)
end
table.insert(VX6,Ylw)
SuQ(lPN:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
if aNY then
if tRG.reduced()then tRG.stopMotion(true)end
Yox.motion()
end
end))
AJC="menu layout"
tRG.loadControls()
if not aNY then return end
tRG.manual=NCJ.installManual({
icon=jX2,display=SdF,blue=RrQ,lilac=gSF,pink=cWl,peach=pr6,
desk=tRG,theme=Yox,surface=rtG,reopen=kLj,gui=v0B,input=AB3,selection=lPN,fallback=a7j[2],
rect=rWo,label=osb,new=rQn,click=p75,slot=e32,menu=lUs,keys=pQE,
ink=GX8,shell=GK7,row=s0y,card=dvE,mint=MTV,cream=B4M,quiet=oiq,gold=GIe,
isOpen=function()return XWF end,here=function()return WN2 end,
blocked=function()return tRG.blurred or not rtG.Visible or not rtG.Interactable
or Yox.editorOpen or NCJ.profileOpen()or tRG.confirming or AB3:GetFocusedTextBox()~=nil end,
openAdvanced=function()sCl(false)end,
lists={xsU(CfS.Manual,"Manual","sliders-horizontal","Options","settings",MTV)}
})
if not aNY then return end
while aNY and(rtG.AbsoluteSize.X<1 or rtG.AbsoluteSize.Y<1)do task.wait()end
if not aNY then return end
sCl(tRG.manual.initialMode())
lRk()
tRG.apply()
rtG.Visible=true
tRG.manual.start()
if not tRG.reduced()then
phU.Value=0.95
aOM(phU,0.24,{Value=1},X6U)
end
NCJ.spawn(tRG.indexProfiles)
NCJ.spawn(function()
while aNY do
if NCJ.lockIn then NCJ.lockIn()end
if nNW.Visible then
local TID,zYx=pcall(function()
lRk()
if WN2=="Farm"then
local BgW,RBs=Iuo.toonStyle()
if RBs=="RazzleDazzle"then RBs="Razzle & Dazzle"end
Kjw(RBs==""and"Detecting Toon…"or RBs.." · "..(BgW.label or"Generalist"),
rfQ.Autoplay and Iuo.machineReasonText or"")
local GmY,pS7,QHn=nZX("Floor"),nZX("GeneratorsCompleted"),nZX("RequiredGenerators")
local zpR=tostring(GmY or"-")
if yMm.Text~=zpR then yMm.Text=zpR end
if type(pS7)~="number"or type(QHn)~="number"or QHn<=0 or pS7<0 then pS7,QHn=nil,nil end
local de1=QHn and(tostring(math.min(pS7,QHn)).." / "..QHn)or"-"
if Vce.Text~=de1 then Vce.Text=de1 end
local OnL=rfQ.SprintBoost or kbR.unlimited(zLt())
local Fub=eOu("CurrentStamina")
local pG2=eOu("Stamina")
ms4(2,pS7,QHn)
ms4(3,OnL and 1 or Fub,OnL and 1 or pG2)
local K2j=rfQ.SprintBoost and"inf / inf"or OnL and"Infinite"or Fub and tostring(math.floor(Fub))or"-"
if vbw[3].value.Text~=K2j then vbw[3].value.Text=K2j end
local G9G=jGd or rfQ.Autoplay and(D7d~=""and D7d or"On air")or"Standby"
if k4Q.Text~=G9G then k4Q.Text=G9G end
local djV=kbR.on and"Sprint"or""
if kbR.reason and kbR.reason~=""then djV..=(djV~=""and" · "or"")..kbR.reason end
local Ebf=rfQ.SprintBoost and"inf / inf"or OnL and"Infinite"or Fub and(math.floor(Fub)..(djV~=""and" · "..djV or""))or"-"
if BLP.Text~=Ebf then BLP.Text=Ebf end
local X8R=OCa()
local maQ=math.huge
for PmL,vZ9 in ipairs(X8R.list)do maQ=math.min(maQ,vZ9.d)end
local COM=X8R.chaser and(X8R.chaser.p.name.." · "..math.floor(X8R.chaseD).." st")
or(#X8R.list>0 and(#X8R.list.." · "..math.floor(maQ).." st")or(X8R.loading and"Checking…"or"None"))
if N6g.Text~=COM then N6g.Text=COM end
if DBE.Text~=D7d then DBE.Text=D7d end
if diI.Text~=HzC then diI.Text=HzC end
elseif WN2=="Twisteds"then HN5(OCa())end
end)
if not TID then NCJ.fault("Dashboard",zYx)end
else
XJJ()
Ylw()
end
task.wait(0.25)
end
end)
end
bHO()
end)()
if not aNY then return end


GNO.DandyHubCfg=rfQ
GNO.DandyHubState=function()
local ZOq=OCa()
local qPT={}
for ZLp,pk6 in ipairs(ZOq.list)do
qPT[#qPT+1]={name=pk6.p.name,d=math.floor(pk6.d),chasing=pk6.chasing,sees=pk6.sees,speed=pk6.speed,kind=pk6.p.kind}
end
return{status=D7d,detail=HzC,floor=nZX("Floor"),gens=nZX("GeneratorsCompleted"),need=nZX("RequiredGenerators"),
health=P0H()and P0H().Health,stamina=eOu("CurrentStamina"),sprint=kbR.on,sprintWhy=kbR.reason,
dodging=Ye2(),monsters=qPT,items=V5s(),
nav={pts=Iuo.points and#Iuo.points or 0,i=Iuo.i,w=WwG,stuck=Iuo.stuck,pathOk=Iuo.lastPathOk,
goalDist=Iuo.lastGoal and Rlc()and math.floor(mDi(Iuo.lastGoal,Rlc().Position))or nil,
cam=workspace.CurrentCamera and tostring(workspace.CurrentCamera.CameraType)}}
end
GNO.DandyHubDebug={
support=NCJ.supportStatus,
computePath=sVR,buildGrid=hkg,generators=b4T,grid=function()return n5z end,
cellOf=AMA,nearestFree=VaH,reachableCells=uGi,genPromptFor=BKx,

testMove=function(EqE,APs)
local RAt=Rlc()
if not RAt then return nil end
local Diz=RAt.Position
kpR({{Position=EqE}})
task.wait(APs or 2)
local HNj=Rlc()
if not aNY or HNj~=RAt then return nil end
local wwd=mDi(HNj.Position,Diz)
WER()
return{moved=wwd,speed=wwd/(APs or 2),hz=w7b}
end,
}
end

Ngp()
end

local function RB3()
local brv,tQs=xpcall(AnO,function(ETl)
local DzY="[Vee startup / "..AJC.."] "..tostring(ETl)
if type(debug)=="table"and type(debug.traceback)=="function"then
local Vb9,stM=pcall(debug.traceback,DzY,2)
if Vb9 and type(stM)=="string"and stM:find(DzY,1,true)then return stM end
end
return DzY
end)
if not brv then
if ChV then pcall(ChV)end
error(tQs,0)
end
end

if workspace:FindFirstChild("Info")then RB3()else task.spawn(RB3)end
