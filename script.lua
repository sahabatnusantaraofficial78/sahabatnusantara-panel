local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- CHECKPOINTS
local locations = {

{name="CP1",cf=CFrame.new(990.475281,346.525391,10.8440418,0.436148703,0,0.899874568,0,1,0,-0.899874568,0,0.436148703)},
{name="CP2",cf=CFrame.new(652.313843,346.372223,807.824707,-0.627723575,0,0.778436422,0,1,0,-0.778436422,0,-0.627723575)},
{name="CP3",cf=CFrame.new(995.15979,538.525391,1251.71362,0.109849393,0,0.993948281,0,1,0,-0.993948281,0,0.109849393)},
{name="CP4",cf=CFrame.new(982.415588,750.058655,1753.53003,0.776684165,0,0.629890203,0,1,0,-0.629890203,0,0.776684165)},
{name="CP5",cf=CFrame.new(491.200653,798,2103.64941,0.928491175,0,-0.371354461,0,1,0,0.371354461,0,0.928491175)},
{name="CP6",cf=CFrame.new(-685.814758,797.865784,1666.97437,0.0781280398,0,-0.996943355,0,1,0,0.996943355,0,0.0781280398)},
{name="CP7",cf=CFrame.new(-621.134705,974.525391,1010.53326,-0.668055773,0,-0.74411118,0,1,0,0.74411118,0,-0.668055773)},
{name="CP8",cf=CFrame.new(-246.529678,974.525391,532.027527,-0.391765594,0,0.920065045,0,1,0,-0.920065045,0,-0.391765594)},
{name="CP9",cf=CFrame.new(-534.003113,1266.52539,-296.173035,0.399736941,0,0.91662991,0,1,0,-0.91662991,0,0.399736941)},
{name="CP10",cf=CFrame.new(-130.836349,1266.52539,-1090.55298,0.794929206,0,0.606702209,0,1,0,-0.606702209,0,0.794929206)},

{name="CP11",cf=CFrame.new(205.039886,1270.52539,-1720.20496,-0.612677455,0,0.790333033,0,1,0,-0.790333033,0,-0.612677455)},
{name="CP12",cf=CFrame.new(-336.453949,1382.52539,-2193.09302,0.965613425,0,0.259982079,0,1,0,-0.259982079,0,0.965613425)},
{name="CP13",cf=CFrame.new(-930.819641,1470.52539,-2011.56287,0.430635154,0,0.90252614,0,1,0,-0.90252614,0,0.430635154)},
{name="CP14",cf=CFrame.new(-1138.32971,1470.52539,-1505.4978,0.708651781,0,0.705558419,0,1,0,-0.705558419,0,0.708651781)},
{name="CP15",cf=CFrame.new(-1356.49182,1706.52539,-1111.39758,-0.205058575,0,0.978749752,0,1,0,-0.978749752,0,-0.205058575)},
{name="CP16",cf=CFrame.new(-1222.03455,1706.52539,-143.376862,0.288513899,0,0.957475662,0,1,0,-0.957475662,0,0.288513899)},
{name="CP17",cf=CFrame.new(-1769.45886,1714.52539,77.9506531,-0.647635341,0,0.761950433,0,1,0,-0.761950433,0,-0.647635341)},
{name="CP18",cf=CFrame.new(-2098.42163,1894.52539,-188.975449,-0.0556048155,0,0.998452902,0,1,0,-0.998452902,0,-0.0556048155)},
{name="CP19",cf=CFrame.new(-2563.87793,1898.52539,-641.686646,-0.812661409,0,0.582736731,0,1,0,-0.582736731,0,-0.812661409)},
{name="CP20",cf=CFrame.new(-3456.77441, 1901.62402, -1072.88501, -0.658777952, 0, 0.752337337, 0, 1, 0, -0.752337337, 0, -0.658777952)},

{name="Finish",cf=CFrame.new(-3760.72388,2387.29932,-1382.03625,-0.707134247,0,0.707079291,0,1,0,-0.707079291,0,-0.707134247)}
}

-- GUI
local gui = Instance.new("ScreenGui",game.CoreGui)

local main = Instance.new("Frame",gui)
main.Size = UDim2.new(0,420,0,360)
main.Position = UDim2.new(0.5,-210,0.4,-180)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BackgroundTransparency = 0.25
main.BorderSizePixel = 0

