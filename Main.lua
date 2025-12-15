-- Load Luna
local Luna = loadstring(game:HttpGet(
"https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua",
true
))()

-- Window
local Window = Luna:CreateWindow({
Name = "KID HUB",
Subtitle = nil,
LogoID = "82795327169782",
LoadingEnabled = true,
LoadingTitle = "THANKS FOR USE",
LoadingSubtitle = "by Nebula Softworks",

ConfigSettings = {  
	RootFolder = nil,  
	ConfigFolder = "Big Hub"  
},  

KeySystem = false

})

-- Tab
local Tab = Window:CreateTab({
Name = "Main",
Icon = "view_in_ar",
ImageSource = "Material",
ShowTitle = true
})


---

-- Yuta M1 Toggle

getgenv().YutaM1Toggle = false

Tab:CreateButton({
Name = "Yuta M1 Toggle",
Description = "เปิด / ปิด M1 Loop",
Callback = function()
getgenv().YutaM1Toggle = not getgenv().YutaM1Toggle

if getgenv().YutaM1Toggle then  
		print("Yuta M1 : ON")  

		task.spawn(function()  
			while getgenv().YutaM1Toggle do  
				local args = {  
					"Server",  
					"Sword",  
					"M1s",  
					"Yuta's Katana",  
					1  
				}  

				game:GetService("ReplicatedStorage")  
					:WaitForChild("Remotes")  
					:WaitForChild("Serverside")  
					:FireServer(unpack(args))  

				task.wait(0.1)  
			end  
		end)  
	else  
		print("Yuta M1 : OFF")  
	end  
end

})


---

-- Observation Toggle

getgenv().ObservationToggle = false

Tab:CreateButton({
Name = "Observation Toggle",
Description = "เปิด / ปิด Observation Loop",
Callback = function()
getgenv().ObservationToggle = not getgenv().ObservationToggle

if getgenv().ObservationToggle then  
		print("Observation : ON")  

		task.spawn(function()  
			while getgenv().ObservationToggle do  
				local args = {  
					"Server",  
					"Misc",  
					"Observation",  
					1  
				}  

				game:GetService("ReplicatedStorage")  
					:WaitForChild("Remotes")  
					:WaitForChild("Serverside")  
					:FireServer(unpack(args))  

				task.wait(1)  
			end  
		end)  
	else  
		print("Observation : OFF")  
	end  
end

})

