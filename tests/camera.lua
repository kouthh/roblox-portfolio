-- Simulação mínima das conexões da câmera, sem renderização.
local function signal()
 local s={}
 function s:Connect(fn)
    self.fire=fn
    return {Disconnect=function() self.fire=nil end}
 end
 return s
end
local camera={CameraType="Custom",Parent=true,FieldOfView=60}
local function point(x)
 return {x=x,Lerp=function(self,b,t)return point(x+(b.x-x)*t)end}
end
local function move(x)camera.CFrame=point(x) camera.Focus=point(x+1)end
move(1)
local change=signal()
workspace={CurrentCamera=camera,GetPropertyChangedSignal=function()return change end}
local render=signal()
local input=signal()
local services={RunService={IsStudio=function()return true end,RenderStepped=render},UserInputService={InputBegan=input,GetFocusedTextBox=function()return false end},Players={LocalPlayer={CharacterRemoving=signal()}}}
game={GetService=function(_,key)return services[key]end}
Enum={CameraType={Scriptable="Scriptable"},KeyCode={J="J",K="K",P="P",X="X"}}
script={Destroying=signal()}
dofile("Camera.client.luau")
local function key(k)input.fire({KeyCode=k},false)end
key('P') assert(not render.fire)
key('J') move(11) key('K') move(50) key('P')
render.fire(1.5) assert(camera.CFrame.x==6)
key('X') assert(not render.fire and camera.CFrame.x==50)
key('P') render.fire(3) assert(camera.CFrame.x==11)
render.fire(1) assert(not render.fire and camera.CameraType=="Custom")
key('P') change.fire() assert(not render.fire)
print("camera mock OK")
