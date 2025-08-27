local UserInputService = game:GetService("UserInputService")
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local FlyUI = Player.PlayerGui:WaitForChild("FlightUI")
local SpeedTextBox = FlyUI.FlyFrame:WaitForChild("SpeedTextBox")

local isFlying = false
local flySpeed = 16

local function updateFlySpeed()
    local success, newSpeed = pcall(tonumber, SpeedTextBox.Text)
    if success and newSpeed then
        flySpeed = newSpeed
    end
end

local function startFlying()
    isFlying = true
    Humanoid.PlatformStand = true 
    Humanoid.UseJumpPower = false
    
    local oldBodyVelocity = Character.HumanoidRootPart:FindFirstChild("BodyVelocity")
    if oldBodyVelocity then
        oldBodyVelocity:Destroy()
    end
    
    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(1, 1, 1) * 40000
    bodyVelocity.P = 2000
    bodyVelocity.Parent = Character.HumanoidRootPart
end

local function stopFlying()
    isFlying = false
    Humanoid.PlatformStand = false
    Humanoid.UseJumpPower = true
    local bodyVelocity = Character.HumanoidRootPart:FindFirstChild("BodyVelocity")
    if bodyVelocity then
        bodyVelocity:Destroy()
    end
end

FlyUI.FlyFrame.FlyButton.MouseButton1Click:Connect(function()
    if not isFlying then
        startFlying()
    else
        stopFlying()
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.F then
        if not isFlying then
            startFlying()
        else
            stopFlying()
        end
    end
end)

game:GetService("RunService").Heartbeat:Connect(function()
    if isFlying then
        
        updateFlySpeed()
        
        local bodyVelocity = Character.HumanoidRootPart:FindFirstChild("BodyVelocity")
        if bodyVelocity then
            
            local moveVector = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + Humanoid.MoveDirection end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector - Humanoid.MoveDirection end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector + Humanoid.MoveDirection:Cross(Vector3.new(0, 1, 0)) end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector - Humanoid.MoveDirection:Cross(Vector3.new(0, 1, 0)) end

            if moveVector == Vector3.new() then
                bodyVelocity.Velocity = bodyVelocity.Velocity
            else
                bodyVelocity.Velocity = moveVector.unit * flySpeed
            end
        end
    end
end)

local Button = script.Parent
local FlyController = Button.Parent.Parent.Parent.StarterPlayerScripts:WaitForChild("FlightController")
local isFlying = false

FlyController.isFlying.Changed:Connect(function(newStatus)
    isFlying = newStatus
    if isFlying then
        Button.Text = "Stop Fly"
    else
        Button.Text = "Start Fly"
    end
end)






