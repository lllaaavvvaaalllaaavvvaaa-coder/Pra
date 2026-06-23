local KEY = "окак67"
local TIME_LIMIT = 10 * 60

local startTime = tick()

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 250, 0, 150)
Frame.Position = UDim2.new(0.5, -125, 0.5, -75)

local Box = Instance.new("TextBox", Frame)
Box.Size = UDim2.new(1, -20, 0, 40)
Box.Position = UDim2.new(0, 10, 0, 20)
Box.PlaceholderText = "Key"

local Button = Instance.new("TextButton", Frame)
Button.Size = UDim2.new(1, -20, 0, 40)
Button.Position = UDim2.new(0, 10, 0, 80)
Button.Text = "Enter"

local Status = Instance.new("TextLabel", Frame)
Status.Size = UDim2.new(1, -20, 0, 30)
Status.Position = UDim2.new(0, 10, 0, 120)
Status.BackgroundTransparency = 1
Status.Text = ""

local function expired()
    return (tick() - startTime) > TIME_LIMIT
end

Button.MouseButton1Click:Connect(function()
    if expired() then
        Status.Text = "Key expired"
        return
    end

    if Box.Text == KEY then
        Status.Text = "Success"

        task.wait(1)
        ScreenGui:Destroy()

        -- твой основной код тут
        print("Script started")
    else
        Status.Text = "Wrong key"
    end
end)
