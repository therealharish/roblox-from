--!strict
-- AncientTreeTeleport.client.lua
-- Handles the black-screen fade when the server teleports the player from
-- the Ancient Passage Tree.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")
local teleportRemote = remotes:WaitForChild("AncientTreeTeleport")

local playerGui = player:WaitForChild("PlayerGui")

local overlayGui = Instance.new("ScreenGui")
overlayGui.Name = "TeleportOverlay"
overlayGui.ResetOnSpawn = false
overlayGui.DisplayOrder = 100
overlayGui.Parent = playerGui

local overlay = Instance.new("Frame")
overlay.Name = "Overlay"
overlay.Size = UDim2.fromScale(1, 1)
overlay.BackgroundColor3 = Color3.new(0, 0, 0)
overlay.BackgroundTransparency = 1
overlay.BorderSizePixel = 0
overlay.Parent = overlayGui

local FADE_INFO = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local currentTween = nil
local function playFade(targetTransparency)
	if currentTween then
		currentTween:Cancel()
	end
	currentTween = TweenService:Create(overlay, FADE_INFO, { BackgroundTransparency = targetTransparency })
	currentTween:Play()
end

teleportRemote.OnClientEvent:Connect(function(action)
	if action == "FadeIn" then
		playFade(0)
	elseif action == "FadeOut" then
		playFade(1)
	end
end)
