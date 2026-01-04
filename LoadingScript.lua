local TIEMPO_CARGA = 300

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local esPrivado = game.PrivateServerId ~= ""

local function bloquear()
	local char = player.Character or player.CharacterAdded:Wait()
	local humanoid = char:WaitForChild("Humanoid")

	humanoid.WalkSpeed = 0
	humanoid.JumpPower = 0
	humanoid.AutoRotate = false
	camera.CameraType = Enum.CameraType.Scriptable
end

local function desbloquear()
	local char = player.Character
	if not char then return end

	local humanoid = char:FindFirstChild("Humanoid")
	if humanoid then
		humanoid.WalkSpeed = 16
		humanoid.JumpPower = 50
		humanoid.AutoRotate = true
	end

	camera.CameraType = Enum.CameraType.Custom
end

bloquear()

local gui = Instance.new("ScreenGui")
gui.Name = "PantallaCarga"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local fondo = Instance.new("Frame")
fondo.Size = UDim2.new(1, 0, 1, 0)
fondo.BackgroundColor3 = Color3.new(0, 0, 0)
fondo.Parent = gui

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, 0, 0.2, 0)
titulo.Position = UDim2.new(0, 0, 0.35, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "ROBA UN BRAINROT"
titulo.TextColor3 = Color3.new(1, 1, 1)
titulo.TextScaled = true
titulo.Font = Enum.Font.GothamBold
titulo.Parent = fondo

local estado = Instance.new("TextLabel")
estado.Size = UDim2.new(1, 0, 0.08, 0)
estado.Position = UDim2.new(0, 0, 0.52, 0)
estado.BackgroundTransparency = 1
estado.TextScaled = true
estado.Font = Enum.Font.Gotham
estado.TextColor3 = Color3.fromRGB(200, 200, 200)
estado.Parent = fondo

local barraFondo = Instance.new("Frame")
barraFondo.Size = UDim2.new(0.6, 0, 0.03, 0)
barraFondo.Position = UDim2.new(0.2, 0, 0.62, 0)
barraFondo.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
barraFondo.BorderSizePixel = 0
barraFondo.Parent = fondo

local barra = Instance.new("Frame")
barra.Size = UDim2.new(0, 0, 1, 0)
barra.BackgroundColor3 = Color3.new(1, 1, 1)
barra.BorderSizePixel = 0
barra.Parent = barraFondo

local tiempo = 0
while tiempo < TIEMPO_CARGA do
	tiempo += RunService.RenderStepped:Wait()

	barra.Size = UDim2.new(
		math.clamp(tiempo / TIEMPO_CARGA, 0, 1),
		0,
		1,
		0
	)

	estado.Text =
		(esPrivado and "Servidor privado | " or "Servidor público | ")
		.. "Cargando... " .. math.ceil(TIEMPO_CARGA - tiempo) .. "s"
end

gui:Destroy()
desbloquear()
