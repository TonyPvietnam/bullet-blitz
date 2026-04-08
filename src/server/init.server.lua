
--[[
    RIVALS CORE FRAMEWORK (GitHub Edition)
    Structure: Matchmaking -> Combat -> Movement
--]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

--------------------------------------------------------------------------------
-- 1. CONFIGURATION
--------------------------------------------------------------------------------
local SETTINGS = {
    WALK_SPEED = 24,           -- Rivals is fast-paced
    JUMP_POWER = 50,
    DAMAGE = 20,               -- Damage per hit
    MAX_DISTANCE = 500,        -- Max bullet range
    ROUND_COOLDOWN = 5         -- Seconds between rounds
}

--------------------------------------------------------------------------------
-- 2. COMBAT SYSTEM (Hitscan/Raycasting)
--------------------------------------------------------------------------------
-- This handles the shooting logic used in tactical 1v1s
local function handleCombat(player, targetPos)
    local character = player.Character
    if not character or not character:FindFirstChild("Head") then return end

    local origin = character.Head.Position
    local direction = (targetPos - origin).Unit * SETTINGS.MAX_DISTANCE

    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {character}
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude

    local result = workspace:Raycast(origin, direction, raycastParams)

    if result and result.Instance then
        local hitModel = result.Instance:FindFirstAncestorOfClass("Model")
        if hitModel and hitModel:FindFirstChild("Humanoid") then
            hitModel.Humanoid:TakeDamage(SETTINGS.DAMAGE)
            print(player.Name .. " hit " .. hitModel.Name)
        end
    end
end

--------------------------------------------------------------------------------
-- 3. MATCHMAKING & ROUND LOGIC
--------------------------------------------------------------------------------
local function setupDuel(p1, p2)
    print("Match starting: " .. p1.Name .. " vs " .. p2.Name)
    
    local char1 = p1.Character or p1.CharacterAdded:Wait()
    local char2 = p2.Character or p2.CharacterAdded:Wait()

    -- Rivals Movement Buff
    char1.Humanoid.WalkSpeed = SETTINGS.WALK_SPEED
    char2.Humanoid.WalkSpeed = SETTINGS.WALK_SPEED

    -- Symmetrical Teleport (Example Coordinates)
    char1:MoveTo(Vector3.new(0, 10, 60))
    char2:MoveTo(Vector3.new(0, 10, -60))

    -- Death Listener
    local connection
    connection = char1.Humanoid.Died:Connect(function()
        print(p2.Name .. " wins the round!")
        connection:Disconnect()
        task.wait(SETTINGS.ROUND_COOLDOWN)
        setupDuel(p1, p2) -- Restart round
    end)
end

--------------------------------------------------------------------------------
-- 4. INITIALIZATION
--------------------------------------------------------------------------------
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        char:WaitForChild("Humanoid").WalkSpeed = SETTINGS.WALK_SPEED
    end)

    -- Basic 1v1 Queue
    local activePlayers = Players:GetPlayers()
    if #activePlayers == 2 then
        setupDuel(activePlayers[1], activePlayers[2])
    end
end)

