local function Teleport(CFrame)
    game:GetService("Players").LocalPlayer.Character.Humanoid.Health = 0;
    _G.Connection = game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
        for Index = 1, 2 do
            game:GetService("Players").LocalPlayer.Character:WaitForChild("HumanoidRootPart", 5).CFrame = CFrame
            task.wait()
        end
        _G.Connection:Disconnect()
        _G.Connection = nil
    end)

    repeat wait() until _G.Connection == nil
end

Teleport(CFrame.new(1859, 18, -2512)) -- For example
