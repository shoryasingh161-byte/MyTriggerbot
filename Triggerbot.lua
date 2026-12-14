local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BloxStrikeGUI"
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 200, 0, 250)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Active = true
MainFrame.Draggable = true
local Title =Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "Blox Strike Triggerbot"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Title.Parent= MainFrame
local OnOffBtn = Instance.new("TextButton")
OnOffBtn.Size = UDim2.new(0, 180, 0, 40)
OnOffBtn.Position = UDim2.new(0, 10, 0, 50)
OnOffBtn.Text = "Triggerbot: OFF"
OnOffBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
OnOffBtn.Parent = MainFrame
OnOffBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OnOffBtn.Font = Enum.Font.SourceSansBold
OnOffBtn.TextSize = 18
ScreenGui.Parent = game.CoreGui
local isTriggerbotOn = false
OnOffBtn.MouseButton1Click:Connect(function()
    isTriggerbotOn = not isTriggerbotOn
    if isTriggerbotOn then
        OnOffBtn.Text = "Triggerbot: ON"   OnOffBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    else
        OnOffBtn.Text = "Triggerbot: OFF"       OnOffBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    end)
game:GetService("RunService").RenderStepped:Connect(function()
    if isTriggerbotOn then
        local mouse = game.Players.LocalPlayer:GetMouse()
        local target =mouse.Target
        if target and target.Parent and target.Parent:FindFirstChild("Humanoid") then
            localtargetPlayer = game.Players:GetPlayerFromCharacter(target.Parent)
            if targetPlayer and targetPlayer ~= game.Players.LocalPlayer then
            game:GetService("VirtualUser"):Button1Down(Vector2.new(0,0))
        end
    end
end)