-- TITLE BAR
local titleBar = Instance.new("Frame",main)
titleBar.Size = UDim2.new(1,0,0,32)
titleBar.BackgroundColor3 = Color3.fromRGB(15,15,15)

local title = Instance.new("TextLabel",titleBar)
title.Size = UDim2.new(1,-120,1,0)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Sahabat Nusantara Panel"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18
title.Font = Enum.Font.SourceSansBold
title.TextXAlignment = Enum.TextXAlignment.Left

local function btn(txt,pos)
	local b=Instance.new("TextButton",titleBar)
	b.Size=UDim2.new(0,36,1,0)
	b.Position=pos
	b.Text=txt
	b.BackgroundTransparency=1
	b.TextColor3=Color3.new(1,1,1)
	b.Font=Enum.Font.SourceSansBold
	b.TextSize=18
	return b
end

local min=btn("—",UDim2.new(1,-108,0,0))
local max=btn("□",UDim2.new(1,-72,0,0))
local close=btn("X",UDim2.new(1,-36,0,0))

local content=Instance.new("ScrollingFrame",main)
content.Position=UDim2.new(0,0,0,32)
content.Size=UDim2.new(1,0,1,-60)
content.CanvasSize=UDim2.new(0,0,0,900)
content.BackgroundTransparency=1
content.ScrollBarThickness=6

local layout=Instance.new("UIListLayout",content)

local function tp(cf)
	local c=player.Character
	if c and c:FindFirstChild("HumanoidRootPart") then
		c.HumanoidRootPart.CFrame=cf
	end
end

for _,loc in ipairs(locations) do
	local b=Instance.new("TextButton",content)
	b.Size=UDim2.new(1,0,0,30)
	b.Text=loc.name
	b.BackgroundColor3=Color3.fromRGB(45,45,45)
	b.TextColor3=Color3.new(1,1,1)

	b.MouseButton1Click:Connect(function()
		tp(loc.cf)
	end)
end

local auto=false
local autoBtn=Instance.new("TextButton",content)
autoBtn.Size=UDim2.new(1,0,0,34)
autoBtn.Text="AUTO : OFF"
autoBtn.BackgroundColor3=Color3.fromRGB(80,40,40)

autoBtn.MouseButton1Click:Connect(function()
	auto=not auto
	autoBtn.Text=auto and "AUTO : ON" or "AUTO : OFF"

	if auto then
		task.spawn(function()
			while auto do
				for _,loc in ipairs(locations) do
					if not auto then break end
					tp(loc.cf)
					task.wait(1)
				end
			end
		end)
	end
end)

local footer=Instance.new("TextLabel",main)
footer.Size=UDim2.new(1,0,0,28)
footer.Position=UDim2.new(0,0,1,-28)
footer.BackgroundTransparency=1
footer.Text="by Baldix78"
footer.TextColor3=Color3.fromRGB(200,200,200)

min.MouseButton1Click:Connect(function()
	content.Visible=false
	main.Size=UDim2.new(0,420,0,32)
end)

max.MouseButton1Click:Connect(function()
	content.Visible=true
	main.Size=UDim2.new(0,420,0,360)
end)

local confirm=Instance.new("Frame",gui)
confirm.Size=UDim2.new(0,260,0,120)
confirm.Position=UDim2.new(0.5,-130,0.5,-60)
confirm.BackgroundColor3=Color3.fromRGB(25,25,25)
confirm.Visible=false

local txt=Instance.new("TextLabel",confirm)
txt.Size=UDim2.new(1,0,0,60)
txt.BackgroundTransparency=1
txt.Text="Apakah kamu yakin ingin menutup panel ini?"
txt.TextWrapped=true
txt.TextColor3=Color3.new(1,1,1)

local yes=Instance.new("TextButton",confirm)
yes.Size=UDim2.new(0.5,-5,0,40)
yes.Position=UDim2.new(0,5,1,-45)
yes.Text="YES"

local no=Instance.new("TextButton",confirm)
no.Size=UDim2.new(0.5,-5,0,40)
no.Position=UDim2.new(0.5,0,1,-45)
no.Text="NO"

close.MouseButton1Click:Connect(function()
	confirm.Visible=true
end)

yes.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

no.MouseButton1Click:Connect(function()
	confirm.Visible=false
end)

UIS.InputBegan:Connect(function(i,gp)
	if gp then return end
	if i.KeyCode==Enum.KeyCode.End then
		main.Visible=not main.Visible
	end
end)
