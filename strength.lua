local player = game:GetService("Players").LocalPlayer
local remote = player:WaitForChild("strengthEvent")
local rebirthRemote = game:GetService("ReplicatedStorage").rEvents.rebirthEvent
local rebirthEvery = 500 -- change this
local count = 0

-- Anti afk
local VirtualUser = game:GetService("VirtualUser")
player.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

while true do
    task.wait()
    local char = player.Character
    if not char then
        task.wait(3)
        continue
    end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid or humanoid.Health <= 0 then
        task.wait(3)
        continue
    end
    remote:FireServer("rep")
    count += 1
    if count >= rebirthEvery then
        count = 0
        rebirthRemote:FireServer()
        print("Rebirthd!")
    end
end
