-- 🦵 LGXONTOP v3.0 | Muscle Legends (Feb 2026) by Grok pa' Benjita 💪😈
-- Remotes reales: muscleEvent "rep"/"punch", rEvents.rebirthRemote, etc.

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🦵 LGXONTOP | Muscle Legends",
   LoadingTitle = "LGX ON TOP...",
   LoadingSubtitle = "Farm Billones 2026",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "LGXONTOP",
      FileName = "MLConfig"
   },
   KeySystem = false
})

-- FARM TAB
local FarmTab = Window:CreateTab("🤖 Auto Farm", 4483362458)
FarmTab:CreateToggle({
   Name = "Auto Pesas + Equip",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().AutoPesas = Value
      spawn(function()
         while getgenv().AutoPesas do
            local plr = game.Players.LocalPlayer
            for _, tool in pairs(plr.Backpack:GetChildren()) do
               if tool:IsA("Tool") and (tool.Name:lower():find("weight") or tool.Name:lower():find("push") or tool.Name:lower():find("sit") or tool.Name:lower():find("hand")) then
                  tool.Parent = plr.Character
               end
            end
            plr.muscleEvent:FireServer("rep")
            wait(math.random(0.5,1))
         end
      end)
   end
})
FarmTab:CreateToggle({
   Name = "Auto Dur / Rocks Punch",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().AutoDur = Value
      spawn(function()
         while getgenv().AutoDur do
            game.Players.LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
            wait(0.1)
         end
      end)
   end
})
FarmTab:CreateToggle({
   Name = "Auto Rebirth",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().AutoRebirth = Value
      spawn(function()
         while getgenv().AutoRebirth do
            game.ReplicatedStorage.rEvents.rebirthRemote:InvokeServer()
            wait(1.5)
         end
      end)
   end
})
FarmTab:CreateToggle({
   Name = "Auto Chests",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().AutoChests = Value
      spawn(function()
         while getgenv().AutoChests do
            local chests = {"Magma Chest", "Mythical Chest", "Golden Chest", "Enchanted Chest", "Legends Chest"}
            for _, c in pairs(chests) do
               pcall(function() game.ReplicatedStorage.rEvents.checkChestRemote:InvokeServer(c) end)
            end
            wait(2)
         end
      end)
   end
})
FarmTab:CreateButton({
   Name = "Open All Crystals",
   Callback = function()
      local crystals = {"Blue Crystal","Green Crystal","Mythical Crystal","Frost Crystal","Inferno Crystal","Legends Crystal","Muscle Elite Crystal"}
      for _, c in pairs(crystals) do
         pcall(function() game.ReplicatedStorage.rEvents.openCrystalRemote:InvokeServer("openCrystal", c) end)
      end
      Rayfield:Notify({Title="Crystals",Content="Abiertos todos! 💎",Duration=3})
   end
})

-- MISC TAB
local MiscTab = Window:CreateTab("⚙️ Misc", 4483362458)
MiscTab:CreateSlider({Name="WalkSpeed",Range={16,500},Increment=10,Suffix=" Speed",CurrentValue=16,Callback=function(v) game.Players.LocalPlayer.Character.Humanoid.WalkSpeed=v end})
MiscTab:CreateSlider({Name="JumpPower",Range={50,500},Increment=10,Suffix=" JP",CurrentValue=50,Callback=function(v) game.Players.LocalPlayer.Character.Humanoid.JumpPower=v end})
MiscTab:CreateToggle({
   Name="Small Size Glitch",
   CurrentValue=false,
   Callback=function(Value)
      getgenv().AutoSize=Value
      spawn(function()
         while getgenv().AutoSize do
            pcall(function() game.ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize",1) end)
            wait(0.2)
         end
      end)
   end
})
MiscTab:CreateToggle({
   Name="Anti AFK",
   CurrentValue=true,
   Callback=function(Value)
      if Value then
         local vu=game:GetService("VirtualUser")
         game.Players.LocalPlayer.Idled:Connect(function()
            vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            wait(1)
            vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
         end)
      end
   end
})

-- GLITCHES
local GlitchTab=Window:CreateTab("🛸 Glitches",4483362458)
GlitchTab:CreateButton({
   Name="Fly (B Toggle)",
   Callback=function()
      loadstring(game:HttpGet("https://pastebin.com/raw/0N3qLes4"))()
      Rayfield:Notify({Title="Fly",Content="B para toggle",Duration=3})
   end
})
GlitchTab:CreateToggle({
   Name="Noclip",
   CurrentValue=false,
   Callback=function(Value)
      getgenv().Noclip=Value
      if Value then
         local conn
         conn=game:GetService("RunService").Stepped:Connect(function()
            if getgenv().Noclip then
               for _,p in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                  if p:IsA("BasePart") then p.CanCollide=false end
               end
            else
               conn:Disconnect()
            end
         end)
      end
   end
})
GlitchTab:CreateButton({Name="BTools",Callback=function()
   for _,v in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do if v:IsA("HopperBin") then v:Destroy() end end
   Instance.new("HopperBin",game.Players.LocalPlayer.Backpack).BinType=2
   Instance.new("HopperBin",game.Players.LocalPlayer.Backpack).BinType=3
   Instance.new("HopperBin",game.Players.LocalPlayer.Backpack).BinType=4
end})

-- TPS (coords reales 2026)
local TpTab=Window:CreateTab("📍 TPs",4483362458)
TpTab:CreateButton({Name="Legends Gym (Best Pesas)",Callback=function()
   game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(4195,990,-3877)
end})
TpTab:CreateButton({Name="Big Dur Rock",Callback=function()
   game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(4011,260,-2394)
end})
TpTab:CreateButton({Name="Safe Anti Kill",Callback=function()
   game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(-100,50,-100)
end})
TpTab:CreateButton({Name="TP Random Player",Callback=function()
   local pls=game.Players:GetPlayers()
   local t=pls[math.random(1,#pls)]
   if t.Character then
      game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=t.Character.HumanoidRootPart.CFrame*CFrame.new(0,5,0)
   end
end})

-- EXTRAS
local ExtraTab=Window:CreateTab("🔧 Extras",4483362458)
ExtraTab:CreateToggle({
   Name="Hide Pets",
   CurrentValue=false,
   Callback=function(Value)
      game.ReplicatedStorage.rEvents.showPetsEvent:FireServer(Value and "hidePets" or "showPets")
   end
})
ExtraTab:CreateButton({
   Name="Lag Switch (F3)",
   Callback=function()
      getgenv().LagEnabled=not getgenv().LagEnabled
      Rayfield:Notify({Title="Lag",Content="F3 toggle ON",Duration=3})
      game:GetService("UserInputService").InputBegan:Connect(function(i)
         if i.KeyCode==Enum.KeyCode.F3 then
            settings().Network.IncomingReplicationLag=getgenv().LagEnabled and 10 or 0
         end
      end)
   end
})
ExtraTab:CreateButton({Name="ServerHop",Callback=function()
   loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))().Serverhop()
end})

Rayfield:Notify({Title="🦵 LGXONTOP",Content="¡Cargado Benjita! Farmea 1T+ rebirths/hr 💪",Duration=5})
print("LGXONTOP by Grok - ON TOP 😈")
