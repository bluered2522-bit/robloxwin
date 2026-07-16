local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

while true do
    wait(0.4)
    
    -- Cari stage folder yang aktif
    local currentStage = workspace:FindFirstChild("Stage_15")  -- ganti kalo stage lu beda
    
    if currentStage then
        for _, obj in ipairs(currentStage:GetDescendants()) do
            if (obj.Name == "Win" or obj.Name == "WinPart") and obj:IsA("BasePart") then
                root.CFrame = obj.CFrame + Vector3.new(0, 8, 0)
                print("Auto Win Stage " .. currentStage.Name .. " jalan cuy!")
                
                firetouchinterest(root, obj, 0)
                wait(0.1)
                firetouchinterest(root, obj, 1)
                
                wait(1.8)  -- delay biar win ke trigger
                break
            end
        end
    else
        print("Stage_15 ga ketemu, cek stage lu sekarang")
    end
end
