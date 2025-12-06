-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Clipboard function for copying Discord link
local Clipboard = setclipboard

-- Key & Discord link
local correctKey = "SENTRY"
local discordLink = "https://discord.gg/quN4cmtW5"

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SentryKeySystem"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Main Frame
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 400, 0, 220)
Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 20)
UICorner.Parent = Frame

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 50)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "SENTRY HUB Key System"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.Parent = Frame

-- Key TextBox
local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0, 300, 0, 50)
KeyBox.Position = UDim2.new(0.5, -150, 0, 70)
KeyBox.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.PlaceholderText = "Enter your key here"
KeyBox.TextScaled = true
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = Frame

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 12)
KeyCorner.Parent = KeyBox

-- Submit Button
local SubmitButton = Instance.new("TextButton")
SubmitButton.Size = UDim2.new(0, 150, 0, 40)
SubmitButton.Position = UDim2.new(0.5, -75, 0, 130)
SubmitButton.BackgroundColor3 = Color3.fromRGB(0,170,255)
SubmitButton.TextColor3 = Color3.new(1,1,1)
SubmitButton.Text = "Submit Key"
SubmitButton.TextScaled = true
SubmitButton.Parent = Frame

local SubmitCorner = Instance.new("UICorner")
SubmitCorner.CornerRadius = UDim.new(0, 12)
SubmitCorner.Parent = SubmitButton

-- Discord Button
local DiscordButton = Instance.new("TextButton")
DiscordButton.Size = UDim2.new(0, 150, 0, 40)
DiscordButton.Position = UDim2.new(0.5, -75, 0, 180)
DiscordButton.BackgroundColor3 = Color3.fromRGB(100,50,255)
DiscordButton.TextColor3 = Color3.new(1,1,1)
DiscordButton.Text = "Join Discord"
DiscordButton.TextScaled = true
DiscordButton.Parent = Frame

local DiscordCorner = Instance.new("UICorner")
DiscordCorner.CornerRadius = UDim.new(0, 12)
DiscordCorner.Parent = DiscordButton

-- Discord Button action
DiscordButton.MouseButton1Click:Connect(function()
    Clipboard(discordLink)
    DiscordButton.Text = "Copied!"
    wait(1.5)
    DiscordButton.Text = "Join Discord"
end)

-- Function to load main script
local function loadMainScript()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SentryHub1/NFL-universe-sentry-hub-2/refs/heads/main/main%203.lua'))()
end

-- Submit key action
SubmitButton.MouseButton1Click:Connect(function()
    if KeyBox.Text == correctKey then
        loadMainScript()
        ScreenGui:Destroy()
    else
        KeyBox.Text = ""
        KeyBox.PlaceholderText = "Incorrect Key!"
    end
end)

-- Make GUI draggable
local dragging
local dragInput
local dragStart
local startPos

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)