--------------------------------------------------
-- TOGGLE
--------------------------------------------------
if getgenv().ESP_MED then
	getgenv().ESP_MED = false

	local itemsFolder = workspace:FindFirstChild("Map")
	and workspace.Map:FindFirstChild("Util")
	and workspace.Map.Util:FindFirstChild("Items")

	if itemsFolder then
		for _, v in pairs(itemsFolder:GetDescendants()) do
			if v.Name == "ESP_MED" then
				v:Destroy()
			end
		end
	end

	return
end

getgenv().ESP_MED = true
--------------------------------------------------

repeat task.wait() until game:IsLoaded()

local itemsFolder = workspace:WaitForChild("Map")
	:WaitForChild("Util")
	:WaitForChild("Items")

local validNames = {
	["Bandage"] = true,
	["Medkit"] = true
}

--------------------------------------------------
-- REMOVE
--------------------------------------------------
local function removeBox(part)
	local box = part:FindFirstChild("ESP_MED")
	if box then
		box:Destroy()
	end
end

--------------------------------------------------
-- CREATE
--------------------------------------------------
local function createBox(part)

	if not getgenv().ESP_MED then return end
	if not part or part:FindFirstChild("ESP_BOX") then return end

	local box = Instance.new("BoxHandleAdornment")
	box.Name = "ESP_MED"
	box.Adornee = part
	box.AlwaysOnTop = true
	box.ZIndex = 10
	box.Size = part.Size
	box.Color3 = Color3.fromRGB(0,255,0)
	box.Transparency = 0.5
	box.Parent = part

	--------------------------------------------------
	-- 🔥 auto limpiar si se mueve
	--------------------------------------------------
	part.AncestryChanged:Connect(function()
		if not getgenv().ESP_MED then
			removeBox(part)
			return
		end

		if not part:IsDescendantOf(itemsFolder) then
			removeBox(part)
		end
	end)
end

--------------------------------------------------
-- HANDLE TOOL
--------------------------------------------------
local function handleTool(tool)

	if not getgenv().ESP_MED then return end
	if not tool:IsA("Tool") then return end
	if not validNames[tool.Name] then return end

	local handle = tool:FindFirstChild("Handle")
	if not handle or not handle:IsA("BasePart") then return end

	if tool.Parent == itemsFolder then
		createBox(handle)
	else
		removeBox(handle)
	end
end

--------------------------------------------------
-- EXISTENTES
--------------------------------------------------
for _, tool in pairs(itemsFolder:GetChildren()) do
	handleTool(tool)
end

--------------------------------------------------
-- NUEVOS
--------------------------------------------------
itemsFolder.ChildAdded:Connect(function(tool)
	task.wait(0.2)
	handleTool(tool)
end)
