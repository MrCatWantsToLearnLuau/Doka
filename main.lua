local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LIMIT = 67

local spawn = Workspace:FindFirstChildOfClass("SpawnLocation")
if not spawn then
	warn("SpawnLocation não encontrado")
	return
end

-- KICK
local function kickEveryone()
	for _,plr in ipairs(Players:GetPlayers()) do
		plr:Kick("THE GAME IS UNDER REVIEW BY THE FBI.")
	end
end

-- CONTADOR
local function countParts()
	local count = 0
	for _,v in ipairs(Workspace:GetDescendants()) do
		if v:IsA("BasePart") and v.Name == "Part" then
			count += 1
		end
	end
	return count
end

-- TV
local tv = Instance.new("Part")
tv.Size = Vector3.new(8,5,1)
tv.Position = spawn.Position + Vector3.new(0,6,0)
tv.Anchored = true
tv.BrickColor = BrickColor.new("Really black")
tv.Name = "CursedTV"
tv.Parent = Workspace

local gui = Instance.new("SurfaceGui")
gui.Face = Enum.NormalId.Front
gui.Parent = tv

local text = Instance.new("TextLabel")
text.Size = UDim2.new(1,0,1,0)
text.BackgroundColor3 = Color3.new(0,0,0)
text.TextColor3 = Color3.new(1,0,0)
text.TextScaled = true
text.Font = Enum.Font.Code
text.Text = "..."
text.Parent = gui

-- LIGHTING
Lighting.Ambient = Color3.new(1,0,0)
Lighting.OutdoorAmbient = Color3.new(1,0,0)

task.wait(2)

-- HISTÓRIA
local story = {
"THIS SIGNAL WAS NOT MEANT TO BE SEEN.",
"IF YOU ARE WATCHING THIS...",
"IT IS ALREADY TOO LATE.",
"THEY ARE INSIDE YOUR GAME.",
"THEY ARE INSIDE YOUR CODE.",
"PREPARE YOURSELF."
}

for _,line in ipairs(story) do
	text.Text = line
	task.wait(3)
end

-- MESSAGE
local msg = Instance.new("Message")
msg.Text = "PREPARE TO DIE"
msg.Parent = Workspace

task.wait(2)

-- PARTS CAINDO
for i = 1, LIMIT do

	local p = Instance.new("Part")
	p.Size = Vector3.new(2,2,2)
	p.Position = spawn.Position + Vector3.new(
		math.random(-40,40),
		math.random(30,60),
		math.random(-40,40)
	)
	p.BrickColor = BrickColor.new("Really red")
	p.Name = "Part"
	p.Parent = Workspace

	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = "rbxassetid://243660364"
	emitter.Color = ColorSequence.new(Color3.new(1,0,0))
	emitter.Rate = 60
	emitter.Lifetime = NumberRange.new(1)
	emitter.Speed = NumberRange.new(3,6)
	emitter.Parent = p

	task.wait(0.05)

end

-- MONSTRO ROBLOXIANO
local function spawnTallRobloxian(position)

	local monster = Instance.new("Model")
	monster.Name = "TallEntity"

	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = monster

	local torso = Instance.new("Part")
	torso.Name = "Torso"
	torso.Size = Vector3.new(2,2,1)
	torso.Position = position
	torso.BrickColor = BrickColor.new("Really black")
	torso.Parent = monster

	local head = Instance.new("Part")
	head.Name = "Head"
	head.Size = Vector3.new(2,1,1)
	head.BrickColor = BrickColor.new("Really black")
	head.Parent = monster

	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.Head
	mesh.Parent = head

	local lArm = Instance.new("Part")
	lArm.Name = "Left Arm"
	lArm.Size = Vector3.new(1,2,1)
	lArm.BrickColor = BrickColor.new("Really black")
	lArm.Parent = monster

	local rArm = Instance.new("Part")
	rArm.Name = "Right Arm"
	rArm.Size = Vector3.new(1,2,1)
	rArm.BrickColor = BrickColor.new("Really black")
	rArm.Parent = monster

	local lLeg = Instance.new("Part")
	lLeg.Name = "Left Leg"
	lLeg.Size = Vector3.new(1,12,1)
	lLeg.BrickColor = BrickColor.new("Really black")
	lLeg.Parent = monster

	local rLeg = Instance.new("Part")
	rLeg.Name = "Right Leg"
	rLeg.Size = Vector3.new(1,12,1)
	rLeg.BrickColor = BrickColor.new("Really black")
	rLeg.Parent = monster

	local neck = Instance.new("Motor6D")
	neck.Part0 = torso
	neck.Part1 = head
	neck.C0 = CFrame.new(0,1,0)
	neck.Parent = torso

	local lShoulder = Instance.new("Motor6D")
	lShoulder.Part0 = torso
	lShoulder.Part1 = lArm
	lShoulder.C0 = CFrame.new(-1,0.5,0)
	lShoulder.Parent = torso

	local rShoulder = Instance.new("Motor6D")
	rShoulder.Part0 = torso
	rShoulder.Part1 = rArm
	rShoulder.C0 = CFrame.new(1,0.5,0)
	rShoulder.Parent = torso

	local lHip = Instance.new("Motor6D")
	lHip.Part0 = torso
	lHip.Part1 = lLeg
	lHip.C0 = CFrame.new(-0.5,-1,0)
	lHip.Parent = torso

	local rHip = Instance.new("Motor6D")
	rHip.Part0 = torso
	rHip.Part1 = rLeg
	lHip.C0 = CFrame.new(0.5,-1,0)
	rHip.Parent = torso

	monster.PrimaryPart = torso
	monster:SetPrimaryPartCFrame(CFrame.new(position))
	monster.Parent = Workspace

end

-- DETECTOR
while true do
	task.wait(1)

	if countParts() >= LIMIT then

		spawnTallRobloxian(spawn.Position + Vector3.new(0,6,-10))

		task.wait(5)

		kickEveryone()

		break
	end
end
