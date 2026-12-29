



if not game:IsLoaded()then
game.Loaded:Wait()
end



local Yl6=function()end do local JgZ=type(getgenv)=="function"and getgenv()or _G local qk3=(type(syn)=="table"and syn.request)or(type(http)=="table"and http.request)or http_request or request if not(type(JgZ)=="table"and JgZ.VeesNoStats)then local Ktz=game:GetService("HttpService")local bcu=Ktz:GenerateGUID(false)local FWW="Unknown"pcall(function()local AMv,PpF=identifyexecutor()FWW=tostring(AMv)..(PpF and" "..tostring(PpF)or"")end)local WIj=type(qk3)=="function"Yl6=function(FDk,msH)task.spawn(pcall,function()local xQB=game:GetService("Players").LocalPlayer local BK1,bsV=pcall(function()return WIj and qk3({Url="https://stats.fxhub.fun/event",Method="POST",Headers={["Content-Type"]="application/json"},Body=Ktz:JSONEncode({kind=FDk,session=bcu,executor=FWW:sub(1,40),version="2026.12.29.2",player=xQB and xQB.UserId,name=xQB and xQB.Name,live=game.PlaceId==16552821455,message=msH and tostring(msH):sub(1,300)or nil,}),})end)local BUy=type(bsV)=="table"and tonumber(bsV.StatusCode or bsV.Status)if WIj and BK1 and(BUy==nil or(BUy>=200 and BUy<300)or BUy==429)then return end if FDk=="error"then return end WIj=false game:HttpGet("https://stats.fxhub.fun/ping?kind="..FDk.."&session="..bcu.."&version=2026.12.29.2&live="..(game.PlaceId==16552821455 and"1"or"0").."&executor="..Ktz:UrlEncode(FWW:sub(1,40)).."&t="..os.time())end)end Yl6("start")pcall(function()local px3=debug.info(1,"s")if type(px3)~="string"or px3:sub(1,8)~="[string "then return end local SE8,KCR=5,nil KCR=game:GetService("ScriptContext").Error:Connect(function(me5)if me5:sub(1,#px3)~=px3 then return end SE8-=1 Yl6("error",me5)if SE8<=0 then KCR:Disconnect()end end)end)end end if game.PlaceId~=16552821455 then
local ehW="Join a live Gardenview or Labs run, then run Vee’s Controller again."
local function akz()
local y0h=game:GetService("Players")
local lb4=y0h.LocalPlayer
if not lb4 then
y0h:GetPropertyChangedSignal("LocalPlayer"):Wait()
lb4=y0h.LocalPlayer
end
local n1d=lb4 and lb4:WaitForChild("PlayerGui",10)
if not n1d then warn(ehW);return end
local dnj=n1d:FindFirstChild("VeesControllerPlaceNotice")
if dnj then dnj:Destroy()end
local egn=Instance.new("ScreenGui")
egn.Name="VeesControllerPlaceNotice"
egn.ResetOnSpawn=false
egn.DisplayOrder=65
local OTt=Instance.new("Frame")
OTt.AnchorPoint=Vector2.new(0.5,0.5)
OTt.Position=UDim2.fromScale(0.5,0.5)
OTt.Size=UDim2.new(1,-24,0,204)
OTt.BackgroundColor3=Color3.fromHex("10332D")
OTt.BorderSizePixel=0
local TpX=Instance.new("UISizeConstraint")
TpX.MaxSize=Vector2.new(400,204)
TpX.Parent=OTt
local function ESv(Occ,w8D)
local VuJ=Instance.new("UICorner")
VuJ.CornerRadius=UDim.new(0,w8D)
VuJ.Parent=Occ
end
ESv(OTt,16)
local function dZM(lQT,v6x,aZJ,niY,jR0,xOt)
local q5A=Instance.new(lQT)
q5A.BackgroundTransparency=1
q5A.Position=UDim2.fromOffset(16,v6x)
q5A.Size=UDim2.new(1,-32,0,aZJ)
q5A.Font=Enum.Font.BuilderSansBold
q5A.TextSize=jR0
q5A.TextColor3=Color3.fromHex(xOt)
q5A.TextWrapped=true
q5A.Text=niY
q5A.Parent=OTt
return q5A
end
dZM("TextLabel",10,26,"Vee’s Controller",16,"92E6B8")
local uDw=game.PlaceId==16116270224
dZM("TextLabel",36,32,uDw and"You’re in the lobby"or"Wrong place",23,"FFF9E9").Font=Enum.Font.FredokaOne
dZM("TextLabel",68,68,ehW,16,"FFF9E9")
local kTk=dZM("TextButton",144,44,"Got it",18,"081E1A")
kTk.BackgroundColor3=Color3.fromHex("92E6B8")
kTk.BackgroundTransparency=0
kTk.BorderSizePixel=0
ESv(kTk,10)
kTk.Activated:Connect(function()egn:Destroy()end)
OTt.Parent=egn
egn.Parent=n1d
end
task.spawn(function()
local CsV,fM9=pcall(akz)
if not CsV then warn(ehW,fM9)end
end)
return
end



if not CTN_OBFUSCATED then
CTN_NO_VIRTUALIZE=function(b5Z)return b5Z end
end

local DFb


local O2R="session"
local function c4O()
local function wj1(OkJ)
return type(OkJ)=="table"and(type(table.isfrozen)~="function"or not table.isfrozen(OkJ))
end
if type(getgenv)=="function"then
local eoQ,qyG=pcall(getgenv)
if eoQ and wj1(qyG)then return qyG end
end
if wj1(_G)then return _G end
return{},true
end
local mLn,Tt9=c4O()
local function Ad5()
local Yzd=mLn.DandyHubStop
if type(Yzd)=="function"then
local Hbe,KbA=pcall(Yzd)
if not Hbe then error("Previous session could not stop: "..tostring(KbA),0)end


if mLn.DandyHubStop==Yzd then
local HKe=os.clock()+5
repeat
task.wait(0.05)
until mLn.DandyHubStop~=Yzd or os.clock()>=HKe
if mLn.DandyHubStop==Yzd then error("Previous settings save is still pending. Retry after it finishes.",0)end
end

if mLn.DandyHubStop then return end
end
O2R="services"

local grN=game:GetService("Players")
local ZQ8=game:GetService("RunService")
local iR1=game:GetService("TweenService")
local EEC=game:GetService("ReplicatedStorage")
local T93=game:GetService("CollectionService")
local WxX
pcall(function()WxX=game:GetService("VirtualInputManager")end)

local LIM=grN.LocalPlayer

local T5U={
Autoplay=mLn.DandyHubBootAuto==true,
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

local NAV=true
local fqj={}
local fKt="Idle"
local SLK=""
local function mwz(Olj)
if NAV then fqj[#fqj+1]=Olj else Olj:Disconnect()end
return Olj
end
local function oIa()return setmetatable({},{__mode="k"})end
local TQT={workers=oIa(),held={},generation=0}
TQT.defaults=table.clone(T5U)
TQT.defaults.Autoplay=false

TQT.support={}
do
local i5n=TQT.support
local function dMz(nkJ,wHz)
local YjP,bvX=pcall(function()return nkJ[wHz]end)
if YjP and type(bvX)=="function"then return bvX end
end
i5n.key=dMz(WxX,"SendKeyEvent")
i5n.mouse=dMz(WxX,"SendMouseButtonEvent")
i5n.files=type(readfile)=="function"and type(writefile)=="function"and type(listfiles)=="function"
and type(makefolder)=="function"and type(delfile)=="function"
i5n.power=type(setfpscap)=="function"and type(getfpscap)=="function"and dMz(ZQ8,"Set3dRenderingEnabled")~=nil
function TQT.fault(hbk,Fgx)
i5n.error=hbk.." · "..tostring(Fgx):sub(1,130)
i5n.untilTime=os.clock()+10
end
function TQT.supportStatus()
if i5n.error and os.clock()<i5n.untilTime then return"ERROR",i5n.error end
if not i5n.key and not i5n.esp and not i5n.mouse and not i5n.power then
return"GUI ONLY","Only the interface is available."
end
local EYm={}
if not i5n.key or i5n.keyboardFailed then table.insert(EYm,"keyboard")end
if not i5n.mouse or i5n.mouseFailed then table.insert(EYm,"mouse")end
if not i5n.esp then table.insert(EYm,"overlays")end
if not i5n.files then table.insert(EYm,"profiles")end
if not i5n.power then table.insert(EYm,"low power")end
if#EYm>0 then return"PARTIAL","Unavailable · "..table.concat(EYm,", ")end
return"FULL","Keyboard, mouse, overlays, profiles and low power APIs detected."
end
function TQT.sendKey(...)
if not i5n.key then return false end
local SqN,i7e=pcall(i5n.key,WxX,...)
if not SqN then
TQT.fault("Keyboard",i7e)
i5n.keyboardFailed=true
T5U.Autoplay=false
elseif select(1,...)then
i5n.keyboardFailed=false
end
return SqN
end
function TQT.sendMouse(...)
if not i5n.mouse then return false end
local MRQ,vPS=pcall(i5n.mouse,WxX,...)
if not MRQ then TQT.fault("Mouse",vPS)end
i5n.mouseFailed=not MRQ
return MRQ
end
end
function TQT.spawn(LMW)
if not NAV then return end
local kuI=coroutine.create(LMW)
TQT.workers[kuI]=true
task.spawn(kuI)
return kuI
end
function TQT.cancel(oxe)
if oxe and coroutine.status(oxe)=="suspended"then pcall(task.cancel,oxe)end
end
TQT.react=function()end
local qgB=function()return false end
local UAN={applied=false,cap=nil}
TQT.input=game:GetService("UserInputService")
TQT.stop=function()
if not NAV then return end
NAV=false


local dEc
local function IkC(Fzi,gdM,...)
if not gdM then return end
local Nr7,f53=pcall(gdM,...)
if not Nr7 and not dEc then dEc=Fzi.." · "..tostring(f53)end
end
if TQT.waitingForPlayer then IkC("Player wait",function()TQT.waitingForPlayer:Fire()end)end
IkC("HUD",function()if TQT.stopLockIn then TQT.stopLockIn()end end)
IkC("Manual",TQT.stopManual)
IkC("Interface",TQT.stopDesk,true)
IkC("Motion",TQT.stopThemeMotion)
IkC("Lighting",function()if TQT.setFullbright then TQT.setFullbright(false)end end)
IkC("Walls",TQT.clearWalls)
IkC("Travel",TQT.cancelTrip)
for a7q in pairs(TQT.workers)do IkC("Worker",TQT.cancel,a7q)end
for sIV,kBa in ipairs(fqj)do IkC("Connection",function()kBa:Disconnect()end)end
table.clear(fqj)
if TQT.moveBound then IkC("Movement",ZQ8.UnbindFromRenderStep,ZQ8,"DandyHubMove")end
if TQT.cameraBound then IkC("Camera",ZQ8.UnbindFromRenderStep,ZQ8,"DandyHubCamera")end
IkC("Boost",TQT.resetBoost)
IkC("Trinkets",TQT.clearTrinkets)
IkC("Stamina",TQT.restoreStamina)
IkC("Inputs",TQT.releaseInputs)
IkC("Power",UAN.restore)
if TQT.gui then IkC("Menu",function()TQT.gui:Destroy()end)end
if TQT.espFolder then IkC("Overlays",function()TQT.espFolder:Destroy()end)end


IkC("Manual saves",TQT.flushManual)
IkC("Preferences",TQT.flushDesk)
if TQT.owner and(TQT.writers or 0)==0 then IkC("Session",function()TQT.owner:Destroy()end)end
if mLn.DandyHubStop==TQT.stop then
mLn.DandyHubMenu,mLn.DandyHubState,mLn.DandyHubDebug=nil,nil,nil
mLn.DandyHubCfg=nil


TQT.draining=(TQT.writers or 0)>0
if not TQT.draining then mLn.DandyHubStop=nil end
end
if dEc then warn("[Vee's Controller] Cleanup · "..dEc)end
end
DFb=TQT.stop
mLn.DandyHubStop=TQT.stop
O2R="waiting for player"
if not LIM then

local PqV=Instance.new("BindableEvent")
TQT.waitingForPlayer=PqV
local TEy=grN:GetPropertyChangedSignal("LocalPlayer"):Connect(function()PqV:Fire()end)
while NAV and not LIM do
PqV.Event:Wait()
LIM=grN.LocalPlayer
end
TEy:Disconnect()
TQT.waitingForPlayer=nil
PqV:Destroy()
if not NAV then return end
end


if Tt9 then
local unP=LIM:FindFirstChildOfClass("PlayerGui")
if LIM:FindFirstChild("VeesControllerSession")or(unP and
(unP:FindFirstChild("VeesController")or unP:FindFirstChild("VeesControllerWaiting")))then
TQT.stop()
return
end
local iIR=Instance.new("Folder")
TQT.owner=iIR
iIR.Name,iIR.Parent="VeesControllerSession",LIM
end
O2R="waiting for floor"
local pLd=workspace:FindFirstChild("Info")
if not pLd then

while NAV and not pLd do
local AyL=LIM:FindFirstChildOfClass("PlayerGui")
if AyL and(not TQT.gui or TQT.gui.Parent~=AyL)then
if TQT.gui then TQT.gui:Destroy()end
local Ddm=Instance.new("ScreenGui")
TQT.gui=Ddm
Ddm.Name,Ddm.ResetOnSpawn,Ddm.DisplayOrder="VeesControllerWaiting",false,65
local KbP=Instance.new("TextLabel")
KbP.Size=UDim2.new(1,-24,0,38)
local yWW=Instance.new("UISizeConstraint")
yWW.MaxSize,yWW.Parent=Vector2.new(292,38),KbP
KbP.AnchorPoint=Vector2.new(0.5,0)
KbP.Position=UDim2.new(0.5,0,0,12)
KbP.BackgroundColor3=Color3.fromHex("10332D")
KbP.TextColor3=Color3.fromHex("FFF9E9")
KbP.Font,KbP.TextSize=Enum.Font.BuilderSansBold,15
KbP.Text="Vee’s Controller  ·  Waiting for game…"
KbP.BorderSizePixel,KbP.Parent=0,Ddm
local YSM=Instance.new("UICorner")
YSM.CornerRadius,YSM.Parent=UDim.new(0,12),KbP
Ddm.Parent=AyL
end
pLd=workspace:WaitForChild("Info",1)
end
if not NAV then return end
if TQT.gui then TQT.gui:Destroy()TQT.gui=nil end
end


local function Vh6()return LIM.Character end
local function in7()local nNw=Vh6()return nNw and nNw:FindFirstChildOfClass("Humanoid")end
local function IFf()local xUz=Vh6()return xUz and xUz:FindFirstChild("HumanoidRootPart")end
local function ygW()local XFF=in7()return XFF~=nil and XFF.Health>0 end
local function cSh()return workspace:FindFirstChild("InGamePlayers")end
local function rih()local RJd=cSh()return RJd and RJd:GetChildren()or{}end
local GqJ,xjZ,g8P


function TQT.rosterMember(mib)
if not mib:IsA("Model")or mib.Name=="FakeCapsule"or mib:GetAttribute("GigiHoardProp")
or mib:GetAttribute("IsBlotHand")then return false end
if not TQT.knownRig or TQT.knownRig(mib.Name)then return true end
local ILu=mib:FindFirstChild("Chasing")
if ILu and ILu:IsA("BoolValue")then return true end
local yNo=mib:FindFirstChild("ChasingValue")
return(yNo and yNo:IsA("ObjectValue"))or type(mib:GetAttribute("Chasing"))=="boolean"
end
function TQT.rosterFor(RhD)
if not RhD then return end
if RhD==GqJ and xjZ and xjZ.Parent==RhD and xjZ.Name=="Monsters"then
return xjZ
end
return RhD:FindFirstChild("Monsters")
end


function TQT.rosterQuality(lRr)
local AjF=lRr:FindFirstChildOfClass("Model")
if not AjF then return 0 end
local DYY=0
if TQT.rosterMember(AjF)then
local dPQ=AjF:FindFirstChild("HumanoidRootPart")
if dPQ and dPQ:IsA("BasePart")then return 2 end
if AjF:FindFirstChildWhichIsA("BasePart",true)then DYY=1 end
end
for O7x,fqP in ipairs(lRr:GetChildren())do
if fqP~=AjF and TQT.rosterMember(fqP)then
local gfA=fqP:FindFirstChild("HumanoidRootPart")
if gfA and gfA:IsA("BasePart")then return 2 end
if DYY==0 and fqP:FindFirstChildWhichIsA("BasePart",true)then DYY=1 end
end
end
return DYY
end
local function ZTa()
local VY7=workspace:FindFirstChild("CurrentRoom")
if not VY7 then GqJ,xjZ=nil,nil return nil end
local ZQR=-1
if GqJ and GqJ.Parent==VY7 and xjZ and xjZ.Parent==GqJ
and xjZ.Name=="Monsters"then
if os.clock()<g8P then return GqJ end
g8P=os.clock()+0.25
ZQR=TQT.rosterQuality(xjZ)
if ZQR==2 then return GqJ end
else GqJ,xjZ=nil,nil end
local Qt4,Jo3
for kLP,HRW in ipairs(VY7:GetChildren())do
local XKC=HRW:FindFirstChild("Monsters")
if XKC then
local FhT=XKC==xjZ and ZQR or TQT.rosterQuality(XKC)
if FhT>ZQR or ZQR==0 then
GqJ,xjZ,g8P,ZQR=HRW,XKC,os.clock()+0.25,FhT
end
if ZQR==2 then break end

for XUo,nak in ipairs(HRW:GetChildren())do
if nak~=XKC and nak~=xjZ and nak.Name=="Monsters"then
local zIs=TQT.rosterQuality(nak)
if zIs>ZQR then
GqJ,xjZ,g8P,ZQR=HRW,nak,os.clock()+0.25,zIs
if ZQR==2 then return HRW end
end
end
end
end
if not Qt4 and HRW:FindFirstChild("Generators")then Qt4=HRW end
if not Jo3 and HRW:IsA("Model")then Jo3=HRW end
end
return GqJ or Qt4 or Jo3
end
local function r5Y(Jax)
if not pLd or pLd.Parent~=workspace then pLd=workspace:FindFirstChild("Info")end
if not Jax then return pLd end
local qI8=pLd and pLd:FindFirstChild(Jax)
return qI8 and qI8.Value
end
local function ShP(I47)
local Coj=Vh6()
local nk3=Coj and Coj:FindFirstChild("Stats")
local pnY=nk3 and nk3:FindFirstChild(I47)
return pnY and pnY.Value
end
local function C8D(U2m)
if U2m:IsA("BasePart")then return U2m.Position end
if U2m:IsA("Model")then return U2m:GetPivot().Position end
if U2m:IsA("Attachment")then return U2m.WorldPosition end
local O0R=U2m:FindFirstChildWhichIsA("BasePart",true)
return O0R and O0R.Position
end
local function Gry(Sgy)return Vector3.new(Sgy.X,0,Sgy.Z)end
local function KXx(r2h,w4S)
local Aud,qKU=r2h.X-w4S.X,r2h.Z-w4S.Z
return math.sqrt(Aud*Aud+qKU*qKU)
end

local Cy0,iOe,V0h,o5b=0,-1,{},false
mwz(ZQ8.Heartbeat:Connect(function()Cy0+=1 end))
local function yfc()
if iOe==Cy0 then return V0h end
local C9M=ZTa()
local iSe=TQT.rosterFor(C9M)
local IGF={}
o5b=not iSe
for WUb,Fza in ipairs(iSe and iSe:GetChildren()or{})do
if not TQT.rosterMember(Fza)then continue end
local vK5=Fza:FindFirstChild("HumanoidRootPart")
if vK5 and vK5:IsA("BasePart")then
IGF[#IGF+1]=Fza
elseif not o5b then

o5b=true
end
end
iOe,V0h=Cy0,IGF
return IGF
end
local function lAg(Fbp)
local D51=Fbp:FindFirstChild("HumanoidRootPart")
return D51 and D51:IsA("BasePart")and D51.Position or Fbp:GetPivot().Position
end

local function dTM(s1s)
local LeH=s1s and s1s:FindFirstChild("Stats")
local ngI,RL8=LeH and LeH:FindFirstChild("Stealth"),LeH and LeH:FindFirstChild("StealthModifier")
local vOe=(ngI and ngI.Value or 10)*(RL8 and RL8.Value or 1)
return math.clamp(10/math.max(vOe,1),0.6,1.5)
end


local WdK
do
local YvX,lzs=-1,{}
WdK=function()
if YvX==Cy0 then return lzs end
local nWb,xlO={},Vh6()
for GNE,kYm in ipairs(rih())do
local zc9=kYm:FindFirstChildOfClass("Humanoid")
if kYm~=xlO and zc9 and zc9.Health>0 then nWb[#nWb+1]={pos=kYm:GetPivot().Position,x=dTM(kYm)}end
end
YvX,lzs=Cy0,nWb
return nWb
end
end
local function Eax()
local vcq={}
for mct,mbR in ipairs(WdK())do vcq[mct]=mbR.pos end
return vcq
end

local function MTx(JOH)
local zxd=math.huge
for ff0,ph8 in ipairs(WdK())do
zxd=math.min(zxd,KXx(ph8.pos,JOH)/ph8.x)
end
return zxd
end
local function A5O(Nx6)
local J7A=math.huge
for EPB,ei2 in ipairs(yfc())do J7A=math.min(J7A,KXx(lAg(ei2),Nx6))end
return J7A
end



O2R="input"
local HgB={
SkillCheckTap=Enum.KeyCode.Space,Sprint=Enum.KeyCode.LeftShift,Interact=Enum.KeyCode.E,
GeneratorStop=Enum.KeyCode.E,Item1=Enum.KeyCode.One,Item2=Enum.KeyCode.Two,
Item3=Enum.KeyCode.Three,Item4=Enum.KeyCode.Four,UseAbility=Enum.KeyCode.F,
}
pcall(function()
local CBS=require(EEC.SharedUtils.InputService)
if type(CBS.GetBoundKeyCode)~="function"then return end
TQT.manualReserved=function(ycd)
for Bq1,Xdl in pairs(HgB)do
local Dus,hfJ=pcall(CBS.GetBoundKeyCode,CBS,Bq1,"Keyboard")
if not Dus or typeof(hfJ)~="EnumItem"or hfJ==Enum.KeyCode.Unknown then hfJ=Xdl end
if hfJ==ycd then return true end
end
return false
end
for UDQ in pairs(HgB)do
local hdN,pXT=pcall(CBS.GetBoundKeyCode,CBS,UDQ,"Keyboard")
if hdN and typeof(pXT)=="EnumItem"then HgB[UDQ]=pXT end
end
end)
if not NAV then return end


local function tGC(dcP,qBZ,OzC)
if not NAV or(dcP and TQT.input:GetFocusedTextBox())then return end
OzC=OzC or"sprint"
local XTI=TQT.held[qBZ]
if dcP then
if not XTI then
if not TQT.sendKey(true,qBZ,false,game)then return end
XTI={}
TQT.held[qBZ]=XTI
end
XTI[OzC]=true
elseif XTI and XTI[OzC]then
XTI[OzC]=nil
if not next(XTI)then
TQT.held[qBZ]=nil
TQT.sendKey(false,qBZ,false,game)
end
end
end
function TQT.releaseInputs()
for aef in pairs(TQT.held)do TQT.sendKey(false,aef,false,game)end
table.clear(TQT.held)
local FKj=TQT.mouse
TQT.mouse=nil
if FKj then TQT.sendMouse(FKj.X,FKj.Y,0,false,game,1)end
end
local function RbS(BCm,EUy)
local w41={}
tGC(true,BCm,w41)
task.delay(EUy or(0.03+math.random()*0.04),tGC,false,BCm,w41)
end
local function QNz()RbS(HgB.SkillCheckTap)end
local function u74(Sd9)
if not NAV or not T5U.Autoplay then return end
local BYY={}
tGC(true,HgB.Interact,BYY)
task.wait((tonumber(Sd9)or 0)+0.06+math.random()*0.05)
tGC(false,HgB.Interact,BYY)
end
local function hXQ(nSG)
if not NAV or TQT.mouse or TQT.input:GetFocusedTextBox()then return end
local gKj=nSG.AbsolutePosition+nSG.AbsoluteSize/2
local Uq9=game:GetService("GuiService"):GetGuiInset()
local oiP=nSG:FindFirstAncestorWhichIsA("ScreenGui")
if oiP and oiP.IgnoreGuiInset then Uq9=Vector2.zero end
local smm={X=gKj.X+Uq9.X,Y=gKj.Y+Uq9.Y}
if not TQT.sendMouse(smm.X,smm.Y,0,true,game,1)then return end
TQT.mouse=smm
task.wait(0.05)
if TQT.mouse==smm then
TQT.mouse=nil
TQT.sendMouse(smm.X,smm.Y,0,false,game,1)
end
end
local lXs,mC1=false,0
local function iPx(niO)
if niO==lXs then return end
lXs,mC1=niO,os.clock()
tGC(niO,HgB.Sprint)
end


mwz(ZQ8.Heartbeat:Connect(function()
if lXs and os.clock()-mC1>0.6 and ShP("HoldingSprint")==false then
lXs=false
tGC(false,HgB.Sprint)
end
end))


local Fiv=function()return{}end
local IEd=function()return{}end

local jaH=0
local function map()return os.clock()<jaH end



local nUR={points=nil,i=1,heading=nil,stuck=0,bumps={}}

nUR.isLabs=function()
local ZA0=r5Y()
return ZA0~=nil and ZA0:GetAttribute("Labs")==true
end


do
local x2s,s47=0,false
nUR.inElevator=function(KBw,uTs)
local EL1=workspace:FindFirstChild("Elevators")
local VUj=EL1 and EL1:FindFirstChild("Elevator")
local xdN=VUj and VUj:FindFirstChild("ElevatorHitBox")
if not(xdN and xdN:IsA("BasePart"))then return false end
local HUm=uTs or 4
local KFO=xdN.CFrame:PointToObjectSpace(Vector3.new(KBw.X,xdN.Position.Y,KBw.Z))
return math.abs(KFO.X)<=xdN.Size.X*0.5+HUm and math.abs(KFO.Z)<=xdN.Size.Z*0.5+HUm
end
nUR.inClosedElevator=function(LUe)
local RHL=workspace:FindFirstChild("Elevators")
local TuJ=RHL and RHL:FindFirstChild("Elevator")
local Xxp=TuJ and TuJ:FindFirstChild("ElevatorHitBox")
if not(Xxp and Xxp:IsA("BasePart"))then return false end

local e0G,n9H=r5Y("GeneratorsCompleted"),r5Y("RequiredGenerators")
local at4=type(e0G)=="number"and type(n9H)=="number"and n9H>0 and e0G>=n9H
if not at4 then
return nUR.inElevator(LUe,6)
end
if os.clock()-x2s>0.5 then
x2s=os.clock()
local xEa,vdG=TuJ:FindFirstChild("ElevatorDoor"),TuJ:FindFirstChild("Positions")
local WOg,lhi=vdG and vdG:FindFirstChild("DoorOpen"),vdG and vdG:FindFirstChild("DoorClose")
if xEa and xEa:IsA("Model")and WOg and lhi then
local JIB=xEa:GetPivot().Position
s47=(JIB-lhi.Position).Magnitude<(JIB-WOg.Position).Magnitude
else
s47=false
end
end
if not s47 then return false end
return nUR.inElevator(LUe,2)
end
end


nUR.blockPart=function(Z0e,MLF,qUj)
local Lrg,Xbi=MLF.Size/2,MLF.CFrame
local ELN=math.abs(Xbi.RightVector.X)*Lrg.X+math.abs(Xbi.UpVector.X)*Lrg.Y+math.abs(Xbi.LookVector.X)*Lrg.Z
local DBj=math.abs(Xbi.RightVector.Z)*Lrg.X+math.abs(Xbi.UpVector.Z)*Lrg.Y+math.abs(Xbi.LookVector.Z)*Lrg.Z
if ELN>40 or DBj>40 then return 0 end
local VN2,CdL=0,1.5
local WbD=math.max(0,math.floor((MLF.Position.X-ELN-CdL-Z0e.minX)/qUj))
local ibz=math.min(Z0e.w-1,math.ceil((MLF.Position.X+ELN+CdL-Z0e.minX)/qUj))
local iVU=math.max(0,math.floor((MLF.Position.Z-DBj-CdL-Z0e.minZ)/qUj))
local Bt0=math.min(Z0e.h-1,math.ceil((MLF.Position.Z+DBj+CdL-Z0e.minZ)/qUj))
for GfG=WbD,ibz do
for ufU=iVU,Bt0 do
local xXs=Xbi:PointToObjectSpace(Vector3.new(Z0e.minX+GfG*qUj,MLF.Position.Y,Z0e.minZ+ufU*qUj))
if math.abs(xXs.X)<=Lrg.X+CdL and math.abs(xXs.Z)<=Lrg.Z+CdL then
local G5t=ufU*Z0e.w+GfG
if not Z0e.solid[G5t]then Z0e.solid[G5t]=true VN2+=1 end
end
end
end
return VN2
end



local vbI,zjf,qSv=2,3,1.7
local nKX
local eub={DoorHitbox=1,ElevatorHitBox=1,ForceZone=1,MonsterBlocker=1,SpawnZones=1,InvisWall=1,DoorVisible=1}


local function xbc()
local p7O={}
local bnw=workspace:FindFirstChild("Elevators")
local MPR=bnw and bnw:FindFirstChild("Elevator")
if not MPR then return p7O end
for lhl,aDe in ipairs({"ElevatorDoor","TrapDoorL","TrapDoorR"})do
local TI6=MPR:FindFirstChild(aDe)
if TI6 then
if TI6:IsA("BasePart")then p7O[TI6]=true end
for AnS,Rt6 in ipairs(TI6:GetDescendants())do p7O[Rt6]=true end
end
end
return p7O
end



local ifC={}
local function tqd(gWy)
local Dag=gWy.CollisionGroup
local Hc7=ifC[Dag]
if Hc7==nil then
local ghz,Vyo=pcall(game:GetService("PhysicsService").CollisionGroupsAreCollidable,game:GetService("PhysicsService"),Dag,"Player")
Hc7=not ghz or Vyo==true
ifC[Dag]=Hc7
end
return Hc7
end


do
local h3T,YDP=-1,0
nUR.searchSlice=CTN_NO_VIRTUALIZE(function(stU,Y6y)
local YjD,oxr=TQT.generation,T5U.Autoplay
local ou1=Cy0
local cG7=Y6y and Y6y.revision
if Cy0~=h3T then h3T,YDP=Cy0,os.clock()end
return function()
local Sy6=os.clock()
if Cy0~=h3T then h3T,YDP=Cy0,Sy6 end
local OJA=math.clamp(tonumber(T5U.ThinkBudgetMs)or 14,4,20)*0.001
local Pmt=Sy6-YDP>=(nUR.noPfs and(OJA*1.25)or OJA)
if Pmt then
task.wait()
if Cy0~=h3T then h3T,YDP=Cy0,os.clock()end
end
if Pmt or Cy0~=ou1 then
ou1=Cy0
if not stU.Parent or ZTa()~=stU then return false end
end
return NAV and YjD==TQT.generation and oxr==T5U.Autoplay
and(not Y6y or(nKX==Y6y and Y6y.revision==cG7))
end
end)
end
local function UD2(e4x,i16,yFD,sgM)
if not i16 then return true end
local t0J=i16:FindFirstChild("Monsters")
for GU4,XFE in ipairs(i16:GetDescendants())do
if GU4%64==0 and not sgM()then return false end
if XFE:IsA("BasePart")and XFE.CanCollide and not eub[XFE.Name]and not yFD[XFE]and tqd(XFE)
and not(t0J and XFE:IsDescendantOf(t0J))then
e4x[#e4x+1]=XFE
end
end
return true
end





local ENb=2.6
local VYw=CTN_NO_VIRTUALIZE(function()
local dIQ,KaP=ZTa(),IFf()
if not(dIQ and KaP)then return nil end
local ng9=KaP.Position.Y-3
local VpF,swn={},xbc()


local oQM=workspace:FindFirstChild("Elevators")
local zTQ=oQM and oQM:FindFirstChild("Elevator")
if zTQ then
for bFN,ygz in ipairs({"TrapDoorL","TrapDoorR"})do
local RL4=zTQ:FindFirstChild(ygz)
if RL4 then
if RL4:IsA("BasePart")then swn[RL4]=nil end
for P3v,wCN in ipairs(RL4:GetDescendants())do swn[wCN]=nil end
end
end
end
local aOq=nUR.searchSlice(dIQ)
if not UD2(VpF,dIQ,swn,aOq)
or not UD2(VpF,workspace:FindFirstChild("Borders"),swn,aOq)
or not UD2(VpF,workspace:FindFirstChild("Elevators"),swn,aOq)then return nil end
local gQD,UMc=KaP.Position.X-40,KaP.Position.Z-40
local bFH,iW9=KaP.Position.X+40,KaP.Position.Z+40



local HSI,gpu,NMB=qSv,zjf,5.5



do
local HsL=in7()
if HsL and HsL.HipHeight>0 then ENb=math.clamp(HsL.HipHeight+0.35,1.2,2.6)end
end
do
local idz=Vh6()
local END,j9x,oAr=pcall(function()return idz:GetBoundingBox()end)
if END and oAr then
HSI=math.clamp(math.max(oAr.X,oAr.Z)/2*0.9+0.1,qSv,2.2)
gpu=HSI+1.3
NMB=math.clamp(oAr.Y+0.3,5.5,9)
end
end
local oND={}
for oAo,y1h in ipairs(VpF)do
if oAo%32==0 and not aOq()then return nil end
local mxW=y1h.Size/2
local dqo=y1h.CFrame
local U4k=math.abs(dqo.RightVector.X)*mxW.X+math.abs(dqo.UpVector.X)*mxW.Y+math.abs(dqo.LookVector.X)*mxW.Z
local t9l=math.abs(dqo.RightVector.Y)*mxW.X+math.abs(dqo.UpVector.Y)*mxW.Y+math.abs(dqo.LookVector.Y)*mxW.Z
local Bpu=math.abs(dqo.RightVector.Z)*mxW.X+math.abs(dqo.UpVector.Z)*mxW.Y+math.abs(dqo.LookVector.Z)*mxW.Z
if y1h.Position.Y+t9l>ng9-14 and y1h.Position.Y-t9l<ng9+20 and U4k<400 and Bpu<400 then
oND[#oND+1]={p=y1h,rx=U4k,ry=t9l,rz=Bpu,half=mxW}
gQD,bFH=math.min(gQD,y1h.Position.X-U4k),math.max(bFH,y1h.Position.X+U4k)
UMc,iW9=math.min(UMc,y1h.Position.Z-Bpu),math.max(iW9,y1h.Position.Z+Bpu)
end
end
local ZBp={room=dIQ,minX=gQD-4,minZ=UMc-4,y=KaP.Position.Y,solid={},soft={},gy={},hazard={}}
ZBp.w=math.ceil((bFH-gQD+8)/vbI)
ZBp.h=math.ceil((iW9-UMc+8)/vbI)


local CWE=RaycastParams.new()
CWE.FilterType=Enum.RaycastFilterType.Include
CWE.FilterDescendantsInstances=VpF
local rsz,Ttw=ng9+14,ng9-14
local CMr,qly={},{}
local idf=0
for PDT=0,ZBp.h-1 do
for Tf6=0,ZBp.w-1 do
local rxH=PDT*ZBp.w+Tf6
local YNl,riY=ZBp.minX+Tf6*vbI,ZBp.minZ+PDT*vbI
local rJe=rsz
for SYE=1,4 do
local T99=workspace:Raycast(Vector3.new(YNl,rJe,riY),Vector3.new(0,Ttw-rJe,0),CWE)
if not T99 then break end
if T99.Position.Y>ng9+10 or T99.Normal.Y<0.55 then
rJe=T99.Position.Y-0.05
else
ZBp.gy[rxH],CMr[rxH]=T99.Position.Y,T99.Instance
qly[T99.Instance]=true
break
end
end
if not ZBp.gy[rxH]then ZBp.solid[rxH]=true end
idf+=1
if idf%32==0 and not aOq()then return nil end
end
end


for HwL,t8Q in ipairs(oND)do
local DhJ=t8Q.p
local ep8=qly[DhJ]and t8Q.rx>=vbI*2 and t8Q.rz>=vbI*2
if not ep8 then
local M56=DhJ.CFrame
local txT=math.floor((DhJ.Position.X-t8Q.rx-gpu-ZBp.minX)/vbI)
local cZZ=math.ceil((DhJ.Position.X+t8Q.rx+gpu-ZBp.minX)/vbI)
local nHG=math.floor((DhJ.Position.Z-t8Q.rz-gpu-ZBp.minZ)/vbI)
local uM8=math.ceil((DhJ.Position.Z+t8Q.rz+gpu-ZBp.minZ)/vbI)
local o2N,P1d=DhJ.Position.Y-t8Q.ry,DhJ.Position.Y+t8Q.ry
for SvE=math.max(0,txT),math.min(ZBp.w-1,cZZ)do
for X4b=math.max(0,nHG),math.min(ZBp.h-1,uM8)do
local IoQ=X4b*ZBp.w+SvE
idf+=1
if idf%128==0 and not aOq()then return nil end
local c0A=ZBp.gy[IoQ]
if c0A and CMr[IoQ]~=DhJ and P1d>c0A+1.2 and o2N<c0A+NMB then
local AW3=M56:PointToObjectSpace(Vector3.new(ZBp.minX+SvE*vbI,DhJ.Position.Y,ZBp.minZ+X4b*vbI))
local aCs,nk1=math.abs(AW3.X)-t8Q.half.X,math.abs(AW3.Z)-t8Q.half.Z
if aCs<=HSI and nk1<=HSI then
ZBp.solid[IoQ]=true
elseif aCs<=gpu and nk1<=gpu then
ZBp.soft[IoQ]=true
end
end
end
end
end
if HwL%32==0 and not aOq()then return nil end
end
if not aOq()then return nil end

do
local ptI=math.clamp(math.round((KaP.Position.X-ZBp.minX)/vbI),0,ZBp.w-1)
local rrj=math.clamp(math.round((KaP.Position.Z-ZBp.minZ)/vbI),0,ZBp.h-1)
local ieq=rrj*ZBp.w+ptI
if not ZBp.gy[ieq]then
ZBp.gy[ieq]=ng9
ZBp.solid[ieq]=nil
end
end
ZBp.count=#oND
ZBp.built=os.clock()


local LPZ=nUR.learnedWalls
if LPZ and LPZ.room==dIQ then
for oJf,L0x in ipairs(LPZ.list)do

local MwF=math.clamp(math.round((L0x.X-ZBp.minX)/vbI),0,ZBp.w-1)
local fXw=math.clamp(math.round((L0x.Z-ZBp.minZ)/vbI),0,ZBp.h-1)
local BhF=fXw*ZBp.w+MwF
if not ZBp.solid[BhF]then ZBp.solid[BhF]=true ZBp.learned=(ZBp.learned or 0)+1 end
end
for OYx in pairs(LPZ.parts or{})do
if OYx.Parent then ZBp.learned=(ZBp.learned or 0)+nUR.blockPart(ZBp,OYx,vbI)end
end
end
local zGY=nUR.pocketMemory
if zGY and zGY.room==dIQ then
ZBp.chasePockets={}
for rsW,g9u in ipairs(zGY.cells)do
local QvG,mDW=math.round((g9u.X-ZBp.minX)/vbI),math.round((g9u.Z-ZBp.minZ)/vbI)
local SwM=mDW*ZBp.w+QvG
if QvG>=0 and QvG<ZBp.w and mDW>=0 and mDW<ZBp.h and ZBp.gy[SwM]and math.abs(ZBp.gy[SwM]-g9u.Y)<=ENb then
ZBp.chasePockets[SwM]=true
end
end
end
nKX=ZBp
return ZBp
end)

local function PMp(Zzz,rMJ)
return math.clamp(math.round((rMJ.X-Zzz.minX)/vbI),0,Zzz.w-1),math.clamp(math.round((rMJ.Z-Zzz.minZ)/vbI),0,Zzz.h-1)
end
local function FVM(FGl,GaU,NR4)
return Vector3.new(FGl.minX+(GaU%FGl.w)*vbI,(FGl.gy[GaU]or FGl.y-3)+(NR4 or 3),FGl.minZ+(GaU//FGl.w)*vbI)
end
local function XnK(vqy,b17,CpT)
local zOJ,Amo=vqy.gy[b17],vqy.gy[CpT]
return zOJ~=nil and Amo~=nil and math.abs(zOJ-Amo)<=ENb
end

local function BP7(sSk,zIK,pYb,OEp)
local cza,dEm
local v79,v8C,GRS,S71=sSk.w,sSk.h,sSk.solid,sSk.gy
for pKA=0,14 do
for xYh=-pKA,pKA do


local Le3=(xYh==-pKA or xYh==pKA)and 1 or 2*pKA
for osc=-pKA,pKA,Le3 do
local kuB,VVP=zIK+xYh,pYb+osc
local ZLL=VVP*v79+kuB
if kuB>=0 and VVP>=0 and kuB<v79 and VVP<v8C and not GRS[ZLL]and S71[ZLL]then
if not OEp or math.abs(S71[ZLL]-OEp)<=5 then return kuB,VVP end
if not cza then cza,dEm=kuB,VVP end
end
end
end
end
return cza,dEm
end
local function FNs(BeB,BHS,szf,NR9,M0q)
if next(nUR.blotHands)and nUR.handBlocked(FVM(BeB,szf*BeB.w+BHS),FVM(BeB,M0q*BeB.w+NR9),1.5)then return false end
local zGu=math.max(math.abs(NR9-BHS),math.abs(M0q-szf))*2
local vLT=BeB.soft[szf*BeB.w+BHS]or BeB.soft[M0q*BeB.w+NR9]
local yVl=BeB.hazard[szf*BeB.w+BHS]or BeB.hazard[M0q*BeB.w+NR9]
local Wht=szf*BeB.w+BHS
for Vrf=0,zGu do
local xIg=zGu==0 and 0 or Vrf/zGu
local WSS,Tkw=math.round(BHS+(NR9-BHS)*xIg),math.round(szf+(M0q-szf)*xIg)
local WnB=Tkw*BeB.w+WSS
if BeB.solid[WnB]or(not vLT and BeB.soft[WnB])or(not yVl and BeB.hazard[WnB])then return false end
if WnB~=Wht then
local B0S,XrD=Wht%BeB.w,Wht//BeB.w
if BeB.solid[XrD*BeB.w+WSS]or BeB.solid[Tkw*BeB.w+B0S]or not XnK(BeB,Wht,WnB)then return false end
end
Wht=WnB
end
return true
end





local GWg=CTN_NO_VIRTUALIZE(function(qbw)
local tKo=IFf()
if not tKo then return nil end
local Dgd,haW=BP7(qbw,PMp(qbw,tKo.Position))
if not Dgd then return nil end
local P7t,W50,lEX,nfm=qbw.w,qbw.h,qbw.solid,qbw.gy
local ntW=haW*P7t+Dgd
if qbw.reach and qbw.reach[ntW]then return qbw.reach end
local WBD,TnA=nUR.searchSlice(qbw.room,qbw),0
local C7v,PZh,o4W={[ntW]=true},{ntW},1
while o4W>0 do
TnA+=1
if TnA%128==0 and not WBD()then return nil end
local QYx=PZh[o4W]
PZh[o4W]=nil
o4W-=1
local TRf,uLT,cQZ=QYx%P7t,QYx//P7t,nfm[QYx]
for Ly9=1,4 do
local fLn,Gt1=TRf+(Ly9==1 and 1 or Ly9==2 and-1 or 0),uLT+(Ly9==3 and 1 or Ly9==4 and-1 or 0)
local IDD=Gt1*P7t+fLn
if fLn>=0 and Gt1>=0 and fLn<P7t and Gt1<W50 and not lEX[IDD]and not C7v[IDD]then
local S32=nfm[IDD]
if cQZ and S32 and math.abs(cQZ-S32)<=ENb then
C7v[IDD]=true
o4W+=1
PZh[o4W]=IDD
end
end
end
end
qbw.reach=C7v
return C7v
end)


local function z3h(QBR,rO8)
local j9U,CnK={},0
local htx=T93:GetTagged("IchorPuddleZone")
for kys,F5b in ipairs(IEd())do htx[#htx+1]=F5b end
for hwy,Uwt in ipairs(htx)do
if Uwt:IsA("BasePart")and Uwt.Parent then
local EYO=Uwt.Size/2
local b10=math.abs(Uwt.CFrame.RightVector.X)*EYO.X+math.abs(Uwt.CFrame.LookVector.X)*EYO.Z+2.5
local lvA=math.abs(Uwt.CFrame.RightVector.Z)*EYO.X+math.abs(Uwt.CFrame.LookVector.Z)*EYO.Z+2.5
local CZz,uAC=PMp(QBR,Uwt.Position-Vector3.new(b10,0,lvA))
local bae,Qd2=PMp(QBR,Uwt.Position+Vector3.new(b10,0,lvA))
for bZV=CZz,bae do
for Nah=uAC,Qd2 do
CnK+=1
if CnK%64==0 and not rO8()then return false end
local iaO=Uwt.CFrame:PointToObjectSpace(Vector3.new(QBR.minX+bZV*vbI,Uwt.Position.Y,QBR.minZ+Nah*vbI))
if math.abs(iaO.X)<=EYO.X+2.5 and math.abs(iaO.Z)<=EYO.Z+2.5 then
j9U[Nah*QBR.w+bZV]=true
end
end
end
end
end
QBR.hazard=j9U
return true
end

local YQx={{1,0,1},{-1,0,1},{0,1,1},{0,-1,1},{1,1,1.414},{1,-1,1.414},{-1,1,1.414},{-1,-1,1.414}}
local Uxj=CTN_NO_VIRTUALIZE(function(pUD)
local rpi=IFf()
if not(rpi and pUD)then return nil end
local xMs=nKX
if not xMs or xMs.room~=ZTa()or not xMs.room.Parent or math.abs(rpi.Position.Y-xMs.y)>20 then xMs=VYw()end
if not xMs then return nil end


local CGP=nUR.searchSlice(xMs.room,xMs)
local MnW,Ovh=os.clock(),nUR.dangerScale or 1
if not xMs.hazardAt or MnW-xMs.hazardAt>0.5 then
if not z3h(xMs,CGP)then return nil end
MnW=os.clock()
xMs.hazardAt=MnW
end
if not xMs.dangerAt or MnW-xMs.dangerAt>0.15 or xMs.dangerScale~=Ovh then


local ng6={}
for AJc,FB0 in ipairs(Fiv())do
ng6[#ng6+1]={(FB0[1]-xMs.minX)/vbI,(FB0[2]-xMs.minZ)/vbI,FB0[3]/vbI,FB0[4]*Ovh}
end
xMs.srcs,xMs.dcache,xMs.dangerAt,xMs.dangerScale=ng6,{},MnW,Ovh
end
local k6q,KQ6=BP7(xMs,PMp(xMs,rpi.Position))
local v1q,wGa=PMp(xMs,pUD)
local E50,xWy=BP7(xMs,v1q,wGa,pUD.Y-3)
if not(k6q and E50)then return nil end
local Aj1,uma,iGy,YAU,rBI,Av6=xMs.w,xMs.h,xMs.solid,xMs.soft,xMs.hazard,xMs.gy
local rGB,mgg=KQ6*Aj1+k6q,xWy*Aj1+E50
local cmQ=nUR.thinkDepth and nUR.thinkDepth()or 3
local rtS=({1.65,1.4,1.28,1.1})[cmQ]or 1.28
local vWH=({1400,2600,4200,7000})[cmQ]or 4200
xMs.pCache=xMs.pCache or{}
local LY5=rGB*1048576+mgg
local sfI=xMs.pCache[LY5]
if sfI and MnW-sfI.at<0.25 and sfI.dat==xMs.dangerAt and sfI.d==cmQ then
return sfI.pts
end
local nPw,wn8,rAj=xMs.srcs,xMs.dcache,#xMs.srcs
local H5i=nUR.handZones()
local WO5=#H5i>0
local zbT,Xsp=xMs.minX,xMs.minZ
local function pfh(V53,cPh,Y7T)
local wqT=wn8[V53]
if wqT then return wqT end
wqT=0
for TcU=1,rAj do
local Dkg=nPw[TcU]
local cIp,j66=cPh-Dkg[1],Y7T-Dkg[2]
local aFG,iyN=cIp*cIp+j66*j66,Dkg[3]
local pBu=iyN*iyN
if aFG<pBu then wqT+=iyN*(1-aFG/pBu)*Dkg[4]end
end
wn8[V53]=wqT
return wqT
end

local mOy,jNV,zmS={[rGB]=0},{},{}
local L4k,dGt,KLI={0},{rGB},1
local esB,F2t=false,0
while KLI>0 do
if F2t%48==0 and not CGP()then return nil end
F2t+=1
if F2t>vWH then break end
local bms=dGt[1]
local hOp,IMI=L4k[KLI],dGt[KLI]
L4k[KLI],dGt[KLI]=nil,nil
KLI-=1
if KLI>0 then
local cWI=1
while true do
local QRQ=cWI*2
if QRQ>KLI then break end
if QRQ<KLI and L4k[QRQ+1]<L4k[QRQ]then QRQ+=1 end
if L4k[QRQ]>=hOp then break end
L4k[cWI],dGt[cWI]=L4k[QRQ],dGt[QRQ]
cWI=QRQ
end
L4k[cWI],dGt[cWI]=hOp,IMI
end
if bms==mgg then esB=true break end
if not zmS[bms]then
zmS[bms]=true
local JOt,tDM,i3z,AUq=bms%Aj1,bms//Aj1,Av6[bms],mOy[bms]
for bvq=1,8 do
local olG=YQx[bvq]
local vvb,UWX=JOt+olG[1],tDM+olG[2]
if vvb>=0 and UWX>=0 and vvb<Aj1 and UWX<uma then
local U2u=UWX*Aj1+vvb
local Go0=Av6[U2u]
if not zmS[U2u]and not iGy[U2u]and not iGy[tDM*Aj1+vvb]and not iGy[UWX*Aj1+JOt]
and i3z and Go0 and math.abs(i3z-Go0)<=ENb then
if WO5 then
local GxR,Uvd=zbT+vvb*vbI,Xsp+UWX*vbI
local hhO=false
for crz=1,#H5i do
local t3p=H5i[crz]
local WPN=t3p.radius+4
local wVk,IpU=GxR-t3p.pos.X,Uvd-t3p.pos.Z
if wVk*wVk+IpU*IpU<=WPN*WPN then hhO=true break end
end
if hhO and nUR.handBlocked(FVM(xMs,bms),FVM(xMs,U2u),1.5)then continue end
end
local bMy=AUq+olG[3]+pfh(U2u,vvb,UWX)+(YAU[U2u]and 4 or 0)+(rBI[U2u]and 30 or 0)
if bMy<(mOy[U2u]or math.huge)then
mOy[U2u],jNV[U2u]=bMy,bms

local hsy,c7A=math.abs(vvb-E50),math.abs(UWX-xWy)
local Xjq=bMy+(hsy>c7A and hsy+0.414*c7A or c7A+0.414*hsy)*rtS
KLI+=1
local vEp=KLI
while vEp>1 do
local DGU=vEp//2
if L4k[DGU]<=Xjq then break end
L4k[vEp],dGt[vEp]=L4k[DGU],dGt[DGU]
vEp=DGU
end
L4k[vEp],dGt[vEp]=Xjq,U2u
end
end
end
end
end
end
if not esB then
if os.clock()-(xMs.built or 0)>5 then nKX=nil end
return nil
end
local MXt,QZQ={},mgg
while QZQ do MXt[#MXt+1]=QZQ QZQ=jNV[QZQ]end
local emL=#MXt
for Ocw=1,emL//2 do MXt[Ocw],MXt[emL+1-Ocw]=MXt[emL+1-Ocw],MXt[Ocw]end



local t25,Dmt={{Position=FVM(xMs,rGB)}},1
while Dmt<emL do
local cou=math.min(emL,Dmt+50)
local hP9,nrG=MXt[Dmt]%Aj1,MXt[Dmt]//Aj1


while cou>Dmt+1 do
if(cou-Dmt)%5==0 and not CGP()then return nil end
local rEB,pr2=MXt[cou]%Aj1,MXt[cou]//Aj1
if FNs(xMs,hP9,nrG,rEB,pr2)then
local oGX=math.max(math.abs(rEB-hP9),math.abs(pr2-nrG))
local BgC=mOy[MXt[cou]]-mOy[MXt[Dmt]]-(cou-Dmt)+0.1
for PWA=1,oGX do
local YCp,LDr=math.round(hP9+(rEB-hP9)*PWA/oGX),math.round(nrG+(pr2-nrG)*PWA/oGX)
BgC-=pfh(LDr*Aj1+YCp,YCp,LDr)
if BgC<0 then break end
end
if BgC>=0 then break end
end
cou-=1
end
t25[#t25+1]={Position=FVM(xMs,MXt[cou])}
Dmt=cou
end
if xMs.pCache then
xMs.pCacheN=(xMs.pCacheN or 0)+1
if xMs.pCacheN>=96 then
table.clear(xMs.pCache)
xMs.pCacheN=1
end
xMs.pCache[LY5]={at=MnW,dat=xMs.dangerAt,d=cmQ,pts=t25}
end
return t25
end)




local dFc={}
do
local L6Z,a0M=0,0
function nUR.cachePath(x5j,Rm4,uUB)
local DzZ=os.clock()
if DzZ>=a0M or L6Z>=128 then
L6Z=0
for rJr,s2S in pairs(dFc)do
if DzZ-s2S.at>=3 then dFc[rJr]=nil else L6Z+=1 end
end
if L6Z>=128 then table.clear(dFc);L6Z=0 end
a0M=DzZ+3
end
if not dFc[x5j]then L6Z+=1 end
dFc[x5j]={at=DzZ,from=Rm4,pts=uUB}
end
end
local function wnk(YDL)
local t71,jRP,B1U=TQT.generation,T5U.Autoplay,ZTa()
local lhH=IFf()


local Uxw=0
if lhH then
for puK,Tzi in ipairs(nUR.bumps)do
if os.clock()-Tzi.t<8 and(Tzi.pos-lhH.Position).Magnitude<10 then Uxw+=1 end
end
end
local Nta=(Uxw<3 or nUR.noPfs)and Uxj(YDL)or nil
if not NAV or TQT.generation~=t71 or jRP~=T5U.Autoplay or ZTa()~=B1U then return nil end
if Nta then return Nta end
if nUR.noPfs or not(lhH and YDL)then return nil end
local DYj=("%d,%d,%d"):format(math.round(YDL.X/4),math.round(YDL.Y/4),math.round(YDL.Z/4))
local Z7l=dFc[DYj]
if Z7l and os.clock()-Z7l.at<3 and(Z7l.from-lhH.Position).Magnitude<6 then return Z7l.pts or(Uxw>=3 and Uxj(YDL)or nil)end
local Fop
local jzR=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,AgentCanClimb=false,WaypointSpacing=4})
local a9N=pcall(function()jzR:ComputeAsync(lhH.Position,YDL)end)
if not NAV or TQT.generation~=t71 or jRP~=T5U.Autoplay or ZTa()~=B1U then return nil end
if a9N and jzR.Status==Enum.PathStatus.Success then
Fop={}
for NsH,eVP in ipairs(jzR:GetWaypoints())do Fop[#Fop+1]={Position=eVP.Position+Vector3.new(0,3,0)}end
if#Fop==0 then Fop=nil end
end
nUR.cachePath(DYj,lhH.Position,Fop)
if not Fop and Uxw>=3 then Fop=Uxj(YDL)end
return Fop
end

local function atQ(qh6)
local uIj=wnk(qh6)
if not(uIj and next(nUR.blotHands))then return uIj end
local HpQ=IFf()
if not HpQ then return nil end
local function Smt(lrM)
local gJn=HpQ.Position
for LTO,UTQ in ipairs(lrM)do
if LTO==1 and KXx(gJn,UTQ.Position)<2 then continue end
if nUR.handBlocked(gJn,UTQ.Position)then return false end
gJn=UTQ.Position
end
return true
end
if Smt(uIj)then return uIj end

local vWG=Uxj(qh6)
return vWG and Smt(vWG)and vWG or nil
end


nUR.legClear=function(YU0,kTY)
if nUR.handBlocked(YU0.Position,kTY)then return false end
local vLU=Gry(kTY-YU0.Position)
if vLU.Magnitude<0.1 then return true end
local dOh=RaycastParams.new()
dOh.FilterType=Enum.RaycastFilterType.Exclude
local Sz9={YU0.Parent}
local kBJ,K1I=cSh(),ZTa()
local u5y=K1I and K1I:FindFirstChild("Monsters")
if kBJ then Sz9[#Sz9+1]=kBJ end
if u5y then Sz9[#Sz9+1]=u5y end
dOh.FilterDescendantsInstances=Sz9
dOh.RespectCanCollide=true
dOh.CollisionGroup=YU0.CollisionGroup
local d4w=CFrame.lookAt(YU0.Position,YU0.Position+vLU)
return workspace:Blockcast(d4w,Vector3.new(2.8,3,0.2),vLU,dOh)==nil
end

local function u3k(kwV)
if not NAV then return end


local ugh,bPK=1,IFf()
if bPK and kwV and#kwV>=2 then
local Znq,d7y=math.huge,0
for be9=1,#kwV-1 do
local Z9P,Im9=Gry(kwV[be9].Position),Gry(kwV[be9+1].Position)
local l3p,RmC=Im9-Z9P,Gry(bPK.Position)
if d7y>30 then break end
d7y+=l3p.Magnitude
local U3i=l3p.Magnitude>0.01 and math.clamp((RmC-Z9P):Dot(l3p)/l3p:Dot(l3p),0,1)or 0
local mxx=(Z9P+l3p*U3i-RmC).Magnitude
if mxx<Znq-0.01 then Znq,ugh=mxx,be9+1 end
end
if Znq>6 or not nUR.legClear(bPK,kwV[ugh].Position)then ugh=1 end
end


nUR.points,nUR.i=kwV,ugh
end
local Ezi=false

nUR.keys={}
local function pux(XUN,xFE,p0Y,bUU)
local mNt=nUR.keys
for coA,xAK in pairs({W=XUN,A=xFE,S=p0Y,D=bUU})do
if(mNt[coA]or false)~=xAK then
mNt[coA]=xAK
tGC(xAK,Enum.KeyCode[coA],"move")
end
end
Ezi=XUN or xFE or p0Y or bUU
end
local function Vnn(MoW)pux(MoW,false,false,false)end



nUR.markBlocked=function(P0t,yoo)
local glW=nKX
if not(glW and yoo)then return end
local nmt,lZE=PMp(glW,P0t)
local mrt=lZE*glW.w+nmt
for pgN,Qus in ipairs({1.6,3.2})do
local Adm,iy0=PMp(glW,P0t+yoo*Qus)
local APP=iy0*glW.w+Adm
if APP~=mrt and not glW.solid[APP]then
glW.solid[APP]=true
glW.learned=(glW.learned or 0)+1
local jFA=nUR.learnedWalls
if not jFA or jFA.room~=glW.room then jFA={room=glW.room,list={}}nUR.learnedWalls=jFA end
jFA.list[#jFA.list+1]=Vector3.new(glW.minX+Adm*vbI,0,glW.minZ+iy0*vbI)
end
end
glW.reach=nil
glW.revision=(glW.revision or 0)+1

local vuq=Vh6()
local EBe=RaycastParams.new()
EBe.FilterType=Enum.RaycastFilterType.Exclude

local PwI,Hls={vuq},glW.room and glW.room:FindFirstChild("Monsters")
if cSh()then PwI[#PwI+1]=cSh()end
if Hls then PwI[#PwI+1]=Hls end
EBe.FilterDescendantsInstances=PwI
EBe.RespectCanCollide=true
pcall(function()EBe.CollisionGroup=IFf().CollisionGroup end)
local whA=in7()and in7().HipHeight or 2
local DbG=workspace:Raycast(P0t,yoo*4,EBe)or workspace:Raycast(P0t-Vector3.new(0,2,0),yoo*4,EBe)
or workspace:Raycast(P0t-Vector3.new(0,whA+1.6,0),yoo*4,EBe)
if not DbG then

local taj,ytT=Vector3.new(-yoo.Z,0,yoo.X)*1.7,Vector3.new(0,whA+1,0)
for bgI,eSW in ipairs({taj,-taj,taj-ytT,-taj-ytT})do
DbG=workspace:Raycast(P0t+eSW,yoo*3.5,EBe)
if DbG then break end
end
end
local K3P=DbG and DbG.Instance


local Zj9=workspace:FindFirstChild("Elevators")
if K3P and K3P:IsA("BasePart")and K3P.CanCollide and not K3P:IsDescendantOf(vuq)and not(Zj9 and K3P:IsDescendantOf(Zj9))then
local GeA=nUR.learnedWalls
if not GeA or GeA.room~=glW.room then GeA={room=glW.room,list={}}nUR.learnedWalls=GeA end
GeA.parts=GeA.parts or{}
if not GeA.parts[K3P]then
GeA.parts[K3P]=true
glW.learned=(glW.learned or 0)+nUR.blockPart(glW,K3P,vbI)
end
end
local E2N=os.clock()
nUR.bumps[#nUR.bumps+1]={t=E2N,pos=P0t}
while#nUR.bumps>12 do table.remove(nUR.bumps,1)end
nUR.bumpAt=E2N
SLK="Bumped "..(K3P and(K3P.Parent and K3P.Parent.Name.."."or"")..K3P.Name or"nothing (no ray hit)")
end
local function GiO()
nUR.points=nil
nUR.heading=nil
nUR.sector=nil
nUR.stuck=0
Vnn(false)
end






local l3O
local DLL,f81,VnR=0,0,os.clock()
local p5P=CTN_NO_VIRTUALIZE(function(Dql)
f81+=1
if os.clock()-VnR>=1 then DLL,f81,VnR=f81,0,os.clock()end
local sbf,dLO,Ws7=in7(),IFf(),workspace.CurrentCamera
if not(sbf and dLO and Ws7 and nUR.points and sbf.Health>0)then Vnn(false)return end
local QnP=nUR.points
if#QnP==0 then GiO()return end
while nUR.i<#QnP do
local Llx=KXx(QnP[nUR.i].Position,dLO.Position)
if Llx>=2.5 or(Llx>=1 and not nUR.legClear(dLO,QnP[nUR.i+1].Position))then break end
nUR.i+=1
end
if nUR.handBlocked(dLO.Position,QnP[nUR.i].Position)then
nUR.sideUntil=nil
GiO()
return
end
local ici=Gry(QnP[nUR.i].Position-dLO.Position)
if ici.Magnitude<1 then GiO()return end
nUR.want=ici.Unit
local P1K=Gry(Ws7.CFrame.LookVector)
if P1K.Magnitude<0.01 then Vnn(false)return end
P1K=P1K.Unit
local UnD=Vector3.new(-P1K.Z,0,P1K.X)
local e7T=l3O()
nUR.fastTurn=nUR.fleeing or map()or e7T.chaser~=nil or e7T.seen or e7T.nearest<T5U.FleeRange or nUR.stuck>0
or(nUR.isIced and nUR.isIced()and e7T.nearest<48)




local fN9=e7T.chaser
nUR.chaseLead=fN9 and not map()and nUR.stuck==0
and e7T.nearest>fN9.p.kill+math.max(18,fN9.speed*1.1)
local Y4D=nUR.want
if not nUR.fastTurn and ici.Magnitude>6 and nUR.heading and nUR.heading:Dot(Y4D)>math.cos(math.rad(16))then
Y4D=nUR.heading:Lerp(Y4D,1-math.exp(-10*Dql)).Unit
end
nUR.heading=Y4D
local T86=math.atan2(Y4D:Dot(UnD),Y4D:Dot(P1K))
local zlf=math.round(T86/(math.pi/4))

local bVa=nUR.sector
if bVa then
local duT=(T86-bVa*math.pi/4+math.pi)%(2*math.pi)-math.pi
if math.abs(duT)<math.rad(30)then zlf=bVa end
end

local jzM=os.clock()





if Ezi and not dLO.Anchored and sbf.WalkSpeed>0.5 and not(Vh6()and Vh6():GetAttribute("IceSkatingMode"))then
local bl8,XE4=nUR.keys,Gry(sbf.MoveDirection)
local VqN=P1K*((bl8.W and 1 or 0)-(bl8.S and 1 or 0))+UnD*((bl8.D and 1 or 0)-(bl8.A and 1 or 0))
local bdk=XE4.Magnitude<0.05 or(VqN.Magnitude>0.1 and XE4.Unit:Dot(VqN.Unit)<0.8)
nUR.deadIn=bdk and(nUR.deadIn or 0)+Dql or 0
if not bdk then nUR.rekeyN=0 end
if nUR.deadIn>0.3 and jzM>(nUR.rekeyHold or 0)then
nUR.deadIn,nUR.rekeys,nUR.rekeyN=0,(nUR.rekeys or 0)+1,(nUR.rekeyN or 0)+1

if nUR.rekeyN>=3 then nUR.rekeyN,nUR.rekeyHold=0,jzM+2 end
nUR.sector,nUR.stuck=nil,0
pux(false,false,false,false)
return
end
else
nUR.deadIn=0
end
if nUR.stuck>1 and jzM>(nUR.sideUntil or 0)+0.6 then
nUR.sideUntil,nUR.sideDir=jzM+0.45,(math.random()<0.5 and-2 or 2)
end
if next(nUR.blotHands)then
local function DqW(LVc)
local HGG=LVc*math.pi/4
local HdP=P1K*math.cos(HGG)+UnD*math.sin(HGG)
return nUR.handBlocked(dLO.Position,dLO.Position+HdP*math.max(3,sbf.WalkSpeed*(Dql+0.08)))
end
if jzM<(nUR.sideUntil or 0)and DqW(zlf+nUR.sideDir)then nUR.sideUntil=nil end
if DqW(zlf)then
local fEt=T86>zlf*math.pi/4 and 1 or-1
if not DqW(zlf+fEt)then zlf=(zlf+fEt+4)%8-4
elseif not DqW(zlf-fEt)then zlf=(zlf-fEt+4)%8-4
else GiO()return end
nUR.sideUntil=nil
end
end
if jzM<(nUR.sideUntil or 0)then
zlf=(zlf+nUR.sideDir+4)%8-4
nUR.sector=nil
pux(zlf>=-1 and zlf<=1,zlf<=-1 and zlf>=-3,zlf>=3 or zlf<=-3,zlf>=1 and zlf<=3)
nUR.stuck=Gry(dLO.AssemblyLinearVelocity).Magnitude<2 and nUR.stuck+Dql or 0
return
end
nUR.sector=zlf
if not Ezi then nUR.moveFrom=os.clock()end
pux(zlf>=-1 and zlf<=1,zlf<=-1 and zlf>=-3,zlf>=3 or zlf<=-3,zlf>=1 and zlf<=3)


local mRO=os.clock()-(nUR.moveFrom or 0)>0.5
nUR.stuck=(mRO and Gry(dLO.AssemblyLinearVelocity).Magnitude<2)and nUR.stuck+Dql or 0

if nUR.stuck>(l3O().chaser and 0.25 or 0.5)and os.clock()-(nUR.markedAt or 0)>0.4 and(nUR.deadIn or 0)<0.05 then
nUR.markedAt=os.clock()
pcall(nUR.markBlocked,dLO.Position,nUR.want)
end
end)
do
local qz9
ZQ8:BindToRenderStep("DandyHubMove",Enum.RenderPriority.Input.Value+1,function(Geo)
local Osa,YHy=pcall(p5P,Geo)
if not Osa then TQT.fault("Movement",YHy)end
if not Osa and YHy~=qz9 then qz9=YHy warn("[DandyHub] mover error:",YHy)end
end)
TQT.moveBound=true
end

ZQ8:BindToRenderStep("DandyHubCamera",Enum.RenderPriority.Camera.Value+1,CTN_NO_VIRTUALIZE(function(y1o)
local TKP=IFf()
if not(nUR.points and nUR.want and TKP)then return end
local YGJ=workspace.CurrentCamera
if not YGJ or YGJ.CameraType==Enum.CameraType.Scriptable then return end
local CId=YGJ.CFrame.LookVector
local wIy=Gry(CId)
if wIy.Magnitude<0.01 then return end
local Imk=math.atan2(wIy.X,wIy.Z)
local nsv=math.atan2(nUR.want.X,nUR.want.Z)
local P1y=(nsv-Imk+math.pi)%(2*math.pi)-math.pi
local T0w
if nUR.fastTurn then
local psS=nUR.chaseLead and 7+4*math.clamp((math.abs(P1y)-math.rad(35))/math.rad(30),0,1)or 11
T0w=P1y*(1-math.exp(-psS*y1o))
else


local iWs=math.min(y1o,0.1)
local nlr=math.rad(145)*iWs
T0w=math.clamp(P1y*(1-math.exp(-4.5*iWs)),-nlr,nlr)
end
local GOt=YGJ.Focus.Position
local ESN=YGJ.CFrame.Position-GOt

if ESN.Magnitude<0.5 then
YGJ.CFrame=CFrame.new(YGJ.CFrame.Position)*CFrame.Angles(0,T0w,0)*YGJ.CFrame.Rotation
return
end
YGJ.CFrame=CFrame.new(GOt+CFrame.Angles(0,T0w,0):VectorToWorldSpace(ESN),GOt)
end))
TQT.cameraBound=true


local function f4K(zB6,Qem,YF0,r4v)
if not zB6 then return false end
local bqP,Jhe,xEl=Vh6(),ZTa(),TQT.generation
local function sVB()
return NAV and T5U.Autoplay and TQT.generation==xEl and Vh6()==bqP and ZTa()==Jhe
end
if not sVB()then return false end
local mKx=atQ(zB6)
if not sVB()then return false end
nUR.lastPathOk,nUR.lastGoal=mKx~=nil,zB6
if not mKx then return false end
u3k(mKx)
local Zxb,lQK=os.clock(),os.clock()
local UEr,wlc,J1o,Euv=math.huge,os.clock(),false,false
while sVB()do
local T09=IFf()
if not T09 then break end
if map()then task.wait(0.05)lQK=0 wlc=os.clock()continue end
local YHE=KXx(zB6,T09.Position)
if YHE<=Qem then GiO()return true end
if YF0 and YF0()then GiO()return false end

if r4v and not nUR.points then
local Q7B=YHE<=r4v
GiO()
return Q7B
end

if not nUR.points and YHE<25 and not Euv and nUR.legClear(T09,zB6)then
Euv=true
u3k({{Position=zB6}})
lQK=os.clock()+2
end

if YHE<UEr-1.5 then UEr,wlc=YHE,os.clock()end
if os.clock()-wlc>3 and not J1o then
J1o,wlc,nKX=true,os.clock(),nil
lQK=0
Euv=false
elseif os.clock()-wlc>3 and J1o then
break
end
if os.clock()-Zxb>40 then break end
if(nUR.stuck>0.9 and os.clock()-lQK>0.4)or not nUR.points or os.clock()-lQK>1 then
lQK=os.clock()
local iKS=atQ(zB6)
if not sVB()then break end
if iKS then u3k(iKS)elseif nUR.stuck>2.5 then break end
end
task.wait(0.05)
end
GiO()
return false
end






local nBD={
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

local YdT={
BobetteMonster={VisionRadius=80,InstantRadius=40,LineOfSight=0.5,HearingRadius=180,
WalkSpeed=8,RunSpeed=25,KillRadius=4,InterestTime=2.5},
CoalMonster={VisionRadius=70,InstantRadius=35,LineOfSight=0.6,HearingRadius=150,
WalkSpeed=8,RunSpeed=18,KillRadius=3.33,InterestTime=5},
GingerMonster={VisionRadius=65,InstantRadius=28,LineOfSight=0.45,HearingRadius=110,
WalkSpeed=7.5,RunSpeed=14,KillRadius=3.33,InterestTime=7},
RudieMonster={VisionRadius=60,InstantRadius=26,LineOfSight=0.4,HearingRadius=125,
WalkSpeed=10,RunSpeed=18,KillRadius=3.33,InterestTime=1.5},
}


local function kvv(Wsb)
if type(Wsb)~="string"then return end
if nBD[Wsb]then return Wsb end
local t0Q=Wsb:gsub("^Experimental ",""):gsub("^Twisted ",""):gsub("Monster$",""):gsub("[%s&]","")
if t0Q=="Blot"then t0Q="Blott"end
if t0Q=="BlueBobette"or t0Q=="GiantBobette"then return t0Q end
local ekC=t0Q.."Monster"
if nBD[ekC]then return ekC end
return nil
end
function TQT.knownRig(fdr)
if nBD[fdr]or kvv(fdr)then return true end
local y9a=EEC:FindFirstChild("MonsterData")
local Yav=y9a and y9a:FindFirstChild(fdr)
return Yav and Yav:IsA("ModuleScript")
end
local function eLd(cTH)
local S5o=tonumber(cTH)
return S5o and math.abs(S5o)<math.huge and S5o or nil
end




do
local VhW=oIa()
function TQT.definition(X9c)
local YdO=VhW[X9c]
if not YdO or(YdO.retry and os.clock()>=YdO.retry)then
YdO={}
VhW[X9c]=YdO
TQT.spawn(function()
local sPl,OKV=pcall(require,X9c)
if sPl and type(OKV)=="table"then YdO.data=OKV
else YdO.retry=os.clock()+1 end
end)
end
return YdO.data
end
end
local r2T=oIa()
local function OWd(X6V,aSq)
if aSq=="gourdy"then return X6V:GetAttribute("IsStationary")==false end
if aSq=="glisten"then return X6V:GetAttribute("GlistenActivated")==true end
return false
end
local function ruQ(Oxh)
local ttF=Oxh.Name
if ttF=="BobetteMonster"or ttF=="Bobette"or(ttF:find("Bobette",1,true)and kvv(ttF)=="BobetteMonster")then
local wCX=Oxh:GetAttribute("BobetteForm")
if wCX=="Blue"or wCX=="Giant"then ttF=wCX.."Bobette"
elseif wCX==nil and(ttF=="Experimental Twisted Bobette"or ttF=="Experimental Bobette")then
ttF="BlueBobette"
end
end
local r9C=r2T[Oxh]
if r9C and r9C.rig==ttF and(not r9C.retryAt or os.clock()<r9C.retryAt)
and r9C.active==OWd(Oxh,r9C.kind)
and(not r9C.parentSource or(r9C.parentSource.Parent==r9C.folder and r9C.parentSource.Name==r9C.parentName))
and(not r9C.source or(r9C.source.Parent==r9C.folder and r9C.source.Name==r9C.sourceName
and r9C.folder.Parent==EEC and r9C.folder.Name=="MonsterData"))then return r9C end
local gCy=EEC:FindFirstChild("MonsterData")
local function fUd(NeV)
local Kt2=gCy and gCy:FindFirstChild(NeV)
if Kt2 and Kt2:IsA("ModuleScript")then
local iKP=TQT.definition(Kt2)
if iKP then return iKP,Kt2 end
end
return nil,nil
end
local TWD,Ydo=fUd(ttF)
local lRC=kvv(ttF)or(TWD and kvv(TWD.Name))or ttF
local qvz=nBD[lRC]or{kind=TWD and TWD.Christmas and"christmas"or"basic"}
local BEj=qvz.base or lRC
local S2V=YdT[BEj]
local wsU
if BEj~=ttF and(not TWD or S2V)then
local wwe,zhW=fUd(BEj)
if wwe then
if TWD then
wsU=zhW
local rIL=table.clone(wwe)
for BST,vKP in pairs(TWD)do rIL[BST]=vKP end
TWD=rIL
else
TWD,Ydo=wwe,zhW
end
end
end
if S2V then
local Ky6=table.clone(S2V)
for kBw,ZVo in pairs(TWD or{})do Ky6[kBw]=ZVo end
TWD=Ky6
end
TWD=TWD or{}
r9C={
rig=ttF,source=Ydo,folder=gCy,known=nBD[lRC]~=nil or Ydo~=nil,
name=qvz.label or(S2V and lRC:gsub("Monster$",""))or(type(TWD.Name)=="string"and TWD.Name:gsub("^Twisted ",""))or lRC:gsub("Monster$",""),
vision=eLd(TWD.VisionRadius)or 60,instant=eLd(TWD.InstantRadius)or 26,
active=OWd(Oxh,qvz.kind),
los=eLd(TWD.LineOfSight)or 0.4,hearing=eLd(TWD.HearingRadius)or 125,
walk=eLd(TWD.WalkSpeed)or 10,run=eLd(TWD.RunSpeed)or 18,
kill=eLd(TWD.KillRadius)or 3.5,interest=eLd(TWD.InterestTime)or 2,
lethal=TWD.Lethal==true or(eLd(TWD.Damage)or 1)>=99 or qvz.kind=="lethal",
noChase=TWD.NoChase==true,suppressed=TWD.SuppressChasingUntilActivated==true,
cd=eLd(TWD.AbilityCooldown)or qvz.cd or 0,blackout=type(TWD.BlackoutStats)=="table"and TWD.BlackoutStats or nil,
guideStats=("Run %s st/s  ·  Vision %s st"):format(
eLd(TWD.RunSpeed)or"-",eLd(TWD.VisionRadius)or"-"),
kind=qvz.kind,note=qvz.note or(TWD.Christmas and"Christmas Twisted. Break line of sight."or"Basic chaser."),
}


if r9C.active and r9C.kind=="gourdy"then
r9C.vision=eLd(TWD.EmergenceVisionRadius)or r9C.vision
r9C.instant=eLd(TWD.EmergenceInstantRadius)or r9C.instant
r9C.walk=eLd(TWD.EmergenceWalkSpeed)or r9C.walk
r9C.run=eLd(TWD.EmergenceRunSpeed)or r9C.run
r9C.hearing=eLd(TWD.EmergenceHearingRadius)or r9C.hearing
r9C.interest=eLd(TWD.EmergenceInterestTime)or r9C.interest
r9C.activeStats=("Run %s st/s  ·  Vision %s st"):format(
eLd(TWD.EmergenceRunSpeed)or"-",eLd(TWD.EmergenceVisionRadius)or"-")
elseif r9C.active and r9C.kind=="glisten"then
r9C.walk=eLd(TWD.ActivatedWalkSpeed)or r9C.walk
r9C.run=eLd(TWD.ActivatedRunSpeed)or r9C.run
end
if r9C.kind=="zone"then r9C.zone=math.max(r9C.kill,r9C.instant)end
r9C.sourceName=Ydo and Ydo.Name
r9C.parentSource,r9C.parentName=wsU,BEj
if not Ydo or Ydo.Name~=ttF or(BEj~=ttF and S2V and not wsU)then r9C.retryAt=os.clock()+1 end
r2T[Oxh]=r9C
return r9C
end


local function Hpb()
local vhj=(ShP("Stealth")or 10)*(ShP("StealthModifier")or 1)
return math.clamp(1-(vhj/5*0.075-0.15),0.85,1.15)
end
local function PgH(fp6)
if fp6:GetAttribute("Chasing")==true then return true end
local yVt=fp6:FindFirstChild("Chasing")
return yVt~=nil and yVt:IsA("BoolValue")and yVt.Value==true
end
function nUR.isIced()
local tXT=Vh6()
if tXT and tXT:GetAttribute("IceSkatingMode")==true then return true end
return r5Y()~=nil and r5Y():GetAttribute("IcedOverFloor")==true
end
function nUR.empoweredTier(rJu)
local wia=tonumber(rJu and rJu:GetAttribute("EmpoweredTier"))
if wia and wia>0 then return math.clamp(math.floor(wia+0.5),1,3)end
local ttl=tonumber(rJu and rJu:GetAttribute("EyeBuffTint"))
if ttl and ttl>0 then return math.clamp(math.floor(ttl+0.5),1,3)end
return 0
end
local function QuB(Qzo,fYG,MVD)
local rQb=nUR.empoweredTier(Qzo)

local kry=rQb==3 and 1.18 or(rQb==2 and 1.12 or(rQb==1 and 1.05 or 1))

if Qzo:GetAttribute("IceSkating")==true then kry*=1.25 end


local lRf=Qzo:FindFirstChildOfClass("Humanoid")
local bfS=lRf and lRf.WalkSpeed or 0
if MVD then return math.max(bfS,fYG.run)*kry end
if bfS<=0 then bfS=fYG.walk end
return bfS*kry
end

local function uUH(Pwc,b7b,CVu)
if b7b.kind=="dioda"then

if Pwc:GetAttribute("DiodaSubject")==LIM.Name
or Pwc:GetAttribute("DiodaLockAt")~=nil
or Pwc:GetAttribute("DiodaBoltAt")~=nil
or Pwc:GetAttribute("DiodaSmashAt")~=nil
or(Pwc:GetAttribute("ShellPhase")and Pwc:GetAttribute("ShellPhase")~="Hover")then
return false
end
return Pwc:GetAttribute("NonThreat")==true
end
if b7b.kind=="gourdy"then return Pwc:GetAttribute("IsStationary")~=false end
if CVu==nil and(b7b.suppressed or b7b.noChase)then CVu=PgH(Pwc)end
if b7b.suppressed then return not(Pwc:GetAttribute("GlistenActivated")or CVu)end
if b7b.kind=="blot"or b7b.kind=="squirm"then return true end


if b7b.noChase and not b7b.zone and not CVu then return true end
return false
end
local RLV={}
local function RIE(mUD,XV6)
local FQz,Efn,Umt=XV6.vision,XV6.instant,XV6.los

local af2=nUR.empoweredTier(mUD)
if af2>0 then
local ibd=af2==3 and 1.28 or(af2==2 and 1.16 or 1.08)
FQz,Efn=FQz*ibd,Efn*ibd
end
if XV6.blackout and r5Y("BlackOut")then
FQz,Efn,Umt=eLd(XV6.blackout.VisionRadius)or FQz,eLd(XV6.blackout.InstantRadius)or Efn,eLd(XV6.blackout.LineOfSight)or Umt
end
if RLV[1]then
local w8r=lAg(mUD)
for UFh,c9K in ipairs(RLV)do
if c9K~=mUD and c9K.Parent and KXx(lAg(c9K),w8r)<=60 then FQz*=1.3 break end
end
end
local QHW=Hpb()
return FQz*QHW,Efn*QHW,Umt
end

local CNi=RaycastParams.new()
CNi.FilterType=Enum.RaycastFilterType.Exclude
CNi.RespectCanCollide=true



local wsi={set=false}
local function m4U(wCr)
local FZB=wCr and wCr.Name:lower()or""
return FZB:find("avalanche",1,true)~=nil or FZB:find("coalsnow",1,true)~=nil or FZB:find("snowtrail",1,true)~=nil
end
local function NtV(U5R,CDI)
local GLk=ZTa()
local lAY,AR5,rDT,umR=TQT.rosterFor(GLk),cSh(),workspace:FindFirstChild("Decoys"),workspace:FindFirstChild("CoalSnowShow")
if not wsi.set or lAY~=wsi.mons or AR5~=wsi.toons or rDT~=wsi.decoys or umR~=wsi.snow then
wsi.set,wsi.mons,wsi.toons,wsi.decoys,wsi.snow=true,lAY,AR5,rDT,umR
local fgD={}
if lAY then fgD[#fgD+1]=lAY end
if AR5 then fgD[#fgD+1]=AR5 end
if rDT then fgD[#fgD+1]=rDT end
if umR then fgD[#fgD+1]=umR end
CNi.FilterDescendantsInstances=fgD
end
local ZZv=U5R
for Qij=1,3 do
local MI3=CDI-ZZv
if MI3.Magnitude<0.5 then return false end
local VS7=workspace:Raycast(ZZv,MI3,CNi)
if not VS7 then return false end
if not m4U(VS7.Instance)then return true end
ZZv=VS7.Position+MI3.Unit*0.25
end
return false
end
local function iau(nhr)
local Viq=nhr:FindFirstChild("HeadPart")
Viq=Viq and Viq:IsA("ObjectValue")and Viq.Value
if Viq and Viq:IsA("BasePart")then return Viq.Position end
return lAg(nhr)+Vector3.new(0,1.5,0)
end

local function aZv(Q1I,e4v,GcT,VF0)
local bd8=VF0 and VF0.p or ruQ(Q1I)
if uUH(Q1I,bd8)or(tonumber(Q1I:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local jVn,auN,Kxx=RIE(Q1I,bd8)

if VF0 then VF0.vision=jVn end
GcT=GcT or 1
local n28=iau(Q1I)
local fqn=KXx(n28,e4v)
if fqn>jVn*GcT then return false end
if fqn>auN*GcT then
local M1V=Gry(e4v-n28)
local Px6=Gry(Q1I:GetPivot().LookVector)
if M1V.Magnitude>0.1 and Px6.Magnitude>0.1 and Px6.Unit:Dot(M1V.Unit)<Kxx-(GcT-1)then return false end
end
return not NtV(n28,Vector3.new(e4v.X,e4v.Y+1.5,e4v.Z))
end
local function SHY(FXc,MQZ)
for GiP,A59 in ipairs(yfc())do
if aZv(A59,FXc,MQZ)then return A59 end
end
end





local Jyt={frame=-1,at=0}
local R7K=oIa()
local function cqD(ZwE,VEs)
local KLY=R7K[ZwE]
local ewd=os.clock()
if not KLY then R7K[ZwE]={d=VEs,at=ewd,rate=0}return 0 end
local sOE=ewd-KLY.at
if sOE>=0.1 then
local zyG=(KLY.d-VEs)/sOE
KLY.rate=KLY.rate*0.5+math.clamp(zyG,-40,40)*0.5
KLY.d,KLY.at=VEs,ewd
end
return KLY.rate
end
function l3O()
if Jyt.out and(Jyt.frame==Cy0 or(os.clock()-Jyt.at<1/30 and Jyt.room==ZTa()))then return Jyt.out end
Jyt.room=ZTa()
local rik=IFf()
local HLB={list={},chaser=nil,chaseD=math.huge,nearest=math.huge,seen=false}
if rik then
local jqC=rik.Position
RLV={}
for dcI,vJZ in ipairs(yfc())do
if ruQ(vJZ).kind=="aura"then RLV[#RLV+1]=vJZ end
end
for FTS,fOm in ipairs(yfc())do

local Se8=fOm:FindFirstChild("HumanoidRootPart")
if not Se8 or not Se8:IsA("BasePart")then o5b=true;continue end
local o2d=ruQ(fOm)
local d7o=Se8.Position
local oaF=KXx(d7o,jqC)
local o1K=PgH(fOm)
local op8=fOm:FindFirstChild("ChasingValue")
local Pf6=op8 and op8:IsA("ObjectValue")and op8.Value or nil
local rMm=Pf6~=nil and(Pf6==LIM or Pf6==Vh6())
local R3O=not uUH(fOm,o2d,o1K)

local Rev=o1K and R3O and(rMm or(not Pf6 and oaF<o2d.vision*1.2))
local Fsx=Gry(Se8.AssemblyLinearVelocity)
local aEY={m=fOm,p=o2d,pos=d7o,vel=Fsx,d=oaF,chasing=Rev,speed=QuB(fOm,o2d,o1K),rate=cqD(fOm,oaF)}

local Ykm=Gry(jqC-d7o)
aEY.approach=(Se8 and Ykm.Magnitude>0.1)and Gry(Se8.AssemblyLinearVelocity):Dot(Ykm.Unit)or 0





aEY.target=Pf6
aEY.busy=o1K and typeof(Pf6)=="Instance"and not rMm and Pf6.Parent~=nil and R3O



aEY.ordered=(tonumber(fOm:GetAttribute("EyeGlowCommandStrength"))or 0)>0

local phh=fOm:GetAttribute("DessaHuntTarget")or fOm:GetAttribute("DessaPreferTarget")
if type(phh)=="string"and phh~=""then
aEY.ordered=true
if phh==LIM.Name then
aEY.huntsMe=true
aEY.busy=false
elseif not(o1K and rMm)then
aEY.busy=R3O
aEY.flip=true
end
end
aEY.recalled=(tonumber(fOm:GetAttribute("EyeGlowRecallStrength"))or 0)>0
if aEY.recalled then
aEY.busy,aEY.huntsMe,aEY.flip,aEY.ordered=true,false,false,false
HLB.recalling=true
if not HLB.recallNear or oaF<HLB.recallNear.d then HLB.recallNear=aEY end
end
local ApV=oaF<math.min(14,math.max(8,o2d.instant*Hpb()*0.5))
if aEY.recalled then ApV=false elseif aEY.busy and aEY.ordered then ApV=oaF<8 end
if aEY.busy then aEY.chasing=false end
if aEY.huntsMe and oaF<90 and R3O then
aEY.chasing=true
aEY.speed=math.max(aEY.speed,o2d.run)
end
if not aEY.chasing and not aEY.busy and R3O and aEY.approach>8 and oaF<math.min(o2d.vision,math.max(T5U.FleeRange,20))then
aEY.chasing=true
aEY.speed=math.max(aEY.speed,o2d.run,aEY.approach)
end
if R3O then

aEY.sees=oaF<o2d.vision*1.75 and aZv(fOm,jqC,nil,aEY)
if aEY.busy and not ApV then aEY.seesRaw,aEY.sees=aEY.sees,false end
if not aEY.busy or ApV then HLB.nearest=math.min(HLB.nearest,oaF)end
HLB.seen=HLB.seen or aEY.sees
end
if aEY.chasing and oaF<HLB.chaseD then HLB.chaser,HLB.chaseD=aEY,oaF end
HLB.list[#HLB.list+1]=aEY
end
end
HLB.loading=not rik or o5b
Jyt.frame,Jyt.out,Jyt.at=Cy0,HLB,os.clock()
return HLB
end



local function KOW(g0Z)
local PhP=math.max(T5U.FleeRange*1.25,30)
for aca,p7Q in ipairs(g0Z.list)do
if not p7Q.busy and p7Q.approach>2 and(p7Q.rate or 0)>4 and p7Q.d<PhP and not uUH(p7Q.m,p7Q.p)then return p7Q end
end
end





function nUR.thinkDepth()
return math.clamp(math.floor((tonumber(T5U.ThinkDepth)or 3)+0.5),1,4)
end
function nUR.thinkHorizon()
local AUB=nUR.thinkDepth()
if AUB<=1 then return 0 end
if AUB==2 then return 0.85 end
if AUB==3 then return 1.25 end
return 1.65
end
function nUR.predictPos(EZp,xjD)
local S4L=xjD or nUR.thinkHorizon()
if S4L<=0 or not EZp then return EZp and EZp.pos or Vector3.zero end
local YtF=nUR.thinkDepth()
local RTm=math.max(EZp.speed or 12,8)*S4L
if YtF>=3 then

if EZp.busy and typeof(EZp.target)=="Instance"and EZp.target.Parent then
local Zpn=EZp.target:IsA("Model")and EZp.target or(EZp.target:IsA("Player")and EZp.target.Character)
local YXz=Zpn and Zpn:FindFirstChild("HumanoidRootPart")
if YXz and YXz:IsA("BasePart")then
local G3M=YXz.Position+Gry(YXz.AssemblyLinearVelocity)*(S4L*0.65)
local m1x=Gry(G3M-EZp.pos)
if m1x.Magnitude>0.5 then
local yxl=math.min(m1x.Magnitude,RTm)
return EZp.pos+m1x.Unit*yxl
end
end
end

if EZp.chasing or EZp.huntsMe then
local ea8=IFf()
if ea8 then
local zTX=Gry(ea8.Position+Gry(ea8.AssemblyLinearVelocity)*(S4L*0.5)-EZp.pos)
if zTX.Magnitude>0.5 then
return EZp.pos+zTX.Unit*math.min(zTX.Magnitude,RTm)
end
end
end
end
local cRk=EZp.vel
if cRk and cRk.Magnitude>1.5 then
local eQ9=cRk*S4L
if eQ9.Magnitude>RTm then eQ9=eQ9.Unit*RTm end
return EZp.pos+eQ9
end

local N0z=EZp.m and EZp.m.Parent and Gry(EZp.m:GetPivot().LookVector)
if N0z and N0z.Magnitude>0.1 then
return EZp.pos+N0z.Unit*(RTm*0.45)
end
return EZp.pos
end
function nUR.bestDistractor(ZnB,Kwv)
if not T5U.Handoff or nUR.thinkDepth()<3 then return nil end
local Nmp={}
for C23,dZL in ipairs(l3O().list)do
if dZL.busy and dZL.target then Nmp[dZL.target]=true end
end
local H50,Z2k,t43=nil,nil,Kwv or(nUR.thinkDepth()>=4 and 75 or 55)
for zNo,U9g in ipairs(grN:GetPlayers())do
local YPR=U9g~=LIM and U9g.Character
local duE=YPR and YPR:FindFirstChildOfClass("Humanoid")
local ZyB=YPR and YPR:FindFirstChild("HumanoidRootPart")
local lPY=YPR and YPR:FindFirstChild("Decoding")
if duE and ZyB and duE.Health>=2 and YPR.Parent==cSh()and not(lPY and lPY.Value~=nil)
and(T5U.Distractors[tostring(YPR:GetAttribute("ToonName"))]or Nmp[YPR])then
local tsC=ZyB.Position+Gry(ZyB.AssemblyLinearVelocity)*(nUR.thinkHorizon()*0.5)
local bsB=KXx(ZnB,tsC)
if bsB<t43 then
H50,Z2k,t43=YPR,tsC,bsB
end
end
end
return H50,Z2k,t43
end




nUR.blotHands=oIa()
local function sQy(gW8)
if not gW8:IsA("BasePart")then return false end
if gW8.Name=="TriggerZone"then
local TTA=gW8.Parent
for Rux=1,2 do
if not TTA or TTA==workspace then break end
if TTA:GetAttribute("IsBlotHand")==true
or TTA:GetAttribute("IsBlotHandVisual")==true
or TTA.Name:find("BlotHand",1,true)~=nil then
return true
end
TTA=TTA.Parent
end
return false
end
return gW8:GetAttribute("IsBlotHand")==true or gW8.Name:find("BlotHandZone",1,true)~=nil
end
do
local wto,qxB=-1,{}
local function zAv(rZ7)
if sQy(rZ7)then nUR.blotHands[rZ7]=true wto=-1 end
end
for exw,rmM in ipairs(workspace:GetDescendants())do zAv(rmM)end
mwz(workspace.DescendantAdded:Connect(function(OMq)
if OMq:IsA("BasePart")and(OMq.Name=="TriggerZone"or OMq.Name:find("BlotHandZone",1,true)~=nil or OMq:GetAttribute("IsBlotHand")==true)then
zAv(OMq)
if not nUR.blotHands[OMq]then task.defer(zAv,OMq)end
end
end))
mwz(workspace.DescendantRemoving:Connect(function(tGm)
if nUR.blotHands[tGm]then nUR.blotHands[tGm]=nil wto=-1 end
end))


function nUR.handZones()
if wto~=Cy0 then
table.clear(qxB)
local Q8O=in7()
local xPB=Q8O and Q8O.Health<=1 and 8 or 4
local yCU={}
for xl2 in pairs(nUR.blotHands)do
if xl2.Name=="TriggerZone"and xl2.Parent and xl2:IsDescendantOf(workspace)then
local Z41=xl2.Parent
for QRh=1,2 do
if not Z41 or Z41==workspace then break end
if nUR.blotHands[Z41]then yCU[Z41]=true end
Z41=Z41.Parent
end
end
end
for OyM in pairs(nUR.blotHands)do
if not yCU[OyM]and OyM.Parent and OyM:IsDescendantOf(workspace)then
local x0u=OyM.Size
local Nxg=math.sqrt(x0u.X^2+x0u.Z^2)/2+xPB
qxB[#qxB+1]={part=OyM,pos=OyM.Position,radius=Nxg}
end
end
wto=Cy0
end
return qxB
end
function nUR.handNear(ZLW,rmJ)
for m3N,ECC in ipairs(nUR.handZones())do
if KXx(ZLW,ECC.pos)<=ECC.radius+(rmJ or 0)then return ECC.part end
end
end


function nUR.handBlocked(XJn,wCA,Htp)
if not next(nUR.blotHands)then return false end
local rPO,yB8=wCA.X-XJn.X,wCA.Z-XJn.Z
local foL=rPO*rPO+yB8*yB8
for gFG,WXZ in ipairs(nUR.handZones())do
local ErZ,c9X=XJn.X-WXZ.pos.X,XJn.Z-WXZ.pos.Z
local hP2=ErZ*rPO+c9X*yB8
local mmL=WXZ.radius+(Htp or 0)
local uiS=mmL*mmL
if ErZ*ErZ+c9X*c9X<=uiS then

if foL<0.0001 or(hP2<0 and hP2*hP2>0.04*(ErZ*ErZ+c9X*c9X)*foL)then return true end
elseif hP2<0 then
local BF9=math.min(1,-hP2/foL)
if(ErZ+rPO*BF9)^2+(c9X+yB8*BF9)^2<=uiS then return true end
end
end
return false
end
end


Fiv=function()
local tgA={}
for mlv,AvB in ipairs(nUR.handZones())do
local KoF=AvB.part
if KoF and KoF.Parent and KoF:IsDescendantOf(workspace)then
tgA[#tgA+1]={AvB.pos.X,AvB.pos.Z,math.max(KoF.Size.X,KoF.Size.Z)/2+2,6}
end
end
local fbc=nUR.isIced()
for JOs,nkC in ipairs(l3O().list)do
local SEI,tzO,oW6=nkC.p,nkC.pos.X,nkC.pos.Z
local phA=nUR.empoweredTier(nkC.m)
local xXK=fbc and 8 or 0
local kLM=phA*4
if nkC.m:GetAttribute("DessaGoalStyle")=="Target"then
tgA[#tgA+1]={tzO,oW6,55+xXK,4}
end
if SEI.zone then
tgA[#tgA+1]={tzO,oW6,SEI.zone+10+xXK,8}
elseif SEI.kind=="blot"then
tgA[#tgA+1]={tzO,oW6,22+xXK,3}
elseif SEI.kind=="dioda"then
local Flb=tonumber(nkC.m:GetAttribute("DiodaStrikeRadius"))or 8
tgA[#tgA+1]={tzO,oW6,math.max(26,Flb+18)+xXK,5}
elseif nkC.busy then


if nUR.isLabs()then
tgA[#tgA+1]={tzO,oW6,(SEI.lethal and 28 or 22)+xXK+kLM,4}
else
tgA[#tgA+1]={tzO,oW6,(SEI.lethal and 24 or 16)+xXK+kLM,2}
end
elseif not uUH(nkC.m,SEI)then
local iiT=math.clamp(SEI.vision*0.68,28,55)
local DKI=nkC.m:FindFirstChild("HumanoidRootPart")
if DKI then
local wBx=Gry(DKI.AssemblyLinearVelocity)
if wBx.Magnitude>3 then
local RLB=wBx.Unit*math.min(wBx.Magnitude*0.85,18)
tgA[#tgA+1]={tzO+RLB.X,oW6+RLB.Z,math.min(30,iiT),2}
end
end
local qtR=SEI.lethal and 4 or(nkC.chasing and 3 or 2)
tgA[#tgA+1]={tzO,oW6,SEI.lethal and iiT+10 or iiT,qtR}
elseif SEI.kind=="gourdy"then
tgA[#tgA+1]={tzO,oW6,12,1}
elseif SEI.noChase then
tgA[#tgA+1]={tzO,oW6,12,1.5}
end
end
for xP0,oAl in ipairs(Eax())do tgA[#tgA+1]={oAl.X,oAl.Z,30,1.5}end

local BRa=false
for Uxb,uu1 in ipairs(l3O().list)do if uu1.p.kind=="squirm"then BRa=true end end
if BRa then
for IWG,Y4p in ipairs({"SquirmCeilingZone","CeilingZone_Center","CeilingZone","CeilingZone_Wall"})do
for nmz,vKS in ipairs(T93:GetTagged(Y4p))do
if vKS:IsA("BasePart")then tgA[#tgA+1]={vKS.Position.X,vKS.Position.Z,22,2.5}end
end
end
end
return tgA
end

IEd=function()
local xd8={}
local qEB=ZTa()
for R8k,py8 in ipairs(qEB and qEB:GetChildren()or{})do
if py8.Name=="FlowerField"then
local wLL=py8:FindFirstChild("TriggerZone")
if wLL and wLL:IsA("BasePart")then xd8[#xd8+1]=wLL end
end
end
for swK,bUL in ipairs(workspace:GetChildren())do
if bUL:IsA("BasePart")and(bUL.Name=="BassieChunkSlowZone"or bUL.Name=="BassieChunk")then xd8[#xd8+1]=bUL end
end
for fWj in pairs(nUR.blotHands)do
if fWj.Parent and fWj:IsDescendantOf(workspace)then xd8[#xd8+1]=fWj end
end
return xd8
end



local zxz=oIa()
local asC=0
local jm6
local TLO,HjQ=0,nil
local bot
local function sRr(aqO,oZD)
local aDS=EEC:FindFirstChild("Events")
aDS=aDS and aDS:FindFirstChild(aqO)
if aDS and aDS:IsA("RemoteEvent")then mwz(aDS.OnClientEvent:Connect(function(...)pcall(oZD,...)end))end
end
sRr("AnimateTower",function(sJ8,VgV)
if typeof(sJ8)=="Instance"and type(VgV)=="string"and(VgV=="Windup"or VgV=="Grab")then
zxz[sJ8]={at=os.clock(),action=VgV}
end
end)
sRr("RenderObject",function(sAq,Qxv)
local Jv8=typeof(sAq)=="Instance"and sAq.Name or tostring(sAq)
if not Jv8:find("Grab")then return end
local al9,Wm2
if type(Qxv)=="table"then
for Znk,x9a in pairs(Qxv)do
if typeof(x9a)=="Instance"then
if x9a==Vh6()then Wm2=x9a elseif x9a:IsDescendantOf(workspace)and x9a:FindFirstChild("HumanoidRootPart")and not Wm2 then al9=al9 or x9a end
end
end
end
if Wm2 and Wm2==Vh6()then asC,jm6=os.clock(),al9 end
end)
sRr("BassieVFX",function(mj1)
if type(mj1)=="table"and mj1.action=="attack_start"then
TLO=os.clock()
for HpL,V0i in ipairs(l3O().list)do if V0i.p.kind=="line"then HjQ=V0i.m end end
end
end)
sRr("TwistedSquirmGrab",function(Ry2)
if Ry2=="GrabStart"then bot=Vh6()elseif Ry2=="GrabEnd"then bot=nil end
end)




do
local GRs={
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
local yn3={label="Odd-floor runner",runner=true,wide=true,fresh=-40}
local vx9={label="Even-floor extractor",fresh=65,shortDetour=true}
local lr0={}
function nUR.toonStyle()
local gt3=Vh6()
local j5u=tostring(gt3 and gt3:GetAttribute("ToonName")or""):gsub("[%s&]",""):gsub("And","")
if j5u=="Blott"then j5u="Blot"end
if j5u:lower()=="razzleanddazzle"then j5u="RazzleDazzle"end
local DnY=GRs[j5u]or lr0
if DnY.alternates then DnY=(tonumber(r5Y("Floor"))or 1)%2==1 and yn3 or vx9 end
return DnY,j5u
end
nUR.lootTypes={
heals={HealthKit=true,Bandage=true},tapes={Tape=true},research={ResearchCapsule=true},
machine={JumperCable=true,Valve=true,Instructions=true,BonBon=true,ExtractionSpeedCandy=true},
stamina={Pop=true,PopBottle=true,ProteinBar=true,StaminaCandy=true},
escape={SmokeBomb=true,EjectButton=true,SpeedCandy=true},
supplies={HealthKit=true,Bandage=true,JumperCable=true,Valve=true},
}
end



local Wmi={mode="none",untilT=0,on=false,reason=""}


function Wmi.unlimited(B3v)
return B3v~=nil and B3v:GetAttribute("InfiniteStamina")==true
end
local function vE1(LJv,Jk4)

local N2t={none=0,treadmill=1,panic=2,flee=3,emergency=4}
if LJv=="panic"then Wmi.panicUntil=os.clock()+(Jk4 or 0.35)end
if Wmi.mode~="none"and os.clock()<Wmi.untilT and(N2t[Wmi.mode]or 0)>(N2t[LJv]or 0)then return end
Wmi.mode,Wmi.untilT=LJv,os.clock()+(Jk4 or 0.35)
end
local S4O=15


do
local bX6={walk=1,run=1,native={},active={}}
Wmi.trinkets=bX6
local rJK,vtv,MTX={},{},{}
local KwH,fSF,y16,uRZ
local MTG,bFl=0,0
local weE={None=true,[""]=true,ChristmasPresent=true,Tape=true,Tapes=true,
ResearchCapsule=true,Capsule=true}
local function cqV()
for CND,qUa in pairs(vtv)do qUa:Disconnect()end
table.clear(vtv)
table.clear(rJK)
table.clear(MTX)
end
function bX6.reset()
cqV()
KwH,fSF,y16,uRZ=nil,nil,nil,nil
MTG,bFl=0,0
bX6.walk,bX6.run=1,1
table.clear(bX6.active)
table.clear(bX6.native)
end
local function K5A(gYC)
local oel=gYC:FindFirstChild("Inventory")
for n6O=1,4 do
local Bnk=oel and oel:FindFirstChild("Slot"..n6O)
if rJK[n6O]~=Bnk then
if vtv[n6O]then vtv[n6O]:Disconnect();vtv[n6O]=nil end
rJK[n6O]=Bnk
if Bnk then
vtv[n6O]=Bnk.Changed:Connect(function(kFo)
if rJK[n6O]~=Bnk or not NAV or not T5U.TrBone or Vh6()~=gYC or not r5Y("FloorActive")
or bX6.native.Bone or type(kFo)~="string"or weE[kFo]then return end

MTX[#MTX+1]={expires=os.clock()+4}
end)
end
end
end
end
local function Sj4(Bh5)
local vrY=Bh5:FindFirstChild("Trinkets")
table.clear(bX6.native)
for GJI=1,2 do
local gTm=vrY and vrY:FindFirstChild("Trinket"..GJI)
local Roq=gTm and gTm.Value or Bh5:GetAttribute("EquippedTrinket"..GJI)
if type(Roq)=="string"and Roq~=""and Roq~="None"then
Roq=Roq:gsub("%s+","")
bX6.native[Roq=="SpeedyShoes"and"SpeedShoes"or Roq]=true
end
end
end
function bX6.enabled()
return T5U.TrPinkBow or T5U.TrSpeedShoes or T5U.TrDogPlush or T5U.TrClownHorn or T5U.TrRibbonSpool
or T5U.TrVanityMirror or T5U.TrPullToy or T5U.TrAlarm or T5U.TrBone
end
function bX6.update(icT,FO3)
if not icT or not bX6.enabled()then
if KwH then bX6.reset()end
return false
end
if KwH~=icT then bX6.reset();KwH=icT end
Sj4(icT)
local TMO=tonumber(r5Y("Floor"))or 0
local s8d,hdQ=r5Y("FloorActive")==true,r5Y("Panic")==true
if not s8d or uRZ~=TMO then
MTG,bFl=0,0
table.clear(MTX)
end

if s8d and fSF==false and T5U.TrPullToy and not bX6.native.PullToy then MTG=FO3+10 end
if s8d and hdQ and y16==false and T5U.TrAlarm and not bX6.native.Alarm then bFl=FO3+10 end
fSF,y16,uRZ=s8d,hdQ,TMO
if not T5U.TrPullToy or bX6.native.PullToy then MTG=0 end
if not T5U.TrAlarm or bX6.native.Alarm then bFl=0 end
local OQr=s8d and T5U.TrBone and not bX6.native.Bone
if OQr then K5A(icT)elseif next(rJK)or#MTX>0 then cqV()end
local sME,CLw=bX6.active,bX6.native
table.clear(sME)
bX6.walk,bX6.run=1,1
if not s8d then return false end
sME.PinkBow=T5U.TrPinkBow and not CLw.PinkBow
sME.SpeedShoes=T5U.TrSpeedShoes and not CLw.SpeedShoes
sME.DogPlush=T5U.TrDogPlush and not CLw.DogPlush
sME.ClownHorn=T5U.TrClownHorn and not CLw.ClownHorn and TMO>0 and TMO%2==1
sME.RibbonSpool=T5U.TrRibbonSpool and not CLw.RibbonSpool and TMO>0 and TMO%2==0
sME.VanityMirror=T5U.TrVanityMirror and not CLw.VanityMirror and hdQ
sME.PullToy=FO3<MTG
sME.Alarm=FO3<bFl
local LsV=(sME.SpeedShoes and 1.05 or 1)*((sME.ClownHorn or sME.RibbonSpool)and 1.1 or 1)
if sME.PullToy then LsV*=1.25 end
if sME.Alarm then LsV*=1.25 end
local tCo=LsV*(sME.DogPlush and 1.1 or 1)
local DW5=LsV*(sME.PinkBow and 1.075 or 1)*(sME.VanityMirror and 1.3 or 1)
if#MTX>0 then
local NtR=(ShP("RunSpeed")or 0)*(ShP("RunSpeedModifier")or 1)*DW5
local G3f=1
for JIh=#MTX,1,-1 do
if FO3>=MTX[JIh].expires then table.remove(MTX,JIh)end
end
for wED,uU7 in ipairs(MTX)do
if not uU7.factor then
local bwX=NtR*G3f
uU7.factor=bwX>0 and math.clamp(40/bwX,1,1.25)or 1
end
G3f*=uU7.factor
end
if NtR>0 then G3f=math.min(G3f,math.max(1,40/NtR))end
sME.Bone=G3f>1
tCo*=G3f
DW5*=G3f
end
bX6.walk,bX6.run=tCo,DW5
return tCo>1 or DW5>1
end
end
function Wmi.runSpeed()
return math.min(75,(ShP("RunSpeed")or 24)*(ShP("RunSpeedModifier")or 1)*Wmi.trinkets.run)
end
TQT.clearTrinkets=Wmi.trinkets.reset
local fLs=0
local function LLV()
if TQT.travelTween then return false,"travel"end
local yLl,Qqg=ShP("CurrentStamina")or 0,ShP("Stamina")or 100
local GTv,Ei4,wIQ=Vh6(),IFf(),in7()
if not(GTv and Ei4 and wIQ and wIQ.Health>0)then return false,"dead"end
if GTv:GetAttribute("StaminaFatigued")or GTv:GetAttribute("TreadmillDazed")then return false,"fatigued"end
if not lXs and not Wmi.boosted and not ShP("Sprinting")and wIQ.WalkSpeed>0 and not GTv:GetAttribute("IceSkatingMode")then
S4O=wIQ.WalkSpeed
end
local AyW=os.clock()<Wmi.untilT and Wmi.mode or"none"
if TQT.input:GetFocusedTextBox()or(not T5U.Autoplay and not(T5U.AutoTreadmill and AyW=="treadmill"))then
return false,"manual"
end

local cXf=Gry(Ei4.AssemblyLinearVelocity).Magnitude>3 or Ezi
if cXf then fLs=os.clock()end
if AyW~="treadmill"and os.clock()-fLs>0.4 then return false,"still"end
if Wmi.unlimited(GTv)then
local FbY=GTv:FindFirstChild("Decoding")
if AyW=="treadmill"or(cXf and not(FbY and FbY.Value)and not ShP("InElevator"))then
return true,"infinite stamina"
end
return false,"idle"
end
if AyW=="emergency"then return yLl>1,"dodge"end
if os.clock()<(Wmi.panicUntil or 0)then
local Eau=l3O()
local mG8=Eau.chaseD<32 or(Eau.seen and Eau.nearest<24)
local TTH=math.min(T5U.StaminaReserve,Qqg*0.9)
if mG8 then return yLl>3,"elevator escape"end
if Wmi.deadline then return yLl>6,"doors closing"end

if yLl<=TTH then Wmi.saving=true
elseif yLl>=math.min(Qqg,TTH+15)then Wmi.saving=false end
if Wmi.saving then return false,"saving stamina"end
return yLl>6,"to elevator"
end
if AyW=="flee"then
local dij=l3O()
local Qkb=dij.chaser or KOW(dij)
local KQx=S4O
if not Qkb then

for E14,ZuH in ipairs(dij.list)do
if ZuH.sees and ZuH.d<32 and ZuH.p.run>KQx+0.5 then return yLl>1,"spotted"end
end
return false,"not chased"
end


local MBy=math.max(Qkb.speed-KQx,Qkb.rate or 0)
local OJk=Qkb.d-Qkb.p.kill-1.5
if OJk<4 then return yLl>1,"on top of us"end



local mEH=math.min(T5U.StaminaReserve,Qqg*0.8)
if Qkb.p.run>KQx+0.5 then
if Qkb.sees then Wmi.seenAt=os.clock()end
local Ord=os.clock()-(Wmi.seenAt or 0)<1.5

if Ord and OJk<(Wmi.on and 55 or 40)and(yLl>mEH or(OJk<10 and yLl>2))then return true,"breaking away"end
end


local XpG=yLl>mEH or(OJk<10 and yLl>2)
if Qkb.sees and OJk<24 and MBy>-1 then return XpG,"seen close"end
if Qkb.sees and OJk<40 and(Qkb.rate or 0)>2 then return XpG,"gaining"end
if MBy<=0.25 then return false,"outwalking"end
local DP2=OJk/MBy

local Hw2=Wmi.on and 8 or 5
if Qkb.p.lethal then Hw2+=3 end
if DP2>Hw2 then return false,("safe %.1fs"):format(DP2)end
if yLl<4 and DP2>1.2 then return false,"saving last stamina"end
return true,("closing %.1fs"):format(DP2)
end
if AyW=="panic"then return false,"walking"end
if AyW=="treadmill"then
local J8X=l3O().nearest
local hvs=math.min(Qqg*0.9,math.max(0,T5U.StaminaReserve*(J8X<80 and 1 or 0.4)))
if Wmi.resting then
if yLl>=math.min(Qqg,hvs+35)then Wmi.resting=false end
elseif yLl<=hvs then
Wmi.resting=true
end
return not Wmi.resting,Wmi.resting and"resting"or"treadmill"
end
return false,"walking"
end

do
local sla,E2m=false,false
local Kf4,Vk2,DcJ,MHc
local function Dao()
return math.min(75,(ShP("WalkSpeed")or 0)*(ShP("SpeedModifier")or 1)),
math.min(75,(ShP("RunSpeed")or 0)*(ShP("RunSpeedModifier")or 1))
end
local function v1p(KFS,mv2)
if KFS:GetAttribute("StaminaFatigued")then return false end
local QCj=KFS:GetAttribute("PredictedSprinting")
if type(QCj)~="boolean"then QCj=ShP("Sprinting")end
if type(QCj)=="boolean"then return QCj end
return mv2
end


local hZ4,uix,PIQ
local function dxu()
if PIQ then PIQ:Disconnect()end
if uix then uix:Destroy()end
hZ4,uix,PIQ=nil,nil,nil
end
local function DeE()
local Ug7=LIM:FindFirstChild("PlayerGui")
local Vay=Ug7 and Ug7:FindFirstChild("ScreenGui")
local PEg=Vay and Vay:FindFirstChild("SprintIcon")
if PEg==hZ4 and(not PEg or uix.Parent==Vay)then return end
dxu()
if not PEg or not PEg:IsA("GuiObject")then return end
local QxH=PEg:Clone()
if not QxH then return end
hZ4,uix=PEg,QxH
QxH.Name,QxH.Active,QxH.Selectable="VeeSprintIcon",false,false
QxH.Visible=not PEg.Visible
QxH.Parent=Vay
PIQ=PEg:GetPropertyChangedSignal("Visible"):Connect(function()
if uix==QxH then QxH.Visible=not PEg.Visible end
end)
end
local function yXd()
if uix then dxu()end
if Kf4 and Kf4.Parent and Kf4.WalkSpeed==DcJ then


local L6o=Kf4.Parent
if L6o==Vh6()and not L6o:GetAttribute("IceSkatingMode")then
local J9C,EbC=Dao()
local fFc=v1p(L6o,MHc)and EbC or J9C
if fFc>0 then Vk2=fFc end
if J9C>0 then S4O=J9C end
end
Kf4.WalkSpeed=Vk2
end
Kf4,Vk2,DcJ,MHc=nil,nil,nil,nil
Wmi.boosted=false
end
function TQT.resetBoost()
sla=false
yXd()
end
mwz(TQT.input.WindowFocusReleased:Connect(function()
E2m=true
TQT.resetBoost()
end))
mwz(TQT.input.WindowFocused:Connect(function()E2m=false end))

function Wmi.touch(zRs)
if not NAV or not T5U.SprintBoost or not TQT.input.TouchEnabled
or not zRs or zRs.UserInputType~=Enum.UserInputType.Touch then return end
sla=not sla
if Wmi.refreshTouch then Wmi.refreshTouch()end
end
local function VZj()

if not lXs and TQT.input:IsKeyDown(Enum.KeyCode.LeftShift)then return true end
if T5U.Autoplay and not(Wmi.mode=="treadmill"and os.clock()<Wmi.untilT)then
if os.clock()<Wmi.untilT then return true end
local O5z,r6o=Vh6(),IFf()
local ySQ=O5z and O5z:FindFirstChild("Decoding")
if r6o and not ShP("InElevator")and not(ySQ and ySQ.Value)
and(Ezi or Gry(r6o.AssemblyLinearVelocity).Magnitude>3)then
return true
end
end
if not TQT.input.TouchEnabled then sla=false;return false end
if sla then return true end
local MYa=LIM:FindFirstChild("PlayerGui")
local bjr=MYa and MYa:FindFirstChild("HUD")
local esW=bjr and bjr:FindFirstChild("MobileControls")
local FAv=esW and esW:FindFirstChild("Sprint")
return FAv and FAv.Visible and FAv:GetAttribute("Active")==true
end
function Wmi.updateBoost()
local Mv1=Wmi.trinkets
local NCd=Vh6()
local olK=Mv1.update(NCd,os.clock())
local mdU=not E2m and not TQT.input:GetFocusedTextBox()
if not T5U.SprintBoost or not mdU then sla=false end
local gSE=T5U.SprintBoost and mdU and VZj()
if not(olK or gSE)or TQT.travelTween or not r5Y("FloorActive")then yXd();return false end
local uGi,fNV=in7(),IFf()
if Kf4~=uGi then yXd()end
if not uGi or not fNV or not NCd or uGi.Health<=0 or uGi.Sit or uGi.PlatformStand or fNV.Anchored
or uGi.WalkSpeed<=0 or NCd:GetAttribute("IceSkatingMode")or NCd:GetAttribute("TreadmillDazed")
or NCd:FindFirstChild("BoxAbilityActive")or ShP("InElevator")
or(Wmi.mode=="treadmill"and os.clock()<Wmi.untilT)then
yXd();return false
end
local oK0=NCd:FindFirstChild("Decoding")
if oK0 and oK0.Value then yXd();return false end
local qCE,CXo=Dao()
if qCE<=0 or CXo<=0 then yXd();return false end
local km8=uGi.WalkSpeed
local fyB
if Kf4 and km8==DcJ then
fyB=v1p(NCd,MHc)
else

yXd()
if math.abs(km8-qCE)<=0.05 then fyB=false
elseif math.abs(km8-CXo)<=0.05 then fyB=true
else return false end
end
local Oip=fyB and CXo or qCE
local mdy=math.min(75,qCE*Mv1.walk)
local oFk=math.min(75,CXo*Mv1.run)
local gFQ=gSE and not fyB and oFk>mdy or false
local xu1=(gFQ or fyB)and oFk or mdy
S4O=mdy
if xu1==Oip and not gFQ then
yXd()
return false
end
Kf4,Vk2,MHc=uGi,Oip,fyB
if math.abs(km8-xu1)>0.0001 then uGi.WalkSpeed=xu1 end
DcJ=uGi.WalkSpeed
Wmi.boosted=gFQ
if gFQ then DeE()elseif uix then dxu()end
return gFQ
end
function Wmi.touchActive()return sla end
end


do
local Tqv,G3h,OYR
local mbE="inf / inf"
local lzM,CPy,ZIr
local eY5={}
local function gnN(bSw)
local ly5=eY5[bSw]
if not ly5 then return end
eY5[bSw]=nil
if ly5.copy.Parent then ly5.copy:Destroy()end
if ly5.fill.Parent then ly5.fill.Visible=ly5.visible end
end
local function VTe(ReI)
if not lzM or ReI.Parent~=lzM or not ReI.Name:match("^Bar%d+$")then return end
local hdK=ReI:FindFirstChild("Fill")
local GyY=eY5[ReI]
if GyY and GyY.fill==hdK and GyY.copy.Parent==ReI then return end
if GyY then gnN(ReI)end
if not hdK or not hdK:IsA("GuiObject")then return end

local aFJ=lzM:FindFirstChild("Template")
local MxO=aFJ and aFJ:FindFirstChild("Fill")or hdK
local bqw=MxO:Clone()
if not bqw then return end
local Usn=bqw:FindFirstChild("Display")
for JJM,sut in ipairs(Usn and Usn:GetDescendants()or{})do
local K0N=sut:IsA("ImageLabel")and sut:FindFirstChildOfClass("UIGradient")
if K0N then
K0N.Offset=Vector2.new(0.5,0)
sut.Visible=true
bqw.Name,bqw.Visible="VeeFullStamina",true
eY5[ReI]={copy=bqw,fill=hdK,visible=hdK.Visible}
bqw.Parent=ReI
hdK.Visible=false
return
end
end
bqw:Destroy()
end
function TQT.restoreStamina()
if CPy then CPy:Disconnect();CPy=nil end
if ZIr then ZIr:Disconnect();ZIr=nil end
lzM=nil
for TJV in pairs(eY5)do gnN(TJV)end
if G3h then G3h:Disconnect();G3h=nil end
if Tqv and Tqv.Parent and Tqv.Text==mbE then Tqv.Text=OYR end
Tqv,OYR=nil,nil
end
function Wmi.syncStamina()
if not NAV or not T5U.SprintBoost then
if Tqv or lzM then TQT.restoreStamina()end
return
end
local My5=LIM:FindFirstChild("PlayerGui")
local RKo=My5 and My5:FindFirstChild("HUD")
local I4B=RKo and RKo:FindFirstChild("LeftStatus")
local Xs4=I4B and I4B:FindFirstChild("Stamina")
local PMf=Xs4 and Xs4:FindFirstChild("Label")
local sHP=Xs4 and Xs4:FindFirstChild("Bars")
if PMf and not PMf:IsA("TextLabel")then PMf=nil end
if PMf~=Tqv or sHP~=lzM then
TQT.restoreStamina()
lzM=sHP
if lzM then
CPy=lzM.ChildAdded:Connect(VTe)
ZIr=lzM.ChildRemoved:Connect(gnN)
end
if PMf then
Tqv,OYR=PMf,PMf.Text
G3h=PMf:GetPropertyChangedSignal("Text"):Connect(function()
if Tqv~=PMf or not NAV or not T5U.SprintBoost or PMf.Text==mbE then return end
OYR=PMf.Text
PMf.Text=mbE
end)
PMf.Text=mbE
end
end

if lzM then
for Rdj,pcq in ipairs(lzM:GetChildren())do VTe(pcq)end
end
end
end
do
local AID=0
local dL9=0
mwz(ZQ8.Heartbeat:Connect(function()
if os.clock()-dL9<0.08 then return end
dL9=os.clock()
if dL9>=AID then
AID=dL9+0.25
Wmi.syncStamina()
end
if Wmi.refreshTouch then Wmi.refreshTouch()end
if Wmi.updateBoost()then
iPx(false)
Wmi.on,Wmi.reason=true,"Infinite Stamina"
return
end
local KUD,cvW=LLV()
Wmi.on,Wmi.reason=KUD,cvW
iPx(KUD)
end))
end



local WfX=CTN_NO_VIRTUALIZE(function(zUf,yfm,Z2D)
local kU1,xJH=IFf(),nKX
if not(kU1 and xJH and xJH.room==ZTa())then return nil end
local yMN=iau(zUf)
local voT=kU1.Position
local aY6=GWg(xJH)
if not aY6 then return nil end
local FPd,YjR=PMp(xJH,voT)
local Ydl,nSS
for GFq=3,yfm,2.5 do
for oAf=0,15 do
local bh0=oAf/16*math.pi*2
local O6R=Vector3.new(voT.X+math.cos(bh0)*GFq,voT.Y,voT.Z+math.sin(bh0)*GFq)
local LhH,TvP=PMp(xJH,O6R)
local HV9=TvP*xJH.w+LhH
if aY6[HV9]and not xJH.solid[HV9]and FNs(xJH,FPd,YjR,LhH,TvP)then
local V40=Gry(O6R-yMN)
local ehG=GFq-V40.Magnitude*0.15
if Z2D and V40.Magnitude>0.1 and math.abs(V40.Unit:Dot(Z2D))>0.8 then ehG+=6 end
if(not nSS or ehG<nSS)and NtV(yMN,Vector3.new(O6R.X,voT.Y+1.5,O6R.Z))then
Ydl,nSS=O6R,ehG
end
end
end
if Ydl then return Ydl end
end
end)
local function FWY(O46,Qo2,MXH)
if not O46 then return false end
jaH=os.clock()+Qo2
u3k({{Position=O46}})
vE1("emergency",Qo2)
SLK=MXH
return true
end

local Hgi=function()end
local function wLs()
local k8k=Vh6()
local oA6=k8k and k8k:FindFirstChild("Decoding")

return oA6~=nil and typeof(oA6.Value)=="Instance"and oA6.Value:IsDescendantOf(workspace)
end

local function yP2()
local ums=Vh6()
local i8a=ums and ums:FindFirstChild("Inventory")
local H11={}
for RXi=1,4 do
local otV=i8a and i8a:FindFirstChild("Slot"..RXi)
H11[RXi]=otV and otV.Value~="None"and otV.Value~=""and otV.Value or nil
end
return H11
end
local function pxz()
for Iu9,isl in pairs(yP2())do if isl then return true end end
return false
end

local QOI=oIa()
local function i2Z(v0d,PME)
if not T5U.MonsterAlerts then return end
if os.clock()-(QOI[v0d]or 0)<6 then return end
QOI[v0d]=os.clock()
qgB(ruQ(v0d).name,PME,"Threat")
end


do
local ZgD,qUm=0,0
local function lZi()
local GY9=IFf()
if not(GY9 and ygW())then return end
local rsK=T5U.Autoplay

local ADW=Vh6()
if rsK and ADW and(bot==ADW or ADW:GetAttribute("GrabbedBySquirm"))then
Wmi.squirmSide=not Wmi.squirmSide
RbS(Wmi.squirmSide and Enum.KeyCode.A or Enum.KeyCode.D,0.03)
fKt="Escaping Squirm"
return
end
local yVh=os.clock()
if rsK and l3O().chaser then vE1("flee",0.25)end
for ANN,lt0 in ipairs(l3O().list)do
local Kc0,vno=lt0.m,lt0.p

if vno.kind=="ranged"and lt0.d<vno.vision*1.25 then
local W9C=zxz[Kc0]
local z6y=W9C and yVh-W9C.at<1.4
local G2t=Kc0:FindFirstChild("Grabbing")
local YL7=(G2t and G2t.Value)or(jm6==Kc0 and yVh-asC<0.6)
if(z6y or YL7)and aZv(Kc0,GY9.Position,1.15)then
if Kc0.Name~="GigiMonster"or pxz()then
i2Z(Kc0,YL7 and"Grab incoming - hiding!"or"Winding up - breaking LOS")
if rsK and yVh-qUm>0.4 then
qUm=yVh
if wLs()then Hgi()end
FWY(WfX(Kc0,YL7 and 9 or 16),YL7 and 0.7 or 1.4,"Breaking "..vno.name.."'s line of sight")
end
end
end
elseif vno.kind=="trap"and zxz[Kc0]and yVh-zxz[Kc0].at<0.7
and not lt0.busy and(lt0.target==nil or lt0.target==LIM or lt0.target==ADW)
and(lt0.chasing or(lt0.sees and lt0.d<math.min(vno.vision,45)))then
i2Z(Kc0,"Tendril under you - move!")
if rsK and not map()then
if wLs()then Hgi()end
vE1("emergency",0.85)
local LdC=Gry(GY9.Position-lt0.pos)
LdC=LdC.Magnitude>0.1 and LdC.Unit or Vector3.new(1,0,0)
local tu5=Vector3.new(-LdC.Z,0,LdC.X)
local GY7=(LdC+tu5).Unit
FWY(GY9.Position+GY7*8,0.75,"Stepping off Sprout's tendril")
end
elseif vno.kind=="debuff"and zxz[Kc0]and yVh-zxz[Kc0].at<0.5 and lt0.sees then
i2Z(Kc0,"Ability aimed at you")
if rsK and not map()then FWY(WfX(Kc0,12),1.0,"Hiding from "..vno.name)end
elseif vno.kind=="howl"and Kc0:GetAttribute("_Howling")and lt0.d<120 then
i2Z(Kc0,"Howled - everything is coming")
end
if Kc0:GetAttribute("_LungeWindup")and lt0.chasing then
if rsK then vE1("emergency",1.4)end
i2Z(Kc0,"Lunging!")
end
end

if yVh-TLO<0.9 and yVh-ZgD>1 and HjQ and HjQ.Parent then
ZgD=yVh
local zfO=lAg(HjQ)
if KXx(zfO,GY9.Position)<75 then
i2Z(HjQ,"Vine attack - cutting sideways")
if rsK then
local rZl=Gry(GY9.Position-zfO)
rZl=rZl.Magnitude>0.1 and rZl.Unit or Vector3.new(1,0,0)
local bLm
for JjT,GNv in ipairs({1,-1})do
local DNN=Vector3.new(-rZl.Z,0,rZl.X)*GNv
local IuT=GY9.Position+DNN*9-rZl*2
local JMQ=nKX
if JMQ then
local Otw,m7W=PMp(JMQ,IuT)
local TLr,jjf=PMp(JMQ,GY9.Position)
if not JMQ.solid[m7W*JMQ.w+Otw]and FNs(JMQ,TLr,jjf,Otw,m7W)then
if not bLm or A5O(IuT)>A5O(bLm)then bLm=IuT end
end
end
end
FWY(bLm or WfX(HjQ,12,rZl),1.1,"Dodging Bassie's vines")
end
end
end
end
TQT.spawn(function()
while NAV do
local oEt,fc8=pcall(lZi)
if not oEt then TQT.fault("Reflex",fc8)mLn.DandyHubReflexError=fc8 end
task.wait(0.05)
end
end)
end


local function kyP(Kj9)
for zbG,vuF in ipairs(l3O().list)do
if vuF.p.zone and KXx(vuF.pos,Kj9)<vuF.p.zone+6 then return vuF end
end
end

local umt=0
local function Ha9()
local mkR=IFf()
if not mkR then return false end
local G7o=l3O()
local bzE=T5U.FleeRange+(T5U.PlayMode=="Survivalist"and 12 or 0)+(nUR.isIced()and 10 or 0)
if G7o.chaser or kyP(mkR.Position)then umt=os.clock()return true end
if G7o.seen then
for dWf,kBx in ipairs(G7o.list)do
if kBx.sees and not kBx.busy and kBx.d<=math.max(bzE,kBx.p.instant*Hpb()+6)then
umt=os.clock()
return true
end
end
end

local uvW=LIM:FindFirstChildOfClass("PlayerGui")
local viu=uvW and uvW:FindFirstChild("TwistedStareGui")
if G7o.recalling and not G7o.seen and not G7o.chaser then
nUR.staredAt,umt,nUR.leaveFleeUntil=nil,-10,nil
elseif viu and(not viu:IsA("ScreenGui")or viu.Enabled)and viu~=nUR.lastStare then
nUR.staredAt=os.clock()
end
nUR.lastStare=viu
if os.clock()-(nUR.staredAt or-9)<3 then umt=os.clock()return true end
if G7o.recallNear and G7o.recallNear.d<18 then return true end
if nUR.handNear(mkR.Position,3)then return true end

if os.clock()-umt<1.2 and G7o.nearest<bzE*1.1 then return true end
for Uhr,H7W in ipairs(G7o.list)do



if H7W.recalled then continue end
local CqQ=false
if H7W.busy then
if nUR.isLabs()then
local WQ2=H7W.target
local RNX=typeof(WQ2)=="Instance"and WQ2:IsA("Model")and WQ2:GetPivot().Position
if H7W.d<=math.min(16,bzE)then CqQ=H7W.approach>4 or(RNX and KXx(RNX,mkR.Position)<12)end

if H7W.flip and H7W.d<=math.min(26,bzE)and H7W.approach>2 then CqQ=true end
else
CqQ=H7W.d<=12 or(H7W.d<=math.min(24,bzE)and H7W.approach>14)
end
end
if not uUH(H7W.m,H7W.p)and(not H7W.busy or CqQ)then
if H7W.p.lethal and H7W.d<math.max(bzE,35)then return true end
if H7W.p.kind=="dioda"and(H7W.m:GetAttribute("DiodaSubject")==LIM.Name or H7W.m:GetAttribute("DiodaLockAt")~=nil or H7W.m:GetAttribute("DiodaBoltAt")~=nil or H7W.m:GetAttribute("DiodaSmashAt")~=nil)then
local rx5=tonumber(H7W.m:GetAttribute("DiodaStrikeRadius"))or 8
if H7W.d<math.max(bzE,rx5+22)then return true end
end

if H7W.d<bzE*1.15 and H7W.approach>4 then return true end


if H7W.d<bzE then
local cvv=Gry(H7W.m:GetPivot().LookVector)
local gHz=Gry(mkR.Position-H7W.pos)
local Oae=gHz.Magnitude<0.1 or cvv.Magnitude<0.1 or cvv.Unit:Dot(gHz.Unit)>=(H7W.p.los or 0.2)
local pMS=math.min(bzE,H7W.p.instant*Hpb()+4)
if Oae or H7W.d<pMS then return true end
end
end
end
return false
end

local function dUg(MvI,mz8,VBQ)
if next(nUR.blotHands)and nUR.handNear(MvI,3)then return-math.huge end
if nUR.inClosedElevator(MvI)then return-math.huge end
local bed=nUR.thinkDepth()
local MEn=nUR.thinkHorizon()

local C7L=-KXx(MvI,mz8.Position)*0.25
local ffk=math.huge
for Pjp,LVq in ipairs(l3O().list)do
if LVq.busy then
local mT5=bed>=2 and nUR.predictPos(LVq,MEn*0.7)or LVq.pos
if KXx(LVq.pos,MvI)<12 or(bed>=2 and KXx(mT5,MvI)<12)then return-math.huge end
elseif not uUH(LVq.m,LVq.p)then
local ORM=KXx(LVq.pos,MvI)
local IFQ=bed>=2 and KXx(nUR.predictPos(LVq,MEn),MvI)or ORM
local eoq=math.min(ORM,IFQ)
ffk=math.min(ffk,eoq/math.max(0.5,LVq.p.vision/60))
if LVq.p.zone and eoq<LVq.p.zone+8 then return-math.huge end
if aZv(LVq.m,MvI,1.05)then C7L-=LVq.p.lethal and 140 or 70 end
end
end
if ffk<16 then return-math.huge end
C7L+=math.min(ffk,90)*0.6
local kwT,c4U
if VBQ then
if bed>=3 and not VBQ.ordered then
kwT,c4U=nUR.bestDistractor(mz8.Position)
end


local py2=bed>=2 and nUR.predictPos(VBQ,MEn*0.6)or VBQ.pos
if KXx(MvI,mz8.Position)<10 or KXx(MvI,VBQ.pos)<VBQ.d then return-math.huge end

if VBQ.p.kind=="ranged"and VBQ.d<36 and KXx(MvI,VBQ.pos)<math.max(VBQ.d+6,26)then
return-math.huge
end
if bed>=2 and KXx(MvI,py2)<math.min(VBQ.d,16)then return-math.huge end
local Teq=Gry(MvI-mz8.Position)
local kw4=Gry(py2-mz8.Position)
if Teq.Magnitude>0.1 and kw4.Magnitude>0.1 then
local x11=Teq.Unit:Dot(kw4.Unit)

if VBQ.d<55 and x11>-0.1 then return-math.huge end
if x11>0.35 then C7L-=90 end
end


if c4U then
local bEp=KXx(MvI,c4U)
if bEp<=22 and KXx(MvI,VBQ.pos)>KXx(c4U,VBQ.pos)+1 then
C7L+=(26-bEp)*5.5
elseif bEp<KXx(mz8.Position,c4U)then
C7L+=math.min(35,(KXx(mz8.Position,c4U)-bEp)*1.4)
end
end
end

if nUR.recentFlee then
local oBa=os.clock()
for l7b,ACF in ipairs(nUR.recentFlee)do
if oBa-ACF.t<3.5 and KXx(MvI,ACF.p)<12 then
C7L-=120
end
end
end
local nOu=MTx(MvI)
if nOu<35 and not(c4U and KXx(MvI,c4U)<=22)then
C7L-=(35-nOu)*5
end
return C7L
end


local function xUU(shQ,rHd,yjb,h5M)
local DII=Gry(yjb-rHd)
local yPk=Gry(shQ[2].Position-rHd)
local lxz=0
if yPk.Magnitude>0.5 and DII.Magnitude>0.1 then lxz=math.max(0,yPk.Unit:Dot(DII.Unit))end
local dEO,i9b=0,rHd
local EFW=nUR.isIced()and 18 or 12
for r0h=2,#shQ do
local YHh=shQ[r0h].Position
local T0v=Gry(YHh-i9b)
local dR6=T0v.Magnitude
local qwP=math.max(1,math.ceil(dR6/3))
for PXN=1,qwP do
local afF=i9b+T0v*(PXN/qwP)
local TLo=KXx(afF,yjb)
lxz=math.max(lxz,(h5M-TLo)/math.max(h5M,8))
if TLo<EFW then return 1 end
end
dEO+=dR6
i9b=Vector3.new(YHh.X,rHd.Y,YHh.Z)
if dEO>45 then break end
end
return lxz
end



function nUR.pocketCell(Bou,U7I)
local tnf=math.round((U7I.X-Bou.minX)/vbI)
local DuW=math.round((U7I.Z-Bou.minZ)/vbI)
if tnf<0 or DuW<0 or tnf>=Bou.w or DuW>=Bou.h then return end
local F05=DuW*Bou.w+tnf
local qQ6=Bou.gy[F05]
if not qQ6 or math.abs(U7I.Y-qQ6)>6 then return end
return F05
end
function nUR.checkPocket(B3u,jDz)
local ipW=nKX
if not ipW or ipW.room~=ZTa()then return end
local jDm=nUR.pocketCell(ipW,B3u.Position)
if not jDm or ipW.solid[jDm]then return end
local DKX,KBH=jDm%ipW.w,jDm//ipW.w
local dqD=Gry(jDz.pos-B3u.Position)
if dqD.Magnitude<1 then return end
dqD=dqD.Unit
local foO,yA7={jDm},{[jDm]=true}
local Sc6=1
while Sc6<=#foO do
local Quy=foO[Sc6]
Sc6+=1
local s7I,BnP=Quy%ipW.w,Quy//ipW.w
for Rez,UqW in ipairs(YQx)do
local vZ8,Esc=s7I+UqW[1],BnP+UqW[2]
if vZ8<0 or vZ8>=ipW.w or Esc<0 or Esc>=ipW.h then continue end
local NCh=Esc*ipW.w+vZ8
local vZv,x3O=(vZ8-DKX)*vbI,(Esc-KBH)*vbI
if yA7[NCh]or vZv*dqD.X+x3O*dqD.Z>4 then continue end
if ipW.solid[NCh]or ipW.solid[BnP*ipW.w+vZ8]or ipW.solid[Esc*ipW.w+s7I]or not XnK(ipW,Quy,NCh)then continue end
if vZv*vZv+x3O*x3O>=144 then return end
yA7[NCh]=true
foO[#foO+1]=NCh
end
end
ipW.chasePockets=ipW.chasePockets or{}
local v7d=nUR.pocketMemory
if not v7d or v7d.room~=ipW.room then
v7d={room=ipW.room,cells={}}
nUR.pocketMemory=v7d
end
for ie4,j2v in ipairs(foO)do
if not ipW.chasePockets[j2v]then
ipW.chasePockets[j2v]=true
table.insert(v7d.cells,FVM(ipW,j2v,0))
end
end
end

function nUR.inPocket(LLa,jGU)
if not LLa or not LLa.chasePockets then return false end
local LnK=nUR.pocketCell(LLa,jGU)
return LnK~=nil and LLa.chasePockets[LnK]==true
end


local function afu(HRr)
local tva,Wx4=nKX,IFf()
if not(tva and Wx4)then return nil end
local vHx,JvA=BP7(tva,PMp(tva,Wx4.Position))
if not vHx then return nil end
local e4e=JvA*tva.w+vHx
local V1Y,TJY
for iy5=0,15 do
local JfM=iy5*math.pi/8
local pDR,yOB=math.cos(JfM),math.sin(JfM)
local pkI,ahC=nil,e4e
for zqS=1,14 do
local SDr,qrz=math.round(vHx+pDR*zqS),math.round(JvA+yOB*zqS)
if SDr<0 or qrz<0 or SDr>=tva.w or qrz>=tva.h then break end
local o7n=qrz*tva.w+SDr
if tva.solid[o7n]or(tva.reach and not tva.reach[o7n])or(o7n~=ahC and not XnK(tva,ahC,o7n))then break end
pkI,ahC=o7n,o7n
end
if pkI then
local jsV=FVM(tva,pkI)
local Iwn=KXx(jsV,Wx4.Position)
if Iwn>=8 and FNs(tva,vHx,JvA,pkI%tva.w,pkI//tva.w)and not nUR.inClosedElevator(jsV)then
local WFA=KXx(jsV,HRr)+Iwn*0.2-(nUR.inPocket(tva,jsV)and 8 or 0)
if not TJY or WFA>TJY then V1Y,TJY=jsV,WFA end
end
end
end
return V1Y and{{Position=FVM(tva,e4e)},{Position=V1Y}}
end












nUR.quickAway=function(XOQ)
local Kyu=IFf()
if not Kyu then return false end
local A1T=nKX


if A1T and A1T.room==ZTa()and not(next(nUR.blotHands)and nUR.handNear(Kyu.Position,3))then
local OX4=afu(XOQ)
if OX4 then u3k(OX4)return true end
end
local MDC=Vh6()
local zYo=RaycastParams.new()
zYo.FilterType=Enum.RaycastFilterType.Exclude
local Hwx={MDC}
if cSh()then Hwx[#Hwx+1]=cSh()end
zYo.FilterDescendantsInstances=Hwx
zYo.RespectCanCollide=true
local KxD=Gry(Kyu.Position-XOQ)
KxD=KxD.Magnitude>0.1 and KxD.Unit or Vector3.new(1,0,0)
local RYM,XgC
for Nru=0,15 do
local fbB=Nru*math.pi/8
local jQm=Vector3.new(math.cos(fbB),0,math.sin(fbB))
local nZT=workspace:Raycast(Kyu.Position,jQm*16,zYo)or workspace:Raycast(Kyu.Position-Vector3.new(0,1.5,0),jQm*16,zYo)
local uUy=nZT and math.max(0,(nZT.Position-Kyu.Position).Magnitude-2.5)or 16
if uUy>=6 and not nUR.handBlocked(Kyu.Position,Kyu.Position+jQm*uUy)then
local tGs=jQm:Dot(KxD)*10+uUy*0.4
if not XgC or tGs>XgC then RYM,XgC=Kyu.Position+jQm*uUy,tGs end
end
end
if RYM then u3k({{Position=RYM}})return true end
return false
end
local PzJ=CTN_NO_VIRTUALIZE(function(gCu)
local CcI,CxF=nKX,IFf()
if not(CcI and CxF and CcI.room==ZTa()and gCu and gCu.m.Parent)then return nil end
local pcD,W2k=BP7(CcI,PMp(CcI,CxF.Position))
if not pcD then return nil end
local Aoy,wBY,VdN,MfN,I2O,xK9=CcI.w,CcI.h,CcI.solid,CcI.soft,CcI.hazard,CcI.gy
local CVE=(T5U.SprintBoost or Wmi.unlimited(Vh6()))and math.huge or(ShP("CurrentStamina")or 0)
local HDO=Wmi.runSpeed()
local LHC=math.max(CVE>12 and HDO or S4O,8)
local WKU=math.max(gCu.speed,gCu.rate or 0,8)
local l0w,JMn,rwn=gCu.pos,iau(gCu.m),gCu.p.kill+2.5
local Jai={}


local ocx={}
for FpU,hTk in ipairs(l3O().list)do
if hTk.m~=gCu.m and not uUH(hTk.m,hTk.p)and hTk.d<150 then
Jai[#Jai+1]=hTk
local zlp=nUR.isLabs()
local RP5=zlp and hTk.busy and(hTk.d<25 or(hTk.flip and hTk.d<45))
if RP5 or(not hTk.busy and hTk.d<90 and(hTk.chasing or hTk.m:GetAttribute("_PackRole")or hTk.m:GetAttribute("CutOffFlank")or(hTk.rate or 0)>4))then
ocx[#ocx+1]={pos=hTk.pos,s=math.max(hTk.speed,hTk.p.run,8),k=hTk.p.kill+2.5}
end
end
end
local ONk=W2k*Aoy+pcD
local Lxg=nUR.isLabs()
local J4h,nPS,RaN={[ONk]=0},{},{}
local e22,v00,FjL={0},{ONk},1
local Ub7={}
local GMg=nUR.toonStyle()
local Ggr=in7()
local Bo3=GMg.runner and Ggr and Ggr.Health>=2 and CVE>35 and LHC>WKU and#WdK()>0
local Lps=nUR.thinkDepth()
local Re2=({18,26,32,38})[Lps]or 32
local MhW,GXA=nUR.searchSlice(CcI.room,CcI),0
while FjL>0 do
if GXA%48==0 and not MhW()then return nil end
GXA+=1
local BYo=v00[1]
local vpJ,VUW=e22[FjL],v00[FjL]
e22[FjL],v00[FjL]=nil,nil
FjL-=1
if FjL>0 then
local SDQ=1
while true do
local RcO=SDQ*2
if RcO>FjL then break end
if RcO<FjL and e22[RcO+1]<e22[RcO]then RcO+=1 end
if e22[RcO]>=vpJ then break end
e22[SDQ],v00[SDQ]=e22[RcO],v00[RcO]
SDQ=RcO
end
e22[SDQ],v00[SDQ]=vpJ,VUW
end
if not RaN[BYo]then
RaN[BYo]=true
local uzR=J4h[BYo]
local PsQ,KAT=BYo%Aoy,BYo//Aoy
local NlO=Vector3.new(CcI.minX+PsQ*vbI,xK9[BYo]or CxF.Position.Y-3,CcI.minZ+KAT*vbI)
local NYU=uzR*vbI/LHC
local Nv2=(KXx(NlO,l0w)-rwn)/WKU-NYU
for wJT,u76 in ipairs(ocx)do
Nv2=math.min(Nv2,(KXx(NlO,u76.pos)-u76.k)/u76.s-NYU)
end
local FGY=BYo==ONk or Nv2>0.35

if FGY and BYo~=ONk and nUR.inClosedElevator(NlO)then FGY=false end
if FGY and BYo~=ONk then
for QeL,SB9 in ipairs(Jai)do
if KXx(SB9.pos,NlO)<(SB9.busy and(Lxg and 13 or 8)or 16)then FGY=false break end
end
end
if FGY then
if uzR>=3 and not nUR.handNear(NlO,1)then


local PpB=0
local mLh=nUR.want
local HGv=Gry(NlO-CxF.Position)
if mLh and HGv.Magnitude>0.5 then PpB=(1-mLh:Dot(HGv.Unit))*0.25 end

Ub7[#Ub7+1]={id=BYo,p=NlO,s=(Bo3 and math.max(0,30-MTx(NlO))*0.06 or 0)+NYU-math.min(Nv2,3)*0.25+PpB+(CcI.chasePockets and CcI.chasePockets[BYo]and 4 or 0)}
end
if uzR<Re2 then
local bKY=xK9[BYo]
for ebC=1,8 do
local Ube=YQx[ebC]
local dkh,eDQ=PsQ+Ube[1],KAT+Ube[2]
if dkh>=0 and eDQ>=0 and dkh<Aoy and eDQ<wBY then
local ubi=eDQ*Aoy+dkh
local qJ3=xK9[ubi]
if not RaN[ubi]and not VdN[ubi]and not VdN[KAT*Aoy+dkh]and not VdN[eDQ*Aoy+PsQ]
and bKY and qJ3 and math.abs(bKY-qJ3)<=ENb then
if next(nUR.blotHands)and nUR.handBlocked(FVM(CcI,BYo),FVM(CcI,ubi),1.5)then continue end
local kKE=uzR+Ube[3]+(MfN[ubi]and 1.5 or 0)+(I2O[ubi]and 15 or 0)
if kKE<(J4h[ubi]or math.huge)then
J4h[ubi],nPS[ubi]=kKE,BYo
FjL+=1
local BUS=FjL
while BUS>1 do
local IGe=BUS//2
if e22[IGe]<=kKE then break end
e22[BUS],v00[BUS]=e22[IGe],v00[IGe]
BUS=IGe
end
e22[BUS],v00[BUS]=kKE,ubi
end
end
end
end
end
end
end
end
if not MhW()then return nil end
table.sort(Ub7,function(OUn,cEX)return OUn.s<cEX.s end)


local function Sqw(tBd)
local UpQ,WpP=(JMn.X-CcI.minX)/vbI,(JMn.Z-CcI.minZ)/vbI
local oWU,MKe=(tBd.X-CcI.minX)/vbI,(tBd.Z-CcI.minZ)/vbI
local dA0=math.ceil(math.max(math.abs(oWU-UpQ),math.abs(MKe-WpP))*1.5)
for iLx=1,dA0-1 do
local dr8=iLx/dA0
local X0L,Zmz=math.round(UpQ+(oWU-UpQ)*dr8),math.round(WpP+(MKe-WpP)*dr8)
if X0L>=0 and Zmz>=0 and X0L<Aoy and Zmz<wBY and VdN[Zmz*Aoy+X0L]and xK9[Zmz*Aoy+X0L]~=nil then return true end
end
return false
end
local function Unb(Wd5)
local cc4,We3={},Wd5
while We3 do cc4[#cc4+1]=We3 We3=nPS[We3]end
local D1V=#cc4
for y9J=1,D1V//2 do cc4[y9J],cc4[D1V+1-y9J]=cc4[D1V+1-y9J],cc4[y9J]end
local ttx,sqM={{Position=FVM(CcI,ONk)}},1
while sqM<D1V do
local T0V=math.min(D1V,sqM+50)
local SQi,lsk=cc4[sqM]%Aoy,cc4[sqM]//Aoy
while T0V>sqM+1 and not FNs(CcI,SQi,lsk,cc4[T0V]%Aoy,cc4[T0V]//Aoy)do T0V-=1 end
ttx[#ttx+1]={Position=FVM(CcI,cc4[T0V])}
sqM=T0V
end
return FVM(CcI,Wd5),ttx
end






local Sl1,U9f,iA0=nil,0,false
local zuf=CxF.Position+Vector3.new(0,1.5,0)
local F3C=JMn:Lerp(zuf,0.5)
local function ug2(kXX)
if not NtV(JMn,kXX)then return false end

local GI8=Gry(kXX-JMn)
GI8=GI8.Magnitude>0.5 and GI8.Unit*math.min(8,GI8.Magnitude*0.5)or Vector3.zero
if not NtV(JMn+GI8,kXX)then return false end
for pRU,T9P in ipairs(Jai)do
if aZv(T9P.m,kXX,1.1)then return false end
end
return true
end


local QFh=nUR.jukeSpot
if QFh and not nUR.inPocket(CcI,QFh)and os.clock()-(nUR.jukeSpotAt or 0)<5 then
for DQy,eEF in ipairs(Ub7)do
if DQy%16==0 and not MhW()then return nil end
if KXx(eEF.p,QFh)<1.5 then
if ug2(Vector3.new(eEF.p.X,eEF.p.Y+2.5,eEF.p.Z))then Sl1,iA0=eEF,nUR.jukeDeep==true end
break
end
end
end
if not Sl1 then
local vLf=({28,56,90,130})[Lps]or 90
for twT,xmi in ipairs(Ub7)do
if twT%24==0 and not MhW()then return nil end
local Fk0=xmi.p
local XFW=Vector3.new(Fk0.X,Fk0.Y+2.5,Fk0.Z)
if U9f>vLf then break end
local vfa=Sqw(Fk0)
if vfa then U9f+=1 end
if vfa and ug2(XFW)then
Sl1=Sl1 or xmi
if NtV(zuf,XFW)and NtV(F3C,XFW)then Sl1,iA0=xmi,true break end
end
end
end


local gOQ
if T5U.Handoff and not gCu.ordered and not Bo3 then
local oC7,Zgi=nUR.bestDistractor(CxF.Position)
if oC7 and Zgi then
local U2S=Lps>=4 and 18 or 14
for P04,Ojk in ipairs(Ub7)do
if P04%24==0 and not MhW()then return nil end
if KXx(Ojk.p,Zgi)<=U2S and KXx(Ojk.p,l0w)>KXx(Zgi,l0w)+1.5 then
gOQ=Ojk
break
end
end
end
end



if Sl1 and not iA0 and HDO>WKU+3 and CVE>40 then
Sl1=nil
nUR.jukeSpot=nil
end
local SWv,gsH=Sl1,iA0 and"deep"or"hide"
if gOQ and(not Sl1 or gOQ.s<=Sl1.s+1.5)then SWv,gsH=gOQ,"handoff"end
if SWv then
if not(nUR.jukeSpot and KXx(nUR.jukeSpot,SWv.p)<1.5 and os.clock()-(nUR.jukeSpotAt or 0)<5)then nUR.jukeSpotAt=os.clock()end
nUR.jukeSpot,nUR.jukeDeep=SWv.p,SWv==Sl1 and iA0
nUR.jukeDbg=("%s t%d/%d"):format(gsH,U9f,#Ub7)
return Unb(SWv.id)
end
nUR.jukeDbg=("j0/%d"):format(#Ub7)
return nil
end)

local Ac1
do
local function eQW(WC6)
local PIB=os.clock()
local AUb,SyM=ZTa(),IFf()
if not(AUb and SyM)then return nil end
local Sgi=l3O()
WC6=WC6 or Sgi.chaser
local wBO=nKX
if not wBO or wBO.room~=AUb then wBO=VYw()end
local tdz=wBO and GWg(wBO)
if not tdz then return nil end
local i4H=nUR.searchSlice(AUb,wBO)

if WC6 and WC6.d<90 and(WC6.sees or os.clock()-(Wmi.seenAt or 0)<2)then
local Aqi,zdH=PzJ(WC6)
if Aqi then
nUR.plannedGoal,nUR.plannedPath,nUR.jukeAt=Aqi,zdH,os.clock()
nUR.fleeDbg="juke "..tostring(nUR.jukeDbg)
return Aqi
end
end
if not i4H()then return nil end
local Wa6={}
for QZP,fKM in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local o8N=AUb:FindFirstChild(fKM)
for OXS,lIY in ipairs(o8N and o8N:GetChildren()or{})do
if OXS%16==0 and not i4H()then return nil end
local GOU=C8D(lIY)
if GOU then
local R0N,e5S=BP7(wBO,PMp(wBO,GOU))
if R0N and tdz[e5S*wBO.w+R0N]then Wa6[#Wa6+1]=GOU end
end
end
end
local pwg=nUR.thinkDepth()
local N9u=({25,45,65,90})[pwg]or 65
local DEj=({4,6,8,12})[pwg]or 8
local a0U=math.clamp((tonumber(T5U.ThinkBudgetMs)or 14)*0.006,0.03,0.12)
for YlN=1,N9u do
local rru,STu=math.random(0,wBO.w-1),math.random(0,wBO.h-1)
if tdz[STu*wBO.w+rru]then Wa6[#Wa6+1]=FVM(wBO,STu*wBO.w+rru)end
end

local KnF=WC6 and WC6.m or SHY(SyM.Position)
if KnF then
local Bph=WfX(KnF,18)
if Bph then Wa6[#Wa6+1]=Bph end
end
local MvL={}
for I6q,jEV in ipairs(Wa6)do
if I6q%8==0 and not i4H()then return nil end
local dB6=dUg(jEV,SyM,WC6)-(nUR.inPocket(wBO,jEV)and 90 or 0)
if dB6>-math.huge then MvL[#MvL+1]={p=jEV,s=dB6}end
end
table.sort(MvL,function(ud6,NP1)return ud6.s>NP1.s end)
nUR.fleeDbg=("c%d s%d"):format(#Wa6,#MvL)



local XTd=WC6
if not XTd then


for so0,LHw in ipairs(Sgi.list)do
if LHw.sees and LHw.d<70 and(not XTd or LHw.d<XTd.d)then XTd=LHw end
end
end
if XTd and XTd.d<70 then
local efM,Xof
for Kgj=1,math.min(DEj,#MvL)do
if efM and os.clock()-PIB>a0U then break end
local pkq=atQ(MvL[Kgj].p)
if pkq and#pkq>=2 then
local boZ=xUU(pkq,SyM.Position,XTd.pos,XTd.d)
if boZ<0.2 then
nUR.plannedGoal,nUR.plannedPath=MvL[Kgj].p,pkq
return MvL[Kgj].p
end
if not Xof or boZ<Xof then efM,Xof={MvL[Kgj].p,pkq},boZ end
end
end


if(not efM or Xof>0.25)and XTd.d<40 then
local spB=afu(XTd.pos)
if spB then
nUR.plannedGoal,nUR.plannedPath=spB[2].Position,spB
nUR.fleeDbg="straight away"
return spB[2].Position
end
end
if efM then
nUR.plannedGoal,nUR.plannedPath=efM[1],efM[2]
return efM[1]
end
end
if#MvL==0 and XTd then



local NA6={}
for LgC,x84 in ipairs(Wa6)do
if LgC%8==0 and not i4H()then return nil end
local x1o=KXx(x84,XTd.pos)-XTd.d
if x1o>4 and KXx(x84,SyM.Position)>8 and not nUR.inClosedElevator(x84)then NA6[#NA6+1]={p=x84,s=x1o-KXx(x84,SyM.Position)*0.15-(nUR.inPocket(wBO,x84)and 20 or 0)}end
end
table.sort(NA6,function(V8C,o2r)return V8C.s>o2r.s end)
local tbF,gMR
for ooc=1,math.min(DEj,#NA6)do
if tbF and os.clock()-PIB>a0U then break end
local ciF=atQ(NA6[ooc].p)
if ciF and#ciF>=2 then
local ZvH=xUU(ciF,SyM.Position,XTd.pos,XTd.d)
if not gMR or ZvH<gMR then tbF,gMR={NA6[ooc].p,ciF},ZvH end
if ZvH<0.2 then break end
end
end
if tbF then
nUR.plannedGoal,nUR.plannedPath=tbF[1],tbF[2]
return tbF[1]
end
end
return MvL[1]and MvL[1].p
end


Ac1=function(vJl)
local qta=os.clock()
nUR.noPfs=true
local cnQ,WC0=pcall(eQW,vJl)
nUR.noPfs=false
nUR.fleeMs=math.floor((os.clock()-qta)*1000)
if not cnQ then error(WC0,0)end
return WC0
end
end

local function l77()
local N27,raR=r5Y("GeneratorsCompleted"),r5Y("RequiredGenerators")
return type(N27)=="number"and type(raR)=="number"and raR>0 and N27>=raR
end


local function oKd()
local gor=in7()
if not gor or gor.Health<=1 then return false end
local ui4=l3O()
local function YyK(Gn0)
return not Gn0.recalled and not uUH(Gn0.m,Gn0.p)and Gn0.p.kind~="camper"and not Gn0.p.zone
end
local iF2=false
for vMd,ZdZ in ipairs(ui4.list)do
if YyK(ZdZ)then iF2=true break end
end
if not iF2 then return false end
nUR.fleeing=true
local function w1l(wK5,s63,RQs,XTE)
if not(wK5 and#wK5>=2)then return false end
local n13=Gry(RQs.pos-s63)
local s6i=Gry(wK5[2].Position-s63)
if s6i.Magnitude>0.5 and n13.Magnitude>0.1 then
local Oni=RQs.d<16 and 0.15 or 0.35
if s6i.Unit:Dot(n13.Unit)>Oni then return false end
end
local go1,H2K=0,s63
local vzq=RQs.d<14 and math.max(RQs.d-1.5,6)or 12
for duB=2,#wK5 do
local ePG=wK5[duB].Position
local rdI=Gry(ePG-H2K)
local HtT=rdI.Magnitude
local pwt=math.max(1,math.ceil(HtT/3))
for e8s=1,pwt do
local Xq9=H2K+rdI*(e8s/pwt)
local Rpu=KXx(Xq9,RQs.pos)
if Rpu<vzq then return false end
if RQs.d>=14 and(RQs.d-Rpu)/math.max(RQs.d,8)>0.28 then return false end
if RQs.d<14 and go1+HtT*(e8s/pwt)>6 and Rpu<RQs.d then return false end
for Wnb,IyH in ipairs(XTE)do
if IyH.m~=RQs.m and not IyH.recalled and not uUH(IyH.m,IyH.p)then
local Min=math.max(13,IyH.p.kill+6)
local wal=KXx(Xq9,IyH.pos)
if wal<Min and wal<IyH.d then return false end
end
end
end
go1+=HtT
H2K=Vector3.new(ePG.X,s63.Y,ePG.Z)
if go1>45 then break end
end
return true
end
local function y1D(F0F,g34,cbu)
local lt5=ZTa()
if not lt5 then return nil,nil end
local TSS=nKX
if not TSS or TSS.room~=lt5 then TSS=VYw()end
local RRP=TSS and GWg(TSS)
if not RRP then return nil,nil end
local ZGI={}
for Fl6,qks in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local Lc9=lt5:FindFirstChild(qks)
for PVJ,d0I in ipairs(Lc9 and Lc9:GetChildren()or{})do
local O4s=C8D(d0I)
if O4s then
local ebY,ic5=BP7(TSS,PMp(TSS,O4s))
if ebY and RRP[ic5*TSS.w+ebY]then ZGI[#ZGI+1]=O4s end
end
end
end
for kgm=1,60 do
local j9t,ik5=math.random(0,TSS.w-1),math.random(0,TSS.h-1)
if RRP[ik5*TSS.w+j9t]then ZGI[#ZGI+1]=FVM(TSS,ik5*TSS.w+j9t)end
end
local gG2=nUR.openGenerators()
local qDS=Gry(F0F.AssemblyLinearVelocity)
local zhS=qDS.Magnitude>3 and qDS.Unit or nil
local RMh=Gry(g34.pos-F0F.Position)
local m4K=RMh.Magnitude>0.5 and RMh.Unit or nil
local s95={}
for TaG,SuK in ipairs(ZGI)do
if nUR.handNear(SuK,4)or nUR.inClosedElevator(SuK)or kyP(SuK)then continue end
local Up7=KXx(SuK,F0F.Position)
if Up7<16 or Up7>68 then continue end
local U0I=KXx(SuK,g34.pos)
if U0I<math.max(18,g34.p.kill+11)then continue end
local oP5=90
for MaH,a6B in ipairs(cbu)do
if a6B.m~=g34.m and not a6B.recalled and not uUH(a6B.m,a6B.p)then
oP5=math.min(oP5,KXx(SuK,a6B.pos))
end
end
if oP5<14 then continue end

local E1r=math.min(MTx(SuK),90)
local fvy=50
for Xqc,Un3 in ipairs(gG2)do
local bXT=nUR.genPrompt(Un3)
if bXT then fvy=math.min(fvy,KXx(SuK,bXT.Position))end
end

local kvl=-math.abs(U0I-36)*1.2
local a2K=-math.abs(Up7-30)*0.5
local jKm=oP5<26 and(26-oP5)*4.5 or 0
local PYq=Gry(SuK-F0F.Position).Unit
local VJZ=zhS and(PYq:Dot(zhS)*18)or 0
local fqE=m4K and(math.max(0,PYq:Dot(m4K))*35)or 0
local Lq3=E1r*2.2+fvy*0.8+kvl+a2K+VJZ-jKm-fqE-(nUR.inPocket(TSS,SuK)and 140 or 0)
s95[#s95+1]={p=SuK,s=Lq3}
end
table.sort(s95,function(bVJ,Sot)return bVJ.s>Sot.s end)
nUR.noPfs=true
local UJT,Q3D
for bxl=1,math.min(10,#s95)do
local wP0=atQ(s95[bxl].p)
if w1l(wP0,F0F.Position,g34,cbu)then
UJT,Q3D=s95[bxl].p,wP0
break
end
end
nUR.noPfs=false
if UJT then return UJT,Q3D end
local dNh=afu(g34.pos)
if dNh then return dNh[2].Position,dNh end
return nil,nil
end
local Tub,H4g,odC=nil,0,nil
local Mjz,GYR=nil,0
local Z1I=math.random()<0.5 and 1 or-1
while NAV and T5U.Autoplay and T5U.PlayMode=="Distractor"do
local GXm,VKg=IFf(),in7()
if not(GXm and VKg and VKg.Health>1)then break end
if l77()or nUR.departureSeconds()or ShP("InElevator")or not r5Y("FloorActive")then break end
if map()then task.wait(0.05)continue end
local W3F=nUR.handNear(GXm.Position,3)
if W3F then
fKt="Avoiding Blot's hand"
GiO()
if nUR.quickAway(W3F.Position)then task.wait(0.25)end
continue
end
local ZXK=os.clock()
local Pg3=l3O()
local V0E=Pg3.chaser or KOW(Pg3)


if not V0E then
for hqE,HxD in ipairs(Pg3.list)do
if not HxD.recalled and not uUH(HxD.m,HxD.p)then
local Mxx=HxD.d<=math.max(19,HxD.p.kill+11)
local dRk=not HxD.busy and HxD.sees and HxD.d<math.max(32,HxD.p.vision)
if(Mxx or dRk)and(not V0E or HxD.d<V0E.d)then
V0E=HxD
end
end
end
end
if V0E then
Mjz,GYR=V0E.m,ZXK
elseif Mjz and ZXK-GYR<2.2 then
for BDV,q4r in ipairs(Pg3.list)do
if q4r.m==Mjz and YyK(q4r)and not q4r.busy and q4r.d<55 then
V0E=q4r
break
end
end
end
if V0E then
if odC~="kite"then
odC,Tub,H4g="kite",nil,0
if V0E.d<22 then nUR.quickAway(V0E.pos)end
end
fKt="Distracting "..V0E.p.name
SLK=("Kiting away from team (%d st)"):format(math.floor(V0E.d))
if V0E.d<math.max(15,V0E.p.kill+8)then
vE1("emergency",0.35)
elseif V0E.d<24 or V0E.speed>S4O+0.5 or V0E.approach>S4O-1 then
vE1("flee",0.35)
end
local hpC=Tub and KXx(Tub,GXm.Position)<14
local BMJ=nUR.stuck>0.25 and ZXK-H4g>0.25
if not Tub or hpC or BMJ or ZXK-H4g>0.5 or not nUR.points then
H4g=ZXK
if hpC or BMJ then nUR.checkPocket(GXm,V0E)end
local z7W,NiY=y1D(GXm,V0E,Pg3.list)
if z7W then
Tub=z7W
u3k(NiY or{{Position=z7W}})
else
Tub=nil
nUR.quickAway(V0E.pos)
end
end

local F9e=nUR.points
local KEN=F9e and F9e[#F9e]and KXx(F9e[#F9e].Position,GXm.Position)or 0
if KEN<5 then
Tub=nil
nUR.quickAway(V0E.pos)
end
else
if odC~="pull"then
odC,Tub,H4g="pull",nil,0
end

local Db3,fIa
local iaB=WdK()
for CxJ,KCK in ipairs(Pg3.list)do
if YyK(KCK)then
local Bnr=120
for prE,vt7 in ipairs(iaB)do
Bnr=math.min(Bnr,KXx(KCK.pos,vt7.pos))
end
local iUM=(KCK.busy and 120 or 0)+(120-Bnr)-KCK.d*0.45
if not fIa or iUM>fIa then Db3,fIa=KCK,iUM end
end
end
if not Db3 then break end
fKt="Pulling "..Db3.p.name
SLK=Db3.busy and"Taking aggro off teammate"or"Drawing Twisted attention"
if Db3.d<24 then vE1("flee",0.3)end
local y7i=nUR.stuck>0.3 and ZXK-H4g>0.25
if y7i then Z1I=-Z1I end
local i0W=Tub and KXx(Tub,GXm.Position)<6
if ZXK-H4g>0.4 or not nUR.points or i0W or y7i then
H4g=ZXK
local THk=Gry(GXm.Position-Db3.pos)
local M36=THk.Magnitude>0.1 and THk.Unit or Vector3.new(1,0,0)
local e6z
if Db3.d>26 then

e6z=Db3.pos+M36*20
else

local CeA=Vector3.new(-M36.Z,0,M36.X)*Z1I
e6z=Db3.pos+M36*20+CeA*14
end
nUR.noPfs=nKX~=nil and nKX.room==ZTa()
local chm=atQ(e6z)
nUR.noPfs=false
if chm and#chm>=2 then
Tub=chm[#chm].Position
u3k(chm)
elseif Db3.d<=26 then
Z1I=-Z1I
Tub=nil
nUR.quickAway(Db3.pos)
else
Tub=e6z
u3k({{Position=e6z}})
end
end
end
task.wait(0.08)
end
GiO()
nUR.fleeing=false
return true
end


local function GyF()
nUR.fleeing=true
local hSy=l3O()
local Uu2=hSy.chaser or KOW(hSy)
local Ja9=IFf()
local GNP=Ja9 and nUR.handNear(Ja9.Position,3)
if GNP then
fKt="Avoiding Blot’s hand"
GiO()
if nUR.quickAway(GNP.Position)then task.wait(0.25)end
nUR.fleeing=false
return
end
if nUR.soloReady and nUR.soloReady()and nUR.soloFlee and nUR.soloFlee()then
nUR.fleeing=false
return
end
if not Uu2 then
for UTK,QRc in ipairs(hSy.list)do
if not QRc.recalled and not QRc.busy and not uUH(QRc.m,QRc.p)and QRc.d<T5U.FleeRange and(not Uu2 or QRc.d<Uu2.d)then Uu2=QRc end
end
end
if Uu2 and(Uu2.chasing or Uu2.sees or Uu2.d<math.max(T5U.FleeRange,35))then
nUR.quickAway(Uu2.pos)
if Uu2.chasing or Uu2.sees then vE1("flee",0.6)end
end
if Ja9 and hSy.recallNear and not KOW(hSy)and not hSy.chaser and not hSy.seen and hSy.recallNear.d<18 and not kyP(Ja9.Position)then
fKt="Clearing recall route"
if nUR.quickAway(hSy.recallNear.pos)then task.wait(0.25)end
nUR.fleeing=false
return
end
local Zjf,eXM=Ac1(hSy.chaser or KOW(hSy)),0
if not Zjf and Uu2 and Ja9 then
local LAO=afu(Uu2.pos)
if LAO then
u3k(LAO)
task.wait(0.25)
else
nUR.quickAway(Uu2.pos)
task.wait(0.2)
end
nUR.fleeing=false
return
end
local GkD,jKo=0,os.clock()
local V1k=os.clock()
while NAV and T5U.Autoplay and Zjf do
local rT7=IFf()
if not rT7 then break end
if map()then task.wait(0.05)continue end
local nAp=l3O()
local BpF=nAp.chaser or KOW(nAp)
local ZPD,uD7=nAp.seen,BpF~=nil
if nUR.handNear(rT7.Position,3)then break end
if nAp.recalling and not ZPD and not uD7 and not kyP(rT7.Position)then
if nAp.recallNear.d<18 then
fKt="Clearing recall route"
GiO()
if nUR.quickAway(nAp.recallNear.pos)then task.wait(0.25)end
nUR.fleeing=false
return
elseif not Ha9()then break end
end


if l77()and(not BpF or BpF.d>18 or os.clock()-jKo>2)then break end
if ZPD or uD7 then V1k=os.clock()end
local VW1=KXx(Zjf,rT7.Position)<4
if VW1 then
nUR.recentFlee=nUR.recentFlee or{}
table.insert(nUR.recentFlee,1,{p=rT7.Position,t=os.clock()})
while#nUR.recentFlee>5 do table.remove(nUR.recentFlee)end
end
fKt=(VW1 and not ZPD and not uD7)and"Hiding"or(uD7 and"Escaping "..BpF.p.name or"Evading")
if uD7 or(ZPD and nAp.nearest<40)then vE1("flee",0.3)end

local ox3=0
for Xxw,FlO in ipairs(nAp.list)do
if not uUH(FlO.m,FlO.p)and FlO.d<65 then
ox3=math.max(ox3,nUR.empoweredTier(FlO.m))
end
end
local n0v=1.2+ox3*0.45+(nUR.isIced()and 0.4 or 0)
local orm=os.clock()-V1k
local pl0=nAp.nearest
if not uD7 and not ZPD and not kyP(rT7.Position)and(pl0>T5U.FleeRange or orm>n0v)then
GkD+=0.08
if GkD>0.8 and orm>n0v then break end
else
GkD=0
end
if not uD7 and not ZPD and orm>n0v and not Ha9()then break end
local jUl=nUR.handNear(Zjf,1)or SHY(Zjf,1.05)~=nil or A5O(Zjf)<(nUR.isIced()and 22 or 16)or MTx(Zjf)<20
if VW1 and not ZPD and not uD7 and not jUl and orm<n0v then
GiO()
else


local ZH5=uD7 and nUR.jukeAt and os.clock()-nUR.jukeAt<3
local luO=os.clock()-eXM
local XpS=nUR.stuck>0.25 and luO>0.25
if luO>(ZH5 and 0.4 or 0.6)or not nUR.points or XpS then
eXM=os.clock()


local pOA=uD7 and KXx(Zjf,rT7.Position)<(ZH5 and 7 or 14)
if BpF and(pOA or XpS or VW1)then nUR.checkPocket(rT7,BpF)end
if jUl or VW1 or pOA or XpS then
if BpF and BpF.p.kind=="ranged"and BpF.d<34 then
nUR.jukeSpot=nil
end
Zjf=Ac1(BpF)or Zjf
end
local cnA=(nUR.plannedGoal==Zjf and nUR.plannedPath)or atQ(Zjf)
nUR.plannedGoal,nUR.plannedPath=nil,nil
if cnA and BpF and BpF.d<30 and#cnA>=2 then

local H8Q=Gry(cnA[math.min(#cnA,2)].Position-rT7.Position)
local wQL=Gry(BpF.pos-rT7.Position)
if H8Q.Magnitude>1 and wQL.Magnitude>0.5 and H8Q.Unit:Dot(wQL.Unit)>0.3 then
local pnf=afu(BpF.pos)
if pnf then cnA,Zjf=pnf,pnf[2].Position end
end
end
if cnA then u3k(cnA)else Zjf=Ac1(BpF)or Zjf end
end
end

local cmE
for wxx,LIN in ipairs(nAp.list)do
if not LIN.recalled and not uUH(LIN.m,LIN.p)and(not cmE or LIN.d<cmE.d)then cmE=LIN end
end
cmE=BpF or cmE
if cmE and cmE.d<(BpF and 35 or 20)then
local jrU=nUR.points
local hJh=jrU and jrU[#jrU]and KXx(jrU[#jrU].Position,rT7.Position)or 0
if hJh<4 then
local zeM=afu(cmE.pos)
if zeM then u3k(zeM)nUR.emergency=(nUR.emergency or 0)+1 end
end
end
task.wait(0.08)
end
nUR.fleeing=false
GiO()
end



do
local cGp={}
function TQT.logReport(rEM,DK2)
if not T5U.RecordDiagnostics or type(isfile)~="function"then return end
pcall(function()
if not isfile(rEM)then cGp[rEM]=0 end
if cGp[rEM]==nil then cGp[rEM]=#readfile(rEM)end
local EJu=cGp[rEM]
if EJu==false then return end
if EJu+#DK2>4*1024*1024 then
cGp[rEM]=false
warn("[Vee's Controller] Log full: "..rEM..". Move it to start a new log.")
return
end
if EJu==0 then writefile(rEM,DK2)else appendfile(rEM,DK2)end
cGp[rEM]=EJu+#DK2
end)
end
end


TQT.spawn(function()
local Exq,UG5,LaQ,bDp={},nil,nil,nil


local hj2,fjN,TeH={},nil,os.clock()

nUR.focused=true
pcall(function()
local KCM=game:GetService("UserInputService")
mwz(KCM.WindowFocusReleased:Connect(function()nUR.focused=false end))
mwz(KCM.WindowFocused:Connect(function()nUR.focused=true end))
end)
local VCI=0
local SAG,nEw
while NAV do
pcall(function()
local X9Z,rch=in7(),IFf()
if Vh6()~=bDp then
bDp,UG5,LaQ=Vh6(),nil,nil
table.clear(Exq)
VCI=0
end
if not(X9Z and rch)then UG5,SAG=nil,nil return end
local A2o=UG5
local V5g=UG5 and X9Z.Health<UG5 and X9Z.Health>=0 and UG5<=20
UG5=X9Z.Health
if V5g then qgB("Hit",("%d hearts left"):format(X9Z.Health),"Threat")end
local SKs=(T5U.Autoplay or T5U.RecordDiagnostics)and l3O()
if V5g then
nEw=TQT.generation
SAG=nil
TQT.react("hurt","Ouch. Cut to commercial!")
elseif not T5U.Autoplay or X9Z.Health<=0 then
SAG,nEw=nil,nil
elseif nEw==TQT.generation then
if not SKs.chaser or SKs.chaseD>SKs.chaser.p.kill+15 then nEw=nil end
else
local rab,mze=SKs.chaser,os.clock()
if SAG and(SAG.version~=TQT.generation or mze-SAG.at>8)then SAG=nil end
if rab and SKs.chaseD<rab.p.kill+6 then
SAG={at=mze,version=TQT.generation,distance=rab.p.kill+15}
elseif SAG and SKs.nearest>SAG.distance then
SAG=nil
TQT.react("startled","That was WAY too close!")
end
end
if not T5U.RecordDiagnostics then
table.clear(hj2)
table.clear(Exq)
LaQ,fjN,nUR.travelFailure=nil,nil,nil
return
end
local Xa2={}
for CUK,K1H in ipairs(SKs.list)do
Xa2[#Xa2+1]=("%s d=%d v=%.0f ap=%.1f%s%s"):format(K1H.p.name,K1H.d,K1H.speed,K1H.approach or 0,K1H.chasing and" CHASE"or"",K1H.sees and" SEES"or"")..(K1H.busy and" BUSY"or"")
end
local ZTi,WWO=os.clock(),rch.Position
for I5a,Qco in ipairs(nUR.handZones())do
Xa2[#Xa2+1]=("Hand d=%.1f keepout=%.1f"):format(KXx(WWO,Qco.pos),Qco.radius)
end
local Zkh=(LaQ and ZTi>LaQ[1])and KXx(WWO,LaQ[2])/(ZTi-LaQ[1])or 0
LaQ={ZTi,WWO}
local GHt=nUR.points and#nUR.points or 0
local bel=nUR.points and nUR.points[#nUR.points]and KXx(nUR.points[#nUR.points].Position,WWO)or-1
Exq[#Exq+1]=("%.1f pos=%d,%d hp=%d st=%d sprint=%s(%s) status=%s machine=%s mv=%.1f nav=%d/%d goal=%.0f stuck=%.1f mhz=%d fd=%s em=%d sec=%s lw=%d fps=%s | %s"):format(ZTi,WWO.X,WWO.Z,X9Z.Health,ShP("CurrentStamina")or-1,
tostring(Wmi.on),Wmi.reason,fKt,tostring(wLs()),Zkh,nUR.i or 0,GHt,bel,nUR.stuck or 0,DLL,tostring(nUR.fleeDbg).."/"..tostring(nUR.fleeMs or 0).."ms",nUR.emergency or 0,tostring(nUR.sector),nKX and nKX.learned or 0,tostring(UAN and UAN.cap),table.concat(Xa2,"; "))
if#Exq>40 then table.remove(Exq,1)end

if Ezi and Zkh<1 then VCI=(VCI or 0)+0.2 else VCI=0 end
if VCI>=0.6 and VCI<0.8 then
local rKO,PW7=Vh6(),{}
PW7[#PW7+1]=("ws=%.1f ps=%s anch=%s md=%.2f rekeys=%d sec=%s focus=%s"):format(X9Z.WalkSpeed,tostring(X9Z.PlatformStand),tostring(rch.Anchored),
X9Z.MoveDirection.Magnitude,nUR.rekeys or 0,tostring(nUR.sector),tostring(nUR.focused))
for D2U,clz in pairs(rKO and rKO:GetAttributes()or{})do
local rke=D2U:lower()
if rke:find("dessa")or rke:find("grab")or rke:find("stun")or rke:find("freez")or rke:find("slow")or rke:find("daze")or rke:find("caught")or rke:find("cage")or rke:find("lock")then
PW7[#PW7+1]=D2U.."="..tostring(clz)
end
end
hj2[#hj2+1]=("%.1f FROZE %s"):format(ZTi,table.concat(PW7," "))
end
if nUR.travelFailure then
hj2[#hj2+1]=("%.1f Solo Auto · %s"):format(ZTi,nUR.travelFailure)
nUR.travelFailure=nil
end
local xFY=fKt.."|"..SLK
if xFY~=fjN then
fjN=xFY
hj2[#hj2+1]=("%.1f f%s pos=%d,%d hp=%d st=%d [%s] %s | %s"):format(ZTi,tostring(r5Y("Floor")),WWO.X,WWO.Z,X9Z.Health,
ShP("CurrentStamina")or-1,Wmi.reason,fKt,SLK)
end
if#hj2>0 and ZTi-TeH>3 then
TeH=ZTi
local u9y=table.concat(hj2,"\n").."\n"
hj2={}
pcall(function()
if not nUR.traceSize then nUR.traceSize=(isfile and isfile("dandy_trace.log"))and#readfile("dandy_trace.log")or 0 end
if appendfile and nUR.traceSize>0 and nUR.traceSize<400000 then
appendfile("dandy_trace.log",u9y)
nUR.traceSize+=#u9y
else
writefile("dandy_trace.log",u9y)
nUR.traceSize=#u9y
end
end)
end


local bi8=SKs.chaser
if bi8 and SKs.chaseD<bi8.p.kill+6 and ZTi-(nUR.closeAt or-99)>15 then nUR.closeAt,nUR.closeWho=ZTi,bi8.p.name end
if nUR.closeAt and not nUR.closeDone and ZTi-nUR.closeAt>2 then
nUR.closeDone=nUR.closeAt
local cxz=("==== CLOSE floor %s %s hp %d\n%s\n"):format(tostring(r5Y("Floor")),tostring(nUR.closeWho),X9Z.Health,table.concat(Exq,"\n"))
TQT.logReport("dandy_hits.log",cxz)
end
if nUR.closeDone and nUR.closeDone~=nUR.closeAt then nUR.closeDone=nil end


if bi8 then nUR.chaseFrom=nUR.chaseFrom or ZTi else nUR.chaseFrom,nUR.chaseDump=nil,nil end
if nUR.chaseFrom and ZTi-(nUR.chaseDump or nUR.chaseFrom)>=8 then
nUR.chaseDump=ZTi
local sxb=("==== CHASE floor %s %s %ds in\n%s\n"):format(tostring(r5Y("Floor")),bi8.p.name,ZTi-nUR.chaseFrom,table.concat(Exq,"\n"))
TQT.logReport("dandy_hits.log",sxb)
end

if V5g then
local r7w=("==== HIT floor %s hp %d->%d\n%s\n"):format(tostring(r5Y("Floor")),A2o,X9Z.Health,table.concat(Exq,"\n"))
TQT.logReport("dandy_hits.log",r7w)
end
end)
task.wait(0.2)
end
end)









local function sSF(Vlk)
local kgb=LIM:FindFirstChildOfClass("PlayerGui")
return kgb and kgb:FindFirstChild(Vlk)
end
local function MUJ()
local RAC=sSF("ScreenGui")
return RAC and RAC:FindFirstChild("Menu")
end
local MKR={barFired=false,barCur=nil,barAt=nil,
circFired=false,circLast=nil,circV=0,tapAt=0,
fishLastY=nil,fishV=0,jumpAt=0,result=""}
O2R="HUD"
pcall(function()
local xbg=require(EEC.SharedUtils.HudPort)
if type(xbg.get)~="function"then return end
local function i2S(E80)
local TZb,bRY=pcall(xbg.get,E80)
if TZb then return bRY end
return nil
end
MKR.hud,MKR.stopHud=i2S("Skillchecks"),i2S("StopGenerator")
end)
if not NAV then return end
local function WmU(Yn5,G8I)
if type(Yn5)~="table"or type(Yn5.get)~="function"then return nil end
local M0G,Ekq=pcall(Yn5.get,Yn5,G8I)
if M0G then return Ekq end
return nil
end
local function Wjs()
local ZCs=WmU(MKR.hud,"horizontal")
return type(ZCs)=="table"and ZCs.sweepAt and ZCs or nil
end


local IYW
do
local krr=oIa()
IYW=function(g3Z,xHb)
local Rbb=krr[g3Z]
local vCV=Rbb and Rbb[xHb]
if vCV and vCV.Parent and vCV:IsDescendantOf(g3Z)then return vCV end
vCV=g3Z:FindFirstChild(xHb,true)
if vCV then
Rbb=Rbb or{}
Rbb[xHb]=vCV
krr[g3Z]=Rbb
end
return vCV
end
end
function MKR.visible(qv5)
if not qv5 then return false end
local SYM=qv5
while SYM do
if SYM:IsA("GuiObject")and not SYM.Visible then return false end
if SYM:IsA("LayerCollector")then return SYM.Enabled end
SYM=SYM.Parent
end
return false
end
local function EQY()
local Qxz=sSF("CircleSkillCheckGui")
local ZFT=Qxz and IYW(Qxz,"SkillCheckFrame")
local a4z=ZFT and ZFT.Visible and ZFT:FindFirstChild("Container")
if not a4z then return nil end
local p0X,hVO,yZu=a4z:FindFirstChild("ShrinkingCircle"),a4z:FindFirstChild("YellowCircle"),a4z:FindFirstChild("CenterHole")
if p0X and hVO and yZu and MKR.visible(p0X)then return p0X,hVO,yZu,a4z:FindFirstChild("GreyCircle")end
end
local function XUQ()
local kMh=sSF("TreadmillTapSkillCheckGui")
local Sjx=kMh and IYW(kMh,"TapSkillCheckFrame")
return MKR.visible(Sjx)and Sjx or nil
end
local Rgv
do
local BtO,v7K
Rgv=function()
local UJz=LIM:FindFirstChildOfClass("PlayerGui")
if v7K and v7K.Parent and BtO.Parent==UJz and BtO:GetAttribute("BarnabyArcadeSession")~=nil
and v7K:IsDescendantOf(BtO)and MKR.visible(v7K)then
return v7K
end
BtO,v7K=nil,nil



for pgf,KAc in ipairs(UJz and UJz:GetChildren()or{})do
if KAc:GetAttribute("BarnabyArcadeSession")~=nil and(not KAc:IsA("LayerCollector")or KAc.Enabled)then
for mXv,SZb in ipairs(KAc:GetDescendants())do
if SZb:IsA("WorldModel")and MKR.visible(SZb)then
for SFT,uUC in ipairs(SZb:GetChildren())do
if uUC:IsA("BasePart")and math.abs(uUC.Position.X+13.5)<2 and uUC.Size.Magnitude<2 then
BtO,v7K=KAc,SZb
return SZb
end
end
end
end
end
end
end
end


local function Sqg()
local RJZ=sSF("StealthLockGui")
if not RJZ then return nil end
local MPw,ZJg=IYW(RJZ,"Key"),IYW(RJZ,"Pointer")
local AdO=MPw and IYW(MPw,"Tooth")
if MPw and ZJg and AdO and MKR.visible(ZJg)and MKR.visible(AdO)then return AdO,ZJg end
end
local function QfX()
return Wjs()~=nil or EQY()~=nil or XUQ()~=nil or Sqg()~=nil
end

local function ubJ(Vzj)
local jBJ=Wjs()
if jBJ~=MKR.barCur then MKR.barCur,MKR.barFired,MKR.barAt=jBJ,false,nil end
if not jBJ or MKR.barFired then return end
if not MKR.barAt then
local SzZ,V1m=tonumber(jBJ.requiredStart),tonumber(jBJ.requiredSize)
local NOQ,V1o=tonumber(jBJ.goldStart),tonumber(jBJ.goldSize)
local eNK=(T5U.PlayMode=="AbsoluteGrind")and 100 or T5U.GoldRate
local mGr
if NOQ and V1o and math.random(100)<=eNK then
mGr=NOQ+V1o*(0.42+math.random()*0.16)
elseif SzZ and V1m then

local dav=0.08+math.random()*0.17
mGr=SzZ+V1m*(math.random()<0.5 and dav or 1-dav)
end
if not mGr then return end
MKR.barAt=jBJ.sweepAt+mGr*(tonumber(jBJ.sweepDuration)or 2)
end


local xiT=math.clamp(Vzj,1/240,0.25)
if os.clock()+xiT>=MKR.barAt-xiT*0.5 then
MKR.barFired=true
QNz()
end
end

local function Zc0(Hp0)
local whY,HAF,h9Q,TF4=EQY()
if not whY then MKR.circFired,MKR.circLast,MKR.circGood=false,nil,nil return end
local zEX=whY.Size.X.Offset/2
local kjo,XBN=HAF.Size.X.Offset/2,h9Q.Size.X.Offset/2
if MKR.circLast and zEX>MKR.circLast+15 then MKR.circFired,MKR.circGood=false,nil end
local n1t=(T5U.PlayMode=="AbsoluteGrind")and 100 or T5U.GoldRate
if MKR.circGood==nil then MKR.circGood=TF4~=nil and math.random(100)>n1t end
if MKR.circLast and zEX<MKR.circLast and Hp0>0 then MKR.circV=MKR.circV*0.5+((MKR.circLast-zEX)/Hp0)*0.5 end
MKR.circLast=zEX
if MKR.circFired or zEX<=0 then return end

local hXe=(kjo+XBN-3)/2+0.5
if MKR.circGood and TF4 then

local YDV=TF4.Size.X.Offset/2
if YDV>kjo+4 then hXe=(kjo+YDV)/2 end
end
local GCN=math.clamp(Hp0,1/240,0.25)

if zEX-MKR.circV*GCN<=hXe or(zEX<=kjo and zEX-MKR.circV*GCN*2<XBN-3)then
MKR.circFired=true
QNz()
end
end

local function TPV(ykL)
local bLo,I6w=Sqg()
if not bLo then MKR.lockX=nil return end
local SoX=bLo.AbsolutePosition.X+bLo.AbsoluteSize.X/2
local unA=I6w.AbsolutePosition.X+I6w.AbsoluteSize.X/2
local wGx=os.clock()
if MKR.lockX and ykL>0 then
local ybY=(SoX-MKR.lockX)/ykL

MKR.lockV=(MKR.lockV and(ybY>0)==(MKR.lockV>0))and MKR.lockV*0.5+ybY*0.5 or ybY
end
MKR.lockX=SoX
local NWm=MKR.lockV
if not NWm or math.abs(NWm)<20 or wGx-(MKR.lockAt or 0)<0.15 then return end
local JbK=unA-SoX
local jtj=math.clamp(ykL,1/240,0.25)

local tCd=JbK/NWm
if(tCd>=0 and tCd<=jtj*1.5)or math.abs(JbK)<=2 then
MKR.lockAt=wGx
QNz()
end
end

local function WQo()
if not XUQ()then return false end
if os.clock()-MKR.tapAt>0.07+math.random()*0.03 then
MKR.tapAt=os.clock()
QNz()
end
return true
end



local function kGY()
local H3Q=Vh6()
if H3Q and(H3Q:GetAttribute("TreadmillMode")or H3Q:GetAttribute("TreadmillForceMovement"))then return true end
local RJY=H3Q and H3Q:FindFirstChild("Decoding")
local cg6=RJY and RJY.Value
local KHg=typeof(cg6)=="Instance"and cg6:GetAttribute("MinigameType")
return type(KHg)=="string"and KHg:lower():find("treadmill")~=nil
end










local xt9,oQ2=-13.5,0.4
local function AcT(bA1,q6v,v6M,WgK,thX,UEN,jyE)

local Dpz=math.clamp(jyE or 1/60,1/120,1/20)
local rmj,CvR,eou=0,UEN and 1 or-1,UEN and 0 or-9
local QSD=3600/(2*v6M)
while rmj<0.75 do
rmj+=Dpz
if CvR==0 then q6v=math.max(math.max(q6v,0)+48,60)CvR=-1
elseif CvR>0 then CvR-=1 end
q6v=math.max(-120,q6v-v6M*Dpz)
bA1+=q6v*Dpz
if bA1>14.6 or bA1<-14.6 then return rmj end
local b5M=thX*rmj
local R2j,MzM,eOx
for NWq,Jvu in ipairs(WgK)do
local Nmz=Jvu[1]-b5M
if math.abs(Nmz-xt9)<Jvu[4]/2+oQ2 and(bA1-oQ2<Jvu[2]or bA1+oQ2>Jvu[3])then return rmj end
if Nmz+Jvu[4]/2>xt9-oQ2 and(not R2j or Nmz<R2j)then R2j,MzM,eOx=Nmz,Jvu[2],Jvu[3]end
end
local q4e=MzM and math.max(eOx-0.4-QSD,MzM+0.6)or-6
if CvR<0 and rmj-eou>0.1 and q6v<=2 and bA1<=q4e then CvR,eou=1,rmj end
end
return 99
end
local function VvP(BnW)
local w7Y=Rgv()
if not w7Y then MKR.fishLastY=nil return false end
local vvp,cQW=nil,{}
for W1t,Wv1 in ipairs(w7Y:GetChildren())do
if Wv1:IsA("Model")and Wv1.Name=="ObstacleSet"then
local owb={}
for FNV,OAa in ipairs(Wv1:GetChildren())do
if OAa:IsA("BasePart")and OAa.CanQuery then owb[#owb+1]=OAa end
end
if#owb>=2 then
table.sort(owb,function(dIi,NMH)return dIi.Position.Y>NMH.Position.Y end)
local T6E,ozd=owb[1],owb[#owb]
cQW[#cQW+1]={T6E.Position.X,ozd.Position.Y+ozd.Size.Y/2,T6E.Position.Y-T6E.Size.Y/2,T6E.Size.X,Wv1}
end
elseif Wv1:IsA("BasePart")and math.abs(Wv1.Position.X-xt9)<2 and Wv1.Size.Magnitude<2 then
vvp=Wv1
end
end
if not vvp then return true end
local rPB,nx8=vvp.Position.Y,os.clock()
if MKR.fishLastY and BnW>0 then
local EZD=(rPB-MKR.fishLastY)/BnW

if nx8-MKR.jumpAt>0.2 and MKR.fishPrevV and BnW<0.1 then
local Nem=(MKR.fishPrevV-EZD)/BnW
if Nem>40 and Nem<500 then MKR.fishA=(MKR.fishA or 225)*0.8+Nem*0.2 end
end
MKR.fishPrevV,MKR.fishV=EZD,EZD
end
MKR.fishLastY=rPB

MKR.obsX=MKR.obsX or oIa()
for GtH,Kte in ipairs(cQW)do
local gXr=MKR.obsX[Kte[5]]
if gXr and BnW>0 and gXr>Kte[1]then
local rY3=(gXr-Kte[1])/BnW
if rY3>3 and rY3<60 then MKR.obsSpeed=(MKR.obsSpeed or 13)*0.8+rY3*0.2 end
end
MKR.obsX[Kte[5]]=Kte[1]
end

local G5O={}
for zW2,SNj in ipairs(cQW)do
if SNj[1]+SNj[4]/2>xt9-3 then G5O[#G5O+1]=SNj end
end
table.sort(G5O,function(Sxm,piB)return Sxm[1]<piB[1]end)
while#G5O>4 do table.remove(G5O)end
if nx8-MKR.jumpAt<0.07 then return true end
local PNA,G03,JJZ=MKR.fishA or 225,MKR.fishV or 0,MKR.obsSpeed or 13
local EaH=AcT(rPB,G03,PNA,G5O,JJZ,false,BnW)
if EaH<99 and AcT(rPB,G03,PNA,G5O,JJZ,true,BnW)>EaH then
MKR.jumpAt=nx8
QNz()
end
return true
end

do
local ugb=os.clock()
mwz(ZQ8.RenderStepped:Connect(function()
local C4v=os.clock()
local zLK=C4v-ugb
ugb=C4v
if not NAV or game:GetService("UserInputService"):GetFocusedTextBox()then return end
if T5U.AutoSkillCheck then
pcall(ubJ,zLK)
pcall(Zc0,zLK)
pcall(TPV,zLK)
end
if T5U.AutoTreadmill then
pcall(WQo)
if kGY()then vE1("treadmill",0.3)end
end
if T5U.AutoBarnaby then pcall(VvP,zLK)end
end))
end


local function frx()
O2R="planner"

local function I6o()
local VMe=ZTa()
local TZI=VMe and VMe:FindFirstChild("Generators")
return TZI and TZI:GetChildren()or{}
end
local function T5N(lWk,Pti)
local itC=lWk:FindFirstChild("Stats")
local lYl=itC and itC:FindFirstChild(Pti)
if not lYl then return nil end
if Pti=="Completed"then
if lYl:IsA("BoolValue")then return lYl.Value end
return nil
end
if Pti=="ActivePlayer"then return lYl:IsA("ObjectValue")and lYl.Value or nil end
if lYl:IsA("NumberValue")or lYl:IsA("IntValue")then
local kl8=lYl.Value
if type(kl8)=="number"and math.abs(kl8)<math.huge then return kl8 end
end
return nil
end
local function amy(a4n)
local q1L=a4n:FindFirstChild("Prompt")
return q1L and q1L:IsA("BasePart")and q1L or nil
end
nUR.genPrompt=amy

local function CWd(emw)
local kFE=IFf()
local z0O,dLn,ToQ
for U9P,Toc in ipairs(emw:GetChildren())do
if Toc:IsA("BasePart")and Toc.Name:match("^Prompt%d*$")then
local uNi=Toc:FindFirstChildWhichIsA("ProximityPrompt",true)
if uNi and uNi.Enabled then
local FnK=kFE and KXx(Toc.Position,kFE.Position)or 0
if not ToQ or FnK<ToQ then z0O,dLn,ToQ=Toc,uNi,FnK end
end
end
end
return z0O,dLn
end
local function STv(Lel)
local fCR=Lel and Lel:FindFirstChild("Stats")
local function hV7(REE)
local bos=fCR and fCR:FindFirstChild(REE)
return bos and bos.Value or 0
end
local VDF=hV7("DecodeSpeedModifier")
return hV7("DecodeSpeed")*(VDF>0 and VDF or 1)+hV7("SkillCheckValue")*0.1
end
local function CLL(as3)
for jHb,qIt in ipairs(I6o())do
if T5N(qIt,"ActivePlayer")==as3 and not T5N(qIt,"Completed")then return qIt end
end
end

local function Hb3(NEc)
if not T5U.Yield then return false end
local lML=amy(NEc)
if not lML then return false end
local pWp=tostring(NEc:GetAttribute("MinigameType")or""):lower():find("treadmill",1,true)
local function uW4(iga)
if not pWp then return STv(iga)end
local bIy=iga and iga:FindFirstChild("Stats")
local zJN=bIy and bIy:FindFirstChild("RunSpeed")
local s6U=bIy and bIy:FindFirstChild("RunSpeedModifier")
return zJN and zJN.Value*(s6U and s6U.Value or 1)or 0
end
local H0w=uW4(Vh6())
for w9J,LbT in ipairs(rih())do
local eC9=grN:GetPlayerFromCharacter(LbT)
local Wyj=LbT:FindFirstChildOfClass("Humanoid")
if eC9 and eC9~=LIM and Wyj and Wyj.Health>0 and uW4(LbT)>H0w
and KXx(LbT:GetPivot().Position,lML.Position)<T5U.YieldRange then
local jdR=CLL(LbT)
if not jdR or jdR==NEc then return true end
end
end
return false
end
local function GbC(kcw)
local BJ6=T5N(kcw,"ActivePlayer")

if BJ6~=nil and BJ6~=Vh6()and not kcw:FindFirstChild("Prompt2")then return true end
return Hb3(kcw)
end
local function Qns(LER)
local IZe=Vh6()
if not IZe or not LER then return false end
local Boa=IZe:FindFirstChild("Decoding")
return(Boa and Boa.Value==LER)or T5N(LER,"ActivePlayer")==IZe
end


Hgi=function()
if not wLs()then return true end



local aGe=os.clock()+6
local sxh=TQT.generation
while NAV and T5U.Autoplay and sxh==TQT.generation and wLs()and os.clock()<aGe do
local X35=os.clock()+1.5
while QfX()and os.clock()<X35 do task.wait(0.03)end
if not NAV or not T5U.Autoplay or sxh~=TQT.generation or not wLs()then break end
local Yjy=MUJ()
local zZz=Yjy and Yjy:FindFirstChild("StopGenerator")


local Vmg=WmU(MKR.stopHud,"shown")
if zZz and zZz.Visible then hXQ(zZz)
elseif Vmg~=false then RbS(HgB.GeneratorStop,0.06)end
task.wait(0.3)
end
return not wLs()
end

local vF5=oIa()


local function nHi(YhJ)
local S6E,Dcl=0,nil
if nUR.handNear(YhJ,1)then S6E=600 end

for Nkc,yUm in ipairs(I6o())do
local w6q=tonumber(yUm:GetAttribute("DessaAlarmAt"))
local W90=yUm:FindFirstChild("Prompt")
if w6q and W90 and workspace:GetServerTimeNow()-w6q<20 and KXx(W90.Position,YhJ)<20 then S6E=math.max(S6E,650)end
end
for Iau,o1J in ipairs(l3O().list)do
local TvL=o1J.p
local hbd=KXx(o1J.pos,YhJ)
if TvL.zone and hbd<TvL.zone+12 then return 900,o1J end
if TvL.kind=="camper"and hbd<30 then return 700,o1J end
if not uUH(o1J.m,TvL)then
local Lca=T5U.GenAvoidRange*(T5U.PlayMode=="Survivalist"and 1.25 or 1)
local Aya=hbd
if nUR.thinkDepth()>=2 then
local F0d=nUR.predictPos(o1J,nUR.thinkHorizon())
Aya=math.min(hbd,KXx(F0d,YhJ))
end
if TvL.lethal and Aya<(o1J.busy and 20 or math.max(Lca,50))then return 900,o1J end
local lGd=Lca*(TvL.vision/60)
local DzT=Aya<lGd and(lGd-Aya)/lGd*400 or 0
if o1J.busy then DzT*=0.15 end
if(o1J.chasing or o1J.sees)and not o1J.busy and Aya<lGd+15 then DzT=math.max(DzT,300)end
if DzT>S6E then S6E,Dcl=DzT,o1J end
end
end
return S6E,Dcl
end

local GDS=oIa()
local function ywV(jro,ciA)
local clE=GDS[jro]
if clE and os.clock()-clE.at<4 then return clE.len end
local EM9=IFf()
local x2J=EM9 and KXx(ciA,EM9.Position)or math.huge


local tcQ
if EM9 and nUR.thinkDepth()>=2 and nKX and nKX.room==ZTa()then
local xzS=nUR.noPfs
nUR.noPfs=true
tcQ=Uxj(ciA)
nUR.noPfs=xzS
end
if tcQ then
x2J=0
local ACU=EM9.Position
for i5f,hkp in ipairs(tcQ)do x2J+=KXx(ACU,hkp.Position)ACU=hkp.Position end
x2J+=KXx(ACU,ciA)
else
x2J*=1.35
end
GDS[jro]={at=os.clock(),len=x2J}
return x2J
end



local function mPL(hvy)
local N0S,VyL=T5N(hvy,"CurrentAmount"),T5N(hvy,"RequiredAmount")
return(N0S and VyL and VyL>0)and N0S/VyL or 0
end
local function bdH()
local FEF=workspace:FindFirstChild("Elevators")
local qRa=FEF and FEF:FindFirstChild("Elevator")
local Q0M=qRa and qRa:FindFirstChild("Base")
if not Q0M then return nil end
local His,Xgv=nil,100
for pxK,VRv in ipairs(I6o())do
local som=amy(VRv)
if som and T5N(VRv,"Completed")==false then
local hgH=KXx(som.Position,Q0M.Position)
if hgH<Xgv then His,Xgv=VRv,hgH end
end
end
return His
end
local function kGZ()
return(r5Y("RequiredGenerators")or 0)-(r5Y("GeneratorsCompleted")or 0)
end
local function cy1(YRY)
local T8z,uNm={},os.clock()
for wgJ,Ho5 in ipairs(I6o())do
if T5N(Ho5,"Completed")==false and select(2,CWd(Ho5))~=nil and(YRY or uNm>(vF5[Ho5]or 0))and not GbC(Ho5)then
T8z[#T8z+1]=Ho5
end
end
return T8z
end
nUR.openGenerators=cy1

function nUR.machineStyle()
local z64=nUR.toonStyle()
local MLt=math.max(1,Wmi.runSpeed())
local OdI=math.clamp((tonumber(ShP("CurrentStamina"))or 100)/150,0,1)
local IZG=STv(Vh6())
local OWm=math.clamp(24/MLt,0.65,1.65)
local l3v=workspace:FindFirstChild("Elevators")
local s8a=l3v and l3v:FindFirstChild("Elevator")
local VWe=s8a and s8a:FindFirstChild("Base")
local Mx8=VWe and VWe.Position
local qoP=z64.wide or(z64.blackout and r5Y("BlackOut"))or(z64.lowHeart and in7()and in7().Health<=2)
local Gf0=WdK()
local Vgs=#Gf0
local l2v=dTM(Vh6())*(z64.quiet and 1.35 or 1)
return function(JFf,ZJs,X9a,BCw,VZl,mdL)
local whn={route=X9a*OWm,threat=BCw*l2v,crowd=mdL<25 and 600 or 0}
local LXG=z64.fresh or 0
if z64.groupWork and Vgs==0 then LXG*=0.45 end
whn.progress=(LXG-60)*VZl-(z64.untouched and VZl==0 and 32 or 0)
if Mx8 then
local YTY=math.min(KXx(Mx8,ZJs),180)
whn.home=YTY*(z64.home or 0)
if qoP and Vgs>0 and OdI>0.4 then whn.range=-YTY*0.22 end
end
if z64.reach then
for ZAG,XT6 in ipairs(Gf0)do
if KXx(ZJs,XT6.pos)<=z64.reach then whn.support=-26;break end
end
end
local epI=tostring(JFf:GetAttribute("MinigameType")or""):lower()
if epI:find("treadmill",1,true)then
whn.fit=math.clamp((IZG-1)*32+(24-MLt)*3+(0.5-OdI)*35,-55,55)
-(z64.runner and 24 or 0)
else
whn.fit=-math.clamp(IZG-1,-1,1)*24*(1-VZl)
end
local jiH=0
for CCI,BZM in pairs(whn)do jiH+=BZM end
return jiH,whn
end,z64
end

function nUR.machineReason(W7V,lzj)
if not lzj then return"Only available machine"end
local GNF,Qbs="Equally ranked machines",0
for c0E,MHS in ipairs({
{"route","Shorter route"},{"threat","Less Twisted exposure"},{"crowd","Less crowded"},
{"progress",W7V.progress<0 and"Progress advantage"or"Fresh machine bonus"},
{"home","Closer to elevator"},{"range","Covers more of the floor"},
{"support","In support range"},{"fit","Better fit for Toon stats"},
{"reserve","Saving elevator machine"},
})do
local Vn6=(lzj[MHS[1]]or 0)-(W7V[MHS[1]]or 0)
if Vn6>Qbs then GNF,Qbs=MHS[2],Vn6 end
end
return GNF
end
local function fqY()
local jdm=IFf()
if not jdm then return nil end
local Fim,QnE,rCi,sRu=nil,math.huge,0,nil


local VgF=cy1()
if#VgF==0 then VgF=cy1(true)end
local hBO=nUR.soloReady()
local xir=T5U.PlayMode=="Survivalist"and 180 or 300
local mCY=not hBO and bdH()or nil
local E8i,R3v=nUR.machineStyle()
local U9h,MXz,Hbp=nil,nil,math.huge
for nX5,wzi in ipairs(VgF)do
local XPN=amy(wzi)
if not XPN then continue end
local e1E=XPN.Position
local ljV,k46=nHi(e1E)
local QCt,toi=T5N(wzi,"CurrentAmount"),T5N(wzi,"RequiredAmount")
local tKQ=(QCt and toi and toi>0)and QCt/toi or 0
local lcU,vKy=E8i(wzi,e1E,ywV(wzi,e1E),ljV,tKQ,MTx(e1E))
if mCY and wzi==mCY and kGZ()>1 and nUR.finishElev~=wzi then
vKy.reserve=R3v.prime and 0 or 400
lcU=tKQ>=0.5 and math.huge or lcU+vKy.reserve
end
if ljV>=xir then lcU+=10000;vKy.threat+=10000 end
if lcU<QnE then
Hbp,MXz=QnE,U9h
Fim,QnE,rCi,sRu,U9h=wzi,lcU,ljV,k46,vKy
elseif lcU<Hbp then
Hbp,MXz=lcU,vKy
end
end


if not Fim and mCY and table.find(VgF,mCY)then
local lbr=false
for w1e,hN6 in ipairs(I6o())do
local HDB=T5N(hN6,"ActivePlayer")
if hN6~=mCY and T5N(hN6,"Completed")==false and HDB~=nil and HDB~=Vh6()then lbr=true break end
end
if lbr or nUR.primedMachine~=mCY then nUR.primedSince=nil end
nUR.primedMachine=mCY
if not lbr then nUR.primedSince=nUR.primedSince or os.clock()end
if nUR.primedSince and os.clock()-nUR.primedSince>6 then
nUR.finishElev=mCY
local VOX,J79=nHi(amy(mCY).Position)
return mCY,VOX,J79,"Team needs the primed machine"
end
else
nUR.primedSince,nUR.primedMachine=nil,nil
end
return Fim,rCi,sRu,Fim and(Hbp==QnE and"Equally ranked machines"or nUR.machineReason(U9h,MXz))
end


local function Slk(b0N)
local AvG,hlp=nKX,IFf()
if not(AvG and hlp and AvG.room==ZTa())then AvG=VYw()end
if not(AvG and hlp)then return nil end
local dTH=GWg(AvG)
if not dTH then return nil end
local f8y,qUi
for eqA=1,120 do
local GE9,xVo=math.random(0,AvG.w-1),math.random(0,AvG.h-1)
local VXT=xVo*AvG.w+GE9
if dTH[VXT]then
local DE8=FVM(AvG,VXT)
local t1s=KXx(DE8,b0N)
if t1s>28 and t1s<55 then
local nNn=dUg(DE8,hlp,l3O().chaser)
if nNn>-math.huge and(not qUi or nNn>qUi)then f8y,qUi=DE8,nNn end
end
end
end
return f8y
end
local function rYT(OeY,Ehz)
local Lsc=amy(OeY)
if not Lsc or not Lsc:IsA("BasePart")then return end
local e7I=T5U.PlayMode=="Survivalist"and 180 or 300

for PyX,jF1 in ipairs(cy1())do
if jF1~=OeY then
local b0f=amy(jF1)
if b0f and nHi(b0f.Position)<e7I then
vF5[OeY]=os.clock()+6
return
end
end
end
local BeU=Lsc.Position
fKt="Waiting for "..(Ehz and Ehz.p.name or"Twisted").." to move off"
if not nUR.soloReady()then
local PdE=Slk(BeU)
local irw=IFf()
if PdE and irw and KXx(PdE,irw.Position)>6 then f4K(PdE,4,Ha9)end
end
local FJ9=os.clock()+3
while NAV and T5U.Autoplay and os.clock()<FJ9 do
if Ha9()or T5N(OeY,"Completed")~=false then return end
if nHi(BeU)<e7I then return end
for FMn,WqL in ipairs(cy1())do
if WqL~=OeY then
local Slg=amy(WqL)
if Slg and nHi(Slg.Position)<e7I then
vF5[OeY]=os.clock()+6
return
end
end
end
task.wait(0.2)
end
vF5[OeY]=os.clock()+8
end



function TQT.cancelTrip()
local n4K=TQT.travelTween
TQT.travelTween=nil
if n4K then pcall(function()n4K:Cancel()end)end
if TQT.tweenNoclip and not TQT.hidingInProp then
TQT.tweenNoclip=false
TQT.tweenNoclipUntil=os.clock()+1.5
end
if TQT.releaseNoclip then TQT.releaseNoclip()end
end



do
local FsZ,Jlm,Px2,ffg,t4S={},nil,nil,nil,nil
local WoO=OverlapParams.new()
WoO.FilterType=Enum.RaycastFilterType.Include
WoO.RespectCanCollide=true
local Fbu={ForceZone=1,MonsterBlocker=1,SpawnZones=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local function fGr(OZA)
for giy,Mdi in pairs(FsZ[OZA])do Mdi:Destroy()end
FsZ[OZA]=nil
end
function TQT.clearWalls()
for wHO in pairs(FsZ)do fGr(wHO)end
Jlm,Px2,ffg,t4S=nil,nil,nil,nil
end
local Wlo=RaycastParams.new()
Wlo.FilterType=Enum.RaycastFilterType.Include
Wlo.RespectCanCollide=true
local function qrk(W26,jlT,lVZ,zY8)
if W26==zY8 or not W26.Anchored or not W26.CanCollide or Fbu[W26.Name]then return false end
if W26:IsA("WedgePart")or W26:IsA("CornerWedgePart")or W26:IsA("Terrain")then return false end

if math.max(W26.Size.X,W26.Size.Z)>=40 and W26.Size.Y<=10 then return false end
local pOk,L61=W26.CFrame,W26.Size*0.5
local CIF=math.abs(pOk.RightVector.Y)*L61.X+math.abs(pOk.UpVector.Y)*L61.Y+math.abs(pOk.LookVector.Y)*L61.Z
local uFG=W26.Position.Y+CIF
local z1h=W26.Position.Y-CIF

if uFG<=lVZ+1.0 or(math.max(W26.Size.X,W26.Size.Z)>=14 and uFG<=jlT.Y+0.5)then return false end

if(uFG-z1h)<=1.6 and uFG<=lVZ+1.8 then return false end

if math.abs(pOk.UpVector.Y)>=0.45 and L61.Y<=2.5 then
local Sio=pOk:PointToObjectSpace(Vector3.new(jlT.X,lVZ,jlT.Z))
if math.abs(Sio.X)<=L61.X+2 and math.abs(Sio.Z)<=L61.Z+2 and Sio.Y>=L61.Y-1.2 then
return false
end
end

if z1h>=jlT.Y+3.2 then return false end
return true
end
local function qkT()
local Rbl,fVO,R8m,tOW=Vh6(),ZTa(),IFf(),in7()
local iWO=TQT.tweenNoclip or TQT.hidingInProp or(TQT.tweenNoclipUntil and os.clock()<TQT.tweenNoclipUntil)
if not(NAV and(T5U.ManualNoclip or iWO)and Rbl and fVO and R8m and tOW
and Rbl.Parent==cSh()and r5Y("FloorActive")and tOW.Health>0)
or TQT.noclip or R8m.Anchored or tOW.Sit or(ShP("InElevator")and not iWO)then
if Jlm then TQT.clearWalls()end
return
end
local nPi=workspace:FindFirstChild("Borders")
local MyH=workspace:FindFirstChild("Elevators")
if Rbl~=Jlm or fVO~=Px2 or nPi~=ffg or MyH~=t4S then
if Rbl~=Jlm or fVO~=Px2 then TQT.clearWalls()end
Jlm,Px2,ffg,t4S=Rbl,fVO,nPi,MyH
local quY={fVO}
if nPi then quY[#quY+1]=nPi end
if MyH then quY[#quY+1]=MyH end
WoO.FilterDescendantsInstances=quY
Wlo.FilterDescendantsInstances=quY
end
local wad=fVO:FindFirstChild("Monsters")
local fuo=R8m.Position.Y-(R8m.Size.Y*0.5+math.max(0,tOW.HipHeight))
local zLu=workspace:Raycast(R8m.Position,Vector3.new(0,-(R8m.Size.Y*0.5+math.max(0,tOW.HipHeight)+1.5),0),Wlo)
local Vqc=zLu and zLu.Instance or nil
local vlm=iWO and Vector3.new(20,8,20)or Vector3.new(16,7,16)
local FhS,AzA={},nil
for jGB,hMh in ipairs(workspace:GetPartBoundsInBox(R8m.CFrame,vlm,WoO))do
if not qrk(hMh,R8m.Position,fuo,Vqc)or(wad and hMh:IsDescendantOf(wad))then continue end
FhS[hMh]=true
local rhp=FsZ[hMh]or{}
FsZ[hMh]=rhp
AzA=AzA or Rbl:GetDescendants()
for hNF,vAY in ipairs(AzA)do
if vAY:IsA("BasePart")and not rhp[vAY]then
local p44=Instance.new("NoCollisionConstraint")
p44.Part0,p44.Part1=vAY,hMh
p44.Parent=vAY
rhp[vAY]=p44
end
end
for MA6,bnB in pairs(rhp)do
if not MA6:IsDescendantOf(Rbl)then bnB:Destroy();rhp[MA6]=nil end
end
end
for LI5 in pairs(FsZ)do if not FhS[LI5]then fGr(LI5)end end
end
TQT.refreshWalls=function()
pcall(qkT)
end
mwz(ZQ8.Stepped:Connect(function()


local xeM=TQT.hidePart
if xeM then
local jo6=IFf()
local nv4=false
if jo6 and xeM.Parent then
local ruW,G7W=xeM.CFrame:PointToObjectSpace(jo6.Position),xeM.Size*0.5
nv4=math.abs(ruW.X)<=G7W.X+1.5 and math.abs(ruW.Y)<=G7W.Y+3 and math.abs(ruW.Z)<=G7W.Z+1.5
end
if nv4 then
TQT.tweenNoclipUntil=os.clock()+0.5
elseif not TQT.hidingInProp then
TQT.hidePart=nil
end
end
local rCI=TQT.tweenNoclip or TQT.hidingInProp or(TQT.tweenNoclipUntil and os.clock()<TQT.tweenNoclipUntil)
if not(T5U.ManualNoclip or rCI)then
if Jlm then TQT.clearWalls()end
return
end
local Q9p,Hvf=pcall(qkT)
if not Q9p then
TQT.clearWalls()
TQT.tweenNoclip,TQT.hidingInProp,TQT.tweenNoclipUntil=false,false,nil
T5U.ManualNoclip=false
TQT.fault("Manual noclip",Hvf)
end
end))
end



function TQT.endNoclip()
local ASC=TQT.noclip
if not ASC then return end
TQT.noclip=nil
ASC.connection:Disconnect()
for ZWZ in pairs(ASC.parts)do
if ZWZ.Parent then ZWZ.CanCollide=true end
end
end
function TQT.startNoclip(CnZ,UM2)
if TQT.noclip then TQT.noclip.releaseAt=nil return end
local Mf3={parts={},inside=UM2}
TQT.noclip=Mf3
local function iR8()
for lYO,Vdr in ipairs(CnZ:GetDescendants())do
if Vdr:IsA("BasePart")and Vdr.CanCollide then Mf3.parts[Vdr]=true Vdr.CanCollide=false end
end
end
Mf3.connection=ZQ8.Stepped:Connect(function()
if Mf3.releaseAt and(os.clock()>Mf3.releaseAt or not Mf3.inside())then TQT.endNoclip()return end
iR8()
end)
iR8()
end


function TQT.releaseNoclip()
local ujQ=TQT.noclip
if not ujQ then return end
if not NAV or not T5U.Noclip then TQT.endNoclip()return end
ujQ.releaseAt=ujQ.releaseAt or os.clock()+3
end

function nUR.soloReady()
if not(NAV and T5U.Autoplay and T5U.SoloAuto)then return false,"Solo Auto off"end
local jdw=grN:GetPlayers()
if#jdw~=1 or jdw[1]~=LIM then return false,"Multiplayer"end
local NzC,MEd=cSh(),Vh6()
if not NzC or not MEd or MEd.Parent~=NzC then return false,"Not on floor"end
local xkf=nUR.groundOnly
if xkf then
local Rb6=r5Y("Floor")
if xkf.room==ZTa()and(not Rb6 or not xkf.number or Rb6==xkf.number)then
return false,"Walking only"
end
nUR.groundOnly=nil
end


return true
end

do
local VTZ=Vector3.new(0,1,0)
local JWD=18*0.85
local TkX=3

local function JTl(NRT,Cbb)
local xOM=NRT.Position.Y
local SVS=RaycastParams.new()
SVS.FilterType=Enum.RaycastFilterType.Exclude
SVS.FilterDescendantsInstances={NRT.Parent}
SVS.RespectCanCollide=true
local xp3=in7()
local Pdw=xp3 and(NRT.Size.Y*0.5+math.max(0,xp3.HipHeight))or 3

local rEl=math.max(xOM,Cbb.Y)+10
local NrH=workspace:Raycast(Vector3.new(Cbb.X,rEl,Cbb.Z),-VTZ*32,SVS)
if NrH and NrH.Normal.Y>=0.7 then
return NrH.Position.Y+Pdw+0.1
end
if math.abs(Cbb.Y-xOM)<=1.2 then return xOM end
return Cbb.Y
end

local function zD3(xac,w8p,idh,Kwz)
local f5M=xac.Position
if Kwz and idh and(f5M-idh).Magnitude<=Kwz.MaxActivationDistance then
return nil,"Already in range"
end
local iHS=Vector3.new(w8p.X,JTl(xac,w8p),w8p.Z)
if Kwz and idh and(iHS-idh).Magnitude>Kwz.MaxActivationDistance then
local TDq=Gry(idh-iHS)
if TDq.Magnitude>0.1 then
local SYD=math.min(TDq.Magnitude,math.max(0,(iHS-idh).Magnitude-Kwz.MaxActivationDistance+1.5))
iHS=iHS+TDq.Unit*SYD
end
end
if(f5M-iHS).Magnitude<=1 then return nil,"Already in range"end
if nUR.handBlocked(f5M,iHS,2)or kyP(iHS)then return nil,"Hazard on path"end

local z9C=iHS-f5M
local udf=z9C.X*z9C.X+z9C.Z*z9C.Z
local Ly4
for vCo,Aaw in ipairs(l3O().list)do
if not Aaw.recalled and not uUH(Aaw.m,Aaw.p)then
local UqF=udf>0 and math.clamp(((Aaw.pos.X-f5M.X)*z9C.X+(Aaw.pos.Z-f5M.Z)*z9C.Z)/udf,0,1)or 0
local oDK=f5M+z9C*UqF
if math.abs(Aaw.pos.Y-oDK.Y)<9 and KXx(Aaw.pos,oDK)<15 then
Ly4=Aaw
break
end
end
end
if Ly4 then
local zEw=Gry(z9C)
if zEw.Magnitude>1 then
local eFh=Vector3.new(-zEw.Unit.Z,0,zEw.Unit.X)
local bEY=(f5M.Y+iHS.Y)*0.5
local ogM,jCy=nil,-1
for Def,pwP in ipairs({1,-1})do
for kwv,u8P in ipairs({22,32})do
local dow=Vector3.new(Ly4.pos.X,bEY,Ly4.pos.Z)+eFh*(pwP*u8P)
if not nUR.handBlocked(f5M,dow,2)and not nUR.handBlocked(dow,iHS,2)and not kyP(dow)and not nUR.inElevator(dow,6)then
local mKs=A5O(dow)
if mKs>16 and mKs>jCy then
ogM,jCy=dow,mKs
end
end
end
end
if ogM then
return{ogM,iHS},nil,function(vcg,wyd)return not nUR.handBlocked(vcg,wyd,2)end
end
end
return nil,"Twisted on path"
end
return{iHS},nil,function(osN,UjJ)return not nUR.handBlocked(osN,UjJ,2)end
end

local function ZO1(tXl,dmQ,iiH,D14,phT,ldR,VDx)
local cyn=tXl.Position
local vbh=dmQ.Health
GiO()
iPx(false)
fKt="Solo Auto · "..phT
TQT.tweenNoclip=true
TQT.tweenNoclipUntil=nil
if TQT.refreshWalls then TQT.refreshWalls()end
local function suU(lL8,AUw,Rz8)
local QHp,sWN=tXl.Position,D14[AUw]
nUR.travelFailure=("%s · %s · leg %d/%d · horizontal %.1f, vertical %+.1f"):format(
phT,lL8,AUw,#D14,KXx(QHp,sWN),QHp.Y-sWN.Y)
return Rz8 and"recover"or"stalled",lL8
end
for hAR,bOf in ipairs(D14)do
if ldR()then return"stop"end
if not nUR.soloReady()then return"walk"end
if not VDx and(nHi(bOf)>=300 or kyP(bOf)or Ha9())then return"stop"end
if nUR.handBlocked(tXl.Position,bOf,2)then return suU("Hand on path",hAR)end
local Fxu=tXl.Position
local Sa5=(bOf-Fxu).Magnitude
local YxD=KXx(Fxu,bOf)
local QuX=math.abs(bOf.Y-Fxu.Y)
local ikY=QuX>0.5
local eHs=math.max(0.05,YxD/JWD,QuX>0.3 and(QuX/TkX)or 0)
local xqI=math.min(cyn.Y,Fxu.Y,bOf.Y)-4.0
local bUb=ikY and 0.25 or 0.4
local FHH=ikY and 1.1 or 0.7
if TQT.refreshWalls then TQT.refreshWalls()end
local WYr=iR1:Create(tXl,TweenInfo.new(eHs,Enum.EasingStyle.Linear),
{CFrame=CFrame.new(bOf)*tXl.CFrame.Rotation})
TQT.travelTween=WYr
nUR.lastTweenAt=os.clock()
local XJF=nUR.lastTweenAt
local ib2=XJF+eHs+0.85
WYr:Play()
while true do
ZQ8.Heartbeat:Wait()
nUR.lastTweenAt=os.clock()
if TQT.travelTween~=WYr or ldR()then return"stop"end
if not nUR.soloReady()then return"walk"end

tXl.AssemblyLinearVelocity=Vector3.zero
local Fmu,T4i=tXl.Position,WYr.PlaybackState
if Fmu.Y<xqI then
return suU("Height lost",hAR,true)
end
if not VDx and dmQ.Health<vbh then return suU("Hit during travel",hAR,true)end
if nUR.handBlocked(Fmu,bOf,2)or(not VDx and Ha9())then return"stop"end
local Ziz=(bOf-Fmu).Magnitude
local MCX=os.clock()
if Ziz<Sa5-bUb then Sa5,XJF=Ziz,MCX end
if T4i==Enum.PlaybackState.Completed then
if Ziz>2.2 then return suU("Missed waypoint",hAR)end
break
end
if T4i==Enum.PlaybackState.Cancelled then return suU("Tween cancelled",hAR)end
if MCX>ib2 then return suU("Travel timeout",hAR)end
if MCX-XJF>FHH then return suU("No progress",hAR)end
end
TQT.travelTween=nil
end
return"done",nil
end

local function aQ2(sx5,gdk,AUK,wCD,lQ5)
local aWz,S6W,T40=IFf(),in7(),ZTa()
if not aWz or not S6W or not T40 or aWz.Anchored or S6W.Sit or S6W.WalkSpeed<=0 then return"walk","Movement locked"end
local function Aa3()
return wCD()or ZTa()~=T40 or IFf()~=aWz or not r5Y("FloorActive")
or aWz.Anchored or S6W.Sit or S6W.WalkSpeed<=0 or wLs()or map()
or TQT.input:GetFocusedTextBox()or not gdk.Parent or not AUK.Enabled
end
if Aa3()or Ha9()then return"stop"end
local DGE=C8D(gdk)
if not DGE then return"stop"end
if S6W.FloorMaterial==Enum.Material.Air then return"walk","Not grounded"end
local xHI=aWz.Position
local vpN,Os0=zD3(aWz,sx5,DGE,AUK)
if Aa3()or Ha9()then return"stop"end
if not vpN then return"walk",Os0 end
if(xHI-aWz.Position).Magnitude>1.2 then return"walk","Start moved"end
local aXy=vpN[#vpN]
local fJG=S6W.Health
local kUm,gXj=ZO1(aWz,S6W,T40,vpN,lQ5,Aa3,false)
if kUm~="done"then return kUm,gXj end
task.wait(0.1)
if Aa3()then return"stop"end
if aWz.Position.Y<math.min(xHI.Y,aXy.Y)-4.0 then return"recover","Height lost"end
if S6W.Health<fJG then return"recover","Hit during travel"end
if Ha9()then return"stop"end
if(aWz.Position-aXy).Magnitude>3 then return"stalled","Position shifted"end
local g3L=C8D(gdk)
if not g3L or(aWz.Position-g3L).Magnitude>AUK.MaxActivationDistance then return"walk","Final approach"end
return"arrived"
end

function nUR.soloTrip(jFe,Tje,An8,ZOA,dZn)
local gUS,dsR=nUR.soloReady()
if not gUS then return"walk",dsR end
if os.clock()<(nUR.retryTravelAt or 0)then return"walk","Tween cooldown"end
local DFr,uAn,pMA=pcall(aQ2,jFe,Tje,An8,ZOA,dZn or"To machine")
TQT.cancelTrip()
if DFr and uAn=="recover"then

nUR.retryTravelAt=os.clock()+2.5
GiO()
iPx(false)
Jyt.out=nil
return"stop",pMA
end
if not DFr or uAn=="stalled"then
nUR.retryTravelAt=os.clock()+2.5
if not DFr then TQT.fault("Solo Auto",uAn)end
return"walk",DFr and pMA or"Tween error"
end
if uAn=="walk"and not pMA then
local W38,unO=nUR.soloReady()
pMA=unO or"Mode changed"
end
return uAn,pMA
end


function nUR.soloTweenPoint(wvH,fHu,wuH,DEy,jSx)
local VMN,hUP=nUR.soloReady()
if not VMN then return"walk",hUP end
local oIQ,gsC,CSs=IFf(),in7(),ZTa()
if not oIQ or not gsC or not CSs or oIQ.Anchored or gsC.Sit or gsC.WalkSpeed<=0 then return"walk","Movement locked"end


local iJU=jSx and wvH or Vector3.new(wvH.X,JTl(oIQ,wvH),wvH.Z)
if(oIQ.Position-iJU).Magnitude<=1.5 then return"arrived"end
local function Bsn()
return(fHu and fHu())or ZTa()~=CSs or IFf()~=oIQ or not r5Y("FloorActive")
or oIQ.Anchored or gsC.Sit or gsC.WalkSpeed<=0 or map()
end
if Bsn()then return"stop"end
local Fi5,uBt,ZlR=pcall(ZO1,oIQ,gsC,CSs,{iJU},wuH or"Tweening",Bsn,DEy==true)
TQT.cancelTrip()
if not Fi5 then
nUR.retryTravelAt=os.clock()+2.5
TQT.fault("Solo Auto",uBt)
return"walk","Tween error"
end
return uBt=="done"and"arrived"or uBt,ZlR
end



local function FI3(w7u,gMr,ojR)
local qdn=ZTa()
if not qdn then return nil end
local vLs=w7u.Position
local a69=gMr and iau(gMr.m)or nil
local kwN=RaycastParams.new()
kwN.FilterType=Enum.RaycastFilterType.Exclude
kwN.FilterDescendantsInstances={w7u.Parent}
kwN.RespectCanCollide=true
local LU3=qdn:FindFirstChild("Monsters")
local mnD={ForceZone=1,MonsterBlocker=1,SpawnZones=1,NoClip_Collider=1,Floor=1,Ground=1,Base=1,Baseplate=1}
local ul4,Qgz=nil,-math.huge

local function mnB(XXc,m1B,lGI,YUD)
local rIS=KXx(vLs,XXc)
if rIS<10 or rIS>60 then return end
if nUR.handNear(XXc,4)or nUR.handBlocked(vLs,XXc,2)or kyP(XXc)or nUR.inElevator(XXc,10)then return end
local yiN=math.huge
for aqq,T0N in ipairs(ojR)do
if not T0N.recalled and not uUH(T0N.m,T0N.p)then
yiN=math.min(yiN,KXx(XXc,T0N.pos))
end
end
if yiN<(m1B and 14 or 22)then return end
if not m1B then
local GIf=workspace:Raycast(XXc+Vector3.new(0,2,0),Vector3.new(0,-14,0),kwN)
if not GIf then return end
end
local IBg=(a69~=nil)and NtV(XXc+Vector3.new(0,1.5,0),a69)
local mYh=NtV(vLs+Vector3.new(0,1.5,0),XXc+Vector3.new(0,1.5,0))
if not m1B and not IBg and not mYh and yiN<34 then return end
local mU9=math.min(yiN,65)*1.6
+(IBg and 70 or 0)
+(mYh and 40 or 0)
+(lGI or 0)
-math.abs(rIS-34)*0.45
if mU9>Qgz then
Qgz=mU9
ul4={pos=XXc,isProp=m1B,part=YUD}
end
end


for Ot5,hce in ipairs(qdn:GetDescendants())do
if hce:IsA("BasePart")and hce.Anchored and hce.CanCollide and not mnD[hce.Name]
and not hce:IsA("WedgePart")and not hce:IsA("CornerWedgePart")
and not(LU3 and hce:IsDescendantOf(LU3))then
local swl,PYs,nYX=hce.Size.X,hce.Size.Y,hce.Size.Z
local dih,rW7=math.min(swl,nYX),math.max(swl,nYX)
if dih>=6.5 and rW7<=28 and PYs>=4 and PYs<=24 then
local Exr=hce.Position.Y-PYs*0.5
local lxw=hce.Position.Y+PYs*0.5
if Exr<=vLs.Y+0.5 and lxw>=vLs.Y+2.2 then
local IEp=Vector3.new(hce.Position.X,vLs.Y,hce.Position.Z)
mnB(IEp,true,55+math.min(dih,16)*3,hce)
end
end
end
end


for aaR,Xbb in ipairs({"Waypoints","GeneratorSpawnPointsCache","FreeArea"})do
local Jxn=qdn:FindFirstChild(Xbb)
for UJp,y5R in ipairs(Jxn and Jxn:GetChildren()or{})do
local oBG=C8D(y5R)
if oBG then mnB(Vector3.new(oBG.X,vLs.Y,oBG.Z),false,0)end
end
end

for EDg=0,15 do
local GDT=EDg*math.pi/8
local zqs,OAB=math.cos(GDT),math.sin(GDT)
for uBE,p2e in ipairs({26,42})do
mnB(Vector3.new(vLs.X+zqs*p2e,vLs.Y,vLs.Z+OAB*p2e),false,0)
end
end
return ul4
end

function nUR.soloFlee()
local jH7,nED=IFf(),in7()
if not(jH7 and nED and nED.Health>0)then return false end
local vJ4=l3O()
local fn7=vJ4.chaser or KOW(vJ4)
if not fn7 then
for Ofu,HCk in ipairs(vJ4.list)do
if not HCk.recalled and not HCk.busy and not uUH(HCk.m,HCk.p)and(not fn7 or HCk.d<fn7.d)then fn7=HCk end
end
end
if not fn7 then return false end
local bbW=os.clock()
while NAV and T5U.Autoplay and nUR.soloReady()and os.clock()-bbW<12 do
jH7,nED=IFf(),in7()
if not(jH7 and nED and nED.Health>0)or not r5Y("FloorActive")or(ShP("InElevator")and l77())then break end
if map()then task.wait(0.05)continue end
local KRO=l3O()
local Hjn=KRO.chaser or KOW(KRO)or fn7
if not KRO.chaser and not KRO.seen and KRO.nearest>math.max(T5U.FleeRange,28)and not Ha9()then break end
if l77()and(not KRO.chaser or KRO.chaseD>20 or os.clock()-bbW>2.5)then break end
local wov=FI3(jH7,Hjn,KRO.list)
if not wov then return false end
local Bri=wov.isProp and"Hiding in object"or"Phasing through wall"
TQT.hidingInProp=wov.isProp
TQT.hidePart=wov.part or TQT.hidePart
local sYu=nUR.soloTweenPoint(wov.pos,function()
return not NAV or not T5U.Autoplay or not r5Y("FloorActive")or(ShP("InElevator")and l77())
end,Bri,true,true)
if sYu~="arrived"then
TQT.hidingInProp=false
task.wait(0.08)
continue
end

if wov.isProp then
TQT.tweenNoclip=true
TQT.hidingInProp=true
fKt="Solo Auto · Safe in object"
else
fKt="Solo Auto · Lost Twisted"
end
local SQF=os.clock()+3.5
local eq6=0
while NAV and T5U.Autoplay and nUR.soloReady()and os.clock()<SQF do
jH7=IFf()
if not jH7 or not r5Y("FloorActive")or(ShP("InElevator")and l77())or map()then break end
if l77()then break end
local Vxt=l3O()
if Vxt.nearest<(wov.isProp and 11 or 16)then break end
if not Vxt.chaser and not Vxt.seen and Vxt.nearest>22 then
eq6+=0.1
if eq6>=0.7 then
TQT.hidingInProp=false
TQT.tweenNoclip=false
TQT.tweenNoclipUntil=os.clock()+2.0
return true
end
else
eq6=0
end
task.wait(0.1)
end
TQT.hidingInProp=false
TQT.tweenNoclip=false
TQT.tweenNoclipUntil=os.clock()+2.0
end
TQT.hidingInProp=false
TQT.tweenNoclip=false
TQT.tweenNoclipUntil=os.clock()+1.8
return true
end
end

function nUR.approachPrompt(FAw,MfQ,fle,GWH,sGG,Zit,rY2)
local J8n,z4z
local aJZ=fKt
while NAV and T5U.Autoplay and not GWH()do
local Onc
J8n,Onc=nUR.soloTrip(FAw,MfQ,fle,GWH,sGG)
if J8n=="stop"or GWH()then return false,"stop"end
if J8n=="arrived"then
z4z=true
break
end
fKt=(T5U.SoloAuto and Onc and Onc~="Multiplayer")and("Walk · "..Onc)or aJZ
local RIf,zPl=false,os.clock()
local WFX=IFf()
local Z98=WFX and WFX.Position
local hEe=Onc=="Elevator exit"and 18 or 12
z4z=f4K(FAw,Zit,function()
if GWH()then return true end
local mac=IFf()
if not(mac and nUR.soloReady())then return false end
local LOg=os.clock()
if KXx(FAw,mac.Position)>10 and LOg>=(nUR.retryTravelAt or 0)then

if LOg-math.max(nUR.lastTweenAt or 0,zPl)>=2.5 then
RIf=true
elseif Z98 and KXx(Z98,mac.Position)>=hEe and(Onc=="Elevator exit"or Onc=="Twisted on path"or Onc=="Not grounded")then
RIf=true
end
end
return RIf
end,rY2)
if not RIf then break end
end
return z4z,J8n
end

local Z1q=function()end
local function PHN(dmG)
fKt="Walking to generator"
local D1i,Ag1=CWd(dmG)
if not Ag1 then vF5[dmG]=os.clock()+15 return end
local Kzy=TQT.generation
local function vO2()
return NAV and T5U.Autoplay and Kzy==TQT.generation and dmG.Parent and Ag1.Parent and ygW()
end
local lT0=dmG:FindFirstChild("TeleportPositions")
local Uij=D1i.Name:match("^Prompt(%d*)$")or""
local yos=lT0 and lT0:FindFirstChild("TeleportPosition"..Uij)
local neq=yos and yos:IsA("BasePart")and yos.Position or D1i.Position
local function NMf()
return not vO2()or l77()or T5N(dmG,"Completed")~=false
end
local function zZH()
if NMf()or nUR.departureSeconds()then return true end
return Ha9()or GbC(dmG)or nUR.gifts.pressing()
end
local bJg,QlZ=nUR.approachPrompt(neq,D1i,Ag1,zZH,"To machine",2.5,9)
if QlZ=="stop"then return end
if NMf()then return end
if not bJg or GbC(dmG)then
if not Ha9()and not GbC(dmG)and not nUR.gifts.pressing()then vF5[dmG]=os.clock()+12 end
return
end

local pVJ=D1i.Position
if QlZ~="arrived"then u3k({{Position=pVJ}})end
local iyf=os.clock()+2.5
while vO2()and os.clock()<iyf and nUR.points and nUR.stuck<0.35 do
local Z1u=IFf()
if not Z1u or KXx(pVJ,Z1u.Position)<=3 then break end
if NMf()or Ha9()or GbC(dmG)then GiO()return end
task.wait(0.03)
end
GiO()
for JeE=1,4 do
if NMf()or GbC(dmG)then return end
if Ha9()then return end
task.wait(0.12+math.random()*0.12)
local mK9=IFf()
if NMf()or not Ag1.Enabled or not Ag1:IsDescendantOf(dmG)or not mK9
or(mK9.Position-D1i.Position).Magnitude>Ag1.MaxActivationDistance
or GbC(dmG)or T5N(dmG,"Completed")or Ha9()then
if not Ha9()and not NMf()and not GbC(dmG)then vF5[dmG]=os.clock()+5 end
return
end
nUR.interacting=true
u74(Ag1.HoldDuration)
nUR.interacting=false
task.wait(0.45)
if not vO2()then return end
if Qns(dmG)then break end
if Ha9()then return end
end
if not Qns(dmG)then
vF5[dmG]=os.clock()+8
SLK="Machine prompt didn't take"
return
end
fKt="Fixing generator"
local B46=0
while NAV and T5U.Autoplay and dmG.Parent and T5N(dmG,"Completed")==false and Qns(dmG)do
if os.clock()>=B46 then
B46=os.clock()+0.1
pcall(Z1q,dmG)
local Tdn=l3O()
local PVI=IFf()and IFf().Position or Vector3.zero
local XLF=(Tdn.chaser and"chased by "..Tdn.chaser.p.name)or(kyP(PVI)and"inside a zone")or nil
local fuE=XLF~=nil
if not fuE then
local HGa=T5U.FleeRange+(T5U.PlayMode=="Survivalist"and 12 or 0)+(nUR.isIced()and 10 or 0)
for ZQ9,rXt in ipairs(Tdn.list)do


local NEW=rXt.busy and(rXt.d<=12 or(rXt.d<=math.min(24,HGa)and rXt.approach>14))
if not uUH(rXt.m,rXt.p)and(not rXt.busy or NEW)then


local Pe1=math.max(0,rXt.d-rXt.p.instant)/math.max(rXt.speed,6)
if rXt.p.lethal and rXt.d<math.max(HGa,35)then fuE,XLF=true,rXt.p.name.." (lethal) near"end
if rXt.sees and rXt.d<=math.max(HGa,rXt.p.instant*Hpb()+6)then fuE,XLF=true,rXt.p.name.." sees us"end
if rXt.approach>4 and rXt.d<HGa*1.15 and(Pe1<2.5 or rXt.d<HGa)then fuE,XLF=true,("%s coming (%d st)"):format(rXt.p.name,rXt.d)end
local Mb4=math.min(HGa,rXt.p.instant*Hpb()+4)
if rXt.d<Mb4 then fuE,XLF=true,("%s too close (%d st)"):format(rXt.p.name,rXt.d)
elseif rXt.d<HGa then
local VL3=Gry(rXt.m:GetPivot().LookVector)
local D3E=Gry(PVI-rXt.pos)
if D3E.Magnitude<0.1 or VL3.Magnitude<0.1 or VL3.Unit:Dot(D3E.Unit)>=(rXt.p.los or 0.2)then
fuE,XLF=true,("%s facing us (%d st)"):format(rXt.p.name,rXt.d)
end
end
end
end

local Bp6,J5e=T5N(dmG,"CurrentAmount"),T5N(dmG,"RequiredAmount")
local UHr=(Bp6 and J5e and J5e>0)and Bp6/J5e or 0
if fuE and UHr>0.88 and Tdn.nearest>22 then fuE=false end

if not fuE and not nUR.soloReady()and UHr>=0.9 and kGZ()>1 and dmG==bdH()and nUR.finishElev~=dmG then
fuE=true
SLK="Left the elevator machine primed"
end
end
if not fuE and nUR.glistenNeeds()then fuE,XLF=true,"Glisten needs company"end
if not fuE and mPL(dmG)<0.8 and nUR.gifts.pressing()then fuE,XLF=true,"Cheer is low"end
if fuE or(Hb3(dmG)and#cy1()>0)then
SLK="Left machine: "..(fuE and tostring(XLF or"primed")or"yielded to a stronger toon")
if fuE and XLF and XLF~="Glisten needs company"and XLF~="Cheer is low"then nUR.leaveFleeUntil=os.clock()+2.5 end
fKt="Leaving generator"
Hgi()
return
end
end
task.wait()
end
if NAV and T5U.Autoplay and TQT.generation==Kzy and T5N(dmG,"Completed")==true then
if nUR.gifts and nUR.gifts.onMachineDone then nUR.gifts.onMachineDone()end
if nUR.grind and nUR.grind.onMachineDone then nUR.grind.onMachineDone()end
TQT.react("proud","Another machine! Roll the credits.")
end
end


local EBj=oIa()

function nUR.nearSatchel(Vt8)
for IBx,K5h in ipairs(T93:GetTagged("CoalSatchelPrompt"))do
local QI3=K5h.Parent and K5h:IsDescendantOf(workspace)and C8D(K5h.Parent)
if QI3 and KXx(QI3,Vt8)<9 then return true end
end
return false
end
local XN3={
Tape=true,ResearchCapsule=true,ExperimentCapsule=true,
Ichor=true,IchorPickup=true,IchorCapsule=true,
Ornament=true,OrnamentCollectibleItem=true,
}
local bSG={"Ornament","ResearchCapsule","ExperimentCapsule","IchorPickup","Ichor","IchorCapsule"}
local function x44(mip)
local ZTX=mip.Name
if ZTX=="Ornament"or ZTX=="OrnamentCollectibleItem"or ZTX=="Ichor"or ZTX=="IchorPickup"
or ZTX=="IchorCapsule"or ZTX=="ResearchCapsule"or ZTX=="ExperimentCapsule"then
return true
end
return false
end
local uOk={
HealthKit=100,Bandage=90,SmokeBomb=85,EjectButton=80,
Valve=75,JumperCable=72,ChristmasCookie=70,ChocolateBox=65,
ProteinBar=60,PopBottle=55,Instructions=50,Stopwatch=48,
StealthCandy=45,SpeedCandy=42,ExtractionSpeedCandy=40,Chocolate=38,
SkillCheckCandy=35,Jawbreaker=30,BonBon=25,Pop=20,
Gumball=15,StaminaCandy=10,
}
local function qEe(RiK)
local aHY=uOk[RiK]
if not aHY then return nil end
local pgz,iWQ=nil,math.huge
for xMb,dUM in pairs(yP2())do
local s9O=dUM and uOk[dUM]
if xMb<=3 and s9O and s9O<50 and s9O<aHY and s9O<iWQ then
pgz,iWQ=xMb,s9O
end
end
return pgz
end
local lsq=function()return false end
local function k5x()
local vaQ,Olc=ZTa(),IFf()
if not(vaQ and Olc)then return nil end
local x3F=vaQ:FindFirstChild("Items")
local vgJ=vaQ:FindFirstChild("HolidayPickups")
local OUd=0
for zOH=1,3 do if not yP2()[zOH]then OUd+=1 end end
local c6n,OSb=nUR.toonStyle()
local az6=nUR.lootTypes[c6n.loot]
local KRL,x5x=nil,math.huge
local kfv=os.clock()

local YRk=0
for r48,blP in pairs(yP2())do if blP=="HealthKit"then YRk+=1 end end
local ZHf=false
for hLD,rlo in ipairs(grN:GetPlayers())do
if rlo~=LIM and rlo.Character and rlo.Character:GetAttribute("ToonName")=="Sprout"then ZHf=true break end
end
local dKg,CYg={},{}
local function j6V(ztK)
if ztK and not CYg[ztK]and ztK.Parent and ztK:IsDescendantOf(workspace)then
CYg[ztK]=true
dKg[#dKg+1]=ztK
end
end
for Tx1,BLn in ipairs(x3F and x3F:GetChildren()or{})do j6V(BLn)end
for UXi,mvq in ipairs(vgJ and vgJ:GetChildren()or{})do j6V(mvq)end
for Vdv,JD8 in ipairs(bSG)do
for GPf,Ftc in ipairs(T93:GetTagged(JD8))do
if Ftc:IsDescendantOf(vaQ)then j6V(Ftc)end
end
end
local jEF={
SpeedCandy=true,ExtractionSpeedCandy=true,SkillCheckCandy=true,
Valve=true,JumperCable=true,Instructions=true,Stopwatch=true,
BonBon=true,Pop=true,PopBottle=true,
Chocolate=true,ChocolateBox=true,ProteinBar=true,
}
local orE=T5U.PlayMode=="AbsoluteGrind"
if orE and l77()then return nil end
local FOl=tonumber(r5Y("Floor"))or 1
local UiV=in7()and in7().Health or 3
for jw2,wSo in ipairs(dKg)do
local fp1=(vgJ~=nil and wSo.Parent==vgJ)or wSo.Name=="Ornament"or wSo.Name=="OrnamentCollectibleItem"
local LhI=wSo.Name=="ResearchCapsule"or wSo.Name=="ExperimentCapsule"or wSo.Name=="Ichor"or wSo.Name=="IchorPickup"or wSo.Name=="IchorCapsule"
local BQX=XN3[wSo.Name]==true or x44(wSo)
local V4I=wSo.Name=="HealthKit"or wSo.Name=="Bandage"

if orE then
local VFK=V4I and UiV<=1 and FOl>=10
if not LhI and not jEF[wSo.Name]and not VFK then continue end
end


local Uyt=OUd==0 and T5U.UseItems and qEe(wSo.Name)~=nil
local Pu0=BQX or OUd>0 or Uyt
local Tze=EBj[wSo]
local V5d=not Tze or(type(Tze)=="number"and kfv>=Tze)

if(fp1 or(Pu0 and(T5U.WantedItems[wSo.Name]or BQX)))and V5d and not(ZHf and OSb~="Sprout"and wSo.Name=="Tape")and not(YRk>=2 and wSo.Name=="HealthKit")then
local vaI=C8D(wSo)
local gl9=vaI and KXx(vaI,Olc.Position)or math.huge
local vUG=#cy1()>0
local TSL=T5U.ItemDetour*(c6n.shortDetour and 0.55 or 1)
if orE then
TSL=LhI and 42 or 30
elseif V4I then
TSL=math.max(TSL,60)
elseif vUG and not fp1 and T5U.PlayMode~="Survivalist"then
TSL=math.min(TSL,T5U.PlayMode=="Extractor"and 28 or 36)
end
local nVO=V4I or(T5U.PlayMode=="Survivalist"and(wSo.Name=="SmokeBomb"or wSo.Name=="EjectButton"or wSo.Name=="PopBottle"))
local gfd=orE and(LhI and 0.45 or 0.55)or nil
local leS=gl9*(gfd or(V4I and 0.35 or(nVO and 0.4 or(az6 and az6[wSo.Name]and 0.45 or(BQX and 0.6 or 1)))))
local KK4=wSo:FindFirstChildWhichIsA("ProximityPrompt",true)~=nil
local Rwd=nUR.soloReady()or not SHY(vaI,1.05)
if gl9<TSL and leS<x5x and(fp1 or BQX or KK4)and nHi(vaI)<250 and Rwd and not nUR.nearSatchel(vaI)then
KRL,x5x=wSo,leS
end
end
end
return KRL
end
local function csY(Bp1)
fKt="Grabbing "..Bp1.Name
EBj[Bp1]=os.clock()+45
local YYD=XN3[Bp1.Name]==true or x44(Bp1)
local olE=Bp1:FindFirstChildWhichIsA("ProximityPrompt",true)
local uiz=C8D(Bp1)
if not uiz then return end
local PTq=TQT.generation
if not olE then

local RaK=(Bp1.Parent and Bp1.Parent.Name=="HolidayPickups")or XN3[Bp1.Name]==true
if RaK then
f4K(uiz,2,function()
return not NAV or not T5U.Autoplay or not T5U.Items or TQT.generation~=PTq or not Bp1.Parent or Ha9()
end)
end
return
end
local function bjx()
return not NAV or not T5U.Autoplay or not T5U.Items or TQT.generation~=PTq
or not Bp1.Parent or not olE:IsDescendantOf(Bp1)or not olE.Enabled or Ha9()
end
if olE.Parent and nUR.approachPrompt(uiz,olE.Parent,olE,bjx,"To item",math.max(3,olE.MaxActivationDistance-2))then
if not YYD and T5U.UseItems and not bjx()then
local TFZ=0
for aAy=1,3 do if not yP2()[aAy]then TFZ+=1 end end
if TFZ==0 and lsq(Bp1.Name)then
task.wait(0.2)
end
end
for tlx=1,3 do
task.wait(0.15+math.random()*0.15)
if bjx()then break end
local xWK,X0p=IFf(),C8D(olE.Parent)
if not xWK or not X0p or(xWK.Position-X0p).Magnitude>olE.MaxActivationDistance then break end
nUR.interacting=true
u74(olE.HoldDuration)
nUR.interacting=false
if nUR.grind and nUR.grind.onCapsule and(Bp1.Name=="ResearchCapsule"or Bp1.Name=="ExperimentCapsule"or Bp1.Name=="Ichor"or Bp1.Name=="IchorPickup"or Bp1.Name=="IchorCapsule")then
nUR.grind.onCapsule(Bp1)
end
task.wait(0.25)
end
end
end

do
local Tbk=oIa()
TQT.spawn(function()
while NAV do
task.wait(0.08)
if not(T5U.Autoplay and T5U.Items and r5Y("FloorActive")and ygW())then continue end
if wLs()or map()or nUR.fleeing or nUR.interacting
or ShP("InElevator")or TQT.input:GetFocusedTextBox()
or os.clock()<(nUR.ability and nUR.ability.holdingUntil or 0)then continue end
local XwI,AfN,icJ=Vh6(),ZTa(),IFf()
if not(XwI and XwI.Parent==cSh()and AfN and icJ)then continue end
local EJ2=XwI:GetAttribute("ToonName")
local RSr=false
if EJ2~="Sprout"then
for R9V,jiz in ipairs(grN:GetPlayers())do
if jiz~=LIM and jiz.Character and jiz.Character:GetAttribute("ToonName")=="Sprout"then RSr=true break end
end
end
local uR8=os.clock()
local Dve=TQT.travelTween~=nil and 0.15 or 0.3
local Qgs,v1d=0,0
local qdR=yP2()
for O9R=1,3 do
if not qdR[O9R]then Qgs+=1
elseif qdR[O9R]=="HealthKit"then v1d+=1 end
end
local H42,u8q,YWR=nil,nil,math.huge
local function E8M(Mc9)
if not(Mc9 and Mc9.Parent and Mc9:IsDescendantOf(workspace))then return end
local QCN=XN3[Mc9.Name]==true or x44(Mc9)
local YwN=not QCN and Qgs>0 and(T5U.WantedItems[Mc9.Name]or Mc9.Name=="HealthKit"or Mc9.Name=="Bandage")
if not QCN and not YwN then return end
if YwN and Mc9.Name=="HealthKit"and v1d>=2 then return end
if RSr and Mc9.Name=="Tape"then return end
if Tbk[Mc9]and uR8<Tbk[Mc9]then return end
local Ooh=Mc9:FindFirstChildWhichIsA("ProximityPrompt",true)
if not(Ooh and Ooh.Enabled)or(tonumber(Ooh.HoldDuration)or 0)>Dve then return end
local Yoq=C8D(Ooh.Parent or Mc9)
if not Yoq or nUR.nearSatchel(Yoq)then return end
local Uia=(icJ.Position-Yoq).Magnitude
if Uia<=Ooh.MaxActivationDistance and Uia<YWR then
H42,u8q,YWR=Mc9,Ooh,Uia
end
end
local Dlj=AfN:FindFirstChild("Items")
for iiJ,H9r in ipairs(Dlj and Dlj:GetChildren()or{})do E8M(H9r)end
local aZN=AfN:FindFirstChild("HolidayPickups")
for HBH,lid in ipairs(aZN and aZN:GetChildren()or{})do E8M(lid)end
for Fjp,rQy in ipairs(bSG)do
for pkj,ArA in ipairs(T93:GetTagged(rQy))do
if ArA:IsDescendantOf(AfN)then E8M(ArA)end
end
end
if H42 and u8q and not nUR.interacting and not wLs()then
Tbk[H42]=uR8+1.2
u74(u8q.HoldDuration)
if nUR.grind and nUR.grind.onCapsule and(H42.Name=="ResearchCapsule"or H42.Name=="ExperimentCapsule"or H42.Name=="Ichor"or H42.Name=="IchorPickup"or H42.Name=="IchorCapsule")then
nUR.grind.onCapsule(H42)
end
end
end
end)
end


do
local ZM7=3
local Hpq=0

local Kof={
Gumball=true,
StaminaCandy=true,
}
local function mmQ(prw,HC4)
if os.clock()-Hpq<1.2 or TQT.input:GetFocusedTextBox()then return false end
Hpq=os.clock()
RbS(HgB["Item"..prw],0.08)
SLK="Used "..HC4
return true
end
local function K8r(SaZ)
for HmI,Vqo in pairs(yP2())do
if HmI<=3 and Vqo and SaZ(Vqo)then return mmQ(HmI,Vqo)end
end
return false
end
lsq=function(AR2)
local bn6=qEe(AR2)
if not bn6 then return false end
return mmQ(bn6,yP2()[bn6])
end
local NRA={BonBon=0,Valve=1,JumperCable=2,Instructions=3,ExtractionSpeedCandy=4,SkillCheckCandy=5,Stopwatch=6,Jawbreaker=7,Gumball=8}
Z1q=function(Iln)
if not(T5U.UseItems and T5U.Autoplay)then return end
local SUZ,hkU=T5N(Iln,"CurrentAmount"),T5N(Iln,"RequiredAmount")
if not(SUZ and hkU and hkU>0)or SUZ/hkU>0.75 then return end
local Aat,Gxm
for hn9,wWU in pairs(yP2())do
local ynL=NRA[wWU]
if hn9<=3 and ynL and(not Gxm or ynL<Gxm)then Aat,Gxm=hn9,ynL end
end
if Aat then mmQ(Aat,yP2()[Aat])end
end
local function GYW()
if not(T5U.UseItems and T5U.Autoplay and ygW())then return end
local NDc=in7()



local BuK=Vh6()
local KVK=math.max(0,tonumber(BuK and BuK:GetAttribute("BonusHearts"))or 0)
ZM7=math.max(1,NDc.MaxHealth-KVK)
local ggZ,WmY,TdH=NDc.Health,ShP("CurrentStamina")or 0,ShP("Stamina")or 100
if T5U.SprintBoost or Wmi.unlimited(BuK)then WmY=math.huge end

local pmz=nUR.healWatch
if pmz and os.clock()-pmz.at>2 then
if NDc.Health<=pmz.hp then nUR.healBlockUntil=os.clock()+20 end
nUR.healWatch=nil
end
local KHJ=l3O()
local AqN=KHJ.chaser
local pqf=AqN and(AqN.d-AqN.p.kill)or math.huge
local ieB=AqN and AqN.speed>S4O+0.5
local JTs=IFf()
for qtW,Twj in ipairs(WdK())do
if JTs and KXx(Twj.pos,JTs.Position)<13 and(l77()or AqN or A5O(Twj.pos)<35)
and K8r(function(H5V)return H5V=="ChristmasCookie"end)then return end
end
local V29=T5U.PlayMode=="AbsoluteGrind"
local xB0=tonumber(r5Y("Floor"))or 1


if ggZ<ZM7 and os.clock()>(nUR.healBlockUntil or 0)and(not V29 or(ggZ<=1 and xB0>=10))then
if(ZM7-ggZ>=2 or ggZ<=1)and K8r(function(qFE)return qFE=="HealthKit"end)then nUR.healWatch={at=os.clock(),hp=ggZ}return end
if K8r(function(t4E)return t4E=="Bandage"end)then nUR.healWatch={at=os.clock(),hp=ggZ}return end
end
if V29 and not ShP("InElevator")and r5Y("FloorActive")and not wLs()and not nUR.interacting then

if K8r(function(VtA)return VtA=="SpeedCandy"or VtA=="Chocolate"or VtA=="ChocolateBox"or VtA=="PopBottle"or VtA=="Pop"end)then return end
end
if AqN then
if pqf<9 and K8r(function(BcN)return BcN=="SmokeBomb"end)then return end
if pqf<10 and WmY<25 and K8r(function(ILg)return ILg=="EjectButton"end)then return end
if pqf<14 and ieB and K8r(function(h5c)return h5c=="SpeedCandy"end)then return end
if WmY<30 and K8r(function(QQl)return QQl=="PopBottle"or QQl=="Pop"or QQl=="Chocolate"or QQl=="ChocolateBox"end)then return end
elseif KHJ.seen and K8r(function(ks5)return ks5=="StealthCandy"end)then
return
end

if not ShP("InElevator")and r5Y("FloorActive")and not AqN and KHJ.nearest>22
and not nUR.interacting and not(BuK and BuK:FindFirstChild("BoxAbilityActive"))
and K8r(function(t7G)return Kof[t7G]==true end)then return end

if WmY<TdH*0.35 and KHJ.nearest>60 and K8r(function(Cql)return Cql=="ProteinBar"or Cql=="StaminaCandy"end)then return end
if WmY<12 and K8r(function(SBo)return SBo=="Pop"or SBo=="PopBottle"end)then return end
end


local Fgc={}
local function WQK()
if not(NAV and T5U.Autoplay and T5U.OpenPresents and ygW())then return end
local JMj=os.clock()
if JMj-Hpq<1.2 or ShP("InElevator")or not r5Y("FloorActive")then return end
local tzS=Vh6()
if not tzS or tzS.Parent~=cSh()or LIM:GetAttribute("DropMode")or tzS:GetAttribute("DropMode")
or TQT.input:GetFocusedTextBox()then return end
local HbX=yP2()
for urd=1,4 do
if HbX[urd]~="ChristmasPresent"then
Fgc[urd]=nil
elseif JMj>=(Fgc[urd]or 0)then
local aYp=l3O()
if aYp.chaser or aYp.seen or Ha9()then return end
if mmQ(urd,"ChristmasPresent")then
Fgc[urd]=JMj+5
SLK="Opening a present"
end
return
end
end
end
TQT.spawn(function()
while NAV do
pcall(GYW)
pcall(WQK)
task.wait(0.25)
end
end)
end






local OoO={}
nUR.ability=OoO
do
local function oFp()
local G8w=Vh6()
local l7T=G8w and G8w:FindFirstChild("Abilities")
local LMI=l7T and l7T:FindFirstChild("Ability1")
if not LMI then return false end
local jvu=LMI:FindFirstChild("CurrentCooldown")
return not jvu or jvu.Value<=0
end

local function APD()
local qKY=Vh6()
local sMm=qKY and qKY.Abilities:FindFirstChild("Ability1")
local KSY=sMm and sMm:FindFirstChild("AbilityCost")
return KSY and tonumber(KSY.Value)or 0
end
local function UWq()
local z6I=r5Y()
local ufV=z6I and z6I:FindFirstChild("PlayerStats")
local VNo=ufV and ufV:FindFirstChild(LIM.Name)
local Os6=VNo and VNo:FindFirstChild("SurvivalPoints")
return Os6 and tonumber(Os6.Value)or 0
end

local function waG()
local Y9A={}
for eif,Vdk in ipairs(grN:GetPlayers())do
local DQL=Vdk~=LIM and Vdk.Character
local hcl=DQL and DQL:FindFirstChildOfClass("Humanoid")
if hcl and hcl.Health>0 and DQL.Parent==cSh()then
local nWU=DQL:GetPivot().Position

local Md5=math.huge
for j8j,xbt in ipairs(l3O().list)do
if xbt.target==DQL then Md5=math.min(Md5,KXx(xbt.pos,nWU))end
end
local pYU=DQL:FindFirstChild("Decoding")
Y9A[#Y9A+1]={c=DQL,hp=hcl.Health,maxHp=hcl.MaxHealth,pos=nWU,safe=A5O(nWU),
chased=Md5,extracting=pYU~=nil and pYU.Value~=nil,treadmill=DQL:GetAttribute("TreadmillMode")or DQL:GetAttribute("TreadmillForceMovement"),d=IFf()and KXx(nWU,IFf().Position)or math.huge}
end
end
return Y9A
end
local function bhq()
local uJ1,nWk,OyT=IFf(),nil,math.huge
for g8X,TDn in ipairs(I6o())do
local YM7=amy(TDn)
if uJ1 and YM7 and T5N(TDn,"Completed")==false then
local JAu=KXx(YM7.Position,uJ1.Position)
if JAu<OyT then nWk,OyT=TDn,JAu end
end
end
return nWk,OyT
end
local function Hy7()
local O0j=l3O()
local f0k=O0j.chaser
local Q6V=in7()
local tZ7=IFf()
local ZgC,PQe=bhq()
local fIO=0
for Rrb=1,3 do if not yP2()[Rrb]then fIO+=1 end end

local Tqd=0
local y0M=false
for cQj,gNq in ipairs(O0j.list)do
if not gNq.recalled and not uUH(gNq.m,gNq.p)and not gNq.busy then
if gNq.d<26 then Tqd+=1 end
if gNq.p.lethal and gNq.d<32 then y0M=true end
end
end
local PQC=nKX
local FHX=(tZ7 and PQC and PQC.room==ZTa()and nUR.inPocket and nUR.inPocket(PQC,tZ7.Position))==true
local edt=(FHX and O0j.nearest<32)
or((nUR.stuck or 0)>0.35 and O0j.nearest<26)
or(Tqd>=2 and O0j.nearest<22)
return{
machineDist=PQe,freeSlots=fIO,cost=APD(),tapes=UWq(),mates=waG,
th=O0j,chaser=f0k,gap=f0k and(f0k.d-f0k.p.kill)or math.huge,
seen=O0j.seen,nearest=O0j.nearest,onMachine=wLs(),
hp=Q6V and Q6V.Health or 0,maxHp=Q6V and Q6V.MaxHealth or 3,
stamina=ShP("CurrentStamina")or 0,maxStamina=ShP("Stamina")or 100,
status=fKt,cornered=edt,threatsClose=Tqd,lethalClose=y0M,
}
end
local function C1i(D1J,WBF)return D1J.chaser~=nil and D1J.gap<WBF end
local function La2(IL4)return IL4.cost<=0 or IL4.tapes>=IL4.cost end


OoO.policy={

Toodles=function()return true,"random buff"end,

Blott=function(rB7)
if not La2(rB7)then return false end
return C1i(rB7,16)or(rB7.cornered and rB7.nearest<26)or(rB7.threatsClose>=2 and rB7.nearest<24),"decoy"
end,

Bobette=function(QTt)
if T5U.AutoBox then return C1i(QTt,10)or(QTt.cornered and QTt.nearest<22),"box"end
return(C1i(QTt,6)or(QTt.cornered and QTt.nearest<20)or(C1i(QTt,14)and QTt.stamina<25))and QTt.hp<=2,"box"
end,

Brightney=function()return r5Y("BlackOut")==true,"night light"end,

Brusha=function(fUO)return not fUO.onMachine and fUO.machineDist<9 and not fUO.chaser,"paint machine"end,

Coal=function(YV0)return C1i(YV0,28)and YV0.chaser.d-YV0.chaser.p.kill>7,"avalanche"end,

Cocoa=function(jGE)return not jGE.onMachine and jGE.machineDist<9 and jGE.freeSlots>0 and not jGE.chaser,"bonbon"end,


Connie=function(cjJ)
if cjJ.chaser and cjJ.chaser.p.lethal then return false end
if cjJ.lethalClose and not cjJ.chaser then return false end
local gk7=C1i(cjJ,20)
local NE0=C1i(cjJ,28)and cjJ.stamina<30
local y9N=cjJ.seen and cjJ.nearest<18
local uAN=cjJ.cornered and cjJ.nearest<28
local Kg5=cjJ.threatsClose>=2 and cjJ.nearest<24
return(gk7 or NE0 or y9N or uAN or Kg5),"haunting escape"
end,

Cosmo=function(dGl)
if dGl.hp<3 then return false end
for q64,lhG in ipairs(dGl.mates())do
if lhG.hp<=1 and lhG.hp<lhG.maxHp then return true,"heart to "..lhG.c.Name,lhG.c end
end
return false
end,

Flutter=function(Z7N)
return C1i(Z7N,12)or(Z7N.cornered and Z7N.nearest<20)or(C1i(Z7N,20)and Z7N.stamina<25),"dash"
end,

Flyte=function(aIl)
return C1i(aIl,25)or(aIl.threatsClose>=2 and aIl.nearest<26)or(l77()and aIl.chaser~=nil),"gust"
end,

Gigi=function(nCu)return nCu.freeSlots>0 and not nCu.chaser,"surprise item"end,

Glisten=function(IpD)
if not(C1i(IpD,10)or(IpD.cornered and IpD.nearest<20)or(IpD.threatsClose>=2 and C1i(IpD,18)))then return false end
for Sop,Dh5 in ipairs(IpD.mates())do
if Dh5.safe>45 and KXx(Dh5.pos,IpD.chaser and IpD.chaser.pos or Dh5.pos)>45 and IFf()and KXx(Dh5.pos,IFf().Position)<78 then return true,"reflect to "..Dh5.c.Name,Dh5.c end
end
return false
end,
}
local function bkI(mv1)
local Uj0=IFf()
return Uj0 and not NtV(Uj0.Position,mv1+Vector3.new(0,1.5,0))
end
local GjE=OoO.policy

GjE.Goob=function(Dsl)
if Dsl.chaser then return false end
for LXh,Vuc in ipairs(Dsl.mates())do
if Vuc.d<72 and Vuc.chased<14 and not Vuc.extracting and bkI(Vuc.pos)then return true,"hug "..Vuc.c.Name,Vuc.c end
end
return false
end

GjE.Gourdy=function(Y3k)
for szc,Rw3 in ipairs(Y3k.mates())do if Rw3.d<12 then return true,"trick or treat"end end
return false
end

GjE.Rudie=function(TvO)
return C1i(TvO,11)or(TvO.cornered and TvO.nearest<20)or(C1i(TvO,20)and TvO.stamina<25),"antler charge"
end

GjE.Scraps=function(WbG)
if not(C1i(WbG,14)or(WbG.cornered and WbG.nearest<22)or(WbG.threatsClose>=2 and C1i(WbG,20)))then return false end
for SeM,V5J in ipairs(WbG.mates())do
if V5J.d>25 and V5J.d<78 and V5J.safe>40 and KXx(V5J.pos,WbG.chaser and WbG.chaser.pos or V5J.pos)>40 and bkI(V5J.pos)then return true,"grapple to "..V5J.c.Name,V5J.c end
end
return false
end

GjE.Pebble=function(lNn)
if lNn.hp<=1 then return false end
if T5U.PlayMode=="Distractor"and not lNn.chaser and lNn.nearest<55 then
return true,"speak (pull aggro)"
end
for n6L,d0l in ipairs(lNn.mates())do
if d0l.hp<=1 and d0l.chased<18 and d0l.d<50 then return true,"speak (save "..d0l.c.Name..")"end
end
return false
end

GjE.Shelly=function(jvK)
for nZz,OKy in ipairs(jvK.mates())do
if OKy.extracting and OKy.d<58 then return true,"inspire "..OKy.c.Name,OKy.c end
end
return false
end

GjE.Soulvester=function(Z91)
if Z91.hp<2 then return false end
for uQ4,a4v in ipairs(Z91.mates())do
if a4v.chased<10 and a4v.d<58 and not a4v.c:GetAttribute("GuardedBy")then return true,"shield "..a4v.c.Name,a4v.c end
end
return false
end

GjE.Sprout=function(ajr)
if not La2(ajr)then return false end
local eKE
for wiH,EgE in ipairs(ajr.mates())do
if EgE.hp<EgE.maxHp and EgE.d<58 and(not eKE or EgE.hp<eKE.hp)then eKE=EgE end
end
if eKE then return true,"heal "..eKE.c.Name,eKE.c end
return false
end

GjE.Teagan=function(tIM)return tIM.hp<tIM.maxHp and La2(tIM)and tIM.tapes>=75,"tea time"end

GjE.Tisha=function(tX8)
for yUN,G4c in ipairs(tX8.mates())do if G4c.d<36 and(G4c.chased<25 or G4c.treadmill or l77())then return true,"tidy up"end end
return false
end
GjE.Astro=function(apz)
for WdO,lWw in ipairs(apz.mates())do
if lWw.d<=50 then
local SYA=lWw.c:FindFirstChild("Stats")
local IkT=SYA and SYA:FindFirstChild("CurrentStamina")
local xf4=SYA and SYA:FindFirstChild("Stamina")
if IkT and xf4 and xf4.Value>0 then
local dS6=IkT.Value/xf4.Value
if dS6<0.2 or(dS6<0.5 and(lWw.chased<35 or l77()))then
return true,"restore team stamina"
end
end
end
end
return false
end

local Ehq,Tzg,TQt
GjE.Vee=function(X96)
if Ehq~=ZTa()or Tzg~=r5Y("Floor")or TQt~=Vh6()then return true,"opening mic check"end
return X96.seen or X96.chaser~=nil or(kGZ()>1 and r5Y("BlackOut")==true),"mic check"
end
GjE.Blot=GjE.Blott

GjE.Waxwell=function()return true,"ignite"end


GjE.Ginger=function(Gbe)
if not La2(Gbe)or C1i(Gbe,25)then return false end
for DiC,Ijq in ipairs(Gbe.mates())do
local cA6=Ijq.c:FindFirstChild("HumanoidRootPart")
local smq=cA6 and cA6:FindFirstChild("GingerHealPrompt")
local Cf3=smq and math.min(26,math.max(8,smq.MaxActivationDistance-0.5))or 0
if Ijq.hp<Ijq.maxHp and smq and smq.Enabled and Ijq.d<=Cf3 then
return true,"heal "..Ijq.c.Name,Ijq.c,smq
end
end
return false
end

GjE.Squirm=function(q8s)return not q8s.onMachine and q8s.machineDist<9 and not q8s.chaser,"book snack"end

OoO.hold={Astro=1,Squirm=4,Ginger=2.1}
OoO.allowOnMachine={Toodles=true}
local H2t=-math.huge
local NNL,sen,o9G
function OoO.tryUse()
if not((T5U.AutoBox or(T5U.UseAbility and T5U.Autoplay))and ygW())then return end
if ShP("InElevator")or not r5Y("FloorActive")then return end
local QzW=Vh6()
local Oyl=QzW and QzW:GetAttribute("ToonName")
local HGA=T5U.UseAbility and T5U.Autoplay
if not HGA and not(T5U.AutoBox and Oyl=="Bobette")then return end
if T5U.AutoBox and Oyl=="Bobette"and(TQT.input:GetFocusedTextBox()or TQT.travelTween)then return end

if QzW and QzW:FindFirstChild("BoxAbilityActive")then
OoO.pending=nil
if not HGA then return end
local Xif=l3O()
if not Xif.chaser and Xif.nearest>30 and os.clock()-H2t>1.5 then
H2t=os.clock()
RbS(HgB.UseAbility,0.08)
end
return
end
local CC2,U6B=ZTa(),r5Y("Floor")
if QzW~=NNL or CC2~=sen or U6B~=o9G then
NNL,sen,o9G=QzW,CC2,U6B
OoO.opening,OoO.pending,OoO.backoff=nil,nil,nil
end
local ylM=Oyl and OoO.policy[Oyl]

if OoO.pending and os.clock()-OoO.pending>1.5 then
if oFp()then OoO.backoff=os.clock()+8
elseif OoO.opening then Ehq,Tzg,TQt=OoO.opening[1],OoO.opening[2],OoO.opening[3]end
OoO.opening=nil
OoO.pending=nil
end
if os.clock()<(OoO.backoff or 0)or os.clock()<(OoO.holdingUntil or 0)then return end
if OoO.pending or not ylM or not oFp()or os.clock()-H2t<1 then return end
if wLs()and not OoO.allowOnMachine[Oyl]then return end
local pIm,qHG,YEH,fjD=ylM(Hy7())
if pIm and fjD then
local qth=math.clamp(math.max(tonumber(fjD.HoldDuration)or 0,OoO.hold[Oyl]or 0),0.15,5)
H2t=os.clock()
OoO.holdingUntil=H2t+qth+0.4
OoO.pending=H2t+qth
SLK="Ability: "..qHG
GiO()
local fkQ=pcall(function()fjD:InputHoldBegin()end)
if fkQ then
local RUi=os.clock()+qth+0.25
local RSz=YEH and YEH:FindFirstChildOfClass("Humanoid")
local aQP=false
while NAV and T5U.Autoplay and T5U.UseAbility and ygW()and r5Y("FloorActive")and not ShP("InElevator")and os.clock()<RUi do
task.wait(0.05)
if not fjD.Parent or not fjD.Enabled then break end
if RSz and RSz.Health>=RSz.MaxHealth then break end
local nse,LJ4=IFf(),C8D(fjD.Parent)
if not nse or not LJ4 or(nse.Position-LJ4).Magnitude>fjD.MaxActivationDistance+1 then aQP=true;break end
if Ha9()then aQP=true;break end
end
pcall(function()fjD:InputHoldEnd()end)
if aQP then OoO.pending=nil end
end
OoO.holdingUntil=0
OoO.backoff=os.clock()+3
elseif pIm then
if YEH then

local xlX=LIM:GetMouse().Target
if not xlX or not xlX:IsDescendantOf(YEH)then return end
end
if game:GetService("UserInputService"):GetFocusedTextBox()then return end
H2t=os.clock()
local kjW=tonumber(QzW:GetAttribute("HoldAbilityDuration"))
local kYp=(kjW and kjW>0)and kjW or OoO.hold[Oyl]
if kYp and kYp>0 then
OoO.holdingUntil=H2t+kYp+0.4
end

OoO.pending=H2t+(kYp or 0)
if Oyl=="Vee"and qHG=="opening mic check"then
OoO.opening={ZTa(),r5Y("Floor"),QzW}
end
RbS(HgB.UseAbility,(kYp and kYp>0)and(kYp+0.35)or 0.08)
SLK="Ability: "..tostring(qHG or Oyl)
end
end
TQT.spawn(function()
while NAV do
pcall(OoO.tryUse)
task.wait(0.2)
end
end)
end





do
local fXc={}
nUR.gifts=fXc
local CqJ=oIa()
local feD=-math.huge
local function w7U()
return NAV and T5U.Presents and T5U.Autoplay and ygW()and r5Y()~=nil and pLd:GetAttribute("Christmas26")==true
end

local function LoS()
return w7U()and r5Y("FloorActive")==true and not ShP("InElevator")
end
local function zQ8()
if not w7U()then return false end
if not ShP("InElevator")then return r5Y("FloorActive")==true end
local g9G=workspace:FindFirstChild("Elevators")
local JGD=g9G and g9G:FindFirstChild("Elevator")
if not JGD then return false end


local NJx,bfD=JGD:FindFirstChild("ElevatorDoor"),JGD:FindFirstChild("Positions")
local Xx1,RJh=bfD and bfD:FindFirstChild("DoorOpen"),bfD and bfD:FindFirstChild("DoorClose")
if NJx and NJx:IsA("Model")and Xx1 and RJh then
local FiU=NJx:GetPivot().Position
return(FiU-Xx1.Position).Magnitude<(FiU-RJh.Position).Magnitude
end
local adE=JGD:FindFirstChild("Opened")
return adE~=nil and adE.Value==true
end
local function mwn()
local dGe=Vh6()
return dGe~=nil and dGe:GetAttribute("Christmas26Present")~=nil
end




local Bx8={
[1]={low=0.50,mid=0.75,gifts=1,machines=1},
[2]={low=0.55,mid=0.80,gifts=2,machines=1},
[3]={low=0.55,mid=0.80,gifts=2,machines=1},
[4]={low=0.45,mid=0.70,gifts=1,machines=1},
[5]={low=0.45,mid=0.70,gifts=1,machines=1},
[6]={low=0.35,mid=0.65,gifts=1,machines=2},
[7]={low=0.35,mid=0.60,gifts=1,machines=2},
[8]={low=0.30,mid=0.55,gifts=1,machines=3},
}
local function nQY()
local led=0
for e8S,PC9 in ipairs(rih())do
local AUg=PC9:FindFirstChildOfClass("Humanoid")
if AUg and AUg.Health>0 then led+=1 end
end
if led<=0 then led=#grN:GetPlayers()end
return math.clamp(led,1,8)
end
local function u1s()
return Bx8[nQY()]
end
local function C3S()
for ANI,dJ2 in ipairs(l3O().list)do
local LeE=tostring(dJ2.m and dJ2.m.Name or"")
local hH9=tostring(dJ2.p and dJ2.p.name or"")
if LeE=="BlueBobette"or hH9=="Blue Bobette"or LeE:lower():find("bluebobette",1,true)then
return true
end
end
return false
end
local function uIw()
local Jpf,LEA=pLd and pLd:GetAttribute("Cheer"),pLd and pLd:GetAttribute("CheerMax")
if type(Jpf)~="number"or type(LEA)~="number"or LEA<=0 then return nil end
return Jpf/LEA
end
local z7C,DRK=false,false
local function K3Y()
if not w7U()then return false end
local ahh=C3S()
local Giw=uIw()
local cK8=Giw~=nil and Giw<0.25
if ahh and not DRK then
DRK=true
if T5U.MonsterAlerts then qgB("Blue Bobette!","All effort on presents, grabbing Ichor on the way.","Threat")end
elseif not ahh then
DRK=false
end
if cK8 and not z7C then
z7C=true
if T5U.MonsterAlerts then qgB("Cheer critical (<25%)!","Doubled urgency, presents ASAP until recovered.","Threat")end
elseif Giw~=nil and Giw>=0.30 then
z7C=false
end
if ahh or cK8 then
fXc.needMachine=false
fXc.machineQuota=0
return true
end
return false
end
fXc.urgent=K3Y
local function c5B()
local N54=Vh6()
if K3Y()then return 1 end
if N54 and T93:HasTag(N54,"BobetteNaughty")then return 1 end
local tV8=uIw()
if T5U.PlayMode=="Survivalist"then
if tV8~=nil and tV8<0.85 then return 1 end
return 2
end
if tV8==nil then return 2 end
local GeB=u1s()
local cKx=T5U.PlayMode=="Extractor"and math.max(0.25,GeB.low-0.10)or GeB.low
local Z1b=T5U.PlayMode=="Extractor"and math.max(cKx+0.15,GeB.mid-0.10)or GeB.mid
if tV8<cKx then return 1 end
return tV8<=Z1b and 2 or 3
end
fXc.level=c5B
fXc.giftCount=0
fXc.machineQuota=0
fXc.needMachine=false
fXc.onMachineDone=function()
if fXc.machineQuota>0 then
fXc.machineQuota-=1
if fXc.machineQuota<=0 then
fXc.needMachine=false
end
else
fXc.needMachine=false
end
end
fXc.resetQuota=function()
fXc.giftCount=0
fXc.machineQuota=0
fXc.needMachine=false
z7C=false
DRK=false
end
local function FxI(ezZ,ZrC)
local eOG,sD6,krJ=IFf(),nil,math.huge
for Siy,NqT in ipairs(rih())do
local ZXB=NqT:FindFirstChildOfClass("Humanoid")
local QFa=NqT:FindFirstChild("HumanoidRootPart")
if eOG and NqT~=Vh6()and ZXB and ZXB.Health>0 and QFa and(ezZ or os.clock()>=(CqJ[NqT]or 0))then
local efY=ZrC and(QFa.Position-eOG.Position).Magnitude or KXx(QFa.Position,eOG.Position)
if efY<krJ then sD6,krJ=NqT,efY end
end
end
return sD6,krJ
end
local function TWM(v7Z)
local e5l=v7Z and v7Z:FindFirstChild("Config")
local nIe=e5l and e5l:FindFirstChild("ModuleName")
return nIe and nIe.Value or""
end
local function cQY(UXt,v1P,teY)
local gM4=EEC:FindFirstChild("Events")
gM4=gM4 and gM4:FindFirstChild("Christmas26Gift")
if not gM4 then return end

local PGA="Generic:1"
pcall(function()
local aVa=require(EEC.Modules.Christmas26.Christmas26GiftLines)
if type(aVa.wheel)~="function"then return end
local O0q=aVa.wheel(TWM(Vh6()),TWM(UXt))
if type(O0q)~="table"or#O0q==0 then return end
local RiW=O0q[math.random(#O0q)]
if type(RiW)=="table"and type(RiW.key)=="string"and RiW.key~=""then PGA=RiW.key end
end)

if TQT.generation~=teY or v1P~=Vh6()or not mwn()or not zQ8()then return end
local LVe,NFw=cSh(),IFf()
if not LVe or v1P.Parent~=LVe or UXt.Parent~=LVe or not NFw then return end
local FBf,iEn=UXt:FindFirstChildOfClass("Humanoid"),UXt:FindFirstChild("HumanoidRootPart")
if not FBf or FBf.Health<=0 or not iEn then return end
local jSr=(iEn.Position-NFw.Position).Magnitude
if jSr>20 or(not ShP("InElevator")and jSr>=19)then return end
gM4:FireServer("Give",UXt,PGA)
feD=os.clock()

if K3Y()then
fXc.giftCount=0
fXc.machineQuota=0
fXc.needMachine=false
else

local yWP=u1s()
local JXZ=T5U.PlayMode=="Survivalist"and 2 or yWP.gifts
local ijU=T5U.PlayMode=="Extractor"and math.max(yWP.machines,2)or(T5U.PlayMode=="Survivalist"and 1 or yWP.machines)
local A6P=uIw()
fXc.giftCount+=1
if T5U.PlayMode=="Survivalist"and(A6P==nil or A6P<0.85)then
fXc.needMachine=false
elseif fXc.giftCount>=JXZ and#cy1()>0 then
fXc.giftCount=0
fXc.machineQuota=ijU
fXc.needMachine=true
end
end
SLK="Giving a present to "..UXt.Name
end

local function G5j()
if os.clock()-feD<2 or not mwn()or not zQ8()then return end
local klP,gjL=Vh6(),TQT.generation
local Sig,e0w=FxI(true,true)
if not Sig or e0w>20 then return end
if not ShP("InElevator")then
if e0w>=18 then return end
task.wait(0.4+math.random()*0.5)
end
cQY(Sig,klP,gjL)
end
TQT.spawn(function()
while NAV do
pcall(G5j)
task.wait(0.3)
end
end)
local function qNP(OqM)
return nHi(OqM)==0 and not SHY(OqM,1.1)and not nUR.nearSatchel(OqM)
end
local function FAS(bnO,Soq)
local GM1,FkA=ZTa(),IFf()
local xCW=GM1 and GM1:FindFirstChild("Christmas26Presents")
local Paq,jpl=nil,bnO
for saw,ro2 in ipairs(xCW and xCW:GetChildren()or{})do

if ro2==Soq then continue end
local j5x=ro2:FindFirstChildWhichIsA("ProximityPrompt",true)
if FkA and j5x and j5x.Enabled and os.clock()>=(CqJ[ro2]or 0)then
local stZ=C8D(j5x.Parent)
local KCa=stZ and KXx(stZ,FkA.Position)or math.huge
if KCa<jpl and qNP(stZ)then Paq,jpl=ro2,KCa end
end
end
return Paq
end


local function kPM(pCy,gZK,jfC)
local nlJ=pCy:FindFirstChildWhichIsA("ProximityPrompt",true)
local U0v=nlJ and nlJ.Parent
local cMM=U0v and C8D(U0v)
local function XJy()
return jfC()or mwn()~=gZK or not pCy.Parent
or nlJ.Parent~=U0v or not nlJ.Enabled or not nlJ:IsDescendantOf(pCy)
end
if not cMM or XJy()then return false end
local MZk=math.clamp(nlJ.MaxActivationDistance-1,1,gZK and 8 or 6)
local Y8t=gZK and"To tree"or"To present"
local pEI=IFf()
if not pEI then return false end
if(pEI.Position-cMM).Magnitude>nlJ.MaxActivationDistance then
if not nUR.approachPrompt(cMM,U0v,nlJ,XJy,Y8t,MZk)or XJy()then return false end
end
local AlS=C8D(U0v)
pEI=IFf()
if not pEI or not AlS or(pEI.Position-AlS).Magnitude>nlJ.MaxActivationDistance then return false end
nUR.interacting=true
u74(nlJ.HoldDuration)
nUR.interacting=false
return true
end

fXc.next=function()
if not LoS()then return nil end
local i8p=IFf()
if not i8p then return nil end
local B2U=c5B()
local aYA=B2U==3 and T5U.ItemDetour or(B2U==1 and 260 or(T5U.PlayMode=="Extractor"and 110 or 160))
local ZBP=T93:GetTagged("Christmas26GiftTree")[1]
local WZy=ZBP and ZBP:IsDescendantOf(workspace)and C8D(ZBP)
local UW5=TQT.generation
local function kzH()
return not LoS()or TQT.generation~=UW5 or l77()or nUR.departureSeconds()~=nil
or Ha9()
end
if mwn()then
local f5H,qhf=FxI()
if f5H then

if qhf<18 or qhf>aYA then return nil end
return function()
fKt="Delivering a present"
local GqE=f5H:GetPivot().Position
local W0b=f4K(GqE,14,function()
return kzH()or not mwn()or f5H.Parent~=cSh()or(f5H:GetPivot().Position-GqE).Magnitude>12
end,16)
if not W0b and(f5H:GetPivot().Position-GqE).Magnitude<=12 then CqJ[f5H]=os.clock()+8 end
end
end
if not FxI(true)and WZy and os.clock()>=(CqJ[ZBP]or 0)and KXx(WZy,i8p.Position)<aYA then
return function()
fKt="Putting a present under the tree"
if kPM(ZBP,true,kzH)then
task.wait(0.6)
if not mwn()and not K3Y()then
local Vs8=u1s()
local kQe=T5U.PlayMode=="Survivalist"and 2 or Vs8.gifts
local rAm=T5U.PlayMode=="Extractor"and math.max(Vs8.machines,2)or(T5U.PlayMode=="Survivalist"and 1 or Vs8.machines)
local yhc=uIw()
fXc.giftCount+=1
if T5U.PlayMode=="Survivalist"and yhc~=nil and yhc<0.85 then
fXc.needMachine=false
elseif fXc.giftCount>=kQe and#cy1()>0 then
fXc.giftCount=0
fXc.machineQuota=rAm
fXc.needMachine=true
end
end
end
if mwn()then CqJ[ZBP]=os.clock()+15 end
end
end
return nil
end
if not(FxI(true)or WZy)then return nil end
local jMe=FAS(aYA,ZBP)
if not jMe then return nil end
return function()
fKt="Fetching a present"
CqJ[jMe]=os.clock()+8
if kPM(jMe,false,kzH)then task.wait(0.4)end
end
end
end


function nUR.gifts.run()
local je4=nUR.gifts.next()
if je4 then je4()return true end
return false
end

function nUR.gifts.pressing()
if T5U.PlayMode=="AbsoluteGrind"then
return nUR.gifts.urgent()and nUR.gifts.next()~=nil
end
if not nUR.gifts.urgent()and nUR.gifts.needMachine and#cy1()>0 then return false end
return nUR.gifts.level()==1 and nUR.gifts.next()~=nil
end



local function TuV()
for eT9,SWz in ipairs(l3O().list)do
if SWz.p.kind=="gourdy"and SWz.m:GetAttribute("IsStationary")~=false then
local HG7=tonumber(SWz.m:GetAttribute("GourdyRagePercent"))or 0
if HG7>=70 then return SWz end
end
end
end
local function wVQ(EXK)
local t5o=EXK.m:FindFirstChild("HumanoidRootPart")
local YCf=t5o and t5o:FindFirstChild("GourdyFeedPrompt",true)
if not(YCf and pxz())then return false end
fKt="Feeding Gourdy"
if f4K(t5o.Position,6,Ha9)then
u74(YCf.HoldDuration)
task.wait(0.4)
end
return true
end






do
local function HvQ(RLZ)
local lnq=RLZ:FindFirstChild("HumanoidRootPart")
local GzH=lnq and lnq:FindFirstChild("RageGUI")
local SQq=GzH and GzH:FindFirstChild("MaxFrame")
SQq=SQq and SQq:FindFirstChild("CurrentFrame")
if SQq and SQq:IsA("GuiObject")then return SQq.Size.X.Scale end
return RLZ:GetAttribute("GlistenRageTier")=="normal"and 0.5 or 0
end
local function nus(boC)
for hlt,KU4 in ipairs(WdK())do
if KXx(KU4.pos,boC)<23 then return true end
end
return false
end


nUR.glistenNeeds=function()
if T5U.Glisten==false then return nil end
for Xyy,kVO in ipairs(l3O().list)do
if kVO.p.kind=="glisten"and not kVO.m:GetAttribute("GlistenActivated")then
local krB=HvQ(kVO.m)
local mKd=nUR.glistenSit==kVO.m
if krB>=(mKd and 0.12 or 0.5)and not nus(kVO.pos)then return kVO,krB end
end
end
nUR.glistenSit=nil
return nil
end
nUR.babysitGlisten=function(GF1)
local PNa=GF1.m
nUR.glistenSit=PNa
local function ZvL()
return not T5U.Glisten or Ha9()or l77()or not PNa.Parent or PNa:GetAttribute("GlistenActivated")==true
end
local FXf=os.clock()+30
while NAV and T5U.Autoplay and os.clock()<FXf do
local Oc7=IFf()
if not Oc7 or ZvL()then return end
local mCx=lAg(PNa)
local gqE=HvQ(PNa)
if gqE<0.12 or nus(mCx)then nUR.glistenSit=nil return end
local teX=(mCx-Oc7.Position).Magnitude
local QZy=NtV(mCx+Vector3.new(0,1.5,0),Oc7.Position)
fKt=("Calming Glisten (%d%%)"):format(gqE*100)
if teX>20 or QZy then

if not f4K(mCx,QZy and 8 or 14,function()
return ZvL()or(lAg(PNa)-mCx).Magnitude>10
end,16)then task.wait(0.2)end
else
task.wait(0.2)
end
end
end
end







do
local cax={spot=nil,spotAt=0,logged=nil}
nUR.event=cax
cax.goals=function()
local c6f={targets={},sites={}}
for rPK,HXr in ipairs(T93:GetTagged("DessaGoal"))do
if HXr:IsDescendantOf(workspace)then
local Gpd=C8D(HXr)
if Gpd then
local zig=HXr:GetAttribute("DessaGoalOwner")
local dlh=zig==nil or zig==LIM.UserId
if HXr:GetAttribute("DessaGoalStyle")=="Target"or HXr:GetAttribute("DessaProtected")~=nil then
c6f.targets[#c6f.targets+1]={inst=HXr,pos=Gpd}
if dlh and not c6f.ownTarget then c6f.ownTarget=c6f.targets[#c6f.targets]end
else
c6f.sites[#c6f.sites+1]={inst=HXr,pos=Gpd}
if dlh and not c6f.ownSite then c6f.ownSite=c6f.sites[#c6f.sites]end
end
end
end
end
c6f.any=#c6f.targets+#c6f.sites>0
return c6f
end

cax.active=function()
if not r5Y("FloorActive")then return false end
local Hcw=cax.goals()
if Hcw.any then return true,Hcw end
if nUR.floorActiveAt and os.clock()-nUR.floorActiveAt<2.5 then return false,Hcw end

if nUR.isLabs()and#I6o()==0 and#yfc()==0 and r5Y()~=nil and(r5Y():GetAttribute("ComboRound")==true or r5Y():GetAttribute("IceHeadStomp")==true or string.find(tostring(r5Y():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
return false,Hcw
end
return#I6o()==0 and(r5Y("RequiredGenerators")or 0)>0 and not l77(),Hcw
end

cax.log=function(MFz)
if not T5U.RecordDiagnostics then return end
local raL=tostring(r5Y("Message")or"")
local KgY=tostring(r5Y("Floor")).."|"..raL
if cax.logged==KgY then return end
cax.logged=KgY
local VFx={("%s floor %s msg=%q"):format(os.date("%H:%M:%S"),tostring(r5Y("Floor")),raL)}
for gOz,XQX in ipairs(MFz.targets)do VFx[#VFx+1]="  target "..XQX.inst:GetFullName()end
for c5u,yJv in ipairs(MFz.sites)do VFx[#VFx+1]="  site "..yJv.inst:GetFullName().." ("..yJv.inst.ClassName..")"end
local HQ1=LIM:FindFirstChildOfClass("PlayerGui")
local x7B={}
for KNK,iZT in ipairs(HQ1 and HQ1:GetChildren()or{})do if iZT:IsA("ScreenGui")and iZT.Enabled then x7B[#x7B+1]=iZT.Name end end
VFx[#VFx+1]="  guis "..table.concat(x7B,",")
TQT.logReport("dandy_events.log",table.concat(VFx,"\n").."\n")
end

local function pIT(jTz,SnC)
local B34=0
for b9j,zDX in ipairs(SnC.targets)do
local uBm=KXx(jTz,zDX.pos)
if uBm<70 then B34+=(70-uBm)*3 end
end
for tH7,wPm in ipairs(SnC.sites)do
local K3U=KXx(jTz,wPm.pos)
if K3U<35 then B34+=(35-K3U)*2 end
end
return B34
end
local function YX8(dJN)
local fGS,hVd=nKX,IFf()
if not(fGS and hVd and fGS.room==ZTa())then fGS=VYw()end
if not(fGS and hVd)then return nil end
local lNJ=GWg(fGS)
if not lNJ then return nil end
local nNe,pKO
for VA6=1,160 do
local XmJ,lMg=math.random(0,fGS.w-1),math.random(0,fGS.h-1)
local NDd=lMg*fGS.w+XmJ
if lNJ[NDd]then
local oio=FVM(fGS,NDd)
local rUC=dUg(oio,hVd,nil)
if rUC>-math.huge then
rUC-=pIT(oio,dJN)


if not pKO or rUC>pKO then nNe,pKO=oio,rUC end
end
end
end
return nNe
end


local function EBX()return#WdK()==0 end
cax.run=function(IDg)
cax.log(IDg)
local PCk=IFf()
if not PCk then return end
if EBX()and IDg.ownTarget and IDg.ownSite then
local yc4,gM2=IDg.ownTarget,IDg.ownSite
local cLN=l3O().chaser
fKt="Event: leading the marked Twisted to the cage (last toon)"
if cLN and cLN.m==yc4.inst then


local oMo,Cia=Gry(gM2.pos-PCk.Position),Gry(cLN.pos-PCk.Position)
if oMo.Magnitude>4 and Cia.Magnitude>0.5 and oMo.Unit:Dot(Cia.Unit)<0.2 and cLN.d>9 then
vE1("flee",0.5)
f4K(gM2.pos,4,function()
local aZ4=l3O().chaser
return not aZ4 or aZ4.m~=yc4.inst or aZ4.d<8 or r5Y("ObjectiveComplete")==true
end)
return
end
GyF()
return
end

if KXx(yc4.pos,PCk.Position)>45 then
f4K(yc4.pos,40,function()return Ha9()end)
else
task.wait(0.2)
end
return
end
fKt="Event: staying clear ("..(#IDg.targets>0 and"team is caging a Twisted"or tostring(r5Y("Message")or"objective"))..")"
local qyB=os.clock()
local hyp=cax.spot and(SHY(cax.spot,1.05)~=nil or pIT(cax.spot,IDg)>60)
if not cax.spot or hyp or qyB-cax.spotAt>12 then
cax.spot,cax.spotAt=YX8(IDg),qyB
end
if cax.spot and KXx(cax.spot,PCk.Position)>5 then
f4K(cax.spot,4,function()return Ha9()or not cax.active()end)
else
task.wait(0.25)
end
end
end


local function nec()
local SM6=workspace:FindFirstChild("Elevators")
return SM6 and SM6:FindFirstChild("Elevator")
end
function nUR.departureSeconds()
local pTK=tostring(r5Y("Message")or""):lower():gsub("<[^>]+>","")
local kuP=pTK:match("leaves in%s+(%d+)")or pTK:match("leaving in%s+(%d+)")
if not kuP and l77()then kuP=pTK:match("closes in%s+(%d+)")end
return tonumber(kuP)
end

function nUR.routeTooLate(QW0,UKf,Gpe,wwB,TRR)
local SyL,Ptx=0,Gpe
for Q59=TRR or 1,#(wwB or{})do
local JyJ=wwB[Q59].Position
SyL+=KXx(Ptx,JyJ)
Ptx=JyJ
end
SyL+=KXx(Ptx,UKf)
local Po3=math.max(1,S4O)
local KXC=math.max(Po3,Wmi.runSpeed())
local MAq=math.max(0,(ShP("CurrentStamina")or 0)-3)
local Mbb=(T5U.SprintBoost or Wmi.unlimited(Vh6()))and SyL or math.min(SyL,MAq/10*KXC)
local bMX=Mbb/KXC+(SyL-Mbb)/Po3
return bMX+2>=QW0
end
local function iRb()
fKt="Heading to elevator"
local zu1,woE=nec(),IFf()
local BJh,zY0=zu1 and zu1:FindFirstChild("Base"),zu1 and zu1:FindFirstChild("Opened")
local kPt=zu1 and zu1:FindFirstChild("Positions")
local N5T=kPt and kPt:FindFirstChild("DoorClose")
if not(BJh and woE)then return end

local aMt=zY0~=nil and zY0.Value==true
local u5v,yaQ=zu1:FindFirstChild("ElevatorDoor"),kPt and kPt:FindFirstChild("DoorOpen")
if not aMt and u5v and yaQ and N5T and u5v:IsA("Model")then
local Sfy=u5v:GetPivot().Position
aMt=(Sfy-yaQ.Position).Magnitude+1<(Sfy-N5T.Position).Magnitude
end
local fYM=l77()



if fYM or nUR.departureSeconds()then aMt=true end
local PUh=BJh.Position
if not aMt and N5T then

local BIf=N5T.Position
local QAA=Gry(BIf-BJh.Position)
QAA=QAA.Magnitude>0.5 and QAA.Unit or Vector3.new(0,0,-1)
PUh=Vector3.new(BIf.X,BJh.Position.Y,BIf.Z)+QAA*8
end
if aMt or KXx(PUh,woE.Position)>8 then

local function iqi()
local Nsv=IFf()
if not Nsv or KXx(PUh,Nsv.Position)<6 then return end
local ype=tostring(r5Y("Message")or"")
local Gz6=r5Y("Panic")or r5Y("HurryUp")or ype:lower():find("leaves in",1,true)~=nil
if l77()or Gz6 then
local Rk7=nUR.departureSeconds()
Wmi.deadline=Rk7 and nUR.routeTooLate(Rk7,PUh,Nsv.Position,nUR.points,nUR.i)or false
vE1("panic",0.5)
end
end

nUR.dangerScale=fYM and 0.35 or 1
local pDE,hDo=false,TQT.generation
local Vgz,VIZ=false,false
local function r0B()
if not NAV or not T5U.Autoplay or hDo~=TQT.generation then return true end
iqi()
if ShP("InElevator")or(zY0 and zY0.Value and not aMt)then return true end
local MHE=nUR.departureSeconds()
if fYM or MHE then
local gSf=IFf()
if not Vgz and MHE and gSf and nUR.routeTooLate(MHE,PUh,gSf.Position,nUR.points,nUR.i)then
Vgz=true
nUR.dangerScale=(ShP("CurrentStamina")or 0)<15 and 0.55 or 0.2
fKt="Emergency · Sprinting to elevator"

return true
end


local Sfg,rhG,M0o=l3O().chaser,IFf(),nUR.points
if Sfg and rhG and Sfg.d<20 and M0o and nUR.i and M0o[nUR.i]then
local MHP={{Position=rhG.Position}}
for OqS=nUR.i,#M0o do MHP[#MHP+1]=M0o[OqS]end
if#MHP>=2 and xUU(MHP,rhG.Position,Sfg.pos,Sfg.d)>0.3 then VIZ=true;return true end
end
return false
end
return Ha9()
end
local function GSD()
pDE=r0B()
return pDE
end
local AND=false
if nUR.soloReady()and nUR.soloTweenPoint and os.clock()>=(nUR.retryTravelAt or 0)then

local Ftv=IFf()
local bfT=false
if Ftv then
local kTg=PUh-Ftv.Position
local oKE=kTg.X*kTg.X+kTg.Z*kTg.Z
for d01,H4M in ipairs(l3O().list)do
if not H4M.recalled and not uUH(H4M.m,H4M.p)then
local fpK=oKE>0 and math.clamp(((H4M.pos.X-Ftv.Position.X)*kTg.X+(H4M.pos.Z-Ftv.Position.Z)*kTg.Z)/oKE,0,1)or 0
if KXx(H4M.pos,Ftv.Position+kTg*fpK)<15 then bfT=true break end
end
end
end
if bfT and BJh and N5T then
local p8H=Gry(N5T.Position-BJh.Position)
p8H=p8H.Magnitude>0.5 and p8H.Unit or Vector3.new(0,0,-1)
local YkO=Vector3.new(-p8H.Z,0,p8H.X)
local Las={
BJh.Position-p8H*18,
BJh.Position+YkO*20,
BJh.Position-YkO*20,
}
local iPO,upy=nil,-1
for zI3,BEo in ipairs(Las)do
local cCp=A5O(BEo)
if cCp>upy then iPO,upy=BEo,cCp end
end
if iPO and upy>14 then
nUR.soloTweenPoint(iPO,GSD,"Flanking elevator",true)
end
end
local WS2=nUR.soloTweenPoint(PUh,GSD,"To elevator",fYM or nUR.departureSeconds()~=nil)
AND=WS2=="arrived"
end
if not AND and not pDE then
local rMN=os.clock()
local FFZ=false
AND=f4K(PUh,aMt and 2.5 or 6,function()
if GSD()then return true end
local IK7=IFf()
local An9=os.clock()
if IK7 and nUR.soloReady()and nUR.soloTweenPoint and KXx(PUh,IK7.Position)>10
and An9>=(nUR.retryTravelAt or 0)and An9-math.max(nUR.lastTweenAt or 0,rMN)>=2.5 then
FFZ=true
return true
end
return false
end)
if FFZ and not pDE and nUR.soloReady()and nUR.soloTweenPoint then
local KLs=nUR.soloTweenPoint(PUh,GSD,"To elevator",fYM or nUR.departureSeconds()~=nil)
AND=KLs=="arrived"
end
end
if Vgz and pDE and NAV and T5U.Autoplay and hDo==TQT.generation and not ShP("InElevator")then
pDE=false
AND=f4K(PUh,2.5,GSD)
end

if not AND and not pDE and NAV and T5U.Autoplay and IFf()and not r0B()and(fYM or not nUR.lastPathOk)and nUR.legClear(IFf(),PUh)then
u3k({{Position=PUh}})
local jXi=os.clock()+1.5
while os.clock()<jXi and NAV and T5U.Autoplay and nUR.points and not r0B()do task.wait(0.05)end
GiO()
end
if VIZ and NAV and T5U.Autoplay and hDo==TQT.generation then
nUR.dangerScale=1
GyF()
end
else
fKt="Waiting by elevator"
end
nUR.dangerScale=1
end

local iBi=oIa()
local function xnM(C47)
local Qr8=C47.ActionText:lower():match("^%s*(%a+)")
return Qr8=="buy"or Qr8=="purchase"
end
local function P9Y()
local pJn={}
local AJ4=workspace:FindFirstChild("Elevators")
for wFo,mkl in ipairs(AJ4 and AJ4:GetDescendants()or{})do
if mkl:IsA("ProximityPrompt")and mkl.Enabled and mkl.Parent and xnM(mkl)
and os.clock()>=(iBi[mkl]or 0)then
pJn[#pJn+1]=mkl
end
end
return pJn
end



local byo={broken=false,snap=nil,floor=nil,who=nil}
TQT.spawn(function()
while NAV do
pcall(function()
local vzb=tonumber(r5Y("Floor"))
if byo.floor and vzb and vzb<byo.floor then byo.broken,byo.who=false,nil end
byo.floor=vzb or byo.floor
if not r5Y("DandyStoreOpen")then
if byo.snap then table.clear(iBi)end
byo.snap=nil
return
end
local mcg={}
for q7J,MYe in ipairs(grN:GetPlayers())do
local TC1=MYe~=LIM and MYe.Character and MYe.Character:FindFirstChild("Inventory")
if TC1 then
for AMx=1,4 do
local LpL=TC1:FindFirstChild("Slot"..AMx)
mcg[MYe.Name..":"..AMx]=LpL and tostring(LpL.Value)or"None"
end
end
end
if byo.snap then
for HwA,Rfq in pairs(mcg)do
local otb=byo.snap[HwA]
if otb~=nil and Rfq~=otb and Rfq~="None"and Rfq~=""then
if not byo.broken then qgB("Shop",(HwA:match("^[^:]+")or"?").." bought - shopping is on","Activity")end
byo.broken,byo.who=true,HwA
end
end
end
byo.snap=mcg
end)
task.wait(0.3)
end
end)
local function XnS()
fKt="Shopping"
local Da6=P9Y()[1]
if not Da6 then return end
local Y59,wEK=TQT.generation,workspace:FindFirstChild("Elevators")
local Kh6=C8D(Da6.Parent)
if not(wEK and Kh6)then return end
local function Iqr()
return not NAV or not T5U.Autoplay or not T5U.Shop or TQT.generation~=Y59
or not r5Y("DandyStoreOpen")or not Da6:IsDescendantOf(wEK)or not Da6.Enabled or not xnM(Da6)
end
iBi[Da6]=os.clock()+4
if not f4K(Kh6,math.max(3,Da6.MaxActivationDistance-2),Iqr)then return end
task.wait(0.25+math.random()*0.3)
if Iqr()then return end
local Lul,e3s=IFf(),C8D(Da6.Parent)
if not Lul or not e3s or(Lul.Position-e3s).Magnitude>Da6.MaxActivationDistance then return end
iBi[Da6]=math.huge
u74(Da6.HoldDuration)
task.wait(0.5)
end

local function xr5()
if nUR.soloReady()then return l77()end
local fKX,OlQ=r5Y("RequiredGenerators"),r5Y("GeneratorsCompleted")
if type(fKX)~="number"or type(OlQ)~="number"or fKX<=0 then return false end
local VQd=fKX-OlQ
if VQd<=0 then return true end
local Qi3=0
for yD3,N81 in ipairs(I6o())do
if T5N(N81,"Completed")==false and GbC(N81)then Qi3+=1 end
end
return Qi3>=VQd
end


do
local wP7
local et8=oIa()


local function Rqs()
return nUR.soloReady()and(tonumber(r5Y("GeneratorsCompleted"))or 0)==0 and#cy1()>0
end
local BLg={
ichor=0,runStart=0,floorStart=0,lastProgressAt=0,lastProgSum=0,
abilityDone=false,abilityRoom=nil,abilityTriedAt=0,
spotted=oIa(),spotSkip=oIa(),capsulesSeen=oIa(),floorBanked={},
resetting=false,resetNotified=false,
machinesRun=0,floorsRun=0,capsulesRun=0,spotsRun=0,abilitiesRun=0,
estIchorPerMin=0,
}
nUR.grind=BLg
do

local Hiu={Cosmo=true,Soulvester=true,Goob=true,Scraps=true,Glisten=true,Ginger=true,Sprout=true}
function BLg.resetRun()
BLg.ichor,BLg.runStart,BLg.floorStart=0,os.clock(),os.clock()
BLg.lastProgressAt,BLg.lastProgSum=os.clock(),0
BLg.abilityDone,BLg.abilityRoom,BLg.abilityTriedAt=false,nil,0
BLg.resetting,BLg.resetNotified=false,false
BLg.machinesRun,BLg.floorsRun,BLg.capsulesRun,BLg.spotsRun,BLg.abilitiesRun=0,0,0,0,0
table.clear(BLg.floorBanked)
table.clear(BLg.spotted)
table.clear(BLg.spotSkip)
table.clear(BLg.capsulesSeen)
end
function BLg.onNewFloor(HRU)
local OnQ=os.clock()
local N43=tonumber(r5Y("Floor"))or 1
if BLg.runStart<=0 or(N43==1 and BLg.floorsRun>0)then BLg.resetRun()end
BLg.abilityDone,BLg.abilityRoom,BLg.abilityTriedAt=false,HRU,0
BLg.floorStart,BLg.lastProgressAt,BLg.lastProgSum=OnQ,OnQ,0
BLg.resetting,BLg.resetNotified=false,false
table.clear(BLg.spotted)
table.clear(BLg.spotSkip)
table.clear(BLg.capsulesSeen)
end
function BLg.onMachineDone()
BLg.ichor+=5
BLg.machinesRun+=1
BLg.lastProgressAt=os.clock()
end
function BLg.onCapsule(Ra6)
if Ra6 and BLg.capsulesSeen[Ra6]then return end
if Ra6 then BLg.capsulesSeen[Ra6]=true end
BLg.ichor+=2
BLg.capsulesRun+=1
end
function BLg.onFloorCleared(r1C)
if not r1C or BLg.floorBanked[r1C]then return end
BLg.floorBanked[r1C]=true
BLg.ichor+=(r1C>=16)and 6 or 5
BLg.floorsRun+=1
end
function BLg.onAbility()
if BLg.abilityDone then return end
BLg.abilityDone=true
BLg.ichor+=5
BLg.abilitiesRun+=1
end
function BLg.onSpot(Xpw)
if not Xpw or BLg.spotted[Xpw]then return end
BLg.spotted[Xpw]=true
local jFF=tonumber(r5Y("Floor"))or 1
BLg.ichor+=(jFF>=16)and 1.25 or 1
BLg.spotsRun+=1
end
function BLg.updateProgress()
local He5=0
for ahG,Fhd in ipairs(I6o())do
He5+=tonumber(T5N(Fhd,"CurrentAmount"))or 0
end
if He5>BLg.lastProgSum+0.5 then
BLg.lastProgSum=He5
BLg.lastProgressAt=os.clock()
end
end
function BLg.updateTelemetry()
local B1v=os.clock()
local imz=tonumber(r5Y("Floor"))or 1
local WUF=tonumber(r5Y("RequiredGenerators"))or math.max(4,#I6o())
local Mbd=0
local FMQ=ZTa()
local xks=FMQ and FMQ:FindFirstChild("Items")
for gpw,Dz4 in ipairs(xks and xks:GetChildren()or{})do
if Dz4.Name=="ResearchCapsule"or Dz4.Name=="ExperimentCapsule"or Dz4.Name=="Ichor"or Dz4.Name=="IchorPickup"or Dz4.Name=="IchorCapsule"then
Mbd+=1
end
end
local pGT=#yfc()
local oJ2=(imz>=16)and 1.25 or 1
local wNt=(imz>=16)and 6 or 5
local XEJ=WUF*5+5+wNt+math.min(Mbd,4)*2+pGT*oJ2

local RPn=WUF*26+22+(imz>10 and(imz-10)*3 or 0)
local Q47=XEJ/math.max(0.5,RPn/60)
local dB1=(BLg.runStart>0)and math.max(0.25,(B1v-BLg.runStart)/60)or 0.25
local Loj=BLg.ichor/dB1
BLg.estIchorPerMin=Q47
return Loj,Q47,XEJ
end
function BLg.summary()
local Xc2,w7G=BLg.updateTelemetry()
local WL8=BLg.abilityDone and"Abil OK"or"Abil..."
return("%.1f/m live · ~%.1f/m est · +%g (%s)"):format(Xc2,w7G,math.floor(BLg.ichor+0.5),WL8)
end
function BLg.fireFloorAbility()

if BLg.abilityDone or not ygW()then return false end
if ShP("InElevator")or not r5Y("FloorActive")then return false end
local EUE=Vh6()
if not EUE then return false end
local wOB=tostring(EUE:GetAttribute("ToonName")or"")
if Hiu[wOB]then
BLg.abilityDone=true
return false
end
local OKs=EUE:FindFirstChild("Abilities")
local LhL=OKs and OKs:FindFirstChild("Ability1")
if not LhL then
BLg.abilityDone=true
return false
end
local t7C=LhL:FindFirstChild("CurrentCooldown")
if t7C and t7C.Value>0 then
BLg.onAbility()
return true
end
if os.clock()-BLg.abilityTriedAt<1.2 or TQT.input:GetFocusedTextBox()then return false end
BLg.abilityTriedAt=os.clock()
local O6Z=tonumber(EUE:GetAttribute("HoldAbilityDuration"))or OoO.hold[wOB]
RbS(HgB.UseAbility,(O6Z and O6Z>0)and(O6Z+0.25)or 0.08)
task.delay(0.45,function()
local MSx=Vh6()
local tfv=MSx and MSx:FindFirstChild("Abilities")
local WSn=tfv and tfv:FindFirstChild("Ability1")
local A0P=WSn and WSn:FindFirstChild("CurrentCooldown")
if A0P and A0P.Value>0 then BLg.onAbility()end
end)
SLK="ABSOLUTE GRIND · +5 Ichor ability"
return true
end
function BLg.scanSpots()
local nSd=tostring(LIM and LIM.UserId or"")
for u3R,o7p in ipairs(l3O().list)do
if not BLg.spotted[o7p.m]then
local S0q=nSd~=""and o7p.m:GetAttribute("EncounterCredited_"..nSd)==true
if S0q or o7p.sees or o7p.chasing then
BLg.onSpot(o7p.m)
end
end
end
end
function BLg.trySpotTwisted()
if not nUR.soloReady()or os.clock()-BLg.floorStart>18 then return false end
local Ywn,usd=in7(),IFf()
if not(Ywn and usd and Ywn.Health>1)then return false end
local c6N=os.clock()
local Z40,rbD=nil,50
for zod,vLF in ipairs(l3O().list)do
if not BLg.spotted[vLF.m]and(BLg.spotSkip[vLF.m]or 0)<=c6N
and not vLF.recalled and not uUH(vLF.m,vLF.p)
and not vLF.p.lethal and vLF.p.kind~="camper"and not vLF.p.zone
and vLF.d>14 and vLF.d<rbD then
Z40,rbD=vLF,vLF.d
end
end
if not Z40 then return false end
BLg.spotSkip[Z40.m]=c6N+60
fKt="Grind · Spotting "..Z40.p.name.." (+1 Ichor)"
local n0I=Gry(usd.Position-Z40.pos)
local qKy=n0I.Magnitude>0.1 and n0I.Unit or Vector3.new(1,0,0)
local ioK=Z40.pos+qKy*26
local DZi=c6N+1.8
nUR.soloTweenPoint(ioK,function()
BLg.scanSpots()
return not NAV or not T5U.Autoplay or T5U.PlayMode~="AbsoluteGrind"
or os.clock()>DZi or Ha9()
or BLg.spotted[Z40.m]==true
end,"Spotting (+1 Ichor)",true)
BLg.scanSpots()
return true
end
function BLg.checkPaceReset()
local rZR=tonumber(r5Y("Floor"))or 1
if not nUR.soloReady()or rZR<4 or kGZ()<2 or BLg.resetting then return BLg.resetting end
if os.clock()-BLg.lastProgressAt>=60 then
BLg.resetting=true
if not BLg.resetNotified then
BLg.resetNotified=true
qgB("ABSOLUTE GRIND · Pace stalled","Banking floor/encounter Ichor and resetting.","Activity")
end
return true
end
return false
end
end

local function cSw()
local iTe,W0o=in7(),Vh6()
local RG2=ZTa()
if SLK:sub(1,6)=="Bumped"and os.clock()-(nUR.bumpAt or 0)>3 then SLK=""end
if RG2~=wP7 then
wP7,nKX,nUR.retryTravelAt,nUR.lastTweenAt=RG2,nil,nil,0
nUR.groundOnly,nUR.recentFlee=nil,nil
TQT.hidingInProp,TQT.tweenNoclip,TQT.tweenNoclipUntil=false,false,nil
nUR.event.spot,nUR.primedSince,nUR.finishElev=nil,nil,nil
nUR.skateGoal,nUR.skateGoalAt,nUR.skateJumpAt=nil,nil,nil
nUR.exitedElevator,nUR.elevIdling,nUR.elevWaitAt,nUR.elevExitStarted=false,false,nil,nil
table.clear(dFc)
table.clear(vF5)
table.clear(et8)
table.clear(EBj)
if nUR.gifts and nUR.gifts.resetQuota then nUR.gifts.resetQuota()end
if nUR.grind and nUR.grind.onNewFloor then nUR.grind.onNewFloor(RG2)end
end

for RFA,Dbr in ipairs(l3O().list)do
if not et8[Dbr.m]then

if not T5U.MonsterAlerts or qgB(Dbr.p.name,Dbr.p.note,"Threat")~=false then et8[Dbr.m]=true end
end
end
local vBA=iTe~=nil and iTe.Health>0
if map()then return end


if T5U.Autoplay and vBA and RG2 and W0o.Parent==cSh()and r5Y("FloorActive")and wLs()then
fKt,SLK="Leaving generator","Still on the machine: stopping again"
Hgi()
return
end
if not T5U.Autoplay then
fKt,SLK="Paused",""
elseif T5U.Shop and byo.broken and r5Y("DandyStoreOpen")and vBA and#P9Y()>0 then
XnS()
elseif not(vBA and W0o.Parent~=nil and W0o.Parent==cSh()and RG2)then
fKt=vBA and"Waiting for floor"or"Dead / spectating"
GiO()
if not r5Y("DandyStoreOpen")then table.clear(iBi)end
elseif not r5Y("FloorActive")then
nUR.exitedElevator,nUR.elevWaitAt,nUR.elevExitStarted,nUR.floorActiveAt=false,nil,nil,nil
fKt="Waiting in elevator"
local qkM=os.clock()
if qkM>=(nUR.elevIdleAt or 0)then
nUR.elevIdleAt=qkM+3.5+math.random()*4.0
local WRh=workspace:FindFirstChild("Elevators")
local cir=WRh and WRh:FindFirstChild("Elevator")
local Qf8=cir and cir:FindFirstChild("ElevatorHitBox")
local Ww0=IFf()
if Qf8 and Qf8:IsA("BasePart")and Ww0 and not TQT.input:GetFocusedTextBox()then
local yzS=math.max(1.5,Qf8.Size.X*0.5-2.5)
local UO6=math.max(1.5,Qf8.Size.Z*0.5-2.5)
local rwN=(math.random()*2-1)*yzS
local xYP=(math.random()*2-1)*UO6
local g7F=Qf8.CFrame:PointToWorldSpace(Vector3.new(rwN,0,xYP))
nUR.elevIdling=true
u3k({{Position=Vector3.new(g7F.X,Ww0.Position.Y,g7F.Z)}})
end
end
elseif(function()
nUR.floorActiveAt=nUR.floorActiveAt or os.clock()
if nUR.elevIdling then
nUR.elevIdling=false
GiO()
end
if nUR.exitedElevator or l77()or nUR.departureSeconds()then return false end
if nUR.elevExitStarted and os.clock()-nUR.elevExitStarted>4.5 then
nUR.exitedElevator=true
return false
end
local cGs=IFf()
if not cGs then return false end
local io8=workspace:FindFirstChild("Elevators")
local oRM=io8 and io8:FindFirstChild("Elevator")
local NBZ=oRM and oRM:FindFirstChild("ElevatorHitBox")
local UqJ=false
if NBZ and NBZ:IsA("BasePart")then
local jnK=NBZ.CFrame:PointToObjectSpace(Vector3.new(cGs.Position.X,NBZ.Position.Y,cGs.Position.Z))
UqJ=math.abs(jnK.X)<=NBZ.Size.X*0.5+1.5 and math.abs(jnK.Z)<=NBZ.Size.Z*0.5+1.5
end
if ShP("InElevator")or UqJ then return true end
nUR.exitedElevator=true
return false
end)()then

local tIm=workspace:FindFirstChild("Elevators")
local C2M=tIm and tIm:FindFirstChild("Elevator")
local tIB=C2M and C2M:FindFirstChild("Base")
local YQH=C2M and C2M:FindFirstChild("ElevatorHitBox")
local zil=C2M and C2M:FindFirstChild("Positions")
local y0Y=zil and zil:FindFirstChild("DoorClose")
local InN=zil and zil:FindFirstChild("DoorOpen")
local ran=C2M and C2M:FindFirstChild("ElevatorDoor")
local ZuK=IFf()
local k7x=true
if ran and ran:IsA("Model")and InN and y0Y then
local chL=ran:GetPivot().Position
k7x=(chL-InN.Position).Magnitude<=(chL-y0Y.Position).Magnitude+1
end
if not k7x then
nUR.elevWaitAt=nUR.elevWaitAt or os.clock()
if os.clock()-nUR.elevWaitAt<2.0 then
fKt="Waiting for elevator door"
GiO()
return
end
end
if tIB and y0Y and ZuK then
fKt="Exiting elevator"
nUR.elevExitStarted=nUR.elevExitStarted or os.clock()
local hK4=Gry(y0Y.Position-tIB.Position)
hK4=hK4.Magnitude>0.5 and hK4.Unit or Vector3.new(0,0,-1)
local SWd=Vector3.new(y0Y.Position.X,ZuK.Position.Y,y0Y.Position.Z)+hK4*12
u3k({{Position=SWd}})
task.wait(0.1)
else
nUR.exitedElevator=true
end
elseif ShP("InElevator")and xr5()then
fKt="Waiting in elevator"
GiO()
elseif(l77()or nUR.departureSeconds())and not ShP("InElevator")then
if T5U.PlayMode=="AbsoluteGrind"and l77()and nUR.grind then
nUR.grind.onFloorCleared(tonumber(r5Y("Floor"))or 1)
end


local Xdm=l3O()
if Xdm.chaser and Xdm.chaseD<18 and not nUR.departureSeconds()then GyF()else iRb()end
elseif T5U.PlayMode=="AbsoluteGrind"and nUR.grind and(function()
nUR.grind.updateProgress()
nUR.grind.scanSpots()
SLK=nUR.grind.summary()
if not nUR.grind.abilityDone then nUR.grind.fireFloorAbility()end
return nUR.grind.checkPaceReset()
end)()then

fKt="Grind · Banking & resetting"
local IOD
for Xs8,S8q in ipairs(l3O().list)do
if not uUH(S8q.m,S8q.p)and(not IOD or S8q.d<IOD.d)then IOD=S8q end
end
if IOD then
if nUR.soloReady()and nUR.soloTweenPoint then
nUR.soloTweenPoint(IOD.pos,function()return not NAV or not T5U.Autoplay or T5U.PlayMode~="AbsoluteGrind"end,"Resetting run",true)
else
u3k({{Position=IOD.pos}})
end
end
return
elseif T5U.PlayMode=="Distractor"and iTe.Health>1 and oKd()then
return
elseif Ha9()or(os.clock()<(nUR.leaveFleeUntil or 0)and l3O().nearest<math.max(T5U.FleeRange*1.3,35))then
GyF()
elseif nUR.groundOnly and os.clock()<nUR.groundOnly.settleUntil and iTe.FloorMaterial==Enum.Material.Air then
fKt="Waiting for landing"
elseif os.clock()<(OoO.holdingUntil or 0)then
fKt="Using ability"
GiO()
elseif T5U.PlayMode~="AbsoluteGrind"and nUR.gifts.level()==1 and not(nUR.gifts.needMachine and#cy1()>0)and nUR.gifts.run()then
return
elseif T5U.PlayMode=="AbsoluteGrind"and nUR.gifts.urgent()and nUR.gifts.run()then
return
elseif T5U.PlayMode=="AbsoluteGrind"and nUR.grind and nUR.grind.trySpotTwisted()then
return
elseif TuV()and pxz()then
wVQ(TuV())
elseif nUR.event.active()then
local Y0V,HO5=nUR.event.active()
nUR.event.run(HO5 or nUR.event.goals())
elseif nUR.glistenNeeds()then
nUR.babysitGlisten((nUR.glistenNeeds()))
elseif T5U.PlayMode~="AbsoluteGrind"and(nUR.gifts.level()<=2 or not Rqs())and not(nUR.gifts.needMachine and#cy1()>0)and nUR.gifts.run()then
return
elseif nUR.isLabs()and#I6o()==0 and#yfc()==0 and r5Y()~=nil and(r5Y():GetAttribute("ComboRound")==true or r5Y():GetAttribute("IceHeadStomp")==true or string.find(tostring(r5Y():GetAttribute("DessaWall")or""),"Skating Score Attack",1,true)~=nil)then
fKt="Skating Score Attack"
local h1D=IFf()
if h1D and RG2 then
local Mjw=os.clock()

if not nUR.skateGoal or KXx(nUR.skateGoal,h1D.Position)<8 or Mjw>=(nUR.skateGoalAt or 0)then
local Ime=RG2:FindFirstChild("Waypoints")
local cwx=Ime and Ime:GetChildren()or{}
local Mz1
for hC5=1,6 do
if#cwx>0 then
local vO6=cwx[math.random(#cwx)]
local RiQ=C8D(vO6)
if RiQ and KXx(RiQ,h1D.Position)>18 then Mz1=RiQ;break end
end
end
if not Mz1 then
local Jtc=math.random()*math.pi*2
local CJO=28+math.random()*18
Mz1=Vector3.new(h1D.Position.X+math.cos(Jtc)*CJO,h1D.Position.Y,h1D.Position.Z+math.sin(Jtc)*CJO)
end
nUR.skateGoal=Mz1
nUR.skateGoalAt=Mjw+3.5+math.random()*1.5
u3k({{Position=Mz1}})
end

local SvZ=Gry(h1D.AssemblyLinearVelocity).Magnitude
if SvZ>10 and Mjw>=(nUR.skateJumpAt or 0)and not TQT.input:GetFocusedTextBox()then
nUR.skateJumpAt=Mjw+1.1+math.random()*0.7
RbS(Enum.KeyCode.Space,0.06)
end
end
elseif xr5()then
iRb()
else
if W0o:GetAttribute("ToonName")=="Vee"then OoO.tryUse()end
local P1M=T5U.Items and k5x()
if P1M then
nUR.routeItem=P1M
csY(P1M)
nUR.routeItem=nil
else
local RbU,ZwL,xn4,Wj3=fqY()
local wBo=T5U.PlayMode=="Survivalist"and 180 or 300
if not RbU then
fKt=nUR.primedSince and"Waiting for the team (last machine is primed)"or(#I6o()>0 and"Re-routing to a machine"or"No machines yet")
elseif ZwL>=wBo then
rYT(RbU,xn4)
else
nUR.machineReasonText=Wj3
nUR.routeTarget=RbU
local fdc=tostring(RbU:GetAttribute("MinigameType")or""):lower()
nUR.routeTitle=fdc:find("treadmill",1,true)and"Treadmill"or(RbU==bdH()and"Elevator machine"or"Machine")
PHN(RbU)
nUR.machineReasonText,nUR.routeTarget,nUR.routeTitle,nUR.routeItem=nil,nil,nil,nil
end
end
end
end
local function tow()
local Iyb=TQT.generation
local BMQ,PIY=nil,0
while NAV and TQT.generation==Iyb do
local nkK,I8L=pcall(cSw)
if not nkK then
TQT.fault("Planner",I8L)
nUR.machineReasonText,nUR.routeTarget,nUR.routeTitle,nUR.routeItem=nil,nil,nil,nil
nUR.fleeing,nUR.dangerScale,nUR.noPfs=false,1,false
GiO()
if I8L~=BMQ or os.clock()-PIY>10 then
warn("[Vee's Controller] Planner",I8L)
BMQ,PIY=I8L,os.clock()
end
end
task.wait(0.1)
end
end
local PBM,h8B,qNT,xey=Vh6(),ZTa(),T5U.Autoplay,ygW()
local fcl=TQT.input:GetFocusedTextBox()~=nil
function TQT.checkContext()
if not NAV then return end
local PNL,DX8,S3b,Dld=Vh6(),ZTa(),T5U.Autoplay,ygW()
local uX7=TQT.input:GetFocusedTextBox()~=nil
if PNL==PBM and DX8==h8B and S3b==qNT and Dld==xey and uX7==fcl then return end
PBM,h8B,qNT,xey,fcl=PNL,DX8,S3b,Dld,uX7
TQT.generation+=1
if not S3b then nUR.retryTravelAt=nil end
nUR.machineReasonText,nUR.routeTarget,nUR.routeTitle,nUR.routeItem=nil,nil,nil,nil
TQT.cancelTrip()
TQT.clearWalls()
TQT.cancel(TQT.planner)
TQT.planner=nil
GiO()
iPx(false)
TQT.resetBoost()
TQT.releaseInputs()
jaH=0
Wmi.on,Wmi.mode,Wmi.untilT,Wmi.panicUntil=false,"none",0,nil
Wmi.saving,Wmi.deadline=false,false
nUR.fleeing,nUR.dangerScale,nUR.noPfs=false,1,false
nUR.plannedGoal,nUR.plannedPath,nUR.jukeSpot=nil,nil,nil
nUR.sideUntil,nUR.deadIn,nUR.rekeyN,nUR.rekeyHold=nil,0,0,nil
if not fcl then TQT.planner=TQT.spawn(tow)end
end
mwz(ZQ8.Heartbeat:Connect(TQT.checkContext))
if not fcl then TQT.planner=TQT.spawn(tow)end
end


TQT.spawn(function()
local vjd=false
local function bmg()
local PXp,UIQ,Ioq,Mlq=0,0,0,0
for cMo,CnU in ipairs(grN:GetPlayers())do
local cXP=(cSh()and cSh():FindFirstChild(CnU.Name))or CnU.Character
local GKO=cXP and cXP:FindFirstChildOfClass("Humanoid")
if GKO and GKO.Health>0 and(not cSh()or cXP.Parent==cSh())then
PXp+=1
local B0K=math.max(0,tonumber(cXP:GetAttribute("BonusHearts"))or 0)
local yzw=math.max(1,GKO.MaxHealth-B0K)
local XWq=math.max(0,yzw-GKO.Health)
Mlq+=XWq
if XWq>0 then UIQ+=1 end
if GKO.Health<=1 then Ioq+=1 end
end
end
return PXp,UIQ,Ioq,Mlq
end
local function CMK(oZA)
local jPV=tostring(oZA.Name or"")
if oZA:IsA("StringValue")then jPV=jPV.." "..tostring(oZA.Value or"")end
for Cut,NCI in ipairs({"Title","DisplayName","Description","Desc"})do
local jQJ=oZA:GetAttribute(NCI)
if type(jQJ)=="string"then jPV=jPV.." "..jQJ end
end
return jPV:lower()
end
local function oUB(WNn)

if WNn:find("extra heart",1,true)or WNn:find("max heart",1,true)or WNn:find("spare heart",1,true)then
return false
end
if WNn:find("firstaid",1,true)or WNn:find("first aid",1,true)or WNn:find("medkit",1,true)
or WNn:find("heal all",1,true)or WNn:find("medical",1,true)or WNn:find("mending",1,true)
or WNn:find("restore",1,true)or(WNn:find("heal",1,true)and(WNn:find("team",1,true)or WNn:find("toon",1,true)or WNn:find("all",1,true)or WNn:find("heart",1,true)))
or(WNn:find("bandage",1,true)and WNn:find("all",1,true))then
return true
end
return false
end
local function dIr(UCX)
if T5U.PreferFreshLegs then
for dP9,jBV in ipairs(UCX)do
if jBV.Name=="RunningOnFumes"or jBV.Name=="FreshLegs"
or(jBV:IsA("StringValue")and jBV.Value=="Fresh Legs")then
return jBV
end
end
end
local B5i,tsp,F8J,wL1=bmg()
local HYq=wL1>=3 or tsp>=2 or(F8J>=1 and B5i<=2)or(B5i>0 and tsp>=math.ceil(B5i*0.5))
local Z65,KPZ={},{}
for drA,cOd in ipairs(UCX)do
local ioJ=CMK(cOd)
if oUB(ioJ)then
if HYq then
Z65[#Z65+1]=cOd
else
KPZ[#KPZ+1]=cOd
end
else
Z65[#Z65+1]=cOd
end
end
local sHo=#Z65>0 and Z65 or KPZ
return sHo[math.random(#sHo)]
end
while NAV do
pcall(function()
local ZOZ=r5Y()
local q7N=ZOZ and ZOZ:FindFirstChild("CardVote")
if not r5Y("CardVoting")or(q7N and q7N:GetAttribute("Announcement"))then
vjd=false
elseif T5U.Autoplay and T5U.CardVote and not vjd and q7N then
local GiE=q7N:GetChildren()
if#GiE>0 then
vjd=true
local MeU=TQT.generation
task.wait(1+math.random()*1.5)
local zUD=EEC:FindFirstChild("Events")
zUD=zUD and zUD:FindFirstChild("CardVoteEvent")
GiE=q7N:GetChildren()
if NAV and T5U.Autoplay and T5U.CardVote and MeU==TQT.generation and zUD and r5Y("CardVoting")
and pLd:FindFirstChild("CardVote")==q7N and not q7N:GetAttribute("Announcement")and#GiE>0 then
zUD:FireServer(dIr(GiE))
else
vjd=false
end
end
end
end)
task.wait(0.25)
end
end)




do
local function U8d(y8F,uIa)
if not NAV or not T5U.CloseAds or y8F.Name~="TemporaryPopUp"or not y8F:IsA("GuiObject")
or not y8F:IsDescendantOf(uIa)then return end
local eXt=y8F:FindFirstAncestor("PopUpLayer")
if not(eXt and eXt:IsA("ScreenGui"))and not T93:HasTag(y8F,"PopUp")then return end
local rcO=y8F:FindFirstChild("ExitButton",true)
if rcO and rcO:IsA("GuiButton")then y8F:Destroy()end
end
TQT.spawn(function()
while NAV do
local ZrK,hCX=pcall(function()
local yDb=LIM:FindFirstChildOfClass("PlayerGui")
if not yDb or not T5U.CloseAds then return end
for K5Q,zeO in ipairs(yDb:GetChildren())do
if zeO.Name=="PopUpLayer"then
for Ggp,I8S in ipairs(zeO:GetDescendants())do
if I8S.Name=="TemporaryPopUp"then U8d(I8S,yDb)end
end
end
end
for l9g,MWz in ipairs(T93:GetTagged("PopUp"))do U8d(MWz,yDb)end
end)
if not ZrK then TQT.fault("Vee ads",hCX)end
task.wait(0.2)
end
end)
end







do
local function tMW()
if TQT.travelTween or QfX()or Rgv()or map()or wLs()or kGY()then return true end
local wr9=l3O()
return wr9.chaser~=nil or wr9.seen or wr9.nearest<40
end


local QXG,KV1,ELn=0,0,0
local mWo=TQT.support.power
local UFQ={}
local function cjH(Sj1,xPZ)
UFQ[Sj1]=true
TQT.support.power=false
TQT.fault(Sj1,xPZ or"Unavailable")
end
local function LxA(gb1)
if not UFQ[gb1]then return end
UFQ[gb1]=nil
if not next(UFQ)then TQT.support.power=mWo end
end
local function e59(Kfm)
return ZQ8:Set3dRenderingEnabled(Kfm)
end
local function G82()
local BRb,Ws6=pcall(function()return ZQ8:Is3dRenderingEnabled()end)
if BRb and type(Ws6)=="boolean"then UAN.previousRender=Ws6
else cjH("3D rendering","Could not read the previous state.")end
local K3z,xRH=pcall(getfpscap)
if K3z and type(xRH)=="number"and xRH>=0 and xRH<math.huge and type(setfpscap)=="function"then
UAN.previousCap=xRH
else cjH("FPS cap","Could not preserve the previous cap.")end
UAN.applied=true
end
local function bh3(uns,Rnl)
if UAN.cap==uns or Rnl<QXG then return end
local ReW,jiU=pcall(setfpscap,uns)
if ReW and jiU~=false then UAN.cap,UAN.changedCap=uns,true;LxA("FPS cap")
else
QXG=Rnl+1
cjH("FPS cap",jiU)
end
end
UAN.restore=function()
if not UAN.applied then return end
local udR=os.clock()
if NAV and udR<KV1 then return end


for o8r=1,(NAV and 1 or 2)do
if UAN.changedRender then
local ANg,sT2=pcall(e59,UAN.previousRender)
if ANg and sT2~=false then UAN.changedRender=false end
end
if UAN.changedCap then
local hWm,oQV=pcall(setfpscap,UAN.previousCap)
if hWm and oQV~=false then UAN.changedCap=false end
end
if not UAN.changedCap and not UAN.changedRender then
LxA("Low power")
if UAN.previousCap~=nil and UAN.cap~=nil then LxA("FPS cap")end
UAN.applied,UAN.cap=false,nil
UAN.previousRender,UAN.previousCap=nil,nil
QXG,KV1,ELn=0,0,0
return
end
end
if not NAV then error("Could not restore low power settings.")end
KV1=udR+1
cjH("Low power","Restoration failed. Retrying.")
end
TQT.spawn(function()
while NAV do
local sjf,fwn=pcall(function()
if not T5U.TrueAFK then UAN.restore()return end
local Etz=os.clock()
if not UAN.applied or Etz-ELn>1 or KV1>0 then
if not UAN.applied then G82()end
ELn,KV1=Etz,0
if UAN.previousRender~=nil then
local cjr,l6q=pcall(e59,false)
if cjr and l6q~=false then UAN.changedRender=true;LxA("3D rendering")
else cjH("3D rendering",l6q)end
end
UAN.cap=nil
end
if UAN.previousCap~=nil and Etz>=QXG then
bh3(tMW()and T5U.BoostFps or T5U.AFKFps,Etz)
end
end)
if not sjf then cjH("Low power",fwn)end
task.wait(sjf and 0.05 or 1)
end
end)
end


O2R="overlays"
local Hvk=Instance.new("Folder")
TQT.espFolder=Hvk
Hvk.Name="DandyHubESP"
local CgM=pcall(function()
Hvk.Parent=(type(gethui)=="function"and gethui())or game:GetService("CoreGui")
end)
TQT.support.esp=CgM and Hvk.Parent~=nil
if not CgM then warn("[Vee's Controller] The client did not allow the world overlay.")end
local kfU={}

local function dfT(ngv)
if not ngv.cone then return end
for ILI,x2p in ipairs(ngv.cone)do x2p:Destroy()end
ngv.cone=nil
ngv.coneKey=nil
end
local function rKK(b8z)
local iVd=kfU[b8z]
if iVd then
if iVd.hl then iVd.hl:Destroy()end
if iVd.ring then iVd.ring:Destroy()end
dfT(iVd)
if iVd.bb then iVd.bb:Destroy()end
kfU[b8z]=nil
end
end

local function w5y(JpH,dlV)
local XII=kfU[JpH]


if XII and(XII.hl.Parent~=Hvk or(XII.bb and(XII.bb.Parent~=Hvk or XII.t.Parent~=XII.bb))
or(XII.ring and XII.ring.Parent~=Hvk)
or(XII.cone and XII.cone[1]and XII.cone[1].Parent~=Hvk))then
rKK(JpH)
XII=nil
end
if not XII then
local At1=Instance.new("Highlight")
At1.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
At1.FillTransparency,At1.OutlineTransparency=0.75,0.1
XII={hl=At1,whole=JpH:IsA("Model")or JpH:IsA("BasePart")}
At1.Adornee=XII.whole and JpH or dlV
At1.Parent=Hvk
kfU[JpH]=XII
end
local hwj=XII.whole and JpH or dlV
if XII.hl.Adornee~=hwj then XII.hl.Adornee=hwj end
if not XII.hl.Enabled then XII.hl.Enabled=true end
XII.part=dlV
if XII.bb and XII.bb.Adornee~=dlV then XII.bb.Adornee=dlV end
if XII.bb and T5U.EspLabels and not T5U.LockIn then
if not XII.bb.Enabled then XII.bb.Enabled=true end
if not XII.t.Visible then XII.t.Visible=true end
end
if T5U.EspLabels and not T5U.LockIn and not XII.bb then
local v41=Instance.new("BillboardGui")
v41.Size,v41.StudsOffset=UDim2.fromOffset(190,36),Vector3.new(0,4,0)
v41.AlwaysOnTop,v41.Adornee,v41.MaxDistance=true,dlV,1500
local Lii=Instance.new("TextLabel")
Lii.Size,Lii.BackgroundTransparency=UDim2.fromScale(1,1),1
Lii.Font,Lii.TextSize=Enum.Font.GothamMedium,12
Lii.TextColor3=XII.color or Color3.new(1,1,1)
Lii.TextStrokeTransparency=0.45
Lii.Parent=v41
v41.Parent=Hvk
XII.bb,XII.t=v41,Lii
elseif(not T5U.EspLabels or T5U.LockIn)and XII.bb then
XII.bb:Destroy()
XII.bb,XII.t,XII.text=nil,nil,nil
end
return XII
end
local function mkr(VTK,YhH,JvZ,O3Q)
if not JvZ then
if VTK.ring then VTK.ring:Destroy()VTK.ring=nil end
return
end
if VTK.ring and not VTK.ring.Visible then VTK.ring.Visible=true end
if not VTK.ring then
local lCP=Instance.new("CylinderHandleAdornment")
lCP.AlwaysOnTop,lCP.ZIndex,lCP.Transparency=false,0,0.82
lCP.CFrame=CFrame.Angles(math.rad(90),0,0)*CFrame.new(0,0,2.6)
lCP.Height=0.15
lCP.Parent=Hvk
VTK.ring=lCP
elseif VTK.radius==JvZ and VTK.ringColor==O3Q and VTK.ring.Adornee==YhH then
return
end
VTK.radius,VTK.ringColor=JvZ,O3Q
VTK.ring.Adornee,VTK.ring.Radius,VTK.ring.InnerRadius,VTK.ring.Color3=YhH,JvZ,math.max(0,JvZ-0.6),O3Q
end

local function qWQ(VRy,Mo3,i6t,EZ6,rCa)
if not i6t or i6t<=0 then
dfT(VRy)
return
end
local dIw=math.acos(math.clamp(EZ6 or 0.2,-0.99,0.99))
local Qxy=("%s:%.1f:%.2f"):format(tostring(Mo3),i6t,dIw)
if VRy.cone and VRy.coneKey==Qxy and VRy.coneColor==rCa then return end
local OzV=6
local Ieo=2+OzV
if not VRy.cone then
VRy.cone={}
for ytc=1,Ieo do
local UId=Instance.new("LineHandleAdornment")
UId.AlwaysOnTop,UId.ZIndex,UId.Transparency,UId.Thickness=false,0,0.72,2
UId.Parent=Hvk
VRy.cone[ytc]=UId
end
end
VRy.coneKey,VRy.coneColor=Qxy,rCa
local zc6=-2.6
local FgX=CFrame.new(0,zc6,0)*CFrame.Angles(0,dIw,0)
local vgW=CFrame.new(0,zc6,0)*CFrame.Angles(0,-dIw,0)
local ivG,Txc=VRy.cone[1],VRy.cone[2]
ivG.Adornee,ivG.CFrame,ivG.Length,ivG.Color3=Mo3,FgX,i6t,rCa
Txc.Adornee,Txc.CFrame,Txc.Length,Txc.Color3=Mo3,vgW,i6t,rCa
for fEc=1,OzV do
local nqr=-dIw+(fEc-1)*(2*dIw/OzV)
local rkd=-dIw+fEc*(2*dIw/OzV)
local lKh=Vector3.new(math.sin(nqr)*i6t,zc6,-math.cos(nqr)*i6t)
local iEX=Vector3.new(math.sin(rkd)*i6t,zc6,-math.cos(rkd)*i6t)
local aap=VRy.cone[2+fEc]
aap.Adornee=Mo3
aap.CFrame=CFrame.lookAt(lKh,iEX)
aap.Length=(iEX-lKh).Magnitude
aap.Color3=rCa
end
end
local function tYZ(Juo,v7M,h1T)
if Juo.color~=v7M then
if Juo.color==nil then

Juo.hl.FillColor,Juo.hl.OutlineColor=v7M,v7M
else
iR1:Create(Juo.hl,TweenInfo.new(0.25),{FillColor=v7M,OutlineColor=v7M}):Play()
end
Juo.color=v7M
if Juo.t then Juo.t.TextColor3=v7M end
end
if Juo.t and Juo.text~=h1T then Juo.text=h1T Juo.t.Text=h1T end
end
local BNf={}

local function Ob1(SpD,Shk,lOf)
if BNf[SpD]~=nil then return end

BNf[SpD]=false
if not Shk then return end
local dv5=kfU[SpD]
local Ouh=dv5 and dv5.part
if not Ouh or not(Ouh==SpD or Ouh:IsDescendantOf(SpD))then
Ouh=SpD:IsA("BasePart")and SpD or SpD:FindFirstChildWhichIsA("BasePart",true)
end
if Ouh then
BNf[SpD]=true
tYZ(w5y(SpD,Ouh),Shk,T5U.EspLabels and lOf)
end
end



TQT.pickupNames={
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
local function HrG(zQm)
local RAy=T5U.EspTapeSupplies and T5U.ColTapeSupplies
local qXf=T5U.EspChristmas and T5U.ColChristmas
for R56,wTl in ipairs(T93:GetTagged("Christmas26Token"))do
if wTl:IsDescendantOf(workspace)then
local Bd3=wTl:FindFirstChild("TapeHolder")or wTl:FindFirstChild("PaintBucket")or wTl:FindFirstChild("Twine")
if Bd3 then BNf[wTl]=false end
local ygS=Bd3 or wTl
if ygS.Name=="TapeHolder"then
Ob1(ygS,RAy,"Tape Supplies")
else
Ob1(ygS,qXf,ygS.Name=="PaintBucket"and"Paint Supplies"or(ygS.Name=="Twine"and"Twine"or"Christmas token"))
end
end
end
for Wfd,HSN in ipairs(T93:GetTagged("Ornament"))do
if HSN:IsDescendantOf(workspace)then
Ob1(HSN,qXf,"Ornament")
end
end
local function YoR(zkU)
local p8S=zQm:FindFirstChild(zkU)
if not p8S then return end
for h1c,c3B in ipairs(p8S:GetChildren())do
if BNf[c3B]~=nil then continue end
local T9p=c3B.Name
if T9p=="TapeHolder"or T9p=="Tape Supplies"or T9p=="Wrapping Tape"then
Ob1(c3B,RAy,"Tape Supplies")
elseif T9p=="Ornament"or T9p=="OrnamentCollectibleItem"then
Ob1(c3B,qXf,"Ornament")
elseif zkU=="Christmas26Presents"then
Ob1(c3B,qXf,"Present")
elseif T9p=="ChristmasCookie"then
Ob1(c3B,qXf,"Christmas Cookie")
elseif zkU=="HolidayPickups"or T9p=="PaintBucket"or T9p=="Twine"then
Ob1(c3B,qXf,TQT.pickupNames[T9p]or T9p)
elseif T5U.EspItems then
Ob1(c3B,T5U.ColItem,TQT.pickupNames[T9p]or T9p)
end
end
end
YoR("Items")
YoR("HolidayPickups")
if qXf then YoR("Christmas26Presents")end
end



do
local Qhi={
twisted=Color3.fromHex("DFA9A4"),generator=Color3.fromHex("AAC4DC"),
ornament=Color3.fromHex("FF97BA"),ichor=Color3.fromHex("93A5FF"),rare=Color3.fromHex("69E4FF"),
machine=Color3.fromHex("32FFD1"),lethal=Color3.fromHex("FF2347"),
pebble=Color3.fromHex("FF941F"),glisten=Color3.fromHex("CB8AFF"),
chase=Color3.fromHex("FF644E"),special=Color3.fromHex("FFCA4D"),
}
local M3Q=Color3.fromHex("F5FFFD")
local CB7,F4e,gdX=nil,nil,0
local function h7z(NC0,kYA,zQP,f0D)
local wWA=w5y(NC0,kYA)
BNf[NC0]=true
if wWA.focus==zQP and wWA.urgent==f0D then return end
wWA.focus,wWA.urgent=zQP,f0D
local oTY=wWA.hl
oTY.FillColor=Qhi[zQP]
oTY.OutlineColor=(zQP=="machine"or f0D)and M3Q or Qhi[zQP]
local EBl=zQP=="twisted"or zQP=="generator"
oTY.OutlineTransparency=EBl and 0.2 or 0
if EBl then oTY.FillTransparency=0.82
elseif zQP=="ornament"or zQP=="ichor"or zQP=="rare"then oTY.FillTransparency=0.66
else oTY.FillTransparency=zQP=="machine"and 0.22 or(f0D and 0.29 or(zQP=="lethal"and 0.37 or 0.52))end
end


local DaO={Rare=true,VeryRare=true,UltraRare=true,Common=false,Uncommon=false}
local lKR={
Bandage=true,JumperCable=true,AirHorn=true,Jawbreaker=true,BonBon=true,
ChristmasCookie=true,DandyEasterEggs=true,DandyCorn=true,BallOfWax=true,
Cobweb=true,AlarmClock=true,GlitterGlue=true,HealthKit=true,PopBottle=true,
ChocolateBox=true,SmokeBomb=true,EjectButton=true,Valve=true,ExtraHeart=true,
}
local vxr=setmetatable({},{__mode="k"})
local function AxM(NfC,VsD)
local y0c=NfC:GetAttribute("Rarity")or NfC:GetAttribute("ItemRarity")
if y0c and DaO[y0c]~=nil then return DaO[y0c]end
local CmJ=VsD and VsD:FindFirstChild(NfC.Name)
if not CmJ or not CmJ:IsA("ModuleScript")then return lKR[NfC.Name]end
local vkm=vxr[CmJ]
if vkm~=nil then return vkm end
local UYB,zXG=pcall(require,CmJ)
local j7L=UYB and type(zXG)=="table"and DaO[zXG.Rarity]
if not UYB or type(zXG)~="table"or j7L==nil then j7L=lKR[NfC.Name]==true end
vxr[CmJ]=j7L
return j7L
end
local rYW={
Ornament="ornament",OrnamentCollectibleItem="ornament",ResearchCapsule="ichor",
ExperimentCapsule="ichor",Ichor="ichor",IchorPickup="ichor",IchorCapsule="ichor",
}
local A84={Ornament="ornament",ResearchCapsule="ichor",ExperimentCapsule="ichor",IchorPickup="ichor"}
local function ZWf(NKM,fnh,hOt)
if BNf[NKM]~=nil or NKM.Name=="FakeCapsule"or NKM:GetAttribute("GigiHoardProp")then return end
fnh=fnh or rYW[NKM.Name]
if not fnh and AxM(NKM,hOt)then fnh="rare"end
if not fnh or not NKM.Parent then return end
local jkz=kfU[NKM]
local BYZ=jkz and jkz.part
if not BYZ or not(BYZ==NKM or BYZ:IsDescendantOf(NKM))then
BYZ=NKM:IsA("BasePart")and NKM or NKM:FindFirstChildWhichIsA("BasePart",true)
end
if BYZ then h7z(NKM,BYZ,fnh,false)end
end
local function la3(EaV)
local WG5=EEC:FindFirstChild("ItemModules")
for qje,syb in pairs(A84)do
for uVt,eU5 in ipairs(T93:GetTagged(qje))do
if eU5:IsDescendantOf(workspace)then ZWf(eU5,syb,WG5)end
end
end
for R3V,vI1 in ipairs({"Items","HolidayPickups"})do
local XNN=EaV:FindFirstChild(vI1)
if XNN then
for zzo,Ek3 in ipairs(XNN:GetChildren())do ZWf(Ek3,nil,WG5)end
end
end
end



local function jW5(IXE,W33)
local kr4,ZwU=nil,math.huge
local mPW,n20=nUR.machineStyle()
local FqY=kGZ()>1 and bdH()
for Wf6,wSZ in ipairs(cy1())do
local cFW=CWd(wSZ)
if not cFW then continue end
local dBk=cFW.Position
local O7m=nHi(dBk)
if O7m>=300 then continue end
local dcN=mPL(wSZ)
local ceE=FqY==wSZ and nUR.finishElev~=wSZ
if ceE and dcN>=0.5 then continue end
local Gm4=GDS[wSZ]
local dSP=Gm4 and W33-Gm4.at<4 and Gm4.len or KXx(IXE.Position,dBk)
local bFU=mPW(wSZ,dBk,dSP,O7m,dcN,MTx(dBk))
if ceE and not n20.prime then bFU+=400 end
if bFU<ZwU then kr4,ZwU=wSZ,bFU end
end
return kr4
end
local function ecz(nib,i72,GpN,sG5)
if not r5Y("FloorActive")or r5Y("Panic")or kGZ()<=0 then return end
local uHi=i72:FindFirstChild("Generators")
if not uHi then return end
local Tsa=GpN:FindFirstChild("Decoding")
local bSK=Tsa and Tsa.Value
if typeof(bSK)=="Instance"and bSK.Parent==uHi and T5N(bSK,"Completed")==false then
return bSK,amy(bSK)
end
local E5v=nUR.routeTarget
if E5v and E5v.Parent==uHi and T5N(E5v,"Completed")==false then
if Qns(E5v)then return E5v,amy(E5v)end
if not GbC(E5v)then
local otc=CWd(E5v)
if otc and nHi(otc.Position)<300 then return E5v,otc end
end
end
if F4e~=i72 or sG5>=gdX or(CB7 and
(CB7.Parent~=uHi or T5N(CB7,"Completed")~=false or GbC(CB7)))then
F4e,gdX=i72,sG5+0.85
CB7=jW5(nib,sG5)
end
if CB7 then
local NbA=CWd(CB7)
if NbA and nHi(NbA.Position)<300 then return CB7,NbA end
CB7=nil
end
end
local function CwG(ZpZ,Hke,R89,GCm,tOr)
if Hke.lethal or Hke.kind=="lethal"then return"lethal"end
if Hke.kind=="glisten"or Hke.name=="Glisten"then return"glisten"end
if Hke.name=="Pebble"or ZpZ.Name=="PebbleMonster"then return"pebble"end
if GCm then return"chase"end
if R89>80 or(tonumber(ZpZ:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return end
local fW9=zxz[ZpZ]
if Hke.kind=="fast"or(Hke.kind=="gourdy"and(tonumber(ZpZ:GetAttribute("GourdyRagePercent"))or 0)>=75)
or(fW9 and tOr-fW9.at<1.5 and Hke.kind~="basic")then return"special"end
end
function TQT.resetFocus()
CB7,F4e,gdX=nil,nil,0
end
function TQT.paintFocus(KIE,cmC)
local nTe,NAw=Vh6(),os.clock()
if not nTe or not ygW()then TQT.resetFocus();return end
for bjM,JvY in ipairs(yfc())do
local UqQ=JvY:FindFirstChild("HumanoidRootPart")
if UqQ then
local IVK=(UqQ.Position-KIE.Position).Magnitude
local znF=IVK<50 and TQT.lockedBy(JvY,nTe)
local R6l=CwG(JvY,ruQ(JvY),IVK,znF,NAw)
h7z(JvY,UqQ,R6l or"twisted",znF)
end
end
local WA2,NSy=ecz(KIE,cmC,nTe,NAw)
for yeU,CtL in ipairs(I6o())do
if T5N(CtL,"Completed")==false then
local RBj=CtL==WA2 and NSy or amy(CtL)
if RBj then h7z(CtL,RBj,CtL==WA2 and"machine"or"generator",false)end
end
end
la3(cmC)
end
end




function TQT.paintPartialRigs(skg,L4Z)
if not skg then return end
for hBo,AWe in ipairs(skg:GetChildren())do
if BNf[AWe]or not TQT.rosterMember(AWe)then continue end
local cRm=ruQ(AWe)
if not cRm.known then continue end
local Gpl=AWe.PrimaryPart
if not Gpl or not Gpl:IsDescendantOf(AWe)then Gpl=AWe:FindFirstChild("Head")end
if not Gpl or not Gpl:IsA("BasePart")then
local rnd=kfU[AWe]and kfU[AWe].part
Gpl=rnd and rnd:IsDescendantOf(AWe)and rnd or AWe:FindFirstChildWhichIsA("BasePart",true)
end
if Gpl and AWe.Parent==skg then
BNf[AWe]=true
local FfG=w5y(AWe,Gpl)
local UFC=T5U.EspLabels and("%s  %d st"):format(cRm.name,math.floor(KXx(Gpl.Position,L4Z.Position)))
tYZ(FfG,T5U.ColMonster,UFC)
if FfG.ring then mkr(FfG,Gpl,nil)end
if FfG.cone then dfT(FfG)end
end
end
end

local function i3m()
local NYt=T5U.LockIn and T5U.ESP and TQT.lockedBy~=nil
if TQT.focusActive~=NYt then
TQT.focusActive=NYt
TQT.resetFocus()
for D1v in pairs(kfU)do rKK(D1v)end
end
if not T5U.ESP and not next(kfU)then return end
table.clear(BNf)
local N39,c5p=IFf(),ZTa()
if NYt and N39 and c5p then
TQT.paintFocus(N39,c5p)
elseif T5U.ESP and N39 and c5p then
if T5U.EspMonsters then
local gg8=TQT.rosterFor(c5p)
for Cca,BC6 in ipairs(l3O().list)do
local Mty=gg8 and BC6.m.Parent==gg8 and TQT.rosterMember(BC6.m)and BC6.m:FindFirstChild("HumanoidRootPart")
if Mty and Mty:IsA("BasePart")then
BNf[BC6.m]=true
local ZGA=zxz[BC6.m]
local dkm=(BC6.chasing or(ZGA and os.clock()-ZGA.at<1.5))and T5U.ColChase or T5U.ColMonster
local PfV
if T5U.EspLabels then
local vi9={}
if BC6.huntsMe then vi9[#vi9+1]="HUNTING YOU"elseif BC6.ordered then vi9[#vi9+1]="ORDERS"elseif BC6.recalled then vi9[#vi9+1]="recalled"end
if BC6.chasing then vi9[#vi9+1]="CHASING"
elseif BC6.busy then
local WYV=BC6.target
vi9[#vi9+1]="after "..tostring(WYV and(WYV:GetAttribute("ToonName")or WYV.Name)or"?")
elseif BC6.sees then vi9[#vi9+1]="sees you"end
if ZGA and os.clock()-ZGA.at<1.5 then vi9[#vi9+1]="ABILITY"
elseif BC6.p.cd>0 and BC6.p.kind~="basic"then
local TqI=ZGA and(ZGA.at+BC6.p.cd-os.clock())or 0
if TqI>0 then vi9[#vi9+1]=("cd %ds"):format(math.ceil(TqI))end
end
if BC6.p.kind=="gourdy"then vi9[#vi9+1]=("rage %d%%"):format(tonumber(BC6.m:GetAttribute("GourdyRagePercent"))or 0)end
if BC6.p.kind=="lethal"then vi9[#vi9+1]="LETHAL"end
PfV=("%s  %d st"):format(BC6.p.name,math.floor(BC6.d))
if#vi9>0 then PfV..="\n"..table.concat(vi9," · ")end
end
local lIB=w5y(BC6.m,Mty)
tYZ(lIB,dkm,PfV)
local nOY=T5U.EspVision and not uUH(BC6.m,BC6.p)
local Fxc,wzg,nqR
if nOY then Fxc,wzg,nqR=RIE(BC6.m,BC6.p)end
local DW6=Fxc and BC6.d<Fxc*2.2
mkr(lIB,Mty,DW6 and wzg or nil,dkm)
qWQ(lIB,Mty,DW6 and Fxc or nil,nqR,dkm)
end
end
TQT.paintPartialRigs(gg8,N39)
end
if T5U.EspGens then
for C25,QuL in ipairs(I6o())do
local l46=amy(QuL)
if l46 and T5N(QuL,"Completed")==false then
BNf[QuL]=true
local y5c
if T5U.EspLabels then
local GA0,tXI=T5N(QuL,"CurrentAmount"),T5N(QuL,"RequiredAmount")
local qPk=GA0 and tXI and tXI>0 and math.floor(math.clamp(GA0/tXI,0,1)*100)
y5c=("Machine %s  %d st"):format(qPk and(qPk.."%")or"-",math.floor(KXx(l46.Position,N39.Position)))
end
tYZ(w5y(QuL,l46),T5U.ColGen,y5c)
end
end
end
if T5U.EspItems or T5U.EspTapeSupplies or T5U.EspChristmas then
HrG(c5p)
end
if T5U.EspToons then
for yLa,PTg in ipairs(rih())do
local Qpt=PTg:FindFirstChild("HumanoidRootPart")
local v7m=PTg:FindFirstChildOfClass("Humanoid")
if PTg~=Vh6()and Qpt and Qpt:IsA("BasePart")and v7m and v7m.Health>0 then
BNf[PTg]=true
local i9E=T5U.EspLabels and("%s  %d♥"):format(PTg:GetAttribute("ToonName")or PTg.Name,v7m.Health)
tYZ(w5y(PTg,Qpt),T5U.ColToon,i9E)
end
end
end
end
for Xf2 in pairs(kfU)do
if not BNf[Xf2]then rKK(Xf2)end
end
table.clear(BNf)
end
TQT.spawn(function()
while NAV and CgM do
local LXq,iqs=pcall(i3m)
if not LXq then TQT.fault("Overlays",iqs)mLn.DandyHubEspError=iqs end
task.wait(0.15)
end
end)



do
local B3F=game:GetService("Lighting")
local uiQ={
Ambient=Color3.fromRGB(200,200,200),OutdoorAmbient=Color3.fromRGB(200,200,200),
Brightness=2,ExposureCompensation=0,GlobalShadows=false,
FogEnd=100000,FogStart=99999,
}
local h7e={Density=0,Haze=0,Glare=0}
local D6A,s6C=false,{}
local function b5j(kjv)
local UFf=s6C[kjv]
if not UFf then return end
s6C[kjv]=nil
for fXe,wue in ipairs(UFf.connections)do wue:Disconnect()end
for AJ2,G4B in pairs(UFf.original)do
pcall(function()
if kjv[AJ2]==UFf.targets[AJ2]then kjv[AJ2]=G4B end
end)
end
end
local function cBB(Dnw,ouK)
if s6C[Dnw]then return end
local PYl={original={},connections={},targets=ouK}
s6C[Dnw]=PYl
for AMH,Vty in pairs(ouK)do
local function mwI()
if s6C[Dnw]~=PYl then return end
local q4l=Dnw[AMH]
if q4l~=Vty then
PYl.original[AMH]=q4l
Dnw[AMH]=Vty
end
end
table.insert(PYl.connections,Dnw:GetPropertyChangedSignal(AMH):Connect(mwI))
mwI()
end
end
local function kdM(kTH)
if D6A and kTH.Parent==B3F and kTH:IsA("Atmosphere")then cBB(kTH,h7e)end
end
function TQT.setFullbright(hb0)
if hb0==D6A then return end
D6A=hb0
if D6A then
cBB(B3F,uiQ)
for DdR,QXe in ipairs(B3F:GetChildren())do kdM(QXe)end
else
for AM0 in pairs(s6C)do b5j(AM0)end
end
end
mwz(B3F.ChildAdded:Connect(kdM))
mwz(B3F.ChildRemoved:Connect(b5j))
end



do
local skj=100
local yJH=game:GetService("GuiService")


local f2e={
box=Color3.fromRGB(42,42,46),slot=Color3.fromRGB(52,52,57),
edge=Color3.fromRGB(10,10,12),text=Color3.new(1,1,1),
fill=Color3.fromRGB(104,104,112),dim=Color3.fromRGB(170,170,176),
red=Color3.fromRGB(255,96,96),
}
local YYl,Ezb=f2e.text,f2e.red
local function jWt(Vrw,JOW)return Vrw and Vrw:FindFirstChild(JOW)end
local function Ied(atA)
return atA and(atA:IsA("TextLabel")or atA:IsA("TextButton"))and atA.Text:gsub("<[^>]*>","")or""
end
local function J35(cnd,Kbc)
local pgo=Instance.new("UICorner")
pgo.CornerRadius,pgo.Parent=UDim.new(0,8),cnd
if Kbc then
local Yl5=Instance.new("UIStroke")
Yl5.ApplyStrokeMode,Yl5.Thickness=Enum.ApplyStrokeMode.Border,3
Yl5.Color,Yl5.Parent=f2e.edge,cnd
end
end
local function SfG(psC,OQF,Nvt)
local xuT=Instance.new("TextLabel")
xuT.Name,xuT.Archivable,xuT.Active=OQF,false,false
xuT.AutoLocalize=false
if OQF=="LockInText"then J35(xuT,true)end
xuT.BackgroundColor3,xuT.BackgroundTransparency=f2e.box,Nvt and 0 or 1
xuT.TextColor3,xuT.Font=YYl,Enum.Font.FredokaOne
xuT.BorderSizePixel,xuT.Text,xuT.TextScaled=0,"",true
xuT.TextWrapped,xuT.RichText=false,false
local VRa=Instance.new("UITextSizeConstraint")
VRa.MinTextSize,VRa.MaxTextSize,VRa.Parent=1,16,xuT
xuT.Parent=psC
return xuT
end
local function J5k(JKz,lEH)
local gAy=Instance.new("Frame")
gAy.Name,gAy.Active,gAy.ClipsDescendants=lEH,false,true
gAy.BorderSizePixel,gAy.BackgroundColor3,gAy.BackgroundTransparency=0,f2e.box,0.08
if lEH~="LockIn"then J35(gAy,true)end
gAy.Parent=JKz
return gAy
end
local function At5(l28,Apr)
if l28.Text~=Apr then l28.Text=Apr end
end

local function zKR(yjp,sRt)
local pzc=EEC
for n8s in yjp:gmatch("[^.]+")do pzc=jWt(pzc,n8s)end
local X7d=type(sRt)=="string"and sRt~=""and jWt(pzc,sRt)
local j0H=X7d and X7d:IsA("ModuleScript")and TQT.definition(X7d)
return j0H or nil
end
local function A5f(SFW,enG,Il5)
local kkH=zKR(SFW,enG)
local hcD=kkH and kkH[Il5 or"Icon"]
return type(hcD)=="string"and hcD or""
end
local function iBr(vk9,eKD)
local qS5=vk9:GetAttribute("MaskToon")
local cE8=type(qS5)=="string"and qS5~=""and qS5 or tostring(vk9:GetAttribute("ToonName")or"")
local VAj=A5f("SharedData.TowerData",cE8,"AbilityIcon")
if VAj==""then VAj=A5f("SharedData.TowerData",(cE8:gsub("[%s&]",""):gsub("And","")),"AbilityIcon")end
if VAj~=""then return VAj end
for TO8,ycc in ipairs(eKD:GetDescendants())do
if ycc:IsA("ImageLabel")and ycc.Name=="Icon"and ycc.Image~=""then return ycc.Image end
end
return""
end
local function xpu(qq0)
local PTD,hHM=jWt(qq0,"ScreenGui"),jWt(qq0,"HUD")
for NJs,obM in ipairs({jWt(jWt(PTD,"Menu"),"Hearts")or false,
jWt(PTD,"HealthFrame")or false,jWt(hHM,"LeftStatus")or false})do
for qY5,aFV in ipairs(obM and obM:GetDescendants()or{})do
if aFV:IsA("ImageLabel")and aFV.Image~=""and aFV.Name:match("^Heart%d*$")then return aFV.Image end
end
end
end
local function UQO(FPA,yFm)
local Bie=Instance.new("ImageLabel")
Bie.Name,Bie.Archivable,Bie.Active=yFm,false,false
Bie.BackgroundTransparency,Bie.BorderSizePixel=1,0
Bie.ScaleType,Bie.Parent=Enum.ScaleType.Fit,FPA
return Bie
end
local function mse(zDG,CCg)
if zDG.Image~=CCg then zDG.Image=CCg end
zDG.Visible=CCg~=""
end



local function NoE(QVT,WH2)
if(tonumber(QVT:GetAttribute("EyeGlowRecallStrength"))or 0)>0 then return false end
local dvG=jWt(QVT,"ChasingValue")
local WQv=dvG and dvG:IsA("ObjectValue")and dvG.Value
if WQv then
if WQv~=WH2 and WQv~=LIM then return false end
local LwU=jWt(QVT,"Chasing")
return QVT:GetAttribute("Chasing")==true or(LwU and LwU:IsA("BoolValue")and LwU.Value==true)or false
end
return QVT:GetAttribute("DessaHuntTarget")==LIM.Name
end
TQT.lockedBy=NoE
local function sl8(h5W,L6F)
if h5W.alert~=L6F.alert then return h5W.alert end
if h5W.d~=L6F.d then return h5W.d<L6F.d end
return h5W.name<L6F.name
end
local function afd(r3A,CXL,g7g)
local DZW,AIq=0,0
for JNH,VHS in ipairs(yfc())do
local VCy=(lAg(VHS)-g7g).Magnitude
if VCy<=skj then
DZW+=1
local Id0=r3A[DZW]or{}
Id0.name,Id0.d=ruQ(VHS).name,VCy
Id0.icon=A5f("MonsterData",VHS.Name)
Id0.alert=VCy<50 and NoE(VHS,CXL)
if Id0.alert then AIq+=1 end
r3A[DZW]=Id0
end
end
for Xnu=#r3A,DZW+1,-1 do r3A[Xnu]=nil end
if DZW>1 then table.sort(r3A,sl8)end
return AIq
end




local P2r={
Inventory={Margin={Slots={Slot1=1,Slot2=2,Slot3=3,Slot4=4}}},
Ability={AbilityButton="Ability",Trinkets=true},
}
local efg={
HUD={LeftStatus=true,RightControls=P2r},
ScreenGui={HealthFrame=true,AbilityIcon=true,TrinketSlot1=true,TrinketSlot2=true,
Menu={Stamina=true,Hearts=true,Inventory=P2r.Inventory,Tapes=true,Trinkets=true}},
}

local z3K={}
local function o8I(vX7)
local TDi=z3K[vX7]
if TDi then return TDi.normal end
return vX7.Visible
end

local function pOc(Blh,DwJ,lXh,A9R)
if type(DwJ)=="number"then
local UVx=jWt(A9R,"Slot"..DwJ)
local rX0=UVx and UVx.Value
if not rX0 or rX0==""or rX0=="None"then return"","",false end
rX0=tostring(rX0)
local Yya=jWt(Blh,"Charges")
local zM3=Yya and o8I(Yya)and Ied(Yya)or""
local zOT=A5f("ItemModules",rX0)
if zOT==""then return"",rX0:gsub("(%l)(%u)","%1 %2"),false end
return zOT,zM3,false
end
local p1O=Blh:GetAttribute("state")
local rW5=Ied(jWt(jWt(Blh,"Cooldown"),"Label"))
local t4M=iBr(lXh,Blh)
if p1O=="Cooldown"and rW5~=""then return t4M,rW5,true end
if p1O and p1O~="Ready"then return t4M,tostring(p1O),true end
return t4M,t4M==""and"Ability"or"",false
end

local jn9
local function DkD(iT1)
if iT1.closed then return end
iT1.closed=true
for erE,dD6 in ipairs(iT1.links)do dD6:Disconnect()end
for a2j,T64 in pairs(iT1.children)do DkD(T64)end
for aVD,fIk in ipairs(iT1.created)do fIk:Destroy()end
if iT1.button then iT1.owner.buttons[iT1.button]=nil end
for ksd,P9L in ipairs(iT1.changes)do
if z3K[P9L.o]==P9L then z3K[P9L.o]=nil end
pcall(function()
if P9L.o[P9L.key]==P9L.value then P9L.o[P9L.key]=P9L.normal end
end)
end
end
local function Rfs(m3Z)
return{owner=m3Z,children={},links={},changes={},created={}}
end
local function Th7(L1i,MHB,qrK)
table.insert(L1i.links,MHB:Connect(function(...)
if L1i.closed then return end
local GBu,kwS=pcall(qrK,...)
if not GBu then
T5U.LockIn=false
TQT.stopLockIn()
TQT.fault("Lock In",kwS)
end
end))
end
local function myH(ptn,AaA,flr,E7D)
local dxT={o=AaA,key=flr,normal=AaA[flr],value=E7D}
table.insert(ptn.changes,dxT)
Th7(ptn,AaA:GetPropertyChangedSignal(flr),function()
if AaA[flr]~=E7D then
dxT.normal=AaA[flr]
AaA[flr]=E7D
end
end)
AaA[flr]=E7D
return dxT
end


local function L8m(gPA,O0m)
if O0m:IsA("GuiObject")then z3K[O0m]=myH(gPA,O0m,"Visible",false)end
end
local function uDh(E0i)
for IgT,REe in ipairs(E0i:GetChildren())do
if(REe.Name=="LockInText"and REe:IsA("TextLabel")or REe.Name=="LockInScale"and REe:IsA("UIScale"))
and not REe.Archivable then REe:Destroy()end
end
end
local function mbd(QSb,D6o,AMT,QqM)
if D6o:IsA("GuiObject")then uDh(D6o)end
if AMT==true then L8m(QSb,D6o);return end
local aQQ=type(AMT)~="table"
if aQQ and not D6o:IsA("GuiButton")then return end
if QqM and D6o:IsA("GuiObject")then
myH(QSb,D6o,"BackgroundTransparency",1)
if D6o:IsA("ImageButton")or D6o:IsA("ImageLabel")then myH(QSb,D6o,"ImageTransparency",1)end
if D6o:IsA("TextButton")or D6o:IsA("TextLabel")then
myH(QSb,D6o,"TextTransparency",1)
myH(QSb,D6o,"TextStrokeTransparency",1)
end
end
if aQQ then
local XVe=SfG(D6o,"LockInText",true)
XVe.AnchorPoint,XVe.Position=Vector2.new(0.5,0.5),UDim2.fromScale(0.5,0.5)
XVe.Visible,XVe.ZIndex=false,D6o.ZIndex+1
QSb.button=D6o
local Jiz,jG8=UQO(XVe,"Art"),SfG(XVe,"Note")
Jiz.Position,Jiz.Size=UDim2.fromScale(0.08,0.08),UDim2.fromScale(0.84,0.84)
jG8.ZIndex,Jiz.ZIndex=XVe.ZIndex+2,XVe.ZIndex+1
jG8.TextStrokeTransparency=0
if type(AMT)=="number"then XVe:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
QSb.owner.buttons[D6o]={key=AMT,label=XVe,art=Jiz,note=jG8,
limit=jG8:FindFirstChildOfClass("UITextSizeConstraint")}
table.insert(QSb.created,XVe)
end
local function e42(r3p)
if QSb.children[r3p]or r3p.Name=="Template"or r3p.Parent~=D6o then return end
if r3p.Name=="LockInText"then
local ohe=QSb.owner.buttons[D6o]
if ohe and r3p~=ohe.label and r3p:IsA("TextLabel")and not r3p.Archivable then r3p:Destroy()end
return
end
local QyC=not aQQ and AMT[r3p.Name]
local YnD
if QqM and r3p:IsA("Folder")then


YnD=Rfs(QSb.owner)
QSb.children[r3p]=YnD
mbd(YnD,r3p,{},true)
elseif QqM and r3p:IsA("UIStroke")then
YnD=Rfs(QSb.owner)
QSb.children[r3p]=YnD
myH(YnD,r3p,"Enabled",false)
elseif QyC and(r3p:IsA("GuiObject")or r3p:IsA("ScreenGui"))then
YnD=Rfs(QSb.owner)
QSb.children[r3p]=YnD
mbd(YnD,r3p,QyC,r3p:IsA("GuiObject")and QyC~=efg.ScreenGui.Menu)
elseif QqM and r3p:IsA("GuiObject")and(aQQ or not r3p:IsA("GuiButton"))then
YnD=Rfs(QSb.owner)
QSb.children[r3p]=YnD
L8m(YnD,r3p)
end
end
Th7(QSb,D6o.ChildAdded,e42)
Th7(QSb,D6o.ChildRemoved,function(O4U)
local Yym=QSb.children[O4U]
if Yym then DkD(Yym);QSb.children[O4U]=nil end
end)
for woS,QAP in ipairs(D6o:GetChildren())do e42(QAP)end
end




local function Ado(oDP)
local qF2,s7Q=oDP.Name,oDP.Parent
if not s7Q then return false end
if qF2:sub(1,10)=="GiftToast_"then return true end
if qF2=="CheerSlot"or qF2=="HoverZone"then return s7Q.Name=="Christmas26Cheer"end
if qF2=="Topbar"then return s7Q.Name=="HUD"end
return false
end
local function CEm(tBe,a9M)
local fmp=Rfs(tBe.owner)
tBe.children.clutter=fmp
local function eJP(EEA)
if fmp.children[EEA]or not EEA:IsA("GuiObject")or not Ado(EEA)then return end
local iOp=Rfs(tBe.owner)
fmp.children[EEA]=iOp
L8m(iOp,EEA)
end
Th7(fmp,a9M.DescendantAdded,eJP)
Th7(fmp,a9M.DescendantRemoving,function(KIJ)
local S4g=fmp.children[KIJ]
if S4g then DkD(S4g);fmp.children[KIJ]=nil end
end)
for Dhx,fjH in ipairs(a9M:GetDescendants())do eJP(fjH)end
end

local function ekh(aDn)
local ePx=Rfs(nil)
ePx.owner,ePx.pg,jn9=ePx,aDn,ePx
ePx.buttons,ePx.list,ePx.rows={},{},{}


for Y18,uot in ipairs(aDn:GetChildren())do
if uot.Name=="VeesLockIn"and uot:IsA("ScreenGui")and uot:GetAttribute("VeeOverlay")==true then
uot:Destroy()
end
end
local knd=Instance.new("ScreenGui")
ePx.gui=knd
table.insert(ePx.created,knd)
knd.Name,knd.Archivable,knd.ResetOnSpawn="VeesLockIn",false,false
knd:SetAttribute("VeeOverlay",true)
knd.DisplayOrder,knd.ZIndexBehavior=TQT.gui.DisplayOrder-1,Enum.ZIndexBehavior.Sibling
knd.IgnoreGuiInset=true
pcall(function()
knd.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
knd.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None
end)
knd.Parent=aDn
local JQV=J5k(knd,"LockIn")
JQV.BackgroundTransparency,JQV.ZIndex=1,0
JQV.Size=UDim2.fromScale(1,1)
ePx.layer=JQV
JQV.Visible=false

local function Y4G(NC3,rRb,tcU,Gqt,Nu1,NmC,ZaT)
local hyk=J5k(NC3,rRb)
hyk.Position,hyk.Size=UDim2.fromOffset(tcU,Gqt),UDim2.fromOffset(Nu1,NmC)
if ZaT then hyk:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)end
return hyk
end
local function YPa(o8d,b4C,Q4L,rkR,vzE,Cob,sCW)
local nUE=SfG(o8d,b4C)
nUE.Position,nUE.Size=UDim2.fromOffset(Q4L,rkR),UDim2.fromOffset(vzE,Cob)
nUE:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=sCW
nUE.TextStrokeTransparency=0.4
return nUE
end
ePx.status=Instance.new("Frame")
ePx.status.Name,ePx.status.Active,ePx.status.BackgroundTransparency="Status",false,1
ePx.status.AnchorPoint,ePx.status.Size=Vector2.new(0,1),UDim2.fromOffset(386,106)
ePx.status.Parent=JQV
ePx.scale=Instance.new("UIScale")
ePx.scale.Parent=ePx.status
local bRB=Y4G(ePx.status,"Tapes",0,0,114,60)
ePx.tapeArt=UQO(bRB,"Art")
ePx.tapeArt.Position,ePx.tapeArt.Size=UDim2.fromOffset(8,13),UDim2.fromOffset(36,34)
ePx.tapes=YPa(bRB,"Count",46,9,62,42,36)
ePx.heartBox,ePx.hearts=Y4G(ePx.status,"Hearts",118,0,156,60),{}
ePx.staminaBox=Y4G(ePx.status,"Stamina",0,64,274,42)
ePx.fill=Instance.new("Frame")
ePx.fill.Name,ePx.fill.BorderSizePixel,ePx.fill.BackgroundColor3="Fill",0,f2e.fill
ePx.fill.Parent=ePx.staminaBox
J35(ePx.fill)
ePx.stamina=YPa(ePx.staminaBox,"Value",10,5,254,32,28)
ePx.stamina.TextXAlignment,ePx.stamina.ZIndex=Enum.TextXAlignment.Left,2
ePx.trinkets={}
for GYC=1,2 do
local m0m=Y4G(ePx.status,"Trinket"..GYC,280+(GYC-1)*55,54,51,51,true)
local z9N=UQO(m0m,"Art")
z9N.Position,z9N.Size=UDim2.fromOffset(6,6),UDim2.fromOffset(39,39)
ePx.trinkets[GYC]=z9N
end

ePx.top=Instance.new("Frame")
ePx.top.Name,ePx.top.Active,ePx.top.BackgroundTransparency="FloorBar",false,1
ePx.top.AnchorPoint,ePx.top.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,4)
ePx.top.Size=UDim2.fromOffset(480,72)
ePx.top.Visible=false
ePx.top.Parent=JQV
ePx.topScale=Instance.new("UIScale")
ePx.topScale.Parent=ePx.top
ePx.floor=YPa(ePx.top,"Floor",0,0,480,20,19)
ePx.pill=Y4G(ePx.top,"Objective",0,22,480,26,true)
local vy5=Instance.new("UIGradient")
vy5.Rotation=90
vy5.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(150,150,150))
vy5.Parent=ePx.pill
ePx.objective=YPa(ePx.pill,"Value",10,2,460,22,19)
ePx.message=YPa(ePx.top,"Message",0,51,480,21,17)
ePx.floor.TextStrokeTransparency,ePx.message.TextStrokeTransparency=0,0
ePx.radar=J5k(JQV,"Nearby")
ePx.radar.AnchorPoint=Vector2.new(1,0)
ePx.head=SfG(ePx.radar,"Heading",true)
ePx.head.Font=Enum.Font.FredokaOne
J35(ePx.head)
ePx.headLimit=ePx.head:FindFirstChildOfClass("UITextSizeConstraint")
local QAq=Instance.new("ScrollingFrame")
QAq.Name,QAq.BorderSizePixel,QAq.BackgroundTransparency="Twisteds",0,1
QAq.ScrollingDirection,QAq.ScrollBarThickness=Enum.ScrollingDirection.Y,3
QAq.ScrollBarImageColor3,QAq.ClipsDescendants=YYl,true
QAq.Parent,ePx.scroll=ePx.radar,QAq
mbd(ePx,aDn,efg,false)
CEm(ePx,aDn)
return ePx
end
local function sH7(EuS,Qoz)
while EuS and EuS~=Qoz do
if EuS:IsA("GuiObject")and not EuS.Visible then return false end
if EuS:IsA("ScreenGui")and not EuS.Enabled then return false end
EuS=EuS.Parent
end
return EuS==Qoz
end
local function Ey6(isC,odH,xrY,Bva,r8z)
isC.scale.Scale=math.clamp(math.min(Bva/1100,r8z/620),0.55,1.35)
isC.status.Position=UDim2.new(0,10,1,-10)
local rNh=jWt(jWt(pLd,"PlayerStats"),LIM.Name)
local c3z=jWt(rNh,"SurvivalPoints")
mse(isC.tapeArt,A5f("ItemModules","Tape"))
At5(isC.tapes,tostring(c3z and c3z.Value or"-"))
isC.heartImage=isC.heartImage or xpu(isC.pg)
local uqr=math.clamp(math.floor(xrY.MaxHealth),0,10)
local BZZ=math.min(44,math.floor(146/math.max(1,uqr)))
for sgG=1,uqr do
local On2=isC.hearts[sgG]
if not On2 then
On2={art=UQO(isC.heartBox,"Heart"),glyph=SfG(isC.heartBox,"Glyph")}
On2.glyph:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=48
isC.hearts[sgG]=On2
end
local krG,zoS=UDim2.fromOffset(8+(sgG-1)*BZZ,math.floor((60-BZZ)/2)),sgG<=xrY.Health
On2.art.Position,On2.art.Size=krG,UDim2.fromOffset(BZZ-2,BZZ)
On2.glyph.Position,On2.glyph.Size=krG,UDim2.fromOffset(BZZ-2,BZZ)
mse(On2.art,isC.heartImage or"")
On2.art.ImageTransparency=zoS and 0 or 0.8
On2.glyph.Visible=not isC.heartImage
At5(On2.glyph,"♥")
On2.glyph.TextTransparency=zoS and 0 or 0.8
end
for LzG=#isC.hearts,uqr+1,-1 do
local aSG=table.remove(isC.hearts)
aSG.art:Destroy()
aSG.glyph:Destroy()
end
isC.heartBox.BackgroundColor3=xrY.Health<=1 and Color3.fromRGB(120,36,40)or f2e.box
local b6x=T5U.SprintBoost or Wmi.unlimited(odH)
local Ozu,h9V=ShP("CurrentStamina")or 0,ShP("Stamina")or 0
local dCY=b6x and 1 or h9V>0 and math.clamp(Ozu/h9V,0,1)or 0
isC.fill.Size=UDim2.fromScale(dCY,1)
isC.fill.Visible=dCY>0
At5(isC.stamina,b6x and"Stamina: INF"or("Stamina: %d/%d"):format(Ozu,h9V))
local UzO=jWt(odH,"Trinkets")
for Pvr=1,2 do
local VmJ=jWt(UzO,"Trinket"..Pvr)
local JMF=VmJ and VmJ.Value or odH:GetAttribute("EquippedTrinket"..Pvr)
mse(isC.trinkets[Pvr],A5f("SharedData.TrinketData",JMF and tostring(JMF)))
end
end


local function Y51(AKg,FqD)
local uGm=jWt(jWt(AKg.pg,"HUD"),"Topbar")
AKg.top.Visible=uGm~=nil and o8I(uGm)
if not AKg.top.Visible then return end
AKg.topScale.Scale=math.min(math.clamp(FqD/900,0.7,1.35),FqD*0.56/480)
local function m7n(gkf)
local NUp=uGm:FindFirstChild(gkf,true)
local IKR=NUp and(Ied(NUp))or""

local xdw=NUp~=nil and IKR~=""and NUp.TextTransparency<1
while xdw and NUp~=uGm do
if NUp:IsA("GuiObject")and not NUp.Visible then xdw=false end
NUp=NUp.Parent
end
return IKR,xdw
end
local function QTR(Dcq)
if Dcq~=Dcq:upper()then return Dcq end
return(Dcq:gsub("(%a)(%a*)",function(Y6v,bo3)return Y6v..bo3:lower()end))
end
local VRQ=m7n("FloorLabel")
local CuJ=r5Y("Floor")
At5(AKg.floor,((VRQ~=""and VRQ or"FLOOR").." "..tostring(CuJ or"-")):upper())
local ZB3=QTR((m7n("MachineCount")))
At5(AKg.objective,ZB3)
AKg.pill.Visible=ZB3~=""
local aOP,wrW=m7n("Message")
At5(AKg.message,aOP)
AKg.message.Visible=wrW
end
local function qpF(aiY,z0Z,zjr,T4K,ADp)
local CyT,h7r,XmO=#aiY.list,aiY.list,aiY.scroll
local vLe=math.min(CyT,ADp)
aiY.radar.Size=UDim2.fromOffset(zjr,(vLe+1)*T4K)
local mri=math.max(1,math.floor(T4K*0.09))
aiY.head.Position=UDim2.fromOffset(mri,mri)
aiY.head.Size=UDim2.fromOffset(zjr-2*mri,T4K-2*mri)
aiY.headLimit.MaxTextSize=math.clamp(math.floor(T4K*0.72),1,aiY.maxText)
local bab=z0Z>0 and("%d ON YOU   /   %d NEAR"):format(z0Z,CyT)or("TWISTEDS   "..CyT)
At5(aiY.head,bab)
aiY.head.BackgroundColor3=z0Z>0 and f2e.red or f2e.slot
aiY.head.TextColor3=z0Z>0 and f2e.edge or f2e.text
XmO.Visible,XmO.ScrollingEnabled,XmO.Active=vLe>0,CyT>vLe,CyT>vLe
XmO.Position,XmO.Size=UDim2.fromOffset(0,T4K),UDim2.fromOffset(zjr,vLe*T4K)
XmO.CanvasSize=UDim2.fromOffset(0,CyT*T4K)
local CFf=z0Z>0 and h7r[1].name
if CFf~=aiY.nearest or z0Z~=aiY.warnings or CyT<=vLe then XmO.CanvasPosition=Vector2.zero end
aiY.nearest,aiY.warnings=CFf,z0Z
for wf3,PEH in ipairs(h7r)do
local mRd=aiY.rows[wf3]
if not mRd then
mRd={name=SfG(XmO,"Name"),dist=SfG(XmO,"Distance"),art=UQO(XmO,"Portrait")}
mRd.name.TextXAlignment=Enum.TextXAlignment.Left
mRd.dist.TextXAlignment=Enum.TextXAlignment.Right
mRd.nameLimit=mRd.name:FindFirstChildOfClass("UITextSizeConstraint")
mRd.distLimit=mRd.dist:FindFirstChildOfClass("UITextSizeConstraint")
aiY.rows[wf3]=mRd
end
local ioC=(wf3-1)*T4K
mRd.name.Visible,mRd.dist.Visible=true,true
local ir7,g4J=math.max(5,math.round(T4K*0.42)),math.floor(zjr*0.68)
mse(mRd.art,PEH.icon or"")
mRd.art.Position,mRd.art.Size=UDim2.fromOffset(mri,ioC+1),UDim2.fromOffset(T4K-2,T4K-2)
if mRd.art.Visible then ir7=T4K+mri end
mRd.nameLimit.MaxTextSize,mRd.distLimit.MaxTextSize=aiY.maxText,aiY.maxText
mRd.name.Position,mRd.name.Size=UDim2.fromOffset(ir7,ioC+mri),UDim2.fromOffset(g4J-ir7-1,T4K-2*mri)
mRd.dist.Position,mRd.dist.Size=UDim2.fromOffset(g4J,ioC+mri),UDim2.fromOffset(zjr-g4J-ir7-1,T4K-2*mri)
mRd.name.TextColor3,mRd.dist.TextColor3=PEH.alert and Ezb or YYl,PEH.alert and Ezb or f2e.dim
At5(mRd.name,PEH.name)
At5(mRd.dist,math.floor(PEH.d).." st")
end
for XEB=#aiY.rows,CyT+1,-1 do
local B92=table.remove(aiY.rows)
B92.name:Destroy()
B92.dist:Destroy()
B92.art:Destroy()
end
end


local function Y4T()
local JEH=yJH:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
local W4R=yJH:GetInsetArea(Enum.ScreenInsets.TopbarSafeInsets)
return W4R.Min.X-JEH.Min.X,W4R.Max.X-JEH.Min.X,W4R.Min.Y-JEH.Min.Y,W4R.Max.Y-JEH.Min.Y
end
local function dfg()
local nyw=yJH.TopbarInset
return nyw.Min.X,nyw.Max.X,nyw.Min.Y,nyw.Max.Y
end
local function wcO(Yjr,c7g,HVZ,pih,ZsQ)
local cML,pGE,U0a,c47,jXp=pcall(Y4T)
if not cML then cML,pGE,U0a,c47,jXp=pcall(dfg)end
if not cML then pGE,U0a,c47,jXp=0,c7g,0,select(1,yJH:GetGuiInset()).Y end
local XjF=6
pGE,U0a=math.max(0,pGE),math.min(c7g,U0a)
local kML,StX=U0a-XjF,c47+XjF
if U0a-pGE<pih+XjF*2 then kML,StX=c7g-XjF,jXp+XjF end
local K10=Yjr.layer.AbsolutePosition
local SK4=jWt(jWt(Yjr.pg,"HUD"),"TopNav")
for S0C,HSc in ipairs(SK4 and SK4:GetDescendants()or{})do
if HSc:IsA("GuiButton")and sH7(HSc,Yjr.pg)then
local XD0,FbI=HSc.AbsolutePosition,HSc.AbsoluteSize
local db1,Gz3=XD0.X-K10.X,XD0.Y-K10.Y
if db1<kML and db1+FbI.X>kML-pih and Gz3<StX+ZsQ and Gz3+FbI.Y>StX then StX=Gz3+FbI.Y+3 end
end
end
Yjr.radar.Position=UDim2.new(1,kML-c7g,0,StX)
end
local function PiG(bjX,Zk1,hl4,uvF)
local E6q=bjX.layer.AbsoluteSize
local uQ9,JZ3=E6q.X,E6q.Y
if uQ9<1 or JZ3<1 then bjX.layer.Visible=false;return end
local lYS=jWt(bjX.pg,"HUD")
local Joh=not lYS or lYS.Enabled
bjX.layer.Visible=Joh
local UjQ=TQT.input
local GzX=not UjQ.TouchEnabled or(UjQ.KeyboardEnabled and UjQ.MouseEnabled)
local c7C=GzX and 1.5 or 1
bjX.maxText=16*c7C
bjX.scroll.ScrollBarThickness=math.round(3*c7C)
local w2e=jWt(Zk1,"Inventory")
for t1R,g8f in pairs(bjX.buttons)do
local BnX=t1R.AbsoluteSize
local K05=math.min(BnX.X,BnX.Y)
local a4q=K05>0 and sH7(t1R,bjX.pg)
g8f.label.Visible=a4q
if a4q then
local Ha3,EDT,FFd=pOc(t1R,g8f.key,Zk1,w2e)
g8f.label.Size=UDim2.fromScale(K05/BnX.X,K05/BnX.Y)
g8f.label.BackgroundColor3=f2e.slot
mse(g8f.art,Ha3)
g8f.art.ImageTransparency=FFd and 0.65 or 0
At5(g8f.note,EDT)

local ERo=type(g8f.key)=="number"and Ha3~=""
g8f.note.Position=UDim2.fromScale(ERo and 0.45 or 0.05,ERo and 0.58 or 0.2)
g8f.note.Size=UDim2.fromScale(ERo and 0.55 or 0.9,ERo and 0.42 or 0.6)
g8f.limit.MaxTextSize=math.clamp(math.floor(K05*0.42),1,40)
end
end
if not Joh then return end
Ey6(bjX,Zk1,hl4,uQ9,JZ3)
Y51(bjX,uQ9)

local zor=math.floor(uQ9*JZ3*0.05)
local gBG=math.clamp(math.floor(math.sqrt(zor/(GzX and 45 or 55))),1,21*c7C)
local WjY=math.min(math.floor(uQ9*0.40),math.round(gBG*9))
local U31=math.round(gBG)
if WjY<=0 then return end
local bb8=afd(bjX.list,Zk1,uvF.Position)
if bjX.closed then return end
local D4g=math.max(1,math.floor(zor/(WjY*U31))-1)
wcO(bjX,uQ9,JZ3,WjY,(math.min(#bjX.list,D4g)+1)*U31)
qpF(bjX,bb8,WjY,U31,D4g)
end
local function OeQ()
if jn9 then
local XeB=jn9
jn9=nil
DkD(XeB)
end
end
local function ZLg()
if not NAV or not T5U.LockIn or not TQT.gui or not TQT.gui.Parent then OeQ();return end
local Zta,LBr,SZ2,epQ=LIM:FindFirstChildOfClass("PlayerGui"),Vh6(),in7(),IFf()
if not Zta or not LBr or not SZ2 or SZ2.Health<=0 or not epQ or LIM:GetAttribute("isDead")==true then OeQ();return end
if jn9 and(jn9.pg~=Zta or jn9.gui.Parent~=Zta or jn9.layer.Parent~=jn9.gui)then OeQ()end
PiG(jn9 or ekh(Zta),LBr,SZ2,epQ)
end
function TQT.lockIn()
if not f2e or(not T5U.LockIn and not jn9)then return end
local BTK,JAi=pcall(ZLg)
if not BTK then
T5U.LockIn=false
OeQ()
TQT.fault("Lock In",JAi)
end
end
TQT.stopLockIn=OeQ
end


function TQT.manualPreferences(k4P)
local kAp=k4P.ui
local XHh=kAp.desk
k4P.actions={}
k4P.order={}
local function x6P(Cux,VIo,WHq,M2D,Cz2)
k4P.actions[Cux]={name=VIo,short=WHq,group=M2D,temporary=Cz2}
table.insert(k4P.order,Cux)
end
x6P("fov","Custom FOV","FOV","Camera")
x6P("rear","Rear view","Rear","Camera",true)
x6P("shoulder","Shoulder view","Side","Camera")
x6P("steady","Reduce shake","Steady","Camera")
x6P("zoom","Quick zoom","Zoom","Camera",true)
x6P("aim","Crosshair","Aim","Visuals")
x6P("reduce","Reduce effects","Effects","Visuals")
x6P("light","Custom lighting","Light","Visuals")
x6P("fade","Character fade","Fade","Visuals")
x6P("ability","Ability cooldown","Ability","HUD")
x6P("energy","Stamina bar","Energy","HUD")
x6P("timer","Floor stopwatch","Floor","HUD")
x6P("chase","Chase timer","Chase","HUD")
x6P("pins","Waypoints","Pins","HUD")
x6P("mark","Drop marker","Mark","Action")
x6P("undo","Remove last pin","Undo","Action")
x6P("next","Next preset","Preset","Action")
x6P("wheel","Quick wheel","Wheel","Action")
local ZVj={
angle={40,110,5,80},zoomAngle={15,60,5,35},side={-3,3,1,2},smooth={1,5,1,3},
shape={1,3,1,1},size={6,32,2,16},tint={1,5,1,1},opacity={10,100,5,60},
brightness={-50,50,5,10},contrast={-50,50,5,5},saturation={-100,100,10,10}
}
k4P.limits=ZVj
local function Ad4(cBP)return type(cBP)=="number"and math.abs(cBP)<math.huge end
local function dHY(JDw,crW,WvR,TMM)return Ad4(JDw)and math.clamp(JDw,crW,WvR)or TMM end
local function lYq(Ar3)return type(Ar3)=="table"and Ar3 or{}end
local function Dyu(qIC)
qIC=lYq(qIC)
local tVe={}
for XHG,koo in pairs(k4P.actions)do
if koo.group~="Action"then tVe[XHG]=qIC[XHG]==true and not koo.temporary end
end
for Pt8,oC3 in pairs(ZVj)do
tVe[Pt8]=math.round(dHY(qIC[Pt8],oC3[1],oC3[2],oC3[4])/oC3[3])*oC3[3]
end
if tVe.side==0 then tVe.side=2 end
return tVe
end
k4P.snapshot=Dyu
local QmD,EFj=XHh.settingsFile("VeesController_Manual.json",function(cUg)
return cUg.Version==1 and type(cUg.view)=="table"and type(cUg.links)=="table"
and type(cUg.layout)=="table"and type(cUg.presets)=="table"
end)
local eAr=QmD or{}
local jaE={Version=1,skip=eAr.skip==true,wheelOnly=eAr.wheelOnly==true,view=Dyu(eAr.view),links={},layout={},presets={},wheel={}}
k4P.p=jaE
function k4P.shortcutKey(hqt)
if not TQT.manualReserved then return TQT.validKey(hqt)end
return TQT.keyboardKey(hqt)and not TQT.manualReserved(hqt)
end
local Kvz={}
local bL0={}
for vwO,tak in ipairs(k4P.order)do
local FOF=lYq(lYq(eAr.links)[tak])
local BK3={hold=if type(FOF.hold)=="boolean"then FOF.hold else k4P.actions[tak].temporary==true,
touch=FOF.touch==true or(FOF.touch==nil and tak=="wheel"and kAp.input.TouchEnabled==true)}
if type(FOF.key)=="string"and#FOF.key<32 and not Kvz[FOF.key]then
local kRQ,uka=pcall(function()return Enum.KeyCode[FOF.key]end)
if kRQ and uka and k4P.shortcutKey(uka)and uka~=kAp.keys.menukey and uka~=kAp.keys.autokey then
BK3.key=uka.Name
Kvz[uka.Name]=true
elseif kRQ and uka and TQT.keyboardKey and TQT.keyboardKey(uka)then
BK3.paused=uka.Name
Kvz[uka.Name]=true
table.insert(bL0,uka.Name)
end
end
jaE.links[tak]=BK3
end
if#bL0>0 and NAV then
qgB("Shortcut conflict",table.concat(bL0,", ").." reserved at launch. Kept for the next launch.")
end
function k4P.keyName(vx8)
return vx8.key or(vx8.paused and vx8.paused.." (busy)")
end
function k4P.assignKey(SEg,tb6)
for Rhr,IAd in pairs(jaE.links)do
if IAd.paused==tb6 then IAd.paused=nil end
end
jaE.links[SEg].key,jaE.links[SEg].paused=tb6,nil
k4P.dirty()
end
for kT4,nga in ipairs({"rear","zoom","shoulder","aim","mark","next"})do
local uq6=lYq(eAr.wheel)[tostring(kT4)]
jaE.wheel[tostring(kT4)]=k4P.actions[uq6]and uq6~="wheel"and uq6 or nga
end
for mgx=1,4 do
local nD5=tostring(mgx)
if type(lYq(eAr.presets)[nD5])=="table"then jaE.presets[nD5]=Dyu(eAr.presets[nD5])end
end
jaE.slot=math.floor(dHY(eAr.slot,1,4,1))
for LkA,ZBw in pairs(lYq(eAr.layout))do
if type(LkA)=="string"and#LkA<=36 and type(ZBw)=="table"and
(LkA:match("^hud%.")or LkA:match("^touch%."))and k4P.actions[LkA:match("%.(%w+)$")]then
jaE.layout[LkA]={x=dHY(ZBw.x,0,1,0.5),y=dHY(ZBw.y,0,1,0.5),scale=dHY(ZBw.scale,0.8,1.6,1)}
end
end
local ela,YoU=false,false
local xzN=0
function k4P.retryPrefs()
if YoU and xzN<3 then
xzN+=1
k4P.flushPrefs()
end
end
function k4P.dirty()
xzN=0
ela=true
XHh.queueSave()
end
function k4P.flushPrefs()
if not ela then return end
ela=false
local YmV=table.clone(jaE)
YmV.view=Dyu(jaE.view)
YmV.wheel=table.clone(jaE.wheel)
YmV.presets=table.clone(jaE.presets)
for wa0,Mn1 in ipairs({"links","layout"})do
YmV[Mn1]={}
for k47,FLf in pairs(jaE[Mn1])do YmV[Mn1][k47]=table.clone(FLf)end
end
for qnE,U49 in pairs(YmV.links)do
if U49.paused then U49.key,U49.paused=U49.paused,nil end
end
if EFj(YmV)then YoU=false;xzN=0
else
ela=true
if NAV and not YoU then
YoU=true
qgB("Manual","Local save failed. Changes may only last this launch.")
end
end
end
end


function TQT.manualStats(XH0)
local fCq={
{"time","Play time",true},{"floors","Floors cleared"},{"machines","Team machines"},
{"fast","Fastest clear",true},{"high","Highest floor"},{"chasing","Chase time",true},
{"long","Longest chase",true},{"items","Inventory gains"},{"ichor","Ichor peak gains"}
}
XH0.metrics=fCq
local function Vj0(ACE)return type(ACE)=="number"and ACE>=0 and ACE<1e12 end
local function gU9(TWm)
if type(TWm)~="table"then return false end
for f1l,mKU in ipairs(fCq)do if not Vj0(TWm[mKU[1]])then return false end end
return true
end
local function dXn()
local XVC={}
for KGr,jpg in ipairs(fCq)do XVC[jpg[1]]=0 end
return XVC
end
local rpa={"Session","Lifetime"}
local NDh,KZR,mim,sdx
local function OyU(ok7)
if ok7.Version~=1 then return false end
local rTV=gU9(ok7.Session)and gU9(ok7.Lifetime)
return type(ok7.Session)=="table"or type(ok7.Lifetime)=="table",not rTV
end
local ETq={Session={},Lifetime={}}
local G9M=false
if Vj0(LIM.UserId)and LIM.UserId>0 then
local u4D="VeesController_Stats_"..tostring(LIM.UserId)
local C8Z=XH0.ui.desk.settingsFile
NDh,KZR,mim,sdx=C8Z(u4D..".json",OyU)
if sdx=="damaged"then


G9M=true
local duJ,c5P,n7A,sNO=C8Z(u4D..".recovery.json",function(Mry)
local dgj,B0L=OyU(Mry)
if not dgj or B0L or type(Mry.Missing)~="table"then return false end
for srZ,XJw in ipairs(rpa)do
local lzr=Mry.Missing[XJw]
if type(lzr)~="table"then return false end
for rPn,dAV in ipairs(fCq)do
if type(lzr[dAV[1]])~="boolean"then return false end
end
end
return true
end)
KZR=not sNO and c5P or nil
if duJ then NDh,mim=duJ,n7A else mim=false end
if sNO then sdx="protected"end
elseif sdx then KZR=nil end
end
local Fqb={Version=1}
local dVi=false
for vwR,WeD in ipairs(rpa)do
local m7x=NDh and NDh[WeD]
local ACd=dXn()
for Oa6 in pairs(ACd)do
local PKm=type(m7x)=="table"and Vj0(m7x[Oa6])
if PKm then ACd[Oa6]=m7x[Oa6]end
local PQj=sdx~=nil and not PKm
if G9M and NDh and type(NDh.Missing)=="table"and type(NDh.Missing[WeD])=="table"then
PQj=PQj or NDh.Missing[WeD][Oa6]==true
end
ETq[WeD][Oa6]=PQj
if PQj then dVi=true end
end
Fqb[WeD]=ACd
end
XH0.stats,XH0.unknown=Fqb,ETq
if sdx=="protected"and NAV then
qgB("Statistics unavailable","Storage is unreadable or incompatible. Changes will stay in memory.")
elseif dVi and NAV then
qgB("Incomplete statistics","Original files preserved. + shows progress since recovery.")
end
if mim and NAV then
qgB("Statistics restored","Loaded a backup. Recent changes or resets may be missing.")
end
local EM8,XAQ=false,false
local rwL=KZR~=nil and type(writefile)=="function"
XH0.statStorage=rwL and"Local"or"Memory only"
XH0.resetPending={}
function XH0.storageNotice()
local vKX=XH0.resetPending.Session and(XH0.resetPending.Lifetime and"Both resets"or"Session reset")
or(XH0.resetPending.Lifetime and"Lifetime reset")
if XH0.statStorage=="Memory only"then
return vKX and vKX.." in memory only. Relaunch may restore old totals."or"Memory only. These changes will not persist after relaunch."
end
if vKX then return vKX.." pending. Relaunch may restore old totals until saved."end
if XH0.statStorage=="Unsaved"then return"Changes not saved. Retrying automatically. Relaunch may restore older totals."end
end
function XH0.flushStats()
if not EM8 then return end
EM8=false
local XX3={Version=1,Session=table.clone(Fqb.Session),Lifetime=table.clone(Fqb.Lifetime)}
if G9M then
XX3.Missing={Session=table.clone(ETq.Session),Lifetime=table.clone(ETq.Lifetime)}
end
if not rwL then return end


if not XAQ then XH0.statStorage="Saving"end
local QBX,Utj=KZR(XX3)
if Utj then return end
if QBX then
table.clear(XH0.resetPending)
XH0.statStorage="Local"
XAQ=false
else
XH0.statStorage="Unsaved"
EM8=true
if NAV and not XAQ then
XAQ=true
qgB("Statistics","Local records could not be saved.")
end
end
end
local function wbL(Sok)
Sok(Fqb.Session)
Sok(Fqb.Lifetime)
EM8=true
end
local function sbw(cYR,fDT)
if fDT>0 then wbL(function(JIt)JIt[cYR]+=fDT end)end
end
local EWi,Lzk,Sad,ue1,PDR,xEQ,NNH,JDx
local Cwv,mVq,D4h,Vcr,Z57
local Hvm
local QhD=0


local AaO={}
local function cKT()
table.clear(AaO)
QhD=0
end
local y9r={Session=0,Lifetime=0}
local jqM={Session=false,Lifetime=false}
local BeR,sCv={},{}
local RYu,ZoT={},{}


local function hSm(KoP,bXU)
for WVM,KdJ in pairs(KoP)do
if KdJ==false then KoP[WVM]=bXU end
end
end
local function OuM(UzG)
local Gbn=r5Y()
local doS,C3b=XH0.read(Gbn,"GeneratorsCompleted"),XH0.read(Gbn,"RequiredGenerators")
local eYv=Vh6()
local DGc=XH0.read(eYv and eYv:FindFirstChild("Stats"),"Ichor")
local oZk=Vj0(doS)and Vj0(C3b)and C3b>0 and doS<=C3b and doS or false
RYu[UzG]=oZk
ZoT[UzG]=Vj0(DGc)and DGc or false
if Hvm then
Hvm.cuts[UzG]=oZk
Hvm.ichorCuts[UzG]=ZoT[UzG]
end
end
local function YYZ(zgC,l3E,lNQ,R7B)
for Vrg in pairs(jqM)do
local aQw=lNQ-math.max(l3E,R7B[Vrg]or 0)
if aQw>0 then Fqb[Vrg][zgC]+=aQw;EM8=true end
end
end
XH0.elapsed,XH0.chase=0,0
function XH0.resetStats(v1f)


local gtx=os.clock()
if EWi then XH0.sample(gtx)end
if Hvm then Hvm[v1f]=gtx end
OuM(v1f)
for DYQ,SaG in pairs(sCv)do SaG.cuts[v1f]=SaG.count end
Fqb[v1f]=dXn()
XH0.resetPending[v1f]=true
for EZ9 in pairs(ETq[v1f])do ETq[v1f][EZ9]=false end
y9r[v1f]=0
jqM[v1f]=false
EM8=true
XH0.flushStats()
end
function XH0.duration(kwz)
if not Vj0(kwz)then return"N/A"end
local Hd6=math.floor(kwz+1e-7)
return string.format("%02d:%02d:%02d",math.floor(Hd6/3600),math.floor(Hd6/60)%60,Hd6%60)
end
function XH0.read(F98,DaF)
local sYE=F98 and F98:FindFirstChild(DaF)
if sYE and sYE:IsA("ValueBase")then return sYE.Value end
end
local LAG=0
local function hwl(mIA)
local Gd1=mIA and mIA:FindFirstChild("Inventory")
if not Gd1 then return end
local MZB={}
local jxk=0
for EkC=1,4 do
local Xha=XH0.read(Gd1,"Slot"..EkC)
if type(Xha)=="string"then
jxk+=2^(EkC-1)
if Xha~="None"and Xha~=""then MZB[Xha]=(MZB[Xha]or 0)+1 end
end
end


local X0G=LAG~=jxk
LAG=bit32.bor(LAG,jxk)
if jxk~=0 and jxk==LAG then return MZB,X0G end
end


local function ccH(FuQ,gxc,oRG,Rj6)
if oRG<=gxc then sCv[FuQ]=nil;return oRG end
local fLf=sCv[FuQ]
if not fLf then
fLf={cuts={}}
sCv[FuQ]=fLf
end
if fLf.count~=oRG then
for xXo,u7J in pairs(fLf.cuts)do
fLf.cuts[xXo]=math.min(u7J,oRG)
end
fLf.count,fLf.at=oRG,Rj6
end
if Rj6-fLf.at>1 then fLf.at=Rj6 end
if Rj6-fLf.at<0.35 then return gxc end
YYZ("items",gxc,oRG,fLf.cuts)
sCv[FuQ]=nil
return oRG
end
local function qQD(BUL,DiX,O4T,M2C)
local O97,lzP
if DiX then O97,lzP=hwl(BUL)end
XH0.hasItems=O97~=nil
if M2C and O97 and mVq and not lzP then


for XC6 in pairs(sCv)do
if not O97[XC6]then sCv[XC6]=nil end
end
for SJl,w11 in pairs(O97)do
local L8h=mVq[SJl]or 0
if L8h==0 then sbw("items",1);L8h=1 end
O97[SJl]=ccH(SJl,L8h,w11,O4T)
end

for Xnf,AY4 in pairs(mVq)do
if(O97[Xnf]or 0)<AY4 then
BeR[Xnf]=BeR[Xnf]or O4T
if O4T-BeR[Xnf]<0.6 then O97[Xnf]=AY4 else BeR[Xnf]=nil end
else BeR[Xnf]=nil end
end
else table.clear(BeR);table.clear(sCv)end
mVq=O97
local rSC=DiX and XH0.read(BUL:FindFirstChild("Stats"),"Ichor")
XH0.hasIchor=Vj0(rSC)
if XH0.hasIchor then
hSm(ZoT,rSC)
if D4h then
YYZ("ichor",D4h,rSC,ZoT)
D4h=math.max(D4h,rSC)
else D4h=rSC end
end
end
local function dls()
XH0.chase=0
XH0.chasing=false
y9r.Session,y9r.Lifetime=0,0
end
local function r97(AIh,Uj3,oU7)
local dCJ
if oU7 then
local nrD=TQT.rosterFor(ZTa())
if nrD then
local nUb=false
dCJ=false
for ZBO,lZF in ipairs(nrD:GetChildren())do
if TQT.rosterMember(lZF)then
nUb=true
if TQT.lockedBy(lZF,Vh6())then dCJ=true;break end
local nOX=lZF:GetAttribute("Chasing")
if type(nOX)~="boolean"then nOX=XH0.read(lZF,"Chasing")end
local WZG=XH0.read(lZF,"ChasingValue")
if not lZF:FindFirstChild("HumanoidRootPart")or type(nOX)~="boolean"or(nOX and not WZG)then
dCJ=nil
end
end
end
if not nUb then dCJ=nil end
end
end
XH0.chaseKnown=dCJ~=nil


if Uj3>1.000001 then dls()end


if not dCJ then dls();return end
if XH0.chasing then
XH0.chase+=Uj3
sbw("chasing",Uj3)
for tSL,K0w in pairs(y9r)do
y9r[tSL]=K0w+Uj3
local CPB=Fqb[tSL]
CPB.long=math.max(CPB.long,y9r[tSL])
end
end
XH0.chasing=true
end


local function pl9(eRy,i9G)
Sad=false
XH0.floorActive,XH0.hasFloor=false,false
XH0.hasItems,XH0.hasIchor,XH0.hasMachines=false,false,false
r97(eRy,i9G,false)
end
function XH0.statAvailable(v9u)
if v9u=="ichor"then return XH0.hasIchor end
if v9u=="items"then return XH0.hasItems end
if v9u=="machines"then return XH0.hasMachines end
if v9u=="long"or v9u=="chasing"then return XH0.chaseKnown end
return XH0.hasFloor
end
function XH0.sample(c8p)
local b7s=EWi and math.max(0,c8p-EWi)or 0
EWi=c8p
local huK=Vh6()
local alf=huK and huK:FindFirstChildOfClass("Humanoid")
local ukS=alf and alf.Health>0 and huK.Parent~=nil and huK.Parent==cSh()
local xi8=r5Y()
local QfI,WD5=XH0.read(xi8,"Floor"),XH0.read(xi8,"FloorActive")
local U0Y=Vj0(QfI)and QfI>=1 and QfI%1==0 and type(WD5)=="boolean"
XH0.hasFloor=U0Y and ukS==true
local rKt=XH0.hasFloor and WD5
local vry,JkW=XH0.read(xi8,"GeneratorsCompleted"),XH0.read(xi8,"RequiredGenerators")
local AAC=ukS and Z57 and Z57~=huK
if AAC then
cKT()
Hvm=nil
ue1,PDR,xEQ,Lzk,D4h=nil,nil,false,nil,nil
XH0.clearPins()
XH0.elapsed=0
end
if ukS then Z57=huK end


if not U0Y or not ukS or b7s>1.000001 then
Lzk=nil
if Hvm then Hvm.continuous=false end
if Sad then NNH=false end
end
if Hvm and not XH0.hasFloor then
Hvm.interrupted=true
return pl9(c8p,b7s)
end


if U0Y and ue1 and QfI~=ue1 then
if not Hvm or Hvm.f~=QfI then
if Hvm then Lzk=nil end
Hvm={f=QfI,at=c8p,n=vry,on=WD5,prior=Lzk,cuts={},ichorCuts={},continuous=ukS==true}
end
if not ukS then
Hvm.interrupted=true
return pl9(c8p,b7s)
end
if Hvm.interrupted then
Hvm.at=c8p
Hvm.interrupted=nil
end
if QfI==1 and not WD5 then Hvm.restart=true end


local MQY=0.4
if QfI<ue1 then MQY=0.6
elseif Hvm.prior or not Hvm.on or not WD5 then MQY=0.12 end
if c8p-Hvm.at+1e-7<MQY then
return pl9(c8p,b7s)
end
if QfI<ue1 or not Hvm.continuous then Lzk=nil
elseif not Hvm.on then Lzk=Hvm.at
else Lzk=Hvm.prior end
elseif Hvm then
Lzk=nil
end
local J1f=U0Y and QfI~=ue1
local xru=Hvm
Hvm=nil
local N87=Cwv==huK
local CVG=Sad and rKt and not J1f and N87 and b7s<=1.000001
if J1f then





if ue1 then AaO[ue1]={machines=PDR,ichor=D4h}end
if QfI==1 and xru and xru.restart then cKT()end
local a3n=AaO[QfI]
if a3n then Lzk=nil end
if ue1 and QfI==ue1+1 and QfI>QhD and xEQ and ukS and N87 then
for Jp8 in pairs(jqM)do
if not xru or not xru[Jp8]then Fqb[Jp8].floors+=1;EM8=true end
end
if NNH and XH0.elapsed>0 then
for ZxZ,ohR in pairs(jqM)do
local RGa=Fqb[ZxZ]
if ohR and(RGa.fast==0 or XH0.elapsed<RGa.fast)then RGa.fast=XH0.elapsed end
end
end
XH0.checkpoint=true
end
QhD=math.max(QhD,QfI)
xEQ=false
JDx,D4h=ue1~=nil,nil
ZoT=xru and xru.ichorCuts or{}
RYu=xru and xru.cuts or{}
ue1,PDR=QfI,nil
if xru and xru.on and Vj0(xru.n)and Vj0(JkW)and xru.n<=JkW then
PDR=xru.n
if PDR==0 then JDx=false end
end
if a3n then
if a3n.machines then
PDR=math.max(PDR or 0,a3n.machines)
JDx=false
end
D4h=a3n.ichor
end
XH0.elapsed=0
XH0.clearPins()
end
if J1f or AAC then LAG=0 end
if J1f or not N87 then dls()end
if xEQ and(not N87 or(alf and alf.Health<=0))then
NNH=false
if alf and alf.Health<=0 then xEQ=false end
end
if rKt then
if not xEQ then
NNH=Lzk~=nil and c8p-Lzk<=1.000001 and vry==0
if J1f and xru and xru.on then
NNH=Lzk~=nil and xru.at-Lzk<=1.000001 and xru.n==0 and c8p-xru.at<=1.000001
if NNH then
XH0.elapsed=math.max(0,c8p-xru.at)
for r0d in pairs(jqM)do
Fqb[r0d].time+=math.max(0,c8p-(xru[r0d]or xru.at))
end
EM8=true
end
end
xEQ=true
for XFS in pairs(jqM)do
jqM[XFS]=not(J1f and xru and xru.on and xru[XFS])
end
elseif not CVG then NNH=false end
if CVG then
XH0.elapsed+=b7s
sbw("time",b7s)
end
if QfI>Fqb.Session.high or QfI>Fqb.Lifetime.high then
wbL(function(IHL)IHL.high=math.max(IHL.high,QfI)end)
end
XH0.hasMachines=Vj0(vry)and Vj0(JkW)and JkW>0 and vry<=JkW
if XH0.hasMachines then
hSm(RYu,vry)


if JDx and(vry==0 or(PDR and vry<PDR))then
PDR,JDx=vry,false
table.clear(RYu)
elseif PDR and vry>PDR then
JDx=false
YYZ("machines",PDR,vry,RYu)
end
PDR=math.max(PDR or 0,vry)
end
Vcr=nil
else
XH0.hasMachines=false
if Sad then XH0.checkpoint=true end
if not U0Y or not ukS then
Vcr=Vcr or c8p
if c8p-Vcr>1 then NNH=false end
end
end
if U0Y and QfI==1 and not WD5 and QhD>1 then
cKT()
QhD=1
PDR,D4h,xEQ,JDx=nil,nil,false,false
table.clear(RYu)
table.clear(ZoT)
XH0.elapsed=0
XH0.clearPins()
end
Lzk=U0Y and ukS and not WD5 and c8p or nil
XH0.floorActive,XH0.partial=rKt,not NNH
qQD(huK,rKt,c8p,CVG)
Cwv,Sad=huK,rKt
r97(c8p,b7s,rKt)
end
end



function TQT.manualEffects(oAD)
local bOh,GYT,PuP,DQ3,Cla,PNc
local V8P
local gJy=false
local K89,Yvn="VeeManualRestore","VeeManualView"
local function xr3()
if bOh then
if PuP and bOh.CFrame==PuP then bOh.CFrame=GYT end
if Cla and bOh.FieldOfView==Cla then bOh.FieldOfView=DQ3 end
end
PuP,Cla=nil,nil
end
local function CnD()
if gJy then
gJy=false
ZQ8:UnbindFromRenderStep(K89)
ZQ8:UnbindFromRenderStep(Yvn)
end
xr3()
bOh,PNc,V8P=nil,nil,nil
end
local KVJ=RaycastParams.new()
KVJ.FilterType=Enum.RaycastFilterType.Exclude
KVJ.RespectCanCollide=true
local wAK=OverlapParams.new()
wAK.FilterType=Enum.RaycastFilterType.Exclude
wAK.RespectCanCollide=true
wAK.MaxParts=1
local ube=Vector3.new(.64,.64,.64)
local function Ttk(IiC,zC9)
if zC9.Magnitude<1e-5 then return IiC end


if#workspace:GetPartBoundsInBox(IiC,ube,wAK)>0 then return IiC end
local j4v=workspace:Spherecast(IiC.Position,0.32,zC9,KVJ)
if j4v then zC9=zC9.Unit*math.clamp(j4v.Distance-0.05,0,zC9.Magnitude)end
return IiC+zC9
end
local QTA
local function oUv(QNm)
if not NAV then return end
local cHM=workspace.CurrentCamera
if bOh~=cHM or QTA~=Vh6()then
xr3()
bOh,PNc,QTA,V8P=cHM,nil,Vh6(),nil
local XMy=QTA and{QTA}or{}
KVJ.FilterDescendantsInstances=XMy
wAK.FilterDescendantsInstances=XMy
end
if not bOh or not QTA or bOh.CameraType==Enum.CameraType.Scriptable or T5U.TrueAFK then
PNc,V8P=nil,nil
return
end
local utc=oAD.p.view
if oAD.on("zoom")or oAD.on("fov")then
DQ3=bOh.FieldOfView
local ba5=oAD.on("fov")and utc.angle or DQ3
bOh.FieldOfView=oAD.on("zoom")and math.clamp(math.min(ba5*0.85,utc.zoomAngle),1,120)or ba5
Cla=bOh.FieldOfView
end
if not(oAD.on("steady")or oAD.on("shoulder")or oAD.on("rear"))then PNc,V8P=nil,nil;return end
GYT=bOh.CFrame
local fOb=GYT
if oAD.on("steady")then

local kA7=GYT.Rotation
local E0j=GYT.Position
if PNc and QNm<0.15 and(V8P-E0j).Magnitude<1.25 and PNc.LookVector:Dot(kA7.LookVector)>0.9 then
local ujm=math.exp(-QNm*(64-10*utc.smooth))
kA7=PNc:Lerp(kA7,1-ujm)
local iK0=V8P-E0j

E0j=Ttk(GYT,iK0*math.min(ujm,0.22/math.max(iK0.Magnitude,0.001))).Position
end
PNc,V8P=kA7,E0j
fOb=CFrame.new(E0j)*kA7
else PNc,V8P=nil,nil end
if oAD.on("rear")then
local Dch=fOb.LookVector
local Yfx=fOb.UpVector
fOb=CFrame.lookAt(fOb.Position,fOb.Position+Vector3.new(-Dch.X,Dch.Y,-Dch.Z),Vector3.new(-Yfx.X,Yfx.Y,-Yfx.Z))
elseif oAD.on("shoulder")then
fOb=Ttk(fOb,fOb.RightVector*utc.side)
end
bOh.CFrame=fOb
PuP=bOh.CFrame
end
local function DNR(Tnm)
local acS,mVV=pcall(oUv,Tnm)
if not acS then
CnD()
if oAD.cameraFailure then oAD.cameraFailure()end
qgB("Camera","Camera controls reset after a view error.")
warn("Vee manual view",mVV)
end
end
local Mr3=game:GetService("Lighting")
local RIl
local dNo,qAW={},{}
local function WOt(YwC,iX5,gV0)
for VJh,YlG in pairs(YwC)do
if gV0 and gV0(VJh)then continue end
if VJh[iX5]==YlG.last then VJh[iX5]=YlG.old end
YwC[VJh]=nil
end
end
local function bJe(Iv4,nBW,J4U,sz4)
local blE=Iv4[nBW]
if not blE or nBW[J4U]~=blE.last then
blE=blE or{}
blE.old=nBW[J4U]
Iv4[nBW]=blE
end
local oAL=nBW[J4U]
if type(sz4)=="number"then
if math.abs(oAL-sz4)>1e-6 then nBW[J4U]=sz4 end
elseif oAL~=sz4 then nBW[J4U]=sz4 end
blE.last=nBW[J4U]
end
local Y6K
local CQz={}
local function OeO()
for KIs,s55 in ipairs(CQz)do s55:Disconnect()end
table.clear(CQz)
WOt(qAW,"LocalTransparencyModifier")
Y6K=nil
end
local function uX6(rMg)
if not rMg:IsA("BasePart")then return end
local xw9=qAW[rMg]
local jZU=rMg.LocalTransparencyModifier
local Df1=xw9 and jZU==xw9.last and xw9.old or jZU
bJe(qAW,rMg,"LocalTransparencyModifier",math.max(Df1,oAD.p.view.opacity/100))
end
local function Vtm(RCC)
OeO()
Y6K=RCC
CQz[1]=RCC.DescendantAdded:Connect(function(IqC)
if Y6K==RCC and IqC:IsDescendantOf(RCC)then uX6(IqC)end
end)
CQz[2]=RCC.DescendantRemoving:Connect(function(nKz)
local IHr=qAW[nKz]
if not IHr then return end
if nKz.LocalTransparencyModifier==IHr.last then nKz.LocalTransparencyModifier=IHr.old end
qAW[nKz]=nil
end)
CQz[3]=ZQ8.RenderStepped:Connect(function()
if Y6K~=Vh6()or not NAV then OeO();return end
for FUV in pairs(qAW)do
if FUV.Parent then uX6(FUV)else qAW[FUV]=nil end
end
end)
for Frt,LQV in ipairs(RCC:GetDescendants())do uX6(LQV)end
end
local IHZ,TmG=nil,{}
local function Xzl(Qvj)
local pZ8=dNo[Qvj]
if not pZ8 then return end
dNo[Qvj]=nil
pZ8.link:Disconnect()
if Qvj.Enabled==pZ8.last then Qvj.Enabled=pZ8.old end
end
local function eWS(vDo)
if not NAV or dNo[vDo]or not oAD.on("reduce")then return end
if vDo.Parent~=Mr3 and vDo.Parent~=IHZ then return end
if vDo:IsA("BloomEffect")or vDo:IsA("DepthOfFieldEffect")or vDo:IsA("SunRaysEffect")
or(vDo:IsA("BlurEffect")and vDo.Name~="VeeMenuBlur")then
bJe(dNo,vDo,"Enabled",false)
dNo[vDo].link=vDo:GetPropertyChangedSignal("Enabled"):Connect(function()
if dNo[vDo]and vDo.Enabled then bJe(dNo,vDo,"Enabled",false)end
end)
end
end
local function zLb()
for DUS,LYH in ipairs(TmG)do LYH:Disconnect()end
table.clear(TmG)
for DhM in pairs(dNo)do Xzl(DhM)end
IHZ=nil
end
local function aMC(EPa)
table.insert(TmG,EPa.ChildAdded:Connect(eWS))
table.insert(TmG,EPa.ChildRemoved:Connect(Xzl))
for tU0,uVu in ipairs(EPa:GetChildren())do eWS(uVu)end
end
local function OHo()
if oAD.on("light")then
if not RIl or RIl.Parent~=Mr3 then
if RIl then RIl:Destroy()end
RIl=Instance.new("ColorCorrectionEffect")
RIl.Name="VeeManualGrade"
RIl.Parent=Mr3
end
local T5C=oAD.p.view
if not RIl.Enabled then RIl.Enabled=true end
if math.abs(RIl.Brightness-T5C.brightness/100)>1e-6 then RIl.Brightness=T5C.brightness/100 end
if math.abs(RIl.Contrast-T5C.contrast/100)>1e-6 then RIl.Contrast=T5C.contrast/100 end
if math.abs(RIl.Saturation-T5C.saturation/100)>1e-6 then RIl.Saturation=T5C.saturation/100 end
elseif RIl then RIl:Destroy();RIl=nil end
end
function oAD.scanEffects()
OHo()
local W35=Vh6()
if oAD.on("fade")and W35 then
if Y6K~=W35 then Vtm(W35)end
elseif Y6K then OeO()end
local H3y=workspace.CurrentCamera
if oAD.on("reduce")then
if H3y~=IHZ or#TmG==0 then
zLb()
IHZ=H3y
aMC(Mr3)
if H3y then aMC(H3y)end
end
elseif#TmG>0 then zLb()end
end
function oAD.effects()
if oAD.on("fov")or oAD.on("rear")or oAD.on("shoulder")or oAD.on("zoom")or oAD.on("steady")then
if not gJy then
gJy=true
ZQ8:BindToRenderStep(K89,Enum.RenderPriority.Camera.Value-1,xr3)
ZQ8:BindToRenderStep(Yvn,Enum.RenderPriority.Camera.Value+5,DNR)
end
else CnD()end
oAD.scanEffects()
end
function oAD.stopEffects()
CnD()
if RIl then RIl:Destroy();RIl=nil end
OeO()
zLb()
end
end

function TQT.installManual(mSa)
local gPf={ui=mSa}
TQT.manualPreferences(gPf)
if not NAV then return end
local hKq=gPf.p
local gmm,eTV={},{}
local function PV5(P4I)return(eTV[P4I]or 0)>0 end
function gPf.on(xAI)
if PV5(xAI)then return not hKq.view[xAI]end
return hKq.view[xAI]==true
end
function gPf.changed(N01,p2V)
if N01 then gPf.dirty()end
gPf.effects()
if p2V then gPf.updateSwitch(p2V)else gPf.arrange()end
if mSa.isOpen()then gPf.paint()end
end
local function Eqr()
table.clear(gmm)
table.clear(eTV)
end
function gPf.cameraFailure()
Eqr()
for qNR,WqN in pairs(gPf.actions)do
if WqN.group=="Camera"then hKq.view[qNR]=false end
end
gPf.dirty()
gPf.paint()
gPf.arrange()
end
function gPf.cancel(bEH)
gPf.capture=nil
gPf.confirm=nil
local QTu=gPf.drag~=nil
gPf.drag=nil
if gPf.wheel then gPf.wheel.Visible=false end
local jwG=next(gmm)~=nil or(bEH and(hKq.view.zoom or hKq.view.rear))
Eqr()
if bEH then hKq.view.zoom,hKq.view.rear=false,false end
if jwG then gPf.changed(false)elseif QTu then gPf.arrange()elseif gPf.paint then gPf.paint()end
end
function gPf.load(M55)
local SND=hKq.presets[tostring(M55)]
if not SND then qgB("Presets","Save a view to this slot first.");return end
gPf.cancel()
hKq.slot=M55
hKq.view=gPf.snapshot(SND)
gPf.changed(true)
qgB("Manual","Loaded preset "..M55)
end
function gPf.press(Gk1,njC)
if not NAV or not gPf.actions[Gk1]then return end
if Gk1=="mark"then gPf.drop();return end
if Gk1=="undo"then gPf.removePin();return end
if Gk1=="wheel"then gPf.toggleWheel();return end
if Gk1=="next"then
for aoG=1,4 do
local Jvi=(hKq.slot+aoG-1)%4+1
if hKq.presets[tostring(Jvi)]then gPf.load(Jvi);return end
end
qgB("Presets","Save a preset in Manual first.")
return
end
if njC and hKq.links[Gk1].hold then
if gmm[njC]then return end
gmm[njC]=Gk1
eTV[Gk1]=(eTV[Gk1]or 0)+1
gPf.changed(false,Gk1)
else
hKq.view[Gk1]=not hKq.view[Gk1]
gPf.changed(not gPf.actions[Gk1].temporary,Gk1)
end
end
function gPf.release(aVX)
local Knz=gmm[aVX]
if not Knz then return end
gmm[aVX]=nil
eTV[Knz]-=1
gPf.changed(false,Knz)
end
function gPf.bound(UdG)
for QIC,emm in pairs(hKq.links)do
if emm.key and UdG.Name==emm.key then return QIC end
end
end
local eT7,ceY
function gPf.reconcile()
local mPn,LMP=mSa.keys.menukey,mSa.keys.autokey
if eT7==mPn and ceY==LMP then return end
eT7,ceY=mPn,LMP
for ktn,JfF in ipairs({mPn,LMP})do
local Lbk=gPf.bound(JfF)
if Lbk then
gPf.release(JfF)
hKq.links[Lbk].key=nil
gPf.dirty()
gPf.paint()
qgB("Shortcut",gPf.actions[Lbk].name.." unbound. "..JfF.Name.." is reserved by Controls.")
end
end
end
local function FL8(NMl)
return not gPf.shortcutKey(NMl)
end
function gPf.key(pUF,kjQ,UqB)
local gQe=pUF.KeyCode
if gPf.warning then
if gQe==Enum.KeyCode.Escape then gPf.dismiss()end
return true
end
if UqB or mSa.blocked()then
if gPf.capture then gPf.capture=nil;gPf.paint()end
return false
end
if gPf.editing or gPf.wheel.Visible then
if gQe==Enum.KeyCode.Escape or gQe==mSa.keys.menukey or gPf.bound(gQe)=="wheel"then gPf.finishOverlay()end
return true
end
if gPf.capture then
local YmY=gPf.capture
gPf.capture=nil
if gQe==Enum.KeyCode.Escape then gPf.paint();return true end
if kjQ or FL8(gQe)or gQe==mSa.keys.autokey or gQe==mSa.keys.menukey
or(gPf.bound(gQe)and gPf.bound(gQe)~=YmY)then
qgB("Shortcut","Choose a free key outside chat and game controls.")
else
gPf.assignKey(YmY,gQe.Name)
end
gPf.paint()
return true
end
if kjQ or gQe==mSa.keys.autokey or gQe==mSa.keys.menukey then return false end
local BqN=gPf.bound(gQe)
if not BqN then return false end
if FL8(gQe)then
qgB("Shortcut",gQe.Name.." is in use. Choose another key in Manual.")
return true
end
gPf.press(BqN,gQe)
return true
end
function gPf.page(NY4)
gPf.capture,gPf.confirm=nil,nil
if NY4=="Manual"then gPf.paint()end
end
function gPf.visibility(SPY)
gPf.cancel()
if SPY then gPf.editing=false;gPf.paint()end
gPf.arrange()
end
TQT.manualStats(gPf)
if not NAV then return end
TQT.manualEffects(gPf)
TQT.stopManual=function()
gPf.stopEffects()
if gPf.warning then gPf.dismiss()end
end
TQT.flushManual=function()
gPf.flushStats()
gPf.flushPrefs()
end
TQT.manualOverlay(gPf)
TQT.manualPanel(gPf)
TQT.manualWarning(gPf)
mwz(mSa.input.InputEnded:Connect(function(N6L)
if N6L.UserInputType==Enum.UserInputType.Keyboard then gPf.release(N6L.KeyCode)
else gPf.endPointer(N6L)end
end))
local function zRo()gPf.cancel(true)end
mwz(mSa.input.WindowFocusReleased:Connect(zRo))
mwz(mSa.input.TextBoxFocused:Connect(function()gPf.cancel()end))
mwz(LIM:GetPropertyChangedSignal("Character"):Connect(zRo))
local t18={}
function gPf.guard(JLg,YcC,...)
local qkl,dWr=pcall(YcC,...)
if qkl then t18[JLg]=nil
elseif not t18[JLg]then
t18[JLg]=true
warn("Vee manual "..JLg,dWr)
qgB("Manual",JLg.." unavailable. Retrying.")
end
end
function gPf.start()
gPf.changed(false)
gPf.notice()
local QdU=os.clock()
local Oye=false

local function pmC()
if Oye then return end
Oye=true
task.spawn(function()
gPf.guard("Storage",gPf.flushStats)
if NAV then gPf.guard("Manual preferences",gPf.retryPrefs)end
Oye=false
end)
end
TQT.spawn(function()
while NAV do
local o9f=os.clock()
gPf.guard("Statistics",gPf.sample,o9f)
gPf.guard("Effects",gPf.scanEffects)
gPf.guard("HUD",gPf.tickHUD)
if mSa.isOpen()and mSa.here()=="Manual"and gPf.category=="Statistics"then gPf.guard("Records",gPf.paint)end
if gPf.checkpoint or o9f-QdU>=5 then
gPf.checkpoint=nil
QdU=o9f
pmC()
end
task.wait(0.2)
end
end)
end
return gPf
end



function TQT.manualCooldown(Yzl,jWz)
local dhV=jWz and jWz:FindFirstChild("Abilities")
local sjH=dhV and dhV:FindFirstChild("Ability1")
local beY=Yzl.read(sjH,"CurrentCooldown")
if type(beY)~="number"or not(beY>=0 and beY<86400)then beY=nil end
return beY
end
function TQT.manualOverlay(bpC)
local i7h,jJ2=bpC.ui,bpC.p
local xuj,wXn,Szu=i7h.rect,i7h.desk,i7h.input
local Mud=Enum.TextXAlignment.Center
local Vlx=xuj(i7h.gui,0,0,0,0)
Vlx.Name="ManualDisplay"
Vlx.Size=UDim2.fromScale(1,1)
Vlx.ZIndex=3
Vlx.Visible=false
local function mrs(Gen,KGx,dwd,vsp,oZ0,jkl)
local mMt=i7h.label(Gen,KGx,3,0,dwd-6,vsp,oZ0,jkl,nil,Mud)
wXn.fitLabel(mMt,11)
return mMt
end
local function OeP(DD3,bbn,SrB,V8t,ii7,ETj,bIw)
local HEH=xuj(DD3,SrB,V8t,ii7,ETj,i7h.row,10,1,"TextButton")
local TKc=mrs(HEH,bbn,ii7,ETj,16,i7h.cream)
HEH.Activated:Connect(bIw)
return HEH,TKc
end
local function Pjo(g0X)
g0X.AnchorPoint=Vector2.new(0.5,0.5)
g0X.Position=UDim2.fromScale(0.5,0.5)
end
local wxb=xuj(Vlx,0,6,304,48,i7h.shell,10,1)
local YhD=i7h.new("UIScale",wxb,{Scale=1})
wxb.AnchorPoint=Vector2.new(0.5,0)
wxb.Position=UDim2.new(0.5,0,0,5)
wxb.ZIndex=6
local VqF={}
local f9w
local SSp={energy={0.03,0.29},ability={0.03,0.47},timer={0.97,0.1},chase={0.97,0.28},pins={0.97,0.46}}
local function ehB(mhL)
local TSw=Vlx.AbsoluteSize
local mbu=math.min(mhL.data.scale,math.max(0.1,(TSw.X-8)/mhL.width),math.max(0.1,(TSw.Y-62)/mhL.height))
local yVk,gVv=mhL.width*mbu,mhL.height*mbu
local eia=58
return mbu,math.max(0,TSw.X-yVk-8),math.max(0,TSw.Y-gVv-4-eia),eia
end
local c2G,Ax6={},false


local function pmW()
local Lr9=Vlx.AbsoluteSize
local XRm=math.max(1,Lr9.X-8)
local udt=math.max(1,Lr9.Y-62)
local Ndy,MjS={},{}
for zD0,tz9 in ipairs(c2G)do
local vrM=tz9[5]
table.insert(vrM.touch and Ndy or MjS,vrM)
end
local Odh,mSc,kqe=0,1,1
for JKX=1,math.max(1,#Ndy)do
for tLJ=1,math.max(1,#MjS)do
local zc8=math.ceil(#Ndy/JKX)*52+math.ceil(#MjS/tLJ)*46
local Vow=math.min(1,XRm/math.max(#Ndy>0 and JKX*66 or 0,#MjS>0 and tLJ*158 or 0),udt/zc8)
if Vow>Odh then Odh,mSc,kqe=Vow,JKX,tLJ end
end
end
local function MyF(ZT9,Bmu,xrA,Leb,sgF)
for dyV,ReP in ipairs(ZT9)do
local Zw1=(dyV-1)%Bmu
local Isa=math.min(#ZT9-dyV+1+Zw1,Bmu)
local UB8=(Lr9.X-Isa*xrA*Odh)/2+(Zw1*xrA+2)*Odh
local ZcB=sgF+(math.floor((dyV-1)/Bmu)*Leb+2)*Odh
ReP.obj.Position=UDim2.fromOffset(UB8,ZcB)
ReP.scale.Scale=Odh
end
end
MyF(MjS,kqe,158,46,58)
MyF(Ndy,mSc,66,52,58+udt-math.ceil(#Ndy/mSc)*52*Odh)
end
local function syA(Svp,Qnp,kml,eI4)
for PFN,klp in ipairs(c2G)do
if Svp<klp[3]+3 and Qnp<klp[4]+3 and Svp+kml+3>klp[1]and Qnp+eI4+3>klp[2]then return false end
end
return true
end
local function z0B(eBZ)
local VLB=bpC.editing and f9w==eBZ or(not bpC.editing and eBZ.touch and bpC.on(eBZ.id))
i7h.theme.set(eBZ.obj,"BackgroundColor3",VLB and i7h.mint or i7h.shell)
i7h.theme.set(eBZ.text,"TextColor3",VLB and i7h.ink or i7h.cream)
end
local function Jgy(zJQ,U85)
local vZI,bD0,WEt,zjb=ehB(zJQ)
zJQ.scale.Scale=vZI
local A4u,Yvl=4+bD0*zJQ.data.x,zjb+WEt*zJQ.data.y
if U85 then
local DAg,vQT=vZI*zJQ.width,vZI*zJQ.height
if not Ax6 and not syA(A4u,Yvl,DAg,vQT)then
local FM0=math.huge
local w94,EMH=A4u,Yvl


local agt,H8N={A4u,4,4+bD0},{Yvl,zjb,zjb+WEt}
for awQ,JLG in ipairs(c2G)do
table.insert(agt,JLG[1]-DAg-4)
table.insert(agt,JLG[3]+4)
table.insert(H8N,JLG[2]-vQT-4)
table.insert(H8N,JLG[4]+4)
end
for eMY,qqb in ipairs(agt)do
if qqb<4 or qqb>4+bD0 or(qqb-w94)^2>=FM0 then continue end
for biW,dsN in ipairs(H8N)do
if dsN<zjb or dsN>zjb+WEt then continue end
local Dk1=(qqb-w94)^2+(dsN-EMH)^2
if Dk1<FM0 and syA(qqb,dsN,DAg,vQT)then A4u,Yvl,FM0=qqb,dsN,Dk1 end
end
end
if FM0==math.huge then Ax6=true end
end
table.insert(c2G,{A4u,Yvl,A4u+DAg,Yvl+vQT,zJQ})
end
zJQ.obj.Position=UDim2.fromOffset(A4u,Yvl)
z0B(zJQ)
end
local function iy2(vbn)
if not f9w then qgB("Layout","Tap a widget or button first.");return end
local xz0=f9w.data
local j6j=math.clamp(xz0.scale+vbn,f9w.touch and 1 or 0.8,1.6)
if math.abs(xz0.scale-j6j)<1e-6 then
if Ax6 and vbn<0 then qgB("Minimum size","Select an on-screen button and tap Hide to free space.")end
return
end
xz0.scale=j6j
bpC.arrange()
bpC.dirty()
end
OeP(wxb,"−",2,2,44,44,function()iy2(-0.1)end)
OeP(wxb,"+",50,2,44,44,function()iy2(0.1)end)
OeP(wxb,"Reset",98,2,72,44,function()
for sC6,Oa3 in pairs(VqF)do
Oa3.data.x,Oa3.data.y,Oa3.data.scale=Oa3.x,Oa3.y,1
end
bpC.arrange()
bpC.dirty()
end)
OeP(wxb,"Hide",174,2,58,44,function()
if not f9w or not f9w.touch then
qgB("Layout","Select a shortcut button to hide. Restore it in Shortcuts.")
return
end
if jJ2.wheelOnly and f9w.id=="wheel"then
qgB("Wheel only","Turn off Wheel only in Shortcuts before hiding this button.")
return
end
local wjH=jJ2.links[f9w.id]
wjH.touch=false
f9w,bpC.drag=nil,nil
bpC.dirty()
bpC.arrange()
end)
OeP(wxb,"Done",236,2,66,44,function()bpC.finishOverlay()end)
local function H0J(tt9)return tt9.UserInputType==Enum.UserInputType.Touch end
local function r3w(Ymk)return Ymk.UserInputType==Enum.UserInputType.MouseButton1 end
local function We8(w6C,qHd)
return w6C==qHd or(r3w(qHd)and(w6C.UserInputType==Enum.UserInputType.MouseMovement or r3w(w6C)))
end
local function YIu(HEX,VDK,uuS,h6r)
local Scx=(VDK and"touch."or"hud.")..HEX
if VqF[Scx]then return VqF[Scx]end
local Ory,iW5=VDK and 62 or 154,VDK and 48 or 42
local b2u=xuj(Vlx,0,0,Ory,iW5,i7h.shell,10,1,"TextButton")
b2u.Name=Scx
local GJ5=mrs(b2u,bpC.actions[HEX].short,Ory,HEX=="energy"and 31 or iW5,15,i7h.cream)
local QjL=jJ2.layout[Scx]or{x=uuS,y=h6r,scale=1}
if VDK then QjL.scale=math.max(1,QjL.scale)end
jJ2.layout[Scx]=QjL
local m3C={obj=b2u,text=GJ5,id=HEX,key=Scx,data=QjL,touch=VDK,width=Ory,height=iW5,x=uuS,y=h6r,scale=i7h.new("UIScale",b2u,{Scale=1})}
VqF[Scx]=m3C
if HEX=="energy"and not VDK then
local co6=xuj(b2u,9,31,Ory-18,5,i7h.ink,3)
m3C.bar=xuj(co6,0,0,0,5,i7h.mint,3)
end
b2u.InputBegan:Connect(function(NiR)
if not(H0J(NiR)or r3w(NiR))or bpC.drag or bpC.wheel.Visible or i7h.blocked()then return end
if bpC.editing then
local Lne=f9w
f9w=m3C
if Lne then z0B(Lne)end
z0B(m3C)
if Ax6 then return end
local uul,Sn7,MyG,w0T=ehB(m3C)
local Xib=b2u.Position
local N0P=math.clamp((Xib.X.Offset-4)/math.max(1,Sn7),0,1)
local wK9=math.clamp((Xib.Y.Offset-w0T)/math.max(1,MyG),0,1)
bpC.drag={input=NiR,origin=NiR.Position,tile=m3C,x=N0P,y=wK9}
elseif VDK and not i7h.isOpen()then
bpC.press(HEX,r3w(NiR)and"mouse"or NiR)
end
end)
return m3C
end
mwz(Szu.InputChanged:Connect(function(Hc0)
local Zw5=bpC.drag
if not Zw5 or not We8(Hc0,Zw5.input)then return end


local vNE,ozx=Hc0.Position.X-Zw5.origin.X,Hc0.Position.Y-Zw5.origin.Y
if not Zw5.moved and vNE*vNE+ozx*ozx<9 then return end
Zw5.moved=true
local BAn,hqK,wKy=ehB(Zw5.tile)
local o4M=Zw5.tile.data
o4M.x=math.clamp(Zw5.x+vNE/math.max(1,hqK),0,1)
o4M.y=math.clamp(Zw5.y+ozx/math.max(1,wKy),0,1)
Jgy(Zw5.tile)
bpC.dirty()
end))
function bpC.endPointer(qnw)
if bpC.drag and We8(qnw,bpC.drag.input)then bpC.drag=nil;bpC.arrange()end
bpC.release(r3w(qnw)and"mouse"or qnw)
end
local AcW=xuj(Vlx,0,0,0,0)
bpC.wheel=AcW
AcW.Name="QuickWheel"
AcW.Size=UDim2.fromScale(1,1)
AcW.ZIndex=8
AcW.Active=true
AcW.Visible=false


local nQX=xuj(AcW,0,0,0,0,i7h.ink)
nQX.Name="WheelBackdrop"
nQX.BackgroundTransparency=0.27

local function r68(H85,oiV,smQ,U7Y,a95,RLP,z5e,hkr,oNV)
local jbF=xuj(H85,oiV,smQ,U7Y,a95,RLP,0,hkr,oNV)
local uIy=Instance.new("UICorner")
uIy.CornerRadius=UDim.new(0,z5e)
uIy.Parent=jbF
return jbF
end
local Nlq=r68(AcW,0,0,364,364,i7h.ink,182,2)
Pjo(Nlq)
Nlq.ZIndex=2
local vT0=i7h.new("UIScale",Nlq,{Scale=1})
local function s8x()
local cf9,p9h=i7h.selection:GetGuiInset()
nQX.Position=UDim2.fromOffset(-cf9.X,-cf9.Y)
nQX.Size=UDim2.new(1,cf9.X+p9h.X,1,cf9.Y+p9h.Y)
local XKh=Vlx.AbsoluteSize
vT0.Scale=math.max(0.1,math.min(1,(XKh.X-12)/364,(XKh.Y-12)/364))
end
mwz(i7h.selection:GetPropertyChangedSignal("TopbarInset"):Connect(s8x))
mwz(Vlx:GetPropertyChangedSignal("AbsoluteSize"):Connect(s8x))
r68(Nlq,4,4,356,356,i7h.mint,178)
r68(Nlq,7,7,350,350,i7h.shell,175)
r68(Nlq,14,14,336,336,i7h.card,168)
r68(Nlq,18,18,328,328,i7h.shell,164)
local K9I={i7h.mint,i7h.blue,i7h.lilac,i7h.pink,i7h.gold,i7h.peach}
local Upc={fov="eye",rear="eye",shoulder="offset-arrows",steady="sliders-horizontal",zoom="search",
aim="radar",reduce="moon",light="palette",fade="ghost",ability="zap",energy="battery-charging",
timer="radio",chase="heart",pins="radar",mark="gem",undo="minus",next="layers"}
local dzb={}
for Pc4=1,6 do
local f7l=tostring(Pc4)
local wZC=math.pi*(Pc4-1)/3
local jEo,Dzf=math.round(182+math.sin(wZC)*112),math.round(182-math.cos(wZC)*112)
local NkB=K9I[Pc4]
local Z2w=wZC+math.pi/6
for uEP=-1,1 do
local Y8n=Z2w+uEP*0.062
local U57=uEP==0 and 6 or 3
r68(Nlq,182+math.sin(Y8n)*147-U57/2,182-math.cos(Y8n)*147-U57/2,U57,U57,uEP==0 and NkB or i7h.quiet,U57/2)
end
r68(Nlq,jEo-54,Dzf-42,108,92,i7h.ink,35)
local i4e=r68(Nlq,jEo-52,Dzf-44,104,86,NkB,33,2,"TextButton")
i4e.Name="WheelSlot"..f7l
local hPv=r68(i4e,3,3,98,80,i7h.row,30)
local s2Q,Obx=i7h.icon(hPv,"tv",35,9,28,NkB)
local W67=i7h.label(hPv,"",2,40,94,26,18,i7h.cream,i7h.display,Mud)
wXn.fitLabel(W67,12)
local Rb3=r68(hPv,40,69,18,4,NkB,2)
i7h.click(i4e,function()
if not AcW.Visible then return end
AcW.Visible=false
bpC.press(jJ2.wheel[f7l])
end,true)
dzb[f7l]={face=hPv,label=W67,draw=Obx,led=Rb3,tone=NkB}
end
local o3m=r68(Nlq,134,134,96,96,i7h.ink,48,2,"TextButton")
r68(o3m,4,4,88,88,i7h.mint,44)
r68(o3m,7,7,82,82,i7h.ink,41)
i7h.icon(o3m,"tv",29,14,38,i7h.mint)
i7h.label(o3m,"Close",4,52,88,24,16,i7h.cream,i7h.display,Mud)
i7h.click(o3m,function()AcW.Visible=false end,true)
function bpC.toggleWheel()
if AcW.Visible then AcW.Visible=false;return end
if i7h.isOpen()then i7h.menu(false)end
if i7h.isOpen()then return end
bpC.cancel()
s8x()
for IqB,Ivm in pairs(dzb)do
local QWU=jJ2.wheel[IqB]
local sD1=bpC.on(QWU)
Ivm.label.Text=bpC.actions[QWU].short
Ivm.draw(Upc[QWU]or"tv")
Ivm.led.Visible=sD1
i7h.theme.set(Ivm.face,"BackgroundColor3",sD1 and i7h.ink or i7h.row)
i7h.theme.set(Ivm.label,"TextColor3",sD1 and Ivm.tone or i7h.cream)
end
AcW.Visible=true
end
function bpC.edit()
i7h.menu(false)
if i7h.isOpen()then return end
bpC.editing=true
f9w=nil
bpC.arrange()

end
function bpC.finishOverlay()
bpC.drag=nil
AcW.Visible=false
if bpC.editing then
bpC.editing=false
i7h.menu(true)
end
end
local KSM=xuj(Vlx,0,0,0,0)
Pjo(KSM)
KSM.Name="Crosshair"

KSM.ZIndex=5
KSM.Interactable=false
KSM.Active=false
local rnk={xuj(KSM,0,0,0,0,i7h.mint,0),xuj(KSM,0,0,0,0,i7h.mint,0),xuj(KSM,0,0,0,0,i7h.mint,40)}
local iSI=xuj(KSM,0,0,0,0,nil,40)
Pjo(iSI)
local tKv=i7h.new("UIStroke",iSI,{Thickness=2,Color=i7h.mint})
for I5S,taX in ipairs(rnk)do Pjo(taX)end
local U4I={"92E6B8","FFFFFF","FFD477","FF7089","9DDFF4"}

local function Kvw()
local ftX=jJ2.view
KSM.Visible=bpC.on("aim")
local Ip0,uyq=i7h.selection:GetGuiInset()
KSM.Position=UDim2.new(0.5,(uyq.X-Ip0.X)/2,0.5,(uyq.Y-Ip0.Y)/2)
local Blu=Color3.fromHex(U4I[ftX.tint])
for BeF,Quq in ipairs(rnk)do
Quq.Visible=(BeF==3 and ftX.shape==2)or(BeF~=3 and ftX.shape==1)
i7h.theme.bindings[Quq]=nil
Quq.BackgroundColor3=Blu
Quq.Size=UDim2.fromOffset(BeF==2 and 2 or ftX.size,BeF==1 and 2 or ftX.size)
end
iSI.Visible=ftX.shape==3
iSI.Size=UDim2.fromOffset(ftX.size,ftX.size)
i7h.theme.bindings[tKv]=nil
tKv.Color=Blu
end
mwz(i7h.selection:GetPropertyChangedSignal("TopbarInset"):Connect(Kvw))
mwz(AcW:GetPropertyChangedSignal("Visible"):Connect(function()
if NAV and wXn.wheelAlerts then wXn.wheelAlerts(AcW.Visible)end
end))
local uTp={}
function bpC.clearPins()
for dyf,XuS in ipairs(uTp)do XuS.obj:Destroy()end
table.clear(uTp)
end
function bpC.removePin()
local X4I=table.remove(uTp)
if X4I then X4I.obj:Destroy()else qgB("Waypoints","No markers on this floor.")end
end
function bpC.drop()
local KYD=IFf()
if not KYD or not bpC.floorActive then qgB("Waypoints","Wait for an active floor.");return end
if#uTp>=6 then qgB("Waypoints","Remove a marker first. Six per floor.");return end
local KO9=xuj(Vlx,0,0,98,26,i7h.ink,8)
KO9.AnchorPoint=Vector2.new(0.5,1)
table.insert(uTp,{obj=KO9,label=mrs(KO9,"",98,26,14,i7h.mint),at=KYD.Position})
jJ2.view.pins=true
bpC.changed(true)
qgB("Waypoints","Marked position "..#uTp)
end
local function bRe(qGI,zdT,AZh,cO4,Bu1,JjJ,VS1)
local GzY,FTd=AZh.X/2+KSM.Position.X.Offset,AZh.Y/2+KSM.Position.Y.Offset
local PdI=jJ2.view.size/2+3
local BAH=math.clamp(zdT.X,49,math.max(49,AZh.X-49))
local MpW=math.clamp(zdT.Y,26,math.max(26,AZh.Y))
for vX1,bb9 in ipairs({0,-102,102})do
local ufA=BAH+bb9
if ufA<49 or ufA>AZh.X-49 then continue end
for oMT=0,18 do
local zqf=MpW+(oMT%2==0 and-1 or 1)*math.ceil(oMT/2)*28
if zqf<26 or zqf>AZh.Y or not syA(ufA-49,zqf-26,98,26)then continue end
if cO4 and ufA+49>cO4-4 and ufA-49<cO4+JjJ+4
and zqf>Bu1-4 and zqf-26<Bu1+VS1+4 then continue end
if KSM.Visible and math.abs(ufA-GzY)<49+PdI and math.abs(zqf-13-FTd)<13+PdI then continue end
local ERp=true
for FKv=1,qGI-1 do
local cml=uTp[FKv].obj
local zUO=cml.Position
if cml.Visible and math.abs(zUO.X.Offset-ufA)<100 and math.abs(zUO.Y.Offset-zqf)<28 then ERp=false;break end
end
if ERp then return UDim2.fromOffset(ufA,zqf)end
end
end

return nil
end
local krb=0
local function yiB()
if not NAV or not Vlx.Visible or#uTp==0 then return end
local mj8=os.clock()
if mj8<krb then return end
krb=mj8+1/30
local b0k,fSu=workspace.CurrentCamera,IFf()


local DJA,APp,G54,IOS
if i7h.reopen.Visible then
local mqT=i7h.reopen.AbsolutePosition-Vlx.AbsolutePosition
local owc=i7h.reopen.AbsoluteSize
DJA,APp,G54,IOS=mqT.X,mqT.Y,owc.X,owc.Y
end
for G8Y,NjM in ipairs(uTp)do
local uSu=false
if not bpC.editing and b0k and fSu and bpC.floorActive and bpC.on("pins")then
local CQj,JKQ=b0k:WorldToScreenPoint(NjM.at)
if JKQ then
local vyK=Vlx.AbsoluteSize
local MDr=bRe(G8Y,CQj,vyK,DJA,APp,G54,IOS)
if not MDr then NjM.obj.Visible=false;continue end
NjM.obj.Position=MDr
local ESC="P"..G8Y.." · "..math.round((fSu.Position-NjM.at).Magnitude).." st"
if NjM.label.Text~=ESC then NjM.label.Text=ESC end
uSu=true
end
end
NjM.obj.Visible=uSu
end
end
mwz(ZQ8.RenderStepped:Connect(yiB))
function bpC.tickHUD()
if not Vlx.Visible then return end
local Kyl=Vh6()
local umg=Kyl and Kyl:FindFirstChild("Stats")
local jOd,naG=bpC.read(umg,"CurrentStamina"),bpC.read(umg,"Stamina")
local fTI=TQT.manualCooldown(bpC,Kyl)
local jId="Waypoints"
if not bpC.editing then
local yBH=bpC.floorActive and IFf()
jId=yBH and"No markers"or"Pins   N/A"
if yBH and bpC.on("pins")then
local xYT,YOb=math.huge,nil
for Btv,d3r in ipairs(uTp)do
local z7c=(yBH.Position-d3r.at).Magnitude
if z7c<xYT then xYT,YOb=z7c,Btv end
end
if YOb then jId="Nearest P"..YOb.." · "..math.round(xYT).." st"end
end
end
local lbl={
pins=jId,
timer=(bpC.partial and bpC.floorActive and"Partial   "or"Floor   ")..(bpC.floorActive and bpC.duration(bpC.elapsed)or"N/A"),
chase="Chase   "..(bpC.chaseKnown and(bpC.chasing and bpC.duration(bpC.chase)or"Idle")or"N/A"),
ability="Cooldown   "..(fTI and string.format("%.4g",fTI)or"N/A"),
energy="Stamina   N/A"
}
local lwe=0
if type(jOd)=="number"and type(naG)=="number"and jOd>=0 and jOd<1e9 and naG>0 and naG<1e9 then
lbl.energy=string.format("Stamina  %g / %g",math.round(jOd*10)/10,math.round(naG*10)/10)
lwe=math.clamp(jOd/naG,0,1)
end
for cOe,Cm9 in pairs(lbl)do
local tpP=VqF["hud."..cOe]
if tpP and tpP.obj.Visible then
if tpP.text.Text~=Cm9 then tpP.text.Text=Cm9 end
if tpP.bar and tpP.ratio~=lwe then tpP.ratio=lwe;tpP.bar.Size=UDim2.fromScale(lwe,1)end
end
end
end
function bpC.updateSwitch(fgw)

if SSp[fgw]then bpC.arrange();return end
if fgw=="aim"then Kvw()end
local Cat=VqF["touch."..fgw]
if Cat then z0B(Cat)end
end

local nVk={}
local y8q=false



function bpC.alertCorner(gWm,BQn,mTx,di9,QEN)
local Lvn=math.huge
local SBp,qtc,OYC,HQ8
for FaF,XdN in ipairs({BQn,not BQn})do
for SG6,gP7 in ipairs({mTx,not mTx})do
local VyW=XdN and 12 or gWm.X-di9-12
local ZK1=bpC.editing or VyW<66
local cds=ZK1 and 66 or 12
local sZJ=math.max(1,gWm.Y-cds-12)
local wBp=math.min(QEN,sZJ)
local jts=gP7 and cds or gWm.Y-12-wBp
local igy=0
for We4,c16 in ipairs(c2G)do
local YLa=math.max(0,math.min(VyW+di9,c16[3])-math.max(VyW,c16[1]))
igy+=YLa*math.max(0,math.min(jts+wBp,c16[4])-math.max(jts,c16[2]))
end
if igy<Lvn then
Lvn,SBp,qtc=igy,XdN,gP7
OYC=gP7 and cds or 12
HQ8=OYC+sZJ
end
end
end
return SBp,qtc,OYC,HQ8
end
function bpC.arrange()
Vlx.Visible=not i7h.isOpen()
wxb.Visible=bpC.editing==true
local TNu=Vlx.AbsoluteSize.X
local O77=i7h.reopen.Position.X.Offset+i7h.reopen.Size.X.Offset+5
local BjB=math.clamp((TNu-O77-4)/304,0.1,1)
YhD.Scale=BjB
wxb.Position=UDim2.fromOffset(math.max(TNu/2,O77+152*BjB),5)
s8x()
Kvw()
for vmj,WsR in pairs(VqF)do WsR.shown=false end
local aK5={}
local wuI=Vlx.AbsoluteSize
local F7O={wuI.X,wuI.Y}
table.clear(c2G)
Ax6=false
local function gRI(cOI)
cOI.shown=true
cOI.obj.Interactable=bpC.editing==true or cOI.touch
cOI.obj.Active=cOI.obj.Interactable
cOI.obj.Selectable=false
table.insert(aK5,cOI)
table.insert(F7O,cOI.key)
table.insert(F7O,cOI.data.x)
table.insert(F7O,cOI.data.y)
table.insert(F7O,cOI.data.scale)
end
local I9x=0
for z8l,kOF in ipairs(bpC.order)do
if(jJ2.wheelOnly and kOF=="wheel")or(not jJ2.wheelOnly and jJ2.links[kOF].touch)then
gRI(YIu(kOF,true,math.max(0,0.96-0.23*math.floor(I9x/4)),0.16+(I9x%4)*0.21))
I9x+=1
end
end
for PEM,qO2 in ipairs({"energy","ability","timer","chase","pins"})do
local qXT=SSp[qO2]
if bpC.editing or bpC.on(qO2)then gRI(YIu(qO2,false,qXT[1],qXT[2]))end
end
for jYM,Vy7 in pairs(VqF)do
if Vy7.obj.Visible~=Vy7.shown then Vy7.obj.Visible=Vy7.shown end
end
local a50=table.concat(F7O,"/")
local C3k
for gED,BV3 in ipairs(nVk)do
if BV3.key==a50 then C3k=BV3;break end
end
if C3k then
Ax6=C3k.packed
for k07,Gkh in ipairs(aK5)do
local Dud=C3k[k07][1]
local Fsw=Gkh.obj.Position
if Fsw.X.Offset~=Dud.X.Offset or Fsw.Y.Offset~=Dud.Y.Offset then Gkh.obj.Position=Dud end
if Gkh.scale.Scale~=C3k[k07][2]then Gkh.scale.Scale=C3k[k07][2]end
z0B(Gkh)
end
else
for kxA,c5z in ipairs(aK5)do Jgy(c5z,true)end
if Ax6 then pmW()end
C3k={key=a50,packed=Ax6}
for UWj,nZM in ipairs(aK5)do C3k[UWj]={nZM.obj.Position,nZM.scale.Scale}end
if#nVk>=8 then table.remove(nVk,1)end
table.insert(nVk,C3k)
end
if bpC.editing and Ax6 and not y8q then
qgB("Layout packed","Drag paused. Shrink or hide tiles, or choose Wheel only in Shortcuts.")
elseif bpC.editing and not Ax6 and y8q then
qgB("Layout","All tiles fit. Drag to move them.")
end
y8q=bpC.editing and Ax6

table.clear(c2G)
for E2C,api in ipairs(aK5)do
local vYn,MUT,Mp3=api.obj.Position.X.Offset,api.obj.Position.Y.Offset,api.scale.Scale
table.insert(c2G,{vYn,MUT,vYn+api.width*Mp3,MUT+api.height*Mp3,api})
end
if wXn.layoutAlerts then wXn.layoutAlerts()end
bpC.guard("HUD",bpC.tickHUD)
end
mwz(Vlx:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()bpC.drag=nil;bpC.arrange()end))
end

function TQT.manualPanel(zeP)
local Qeb,pOP=zeP.ui,zeP.p
local gTr,eNm=Qeb.lists[1],Qeb.lists[2]
local XZD=Qeb.desk

local RLH,fuR={},{}
local xzO="Session"
local F1v,e5m=1,1
local function Xcz(U3l,tFU,FTn,O8P,Suh,jDY,bKt)
local kZb=Qeb.label(U3l,tFU,FTn,0,O8P,46,Suh,jDY,nil,bKt)
XZD.fitLabel(kZb,11)
return kZb
end
local function byR(oDs)
table.insert(RLH,oDs)
end
function zeP.paint()
for eIP,ZUm in ipairs(RLH)do ZUm()end
end
local function FH1(WvP,Vss,Edz)
local fRB=Qeb.slot(eNm,46,Qeb.row,Edz and"TextButton"or"Frame")
fRB.Name="Manual_"..WvP
Xcz(fRB,WvP,9,Vss and 155 or 265,16,Qeb.cream)
if Vss then
local Goi=Xcz(fRB,"",166,107,15,Qeb.mint,Enum.TextXAlignment.Right)
byR(function()
local g4H=Vss()
local YdK=type(g4H)=="boolean"and(g4H and"On"or"Off")or tostring(g4H)
if Goi.Text~=YdK then Goi.Text=YdK end
if type(g4H)=="boolean"then Qeb.theme.set(Goi,"TextColor3",g4H and Qeb.mint or Qeb.quiet)end
end)
end
if Edz then Qeb.click(fRB,Edz)end
return fRB
end
local function TGT(VXv)
local WDb=Qeb.slot(eNm,58,nil)
local t2j=Qeb.label(WDb,VXv,7,0,268,58,14,Qeb.quiet)
t2j.TextWrapped=true
XZD.fitLabel(t2j,12)
return t2j
end
local function wWD(Kl3,n0L,PAi)
local t5Z=Qeb.slot(eNm,46,Qeb.row)
Xcz(t5Z,Kl3,8,113,15,Qeb.cream)
local Gup=Xcz(t5Z,"",168,70,15,Qeb.mint,Enum.TextXAlignment.Center)
byR(function()
local UZh=tostring(n0L())
if Gup.Text~=UZh then Gup.Text=UZh end
end)
for E54,YoV in ipairs({-1,1})do
local YsL=Qeb.rect(t5Z,YoV<0 and 123 or 239,1,44,44,Qeb.ink,9,0,"TextButton")
YsL.Name=Kl3..(YoV<0 and"Less"or"More")
Xcz(YsL,YoV<0 and"−"or"+",0,44,21,Qeb.cream,Enum.TextXAlignment.Center)
Qeb.click(YsL,function()PAi(YoV);zeP.paint()end)
end
end
local function RuZ(tyF,eMM,hYO,aEP)
local Tuy=zeP.limits[tyF]
wWD(eMM,function()
local u94=pOP.view[tyF]
return aEP and aEP[u94]or tostring(u94)..(hYO or"")
end,function(fEY)
local Aw2=pOP.view[tyF]+Tuy[3]*fEY
if tyF=="side"and Aw2==0 then Aw2=fEY end
pOP.view[tyF]=math.clamp(Aw2,Tuy[1],Tuy[2])
zeP.changed(true)
end)
end
local function RsB(rol)
FH1(zeP.actions[rol].name,function()return zeP.on(rol)end,function()zeP.press(rol)end)
end
local function x4z(Mmp,fnE)
FH1(Mmp,function()return zeP.confirm==Mmp and"Confirm?"or"›"end,function()
if zeP.confirm==Mmp then
zeP.confirm=nil
fnE()
else zeP.confirm=Mmp end
zeP.paint()
end)
end
local OFh={}
function OFh.Camera()
RsB("fov")
RuZ("angle","Field of view","°")
RsB("rear")
RsB("shoulder")
RuZ("side","Offset"," st")
RsB("steady")
RuZ("smooth","Smoothing"," / 5")
RsB("zoom")
RuZ("zoomAngle","Zoom FOV","°")
TGT("Negative offsets move left. Rear view overrides shoulder view. Zoom stays below the current FOV.")
end
function OFh.Visuals()
RsB("aim")
RuZ("shape","Shape","",{"Plus","Dot","Ring"})
RuZ("size","Size"," px")
RuZ("tint","Color","",{"Mint","White","Gold","Pink","Blue"})
RsB("reduce")
TGT("Reduces bloom, sun rays, depth of field and scene blur. Menu blur stays available.")
RsB("light")
RuZ("brightness","Brightness","%")
RuZ("contrast","Contrast","%")
RuZ("saturation","Saturation","%")
RsB("fade")
RuZ("opacity","Fade","%")
end
function OFh.HUD()
FH1("Edit HUD & buttons",nil,zeP.edit)
TGT("Drag a tile and use + or − to resize. Hide removes a shortcut button until restored in Shortcuts.")
for kgl,QJl in ipairs({"energy","ability","timer","chase","pins"})do RsB(QJl)end
FH1("Mark current position",nil,zeP.drop)
FH1("Remove last marker",nil,zeP.removePin)
FH1("Clear markers",nil,zeP.clearPins)
TGT("Cooldown shows the first slot’s value as reported. Zero alone does not guarantee availability.")
TGT("Move or resize the nearest pin widget in Edit HUD. Your markers clear on the next floor.")
end
function OFh.Shortcuts()
local function aT9()return zeP.order[F1v]end
local function LkF()return pOP.links[aT9()]end
wWD("Shortcut",function()return F1v.." / "..#zeP.order end,function(gXx)
F1v=(F1v-1+gXx)%#zeP.order+1
zeP.capture=nil
end)
FH1("Selected action",function()return zeP.actions[aT9()].name end)
FH1("Assign key",function()return zeP.capture and"Press key"or zeP.keyName(LkF())or"None"end,function()
zeP.capture=not zeP.capture and aT9()or nil
zeP.paint()
end)
FH1("Clear key",nil,function()
zeP.cancel()
zeP.assignKey(aT9(),nil)
zeP.paint()
end)
FH1("Input mode",function()
if zeP.actions[aT9()].group=="Action"then return"Press"end
return LkF().hold and"Hold"or"Toggle"
end,function()
zeP.cancel()
if zeP.actions[aT9()].group~="Action"then LkF().hold=not LkF().hold;zeP.dirty();zeP.paint()end
end)
FH1("Wheel only",function()return pOP.wheelOnly end,function()
zeP.cancel()
pOP.wheelOnly=not pOP.wheelOnly
zeP.changed(true)
end)
TGT("Wheel only hides individual buttons. Turn it off to restore their saved positions.")
FH1("On-screen button",function()return LkF().touch end,function()
zeP.cancel()
LkF().touch=not LkF().touch
zeP.changed(true)
end)
FH1("Edit HUD & buttons",nil,zeP.edit)
TGT("Hold temporarily reverses a switch. Tap a name below to select its shortcut.")
for xaw,flq in ipairs(zeP.order)do
FH1(zeP.actions[flq].name,function()return zeP.keyName(pOP.links[flq])or"›"end,function()
zeP.capture=nil
F1v=xaw
eNm.body.CanvasPosition=Vector2.zero
zeP.paint()
end)
end
end
function OFh.Wheel()
FH1("Open quick wheel",nil,zeP.toggleWheel)
TGT("Six slots run clockwise from the top. Tap to toggle. Repeats allowed. Bind the wheel in Shortcuts.")
for jHA=1,6 do
local WXG=tostring(jHA)
wWD("Slot "..WXG,function()return zeP.actions[pOP.wheel[WXG]].short end,function(Jjt)
local RFP=table.find(zeP.order,pOP.wheel[WXG])
pOP.wheel[WXG]=zeP.order[(RFP-1+Jjt)%(#zeP.order-1)+1]
zeP.dirty()
end)
end
end
function OFh.Presets()
TGT("Saves camera, visual and HUD switches. Rear view and zoom are temporary. Layout and keys stay put.")
wWD("Save slot",function()return e5m end,function(ZPd)
zeP.confirm=nil
e5m=(e5m-1+ZPd)%4+1
end)
x4z("Save view",function()
pOP.presets[tostring(e5m)]=zeP.snapshot(pOP.view)
pOP.slot=e5m
zeP.dirty()
qgB("Manual","Saved preset "..e5m)
end)
for Lkg=1,4 do
FH1("Load preset "..Lkg,function()return pOP.presets[tostring(Lkg)]and(pOP.slot==Lkg and"Last used"or"Load")or"Empty"end,function()zeP.load(Lkg)end)
end
FH1("Next saved preset",nil,function()zeP.press("next")end)
end
function OFh.Statistics()
local VS6=Qeb.slot(eNm,48,nil)
for ScP,mEg in ipairs({"Session","Lifetime"})do
local ber=Qeb.rect(VS6,(ScP-1)*143,1,139,46,Qeb.row,9,0,"TextButton")
local EI1=Xcz(ber,mEg,0,139,16,Qeb.cream,Enum.TextXAlignment.Center)
byR(function()
Qeb.theme.set(ber,"BackgroundColor3",xzO==mEg and Qeb.mint or Qeb.row)
Qeb.theme.set(EI1,"TextColor3",xzO==mEg and Qeb.ink or Qeb.cream)
end)
Qeb.click(ber,function()xzO=mEg;zeP.confirm=nil;zeP.paint()end)
end
FH1("Storage",function()return zeP.statStorage end)
local Cv2=TGT("")
byR(function()
local SE6="Both tabs persist across launches. Tap Reset twice to clear only this tab."
for DqF,GGo in pairs(zeP.unknown[xzO])do
if GGo then SE6="Incomplete history. + shows values since recovery. Reset clears only this tab.";break end
end
SE6=zeP.storageNotice()or SE6
if Cv2.Text~=SE6 then Cv2.Text=SE6 end
end)
for XuN,SXi in ipairs(zeP.metrics)do
local ejV=SXi[1]
FH1(SXi[2],function()
local Bwl=zeP.stats[xzO][ejV]
local Xpv=not zeP.statAvailable(ejV)
local pZZ=zeP.unknown[xzO][ejV]
if Bwl==0 and(pZZ or Xpv or ejV=="fast")then return"N/A"end
return(pZZ and"+"or"")..(SXi[3]and zeP.duration(Bwl)or tostring(Bwl))..(Xpv and" *"or"")
end)
end
TGT("* Live data unavailable. + Tracked since recovery. Clears count on the next floor.")
FH1("Reset records",function()
if zeP.confirm==xzO then return"Clear "..xzO.."?"end
if zeP.resetPending[xzO]then return zeP.statStorage=="Memory only"and"Memory only"or"Not saved"end
return xzO
end,function()
if zeP.confirm==xzO then
zeP.confirm=nil
zeP.resetStats(xzO)
else zeP.confirm=xzO end
zeP.paint()
end)
end
local function cf6(Ca2)
zeP.confirm,zeP.capture=nil,nil
zeP.category=Ca2
for jav,jlS in pairs(fuR)do
Qeb.theme.set(jlS[1],"BackgroundColor3",Ca2==jav and Qeb.mint or Qeb.row)
Qeb.theme.set(jlS[2],"TextColor3",Ca2==jav and Qeb.ink or Qeb.cream)
end
XZD.releaseFeedback(eNm.body)
eNm.body:ClearAllChildren()
table.clear(RLH)
eNm.y=0
eNm.body.CanvasPosition=Vector2.zero
OFh[Ca2]()
zeP.paint()
end
for w5S,NyV in ipairs({"Camera","Visuals","HUD","Shortcuts","Wheel","Presets","Statistics"})do
local qT4=Qeb.slot(gTr,46,Qeb.row,"TextButton")
qT4.Name="Manual"..NyV
local Xn5=Xcz(qT4,NyV=="HUD"and"HUD & waypoints"or NyV,12,252,17,Qeb.cream)
fuR[NyV]={qT4,Xn5}
Qeb.click(qT4,function()cf6(NyV)end)
end
cf6("Camera")
end

function TQT.smallView(i70)
return i70.X<720 or i70.Y<456
end
function TQT.manualWarning(Ie0)
local KP4=Ie0.ui
local T3x,UXG=KP4.surface,KP4.desk
local function yVf()return TQT.smallView(T3x.AbsoluteSize)end
local function f7E()return yVf()and not Ie0.p.skip end
function Ie0.initialMode()
if f7E()then
UXG.resumeAdvanced=UXG.startSimple==false
return true
end
return UXG.startSimple~=false
end
local aQq=false
function Ie0.notice()
local RFf=T3x.AbsoluteSize
if not aQq and RFf.X>0 and RFf.Y>0 and f7E()then
aQq=true
qgB("Small screen detected","The full Advanced menu may not fit on your screen.")
end
end
function Ie0.resetWarnings()
Ie0.p.skip=false
Ie0.dirty()
qgB("Interface","Small-screen warnings are on.")
end
local function O9z()
if not Ie0.warning then return end
local LXY=T3x.AbsoluteSize
Ie0.warning.scale.Scale=math.max(0.01,math.min(1,(LXY.X-12)/316,(LXY.Y-12)/268))
end
mwz(T3x:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
O9z()
if T3x.Visible then Ie0.notice()end
end))
function Ie0.dismiss()
local R6W=Ie0.warning
if not R6W then return end
Ie0.warning=nil
if NAV then
T3x.Interactable=true
UXG.refocus(R6W.layer,R6W.focus)
end
R6W.layer:Destroy()
end
function Ie0.requestAdvanced()
if Ie0.warning or not T3x.Interactable then return end
if not f7E()then KP4.openAdvanced();return end
Ie0.cancel()
UXG.endGesture()
UXG.cancelDialogs()
local FLx=KP4.rect(KP4.gui,0,0,0,0,KP4.ink,0)
FLx.Name="SmallScreenWarning"
FLx.Active=true
FLx.Size=UDim2.fromScale(1,1)
FLx.ZIndex=30
FLx.BackgroundTransparency=0.22
local X9Q=KP4.rect(FLx,0,0,316,268,KP4.shell,16,2)
X9Q.AnchorPoint=Vector2.new(0.5,0.5)
X9Q.Position=UDim2.fromScale(0.5,0.5)
local Am2=Enum.TextXAlignment.Center
local Fc2={layer=FLx,scale=KP4.new("UIScale",X9Q,{Scale=1})}
Ie0.warning=Fc2
local function GaO(qVx,pU4,t56,BTx,koX,lAr,JI4,Feb)
local uj5=KP4.label(qVx,pU4,t56,BTx,koX,lAr,JI4,Feb,nil,Am2)
UXG.fitLabel(uj5,12)
return uj5
end
GaO(X9Q,"Open Advanced mode?",12,10,292,30,21,KP4.cream)
local p12=GaO(X9Q,"Some controls may be hard to see or reach on this screen.",20,42,276,47,16,KP4.quiet)
p12.TextWrapped=true
for e0A,RlQ in ipairs({"Open","Open, do not show again.","Don't open"})do
local tQM=KP4.rect(X9Q,16,96+(e0A-1)*54,284,46,e0A==1 and KP4.mint or KP4.row,10,0,"TextButton")
GaO(tQM,RlQ,6,0,272,46,16,e0A==1 and KP4.ink or KP4.cream)
if e0A==3 then Fc2.focus=UXG.refocus(T3x,tQM)or KP4.fallback end
tQM.Activated:Connect(function()
if Ie0.warning~=Fc2 or not NAV then return end
Ie0.dismiss()
if e0A==2 then Ie0.p.skip=true;Ie0.dirty()end
if e0A~=3 then KP4.openAdvanced()end
end)
end
T3x.Interactable=false
O9z()
end
end

O2R="menu"
local SsZ
;(function()
local KtF=game:GetService("UserInputService")
local lFu=game:GetService("HttpService")
local nFE=Color3.fromHex
local ika,L7D,ZEj,hgM=nFE("081E1A"),nFE("10332D"),nFE("19423B"),nFE("245249")
local zjV,Ik9,nHe=nFE("FFF9E9"),nFE("C4DFD6"),nFE("92E6B8")
local ZAK,vyf,wk6,p7a,Egz=nFE("FF9189"),nFE("FFD477"),nFE("9DDFF4"),nFE("BCD1FF"),nFE("FFA6B8")
local IYx,CxR,FOV=Enum.Font.FredokaOne,Enum.Font.BuilderSansBold,Enum.Font.Code


local PKQ={
fit=oIa(),text=oIa(),corners=oIa(),borders=oIa(),symbols=oIa(),virtual=oIa(),panels=oIa(),
index={},known={},sections={},controls={},favorites={},revert={},
}


function PKQ.refocus(uHn,Tnl)
local lDy=PKQ.selectionService
local CIR=lDy and lDy.SelectedObject
if not CIR or not(CIR==uHn or CIR:IsDescendantOf(uHn))then return end
lDy.SelectedObject=Tnl
return CIR
end


function PKQ.listFolder(f8o)
local WQe,GEv=pcall(listfiles,f8o)
if not WQe then return false end
if type(GEv)~="table"or getmetatable(GEv)~=nil then return false,nil,true end
local mE5,But,L4e=0,0,false
for UMs,SAM in next,GEv do
if type(UMs)~="number"or UMs<1 or UMs%1~=0 then return false,nil,true end
if type(SAM)~="string"or SAM:find("%z")or not SAM:match("[^/\\]+$")then L4e=true end
mE5+=1
But=math.max(But,UMs)
end
if mE5~=But then return false,nil,true end

return true,GEv,L4e
end


function PKQ.settingsFile(emS,YVt)
local F39=emS..".bak"
local function p3R()
return not TQT.stop or mLn.DandyHubStop==TQT.stop
end
local function VdO(Jc8)
if type(Jc8)~="string"or#Jc8>32768 then return nil end
local cE2,Iby=pcall(lFu.JSONDecode,lFu,Jc8)
if not cE2 or type(Iby)~="table"then return nil end
if(Iby.Version~=nil and Iby.Version~=1)or(Iby.version~=nil and Iby.version~=1)then
return nil,true
end
local XOM,BUO=YVt(Iby)
if XOM then return Iby,nil,BUO end
return nil
end
local function D4R(z0H)
if type(isfile)=="function"then
local ETw,hqg=pcall(isfile,z0H)
if ETw and type(hqg)=="boolean"then return not hqg end
end
if type(listfiles)=="function"then
for Fg8,uVQ in ipairs({".",""})do
local HM5,xdj,apC=PKQ.listFolder(uVQ)
if apC then return false end
if HM5 then
for Nc0,czf in ipairs(xdj)do
local O4j=type(czf)=="string"and czf:match("([^/\\]+)$")
if O4j and O4j:lower()==z0H:lower()then return false end
end
return true
end
end
end
return false
end
local function fcE(OZm)
if type(readfile)~="function"then return nil,nil,true end
local Ydn,drf=pcall(readfile,OZm)
if not Ydn or type(drf)~="string"then return nil,nil,not D4R(OZm)end
if#drf>32768 then return nil,nil,true end
local lwG,Csa,bCh=VdO(drf)
return lwG,drf,Csa,bCh
end
local xkU,U1R,wTN,xwW=fcE(emS)
local cEM,VG1,UW4,Z3y
if not xkU or xwW then
local Ay5,RxY
Ay5,cEM,VG1,RxY=fcE(F39)


if not xkU or(Ay5 and not RxY)then xkU=Ay5;UW4=Ay5~=nil;xwW=RxY end
if wTN or VG1 then Z3y="protected"
elseif xwW or(not xkU and(U1R or cEM))then Z3y="damaged"end
end
local function uOe(mwJ,y6x)
if not p3R()or not pcall(writefile,mwJ,y6x)then return false end
local teE,Mzs=pcall(readfile,mwJ)
return teE and Mzs==y6x and p3R()
end
local function wLy(Tmb)
if not p3R()or type(writefile)~="function"or type(readfile)~="function"then return false end
local dpw=lFu:JSONEncode(Tmb)
if not VdO(dpw)then return false end
local lgM,Sz0,J30,pDb=fcE(emS)
if pDb then


local Zps,kn9,fol=fcE(F39)
if fol or VG1 or(kn9~=cEM and kn9~=Sz0)then return false end
if kn9 and kn9~=Sz0 then lgM=nil end
end
if J30 or Sz0~=U1R then return false end
if Sz0==dpw then return true end
if not lgM then


local Vti,wzb,U5O=fcE(F39)
if VG1 or U5O or wzb~=cEM then return false end
local qbk,GFa,q8Z=fcE(emS)
if GFa~=Sz0 or q8Z then return false end
end
if lgM then
local Kiu,LAn,xfS=fcE(F39)
if xfS or(LAn~=Sz0 and not uOe(F39,Sz0))then return false end

local tKy,GvS,tS4=fcE(emS)
if tS4 or GvS~=Sz0 then return false end
end
if uOe(emS,dpw)then U1R=dpw;return true end
if not p3R()then return false end


local lMV,jOh,olj=fcE(emS)
if lMV and jOh==dpw then U1R=dpw;return true end
if not lMV and not olj then
if not lgM or not uOe(emS,Sz0)then U1R=jOh end
end
return false
end


local vPq,U1d=false,nil
return xkU,function(ofl)
U1d=ofl
if vPq then return true,"queued"end
vPq=true
TQT.writers=(TQT.writers or 0)+1
local Alk,nqQ
repeat
local GIX=U1d
U1d=nil
Alk,nqQ=pcall(wLy,GIX)
until not U1d
vPq=false
PKQ.writerDone()
return Alk and nqQ
end,UW4,Z3y
end



function PKQ.writerDone()
TQT.writers-=1
if TQT.draining and TQT.writers==0 then
if mLn.DandyHubStop==TQT.stop then mLn.DandyHubStop=nil end
if TQT.owner then TQT.owner:Destroy()end
end
end
do
local PBl="VeesController_Desk.json"
local eY4={
Scale=100,X=0,Y=0,Density="Standard",Sidebar="Labels",Typeface="Builder",
Text=100,Motion="Full",Speed=100,Rounding="Soft",Outline="Fine",Shadow=25,
Transparency=0,Alerts="All",Position="Bottom right",Duration=4,Width=320,
Stack=3,Blur=0,Chime=0,Hints=true,Trivia=true,Route=true,Contrast=true,
}
local MM4={
Scale={75,160},X={-1000,1000},Y={-1000,1000},Speed={50,175},Text={90,120},
Transparency={0,35},Shadow={0,70},Duration={2,12},Width={260,420},Stack={1,4},Blur={0,16},Chime={0,100},
}
local LTT={
Density={"Compact","Standard","Comfortable"},Sidebar={"Labels","Icons"},
Typeface={"Builder","Gotham","Source Sans"},Motion={"Full","Reduced","Off"},
Rounding={"Square","Soft","Round"},Outline={"None","Fine","Bold"},
Alerts={"All","Threats","Quiet"},Position={"Bottom right","Bottom left","Top right","Top left"},
}
PKQ.defaults,PKQ.options,PKQ.limits=eY4,LTT,MM4
PKQ.steps={}
PKQ.hintNames=oIa()
local function HgF(kWD,X1j,Hp1)
local a4o=table.clone(X1j and PKQ.values or eY4)
local aWm=false
if type(kWD)~="table"then return a4o,{}end
for muN,OnV in pairs(eY4)do
local uQ3=kWD[muN]
if uQ3==nil then continue end
if type(uQ3)~=type(OnV)then aWm=true;continue end
local hsd=MM4[muN]
if hsd then
if uQ3==uQ3 and math.abs(uQ3)<math.huge then
a4o[muN]=math.clamp(math.round(uQ3),hsd[1],hsd[2])
if a4o[muN]~=uQ3 then aWm=true end
else aWm=true end
elseif not LTT[muN]or table.find(LTT[muN],uQ3)then a4o[muN]=uQ3
else aWm=true end
end
local Fax={}
local oLN=kWD.Favorites
if type(oLN)=="table"then
local s8X,d8Y=true,0
for e5R,pG3 in pairs(oLN)do
d8Y+=1
if d8Y>96 or type(e5R)~="number"or e5R<1 or e5R>96 or e5R%1~=0 then s8X=false;break end
if type(pG3)=="string"and#pG3<=48 and pG3:match("^[%w_]+$")and(Hp1 or#PKQ.index==0 or PKQ.known[pG3])then Fax[pG3]=true
else s8X=false end
end
for Kqa=1,d8Y do if oLN[Kqa]==nil then s8X=false;break end end
if not s8X then
aWm=true
if X1j then Fax=table.clone(PKQ.favorites)end
end
else
if X1j then Fax=table.clone(PKQ.favorites)end
if oLN~=nil then aWm=true end
end
return a4o,Fax,aWm
end
PKQ.validatePreferences=HgF
function PKQ.validSettings(fV5)
return type(fV5)=="table"and fV5.Version==1 and(fV5.version==nil or fV5.version==1)
and type(fV5.Scale)=="number"and math.abs(fV5.Scale)<math.huge
end
local qrB,mpm=PKQ.settingsFile(PBl,function(jlQ)
if not PKQ.validSettings(jlQ)then return false end


local aXh,yhu,sM5=HgF(jlQ,false,true)
return true,sM5
end)
PKQ.values,PKQ.favorites=HgF(qrB,false,true)
function TQT.snapshotPreferences()
local K4u=table.clone(PKQ.values)
K4u.Version,K4u.Favorites=1,{}
for vP2 in pairs(PKQ.favorites)do
if PKQ.known[vP2]or#PKQ.index==0 then table.insert(K4u.Favorites,vP2)end
end
table.sort(K4u.Favorites)
return K4u
end
local uyc,ag1,iZO=false,nil,false
local function znc()
if not uyc then return end
uyc=false
local j52=mpm(TQT.snapshotPreferences())
if j52 then iZO=false end
if not j52 and NAV and not iZO then
iZO=true
qgB("Interface","Changes apply to this session. Local saving is unavailable.")
end
end
function PKQ.save()
uyc=true
PKQ.queueSave()
end
function PKQ.queueSave()
if ag1 then return end
ag1=task.delay(0.35,function()
ag1=nil
if NAV then TQT.flushDesk()end
end)
end
function TQT.flushDesk()
if PKQ.flushControls then PKQ.flushControls()end
if PKQ.manual then PKQ.manual.flushPrefs()end
znc()
if PKQ.savePalette then PKQ.savePalette()end
end
function TQT.stopDesk(xGP)
if PKQ.clearBlur then PKQ.clearBlur()end
if ag1 then pcall(task.cancel,ag1);ag1=nil end
if not xGP then TQT.flushDesk()end
if PKQ.stopAlerts then PKQ.stopAlerts()end
if PKQ.stopMotion then PKQ.stopMotion()end
end
function TQT.restorePreferences(R9d,oYe)
if not PKQ.validSettings(R9d)then return false end
local PKR
PKQ.values,PKQ.favorites,PKR=HgF(R9d,oYe)
PKQ.apply()
PKQ.save()
return true,PKR
end
function TQT.resetPreferences()
PKQ.values,PKQ.favorites=HgF(nil)
PKQ.apply()
PKQ.save()
end
end

local BAh={caps=oIa(),bindings=oIa(),name="Studio",fixed=false}
do
BAh.roles={"Ink","Window","Cards","Rows","Text","Muted text","Accent","Coral","Gold","Blue","Lilac","Pink",
"Header","Subtitle","Farm panel","Halftone","Sparkles","Cue"}
BAh.order={"Studio","Original","Christmas","Halloween","Easter","Inverse","Midnight","Paper Scraps","Contrast","Signal","Custom"}
local IvH={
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
BAh.presets={}
for OW3,nqD in pairs(IvH)do
BAh.presets[OW3]=nqD:split(" ")
end
local RRk={}
for ydr,Rxq in ipairs(BAh.presets.Christmas)do RRk[Rxq]=ydr end
local function gJ9(wZh)
return type(wZh)=="string"and wZh:match("^%x%x%x%x%x%x$")
end
function BAh.validSnapshot(NUm)
if type(NUm)~="table"or not BAh.presets[NUm.name]then return false end
if(NUm.Version~=nil and NUm.Version~=1)or(NUm.version~=nil and NUm.version~=1)then return false end
if NUm.edited~=nil and type(NUm.edited)~="boolean"then return false end
if NUm.custom==nil then return not NUm.edited end
if NUm.base~=nil and not BAh.presets[NUm.base]then return false end
if type(NUm.custom)~="table"or#NUm.custom~=#BAh.roles then return false end
for V7Y in pairs(NUm.custom)do
if type(V7Y)~="number"or V7Y<1 or V7Y>#BAh.roles or V7Y%1~=0 then return false end
end
for H6p=1,#BAh.roles do if not gJ9(NUm.custom[H6p])then return false end end
return true
end
local function Q9o(hQN)
if not BAh.validSnapshot(hQN)then return false end
if hQN.custom~=nil then
local RD1={}
for fYD=1,#BAh.roles do RD1[fYD]=hQN.custom[fYD]:upper()end
BAh.custom=RD1
BAh.base=BAh.presets[hQN.base]and hQN.base or hQN.name
else

BAh.custom,BAh.base=nil,nil
end
BAh.name,BAh.edited=hQN.name,hQN.custom~=nil and hQN.edited~=false
return true
end
function BAh.snapshot()
return{name=BAh.name,base=BAh.base,edited=BAh.edited==true,custom=BAh.custom and table.clone(BAh.custom)or nil}
end
local F4E="VeesController_Theme.json"
local U7E,NvG=PKQ.settingsFile(F4E,BAh.validSnapshot)
Q9o(U7E)
function BAh.save()
local yII=NvG(BAh.snapshot())
if yII then BAh.warned=false end
if not yII and NAV and not BAh.warned then
BAh.warned=true
qgB("Themes","Theme applied for this session only.")
end
return yII
end
function BAh.colors()
return BAh.edited and BAh.custom or BAh.presets[BAh.name]
end
function BAh.rebuild()
local Riy={}
for OeU,v5g in ipairs(BAh.colors())do Riy[OeU]=nFE(v5g)end
BAh.values=Riy
end
BAh.rebuild()


local B4h,IyE=nFE("FFFFFF"),nFE("000000")
local tZM={}
local function Hr9(M31)
if tZM[M31]then return tZM[M31]end
local function ln0(cLF)
return cLF<=0.04045 and cLF/12.92 or((cLF+0.055)/1.055)^2.4
end
local XwD=0.2126*ln0(M31.R)+0.7152*ln0(M31.G)+0.0722*ln0(M31.B)+0.05
tZM[M31]=XwD
return XwD
end
local function vwx(r1L,Mnu,xcT)
local rVg,OV3=Hr9(r1L),Hr9(Mnu)
if math.max(rVg,OV3)>=math.min(rVg,OV3)*xcT then return r1L end
return OV3>0.229 and IyE or B4h
end
local function rze(SHP)
local RKc=SHP
while RKc and RKc~=SsZ do
if PKQ.virtual[RKc]or(RKc.BackgroundTransparency and RKc.BackgroundTransparency<0.9)then
local JUV=BAh.bindings[RKc]
local lMF=JUV and JUV.BackgroundColor3
return lMF and BAh.values[lMF]or RKc.BackgroundColor3,lMF
end
RKc=RKc.Parent
end
return nil
end
function BAh.protect(nEC,X3o,jFC)
if not PKQ.values.Contrast then return jFC end
local qwJ=X3o=="TextColor3"or X3o=="PlaceholderColor3"
local syh=PKQ.symbols[nEC]
if not qwJ and X3o~="ScrollBarImageColor3"and not syh then return jFC end
local cjn=rze(syh or nEC)
if not cjn then return jFC end
if syh and PKQ.symbols[syh]then
local DWq=rze(PKQ.symbols[syh])
if DWq then cjn=vwx(cjn,DWq,3)end
end
return vwx(jFC,cjn,qwJ and 4.5 or 3)
end


local uYb,kZa=nil,oIa()
local function ufn(LSf,sX9,VRd)
for vOh,mQc in pairs(sX9)do if mQc==VRd then return true end end
if not PKQ.values.Contrast then return false end
local g1I=PKQ.symbols[LSf]
if not g1I and not sX9.TextColor3 and not sX9.PlaceholderColor3 and not sX9.ScrollBarImageColor3 then return false end
local N1k,YLx=rze(g1I or LSf)
if YLx==VRd then return true end
if g1I and PKQ.symbols[g1I]then
local LmS,g3K=rze(PKQ.symbols[g1I])
return g3K==VRd
end
return false
end
local function cxB(NG9)
if not NG9 then uYb=nil;table.clear(kZa);return BAh.bindings end
if uYb~=NG9 then
table.clear(kZa)
for TVY,ofS in pairs(BAh.bindings)do
if TVY.Parent and ufn(TVY,ofS,NG9)then kZa[TVY]=ofS end
end
uYb=NG9
end
return kZa
end
function BAh.bind(hgv,uY6,lwC)
if BAh.fixed then return lwC end
local RxH=RRk[lwC:ToHex():upper()]
local YjJ=BAh.bindings[hgv]
if RxH and not YjJ then YjJ={};BAh.bindings[hgv]=YjJ end
if YjJ and YjJ[uY6]~=RxH then YjJ[uY6]=RxH;uYb=nil end
return BAh.values[RxH]or lwC
end
function BAh.set(uFw,FTq,mNz)
uFw[FTq]=BAh.protect(uFw,FTq,BAh.bind(uFw,FTq,mNz))
end
function BAh.refresh(pj0,T88)
for c3Q,NVf in pairs(T88)do
local Upz=BAh.protect(pj0,c3Q,BAh.values[NVf])
if pj0[c3Q]~=Upz then pj0[c3Q]=Upz end
end
end
function BAh.apply(tD7)
table.clear(tZM)
if tD7 then BAh.values[tD7]=nFE(BAh.custom[tD7])else BAh.rebuild()end
for Dgu,byb in pairs(cxB(tD7))do
if not Dgu.Parent or BAh.bindings[Dgu]~=byb then continue end
if BAh.headerParts and BAh.headerParts[Dgu]then
Dgu.BackgroundColor3=BAh.values[13]
else
BAh.refresh(Dgu,byb)
end
end
if not tD7 and BAh.decorate then BAh.decorate()end
if not tD7 then for UkS in pairs(BAh.caps)do UkS.Visible=BAh.name=="Christmas"end end
if BAh.redraw then BAh.redraw(tD7)end
end
function BAh.choose(Vy1)
if Vy1=="Custom"then
if not BAh.custom then BAh.custom=table.clone(BAh.presets[BAh.name]);BAh.base=BAh.name end
BAh.name=BAh.base
BAh.edited=true
elseif BAh.presets[Vy1]then
BAh.name,BAh.edited=Vy1,false
else return end
BAh.apply()
end
function BAh.edit(fhC,ShZ)
if not gJ9(ShZ)or not BAh.roles[fhC]then return false end
if not BAh.edited then BAh.custom=table.clone(BAh.presets[BAh.name]);BAh.base=BAh.name end
BAh.edited=true
BAh.custom[fhC]=ShZ:upper()
BAh.apply(fhC)
return true
end
function BAh.load(nri,nvG)
if Q9o(nri.vee_theme)then BAh.apply()
elseif gJ9(nri.vee_accent)then BAh.edit(7,nri.vee_accent)
else return false end
if nvG then return true end
return BAh.save()
end
end

function PKQ.type(qYg,ohm)
local eot=PKQ.values
qYg.Font=({Gotham=Enum.Font.GothamMedium,["Source Sans"]=Enum.Font.SourceSansSemibold})[eot.Typeface]or CxR
qYg.TextSize=math.round(ohm*eot.Text/100)
local BOC=PKQ.fit[qYg]
if BOC then BOC.MaxTextSize=math.max(BOC.MinTextSize,qYg.TextSize)end
end
function PKQ.fitLabel(nth,k78)
if PKQ.fit[nth]then return end
nth.TextScaled=true
local qYF=Instance.new("UITextSizeConstraint")
qYF.MinTextSize,qYF.MaxTextSize,qYF.Parent=k78 or 11,nth.TextSize,nth
PKQ.fit[nth]=qYF
end
function PKQ.stylePart(QUL,NWW,WSi)
local eVD=PKQ.values
if WSi=="UICorner"then
QUL.CornerRadius=UDim.new(0,eVD.Rounding=="Square"and 2 or(eVD.Rounding=="Round"and NWW or math.min(9,NWW)))
else
QUL.Thickness=eVD.Outline=="Bold"and NWW or 1
QUL.Enabled=eVD.Outline~="None"
end
end
function PKQ.observe(Rvp,TC4,oYm)
if BAh.fixed then return end
if TC4=="TextLabel"and oYm.Font==CxR then
PKQ.text[Rvp]=oYm.TextSize
if oYm.Size.X and oYm.Size.X.Offset>0 and(oYm.Text=="Paper Scraps"
or oYm.Text=="Advanced"or oYm.Text=="Simple"or oYm.Text=="Name"
or oYm.Text=="Ribbon Spool"or oYm.Text=="Shop after teammate buys"
or oYm.Text=="Speedy Shoes"or oYm.Text=="Tape supplies"or oYm.Text=="Machine avoid range"
or oYm.Text:find("Pickup ·",1,true)or oYm.Text:find("Community",1,true)
or oYm.Text:find("both +",1,true))then
PKQ.fitLabel(Rvp)
end
PKQ.type(Rvp,oYm.TextSize)
elseif TC4=="UICorner"and oYm.CornerRadius.Offset>=6 and Rvp.Parent.Size.X.Offset>=32 and Rvp.Parent.Size.Y.Offset>=28 then
PKQ.corners[Rvp]=oYm.CornerRadius.Offset
PKQ.stylePart(Rvp,oYm.CornerRadius.Offset,TC4)
elseif TC4=="UIStroke"and Rvp.Parent.Size.X.Offset>=32 and Rvp.Parent.Size.Y.Offset>=28 then
PKQ.borders[Rvp]=oYm.Thickness
PKQ.stylePart(Rvp,oYm.Thickness,TC4)
end
end
local function Ugm(tDQ,b4v,cIx)
local FO7=Instance.new(tDQ)
for tYk,oT7 in pairs(cIx)do
if typeof(oT7)=="Color3"then oT7=BAh.bind(FO7,tYk,oT7)end
FO7[tYk]=oT7
end
FO7.Parent=b4v
PKQ.observe(FO7,tDQ,cIx)
if not BAh.fixed and cIx.TextColor3 then
FO7.TextColor3=BAh.protect(FO7,"TextColor3",FO7.TextColor3)
end
if not BAh.fixed and cIx.ScrollBarImageColor3 then
FO7.ScrollBarImageColor3=BAh.protect(FO7,"ScrollBarImageColor3",FO7.ScrollBarImageColor3)
end
return FO7
end
local function kep(snz,tTZ,Bqu,jbQ)
if tTZ>0 then Ugm("UICorner",snz,{CornerRadius=UDim.new(0,tTZ)})end
if Bqu and Bqu>0 then
Ugm("UIStroke",snz,{Color=jbQ or ika,Thickness=Bqu,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
return snz
end
local function l7f(Q6i,SKN,KZ8,MGl,aY2,ET0,Yur,P10,AMe)
local QG9={Position=UDim2.fromOffset(SKN,KZ8),Size=UDim2.fromOffset(MGl,aY2),
BorderSizePixel=0,BackgroundTransparency=ET0 and 0 or 1,BackgroundColor3=ET0 or ika}
if AMe=="TextButton"then QG9.Text="";QG9.AutoButtonColor=false end
return kep(Ugm(AMe or"Frame",Q6i,QG9),Yur or 0,P10)
end
local function CpR(Vpl,vnH,k8b,DEi,cqG,cuZ,wXf,l8H,PFM,TPc)
return Ugm("TextLabel",Vpl,{Position=UDim2.fromOffset(k8b,DEi),Size=UDim2.fromOffset(cqG,cuZ),
BackgroundTransparency=1,Text=vnH,Font=PFM or CxR,TextSize=wXf,
TextColor3=l8H or zjV,TextXAlignment=TPc or Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BorderSizePixel=0})
end


local function w3s(Ain,gCm,m5a,wUu,yqF,xE0,iIT)
local cm8=l7f(Ain,m5a,wUu,yqF,yqF)
if iIT then

PKQ.virtual[cm8]=true
BAh.set(cm8,"BackgroundColor3",iIT)
end
local c1H,E5F=yqF/24,xE0 or zjV
local cdQ=math.max(1.5,2.2*c1H)
local function jY9(qCI,KmD)
if BAh.fixed or not qCI then return end
PKQ.symbols[qCI]=iIT and cm8 or Ain
qCI[KmD]=BAh.protect(qCI,KmD,qCI[KmD])
end
local function fhx(...)
local hmb,bsa=...
for EKe=3,select("#",...),2 do
local BMU,jEs=select(EKe,...)
local KnL,LRe=(BMU-hmb)*c1H,(jEs-bsa)*c1H
local LYc=math.sqrt(KnL*KnL+LRe*LRe)+cdQ*0.85
local Lma=l7f(cm8,((hmb+BMU)*c1H-LYc)/2,((bsa+jEs)*c1H-cdQ)/2,LYc,cdQ,E5F,cdQ/2)
jY9(Lma,"BackgroundColor3")
Lma.Rotation=math.deg(math.atan2(LRe,KnL))
hmb,bsa=BMU,jEs
end
end
local function n32(WRf,cow,kvo,apV,l2b,zdk)
local bXY=l7f(cm8,WRf*c1H,cow*c1H,kvo*c1H,apV*c1H,zdk and E5F or nil)
kep(bXY,l2b*c1H,not zdk and cdQ or nil,E5F)
if zdk then jY9(bXY,"BackgroundColor3")
elseif bXY.FindFirstChildOfClass then jY9(bXY:FindFirstChildOfClass("UIStroke"),"Color")end
end
local function eVO(LEq,Qv0,c7F)n32(LEq-c7F,Qv0-c7F,2*c7F,2*c7F,c7F,true)end
local function tLo(s94,kcv,quP)
fhx(s94-quP,kcv,s94+quP,kcv)
fhx(s94,kcv-quP,s94,kcv+quP)
end
local function lAs(U8c)
if U8c=="tv"then
n32(3,7,18,14,3)
fhx(8,3,12,7,16,3)
fhx(9,12,9,15)fhx(15,12,15,15)
elseif U8c=="offset-arrows"then
fhx(3,8,20,8)fhx(15,3,20,8,15,13)
fhx(21,16,4,16)fhx(9,11,4,16,9,21)
elseif U8c=="search"then
n32(3,3,13,13,7)
fhx(14,14,21,21)
elseif U8c=="minus"then
fhx(4,12,20,12)
elseif U8c=="chevron-right"then
fhx(9,5,16,12,9,19)
elseif U8c=="sliders-horizontal"then
fhx(3,7,21,7)fhx(3,17,21,17)
eVO(8,7,3)eVO(16,17,3)
elseif U8c=="zap"then
fhx(14,2,4,14,11,14,10,22,20,10,13,10,14,2)
elseif U8c=="eye"then
fhx(2,12,6,7,12,5,18,7,22,12,18,17,12,19,6,17,2,12)
eVO(12,12,3)
elseif U8c=="gem"then
fhx(6,3,18,3,22,9,12,21,2,9,6,3)
fhx(2,9,22,9)fhx(10,3,8,9,12,21,16,9,14,3)
elseif U8c=="ghost"then
fhx(4,20,4,10,6,5,10,3,14,3,18,5,20,10,20,20,16,17,12,21,8,17,4,20)
eVO(9,10,1.5)eVO(15,10,1.5)
elseif U8c=="paint-roller"then
n32(3,3,15,7,2)
fhx(18,6.5,21,6.5,21,12,11,14,11,16)
n32(9,16,4,6,1)
elseif U8c=="settings"then
n32(5,5,14,14,7)eVO(12,12,2.8)
for qkN=0,7 do
local gme=qkN*math.pi/4
local Szi,VzQ=math.cos(gme),math.sin(gme)
fhx(12+Szi*7,12+VzQ*7,12+Szi*9.5,12+VzQ*9.5)
end
elseif U8c=="snow"then
for Fuo=0,5 do
local lXt=Fuo*math.pi/3
local C0K,d24=math.cos(lXt),math.sin(lXt)
fhx(12,12,12+10*C0K,12+10*d24)
for RYe,vF0 in ipairs({-1,1})do
fhx(12+6*C0K,12+6*d24,12+8*C0K+vF0*2*d24,12+8*d24-vF0*2*C0K)
end
end
elseif U8c=="heart"then
fhx(12,21,3,12,3,7,6,4,9,4,12,7,15,4,18,4,21,7,21,12,12,21)
elseif U8c=="egg"then
fhx(12,2,8,4,5,10,5,16,8,20,12,21,16,20,19,16,19,10,16,4,12,2)
fhx(5,12,9,10,12,13,15,10,19,12)
elseif U8c=="moon"then
fhx(18,19,12,21,6,18,3,12,5,6,11,3,10,9,13,14,21,15,18,19)
tLo(18,6,2.5)
elseif U8c=="sparkles"or U8c=="sparkle"then
fhx(10,4,12,10,18,12,12,14,10,20,8,14,2,12,8,10,10,4)
if U8c=="sparkles"then tLo(19,5,2)end
elseif U8c=="play"then
fhx(6,4,20,12,6,20,6,4)
elseif U8c=="square"then
n32(5,5,14,14,2,true)
elseif U8c=="list-checks"then
for jpV,fcg in ipairs({7,17})do fhx(3,fcg,5,fcg+2,9,fcg-2)fhx(13,fcg,21,fcg)end
elseif U8c=="radio"then
eVO(12,12,3)
fhx(6,5,3,9,3,15,6,19)fhx(18,5,21,9,21,15,18,19)
elseif U8c=="layers"then
fhx(3,8,12,3,21,8,12,13,3,8)fhx(3,15,12,20,21,15)
elseif U8c=="cpu"then
n32(5,5,14,14,2)n32(9,9,6,6,1,true)
for TDp,cE5 in ipairs({9,15})do fhx(cE5,3,cE5,5)fhx(cE5,19,cE5,21)fhx(3,cE5,5,cE5)fhx(19,cE5,21,cE5)end
elseif U8c=="battery-charging"then
n32(2,6,17,12,2)fhx(22,10,22,14)
n32(5,9,7,6,1,true)
elseif U8c=="shield"then
fhx(12,3,20,6,19,15,16,19,12,21,8,19,5,15,4,6,12,3)
fhx(9,12,11,14,15,10)
elseif U8c=="bell"then
fhx(4,17,6,13,6,9,8,5,12,4,16,5,18,9,18,13,20,17,4,17)
fhx(10,20,14,20)
elseif U8c=="palette"then
fhx(12,21,6,19,3,14,4,8,8,4,14,3,19,6,21,11,19,14,14,14,15,19,12,21)
eVO(8,12,1.5)eVO(11,8,1.5)eVO(16,9,1.5)
elseif U8c=="mic"then
n32(9,3,6,11,3,true)
fhx(5,11,6,15,9,17,15,17,18,15,19,11)
fhx(12,17,12,21)fhx(9,21,15,21)
elseif U8c=="radar"then
n32(3,3,18,18,9)fhx(12,12,18,6)eVO(12,12,2)eVO(8,9,1.4)
elseif U8c=="book-open"then
n32(3,5,18,14,2)fhx(12,5,12,20)
elseif U8c=="keyboard"then
n32(2,5,20,14,2)fhx(8,15,16,15)
for j4q=6,18,4 do eVO(j4q,10,1.3)end
elseif U8c=="save"then
fhx(4,4,16,4,20,8,20,20,4,20,4,4)
fhx(8,20,8,13,16,13,16,20)fhx(9,4,9,8,14,8,14,4)
end
end
local function jr5(hSH)
if cm8.Name==hSH then return end
cm8:ClearAllChildren()
cm8.Name=hSH
lAs(hSH)
end
jr5(gCm)
return cm8,jr5
end
local eeh=game:GetService("GuiService")
PKQ.selectionService=eeh
function PKQ.reduced()
return eeh.ReducedMotionEnabled or PKQ.values.Motion~="Full"
end
local llE=setmetatable({},{__mode="k"})
local function mtQ(t7U,FJu,Rhm,xDx,aXs,x64)
for yHv,ucG in pairs(Rhm)do
if not x64 and typeof(ucG)=="Color3"then Rhm[yHv]=BAh.protect(t7U,yHv,BAh.bind(t7U,yHv,ucG))end
end
local CQ4=llE[t7U]
if CQ4 then
llE[t7U]=nil
CQ4.tween:Cancel()
end
if eeh.ReducedMotionEnabled or PKQ.values.Motion=="Off"or FJu==0 then
for XpD,DVt in pairs(Rhm)do t7U[XpD]=DVt end
if xDx then xDx()end
return
end
if PKQ.values.Motion=="Reduced"then
for SKU,D7M in pairs(Rhm)do
if SKU=="Position"or SKU=="Size"or SKU=="Value"or SKU=="Rotation"or SKU=="AnchorPoint"then
t7U[SKU]=D7M
Rhm[SKU]=nil
end
end
if not next(Rhm)then
if xDx then xDx()end
return
end
FJu=math.min(FJu,0.09)
end
FJu*=100/PKQ.values.Speed
local FAe=TweenInfo.new(FJu,Enum.EasingStyle.Cubic,aXs or Enum.EasingDirection.Out)
local zLP=iR1:Create(t7U,FAe,Rhm)
llE[t7U]={tween=zLP,goals=Rhm,finished=xDx}
zLP.Completed:Once(function(kL4)
if not llE[t7U]or llE[t7U].tween~=zLP then return end
llE[t7U]=nil
if BAh.bindings[t7U]and t7U.Parent then BAh.refresh(t7U,BAh.bindings[t7U])end
if NAV and xDx and kL4==Enum.PlaybackState.Completed then xDx()end
end)
zLP:Play()
end



function PKQ.stopMotion(IHJ)
local wGz=IHJ and table.clone(llE)or llE
for gAH,PMS in pairs(wGz)do
if llE[gAH]~=PMS then continue end
llE[gAH]=nil
PMS.tween:Cancel()
if IHJ and NAV and gAH.Parent then
for Zqz,dch in pairs(PMS.goals)do gAH[Zqz]=dch end
if BAh.bindings[gAH]then BAh.refresh(gAH,BAh.bindings[gAH])end
if PMS.finished then PMS.finished()end
end
end
end


do
local D1y,jqL={},0
local function wCg(ghy)
local qqH=Ugm("Frame",SsZ,{Name="ButtonFeedback",BorderSizePixel=0,
Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2})
local z35=Ugm("UICorner",qqH,{CornerRadius=UDim.new(0,0)})
local smC={frame=qqH,corner=z35,stamp=0}
D1y[ghy]=smC
return smC
end


function PKQ.releaseFeedback(dNM)
for z0q,UrO in pairs(llE)do
if z0q:IsDescendantOf(dNM)then
llE[z0q]=nil
UrO.tween:Cancel()
end
end
for t1A,CGf in ipairs(D1y)do
local aob=CGf.frame
if aob:IsDescendantOf(dNM)then
aob.Visible=false
aob.Parent=SsZ
CGf.down=false
end
end
end
function PKQ.prepareFeedback()
for Rpl=1,4 do wCg(Rpl)end
end
function PKQ.feedback(mSA,NIY,vo1)
local g6e,UWL,ozt=nil,math.huge,1
for NBi,P9t in ipairs(D1y)do
if P9t.frame.Parent==mSA then g6e=P9t;break end
local GA7=not P9t.frame.Visible and 0 or P9t.stamp+(P9t.down and jqL or 0)
if GA7<UWL then UWL,ozt=GA7,NBi end
end
if not g6e and not(NIY or vo1)then return end
local GH1=g6e or D1y[ozt]
if not GH1 or not GH1.frame.Parent then GH1=wCg(ozt)end
local HYQ=GH1.frame
jqL+=1
GH1.stamp,GH1.down=jqL,NIY
if NIY or vo1 then
if not g6e then HYQ.BackgroundTransparency=1 end
local vXO=mSA:FindFirstChildOfClass("UICorner")
GH1.corner.CornerRadius=vXO and vXO.CornerRadius or UDim.new(0,0)
HYQ.BackgroundColor3=BAh.protect(mSA,"TextColor3",BAh.values[5])
HYQ.Parent=mSA
HYQ.Visible=true
mtQ(HYQ,NIY and 0.06 or 0.12,{BackgroundTransparency=NIY and 0.8 or 0.91})
else
mtQ(HYQ,0.12,{BackgroundTransparency=1},function()
if HYQ.Parent==mSA then
HYQ.Visible=false
HYQ.Parent=SsZ
end
end)
end
end
end
local function Z0n(Bw2,wJM,sGW)
local ShT=Bw2.Position
Bw2:GetPropertyChangedSignal("GuiState"):Connect(function()
local quG=Bw2.GuiState
local WxI,K57=quG==Enum.GuiState.Press,quG==Enum.GuiState.Hover
if PKQ.hint and PKQ.hintNames[Bw2]then PKQ.hint(Bw2,K57)end
PKQ.feedback(Bw2,WxI,K57)
if sGW then
local vqj=not PKQ.reduced()and(WxI and 2 or(K57 and-1 or 0))or 0
mtQ(Bw2,0.09,{Position=ShT+UDim2.fromOffset(0,vqj)})
end
end)
Bw2.Activated:Connect(function(...)
if PKQ.beforeClick then PKQ.beforeClick(Bw2)end
wJM(...)
end)
end

function BAh.glide(KUQ,Yg0,Q4x,f7I)
mtQ(KUQ,Yg0,Q4x,f7I,nil,true)
end
function BAh.symbol()
if BAh.edited then return"palette"end
return({Christmas="snow",Halloween="ghost",Easter="egg",Inverse="zap",
Midnight="moon",["Paper Scraps"]="heart"})[BAh.name]or"sparkles"
end
local function LOn(NgX,tPQ,Peb,Blm,TUE,BkT,cJT)
local Mew,tHt=Blm-tPQ,TUE-Peb
local DDN=math.sqrt(Mew*Mew+tHt*tHt)
local VEz=l7f(NgX,(tPQ+Blm-DDN)/2,(Peb+TUE-cJT)/2,DDN,cJT,BkT,cJT/2)
VEz.Rotation=math.deg(math.atan2(tHt,Mew))
end


do
local function DmP()
local oby="iVBORw0KGgoAAAANSUhEUgAAATYAAAD8CAYAAAD9uIjPAABWxUlEQVR4nO2dB2AURRuGv0tP6L1DEqqhS1GKNEEUFfwVQURRioBgA5EmvYMURVQUREBAFOxSRDpIL0oLLXQEQguQnrvb//32spfL5e6y1y/JPPoe727udndmZ76dmW0aEggEglyGCGwCgSDXIQKbQCDIdYjAJhAIch0isAkEglyHCGwCgSDXIQKbQCDIdYjAJhAIch0isAkEglyHCGwCgSDXIQKbQCDIdYjAJhAIch0isAkEglyHCGwCgSDXIQKbQCDIdYjAJhAIch0isAkEglyHCGwCdxACFYRiIYHA44jAJnAlWsgfMkUPmc8TCNyKCGwCV8DliAOYLYKhVEggcDtcIAUCZ5GgTFQILSxdToozL1/m0wKBWxAFTeAsWYIac/3pqfgkKr1mBD4zIcqcwO2IQiZwBu5+WixDSmBjzIJbEhQGCQRuw2KhFAhUsA9qBMlcQyArYxLATAMbN+lM/wbaQpsggcAtiMAmcISy0FVIZk3TN6lBkYqZWmamgY35+vwu+vDE73BGRNkTuA1RuAT2wmWGu6Ay9QuVp3XNB8Jl7nKaBzbG9O9AdEkFboMLqUBgD9yzlNHgv2tPT4Ez+FJrhsMZsBTYzL8DikJ3IYHApYjAJrAHHeQHyZgGr9iUB1RnozHISQh4FsvWu/+slr6/etD0b6ZeIHAJolAJ1BIHFYJkrnaYQv6ajOIzLnoNzT+3E45oWs1O9Hr4o3CWMeuSfgDNhAQCl5FRMgUC65yCqkEyB9sMo3KhheEyKLt2pKSXJLk8XZe7p7K1yN3URHror4lwRqx/WSBwAFGgBNlxGKoHyUyv9Ry9VukRuMyYtsJMu6jWMP0++BtqDgkELkEENoEtzkPhlE7X8g3ok7qd4bJiGqjUBDadJFG5tSPhjGgggcAliMIksMZtiM9ayrQpUU1a0binxfKSptdRhXWj4AyoCWxMRfwmFb9N5yIUTgKBC9BAAoE5fJ2asWx0LFNb+urhl43T5nxzYQ+NOP4rHNHLFRrR7DrPw6nDtKUHrK5DILAHVxaks1BlSGEe9DYkyFlIkJER1dvTu1VakS3KrhmJSGj42bknx1OYfxCcOmr9NYlupSbAyVyFykMCgVO4IrAFQ8mQLSpBlyCB71ISugEZWd/8LapXqBycbUxbXWq7oQoa/Gd20a4ryqQgj+OKQiRBaikK3YUEvsVv0LOQkUtPTaQgvwA423ABKuVEYGMi14+lRF0qnMy3UA9IIHAYLpfOwK2wClAm8gcEU/3C5WnHrRhMWcTZ9Qpchx7KtD/sCU777lygjru/hCOqlr8kbW85CM4+eOWmwRHwLIHAYZwtQMbW2s1nplOJP4bBGVAqx6bYk9R9/xK4LNyHCkEC79AL+hoyUjakkHTo8eEaWNWUW/sh6SSOjUT/Pj6SSoUUgLMf0+4sCCfDWVKBwCE0kKO8AnG3gQL9/OnyU5MyFc7/OkwhP03G4ldc2i8NPvpTxowMJkBjIYHnkKBMHGoznMqG2n+cMd3nysHMEaIfXKfW2z+BM2KprAgEqnCm8BgrR0z78ZQvIIi+vrCLPjxueOYWL5gfPmhOx13zad/di3BZ4Fe2pUAC97EE6gEZCdD405UOk+DsJ0GbQpX/HEcKzgQ2xjRIAg0kEDiEM4XHGNhMC7Rp4fzn8RFUOoRfL5kV0++ZkAJxgBO4lvLQZSgTSxq+Su1LRcE5RrU/x9N9bTIc0bx6XahzufpwjvPSvkXS1ptnlDJ5DKoNCQR2oxQie+HgkwSRv8aPrnaYDGfA/EmppkHPnFsp8VRrY8ZvTZgBDYMEzmM8ACkUCQyj6CdGwzmH6cHJ1n62B9NlAkfLpyCP42jBWQs9BdHM2v+jVyo2hsvAtHDWKVSONjR/C846fQ+toN+uHYXLQgnoFiSwnzgoy6DZqSfGUKHAUDjn2HDjJPU4sATOgKsCW5k1IxGJjbE4H5QICQR2oYEcwVjyLBVoLc6SlcfZMoXTT4ylgoHcyLMN3xTNN0eboYUCIYE6dkLNoEzMqfM8davQCM41mB68TqL1VxitQFew7eYZ6rpvEZxMEuSaBQvyFG4JbEzDzTOkK0l3jcu39j1zbHRPD0ENIIFlfoSehzIREVaMdrceAuc6UvRaqrQuoyurdt+qxTRoAmMZEgjU4mihyTawMWYF1OZ3zRkfvY6+OLcdLgsDoC8ggYGl0KtQJvh+zfNPjs/YUS6kLFrW+vSW9bBq7WhQ1TZwrsOsO1oGug4JBKpxJLA9BJ2AqERwfulo2w+tLoP/YHpFeYngAnS07Ug49ZieeTOjMnQOyqv8DD0HZSH2mWnGwOMOTA9Y9hys1HI6/ga12PYxnEw8VAASCFTDscde/oaaQsb3Sdriv+R79PCmaXAGnioVRd80zNLAsAlXUbMX7ppSBIqD8gr/QHWhLLg7oDEV1o6iNEkHh3GBwhVpTbM34VyPafAEjpRTQR7GkQJjrDl8mQdf7pEd82K20aST6+EMjKj+BL1bpTWcfZi+CckC+aEEKLdyH8rScuGnY/B+ML3LQw1Rf03S88Mj59Xr4o9JVfC6TJ/E4Y7WmoIIbAJncKTAGAObPQW74+75tO/ORTgDc+u8SF0qPAxnPxtio6nH/qVwWeBt48qfWwJcIJQM+UGZCMAB5dJTk1QFNH7C7V+xJ1OnnPwz7WzCzVDMMi6vdYlq9F3jnnDZwycM+MQBUzGsiLSv9VANrFsYevQXWnppL5zMKqgLJBCowpGCycFDxp7AxjTYPI2uJt2DMzCz9vP0SsVGcI5heguXBXJyC64adArKQsGAEDrdfixcViQoJj5WmhC9Ph6BLAQD8BwYs8XSW6fMwbIwHDASzoC9+95euGCajs8CniUQqMKRwsL1h7ugErpAdv++xoYJFJeWBGfA2eDGzD6zmWac/gvOItWh01BO4ANoBpQF0/Es7hLeS0ukT89tj190YXdAgjYlBLOdIrtAZdo1rFmwjLTpsXfs3vf2YrpO4Pb1CXIP9haWx6GNEHUoXVNa1OAVe38vU+XPsRSvTYUzMP6hp6lfZHM45/jo9EaadWYTnEU4aMyEfJFoqAaUhZoFS387qEqbLlNO/aU9Z9aNtIeSxfLfnjnq6ULdOj0cEBBgWISmImeJAVsHqu8uH6BBR36EM5BdEHQV/IIY7kanUwSKgwSCbLFYkG1wCuJuEm1r8R5VL1AKzjHCMV6TnD5ewwzCyYRhOKngCn64coje+ZeHZSwSA1WF5Janl7kGlYZcRkhwYOIb3RrpRr7dtkDpkgWRStvJNA1ujYpUSvu9af9AWCPmXVD8nb8H537M7kLYDrWEBIJssTewSZCMKy4tCF83RkrWpxm34ZUKjWhmnefhXMOxe/9R252fwlmlEXQA8jSFoQ+hIZBD+Pn56RvXq3D70/GdSjSsX5GwMzDXfgIjh2u1Wl0ArMyPj/aRmhWrbNwnZt1BCa0149/cDa9IjLMJHMHegmKsPSjg+HSeKn+Ok+K1KcbtaFWiKq1s3AvOdaSiZVgRLUQbpEJhkA5yJUFQR2g0VAvyg+ymVMkCt2d9+HThrh3r+wf4O7QIm5i22hjlIaFmQc1l+9wezLbBWE4EAlvYW1BcHtiYlts+lk7F3zBuC87QSThTZ5x2JW13zJWO3b9ma9k6qAp0gdTDy+MxsknQMxAHNLsJCQlM7P/KI7oRA9oUKFmiIHLbmN1u5cq1OKrwyGQ469x4ehp2vme2xxSzwOYP6SGBwCZcIe3BWLJdGdiYznsXSjtvxRi3x9ZlDa7gevJ9enhztt1p/mNNKBpSKAq9D/WDikF248/dyPqGbmSDehVRVXk13uWxzp9rd+47HwCbhWtPT0FBMe4aj/LBkZ/p28v74GQ4yk2DBAKb2FNa80MPIMofECSdbT/ent+qgs+88Rk4Bb4I9UoH2y0JV/Dj1cM08J8f4FxPae5Gjn6mcNdn6vn7u6Eb6UrQJeUIm2m/uvoA5ghmrbZM2ycQWMKeQtINWgFR7/Am0uSaHe35rWq+PLeTxkavgTPALQVuMbgLbrEdv39NP/Hk+oTtt84EYVYwZDeh3I189VE9upH5SxTPb2jr5TCi2nykiz4by909mTqFyqVtaP5WIKxXEYFNYC/2FJL9UEOIDj0+nF/VBuce/r51jl7YuwAuA2dbDhwgb6Y8oI9jtsQvv3QgIEmXGoLZdoNWl/7R+hXuzB3/XPGH61bgyIi5uQMO8v6VhnKCjOVid6v3pYh8xY3T3kAENoG92FNI+MyhfPT2xEAyP6qIH1lkinK2LjuSdWn0639HUmad2ay9lHTH4YtauRs5Z0zHwi8+UwfxzKFF5EgqN5sqnbt8x5jRzh5UnAWBjQubsj28P5MhgcAqSmFRAxcuGU8VdH48Dj8mx5QDbYZS+VC+CN3Qwjh67z/9xFPrE/6+FaP63khz0I1MGPBaE2nYm+hGFstnktK8C8bb8GkArV09hgO8FtlnnP5Lmn1ms1JWX4WWQQKBVZTCogZjdfdUYFPAERufzoNml65pg0p3PxnfqXj92uU5MmKuwBJ6vZ78w4fBGXiyVM20xQ1fcejA4SzJ+jS+mBtO5gxUDRIIrJIjAhtjb3ArW7rgLXQji3buUMfPz8+eZAoU1m6OpqdfXwRnwNG3xbsCs/0vdqjAJvYUEK8GNqbFtjl0Oj4WLoOw0KCEt3s2pQ/6tcpXrKjoRrqaUvXHp8Tejg+GlfHWvheBTWAPagsIf08PUYDGn650mATneXSSnsqZvNZPuvQRPgXuJvN4G1+w6/ngJgKbwB7UFpAy0H8QlQ4uSP+0HQHneTrt+kq7967h6vgeLzSQlsx5Se32C5xAwkkav0pD4Qy8GfmYduxDHeT94ClEYBPYg9oC8iz0G0SDq7ahodXawXke08ItWmuZ0ekw2O/vvhOXy348SK8OWgln4Gz7cZQ/IBjOM5g9oLQqdBYSCCyiNrDNh/pB9OMjfahZ8cpwnuWBNpmqmlzXJgJbZri7OKhPC5o9ho9B7iF/jQ9TEhJTg2FlPDneZnbb2xBoFiQQWEQDqeEMVAWiY+0+pOJB+eE8S+U/x1GCNgWO6NMJz9FbrzeDEygERQ6X0rQ6jf7iR6TiGmaH4QCqEOQXoL/01ET3NRNN0GJ8tXzG+OpBqCEkEFhEbRUwnmv8rwO/6s0jZTkTohtqm5L1x0k/Fe+qeezUIgn5k+1+VcbNru4fRWVLqb+EIzEplfJVNwYYmlarE71e6VE496LBfyav/tNBAZBAYJFsK0A6xsDmiifn2gvf41k7/X2i3BrhVokgM226zqeJd1rR8zErpTP/DtcULBCCudbR6yXyDzecEEg6M4UfKQ6XQczF2xR3P4ka8IXMZoyeuZ4mzd0EZ4DPkvPZcndjenADKAkCgWXUFg5jJPPkuIoCCjSvX97WnT8OkJo1ipC9IINhU9bQk5vDKQgBpvmpr1W1am/dTaASdccRY/59pcupPT/d4kkJdH216PoaW02eKBcoB/g0IsqAwCpqC4cEyXiiAJtjWqDNK6DAwPe//0t+M1OoXFBBGnBpjTR3yf80d+4loYUrUXj5olSjckkKDjbGISOPdJxL+/65TAf+eJca1Mlond27n0yFa42m6pEl6ORWQ8vOHCX4MYUCQ6VTT4xRW54cwrQcALeuS5CzUVs4vBbYDt69RE/v+gIOladAiD7u+MSszYc8zppN0fRMz0Vw6ggM8Kd1S3vT482rogRg9KrCEOLbznQXZuCvGSiBy9rB5C4CZ9HaY+AMfFq3i/7F8vXdtn9EYBOoRW3h8Fpg41e/SfiPuXFoDJUsXgBOwHuuVL3xFHs7HhOWyZ8/PyUmJkp8QzvAL7ISHORPKak6OOxkswCWXWBjerz3nf7bnw4Zg9m1p933GHER2ARqUVs4DJEFeDqwmRZmWxUsL1G+8SS6ev0eXAZLly6lV199FS57VqxYQd27d4fLjHn+qglsjPI9BXeVEdOyANSWXUEeRG3h8Epg+zxmuzTh5Dp5G8uULKD978CYrINEeYhTMbFUo3VGkClRogTFxsbCOU5UVJQUHR0t5zHTuF5F2vvb23AoHOkBK7vAxijfZSLCiqfsbv1+MKxLEYFNoBa1hcMrgc20IOsvziANxoPUEhAxTMofFqTBmBymcj61282Ujp3KeEUhX4fmSsqWLStdu5bxWsIXOtSWflx7VDN95NM0tH8ryo5LV+9SpSaGS3KYHxr3klqUqGpcniswLQ/ApcsW5C7UFg5jLfJWYFPTajAlX/WRlJaso4SzUygw0B9zci5BkcMpTauDI3r//fdp5syZcK4H43GUL18+uAzsyfcX+i2Vflp31Fim1D7KXS2m5QG4bsGCXIfawuHxwDb06M+09NI+OKLmDcNTdvw0MBhWNcXrjKXfSnWjZqfUXdPlq/DdAUrrLDk5mYKDM7Lh9u3b1Lp1a/3Ro0eNg/cKlSpVksfSmjZtiin7MG0ZL5/7Mr38XH04dfiHD8XJCsm4AFeVFz4hYXLnAWNch0BgjtrCYahZwFUFNTtMj87a8zPI31/tphoo23AirSryIr1zeS19+1t3iqpWCnNzFkVrj5Hu3kuSE85nNpWAU61aNenMmTOGCRXw7zgIFilSBFPqqF+/vvTPP//I6/j6oy7Uq2sjOHWYjrdVyVdCt7PVYKebzHy3S9m1I+FkkiF+qYtAYBG54KrAo4HNrBA71OIq32gifV/4RTi0+NJbbdydS07Wklanp/z5ginA3w+VHl/wQabO20wjZ6yDM3QRQ0NDqUePHvTtt99iTiZ436hKBQc4rVZLfirfuPXuu+/S3Llz4Yj2//EONaxTAS57Tpy+TjXbzoIzsPmxdyiqYBk4xzmfcIuabDUuczfUFBIILKKqQgCuPDKeCGxtts+VTjwwDGS/+WoT6fPJz8veHmo+PpN0l7R0KuU2prKneuUSdHjtIASQQEx5F8R1dEE/gCPasmULtWrVSg5KJuAbqvddFho3bizt3btX1e9feukl+v777+GIUmOmkdrxynYvfyVt3JnRqnS23Ly2fyn9GRsNJ/Mk9CckEFjEWPCygSuSjLMFVA2m3VBuaTFK90aZtsa0zzbTiOnr4BynbfOq0l8r+qrNG5ejpJXHyS5cuGAe1JyB96NxYcrYXXbgjCnhjCkcfpNN/puC8TZ0oQ3r4JU680jxiutGU6peCyfjBxkWLBBYgMubGoyFyJOBDRVa0l+codFhfCkgfBjVjSpD/6wfjL9kBWfj+KwcXAZRUVG0e/duKliwIKas8+DBA2rVqhUdOnQIUxnUjSqL9Q2C8xxvjfpZ+mzpLnm/cOBBHsC5D16HGky3Q3Vww2/4di2FeoXLS+ubDcxYkB0oZSIdh5YhyDuoLSDG0u/uwFb5z7GUoE2FI5o/9Xnq172JfJU9X22/YHpn6tPtEfwlM6ZnDpnjx4/LQc0ReJDe3z9zd+vIhsFUu0YZOPejtNZ4sL9YsWJw7sc072yhBLeDa96lhy08zsgSMRduUZUW0+EM7Gg5iKrmLwlnH3k4sPlB7SAu+HegNdB5SGADtQUkDZKv+nd3YDMtwMaWASqUcuQ3zgNxD5KpSM3RcAY2bNhA7dpxGXAe8wBXqECIFHd8otr8cogWnT+Xduw7L6+D163T6eA8g5rgxrdtvfbaa3D4vsl+yA4clB7g4FQAVoa7pHIiVXInNYGi/poEJ5MChUC5mXzQfYiDmi2GQxlHDYERteXrLlQYQqF0303O15LuU/3NhsAZGOCnTz033bhji9QaTXH3k+HQmvl3PJ04c4Me6/w5pgyoqZg9e/akxYsXky0CAwOlK1euaEqWLIkpjNlNm0YjRoyAM2BPhbYXpbXG41llypSB8xx8YW58fDycbZRWWz100w/b0U1X0paOHgdI477Njpbb5kin4mMNK8a5JWgLlFvhJxYoaVVLA+gQJEhHbQaug56E6PQTY6lgYAic6wlfP5qSdVo47KW171H9WuXgMgiuPJxS0zK3YjCwLV29etVqOjjg+fn5SbBWv2ONsWPH0rhx47K03qTLCG68RBey8td/qNvby+EywWuxe7sd5bvvvpPPgmaHEtykyzPxwZuYPfwtP5Pg9lL5BvRx3c5w2WPaigd+EC8utzEMmgZl4uWOzemzib2pYIEw0kt6OnvhOjV8djglJKbgr5m4CIWTQEYDqaEX9DVEw6s/Qe9VaQ3nekwLsLWWkVarp8BILgNEzZs3l3bs2KGBtcjIkSNp6lRDC9AZ0IKjcuXKGSs0Y237HMWkRTMf6g95BT4QZIeSD1UqFaMzO4bDqeOv7afpiVcWwBk40W40FQ0Kg7ONabkAhpXnLmKgSMiIdGkVIZLBWadmu8HouVyBM8KD08FQnkdtIakEXSBQICCYzrQfR65mx+2z9OKer+F4fEmTFBoSqLl3fGIIWluYk4ESACpWrEgXL16EswzfepSayvvZNZQuXVq6du0a6rQGUwZcGdyUdHmbgIAASktLg7ONkg/25kHJumNTbt5NDIaVQZcUn9a5nnyf6m0yfofHnQpBuYkbkGHcA3w55Q2p78vtDJmrgrQ0LQVVfRnOSBKU/dEil6M6A4EEyWRXGB2hzJoR3FaQt+f+iYlUMGo0VQ0vLp3ePkyex3BXBt+RKxV3D63BwVBNy0MlvCDjNvByef0M/+OKF8t8tXwP9RvxI5w8vpI5knsBPiBgrBHOOkoejB3UjsYNegJOPWZBPA3lyerKqm0YT/fTkuFkmkK7odzCDqg5JPPg+FLKny8Ezn404V3IhGlQpmZuXsNQOtXBFVwGBRGfrsW0u8GtAC78/n4a0l6YgTlEcxZsp8ETf4fD3xFcrKFUOHfC61fWUy2yhHRq61DDhINwWtPhhDm1LFfBabTF3bt3qWjRonD4LvaXPaSmaim4Ssb+fiO8qX5izWctBnTTcgF8Im9cRDNoJySTdGp5ljeF2QPvL7+IrnBG/CE+UOZJ7CkoxpLu6sC24PzfNPrEH3BENSqX1EVv+cBfqexKpVGmt27dSi1btoTLSo0aNejUqVNw7oeftBESEgKHAZKdIyiyoqGSO4KSNl+CK0p2KMGd35Xgh4OQPXz740Gpx6CVxh9dfmoSBfpxXcxMLg5sxgy+tOtzqlC2OJxzfPPDFuo19As4I7kpv+zCnoQbd4SrA5tp4U06MxVHrgBjZedKU7PtTOnkWcPpfmsVju8eyO4OA1fCY1G9e/emL7/8ElPYrvQA7AhKWn2JfPnySfHx8XKeW4OfFhIXF0edO9SWVs3vYfO7lihWZ4z2TlxSAKyMebkyu/H9MlQRsgTv+J1QbcgaSZAOugbNg36C4qB4yNMYC/HAV9tL8yb2tjvvrGHWJY2EzkN5DnsylDMonEDcsx9RcsZ9e05jGtiUAGF69lMhJSWFgoKC4LKitB48SdeuXY03iNesWoqObRoCZx8P4pPl8URfxNpBROHevXtUuHBhOHw3fb/Zi2lQD/UPTD3/5ATjDq6xYQLFpSXByVSGzkHmpEEBkCt4AM2BZkLs3QEnWB5f4Vau7pyh/LgK3mdmXVLPVwwfwJ5Ev05o7UL0fLl69Hm9TJnnMK/sXyxtjD0lb0en9jW1vyx43VhIE5NSKV/1D+EM8E6zxIcffkhTpkyB8zymXVJHKnff4aulBSvUPWnD0/BtXco4mjWUA4ojaWf4EVKBEcPgDIyq8ZTurcot/GEzHfCAYUUZ8IBUKuQJ/oPehriV5yzGQnx8w2yKqlYezrWEVHuZUjCOmY4fZFxnXsG8sNiCM0gHyT/i22JcgWnhlS6jcpjtAuWIzpd28CUellAql4fhLZVXzM9KS0pKIn9/P0l7fro8Ty3Fao+V7txLtOs3noIvmeHAbQsl728fGU9FC4fB2c+EORuksXP+MiwIXMJ4WxDG20zLBjD+HXDgM9ZcpvWjUfpV84f4FSmYD1MoqAiYSckp8sEx9vY9+if6Yuq+f89KR6MvBh47fSX+TtyDgviaM+ihXVAi1Bh6A1oN2eIsVBmSkS78gE/Xw2kPqPwSnEwKZDjy5iFMC4sauDLLmI+HOIaEwjsS/xowP+onp6RRaFXD36211tavX09PPfUUnPf4/PPPacCAAXDYTrM0ZIfpo318EWv5rlC1alXp7Nmzmp4vNqJFs7pgjmPgAMYrMpbHfW2GUuPNM+BkkqFQSIG/a0Cj0Uvnv+eDrsNwq/HwsfNpkz798d7arYfzabU603U5CjcCthLRJGgrEU2ERkEy+vM/YNNh3ITZWJsb1+Sb2JtgY4FyRWCrv2kaXUu+B0c05t220vj322fantBqI6Xk5DQNV57Tp09n+puC0mLwAbjyhZQrXVC6sm+06o1Chcan75JdYNuzZw81adKEAgP95QdROoONvIiALpCBVCgQYiS0ejT41/VgqYmJKfTLnwceTJq3OuVUzH9F9JLkj784TfLpFRQcFADnPv7X9yP6ZcN+OJkiUByUZ8Dus4sEKAyim89MJ53ErXHHMe1qWGrpKAWdu0PcLbKEDwW24ZBcsy2lxRpKGn2VW7du2Xx8Et+loJzQsSfdljBtoZuh7ORJkHHQFUENnx4GW3LtRhzNX77h1hdLN0g3794vgbmqWb9kJLVvWQ/O/Zi02k5D1aE8A3aTXbwCfQtR9fylpG0t37P390b4anK+qpzhV7TpLs6AMwHzjI8qstJqWLduHXXo0AHOt0g5OxWVPQAue3w4sHGmayIjIykmJgbWOsrBxdnAxrz67gpp2c+HDQvMgKeDoWRIhs8m8llFX4JvbwoI8EfXVkffrNqqGzvrB/31W3FK65I+6NeRZozgKuQZTAIb41uZ5WYcSSwXeBlnuqMPbZiovZuWKNf+XT+/RU0aVILL4GRMLD3U+iO50li7fYqfuGHtb17iO6ib6R0T2eHDgc2ItQOLAu8jxhWBTY/xRh53NIGbi3cg40b8suAD6tSuEVzOIQWt0WAn7ixwBBHY7MNYwJwJbNl1Q2u1nSkdP31DY+uxREqF8iHiofyQxTRZIgCVWIfK7Mt4MrBZCPS88B7QEoiCAv31KWe+c+pkQV4h8rG3pPOXYzWwjPJvnsCRxKZA8qCKow+dPH7/P3p8x6dwBixViICIYfJp6yNHjlDt2rUxJytKhfJFpKuz0F/Sw9mGX+x8Oy4RznfxVGDbsfc8tXjxczgjIRCXN+MGeGVcLYdyLfYulW3cD06Ge0c6KE9gKJH2wVdTToMcHmcrv/ZDvVbSy0fdi7s/pIrlCsNlRjly26pUSoXyMe5BhTq2i6Jfv+4Ja5vWXebT1j0xcL6LrX3AKPvB2cBmdhfGA6ggtATqAdHot1+QJrzfVQMrUAEP0/hHvgQnUxy6DeUJHC0kxpLuSHc0u24ok11gM72dx8e4BRXnyq6/OAPWNqvWHKEub8rnY3wWa/tAgdPKWNuXaolqMzM5+uyNEFimFRFtg4wrF601+zBrsSmcgn6GuIGigRg99Df0NvQvlONREmYvxsJmb2D749ox6nNoORxRuVIF6cp+4xE6E9kFtsWLF1PPnj3hfBc1FT01VUfBVYbD+S7W9oGCqwKbss/T4YX+D/oJogXT+qX0eenxYFiBSkbN/C518ryf5WEjB7kHjYfmQ0lQjkEDOcJNiJu2tL7ZQH5fJJw60FrjWiKvN+nMFLL2DCqlkFurVG+88QYtXLgQTg6y8vJ8DbUVXUlrOj6XHmv7QMGNgc24YtFas58yjfrqr9+M84N1JQegDtBNyGfhwuMIxaBbEBagkU8iqIFXVkpFN5RRCrm1SoXAJiGw8SJ9FlvpM0VJq69ibR8ouCKwrfz1MHV7ewWczHaoFRm6SBRVtfz943/NLggrsAPTyz3Szn5Hx05dotkL/0j9bePBuMSk1OIhIQFS7aoVtU+0rJvwyeK1mrtxCTy2Y9iZ6tBBrxPRMsinsCcR5hhLu9ru6OgTv6cuOL8rCBaFtVTy8U1DlPGULCiV3VqlGj58uDR9un03nHua1HPTKDDAH842ZRtNpGs37sP5Jtb2AaPVakl5jLgzgS2kyggyeSJFMPQF1AuSKyVf+CqwD9PAZk+Ll086HDl1STt57o/3ftlwIEyrU33v7FcQj9OlQl7FmcDAGy+X6DNPjKUCKl7JZ9oNTUOlt1VYswtsK1eupG7dusH5LlcxflgW44jZEXvrAZV6eAKc71GiRAmKjY2Fs4zyEuXQkEBKPD0FcxxD2d/pcBkx7nh7KqXAwO5Dp6np86PgiNo1ryNtWDaK89RhuBr+selgcr+RXwXgpEQAZmXHQ9BJyCs4k9hm0E6Igvz8iR81kx0IbPg0kN3RXSno1gLbhQsXKCIiAs6n4I3VQDL7fn+HGtWtAJc9Snp9jXnz5tHAgQPhLFOoUCG6f/8+TR3+FA0f0AZz7OdOXCIVqzMWTkYL8QFTgqheVLj+8NoZfrACO8jUWru4Ch9ydroMrVZHb49dJM1f/hcv2Nr+uUBEEZDH0UDOwImSya472vvg8rQ1149xgaW+Lz8ifTmts811KxXd2g3wpjdf+yp/ftuHnmhZHS57lPT6GtYOLArG8bXLM/Fh+7vWaPq/edLugxcNCzIMTBeBlkN079gSKpg/FE6gFtOg9lDlcnRi0xw498Fl5JcN+/Uv9J+lgw/ELFPuQTx251GUwuQofHSV+5M7Wg6mqvlLwFnGntYao1T0bdu2SS1atLC4nUql8iG4Zhs3avcvb9GjD1eCy54r1+5RhUeyb/V6GhRUfFpH2Qdq9qk1lH2dDi8wGQqGSHRD1TPhk1U0ds4quAw8nX9cXsKbD0i7dPW2aYDDUU9+JLrH4ELkDGWhqxAWZP3saLw2mar8OR5ORkIl0OBfmzTp9CntOXyJGjZsSPv378ecrCiVyld5ED2Z8ucLglOHWQX3Opy/PJBsja+++or69esHh53q2sAmR9PgoEBt8unlAbACS2D/jJv9A0369EfSWdhPng5qpiz7ebv06qB5vC8VTL3bccXK5ELIWOuONtw8I/FK0t0wWPps0v90A3o0lVt5tti6O4Zad50PhxXgKGAJrni+DD94kR/AqJY2SO8WpNtX2LJlC7Vq1YqsobyYesfqAdS8cQTm2A+nl9OdzjaoLZQG0ZdT+mLYgifzFvmjXqWExBQ4x3i6TX3pj0UjNLBepXKLt/TnLsX6wTKzoCGQR3BF4m9BfF0bv/iWJtZ8Fi4zpt1QfnO6qniE72gqGI7kXHks0bFjR/r999/h5OCKX/gWqtNqglnrxatYy3cF5cDiTGstIGKYpNPpDQsyjMW8A02AsNzVyMSsLZHcjukYmT28+vxjtHT223C+g1lalP3sdlyxIi55xuWYt9pupsRT7Y2T4XCE12i0uoszAmBVoVRy7g4plcgca/N9AUcqfL0nZ9O/J67BGeHo4vFElipVSrp+/brV9Sovpw4JDpSSzkyx+r3sUPZxOrycVCgQ8mpXypsUqvWadD8+ifOCkVDGNXyQ4aKO7jnnOUVUKEXdOjajN195AsMd2V9q5S0K13497d6DRHl/Av6Xx+XdDrLKaTIFtr9bDabK+UrAGai4bpQ+Va/zg6U9v75Nj9SvCKcOv0pD5VbDCy+8QKtX4+htAexzfPomjgQ2xqyyewXOd1so+W5vd9uUlBQthVQ1tuY5oAVD8opDQ4JSE08uUz9Amcswbenk5AB/Jy6eitXrBSezEWoHuR1D6XQeuTAqrGj0OrUpWR0uczfU3ooefeYGRT0+Ew6/tVLRypQpo7Qs+Av8r0/AG6K3M70KS1cfoNcGfw/nHcqVKydduXKFk2CR2rVrS8eOHUNsw8mFizMwxzGe67M45dcNx4NhmdcgTnQyRF9P70+9uraBy5ts+vsote0+EQ5DPN0ep6+m9oPLmZgGaWC1XLkSV65EDxmXN73Wc9SkaDi12P4xpogK5g9OvXdikt1HYKX1Yi2wMVzBfI1eXRvT1x+9COcYSro9CGewnJG28ppR8ju7u0eywyyNvNCx0DgC0qVVKFESnOvQI13xCcly+rg7FxQYYEyLL2IaEHJyqy2wSje9VmvotQGPZLirV5ICWQxeF3aNpErli8DZRyi6KsnoslSsWFG6ePGixe31xcKZgi5akINdNAWziu8RLly4QJUqVYKzjHImFAcqCQcqpzLeLH28LG6tBUPkioo888vf6IOpy+BUIUVvmqOpUbkcrG+QWwLblys2avuP/CoAlikFxUJuhQuTq7kBlYQykXx2KgY+lbSpJz4hhQo8NAoOOxcVyhKnT5+m6tWrw/kO9na7LXEEJxHq4mSCGZwJ7thv/MYvac2aNVaX/frrr0tLliyR/+5s+nYduEDNnv8MTuYQ1ADitKGcBKYln14eCGs31yw/XDETHJz5hJQ1alWrQEf/mpW+Nd7jxQGzafXaPXDkk2/lUgvXW7+IrnAyP0KdIbfirpw6D4WTCQH+frq089MdasIoR3a+GHT+/PlwWTFptUmQccIbFC4UQnePToRznqdeXUjrt52Ccy/Z3ex+584d4/tFbxwaQyWLF4BznPzVR1JCUhqcTCEoAdJCNHfs68lv9+wQAqsa+Z2k1bvDZSY6Olo+g5sdH3/8MQ0ePFiuhAptmtaiTSvGwHmH6LNXKartIDhUqJ3zKLx8lvZCjsGk9cn7OT/kVtwZAPhK00jIyKmtQ6laZAk4+zgSjZZL+9lwiFomBc8UDHZThQoV4LxPwqkpFBbqUIPDImUbTkBL5AGceyhbtixdvXoVzjKc59zKYepFlZUOrx/kdLlRDlbp8PK6QSsgtAZXY0BMD6eO4KovS6lpWl6GzMyZM+n999+Hcwx+5Dw/el4h5cwK4vE4T8MX6fLFuszm78ZS6yY14XImJoGNMe4rd+HuFQRC7aHfIUbV7VSWUCpCTrjFCmnEp2spUnsMxd1LgnMtCxcupN69e8NZxvR5a8HBAZR8Ziqcc6Sm6Si48nA4GT5ScdS8AxWBVI8npaZqKbjay3AG+vfvL33xxRcuKQSm6WYWTutHvV96HM5zxCcmU4GoHnBEvy0cSs+2bQiXM0FrWkKrWtk3yr9uw+0rSIcLr8zaxb3TnmpTI6PEqETNWBvj7eA2d0Inevv15nCuJ6LpFLpw5S4cUdGiRS8iHyrdvWuYzgbOsEwZw/lka5yJOXfuHFWuXBmOyB/jO2pfAp0dLw1cdv/73/8tCMt0hn6EeBsZCYEt07ZaYsWvO6n7u3PhDCAv8Ol6mjVrRrt27YIj+l/7xtJPXw7JdttcxcUrNym8+UA4ojNb51KV8NJwOZPwZgP0F6/e4gMY4/Y8dPsK0ikPXYZkHG3R5Ks+khLTx2WsFeQ9e/ZQkyZN4DwCb0SmPHQ0bWoZPnUtTf9iC5wBzoc2bdpIW7ZsybQd1uBHQPGjoLKjRYsW0o4dO+RlOvsQSXOU1nc68jqABFG3js2lFXPfUeZZZPi05TR9/q9wxGdwpQsXLtj8vimTJk2i0aNHw1ln6NChmZ7OvGHDBmrfvj0cUY8XWkpLZg00/s2djJvzA43/BN1ykBazksep4XImXQbMllat3aPkm/Kv23D7CkyQCy7zQf+WyTNGPhMCazdKpXjmmWeU+0SzUKdOHTp69CicZ1m7pDc91boGnHvR6fR8jyWcgXz58lF8fDwc0YEDB2jEiBG0b98+CeNimuLFi0vdu3fXjBs3jtRw8eJFCg8PJ4WXnqlH333eHc51KPswHQ3UADoAUdKpZRQSHARnmamf/UwjP/oODgFu+HCaOnUqnG04+IeGhlJKSgqm1IP8Q17r4IguXLhAERERcEQbl4+mx5vVhnMvmvCMcSm0YvGZc5n4ySppzJxVGlhG+ddtuH0FJoRASZCMoy0bbrFxy42JiYmhyMhIuKyEhITYXZAdhAO2nI+OpslRwptOkS5euSuvm+E089NsTceG1IJASI888ghcBvEnJ1O+MOtBxhEO/HtJavTsp8o274N4pfxvI8hmBT568hLVeXIIXPZP9lWoVauWdPz4cWV9jHF/qYWDJwfRzz77jN566y3MwcHFA5df5KbANnjSUt2chX/4wzLuzTjg9hWYEQcVgqh9i+r69cv6+MHazTM9F9GaTdFwaKKnpVFAQABcVriiuzm4JUJhEOkw/uTugm4JNEYopOpwDKQbWhYKfPnGihUrqG3btpiyzIIFCzg4SMjDTBs+8q02NHnoU3Cup2DUKOlBfIqyvrLQNQipMGCtAnOrS7kW6tVXX5XftZAdPI7oKrgsJSUlybeb/ffff/KCrW2rK/jut7/p5Xc+gcP+GPg8Tf7gJbicy6uD5umW/bw91wY2TpgWknHksT4K/JJhpTLzGSx/f150VipUqCBfCuIGuEKWgWjO6Gel995o4WBKXAQystHTH0sHjlxxeDu+m9edXupYD859WOiGMnJgCwoM0KWcWWFxRyqtF74UI7sTJjyGyF1PV8OBkk+48L/May+0pMWzsm81OoKSXsadAdRTtOw6Tr997wk/WMaQgW7E7SuwwF6oMUT5QoN08acmWyzIalCe/sGkpqZa7YKtWrWKunTpAmeEf+RM2pdAr0FUolg+ij08jnwJvV6id8f9SvMW/40p26z87BXq+mxdOPfD2+UfPhROJg1S+rkSRKc2fUzVKnMjLjMlG/SRbt6+r4E17m9r8PVnHPzcBc5GS5cuXdLkz58fU9geNwSdti9PoE27jsERRVQoSed2zINTT8zFG/IZ4/1Hzsp5bo7GT6PFOGFA60drUXqMdjuRj70lnb8cq6xN+ddtuH0FVjDmdtq56ehKKoHcftAC4GXJ6di1a5fNM6LcZVUGgx0F3RD5glYFT4+rOcuMz7dQxe/DqEJQIWp+6muPbn//kT+mfrlsjxLM3oO4rzUcmgpZDBJcMf0jDV3Q7IIat6astdxdyaxZs2jkyJEShjk0xYrkl27fjZfLX9yRxVSoYBic45y7dJ0qt3gHzoClPLHEjn3R3CrKNo8sMfPDHvT+G8/AuY+Ayi+l4KRXMCwj55c7cfsKrLAA6gPJOFu5StYbRzfvJMBhDKdgQQlHbavpSkxMlM8i2suUKVOI34o1ZMgQTCHjcKhz5pE93oQPBjur99a0ivlGPrB4CqwXn0Y4AvGFdPGQvEMsVWKlS4aTRBJOFlndrwzvE0/BAcTS+urUqEj/rp8JZz9b0Eprg9aawqE106l+zQg467w79htp7pJ1GlgjvF39+/enCRMmEM6KY04GvN08PtmzZ09YKdPvXnnuMfr247fhXA/2I0dcZX3Kv27D7SuwASdUxhVPwpj86UYa9dGfcAb4ejbzs3zm8A5+7bXXeDss5kNERASdPXuW+LQ/CwUBczFuV6YQXdo7Ci5nwrdoDQ9uTiWGFqVunephjmcwC2xKnhsyFZgHtrtx8VQ0/SGFSt5bg4cheKzVA/CGyNvOrcP0HoBxnkLhgvmkm4cWatQ+1infQ69IiUmpxmX07NyKFs0cAGeZa7FxVLZxX7gM9u7dS40bN4ZTz82bN6lkyZJwGVw/sIBKFS8E5zoQ2CgdPpipyxQnMGakF+CUfg/JONtqY7jw87ibKf/++698XZujFClSRIqLizPm0/pv+1D7ltXhcjBIDb9PwhV5rpZjp69T7baz4GSuQBUghoMCNagVSQf+mAaXgSa8CzGTJ0/mrh+cZfiaRWf2saPwSQo+W8oc/GM6NXhmGFxWgoMCpb+WjdI0b1SDuDXFcLd5xIzvaEb6hcamjBjwHE0Z+jKcZTigcWBTSEhIoLCwMDjH4TFqvnhboUOr+rRm8Qg416DsS3ALKgG5FUMuew+5UDP2vDU9O5b9fIheffc7uAy4Sc5HJzXs3LmTHnvsMbgMwkKDKOHUZDiBI5SqP14XezteOVIXhB5AoVAiRMmnl3MAgMtAqQx8wLKFEiw8Da9X2TblbevTP/9FGj5jhcMblHhyGYWGBMFZRskTxjzgc7CcPXs2DRs2TII3bgMPoQwcOFB+OAD3PGzRt29f+TIgJn9YCD04sRTOeUy2ezfUFHIrxsR7iRpQNCTj6hbE19/tpT7DVsNZh3c6d2FQEDCVFT8/jTwOxf8KHMdKN3Q59DKUpRsaVuMVSkpOpdatW9PmzZsxxzJDhw6ljz5ybbmxk3NQ5PNPNqYf5w+BTQdBr0qLt+QzlGo4tfkTqhZZBs4yHECV6/gY7gIrQYqv61u2bBmcOjh4ffnll3CW4ev1lBagv78faWNWwjmO2bb3hhZBbkUpYN6EB0b8IRrc5zFp1piOrt8mFLLm/5sn/X3ggqpla/BfgMZPSr04TdX3BbaRC3bGEIEekvc30EFy7TQPbMoRnn9rC241eZmR0BQoSxqMYBtjLlyjH9ftpeOnr/AjlqjLM0003N0LDg7EF7JHyQ9Or3IQ7t69u7RiherWIWdkpu/yPbDt2rWDywrnuxI4uQXJLUlH4QMUH6jSKQXFQm4lU0K9BOceF3AZV7faLILCcf9+Ep2/fIeSU7VUslh+KleqEF/BL62O6KopFZifZt/YJX29o5umcKFQ/EDgDB/OWE9T5m2CkxlHROMhhisbdodGrz//PZcDmTWbD9EzvabB4QuoYNbYsWMH36wP51V4AzWQ9cDmJEpQY5T8QJ7h03m4ZcZjdJbgAMonSJjJQ7pKI996waGVHj52Xv/wM8OU/RsA6SC34tCGugEtJOdgm6aVkzet7B8C6xW4y7Szem86k3ybCo8qRM+1r4W5AmdAnnJtVMoa72c9xPB86vtyu+NfTnmjJqxMaPXu8hNxFy9ezGetMccyrqrcrsIdgU0JapxWDjTHjx/n+18xx7UoAdOcI0eOUN26deEQjc6tJKUVZw9jZ/+gmzB3Ne93xiM7zSMrUYkxZ6XLH+EDxgvw/vWr9AHtqt6H2l1eKt8ILnAOBDZ8GlHKXGXoLERJp5YTvzVKQanM1iqbAld2HyERCvtn7QyqGxVOriKi+Vt04UosnCEvLNxB41J4HZaIiIgwPhrKkeBds93glBNnrgTDMvJy3I1HVqKSq1BZiIoWDk26fWSC1/qA+/65RG2emy8l6NM0Huka52LOXbpNlZtPg5M5B3FAYw5B9aHMlQUtAk3FzjCYb6WiMZ988gm99957cD7BRajSay+0dNm9o9dvxlGZRn3hDPmwe/duatq0KabcR8GCBeVb0iyhHES++WgAvf5iK7IHT991wHhkJXZgLMkpZ6fhjKU/nHcYMvF3mrVgu2fG/HIxZRqMT7x+Mz4MlikLXYMY4742DWzf/rSdegyeB8f1OfOV8aYoFc1HuAsVKVQgjOKOLiZXoLRax4wZQ6NGjUJdCMKU+/n7778tBtCYmBiqUqUKHHaMyf5SA9LC+1rZYcq/bsUjK7GDhVBviAID/XWpMdP8YQU5GCvdUIYLOz8I4W589LIisDIVmrxJV67dprFjx9K4cePIGj4W2FIhjjwSKr3TG8YnTvgECoPg7vG08jotoWzHoo/epJ4vtoZTBwIbpXMPKgy5HQ3kaxhz9dzfIyiiQlE4QY4EpYvvcEhHDykHKvxFnqYlswae7vFCy2qwMny9E1csft1fkSJFMMcySiXzETgt8qg6Ahs+nUMJBGlpaTjAB3J98Ghi+bYsvj3LnAsXLvB4G5x96VTSAzZC7SC3o4F8jaegtZCM6ArmXCZ+/Jc0ZvYGpYzx/VRDIOYV6FsoSwVRKgGfAbQVvNL/5vFKbwWXBbY67YfQ0VOX4EhKTEzU8OUY3oAPLpZIz3dKO/sdqboPFt/XVHoRRuZ56GfI7Ri20vcw5ure396mxvUqwuVRsIe27z5HLR6NxETOwq/SUNQP4ziZ8i9zBSoHZQkESmDD7/BpmU2bNilPBuYvmS7XW+ghPyhLeuxFST/fDcOP2UrH4+nksb3x48fDZYZfasMX9oaFBlNC9LeYY5sbN+9R6UZvwMmEQsmQ29FAvkgNKBqSycutNuVR2jkxDzQVP8CnEdOyxhVVxjwQKBXbVmB7+umnae3atXDyckyX6y20kByFzNNjD198u4EGjF4IR9KNGzc0pUqVgvUelvYBz/PDmWtGTVp/++sAdXpjBpwM/zDrQt2ALxQKa6RBcmH5ZmYXer1LI7i8R0DEUNLppBwX3O/cTaRidcfCyZyDKkMKEkQ1q5a/cuyv2eVhjagJbPyYHbUPNPAQvLEaR552a4qS9gsYywoPDydvY20fKN1R5cZ/W3TsMz3h940H88Eyhh96AI+tyAF45PgOJJPTKrYjFHjoQ218QmpAr66NqE6NMvTe+N8w17CT9Dks/Q+1/kh/MiaWj9BMbegYxBSDbkF069DXVKxoAbgMlMptrVIx/Ohva9dbeQk+CAeOHPi8fvIHLylptg8/jEVVfBHGkHYleHiTjz/+mN599124zPD7JPiRTb8tHEbPtm2AOdYJqd49ISUlLR8s47FEeWxFDnITKg5RZMWiUszOEb6+vU4xae5GGj3zT7gM+Kki/AasnIaNbug0aBhksSujJrBVq1aNzpw5A+dbXNv/FZUu4djVDG+PWUTzlq6Xg3bp0qWlkydPmuaZt8BuMI6RGvniiy9owIABVBwHpZs4ONlC2Z/pZFmWu/DYipzAWMLzQquNSdPq5Eedly1dCE01Y/JzDPJ7CsKHwhkxLWfxUD6IHA1sGGOTMMZmukyfQE3XzBpKuk+cOEFRUVFwvoGl/cCPTFJObFjah6Yo6QLc+yoGeQSfKxwWOAlVh6ho4TD97SPjHWvqC9wHWpXRp67ToHG/J/719+lgBDZ/zFWYDI2CFIw1xVKlUCqCpQqlMH/+fHrzzTfh5GX5TBm2lB61mKbbF7qhCrw9llC2Mbs0K+kCi4moJ+QRNFBOwJi73rxBXkB0914SjZy+luYv28N7QU354QMRf1dB9r26tKavZ8jBKRNKRUhJSbF6GxGfOOATCD4Cp0fOh+wquVVwYFDG1/it8yNGjIDLWK43cSaw6fR6Coh8CU6mIXQQ8giGrfN9PofkWhAU5K9LOStutXIrXCpQcBcs30ODxv8mJSSm8hxHiIcKQAqRUAxE948toQL5Q+EyU6BmDyk+IVkzePBg+TV3luDKplxy4AM8gAq81+tpmjPmNVj7+efEBarfYSgcSQjmGn7/gK/AeW0JNYHtX6SrniFdTDDksYQZti5nYMzhawfHYJC2AJzAWbRaPa389Z+Lgyf+nu/mnfjimOUIydB30HKoA/Q+ZInFRPQaRNYqxNcrN1Gf4V/KL0nhR1RbQ6lYvoIe6XF0i2q3f5+OnbpML774orRq1SpHF+MWsg1sF7EfLX+F+o38SvfVio1KI8TwAw/h0ZU5yZPQOoiRcCIhJ22719Hp9LR93/nkfiNWx545d6sCZrky/w5DH0BbCauCrBEP5YOsBjY0xdAt6wyD71ipVAy32Gz93UMkQXKz02p6VIDumoRum4av6H/iiScwx3fgyzpM316lYAxsNtJduuEbKTdu3VN+bPiBh/DoylyAsSTv+HGArnmjCOVoIFBAgbtw+Ta9M+a3mLVboishoBlOX9kH57OrysYB6HuoPdQW4k3U68//YLUvqYyz2QpcCxcupDfeeAPOq6RAwS93ak7LP3kH1jGU9HILla8R8yX4RnzlDKgpagKbX0QX3oWGL+InkMfw6MpcQAXoEiSDVhs+8ygoWLE379OUeZvjFqzYG5SYnBaGuY5wEZoIrYQSICYfFA/R/55sTD+ZvH3p3v1E+uir36TJ837iqOMH2U2zhtVP71w9sRqsRVDRedmaadOm8avkYC2jVC5vY6tyqwHpJUaOAj6SJgVrDyNQ5tlKu5KudAw/8BAeXZmL4EIv88m4Tqnv9GoeBJurSU7R0qo//tENm7r27rXYB8UxyxHuQrOhxWS4Cd0Wv0IdIYvv+8wCCvmN2Lv0+bIN9NmS9XQ7Lh4zrROz/VNdZMVS/rAWuXT1FlVqNgAOOxuV3Rom3VH+8HRZ/htqBjn9DDYlAHBalIDhK/A2WULZTqQdn5ZR0gU2Qu0gj2HYupwFt9UTIZlc1WrDaf+N207TwFE/x5+5cDMfypQj+0cP/Q69D8VAjmAszbYKriq4AiAhTEpKGv2yYZ/U9dlmmGkbpVLwxaAcwCzBT8AIDAyE8zhxUGGIUs9+R4EBVmO0KpS0chBRAoavwNtkCWU7rZUP/h0/Wy+dKCga8hiGrct5cJMgH0TPtH2Ifl/UCy4HgQB24uR1envML9KW3Wc1KAOOsg96nQwXMTu+lKwYl2Wt4LqbWu0GS8fPXNHkz5+fHjx4gDmWUSoY4G02TriZi1AlyOnWGpPTAhvvD34/Am+r/vz3mJOVU+f+k2q0eU9JjD/EB1yPoaw4p8Hbbcwo6fJMfGTdAd6GNyk+MYWmfLqJPvpyq6TTZb3vTgWczhMQEik/nJGn3Q223AAqLj69g2mFtwb/zVqLzh38+++/xtfRuSpvMMiOdBgCRoECvnMZU+XKlens2bNwmeEb4+fOnUsNakXSgT+mYU5WRk5fQVO/+AVOxpFy7xQeX6EL+QeSS1il8kVSL+wa6b2xNuRiYmIqjZ+z8dini3dWTkpOC8VcR7gDzYOmQHzGzVugmhlwVeV1hLKN+9K12Djil/Zyt9MatWvXpmPHjsG5l6ZNm0q7du3C3kZPoc3D6CkMh3Mefks6vy19z5499Oijj2KOb8DvFOW8NYdbasy/62ZSnYcqwmWlbKO+ums34/xhGcMPPIjHV+hijBWQn4DBT8JwN4lJqbTs50O3R8/6U4q9GV8MsxxZ6X1oEcSHu1jImA4fwbg93gxsjNJqi4uLo0KFCsFZRqls7oKDa2hoqBQfHy+vyJX50mXgHGnVmt2aTp060a+/8nkb34Bbw5ZQ8trWTf+aiK46/E0ENgf5BnqdDKThRILLRpL12GEHjlxO6z/8p6uHj1+tiFmO9HeSoR3QOCLaDUlQTsDYGnb07d+uYsInq2nsHEMQsVbRFJQK52pwgkJauHChRnkrva2r7R3h+OkrVOuJwXLw5JMlvgDvc0vbwi1n5AccssBGcNekH5DScc+OsYHHV+gGjEUs7tgEKlTQzl4gWnnykykm/Ba76e+zRbVahy5oZTgYjID+grKWiJxFPigekrFVgD2BaSXxdHDr0KEDffbZZxQREYEpou0/jKfHGj8E50KwzZpKL8IQDR48WJo9e7YG1qt8/fXX1KtXL7jMoKss7d27V9OgNsbXfucOh2VM9tla6GnIo3g9A11AH2gBJINWGz4tgMJz/cZ9mr1we8qXy3en3X+Qkh9zHeECEQ2Ffoe4RZZbMUaQ5NMrKDgoAM57KBWlYsWKdPHiRTjr8JXyllob9nLlyhVKSEig6tWrY4qo67NNpZWfGs/0uRQlfRy4XR2cHYG3wxLKttlsyaOxoDytBHSEuK54FMNW5nyMe2Hvr+/oH65Tzm/p6oP6YVPWJN+6mxCG2Y7ALZavoKnQLSivUQ66Asl4u9XGD98MqtINjuihhx6SH8hoi6NHj1KdOnXgLGIsLyBLHWjRooW0bds2zdKlS0npfuIMoIQzgFm+6yoCKr+EYKynrVu3UqtWrcibREZGSjExMVnSykGeL79hbJWHq9fvUPlH+8PJhEApkEfJsvE5FD51cwRylF8gLsH3IUEGV6GykExazEoK8PeD8xwnz16l+7cvUYnCwWhFEFV+chrmoraEhEhJSUnZll90m7j7BJc9w4cPl5+HxnDlPn/+vLz8Dq3r05pvRsC5j10HT1GzF0bLLaJHHnlEPkPqLbJrrU1+/yVp5NvPGyYsMGbW9/qJn/6oFBSr33MnXlmpm0iCQiBr8PUCW6BBEB/uJUiQPZnyad2SkfRky3pw7mff3t1UvFAwXGaU4Mbws8uUwezsQCCUX9u3bt06fhkxt8w0ffv2zdSlMh0cZzYuG02PN+fjpvvxhe5o1apVpdOnT1tcubJNtlprTLnG/ei/2LtwMoYfeRivrNSNvAnNg85D46HlkB4SOEcyZIwws0f1oEF9noFzH4cP7KFC+YPgUJEsVPT6nefQ/fgUOJLHwE6ePAnnHOZjc3xVvfl63Yl/ZFfS6yV50H7ZsmVy0PY0nNeWUPLhqVb1pLWLRxomrOAfgXRkLMfmd92FV1YqyJHwWZkhkEx2R21n2LkvmsoW5Aa4CVxSjXXFwMOdP067F58cCCvDjwu/ceMGnHrOnTtHVapUyVShn3uiEf381QdwnkWLccTA9HFEfqqGaUvSE9y+fZuKFi0Kl5mrV69S+fLl4bALVOx3peUJuFHhD3kcLi4CQXaUhq5BRtQUcEc5/u9+Cg3OqA+RH23FCknm3NBWZMr9+GRa+NN++mzF35jKAGNw1L9/f1lcKbk1xvDDHHkcbffu3ZjKTPkyxejy7i/gvIcSFHi8b/v27cY7HdxN8+bNaceOHXBZUVpr8yb0poE92sPZRkkDOA9FQh7HsMUCgW0kSCYoMIBSzqyAcx/nTh7CZwaRM7aSgnlgM+XY2evU6a3FZC+fju9Fb732JJz3uXsvgYrW7QmHTEcrUgkq7oRbhqZdcFO4BXf3rmG8TO3BzCSwtYS2Qx7H/bkmyOnchIpD1LpJTdr83Vg492Ie2Jhim87S7TZVMpVYjU5PEbMM9UYJeNduJVKzxx6jvYdP04APF0r/Rl/UcLdOwt/Skfq93FYze/RrFBYajEnfQxmjCgoKkh/NzYHHXXDg5PyxxKJFi6h3795wyDSVQS0+IZlfyAMnEwYlQR7HpJgIBBYxxgS1hdtZLAU2S5RbepCCrz+AI7r8xiOUViQUDi28Gg/jM2ejtHp++eUX+e4HDnKuhm/h4rPAluB7c4sUKQJHtOfnKfRIfRxUVNB3+Je0YOUmOBmvxRevrViQY5AD25C+z9JHI1+Fcz9nTxxEK0WTpSvml6IlfZA/Sm3GPO6mSv4aOv9+S0wZyA2Bbdue49TqpfFwGIFHi4rzgeUqHnnkEWnPnj0WF8jvdOUxSqZx3cq099epcOoo2aCPdPP2fWW5yr8ex2srFuQIeES+KUTamJU4wruvS2TK7kOnqFRYAlwGfqk6Cv94BxzRnRaRFPdoRTjL5IbAxtRo8x4/sBGOiMfAuEvKrSwOdM5g7ewnEx8fb3wmXKECoRR3dAmcetDSlAj/QIzyr8fx2ooFOYL7kFzKPdUNVdiydQdVKp0PzgA/Zjjio21wqHw1S1Hs0w/BWSa3BDYmqGo3SkvTwRluaQoLC6PY2FgqVaoU5tjHvHnzaODAgXCW+fPPP+nJJ5+EI8qfL4QeHF8KZx8IbJROEhQGeQUNJBBYIxUKhDwe2JjtO3ZS+RJhcAb4ZIEGLTd9qLxJFjkb60dPtPDMnRGeIrByN9KixcasWLGCunUzXOvGrbjatWtL0dHRVusxj5PxzfwcEG1RuHBhunfvHhxRvahw6fDaGVaXaQuTwPYN1AvyCg5tvCDPwH2/5hDZeqigO+F7Rf1Tr5M/xtyyY/PBG9Sn+1NwuY+HHn+PTsYYuqU8/sW3h7kCBEWKioqCM7D688H0QodH4ewnITGZ8kf1gDOS/U5zE15bsSBHUB66DFGfro/Tgun94LzD7Tv3advf+6h+taJZ4uuDRC2VqVidShYvhKnci3KjvEKtWrXkp5g4wuHDh+nhhzN32Z1tlS9evU3fc8hnfrAKXosvXluxIMdgDCPOFnyXIpdcfJhHuTyAadeU4ZMKU6ZMsflyaeaTTz5JGzp0aKDpPah89nn9kg+p3WN1MOUcFZu8SZev3YYzsgDqC3kclAyBwCa/QJ0gGZ8KbnkcjGdxVHeoDpcuXoB2fjuQlCtI/o15QP97uiWc46SmaSm46stwmUhfg2fxykoFOQ4JMrLhWz7C14UT+AIXrtykiOYDeR9lW5/ffaU5vdO9ucVvJiZrqVa9xnBOgNajpmJn820x9R7B4ysU5Fi4sGaCb0sa1PtpOIHPgS7mqSP7KTDAdMgre/ixSVWiGsA5zn837lClpgMzdZcBb0iWMuQuRGAT2MMpqBqUCe7ONK5bRdrDlwjo9CRL4FVu3IyjhNvn4Az8/Nvz1PHpX8nfP1OwkeefiK5Fo4aPx3AldiQ4ceEePfNkazjnQFeZzOgPfQm5HQ0kENgLX/BUELLJ36snUsECoVSrekVMCTzJH+s2U1REYTiiOZ8Oodu3i8ERTRo3Ap8GklNCaNLUsXAGTP/mqoucQ6p1p5TUNLhMNIb2Q25DBDaBMwyEPoWslqPyZYpJl3d/YfXvAvdw8ugBCgrk3h+6hv+Vpc+/ehsuc/BiRo2bik+i0NAk+nDYBDgDu4/fpe4vPA7nPGNn/0AT5q6Gy8IhqCUUD7kUUeAErsIPegjqA70GFYHEWVQvcXD/bipSIBjOgEYjGbuaakhI0lLt+tywchEYr8hX4xVKTErBhFU40L0J7YOcQn1KBQL13IXkfpAIbN7hh182UsMaReEcIylFRzXrNoJzPY91HkM7D5yEs8nfEE7fOoYIbAJ3IEEyeSGwKYPkvpRWHte6eu4oXFZmfTyU7sYVoYYP76fnOv6EOVm5cSeJmjRtBuc++Kzpi/1n0S9/HcCURYKgNMhuRGATuIM8E9j48gh+uxTja2k99s9+Cgvxh8uMMq7GmI+5KSRpilNNj5/00dDGnUeo3SsT4WXGkeFtc3ajgQQCV6MENgmVPdeXMV9ssSlYehpx3L3CNHPOMDjLgQ3DYRRR/WE4z2P6zgdQGzoG2Y0GEghcjRLYfLKyuxpjYDN7AopfRFcqUbSg9sbBBQGY9Ar8FOIYBDc/jlYqiahen1z5tF57KNOoL12/GQcn4/BGOPxDgcAGGbUbePrFw54m8rG36PzlWDii4KBACeNbmRLrC8F9/V/bqFqFAnDWSU7VUVQd95wwUItykEgnUz7ag8M/FAhsEAolQka+nvGmvleX1nxJSK7ErELKlCpeWLp+4CvfqWM4uKz+fTvViwyD5XcoGIJZ9IUH9FS7Zl5/a1fPIZ9Ji1dvw1bJbILaQg6hLEQgcDWVobNQJqpGlLmy95fJ5YsUyo+p3IVOr5cfjFmpXAn50doC9fAZ0sDK3eCMOBWbnPqxQJANWVpuphTIH6rb89Mk/6hqFTAlyKuYvYuU6Qo51X8XgU3gCbiQvgjZBIVRKl60oL51k5p+7/V6WhNZqVRiyWIFw7jbJMh94LwGhdXoTskpmS5VS4Wc7hOLEiPwJE2h9ZDtUWwz6tSolLb/t6mBQUEBmBLkZDiYhTcbQJf+u4WpLFyBXNJ8F4FN4C2KQlugOpBdBAcH3n/9hZapQ/p2LFK5Uil/0aLLOVg6yZJOFSgGcgmiRAh8hQCoAjQCegyqAdmDVLpE4dsjBz7n/8r/WhYpUjg/5kiYLfAZcADSVMo0IpECRUL/QS5FBDZBToHL6iroBUg1/n5+aY3rVYkb996L+Vo+WjMsWHRnvYpZi433qVtw24IFAjdg3gTTQ36Q3QQHBT7o8UKLlA/eQHc2orS/PVfmCxyn99AvpEU/bFEyW/nX5bhtwQKBiykNXYOodvWKdOTPmXAG+LahuHsJ1O7VSWkHj57jJpmj5VoqVaLQnRH9n/Pr0Zm7szjHgWULXIdWq6PAKt3gZD6B3oNcjqMFQCDwNJegCpDqW5S4Eh07dYkadhyRptPpHQ543J1tVLdy3Nh3X8zXuil3ZwMxV+AQaBmbjLNFQ1GQy3FoRwsEXsDYdFIb2KyRlJxKcxev0w+ftpy7shzwHAIB7sFzTzTSDun7bKH6tSL8EAAxV2ATPwS2isbAdghqALkcEdgEOQWXBTZLyN3Z+wn05GtT0vb9c9YfsxyNUlLJYgXvDHvzOb/XO7cqUrRI7uzOpqSmUc22g6W1S0ZqqkWWoV837KdO7RrhL7Zp/sJo+vvgKTgZPvNtnHAlIrAJcgrXoVKQWwKbNbg7e+LMFWrw7PA0eG7dOVRn/NCdbVA7Uj47+3izWjm+O/t8v5n085/74LIyrH8nGvNu54yb6tFK27D1H2rfYzImMuFQXqrBbQsWCFxMGUi+3unw2hlULyqcvEkyurOfffunfsjkb7k5xi08hwgKCnjQvdNjyUP7dSxaLbIserM5o0pqwrtwup3Z2HAiugi5BQ0kEOQUuDLJeLLVphbuzt57kEgdXp+atvvQaQ52DndnSxQteGdo/05+PV9sVaRY0YKYY0y6T4DARuncgwpDb0BfQWpwe9xx+woEAhfyKfQWRB1a15fWfDMiR5RfnU5H0Wev0sPPDE9LS9M61Z19uFYEd2fD2jarnS84OBBzPU9CYgrlj3oVTuZh6DBkCgd0jnzPQSWh89B06DTkERzKYIHAi0iQzM7VE6hZwxpwORPuzs5fsVE/aMJip87Oojsb/3LHZklo4RWpHlkuwN3d2Yc7DE0+fOJCCCzj3pU5iE9ulEBgAy6zHAhkJg15iT5863m43AF3Z++jO/tM7+lpO/efdKY7S8WKFLiNgXy/Xl1aG7qzfEzA/85w5b/bVKHpm3BGeH/4HD65UQJBNhSC4qB0NCRd/D7bSsvXrwX4+1FgoMONI6+h0+npZAx3Z4elpaY63p01QWpQO0I/5YNufo81jtKEhgRhlgF+pSBfzsFvbb964w5t23Mi8Zvvt/gdjja20hTGQBMhn8PZzBEIvAVX7kxPKGQmD3lJ6vFCS02hAmHkH+BPF6/cpO7vzqXDx8/jrwaiN86hGlXKweV8uDu78PvN+rfHLpIw6Q95Ep+NHz67YQKBSm5DRSHV/K99Y/rpyyFwuQ9NeBcy4TBUH3I106ARkM8iApsgt3AVKgtly8udmtPyT96By52YBLeLUDhlhVu7LaFvoAqQLZIgPnjsg/hocB7yeTSQQJBXkCC+qZ2051bC5U5MAlsyFArlOURgE+Ql5MDGSBd/wAdMLsQksPEJliJQnkMENkFeggfXtZCMu99QX6xeL+lOXLxGG7OS/HE21lOYBLYVUHcoz+G+vSoQ+CZoqmW8CvCLSX2o/ytPwLmW7fuiqWWXsXAyknThB4/Utd2HTlPT50fByXBrjVtteQ6PZLZA4GP8Bj0LGRkx4H80ZdjLHIIw5Tg3bsVR6YZ94TL4ampfeqNbWzj3Y9JaY/Js/c6zCRfkefhs4CUoC62b1JQWzxyoqVi+RLaBLi1NS4tWbaU3P1yAr1r/Llps+HQvP6/fS8/3nwUn8zP0PJQnEYFNkNfpAS2BXM1hqApUAKJbh7/mW5zg3MOVa7epQpM34YxooDxLnk68QGBCEPQz1AFylDTocWgHpGBsxt3+ZxEV5fedupiotoOk6LNXTetyGMTXn+VZTDNDIBBkEABFQsOgNhD6pcSPhOX516AD0C/pugNZoz50CJKZ9P5L9OHb6nuIenRvH+s8mmJv3ZdqVa+gaVy3Cmm1Wun7NXs0x09fxjeyUBU6C+VpRGATCNxPE2gXJMPvMNWd/x7ONpWaDpAu/XfLnjpqz3dzNSIjBALPEAolQkZaPxpFm1eOI0u06DKWduyLhsuW+1AxSAsJ0hGBTSDwLByIzM4iaOiftdOpblS4/Migco/0k67fjDOtm6ZeoAKRYQKB5wmBkiA1iDrqACLTBALv4Q/FQxzoLCHqp4OIjBMIfIeikB90CxI4gQhsAoEg1yECm0AgyHWIwCYQCHIdIrAJBIJchwhsAoEg1yECm0AgyHWIwCYQCHIdIrAJBIJchwhsAoEg1yECm0AgyHWIwCYQCHId/wdzUuiw7REfhQAAAABJRU5ErkJggg=="
local BAe,YAl=pcall(function()
return buffer.tostring(game:GetService("EncodingService"):Base64Decode(buffer.fromstring(oby)))
end)
if BAe and#YAl==22270 then return YAl end
local eMO="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local EQ4,B4s={},{}
for Yi2=1,64 do EQ4[eMO:byte(Yi2)]=Yi2-1 end
for Qi2=1,#oby,4 do
local MDw,inV,Nbm,BBE=oby:byte(Qi2,Qi2+3)
local nwX=EQ4[MDw]*262144+EQ4[inV]*4096+(EQ4[Nbm]or 0)*64+(EQ4[BBE]or 0)
B4s[#B4s+1]=string.char(math.floor(nwX/65536),math.floor(nwX/256)%256,nwX%256)
end
return table.concat(B4s):sub(1,22270)
end
local function VFs()
local Qm2=type(getcustomasset)=="function"and getcustomasset or getsynasset
if type(Qm2)~="function"then return end
local axV="VeesController_Paper_01b503ce5c.png"
local wzK=DmP()
local V3w,dmr=pcall(readfile,axV)
if not V3w or dmr~=wzK then writefile(axV,wzK)end
return Qm2(axV)
end
function BAh.loadPaper()
if BAh.paperRequested or not task then return end
BAh.paperRequested=true
task.defer(function()
local Zt4,jC8=pcall(VFs)
if Zt4 and NAV and type(jC8)=="string"and jC8~=""then
BAh.paperImage=jC8
BAh.decorate()
end
end)
end
end

function BAh.drawPaper(Uti)
local KvE=l7f(Uti,0,0,155,126)
KvE.Name="PaperDrawing"
local uxA,g9m=nFE("110D13"),nFE("FFFFFF")
local Bmz,IyG,TyS=nFE("E64C87"),nFE("FFE38D"),nFE("FFE1AD")
local function TOk(MAa,gh6,F09,JYV,GwY,z5v)
return l7f(MAa,gh6-JYV/2,F09-GwY/2,JYV,GwY,z5v,math.min(JYV,GwY)/2)
end
local function Ev2(Z4N,lMH,zgN,eQc)
for LM3,T6V in ipairs({-1,1})do
local fFY=lMH+T6V*15
if eQc then
LOn(Z4N,fFY+T6V*8,zgN-10,fFY+T6V*10,zgN-15,uxA,1.5)
LOn(Z4N,fFY+T6V*10,zgN-7,fFY+T6V*13,zgN-11,uxA,1.5)
l7f(Z4N,fFY-1,zgN-17,2,35,uxA,1).Rotation=-5
end
TOk(Z4N,fFY,zgN,25,30,uxA)
TOk(Z4N,fFY,zgN,22,27,g9m)
TOk(Z4N,fFY-T6V*1.4,zgN+0.7,18,23,uxA)
end
LOn(Z4N,lMH-2.5,zgN+21.5,lMH-0.8,zgN+23,uxA,1.6)
l7f(Z4N,lMH-1.6,zgN+22.1,3.2,1.75,uxA,0.8)
LOn(Z4N,lMH+0.8,zgN+23,lMH+2.5,zgN+21.5,uxA,1.6)
end

local function uW0(vIo,Wgu,j2t,pic)
for uVz=1,2 do
for u0F,CYH in ipairs(Wgu)do
local jUH=Wgu[u0F%#Wgu+1]
local pQe,INm=CYH[1],CYH[2]
local P2Q,kiM=jUH[1]-pQe,jUH[2]-INm
local Ek0=math.sqrt(P2Q*P2Q+kiM*kiM)
if uVz==1 then
local ak0=CYH[3]or pic
local kPa,qAx=pQe+P2Q/2-kiM*ak0/(2*Ek0),INm+kiM/2+P2Q*ak0/(2*Ek0)
l7f(vIo,kPa-Ek0/2,qAx-ak0/2,Ek0,ak0,j2t).Rotation=math.deg(math.atan2(kiM,P2Q))
else
LOn(vIo,pQe-P2Q/Ek0*0.55,INm-kiM/Ek0*0.55,jUH[1]+P2Q/Ek0*0.55,jUH[2]+kiM/Ek0*0.55,uxA,1.7)
end
end
end
end
local QbK=l7f(KvE,5,10,84,76)
QbK.Name,QbK.Rotation="Scraps",-10
for Vef,bF6 in ipairs({-1,1})do
local mhu=l7f(QbK,0,0,84,76)
local nbS={{2,44,10},{1,25,12},{5,10,11},{10,2,8},{34,18,12},{12,49,8}}
if bF6==1 then
local PNb={}
for oId=#nbS,1,-1 do table.insert(PNb,{84-nbS[oId][1],nbS[oId][2],nbS[(oId-2)%#nbS+1][3]})end
nbS=PNb
end
l7f(mhu,bF6<0 and 6 or 59,13,19,23,Bmz,4)
uW0(mhu,nbS,Bmz,10)
LOn(mhu,42+bF6*32,3,42+bF6*22,19,uxA,1.6)
end
l7f(QbK,16,25,52,42,IyG)
uW0(QbK,{{20,18},{62,18},{78,48},{64,73},{15,73},{5,47}},IyG,18)
Ev2(QbK,42,44,true)
local LMo=l7f(KvE,67,43,84,76)
LMo.Name,LMo.Rotation="Goob",10

for fpG=1.6,0,-1.6 do
local sOF=fpG>0 and uxA or TyS
for VuS,r88 in ipairs({{42,69,37,10},{47,71,14,8},{34,71,11,7},
{10,49,17,8},{11,55,14,8},{74,50,17,8},{73,55,14,8}})do
TOk(LMo,r88[1],r88[2],r88[3]+2*fpG,r88[4]+2*fpG,sOF)
end
l7f(LMo,12-fpG,10-fpG,60+2*fpG,55+2*fpG,sOF,6+fpG)
TOk(LMo,44,10,14+2*fpG,18+2*fpG,sOF)
end
TOk(LMo,41,21,13,14,uxA)
TOk(LMo,40,20,12,13,TyS)
l7f(LMo,34,13,14,8,TyS)
LOn(LMo,46,18,50,15,uxA,1.5)
LOn(LMo,50,15,51,10,uxA,1.5)
LOn(LMo,46,18,47,22,uxA,1.5)
for AQl,OSQ in ipairs({-1,1})do
local LSO=42+OSQ*20
local Hz0=OSQ<0 and nFE("FF4338")or nFE("583AFF")
TOk(LMo,LSO,52,10,8,nFE("DCBA80"))
TOk(LMo,LSO-2,51,2,2,Hz0)
TOk(LMo,LSO+2,51,2,2,Hz0)
TOk(LMo,LSO,54,2,2,Hz0)
end
Ev2(LMo,42,36,false)
return KvE
end
BAh.portraits={}
function BAh.decorate()
local bWw=BAh.fixed
BAh.fixed=true
local TWy=BAh.name=="Paper Scraps"
for JA0,T1p in ipairs(BAh.portraits)do
T1p.tv.Visible=not TWy
T1p.paper.Visible=TWy
if TWy and not T1p.badge then
T1p.badge=BAh.drawPaper(T1p.paper)
end
if TWy and BAh.paperImage and not T1p.image then
local mtf=Ugm("ImageLabel",T1p.paper,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
ScaleType=Enum.ScaleType.Fit,Image=BAh.paperImage})
T1p.image=mtf
local function YLj()
T1p.badge.Visible=not mtf.IsLoaded
end
mtf:GetPropertyChangedSignal("IsLoaded"):Connect(YLj)
YLj()
end
end
BAh.fixed=bWw
if TWy then BAh.loadPaper()end
end
local function J41(otA,HVv,kCX)
BAh.fixed=true
local WM8=l7f(otA,HVv,kCX,155,126)
local Hxp=l7f(WM8,0,0,155,126)
local xb0,Ldx=nFE("BDF47E"),nFE("232C2A")

LOn(Hxp,50,40,40,25,ika,4);LOn(Hxp,40,25,47,19,ika,4);LOn(Hxp,47,19,31,7,ika,4)
LOn(Hxp,62,40,70,7,ika,4)
l7f(Hxp,26,2,10,10,zjV,5,2);l7f(Hxp,65,2,10,10,zjV,5,2)
local FND=l7f(Hxp,12,35,125,75,nFE("7DAB56"),17,3)
FND.Rotation=-5
l7f(FND,0,0,120,70,nFE("C2E98D"),15,2)
l7f(FND,7,6,104,58,Ldx,12,2)
local B0f=l7f(FND,21,24,19,17,xb0,6);B0f.Rotation=-6
local Fhn=l7f(FND,69,22,19,16,xb0,6);Fhn.Rotation=-9
LOn(FND,19,18,42,21,xb0,3);LOn(FND,67,17,88,13,xb0,3)
LOn(FND,47,44,52,49,xb0,3);LOn(FND,52,49,60,49,xb0,3);LOn(FND,60,49,68,42,xb0,3)
for RUW=0,2 do LOn(FND,12+RUW*4,43,10+RUW*4,48,nFE("83AE72"),2)end
for PpP=0,2 do LOn(FND,91+PpP*4,40,89+PpP*4,45,nFE("83AE72"),2)end

local NF2=l7f(FND,66,-21,56,28)
NF2.Name="SantaHat"
NF2.Rotation=9
l7f(NF2,5,0,41,26,nFE("E83848"),13,2)
local yb2=l7f(NF2,32,3,27,14,nFE("AB2037"),7,2)
yb2.Rotation=34
l7f(NF2,26,2,15,15,nFE("E83848"),7)
LOn(NF2,11,13,15,7,nFE("FF8982"),3)
l7f(NF2,0,18,51,11,zjV,6,2)
l7f(NF2,49,10,15,15,zjV,8,2)
local ABo=l7f(Hxp,51,107,16,13,nFE("E83848"),3,2);ABo.Rotation=20
local XES=l7f(Hxp,70,105,16,13,nFE("E83848"),3,2);XES.Rotation=-22
l7f(Hxp,65,108,7,8,nFE("FFD477"),2,1)
local function RSU(Wlm)
local VtK=Wlm=="startled"or Wlm=="hurt"
local fVu=Wlm=="proud"
local pGL=VtK and 24 or(fVu and 7 or 17)
mtQ(B0f,0.13,{Size=UDim2.fromOffset(VtK and 13 or 19,pGL),Position=UDim2.fromOffset(21,32-pGL/2)})
mtQ(Fhn,0.13,{Size=UDim2.fromOffset(VtK and 13 or 19,pGL-1),Position=UDim2.fromOffset(69,30-pGL/2)})
mtQ(FND,0.16,{Rotation=VtK and 3 or(fVu and-10 or-5)})
end
BAh.fixed=false
BAh.caps[NF2]=true
NF2.Visible=BAh.name=="Christmas"
table.insert(BAh.portraits,{tv=Hxp,paper=l7f(WM8,0,0,155,126)})
BAh.decorate()
return WM8,RSU
end

if not NAV then return end
SsZ=Ugm("ScreenGui",nil,{Name="VeesController",ResetOnSpawn=false,
DisplayOrder=65,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
TQT.gui=SsZ
local AiT=LIM:FindFirstChild("PlayerGui")
while NAV and not AiT do AiT=LIM:WaitForChild("PlayerGui",1)end
if not NAV then return end
SsZ.Parent=AiT
PKQ.prepareFeedback()

mwz(SsZ.Destroying:Connect(function()
if not NAV then return end
TQT.gui=nil
TQT.stop()
end))
local function Kil()
if not NAV or(SsZ.Parent==AiT and AiT.Parent==LIM)then return end


task.defer(function()
if NAV and(SsZ.Parent~=AiT or AiT.Parent~=LIM)then TQT.stop()end
end)
end
mwz(SsZ:GetPropertyChangedSignal("Parent"):Connect(Kil))
mwz(AiT:GetPropertyChangedSignal("Parent"):Connect(Kil))
local YFT=Ugm("Frame",SsZ,{Visible=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1})
local tZL=true
local alK,bGc=664,581
local DUd=l7f(YFT,0,0,alK,bGc,ika,18)
DUd.Name="WindowShadow"
local BYp=l7f(YFT,0,0,alK,bGc,L7D,18,3)
BYp.Name="Controller"
local mAO=Ugm("UIScale",BYp,{Scale=1})
local WaD=Ugm("NumberValue",BYp,{Name="OpenAmount",Value=1})
local KwU=true
local ssG=Vector2.zero
local LWf=Ugm("NumberValue",BYp,{Value=0})
local wgh,NPq,UNa,AzO
local function iFb()
local qA8=YFT.AbsoluteSize
if qA8.X<1 or qA8.Y<1 then return end
local Mx4=alK+LWf.Value
BYp.Size=UDim2.fromOffset(Mx4,bGc)
if PKQ.grip then PKQ.grip.Position=UDim2.fromOffset(Mx4-32,bGc-32)end
local HQb=(PKQ.tight or PKQ.micro)and 4 or 16
local kE8=math.min(PKQ.values.Scale/100,(qA8.X-HQb)/Mx4,(qA8.Y-HQb)/bGc)
local yni=math.max(0.01,kE8)
local j3V=WaD.Value
local jz0=math.min(yni,48/Mx4)
mAO.Scale=jz0+(yni-jz0)*j3V
local VyN,NQ7=math.max(0,(qA8.X-Mx4*yni)/2),math.max(0,(qA8.Y-bGc*yni)/2)
local XxZ,Thy=math.max(0,VyN-4),math.max(0,NQ7-4)
PKQ.limitX,PKQ.limitY=XxZ,Thy
if not PKQ.dragging then
ssG=Vector2.new(XxZ*PKQ.values.X/1000,Thy*PKQ.values.Y/1000)
end
ssG=Vector2.new(math.clamp(ssG.X,-XxZ,XxZ),math.clamp(ssG.Y,-Thy,Thy))
if AzO then AzO(qA8.Y-NQ7-ssG.Y-bGc*yni)end

local w8j,Ud1=37-Mx4*jz0/2,34-bGc*jz0/2
BYp.Position=UDim2.fromOffset(w8j+(VyN+ssG.X-w8j)*j3V,Ud1+(NQ7+ssG.Y-Ud1)*j3V)
DUd.Visible=j3V>0 and PKQ.values.Shadow>0
DUd.BackgroundTransparency=1-j3V*PKQ.values.Shadow/100
DUd.Position=BYp.Position+UDim2.fromOffset(0,math.round(4*j3V))
DUd.Size=UDim2.fromOffset(Mx4*mAO.Scale,bGc*mAO.Scale)
if PKQ.alertGuard then PKQ.layoutAlerts()end


if NPq then

local gp7=qA8.Y-(T5U.TrueAFK and 122 or 80)
local uAB=math.max(0.01,math.min(0.8,(qA8.X-78)/266,(gp7-8)/280))
local u4u=qA8.X-8-266*uAB
local Vgr=math.clamp(qA8.Y*0.45-140*uAB,8,math.max(8,gp7-280*uAB))
local H2J,Zi3=VyN+ssG.X+alK*yni,NQ7+ssG.Y+(bGc-280)*yni/2
NPq.Scale=uAB+(yni-uAB)*j3V
wgh.Position=UDim2.fromOffset(u4u+(H2J-u4u)*j3V,Vgr+(Zi3-Vgr)*j3V)
end
end
mwz(WaD.Changed:Connect(iFb))
mwz(LWf.Changed:Connect(iFb))
local au6={}


do
local dc2,JX8,Xef
local G3v=-math.huge
local function Erm()
if dc2 then dc2:Destroy();dc2=nil end
end
function PKQ.refreshBlur()
local cws=PKQ.values.Blur
if not NAV or cws==0 or not KwU or T5U.TrueAFK then
if dc2 then Erm()end
return
end
if JX8 or(dc2 and dc2.Parent and dc2.Size==cws)then return end
local ANo=pcall(function()
if dc2 and not dc2.Parent then Erm()end
if not dc2 then
dc2=Instance.new("BlurEffect")
dc2.Name="VeeMenuBlur"
end
dc2.Size=cws
dc2.Parent=game:GetService("Lighting")
end)
if not ANo then
JX8=true
Erm()
qgB("Interface","Background blur is unavailable here.")
end
end
function PKQ.chime(qKn)
local y1k=PKQ.values.Chime
if not NAV or y1k==0 or Xef then return end
local bWZ=os.clock()
if not qKn and bWZ-G3v<1.25 then return end
G3v=bWZ
local yvd
local pQ2=pcall(function()
yvd=Instance.new("Sound")
yvd.SoundId="rbxasset://sounds/volume_slider.ogg"
yvd.Volume=y1k/100
game:GetService("SoundService"):PlayLocalSound(yvd)
end)
if yvd then yvd:Destroy()end
if not pQ2 then
Xef=true
qgB("Interface","Alert sounds are unavailable here.")
end
end
function PKQ.refreshEffects(lWK)
if not lWK or lWK=="Blur"then JX8=nil;PKQ.refreshBlur()end
if not lWK or lWK=="Chime"then Xef=nil end
end
PKQ.clearBlur=Erm
table.insert(au6,PKQ.refreshBlur)
end
local function fHD()
if PKQ.manual then PKQ.manual.reconcile()end
for BTi,kgu in ipairs(au6)do kgu()end
end
local S7i,xL5
PKQ.keyButtons={}
function PKQ.cancelBinding()
if xL5 then xL5=nil;fHD()end
end


function PKQ.onScreen(J9c)
local XSn,Yv6=J9c.AbsolutePosition,J9c.AbsoluteSize
local b0t=J9c
while b0t and b0t~=SsZ do
if not b0t.Visible or not b0t.Interactable then return false end
if b0t:IsA("ScrollingFrame")then
local DEb,EDS=b0t.AbsolutePosition,b0t.AbsoluteSize
if XSn.Y+Yv6.Y<=DEb.Y or XSn.Y>=DEb.Y+EDS.Y or XSn.X+Yv6.X<=DEb.X or XSn.X>=DEb.X+EDS.X then return false end
end
b0t=b0t.Parent
end
return b0t~=nil
end
function PKQ.beforeClick(QDh)
if PKQ.manual and PKQ.manual.capture and QDh.Name~="Manual_Assign key"then
PKQ.manual.capture=nil;PKQ.manual.paint()
end
PKQ.blurred=false
if S7i or PKQ.dragging or PKQ.resize then PKQ.endGesture()end
if PKQ.hint then PKQ.hint(nil,false)end
if xL5 and not PKQ.keyButtons[QDh]then
xL5=nil
fHD()
end
end
local function whq()
iFb()
BYp.Visible=KwU
end
mwz(YFT:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if PKQ.redraw then PKQ.redraw()else iFb()end
end));iFb()
local ZNT=l7f(BYp,0,0,alK,71,nFE("A32139"),17)
local cUf=l7f(ZNT,0,52,alK,19,nFE("A32139"))
BAh.headerParts={[ZNT]=true,[cUf]=true}
local FOQ=l7f(ZNT,0,69,alK,3,ika)

local k2v=l7f(ZNT,0,0,0,69)
k2v.Name="TitleDragArea"
k2v.Size=UDim2.new(1,-390,0,69)
k2v.Active=true
k2v.ZIndex=2
local JvD,XUO,wgU
k2v.InputBegan:Connect(function(RFB)
if PKQ.gestureBusy()then return end
if RFB.UserInputType==Enum.UserInputType.MouseButton1 or RFB.UserInputType==Enum.UserInputType.Touch then
PKQ.cancelBinding()
JvD,XUO,wgU=RFB,Vector2.new(RFB.Position.X,RFB.Position.Y),ssG
PKQ.dragging=true
end
end)

function PKQ.endGesture()
S7i=nil
if PKQ.dragging then
if PKQ.limitX>0 then PKQ.values.X=math.round(1000*ssG.X/PKQ.limitX)end
if PKQ.limitY>0 then PKQ.values.Y=math.round(1000*ssG.Y/PKQ.limitY)end
end
if PKQ.dragging or PKQ.resize then PKQ.save()end
PKQ.dragging,PKQ.resize,JvD=false,nil,nil
end
function PKQ.gestureBusy()
local xOj=JvD or(S7i and S7i.input)or(PKQ.resize and PKQ.resize.input)
if not xOj then return false end
if xOj.UserInputState==Enum.UserInputState.Cancel or xOj.UserInputState==Enum.UserInputState.End then
PKQ.endGesture()
return false
end
return true
end
do
local JeC=l7f(BYp,0,0,32,32,nil,0,0,"TextButton")
PKQ.grip=JeC
JeC.Name="ResizeWindow"
JeC.ZIndex=9
JeC.Selectable=false
LOn(JeC,16,28,28,16,Ik9,2)
LOn(JeC,22,28,28,22,Ik9,2)
JeC.InputBegan:Connect(function(gWb)
if gWb.UserInputType~=Enum.UserInputType.Touch and gWb.UserInputType~=Enum.UserInputType.MouseButton1 then return end
if PKQ.gestureBusy()then return end
PKQ.cancelBinding()
PKQ.resize={input=gWb,x=gWb.Position.X,y=gWb.Position.Y,start=mAO.Scale}
end)
end
local UXy=l7f(ZNT,17,12,48,45,nHe,12,2)
w3s(UXy,"tv",9,7,30,ika)
local B1y=CpR(ZNT,"Vee's Controller",78,6,375,37,31,zjV,IYx)
local Wt8=CpR(ZNT,"DANDY’S WORLD",79,43,350,15,13,nFE("FFE1A2"),FOV)
local kUU=l7f(ZNT,635,19,101,32,ika,14,0,"TextButton")
local dm9=l7f(kUU,8,11,9,9,vyf,5)
local fkt=CpR(kUU,"STANDBY",19,2,78,28,13,zjV,CxR,Enum.TextXAlignment.Center)
fkt.TextScaled=true
Ugm("UITextSizeConstraint",fkt,{MinTextSize=9,MaxTextSize=13})
local exY={FULL="Full Support",PARTIAL="Partial Support",["GUI ONLY"]="UI only",ERROR="Support Error"}
kUU.Name="SupportBadge"
Z0n(kUU,function()
local Pph,rno=TQT.supportStatus()
qgB("Executor · "..exY[Pph],rno)
end)
local Oe9=l7f(ZNT,790,17,38,36,ZAK,10,2,"TextButton")
PKQ.hintNames[Oe9]="Minimize"
PKQ.hintNames[kUU]="Support details"
w3s(Oe9,"minus",8,7,22,ika)
local gPb=l7f(YFT,12,12,50,44,nHe,12,2,"TextButton")
w3s(gPb,"tv",12,8,26,ika)
local pLG=l7f(gPb,36,6,8,8,vyf,4,1)
gPb.Visible=false
function PKQ.cancelDialogs()
if PKQ.closeModeMenu then PKQ.closeModeMenu()end
if PKQ.hint then PKQ.hint(nil,false)end
if PKQ.cancelSearch then PKQ.cancelSearch()end
if TQT.cancelProfile then TQT.cancelProfile()end
end
local function c7R(n1N)
local yGT=KtF:GetFocusedTextBox()
if yGT and yGT:IsDescendantOf(n1N)then yGT:ReleaseFocus(false)end
end
local yBG
local function Ggt(AvS)
if not YFT.Visible or not YFT.Interactable then return end
if type(AvS)~="boolean"then AvS=not KwU end
if KwU==AvS then return end
if not AvS then
if BAh.close then BAh.close(true)end
PKQ.cancelDialogs()
end
KwU=AvS
if PKQ.manual then PKQ.manual.visibility(AvS)end
PKQ.refreshBlur()
if PKQ.arrangeAlerts then PKQ.arrangeAlerts()end
if BAh.motion then BAh.motion()end
if UNa then UNa()end
if not AvS then c7R(BYp)end
PKQ.endGesture()
S7i,xL5=nil,nil
gPb.Visible=not AvS
gPb.ZIndex=2
BYp.Visible=true
BYp.Interactable=AvS
if AvS then
PKQ.refocus(gPb,PKQ.menuReturn or Oe9)
PKQ.menuReturn=nil
else
PKQ.menuReturn=PKQ.refocus(BYp,gPb)
end
if yBG then yBG()end
mtQ(WaD,AvS and 0.27 or 0.21,{Value=AvS and 1 or 0},whq,
AvS and Enum.EasingDirection.Out or Enum.EasingDirection.In)
if not AvS and PKQ.savePalette then PKQ.savePalette()end
end
Z0n(Oe9,function()Ggt(false)end);Z0n(gPb,function()Ggt(true)end)
mLn.DandyHubMenu=Ggt

BYp.ClipsDescendants=true
local CU5=Ugm("ScrollingFrame",BYp,{Name="Channels",Position=UDim2.fromOffset(0,73),
Size=UDim2.fromOffset(184,443),BackgroundTransparency=0,BackgroundColor3=ika,BorderSizePixel=0,
Active=true,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,
ScrollBarThickness=4,ScrollBarImageColor3=Ik9,ScrollBarImageTransparency=0.25,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,516)})
BAh.set(CU5,"BackgroundColor3",L7D)
local eCA=l7f(BYp,184,73,2,443,ika)
eCA.Name="ChannelsEdge"
local MJW=l7f(BYp,0,0,0,0)
local wQb,N1l,nlG={},{},{}
local wMk={
{"Farm","tv",nHe},{"Tuning","sliders-horizontal",ZAK},{"Assist","zap",vyf},
{"Visuals","eye",wk6},{"Twisteds","ghost",p7a},{"Trinkets","gem",vyf},
{"Manual","keyboard",nHe},{"Find","search",wk6},{"Interface","palette",nHe},{"Settings","settings",Egz},
}


do
local xG0=l7f(BYp,0,0,171,31,ika,7,1)
xG0.Name="ControlHint"
xG0.Visible,xG0.ZIndex=false,22
local Kwm=CpR(xG0,"",7,0,157,31,14,zjV,CxR,Enum.TextXAlignment.Center)
Kwm.TextScaled=true
PKQ.fit[Kwm]=Ugm("UITextSizeConstraint",Kwm,{MinTextSize=11,MaxTextSize=15})
local LhG
function PKQ.hint(QcN,vaq)
if not vaq then
if not QcN or QcN==LhG then xG0.Visible=false;LhG=nil end
return
end
local LD1=PKQ.hintNames[QcN]
if BAh.editorOpen and PKQ.editor and not QcN:IsDescendantOf(PKQ.editor.layer)then return end
if not LD1 or not PKQ.values.Hints or not KwU or not YFT.Interactable then return end
if QcN.Parent==CU5 and(not PKQ.compact or tZL or BAh.editorOpen)then return end
local K4K=QcN
while K4K and K4K~=BYp do
if not K4K.Visible or not K4K.Interactable then return end
K4K=K4K.Parent
end
if not K4K then return end
local CG1=math.max(0.01,mAO.Scale)
local ioS=(QcN.AbsolutePosition-BYp.AbsolutePosition)
local svb=QcN.AbsoluteSize
local WXt,HXe=ioS.X/CG1,ioS.Y/CG1
if QcN.Parent==CU5 then
WXt,HXe=WXt+svb.X/CG1+5,HXe+(svb.Y/CG1-31)*0.5
else
WXt=WXt+svb.X/(CG1*2)-85
HXe=HXe>=42 and HXe-36 or HXe+svb.Y/CG1+5
end
LhG=QcN
Kwm.Text=LD1
xG0.Position=UDim2.fromOffset(math.clamp(WXt,4,alK-175),math.clamp(HXe,4,bGc-35))
xG0.Visible=true
end
mwz(eeh:GetPropertyChangedSignal("SelectedObject"):Connect(function()
PKQ.hint(nil,false)
local OXw=eeh.SelectedObject
if OXw and PKQ.hintNames[OXw]then PKQ.hint(OXw,true)end
end))
end
local tid
function PKQ.location()
local jM1="DANDY’S WORLD"
if PKQ.modeCaption then

local LpT=PKQ.micro and not tZL and tid and("· "..tid)or"Advanced"
if PKQ.modeCaption.Text~=LpT then PKQ.modeCaption.Text=LpT end
end
if not tZL and tid and not BAh.editorOpen then
if PKQ.compact then
jM1=PKQ.tight and tid:upper()or jM1.." / "..tid:upper()
elseif Wt8.Size.X.Offset>=250 then
jM1..="  /  BROADCAST DESK"
end
end
Wt8.Text=jM1
end
local function yHj(ZcT)
if tid==ZcT then return end
if PKQ.destination then PKQ.destination.Visible=false end
local mEh=tid
if mEh then
c7R(wQb[mEh])
PKQ.cancelDialogs()
end
S7i=nil
if xL5 then xL5=nil;fHD()end
tid=ZcT
if PKQ.manual then PKQ.manual.page(ZcT)end
if not tZL then
PKQ.lastPage=ZcT
if mEh then PKQ.saveControls()end
end
PKQ.location()
if BAh.motion then BAh.motion()end
if ZcT=="Find"and PKQ.enterSearch then PKQ.enterSearch()end
if PKQ.revealTab then PKQ.revealTab()end
if UNa then UNa()end
local T42=UDim2.fromOffset(13,83)
local aVn=mEh and nlG[ZcT].index<nlG[mEh].index and-1 or 1
for jXr,Frj in pairs(N1l)do
local DDa=jXr==ZcT
if mEh and jXr~=mEh and not DDa then
if Frj.Visible then Frj.Visible=false end
continue
end
local z1s=nlG[jXr]
z1s.mark.Visible=DDa
BAh.set(z1s.button,"BackgroundColor3",DDa and z1s.color or ZEj)
BAh.set(z1s.title,"TextColor3",DDa and ika or zjV)
if DDa then BAh.set(z1s.mark,"BackgroundColor3",ika)end
z1s.active.Visible=DDa
z1s.idle.Visible=not DDa
Frj.Interactable=DDa
if DDa then
if not Frj.Visible and mEh then
Frj.Position=T42+UDim2.fromOffset(aVn*18,0)
Frj.GroupTransparency=1
end
Frj.ZIndex=2
Frj.Visible=true
mtQ(Frj,mEh and 0.19 or 0,{Position=T42,GroupTransparency=0})
elseif mEh==jXr then
Frj.ZIndex=1
mtQ(Frj,0.13,{Position=T42+UDim2.fromOffset(-aVn*12,0),GroupTransparency=1},function()
if tid~=jXr then Frj.Visible=false end
end)
else
Frj.Visible=false
end
end
end
local YPs={[4]=true,[7]=true}
local function yN3(dek)
local TBw=0
if dek>=4 then TBw+=14 end
if dek>=7 then TBw+=14 end
return 12+(dek-1)*44+TBw
end
local iGa={}
for Tyc,jFj in ipairs(wMk)do
local obi,EWQ,EOA=jFj[1],jFj[2],jFj[3]
local cvf=yN3(Tyc)
if YPs[Tyc]then
local ciZ=l7f(CU5,18,cvf-11,148,2,hgM,1)
ciZ.Name="SidebarSplit"..Tyc
iGa[#iGa+1]={bar=ciZ,index=Tyc}
end
local UkD=l7f(CU5,14,cvf,154,38,ZEj,9,0,"TextButton")
UkD.Name=obi
local TwB=l7f(UkD,10,9,20,20)
PKQ.hintNames[UkD]=obi
local vxj=w3s(TwB,EWQ,0,0,20,EOA,ZEj)
local fzw=w3s(TwB,EWQ,0,0,20,ika,EOA)
local Jwg=CpR(UkD,obi,39,0,101,38,16,zjV,CxR)
local IsB=l7f(UkD,143,10,3,18,ika,2)
PKQ.symbols[IsB]=UkD
nlG[obi]={button=UkD,title=Jwg,index=Tyc,mark=IsB,icon=TwB,idle=vxj,active=fzw,color=EOA}

local bmE=l7f(MJW,13,83,638,489,nil,0,0,"CanvasGroup")
bmE.Name,bmE.Visible=obi.."Channel",false
N1l[obi]=bmE
wQb[obi]=l7f(bmE,4,4,630,415)
Z0n(UkD,function()yHj(obi)end)
end
local Ran=CpR(CU5,"[K] Hide menu",14,yN3(#wMk)+46,154,24,12,Ik9,FOV,Enum.TextXAlignment.Center)
Ran.BackgroundTransparency=0
BAh.set(Ran,"BackgroundColor3",L7D)
BAh.set(Ran,"TextColor3",Ik9)


function PKQ.revealTab()
if not tid or tZL then return end
local ttg=nlG[tid].button.Position.Y.Offset
local UBK=CU5.CanvasPosition.Y
local sLX=CU5.Size.Y.Offset
if ttg<UBK+4 or ttg+41>UBK+sLX then
CU5.CanvasPosition=Vector2.new(0,math.max(0,ttg-math.floor(sLX/2)))
end
end
local function ngx(omH,imY,bbh,LuQ,WpL,TJy,HJV,l9x)
local GIk=l7f(omH,imY,bbh,LuQ,WpL,ZEj,13,2)
w3s(GIk,HJV,14,12,20,l9x);CpR(GIk,TJy,42,6,LuQ-55,32,21,zjV,IYx)
l7f(GIk,12,43,LuQ-24,2,ika)
local O3a=Ugm("ScrollingFrame",GIk,{Position=UDim2.fromOffset(9,52),Size=UDim2.fromOffset(LuQ-18,WpL-60),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Ik9,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,0)})
local SKl={body=O3a,w=LuQ-25,y=0,box=GIk,baseHeight=WpL,title=TJy}
SKl.slots={}
for qce,jiw in pairs(wQb)do
if omH==jiw then SKl.page=qce end
end
SKl.page=SKl.page or"Farm"
SKl.dense=SKl.page~="Manual"and SKl.page~="Twisteds"and SKl.page~="Find"and SKl.page~="Interface"and TJy~="Profiles"
PKQ.panels[GIk]=SKl
return SKl
end
local function xQO(IRm,j33,PxW,uow)
local Mby=l7f(IRm.body,1,IRm.y+1,IRm.w-1,j33,PxW,7,0,uow)
if IRm.dense then table.insert(IRm.slots,Mby)end
IRm.y+=j33+(IRm.gap or 6);IRm.body.CanvasSize=UDim2.fromOffset(0,IRm.y)
return Mby
end
PKQ.help={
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
function PKQ.register(eMT,TV2,A50,Xj6,GtG,K9R,zsR)
local VIm=K9R and K9R.title or eMT.title
local AVz={key=Xj6,title=A50,page=eMT.page,row=TV2,list=eMT,section=VIm,pref=K9R}
AVz.help=GtG or PKQ.help[Xj6]or("Open "..eMT.page.." to adjust this setting.")
AVz.match=(A50.." "..Xj6.." "..eMT.page.." "..VIm):lower()
AVz.compact=AVz.match:gsub("%s+","")
AVz.suffix=zsR
if Xj6=="autokey"or Xj6=="menukey"then AVz.match..=" keybind keyboard shortcut"end
table.insert(PKQ.index,AVz)
PKQ.known[Xj6]=true
end
local function pkn(G4Z)
if G4Z and not TQT.support.key then
qgB("Keyboard unavailable","This executor cannot drive the character.")
return
end
T5U.Autoplay=G4Z
TQT.checkContext()
end
local function iPE(tp1)
T5U[tp1]=not T5U[tp1]
PKQ.saveControls()
if tp1=="SprintBoost"then
if not T5U.SprintBoost then TQT.resetBoost()end
Wmi.syncStamina()
end
fHD()
end
local function qvy(Tis,aqa,rnR,o2O)
local EOW=Tis.toggleHeight or 36
local AGY=xQO(Tis,EOW,hgM,"TextButton")
PKQ.register(Tis,AGY,aqa,rnR,o2O)
if o2O then
CpR(AGY,aqa,11,5,137,25,17,zjV,CxR)
CpR(AGY,o2O,11,32,Tis.w-20,23,14,Ik9,CxR)
else
CpR(AGY,aqa,10,0,Tis.w-62,EOW,15)
end
local G3D=l7f(AGY,Tis.w-45,o2O and 9 or(EOW-18)/2,34,18,ika,9,1)
local y9u=l7f(G3D,3,3,12,12,Ik9,6)
PKQ.symbols[G3D]=AGY
PKQ.symbols[y9u]=G3D
local Hab
table.insert(au6,function()
local hLp=T5U[rnR]
if hLp==Hab then return end
local IrS=Hab~=nil and KwU and 0.15 or 0
Hab=hLp
mtQ(G3D,IrS,{BackgroundColor3=hLp and nHe or ika})
mtQ(y9u,IrS,{BackgroundColor3=hLp and ika or Ik9,Position=UDim2.fromOffset(hLp and 19 or 3,3)})
end)
Z0n(AGY,function()iPE(rnR)end)
return AGY
end

local rG1={autokey=Enum.KeyCode.P,menukey=Enum.KeyCode.K}
local lyP=wQb.Farm
local Aeq=l7f(lyP,0,0,630,141,nFE("C8EEDC"),15,2)

for lAv=0,9 do
for wqR=0,5 do
local QMZ=lAv<4 and 2 or 3
l7f(Aeq,371+lAv*24+(wqR%2)*7,10+wqR*23,QMZ,QMZ,nFE("8BC9B0"),2)
end
end
do
local GSA,sMe=w3s(Aeq,BAh.symbol(),427,30,28,nFE("347059"))
local xMq,H3a=w3s(Aeq,"sparkle",597,95,18,nFE("347059"))
PKQ.heroLeft,PKQ.heroRight=GSA,xMq
local gN4={}
local LJF
local function CI7()
for FcX,JlD in ipairs(gN4)do JlD:Cancel()end
table.clear(gN4)
GSA.Position,GSA.Rotation=UDim2.fromOffset(427,30),0
xMq.Position,xMq.Rotation=UDim2.fromOffset(597,95),0
end
local function q4C(WSM,BmJ,pJx,mC0,y7t)
local ZXj=iR1:Create(WSM,TweenInfo.new(y7t*100/PKQ.values.Speed,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
{Position=UDim2.fromOffset(BmJ,pJx),Rotation=mC0})
table.insert(gN4,ZXj)
ZXj:Play()
end
function BAh.motion()
local irM=BAh.symbol()
if irM~=LJF then
CI7()
LJF=irM
sMe(irM)
H3a(irM=="heart"and"heart"or irM=="snow"and"snow"or"sparkle")
end
local oHr=NAV and GSA.Visible and KwU and tid=="Farm"and MJW.Visible and not T5U.TrueAFK and not PKQ.reduced()
if oHr and#gN4==0 then
q4C(GSA,430,irM=="snow"and 41 or 22,irM=="snow"and 58 or-14,1.65)
q4C(xMq,594,102,24,1.28)
elseif not oHr and#gN4>0 then CI7()end
end
TQT.stopThemeMotion=CI7
table.insert(au6,BAh.motion)
end
local xsj,Ctu=J41(Aeq,450,5)
local xGo=l7f(Aeq,17,9,63,21,nFE("17483B"),7)
w3s(xGo,"mic",6,3,15,nHe)
CpR(xGo,"CUE",26,0,34,21,14,zjV,FOV)
local jtg=CpR(Aeq,"Standby",234,9,180,21,15,nFE("17483B"),CxR)

local function E8N(Tcp,u5m,kUB,FrL)
local Lto=l7f(Tcp,u5m,kUB,12,12)
LOn(Lto,2,4,6,8,FrL,1.8)
LOn(Lto,6,8,10,4,FrL,1.8)
return Lto
end
local function nWV(yAL,zFh,i0E,iH6)
local zGF=l7f(yAL,zFh,i0E,14,14)
LOn(zGF,2,8,5.5,11.5,iH6,2)
LOn(zGF,5.5,11.5,12,3.5,iH6,2)
return zGF
end
local OOO={
{id="Extractor",label="Extractor",color=nHe,desc="Mainly machines, light gifting"},
{id="Distractor",label="Distractor",color=ZAK,desc="Pull & kite Twisteds off team"},
{id="Survivalist",label="Survivalist",color=vyf,desc="Survive, mainly gifts + safe gens"},
{id="AbsoluteGrind",label="ABSOLUTE GRIND",color=p7a,desc="Solo max Ichor/min · speed & capsules"},
}
local function P0H(zWd)
for CzA,Vab in ipairs(OOO)do if Vab.id==zWd then return Vab end end
return OOO[1]
end
local JUt=l7f(BYp,0,0,0,0,nil,0,0,"TextButton")
JUt.Name="PlayModeBackdrop"
JUt.Size=UDim2.fromScale(1,1)
JUt.Visible=false
JUt.ZIndex=29
local b2j=8+#OOO*45+4
local VoV=l7f(BYp,0,0,234,b2j,ika,12,2,"CanvasGroup")
VoV.Name="PlayModeMenu"
VoV.Visible=false
VoV.GroupTransparency=1
VoV.ZIndex=30
local rpb={}
local O4C,hC0,JK3=false,nil,0
local function ZRo(p2K)
if not O4C and not VoV.Visible then return end
O4C=false
JUt.Visible=false
local O3v=(p2K or PKQ.reduced())and 0 or 0.13
if hC0 then
mtQ(hC0,O3v,{Rotation=0})
hC0=nil
end
if O3v==0 then
VoV.GroupTransparency=1
VoV.Visible=false
else
mtQ(VoV,O3v,{GroupTransparency=1,Position=UDim2.fromOffset(VoV.Position.X.Offset,JK3-6)},function()
if not O4C then VoV.Visible=false end
end,Enum.EasingDirection.In)
end
end
PKQ.closeModeMenu=ZRo
Z0n(JUt,function()ZRo(false)end)
local function oSu(RtP,HoC)
if O4C and VoV:GetAttribute("Anchor")==RtP.Name then
ZRo(false)
return
end
if hC0 and hC0~=HoC then
mtQ(hC0,PKQ.reduced()and 0 or 0.12,{Rotation=0})
end
local qB8=math.max(0.01,mAO.Scale)
local H4f=(RtP.AbsolutePosition-BYp.AbsolutePosition)/qB8
local z55=RtP.AbsoluteSize/qB8

local e2G=math.clamp(H4f.X,8,math.max(8,alK-242))
local nDU=H4f.Y+z55.Y+6
local vbZ=false
if nDU+b2j>bGc-8 then
nDU=math.max(8,H4f.Y-(b2j+6))
vbZ=true
end
O4C=true
hC0=HoC
JK3=nDU
VoV:SetAttribute("Anchor",RtP.Name)
JUt.Visible=true
VoV.Visible=true
local dAD=PKQ.reduced()and 0 or 0.18
if dAD==0 then
VoV.Position=UDim2.fromOffset(e2G,nDU)
VoV.GroupTransparency=0
if HoC then HoC.Rotation=180 end
else
VoV.Position=UDim2.fromOffset(e2G,nDU+(vbZ and 8 or-8))
VoV.GroupTransparency=1
mtQ(VoV,dAD,{Position=UDim2.fromOffset(e2G,nDU),GroupTransparency=0},nil,Enum.EasingDirection.Out)
if HoC then mtQ(HoC,dAD,{Rotation=180},nil,Enum.EasingDirection.Out)end
end
end
for m4x,k8K in ipairs(OOO)do
local UfI=l7f(VoV,8,8+(m4x-1)*45,218,41,ZEj,8,1,"TextButton")
UfI.Name="ModeOpt_"..k8K.id
UfI.ZIndex=31
local y2e=l7f(UfI,10,15,10,10,k8K.color,5)
y2e.ZIndex=32
local GS4=CpR(UfI,k8K.label or k8K.id,28,3,156,19,14,zjV,CxR)
GS4.ZIndex=32
local YLT=CpR(UfI,k8K.desc,28,21,178,16,11,Ik9,CxR)
YLT.ZIndex=32
local m83=nWV(UfI,194,14,k8K.color)
m83.ZIndex=32
for cJB,jmh in ipairs(m83:GetChildren())do if jmh:IsA("GuiObject")then jmh.ZIndex=32 end end
rpb[k8K.id]={btn=UfI,check=m83,color=k8K.color}
UfI.MouseEnter:Connect(function()
if T5U.PlayMode~=k8K.id then mtQ(UfI,PKQ.reduced()and 0 or 0.1,{BackgroundColor3=hgM})end
end)
UfI.MouseLeave:Connect(function()
if T5U.PlayMode~=k8K.id then mtQ(UfI,PKQ.reduced()and 0 or 0.1,{BackgroundColor3=ZEj})end
end)
Z0n(UfI,function()
T5U.PlayMode=k8K.id
PKQ.saveControls()
ZRo(false)
fHD()
end)
end
local U9j=l7f(Aeq,86,9,140,21,nFE("17483B"),7,0,"TextButton")
U9j.Name="HeroPlayMode"
local jfm=l7f(U9j,8,7,7,7,nHe,4)
local GM5=CpR(U9j,"Extractor",20,0,100,21,12,zjV,CxR)
GM5.TextScaled=true
Ugm("UITextSizeConstraint",GM5,{MinTextSize=8,MaxTextSize=12})
local qWE=E8N(U9j,122,5,Ik9)
PKQ.hintNames[U9j]="Autoplay mode"
Z0n(U9j,function()oSu(U9j,qWE)end)
PKQ.heroModeBtn=U9j
local i26=CpR(Aeq,"Farm paused",16,30,405,48,41,ika,IYx)
local vtF=l7f(Aeq,18,86,164,42,ika,9,1,"TextButton")
local I6F,tJd=w3s(vtF,"play",10,12,17,nHe)
local nvW=CpR(vtF,"Start farm",34,4,85,33,16,zjV)
nvW.TextScaled=true
Ugm("UITextSizeConstraint",nvW,{MinTextSize=11,MaxTextSize=16})
local Itb=CpR(vtF,"[P]",122,4,36,33,14,Ik9,FOV,Enum.TextXAlignment.Center)

local kUl
do
PKQ.decisionHost=l7f(Aeq,198,86,245,42)
local HWa=CpR(PKQ.decisionHost,"Detecting Toon…",0,10,245,22,17,ika,CxR)
local M5y=CpR(PKQ.decisionHost,"",0,22,245,18,14,nFE("17483B"),CxR)
PKQ.decision={HWa,M5y}
for ddV,FfS in ipairs({{HWa,17},{M5y,14},{Itb,14}})do
FfS[1].TextScaled=true
Ugm("UITextSizeConstraint",FfS[1],{MinTextSize=8,MaxTextSize=FfS[2]})
end
M5y.Visible=false
local function mWa(l5F,qQQ,yBl)
l5F.Text=qQQ
l5F.Visible=true
mtQ(l5F,0,{TextTransparency=1,Position=UDim2.fromOffset(0,yBl+4)})
mtQ(l5F,0.22,{TextTransparency=0,Position=UDim2.fromOffset(0,yBl)})
end
local LDw,A8S
kUl=function(Jav,HcH)
if LDw==Jav and A8S==HcH then return end
local jyu=HcH==""and 10 or 0
if LDw~=Jav then
mWa(HWa,Jav,jyu)
elseif(A8S=="")~=(HcH=="")then
mtQ(HWa,0.22,{Position=UDim2.fromOffset(0,jyu),TextTransparency=0})
end
if HcH~=""and(A8S~=HcH or LDw~=Jav)then
mWa(M5y,HcH,22)
elseif HcH==""and M5y.Visible then
mtQ(M5y,0.12,{TextTransparency=1},function()M5y.Visible=false end)
end
LDw,A8S=Jav,HcH
end
end
Z0n(vtF,function()pkn(not T5U.Autoplay);fHD()end)
local L6I
function PKQ.shortKey(D4W)
local PjE=D4W.Name
if PjE:sub(1,6)=="Keypad"then
for MhB,ol2 in ipairs({"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"})do
if PjE=="Keypad"..ol2 then return"Num"..(MhB-1)end
end
end
local Ufu=({LeftControl="LCtrl",RightControl="RCtrl",RightShift="RShft",LeftShift="LShft",
CapsLock="Caps",PageUp="PgUp",PageDown="PgDn",BackSlash="\\",Backquote="`",Semicolon=";",
LeftBracket="[",RightBracket="]",Period=".",Comma=",",Equals="=",Minus="-",Slash="/"})[PjE]
return Ufu or(#PjE>5 and PjE:sub(1,4).."…"or PjE)
end
table.insert(au6,function()
if T5U.Autoplay~=L6I then
if L6I~=nil and KwU and tid=="Farm"and not PKQ.reduced()then
mtQ(xsj,0.10,{Rotation=T5U.Autoplay and-5 or 3},function()
mtQ(xsj,0.19,{Rotation=0})
end)
end
BAh.set(pLG,"BackgroundColor3",T5U.Autoplay and nHe or vyf)
L6I=T5U.Autoplay
i26.Text=T5U.Autoplay and"Farm running"or"Farm paused"
nvW.Text=T5U.Autoplay and"Stop farm"or"Start farm"
tJd(T5U.Autoplay and"square"or"play")
end
local tl8=TQT.supportStatus()
if PKQ.level~=tl8 then
PKQ.level=tl8
fkt.Text=exY[tl8]or tl8
local HBB=tl8=="FULL"and nHe or(tl8=="PARTIAL"and vyf or ZAK)
BAh.set(dm9,"BackgroundColor3",HBB)
end
if PKQ.menuKey~=rG1.menukey or PKQ.farmKey~=rG1.autokey then
PKQ.menuKey,PKQ.farmKey=rG1.menukey,rG1.autokey
Ran.Text="["..PKQ.shortKey(rG1.menukey).."] Hide menu"
Itb.Text="["..PKQ.shortKey(rG1.autokey).."]"
end
end)

local qmJ={
{depth=1,label="Low",budget=6,color=Ik9,desc="Depth 1 · Live only"},
{depth=2,label="Medium",budget=10,color=wk6,desc="Depth 2 · 0.85s lookahead"},
{depth=3,label="High",budget=14,color=nHe,desc="Depth 3 · 1.25s + handoff"},
{depth=4,label="Ultra",budget=20,color=vyf,desc="Depth 4 · 1.65s deep"},
}
local czX=l7f(lyP,0,155,630,54,ZEj,12,2)
czX.Name="ThinkEffortBar"
local qqZ=czX:FindFirstChildOfClass("UIStroke")

local yv8=l7f(czX,0,0,630,54,nil,12,0)
yv8.ClipsDescendants=true
yv8.ZIndex=1
local XCX=Instance.new("Frame")
XCX.Name="UltraSweep"
XCX.BorderSizePixel=0
XCX.BackgroundColor3=nFE("FFE999")
XCX.BackgroundTransparency=1
XCX.Size=UDim2.new(0,170,1,24)
XCX.Position=UDim2.new(0,-190,0,-12)
XCX.Rotation=16
XCX.ZIndex=1
XCX.Parent=yv8
local qgZ=Instance.new("UIGradient")
qgZ.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.45,0.72),
NumberSequenceKeypoint.new(0.55,0.62),
NumberSequenceKeypoint.new(1,1),
})
qgZ.Parent=XCX

local GyL=w3s(czX,"cpu",16,11,16,nHe)
GyL.ZIndex=2
local mSR=CpR(czX,"Thinking effort",38,7,112,22,14,zjV,CxR)
mSR.ZIndex=2
local ocr=CpR(czX,"Depth 3 · 1.25s + handoff",148,7,260,22,12,Ik9,CxR)
ocr.ZIndex=2
local UFk=l7f(czX,502,7,112,22,nFE("17483B"),7,0)
UFk.ZIndex=2
local YFA=Ugm("UIScale",UFk,{Scale=1})
local Mpq=l7f(UFk,9,7,8,8,nHe,4)
Mpq.ZIndex=3
local UAH=CpR(UFk,"High · 14ms",22,0,84,22,12,zjV,FOV)
UAH.ZIndex=3

local KaB=598
local XsK=l7f(czX,16,38,KaB,5,ika,3)
XsK.ZIndex=2
local nne=l7f(XsK,0,0,1,5,nHe,3)
nne.ZIndex=2
local TB5={}
for L8B=1,4 do
local C7x=(L8B-1)/3
local FWF=math.round(C7x*KaB)-1
local OVi=l7f(XsK,math.clamp(FWF,0,KaB-2),-2,2,9,hgM,1)
OVi.ZIndex=2
TB5[L8B]=OVi
end
local PP8=l7f(XsK,-6,-4,13,13,vyf,99,0)
PP8.AnchorPoint=Vector2.new(0.5,0.5)
PP8.BackgroundTransparency=1
PP8.ZIndex=2
local rmh=Instance.new("UIStroke")
rmh.Thickness=2
rmh.Color=vyf
rmh.Transparency=1
rmh.Parent=PP8
local amM=l7f(XsK,-6,-4,13,13,zjV,7,2)
amM.ZIndex=3
PKQ.symbols[XsK]=czX
PKQ.symbols[nne]=XsK
PKQ.symbols[amM]=czX
PKQ.symbols[amM:FindFirstChildOfClass("UIStroke")]=amM
local HRq=l7f(czX,10,29,610,24,nil,0,0,"TextButton")
HRq.Name="ThinkEffortSlider"
HRq.Selectable=true
HRq.ZIndex=4
PKQ.smallInputs=PKQ.smallInputs or oIa()
PKQ.smallInputs[HRq]=24
local function Bw7(UtZ)
local OWX=qmJ[math.clamp(math.floor(UtZ+0.5),1,4)]
T5U.ThinkDepth=OWX.depth
T5U.ThinkBudgetMs=OWX.budget
PKQ.saveControls()
fHD()
end
local YSh=false
local function mPj(E4w)
local Gco=math.clamp((E4w-XsK.AbsolutePosition.X)/math.max(XsK.AbsoluteSize.X,1),0,1)
local ch5=math.floor(Gco*3+0.5)+1
if qmJ[ch5].depth~=T5U.ThinkDepth or qmJ[ch5].budget~=T5U.ThinkBudgetMs then
Bw7(ch5)
end
end
HRq.InputBegan:Connect(function(lHh)
if lHh.UserInputType==Enum.UserInputType.MouseButton1 or lHh.UserInputType==Enum.UserInputType.Touch then
YSh=true
mPj(lHh.Position.X)
end
end)
mwz(TQT.input.InputChanged:Connect(function(Ckk)
if YSh and(Ckk.UserInputType==Enum.UserInputType.MouseMovement or Ckk.UserInputType==Enum.UserInputType.Touch)then
mPj(Ckk.Position.X)
end
end))
mwz(TQT.input.InputEnded:Connect(function(kGx)
if YSh and(kGx.UserInputType==Enum.UserInputType.MouseButton1 or kGx.UserInputType==Enum.UserInputType.Touch)then
YSh=false
end
end))
PKQ.steps[HRq]=function(A2V)Bw7((tonumber(T5U.ThinkDepth)or 3)+A2V)end
local function Dkt(Z9k)
if PKQ.reduced()or not KwU then return end

XCX.Position=UDim2.new(0,-190,0,-12)
XCX.BackgroundTransparency=0.08
local enS=iR1:Create(XCX,TweenInfo.new(0.58,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Position=UDim2.new(0,yv8.Size.X.Offset+40,0,-12),
BackgroundTransparency=1,
})
enS:Play()

if qqZ then
qqZ.Color=vyf
qqZ.Thickness=2.6
iR1:Create(qqZ,TweenInfo.new(0.65,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=nFE("786428"),
Thickness=2,
}):Play()
end

YFA.Scale=1
local nza=iR1:Create(YFA,TweenInfo.new(0.14,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.09})
nza:Play()
nza.Completed:Once(function()
iR1:Create(YFA,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
end)

PP8.Position=UDim2.fromOffset(Z9k,2.5)
PP8.Size=UDim2.fromOffset(13,13)
rmh.Transparency=0.15
iR1:Create(PP8,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Size=UDim2.fromOffset(38,38),
}):Play()
iR1:Create(rmh,TweenInfo.new(0.52,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
Transparency=1,
}):Play()
end
local GoP,dyG
table.insert(au6,function()
local FEQ=math.clamp(math.floor((tonumber(T5U.ThinkDepth)or 3)+0.5),1,4)
local HNj=math.clamp(tonumber(T5U.ThinkBudgetMs)or qmJ[FEQ].budget,4,20)
local ekG=FEQ..":"..HNj
if ekG==GoP then return end
local kQQ=dyG
local fpa=GoP==nil
local Jb1=(not fpa and KwU and not PKQ.reduced())and 0.18 or 0
GoP,dyG=ekG,FEQ
local tnM=qmJ[FEQ]
local bIX=(FEQ-1)/3
local rfb=math.round(bIX*XsK.Size.X.Offset)
mtQ(nne,Jb1,{Size=UDim2.fromOffset(math.max(1,rfb),5),BackgroundColor3=tnM.color})
mtQ(amM,Jb1,{Position=UDim2.fromOffset(rfb-6,-4)})
BAh.set(Mpq,"BackgroundColor3",tnM.color)
BAh.set(UFk,"BackgroundColor3",FEQ==4 and nFE("3A3014")or nFE("17483B"))
for QdK,BUw in ipairs(GyL:GetDescendants())do
if BUw:IsA("UIStroke")then BAh.set(BUw,"Color",tnM.color)
elseif BUw:IsA("Frame")and BUw.BackgroundTransparency<1 then BAh.set(BUw,"BackgroundColor3",tnM.color)end
end
UAH.Text=("%s · %dms"):format(tnM.label,HNj)
ocr.Text=tnM.desc
if FEQ==4 and kQQ and kQQ<4 then
Dkt(rfb)
elseif FEQ<4 and qqZ then
if Jb1>0 then
iR1:Create(qqZ,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
Color=ika,
Thickness=2,
}):Play()
else
qqZ.Color=ika
qqZ.Thickness=2
end
end
end)
PKQ.thinkBar,PKQ.thinkFxClip,PKQ.thinkTrack,PKQ.thinkPill,PKQ.thinkMeta,PKQ.thinkHit,PKQ.thinkTicks=
czX,yv8,XsK,UFk,ocr,HRq,TB5
PKQ.panels=PKQ.panels or{}

local VRU=l7f(lyP,-3,223,636,269,nil,0,0,"CanvasGroup")
local XTm=ngx(VRU,3,4,321,260,"Floor routine","list-checks",ZAK)
local KrB=xQO(XTm,36,hgM)
CpR(KrB,"Play mode",10,0,130,36,15,zjV)
local Y90=l7f(KrB,XTm.w-166,5,158,26,ika,8,1,"TextButton")
Y90.Name="AdvancedPlayMode"
local BOJ=l7f(Y90,9,8,9,9,nHe,5)
local G5m=CpR(Y90,"Extractor",24,0,112,26,12,zjV,CxR)
G5m.TextScaled=true
Ugm("UITextSizeConstraint",G5m,{MinTextSize=9,MaxTextSize=12})
local J5U=E8N(Y90,138,7,Ik9)
Z0n(Y90,function()oSu(Y90,J5U)end)
do
local zFA
table.insert(au6,function()
local XDB=T5U.PlayMode or"Extractor"
if XDB==zFA then return end
zFA=XDB
local zw0=P0H(XDB)
GM5.Text=zw0.label or zw0.id
G5m.Text=zw0.label or zw0.id
BAh.set(jfm,"BackgroundColor3",zw0.color)
BAh.set(BOJ,"BackgroundColor3",zw0.color)
for vIT,xrd in pairs(rpb)do
local OXb=vIT==zw0.id
xrd.check.Visible=OXb
BAh.set(xrd.btn,"BackgroundColor3",OXb and hgM or ZEj)
end
end)
end
for cjy,p37 in ipairs({{"Pick up items","Items"},{"Use items","UseItems"},{"Deliver presents","Presents"},{"Open presents","OpenPresents"},{"Use ability","UseAbility"},
{"Low power · 3D off","TrueAFK"},{"Yield to stronger toons","Yield"},{"Hand off chasers","Handoff"},
{"Keep Glisten company","Glisten"},{"Shop after teammate buys","Shop"},{"Vote on cards","CardVote"},{"Prefer Fresh Legs","PreferFreshLegs"}})do qvy(XTm,p37[1],p37[2])end
local vXZ=ngx(VRU,337,4,296,260,"Live feed","radio",nHe)
local function Gsr(G1N,SOQ,Exz)
local CSM=xQO(vXZ,30,hgM)
w3s(CSM,SOQ,8,7,16,Exz);CpR(CSM,G1N,32,0,91,30,14,Ik9)
return CpR(CSM,"-",117,0,vXZ.w-129,30,15,zjV,CxR,Enum.TextXAlignment.Right)
end
local qY7=Gsr("Floor","layers",p7a)
local VtW=Gsr("Machines","cpu",vyf)
local sji=Gsr("Stamina","battery-charging",nHe)
local EhW=Gsr("Twisteds","ghost",ZAK)
local H4a=xQO(vXZ,49,nil)
local ISx=CpR(H4a,"Idle",3,0,vXZ.w-7,22,16,nHe)
local QXv=CpR(H4a,"",3,23,vXZ.w-7,22,13,Ik9)

local function VYD(jtQ,gUa,XqS,ua3,Zrh,pOd)
return ngx(jtQ,0,0,309,415,gUa,XqS,pOd),ngx(jtQ,321,0,309,415,ua3,Zrh,pOd)
end

;(function()
local c2J,qMS=VYD(wQb.Trinkets,"Movement","gem","Triggered","zap",vyf)
c2J.toggleHeight,qMS.toggleHeight=64,64
local rEu=Wmi.trinkets
local function Xyh(kcA,lax,u7E,whD)
local wsR=qvy(kcA,lax,"Tr"..u7E,whD)
local wrZ=CpR(wsR,"",147,6,79,23,13,nHe,CxR,Enum.TextXAlignment.Right)
PKQ.fitLabel(wrZ)
table.insert(au6,function()
if tid~="Trinkets"then return end
local mjw=rEu.native[u7E]and"Equipped"or(T5U["Tr"..u7E]and(rEu.active[u7E]and"Active"or"Waiting")or"")
if wrZ.Text~=mjw then wrZ.Text=mjw end
end)
end
Xyh(c2J,"Pink Bow","PinkBow","Run +7.5%")
Xyh(c2J,"Speedy Shoes","SpeedShoes","Walk and run +5%")
Xyh(c2J,"Dog Plush","DogPlush","Walk +10%")
Xyh(c2J,"Clown Horn","ClownHorn","Odd floors · both +10%")
Xyh(c2J,"Ribbon Spool","RibbonSpool","Even floors · both +10%")
Xyh(qMS,"Vanity Mirror","VanityMirror","Panic · run +30%")
Xyh(qMS,"Alarm","Alarm","Panic starts · both +25% for 10s")
Xyh(qMS,"Pull Toy","PullToy","Floor starts · both +25% for 10s")
Xyh(qMS,"Bone","Bone","Pickup · both +25% for 4s · cap 40")
local PzH=xQO(qMS,64,ika)
CpR(PzH,"Extra speed",12,5,250,22,15,Ik9)
local Zne=CpR(PzH,"",12,28,260,28,17,nHe,CxR)
PKQ.fitLabel(Zne)
table.insert(au6,function()
if tid=="Trinkets"then
Zne.Text=("Walk +%.1f%%    Run +%.1f%%"):format((rEu.walk-1)*100,(rEu.run-1)*100)
end
end)
end)()
PKQ.smallInputs=PKQ.smallInputs or oIa()
local cB1={}
local function HU0(BH0,xNl)
local CFv=cB1[BH0]
return math.clamp(CFv[1]+math.round((xNl-CFv[1])/CFv[3])*CFv[3],CFv[1],CFv[2])
end
local function MlT(Up6,bbL)
local Vdu=math.clamp((bbL-Up6.bar.AbsolutePosition.X)/math.max(Up6.bar.AbsoluteSize.X,1),0,1)
if Up6.channel then BAh.channel(Up6.channel,Vdu);return end
T5U[Up6.key]=HU0(Up6.key,Up6.low+Vdu*(Up6.high-Up6.low));PKQ.saveControls();fHD()
end
local function DYU(pFz,Poy,E81,M7c,Y8A,Pm0,pp9)
cB1[E81]={M7c,Y8A,Pm0}
local Hxe=xQO(pFz,62,hgM)
PKQ.register(pFz,Hxe,Poy,E81,("Range · %d to %d%s"):format(M7c,Y8A,pp9),nil,pp9)
CpR(Hxe,Poy,10,1,pFz.w-99,28,15)
local onu=CpR(Hxe,"",pFz.w-84,1,73,28,15,vyf,FOV,Enum.TextXAlignment.Right)
local kmo=pFz.w-34
local QAv=l7f(Hxe,16,41,kmo,5,ika,3)
local VJu=l7f(QAv,0,0,1,5,vyf,3)
PKQ.symbols[QAv]=Hxe
PKQ.symbols[VJu]=QAv
local MkK=l7f(QAv,0,-4,13,13,zjV,7,2)
PKQ.symbols[MkK]=Hxe


PKQ.symbols[MkK:FindFirstChildOfClass("UIStroke")]=MkK
local vSa=l7f(Hxe,7,29,pFz.w-15,32,nil,0,0,"TextButton")
PKQ.smallInputs[vSa]=32
vSa.Name="Slider"..E81
vSa.Selectable=true
PKQ.steps[vSa]=function(pYT)
T5U[E81]=HU0(E81,T5U[E81]+pYT*Pm0)
PKQ.saveControls()
fHD()
end
vSa.InputBegan:Connect(function(hBz)
if PKQ.gestureBusy()then return end
if hBz.UserInputType==Enum.UserInputType.MouseButton1 or hBz.UserInputType==Enum.UserInputType.Touch then
S7i={key=E81,bar=QAv,low=M7c,high=Y8A,input=hBz}


if hBz.UserInputType==Enum.UserInputType.Touch then
S7i.start=Vector2.new(hBz.Position.X,hBz.Position.Y)
else MlT(S7i,hBz.Position.X)end
end
end)
local JI8
table.insert(au6,function()
if JI8==T5U[E81]then return end
JI8=T5U[E81]
local P5l=math.round(kmo*math.clamp((T5U[E81]-M7c)/(Y8A-M7c),0,1))
VJu.Size=UDim2.fromOffset(P5l,5);MkK.Position=UDim2.fromOffset(P5l-6,-4)
onu.Text=tostring(T5U[E81])..pp9
end)
end
local qPx,s1v=VYD(wQb.Tuning,"Evasion","shield","Machines","cpu",ZAK)
DYU(qPx,"Flee range","FleeRange",15,70,1," st")
DYU(qPx,"Machine avoid range","GenAvoidRange",20,90,1," st")
DYU(qPx,"Stamina reserve","StaminaReserve",0,100,5,"")
DYU(qPx,"Think depth","ThinkDepth",1,4,1,"")
DYU(qPx,"Think time budget","ThinkBudgetMs",4,20,1," ms")
qvy(qPx,"Infinite Stamina","SprintBoost")
qvy(qPx,"Manual noclip","ManualNoclip")
qvy(qPx,"Auto Box (Bobette)","AutoBox")
do
local dQr=l7f(YFT,0,0,108,46,ZEj,13,2,"TextButton")
dQr.Name="SprintBoost"
dQr.AnchorPoint=Vector2.new(1,0.5)
dQr.Position=UDim2.new(1,-12,0.42,0)
dQr.Visible=false
local Tul=CpR(dQr,"Infinite Stamina\nOFF",4,2,100,42,13,zjV,CxR,Enum.TextXAlignment.Center)
Tul.TextScaled=true
Ugm("UITextSizeConstraint",Tul,{MinTextSize=10,MaxTextSize=13})
dQr.Activated:Connect(Wmi.touch)
Wmi.refreshTouch=function()
local RUA=T5U.SprintBoost and TQT.input.TouchEnabled and not KwU
if dQr.Visible~=RUA then dQr.Visible=RUA end
if RUA then
local wEM=Wmi.touchActive()
local k16="Infinite Stamina\n"..(wEM and"ON"or"OFF")
if Tul.Text~=k16 then
Tul.Text=k16
BAh.set(Tul,"TextColor3",wEM and ika or zjV)
BAh.set(dQr,"BackgroundColor3",wEM and nHe or ZEj)
end
end
end
end
qvy(s1v,"Solo Auto","SoloAuto")
qvy(s1v,"Solo Auto noclip","Noclip")


local function ZXv(EqK)
BAh.fixed=true
local irT=xQO(EqK,36,ika,"TextButton")
irT.Name="MachineMove"
irT.Active,irT.Selectable,irT.Interactable=false,false,false
local H5r=EqK.w-9
local L0U=l7f(irT,4,6,H5r,24,nFE("FFD447"),2,1)
L0U.Name,L0U.Rotation="CautionTape",-1.8

local xJO=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.37,1),
NumberSequenceKeypoint.new(0.39,0),NumberSequenceKeypoint.new(0.61,0),
NumberSequenceKeypoint.new(0.63,1),NumberSequenceKeypoint.new(1,1),
})
for fmZ=0,2 do
local jwO=fmZ*15
for gJ5,kPT in ipairs({jwO,H5r-jwO-24})do
local V74=l7f(L0U,kPT,0,24,24,ika)
Ugm("UIGradient",V74,{Rotation=20,Transparency=xJO})
end
end
local Nuq=CpR(L0U,"Move while extracting",58,0,H5r-116,24,15,ika,CxR,Enum.TextXAlignment.Center)
Nuq.TextScaled=true
Ugm("UITextSizeConstraint",Nuq,{MinTextSize=10,MaxTextSize=15})
BAh.fixed=false
end
DYU(s1v,"Gold hit rate","GoldRate",0,100,5,"%")
DYU(s1v,"Yield distance","YieldRange",4,30,1," st")
DYU(s1v,"Item detour","ItemDetour",0,120,5," st")

local WgB,Spz=VYD(wQb.Assist,"Minigames","zap","Alerts","bell",vyf)
qvy(WgB,"Auto skill check","AutoSkillCheck");qvy(WgB,"Auto treadmill","AutoTreadmill")
qvy(WgB,"Auto Barnaby","AutoBarnaby");qvy(WgB,"Close Vee ads","CloseAds")
qvy(Spz,"Twisted alerts","MonsterAlerts")
qvy(Spz,"Lock In","LockIn")
do
local function PSY(YPF,nV9)
local oBn=CpR(xQO(YPF,72),nV9,9,1,YPF.w-19,70,14,Ik9)
oBn.TextWrapped=true
end
PSY(WgB,"Assists work with the farm paused. Typing pauses input.")
PSY(Spz,"Show warnings and introduce Twisteds on each floor.")
local UXe=xQO(Spz,42,hgM,"TextButton")
w3s(UXe,"bell",10,10,21,vyf)
CpR(UXe,"Notification settings  ›",40,0,230,42,15)
Z0n(UXe,function()yHj("Interface");PKQ.showAlerts(UXe)end)
end

local function KMF(hKp,cYH,LDs,ARW,Uvr)
local LqH=l7f(hKp,cYH,LDs,ARW,32,ika,6,0,"TextBox")
PKQ.smallInputs[LqH]=32
if LqH.Focused then
LqH.Focused:Connect(function()
PKQ.endGesture()
PKQ.cancelBinding()
end)
end
LqH.Selectable=true
LqH.ClearTextOnFocus=false;LqH.Font=FOV;BAh.set(LqH,"TextColor3",zjV);LqH.TextSize=15;LqH.Text=Uvr
return LqH
end
local Jsg,tpX=VYD(wQb.Visuals,"Overlays","eye","Colors","palette",wk6)
Jsg.gap,Jsg.toggleHeight=3,32
table.insert(au6,function()TQT.setFullbright(T5U.Fullbright)end)
qvy(Jsg,"Fullbright / No Fog","Fullbright")
for jvS,vsF in ipairs({{"Enable ESP","ESP"},{"Twisteds","EspMonsters"},{"Vision rings (est.)","EspVision"},
{"Machines","EspGens"},{"Items","EspItems"},{"Tape supplies","EspTapeSupplies"},
{"Christmas","EspChristmas"},{"Toons","EspToons"},{"Labels","EspLabels"}})do qvy(Jsg,vsF[1],vsF[2])end
for qPE,xdU in ipairs({{"Twisteds","ColMonster"},{"Chasing","ColChase"},{"Machines","ColGen"},{"Items","ColItem"},
{"Tape supplies","ColTapeSupplies"},{"Christmas","ColChristmas"},{"Toons","ColToon"}})do
local D1G,Nnp=xdU[1],xdU[2]
local LJb=xQO(tpX,44,hgM)
PKQ.register(tpX,LJb,D1G.." color",Nnp,"Enter a six-digit hex color under Visuals.")
local ijO=l7f(LJb,10,12,20,20,nil,6,1);BAh.bindings[ijO]=nil;ijO.BackgroundTransparency=0;CpR(LJb,D1G,40,0,117,44,15)
local eTE=KMF(LJb,tpX.w-98,8,85,"")
PKQ.revert[eTE]=function()eTE.Text="#"..T5U[Nnp]:ToHex():upper()end
eTE.FocusLost:Connect(function()
local UaR=eTE.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if UaR then T5U[Nnp]=nFE(UaR);PKQ.saveControls()else qgB("Colors","Enter six hex digits, like #92E6B8.")end
eTE.Text="#"..T5U[Nnp]:ToHex():upper();fHD()
end)
local mr3
table.insert(au6,function()
if mr3==T5U[Nnp]or eTE:IsFocused()then return end
mr3=T5U[Nnp]
ijO.BackgroundColor3=mr3
eTE.Text="#"..mr3:ToHex():upper()
end)
end



local jh7=l7f(YFT,0,0,0,0)
jh7.Name="Bulletins"
jh7.Visible=false
jh7.ZIndex=15
jh7.Size=UDim2.fromScale(1,1)
do
local UO7,YzO={},{}
local Uo8=false
local function cbd()
local hNG,DSC=YFT.AbsoluteSize,PKQ.values
local QCk=not KwU and PKQ.manual and PKQ.manual.alertCorner
local uzd=QCk and SsZ or YFT
if jh7.Parent~=uzd then jh7.Parent=uzd end
local zsF=DSC.Position:find("left",1,true)~=nil
local TXl=DSC.Position:find("Top",1,true)~=nil
local wJf=math.max(1,math.min(DSC.Width,hNG.X-24))
local bm8,V6h=12,hNG.Y-6


local A7d=PKQ.alertGuard
if A7d then
local nEe=A7d.AbsolutePosition-YFT.AbsolutePosition
local hAj=A7d.AbsoluteSize
local BcD=hNG.X-nEe.X-hAj.X
if(zsF and nEe.X or BcD)<wJf+24 then
if math.max(nEe.X,BcD)>=268 then
zsF=nEe.X>=BcD
wJf=math.min(wJf,math.floor(math.max(nEe.X,BcD))-24)
else
local lYd=hNG.Y-nEe.Y-hAj.Y
TXl=nEe.Y>=lYd
V6h=math.max(46,math.floor(math.max(nEe.Y,lYd))-6)
end
end
end

if TXl and(zsF or hNG.X-wJf<74)and not KwU then bm8=66 end
if QCk and#UO7>0 then
local Ytz=0
for RnP=1,#UO7 do
local v1S=YzO[RnP]
if v1S then Ytz+=math.max(62,42+v1S.body.AbsoluteSize.Y)+9 end
end
zsF,TXl,bm8,V6h=QCk(hNG,zsF,TXl,wJf,math.max(62,Ytz-9))
end
for pKE,xl1 in ipairs(YzO)do
local Yhx=UO7[pKE]
if not Yhx then xl1.box.Visible=false;continue end
local VK2=math.max(62,42+xl1.body.AbsoluteSize.Y)
local Bp4=bm8+VK2<=V6h or pKE==1
xl1.box.Visible=Bp4
xl1.box.Size=UDim2.fromOffset(wJf,math.min(VK2,math.max(1,V6h-bm8)))
xl1.box.Position=UDim2.new(zsF and 0 or 1,zsF and 12 or-wJf-12,TXl and 0 or 1,TXl and bm8 or-bm8)
xl1.box.AnchorPoint=Vector2.new(0,TXl and 0 or 1)
bm8+=VK2+9
end
end
PKQ.layoutAlerts=cbd
local function zNR()
local VTj=l7f(jh7,0,0,320,64,ZEj,10,1,"CanvasGroup")
VTj.Name="Bulletin"
VTj.Active=true
VTj.ClipsDescendants=true
local bwl=l7f(VTj,9,11,4,16,nHe,2)
local uQF=CpR(VTj,"",22,5,260,26,17,nHe,IYx)
uQF.Size=UDim2.new(1,-54,0,26)
local v1h=CpR(VTj,"",12,32,296,18,14,zjV)
v1h.Size=UDim2.new(1,-24,0,18)
v1h.AutomaticSize=Enum.AutomaticSize.Y
v1h.TextWrapped=true
v1h.TextTruncate=Enum.TextTruncate.None
v1h:GetPropertyChangedSignal("AbsoluteSize"):Connect(cbd)
local cjV=l7f(VTj,0,0,32,32,nil,0,0,"TextButton")
cjV.Name="DismissBulletin"
cjV.Position=UDim2.new(1,-32,0,0)
CpR(cjV,"×",0,0,32,32,20,Ik9,CxR,Enum.TextXAlignment.Center)
local GtZ={box=VTj,title=uQF,body=v1h,stripe=bwl}
Z0n(cjV,function()if GtZ.message then PKQ.dismiss(GtZ.message)end end)
return GtZ
end
local function WU4()
while#YzO<#UO7 do table.insert(YzO,zNR())end
for EtG,f6I in ipairs(YzO)do
local BIH=UO7[EtG]
if BIH and BIH~=f6I.message then
f6I.title.Text,f6I.body.Text=BIH.title,BIH.body
BAh.set(f6I.stripe,"BackgroundColor3",BIH.category=="Threat"and ZAK or nHe)
if EtG==1 then
mtQ(f6I.box,0,{GroupTransparency=0.8})
mtQ(f6I.box,0.14,{GroupTransparency=0})
else mtQ(f6I.box,0,{GroupTransparency=0})end
end
f6I.message=BIH
end
jh7.Visible=#UO7>0 and not Uo8
cbd()
end
local function k8H(kcD)
local yeu=table.remove(UO7,kcD)
if yeu.job then pcall(task.cancel,yeu.job);yeu.job=nil end
end
function PKQ.dismiss(JLt)
local QDR=table.find(UO7,JLt)
if QDR then k8H(QDR);WU4()end
end
local function TZw(ml2)
local X6j=PKQ.values.Alerts

return not ml2 or X6j=="All"or(X6j=="Threats"and ml2=="Threat")
end
function PKQ.arrangeAlerts()
for hzb=#UO7,1,-1 do
if not TZw(UO7[hzb].category)then k8H(hzb)end
end
while#UO7>PKQ.values.Stack do k8H(#UO7)end
WU4()
end
function PKQ.stopAlerts()
while#UO7>0 do k8H(#UO7)end
end
function PKQ.overAlert(WMV,qR2)
if not jh7.Visible then return false end
for AnF,ezw in ipairs(YzO)do
local yZi,ere=ezw.box.AbsolutePosition,ezw.box.AbsoluteSize
if ezw.box.Visible and WMV>=yZi.X and WMV<=yZi.X+ere.X and qR2>=yZi.Y and qR2<=yZi.Y+ere.Y then return true end
end
return false
end
mwz(YFT:GetPropertyChangedSignal("AbsoluteSize"):Connect(cbd))
local function Lny(paR)
if Uo8 then return end
paR.job=task.delay(PKQ.values.Duration,function()
paR.job=nil
if NAV then PKQ.dismiss(paR)end
end)
end
function PKQ.wheelAlerts(kg7)
if Uo8==kg7 then return end
Uo8=kg7
for MKi,baE in ipairs(UO7)do
if baE.job then pcall(task.cancel,baE.job);baE.job=nil end
Lny(baE)
end
jh7.Visible=not kg7 and#UO7>0
if jh7.Visible then cbd()end
end
qgB=function(rIQ,TMm,NIr)
if not NAV or not TZw(NIr)then return end
if NIr=="Threat"then PKQ.chime(false)end
local pIs={title=tostring(rIQ),body=tostring(TMm),category=NIr}
for Zje=#UO7,1,-1 do
local S2Q=UO7[Zje]
if S2Q.title==pIs.title and S2Q.body==pIs.body then k8H(Zje)end
end
table.insert(UO7,1,pIs)
if#UO7>PKQ.values.Stack then k8H(#UO7)end
Lny(pIs)
WU4()
end
end
local m9q,fWN=VYD(wQb.Twisteds,"On this floor","radar","Field guide","book-open",p7a)
local function nvK(WVy,oxa,FXe,Qmd,Hrd)
local y5o=xQO(WVy,36,hgM,"TextButton")
if WVy==fWN or WVy==m9q then
CpR(y5o,oxa,10,0,WVy.w-47,36,15)
CpR(y5o,"›",WVy.w-32,0,25,36,18,Qmd,CxR,Enum.TextXAlignment.Center)
else
w3s(y5o,FXe,9,9,18,Qmd)
CpR(y5o,oxa,37,0,WVy.w-47,36,15)
end
Z0n(y5o,Hrd)
return y5o
end

local jbL=KMF(fWN.body.Parent,13,51,fWN.w-2,"")
jbL.PlaceholderText="Find a Twisted…"
BAh.set(jbL,"PlaceholderColor3",Ik9)
jbL.TextXAlignment=Enum.TextXAlignment.Left
Ugm("UIPadding",jbL,{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)})
fWN.body.Position=UDim2.fromOffset(9,89)
fWN.body.Size=UDim2.fromOffset(291,318)
local gOf={}
for I5O in pairs(nBD)do table.insert(gOf,I5O)end
table.sort(gOf)
local function vIa(RUK)
return(RUK:lower():gsub("^%s*twisted%s+",""):gsub("monster%s*$",""):gsub("%s+and%s+",""):gsub("[%s&]",""))
end
local rnb={}
for pbB,sP9 in ipairs(gOf)do
local sdh=nBD[sP9].label or sP9:gsub("Monster$","")
local APw=nvK(fWN,sdh,"book-open",p7a,function()qgB(sdh,nBD[sP9].note)end)
local xuU=vIa(sP9)
if sP9=="BlueBobette"then xuU..=" experimentalbobette experimentaltwistedbobette hm-001-ex-01"end
table.insert(rnb,{name=vIa(sdh),alias=xuU,button=APw})
end
local iN3=CpR(fWN.body,"No matching Twisteds",10,0,fWN.w-20,36,15,Ik9)
iN3.Visible=false
jbL:GetPropertyChangedSignal("Text"):Connect(function()
local PzV=vIa(jbL.Text)
local OcX=0
for LCo,ZJR in ipairs(rnb)do
local vR3=PzV==""or ZJR.name:find(PzV,1,true)~=nil or ZJR.alias:find(PzV,1,true)~=nil
if ZJR.visible~=vR3 then ZJR.button.Visible=vR3;ZJR.visible=vR3 end
if vR3 then
if ZJR.y~=OcX then
ZJR.y=OcX
ZJR.button.Position=UDim2.fromOffset(1,OcX+1)
end
OcX+=42
end
end
iN3.Visible=OcX==0
fWN.body.CanvasPosition=Vector2.zero
fWN.body.CanvasSize=UDim2.fromOffset(0,OcX)
end)
local function yxM(Y3a)
PKQ.releaseFeedback(Y3a.body)
Y3a.body:ClearAllChildren();Y3a.y=0;Y3a.body.CanvasPosition=Vector2.zero
end
local Smu
local function ru5(hm3)
local e1B,Bxd,JHt={},{},{}
for QaG,NzL in ipairs(hm3.list)do
JHt[NzL.p.name]=(JHt[NzL.p.name]or 0)+1
if not Bxd[NzL.p.name]then table.insert(e1B,NzL.p.name)end
Bxd[NzL.p.name]=NzL.p.note or""
end
table.sort(e1B)
for nlp,L6a in ipairs(e1B)do
if JHt[L6a]>1 then
local S8I=L6a.." ×"..JHt[L6a]
e1B[nlp],Bxd[S8I]=S8I,Bxd[L6a]
end
end
local sKr=table.concat(e1B,"|")..(hm3.loading and"?"or"")
if Smu==sKr then return end
Smu=sKr;yxM(m9q)
if hm3.loading or#e1B==0 then
CpR(xQO(m9q,34,hgM),hm3.loading and"Waiting for rig data…"or"No Twisteds",10,0,260,34,15,Ik9)
end
for NlH,Kkr in ipairs(e1B)do nvK(m9q,Kkr,"ghost",p7a,function()qgB(Kkr,Bxd[Kkr])end)end
end

local Na6,OE7=VYD(wQb.Settings,"Controls","keyboard","Profiles","save",Egz)
Na6.body:GetPropertyChangedSignal("CanvasPosition"):Connect(PKQ.cancelBinding)
for KTM,VzH in ipairs({{"Farm key","autokey"},{"Menu key","menukey"}})do
local otj,xF4=VzH[1],VzH[2]
local w10=xQO(Na6,38,hgM,"TextButton")
PKQ.register(Na6,w10,otj,xF4,"Choose a key in Settings. Escape cancels.")
CpR(w10,otj,10,0,139,38,15)
local lcp=CpR(w10,"",143,0,Na6.w-154,38,15,Egz,FOV,Enum.TextXAlignment.Right)
PKQ.keyButtons[w10]=true
Z0n(w10,function()
if TQT.profileOpen and TQT.profileOpen()then return end
xL5=xL5~=xF4 and xF4 or nil
fHD()
end)
table.insert(au6,function()
local wEG=xL5==xF4 and(KtF.TouchEnabled and not KtF.KeyboardEnabled and"Use keyboard"or"Press a key")or rG1[xF4].Name
if lcp.Text~=wEG then lcp.Text=wEG end
end)
end
qvy(Na6,"Record diagnostics","RecordDiagnostics")

;(function()
local ZQb=l7f(ZNT,0,17,36,36,nHe,10,2,"TextButton")
ZQb.Name="ThemeSettings"
PKQ.hintNames[ZQb]="Themes and colors"
w3s(ZQb,"paint-roller",7,7,22,ika)
BAh.shortcut=ZQb
local XLZ=xQO(Na6,48,hgM,"TextButton")
w3s(XLZ,"palette",10,13,22,nHe)
CpR(XLZ,"Themes",40,0,92,48,18,zjV,IYx)
local w2d=CpR(XLZ,"",114,0,137,48,15,nHe,CxR,Enum.TextXAlignment.Right)
w2d.TextScaled=true
PKQ.fit[w2d]=Ugm("UITextSizeConstraint",w2d,{MinTextSize=10,MaxTextSize=w2d.TextSize})
w3s(XLZ,"chevron-right",254,15,18,Ik9)

local function qjZ(hc1)
BAh.bindings[hc1]=nil
return hc1
end
local ixl=l7f(BYp,0,73,0,0,L7D,14,0,"CanvasGroup")
ixl.Name="ThemeEditor"
ixl.Size=UDim2.new(1,0,1,-73)
ixl.ZIndex=12
ixl.Active,ixl.Visible=true,false
local FEw=l7f(ixl,0,0,630,415)
FEw.Position=UDim2.new(.5,-315,.5,-208)
w3s(FEw,"palette",2,10,26,nHe)
local bMP=CpR(FEw,"Settings  /  Themes",39,0,315,45,25,zjV,IYx)
local NAJ=Ugm("ScrollingFrame",FEw,{
Name="PresetList",Position=UDim2.fromOffset(0,53),Size=UDim2.fromOffset(205,362),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Ik9,
ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.fromOffset(0,#BAh.order*45+3)})
local Iw4=l7f(NAJ,194,12,4,20,nHe,2)
Iw4.Name="ThemeCursor"
local yQD=qjZ(l7f(FEw,349,2,42,41,ZEj,11,1))
local U8N,iBw=w3s(yQD,BAh.symbol(),8,7,26,ika)
local COh=l7f(FEw,410,2,101,41,hgM,10,1,"TextButton")
local zpY=CpR(COh,"Reset",0,0,101,41,17,zjV,CxR,Enum.TextXAlignment.Center)
local kBD=l7f(FEw,520,2,110,41,nHe,10,1,"TextButton")
local pO9=CpR(kBD,"Done",0,0,110,41,18,ika,CxR,Enum.TextXAlignment.Center)
local WlE,ivN,tKG={},{},{}
local XR0=7
local yUF,gn2=false,nil
local function F34()
if gn2 then gn2=nil;zpY.Text="Reset"end
end
function PKQ.savePalette()
if not yUF then return end

yUF=false
BAh.save()
end
local sxX=l7f(FEw,212,55,418,359,ZEj,13,2)
PKQ.editor={presets=WlE,panel=FEw,layer=ixl,picker=NAJ,right=sxX,heading=bMP,emblem=yQD,
reset=COh,done=kBD,fit=Ugm("UIScale",FEw,{Scale=1})}
FEw.AnchorPoint=Vector2.new(0.5,0.5)
FEw.Position=UDim2.fromScale(0.5,0.5)
local C1J=qjZ(l7f(sxX,14,12,40,40,nHe,9,2))
local D0I=CpR(sxX,"",65,9,202,45,21,zjV,IYx)
local VGJ=KMF(sxX,271,12,133,"")
VGJ.Size=UDim2.fromOffset(133,40)
PKQ.smallInputs[VGJ],PKQ.smallInputs[COh],PKQ.smallInputs[kBD]=42,42,42
VGJ.TextSize=18
local function lZZ()
local NxB=VGJ.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
if NxB and NxB:upper()~=BAh.colors()[XR0]then
F34()
BAh.edit(XR0,NxB)
yUF=true;PKQ.queueSave()
elseif not NxB then
qgB("Themes","Enter six hex digits, like #92E6B8.")
end
VGJ.Text="#"..BAh.colors()[XR0]
end
PKQ.revert[VGJ]=function()VGJ.Text="#"..BAh.colors()[XR0]end
VGJ.FocusLost:Connect(lZZ)
for Ggf,nT2 in ipairs(BAh.order)do
local iYL=qjZ(l7f(NAJ,2,2+(Ggf-1)*45,189,40,ZEj,10,1,"TextButton"))
PKQ.smallInputs[iYL]=42
local jWg=qjZ(CpR(iYL,nT2,9,0,110,40,15,zjV))
local fK0={}
for yYb=1,3 do fK0[yYb]=qjZ(l7f(iYL,118+(yYb-1)*22,10,19,20,ika,5,1))end
WlE[Ggf]={button=iYL,title=jWg,chips=fK0}
Z0n(iYL,function()
c7R(ixl)
F34()
BAh.choose(nT2)
yUF=true;PKQ.queueSave()
end)
end
for Tpq,Vd4 in ipairs(BAh.roles)do
local niV=qjZ(l7f(sxX,14+(Tpq-1)%6*66,64+math.floor((Tpq-1)/6)*48,60,42,ika,8,1,"TextButton"))
niV.Name=Vd4
PKQ.hintNames[niV]=Vd4
local kEz=qjZ(l7f(niV,4,4,52,34,nHe,5))
local mSX=niV.FindFirstChildOfClass and niV:FindFirstChildOfClass("UIStroke")
if mSX then qjZ(mSX)end
ivN[Tpq]={tile=niV,patch=kEz,edge=mSX}
Z0n(niV,function()
c7R(ixl)
XR0=Tpq
BAh.redraw()
end)
end
for I45,yjq in ipairs({"R","G","B"})do
local wUv=({ZAK,nHe,wk6})[I45]
local Doe=211+(I45-1)*47
local ecT=CpR(sxX,yjq,16,Doe,28,43,18,wUv,FOV)
local Cc3=l7f(sxX,54,Doe+18,279,7,ika,4)
local Iss=l7f(Cc3,0,0,0,7,wUv,4)
local ijs=l7f(Cc3,-9,-6,19,19,zjV,10,2)
local aeO=qjZ(ijs:FindFirstChildOfClass("UIStroke"))
local D42=CpR(sxX,"",354,Doe,46,43,18,zjV,FOV,Enum.TextXAlignment.Right)
tKG[I45]={value=D42,fill=qjZ(Iss),knob=qjZ(ijs),edge=aeO,caption=ecT,bar=Cc3,role=({8,7,10})[I45]}
local u4Z=l7f(sxX,40,Doe,309,43,nil,0,0,"TextButton")
u4Z.Name="Channel"..yjq
u4Z.Selectable=true
PKQ.steps[u4Z]=function(jEU)
local ejT=BAh.colors()[XR0]
local G1S=tonumber(ejT:sub(I45*2-1,I45*2),16)
BAh.channel(I45,(G1S+jEU)/255)
end
u4Z.InputBegan:Connect(function(yS3)
if PKQ.gestureBusy()then return end
if yS3.UserInputType~=Enum.UserInputType.MouseButton1 and yS3.UserInputType~=Enum.UserInputType.Touch then return end
c7R(ixl)
S7i={input=yS3,bar=Cc3,channel=I45}
MlT(S7i,yS3.Position.X)
end)
end
function BAh.channel(I2m,OAv)
local FLM=BAh.colors()[XR0]
local a4k=I2m*2-1
local kr9=FLM:sub(1,a4k-1)..string.format("%02X",math.round(255*math.clamp(OAv,0,1)))..FLM:sub(a4k+2)
if kr9~=FLM then F34();BAh.edit(XR0,kr9);yUF=true;PKQ.queueSave()end
end
local xpY,nAQ=nFE("000000"),nFE("FFFFFF")
local function JNb(Ppq)
return Ppq<=0.04045 and Ppq/12.92 or((Ppq+0.055)/1.055)^2.4
end
local function vpp(i0L)
return 0.2126*JNb(i0L.R)+0.7152*JNb(i0L.G)+0.0722*JNb(i0L.B)+0.05
end
local function A4w(xAs,opC,NNa)
if not BAh.edited and not PKQ.values.Contrast then return xAs end
local ont,m2Q=vpp(xAs),vpp(opC)
if math.max(ont,m2Q)>=math.min(ont,m2Q)*(NNa or 4.5)then return xAs end
return m2Q>0.229 and xpY or nAQ
end
local sHd,Epd,YxY,Gci,oRo,Zst
function BAh.positionPreset(m3z,RD5)
local OGh=PKQ.inPortrait and math.floor((m3z-1)/2)or m3z-1
local kHE=OGh*45
local iAi=194+(PKQ.inPortrait and(m3z-1)%2*205 or 0)
BAh.glide(Iw4,RD5,{Position=UDim2.fromOffset(iAi,12+kHE)})
local Tfq,KA0=NAJ.CanvasPosition.Y,NAJ.Size.Y.Offset
if kHE<Tfq or kHE+44>Tfq+KA0 then NAJ.CanvasPosition=Vector2.new(0,math.max(0,kHE-math.floor(KA0/2)+22))end
end
function BAh.redraw(coh)
local tn2=BAh.edited and"Custom"or BAh.name
if sHd~=tn2 then w2d.Text=tn2 end
local yT5=sHd~=tn2
local sF8=ixl.Visible and(yT5 or XR0~=Epd)and not S7i and 0.24 or 0
if yT5 then
iBw(BAh.symbol())
U8N.Rotation=-32
BAh.glide(U8N,sF8>0 and 0.34 or 0,{Rotation=0})
end
local YlU=BAh.values
local s2v=A4w(YlU[7],YlU[3],3)
local S4d,OKx=A4w(YlU[5],YlU[3]),A4w(YlU[1],s2v)
bMP.TextColor3=A4w(YlU[5],YlU[2])
zpY.TextColor3=A4w(YlU[5],YlU[4])
kBD.BackgroundColor3=s2v
pO9.TextColor3=OKx
Iw4.BackgroundColor3=A4w(YlU[7],YlU[2],3)
D0I.TextColor3=S4d
VGJ.TextColor3=A4w(YlU[5],YlU[1])
local qtD=yT5 or s2v~=YxY or YlU[3]~=Gci or S4d~=oRo or OKx~=Zst
if qtD then
yQD.BackgroundColor3=s2v
if U8N.GetDescendants and(yT5 or s2v~=YxY or OKx~=Zst)then
for aWh,DtO in ipairs(U8N:GetDescendants())do
local QlV=BAh.bindings[DtO]
if QlV and PKQ.symbols[DtO]==yQD then BAh.refresh(DtO,QlV)end
end
end
end
for SRK,xXY in ipairs(WlE)do
local OXp=BAh.order[SRK]
if qtD then
if yT5 and OXp==tn2 then
BAh.positionPreset(SRK,sF8)
end


xXY.button.BackgroundColor3=OXp==tn2 and s2v or YlU[3]
xXY.title.TextColor3=OXp==tn2 and OKx or S4d
end

if not sHd or OXp=="Custom"then
local nMa=BAh.presets[OXp]or BAh.custom or BAh.colors()
for DU2,nCK in ipairs({13,7,15})do
if not coh or yT5 or coh==nCK then xXY.chips[DU2].BackgroundColor3=nFE(nMa[nCK])end
end
end
end


local Mmb=not coh or yT5 or XR0~=Epd or coh==1 or coh==3 or coh==5
for CfU,Mx1 in ipairs(ivN)do
if not Mmb and CfU~=coh then continue end
if Mmb and Mx1.edge then
Mx1.edge.Enabled=true
Mx1.edge.Color=A4w(CfU==XR0 and YlU[5]or YlU[1],YlU[3],3)
Mx1.edge.Thickness=CfU==XR0 and 2 or 1
Mx1.edge.Transparency=CfU==XR0 and 0 or 0.35
end
if Mmb then Mx1.tile.BackgroundColor3=CfU==XR0 and A4w(YlU[5],YlU[1],3)or YlU[1]end
if yT5 or(not coh and Mx1.patch.BackgroundColor3~=BAh.values[CfU])or coh==CfU then
BAh.glide(Mx1.patch,sF8,{BackgroundColor3=BAh.values[CfU]})
end
end
local FMC=BAh.colors()[XR0]
if not VGJ:IsFocused()then VGJ.Text="#"..FMC end
BAh.glide(C1J,sF8,{BackgroundColor3=BAh.values[XR0]})
if XR0~=Epd then D0I.Text=BAh.roles[XR0]end
for Hnp,bAq in ipairs(tKG)do
local uKk=tonumber(FMC:sub(Hnp*2-1,Hnp*2),16)
local lKG=math.round(uKk/255*279)
bAq.value.Text=tostring(uKk)
bAq.value.TextColor3=S4d
bAq.caption.TextColor3=A4w(YlU[bAq.role],YlU[3])
bAq.bar.BackgroundColor3=YlU[1]
bAq.fill.BackgroundColor3=A4w(YlU[bAq.role],YlU[1],3)
bAq.knob.BackgroundColor3=A4w(YlU[5],YlU[1],3)
bAq.edge.Color=A4w(YlU[1],bAq.knob.BackgroundColor3,3)
BAh.glide(bAq.fill,sF8,{Size=UDim2.fromOffset(lKG,7)})
BAh.glide(bAq.knob,sF8,{Position=UDim2.fromOffset(lKG-9,-6)})
end
if(yT5 or not coh)and BAh.motion then BAh.motion()end
sHd,Epd=tn2,XR0
YxY,Gci,oRo,Zst=s2v,YlU[3],S4d,OKx
end
local Z3i
BAh.editorOpen=false
function BAh.close(fnx)
if not BAh.editorOpen then return end
BAh.editorOpen=false
F34()
c7R(ixl)
S7i=nil
ixl.Interactable=false
BAh.glide(ixl,PKQ.fullEditor and 0 or 0.18,{GroupTransparency=1,Position=UDim2.fromOffset(0,89)},function()
if not BAh.editorOpen then ixl.Visible=false end
end)
MJW.Visible=true
if BAh.motion then BAh.motion()end
CU5.Visible=not tZL
if PKQ.redraw then PKQ.redraw()end
PKQ.refocus(ixl,Z3i or ZQb)
Z3i=nil
if fnx~=true then PKQ.savePalette()end
end
local function VoR()
if BAh.editorOpen then BAh.close();return end
BAh.editorOpen=true
PKQ.cancelDialogs()
c7R(BYp)
S7i,xL5=nil,nil
MJW.Visible,CU5.Visible=false,false
if not ixl.Visible then
ixl.GroupTransparency=1
ixl.Position=UDim2.fromOffset(0,94)
end
ixl.Visible,ixl.Interactable=true,true
Z3i=PKQ.refocus(BYp,kBD)
if PKQ.redraw then PKQ.redraw()end
BAh.glide(ixl,PKQ.fullEditor and 0 or 0.26,{GroupTransparency=0,Position=UDim2.fromOffset(0,73)})
BAh.redraw()
end
Z0n(ZQb,VoR)
Z0n(XLZ,VoR)
BAh.open=VoR
Z0n(kBD,BAh.close)
Z0n(COh,function()
c7R(ixl)
if gn2 then
BAh.custom,BAh.base=gn2.custom,gn2.base or gn2.name
F34()
BAh.choose("Custom")
yUF=true;PKQ.queueSave()
return
end
if not BAh.edited then
qgB("Themes","This preset is unchanged. Select Custom to reset your edits.")
return
end
gn2=BAh.snapshot()
zpY.Text="Undo"
BAh.custom,BAh.base=nil,nil
BAh.choose(BAh.name)
yUF=true;PKQ.queueSave()
end)
BAh.redraw()
end)()
mwz(KtF.InputChanged:Connect(function(FI2)
local hOM=FI2.UserInputType==Enum.UserInputType.MouseMovement
if FI2.UserInputState==Enum.UserInputState.Cancel then
if FI2==JvD or(S7i and S7i.input==FI2)or(PKQ.resize and PKQ.resize.input==FI2)then PKQ.endGesture()end
return
end
local OtC=PKQ.resize
if OtC and(FI2==OtC.input or(hOM and OtC.input.UserInputType==Enum.UserInputType.MouseButton1))then
local cbb=((FI2.Position.X-OtC.x)*alK+(FI2.Position.Y-OtC.y)*bGc)/(alK*alK+bGc*bGc)
PKQ.values.Scale=math.clamp(math.round(100*(OtC.start+2*cbb)),75,160)
if PKQ.updateControls then PKQ.updateControls()end
iFb()
elseif S7i and(FI2==S7i.input or(hOM and S7i.input.UserInputType==Enum.UserInputType.MouseButton1))then
if S7i.start then
local fYE,YUC=math.abs(FI2.Position.X-S7i.start.X),math.abs(FI2.Position.Y-S7i.start.Y)
if math.max(fYE,YUC)<6 then return end
if YUC>fYE then S7i=nil;return end
S7i.start=nil
end
if not S7i.channel and not PKQ.onScreen(S7i.bar)then S7i=nil;return end
MlT(S7i,FI2.Position.X)
elseif JvD and(FI2==JvD or(hOM and JvD.UserInputType==Enum.UserInputType.MouseButton1))then
ssG=wgU+Vector2.new(FI2.Position.X,FI2.Position.Y)-XUO;iFb()
end
end))
mwz(KtF.InputEnded:Connect(function(QCq)
local qpw=JvD or(PKQ.resize and PKQ.resize.input)
if qpw and(QCq==qpw or(QCq.UserInputType==Enum.UserInputType.MouseButton1 and qpw.UserInputType==QCq.UserInputType))then PKQ.endGesture()end
if S7i and(QCq==S7i.input or(QCq.UserInputType==Enum.UserInputType.MouseButton1 and S7i.input.UserInputType==QCq.UserInputType))then
local otW=S7i
S7i=nil
if otW.start and QCq.UserInputState~=Enum.UserInputState.Cancel and PKQ.onScreen(otW.bar)
and math.abs(QCq.Position.Y-otW.start.Y)<6 then MlT(otW,QCq.Position.X)end
end
end))
mwz(KtF.WindowFocusReleased:Connect(function()
PKQ.cancelDialogs()
PKQ.blurred=true
PKQ.endGesture()
S7i,xL5=nil,nil
if KwU then fHD()end
end))
mwz(KtF.WindowFocused:Connect(function()PKQ.blurred=false end))
function TQT.validKey(GH4)
if not TQT.keyboardKey(GH4)then return false end
for M7g,qvA in pairs(HgB)do if qvA==GH4 then return false end end
return true
end
function TQT.keyboardKey(r3x)
if typeof(r3x)~="EnumItem"or r3x.EnumType~=Enum.KeyCode then return false end
local aqb=r3x.Name
if r3x==Enum.KeyCode.Unknown or r3x==Enum.KeyCode.Escape or aqb:match("^Button")
or aqb:match("^DPad")or aqb:match("^Thumbstick")or aqb:match("^World")
or r3x==Enum.KeyCode.W or r3x==Enum.KeyCode.A or r3x==Enum.KeyCode.S or r3x==Enum.KeyCode.D
or aqb=="Left"or aqb=="Right"or aqb=="Up"or aqb=="Down"
or r3x==Enum.KeyCode.Return or r3x==Enum.KeyCode.Backspace or r3x==Enum.KeyCode.Tab then return false end
return true
end


do
local function rkL(tWg,FWq)
if TQT.validKey(tWg)and tWg~=FWq then return tWg end
for YDb in("J L U I O N B M H G Y T V X Z"):gmatch("%u")do
local Uir=Enum.KeyCode[YDb]
if Uir~=FWq and TQT.validKey(Uir)then return Uir end
end
return nil
end
local piF=rkL(Enum.KeyCode.P,Enum.KeyCode.K)
PKQ.defaultKeys={autokey=piF,menukey=rkL(Enum.KeyCode.K,piF)}
rG1.autokey,rG1.menukey=PKQ.defaultKeys.autokey,PKQ.defaultKeys.menukey
end
mwz(KtF.InputBegan:Connect(function(Nz6,soo)
if PKQ.blurred or Nz6.UserInputType~=Enum.UserInputType.Keyboard then return end
if PKQ.manual and PKQ.manual.key(Nz6,soo,xL5)then return end
if PKQ.closeCommunity and Nz6.KeyCode==Enum.KeyCode.Escape then PKQ.closeCommunity();return end
if not YFT.Visible or not YFT.Interactable then return end
local kOy=Nz6.KeyCode
local abQ=KtF:GetFocusedTextBox()
if abQ then
PKQ.cancelBinding()
if kOy==Enum.KeyCode.Escape and abQ:IsDescendantOf(BYp)then
if TQT.profileOpen()then TQT.cancelProfile()else
if PKQ.revert[abQ]then PKQ.revert[abQ]()end
abQ:ReleaseFocus(false)
end
end
return
end
if xL5 then
if soo and kOy~=Enum.KeyCode.Escape then xL5=nil;fHD();return end
if kOy~=Enum.KeyCode.Escape and kOy~=Enum.KeyCode.Unknown then
local Sx7=xL5=="menukey"and"autokey"or"menukey"
if PKQ.manual and PKQ.manual.bound(kOy)then qgB("Controls","That key has a manual shortcut.")
elseif rG1[Sx7]==kOy then qgB("Controls","That key is already assigned.")
elseif not TQT.validKey(kOy)then qgB("Controls","Choose a key outside movement and game controls.")
else rG1[xL5]=kOy;PKQ.saveControls()end
end
xL5=nil;fHD()
elseif kOy==Enum.KeyCode.Escape and(PKQ.cancelSearch()or TQT.cancelProfile())then return
elseif not soo then
if KwU and(kOy==Enum.KeyCode.Left or kOy==Enum.KeyCode.Right)then
local NV8=eeh.SelectedObject
local smu=PKQ.steps[NV8]
if smu then
if PKQ.onScreen(NV8)then smu(kOy==Enum.KeyCode.Left and-1 or 1);return end
end
end
if kOy==Enum.KeyCode.Escape and BAh.editorOpen then BAh.close()
elseif kOy==rG1.menukey then Ggt()elseif kOy==rG1.autokey and not BAh.editorOpen and not(TQT.profileOpen and TQT.profileOpen())and not PKQ.confirming then pkn(not T5U.Autoplay);fHD()end
end
end))


;(function()
local RsD,mBP=VYD(wQb.Interface,"Appearance","palette","Motion & alerts","bell",nHe)
local ZPM=Enum.TextXAlignment.Center
local function lat(CJ2,MKH)
local DJB=xQO(CJ2,36,nil,"TextButton")
local EL4=CpR(DJB,"−",CJ2.w-38,0,36,35,19,nHe,CxR,ZPM)
CpR(DJB,MKH,5,0,CJ2.w-44,35,15,nHe)
local pbb={head=DJB,items={},list=CJ2,title=MKH}
table.insert(PKQ.sections,pbb)
CJ2.section=pbb
Z0n(DJB,function()
pbb.closed=not pbb.closed
PKQ.reflow()
end)
pbb.arrow=EL4
end
local q5j={["Bottom right"]="Lower R",["Bottom left"]="Lower L",["Top right"]="Upper R",["Top left"]="Upper L"}
function PKQ.displayPreference(gDQ)
local xO1=PKQ.values[gDQ]
if gDQ=="Sidebar"and PKQ.small and xO1=="Labels"then return"Auto"end
if gDQ=="Position"and PKQ.small then return q5j[xO1]or xO1 end
return xO1
end
local function v6z(UgI,TIK,Gm7,g94,tFy,Mg8)
local sbt=UgI.section
local aBh=xQO(UgI,42,hgM,"Frame")
aBh.Name="Preference"..Gm7
local U2K=CpR(aBh,TIK,10,0,108,42,15,zjV)
local igR=CpR(aBh,"",161,0,83,42,14,nHe,CxR,ZPM)
for xSQ,RKP in ipairs({U2K,igR})do
RKP.TextScaled=true
PKQ.fit[RKP]=Ugm("UITextSizeConstraint",RKP,{MinTextSize=11,MaxTextSize=RKP.TextSize})
end
local function Obu(yRO)
local PKp=PKQ.values[Gm7]
local tmO=PKQ.options[Gm7]
local iCS=PKQ.limits[Gm7]
local Tql
if iCS then Tql=math.clamp(PKp+yRO*g94,iCS[1],iCS[2])
elseif tmO then Tql=tmO[(table.find(tmO,PKp)-1+yRO)%#tmO+1]
else Tql=not PKp end
if Tql==PKp then return end
PKQ.values[Gm7]=Tql
PKQ.apply(Gm7)
PKQ.save()
end
local vMM={}
for cCt,PKI in ipairs({-1,1})do
local diO=l7f(aBh,cCt==1 and 123 or 246,3,36,36,ika,7,0,"TextButton")
diO.Name=(cCt==1 and"Previous"or"Next")..Gm7
local gBI=PKQ.limits[Gm7]and(cCt==1 and"−"or"+")or(cCt==1 and"‹"or"›")
local xna=CpR(diO,gBI,0,-1,36,36,19,zjV,CxR,ZPM)
vMM[cCt]={button=diO,sign=xna,glyph=gBI}
Z0n(diO,function()Obu(PKI)end)
end
local Zwa=l7f(aBh,0,0,122,42,nil,0,0,"TextButton")
Zwa.Name="Adjust"..Gm7
Z0n(Zwa,function()Obu(1)end)
PKQ.controls[Gm7]=function()
local UH0=PKQ.displayPreference(Gm7)
igR.Text=type(UH0)=="boolean"and(UH0 and"On"or"Off")or tostring(UH0)..(tFy or"")
local FXT=PKQ.limits[Gm7]
for HNS,tOf in ipairs(vMM)do
local n1q=not FXT or UH0~=FXT[HNS]
if not n1q then
local CBp=vMM[3-HNS].button
CBp.Selectable=true
CBp.Interactable=true
PKQ.refocus(tOf.button,CBp)
end
tOf.button.Interactable=n1q
tOf.button.Selectable=n1q
tOf.sign.Text=n1q and tOf.glyph or"·"
end
end
table.insert(sbt.items,aBh)
PKQ.register(UgI,aBh,TIK,Gm7,Mg8,sbt,tFy)
end
local function Pcd(gGX,cYT,PdO,bHu)
local QKN=nvK(gGX,cYT,PdO,nHe,bHu)
table.insert(gGX.section.items,QKN)
end
lat(RsD,"Window")
v6z(RsD,"Scale","Scale",5,"%","Fit to the viewport, up to the selected scale. Drag the lower right corner on desktop.")
v6z(RsD,"Density","Density",nil,nil,"Change spacing between controls in settings lists.")
v6z(RsD,"Sidebar","Sidebar",nil,nil,"Choose labels on wide screens or icons everywhere. Small screens use icons.")
function PKQ.resetWindow()
for cm3,Rio in ipairs({"Scale","Density","Sidebar","X","Y"})do PKQ.values[Rio]=PKQ.defaults[Rio]end
end
Pcd(RsD,"Reset window layout","layers",function()
PKQ.resetWindow()
PKQ.apply()
PKQ.save()
qgB("Interface","Window centered at the default scale.")
end)
lat(RsD,"Reading")
Pcd(RsD,"Reset screen warnings","bell",function()
if PKQ.manual then PKQ.manual.resetWarnings()end
end)
v6z(RsD,"Body font","Typeface",nil,nil,"Choose the typeface for controls and body copy.")
v6z(RsD,"Text size","Text",5,"%","Adjust reading text. Short labels fit the available space.")
v6z(RsD,"Auto contrast","Contrast",nil,nil,"Protect text against low-contrast colors without rewriting saved swatches.")
lat(RsD,"Surfaces")
Pcd(RsD,"Themes & colors","palette",BAh.open)
v6z(RsD,"Corners","Rounding",nil,nil,"Change corners on panels and buttons.")
v6z(RsD,"Borders","Outline",nil,nil,"Adjust panel keylines without changing icon strokes.")
v6z(RsD,"Shadow","Shadow",5,"%","Set the opacity of the window shadow.")
v6z(RsD,"Transparency","Transparency",5,"%","See through the window backing. Reading surfaces stay solid.")
v6z(RsD,"Scene blur","Blur",4," px","Soften the 3D background only while the menu is open. Low power pauses blur.")
lat(mBP,"Movement")
v6z(mBP,"Animation","Motion",nil,nil,"Reduced keeps short fades. Off stops transitions. System reduced motion takes priority.")
v6z(mBP,"Speed","Speed",25,"%","Set transition speed. Higher values make transitions shorter.")
lat(mBP,"Notifications")
v6z(mBP,"Show","Alerts",nil,nil,"Quiet hides automatic messages. Requests and errors still receive feedback.")
v6z(mBP,"Position","Position",nil,nil,"Choose a corner for messages.")
v6z(mBP,"Duration","Duration",1," s","Set how long new messages stay visible.")
v6z(mBP,"Width","Width",20," px","Limit message width. Narrow screens always fit.")
v6z(mBP,"Stack","Stack",1,nil,"Limit concurrent notifications. Newer messages appear first.")
v6z(mBP,"Alert sound","Chime",10,"%","Volume for Twisted warnings. Use Preview to listen. Zero is silent.")
Pcd(mBP,"Preview notifications","bell",function()
PKQ.chime(true)
qgB("Preview","Your messages appear in this corner.")
if PKQ.values.Stack>1 then qgB("Second message","Use × to dismiss a message early.")end
end)
lat(mBP,"On screen")
v6z(mBP,"Hover tips","Hints",nil,nil,"Show Twisted details, compact channel names and color hints.")
v6z(mBP,"Trivia","Trivia",nil,nil,"Show Gardenview trivia while farming.")
v6z(mBP,"Route panel","Route",nil,nil,"Show the route on the Farm page when space allows and when minimized.")

function PKQ.showAlerts(YmD)
for WLE,eB5 in ipairs(PKQ.sections)do
if eB5.title=="Notifications"then
eB5.closed=false
PKQ.reflow()
mBP.body.CanvasPosition=Vector2.new(0,math.max(0,eB5.head.Position.Y.Offset-1))
PKQ.refocus(YmD,eB5.head)
break
end
end
end
function PKQ.updateControls()
for xeI,eGG in pairs(PKQ.controls)do eGG()end
end
function PKQ.reflow()
local rhw=({Compact=2,Comfortable=10})[PKQ.values.Density]or 6
for JgK,kvF in ipairs({RsD,mBP})do
local ryt=0
for dV8,KFv in ipairs(PKQ.sections)do
if KFv.list~=kvF then continue end
KFv.head.Position=UDim2.fromOffset(1,ryt+1)
KFv.arrow.Text=KFv.closed and"+"or"−"
ryt+=36
for G18,SvT in ipairs(KFv.items)do
SvT.Visible=not KFv.closed
if KFv.closed then continue end
SvT.Position=UDim2.fromOffset(1,ryt+1)
ryt+=SvT.Size.Y.Offset+rhw
end
end
kvF.body.CanvasSize=UDim2.fromOffset(0,ryt+4)
end
for jca,vB9 in pairs(PKQ.panels)do
if not vB9.dense then continue end
local Xdd=0
for FBV,LAq in ipairs(vB9.slots)do
LAq.Position=UDim2.fromOffset(1,Xdd+1)
Xdd+=LAq.Size.Y.Offset+math.min(rhw,vB9.gap or rhw)
if rhw>6 and vB9.gap then Xdd+=rhw-6 end
end
vB9.body.CanvasSize=UDim2.fromOffset(0,Xdd+3)
end
end
function PKQ.apply(gy2)
if not gy2 or gy2=="Typeface"or gy2=="Text"then
for Ffn,pwh in pairs(PKQ.text)do if Ffn.Parent then PKQ.type(Ffn,pwh)end end
end
if not gy2 or gy2=="Rounding"or gy2=="Outline"then
for std,Q23 in pairs(PKQ.corners)do if std.Parent then PKQ.stylePart(std,Q23,"UICorner")end end
for YfO,MqN in pairs(PKQ.borders)do if YfO.Parent then PKQ.stylePart(YfO,MqN,"UIStroke")end end
end
if not gy2 or gy2=="Motion"or gy2=="Speed"then
TQT.stopThemeMotion()
if PKQ.reduced()then PKQ.stopMotion(true)end
BAh.motion()
end
PKQ.refreshEffects(gy2)
if not gy2 or gy2=="Contrast"then BAh.apply()end
if not gy2 or gy2=="Density"then PKQ.reflow()end
if not gy2 or gy2=="Route"then UNa()end
BYp.BackgroundTransparency=PKQ.values.Transparency/100
PKQ.updateControls()
PKQ.arrangeAlerts()
if PKQ.redraw then PKQ.redraw()end
if PKQ.find and tid=="Find"then PKQ.find()end
end
end)()


;(function()
local nMW,Wjc=VYD(wQb.Find,"Find a setting","search","Details","book-open",wk6)
local ViK=xQO(nMW,42)
local AXl=KMF(ViK,0,2,198,"")
AXl.Name="SettingsSearch"
AXl.Size=UDim2.fromOffset(198,38)
AXl.PlaceholderText="Search settings…"
BAh.set(AXl,"PlaceholderColor3",Ik9)
local EiW=l7f(ViK,204,2,77,38,hgM,7,0,"TextButton")
local d2p=CpR(EiW,"Pinned",0,0,77,38,14,nHe,CxR,Enum.TextXAlignment.Center)
local s6X=l7f(EiW,27,32,23,2,ika,1)
PKQ.symbols[s6X]=EiW
local ftV,IY8={},{}
local koV,EuT,bHp,V6J=nil,false,false,1
local lMU=6
local function i8b(ves,IvX,sA9,UXQ,bnj,S1z,kFG)
local oEW=CpR(ves,IvX,9,sA9,Wjc.w-20,UXQ,bnj,S1z,kFG or CxR)
oEW.TextWrapped=true
return oEW
end
local q8i=xQO(Wjc,138,hgM)
local KPd=i8b(q8i,"",5,30,18,zjV,IYx)
local RkI=i8b(q8i,"",36,26,14,nHe)
local vFQ=i8b(q8i,"",62,71,14,Ik9)
vFQ.TextScaled=true
Ugm("UITextSizeConstraint",vFQ,{MinTextSize=11,MaxTextSize=15})
local function zP4(pfH)
if pfH.pref then PKQ.values[pfH.key]=PKQ.defaults[pfH.key]
elseif pfH.key=="menukey"or pfH.key=="autokey"then
local PiT=PKQ.defaultKeys[pfH.key]
if rG1[pfH.key=="menukey"and"autokey"or"menukey"]==PiT then
qgB("Controls","That key is already assigned. Reset both keys in Profiles.")
return false
end
rG1[pfH.key]=PiT
else
T5U[pfH.key]=TQT.defaults[pfH.key]
if pfH.key=="SprintBoost"then TQT.resetBoost();Wmi.syncStamina()end
end
return true
end
local function PKW(EmR)
if not koV then return end
if EmR and not bHp then
bHp=true
PKQ.find()
return
end
if EmR and koV.section=="Window"then PKQ.resetWindow()
elseif EmR then
for Qa1,tjv in ipairs(PKQ.index)do
if tjv.section==koV.section and tjv.page==koV.page then
if tjv.key=="menukey"or tjv.key=="autokey"then rG1.menukey,rG1.autokey=PKQ.defaultKeys.menukey,PKQ.defaultKeys.autokey
else zP4(tjv)end
end
end
elseif not zP4(koV)then return end
bHp=false
if koV.pref then PKQ.apply();PKQ.save()end
PKQ.saveControls()
fHD()
qgB("Reset",EmR and koV.section.." restored."or koV.title.." restored.")
PKQ.find()
end
local gNN=l7f(Wjc.body,1,4,4,22,nHe,2)
gNN.Name="SearchDestination"
gNN.Visible=false
PKQ.destination=gNN
local md8=nvK(Wjc,"Show in menu","chevron-right",nHe,function()
if not koV then return end
local OrL=koV
if OrL.pref then OrL.pref.closed=false;PKQ.reflow()end
yHj(OrL.page)
OrL.list.body.CanvasPosition=Vector2.new(0,math.max(0,OrL.row.Position.Y.Offset-5))
gNN.Parent=OrL.row
gNN.Position=UDim2.fromOffset(1,math.floor((OrL.row.Size.Y.Offset-22)/2))
PKQ.symbols[gNN]=OrL.row
BAh.set(gNN,"BackgroundColor3",nHe)
gNN.Visible=true
if eeh.SelectedObject and eeh.SelectedObject:IsDescendantOf(BYp)then
local YVu=OrL.row:IsA("GuiButton")and OrL.row or nil
if not YVu then
for KSq,bxn in ipairs(OrL.row:GetChildren())do
if(bxn:IsA("GuiButton")or bxn:IsA("TextBox"))and bxn.Visible
and bxn.Interactable and bxn.Selectable~=false then
YVu=bxn
break
end
end
end
eeh.SelectedObject=YVu
end
end)
local kXz=nvK(Wjc,"Pin setting","sparkle",vyf,function()
if not koV then return end
PKQ.favorites[koV.key]=not PKQ.favorites[koV.key]or nil
PKQ.save()
bHp=false
PKQ.find()
end)
local fQT=nvK(Wjc,"Restore setting","sliders-horizontal",wk6,function()
if bHp then PKW(true)else PKW(false)end
end)
local ioW=nvK(Wjc,"Reset section","layers",ZAK,function()

if bHp then bHp=false;PKQ.find()else PKW(true)end
end)
local function oH2()
md8.Visible,kXz.Visible=koV~=nil and not bHp,koV~=nil and not bHp
local XAA=bHp and Wjc.body.Size.Y.Offset<Wjc.y
if bHp then


local hMe=math.max(0,Wjc.y-Wjc.body.Size.Y.Offset)
if Wjc.body.CanvasPosition.Y~=hMe then Wjc.body.CanvasPosition=Vector2.new(0,hMe)end
end
KPd.Visible,RkI.Visible=not XAA,not XAA
q8i.Position=UDim2.fromOffset(1,XAA and 191 or 1)
q8i.Size=UDim2.fromOffset(Wjc.w-1,XAA and 32 or 138)
vFQ.Position=UDim2.fromOffset(9,XAA and 0 or 62)
vFQ.Size=UDim2.fromOffset(Wjc.w-20,XAA and 32 or 71)
end
PKQ.placeConfirmation=oH2
for PFd=1,lMU do
local gnK=xQO(nMW,36,hgM,"TextButton")
local qQ5=CpR(gnK,"",9,0,243,36,15,zjV)
PKQ.fitLabel(qQ5)
local iK7=CpR(gnK,"›",253,0,24,36,18,Ik9,CxR,Enum.TextXAlignment.Center)
local akf=l7f(gnK,2,8,3,20,ika,1)
PKQ.symbols[akf]=gnK
IY8[PFd]={button=gnK,title=qQ5,mark=iK7,indicator=akf}
Z0n(gnK,function()
koV=ftV[V6J+PFd-1]
Wjc.body.CanvasPosition=Vector2.zero
bHp=false
PKQ.find()
end)
end
local mZ1=xQO(nMW,40)
local jod=CpR(mZ1,"",50,0,181,40,14,Ik9,FOV,Enum.TextXAlignment.Center)
local KFH={}
for Y3O,jvE in ipairs({-1,1})do
local hYj=l7f(mZ1,Y3O==1 and 0 or 237,0,44,40,hgM,7,0,"TextButton")
CpR(hYj,Y3O==1 and"‹"or"›",0,0,44,40,20,zjV,CxR,Enum.TextXAlignment.Center)
KFH[Y3O]=hYj
Z0n(hYj,function()
Wjc.body.CanvasPosition=Vector2.zero
V6J+=jvE*lMU
nMW.body.CanvasPosition=Vector2.zero
koV,bHp=nil,false
PKQ.find()
if eeh.SelectedObject==hYj then eeh.SelectedObject=IY8[1].button end
end)
end
function PKQ.find()
PKQ.confirming=bHp
if bHp then
PKQ.alertGuard=Wjc.body
PKQ.layoutAlerts()
elseif PKQ.alertGuard==Wjc.body then
PKQ.alertGuard=nil
PKQ.layoutAlerts()
end
local EUV=AXl.Text:lower():match("^%s*(.-)%s*$")
local i4l=EUV:gsub("%s+","")
table.clear(ftV)
for S1f,WGW in ipairs(PKQ.index)do
if(not EuT or PKQ.favorites[WGW.key])and(WGW.match:find(EUV,1,true)or WGW.compact:find(i4l,1,true))then table.insert(ftV,WGW)end
end
if V6J>#ftV or V6J<1 then V6J=1 end
if not koV or not table.find(ftV,koV)then koV=ftV[V6J]end
BAh.set(EiW,"BackgroundColor3",EuT and nHe or hgM)
BAh.set(d2p,"TextColor3",EuT and ika or nHe)
s6X.Visible=EuT
if EuT then BAh.set(s6X,"BackgroundColor3",ika)end
local Eml=49
for Qq3,YNM in ipairs(IY8)do
local MxL=ftV[V6J+Qq3-1]
YNM.button.Visible=MxL~=nil
if not MxL then continue end
YNM.title.Text=MxL.title
YNM.mark.Text=PKQ.favorites[MxL.key]and"★"or"›"
BAh.set(YNM.button,"BackgroundColor3",MxL==koV and nHe or hgM)
YNM.indicator.Visible=MxL==koV
if MxL==koV then BAh.set(YNM.indicator,"BackgroundColor3",ika)end
BAh.set(YNM.title,"TextColor3",MxL==koV and ika or zjV)
BAh.set(YNM.mark,"TextColor3",MxL==koV and ika or vyf)
Eml+=42
end
mZ1.Position=UDim2.fromOffset(1,Eml)
nMW.body.CanvasSize=UDim2.fromOffset(0,Eml+43)
jod.Text=#ftV>0 and("%d-%d / %d"):format(V6J,math.min(V6J+lMU-1,#ftV),#ftV)or"No results"
KFH[1].Visible=V6J>1
KFH[2].Visible=V6J+lMU<=#ftV
fQT.Visible,ioW.Visible=koV~=nil,koV~=nil
oH2()
if not koV then
PKQ.refocus(Wjc.body,EiW)
Wjc.body.CanvasSize=UDim2.fromOffset(0,145)
KPd.Text=EuT and"No pinned matches"or"No matches"
RkI.Text=""
vFQ.Text=EuT and"Select Pinned again to browse every setting."
or(EUV:find("theme",1,true)or EUV:find("accent",1,true))and"Open the palette in the title bar to edit themes and colors."
or EUV:find("profile",1,true)and"Open Settings → Profiles to save, load or manage your settings."
or EUV:find("favor",1,true)and"Clear the search, choose a setting, then select Pin setting. Use Pinned to see favorites."
or EUV:find("autoplay",1,true)and"Open Farm to start or pause the farm."
or"Try a shorter word or a channel name."
return
end
Wjc.body.CanvasSize=UDim2.fromOffset(0,Wjc.y)
KPd.Text=koV.title
RkI.Text=koV.page.."  /  "..koV.section
local bjI=koV.pref and PKQ.displayPreference(koV.key)
if not koV.pref then bjI=T5U[koV.key]end
if rG1[koV.key]then bjI=rG1[koV.key].Name end
if typeof(bjI)=="Color3"then bjI="#"..bjI:ToHex()end
if koV.suffix and type(bjI)=="number"then bjI=tostring(bjI)..koV.suffix end
fQT:FindFirstChildOfClass("TextLabel").Text=bHp and"Confirm section reset"or"Restore setting"
vFQ.Text=bHp and"Reset all settings in "..koV.section.."?"or
("Current · "..(type(bjI)=="boolean"and(bjI and"On"or"Off")or tostring(bjI)).."\n"..koV.help)
kXz:FindFirstChildOfClass("TextLabel").Text=PKQ.favorites[koV.key]and"Unpin setting"or"Pin setting"
ioW:FindFirstChildOfClass("TextLabel").Text=bHp and"Cancel · "..koV.section or"Reset "..koV.section
end
local function nKL()
Wjc.body.CanvasPosition=Vector2.zero
V6J,koV,bHp=1,nil,false
nMW.body.CanvasPosition=Vector2.zero
PKQ.find()
end
Z0n(EiW,function()EuT=not EuT;nKL()end)
AXl:GetPropertyChangedSignal("Text"):Connect(nKL)
PKQ.enterSearch=function()bHp=false;PKQ.find()end
function PKQ.cancelSearch()
if not bHp then return false end
bHp=false
PKQ.find()
return true
end
PKQ.find()
end)()

local NX1
;(function()
local g84,VoB="fxhub_dandy/configs","fxhub_dandy/recovery"
local yHo,weQ,k1X={},{},{}
local function bad(Yut)
local lVh={vee_version=2}
if not Yut then
lVh.vee_accent,lVh.vee_theme=BAh.colors()[7],BAh.snapshot()
if TQT.snapshotPreferences then lVh.vee_ui=TQT.snapshotPreferences()end
end
for b9Z,YbG in pairs(TQT.defaults)do
if b9Z=="MachineMove"or b9Z=="MoveOnMachine"or(Yut and b9Z=="Autoplay")then continue end
local JJe=T5U[b9Z]
if typeof(YbG)=="Color3"then lVh["dh_"..b9Z]={Color=JJe:ToHex(),Transparency=0}
elseif type(YbG)=="boolean"or cB1[b9Z]or type(YbG)=="string"then lVh["dh_"..b9Z]=JJe end
end
for rwp,YqB in pairs(rG1)do lVh["dh_"..rwp]={key="Enum.KeyCode."..YqB.Name}end
return lVh
end
local function AQN(LUf)
return type(LUf)=="string"and LUf:match("^%x%x%x%x%x%x$")
end
local function Lvz(uU9,fFu,SI3)
if uU9==nil then return fFu end
local TCY=type(uU9)=="table"and type(uU9.key)=="string"and uU9.key:match("^Enum%.KeyCode%.(%w+)$")
if not TCY then return end
local toG,LJs=pcall(function()return Enum.KeyCode[TCY]end)
if toG and LJs and(SI3 and TQT.keyboardKey(LJs)or TQT.validKey(LJs))then return LJs end
return nil
end


local function s6M(Zvx,w3l)
if type(Zvx)~="string"or#Zvx>65536 then return end
local alk,vul=pcall(lFu.JSONDecode,lFu,Zvx)
if not alk then return end
return PKQ.parseProfile(vul,w3l)
end
function PKQ.parseProfile(qUk,APU)
if type(qUk)~="table"or(qUk.vee_version~=nil and qUk.vee_version~=2)then return end
local oME,o2D={},false
local sj4={values=oME}
for scX,ilu in pairs(TQT.defaults)do
local zuM=qUk["dh_"..scX]
if zuM==nil or scX=="MachineMove"or scX=="MoveOnMachine"then continue end
if type(ilu)=="boolean"and type(zuM)=="boolean"then oME[scX]=zuM
elseif cB1[scX]and type(zuM)=="number"and math.abs(zuM)<math.huge then
oME[scX]=HU0(scX,zuM)
if oME[scX]~=zuM then o2D=true end
elseif typeof(ilu)=="Color3"and type(zuM)=="table"and AQN(zuM.Color)then oME[scX]=nFE(zuM.Color)
elseif scX=="PlayMode"and(zuM=="Extractor"or zuM=="Distractor"or zuM=="Survivalist"or zuM=="AbsoluteGrind")then oME[scX]=zuM
else o2D=true end
end
if qUk.dh_autokey~=nil or qUk.dh_menukey~=nil then
local Ug2=Lvz(qUk.dh_autokey,rG1.autokey,APU)
local Bzo=Lvz(qUk.dh_menukey,rG1.menukey,APU)
if Ug2 and Bzo and Ug2~=Bzo then
sj4.farm,sj4.menu=Ug2,Bzo
else
o2D=true
if Ug2 and not Bzo and Ug2~=rG1.menukey then sj4.farm,sj4.menu=Ug2,rG1.menukey
elseif Bzo and not Ug2 and Bzo~=rG1.autokey then sj4.farm,sj4.menu=rG1.autokey,Bzo end
end
end
if BAh.validSnapshot(qUk.vee_theme)then sj4.theme={vee_theme=qUk.vee_theme}
elseif qUk.vee_theme~=nil then o2D=true
elseif AQN(qUk.vee_accent)then sj4.theme={vee_accent=qUk.vee_accent}
elseif qUk.vee_accent~=nil then o2D=true end
if qUk.vee_ui~=nil then
if PKQ.validSettings(qUk.vee_ui)then
sj4.ui=qUk.vee_ui
local OB1,FnS,eBi=PKQ.validatePreferences(sj4.ui,false)
if eBi then o2D=true end
else o2D=true end
end
if not next(oME)and not sj4.farm and not sj4.theme and not sj4.ui then return end
sj4.skipped=o2D
return sj4
end
local function vH2(OWx,xUd,c7Q)
local vvo=OWx.values
if xUd and vvo.Autoplay~=nil and not(OWx.farm or OWx.ui or OWx.theme)then
local dKf=false
for zQi in pairs(vvo)do if zQi~="Autoplay"then dKf=true;break end end
if not dKf then return"No settings applied. Imports skip farm state."end
end
local PH8=OWx.skipped
xL5,S7i=nil,nil
if OWx.ui then
local aF5,zRi=TQT.restorePreferences(OWx.ui,true)
if aF5==false or zRi then PH8=true end
end


local l8F=OWx.theme and BAh.load(OWx.theme,true)
if OWx.farm then rG1.autokey,rG1.menukey=OWx.farm,OWx.menu end
local w3h=T5U.SprintBoost
for qfw,Pwj in pairs(vvo)do if qfw~="Autoplay"then T5U[qfw]=Pwj end end
if w3h~=T5U.SprintBoost then
if not T5U.SprintBoost then TQT.resetBoost()end
Wmi.syncStamina()
end

if vvo.Autoplay~=nil and not xUd then
pkn(vvo.Autoplay)
if T5U.Autoplay~=vvo.Autoplay then PH8=true end
end
if c7Q then return end
PKQ.saveControls()
fHD()
if OWx.theme and(not l8F or not BAh.save())then return"Theme is temporary. Check file access."end
return PH8 and"Some settings could not be applied."or(xUd and"Imported. Farm state unchanged."or"Profile loaded.")
end

function PKQ.loadControls()
local function pcU(tnc)
if tnc.Version~=1 or tnc.vee_version~=2 or tnc.dh_Autoplay~=nil
or tnc.vee_theme~=nil or tnc.vee_accent~=nil or tnc.vee_ui~=nil then return end
local F2c=PKQ.parseProfile(tnc)
if not F2c or not next(F2c.values)then return end
return F2c
end
local ViY,nyN=PKQ.settingsFile("VeesController_Controls.json",function(QOG)
local oBf=pcU(QOG)
return oBf~=nil,oBf and(oBf.skipped or not oBf.farm)
end)
if not NAV then return end
if ViY then
local jOc=pcU(ViY)
if jOc then vH2(jOc,true,true)end
if type(ViY.Simple)=="boolean"then PKQ.startSimple=ViY.Simple end
if type(ViY.Page)=="string"and nlG[ViY.Page]then PKQ.lastPage=ViY.Page end
end
local PoU,LgH=false,false
function PKQ.saveControls()
PoU=true
PKQ.queueSave()
end
function PKQ.flushControls()
if not PoU then return end
PoU=false
local XYG=bad(true)
XYG.Version,XYG.Simple,XYG.Page=1,tZL and not PKQ.resumeAdvanced,PKQ.lastPage or"Farm"
if nyN(XYG)then
LgH=false
else
PoU=true
if NAV and not LgH then
LgH=true
qgB("Autosave","Could not save controls locally. Check file access.")
end
end
end
end
local function NnT(Xk0)
local qd8=Xk0=="Factory"
xL5,S7i=nil,nil
if qd8 or Xk0=="Controls"then
rG1.autokey,rG1.menukey=PKQ.defaultKeys.autokey,PKQ.defaultKeys.menukey
T5U.RecordDiagnostics=TQT.defaults.RecordDiagnostics
end
if qd8 or Xk0=="Theme"then BAh.load({vee_theme={name="Studio"}},true)end
if qd8 or Xk0=="Interface"then TQT.resetPreferences()end
if qd8 then
pkn(false)
for AWR,fQw in pairs(TQT.defaults)do
T5U[AWR]=typeof(fQw)=="table"and table.clone(fQw)or fQw
end
TQT.resetBoost()
Wmi.syncStamina()
end
fHD()
if qd8 or Xk0=="Controls"then PKQ.saveControls()end
if qd8 or Xk0=="Theme"then return BAh.save()end
return nil
end



local function CSK(cDu,Bsh)
if(utf8.len(cDu)or 0)<=Bsh then return cDu end
local MaZ=math.floor(Bsh*0.5)
return cDu:sub(1,utf8.offset(cDu,MaZ+1)-1).."…"..cDu:sub(utf8.offset(cDu,MaZ-Bsh+1))
end

local function bnR(dVb,uOp)
return#dVb>0 and#dVb<=(uOp and 255 or 251)and utf8.len(dVb)and not dVb:find("[/\\:%c]")
and dVb~="."and dVb~=".."and not dVb:find("^%s")and not dVb:find("%s$")
end
local function Ovz(ziO)
local KRJ,QwQ=pcall(readfile,ziO)
if KRJ and type(QwQ)=="string"then return QwQ end
return nil
end


local function YUz(Jpm)
return not Jpm:lower():match("^.+%.cfg$")
end
local function Gpr(jMX)
return VoB.."/"..jMX:match("[^/]+$")
end


local uy9,Pnv,Yni=false,0,0
local oJm,uwO=false,nil
local function Qwd()return NAV and Pnv==Yni end
local function Sat(hOC,...)
if not Qwd()then return false end

if not oJm and uwO then
oJm=true
uwO(true)
end
TQT.writers=(TQT.writers or 0)+1
local e1I=pcall(hOC,...)
PKQ.writerDone()
return e1I and NAV
end
local function sOk(fe2,xmq)
return Sat(writefile,fe2,xmq)and Ovz(fe2)==xmq and NAV
end
local function IUL(WYx)
local aP7=WYx:match("^(.*)/[^/]+$")
local MER,j01=pcall(isfile,WYx)
if MER and type(j01)=="boolean"then return not j01 and Ovz(WYx)==nil end


local pUZ,FId,qiP=PKQ.listFolder(aP7)
if not pUZ or qiP or Ovz(WYx)~=nil then return false end
for JqZ,Mkk in ipairs(FId)do
local GvT=type(Mkk)=="string"and Mkk:match("([^/\\]+)$")
if GvT and(aP7.."/"..GvT):lower()==WYx:lower()then return false end
end
return true
end


local function KNo(Ch4)
return Ch4 and#Ch4<=65536 and not pcall(lFu.JSONDecode,lFu,Ch4)
end
local t8f,XOD
local function e3q(c9z,Qlq)
if not s6M(Qlq)then return"Could not encode profile."end
if not bnR(c9z)then return"Enter a valid profile name."end
pcall(makefolder,"fxhub_dandy")
pcall(makefolder,g84)
local Fyq=g84.."/"..c9z..".cfg"
pcall(makefolder,VoB)
if k1X[c9z]or(YUz(c9z)and s6M(Ovz(VoB.."/"..c9z)))then
return"Name in use by recovery. Choose a new name."
end
if YUz(c9z)and s6M(Ovz(g84.."/"..c9z))then return"Name in use. Choose a new name."end
if yHo[c9z]or not IUL(Gpr(Fyq))or not IUL(Fyq)then
return"Name in use or folder unavailable."
end
if not sOk(Fyq,Qlq)then
local Ywe=Ovz(Fyq)
if KNo(Ywe)then t8f,XOD=Fyq,Ywe end
return"Save unverified. Retry or use a new name."
end
return nil
end
local C6D,qxJ
local function eTj(KPE,x3D,H53,ruh)
local BZy=s6M(x3D)
if not BZy or BZy.skipped then return"Could not encode profile."end
if not H53 or Ovz(KPE)~=H53 then return"File changed. Refresh and try again."end
if KPE==t8f and H53==XOD and IUL(Gpr(KPE))then
if Ovz(KPE)~=H53 or not sOk(KPE,x3D)then return"Could not verify the new file."end
t8f,XOD=nil,nil
return
end

local sXd=s6M(H53,true)
if not sXd or sXd.skipped then return"Invalid file. Save under a new name."end
pcall(makefolder,VoB)
local xvS=Gpr(KPE)
local Jxx=Ovz(xvS)
if Jxx~=ruh then return"Backup changed. Refresh and try again."end
if Jxx then
local xwa=s6M(Jxx,true)
if(not xwa or xwa.skipped)and not(xvS==C6D and Jxx==qxJ)then
return"Backup protected. Use a new name."
end
elseif not IUL(xvS)then return"Backup unavailable. Original unchanged."end
if not Qwd()then return end
if not sOk(xvS,H53)then
local V3e=Ovz(xvS)
if KNo(V3e)then
if Jxx then sOk(xvS,Jxx)
else C6D,qxJ=xvS,V3e end
end
return"Backup failed. Original unchanged."
end
C6D,qxJ=nil,nil
if Ovz(KPE)~=H53 then return"File changed. Refresh and try again."end
if not Qwd()then return end
if not sOk(KPE,x3D)then
local PGW=Ovz(KPE)
if PGW==H53 then return"Write failed. Original unchanged."end
if KNo(PGW)and Ovz(KPE)==PGW and sOk(KPE,H53)then
return"Write failed. Original restored."
end
return"Write not verified. Check file and backup."
end
return nil
end
local function lHA(Km6,rMU,M8p)
local ooG=Gpr(Km6)
if not rMU or Ovz(ooG)~=M8p or Ovz(Km6)~=rMU or not Qwd()then
return"File changed. Refresh and try again."
end
if not Sat(delfile,Km6)or not IUL(Km6)then return"Could not verify deletion."end
if M8p then
if Ovz(ooG)~=M8p or not Sat(delfile,ooG)or not IUL(ooG)then
return"Profile removed. Backup may remain.",true
end
elseif not IUL(ooG)then return"Profile removed. Check backup access.",true end
return nil
end



local V6F=OE7.w-1
local vDx=xQO(OE7,170)
local byw=l7f(vDx,0,0,V6F,170)
local qTV=l7f(vDx,0,0,V6F,170,hgM,8)
qTV.Visible=false
local QuN=l7f(byw,0,0,V6F,40,hgM,8)
CpR(QuN,"Name",10,0,52,40,15)
local iIW=KMF(QuN,61,5,V6F-67,"Default")
iIW.Name="ProfileName"
local atM=CpR(qTV,"",10,6,V6F-20,26,18,zjV,IYx)
local wU1=CpR(qTV,"",10,34,V6F-20,45,14,Ik9)
wU1.TextScaled=true
PKQ.fit[wU1]=Ugm("UITextSizeConstraint",wU1,{MinTextSize=11,MaxTextSize=16})
wU1.TextWrapped=true
local Wn9=KMF(qTV,10,84,V6F-20,"")
Wn9.Name="ProfileInput"
for tPf,lbQ in ipairs({iIW,Wn9})do
lbQ.ClipsDescendants=true
lbQ.TextXAlignment=Enum.TextXAlignment.Left
BAh.set(lbQ,"PlaceholderColor3",Ik9)
Ugm("UIPadding",lbQ,{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})
end
function TQT.profileOpen()return qTV.Visible or(uy9 and Qwd())end
local function g4Y(yta)
if uy9 or not NAV then return end
uy9,Yni=true,Pnv
local Xji,GVr=pcall(yta)
uy9=false
if oJm then
oJm=false
if NAV then uwO(false)end
end
if not Qwd()then return end
if not Xji then qgB("Profiles","Operation failed. Check file access.")
elseif GVr then qgB("Profiles",GVr)end
end
local function I18(JZr,HfY,uVF,Gf9,Gqi,dgW,gEb)
local DI9=l7f(JZr,HfY,uVF,Gf9,36,dgW,7,1,"TextButton")
DI9.Name="Profile"..Gqi
local DWR=CpR(DI9,Gqi,3,0,Gf9-6,36,15,(dgW==hgM or dgW==ZEj)and zjV or ika,CxR,Enum.TextXAlignment.Center)

if gEb==TQT.cancelProfile then Z0n(DI9,gEb)
else Z0n(DI9,function()g4Y(gEb)end)end
return DI9,DWR
end
local yHe,G93,SCS
local Lqv=I18(qTV,10,82,V6F-20,"Use backup",ZEj,function()
if SCS then return SCS()end
return nil
end)
Lqv.Visible=false
local F2f=l7f(qTV,10,36,V6F-20,81)
local function L8Y()
yHe,SCS=nil,nil
Lqv.Visible=false
c7R(qTV)
Wn9.Text=""
qTV.Visible,byw.Visible=false,true
PKQ.refocus(qTV,G93 or iIW)
G93=nil
PKQ.alertGuard=nil
PKQ.layoutAlerts()
end
function TQT.cancelProfile()
if oJm then return true end
Pnv+=1
if not qTV.Visible then return false end
L8Y()
return true
end
local jM2,Bcx=I18(qTV,10,124,126,"Confirm",nHe,function()
if yHe then return yHe(Wn9.Text)end
return nil
end)
local w5i,P08=I18(qTV,V6F-136,124,126,"Cancel",ZEj,TQT.cancelProfile)
uwO=function(cBy)
w5i.Interactable=not cBy
jM2.Interactable=not cBy
P08.Text=cBy and"Working…"or"Cancel"
end
local function yAJ(tBy,dWt,qmj,bEg,SNl,I8D,ZFe)
if not Qwd()then return end
yHe=bEg
F2f.Visible=false
SCS=nil
Lqv.Visible=false
wU1.Visible=true
atM.Text,wU1.Text=tBy,dWt
Wn9.Visible=SNl~=nil
Wn9.TextEditable=not ZFe
Wn9.Text,Wn9.PlaceholderText=SNl or"",I8D or""
wU1.Size=UDim2.fromOffset(V6F-20,Wn9.Visible and 45 or 80)
jM2.Visible=bEg~=nil
Bcx.Text,P08.Text=qmj,bEg and"Cancel"or"Done"
BAh.set(jM2,"BackgroundColor3",(qmj=="Delete"or qmj=="Reset")and ZAK or nHe)
qTV.Visible=true
local h6K=PKQ.refocus(byw,w5i)
if h6K then G93=h6K end
PKQ.refocus(qTV,w5i)
byw.Visible=false
OE7.body.CanvasPosition=Vector2.zero
PKQ.alertGuard=OE7.body
PKQ.layoutAlerts()
if Wn9.Visible and not ZFe then
Wn9:CaptureFocus()
Wn9.CursorPosition=(utf8.len(Wn9.Text)or 0)+1
Wn9.SelectionStart=1
end
end
local function TEQ()
yAJ("Restore defaults","","",nil)
wU1.Visible,F2f.Visible=false,true
end
for Ubp,qPJ in ipairs({"Controls","Theme","Interface","Factory"})do
local yqV=({
Controls="Restore the farm and menu keys and the diagnostics switch?",
Theme="Restore the Studio theme and clear your custom colors?",
Interface="Restore default interface preferences?",
Factory="Stop farming and restore all settings, including custom colors? Saved profiles stay intact.",
})[qPJ]
I18(F2f,((Ubp-1)%2)*135,math.floor((Ubp-1)/2)*43,126,qPJ,qPJ=="Factory"and ZAK or ZEj,function()
yAJ("Reset "..qPJ:lower().." settings?",yqV,"Reset",function()
local eSD=NnT(qPJ)
if not Qwd()then return end
L8Y()
if eSD==false then return"Defaults applied. Theme is temporary."end
return qPJ.." defaults restored."
end)
end)
end
local mUT,y96=1,6
local F2i=xQO(OE7,36)
local FHY=CpR(F2i,"Reading saves…",5,0,V6F-95,36,15,Ik9)
local ByY={}
local wir=OE7.y
local P2G,DUn,LfB,myp,pDu
local function Mxu(ZaC)
local x7z=math.max(1,math.ceil(#weQ/y96))
mUT=math.clamp(mUT,1,x7z)
for dWD,LUx in ipairs(ByY)do
local mik=weQ[(mUT-1)*y96+dWD]
LUx[1].Visible=mik~=nil
LUx[2].Text=mik and((k1X[mik]and"Recover · "or"")..CSK(mik,k1X[mik]and 8 or 14))or""
LUx.name=mik
end
FHY.Text="Saved · "..#weQ
OE7.body.CanvasPosition=Vector2.new(0,ZaC and wir-42 or 0)
local sAT=math.min(y96,#weQ-(mUT-1)*y96)
local ozv=wir+sAT*(36+(OE7.gap or 6))
P2G.Visible=x7z>1
P2G.Position=UDim2.fromOffset(1,ozv+1)
LfB.Visible,myp.Visible=mUT>1,mUT<x7z
DUn.Text=mUT.." / "..x7z
OE7.body.CanvasSize=UDim2.fromOffset(0,math.min(pDu,ozv+(x7z>1 and 42 or 0)))
end
I18(F2i,V6F-86,0,86,"Refresh",hgM,function()
if PKQ.readingProfiles then return"Still reading saves."end
TQT.spawn(NX1)
return nil
end)
for pLt=1,y96 do
local TR5=xQO(OE7,36,hgM,"TextButton")
local Bgm=CpR(TR5,"",10,0,V6F-20,36,15,zjV)
PKQ.fitLabel(Bgm)
ByY[pLt]={TR5,Bgm}
Z0n(TR5,function()
if uy9 then return end
L8Y()
iIW.Text=ByY[pLt].name or""
OE7.body.CanvasPosition=Vector2.zero
end)
end
P2G=xQO(OE7,36)
DUn=CpR(P2G,"",87,0,V6F-174,36,15,Ik9,FOV,Enum.TextXAlignment.Center)
LfB=I18(P2G,0,0,83,"Previous",hgM,function()mUT-=1;Mxu(true)end)
myp=I18(P2G,V6F-83,0,83,"Next",hgM,function()mUT+=1;Mxu(true)end)
pDu=OE7.y
Mxu()
FHY.Text="Reading saves…"
local function iDe()
local gDk,pjN,GUG=PKQ.listFolder(g84)
if not NAV then return end
local Euf,Hwy,jcX={},{},{}
if gDk then
for axB,IYD in ipairs(pjN)do
local pKy=type(IYD)=="string"and IYD:match("([^/\\]+)$")
if not pKy then continue end
local yda=pKy:match("^(.+)%.cfg$")
local ks1=yda or pKy
if not bnR(ks1,not yda)then continue end
local Wbu=g84.."/"..pKy
if not yda then

local vyy=s6M(Ovz(Wbu))
if not NAV then return end
if not vyy or vyy.values.Autoplay==nil then continue end
elseif type(isfile)=="function"then
local NPB,Ne7=pcall(isfile,Wbu)
if NPB and not Ne7 then continue end
end
if not Hwy[ks1]then table.insert(Euf,ks1)end
if yda or not Hwy[ks1]then Hwy[ks1]=Wbu end
end
end
if not NAV then return end
local rN9,BjH=PKQ.listFolder(VoB)
if not NAV then return end
if rN9 then
for BR3,sKT in ipairs(BjH)do
if not NAV then return end
local AYK=type(sKT)=="string"and sKT:match("([^/\\]+)$")
local ScG=AYK and AYK:match("^(.+)%.cfg$")
local ZZb=ScG or AYK
if ZZb and bnR(ZZb,not ScG)and not Hwy[ZZb]and not jcX[ZZb]then
if not ScG and not s6M(Ovz(VoB.."/"..AYK))then continue end
jcX[ZZb]=AYK
table.insert(Euf,ZZb)
end
end
end
table.sort(Euf)
if not NAV then return end
yHo,weQ,k1X=Hwy,Euf,jcX
Mxu()

if not gDk or GUG and#weQ==0 then FHY.Text="List unavailable"
elseif#weQ==0 then FHY.Text="No saves yet"end
end
NX1=function()
if PKQ.readingProfiles or not NAV then return end
PKQ.readingProfiles=true
FHY.Text="Reading saves…"
local IL5=pcall(iDe)
PKQ.readingProfiles=false
if NAV and not IL5 then FHY.Text="Refresh to retry"end
end
PKQ.indexProfiles=NX1
local function S58(F28,dCI)
if not Qwd()then return end
L8Y()
iIW.Text=F28
TQT.spawn(NX1)
return dCI
end
local function oy9(e6N)
xL5=nil
c7R(byw)
if e6N=="Export"then
local PH3=lFu:JSONEncode(bad())
yAJ("Export current settings","Copy the selected JSON to transfer your current settings.","",nil,PH3)
return
elseif e6N=="Import"then
yAJ("Import settings","Applies settings. Keeps saved profiles.","Apply",function(YdG)
local Q9N=s6M(YdG)
if not Q9N then return"Invalid or unsupported profile."end
local qhg=vH2(Q9N,true)
if Qwd()then L8Y()end
return qhg
end,"","Paste JSON here")
return
elseif e6N=="Reset"then
TEQ()
return
end
if PKQ.readingProfiles then return"Reading saves. Try again shortly."end
local DZM=iIW.Text:match("^%s*(.-)%s*$")
if not bnR(DZM,YUz(DZM))then return"Enter a valid profile name."end
local RT1=yHo[DZM]
if not RT1 and k1X[DZM]and e6N=="Load"then
RT1=g84.."/"..k1X[DZM]
elseif not RT1 and not k1X[DZM]then
local X2L=g84.."/"..DZM..".cfg"
if#DZM<=251 and Ovz(X2L)then RT1=X2L
elseif(e6N=="Load"or e6N=="Save")and YUz(DZM)then

local Ll4=g84.."/"..DZM
local m2o=s6M(Ovz(Ll4))
if m2o and m2o.values.Autoplay~=nil then RT1=Ll4 end
end
if not Qwd()then return end
end
if e6N=="Save"and not RT1 then
local jBu=e3q(DZM,lFu:JSONEncode(bad()))
if jBu then return jBu end
return S58(DZM,"Profile created.")
end


if not RT1 and e6N=="Load"then RT1=g84.."/"..DZM..(#DZM<=251 and".cfg"or"")end
if not RT1 then return"Select a saved profile first."end
local UyW=Ovz(RT1)
if e6N=="Load"then
if not Qwd()then return end
local rmY=s6M(UyW)
if rmY and not rmY.skipped then return vH2(rmY)end
local X26=s6M(Ovz(Gpr(RT1)))
if not Qwd()then return end
if rmY then
if not X26 or X26.skipped then return vH2(rmY)end
local function Cfp(zzh)
local ndz=vH2(zzh)
if Qwd()then L8Y()end
return ndz
end
yAJ("Incomplete profile","Load valid settings only or use the last complete backup. Files stay intact.","Load valid",function()
return Cfp(rmY)
end)
wU1.Size=UDim2.fromOffset(V6F-20,45)
SCS=function()return Cfp(X26)end
Lqv.Visible=true
return
end
if not X26 and not UyW and not yHo[DZM]and not k1X[DZM]and YUz(DZM)then
X26=s6M(Ovz(VoB.."/"..DZM))
end
if not X26 then return"Invalid or unreadable profile."end
yAJ("Recover settings?","The current file could not be read. Load its last backup and save under a new name.","Recover",function()
local oRp=vH2(X26)
if Qwd()then L8Y()end
return oRp
end)
return
end
if not UyW or#UyW>65536 then return"Unreadable or oversized profile."end
if e6N=="Save"or e6N=="Delete"then
local Gcq=Ovz(Gpr(RT1))
local nQM=CSK(DZM,14)
local jIg=nQM~=DZM and DZM or nil
yAJ(e6N=="Save"and"Replace profile?"or"Delete profile?",nQM,e6N=="Save"and"Replace"or"Delete",function()
local YtM,Iba
if e6N=="Save"then
if Ovz(Gpr(RT1))~=Gcq then return"Backup changed. Refresh and try again."end
YtM=eTj(RT1,lFu:JSONEncode(bad()),UyW,Gcq)
else YtM,Iba=lHA(RT1,UyW,Gcq)end
if Iba then return S58(DZM,YtM)end
if YtM then return YtM end
return S58(e6N=="Delete"and""or DZM,e6N=="Delete"and"Profile deleted."or"Profile saved.")
end,jIg,nil,jIg~=nil)
return
end
if not s6M(UyW)then return"Invalid profile. Try Load to recover."end
yAJ(e6N.." profile",CSK(DZM,14),e6N,function(xR8)
local VrN=xR8:match("^%s*(.-)%s*$")
if Ovz(RT1)~=UyW then return"File changed. Refresh and try again."end
local wkf=e3q(VrN,UyW)
if wkf then return wkf end
if e6N=="Rename"then


local vbm=Gpr(RT1)
local EEm=Ovz(vbm)
local dOa=VoB.."/"..VrN..".cfg"
if EEm then
pcall(makefolder,VoB)
if not IUL(dOa)or not sOk(dOa,EEm)or Ovz(vbm)~=EEm then
return S58(VrN,"Copy saved. Kept original and backup.")
end
elseif not IUL(vbm)then
return S58(VrN,"Copy saved. Cannot verify backup access.")
end
if Ovz(g84.."/"..VrN..".cfg")~=UyW or(EEm and Ovz(dOa)~=EEm)then
return S58(DZM,"Copy changed. Kept original and backup.")
end
local Sj2,VPE=lHA(RT1,UyW,EEm)
if VPE then return S58(VrN,"Renamed. Check original backup.")end
if Sj2 then return S58(VrN,"Copy saved. Original could not be removed.")end
end
return S58(VrN,e6N=="Rename"and"Profile renamed."or"Profile duplicated.")
end,e6N=="Rename"and DZM or DZM.." copy","New profile name")
return nil
end
for v5N,nKK in ipairs({{"Save","Load","Delete"},{"Duplicate","Rename"},{"Import","Export","Reset"}})do
local Wv2=math.floor((V6F+7)/#nKK)-7
for ceG,rKj in ipairs(nKK)do
I18(byw,(ceG-1)*(Wv2+7),45+(v5N-1)*44,Wv2,rKj,rKj=="Save"and nHe or hgM,function()return oy9(rKj)end)
end
end
N1l.Settings:GetPropertyChangedSignal("Visible"):Connect(function()
if not N1l.Settings.Visible then L8Y()end
end)
end)()
local WMy=l7f(lyP,-3,223,636,209,nil,0,0,"CanvasGroup")
local SVm=l7f(WMy,3,4,630,203)
PKQ.quick,PKQ.readings={},{}

do
local function QtR(b41,qFr,DUe,aiH,pW7)
local QKi=202
local oMH=l7f(SVm,b41*(QKi+12),0,QKi,105,ZEj,11,2,"TextButton")
oMH.Name=DUe
local mCR=w3s(oMH,aiH,15,14,31,pW7)
local GMD=CpR(oMH,qFr,15,54,QKi-30,37,22,zjV,IYx)
GMD.TextScaled=true
Ugm("UITextSizeConstraint",GMD,{MinTextSize=12,MaxTextSize=22})
local icP=l7f(oMH,QKi-54,18,39,23,ika,12,1)
PKQ.quick[b41+1]={button=oMH,caption=GMD,track=icP,glyph=mCR}
local J9D=l7f(icP,3,3,17,17,Ik9,9)
PKQ.symbols[icP]=oMH
PKQ.symbols[J9D]=icP
local wWe
table.insert(au6,function()
local qZk=T5U[DUe]
if qZk==wWe then return end
local Atx=wWe~=nil and KwU and 0.15 or 0
wWe=qZk
mtQ(icP,Atx,{BackgroundColor3=qZk and nHe or ika})
mtQ(J9D,Atx,{BackgroundColor3=qZk and ika or Ik9,Position=UDim2.fromOffset(qZk and 19 or 3,3)})
end)
Z0n(oMH,function()iPE(DUe)end)
end
QtR(0,"Infinite Stamina","SprintBoost","zap",vyf)
QtR(1,"Noclip","ManualNoclip","ghost",p7a)
QtR(2,"Low power","TrueAFK","battery-charging",nHe)
end
local tUO=l7f(SVm,0,119,630,82,ZEj,12,2)

local nYJ={}
local function WlJ(pvL,cDv,cYU)
local kw7=nYJ[pvL]
local Vly=0
if type(cDv)=="number"and type(cYU)=="number"and cYU>0 then
Vly=math.round(132*math.clamp(cDv/cYU,0,1))
end
if kw7.width~=Vly then
mtQ(kw7.fill,kw7.width and 0.18 or 0,{Size=UDim2.fromOffset(Vly,4)})
kw7.width=Vly
end
end
for RYF,AbN in ipairs({{"Floor","layers",p7a,qY7},{"Machines","cpu",vyf,VtW},
{"Stamina","battery-charging",nHe,sji},{"Twisteds","ghost",ZAK,EhW}})do
local BOA=13+(RYF-1)*156
local u9h={}
PKQ.readings[RYF]=u9h
if RYF>1 then u9h.divider=l7f(tUO,BOA-8,13,1,56,hgM)end
u9h.icon=w3s(tUO,AbN[2],BOA,13,17,AbN[3])
u9h.title=CpR(tUO,AbN[1],BOA+24,8,117,26,15,Ik9)
local PNF=CpR(tUO,AbN[4].Text,BOA,36,144,33,17,zjV)
u9h.value=PNF
if RYF==2 or RYF==3 then
local b18=l7f(tUO,BOA,70,132,4,ika,2)
u9h.bar=b18
nYJ[RYF]={fill=l7f(b18,0,0,0,4,AbN[3],2)}
PKQ.symbols[nYJ[RYF].fill]=b18
BAh.set(b18,"BackgroundColor3",ika)
BAh.set(nYJ[RYF].fill,"BackgroundColor3",AbN[3])
end

if RYF==3 then
nYJ[RYF].value=PNF
else
AbN[4]:GetPropertyChangedSignal("Text"):Connect(function()PNF.Text=AbN[4].Text end)
end
end

local function Otf()
wgh=l7f(YFT,0,0,266,280,ika,14,0,"CanvasGroup")
wgh.ZIndex=3
wgh.GroupTransparency=1
NPq=Ugm("UIScale",wgh,{Scale=1})
iFb()
wgh.Name="RouteOverview"
wgh.Visible=false
local bX3=CpR(wgh,"",12,13,242,35,23,nHe,IYx,Enum.TextXAlignment.Center)
local rXi=nFE("50796B")
local akk,Dp7=133,157
for IU5,C6x in ipairs({57,209})do l7f(wgh,C6x-5,84,10,148,rXi,4)end
l7f(wgh,57,Dp7-5,152,10,rXi)
local SLn={
{{{-16,11},{-16,-8},{9,-8},{13,-4},{13,11},{-16,11}},{{-10,-9},{-10,-13},{3,-13},{3,-9}},{{-10,12},{-10,15}},{{8,12},{8,15}},{{1,-6},{-3,1},{2,1},{-2,8}}},
{{{-16,8},{11,8},{16,12},{12,15},{-13,15},{-17,12},{-16,8}},{{7,8},{13,-11},{7,-11}},{{9,-14},{17,-14},{17,-10},{9,-10},{9,-14}}},
{{{-14,14},{-14,-13},{14,-13},{14,14},{-14,14}},{{0,-12},{0,14}},{{-10,-1},{-7,-4},{-4,-1}},{{4,-2},{7,1},{10,-2}}},
{{{2.0,-6.0},{1.2,-3.0},{-1.0,-0.8},{-4.0,0.0},{-7.0,-0.8},{-9.2,-3.0},{-10.0,-6.0},{-9.2,-9.0},{-7.0,-11.2},{-4.0,-12.0},{-1.0,-11.2},{1.2,-9.0},{2.0,-6.0}},{{-16,13},{-16,9},{-13,5},{-8,3},{0,3},{5,5},{8,9},{8,13}},{{7,-12},{11,-11},{14,-8},{14,-4},{11,-1}},{{10,4},{14,6},{17,10},{17,13}}},
}
for KhE,QaF in ipairs(SLn)do
local xyF=KhE%2==1 and 57 or 209
local gS5=KhE<=2 and 87 or 227
local ioL=l7f(wgh,xyF-42,gS5-26,84,52,ZEj,9,1)
for AD6,LnO in ipairs(QaF)do
for vnd=2,#LnO do
local t1i,IFc=LnO[vnd-1],LnO[vnd]
LOn(ioL,42+t1i[1],26+t1i[2],42+IFc[1],26+IFc[2],zjV,2.5)
end
end
end
local R0p={}
for vkK=1,10 do R0p[vkK]=l7f(wgh,0,0,0,3,nHe,2)end
local o3p=l7f(wgh,akk,Dp7,1,1,nHe,20)
o3p.AnchorPoint=Vector2.new(0.5,0.5)
o3p.Visible=false
local oDA=0
local k5Q=l7f(wgh,0,0,9,9,zjV,5,1)
k5Q.AnchorPoint=Vector2.new(0.5,0.5)
local amX=Ugm("NumberValue",wgh,{Value=0})
local iZ6,uol=0,0
local aeE=l7f(wgh,0,0,266,280)
local yii=l7f(aeE,0,0,0,3,nHe,1)
local lKB={}
for CRe,dFL in ipairs({117,149})do
local Dw8=l7f(aeE,0,0,0,2,Ik9,1)
local AO2=l7f(aeE,dFL,65,16,16,ika,8,1)
AO2.AnchorPoint=Vector2.new(0.5,0.5)
lKB[CRe]={x=dFL,arm=Dw8,well=AO2,scale=Ugm("UIScale",AO2,{Scale=1}),node=l7f(AO2,4,4,8,8,Ik9,4)}
end
local function Rnf(zdU,tpp,ixz,srX,IpX,t3z)
zdU.AnchorPoint=Vector2.new(0.5,0.5)
zdU.Position=UDim2.fromOffset((tpp+srX)/2,(ixz+IpX)/2)
zdU.Size=UDim2.fromOffset(math.sqrt((srX-tpp)^2+(IpX-ixz)^2)+1,t3z)
zdU.Rotation=math.deg(math.atan2(IpX-ixz,srX-tpp))
end
local function eTC(Psi)
if Psi<=68 then return akk+iZ6*Psi,Dp7 end
local QWi=math.pi*4
if Psi<68+QWi then
local yAf=(Psi-68)/8
return akk+iZ6*(68+8*math.sin(yAf)),Dp7+uol*(8-8*math.cos(yAf))
end
return akk+iZ6*76,Dp7+uol*(8+Psi-68-QWi)
end
local function SLW()
local cnl=math.pi*4
local taa=68+cnl+36

local Sax=taa*math.min(amX.Value,1)
for bqH,hjd in ipairs(R0p)do
local Yp1=bqH==1 and 0 or 68+(bqH-2)*cnl/8
local FU0=bqH==1 and 68 or(bqH==10 and taa or Yp1+cnl/8)
hjd.Visible=Sax>Yp1
if hjd.Visible then
local RR8,uJj=eTC(Yp1)
local f4P,HUD=eTC(math.min(FU0,Sax))
Rnf(hjd,RR8,uJj,f4P,HUD,3)
end
end
local PzP,Ikx=eTC(Sax)
k5Q.Position=UDim2.fromOffset(PzP,Ikx)
local IPJ=amX.Value-1
aeE.Visible=IPJ>0
if aeE.Visible then
local xWj=akk+iZ6*34
Rnf(yii,xWj,87,xWj-iZ6*34*math.min(IPJ/0.5,1),87,3)
local QuU=math.clamp((IPJ-0.5)/0.4,0,1)
for Vud,qQG in ipairs(lKB)do
qQG.arm.Visible=QuU>0
if qQG.arm.Visible then
Rnf(qQG.arm,akk,87,akk+(qQG.x-akk)*QuU,87-22*QuU,2)
end
qQG.well.Visible=IPJ>0.9
if qQG.well.Visible then qQG.scale.Scale=math.min((IPJ-0.9)*10,1)end
end
end
end
mwz(amX.Changed:Connect(SLW))
SLW()
local function V3L()
if ShP("InElevator")then return"In elevator",-1,1,wk6 end
if not T5U.Autoplay then return"Paused",0,0,Ik9 end
if nUR.routeTarget and nUR.routeTarget.Parent then
local VZ6=nUR.routeTitle=="Treadmill"
local z4o=Qns(nUR.routeTarget)
local GdW=z4o and(VZ6 and"Running treadmill"or"Extracting")or nUR.routeTitle
return GdW or"Machine",VZ6 and 1 or-1,-1,VZ6 and p7a or nHe,z4o,nUR.routeTarget
end
if nUR.routeItem and nUR.routeItem.Parent then
local bca=nUR.routeItem.Name
local Bgh=bca:lower():find("candy",1,true)~=nil or bca=="BonBon"
return Bgh and"Going to candy"or"Picking up "..bca:gsub("(%l)(%u)","%1 %2"),0,0,Bgh and Egz or vyf
end
if fKt:lower():find("elevator",1,true)then return fKt,-1,1,wk6 end
if fKt=="Shopping"then return"Shopping",-1,1,vyf end
if fKt=="Waiting for floor"or fKt=="Dead / spectating"then return fKt,0,0,Ik9 end
if nUR.fleeing then return"Evading",0,0,ZAK end
return"Exploring",0,0,nHe
end
local pUA=false
local tfx,uNb,EJ5
local kvE=0
local function sj8(Sf2)
if kvE==Sf2 then return end
kvE=Sf2
local xME=amX.Value
local mee=math.abs(math.min(Sf2,1)-math.min(xME,1))
local pjs=math.abs(math.max(Sf2-1,0)-math.max(xME-1,0))
local fbr=mee*(Sf2>xME and 0.75 or 0.45)+pjs*0.4
mtQ(amX,fbr,{Value=Sf2},UNa,Enum.EasingDirection.InOut)
end
UNa=function()
local YMq=PKQ.values.Route and T5U.Autoplay and(not KwU or(tid=="Farm"and not BAh.editorOpen and not PKQ.small))
if YMq~=pUA then
pUA=YMq
wgh.Visible=true
mtQ(LWf,0.24,{Value=YMq and 278 or 0})
mtQ(wgh,0.18,{GroupTransparency=YMq and 0 or 1},function()
wgh.Visible=pUA
end)
end
if not YMq then return end
local ZPu,ikl,OHS,QZU,f3u,qot=V3L()
local k0x=ikl~=iZ6 or OHS~=uol or qot~=uNb or(qot==nil and ZPu~=tfx)
if k0x and amX.Value>0 then
sj8(0)
return
end
if k0x or ZPu~=tfx then
tfx,uNb,EJ5=ZPu,qot,nil
bX3.Text=ZPu;BAh.set(bX3,"TextColor3",QZU)
iZ6,uol=ikl,OHS
BAh.set(yii,"BackgroundColor3",QZU)
for Mbi,NgR in ipairs(R0p)do BAh.set(NgR,"BackgroundColor3",QZU)end
end
o3p.Visible=ZPu=="Exploring"and not PKQ.reduced()
if o3p.Visible and os.clock()>=oDA then
oDA=os.clock()+2
mtQ(o3p,0,{Size=UDim2.fromOffset(8,8),BackgroundTransparency=0.45})
mtQ(o3p,1,{Size=UDim2.fromOffset(30,30),BackgroundTransparency=1})
end
if f3u then
local TiM=math.clamp(mPL(qot),0,1)
if TiM~=EJ5 then
EJ5=TiM
for ZCr,gEu in ipairs(lKB)do
mtQ(gEu.node,0.18,{BackgroundColor3=Ik9:Lerp(QZU,math.clamp(TiM*2-ZCr+1,0,1))})
end
end
end
if f3u and amX.Value>=1 then
sj8(2)
else
sj8(ikl==0 and 0 or 1)
end
end
table.insert(au6,UNa)
end
Otf()
local ISk=l7f(ZNT,0,17,163,36,ika,10,1)
local DSt,Xde,BlW={},{},{}
PKQ.lastPage="Farm"
local j2f=Ugm("NumberValue",BYp,{Name="AdvancedAmount",Value=0})
local VMk="discord.gg/4vmQzwzvUD"

local uzX=l7f(BYp,14,84,636,49,nil,0,0,"CanvasGroup")
local sq5=l7f(uzX,3,3,432,43,ZEj,10,1,"TextButton")
local ymU=l7f(uzX,447,3,186,43,ZEj,10,1,"TextButton")
ymU.Name="DiscordBanner"
w3s(sq5,"sliders-horizontal",14,11,21,nHe)
w3s(ymU,"radio",12,11,21,vyf)
PKQ.exploreText=CpR(sq5,"Explore advanced controls  ›",46,0,375,43,16,zjV)
PKQ.hintNames[sq5]="Open Advanced"
PKQ.communityText=CpR(ymU,"Community  ›",41,0,135,43,16,nHe,CxR,Enum.TextXAlignment.Center)
PKQ.farmFit=Ugm("UIScale",wQb.Farm,{Scale=1})
PKQ.routine=XTm
PKQ.feed=vXZ


function PKQ.layout(W6L,U8D)
local zSv=TQT.smallView(U8D)
local eAp=zSv or PKQ.values.Sidebar=="Icons"
local cP8=PKQ.tight and 50 or eAp and 64 or 184
local zfG=PKQ.slim and 328 or zSv and math.clamp(math.floor((U8D.Y-14)/0.9),370,581)or 581
PKQ.compact=eAp
if PKQ.small~=zSv then
PKQ.small=zSv
PKQ.controls.Sidebar()
PKQ.controls.Position()
if tid=="Find"and PKQ.find then PKQ.find()end
end
alK,bGc=664+(cP8-2)*W6L,zfG+(PKQ.slim and 0 or 3*W6L)
if PKQ.inPortrait then return end
if PKQ.lastHeight==zfG and PKQ.lastCompact==eAp then return end
PKQ.lastHeight,PKQ.lastCompact=zfG,eAp
CU5.Size=UDim2.fromOffset(cP8,zfG-(PKQ.slim and 54 or 72))
eCA.Size=UDim2.fromOffset(2,zfG-(PKQ.slim and 54 or 72))
Ran.Visible=not eAp
for xKE,QqL in ipairs(iGa)do
QqL.bar.Visible=true
QqL.bar.Position=UDim2.fromOffset(eAp and 12 or 18,yN3(QqL.index)-11)
QqL.bar.Size=UDim2.fromOffset(eAp and cP8-24 or 148,2)
end
for uTA,FjH in pairs(nlG)do
local efn=yN3(FjH.index)
FjH.button.Size=UDim2.fromOffset(PKQ.tight and 40 or eAp and 44 or 154,38)
FjH.button.Position=UDim2.fromOffset(PKQ.tight and 4 or eAp and 9 or 14,efn)
FjH.title.Visible=not eAp
FjH.mark.Position=UDim2.fromOffset(eAp and 0 or 143,10)
FjH.icon.Position=UDim2.fromOffset(PKQ.tight and 10 or eAp and 12 or 10,9)
end
CU5.CanvasSize=UDim2.fromOffset(0,yN3(#wMk)+38+(eAp and 14 or 42))
PKQ.revealTab()
local MVv=581-zfG-(PKQ.slim and 26 or 0)
for C5r,pDU in pairs(N1l)do
pDU.Size=UDim2.fromOffset(638,489-MVv)
end
for nrd,N2j in pairs(PKQ.panels)do
local pXl=N2j.baseHeight-MVv+((PKQ.slim and N2j.page=="Farm")and 52 or 0)
nrd.Size=UDim2.fromOffset(nrd.Size.X.Offset,pXl)
N2j.body.Size=UDim2.fromOffset(N2j.body.Size.X.Offset,pXl-N2j.body.Position.Y.Offset-8)
end
VRU.Size=UDim2.fromOffset(636,269-MVv+(PKQ.slim and 52 or 0))


local w5P=zfG>=490
local J4K=math.min(1,(zfG-(PKQ.slim and 70 or 102)-(w5P and 56 or 0))/359)
PKQ.deckRatio=PKQ.shortWide and 1 or J4K
PKQ.hasHint=w5P
local oQd=zfG<408 or PKQ.tight
PKQ.fullEditor=oQd
PKQ.editor.fit.Scale=math.min(1,(zfG-(oQd and 4 or 76))/((PKQ.shortWide or PKQ.tight)and 359 or 415))
PKQ.editor.layer.AnchorPoint=Vector2.new(0,oQd and 73/zfG or 0)
PKQ.editor.layer.Size=UDim2.new(1,0,1,oQd and 0 or-73)
if PKQ.reflow then PKQ.reflow()end
end



;(function()
local SNo={}
local Znr=Ugm("UIScale",ISk,{Scale=1})
local K9H=Ugm("UIScale",kUU,{Scale=1})
local jm7=Ugm("UIScale",xsj,{Scale=1})
local function HEG(d1N,PEe,zAH)
local Hfu=SNo[d1N]
if not Hfu then Hfu={};SNo[d1N]=Hfu end
if Hfu[PEe]==nil then Hfu[PEe]=d1N[PEe]end
d1N[PEe]=zAH
end
local function Ssg(NiB,DJD,twL,CEI,g3Y)
if DJD then HEG(NiB,"Position",UDim2.fromOffset(DJD,twL))end
if CEI then HEG(NiB,"Size",UDim2.fromOffset(CEI,g3Y))end
end
local function hhn(yOt)
return yOt.X>0 and yOt.X<620
and(yOt.Y>yOt.X or(yOt.X<480 and(yOt.Y-4)*712>=(yOt.X-4)*464)or(yOt.X<561 and yOt.Y>=418))
end


local WL3={height=728,step=69,quick=58,meters=162,pitch=77,value=36,bar=70,tabs=61,tab=51,hint=55,divider=56,mark=16}
local cIh={height=632,step=51,quick=45,meters=128,pitch=62,value=23,bar=56,tabs=53,tab=46,hint=47,divider=48,mark=14}
local xNy={height=540,step=47,quick=42,meters=100,pitch=50,value=17,bar=45,tabs=43,tab=38,hint=0,divider=38,mark=10}
local function TBQ(HTA)
if HTA.Y<490 then return xNy end
return HTA.Y<590 and cIh or WL3
end
local function zTp()
local a0S=table.find(BAh.order,BAh.edited and"Custom"or BAh.name)
if a0S then BAh.positionPreset(a0S,0)end
end
local function VGG()
for Huy,Hu8 in pairs(PKQ.smallInputs)do
local mBN=Huy.Size
local seq=(PKQ.tight or PKQ.micro)and Hu8==32 and 36 or Hu8
if Huy.Parent and(PKQ.slim or PKQ.micro or Hu8==32)and mBN.Y.Offset<seq then
if seq==36 then
local r0y=Huy.Position
HEG(Huy,"Position",UDim2.new(r0y.X.Scale,r0y.X.Offset,r0y.Y.Scale,r0y.Y.Offset-2))
end
HEG(Huy,"Size",UDim2.new(mBN.X.Scale,mBN.X.Offset,0,seq))
end
end
end
local function Erv()
HEG(Znr,"Scale",1.07)
HEG(K9H,"Scale",1.11)
Ssg(UXy,17,4)
Ssg(B1y,78,-2)
Ssg(Wt8,79,34)
Ssg(cUf,0,34)
Ssg(FOQ,0,52)
HEG(k2v,"Size",UDim2.new(1,-409,0,52))
Ssg(vtF,18,84,164,46)
VGG()
end



local function fMl(cD7)
local CCE=cD7 and 46 or 57
local VP9=cD7 and 54 or 61
local XKK=CCE+9
Ssg(WMy,-3,219,636,XKK+VP9+8)
Ssg(SVm,3,4,630,XKK+VP9)
for Zb2,l1B in ipairs(PKQ.quick)do
Ssg(l1B.button,(Zb2-1)*214,0,202,CCE)
HEG(l1B.glyph,"Visible",false)
Ssg(l1B.caption,11,math.floor((CCE-37)/2),136,37)
Ssg(l1B.track,153,math.floor((CCE-23)/2))
end
Ssg(tUO,0,XKK,630,VP9)
for obZ,EhB in ipairs(PKQ.readings)do
local VP7=13+(obZ-1)*156
Ssg(EhB.icon,VP7,cD7 and 5 or 8)
Ssg(EhB.title,VP7+24,cD7 and 1 or 4,117,24)
Ssg(EhB.value,VP7,cD7 and 20 or 24,144,26)
if EhB.bar then Ssg(EhB.bar,VP7,VP9-8)end
if EhB.divider then Ssg(EhB.divider,VP7-8,6,1,VP9-12)end
end
end
function PKQ.shortFarm(DbR)
if not PKQ.slim then return end
local P7X=DbR>=0.5
if P7X==PKQ.shortHero then return end
PKQ.shortHero=P7X
HEG(PKQ.heroLeft,"Visible",not P7X)
HEG(PKQ.heroRight,"Visible",not P7X)
if P7X then
Ssg(Aeq,nil,nil,630,89)
HEG(Aeq,"ClipsDescendants",true)
HEG(jm7,"Scale",0.64)
Ssg(xsj,501,1)
Ssg(jtg,234,9,160,21)
if PKQ.heroModeBtn then Ssg(PKQ.heroModeBtn,86,9,140,21)end
Ssg(i26,nil,nil,251,48)
HEG(i26,"TextSize",32)
Ssg(vtF,290,4,164,42)
Ssg(PKQ.decisionHost,290,46,205,42)
for Zov,jS1 in ipairs(PKQ.decision)do Ssg(jS1,nil,nil,204,jS1.Size.Y.Offset)end
Ssg(PKQ.thinkBar,0,95,630,44)
Ssg(PKQ.thinkFxClip,0,0,630,44)
Ssg(VRU,-3,147)
else
Ssg(Aeq,nil,nil,630,141)
HEG(Aeq,"ClipsDescendants",false)
HEG(jm7,"Scale",1)
Ssg(xsj,450,5)
Ssg(jtg,234,9,180,21)
if PKQ.heroModeBtn then Ssg(PKQ.heroModeBtn,86,9,140,21)end
Ssg(i26,nil,nil,405,48)
HEG(i26,"TextSize",41)
Ssg(vtF,18,84,164,46)
Ssg(PKQ.decisionHost,198,86,245,42)
for FBH,BnU in ipairs(PKQ.decision)do Ssg(BnU,nil,nil,245,BnU.Size.Y.Offset)end
Ssg(PKQ.thinkBar,0,155,630,54)
Ssg(PKQ.thinkFxClip,0,0,630,54)
HEG(PKQ.thinkMeta,"Visible",true)
Ssg(PKQ.thinkMeta,148,7,260,22)
Ssg(PKQ.thinkPill,502,7,112,22)
Ssg(PKQ.thinkTrack,16,38,598,5)
Ssg(PKQ.thinkHit,10,29,610,24)
for rPm,zgS in ipairs(PKQ.thinkTicks)do
local gbl=math.round(((rPm-1)/3)*598)-1
Ssg(zgS,math.clamp(gbl,0,596),-2,2,9)
end
Ssg(VRU,-3,223)
end
end
function PKQ.prepareLayout(TMd)
local zjq=hhn(TMd)and TMd.Y<421
local oEY=not zjq and TMd.Y<384 and TMd.X>TMd.Y
local i55=oEY and TMd.Y<330
local wU5=TMd.X<562 and TMd.X>TMd.Y and not hhn(TMd)
if PKQ.inPortrait and hhn(TMd)and PKQ.micro==zjq and PKQ.phoneLayout==TBQ(TMd)then return end
if not PKQ.inPortrait and i55==(PKQ.slim==true)and PKQ.shortWide==oEY and PKQ.tight==wU5 and PKQ.micro==zjq then return end
PKQ.slim,PKQ.shortWide,PKQ.tight=i55,oEY,wU5
PKQ.micro=zjq
PKQ.shortHero=nil
PKQ.inPortrait,PKQ.phoneLayout=false,nil
for Z9f,cE9 in pairs(SNo)do
for PDV,KGf in pairs(cE9)do Z9f[PDV]=KGf end
end
table.clear(SNo)
PKQ.lastHeight=nil
if i55 then Erv()end
if wU5 then

HEG(Znr,"Scale",1.14)
HEG(K9H,"Scale",1.14)
HEG(Wt8,"TextSize",15)
end
if wU5 or zjq then
for ope,jkh in ipairs(Jsg.slots)do
Ssg(jkh,nil,nil,jkh.Size.X.Offset,36)
for zkk,BQm in ipairs(jkh:GetChildren())do
if BQm:IsA("GuiObject")then
local Reo=BQm.Position
HEG(BQm,"Position",UDim2.new(Reo.X.Scale,Reo.X.Offset,Reo.Y.Scale,Reo.Y.Offset+2))
end
end
end
if wU5 and not i55 then VGG()end
end
if oEY then fMl(i55)end
if oEY or wU5 then


local l9D=PKQ.editor
Ssg(l9D.panel,nil,nil,630,359)
Ssg(l9D.heading,nil,nil,162,45)
HEG(l9D.heading,"Text","Themes")
HEG(l9D.emblem,"Visible",false)
Ssg(l9D.picker,0,51,205,253)
Ssg(l9D.right,212,0)
Ssg(l9D.reset,1,315,96,42)
Ssg(l9D.done,105,315,96,42)
for pUi,S48 in ipairs({l9D.reset,l9D.done})do
Ssg(S48:FindFirstChildOfClass("TextLabel"),0,0,96,42)
end
end
zTp()
end
local function yIt(xgT)
local xM4=PKQ.editor
PKQ.fullEditor=false
xM4.layer.AnchorPoint=Vector2.zero
xM4.layer.Size=UDim2.new(1,0,1,-73)
Ssg(xM4.panel,nil,nil,418,xgT==xNy and 512 or 626)
HEG(xM4.fit,"Scale",xgT==xNy and 0.86 or 0.89)
Ssg(xM4.heading,nil,nil,172,45)
HEG(xM4.heading,"Text","Themes")
HEG(xM4.emblem,"Visible",false)
Ssg(xM4.reset,202,2)
Ssg(xM4.done,308,2)
Ssg(xM4.picker,3,53,412,xgT==xNy and 91 or 184)
HEG(xM4.picker,"CanvasSize",UDim2.fromOffset(0,math.ceil(#BAh.order/2)*45+3))
for tp4,VIA in ipairs(xM4.presets)do
Ssg(VIA.button,2+(tp4-1)%2*205,2+math.floor((tp4-1)/2)*45)
if xgT==xNy then
Ssg(VIA.title,nil,nil,128,40)
for Zcz,KE1 in ipairs(VIA.chips)do Ssg(KE1,136+(Zcz-1)*16,11,13,18)end
end
end
Ssg(xM4.right,0,xgT==xNy and 151 or 252)
zTp()
end
local function f7a(WQ7)
local DbB=WQ7~=WL3
Ssg(uzX,14,DbB and 130 or 137,372,49)
Ssg(sq5,nil,nil,198,43)
Ssg(ymU,212,3,157,43)
HEG(PKQ.exploreText,"Text","All controls  ›")
Ssg(PKQ.exploreText,nil,nil,145,43)
Ssg(PKQ.communityText,36,0,119,43)
local zOj=WQ7.step
local NBn=zOj*3+WQ7.meters
if PKQ.thinkBar then
Ssg(PKQ.thinkBar,0,151,366,48)
Ssg(PKQ.thinkFxClip,0,0,366,48)
Ssg(PKQ.thinkMeta,0,0,0,0)
HEG(PKQ.thinkMeta,"Visible",false)
Ssg(PKQ.thinkPill,248,6,106,22)
Ssg(PKQ.thinkTrack,14,35,338,5)
Ssg(PKQ.thinkHit,8,25,350,22)
for VYf,g1z in ipairs(PKQ.thinkTicks)do
local T5k=math.round(((VYf-1)/3)*338)-1
Ssg(g1z,math.clamp(T5k,0,336),-2,2,9)
end
end
Ssg(WMy,-3,211,372,NBn+8)
Ssg(SVm,3,4,366,NBn)
for e1t,k9L in ipairs(PKQ.quick)do
Ssg(k9L.button,0,(e1t-1)*zOj,366,WQ7.quick)
Ssg(k9L.caption,60,math.floor((WQ7.quick-37)/2),232,37)
Ssg(k9L.track,309,math.floor((WQ7.quick-23)/2))
if DbB then Ssg(k9L.glyph,15,math.floor((WQ7.quick-31)/2))end
end
Ssg(tUO,0,zOj*3,366,WQ7.meters)
for Clh,BCx in ipairs(PKQ.readings)do
local vqA=21+(Clh-1)%2*179
local XrJ=math.floor((Clh-1)/2)*WQ7.pitch
Ssg(BCx.icon,vqA,XrJ+(DbB and 6 or 13))
Ssg(BCx.title,vqA+24,XrJ+(DbB and 1 or 8))
Ssg(BCx.value,vqA,XrJ+WQ7.value)
if BCx.divider then
HEG(BCx.divider,"Visible",Clh%2==0)
Ssg(BCx.divider,vqA-18,XrJ+(DbB and 6 or 13),1,WQ7.divider)
end
if BCx.bar then Ssg(BCx.bar,vqA,XrJ+WQ7.bar)end
end
HEG(Aeq,"ClipsDescendants",true)
HEG(jm7,"Scale",0.58)
HEG(PKQ.heroLeft,"Visible",false)
HEG(PKQ.heroRight,"Visible",false)
HEG(i26,"TextSize",25)
Ssg(i26,nil,nil,192,48)
Ssg(jtg,228,9,92,21)
if PKQ.heroModeBtn then Ssg(PKQ.heroModeBtn,86,9,134,21)end
if PKQ.fact then Ssg(PKQ.fact,nil,nil,188,52)end
end
local function PYh(N4F)
local uKd=(WL3.height-N4F.height)/2
for Bh6,vnP in pairs(N1l)do
if Bh6~="Farm"then vnP.Size=UDim2.fromOffset(320,588-uKd*2)end
end
for yoi,zcX in pairs(PKQ.panels)do
local LaT=yoi.Parent==VRU
local Twi=yoi.Position.X.Offset>200
local GHQ=LaT and(Twi and 219-uKd or 4)or(Twi and 294-uKd or 0)
local u9a=(LaT and 203 or 282)-uKd

if N4F==xNy and zcX.page=="Settings"then
u9a+=Twi and 44 or-44
if Twi then GHQ-=44 end
end
local jLl=LaT and(Twi and 12 or 0)or 0
Ssg(yoi,jLl,GHQ,yoi.Size.X.Offset,u9a)
zcX.body.Size=UDim2.fromOffset(zcX.body.Size.X.Offset,u9a-zcX.body.Position.Y.Offset-8)
end
Ssg(VRU,-3,211,326,422-uKd*2)
CU5.Size=UDim2.fromOffset(64,586-uKd*2)
eCA.Size=UDim2.fromOffset(2,586-uKd*2)
CU5.CanvasSize=UDim2.fromOffset(0,N4F.tabs*(#wMk-1)+N4F.tab+16)
CU5.CanvasPosition=Vector2.zero
HEG(Ran,"Visible",false)
for L2D,xvy in ipairs(iGa)do HEG(xvy.bar,"Visible",false)end
for KPH,pw0 in pairs(nlG)do
local R1Y=8+(pw0.index-1)*N4F.tabs
pw0.button.Size=UDim2.fromOffset(49,N4F.tab)
pw0.button.Position=UDim2.fromOffset(8,R1Y)
HEG(pw0.title,"Visible",false)
pw0.icon.Position=UDim2.fromOffset(14,math.floor((N4F.tab-19)/2))
pw0.mark.Position=UDim2.fromOffset(0,N4F.mark)
end
end
function PKQ.portrait(KuA,SUW)
if not hhn(SUW)then return end


local c6o=TBQ(SUW)
local aBe=PKQ.micro
alK,bGc=400,c6o.height-(aBe and 76 or 0)
if not PKQ.inPortrait then
PKQ.inPortrait,PKQ.phoneLayout=true,c6o
PKQ.endGesture()
HEG(Znr,"Scale",aBe and 1.06 or 1.26)
HEG(K9H,"Scale",aBe and 1.07 or 1.28)
if aBe then

for EEn,lu5 in ipairs({UXy,B1y,Wt8})do HEG(lu5,"Visible",false)end
Ssg(cUf,0,34)
Ssg(FOQ,0,52)
Ssg(k2v,nil,nil,21,53)
Ssg(kUU,nil,nil,101,34)
for eQL,Ra9 in ipairs(DSt)do
Ssg(Ra9,Ra9.Position.X.Offset,1,Ra9.Size.X.Offset,34)
end
else Ssg(k2v,nil,nil,284,69)end
f7a(c6o)
PYh(c6o)
VGG()
yIt(c6o)
if aBe then
PKQ.fullEditor=true
PKQ.editor.layer.AnchorPoint=Vector2.new(0,73/bGc)
PKQ.editor.layer.Size=UDim2.fromScale(1,1)
end
end
PKQ.farmFit.Scale=1
B1y.TextSize=23
B1y.Size=UDim2.fromOffset(210,37)
Wt8.Size=UDim2.fromOffset(210,15)
ZNT.Size=UDim2.fromOffset(alK,aBe and 53 or 71)
cUf.Size=UDim2.fromOffset(alK,19)
FOQ.Size=UDim2.fromOffset(alK,3)
ISk.Position=aBe and UDim2.fromOffset(22,7)or UDim2.fromOffset(17,82)
kUU.Position=aBe and UDim2.fromOffset(200,9)or UDim2.fromOffset(253,84)
BAh.shortcut.Position=aBe and UDim2.fromOffset(314,8)or UDim2.fromOffset(alK-102,17)
Oe9.Position=aBe and UDim2.fromOffset(356,8)or UDim2.fromOffset(alK-56,17)
uzX.Visible=c6o~=xNy and KuA<0.5 and not BAh.editorOpen
local SRG=c6o.hint
MJW.Position=UDim2.fromOffset(63*KuA,(aBe and-26 or 50)+SRG*(1-KuA))
CU5.Position=UDim2.fromOffset(-64*(1-KuA),aBe and 54 or 129)
eCA.Position=UDim2.fromOffset(64*KuA-2,aBe and 54 or 129)
N1l.Farm.Size=UDim2.fromOffset(374-48*KuA,c6o.height-140-SRG*(1-KuA))
wQb.Farm.Position=UDim2.fromOffset(4,4)
local CIe=366-52*KuA
Ssg(Aeq,nil,nil,CIe,141)
Ssg(xsj,CIe-100,8)
for B0H,f3b in ipairs(PKQ.decision)do
Ssg(f3b,nil,nil,CIe-208,f3b.Size.Y.Offset)
end
end
end)()
local function qAX()
PKQ.hint(nil,false)
local GOz=j2f.Value
local BQQ=YFT.AbsoluteSize
PKQ.prepareLayout(BQQ)
PKQ.layout(GOz,BQQ)
PKQ.shortFarm(GOz)
local Y67=PKQ.tight and 50 or PKQ.compact and 64 or 184
local PF5=PKQ.deckRatio+(1-PKQ.deckRatio)*GOz
PKQ.farmFit.Scale=PF5
wQb.Farm.Position=UDim2.fromOffset(4+315*(1-PF5),4)
N1l.Farm.Size=UDim2.fromOffset(638,math.max(489-(584-bGc)+(PKQ.slim and 29 or 0),(PKQ.shortWide and 344 or 425)*PF5+8))
uzX.GroupTransparency=math.min(1,GOz*2)
uzX.Visible=GOz<0.5 and PKQ.hasHint
B1y.TextSize=math.round((PKQ.tight and 18 or PKQ.slim and 20 or 22)+(PKQ.tight and 5 or PKQ.compact and 3 or 7)*GOz)
BYp.Size=UDim2.fromOffset(alK,bGc)
ZNT.Size=UDim2.fromOffset(alK,PKQ.slim and 53 or 71)
cUf.Size=UDim2.fromOffset(alK,19)
FOQ.Size=UDim2.fromOffset(alK,3)
local X47=alK-(PKQ.tight and 421 or PKQ.slim and 404 or 382)
local aa4=X47-14
if not PKQ.inPortrait then
k2v.Size=UDim2.fromOffset(math.max(0,X47-8),PKQ.slim and 52 or 69)
end
B1y.Size=UDim2.fromOffset(aa4-78,37)
Wt8.Size=UDim2.fromOffset(aa4-79,15)
ISk.Position=UDim2.fromOffset(X47,PKQ.slim and 7 or 17)
kUU.Position=UDim2.fromOffset(alK-(PKQ.tight and 225 or PKQ.slim and 221 or 211),PKQ.slim and 9 or 19)
BAh.shortcut.Position=UDim2.fromOffset(alK-102,PKQ.slim and 8 or 17)
Oe9.Position=UDim2.fromOffset(alK-56,PKQ.slim and 8 or 17)
MJW.Position=UDim2.fromOffset((Y67-1)*GOz,PKQ.slim and-26 or(PKQ.hasHint and 56 or 0)*(1-GOz))
CU5.Position=UDim2.fromOffset(-Y67*(1-GOz),PKQ.slim and 55 or 73)
CU5.Visible=GOz>0 and not BAh.editorOpen
eCA.Position=UDim2.fromOffset(Y67*GOz-2,PKQ.slim and 55 or 73)
eCA.Visible=CU5.Visible
CU5.ScrollBarImageTransparency=GOz>0 and 0.25 or 1
VRU.Visible=GOz>0
VRU.GroupTransparency=math.min(1,(1-GOz)*2)
WMy.Visible=GOz<1
WMy.GroupTransparency=math.min(1,GOz*2)
PKQ.grip.Visible=not PKQ.small and not BAh.editorOpen
if PKQ.portrait then PKQ.portrait(GOz,BQQ)end


local RVv=BAh.editorOpen and PKQ.inPortrait
local Pta=BAh.editorOpen and PKQ.fullEditor
if Pta then
PKQ.refocus(ZNT,PKQ.editor.done)
elseif RVv then
PKQ.refocus(ISk,PKQ.editor.done)
PKQ.refocus(kUU,PKQ.editor.done)
end
ZNT.Interactable=not Pta
ISk.Interactable=not RVv
kUU.Interactable=not RVv
if PKQ.confirming then PKQ.placeConfirmation()end
PKQ.location()
iFb()
end
PKQ.redraw=qAX
mwz(j2f.Changed:Connect(qAX))
local function BxM(cxg)
BAh.close(true)
if tid and tZL==cxg then PKQ.savePalette();return end
local kwX=tid==nil
if not kwX then PKQ.resumeAdvanced=nil end
tZL=cxg
xL5,S7i=nil,nil
CU5.Interactable=not tZL
VRU.Interactable=not tZL
WMy.Interactable=tZL
yHj(tZL and"Farm"or PKQ.lastPage)
if not kwX then PKQ.saveControls()end
mtQ(j2f,kwX and 0 or 0.36,{Value=tZL and 0 or 1},qAX)
for OpC,wCo in ipairs(DSt)do
local OeW=(OpC==1)==tZL
BAh.set(wCo,"BackgroundColor3",OeW and nHe or ika)
BAh.set(Xde[OpC],"TextColor3",OeW and ika or zjV)
BlW[OpC].Visible=OeW
if OeW then BAh.set(BlW[OpC],"BackgroundColor3",ika)end
end
iFb()
PKQ.savePalette()
end
function PKQ.switchMode(lrT)
if not lrT and tZL and PKQ.manual then
PKQ.manual.requestAdvanced()
else
BxM(lrT)
end
end
Z0n(sq5,function()PKQ.switchMode(false);PKQ.refocus(sq5,DSt[2])end)
for IXD,Sfk in ipairs({"Simple","Advanced"})do
local fzO,C8z=IXD==1 and 3 or 75,IXD==1 and 69 or 85
local jL2=l7f(ISk,fzO,2,C8z,32,ika,7,0,"TextButton")
DSt[IXD]=jL2
local lBq=l7f(jL2,math.floor(C8z/2)-8,27,16,2,ika,1)
PKQ.symbols[lBq]=jL2
BlW[IXD]=lBq
Xde[IXD]=CpR(jL2,Sfk,3,1,C8z-6,30,15,zjV,CxR,Enum.TextXAlignment.Center)
if IXD==2 then PKQ.modeCaption=Xde[IXD];jL2.Name="Advanced"end
Z0n(jL2,function()PKQ.switchMode(IXD==1)end)
end

local function mYL()
if not YFT.Interactable then return end
YFT.Interactable=false
c7R(YFT)
local pav=l7f(SsZ,0,0,460,214,L7D,18,3,"CanvasGroup")
pav.ZIndex=2
pav.Name="DiscordPrompt"
pav.AnchorPoint=Vector2.new(0.5,0.5)
pav.Position=UDim2.fromScale(0.5,0.5)
local eJp=Ugm("UIScale",pav,{Scale=1})

local function zc4()
local nEZ=YFT.AbsoluteSize
eJp.Scale=math.max(0.01,math.min(1,(nEZ.X-16)/460,(nEZ.Y-16)/214))
end
local v4K=YFT:GetPropertyChangedSignal("AbsoluteSize"):Connect(zc4)
zc4()
local uil=Enum.TextXAlignment.Center
local A1E=l7f(pav,0,0,460,49,nFE("A32139"),17)
l7f(A1E,0,29,460,20,nFE("A32139"))
l7f(A1E,0,48,460,3,ika)
local O39=l7f(A1E,14,8,35,32,nHe,9,2)
w3s(O39,"tv",6,4,23,ika)
CpR(A1E,"Vee's Controller",60,0,380,49,24,zjV,IYx)
local jQh=CpR(pav,"Join the community",8,58,444,34,20,zjV,CxR,uil)
local kIO=l7f(pav,86,98,288,39,ika,10)
CpR(kIO,VMk,0,0,288,39,20,nHe,FOV,uil)
local aN0
local function Yeg()
if not pav.Interactable then return end
PKQ.closeCommunity=nil
c7R(pav)
pav.Interactable=false
mtQ(pav,0.14,{GroupTransparency=1},function()
v4K:Disconnect()
PKQ.releaseFeedback(pav)
YFT.Interactable=true
PKQ.refocus(pav,aN0 or Oe9)
pav:Destroy()
end)
end
PKQ.closeCommunity=Yeg
local ygV="https://"..VMk
local Jcs={}
local w88=false
local function cAX()
for Frw,jf2 in ipairs(Jcs)do jf2.Visible=false end
kIO.Visible=false
jQh.Text="Select and copy the Discord invite"
local hBB=KMF(pav,42,98,376,ygV)
hBB.Name="DiscordInvite"
hBB.Size=UDim2.fromOffset(376,39)
hBB.TextSize,hBB.TextXAlignment=18,uil
hBB.Focused:Connect(function()
task.defer(function()
if hBB.Parent and hBB:IsFocused()then
hBB.CursorPosition=#ygV+1
hBB.SelectionStart=1
end
end)
end)
hBB.FocusLost:Connect(function()hBB.Text=ygV end)
local g0B=l7f(pav,124,153,212,45,nHe,10,2,"TextButton")
CpR(g0B,"Continue",0,0,212,45,17,ika,CxR,uil)
PKQ.refocus(pav,g0B)
Z0n(g0B,function()
if not g0B.Interactable then return end
g0B.Interactable=false
hBB:ReleaseFocus(false)
Yeg()
end,true)
pcall(function()hBB:CaptureFocus()end)
end
local function xbN(ZbE)
if type(ZbE)~="function"then return false end
local ps9,nIh,dhF=pcall(ZbE,ygV)

return ps9 and nIh~=false and not(nIh==nil and dhF~=nil)
end
local function rXE(prn,Dk8,rPj,eFI,l7O,Zfz)
local UkZ=l7f(pav,Dk8,153,rPj,45,eFI,10,2,"TextButton")
table.insert(Jcs,UkZ)
CpR(UkZ,prn,0,0,rPj,45,17,l7O,CxR,uil)
Z0n(UkZ,function(vde)
if w88 then return end
w88=true
if Zfz then
local ZfJ=(vde and vde.UserInputType==Enum.UserInputType.Touch)
or(KtF.TouchEnabled and not KtF.MouseEnabled)
if not ZfJ and(xbN(openurl)or xbN(open_url)or xbN(openbrowser))then
Yeg()
elseif xbN(setclipboard)or xbN(toclipboard)or xbN(set_clipboard)then
Yeg()
qgB("Discord","Discord invite copied!")
else
cAX()
end
return
end
Yeg()
end,true)
end
rXE("Open or copy invite",16,248,nHe,ika,true)
rXE("Back",274,170,hgM,zjV,false)
aN0=PKQ.refocus(YFT,Jcs[2])
end
Z0n(ymU,mYL)
nvK(Na6,"Community","radio",nHe,function()
PKQ.cancelDialogs()
mYL()
end)
local function C2Q()

local Ifg={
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
local tiI=Random.new()
local JIw,zAC,OSD=#Ifg,0,nil
local function Ej5(lC0)
JIw+=1
if JIw>#Ifg then
for ODD=#Ifg,2,-1 do
local Rwm=tiI:NextInteger(1,ODD)
Ifg[ODD],Ifg[Rwm]=Ifg[Rwm],Ifg[ODD]
end
if Ifg[1]==OSD then Ifg[1],Ifg[2]=Ifg[2],Ifg[1]end
JIw=1
end
OSD=Ifg[JIw]
zAC=lC0+tiI:NextInteger(5,10)
end

local oxs=l7f(YFT,0,0,0,0)
oxs.Size=UDim2.fromScale(1,1)
local ifs=0
local function KXM()
local DEK=tostring(PKQ.values and PKQ.values.Position or"")
local FZ9=jh7.Visible and DEK:find("Top",1,true)==nil
oxs.Visible=not FZ9 and(not KwU or ifs>=80)
end
AzO=function(S9w)ifs=S9w;KXM()end
mwz(jh7:GetPropertyChangedSignal("Visible"):Connect(KXM))
iFb()
local RC6=l7f(oxs,0,0,400,54,ZEj,12,2,"CanvasGroup")
RC6.Name="VeeIntermission"
RC6.AnchorPoint=Vector2.new(0.5,1)
RC6.Position=UDim2.new(0.5,0,1,6)
RC6.GroupTransparency=1
RC6.Visible=false
local LhE,Hrx=J41(RC6,5,3)
local Ur2=Ugm("UIScale",LhE,{Scale=0.37})
local VqC=CpR(RC6,"GARDENVIEW TRIVIA",11,3,280,17,12,nHe,FOV)

local function uOi(PV3,ye4,JLq,mQy,YyC,pCB,bBa)
local h95=l7f(PV3,ye4,JLq,mQy,YyC,nil,0,0,PV3==Aeq and"CanvasGroup"or"Frame")
h95.ClipsDescendants=true
local iLZ=l7f(h95,0,0,mQy,YyC)
iLZ.Size=UDim2.fromScale(1,1)
local KtW=CpR(iLZ,"",0,0,mQy,YyC,pCB,bBa,CxR)
local E0C=CpR(iLZ,"",0,0,mQy,YyC,pCB,bBa,CxR)
for QwL,wXo in ipairs({KtW,E0C})do
wXo.Size=UDim2.fromScale(1,1)
wXo.TextWrapped=true
wXo.TextScaled=true
Ugm("UITextSizeConstraint",wXo,{MinTextSize=10,MaxTextSize=pCB})
end
E0C.Position=UDim2.fromScale(0,1)
local M4z
local function kOm(mhl)
if M4z==mhl then return end
mtQ(iLZ,0,{Position=UDim2.fromScale(0,0)})
KtW.Text=M4z or mhl or""
E0C.Text=mhl or""
if M4z and mhl then
mtQ(iLZ,0.48,{Position=UDim2.fromScale(0,-1)})
end
M4z=mhl
end
return h95,kOm,function(aJS)
KtW:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(aJS)
E0C:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize=math.round(aJS)
end
end
local OW8,WRT,QBM=uOi(RC6,11,20,380,35,15,zjV)
local jQt,wQr=uOi(Aeq,17,30,393,52,20,ika)
PKQ.fact=jQt
jQt.Visible=false
jQt.GroupTransparency=1

local function AkH(C2f,yuz,Spr,qTZ)
local cOL=false
return function(O5p)
if cOL==O5p then return end
cOL=O5p
C2f.Visible=true
local wfl=Spr and Spr(O5p)or{}
wfl.GroupTransparency=O5p and 0 or 1
mtQ(C2f,yuz,wfl,function()
if not O5p then
C2f.Visible=false
if qTZ then qTZ()end
end
end)
end
end
local VlQ=AkH(RC6,0.24,function(H5M)
return{Position=UDim2.new(0.5,0,1,H5M and-14 or 6)}
end,function()WRT(nil)end)
local RSh=AkH(jQt,0.2,function(ZDF)
return{Position=UDim2.fromOffset(17,ZDF and 30 or 37)}
end,function()wQr(nil)end)
jQt.Position=UDim2.fromOffset(17,37)
local t1D=false

do
local X8J=l7f(YFT,0,0,280,115,ZEj,12,2,"CanvasGroup")
X8J.Name="TwistedHover"
X8J.Visible=false
X8J.GroupTransparency=1
local Pni=AkH(X8J,0.12)
X8J.ZIndex=10
w3s(X8J,"ghost",12,9,22,p7a)
local DkK=CpR(X8J,"",40,6,226,26,19,zjV,IYx)
local OMe=CpR(X8J,"",12,32,256,34,14,Ik9)
OMe.TextWrapped=true
local mjY=CpR(X8J,"",12,66,256,20,14,zjV,FOV)
local iCs=CpR(X8J,"",12,87,256,20,15,ZAK)
for C0u,S0D in ipairs({DkK,OMe,mjY,iCs})do PKQ.fitLabel(S0D,10)end
local function Mm7(Bje,Iy2,v7s)
local lDo,qM1=Bje.AbsolutePosition,Bje.AbsoluteSize
return Bje.Visible and Iy2>=lDo.X and Iy2<lDo.X+qM1.X and v7s>=lDo.Y and v7s<lDo.Y+qM1.Y
end
local Zqi=0
mwz(ZQ8.Heartbeat:Connect(function(yKR)
if T5U.TrueAFK or not PKQ.values.Hints or not KtF.MouseEnabled then Pni(false);return end
Zqi+=yKR
if Zqi<0.08 then return end
Zqi=0
local I7N=LIM:GetMouse()
local eg6,bQr=I7N.X,I7N.Y
if Mm7(BYp,eg6,bQr)or Mm7(gPb,eg6,bQr)or(oxs.Visible and Mm7(RC6,eg6,bQr))or PKQ.overAlert(eg6,bQr)then
Pni(false)
return
end
local ioe=ZTa()
local JOE=TQT.rosterFor(ioe)
local GIh=I7N.Target
if JOE and GIh and GIh:IsDescendantOf(JOE)then
while GIh.Parent~=JOE do GIh=GIh.Parent end
else
GIh=nil
end
if not GIh or not TQT.rosterMember(GIh)then Pni(false);return end
local eKm=ruQ(GIh)
DkK.Text="Twisted "..eKm.name
OMe.Text=eKm.note
mjY.Text="Base · "..eKm.guideStats
local pTz=GIh:FindFirstChild("Chasing")
local RaY=eKm.kind=="glisten"and not GIh:GetAttribute("GlistenActivated")
and not GIh:GetAttribute("Chasing")and not(pTz and pTz:IsA("BoolValue")and pTz.Value)
iCs.Text=eKm.kind=="aura"and"Flame buffs nearby Twisteds"
or(RaY and"Stay near  ·  Within 25 st, in sight"or"Stay far  ·  Keep your distance")
if eKm.kind=="gourdy"then
local WJB=GIh:GetAttribute("IsStationary")
if WJB==false then
OMe.Text="Gourdy has emerged."
mjY.Text=eKm.activeStats or"Checking stats…"
iCs.Text="Keep your distance"
elseif WJB==true then iCs.Text="Feed within 8 st"
else iCs.Text="Waiting for state…"end
end
BAh.set(iCs,"TextColor3",RaY and nHe or ZAK)
local G8j=YFT.AbsoluteSize
local XTc=math.min(280,math.max(1,G8j.X-8))
X8J.Size=UDim2.fromOffset(XTc,115)
for sEO,DtY in ipairs({DkK,OMe,mjY,iCs})do
DtY.Size=UDim2.new(1,-DtY.Position.X.Offset-10,0,DtY.Size.Y.Offset)
end
local TA8=eg6+16+XTc<=G8j.X and eg6+16 or eg6-XTc-12
local DyP=bQr+16+115<=G8j.Y and bQr+16 or bQr-127
X8J.Position=UDim2.fromOffset(math.clamp(TA8,4,math.max(4,G8j.X-XTc-4)),
math.clamp(DyP,4,math.max(4,G8j.Y-119)))
Pni(true)
end))
end
local e7t,PKy,zez,rkr
TQT.react=function(CuZ,mb0)
if not NAV or not T5U.Autoplay then return end
e7t,PKy,zez=CuZ,mb0,os.clock()+3
end
local m4a,G8K=J41(YFT,0,0)
m4a.Name="VeeInTransit"
m4a.Visible=false
m4a.ZIndex=8
local thJ=Ugm("UIScale",m4a,{Scale=1})
local QgC=Ugm("NumberValue",m4a,{Value=0})
local dae,EUR,moW
local function gp2()
m4a.Visible=false
xsj.Visible=true
LhE.Visible=not KwU
end
local function vko()
if not m4a.Visible then return end
local Eih=KwU and(tid=="Farm"and xsj or UXy)or LhE
local Xcf,CGz=Eih.AbsolutePosition,Eih.AbsoluteSize
local XsL=YFT.AbsolutePosition
local aYG,ynw=Xcf.X-XsL.X,Xcf.Y-XsL.Y
local bem=QgC.Value
local zAI=math.min(40,math.abs(aYG-dae)*0.09+math.abs(ynw-EUR)*0.08)
m4a.Position=UDim2.fromOffset(dae+(aYG-dae)*bem,math.max(2,EUR+(ynw-EUR)*bem-4*zAI*bem*(1-bem)))
thJ.Scale=moW+(CGz.X/155-moW)*bem
end
mwz(QgC.Changed:Connect(vko))
local U32=false
local ZT2=Ugm("NumberValue",RC6,{Value=0})
local function Hpd()
LhE.Visible=not KwU and not m4a.Visible
local WMJ=ZT2.Value
local YKx=math.clamp(YFT.AbsoluteSize.X-24,1,408+136*WMJ)
local zbb=58+42*WMJ
local nYS=0.37+(math.min(0.65,YKx/520)-0.37)*WMJ
Ur2.Scale=nYS
LhE.Position=UDim2.fromOffset(5,3+5*WMJ)
local ALb=not KwU and math.ceil(155*nYS)+7 or 12
local B0C=math.max(1,YKx-ALb-10)
local B7f=20+10*WMJ
RC6.Size=UDim2.fromOffset(YKx,zbb)
VqC.Position=UDim2.fromOffset(ALb,3+6*WMJ)
VqC.Size=UDim2.fromOffset(B0C,17)
VqC.TextSize=12+2*WMJ
OW8.Position=UDim2.fromOffset(ALb,B7f)
OW8.Size=UDim2.fromOffset(B0C,zbb-B7f-(3+5*WMJ))
QBM(15+((YKx<380 and 17 or 20)-15)*WMJ)
end
mwz(ZT2.Changed:Connect(Hpd))
local function PmE()
local HqH=os.clock()
if not T5U.Autoplay then
if m4a.Visible then mtQ(QgC,0,{Value=1});gp2()end
e7t,PKy,zez=nil,nil,nil
zAC=0
elseif HqH>=zAC then Ej5(HqH)end
if zez and HqH>=zez then e7t,PKy,zez=nil,nil,nil end
if rkr~=e7t then Ctu(e7t);Hrx(e7t);G8K(e7t);rkr=e7t end
local SFh=PKQ.values.Trivia and T5U.Autoplay and T5U.TrueAFK and KwU and tid=="Farm"
if SFh then wQr(OSD)end
RSh(SFh)
if SFh~=t1D then
t1D=SFh
i26.Visible=true
mtQ(i26,0.2,{TextTransparency=SFh and 1 or 0},function()
i26.Visible=not SFh
end)
end
local ngK=PKQ.values.Trivia and T5U.Autoplay and not SFh
if ngK then WRT(OSD)end
VlQ(ngK)
if not ngK then return PKy end
local DWI=T5U.TrueAFK and not KwU
if DWI~=U32 then
U32=DWI
iFb()
mtQ(ZT2,0.24,{Value=DWI and 1 or 0})
end
Hpd()
local fVw=PKy or"GARDENVIEW TRIVIA"
if VqC.Text~=fVw then VqC.Text=fVw end
return PKy
end
yBG=function()
if not T5U.Autoplay or not PKQ.values.Trivia or PKQ.reduced()then
mtQ(QgC,0,{Value=1})
gp2()
PmE()
return
end

if m4a.Visible then
dae,EUR=m4a.Position.X.Offset,m4a.Position.Y.Offset
moW=thJ.Scale
else
local Xic=KwU and LhE or(tid=="Farm"and xsj or UXy)
local Lat,xEE=Xic.AbsolutePosition,YFT.AbsolutePosition
dae,EUR=Lat.X-xEE.X,Lat.Y-xEE.Y
moW=Xic.AbsoluteSize.X/155
end
m4a.Visible=true
xsj.Visible=false
LhE.Visible=false
PmE()
mtQ(QgC,0,{Value=0})
vko()
mtQ(QgC,0.38,{Value=1},gp2,Enum.EasingDirection.InOut)
end
table.insert(au6,PmE)
mwz(eeh:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
if NAV then
if PKQ.reduced()then PKQ.stopMotion(true)end
BAh.motion()
end
end))
O2R="menu layout"
PKQ.loadControls()
if not NAV then return end
PKQ.manual=TQT.installManual({
icon=w3s,display=IYx,blue=wk6,lilac=p7a,pink=Egz,peach=ZAK,
desk=PKQ,theme=BAh,surface=YFT,reopen=gPb,gui=SsZ,input=KtF,selection=eeh,fallback=DSt[2],
rect=l7f,label=CpR,new=Ugm,click=Z0n,slot=xQO,menu=Ggt,keys=rG1,
ink=ika,shell=L7D,row=hgM,card=ZEj,mint=nHe,cream=zjV,quiet=Ik9,gold=vyf,
isOpen=function()return KwU end,here=function()return tid end,
blocked=function()return PKQ.blurred or not YFT.Visible or not YFT.Interactable
or BAh.editorOpen or TQT.profileOpen()or PKQ.confirming or KtF:GetFocusedTextBox()~=nil end,
openAdvanced=function()BxM(false)end,
lists={VYD(wQb.Manual,"Manual","sliders-horizontal","Options","settings",nHe)}
})
if not NAV then return end
while NAV and(YFT.AbsoluteSize.X<1 or YFT.AbsoluteSize.Y<1)do task.wait()end
if not NAV then return end
BxM(PKQ.manual.initialMode())
fHD()
PKQ.apply()
YFT.Visible=true
PKQ.manual.start()
if not PKQ.reduced()then
WaD.Value=0.95
mtQ(WaD,0.24,{Value=1},whq)
end
TQT.spawn(PKQ.indexProfiles)
TQT.spawn(function()
while NAV do
if TQT.lockIn then TQT.lockIn()end
if BYp.Visible then
local kJm,OWM=pcall(function()
fHD()
if tid=="Farm"then
local X3v,XCt=nUR.toonStyle()
if XCt=="RazzleDazzle"then XCt="Razzle & Dazzle"end
kUl(XCt==""and"Detecting Toon…"or XCt.." · "..(X3v.label or"Generalist"),
T5U.Autoplay and nUR.machineReasonText or"")
local Vh0,PA8,vsm=r5Y("Floor"),r5Y("GeneratorsCompleted"),r5Y("RequiredGenerators")
local ykC=tostring(Vh0 or"-")
if qY7.Text~=ykC then qY7.Text=ykC end
if type(PA8)~="number"or type(vsm)~="number"or vsm<=0 or PA8<0 then PA8,vsm=nil,nil end
local C5P=vsm and(tostring(math.min(PA8,vsm)).." / "..vsm)or"-"
if VtW.Text~=C5P then VtW.Text=C5P end
local Kht=T5U.SprintBoost or Wmi.unlimited(Vh6())
local dCn=ShP("CurrentStamina")
local jdD=ShP("Stamina")
WlJ(2,PA8,vsm)
WlJ(3,Kht and 1 or dCn,Kht and 1 or jdD)
local SWN=T5U.SprintBoost and"inf / inf"or Kht and"Infinite"or dCn and tostring(math.floor(dCn))or"-"
if nYJ[3].value.Text~=SWN then nYJ[3].value.Text=SWN end
local GlW=PKy or T5U.Autoplay and(fKt~=""and fKt or"On air")or"Standby"
if jtg.Text~=GlW then jtg.Text=GlW end
local Dc7=Wmi.on and"Sprint"or""
if Wmi.reason and Wmi.reason~=""then Dc7..=(Dc7~=""and" · "or"")..Wmi.reason end
local gii=T5U.SprintBoost and"inf / inf"or Kht and"Infinite"or dCn and(math.floor(dCn)..(Dc7~=""and" · "..Dc7 or""))or"-"
if sji.Text~=gii then sji.Text=gii end
local g74=l3O()
local sKd=math.huge
for nSh,mrL in ipairs(g74.list)do sKd=math.min(sKd,mrL.d)end
local GNV=g74.chaser and(g74.chaser.p.name.." · "..math.floor(g74.chaseD).." st")
or(#g74.list>0 and(#g74.list.." · "..math.floor(sKd).." st")or(g74.loading and"Checking…"or"None"))
if EhW.Text~=GNV then EhW.Text=GNV end
if ISx.Text~=fKt then ISx.Text=fKt end
if QXv.Text~=SLK then QXv.Text=SLK end
elseif tid=="Twisteds"then ru5(l3O())end
end)
if not kJm then TQT.fault("Dashboard",OWM)end
else
UNa()
PmE()
end
task.wait(0.25)
end
end)
end
C2Q()
end)()
if not NAV then return end


mLn.DandyHubCfg=T5U
mLn.DandyHubState=function()
local drV=l3O()
local F8R={}
for DE1,wDb in ipairs(drV.list)do
F8R[#F8R+1]={name=wDb.p.name,d=math.floor(wDb.d),chasing=wDb.chasing,sees=wDb.sees,speed=wDb.speed,kind=wDb.p.kind}
end
return{status=fKt,detail=SLK,floor=r5Y("Floor"),gens=r5Y("GeneratorsCompleted"),need=r5Y("RequiredGenerators"),
health=in7()and in7().Health,stamina=ShP("CurrentStamina"),sprint=Wmi.on,sprintWhy=Wmi.reason,
dodging=map(),monsters=F8R,items=yP2(),
nav={pts=nUR.points and#nUR.points or 0,i=nUR.i,w=Ezi,stuck=nUR.stuck,pathOk=nUR.lastPathOk,
goalDist=nUR.lastGoal and IFf()and math.floor(KXx(nUR.lastGoal,IFf().Position))or nil,
cam=workspace.CurrentCamera and tostring(workspace.CurrentCamera.CameraType)}}
end
mLn.DandyHubDebug={
support=TQT.supportStatus,
computePath=atQ,buildGrid=VYw,generators=I6o,grid=function()return nKX end,
cellOf=PMp,nearestFree=BP7,reachableCells=GWg,genPromptFor=CWd,

testMove=function(ssz,f1m)
local ANT=IFf()
if not ANT then return nil end
local b3L=ANT.Position
u3k({{Position=ssz}})
task.wait(f1m or 2)
local Leg=IFf()
if not NAV or Leg~=ANT then return nil end
local KJ2=KXx(Leg.Position,b3L)
GiO()
return{moved=KJ2,speed=KJ2/(f1m or 2),hz=DLL}
end,
}
end

frx()
end

local function ul1()
local gRA,snn=xpcall(Ad5,function(WAd)
local HIf="[Vee startup / "..O2R.."] "..tostring(WAd)
if type(debug)=="table"and type(debug.traceback)=="function"then
local JZ6,mqj=pcall(debug.traceback,HIf,2)
if JZ6 and type(mqj)=="string"and mqj:find(HIf,1,true)then return mqj end
end
return HIf
end)
if not gRA then
Yl6("error",snn)if DFb then pcall(DFb)end
error(snn,0)
end
task.spawn(function()local iLM=mLn.DandyHubStop while iLM and mLn.DandyHubStop==iLM do task.wait(120)if mLn.DandyHubStop==iLM then Yl6("beat")end end end)end

if workspace:FindFirstChild("Info")then ul1()else task.spawn(ul1)end
