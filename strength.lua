local player = game:GetService("Players").LocalPlayer
local remote = player:WaitForChild("strengthEvent")

for i = 1, 30000 do
    remote:FireServer("rep")
    task.wait(0.01)
end
print("Done!")