print("--- RIVALS CORE LOADED ---")--[[
    RIVALS CORE FRAMEWORK (GitHub Edition)
    Structure: Matchmaking -> Combat -> Movement
--]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

--------------------------------------------------------------------------------
-- 1. CONFIGURATION
--------------------------------------------------------------------------------
local SETTINGS = {
    WALK_SPEED = 24,           -- Rivals is fast-paced
    JUMP_POWER = 50,
    DAMAGE = 20,               -- Damage per hit
    MAX_DISTANCE = 500,        -- Max bullet range
    ROUND_COOLDOWN = 5         -- Seconds between rounds
}

--------------------------------------------------------------------------------
-- 2. COMBAT SYSTEM (Hitscan/Raycasting)
--------------------------------------------------------------------------------
-- This handles the shooting logic used in tactical 1v1s
local function handleCombat(player, targetPos)
    local character = player.Character
    if not character or not character:FindFirstChild("Head") then return end

    local origin = character.Head.Position
    local direction = (targetPos - origin).Unit * SETTINGS.MAX_DISTANCE

    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {character}
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude

    local result = workspace:Raycast(origin, direction, raycastParams)

    if result and result.Instance then
        local hitModel = result.Instance:FindFirstAncestorOfClass("Model")
        if hitModel and hitModel:FindFirstChild("Humanoid") then
            hitModel.Humanoid:TakeDamage(SETTINGS.DAMAGE)
            print(player.Name .. " hit " .. hitModel.Name)
        end
    end
end

--------------------------------------------------------------------------------
-- 3. MATCHMAKING & ROUND LOGIC
--------------------------------------------------------------------------------
local function setupDuel(p1, p2)
    print("Match starting: " .. p1.Name .. " vs " .. p2.Name)
    
    local char1 = p1.Character or p1.CharacterAdded:Wait()
    local char2 = p2.Character or p2.CharacterAdded:Wait()

    -- Rivals Movement Buff
    char1.Humanoid.WalkSpeed = SETTINGS.WALK_SPEED
    char2.Humanoid.WalkSpeed = SETTINGS.WALK_SPEED

    -- Symmetrical Teleport (Example Coordinates)
    char1:MoveTo(Vector3.new(0, 10, 60))
    char2:MoveTo(Vector3.new(0, 10, -60))

    -- Death Listener
    local connection
    connection = char1.Humanoid.Died:Connect(function()
        print(p2.Name .. " wins the round!")
        connection:Disconnect()
        task.wait(SETTINGS.ROUND_COOLDOWN)
        setupDuel(p1, p2) -- Restart round
    end)
end

--------------------------------------------------------------------------------
-- 4. INITIALIZATION
--------------------------------------------------------------------------------
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        char:WaitForChild("Humanoid").WalkSpeed = SETTINGS.WALK_SPEED
    end)

    -- Basic 1v1 Queue
    local activePlayers = Players:GetPlayers()
    if #activePlayers == 2 then
        setupDuel(activePlayers[1], activePlayers[2])
    end
end)

print("--- RIVALS CORE LOADED ---")--[[
    RIVALS CORE FRAMEWORK (GitHub Edition)
    Structure: Matchmaking -> Combat -> Movement
--]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

--------------------------------------------------------------------------------
-- 1. CONFIGURATION
--------------------------------------------------------------------------------
local SETTINGS = {
    WALK_SPEED = 24,           -- Rivals is fast-paced
    JUMP_POWER = 50,
    DAMAGE = 20,               -- Damage per hit
    MAX_DISTANCE = 500,        -- Max bullet range
    ROUND_COOLDOWN = 5         -- Seconds between rounds
}

--------------------------------------------------------------------------------
-- 2. COMBAT SYSTEM (Hitscan/Raycasting)
--------------------------------------------------------------------------------
-- This handles the shooting logic used in tactical 1v1s
local function handleCombat(player, targetPos)
    local character = player.Character
    if not character or not character:FindFirstChild("Head") then return end

    local origin = character.Head.Position
    local direction = (targetPos - origin).Unit * SETTINGS.MAX_DISTANCE

    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {character}
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude

    local result = workspace:Raycast(origin, direction, raycastParams)

    if result and result.Instance then
        local hitModel = result.Instance:FindFirstAncestorOfClass("Model")
        if hitModel and hitModel:FindFirstChild("Humanoid") then
            hitModel.Humanoid:TakeDamage(SETTINGS.DAMAGE)
            print(player.Name .. " hit " .. hitModel.Name)
        end
    end
end

--------------------------------------------------------------------------------
-- 3. MATCHMAKING & ROUND LOGIC
--------------------------------------------------------------------------------
local function setupDuel(p1, p2)
    print("Match starting: " .. p1.Name .. " vs " .. p2.Name)
    
    local char1 = p1.Character or p1.CharacterAdded:Wait()
    local char2 = p2.Character or p2.CharacterAdded:Wait()

    -- Rivals Movement Buff
    char1.Humanoid.WalkSpeed = SETTINGS.WALK_SPEED
    char2.Humanoid.WalkSpeed = SETTINGS.WALK_SPEED

    -- Symmetrical Teleport (Example Coordinates)
    char1:MoveTo(Vector3.new(0, 10, 60))
    char2:MoveTo(Vector3.new(0, 10, -60))

    -- Death Listener
    local connection
    connection = char1.Humanoid.Died:Connect(function()
        print(p2.Name .. " wins the round!")
        connection:Disconnect()
        task.wait(SETTINGS.ROUND_COOLDOWN)
        setupDuel(p1, p2) -- Restart round
    end)
end

--------------------------------------------------------------------------------
-- 4. INITIALIZATION
--------------------------------------------------------------------------------
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        char:WaitForChild("Humanoid").WalkSpeed = SETTINGS.WALK_SPEED
    end)

    -- Basic 1v1 Queue
    local activePlayers = Players:GetPlayers()
    if #activePlayers == 2 then
        setupDuel(activePlayers[1], activePlayers[2])
    end
end)

print("--- RIVALS CORE LOADED ---")
