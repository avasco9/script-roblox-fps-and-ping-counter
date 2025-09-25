local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local localPlayer = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local display = Instance.new("TextLabel")
display.Size = UDim2.new(0, 90, 0, 28)
display.Position = UDim2.new(0, 10, 0, 10)
display.BackgroundTransparency = 1
display.TextColor3 = Color3.fromRGB(255, 255, 255)
display.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
display.TextStrokeTransparency = 0
display.Font = Enum.Font.Gotham
display.TextSize = 18
display.TextScaled = false
display.Text = "0 | 0ms"
display.Active = true
display.Parent = gui

local dragging, dragInput, dragStart, startPos

display.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = display.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

display.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging and dragStart and startPos then
        local delta = input.Position - dragStart
        display.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

local frames = 0
local last = tick()

RunService.RenderStepped:Connect(function()
    frames = frames + 1
    local now = tick()
    if now - last >= 1 then
        local fps = frames
        local ping = localPlayer:GetNetworkPing() * 1000
        display.Text = string.format("%d | %dms", fps, ping)
        frames = 0
        last = now
    end
end)
