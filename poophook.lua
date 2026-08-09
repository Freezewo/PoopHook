
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then

    return
end

local Library = (function()

writefile("ProggyClean.ttf", game:HttpGet("https://github.com/f1nobe7650/other/raw/main/ProggyClean.ttf"))

do
	getsynasset = getcustomasset or getsynasset
	Font = setreadonly(Font, false);
	function Font:Register(Name, Weight, Style, Asset)
		if not isfile(Asset.Id) then
			writefile(Asset.Id, Asset.Font);
		end;
		local Data = {
			name = Name,
			faces = {{
				name = "Regular",
				weight = Weight,
				style = Style,
				assetId = getsynasset(Asset.Id);
			}}
		};
		writefile(Name .. ".font", game:GetService("HttpService"):JSONEncode(Data));
		return getsynasset(Name .. ".font");
	end;
	function Font:GetRegistry(Name)
		if isfile(Name .. ".font") then
			return getsynasset(Name .. ".font");
		end;
	end;

	Font:Register("menu_plex", 400, "normal", {Id = "ProggyClean.ttf", Font = ""});
end

local realfont = Font.new(Font:GetRegistry("menu_plex"))

local Library = {};
do
	Library = {
		Open = true;
		Accent = Color3.fromRGB(160, 80, 255);
		Windows = {};
		Pages = {};
		Sections = {};
		Flags = {};
		UnNamedFlags = 0;
		ThemeObjects = {};
		Holder = nil;
		Keys = {
			[Enum.KeyCode.LeftShift] = "LS",
			[Enum.KeyCode.RightShift] = "RS",
			[Enum.KeyCode.LeftControl] = "LC",
			[Enum.KeyCode.RightControl] = "RC",
			[Enum.KeyCode.LeftAlt] = "LA",
			[Enum.KeyCode.RightAlt] = "RA",
			[Enum.KeyCode.CapsLock] = "CAPS",
			[Enum.KeyCode.One] = "1",
			[Enum.KeyCode.Two] = "2",
			[Enum.KeyCode.Three] = "3",
			[Enum.KeyCode.Four] = "4",
			[Enum.KeyCode.Five] = "5",
			[Enum.KeyCode.Six] = "6",
			[Enum.KeyCode.Seven] = "7",
			[Enum.KeyCode.Eight] = "8",
			[Enum.KeyCode.Nine] = "9",
			[Enum.KeyCode.Zero] = "0",
			[Enum.KeyCode.Insert] = "Ins",
			[Enum.KeyCode.Delete] = "Del",
			[Enum.KeyCode.KeypadOne] = "Num1",
			[Enum.KeyCode.KeypadTwo] = "Num2",
			[Enum.KeyCode.KeypadThree] = "Num3",
			[Enum.KeyCode.KeypadFour] = "Num4",
			[Enum.KeyCode.KeypadFive] = "Num5",
			[Enum.KeyCode.KeypadSix] = "Num6",
			[Enum.KeyCode.KeypadSeven] = "Num7",
			[Enum.KeyCode.KeypadEight] = "Num8",
			[Enum.KeyCode.KeypadNine] = "Num9",
			[Enum.KeyCode.KeypadZero] = "Num0",
			[Enum.KeyCode.Minus] = "-",
			[Enum.KeyCode.Equals] = "=",
			[Enum.KeyCode.Tilde] = "~",
			[Enum.KeyCode.LeftBracket] = "[",
			[Enum.KeyCode.RightBracket] = "]",
			[Enum.KeyCode.RightParenthesis] = ")",
			[Enum.KeyCode.LeftParenthesis] = "(",
			[Enum.KeyCode.Semicolon] = ",",
			[Enum.KeyCode.Quote] = "'",
			[Enum.KeyCode.BackSlash] = "\\",
			[Enum.KeyCode.Comma] = ",",
			[Enum.KeyCode.Period] = ".",
			[Enum.KeyCode.Slash] = "/",
			[Enum.KeyCode.Asterisk] = "*",
			[Enum.KeyCode.Plus] = "+",
			[Enum.KeyCode.Period] = ".",
			[Enum.KeyCode.Backquote] = "`",
			[Enum.UserInputType.MouseButton1] = "MB1",
			[Enum.UserInputType.MouseButton2] = "MB2",
			[Enum.UserInputType.MouseButton3] = "MB3"
		};
		Connections = {};
		UIKey = Enum.KeyCode.End;
		ScreenGUI = nil;
		FSize = 14;
		SettingsPage = nil;
		VisValues = {};
		Cooldown = false;
		Notifs = {};
		Friends = {};
		Priorities = {};
	}

	local Flags = {};
	local Dropdowns = {};
	local Pickers = {};
	local VisValues = {};

	Library.__index = Library
	Library.Pages.__index = Library.Pages
	Library.Sections.__index = Library.Sections
	local LocalPlayer = game:GetService('Players').LocalPlayer;
	local Mouse = LocalPlayer:GetMouse();
	local TweenService = game:GetService("TweenService");

	do
		function Library:Connection(Signal, Callback)
			local Con = Signal:Connect(Callback)
			return Con
		end
		function Library:Find(name)
			if not name then
				return nil
			end
			for _, window in next, self.Windows or {} do
				if type(window.Name) == "string" and window.Name == name then
					return window
				end
			end
		end
		function Library:Fade(target, visible)
			if not target or type(visible) ~= "boolean" then
				return
			end
			if type(target.Outline) == "table" then
				pcall(function() target.Outline.Visible = visible end)
			elseif type(target.Elements) == "table" and type(target.Elements.Holder) == "userdata" then
				pcall(function() target.Elements.Holder.Visible = visible end)
			end
		end
		function Library:Disconnect(Connection)
			Connection:Disconnect()
		end
		function Library:Round(Number, Float)
			return Float * math.floor(Number / Float)
		end
		function Library.NextFlag()
			Library.UnNamedFlags = Library.UnNamedFlags + 1
			return string.format("%.14g", Library.UnNamedFlags)
		end
		function Library:GetConfig()
			local Config = ""
			for Index, Value in next, self.Flags do
				if
					Index ~= "ConfigConfig_List"
					and Index ~= "ConfigConfig_Load"
					and Index ~= "ConfigConfig_Save"
				then
					local Value2 = Value
					local Final = ""
					if typeof(Value2) == "Color3" then
						local hue, sat, val = Value2:ToHSV()
						Final = ("rgb(%s,%s,%s,%s)"):format(hue, sat, val, 1)
					elseif typeof(Value2) == "table" and Value2.Color and Value2.Transparency then
						local hue, sat, val = Value2.Color:ToHSV()
						Final = ("rgb(%s,%s,%s,%s)"):format(hue, sat, val, Value2.Transparency)
					elseif typeof(Value2) == "table" and Value.Mode then
						local Values = Value.current
						Final = ("key(%s,%s,%s)"):format(Values[1] or "nil", Values[2] or "nil", Value.Mode)
					elseif Value2 ~= nil then
						if typeof(Value2) == "boolean" then
							Value2 = ("bool(%s)"):format(tostring(Value2))
						elseif typeof(Value2) == "table" then
							local New = "table("
							for Index2, Value3 in next, Value2 do
								New = New .. Value3 .. ","
							end
							if New:sub(#New) == "," then
								New = New:sub(0, #New - 1)
							end
							Value2 = New .. ")"
						elseif typeof(Value2) == "string" then
							Value2 = ("string(%s)"):format(Value2)
						elseif typeof(Value2) == "number" then
							Value2 = ("number(%s)"):format(Value2)
						end
						Final = Value2
					end
					Config = Config .. Index .. ": " .. tostring(Final) .. "\n"
				end
			end
			return Config
		end
		function Library:LoadConfig(Config)
			local Table = string.split(Config, "\n")
			local Table2 = {}
			for Index, Value in next, Table do
				local Table3 = string.split(Value, ":")
				if Table3[1] ~= "ConfigConfig_List" and #Table3 >= 2 then
					local Value = Table3[2]:sub(2, #Table3[2])
					if Value:sub(1, 3) == "rgb" then
						local Table4 = string.split(Value:sub(5, #Value - 1), ",")
						Value = Table4
					elseif Value:sub(1, 3) == "key" then
						local Table4 = string.split(Value:sub(5, #Value - 1), ",")
						if Table4[1] == "nil" and Table4[2] == "nil" then
							Table4[1] = nil
							Table4[2] = nil
						end
						Value = Table4
					elseif Value:sub(1, 4) == "bool" then
						local Bool = Value:sub(6, #Value - 1)
						Value = Bool == "true"
					elseif Value:sub(1, 5) == "table" then
						local Table4 = string.split(Value:sub(7, #Value - 1), ",")
						Value = Table4
					elseif Value:sub(1, 6) == "string" then
						local String = Value:sub(8, #Value - 1)
						Value = String
					elseif Value:sub(1, 6) == "number" then
						local Number = tonumber(Value:sub(8, #Value - 1))
						Value = Number
					end
					Table2[Table3[1]] = Value
				end
			end
			for i, v in next, Table2 do
				if Flags[i] then
					if typeof(Flags[i]) == "table" then
						Flags[i]:Set(v)
					else
						Flags[i](v)
					end
				elseif type(i) == "string" and i:sub(1, 10) == "SavedSkin_" then
					Library.Flags[i] = v
					if getgenv().PukHook_ApplySkin then
						pcall(function() getgenv().PukHook_ApplySkin(i:sub(11), v) end)
					end
				end
			end
		end
		function Library:SetOpen(bool)
			if typeof(bool) == 'boolean' then
				Library.Open = bool;
				Library.Holder.Visible = bool;
			end
		end;
		function Library:IsMouseOverFrame(Frame)
			local AbsPos, AbsSize = Frame.AbsolutePosition, Frame.AbsoluteSize;

			if Mouse.X >= AbsPos.X and Mouse.X <= AbsPos.X + AbsSize.X
				and Mouse.Y >= AbsPos.Y and Mouse.Y <= AbsPos.Y + AbsSize.Y then

				return true;
			end;
		end;
		function Library:ChangeAccent(Color)
			Library.Accent = Color

			for obj, theme in next, Library.ThemeObjects do
				if theme:IsA("Frame") or theme:IsA("TextButton") then
					theme.BackgroundColor3 = Color
				elseif theme:IsA("TextLabel") or theme:IsA("TextBox") then
					theme.TextColor3 = Color
				elseif theme:IsA("ImageLabel") or theme:IsA("ImageButton") then
					theme.ImageColor3 = Color
				elseif theme:IsA("ScrollingFrame") then
					theme.ScrollBarImageColor3 = Library.Accent
				end
			end
		end
		function Library:RGBA(r, g, b, alpha)
			local rgb = Color3.fromRGB(r, g, b)
			local mt = table.clone(getrawmetatable(rgb))

			setreadonly(mt, false)
			local old = mt.__index

			mt.__index = newcclosure(function(self, key)
				if key:lower() == "transparency" then
					return alpha
				end

				return old(self, key)
			end)

			setrawmetatable(rgb, mt)

			return rgb
		end
	end;

	do
		function Library:NewPicker(name, default, defaultalpha, parent, count, flag, callback)
			local Icon = Instance.new("TextButton", parent)
			Icon.Name = "Icon"
			Icon.AnchorPoint = Vector2.new(0, 0.5)
			Icon.BackgroundColor3 = default
			Icon.BorderColor3 = Color3.fromRGB(0,0,0)
			Icon.BorderSizePixel = 1
			if count == 1 then
				Icon.Position = UDim2.new(1, - (count * 22),0.5,0)
			else
				Icon.Position = UDim2.new(1, - (count * 22) - (count * 4),0.5,0)
			end
			Icon.Size = UDim2.new(0, 22, 0, 10)
			Icon.Text = ""
			Icon.AutoButtonColor = false

			local IconInline = Instance.new("Frame")
			IconInline.Name = "IconInline"
			IconInline.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			IconInline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			IconInline.BorderSizePixel = 0
			IconInline.BackgroundTransparency = 1
			IconInline.Position = UDim2.new(0, 2, 0, 2)
			IconInline.Size = UDim2.new(1, -4, 1, -4)
			IconInline.Parent = Icon

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.Color = Color3.fromRGB(30, 30, 30)
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Parent = Icon
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8

			local UIStroke6 = Instance.new("UIStroke")
			UIStroke6.Name = "UIStroke"
			UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke6.Color = Color3.fromRGB(30, 30, 30)
			UIStroke6.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke6.Parent = IconInline
			UIStroke6.Thickness = 2
			UIStroke6.Transparency = 0.7
			local ColorOutline = Instance.new("Frame")
			ColorOutline.Name = "ColorOutline"
			ColorOutline.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			ColorOutline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ColorOutline.Position = UDim2.new(0,30,0,-20)
			ColorOutline.Size = UDim2.new(0, 184, 0, 182)
			ColorOutline.Visible = false
			ColorOutline.Parent = Icon

			local ColorInline = Instance.new("Frame")
			ColorInline.Name = "ColorInline"
			ColorInline.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			ColorInline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ColorInline.BorderSizePixel = 0
			ColorInline.Position = UDim2.new(0, 2, 0, 2)
			ColorInline.Size = UDim2.new(1, -4, 1, -4)

			local Accent = Library:NewInstance("Frame", true)
			Accent.Name = "Accent"
			Accent.BackgroundColor3 = Library.Accent
			Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
			Accent.Size = UDim2.new(1, 0, 0, 2)

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = Accent

			Accent.Parent = ColorInline

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Position = UDim2.new(0, 4, 0, 3)
			Title.Size = UDim2.new(1, 0, 0, 16)
			Title.Parent = ColorInline

			local TextButton = Instance.new("Frame")
			TextButton.Name = "TextButton"
			TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
			TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextButton.Position = UDim2.new(0, 6, 0, 22)
			TextButton.Size = UDim2.new(0, 150, 0, 150)

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = TextButton

			local Val = Instance.new("ImageButton")
			Val.Name = "Val"
			Val.Image = "http://www.roblox.com/asset/?id=14684562507"
			Val.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Val.BackgroundTransparency = 1
			Val.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Val.BorderSizePixel = 0
			Val.Size = UDim2.new(1, 0, 1, 0)
			Val.Parent = TextButton
			Val.ZIndex = 100

			local Sat = Instance.new("ImageButton")
			Sat.Name = "Sat"
			Sat.Image = "http://www.roblox.com/asset/?id=14684563800"
			Sat.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Sat.BackgroundTransparency = 1
			Sat.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Sat.BorderSizePixel = 0
			Sat.Size = UDim2.new(1, 0, 1, 0)
			Sat.Parent = TextButton
			Sat.ZIndex = 100

			local Hue = Instance.new("ImageButton")
			Hue.Name = "Hue"
			Hue.Image = "http://www.roblox.com/asset/?id=14684557999"
			Hue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Hue.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Hue.Position = UDim2.new(0, 158, 0, 0)
			Hue.Size = UDim2.new(0, 10, 0, 150)

			local UIStroke1 = Instance.new("UIStroke")
			UIStroke1.Name = "UIStroke"
			UIStroke1.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke1.Thickness = 2
			UIStroke1.Transparency = 0.8
			UIStroke1.Parent = Hue

			local HueSlide = Instance.new("Frame")
			HueSlide.Name = "HueSlide"
			HueSlide.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			HueSlide.BorderColor3 = Color3.fromRGB(0, 0, 0)
			HueSlide.Position = UDim2.new(0, -2, 0, 0)
			HueSlide.Size = UDim2.new(1, 4, 0, 4)
			local H,S,V = default:ToHSV()
			local HueAccent = Instance.new("Frame")
			HueAccent.Name = "HueAccent"
			HueAccent.BackgroundColor3 = Color3.fromHSV(H, 1, 1)
			HueAccent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			HueAccent.BorderSizePixel = 0
			HueAccent.Position = UDim2.new(0, 1, 0, 1)
			HueAccent.Size = UDim2.new(1, -2, 1, -2)
			HueAccent.Parent = HueSlide

			HueSlide.Parent = Hue

			Hue.Parent = TextButton

			local Square = Instance.new("Frame")
			Square.Name = "Square"
			Square.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Square.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Square.Size = UDim2.new(0, 4, 0, 4)
			Square.Parent = TextButton
			Square.ZIndex = 100

			local SquareAccent = Instance.new("Frame")
			SquareAccent.Name = "SquareAccent"
			SquareAccent.BackgroundColor3 = Color3.fromHSV(H, 1, 1)
			SquareAccent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SquareAccent.BorderSizePixel = 0
			SquareAccent.Position = UDim2.new(0, 1, 0, 1)
			SquareAccent.Size = UDim2.new(1, -2, 1, -2)
			SquareAccent.Parent = Square

			TextButton.Parent = ColorInline

			ColorInline.Parent = ColorOutline

			local mouseover = false
			local hue, sat, val = default:ToHSV()
			local hsv = default:ToHSV()
			local alpha = defaultalpha
			local oldcolor = hsv
			local slidingsaturation = false
			local slidinghue = false
			local slidingalpha = false

			local function update()
				local mouse_position = Vector2.new(Mouse.X, Mouse.Y)
				local relative_palette = (mouse_position - TextButton.AbsolutePosition)
				local relative_hue =(mouse_position - Hue.AbsolutePosition)
				if slidingsaturation then
					sat = math.clamp(1 - relative_palette.X / TextButton.AbsoluteSize.X, 0, 1)
					val = math.clamp(1 - relative_palette.Y / TextButton.AbsoluteSize.Y, 0, 1)
				elseif slidinghue then
					hue = math.clamp(relative_hue.Y / Hue.AbsoluteSize.Y, 0, 1)
				end

				hsv = Color3.fromHSV(hue, sat, val)
				TextButton.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
				HueAccent.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
				Icon.BackgroundColor3 = hsv
				SquareAccent.BackgroundColor3 = hsv

				HueSlide.Position = UDim2.new(0,-2,math.clamp(hue, 0.005, 0.990),0)
				Square.Position = UDim2.new(math.clamp(1 - sat, 0.000, 1 - 0.030), 0, math.clamp(1 - val, 0.000, 1 - 0.030), 0)

				if flag then
					Library.Flags[flag] = Library:RGBA(hsv.r * 255, hsv.g * 255, hsv.b * 255, alpha)
				end

				callback(Library:RGBA(hsv.r * 255, hsv.g * 255, hsv.b * 255, alpha))
			end

			local function set(color, a)
				if type(color) == "table" then
					a = color[4]
					color = Color3.fromHSV(color[1], color[2], color[3])
				end
				if type(color) == "string" then
					color = Color3.fromHex(color)
				end

				local oldcolor = hsv
				local oldalpha = alpha

				hue, sat, val = color:ToHSV()
				alpha = a or 1
				hsv = Color3.fromHSV(hue, sat, val)

				if hsv ~= oldcolor then
					Icon.BackgroundColor3 = hsv
					TextButton.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
					HueAccent.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
					SquareAccent.BackgroundColor3 = hsv
					HueSlide.Position = UDim2.new(0,-2,math.clamp(hue, 0.005, 0.990),0)
					Square.Position = UDim2.new(math.clamp(1 - sat, 0.000, 1 - 0.030), 0, math.clamp(1 - val, 0.000, 1 - 0.030), 0)

					if flag then
						Library.Flags[flag] = Library:RGBA(hsv.r * 255, hsv.g * 255, hsv.b * 255, alpha)
					end

					callback(Library:RGBA(hsv.r * 255, hsv.g * 255, hsv.b * 255, alpha))
				end
			end

			Flags[flag] = set

			set(default, defaultalpha)

			Sat.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					slidingsaturation = true
					update()
				end
			end)

			Sat.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					slidingsaturation = false
					update()
				end
			end)

			Hue.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					slidinghue = true
					update()
				end
			end)

			Hue.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					slidinghue = false
					update()
				end
			end)

			Library:Connection(game:GetService("UserInputService").InputChanged, function(input)
				if input.UserInputType == Enum.UserInputType.MouseMovement then

					if slidinghue then
						update()
					end

					if slidingsaturation then
						update()
					end
				end
			end)

			local colorpickertypes = {}

			function colorpickertypes:Set(color, newalpha)
				set(color, newalpha)
			end

			Library:Connection(game:GetService("UserInputService").InputBegan, function(Input)
				if ColorOutline.Visible and Input.UserInputType == Enum.UserInputType.MouseButton1 then
					if not Library:IsMouseOverFrame(ColorOutline) and not Library:IsMouseOverFrame(Icon) then
						ColorOutline.Visible = false
						parent.ZIndex = 1
					end
				end
			end)

			Icon.MouseButton1Down:Connect(function()
				ColorOutline.Visible = true
				parent.ZIndex = 5

				if slidinghue then
					slidinghue = false
				end

				if slidingsaturation then
					slidingsaturation = false
				end

				if slidingalpha then
					slidingalpha = false
				end
			end)

			return colorpickertypes, ColorOutline
		end
	end

	function Library:NewInstance(Inst, Theme)
		local Obj = Instance.new(Inst)
		if Theme then
			table.insert(Library.ThemeObjects, Obj)
			if Obj:IsA("Frame") or Obj:IsA("TextButton") or Obj:IsA("ScrollingFrame") then
				Obj.BackgroundColor3 = Library.Accent;
				if Obj:IsA("ScrollingFrame") then
					Obj.ScrollBarImageColor3 = Library.Accent
				end
			elseif Obj:IsA("TextLabel") or Obj:IsA("TextBox") then
				Obj.TextColor3 = Library.Accent;
			elseif Obj:IsA("ImageLabel") or Obj:IsA("ImageButton") then
				Obj.ImageColor3 = Library.Accent;
			elseif Obj:IsA("UIStroke") then
				Obj.Color = Library.Accent;
			end;
		end;
		return Obj;
	end;

	function Library:updateNotifsPositions(position)
		for i, v in next, Library.Notifs do 
			local Position = Vector2.new(20, 20)
			game:GetService("TweenService"):Create(v.Container, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UDim2.new(0,Position.X,0,Position.Y + (i * 25))}):Play()
		end 
	end

	function Library:Notification(message, duration, color)
		local notification = {Container = nil, Objects = {}}
		local Position = Vector2.new(20, 20)
		local NotifContainer = Instance.new('Frame', Library.ScreenGUI)
		NotifContainer.Name = "NotifContainer"
		NotifContainer.Position = UDim2.new(0,Position.X, 0, Position.Y)
		NotifContainer.AutomaticSize = Enum.AutomaticSize.X
		NotifContainer.Size = UDim2.new(0,120,0,16)
		NotifContainer.BackgroundColor3 = Color3.new(1,1,1)
		NotifContainer.BackgroundTransparency = 1
		NotifContainer.BorderSizePixel = 0
		NotifContainer.BorderColor3 = Color3.new(0,0,0)
		NotifContainer.ZIndex = 99999999
		notification.Container = NotifContainer

		local Notif = Instance.new("Frame")
		Notif.Name = "Notif"
		Notif.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Notif.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Notif.Position = UDim2.new(0, 0, 0, 0)
		Notif.AutomaticSize = Enum.AutomaticSize.X
		Notif.Size = UDim2.new(0,120,0,18)
		Notif.Parent = NotifContainer
		Notif.BackgroundTransparency = 1
		table.insert(notification.Objects, Notif)

		local DisabledGradient = Instance.new("UIGradient")
		DisabledGradient.Name = "DisabledGradient"
		DisabledGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
		})
		DisabledGradient.Rotation = 90
		DisabledGradient.Parent = Notif

		local UIStroke = Instance.new("UIStroke")
		UIStroke.Name = "UIStroke"
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
		UIStroke.Thickness = 2
		UIStroke.Transparency = 1
		UIStroke.Parent = Notif
		table.insert(notification.Objects, UIStroke)

		local Value = Instance.new("TextLabel")
		Value.Name = "Value"
		Value.Font = Enum.Font.Code
		Value.Text = message
		Value.TextColor3 = Color3.fromRGB(255, 255, 255)
		Value.TextSize = Library.FSize
		Value.TextStrokeTransparency = 0
		Value.TextTransparency = 1
		Value.TextXAlignment = Enum.TextXAlignment.Left
		Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Value.BackgroundTransparency = 1
		Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Value.BorderSizePixel = 0
		Value.Position = UDim2.new(0, 6, 0, 0)
		Value.Size = UDim2.new(0,0, 1, 0)
		Value.Parent = Notif
		Value.AutomaticSize = Enum.AutomaticSize.X
		table.insert(notification.Objects, Value)

		local UIPadding = Instance.new("UIPadding")
		UIPadding.Name = "UIPadding"
		UIPadding.PaddingRight = UDim.new(0, 6)
		UIPadding.Parent = Notif

		local Accent = Instance.new("Frame")
		Accent.Name = "Accent"
		Accent.BackgroundColor3 = color ~= nil and color or Library.Accent
		Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
		Accent.Size = UDim2.new(0,2,1,0)
		Accent.BackgroundTransparency = 1
		table.insert(notification.Objects, Accent)

		local UIGradient = Instance.new("UIGradient")
		UIGradient.Name = "UIGradient"
		UIGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
		})
		UIGradient.Rotation = 0
		UIGradient.Parent = Accent

		Accent.Parent = Notif


		function notification:remove()
			table.remove(Library.Notifs, table.find(Library.Notifs, notification))
			Library:updateNotifsPositions(Position)
			task.wait(0.5)
			notification.Container:Destroy()
		end

		task.spawn(function()
			Notif.AnchorPoint = Vector2.new(1,0)
			for i,v in next, notification.Objects do
				if v:IsA("Frame") then
					game:GetService("TweenService"):Create(v, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
				elseif v:IsA("UIStroke") then
					game:GetService("TweenService"):Create(v, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Transparency = 0.8}):Play()
				end
			end
			local Tween1 = game:GetService("TweenService"):Create(Notif, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {AnchorPoint = Vector2.new(0,0)}):Play()
			game:GetService("TweenService"):Create(Value, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
			task.wait(duration)
			game:GetService("TweenService"):Create(Notif, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {AnchorPoint = Vector2.new(1,0)}):Play()
			for i,v in next, notification.Objects do
				if v:IsA("Frame") then
					game:GetService("TweenService"):Create(v, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
				elseif v:IsA("UIStroke") then
					game:GetService("TweenService"):Create(v, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Transparency = 1}):Play()
				end
			end
			game:GetService("TweenService"):Create(Value, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()
		end)

		task.delay(duration, function()
			notification:remove()
		end)

		table.insert(Library.Notifs, notification)
		NotifContainer.Position = UDim2.new(0,Position.X,0,Position.Y + (table.find(Library.Notifs, notification) * 25))
		Library:updateNotifsPositions(Position)

		return notification
	end

	do
		local Pages = Library.Pages;
		local Sections = Library.Sections;
		function Library:Window(Options)
			Options = Options or {}
			local Window = {
				Pages = {};
				Sections = {};
				Elements = {};
				Dragging = { false, UDim2.new(0, 0, 0, 0) };
				Name = Options.Name or "Monlith";
				Bind = Options.Bind;
			};
			if Options.Bind then
				Library.UIKey = Options.Bind
			end
			table.insert(Library.Windows, Window)
			function Window:Tab(params)
				params = params or {}
				local page = self:Page({ Name = params.Name or params.name or "Page" })
				if params.Opened and type(page.Turn) == "function" then
					page:Turn(true)
				end
				return page
			end
			local ScreenGui = Instance.new("ScreenGui", game:GetService("RunService"):IsStudio() and game.Players.LocalPlayer.PlayerGui or game.CoreGui)
			ScreenGui.Name = "ScreenGui"
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			Library.ScreenGUI = ScreenGui
			ScreenGui.DisplayOrder = 100

			local Outline = Instance.new("TextButton")
			Outline.Name = "Outline"
			Outline.AnchorPoint = Vector2.new(0.5, 0.5)
			Outline.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			Outline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Outline.Position = UDim2.new(0.5, 0, 0.5, 0)
			Outline.Size = UDim2.new(0, 500, 0, 600)
			Library.Holder = Outline
			Outline.Text = ""
			Outline.AutoButtonColor = false

			local Inline = Instance.new("Frame")
			Inline.Name = "Inline"
			Inline.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			Inline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Inline.BorderSizePixel = 0
			Inline.Position = UDim2.new(0, 1, 0, 1)
			Inline.Size = UDim2.new(1, -2, 1, -2)

			local HolderOutline = Instance.new("Frame")
			HolderOutline.Name = "HolderOutline"
			HolderOutline.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			HolderOutline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			HolderOutline.Position = UDim2.new(0, 6, 0, 22)
			HolderOutline.Size = UDim2.new(1, -12, 1, -28)

			local HolderInline = Instance.new("Frame")
			HolderInline.Name = "HolderInline"
			HolderInline.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			HolderInline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			HolderInline.BorderSizePixel = 0
			HolderInline.Position = UDim2.new(0, 2, 0, 2)
			HolderInline.Size = UDim2.new(1, -4, 1, -4)

			local Accent = Library:NewInstance("Frame", true)
			Accent.Name = "Accent"
			Accent.BackgroundColor3 = Library.Accent
			Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
			Accent.BorderSizePixel = 0
			Accent.Position = UDim2.new(0, 0, 0, 0)
			Accent.Size = UDim2.new(1, 0, 0, 1)

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = Accent

			Accent.Parent = HolderInline

			local Tabs = Instance.new("Frame")
			Tabs.Name = "Tabs"
			Tabs.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			Tabs.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Tabs.BorderSizePixel = 0
			Tabs.Position = UDim2.new(0, 0, 0, 1)
			Tabs.Size = UDim2.new(1, 0, 0, 34)

			local UIListLayout = Instance.new("UIListLayout")
			UIListLayout.Name = "UIListLayout"
			UIListLayout.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Parent = Tabs

			Tabs.Parent = HolderInline

			HolderInline.Parent = HolderOutline

			HolderOutline.Parent = Inline

			local Accent1 = Library:NewInstance("Frame", true)
			Accent1.Name = "Accent"
			Accent1.BackgroundColor3 = Library.Accent
			Accent1.BorderColor3 = Color3.fromRGB(20, 20, 20)
			Accent1.Size = UDim2.new(1, 0, 0, 1)

			local UIGradient1 = Instance.new("UIGradient")
			UIGradient1.Name = "UIGradient"
			UIGradient1.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient1.Rotation = 90
			UIGradient1.Parent = Accent1

			Accent1.Parent = Inline

			local TopGradient = Instance.new("Frame")
			TopGradient.Name = "TopGradient"
			TopGradient.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TopGradient.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TopGradient.BorderSizePixel = 0
			TopGradient.Position = UDim2.new(0, 0, 0, 3)
			TopGradient.Size = UDim2.new(1, 0, 0, 17)

			local UIGradient2 = Instance.new("UIGradient")
			UIGradient2.Name = "UIGradient"
			UIGradient2.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 50)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 35)),
			})
			UIGradient2.Rotation = 90
			UIGradient2.Parent = TopGradient

			TopGradient.Parent = Inline

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Window.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Position = UDim2.new(0, 4, 0, 3)
			Title.Size = UDim2.new(1, 0, 0, 16)
			Title.Parent = Inline

			Inline.Parent = Outline

			Outline.Parent = ScreenGui

			local FadeThing = Instance.new("Frame")
			FadeThing.Name = "FadeThing"
			FadeThing.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			FadeThing.BackgroundTransparency = 1
			FadeThing.BorderColor3 = Color3.fromRGB(0, 0, 0)
			FadeThing.BorderSizePixel = 0
			FadeThing.Position = UDim2.new(0, 8, 0, 41)
			FadeThing.Size = UDim2.new(1, -16, 1, -49)
			FadeThing.Parent = HolderInline
			FadeThing.Visible = false
			FadeThing.ZIndex = 100

			Window.Elements = {
				TabHolder = Tabs,
				Holder = HolderInline,
				FadeThing = FadeThing
			}

			Library:Connection(Outline.MouseButton1Down, function()
				local Location = Vector2.new(Mouse.X, Mouse.Y)
				Window.Dragging[1] = true
				Window.Dragging[2] = UDim2.new(0, Location.X - Outline.AbsolutePosition.X, 0, Location.Y - Outline.AbsolutePosition.Y)
			end)
			Library:Connection(game:GetService("UserInputService").InputEnded, function(Input)
				if Input.UserInputType == Enum.UserInputType.MouseButton1 and Window.Dragging[1] then
					local Location = Vector2.new(Mouse.X, Mouse.Y)
					Window.Dragging[1] = false
					Window.Dragging[2] = UDim2.new(0, 0, 0, 0)
				end
			end)
			Library:Connection(game:GetService("UserInputService").InputChanged, function(Input)
				local Location = Vector2.new(Mouse.X, Mouse.Y)
				local ActualLocation = nil

				if Window.Dragging[1] then
					local newX = Location.X - Window.Dragging[2].X.Offset + (Outline.Size.X.Offset * Outline.AnchorPoint.X)
					local newY = Location.Y - Window.Dragging[2].Y.Offset + (Outline.Size.Y.Offset * Outline.AnchorPoint.Y)
					local vpSize = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
					newX = math.clamp(newX, Outline.Size.X.Offset * Outline.AnchorPoint.X, vpSize.X - Outline.Size.X.Offset * (1 - Outline.AnchorPoint.X))
					newY = math.clamp(newY, Outline.Size.Y.Offset * Outline.AnchorPoint.Y, vpSize.Y - Outline.Size.Y.Offset * (1 - Outline.AnchorPoint.Y))
					
					Outline.Position = UDim2.new(
						0,
						newX,
						0,
						newY
					)
				end
			end)
			Library:Connection(game:GetService("UserInputService").InputBegan, function(Input)
				if Input.KeyCode == Library.UIKey then
					Library:SetOpen(not Library.Open)
				end
			end)

			function Window:UpdateTabs()
				for Index, Page in next, Window.Pages do
					Page:Turn(Page.Open)
					Page.Elements.PageButton.Size = UDim2.new(1/#Window.Pages,0,1,0)
					Page.Elements.PageFrame.Size = UDim2.new(1,Index == 1 and -1 or Index == #Window.Pages and -1 or -2,1,Page.Open and -2 or -4)
					Page.Elements.PageFrame.Position = UDim2.new(0,Index == 1 and 0 or 1,0,2)
				end
			end

			function Window:SetText(Text)
				if not Text then return end

				Title.Text = tostring(Text)
			end

			function Window:KeyList()
				local NKeyList = {Keybinds = {}};
				Library.KeyList = NKeyList;
				local KeyList = Instance.new("Frame")
				KeyList.Name = "KeyList"
				KeyList.AnchorPoint = Vector2.new(0, 0.5)
				KeyList.AutomaticSize = Enum.AutomaticSize.XY
				KeyList.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				KeyList.BorderColor3 = Color3.fromRGB(0, 0, 0)
				KeyList.Position = UDim2.new(0, 20, 0.5, 0)
				KeyList.Size = UDim2.new(0, 0, 0, 18)
				KeyList.Parent = ScreenGui
				KeyList.Visible = false

				local DisabledGradient = Instance.new("UIGradient")
				DisabledGradient.Name = "DisabledGradient"
				DisabledGradient.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
				})
				DisabledGradient.Rotation = 90
				DisabledGradient.Parent = KeyList

				local UIStroke = Instance.new("UIStroke")
				UIStroke.Name = "UIStroke"
				UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
				UIStroke.Thickness = 2
				UIStroke.Transparency = 0.8
				UIStroke.Parent = KeyList

				local Value = Instance.new("TextLabel")
				Value.Name = "Value"
				Value.Font = Enum.Font.Code
				Value.Text = "Keybinds"
				Value.TextColor3 = Color3.fromRGB(255, 255, 255)
				Value.TextSize = Library.FSize
				Value.TextStrokeTransparency = 0
				Value.TextXAlignment = Enum.TextXAlignment.Left
				Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Value.BackgroundTransparency = 1
				Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Value.BorderSizePixel = 0
				Value.Position = UDim2.new(0, 4, 0, 0)
				Value.Size = UDim2.new(0, 100, 0, 20)
				Value.Parent = KeyList

				local UIPadding = Instance.new("UIPadding")
				UIPadding.Name = "UIPadding"
				UIPadding.PaddingRight = UDim.new(0, 6)
				UIPadding.Parent = KeyList

				local Accent = Library:NewInstance("Frame", true)
				Accent.Name = "Accent"
				Accent.BackgroundColor3 = Library.Accent
				Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
				Accent.Size = UDim2.new(1, 6, 0, 2)

				local UIGradient = Instance.new("UIGradient")
				UIGradient.Name = "UIGradient"
				UIGradient.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
				})
				UIGradient.Rotation = 90
				UIGradient.Parent = Accent

				Accent.Parent = KeyList

				local Content = Instance.new("Frame")
				Content.Name = "Content"
				Content.AutomaticSize = Enum.AutomaticSize.XY
				Content.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Content.BackgroundTransparency = 1
				Content.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Content.BorderSizePixel = 0
				Content.Position = UDim2.new(0, 10, 0, 20)

				local UIPadding1 = Instance.new("UIPadding")
				UIPadding1.Name = "UIPadding"
				UIPadding1.PaddingBottom = UDim.new(0, 5)
				UIPadding1.PaddingRight = UDim.new(0, 5)
				UIPadding1.Parent = Content

				local UIListLayout = Instance.new("UIListLayout")
				UIListLayout.Name = "UIListLayout"
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout.Parent = Content

				Content.Parent = KeyList

				function NKeyList:SetVisible(State)
					KeyList.Visible = State;
				end;
				function NKeyList:NewKey(Name,Page)
					local KeyValue = {}
					local NewKey = Instance.new("TextLabel")
					NewKey.Name = "NewKey"
					NewKey.Font = Enum.Font.Code
					NewKey.Text = Page .. ": " .. Name
					NewKey.TextColor3 = Color3.fromRGB(255, 255, 255)
					NewKey.TextSize = Library.FSize
					NewKey.TextStrokeTransparency = 0
					NewKey.TextXAlignment = Enum.TextXAlignment.Left
					NewKey.AutomaticSize = Enum.AutomaticSize.XY
					NewKey.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					NewKey.BackgroundTransparency = 1
					NewKey.BorderColor3 = Color3.fromRGB(0, 0, 0)
					NewKey.BorderSizePixel = 0
					NewKey.Position = UDim2.new(0, 4, 0, 0)
					NewKey.Size = UDim2.new(0, 100, 0, 20)
					NewKey.Parent = Content
					NewKey.Visible = false
					function KeyValue:SetVisible(State)
						NewKey.Visible = State;
					end;
					return KeyValue
				end;
				return NKeyList
			end
			Window:KeyList()

			function Window:UpdateTitle(str)
				Title.Text = str
			end

			return setmetatable(Window, Library)
		end;
		function Library:Page(Properties)
			if not Properties then
				Properties = {}
			end
			local Page = {
				Name = Properties.Name or "Page",
				Window = self,
				Open = false,
				Sections = {},
				Elements = {},
			}
			local NewPage = Instance.new("TextButton")
			NewPage.Name = "NewPage"
			NewPage.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			NewPage.TextColor3 = Color3.fromRGB(0, 0, 0)
			NewPage.TextSize = 14
			NewPage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewPage.BackgroundTransparency = 1
			NewPage.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewPage.BorderSizePixel = 0
			NewPage.Size = UDim2.new(0.2, 0, 1, 0)
			NewPage.Parent = Page.Window.Elements.TabHolder

			local Frame = Instance.new("Frame")
			Frame.Name = "Frame"
			Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BorderSizePixel = 0
			Frame.Position = UDim2.new(0, 1, 0, 2)
			Frame.Size = UDim2.new(1, -2, 1, -4)

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 50)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 35)),
			})
			UIGradient.Enabled = false
			UIGradient.Rotation = 90
			UIGradient.Parent = Frame

			local TextLabel = Instance.new("TextLabel")
			TextLabel.Name = "TextLabel"
			TextLabel.Font = Enum.Font.Code
			TextLabel.Text = Page.Name
			TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel.TextSize = Library.FSize
			TextLabel.TextStrokeTransparency = 0
			TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel.BackgroundTransparency = 1
			TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel.BorderSizePixel = 0
			TextLabel.Position = UDim2.new(0, 0, 0, -1)
			TextLabel.Size = UDim2.new(1, 0, 0, 32)
			TextLabel.Parent = Frame

			Frame.Parent = NewPage

			local RealPage = Instance.new("Frame")
			RealPage.Name = "RealPage"
			RealPage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			RealPage.BackgroundTransparency = 1
			RealPage.BorderColor3 = Color3.fromRGB(0, 0, 0)
			RealPage.BorderSizePixel = 0
			RealPage.Position = UDim2.new(0, 8, 0, 41)
			RealPage.Size = UDim2.new(1, -16, 1, -49)
			RealPage.Parent = Page.Window.Elements.Holder
			RealPage.Visible = false

			local Left = Instance.new("Frame")
			Left.Name = "Left"
			Left.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Left.BackgroundTransparency = 1
			Left.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Left.BorderSizePixel = 0
			Left.Size = UDim2.new(0.5, -6, 1, 0)
			Left.ZIndex = 2

			local UIListLayout = Instance.new("UIListLayout")
			UIListLayout.Name = "UIListLayout"
			UIListLayout.Padding = UDim.new(0, 10)
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Parent = Left

			Left.Parent = RealPage

			local Right = Instance.new("Frame")
			Right.Name = "Right"
			Right.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Right.BackgroundTransparency = 1
			Right.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Right.BorderSizePixel = 0
			Right.Position = UDim2.new(0.5, 6, 0, 0)
			Right.Size = UDim2.new(0.5, -6, 1, 0)

			local UIListLayout1 = Instance.new("UIListLayout")
			UIListLayout1.Name = "UIListLayout"
			UIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout1.Parent = Right
			UIListLayout1.Padding = UDim.new(0, 10)

			Right.Parent = RealPage

			function Page:Turn(bool)
				if not Library.Cooldown then
					Page.Open = bool
					UIGradient.Enabled = Page.Open and true or false
					Frame.BackgroundColor3 = Page.Open and Color3.new(1,1,1) or Color3.fromRGB(30,30,30)
					task.spawn(function()
						Page.Window.Elements.FadeThing.Visible = true
						TweenService:Create(Page.Window.Elements.FadeThing, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
						task.wait(0.1)
						RealPage.Visible = Page.Open
						TweenService:Create(Page.Window.Elements.FadeThing, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
						task.wait(0.1)
						Page.Window.Elements.FadeThing.Visible = false
					end)
					for Index, Page in next, Page.Window.Pages do
						Page.Elements.PageFrame.Size = UDim2.new(1,Index == 1 and -1 or Index == #Page.Window.Pages and -1 or -2,1,Page.Open and -2 or -4)
						Page.Elements.PageFrame.Position = UDim2.new(0,Index == 1 and 0 or 1,0,2)
					end
				end
			end
			Library:Connection(NewPage.MouseButton1Down, function()
				if not Page.Open then
					Page:Turn(true)
					for _, Pages in next, Page.Window.Pages do
						if Pages.Open and Pages ~= Page then
							Pages:Turn(false)
						end
					end
				end
			end)

			Page.Elements = {
				Left = Left,
				Right = Right,
				RealPage = RealPage,
				PageButton = NewPage,
				PageFrame = Frame,
			}

			if #Page.Window.Pages == 0 then
				Page:Turn(true)
			end
			Page.Window.Pages[#Page.Window.Pages + 1] = Page
			Page.Window:UpdateTabs()
			return setmetatable(Page, Library.Pages)
		end
		function Pages:Section(Properties)
			if not Properties then
				Properties = {}
			end
			local Section = {
				Name = Properties.Name or "Section",
				Page = self,
				Side = (Properties.side or Properties.Side or "left"):lower(),
				AutoSize = (Properties.AutoSize or Properties.autosize or false),
				Size = (Properties.Size or Properties.size or 100),
				Zindex = (Properties.Zindex or Properties.zindex or 1),
				Elements = {},
				Content = {},
				Sections = {},
			}
			local SectionOutline = Instance.new("Frame")
			SectionOutline.Name = "SectionOutline"
			SectionOutline.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			SectionOutline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionOutline.Size = UDim2.new(1, 0, 0, Section.Size)
			SectionOutline.AutomaticSize = Section.AutoSize and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
			SectionOutline.ZIndex = Section.Zindex
			SectionOutline.Parent = Section.Side == "left" and Section.Page.Elements.Left or Section.Side == "right" and Section.Page.Elements.Right

			local SectionInline = Instance.new("Frame")
			SectionInline.Name = "SectionInline"
			SectionInline.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			SectionInline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionInline.BorderSizePixel = 0
			SectionInline.Position = UDim2.new(0, 1, 0, 1)
			SectionInline.Size = UDim2.new(1, -2, 1, -2)

			local Accent = Library:NewInstance("Frame", true)
			Accent.Name = "Accent"
			Accent.BackgroundColor3 = Library.Accent
			Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
			Accent.BorderSizePixel = 0
			Accent.Position = UDim2.new(0, 0, 0, 0)
			Accent.Size = UDim2.new(1, 0, 0, 1)

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = Accent

			local BlackLine = Instance.new("Frame")
			BlackLine.Name = "BlackLine"
			BlackLine.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			BlackLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
			BlackLine.BorderSizePixel = 0
			BlackLine.Position = UDim2.new(0, 0, 1, 0)
			BlackLine.Size = UDim2.new(1, 0, 0, 2)
			BlackLine.Parent = Accent

			Accent.Parent = SectionInline

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Section.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Position = UDim2.new(0, 4, 0, 3)
			Title.Size = UDim2.new(1, 0, 0, 16)
			Title.Parent = SectionInline

			local SectionContent = Instance.new("Frame")
			SectionContent.Name = "SectionContent"
			SectionContent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SectionContent.BackgroundTransparency = 1
			SectionContent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionContent.BorderSizePixel = 0
			SectionContent.Position = UDim2.new(0, 10, 0, 24)
			SectionContent.Size = UDim2.new(1, -20, 1, -30)

			local UIPadding = Instance.new("UIPadding")
			UIPadding.Name = "UIPadding"
			UIPadding.PaddingBottom = UDim.new(0, 12)
			UIPadding.Parent = SectionContent

			local UIListLayout = Instance.new("UIListLayout")
			UIListLayout.Name = "UIListLayout"
			UIListLayout.Padding = UDim.new(0, 10)
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Parent = SectionContent

			SectionContent.Parent = SectionInline

			SectionInline.Parent = SectionOutline

			Section.Elements = {
				SectionContent = SectionContent;
			}

			Section.Page.Sections[#Section.Page.Sections + 1] = Section
			return setmetatable(Section, Library.Sections)
		end
		function Pages:MultiSection(Properties)
			if not Properties then
				Properties = {}
			end
			local Section = {
				Sections = (Properties.sections or Properties.Sections or {}),
				Page = self,
				Side = (Properties.side or Properties.Side or "left"):lower(),
				Size = (Properties.Size or Properties.size or 100),
				Zindex = (Properties.Zindex or Properties.zindex or 1),
				Elements = {},
				Content = {},
				ActualSections = {};
			}
			local SectionOutline = Instance.new("Frame")
			SectionOutline.Name = "SectionOutline"
			SectionOutline.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			SectionOutline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionOutline.Parent = Section.Side == "left" and Section.Page.Elements.Left or Section.Side == "right" and Section.Page.Elements.Right
			SectionOutline.Size = UDim2.new(1, 0, 0, Section.Size)
			SectionOutline.ZIndex = Section.Zindex


			local SectionInline = Instance.new("Frame")
			SectionInline.Name = "SectionInline"
			SectionInline.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			SectionInline.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionInline.BorderSizePixel = 0
			SectionInline.Position = UDim2.new(0, 1, 0, 1)
			SectionInline.Size = UDim2.new(1, -2, 1, -2)

			local Accent = Library:NewInstance("Frame", true)
			Accent.Name = "Accent"
			Accent.BackgroundColor3 = Library.Accent
			Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
			Accent.BorderSizePixel = 0
			Accent.Position = UDim2.new(0, 0, 0, 0)
			Accent.Size = UDim2.new(1, 0, 0, 1)

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = Accent

			local BlackLine = Instance.new("Frame")
			BlackLine.Name = "BlackLine"
			BlackLine.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			BlackLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
			BlackLine.BorderSizePixel = 0
			BlackLine.Position = UDim2.new(0, 0, 1, 0)
			BlackLine.Size = UDim2.new(1, 0, 0, 2)
			BlackLine.Parent = Accent

			Accent.Parent = SectionInline

			local Tabs = Instance.new("Frame")
			Tabs.Name = "Tabs"
			Tabs.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			Tabs.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Tabs.BorderSizePixel = 0
			Tabs.Position = UDim2.new(0, 0, 0, 1)
			Tabs.Size = UDim2.new(1, 0, 0, 20)

			local UIListLayout1 = Instance.new("UIListLayout")
			UIListLayout1.Name = "UIListLayout"
			UIListLayout1.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout1.Parent = Tabs

			Tabs.Parent = SectionInline

			SectionInline.Parent = SectionOutline

			local FadeThing = Instance.new("Frame")
			FadeThing.Name = "FadeThing"
			FadeThing.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			FadeThing.BackgroundTransparency = 1
			FadeThing.BorderColor3 = Color3.fromRGB(0, 0, 0)
			FadeThing.BorderSizePixel = 0
			FadeThing.Position = UDim2.new(0, 10, 0, 29)
			FadeThing.Size = UDim2.new(1, -20, 1, -35)
			FadeThing.Parent = SectionInline
			FadeThing.Visible = false
			FadeThing.ZIndex = 100

			Section.Elements = {
				Top = Tabs;
			}
			local SectionShit = Section.Sections;
			local SectionShit2 = Section;
			local SectionButtons = {};


			for I, V in next, SectionShit do
				local MultiSection = {
					Window = self.Window,
					Page = self,
					Open = false,
					Content = {},
					NoUpdate = true,
					ContentAxis = 0;
					Elements = {};
				};

				local NewPage = Instance.new("TextButton")
				NewPage.Name = "NewPage"
				NewPage.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
				NewPage.TextColor3 = Color3.fromRGB(0, 0, 0)
				NewPage.TextSize = 14
				NewPage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				NewPage.BackgroundTransparency = 1
				NewPage.BorderColor3 = Color3.fromRGB(0, 0, 0)
				NewPage.BorderSizePixel = 0
				NewPage.Size = UDim2.new(0.2, 0, 1, 0)
				NewPage.Parent = Tabs

				local Frame = Instance.new("Frame")
				Frame.Name = "Frame"
				Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
				Frame.BorderColor3 = Color3.fromRGB(20,20,20)
				Frame.BorderSizePixel = 0
				Frame.Position = UDim2.new(0, 0, 0, 2)
				Frame.Size = UDim2.new(1, 0,1, -2)

				local UIGradient = Instance.new("UIGradient")
				UIGradient.Name = "UIGradient"
				UIGradient.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 50)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 35)),
				})
				UIGradient.Enabled = false
				UIGradient.Rotation = 90
				UIGradient.Parent = Frame

				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "TextLabel"
				TextLabel.Font = Enum.Font.Code
				TextLabel.Text = V
				TextLabel.TextColor3 = Color3.fromRGB(145,145,145)
				TextLabel.TextSize = Library.FSize
				TextLabel.TextStrokeTransparency = 0
				TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel.BackgroundTransparency = 1
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Position = UDim2.new(0, 0, 0, -1)
				TextLabel.Size = UDim2.new(1, 0, 0, 18)
				TextLabel.Parent = Frame

				Frame.Parent = NewPage

				local SectionContent = Instance.new("Frame")
				SectionContent.Name = "SectionContent"
				SectionContent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				SectionContent.BackgroundTransparency = 1
				SectionContent.BorderColor3 = Color3.fromRGB(0, 0, 0)
				SectionContent.BorderSizePixel = 0
				SectionContent.Position = UDim2.new(0, 10, 0, 29)
				SectionContent.Size = UDim2.new(1, -20, 1, -35)
				SectionContent.Visible = false

				local UIListLayout = Instance.new("UIListLayout")
				UIListLayout.Name = "UIListLayout"
				UIListLayout.Padding = UDim.new(0, 11)
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout.Parent = SectionContent

				local UIPadding = Instance.new("UIPadding")
				UIPadding.Name = "UIPadding"
				UIPadding.PaddingBottom = UDim.new(0, 12)
				UIPadding.Parent = SectionContent

				SectionContent.Parent = SectionInline

				table.insert(SectionButtons, NewPage)


				for Index, RSection in next, SectionButtons do
					RSection.Size = UDim2.new(1 / #SectionButtons, 0, 1, 0)
				end;

				function MultiSection:Turn(bool)
					MultiSection.Open = bool
					UIGradient.Enabled = MultiSection.Open and true or false
					Frame.BackgroundColor3 = MultiSection.Open and Color3.new(1,1,1) or Color3.fromRGB(30,30,30)
					TextLabel.TextColor3 = MultiSection.Open and Color3.new(1,1,1) or Color3.fromRGB(145,145,145)
					Frame.BorderSizePixel = MultiSection.Open and 0 or 1
					task.spawn(function()
						FadeThing.Visible = true
						TweenService:Create(FadeThing, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
						task.wait(0.1)
						SectionContent.Visible = MultiSection.Open
						TweenService:Create(FadeThing, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
						task.wait(0.1)
						FadeThing.Visible = false
					end)
					for Index, V in next, Section.ActualSections do
						if #Section.ActualSections == 3 or #Section.ActualSections == 4 then
							V.Elements.PageFrame.Size = UDim2.new(1,Index == 1 and -1 or Index == #Section.ActualSections and -1 or 0,1,V.Open and -2 or -3)
							V.Elements.PageFrame.Position = UDim2.new(0,Index == #Section.ActualSections and 1 or 0,0,2)
						else
							V.Elements.PageFrame.Size = UDim2.new(1,Index == 1 and -1 or 0,1,V.Open and -2 or -3)
							V.Elements.PageFrame.Position = UDim2.new(0,0,0,2)
						end
					end
				end;

				Library:Connection(NewPage.MouseButton1Down, function()
					if not MultiSection.Open then
						MultiSection:Turn(true)
						for index, other_page in next, SectionShit2.ActualSections do
							if other_page.Open and other_page ~= MultiSection then
								other_page:Turn(false)
							end
						end
					end
				end)

				if #SectionShit == 0 then
					MultiSection:Turn(true);
				end;

				MultiSection.Elements = {
					PageFrame = Frame;
					SectionContent = SectionContent;
				};

				SectionShit2.ActualSections[#SectionShit2.ActualSections + 1] = setmetatable(MultiSection, Library.Sections)
			end;

			Section.Page.Sections[#Section.Page.Sections + 1] = Section;
			Section.ActualSections[1]:Turn(true)
			return table.unpack(Section.ActualSections)
		end
		function Sections:Toggle(Properties)
			if not Properties then
				Properties = {}
			end
			local Toggle = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Risk = Properties.Risk or false,
				Name = Properties.Name or "Toggle",
				State = (
					Properties.state
						or Properties.State
						or Properties.def
						or Properties.Def
						or Properties.default
						or Properties.Default
						or false
				),
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
				Toggled = false,
				Colorpickers = 0,
			}
			local NewToggle = Instance.new("TextButton")
			NewToggle.Name = "NewToggle"
			NewToggle.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			NewToggle.Text = ""
			NewToggle.TextColor3 = Color3.fromRGB(0, 0, 0)
			NewToggle.TextSize = 14
			NewToggle.AutoButtonColor = false
			NewToggle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewToggle.BackgroundTransparency = 1
			NewToggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewToggle.BorderSizePixel = 0
			NewToggle.Size = UDim2.new(1, 0, 0, 8)
			NewToggle.Parent = Toggle.Section.Elements.SectionContent

			local ToggleFrame = Instance.new("Frame")
			ToggleFrame.Name = "ToggleFrame"
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleFrame.Size = UDim2.new(0, 8, 0, 8)

			local DisabledGradient = Instance.new("UIGradient")
			DisabledGradient.Name = "DisabledGradient"
			DisabledGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient.Rotation = 90
			DisabledGradient.Parent = ToggleFrame

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = ToggleFrame

			local ToggleAccent = Library:NewInstance("Frame", true)
			ToggleAccent.Name = "ToggleAccent"
			ToggleAccent.BackgroundColor3 = Library.Accent
			ToggleAccent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleAccent.BorderSizePixel = 0
			ToggleAccent.Size = UDim2.new(1, 0, 1, 0)
			ToggleAccent.Visible = false

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = ToggleAccent

			ToggleAccent.Parent = ToggleFrame

			ToggleFrame.Parent = NewToggle

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Toggle.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Position = UDim2.new(0, 14, 0, 0)
			Title.Size = UDim2.new(1, 0, 1, 0)
			Title.Parent = NewToggle

			local function SetState()
				Toggle.Toggled = not Toggle.Toggled
				ToggleAccent.Visible = Toggle.Toggled
				Library.Flags[Toggle.Flag] = Toggle.Toggled
				Toggle.Callback(Toggle.Toggled)
			end
			Library:Connection(NewToggle.MouseButton1Down, SetState)

			function Toggle:Colorpicker(Properties)
				local Properties = Properties or {}
				local Colorpicker = {
					Name = (Properties.Name or Properties.name) or Toggle.Name,
					State = (
						Properties.state
							or Properties.State
							or Properties.def
							or Properties.Def
							or Properties.default
							or Properties.Default
							or Color3.fromRGB(255, 0, 0)
					),
					Alpha = (
						Properties.alpha
							or Properties.Alpha
							or Properties.transparency
							or Properties.Transparency
							or 1
					),
					Callback = (
						Properties.callback
							or Properties.Callback
							or Properties.callBack
							or Properties.CallBack
							or function() end
					),
					Flag = (
						Properties.flag
							or Properties.Flag
							or Properties.pointer
							or Properties.Pointer
							or Library.NextFlag()
					),
				}
				Toggle.Colorpickers = Toggle.Colorpickers + 1
				local colorpickertypes = Library:NewPicker(
					Colorpicker.Name,
					Colorpicker.State,
					Colorpicker.Alpha,
					NewToggle,
					Toggle.Colorpickers,
					Colorpicker.Flag,
					Colorpicker.Callback
				)

				function Colorpicker:Set(color)
					colorpickertypes:Set(color)
				end

				return Colorpicker
			end

			function Toggle:Keybind(Properties)
				local Properties = Properties or {}
				local Keybind = {
					Section = self,
					Page = self.Page,
					Name = Properties.name or Properties.Name or "Keybind",
					State = (
						Properties.state
							or Properties.State
							or Properties.def
							or Properties.Def
							or Properties.default
							or Properties.Default
							or nil
					),
					Mode = (Properties.mode or Properties.Mode or "Toggle"),
					UseKey = (Properties.UseKey or false),
					Ignore = (Properties.ignore or Properties.Ignore or false),
					Callback = (
						Properties.callback
							or Properties.Callback
							or Properties.callBack
							or Properties.CallBack
							or function() end
					),
					Flag = (
						Properties.flag
							or Properties.Flag
							or Properties.pointer
							or Properties.Pointer
							or Library.NextFlag()
					),
					Binding = nil,
				}
				local Key
				local State = false
				local ModeBox = Instance.new("Frame")
				local Hold = Instance.new("TextButton")
				local Toggle = Instance.new("TextButton")
				local Always = Instance.new("TextButton")
				local ListValue;
				if not Keybind.Ignore then
					ListValue = Library.KeyList:NewKey(Keybind.Name, Keybind.Page.Name)
				end
				local KeyFrame = Instance.new("TextButton")
				KeyFrame.Name = "KeyFrame"
				KeyFrame.AnchorPoint = Vector2.new(0, 0.5)
				KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
				KeyFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				KeyFrame.Position = UDim2.new(1, -40, 0.5, 0)
				KeyFrame.Size = UDim2.new(0, 40, 0, 12)
				KeyFrame.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
				KeyFrame.Text = ""
				KeyFrame.TextColor3 = Color3.fromRGB(0, 0, 0)
				KeyFrame.TextSize = 14
				KeyFrame.AutoButtonColor = false

				local UIStroke = Instance.new("UIStroke")
				UIStroke.Name = "UIStroke"
				UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
				UIStroke.Thickness = 2
				UIStroke.Transparency = 0.8
				UIStroke.Parent = KeyFrame

				local Value = Instance.new("TextLabel")
				Value.Name = "Value"
				Value.Font = Enum.Font.Code
				Value.Text = "..."
				Value.TextColor3 = Color3.fromRGB(255, 255, 255)
				Value.TextSize = Library.FSize
				Value.TextStrokeTransparency = 0
				Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Value.BackgroundTransparency = 1
				Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Value.BorderSizePixel = 0
				Value.Size = UDim2.new(1, 0, 1, 0)
				Value.Parent = KeyFrame

				KeyFrame.Parent = NewToggle

				ModeBox.Name = "ModeBox"
				ModeBox.Parent = KeyFrame
				ModeBox.AnchorPoint = Vector2.new(0,0.5)
				ModeBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
				ModeBox.BorderColor3 = Color3.fromRGB(0,0,0)
				ModeBox.BorderSizePixel = 1
				ModeBox.Size = UDim2.new(0, 55, 0, 60)
				ModeBox.Position = UDim2.new(0,48,0.5,0)
				ModeBox.Visible = false
				ModeBox.ZIndex = 2

				local UIStroke1 = Instance.new("UIStroke")
				UIStroke1.Name = "UIStroke"
				UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UIStroke1.LineJoinMode = Enum.LineJoinMode.Miter
				UIStroke1.Thickness = 2
				UIStroke1.Transparency = 0.8
				UIStroke1.Parent = ModeBox

				Hold.Name = "Hold"
				Hold.Parent = ModeBox
				Hold.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Hold.BackgroundTransparency = 1.000
				Hold.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Hold.BorderSizePixel = 0
				Hold.Size = UDim2.new(1, 0, 0.333000004, 0)
				Hold.ZIndex = 2
				Hold.Font = Enum.Font.Code
				Hold.Text = "Hold"
				Hold.TextColor3 = Keybind.Mode == "Hold" and Color3.fromRGB(255,255,255) or Color3.fromRGB(145,145,145)
				Hold.TextSize = Library.FSize
				Hold.TextStrokeTransparency = 0

				Toggle.Name = "Toggle"
				Toggle.Parent = ModeBox
				Toggle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Toggle.BackgroundTransparency = 1.000
				Toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Toggle.BorderSizePixel = 0
				Toggle.Position = UDim2.new(0, 0, 0.333000004, 0)
				Toggle.Size = UDim2.new(1, 0, 0.333000004, 0)
				Toggle.ZIndex = 2
				Toggle.Font = Enum.Font.Code
				Toggle.Text = "Toggle"
				Toggle.TextColor3 = Keybind.Mode == "Toggle" and Color3.fromRGB(255,255,255) or Color3.fromRGB(145,145,145)
				Toggle.TextSize = Library.FSize
				Toggle.TextStrokeTransparency = 0

				Always.Name = "Always"
				Always.Parent = ModeBox
				Always.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Always.BackgroundTransparency = 1.000
				Always.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Always.BorderSizePixel = 0
				Always.Position = UDim2.new(0, 0, 0.666999996, 0)
				Always.Size = UDim2.new(1, 0, 0.333000004, 0)
				Always.ZIndex = 2
				Always.Font = Enum.Font.Code
				Always.Text = "Always"
				Always.TextColor3 = Keybind.Mode == "Always" and Color3.fromRGB(255,255,255) or Color3.fromRGB(145,145,145)
				Always.TextSize = Library.FSize
				Always.TextStrokeTransparency = 0

				local function set(newkey)
					if string.find(tostring(newkey), "Enum") then
						if c then
							c:Disconnect()
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = false
							end
							Keybind.Callback(false)
						end
						if tostring(newkey):find("Enum.KeyCode.") then
							newkey = Enum.KeyCode[tostring(newkey):gsub("Enum.KeyCode.", "")]
						elseif tostring(newkey):find("Enum.UserInputType.") then
							newkey = Enum.UserInputType[tostring(newkey):gsub("Enum.UserInputType.", "")]
						end
						if newkey == Enum.KeyCode.Backspace then
							Key = nil
							if Keybind.UseKey then
								if Keybind.Flag then
									Library.Flags[Keybind.Flag] = Key
								end
								Keybind.Callback(Key)
							end
							local text = "None"

							Value.Text = text
						elseif newkey ~= nil then
							Key = newkey
							if Keybind.UseKey then
								if Keybind.Flag then
									Library.Flags[Keybind.Flag] = Key
								end
								Keybind.Callback(Key)
							end
							local text = (Library.Keys[newkey] or tostring(newkey):gsub("Enum.KeyCode.", ""))

							Value.Text = text
						end

						Library.Flags[Keybind.Flag .. "_KEY"] = newkey
					elseif table.find({ "Always", "Toggle", "Hold" }, newkey) then
						if not Keybind.UseKey then
							Library.Flags[Keybind.Flag .. "_KEY STATE"] = newkey
							Keybind.Mode = newkey
							if Keybind.Mode == "Always" then
								State = true
								if Keybind.Flag then
									Library.Flags[Keybind.Flag] = State
								end
								Keybind.Callback(true)
								if not Keybind.Ignore then
									ListValue:SetVisible(true)
								end
							elseif Keybind.Mode == 'Hold' then
								State = false
								if Keybind.Flag then
									Library.Flags[Keybind.Flag] = State
								end
								Keybind.Callback(false)
								if not Keybind.Ignore then
									ListValue:SetVisible(false)
								end
							end
						end
					else
						State = newkey
						if Keybind.Flag then
							Library.Flags[Keybind.Flag] = newkey
						end
						Keybind.Callback(newkey)
					end
				end
				set(Keybind.State)
				set(Keybind.Mode)
				KeyFrame.MouseButton1Click:Connect(function()
					if not Keybind.Binding then

						Value.Text = "..."

						Keybind.Binding = Library:Connection(
							game:GetService("UserInputService").InputBegan,
							function(input, gpe)
								if gpe then return end
								set(
									input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode
										or input.UserInputType
								)
								Library:Disconnect(Keybind.Binding)
								task.wait()
								Keybind.Binding = nil
							end
						)
					end
				end)
				Library:Connection(game:GetService("UserInputService").InputBegan, function(inp,gpe)
					if gpe then return end
					if (inp.KeyCode == Key or inp.UserInputType == Key) and not Keybind.Binding and not Keybind.UseKey then
						if Keybind.Mode == "Hold" then
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = true
							end
							Keybind.Active = true
							Keybind.State = true
							c = Library:Connection(game:GetService("RunService").RenderStepped, function()
								if Keybind.Callback then
									Keybind.Callback(true)
								end
							end)
							if not Keybind.Ignore then
								ListValue:SetVisible(true)
							end
						elseif Keybind.Mode == "Toggle" then
							State = not State
							Keybind.Active = State
							Keybind.State = State
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = State
							end
							Keybind.Callback(State)
							if not Keybind.Ignore then
								ListValue:SetVisible(State)
							end
						end
					end
				end)
				Library:Connection(game:GetService("UserInputService").InputEnded, function(inp, gpu)
					if gpu then return end
					if Keybind.Mode == "Hold" and not Keybind.UseKey then
						if Key ~= "" or Key ~= nil then
							if inp.KeyCode == Key or inp.UserInputType == Key then
								if c then
									c:Disconnect()
									Keybind.Active = false
									Keybind.State = false
									if Keybind.Flag then
										Library.Flags[Keybind.Flag] = false
									end
									if Keybind.Callback then
										Keybind.Callback(false)
									end
									if not Keybind.Ignore then
										ListValue:SetVisible(false)
									end
								end
							end
						end
					end
				end)
				Library:Connection(KeyFrame.MouseButton2Down, function()
					ModeBox.Visible = true
					NewToggle.ZIndex = 5
				end)
				Library:Connection(Hold.MouseButton1Down, function()
					set("Hold")
					Hold.TextColor3 = Color3.fromRGB(255,255,255)
					Toggle.TextColor3 = Color3.fromRGB(145,145,145)
					Always.TextColor3 = Color3.fromRGB(145,145,145)
					ModeBox.Visible = false
					NewToggle.ZIndex = 1
				end)
				Library:Connection(Toggle.MouseButton1Down, function()
					set("Toggle")
					Hold.TextColor3 = Color3.fromRGB(145,145,145)
					Toggle.TextColor3 = Color3.fromRGB(255,255,255)
					Always.TextColor3 = Color3.fromRGB(145,145,145)
					ModeBox.Visible = false
					NewToggle.ZIndex = 1
				end)
				Library:Connection(Always.MouseButton1Down, function()
					set("Always")
					Hold.TextColor3 = Color3.fromRGB(145,145,145)
					Toggle.TextColor3 = Color3.fromRGB(145,145,145)
					Always.TextColor3 = Color3.fromRGB(255,255,255)
					ModeBox.Visible = false
					NewToggle.ZIndex = 1
				end)
				Library:Connection(game:GetService("UserInputService").InputBegan, function(Input, gpe)
					if gpe then return end
					if ModeBox.Visible and (Input.UserInputType == Enum.UserInputType.MouseButton1) then
						if not Library:IsMouseOverFrame(ModeBox) then
							ModeBox.Visible = false
							NewToggle.ZIndex = 1
						end
					end
				end)
				Library.Flags[Keybind.Flag .. "_KEY"] = Keybind.State
				Library.Flags[Keybind.Flag .. "_KEY STATE"] = Keybind.Mode
				Flags[Keybind.Flag] = set
				Flags[Keybind.Flag .. "_KEY"] = set
				Flags[Keybind.Flag .. "_KEY STATE"] = set
				function Keybind:Set(key)
					set(key)
				end

				return Keybind
			end

			function Toggle.Set(bool)
				bool = type(bool) == "boolean" and bool or false
				if Toggle.Toggled ~= bool then
					SetState()
				end
			end
			Toggle.Set(Toggle.State)
			Library.Flags[Toggle.Flag] = Toggle.State
			Flags[Toggle.Flag] = Toggle.Set

			return Toggle
		end
		function Sections:Slider(Properties)
			if not Properties then
				Properties = {}
			end
			local Slider = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Name = Properties.Name or nil,
				Min = (Properties.min or Properties.Min or Properties.minimum or Properties.Minimum or 0),
				State = (
					Properties.state
						or Properties.State
						or Properties.def
						or Properties.Def
						or Properties.default
						or Properties.Default
						or 10
				),
				Max = (Properties.max or Properties.Max or Properties.maximum or Properties.Maximum or 100),
				Sub = (
					Properties.suffix
						or Properties.Suffix
						or Properties.ending
						or Properties.Ending
						or Properties.prefix
						or Properties.Prefix
						or Properties.measurement
						or Properties.Measurement
						or ""
				),
				Decimals = (Properties.decimals or Properties.Decimals or 1),
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
				Disabled = (Properties.Disabled or Properties.disable or nil),
			}
			local TextValue = ("[value]" .. Slider.Sub)
			local NewSlider = Instance.new("Frame")
			NewSlider.Name = "NewSlider"
			NewSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewSlider.BackgroundTransparency = 1
			NewSlider.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewSlider.BorderSizePixel = 0
			NewSlider.Size = UDim2.new(1, 0, 0, 20)
			NewSlider.Parent = Slider.Section.Elements.SectionContent

			local ToggleFrame = Instance.new("TextButton")
			ToggleFrame.Name = "ToggleFrame"
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleFrame.Position = UDim2.new(0, 0, 1, -7)
			ToggleFrame.Size = UDim2.new(1, 0, 0, 7)
			ToggleFrame.Text = ""
			ToggleFrame.AutoButtonColor = false

			local DisabledGradient = Instance.new("UIGradient")
			DisabledGradient.Name = "DisabledGradient"
			DisabledGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient.Rotation = 90
			DisabledGradient.Parent = ToggleFrame

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = ToggleFrame

			local ToggleAccent = Library:NewInstance("TextButton", true)
			ToggleAccent.Name = "ToggleAccent"
			ToggleAccent.BackgroundColor3 = Library.Accent
			ToggleAccent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleAccent.BorderSizePixel = 0
			ToggleAccent.Size = UDim2.new(0, 0, 1, 0)
			ToggleAccent.Text = ""
			ToggleAccent.AutoButtonColor = false

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = ToggleAccent

			ToggleAccent.Parent = ToggleFrame

			local Value = Instance.new("TextLabel")
			Value.Name = "Value"
			Value.Font = Enum.Font.Code
			Value.Text = "0"
			Value.TextColor3 = Color3.fromRGB(255, 255, 255)
			Value.TextSize = Library.FSize
			Value.TextStrokeTransparency = 0
			Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Value.BackgroundTransparency = 1
			Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Value.BorderSizePixel = 0
			Value.Size = UDim2.new(1, 0, 1, 0)
			Value.Position = UDim2.new(0,0,0,-1)
			Value.Parent = ToggleFrame

			ToggleFrame.Parent = NewSlider

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Slider.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Size = UDim2.new(1, 0, 0, 8)
			Title.Parent = NewSlider

			local Sliding = false
			local Val = Slider.State
			local function Set(value)
				if type(value) ~= "number" then return end
				value = math.clamp(Library:Round(value, Slider.Decimals), Slider.Min, Slider.Max)

				local sizeX = ((value - Slider.Min) / (Slider.Max - Slider.Min))
				ToggleAccent.Size = UDim2.new(sizeX, 0, 1, 0)
				if Slider.Disabled and value == Slider.Min then
					Value.Text = Slider.Disabled
				else
					Value.Text = TextValue:gsub("%[value%]", string.format("%.14g", value))
				end
				Val = value

				Library.Flags[Slider.Flag] = value
				Slider.Callback(value)
			end				
			local function ISlide(input)
				local sizeX = (input.Position.X - ToggleFrame.AbsolutePosition.X) / ToggleFrame.AbsoluteSize.X
				local value = ((Slider.Max - Slider.Min) * sizeX) + Slider.Min
				Set(value)
			end
			Library:Connection(ToggleFrame.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					Sliding = true
					ISlide(input)
				end
			end)
			Library:Connection(ToggleFrame.InputEnded, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					Sliding = false
				end
			end)
			Library:Connection(ToggleAccent.InputBegan, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					Sliding = true
					ISlide(input)
				end
			end)
			Library:Connection(ToggleAccent.InputEnded, function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					Sliding = false
				end
			end)
			Library:Connection(game:GetService("UserInputService").InputChanged, function(input)
				if input.UserInputType == Enum.UserInputType.MouseMovement then
					if Sliding then
						ISlide(input)
					end
				end
			end)
			function Slider:Set(Value)
				Set(Value)
			end
			function Slider:SetVisible(State)
				NewSlider.Visible = State
			end
			Flags[Slider.Flag] = Set
			Library.Flags[Slider.Flag] = Slider.State
			Set(Slider.State)

			return Slider
		end
		function Sections:Dropdown(Properties)
			return self:List(Properties)
		end
		function Sections:List(Properties)
			local Properties = Properties or {};
			local Dropdown = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Open = false,
				Name = Properties.Name or Properties.name or nil,
				Options = (Properties.options or Properties.Options or Properties.values or Properties.Values or {
					"1",
					"2",
					"3",
				}),
				Max = (Properties.Max or Properties.max or nil),
				ScrollMax = (Properties.ScrollingMax or Properties.scrollingmax or nil),
				State = (
					Properties.state
						or Properties.State
						or Properties.def
						or Properties.Def
						or Properties.default
						or Properties.Default
						or nil
				),
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
				OptionInsts = {},
			}
			local NewList = Instance.new("Frame")
			NewList.Name = "NewList"
			NewList.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewList.BackgroundTransparency = 1
			NewList.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewList.BorderSizePixel = 0
			NewList.Size = UDim2.new(1, 0, 0, 31)
			NewList.Parent = Dropdown.Section.Elements.SectionContent

			local ToggleFrame = Instance.new("TextButton")
			ToggleFrame.Name = "ToggleFrame"
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleFrame.Position = UDim2.new(0, 0, 1, -18)
			ToggleFrame.Size = UDim2.new(1, 0, 0, 18)
			ToggleFrame.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			ToggleFrame.Text = ""
			ToggleFrame.TextColor3 = Color3.fromRGB(0, 0, 0)
			ToggleFrame.TextSize = Library.FSize
			ToggleFrame.AutoButtonColor = false

			local DisabledGradient = Instance.new("UIGradient")
			DisabledGradient.Name = "DisabledGradient"
			DisabledGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient.Rotation = 90
			DisabledGradient.Parent = ToggleFrame

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = ToggleFrame

			local Value = Instance.new("TextLabel")
			Value.Name = "Value"
			Value.Font = Enum.Font.Code
			Value.Text = "0"
			Value.TextColor3 = Color3.fromRGB(255, 255, 255)
			Value.TextSize = Library.FSize
			Value.TextStrokeTransparency = 0
			Value.TextXAlignment = Enum.TextXAlignment.Left
			Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Value.BackgroundTransparency = 1
			Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Value.BorderSizePixel = 0
			Value.Position = UDim2.new(0, 4, 0, 0)
			Value.Size = UDim2.new(1, -8, 1, 0)
			Value.TextTruncate = Enum.TextTruncate.AtEnd
			Value.ClipsDescendants = true
			Value.Parent = ToggleFrame

			local ContentOutline = Instance.new("ScrollingFrame")
			ContentOutline.Name = "ContentOutline"
			ContentOutline.AutomaticCanvasSize = Enum.AutomaticSize.Y
			ContentOutline.BottomImage = "rbxassetid://7783554086"
			ContentOutline.CanvasSize = UDim2.new()
			ContentOutline.MidImage = "rbxassetid://7783554086"
			ContentOutline.ScrollBarImageColor3 = Color3.fromRGB(30, 30, 30)
			ContentOutline.ScrollBarThickness = 6
			ContentOutline.TopImage = "rbxassetid://7783554086"
			ContentOutline.Active = false
			ContentOutline.AutomaticSize = Enum.AutomaticSize.Y
			ContentOutline.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
			ContentOutline.BorderColor3 = Color3.fromRGB(20, 20, 20)
			ContentOutline.Position = UDim2.new(0, 0, 1, 0)
			ContentOutline.Size = UDim2.new(1, 0, 0, 0)
			ContentOutline.Visible = false
			ContentOutline.ZIndex = 100

			local UIListLayout = Instance.new("UIListLayout")
			UIListLayout.Name = "UIListLayout"
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Parent = ContentOutline

			local UIPadding = Instance.new("UIPadding")
			UIPadding.Name = "UIPadding"
			UIPadding.PaddingBottom = UDim.new(0, 3)
			UIPadding.Parent = ContentOutline

			local UIStroke1 = Instance.new("UIStroke")
			UIStroke1.Name = "UIStroke"
			UIStroke1.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke1.Thickness = 2
			UIStroke1.Transparency = 0.8
			UIStroke1.Parent = ContentOutline

			ContentOutline.Parent = ToggleFrame

			ToggleFrame.Parent = NewList

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Dropdown.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Size = UDim2.new(1, 0, 0, 8)
			Title.Parent = NewList

			Library:Connection(ToggleFrame.MouseButton1Down, function()
				ContentOutline.Visible = not ContentOutline.Visible
				if ContentOutline.Visible then
					NewList.ZIndex = 50
					ContentOutline.ZIndex = 100
					if Dropdown.Section.Elements.SectionContent then
						Dropdown.Section.Elements.SectionContent.ZIndex = 50
					end
				else
					NewList.ZIndex = 1
					if Dropdown.Section.Elements.SectionContent then
						Dropdown.Section.Elements.SectionContent.ZIndex = 1
					end
				end
			end)
			Library:Connection(game:GetService("UserInputService").InputBegan, function(Input)
				if ContentOutline.Visible and Input.UserInputType == Enum.UserInputType.MouseButton1 then
					if not Library:IsMouseOverFrame(ContentOutline) and not Library:IsMouseOverFrame(ToggleFrame) then
						ContentOutline.Visible = false
						NewList.ZIndex = 1
						if Dropdown.Section.Elements.SectionContent then
							Dropdown.Section.Elements.SectionContent.ZIndex = 1
						end
					end
				end
			end)
			local chosen = Dropdown.Max and {} or nil
			local Count = 0
			local function handleoptionclick(option, button, text, accent)
				button.MouseButton1Down:Connect(function()
					local displayLimit = Dropdown.DisplayLimit or 3
			
					if Dropdown.Max then
						if table.find(chosen, option) then
							table.remove(chosen, table.find(chosen, option))
			
							local textchosen = {}
							local cutobject = false
			
							for _, opt in next, chosen do
								table.insert(textchosen, opt)
							end
			
							if #textchosen > displayLimit then
								cutobject = true
								textchosen = {unpack(textchosen, 1, displayLimit)}
							end
			
							Value.Text = #chosen == 0 and "" or table.concat(textchosen, ", ") .. (cutobject and ", . . ." or "")
							text.Visible = false
			
							Library.Flags[Dropdown.Flag] = chosen
							Dropdown.Callback(chosen)
						else
							if #chosen == Dropdown.Max then
								Dropdown.OptionInsts[chosen[1]].text.Visible = false
								table.remove(chosen, 1)
							end
			
							table.insert(chosen, option)
			
							local textchosen = {}
							local cutobject = false
			
							for _, opt in next, chosen do
								table.insert(textchosen, opt)
							end
			
							if #textchosen > displayLimit then
								cutobject = true
								textchosen = {unpack(textchosen, 1, displayLimit)}
							end
			
							Value.Text = #chosen == 0 and "" or table.concat(textchosen, ", ") .. (cutobject and ", . . ." or "")
							text.Visible = true
			
							Library.Flags[Dropdown.Flag] = chosen
							Dropdown.Callback(chosen)
						end
					else
						for opt, tbl in next, Dropdown.OptionInsts do
							if opt ~= option then
								tbl.text.Visible = false
							end
						end
						chosen = option
						Value.Text = option
						text.Visible = true
						ContentOutline.Visible = false
						NewList.ZIndex = 1
						Library.Flags[Dropdown.Flag] = option
						Dropdown.Callback(option)
					end
				end)
			end

			local function updateValueText()
				local textchosen = {}
				local cutobject = false
			
				for _, opt in next, chosen do
					table.insert(textchosen, opt)
				end
			
				local fullText = table.concat(textchosen, ", ")
				if Value.TextFits then
					Value.Text = #chosen == 0 and "" or fullText
				else
					local displayLimit = Dropdown.DisplayLimit or 3
					local truncatedText = table.concat(textchosen, ", ", 1, displayLimit) .. ", . . ."
					Value.Text = truncatedText
				end
			end
			
			
			local function createoptions(tbl)
				for _, option in next, tbl do
					Dropdown.OptionInsts[option] = {}
					local OptButton = Instance.new("TextButton")
					OptButton.Name = "OptButton"
					OptButton.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
					OptButton.Text = ""
					OptButton.TextColor3 = Color3.fromRGB(0, 0, 0)
					OptButton.TextSize = Library.FSize
					OptButton.AutoButtonColor = false
					OptButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					OptButton.BackgroundTransparency = 1
					OptButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
					OptButton.BorderSizePixel = 0
					OptButton.Size = UDim2.new(1, 0, 0, 20)

					local Disabled = Instance.new("TextLabel")
					Disabled.Name = "Disabled"
					Disabled.Font = Enum.Font.Code
					Disabled.Text = option
					Disabled.TextColor3 = Color3.fromRGB(255, 255, 255)
					Disabled.TextSize = Library.FSize
					Disabled.TextStrokeTransparency = 0
					Disabled.TextXAlignment = Enum.TextXAlignment.Left
					Disabled.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					Disabled.BackgroundTransparency = 1
					Disabled.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Disabled.BorderSizePixel = 0
					Disabled.Position = UDim2.new(0, 4, 0, 0)
					Disabled.Size = UDim2.new(1, 0, 1, 0)
					Disabled.Parent = OptButton

					local Enabled = Library:NewInstance("TextLabel", true)
					Enabled.Name = "Enabled"
					Enabled.Font = Enum.Font.Code
					Enabled.Text = option
					Enabled.TextColor3 = Library.Accent
					Enabled.TextSize = Library.FSize
					Enabled.TextStrokeTransparency = 0
					Enabled.TextXAlignment = Enum.TextXAlignment.Left
					Enabled.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					Enabled.BackgroundTransparency = 1
					Enabled.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Enabled.BorderSizePixel = 0
					Enabled.Position = UDim2.new(0, 4, 0, 0)
					Enabled.Size = UDim2.new(1, 0, 1, 0)
					Enabled.Parent = OptButton
					Enabled.Visible = false

					OptButton.Parent = ContentOutline

					Dropdown.OptionInsts[option].text = Enabled
					Dropdown.OptionInsts[option].button = OptButton

					Count = Count + 1

					if Dropdown.ScrollMax then
						ContentOutline.AutomaticSize = Enum.AutomaticSize.None
						if Count < Dropdown.ScrollMax then
						else
							ContentOutline.Size = UDim2.new(1,0, 0, 20*Dropdown.ScrollMax)
						end
					else
						ContentOutline.AutomaticSize = Enum.AutomaticSize.Y
					end

					handleoptionclick(option, OptButton, Enabled)
				end
			end
			createoptions(Dropdown.Options)
			local set
			set = function(option)
				if Dropdown.Max then
					table.clear(chosen)
					option = type(option) == "table" and option or {}

					for opt, tbl in next, Dropdown.OptionInsts do
						if not table.find(option, opt) then
							tbl.text.Visible = false
						end
					end

					for i, opt in next, option do
						if table.find(Dropdown.Options, opt) and #chosen < Dropdown.Max then
							table.insert(chosen, opt)
							Dropdown.OptionInsts[opt].text.Visible = true
						end
					end

					local textchosen = {}
					local cutobject = false

					for _, opt in next, chosen do
						table.insert(textchosen, opt)
					end

					updateValueText()

					Library.Flags[Dropdown.Flag] = chosen
					Dropdown.Callback(chosen)
				end
			end
			function Dropdown:Set(option)
				if Dropdown.Max then
					set(option)
				else
					for opt, tbl in next, Dropdown.OptionInsts do
						if opt ~= option then
							tbl.text.Visible = false
						end
					end
					if table.find(Dropdown.Options, option) then
						chosen = option
						Dropdown.OptionInsts[option].text.Visible = true
						Value.Text = option
						Library.Flags[Dropdown.Flag] = chosen
						Dropdown.Callback(chosen)
					else
						chosen = nil
						Value.Text = "None"
						Library.Flags[Dropdown.Flag] = chosen
						Dropdown.Callback(chosen)
					end
				end
			end
			function Dropdown:Refresh(tbl)
    Dropdown.Options = tbl or {}

    for _, opt in next, Dropdown.OptionInsts do
        coroutine.wrap(function()
            opt.button:Destroy()
        end)()
    end
    table.clear(Dropdown.OptionInsts)

    createoptions(Dropdown.Options)
				if Dropdown.Max then
					table.clear(chosen)
				else
					chosen = nil
				end

				Library.Flags[Dropdown.Flag] = chosen
				Dropdown.Callback(chosen)
			end

			if Dropdown.Max then
				Flags[Dropdown.Flag] = set
			else
				Flags[Dropdown.Flag] = Dropdown
			end
			Dropdown:Set(Dropdown.State)
			return Dropdown
		end
		function Sections:Keybind(Properties)
			local Properties = Properties or {}
			local Keybind = {
				Section = self,
				Page = self.Page,
				Name = Properties.name or Properties.Name or "Keybind",
				Active = false,
				State = (
					Properties.state
						or Properties.State
						or Properties.def
						or Properties.Def
						or Properties.default
						or Properties.Default
						or nil
				),
				Mode = (Properties.mode or Properties.Mode or "Toggle"),
				UseKey = (Properties.UseKey or false),
				Ignore = (Properties.ignore or Properties.Ignore or false),
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
				Binding = nil,
			}
			local Key
			local State = false
			local ModeBox = Instance.new("Frame")
			local Hold = Instance.new("TextButton")
			local Toggle = Instance.new("TextButton")
			local Always = Instance.new("TextButton")
			local ListValue;
			if not Keybind.Ignore then
				ListValue = Library.KeyList:NewKey(Keybind.Name, Keybind.Page.Name)
			end
			local NewKey = Instance.new("Frame")
			NewKey.Name = "NewKey"
			NewKey.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewKey.BackgroundTransparency = 1
			NewKey.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewKey.BorderSizePixel = 0
			NewKey.Size = UDim2.new(1, 0, 0, 8)
			NewKey.Parent = Keybind.Section.Elements.SectionContent

			local KeyFrame = Instance.new("TextButton")
			KeyFrame.Name = "KeyFrame"
			KeyFrame.AnchorPoint = Vector2.new(0, 0.5)
			KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			KeyFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			KeyFrame.Position = UDim2.new(1, -40, 0.5, 0)
			KeyFrame.Size = UDim2.new(0, 40, 0, 12)
			KeyFrame.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			KeyFrame.Text = ""
			KeyFrame.TextColor3 = Color3.fromRGB(0, 0, 0)
			KeyFrame.TextSize = 14
			KeyFrame.AutoButtonColor = false

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = KeyFrame

			local Value = Instance.new("TextLabel")
			Value.Name = "Value"
			Value.Font = Enum.Font.Code
			Value.Text = "..."
			Value.TextColor3 = Color3.fromRGB(255, 255, 255)
			Value.TextSize = Library.FSize
			Value.TextStrokeTransparency = 0
			Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Value.BackgroundTransparency = 1
			Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Value.BorderSizePixel = 0
			Value.Size = UDim2.new(1, 0, 1, 0)
			Value.Parent = KeyFrame

			KeyFrame.Parent = NewKey

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Keybind.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Size = UDim2.new(1, 0, 1, 0)
			Title.Parent = NewKey

			ModeBox.Name = "ModeBox"
			ModeBox.Parent = KeyFrame
			ModeBox.AnchorPoint = Vector2.new(0,0.5)
			ModeBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			ModeBox.BorderColor3 = Color3.fromRGB(0,0,0)
			ModeBox.BorderSizePixel = 1
			ModeBox.Size = UDim2.new(0, 55, 0, 60)
			ModeBox.Position = UDim2.new(0,48,0.5,0)
			ModeBox.Visible = false
			ModeBox.ZIndex = 2

			local UIStroke1 = Instance.new("UIStroke")
			UIStroke1.Name = "UIStroke"
			UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke1.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke1.Thickness = 2
			UIStroke1.Transparency = 0.8
			UIStroke1.Parent = ModeBox

			Hold.Name = "Hold"
			Hold.Parent = ModeBox
			Hold.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Hold.BackgroundTransparency = 1.000
			Hold.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Hold.BorderSizePixel = 0
			Hold.Size = UDim2.new(1, 0, 0.333000004, 0)
			Hold.ZIndex = 2
			Hold.Font = Enum.Font.Code
			Hold.Text = "Hold"
			Hold.TextColor3 = Keybind.Mode == "Hold" and Color3.fromRGB(255,255,255) or Color3.fromRGB(145,145,145)
			Hold.TextSize = Library.FSize
			Hold.TextStrokeTransparency = 0

			Toggle.Name = "Toggle"
			Toggle.Parent = ModeBox
			Toggle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Toggle.BackgroundTransparency = 1.000
			Toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Toggle.BorderSizePixel = 0
			Toggle.Position = UDim2.new(0, 0, 0.333000004, 0)
			Toggle.Size = UDim2.new(1, 0, 0.333000004, 0)
			Toggle.ZIndex = 2
			Toggle.Font = Enum.Font.Code
			Toggle.Text = "Toggle"
			Toggle.TextColor3 = Keybind.Mode == "Toggle" and Color3.fromRGB(255,255,255) or Color3.fromRGB(145,145,145)
			Toggle.TextSize = Library.FSize
			Toggle.TextStrokeTransparency = 0

			Always.Name = "Always"
			Always.Parent = ModeBox
			Always.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Always.BackgroundTransparency = 1.000
			Always.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Always.BorderSizePixel = 0
			Always.Position = UDim2.new(0, 0, 0.666999996, 0)
			Always.Size = UDim2.new(1, 0, 0.333000004, 0)
			Always.ZIndex = 2
			Always.Font = Enum.Font.Code
			Always.Text = "Always"
			Always.TextColor3 = Keybind.Mode == "Always" and Color3.fromRGB(255,255,255) or Color3.fromRGB(145,145,145)
			Always.TextSize = Library.FSize
			Always.TextStrokeTransparency = 0

			local function set(newkey)
				if string.find(tostring(newkey), "Enum") then
					if c then
						c:Disconnect()
						if Keybind.Flag then
							Library.Flags[Keybind.Flag] = false
						end
						Keybind.Callback(false)
					end
					if tostring(newkey):find("Enum.KeyCode.") then
						newkey = Enum.KeyCode[tostring(newkey):gsub("Enum.KeyCode.", "")]
					elseif tostring(newkey):find("Enum.UserInputType.") then
						newkey = Enum.UserInputType[tostring(newkey):gsub("Enum.UserInputType.", "")]
					end
					if newkey == Enum.KeyCode.Backspace then
						Key = nil
						if Keybind.UseKey then
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = Key
							end
							Keybind.Callback(Key)
						end
						local text = "None"

						Value.Text = text
					elseif newkey ~= nil then
						Key = newkey
						if Keybind.UseKey then
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = Key
							end
							Keybind.Callback(Key)
						end
						local text = (Library.Keys[newkey] or tostring(newkey):gsub("Enum.KeyCode.", ""))

						Value.Text = text
					end

					Library.Flags[Keybind.Flag .. "_KEY"] = newkey
				elseif table.find({ "Always", "Toggle", "Hold" }, newkey) then
					if not Keybind.UseKey then
						Library.Flags[Keybind.Flag .. "_KEY STATE"] = newkey
						Keybind.Mode = newkey
						if Keybind.Mode == "Always" then
							State = true
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = State
							end
							Keybind.Callback(true)
							if not Keybind.Ignore then
								ListValue:SetVisible(true)
							end
						elseif Keybind.Mode == "Hold" then
							State = false
							if Keybind.Flag then
								Library.Flags[Keybind.Flag] = State
							end
							Keybind.Callback(false)
							if not Keybind.Ignore then
								ListValue:SetVisible(false)
							end
						end
					end
				else
					State = newkey
					if Keybind.Flag then
						Library.Flags[Keybind.Flag] = newkey
					end
					Keybind.Callback(newkey)
				end
			end
			set(Keybind.State)
			set(Keybind.Mode)
			KeyFrame.MouseButton1Click:Connect(function()
				if not Keybind.Binding then

					Value.Text = "..."

					Keybind.Binding = Library:Connection(
						game:GetService("UserInputService").InputBegan,
						function(input, gpe)
							if gpe then return end

							set(
								input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode
									or input.UserInputType
							)
							Library:Disconnect(Keybind.Binding)
							task.wait()
							Keybind.Binding = nil
						end
					)
				end
			end)
			Library:Connection(game:GetService("UserInputService").InputBegan, function(inp,gpe)
				if gpe then return end
				if (inp.KeyCode == Key or inp.UserInputType == Key) and not Keybind.Binding and not Keybind.UseKey then
					if Keybind.Mode == "Hold" then
						if Keybind.Flag then
							Library.Flags[Keybind.Flag] = true
						end
						c = Library:Connection(game:GetService("RunService").RenderStepped, function()
							if Keybind.Callback then
								Keybind.Callback(true)
							end
						end)
						if not Keybind.Ignore then
							ListValue:SetVisible(true)
						end
					elseif Keybind.Mode == "Toggle" then
						State = not State
						if Keybind.Flag then
							Library.Flags[Keybind.Flag] = State
						end
						Keybind.Callback(State)
						if not Keybind.Ignore then
							ListValue:SetVisible(State)
						end
					end
				end
			end)
			Library:Connection(game:GetService("UserInputService").InputEnded, function(inp, gpe)
				if gpe then return end
				if Keybind.Mode == "Hold" and not Keybind.UseKey then
					if Key ~= "" or Key ~= nil then
						if inp.KeyCode == Key or inp.UserInputType == Key then
							if c then
								c:Disconnect()
								Keybind.Active = false
								if Keybind.Flag then
									Library.Flags[Keybind.Flag] = false
								end
								if Keybind.Callback then
									Keybind.Callback(false)
								end
								if not Keybind.Ignore then
									ListValue:SetVisible(false)
								end
							end
						end
					end
				end
			end)
			Library:Connection(KeyFrame.MouseButton2Down, function()
				ModeBox.Visible = true
				NewKey.ZIndex = 5
			end)
			Library:Connection(Hold.MouseButton1Down, function()
				set("Hold")
				Hold.TextColor3 = Color3.fromRGB(255,255,255)
				Toggle.TextColor3 = Color3.fromRGB(145,145,145)
				Always.TextColor3 = Color3.fromRGB(145,145,145)
				ModeBox.Visible = false
				NewKey.ZIndex = 1
			end)
			Library:Connection(Toggle.MouseButton1Down, function()
				set("Toggle")
				Hold.TextColor3 = Color3.fromRGB(145,145,145)
				Toggle.TextColor3 = Color3.fromRGB(255,255,255)
				Always.TextColor3 = Color3.fromRGB(145,145,145)
				ModeBox.Visible = false
				NewKey.ZIndex = 1
			end)
			Library:Connection(Always.MouseButton1Down, function()
				set("Always")
				Hold.TextColor3 = Color3.fromRGB(145,145,145)
				Toggle.TextColor3 = Color3.fromRGB(145,145,145)
				Always.TextColor3 = Color3.fromRGB(255,255,255)
				ModeBox.Visible = false
				NewKey.ZIndex = 1
			end)
			Library:Connection(game:GetService("UserInputService").InputBegan, function(Input, gpe)
				if gpe then return end
				if ModeBox.Visible and (Input.UserInputType == Enum.UserInputType.MouseButton1) then
					if not Library:IsMouseOverFrame(ModeBox) then
						ModeBox.Visible = false
						NewKey.ZIndex = 1
					end
				end
			end)
			Library.Flags[Keybind.Flag .. "_KEY"] = Keybind.State
			Library.Flags[Keybind.Flag .. "_KEY STATE"] = Keybind.Mode
			Flags[Keybind.Flag] = set
			Flags[Keybind.Flag .. "_KEY"] = set
			Flags[Keybind.Flag .. "_KEY STATE"] = set
			function Keybind:Set(key)
				set(key)
			end

			return Keybind
		end
		function Sections:Colorpicker(Properties)
			local Properties = Properties or {}
			local Colorpicker = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Name = (Properties.Name or "Colorpicker"),
				State = (
					Properties.state
						or Properties.State
						or Properties.def
						or Properties.Def
						or Properties.default
						or Properties.Default
						or Color3.fromRGB(255, 0, 0)
				),
				Alpha = (
					Properties.alpha
						or Properties.Alpha
						or Properties.transparency
						or Properties.Transparency
						or 1
				),
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
				Colorpickers = 0,
			}
			local NewKey = Instance.new("Frame")
			NewKey.Name = "NewKey"
			NewKey.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewKey.BackgroundTransparency = 1
			NewKey.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewKey.BorderSizePixel = 0
			NewKey.Size = UDim2.new(1, 0, 0, 8)
			NewKey.Parent = Colorpicker.Section.Elements.SectionContent

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Colorpicker.Name
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Size = UDim2.new(1, 0, 1, 0)
			Title.Parent = NewKey

			Colorpicker.Colorpickers = Colorpicker.Colorpickers + 1
			local colorpickertypes = Library:NewPicker(
				Colorpicker.Name,
				Colorpicker.State,
				Colorpicker.Alpha,
				NewKey,
				Colorpicker.Colorpickers,
				Colorpicker.Flag,
				Colorpicker.Callback
			)

			function Colorpicker:Set(color)
				colorpickertypes:Set(color, false, true)
			end

			function Colorpicker:Colorpicker(Properties)
				local Properties = Properties or {}
				local NewColorpicker = {
					Name = (Properties.Name or "Colorpicker"),
					State = (
						Properties.state
							or Properties.State
							or Properties.def
							or Properties.Def
							or Properties.default
							or Properties.Default
							or Color3.fromRGB(255, 0, 0)
					),
					Alpha = (
						Properties.alpha
							or Properties.Alpha
							or Properties.transparency
							or Properties.Transparency
							or 1
					),
					Callback = (
						Properties.callback
							or Properties.Callback
							or Properties.callBack
							or Properties.CallBack
							or function() end
					),
					Flag = (
						Properties.flag
							or Properties.Flag
							or Properties.pointer
							or Properties.Pointer
							or Library.NextFlag()
					),
				}
				Colorpicker.Colorpickers = Colorpicker.Colorpickers + 1
				local Newcolorpickertypes = Library:NewPicker(
					NewColorpicker.Name,
					NewColorpicker.State,
					NewColorpicker.Alpha,
					NewKey,
					Colorpicker.Colorpickers,
					NewColorpicker.Flag,
					NewColorpicker.Callback
				)

				function NewColorpicker:Set(color)
					Newcolorpickertypes:Set(color)
				end

				return NewColorpicker
			end

			return Colorpicker
		end
		function Sections:Textbox(Properties)
			local Properties = Properties or {}
			local Textbox = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Name = (Properties.Name or Properties.name or nil),
				Placeholder = (
					Properties.placeholder
						or Properties.Placeholder
						or Properties.holder
						or Properties.Holder
						or ""
				),
				State = (
					Properties.state
						or Properties.State
						or Properties.def
						or Properties.Def
						or Properties.default
						or Properties.Default
						or ""
				),
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
			}
			local NewBox = Instance.new("TextButton")
			NewBox.Name = "NewBox"
			NewBox.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			NewBox.Text = ""
			NewBox.TextColor3 = Color3.fromRGB(0, 0, 0)
			NewBox.TextSize = 14
			NewBox.AutoButtonColor = false
			NewBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewBox.BackgroundTransparency = 1
			NewBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewBox.BorderSizePixel = 0
			NewBox.Size = UDim2.new(1, 0, 0, Textbox.Name ~= nil and 31 or 18)
			NewBox.Parent = Textbox.Section.Elements.SectionContent

			local ToggleFrame = Instance.new("Frame")
			ToggleFrame.Name = "ToggleFrame"
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleFrame.Position = UDim2.new(0, 0, 1, -18)
			ToggleFrame.Size = UDim2.new(1, 0, 0, 18)

			local DisabledGradient = Instance.new("UIGradient")
			DisabledGradient.Name = "DisabledGradient"
			DisabledGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient.Rotation = 90
			DisabledGradient.Parent = ToggleFrame

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = ToggleFrame

			local Value = Instance.new("TextBox")
			Value.Name = "Value"
			Value.Font = Enum.Font.Code
			Value.Text = Textbox.State
			Value.TextColor3 = Color3.fromRGB(255, 255, 255)
			Value.TextSize = Library.FSize
			Value.TextStrokeTransparency = 0
			Value.TextXAlignment = Enum.TextXAlignment.Left
			Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Value.BackgroundTransparency = 1
			Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Value.BorderSizePixel = 0
			Value.Position = UDim2.new(0, 4, 0, 0)
			Value.Size = UDim2.new(1, -4, 1, 0)
			Value.Parent = ToggleFrame
			Value.ClearTextOnFocus = false

			ToggleFrame.Parent = NewBox

			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			Title.Font = Enum.Font.Code
			Title.Text = Textbox.Name ~= nil and Textbox.Name or ""
			Title.TextColor3 = Color3.fromRGB(255, 255, 255)
			Title.TextSize = Library.FSize
			Title.TextStrokeTransparency = 0
			Title.TextXAlignment = Enum.TextXAlignment.Left
			Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Title.BackgroundTransparency = 1
			Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Title.BorderSizePixel = 0
			Title.Size = UDim2.new(1, 0, 0, 8)
			Title.Parent = NewBox
			Title.Visible = Textbox.Name ~= nil and true or false

			Value.Focused:Connect(function()
				Value.TextColor3 = Library.Accent
			end)
			Value.FocusLost:Connect(function()
				Value.TextColor3 = Color3.new(1,1,1)
				Textbox.Callback(Value.Text)
				Library.Flags[Textbox.Flag] = Value.Text
			end)
			local function set(str)
				Value.Text = str
				Library.Flags[Textbox.Flag] = str
				Textbox.Callback(str)
			end

			Flags[Textbox.Flag] = set
			return Textbox
		end
		function Sections:Button(Properties)
			local Properties = Properties or {}
			local Button = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Name = Properties.Name or "button",
				Callback = (
					Properties.callback
						or Properties.Callback
						or Properties.callBack
						or Properties.CallBack
						or function() end
				),
			}
			local NewButton = Instance.new("TextButton")
			NewButton.Name = "NewButton"
			NewButton.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			NewButton.Text = ""
			NewButton.TextColor3 = Color3.fromRGB(0, 0, 0)
			NewButton.TextSize = 14
			NewButton.AutoButtonColor = false
			NewButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewButton.BackgroundTransparency = 1
			NewButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewButton.BorderSizePixel = 0
			NewButton.Size = UDim2.new(1, 0, 0, 18)
			NewButton.Parent = Button.Section.Elements.SectionContent

			local ToggleFrame = Instance.new("Frame")
			ToggleFrame.Name = "ToggleFrame"
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ToggleFrame.Position = UDim2.new(0, 0, 1, -18)
			ToggleFrame.Size = UDim2.new(1, 0, 0, 18)

			local DisabledGradient = Instance.new("UIGradient")
			DisabledGradient.Name = "DisabledGradient"
			DisabledGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient.Rotation = 90
			DisabledGradient.Parent = ToggleFrame

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = ToggleFrame

			local Value = Instance.new("TextLabel")
			Value.Name = "Value"
			Value.Font = Enum.Font.Code
			Value.Text = Button.Name
			Value.TextColor3 = Color3.fromRGB(255, 255, 255)
			Value.TextSize = Library.FSize
			Value.TextStrokeTransparency = 0
			Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Value.BackgroundTransparency = 1
			Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Value.BorderSizePixel = 0
			Value.Size = UDim2.new(1, 0, 1, 0)
			Value.Parent = ToggleFrame

			ToggleFrame.Parent = NewButton
			Library:Connection(NewButton.MouseButton1Down, function()
				Button.Callback()
				Value.TextColor3 = Library.Accent
				task.spawn(function()
					task.wait(.1)
					Value.TextColor3 = Color3.fromRGB(255,255,255)
				end)
			end)

			return Button
		end
		function Sections:Label(Properties)
			local Properties = Properties or {}
			local Label = {
				Window = self.Window,
				Page = self.Page,
				Section = self,
				Name = Properties.Name or "label",
			}
			local NewLabel = Instance.new("Frame")
			NewLabel.Name = "NewLabel"
			NewLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NewLabel.BackgroundTransparency = 1
			NewLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewLabel.BorderSizePixel = 0
			NewLabel.Size = UDim2.new(1, 0, 0, 18)
			NewLabel.Parent = Label.Section.Elements.SectionContent

			local Value = Instance.new("TextLabel")
			Value.Name = "Value"
			Value.Font = Enum.Font.Code
			Value.Text = Label.Name
			Value.TextColor3 = Color3.fromRGB(145, 145, 145)
			Value.TextSize = Library.FSize
			Value.TextStrokeTransparency = 0
			Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Value.BackgroundTransparency = 1
			Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Value.BorderSizePixel = 0
			Value.Size = UDim2.new(1, 0, 1, 0)
			Value.Parent = NewLabel

			return Label
		end
		function Pages:PlayerList(Properties)
			if not Properties then
				Properties = {}
			end
			local Playerlist = {
				Page = self,
				Players = {},
				CurrentPlayer = nil;
				LastPlayer = nil;
				Flag = (
					Properties.flag
						or Properties.Flag
						or Properties.pointer
						or Properties.Pointer
						or Library.NextFlag()
				),
			}
			local NewPlayer = Instance.new("Frame")
			NewPlayer.Name = "NewPlayer"
			NewPlayer.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			NewPlayer.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NewPlayer.Size = UDim2.new(1, 0, 0.5, 70)
			NewPlayer.Parent = Playerlist.Page.Elements.RealPage

			local Frame = Instance.new("Frame")
			Frame.Name = "Frame"
			Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BorderSizePixel = 0
			Frame.Position = UDim2.new(0, 1, 0, 1)
			Frame.Size = UDim2.new(1, -2, 1, -2)

			local List = Library:NewInstance("ScrollingFrame", true)
			List.Name = "List"
			List.AutomaticCanvasSize = Enum.AutomaticSize.Y
			List.BottomImage = "rbxassetid://7783554086"
			List.CanvasSize = UDim2.new()
			List.MidImage = "rbxassetid://7783554086"
			List.ScrollBarImageColor3 = Library.Accent
			List.ScrollBarThickness = 0
			List.TopImage = "rbxassetid://7783554086"
			List.Active = false
			List.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			List.BorderColor3 = Color3.fromRGB(0, 0, 0)
			List.Position = UDim2.new(0, 5, 0, 40)
			List.Size = UDim2.new(1, -10, 0, 200)

			local UIListLayout = Instance.new("UIListLayout")
			UIListLayout.Name = "UIListLayout"
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Parent = List

			local UIStroke = Instance.new("UIStroke")
			UIStroke.Name = "UIStroke"
			UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.8
			UIStroke.Parent = List

			List.Parent = Frame

			local Friend = Instance.new("TextButton")
			Friend.Name = "Friend"
			Friend.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			Friend.Text = ""
			Friend.TextColor3 = Color3.fromRGB(0, 0, 0)
			Friend.TextSize = 14
			Friend.AutoButtonColor = false
			Friend.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Friend.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Friend.Position = UDim2.new(1, -105, 1, -35)
			Friend.Size = UDim2.new(0, 100, 0, 25)

			local UIStroke1 = Instance.new("UIStroke")
			UIStroke1.Name = "UIStroke"
			UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke1.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke1.Thickness = 2
			UIStroke1.Transparency = 0.8
			UIStroke1.Parent = Friend

			local FriendLabel = Instance.new("TextLabel")
			FriendLabel.Name = "FriendLabel"
			FriendLabel.Font = Enum.Font.Code
			FriendLabel.Text = "Friendly"
			FriendLabel.TextColor3 = Color3.fromRGB(255,255,255)
			FriendLabel.TextSize = Library.FSize
			FriendLabel.TextStrokeTransparency = 0
			FriendLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			FriendLabel.BackgroundTransparency = 1
			FriendLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			FriendLabel.BorderSizePixel = 0
			FriendLabel.Size = UDim2.new(1, 0, 1, 0)
			FriendLabel.Parent = Friend

			local DisabledGradient = Instance.new("UIGradient")
			DisabledGradient.Name = "DisabledGradient"
			DisabledGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient.Rotation = 90
			DisabledGradient.Parent = Friend

			Friend.Parent = Frame

			local Priority = Instance.new("TextButton")
			Priority.Name = "Priority"
			Priority.Font = Enum.Font.Code
			Priority.Text = ""
			Priority.TextColor3 = Color3.fromRGB(0, 0, 0)
			Priority.TextSize = 14
			Priority.AutoButtonColor = false
			Priority.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Priority.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Priority.Position = UDim2.new(1, -105, 1, -70)
			Priority.Size = UDim2.new(0, 100, 0, 25)

			local PriorityLabel = Instance.new("TextLabel")
			PriorityLabel.Name = "PriorityLabel"
			PriorityLabel.Font = Enum.Font.Code
			PriorityLabel.Text = "Prioritize"
			PriorityLabel.TextColor3 = Color3.fromRGB(255,255,255)
			PriorityLabel.TextSize = Library.FSize
			PriorityLabel.TextStrokeTransparency = 0
			PriorityLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			PriorityLabel.BackgroundTransparency = 1
			PriorityLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			PriorityLabel.BorderSizePixel = 0
			PriorityLabel.Size = UDim2.new(1, 0, 1, 0)
			PriorityLabel.Parent = Priority

			local DisabledGradient1 = Instance.new("UIGradient")
			DisabledGradient1.Name = "DisabledGradient"
			DisabledGradient1.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 47, 47)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 26, 26)),
			})
			DisabledGradient1.Rotation = 90
			DisabledGradient1.Parent = Priority

			local UIStroke2 = Instance.new("UIStroke")
			UIStroke2.Name = "UIStroke"
			UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke2.Thickness = 2
			UIStroke2.Transparency = 0.8
			UIStroke2.Parent = Priority

			Priority.Parent = Frame

			local ImageLabel = Instance.new("ImageLabel")
			ImageLabel.Name = "ImageLabel"
			ImageLabel.Image = ""
			ImageLabel.BackgroundColor3 = Color3.fromRGB(25,25,25)
			ImageLabel.BorderColor3 = Color3.fromRGB(0,0,0)
			ImageLabel.Position = UDim2.new(0, 5, 1, -75)
			ImageLabel.Size = UDim2.new(0, 70, 0, 70)
			ImageLabel.Parent = Frame

			local UIStroke3 = Instance.new("UIStroke")
			UIStroke3.Name = "UIStroke"
			UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke3.LineJoinMode = Enum.LineJoinMode.Miter
			UIStroke3.Thickness = 2
			UIStroke3.Transparency = 0.8
			UIStroke3.Parent = ImageLabel

			local PlayerName1 = Instance.new("TextLabel")
			PlayerName1.Name = "PlayerName"
			PlayerName1.Font = Enum.Font.Code
			PlayerName1.Text = "No Player Selected"
			PlayerName1.TextColor3 = Color3.fromRGB(255,255,255)
			PlayerName1.TextSize = Library.FSize
			PlayerName1.TextStrokeTransparency = 0
			PlayerName1.TextXAlignment = Enum.TextXAlignment.Left
			PlayerName1.TextYAlignment = Enum.TextYAlignment.Top
			PlayerName1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			PlayerName1.BackgroundTransparency = 1
			PlayerName1.BorderColor3 = Color3.fromRGB(0, 0, 0)
			PlayerName1.BorderSizePixel = 0
			PlayerName1.Position = UDim2.new(0, 80, 1, -75)
			PlayerName1.Size = UDim2.new(1, -459, 0, 70)
			PlayerName1.Parent = Frame

			local SectionName = Instance.new("TextLabel")
			SectionName.Name = "SectionName"
			SectionName.Font = Enum.Font.Code
			SectionName.Text = "Player List"
			SectionName.TextColor3 = Color3.fromRGB(255,255,255)
			SectionName.TextSize = Library.FSize
			SectionName.TextStrokeTransparency = 0
			SectionName.TextXAlignment = Enum.TextXAlignment.Left
			SectionName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			SectionName.BackgroundTransparency = 1
			SectionName.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionName.BorderSizePixel = 0
			SectionName.Position = UDim2.new(0, 5, 0, 0)
			SectionName.Size = UDim2.new(1, 0, 0, 20)
			SectionName.Parent = Frame

			local Accent = Library:NewInstance("Frame", true)
			Accent.Name = "Accent"
			Accent.BackgroundColor3 = Library.Accent
			Accent.BorderColor3 = Color3.fromRGB(20, 20, 20)
			Accent.BorderSizePixel = 0
			Accent.Position = UDim2.new(0, 0, 0, 0)
			Accent.Size = UDim2.new(1, 0, 0, 1)

			local UIGradient = Instance.new("UIGradient")
			UIGradient.Name = "UIGradient"
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 145, 145)),
			})
			UIGradient.Rotation = 90
			UIGradient.Parent = Accent

			local BlackLine = Instance.new("Frame")
			BlackLine.Name = "BlackLine"
			BlackLine.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			BlackLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
			BlackLine.BorderSizePixel = 0
			BlackLine.Position = UDim2.new(0, 0, 1, 0)
			BlackLine.Size = UDim2.new(1, 0, 0, 2)
			BlackLine.Parent = Accent

			local TeamLabel = Instance.new("TextLabel")
			TeamLabel.Name = "TeamLabel"
			TeamLabel.Font = Enum.Font.Code
			TeamLabel.Text = "Team"
			TeamLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			TeamLabel.TextSize = Library.FSize
			TeamLabel.TextStrokeTransparency = 0
			TeamLabel.TextXAlignment = Enum.TextXAlignment.Left
			TeamLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TeamLabel.BackgroundTransparency = 1
			TeamLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TeamLabel.BorderSizePixel = 0
			TeamLabel.Position = UDim2.new(0.333, 6, 0, 20)
			TeamLabel.Size = UDim2.new(0, 100, 0, 20)
			TeamLabel.Parent = Frame

			local NameLabel = Instance.new("TextLabel")
			NameLabel.Name = "NameLabel"
			NameLabel.Font = Enum.Font.Code
			NameLabel.Text = "Name"
			NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			NameLabel.TextSize = Library.FSize
			NameLabel.TextStrokeTransparency = 0
			NameLabel.TextXAlignment = Enum.TextXAlignment.Left
			NameLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			NameLabel.BackgroundTransparency = 1
			NameLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NameLabel.BorderSizePixel = 0
			NameLabel.Position = UDim2.new(0, 6, 0, 20)
			NameLabel.Size = UDim2.new(0, 100, 0, 20)
			NameLabel.Parent = Frame

			local StatusLabel = Instance.new("TextLabel")
			StatusLabel.Name = "StatusLabel"
			StatusLabel.Font = Enum.Font.Code
			StatusLabel.Text = "Status"
			StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			StatusLabel.TextSize = Library.FSize
			StatusLabel.TextStrokeTransparency = 0
			StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
			StatusLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			StatusLabel.BackgroundTransparency = 1
			StatusLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			StatusLabel.BorderSizePixel = 0
			StatusLabel.Position = UDim2.new(0.667, 6, 0, 20)
			StatusLabel.Size = UDim2.new(0, 100, 0, 20)
			StatusLabel.Parent = Frame

			local DownArrow = Instance.new("ImageLabel")
			DownArrow.Name = "DownArrow"
			DownArrow.Image = "rbxassetid://14555080158"
			DownArrow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			DownArrow.BackgroundTransparency = 1
			DownArrow.BorderColor3 = Color3.fromRGB(0, 0, 0)
			DownArrow.BorderSizePixel = 0
			DownArrow.Position = UDim2.new(1, -12, 1, -92)
			DownArrow.Size = UDim2.new(0, 5, 0, 3)
			DownArrow.Parent = Frame

			local UpArrow = Instance.new("ImageLabel")
			UpArrow.Name = "UpArrow"
			UpArrow.Image = "rbxassetid://14555080158"
			UpArrow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			UpArrow.BackgroundTransparency = 1
			UpArrow.BorderColor3 = Color3.fromRGB(0, 0, 0)
			UpArrow.BorderSizePixel = 0
			UpArrow.Position = UDim2.new(1, -12, 0, 43)
			UpArrow.Rotation = 180
			UpArrow.Size = UDim2.new(0, 5, 0, 3)
			UpArrow.Parent = Frame

			Accent.Parent = Frame

			Frame.Parent = NewPlayer

			local chosen = nil
			local optioninstances = {}
			local function handleoptionclick(option, button, accent)
				button.MouseButton1Click:Connect(function()
					chosen = option
					Library.Flags[Playerlist.Flag] = option
					Playerlist.CurrentPlayer = option
					for opt, tbl in next, optioninstances do
						if opt ~= option then
							tbl.accent.Visible = false
						end
					end
					accent.Visible = true
					if Playerlist.CurrentPlayer ~= Playerlist.LastPlayer then
						Playerlist.LastPlayer = Playerlist.CurrentPlayer;
						PlayerName1.Text = ("ID : %s\nDisplay Name : %s\nName : %s\nAccount Age : %s"):format(Playerlist.CurrentPlayer.UserId, Playerlist.CurrentPlayer.DisplayName ~= "" and Playerlist.CurrentPlayer.DisplayName or Playerlist.CurrentPlayer.Name, Playerlist.CurrentPlayer.Name, Playerlist.CurrentPlayer.AccountAge)
						local imagedata = game:GetService("Players"):GetUserThumbnailAsync(Playerlist.CurrentPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)

						ImageLabel.Image = imagedata
					end;
				end)
			end
			local function createoptions(tbl)
				for i, option in next, tbl do
					if option ~= game.Players.LocalPlayer then
						optioninstances[option] = {}

						local NewPlayer1 = Instance.new("TextButton")
						NewPlayer1.Name = "NewPlayer"
						NewPlayer1.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
						NewPlayer1.Text = ""
						NewPlayer1.TextColor3 = Color3.fromRGB(0, 0, 0)
						NewPlayer1.TextSize = 14
						NewPlayer1.AutoButtonColor = false
						NewPlayer1.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
						NewPlayer1.BorderColor3 = Color3.fromRGB(20,20,20)
						NewPlayer1.BorderSizePixel = 2
						NewPlayer1.Size = UDim2.new(1, 0, 0, 20)

						local PlayerName = Instance.new("TextLabel")
						PlayerName.Name = "PlayerName"
						PlayerName.Font = Enum.Font.Code
						PlayerName.Text = option.Name
						PlayerName.TextColor3 = Color3.fromRGB(255, 255, 255)
						PlayerName.TextSize = Library.FSize
						PlayerName.TextStrokeTransparency = 0
						PlayerName.TextXAlignment = Enum.TextXAlignment.Left
						PlayerName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						PlayerName.BackgroundTransparency = 1
						PlayerName.BorderColor3 = Color3.fromRGB(0, 0, 0)
						PlayerName.BorderSizePixel = 0
						PlayerName.Position = UDim2.new(0, 6, 0, 0)
						PlayerName.Size = UDim2.new(0, 140, 1, 0)
						PlayerName.Parent = NewPlayer1
						PlayerName.TextWrapped = true

						local PlayerStatus = Instance.new("TextLabel")
						PlayerStatus.Name = "PlayerStatus"
						PlayerStatus.Font = Enum.Font.Code
						PlayerStatus.Text = option == game.Players.LocalPlayer and "Local Player" or table.find(Library.Friends, option) and "Friendly" or table.find(Library.Priorities, option) and "Priority" or "None"
						PlayerStatus.TextColor3 = option == game.Players.LocalPlayer and Color3.fromRGB(0, 170, 255) or table.find(Library.Friends, option) and Color3.fromRGB(0,255,0) or table.find(Library.Priorities, option) and Color3.fromRGB(255,0,0) or Color3.fromRGB(255,255,255)
						PlayerStatus.TextSize = Library.FSize
						PlayerStatus.TextStrokeTransparency = 0
						PlayerStatus.TextXAlignment = Enum.TextXAlignment.Left
						PlayerStatus.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						PlayerStatus.BackgroundTransparency = 1
						PlayerStatus.BorderColor3 = Color3.fromRGB(0, 0, 0)
						PlayerStatus.BorderSizePixel = 0
						PlayerStatus.Position = UDim2.new(0.667, 6, 0, 0)
						PlayerStatus.Size = UDim2.new(0, 100, 1, 0)
						PlayerStatus.Parent = NewPlayer1

						local PlayerAccent = Library:NewInstance("TextLabel", true)
						PlayerAccent.Name = "PlayerAccent"
						PlayerAccent.Font = Enum.Font.Code
						PlayerAccent.Text = option.Name
						PlayerAccent.TextColor3 = Library.Accent
						PlayerAccent.TextSize = Library.FSize
						PlayerAccent.TextStrokeTransparency = 0
						PlayerAccent.TextXAlignment = Enum.TextXAlignment.Left
						PlayerAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						PlayerAccent.BackgroundTransparency = 1
						PlayerAccent.BorderColor3 = Color3.fromRGB(0, 0, 0)
						PlayerAccent.BorderSizePixel = 0
						PlayerAccent.Position = UDim2.new(0, 6, 0, 0)
						PlayerAccent.Size = UDim2.new(0, 140, 1, 0)
						PlayerAccent.Parent = NewPlayer1
						PlayerAccent.Visible = false
						PlayerAccent.TextWrapped = true

						local PlayerTeam = Instance.new("TextLabel")
						PlayerTeam.Name = "PlayerTeam"
						PlayerTeam.Font = Enum.Font.Code
						PlayerTeam.Text = option.Team ~= nil and tostring(option.Team.Name) or "No Team"
						PlayerTeam.TextColor3 = option.Team ~= nil and option.TeamColor.Color or Color3.fromRGB(255,255,255)
						PlayerTeam.TextSize = Library.FSize
						PlayerTeam.TextStrokeTransparency = 0
						PlayerTeam.TextXAlignment = Enum.TextXAlignment.Left
						PlayerTeam.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						PlayerTeam.BackgroundTransparency = 1
						PlayerTeam.BorderColor3 = Color3.fromRGB(0, 0, 0)
						PlayerTeam.BorderSizePixel = 0
						PlayerTeam.Position = UDim2.new(0.333, 6, 0, 0)
						PlayerTeam.Size = UDim2.new(0, 100, 1, 0)
						PlayerTeam.Parent = NewPlayer1

						local Line1 = Instance.new("Frame")
						Line1.Name = "Line1"
						Line1.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
						Line1.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Line1.BorderSizePixel = 0
						Line1.Position = UDim2.new(0.333, 0, 0, 0)
						Line1.Size = UDim2.new(0, 2, 1, 0)
						Line1.Parent = NewPlayer1

						local Line11 = Instance.new("Frame")
						Line11.Name = "Line1"
						Line11.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
						Line11.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Line11.BorderSizePixel = 0
						Line11.Position = UDim2.new(0.667, 0, 0, 0)
						Line11.Size = UDim2.new(0, 2, 1, 0)
						Line11.Parent = NewPlayer1

						NewPlayer1.Parent = List

						optioninstances[option].button = NewPlayer1
						optioninstances[option].text = PlayerName
						optioninstances[option].status = PlayerStatus
						optioninstances[option].accent = PlayerAccent
						optioninstances[option].team = PlayerTeam

						if option == chosen then
							chosen = option
							Library.Flags[Playerlist.Flag] = option
							Playerlist.CurrentPlayer = option
							for opt, tbl in next, optioninstances do
								if opt ~= option then
									tbl.accent.Visible = false
								end
							end
							PlayerAccent.Visible = true
							if Playerlist.CurrentPlayer ~= Playerlist.LastPlayer then
								Playerlist.LastPlayer = Playerlist.CurrentPlayer;
								PlayerName1.Text = ("Id : %s\nDisplay Name : %s\nName : %s\nAccount Age : %s"):format(Playerlist.CurrentPlayer.UserId, Playerlist.CurrentPlayer.DisplayName ~= "" and Playerlist.CurrentPlayer.DisplayName or Playerlist.CurrentPlayer.Name, Playerlist.CurrentPlayer.Name, Playerlist.CurrentPlayer.AccountAge)
								local imagedata = game:GetService("Players"):GetUserThumbnailAsync(Playerlist.CurrentPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)

								ImageLabel.Image = imagedata
							end;
						end

						if option ~= game.Players.LocalPlayer then
							handleoptionclick(option, NewPlayer1, PlayerAccent)
						end
					end
				end
			end
			function Playerlist:Refresh(tbl, dontchange)
				content = table.clone(tbl)

				for _, opt in next, optioninstances do
					coroutine.wrap(function()
						opt.button:Remove()
					end)()
				end

				table.clear(optioninstances)

				createoptions(content)

				if dontchange then
					chosen = Playerlist.CurrentPlayer
					Playerlist.CurrentPlayer = chosen
				else
					chosen = nil
					Playerlist.CurrentPlayer = nil
				end
				Library.Flags[Playerlist.Flag] = chosen
			end
			Priority.MouseButton1Click:Connect(function()
				if Playerlist.CurrentPlayer ~= nil and table.find(Library.Friends, Playerlist.CurrentPlayer) then
					table.remove(Library.Friends, table.find(Library.Friends, Playerlist.CurrentPlayer))
				end
				if Playerlist.CurrentPlayer ~= nil and not table.find(Library.Priorities, Playerlist.CurrentPlayer) then
					table.insert(Library.Priorities, Playerlist.CurrentPlayer)
					optioninstances[Playerlist.CurrentPlayer].status.Text = "Priority"
					optioninstances[Playerlist.CurrentPlayer].status.TextColor3 = Color3.fromRGB(255, 0, 0)
				elseif Playerlist.CurrentPlayer ~= nil and table.find(Library.Priorities, Playerlist.CurrentPlayer) then
					table.remove(Library.Priorities, table.find(Library.Priorities, Playerlist.CurrentPlayer))
					optioninstances[Playerlist.CurrentPlayer].status.Text = "None"
					optioninstances[Playerlist.CurrentPlayer].status.TextColor3 = Color3.fromRGB(255,255,255)
				end
			end)
			Friend.MouseButton1Click:Connect(function()
				if Playerlist.CurrentPlayer ~= nil and table.find(Library.Priorities, Playerlist.CurrentPlayer) then
					table.remove(Library.Priorities, table.find(Library.Priorities, Playerlist.CurrentPlayer))
				end
				if Playerlist.CurrentPlayer ~= nil and not table.find(Library.Friends, Playerlist.CurrentPlayer) then
					table.insert(Library.Friends, Playerlist.CurrentPlayer)
					optioninstances[Playerlist.CurrentPlayer].status.Text = "Friendly"
					optioninstances[Playerlist.CurrentPlayer].status.TextColor3 = Color3.fromRGB(0, 255, 0)
				elseif Playerlist.CurrentPlayer ~= nil and table.find(Library.Friends, Playerlist.CurrentPlayer) then
					table.remove(Library.Friends, table.find(Library.Friends, Playerlist.CurrentPlayer))
					optioninstances[Playerlist.CurrentPlayer].status.Text = "None"
					optioninstances[Playerlist.CurrentPlayer].status.TextColor3 = Color3.fromRGB(255,255,255)
				end
			end)
			createoptions(game.Players:GetPlayers())
			game.Players.PlayerAdded:Connect(function()
				Playerlist:Refresh(game.Players:GetPlayers(), true)
			end)
			game.Players.PlayerRemoving:Connect(function()
				Playerlist:Refresh(game.Players:GetPlayers(), true)
			end)
			Playerlist.Page.Elements.Left.Size = UDim2.new(0.5, -5,0.5, -70)
			Playerlist.Page.Elements.Right.Size = UDim2.new(0.5, -5,0.5, -70)
			Playerlist.Page.Elements.Left.Position = UDim2.new(0, 0,0.5, 75)
			Playerlist.Page.Elements.Right.Position = UDim2.new(0.5, 5,0.5, 75)
			return Playerlist
		end
	end;
end;
    return Library
end)()


if type(Library.Find) == "function" then
    local demoWindow = Library:Find("Pulsehack")
    if demoWindow then
        Library:Fade(demoWindow, false)
    end
end

Library.Accent = Color3.fromRGB(160, 80, 255)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local function clamp(value, minVal, maxVal)
    if value < minVal then return minVal end
    if value > maxVal then return maxVal end
    return value
end

local function findModuleByName(name)
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 2)
    for _, root in next, {ReplicatedStorage, game:GetService("ReplicatedFirst"), PlayerScripts, StarterPlayer} do
        if root then
            local m = root:FindFirstChild(name, true)
            if m and m:IsA("ModuleScript") then return m end
        end
    end
    return nil
end

local function safeRequire(name)
    if type(getgenv().require) == "function" then
        local ok, res = pcall(function() return getgenv():require(name) end)
        if ok and res then return res end
    end
    
    if type(getloadedmodules) == "function" then
        for _, module in next, getloadedmodules() do
            if module.Name == name then
                local ok, r = pcall(require, module)
                if ok and r then return r end
            end
        end
    end
    
    local m = findModuleByName(name)
    if not m then return nil end
    local ok, r = pcall(require, m)
    return ok and r or nil
end

local SkinRegistry = safeRequire("SkinRegistry")
local CosmeticDataClient = safeRequire("CosmeticDataClient")
local PlayerDataClient = safeRequire("PlayerDataClient")

local SKIN_DATABASE = {
    Weapons = {
        Compact ={"Default","Vanilla","Adequate","Cartoony","Her Majesty","Melody","Blue Serpent","Bronze","Gold","Silver"},
        Deadeye ={"Default","Vanilla","Jester","Midnight","Winter","Deluxe","Dusk","Chrono","Bronze","Gold","Silver"},
        Eagle ={"Default","Vanilla","AntiHero","Helix","Apex","Dusk","Oyasumi","Pharaoh","Bronze","Gold","Golden","Silver"},
        Enforcer ={"Default","Vanilla","Camo","Bite Me","Royal Tomb","Antidote","Prototype","Bronze","Gold","Silver"},
        Minigun ={"Default"},
        Patriot ={"Default","Vanilla","Commando","Dune","Detective","BlackBadge","Cyborg","Peacekeeper","Regal","Bronze","Gold","Silver"},
        Raptor ={"Default","Vanilla","Blood Ops","Naval Ghost","Rise","Stashed","Lucky","Royal Purple","Watergun","Onna Musha","Sakura","Bronze","Gold","Silver"},
        Rebel ={"Default","Vanilla","Factory New","Cobalt","Scrap Metal","Bio-Nuclear","Level Up","Splash","Empress","Serenity","Vanguard","Bronze","Desert Strike","Gold","Silver"},
        Spitter ={"Default","Vanilla","Contraband","Game Over","Turtle","Twilight","Bronze","Gold","Silver"},
        Sweeper ={"Default","Vanilla","Marble","Derby","Disco","Meowsport","Bronze","Gold","Silver"},
        Warden ={"Default","Vanilla","Arctic","Contraband","Titanium","Carbon Crimson","Midas","Pink","Press Start","Strawberry Jelly","Aquatic","Bronze","Gold","Silver"},
    },
    Knives = {
        Karambit ={"Default","Camo","Cavalry","Constitution","Cyborg","Elemental","Freedom","Gold Liberty","Nebula","NebulaOLD","Scorpion","Scorpion Freedom","Scorpion Gold Liberty","Vanilla"},
        Balisong ={"Default","Black Badge","Camo","Cavalry","Constitution","Elemental","Freedom","Gold Liberty","Nebula","Vanilla"},
        Bayonet ={"Default","Camo","Cavalry","Constitution","Elemental","Freedom","Gold Liberty","Nebula","Neo","Twilight","Vanilla","White Neo","Gold","Golden"},
        Knife ={"Default","Vanilla","VIP"},
    },
    Gloves = {
        Sports ={"Default","Blackout","Color","Cyborg","Freedom","Gold Card","Hacker","Nebula","Neo","Patriotic","Peacekeeper","Twilight","Vegas","White Neo","VIP"},
        Strapped ={"Default","Blackout","Copper","Gemerald","Sapphire"},
        Wraps ={"Default","Earth","Faded","Fireworks","Fort Knox","Gaffers","Shadow"},
    },
}

local SLOT_MAP = {
    Primary = 1,
    Secondary = 2,
    Melee = 3,
    Gloves = 4,
}

local SETTINGS = {
    Aimbot = {
        Enabled = false,
        FOV = 120,
        MaxDistance = 1200,
        TargetPart = "Head",
        TeamCheck = false,
        ShowFOV = false,
        FillFOV = false,
        FOVFillTransparency = 0.2,
        Smoothness = 1,
        WallCheck = false,
        AimKey = Enum.UserInputType.MouseButton2,
        FOVColor = Color3.fromRGB(255, 80, 80),
        Sticky = false,
        Prediction = 0,
        Priority = "Crosshair",
    },
    SilentAim = {
        Enabled = false,
        FOV = 120,
        TargetPart = "Head",
        TeamCheck = false,
        ShowFOV = false,
        FillFOV = false,
        FOVFillTransparency = 0.2,
        WallCheck = false,
        FOVColor = Color3.fromRGB(160, 80, 255),
        Sticky = false,
        Prediction = 0,
        Priority = "Crosshair",
        HitChance = 100,
        MaxDistance = 5000,
    },
    ESP = {
        Enabled = false,
        Boxes = true,
        BoxStyle = "Full",
        Names = true,
        Distance = true,
        HealthBar = false,
        Tracers = false,
        Snaplines = false,
        Weapon = false,
        MaxDistance = 1600,
        TeamCheck = false,
        EnemyColor = Color3.fromRGB(255, 80, 80),
        FriendlyColor = Color3.fromRGB(80, 160, 255),
    },
    Chams = {
        Enabled = false,
        FillTransparency = 0.5,
        OutlineTransparency = 0,
        TeamCheck = false,
        EnemyColor = Color3.fromRGB(255, 80, 80),
        FriendlyColor = Color3.fromRGB(80, 160, 255),
    },
    Skeleton = {
        Enabled = false,
        BoneColor = Color3.fromRGB(255, 255, 255),
    },
    HUD = {
        Crosshair = false,
        CrosshairSize = 6,
        CrosshairGap = 3,
        CrosshairThickness = 1,
        CrosshairColor = Color3.fromRGB(255, 255, 255),
        Watermark = true,
        KeybindList = false,
        OffscreenArrows = false,
        ArrowSize = 12,
        ArrowRadius = 120,
        ArrowColor = Color3.fromRGB(255, 80, 80),
        TargetIndicator = false,
        TargetIndicatorColor = Color3.fromRGB(255, 255, 255),
    },
    Skin = {
        Weapon = "Compact",
        WeaponSkin = "Default",
        Knife = "Karambit",
        KnifeSkin = "Default",
        Glove = "Sports",
        GloveSkin = "Default",
    },
    World = {
        LightingEnabled = false,
        Brightness = 2,
        Ambient = Color3.fromRGB(138, 138, 138),
        OutdoorAmbient = Color3.fromRGB(127, 127, 127),
        FogEnabled = false,
        FogStart = 0,
        FogEnd = 100000,
        FogColor = Color3.fromRGB(192, 192, 192),
    },
}

local DrawingLibrary = Drawing or drawing
local DrawingAvailable = type(DrawingLibrary) == "table" and type(DrawingLibrary.new) == "function"

local AimbotFOVCircle = nil
local AimbotFOVFill = nil
local SilentAimFOVCircle = nil
local SilentAimFOVFill = nil
if DrawingAvailable then
    AimbotFOVCircle = DrawingLibrary.new("Circle")
    AimbotFOVCircle.Thickness = 1
    AimbotFOVCircle.Color = Color3.fromRGB(255, 80, 80)
    AimbotFOVCircle.Filled = false
    AimbotFOVCircle.Transparency = 1
    AimbotFOVCircle.Visible = false
    
    AimbotFOVFill = DrawingLibrary.new("Circle")
    AimbotFOVFill.Thickness = 0
    AimbotFOVFill.Color = Color3.fromRGB(255, 80, 80)
    AimbotFOVFill.Filled = true
    AimbotFOVFill.Transparency = 0.2
    AimbotFOVFill.Visible = false
    
    SilentAimFOVCircle = DrawingLibrary.new("Circle")
    SilentAimFOVCircle.Thickness = 1
    SilentAimFOVCircle.Color = Color3.fromRGB(160, 80, 255)
    SilentAimFOVCircle.Filled = false
    SilentAimFOVCircle.Transparency = 1
    SilentAimFOVCircle.Visible = false
    
    SilentAimFOVFill = DrawingLibrary.new("Circle")
    SilentAimFOVFill.Thickness = 0
    SilentAimFOVFill.Color = Color3.fromRGB(160, 80, 255)
    SilentAimFOVFill.Filled = true
    SilentAimFOVFill.Transparency = 0.2
    SilentAimFOVFill.Visible = false
end

local CrosshairLines = {}
local Watermark = {
    Bg = nil,
    Accent = nil,
    Border = nil,
    Brand = nil,
    Info = nil,
}
local KeybindText = nil
local TargetIndicatorDot = nil
local OffscreenArrows = {}
local MAX_OFFSCREEN_ARROWS = 16

local function estimateTextWidth(drawingObj)
    if not drawingObj then return 0 end
    local ok, bounds = pcall(function()
        return drawingObj.TextBounds
    end)
    if ok and typeof(bounds) == "Vector2" then
        return bounds.X
    end
    local text = drawingObj.Text or ""
    local size = drawingObj.Size or 13
    return math.floor(#text * size * 0.62)
end

local function setWatermarkVisible(visible)
    if Watermark.Bg then Watermark.Bg.Visible = visible end
    if Watermark.Accent then Watermark.Accent.Visible = visible end
    if Watermark.Border then Watermark.Border.Visible = visible end
    if Watermark.Brand then Watermark.Brand.Visible = visible end
    if Watermark.Info then Watermark.Info.Visible = visible end
end

if DrawingAvailable then
    for i = 1, 4 do
        local line = DrawingLibrary.new("Line")
        line.Visible = false
        line.Thickness = 1
        line.Transparency = 1
        line.Color = Color3.fromRGB(255, 255, 255)
        CrosshairLines[i] = line
    end

    Watermark.Bg = DrawingLibrary.new("Square")
    Watermark.Bg.Visible = false
    Watermark.Bg.Filled = true
    Watermark.Bg.Thickness = 0
    Watermark.Bg.Color = Color3.fromRGB(18, 18, 22)
    Watermark.Bg.Transparency = 0.18

    Watermark.Accent = DrawingLibrary.new("Square")
    Watermark.Accent.Visible = false
    Watermark.Accent.Filled = true
    Watermark.Accent.Thickness = 0
    Watermark.Accent.Color = Library.Accent or Color3.fromRGB(160, 80, 255)
    Watermark.Accent.Transparency = 0

    Watermark.Border = DrawingLibrary.new("Square")
    Watermark.Border.Visible = false
    Watermark.Border.Filled = false
    Watermark.Border.Thickness = 1
    Watermark.Border.Color = Color3.fromRGB(42, 42, 50)
    Watermark.Border.Transparency = 0.35

    Watermark.Brand = DrawingLibrary.new("Text")
    Watermark.Brand.Visible = false
    Watermark.Brand.Size = 13
    Watermark.Brand.Font = 2
    Watermark.Brand.Outline = true
    Watermark.Brand.OutlineColor = Color3.fromRGB(0, 0, 0)
    Watermark.Brand.Color = Library.Accent or Color3.fromRGB(160, 80, 255)
    Watermark.Brand.Center = false
    Watermark.Brand.Text = "pookhook"

    Watermark.Info = DrawingLibrary.new("Text")
    Watermark.Info.Visible = false
    Watermark.Info.Size = 13
    Watermark.Info.Font = 2
    Watermark.Info.Outline = true
    Watermark.Info.OutlineColor = Color3.fromRGB(0, 0, 0)
    Watermark.Info.Color = Color3.fromRGB(210, 210, 218)
    Watermark.Info.Center = false

    KeybindText = DrawingLibrary.new("Text")
    KeybindText.Visible = false
    KeybindText.Size = 13
    KeybindText.Font = 2
    KeybindText.Outline = true
    KeybindText.OutlineColor = Color3.new(0, 0, 0)
    KeybindText.Color = Color3.fromRGB(255, 255, 255)
    KeybindText.Center = false

    TargetIndicatorDot = DrawingLibrary.new("Circle")
    TargetIndicatorDot.Visible = false
    TargetIndicatorDot.Filled = false
    TargetIndicatorDot.Thickness = 1.5
    TargetIndicatorDot.Radius = 5
    TargetIndicatorDot.Transparency = 1
    TargetIndicatorDot.Color = Color3.fromRGB(255, 255, 255)

    for i = 1, MAX_OFFSCREEN_ARROWS do
        local ok, tri = pcall(function()
            return DrawingLibrary.new("Triangle")
        end)
        if ok and tri then
            tri.Visible = false
            tri.Filled = true
            tri.Thickness = 1
            tri.Transparency = 1
            tri.Color = Color3.fromRGB(255, 80, 80)
            OffscreenArrows[i] = tri
        end
    end
end

local bone_links = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"},
}

local function getWeaponList(category)
    local db = (category == "Knives" and SKIN_DATABASE.Knives)
            or (category == "Gloves" and SKIN_DATABASE.Gloves)
            or SKIN_DATABASE.Weapons
    local list = {}
    for name in next, db do table.insert(list, name) end
    table.sort(list)
    return list
end

local function getSkinList(weaponName, category)
    local db = (category == "Knives" and SKIN_DATABASE.Knives)
            or (category == "Gloves" and SKIN_DATABASE.Gloves)
            or SKIN_DATABASE.Weapons
    if db and db[weaponName] then return db[weaponName] end
    return {"Default"}
end

local SpreadFunc = nil
local GetMode =nil
local _PlayerClient = nil
local _TeamClient =nil

do
    if type(filtergc) == "function" then
        local sf = filtergc("function", {Name = "randomUnitVectorInCone"})
        SpreadFunc = sf and sf[1]
        local gm = filtergc("function", {Name = "getCurrentModeName"})
        GetMode = gm and gm[1]
        local pc = filtergc("table", {Keys = {"unregisterPlayer", "getPlayers"}}, true)
        _PlayerClient = pc
        local tc = filtergc("table", {Keys = {"getTeamData", "areTeammates"}}, true)
        _TeamClient = tc
    else
        _TeamClient = safeRequire("TeamClient")
    end
end

local function getAllEntities()
    local entities = {}
    local seen = {}

    if _PlayerClient and _PlayerClient.getPlayers then
        local ok, players = pcall(function() return _PlayerClient:getPlayers() end)
        if ok and players then
            for _, playerObj in next, players do
                if playerObj and playerObj.Name ~= LocalPlayer.Name then
                    if _PlayerClient.getCharacterFromPlayer then
                        local ok2, char = pcall(function()
                            return _PlayerClient:getCharacterFromPlayer(playerObj)
                        end)
                        if ok2 and char and not seen[char] then
                            seen[char] = true
                            table.insert(entities, char)
                        end
                    end
                end
            end
        end
    end

    if #entities == 0 then
        for _, folder in next, {Workspace:FindFirstChild("Characters"), Workspace:FindFirstChild("Bots")} do
            if folder then
                for _, child in next, folder:GetChildren() do
                    if child:IsA("Model") and not seen[child] then
                        seen[child] = true
                        table.insert(entities, child)
                    end
                end
            end
        end
        for _, p in next, Players:GetPlayers() do
            if p ~= LocalPlayer and p.Character and not seen[p.Character] then
                seen[p.Character] = true
                table.insert(entities, p.Character)
            end
        end
    end

    return entities
end

local function isTDMMode()
    if GetMode then
        local ok, mode = pcall(GetMode)
        if ok and mode then return mode == "TDM" end
    end
    if _TeamClient and _TeamClient.getTeamData then
        local ok, data = pcall(function() return _TeamClient:getTeamData() end)
        if ok and data then
            local count = 0
            for _ in next, data do count = count + 1 end
            return count > 1
        end
    end
    return #game:GetService("Teams"):GetChildren() > 0
end

local function getCustomPlayerObj(robloxPlayer)
    if not _PlayerClient or not _PlayerClient.getPlayers then return nil end
    local ok, players = pcall(function() return _PlayerClient:getPlayers() end)
    if not ok or not players then return nil end
    for _, obj in next, players do
        if obj and obj.Name == robloxPlayer.Name then return obj end
    end
    return nil
end

local function isFriendCharacter(character)
    local player = Players:GetPlayerFromCharacter(character)
    if not player then return false end
    return table.find(Library.Friends, player) ~= nil
end

local function isPriorityCharacter(character)
    local player = Players:GetPlayerFromCharacter(character)
    if not player then return false end
    return table.find(Library.Priorities, player) ~= nil
end

local function isEnemy(character, forceTeamCheck)
    if not character or character == LocalPlayer.Character then return false end
    if isFriendCharacter(character) then return false end

    if _TeamClient and _TeamClient.areTeammates and _PlayerClient then
        local ok, areSame = pcall(function()
            local localObj = getCustomPlayerObj(LocalPlayer)
            if _PlayerClient.getPlayers then
                local ok2, players = pcall(function() return _PlayerClient:getPlayers() end)
                if ok2 and players then
                    for _, obj in next, players do
                        if obj then
                            local ok3, char = pcall(function()
                                return _PlayerClient:getCharacterFromPlayer(obj)
                            end)
                            if ok3 and char == character then
                                local ok4, same = pcall(function()
                                    return _TeamClient:areTeammates(localObj or LocalPlayer, obj)
                                end)
                                if ok4 then return same end
                            end
                        end
                    end
                end
            end
            return false
        end)
        if ok then
            if areSame then return false end
            return true
        end
    end

    local inTDM = isTDMMode()
    if not inTDM then return true end
    if forceTeamCheck == false then return true end
    local player = Players:GetPlayerFromCharacter(character)
    if player then
        if LocalPlayer.Team == nil or player.Team == nil then return true end
        return LocalPlayer.Team ~= player.Team
    end
    local botTeamTag = character:GetAttribute("Team")
    if botTeamTag and LocalPlayer.Team then
        return botTeamTag ~= LocalPlayer.Team.Name
    end
    return true
end

local function isTeammate(character)
    if not character or character == LocalPlayer.Character then return false end
    if isFriendCharacter(character) then return true end
    if not isTDMMode() then return false end
    return not isEnemy(character, true)
end

local function isAimKeyDown(key)
    if typeof(key) ~= "EnumItem" then return false end
    if key.EnumType == Enum.UserInputType then
        local ok, pressed = pcall(function()
            return UserInputService:IsMouseButtonPressed(key)
        end)
        return ok and pressed or false
    end
    if key.EnumType == Enum.KeyCode then
        local ok, pressed = pcall(function()
            return UserInputService:IsKeyDown(key)
        end)
        return ok and pressed or false
    end
    return false
end

local function getPartVelocity(part)
    if not part then return Vector3.new(0, 0, 0) end
    local ok, vel = pcall(function()
        return part.AssemblyLinearVelocity
    end)
    if ok and typeof(vel) == "Vector3" then return vel end
    ok, vel = pcall(function()
        return part.Velocity
    end)
    if ok and typeof(vel) == "Vector3" then return vel end
    return Vector3.new(0, 0, 0)
end

local function getPredictedPosition(part, prediction)
    if not part then return nil end
    local amount = tonumber(prediction) or 0
    if amount <= 0 then return part.Position end
    return part.Position + getPartVelocity(part) * (amount * 0.012)
end

local TARGET_BONES = {
    "Head",
    "UpperTorso",
    "LowerTorso",
    "HumanoidRootPart",
    "LeftUpperArm",
    "RightUpperArm",
}

local function worldToViewport(camera, position)
    local sp, onScreen
    local ok = pcall(function()
        sp, onScreen = camera.WorldToViewportPoint(camera, position)
    end)
    if ok and typeof(sp) == "Vector3" then
        return true, sp, onScreen and true or false
    end
    ok = pcall(function()
        sp, onScreen = camera:WorldToViewportPoint(position)
    end)
    return ok, sp, onScreen and true or false
end

local function resolveTargetPart(character, partName, camera, mousePos)
    if partName == "Closest" then
        local bestPart, bestDelta = nil, math.huge
        for _, name in next, TARGET_BONES do
            local part = character:FindFirstChild(name)
            if part then
                local ok, sp, onScreen = worldToViewport(camera, part.Position)
                if ok and onScreen and typeof(sp) == "Vector3" then
                    local delta = (Vector2.new(sp.X, sp.Y) - mousePos).Magnitude
                    if delta < bestDelta then
                        bestDelta = delta
                        bestPart = part
                    end
                end
            end
        end
        return bestPart
            or character:FindFirstChild("Head")
            or character:FindFirstChild("HumanoidRootPart")
    end

    return character:FindFirstChild(partName)
        or character:FindFirstChild("Head")
        or character:FindFirstChild("HumanoidRootPart")
end

local function getCharacterWeaponName(character)
    if not character then return nil end
    local attr = character:GetAttribute("Weapon") or character:GetAttribute("CurrentWeapon")
    if type(attr) == "string" and attr ~= "" then return attr end

    local tool = character:FindFirstChildOfClass("Tool")
    if tool then return tool.Name end

    for _, child in next, character:GetChildren() do
        if child:IsA("Model") and SKIN_DATABASE.Weapons[child.Name] then
            return child.Name
        end
    end
    return nil
end

local silent_target = nil
local silent_part = nil
local stickyAimSlot = {}
local stickySilentSlot = {}
local silentHookStatus = "Not hooked"
local fpsFrameCount = 0
local fpsLastTime = tick()
local currentFps = 0

local function isVisible(targetPart, originPart, useWallCheck)
    if not useWallCheck then return true end
    if not targetPart or not originPart then return false end
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    params.FilterDescendantsInstances = {LocalPlayer.Character, targetPart.Parent}
    params.IgnoreWater = true
    
    local dir = (targetPart.Position - originPart.Position)
    local result = Workspace:Raycast(originPart.Position, dir.Unit * dir.Magnitude, params)
    
    return result == nil
end

local function isStickyTargetValid(character, configTable, camera, mousePos, myHead)
    if not character or not character.Parent then return false end
    local hum = character:FindFirstChildOfClass("Humanoid")
    local hp = hum and hum.Health or character:GetAttribute("Health") or 100
    if hp <= 0 then return false end
    if not isEnemy(character, configTable.TeamCheck) then return false end

    local part = resolveTargetPart(character, configTable.TargetPart, camera, mousePos)
    if not part then return false end

    local ok, sp, onScreen = worldToViewport(camera, part.Position)
    if not ok or not onScreen or typeof(sp) ~= "Vector3" then return false end

    local stickFov = (configTable.FOV or 120) * 1.35
    local delta = (Vector2.new(sp.X, sp.Y) - mousePos).Magnitude
    if delta > stickFov then return false end

    local d3d = myHead and (part.Position - myHead.Position).Magnitude or 0
    if configTable.MaxDistance and d3d > configTable.MaxDistance then return false end
    if not isVisible(part, myHead, configTable.WallCheck) then return false end
    return true, part
end

local function getClosestTarget(configTable, stickySlot)
    if not configTable or not configTable.Enabled then return nil, nil end
    local camera = Workspace.CurrentCamera
    if not camera then return nil, nil end
    local mousePos = UserInputService:GetMouseLocation()
    local myChar = LocalPlayer.Character
    local myHead = myChar and myChar:FindFirstChild("Head")

    if configTable.Sticky and stickySlot then
        local stickyChar = stickySlot[1]
        local okSticky, stickyPart = isStickyTargetValid(stickyChar, configTable, camera, mousePos, myHead)
        if okSticky and stickyPart then
            return stickyChar, stickyPart
        end
        stickySlot[1] = nil
    end

    local best, bestPart = nil, nil
    local bestScore = math.huge
    local priorityMode = configTable.Priority or "Crosshair"

    for _, character in next, getAllEntities() do
        if character ~= myChar then
            local hum = character:FindFirstChildOfClass("Humanoid")
            local hp = hum and hum.Health or character:GetAttribute("Health") or 100
            local maxHp = hum and hum.MaxHealth or character:GetAttribute("MaxHealth") or 100
            if hp > 0 and isEnemy(character, configTable.TeamCheck) then
                local partName = configTable.TargetPart or "Head"
                local part = character:FindFirstChild(partName)
                    or character:FindFirstChild("Head")
                    or character:FindFirstChild("HumanoidRootPart")
                if partName == "Closest" then
                    part = resolveTargetPart(character, partName, camera, mousePos)
                end
                if part then
                    local ok, sp, onScreen = worldToViewport(camera, part.Position)
                    if ok and onScreen and typeof(sp) == "Vector3" then
                        local delta = (Vector2.new(sp.X, sp.Y) - mousePos).Magnitude
                        if delta <= (configTable.FOV or 120) then
                            local d3d = myHead and (part.Position - myHead.Position).Magnitude or 0
                            if not configTable.MaxDistance or d3d <= configTable.MaxDistance then
                                if isVisible(part, myHead, configTable.WallCheck) then
                                    local score
                                    if priorityMode == "Distance" then
                                        score = d3d
                                    elseif priorityMode == "Lowest HP" then
                                        score = (hp / math.max(maxHp, 1)) * 1000 + delta * 0.05
                                    else
                                        score = delta + (d3d * 0.5)
                                    end
                                    if isPriorityCharacter(character) then
                                        score = score * 0.35
                                    end
                                    if score < bestScore then
                                        bestScore = score
                                        best = character
                                        bestPart = part
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    if configTable.Sticky and stickySlot and best then
        stickySlot[1] = best
    end
    return best, bestPart
end

local function hookSilentAim()
    if not SpreadFunc then
        silentHookStatus = "SpreadFunc missing"
        return false
    end
    if type(hookfunction) ~= "function" then
        silentHookStatus = "hookfunction missing"
        return false
    end

    local oldSpread
    oldSpread = hookfunction(SpreadFunc, function(...)
        if not SETTINGS.SilentAim.Enabled then
            return oldSpread(...)
        end

        local targetPart = silent_part
        if not targetPart then
            return oldSpread(...)
        end

        local cam = Workspace.CurrentCamera
        if not cam then return oldSpread(...) end

        local camPos = cam.CFrame.Position
        local enemyPos = targetPart.Position
        local dir = (camPos - enemyPos).Unit * Vector3.new(-1, -1, -1)
        return dir
    end)

    silentHookStatus = "Working"
    return true
end
hookSilentAim()

local ACTIVE_VMS = {}

local function hookNamecallForSkins()
    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        local args = {...}
        
        if not checkcaller() and (method == "applyCosmetic" or method == "applyTextureToModel") then
            local model = args[1]
            if model and typeof(model) == "Instance" and model:IsA("Model") then
                ACTIVE_VMS[model] = true
                local vmName = model.Name
                local weaponModel, skinName = nil, nil
                if SKIN_DATABASE.Weapons[vmName] then
                    weaponModel, skinName = vmName, SETTINGS.Skin.WeaponSkin
                elseif SKIN_DATABASE.Knives[vmName] then
                    weaponModel = SETTINGS.Skin.Knife or vmName
                    skinName = SETTINGS.Skin.KnifeSkin
                elseif SKIN_DATABASE.Gloves[vmName] then
                    weaponModel = SETTINGS.Skin.Glove or vmName
                    skinName = SETTINGS.Skin.GloveSkin
                end
                if weaponModel and skinName and skinName ~= "Default" then
                    if setnamecallmethod then setnamecallmethod(method) end
                    oldNamecall(self, unpack(args))
                    task.defer(function()
                        if not SC_Registry then SC_Registry = safeRequire("SkinRegistry") end
                        if not SC_Registry then return end
                        local skinData = scGetSkinData(weaponModel, skinName)
                        if skinData then
                            scApply(model, skinData)
                        end
                    end)
                    return
                end
            end
        end
        
        if setnamecallmethod then
            setnamecallmethod(method)
        end
        
        return oldNamecall(self, unpack(args))

    end)
    return true
end
hookNamecallForSkins()


local SC_Registry = safeRequire("SkinRegistry")
local SC_CDC = safeRequire("CosmeticDataClient")


local function scSkinId(weapon, skinName)
    if not weapon or not skinName or skinName == "Default" then return nil end
    local clean1 = weapon .. "_" .. skinName:gsub("%s+", "")
    local clean2 = weapon .. "_" .. skinName:gsub("%s+", "_")
    if SC_Registry then
        if SC_Registry:get(clean1) then return clean1 end
        if SC_Registry:get(clean2) then return clean2 end
    end
    return clean1
end

local function scGetSkinData(weaponModel, skinName)
    if not SC_Registry then SC_Registry = safeRequire("SkinRegistry") end
    if not SC_Registry then return nil end
    local id = scSkinId(weaponModel, skinName)
    if not id then return nil end
    return SC_Registry:get(id)
end

local function scApply(model, skinData)
    if not model or not skinData then return 0 end
    local textureId = skinData.LinkToAsset
    if not textureId then return 0 end
    if not textureId:find("rbxassetid://") then
        textureId = "rbxassetid://" .. textureId
    end
    local count = 0
    for _, d in next, model:GetDescendants() do
        if d:IsA("MeshPart") then
            if d.TextureID ~= "" and d.TextureID ~= textureId then
                pcall(function() d.TextureID = textureId end)
                count = count + 1
            end
            local sa = d:FindFirstChildOfClass("SurfaceAppearance")
            if sa and sa.ColorMap ~= "" and sa.ColorMap ~= textureId then
                pcall(function() sa.ColorMap = textureId end)
                count = count + 1
            end
        elseif d:IsA("SpecialMesh") then
            if d.TextureId ~= "" and d.TextureId ~= textureId then
                pcall(function() d.TextureId = textureId end)
                count = count + 1
            end
        end
    end
    return count
end

local function scGetVMs()
    local out = {}
    for vm in next, ACTIVE_VMS do
        if vm.Parent then
            table.insert(out, vm)
        else
            ACTIVE_VMS[vm] = nil
        end
    end
    return out
end

local function scGetSkinForVM(vmName)
    if SKIN_DATABASE.Weapons[vmName] then
        return vmName, SETTINGS.Skin.WeaponSkin
    end
    if SKIN_DATABASE.Knives[vmName] then
        local knifeModel = SETTINGS.Skin.Knife or vmName
        return knifeModel, SETTINGS.Skin.KnifeSkin
    end
    if SKIN_DATABASE.Gloves[vmName] then
        local gloveModel = SETTINGS.Skin.Glove or vmName
        return gloveModel, SETTINGS.Skin.GloveSkin
    end
    return nil, nil
end

do
    if type(hookfunction) == "function" and SC_CDC then
        local _applyTex = SC_CDC.applyTextureToModel
        if _applyTex then
            local origApplyTex = hookfunction(_applyTex, function(self, model, skinDataArg, ...)
                local ok, err = pcall(origApplyTex, self, model, skinDataArg, ...)
                if model and typeof(model) == "Instance" and model:IsA("Model") then
                    ACTIVE_VMS[model] = true
                    local vmName = model.Name
                    local weaponModel, skinName = nil, nil
                    if SKIN_DATABASE.Weapons[vmName] then
                        weaponModel, skinName = vmName, SETTINGS.Skin.WeaponSkin
                    elseif SKIN_DATABASE.Knives[vmName] then
                        weaponModel = SETTINGS.Skin.Knife or vmName
                        skinName = SETTINGS.Skin.KnifeSkin
                    elseif SKIN_DATABASE.Gloves[vmName] then
                        weaponModel = SETTINGS.Skin.Glove or vmName
                        skinName = SETTINGS.Skin.GloveSkin
                    end
                    if weaponModel and skinName and skinName ~= "Default" then
                        local skinData = scGetSkinData(weaponModel, skinName)
                        if skinData then
                            task.defer(function()
                                scApply(model, skinData)
                            end)
                        end
                    end
                end
            end)
        end
    end
end





local esp_data = {}

local function createESPData(character)
    if esp_data[character] then return esp_data[character] end

    local data = {}

    if DrawingAvailable then
        local box = DrawingLibrary.new("Quad")
        box.Visible = false; box.Thickness = 1; box.Transparency = 1; box.Filled = false
        data.Box = box

        data.CornerLines = {}
        for i = 1, 8 do
            local line = DrawingLibrary.new("Line")
            line.Visible = false; line.Thickness = 1; line.Transparency = 1
            data.CornerLines[i] = line
        end

        local label = DrawingLibrary.new("Text")
        label.Visible = false; label.Size = 14; label.Font = 2
        label.Center = true; label.Outline = true; label.OutlineColor = Color3.new(0,0,0)
        data.Label = label

        local weaponLabel = DrawingLibrary.new("Text")
        weaponLabel.Visible = false; weaponLabel.Size = 13; weaponLabel.Font = 2
        weaponLabel.Center = true; weaponLabel.Outline = true; weaponLabel.OutlineColor = Color3.new(0,0,0)
        data.WeaponLabel = weaponLabel

        local hpBg = DrawingLibrary.new("Square")
        hpBg.Visible = false; hpBg.Color = Color3.new(0,0,0); hpBg.Transparency = 0.6; hpBg.Filled = true
        data.HealthBarBg = hpBg

        local hpFill = DrawingLibrary.new("Square")
        hpFill.Visible = false; hpFill.Transparency = 1; hpFill.Filled = true
        data.HealthBarFill = hpFill

        local tracer = DrawingLibrary.new("Line")
        tracer.Visible = false; tracer.Thickness = 1; tracer.Transparency = 1
        data.Tracer = tracer

        local snapline = DrawingLibrary.new("Line")
        snapline.Visible = false; snapline.Thickness = 1; snapline.Transparency = 1
        data.Snapline = snapline

        data.Bones = {}
        for i = 1, #bone_links do
            local bone = DrawingLibrary.new("Line")
            bone.Visible = false; bone.Thickness = 1.5; bone.Transparency = 1
            data.Bones[i] = bone
        end
    end

    data.Highlight = nil
    esp_data[character] = data
    return data
end

local function destroyESPData(character)
    local data = esp_data[character]
    if not data then return end
    pcall(function()
        if data.Box then data.Box:Remove() end
        if data.CornerLines then for _, l in next, data.CornerLines do l:Remove() end end
        if data.Label then data.Label:Remove() end
        if data.WeaponLabel then data.WeaponLabel:Remove() end
        if data.HealthBarBg then data.HealthBarBg:Remove() end
        if data.HealthBarFill then data.HealthBarFill:Remove() end
        if data.Tracer then data.Tracer:Remove() end
        if data.Snapline then data.Snapline:Remove() end
        if data.Bones then for _, b in next, data.Bones do b:Remove() end end
        if data.Highlight then data.Highlight:Destroy() end
    end)
    esp_data[character] = nil
end

local function hideESP(data)
    if not data then return end
    pcall(function()
        if data.Box then data.Box.Visible = false end
        if data.CornerLines then for _, l in next, data.CornerLines do l.Visible = false end end
        if data.Label then data.Label.Visible = false end
        if data.WeaponLabel then data.WeaponLabel.Visible = false end
        if data.HealthBarBg then data.HealthBarBg.Visible = false end
        if data.HealthBarFill then data.HealthBarFill.Visible = false end
        if data.Tracer then data.Tracer.Visible = false end
        if data.Snapline then data.Snapline.Visible = false end
        if data.Bones then for _, b in next, data.Bones do b.Visible = false end end
        if data.Highlight then data.Highlight.Enabled = false end
    end)
end

local function setCornerBox(lines, left, topY, right, bottomY, color)
    if not lines then return end
    local w = right - left
    local h = bottomY - topY
    local len = math.clamp(math.min(w, h) * 0.25, 4, 14)

    local corners = {
        {Vector2.new(left, topY), Vector2.new(left + len, topY)},
        {Vector2.new(left, topY), Vector2.new(left, topY + len)},
        {Vector2.new(right, topY), Vector2.new(right - len, topY)},
        {Vector2.new(right, topY), Vector2.new(right, topY + len)},
        {Vector2.new(left, bottomY), Vector2.new(left + len, bottomY)},
        {Vector2.new(left, bottomY), Vector2.new(left, bottomY - len)},
        {Vector2.new(right, bottomY), Vector2.new(right - len, bottomY)},
        {Vector2.new(right, bottomY), Vector2.new(right, bottomY - len)},
    }

    for i = 1, 8 do
        local line = lines[i]
        if line then
            line.From = corners[i][1]
            line.To = corners[i][2]
            line.Color = color
            line.Visible = true
        end
    end
end

local function updateESPForCharacter(character)
    if not character then return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local data = createESPData(character)
    local hp = humanoid and humanoid.Health or character:GetAttribute("Health") or 100
    local isAlive = hp > 0
    local enemy = isEnemy(character, true)
    local teammate = isTeammate(character)
    local espPass = not SETTINGS.ESP.TeamCheck or enemy
    local chamsPass = not SETTINGS.Chams.TeamCheck or enemy

    local wantESP = SETTINGS.ESP.Enabled and isAlive and espPass
    local wantChams = SETTINGS.Chams.Enabled and isAlive and chamsPass
    local wantSkel = SETTINGS.Skeleton.Enabled and isAlive and espPass

    if (not wantESP and not wantChams and not wantSkel) then
        hideESP(data); return
    end

    local camera = Workspace.CurrentCamera
    if not camera then hideESP(data); return end

    local head = character:FindFirstChild("Head")
    local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso")
    if not root then hideESP(data); return end

    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local dist = myRoot and (root.Position - myRoot.Position).Magnitude or 0
    if dist > SETTINGS.ESP.MaxDistance then hideESP(data); return end

    local displayColor = teammate and SETTINGS.ESP.FriendlyColor or SETTINGS.ESP.EnemyColor
    local chamsColor = teammate and SETTINGS.Chams.FriendlyColor or SETTINGS.Chams.EnemyColor

    local top3D = (head and head.Position or root.Position) + Vector3.new(0, 0.5, 0)
    local bot3D = root.Position - Vector3.new(0, 2.5, 0)
    
    local ok1, topPos, topOn = pcall(function() return camera:WorldToViewportPoint(top3D) end)
    local ok2, botPos, botOn = pcall(function() return camera:WorldToViewportPoint(bot3D) end)

    if not ok1 or not ok2 or (not topOn and not botOn) then hideESP(data); return end

    local height = math.max(18, math.abs(botPos.Y - topPos.Y))
    local width = math.max(10, height * 0.5)
    local left = topPos.X - width / 2
    local topY = topPos.Y
    local right = left + width
    local bottomY = topY + height

    if wantESP then
        
        if SETTINGS.ESP.Boxes then
            if SETTINGS.ESP.BoxStyle == "Corner" and data.CornerLines then
                if data.Box then data.Box.Visible = false end
                setCornerBox(data.CornerLines, left, topY, right, bottomY, displayColor)
            else
                if data.CornerLines then
                    for _, l in next, data.CornerLines do l.Visible = false end
                end
                data.Box.PointA = Vector2.new(left, topY)
                data.Box.PointB = Vector2.new(right, topY)
                data.Box.PointC = Vector2.new(right, bottomY)
                data.Box.PointD = Vector2.new(left, bottomY)
                data.Box.Color = displayColor
                data.Box.Visible = true
            end
        else
            if data.Box then data.Box.Visible = false end
            if data.CornerLines then
                for _, l in next, data.CornerLines do l.Visible = false end
            end
        end

        
        if SETTINGS.ESP.Names then
            local txt = character.Name
            local player = Players:GetPlayerFromCharacter(character)
            if player then txt = player.DisplayName or player.Name end
            if isPriorityCharacter(character) then
                txt = "[P] " .. txt
            end
            
            if SETTINGS.ESP.Distance then
                txt = string.format("%s [%dm]", txt, math.floor(dist))
            end
            
            data.Label.Text = txt
            data.Label.Position = Vector2.new((left + right) / 2, topY - 16)
            data.Label.Color = displayColor
            data.Label.Visible = true
        else
            data.Label.Visible = false
        end

        if data.WeaponLabel then
            if SETTINGS.ESP.Weapon then
                local weaponName = getCharacterWeaponName(character)
                if weaponName then
                    data.WeaponLabel.Text = weaponName
                    data.WeaponLabel.Position = Vector2.new((left + right) / 2, bottomY + 2)
                    data.WeaponLabel.Color = displayColor
                    data.WeaponLabel.Visible = true
                else
                    data.WeaponLabel.Visible = false
                end
            else
                data.WeaponLabel.Visible = false
            end
        end

        
        if data.HealthBarBg and data.HealthBarFill then
            if SETTINGS.ESP.HealthBar then
                local hp = humanoid and humanoid.Health or character:GetAttribute("Health") or 100
                local maxHp = humanoid and humanoid.MaxHealth or character:GetAttribute("MaxHealth") or 100
                
                local pct = math.clamp(hp / maxHp, 0, 1)
                local bw = 3
                local bx = left - bw - 3
                data.HealthBarBg.Position = Vector2.new(bx, topY)
                data.HealthBarBg.Size = Vector2.new(bw, height)
                data.HealthBarBg.Visible = true
                local fh = height * pct
                data.HealthBarFill.Position = Vector2.new(bx, topY + (height - fh))
                data.HealthBarFill.Size = Vector2.new(bw, fh)
                data.HealthBarFill.Color = Color3.fromRGB(
                    math.floor(255 * (1 - pct)),
                    math.floor(255 * pct), 0)
                data.HealthBarFill.Visible = true
            else
                data.HealthBarBg.Visible = false
                data.HealthBarFill.Visible = false
            end
        end

        
        if data.Tracer then
            if SETTINGS.ESP.Tracers then
                local vs = camera.ViewportSize
                data.Tracer.From = Vector2.new(vs.X / 2, vs.Y)
                data.Tracer.To = Vector2.new(botPos.X, botPos.Y)
                data.Tracer.Color = displayColor
                data.Tracer.Visible = true
            else
                data.Tracer.Visible = false
            end
        end

        
        if data.Snapline then
            if SETTINGS.ESP.Snaplines and head then
                local ok, hp = pcall(function() return camera:WorldToViewportPoint(head.Position) end)
                if ok then
                    local vs = camera.ViewportSize
                    data.Snapline.From = Vector2.new(vs.X / 2, vs.Y / 2)
                    data.Snapline.To = Vector2.new(hp.X, hp.Y)
                    data.Snapline.Color = displayColor
                    data.Snapline.Visible = true
                end
            else
                data.Snapline.Visible = false
            end
        end
    else
        if data.Box then data.Box.Visible = false end
        if data.CornerLines then for _, l in next, data.CornerLines do l.Visible = false end end
        if data.Label then data.Label.Visible = false end
        if data.WeaponLabel then data.WeaponLabel.Visible = false end
        if data.HealthBarBg then data.HealthBarBg.Visible = false end
        if data.HealthBarFill then data.HealthBarFill.Visible = false end
        if data.Tracer then data.Tracer.Visible = false end
        if data.Snapline then data.Snapline.Visible = false end
    end

    if data.Bones and #data.Bones > 0 then
        if wantSkel then
            for i, conn in next, bone_links do
                local pA = character:FindFirstChild(conn[1])
                local pB = character:FindFirstChild(conn[2])
                if pA and pB then
                    local okA, sA, onA = pcall(function() return camera:WorldToViewportPoint(pA.Position) end)
                    local okB, sB, onB = pcall(function() return camera:WorldToViewportPoint(pB.Position) end)
                    if okA and okB and onA and onB then
                        data.Bones[i].From = Vector2.new(sA.X, sA.Y)
                        data.Bones[i].To = Vector2.new(sB.X, sB.Y)
                        data.Bones[i].Color = SETTINGS.Skeleton.BoneColor
                        data.Bones[i].Visible = true
                    else
                        data.Bones[i].Visible = false
                    end
                else
                    data.Bones[i].Visible = false
                end
            end
        else
            for _, b in next, data.Bones do b.Visible = false end
        end
    end

    if wantChams then
        if not data.Highlight then
            local hl = Instance.new("Highlight")
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            data.Highlight = hl
        end
        data.Highlight.Adornee = character
        data.Highlight.FillColor = chamsColor
        data.Highlight.FillTransparency = SETTINGS.Chams.FillTransparency
        data.Highlight.OutlineColor = chamsColor
        data.Highlight.OutlineTransparency = SETTINGS.Chams.OutlineTransparency
        data.Highlight.Enabled = true
        if not data.Highlight.Parent then
            pcall(function() data.Highlight.Parent = game:GetService("CoreGui") end)
            if not data.Highlight.Parent then data.Highlight.Parent = Workspace end
        end
    else
        if data.Highlight then data.Highlight.Enabled = false end
    end
end

local function updateAllESP()
    local seen = {}
    for _, char in next, getAllEntities() do
        if char ~= LocalPlayer.Character then
            seen[char] = true
            updateESPForCharacter(char)
        end
    end
    
    for char, data in next, esp_data do
        if not seen[char] then
            hideESP(data)
            if not char.Parent then destroyESPData(char) end
        end
    end
end

local Window = Library:Window({
    Name = "PookHook",
    Bind = Enum.KeyCode.RightAlt,
    Visible = true,
    HasTabs = true,
})

local TabAimbot = Window:Tab({ Name = "Aimbot" })

local CamAimSection = TabAimbot:Section({ Name = "Camera Aimbot", Side = "Left", Size = 160 })
CamAimSection:Toggle({ Name = "Enabled", Default = SETTINGS.Aimbot.Enabled, Callback = function(v) SETTINGS.Aimbot.Enabled = v end })
CamAimSection:Keybind({ Name = "Aim Key", Default = SETTINGS.Aimbot.AimKey, UseKey = true, Mode = "Always", Callback = function(v) if typeof(v) == "EnumItem" then SETTINGS.Aimbot.AimKey = v end end })
CamAimSection:Slider({ Name = "Smoothness", Default = SETTINGS.Aimbot.Smoothness, Min = 1, Max = 10, Callback = function(v) SETTINGS.Aimbot.Smoothness = v end })
CamAimSection:Toggle({ Name = "Sticky Aim", Default = SETTINGS.Aimbot.Sticky, Callback = function(v) SETTINGS.Aimbot.Sticky = v end })

local CamTargetSection = TabAimbot:Section({ Name = "Camera Targeting", Side = "Left", Size = 320 })
CamTargetSection:Dropdown({ Name = "Target Part", Options = {"Head", "HumanoidRootPart", "UpperTorso", "Closest"}, Default = SETTINGS.Aimbot.TargetPart, Callback = function(v) SETTINGS.Aimbot.TargetPart = v end })
CamTargetSection:Dropdown({ Name = "Priority", Options = {"Crosshair", "Distance", "Lowest HP"}, Default = SETTINGS.Aimbot.Priority, Callback = function(v) SETTINGS.Aimbot.Priority = v end })
CamTargetSection:Slider({ Name = "Prediction", Default = SETTINGS.Aimbot.Prediction, Min = 0, Max = 100, Suffix = "%", Callback = function(v) SETTINGS.Aimbot.Prediction = v end })
CamTargetSection:Toggle({ Name = "Team Check", Default = SETTINGS.Aimbot.TeamCheck, Callback = function(v) SETTINGS.Aimbot.TeamCheck = v end })
CamTargetSection:Toggle({ Name = "Wall Check", Default = SETTINGS.Aimbot.WallCheck, Callback = function(v) SETTINGS.Aimbot.WallCheck = v end })
CamTargetSection:Slider({ Name = "Max Distance", Default = SETTINGS.Aimbot.MaxDistance, Min = 100, Max = 5000, Callback = function(v) SETTINGS.Aimbot.MaxDistance = v end })
CamTargetSection:Toggle({ Name = "Show FOV Circle", Default = SETTINGS.Aimbot.ShowFOV, Callback = function(v) SETTINGS.Aimbot.ShowFOV = v end })
CamTargetSection:Toggle({ Name = "Fill FOV", Default = SETTINGS.Aimbot.FillFOV, Callback = function(v) SETTINGS.Aimbot.FillFOV = v end })
CamTargetSection:Slider({ Name = "Fill Transparency", Default = math.floor(SETTINGS.Aimbot.FOVFillTransparency * 100), Min = 0, Max = 100, Suffix = " %", Callback = function(v) SETTINGS.Aimbot.FOVFillTransparency = v / 100 end })
CamTargetSection:Slider({ Name = "FOV", Default = SETTINGS.Aimbot.FOV, Min = 10, Max = 1000, Callback = function(v) SETTINGS.Aimbot.FOV = v end })
CamTargetSection:Colorpicker({ Name = "FOV Color", Default = SETTINGS.Aimbot.FOVColor, Callback = function(c) SETTINGS.Aimbot.FOVColor = c end })

local SASection = TabAimbot:Section({ Name = "Silent Aim", Side = "Right", Size = 360 })
SASection:Label({ Name = "Hook: " .. silentHookStatus })
SASection:Toggle({ Name = "Enabled", Default = SETTINGS.SilentAim.Enabled, Callback = function(v) SETTINGS.SilentAim.Enabled = v end })
SASection:Dropdown({ Name = "Target Part", Options = {"Head", "HumanoidRootPart"}, Default = SETTINGS.SilentAim.TargetPart, Callback = function(v) SETTINGS.SilentAim.TargetPart = v end })
SASection:Toggle({ Name = "Team Check", Default = SETTINGS.SilentAim.TeamCheck, Callback = function(v) SETTINGS.SilentAim.TeamCheck = v end })
SASection:Toggle({ Name = "Wall Check", Default = SETTINGS.SilentAim.WallCheck, Callback = function(v) SETTINGS.SilentAim.WallCheck = v end })
SASection:Toggle({ Name = "Show FOV Circle", Default = SETTINGS.SilentAim.ShowFOV, Callback = function(v) SETTINGS.SilentAim.ShowFOV = v end })
SASection:Toggle({ Name = "Fill FOV", Default = SETTINGS.SilentAim.FillFOV, Callback = function(v) SETTINGS.SilentAim.FillFOV = v end })
SASection:Slider({ Name = "Fill Transparency", Default = math.floor(SETTINGS.SilentAim.FOVFillTransparency * 100), Min = 0, Max = 100, Suffix = " %", Callback = function(v) SETTINGS.SilentAim.FOVFillTransparency = v / 100 end })
SASection:Slider({ Name = "FOV", Default = SETTINGS.SilentAim.FOV, Min = 10, Max = 1000, Callback = function(v) SETTINGS.SilentAim.FOV = v end })
SASection:Colorpicker({ Name = "FOV Color", Default = SETTINGS.SilentAim.FOVColor, Callback = function(c) SETTINGS.SilentAim.FOVColor = c end })








local function findPlayerProfile()
    local gc = getgc and getgc(true) or {}
    for _, obj in next, gc do
        if type(obj) == "table" then
            local ci = rawget(obj, "CosmeticInventory")
            local ec = rawget(obj, "EquippedCosmetics")
            local wallet = rawget(obj, "Wallet")
            if ci and type(ci) == "table" and ec and type(ec) == "table" and wallet and type(wallet) == "table" then
                return obj
            end
        end
    end
    return nil
end


local function findLoadoutController()
    local gc = getgc and getgc(true) or {}
    for _, obj in next, gc do
        if type(obj) == "table" then
            local ows = rawget(obj, "OwnedWeaponSkins")
            local refresh = rawget(obj, "refreshOwnedCosmeticsCache")
            if ows and type(ows) == "table" and refresh and type(refresh) == "function" then
                return obj
            end
        end
    end
    return nil
end


local function getAllCosmeticIds()
    local cosmeticIds = {}
    
    local success, SkinRegistry = pcall(function()
        local rs = game:GetService("ReplicatedStorage")
        return require(rs:WaitForChild("Shared"):WaitForChild("SkinRegistry"))
    end)
    
    if success and type(SkinRegistry) == "table" then
        for key, value in next, SkinRegistry do
            if type(key) == "string" and key:find("_") and not key:find("CASE_") and not key:find("SPRAY_") and not key:find("POSE_") then
                cosmeticIds[key] = true
            end
        end

    else

    end
    
    return cosmeticIds
end


local function unlockAllSkins()

    local profile = findPlayerProfile()
    if not profile then

        return false, "Profile not found"
    end

    local cosmeticInv = rawget(profile, "CosmeticInventory")
    if not cosmeticInv then

        return false, "CosmeticInventory not found"
    end
    
    
    local allIds = getAllCosmeticIds()
    local injected = 0
    local alreadyOwned = 0
    
    for cosmeticId in next, allIds do
        
        local owned = false
        for _, entry in next, cosmeticInv do
            if type(entry) == "table" and rawget(entry, "CosmeticId") == cosmeticId then
                owned = true
                break
            end
        end
        
        if not owned then
            
            local fakeKey = cosmeticId
            
            cosmeticInv[fakeKey] = {
                ObtainedAt = os.time(),
                ObtainedFrom = {
                    Id = "unlock_all",
                    Type = "Grant",
                },
                CosmeticId = cosmeticId,
                ItemId = cosmeticId,
                Variant = cosmeticId:match("^[^_]+_(.+)$") or "",
                BaseId = cosmeticId:match("^([^_]+)_") or cosmeticId,
            }
            injected = injected + 1
        else
            alreadyOwned = alreadyOwned + 1
        end
    end

    local loadoutCtrl = findLoadoutController()
    if loadoutCtrl then

        local refresh = rawget(loadoutCtrl, "refreshOwnedCosmeticsCache")
        if refresh then
            pcall(refresh, loadoutCtrl)

        end
        
        
        if rawget(loadoutCtrl, "_cosmeticCacheDirty") ~= nil then
            loadoutCtrl._cosmeticCacheDirty = true
        end
    end
    
    
    if loadoutCtrl and not rawget(loadoutCtrl, "_isPoopHooked") then
        loadoutCtrl._isPoopHooked = true
        
        
        local function refreshUI()
            if rawget(loadoutCtrl, "refreshOwnedCosmeticsCache") then
                pcall(rawget(loadoutCtrl, "refreshOwnedCosmeticsCache"), loadoutCtrl)
            end
            if rawget(loadoutCtrl, "_cosmeticCacheDirty") ~= nil then
                loadoutCtrl._cosmeticCacheDirty = true
            end
            
            
            if rawget(loadoutCtrl, "rebuildLoadoutUI") then
                pcall(rawget(loadoutCtrl, "rebuildLoadoutUI"), loadoutCtrl)
            end
            if rawget(loadoutCtrl, "view_weapon") then
                pcall(function() loadoutCtrl:view_weapon() end)
            end
            
            
            local gc = getgc and getgc(true) or {}
            for _, v in next, gc do
                if type(v) == "table" and rawget(v, "_cosmeticCacheDirty") ~= nil then
                    v._cosmeticCacheDirty = true
                end
            end
        end

        
        if rawget(loadoutCtrl, "isItemUnlocked") and type(rawget(loadoutCtrl, "isItemUnlocked")) == "function" then
            local oldIsUnlocked = rawget(loadoutCtrl, "isItemUnlocked")
            loadoutCtrl.isItemUnlocked = function(self, itemId, ...)
                
                if type(itemId) == "string" and not itemId:find("CASE_") then
                    return true
                end
                return oldIsUnlocked(self, itemId, ...)
            end

        end
        
        
        if rawget(loadoutCtrl, "applySkin") and type(rawget(loadoutCtrl, "applySkin")) == "function" then
            local oldApply = rawget(loadoutCtrl, "applySkin")
            loadoutCtrl.applySkin = function(self, slotName, itemId, ...)

                local isFake = false
                if type(itemId) == "string" and profile then
                    local ec = rawget(profile, "EquippedCosmetics")
                    local inv = rawget(profile, "CosmeticInventory")
                    if inv and inv[itemId] and type(inv[itemId]) == "table" then
                        local obtained = rawget(inv[itemId], "ObtainedFrom")
                        if obtained and obtained.Id == "unlock_all" then
                            isFake = true
                        end
                    end
                    
                    if isFake and ec and type(ec) == "table" then
                        local cosmeticId = itemId 
                        local specificWeaponType = cosmeticId:match("^([^_]+)_")
                        
                        local isGlove = (slotName == "Sports" or slotName == "Wraps" or slotName == "Strapped" or slotName == "Glove" or slotName == "Gloves")
                        if not isGlove and specificWeaponType then
                            isGlove = (specificWeaponType == "Sports" or specificWeaponType == "Wraps" or specificWeaponType == "Strapped" or specificWeaponType == "Glove" or specificWeaponType == "Gloves")
                        end
                        
                        if isGlove then
                            ec["Glove"] = cosmeticId
                            ec["Gloves"] = cosmeticId
                            ec[slotName] = cosmeticId
                            if specificWeaponType then
                                ec[specificWeaponType] = cosmeticId
                            end
                            
                            
                            local ws = rawget(ec, "WeaponSkins")
                            if ws then
                                ws[slotName] = cosmeticId
                                if specificWeaponType then
                                    ws[specificWeaponType] = cosmeticId
                                end
                            end
                        else
                            local ws = rawget(ec, "WeaponSkins")
                            if ws then
                                ws[slotName] = cosmeticId
                                if specificWeaponType then
                                    ws[specificWeaponType] = cosmeticId
                                end
                            end
                        end
                        if Library and type(Library.Flags) == "table" then
                            Library.Flags["SavedSkin_" .. tostring(slotName)] = cosmeticId
                            if specificWeaponType then
                                Library.Flags["SavedSkin_" .. tostring(specificWeaponType)] = cosmeticId
                            end
                        end
                        
                        pcall(refreshUI)
                        return true 
                    end
                end
                return oldApply(self, slotName, itemId, ...)
            end

            getgenv().PukHook_ApplySkin = function(slot, skin)
                if rawget(loadoutCtrl, "applySkin") then
                    pcall(function() loadoutCtrl:applySkin(slot, skin) end)
                end
            end
            
            if Library and type(Library.Flags) == "table" then
                for k, v in next, Library.Flags do
                    if type(k) == "string" and k:sub(1, 10) == "SavedSkin_" then
                        getgenv().PukHook_ApplySkin(k:sub(11), v)
                    end
                end
            end
        end
        
        
        if rawget(loadoutCtrl, "updateSlot") and type(rawget(loadoutCtrl, "updateSlot")) == "function" then
            local oldUpdateSlot = rawget(loadoutCtrl, "updateSlot")
            loadoutCtrl.updateSlot = function(self, slotName, itemId, ...)
                if type(itemId) == "string" then
                    local isFakeSkin = (itemId:sub(1, 7) == "UNLOCK_")
                    local isBaseWeapon = (slotName == "Melee" or slotName == "Primary" or slotName == "Secondary" or slotName == "Utility")
                    
                    if isFakeSkin or isBaseWeapon then

                        if profile and isBaseWeapon then
                            local eq = rawget(profile, "Equipped")
                            if eq and type(eq) == "table" then
                                eq[slotName] = itemId
                            end
                            refreshUI()
                        end
                        return true
                    end
                end
                
                
                local success, result = pcall(oldUpdateSlot, self, slotName, itemId, ...)
                if not success then

                    return true
                end
                return result
            end

        end
    end
    
    return true, "Unlocked " .. injected .. " skins! (" .. alreadyOwned .. " already owned)"
end




local TabVisuals = Window:Tab({ Name = "Visuals" })
local VisualsCategory = TabVisuals:Section({ Name = "Category", Side = "Left", Size = 120 })

local ESPSection = TabVisuals:Section({ Name = "ESP", Side = "Left", Size = 360 })
ESPSection:Toggle({ Name = "Enabled", Default = SETTINGS.ESP.Enabled, Callback = function(v)
    SETTINGS.ESP.Enabled = v
    if not v then for char, data in next, esp_data do hideESP(data) end end
end })
ESPSection:Toggle({ Name = "Boxes", Default = SETTINGS.ESP.Boxes, Callback = function(v) SETTINGS.ESP.Boxes = v end })
ESPSection:Dropdown({ Name = "Box Style", Options = {"Full", "Corner"}, Default = SETTINGS.ESP.BoxStyle, Callback = function(v) SETTINGS.ESP.BoxStyle = v end })
ESPSection:Toggle({ Name = "Names", Default = SETTINGS.ESP.Names, Callback = function(v) SETTINGS.ESP.Names = v end })
ESPSection:Toggle({ Name = "Distance", Default = SETTINGS.ESP.Distance, Callback = function(v) SETTINGS.ESP.Distance = v end })
ESPSection:Toggle({ Name = "Weapon", Default = SETTINGS.ESP.Weapon, Callback = function(v) SETTINGS.ESP.Weapon = v end })
ESPSection:Toggle({ Name = "Health Bar", Default = SETTINGS.ESP.HealthBar, Callback = function(v) SETTINGS.ESP.HealthBar = v end })
ESPSection:Toggle({ Name = "Tracers", Default = SETTINGS.ESP.Tracers, Callback = function(v) SETTINGS.ESP.Tracers = v end })
ESPSection:Toggle({ Name = "Snaplines", Default = SETTINGS.ESP.Snaplines, Callback = function(v) SETTINGS.ESP.Snaplines = v end })
ESPSection:Slider({ Name = "Max Distance", Default = SETTINGS.ESP.MaxDistance, Min = 100, Max = 3000, Suffix = "", Callback = function(v) SETTINGS.ESP.MaxDistance = v end })
ESPSection:Toggle({ Name = "Team Check", Default = SETTINGS.ESP.TeamCheck, Callback = function(v) SETTINGS.ESP.TeamCheck = v end })
ESPSection:Colorpicker({ Name = "Enemy Color", Default = SETTINGS.ESP.EnemyColor, Callback = function(c) SETTINGS.ESP.EnemyColor = c end })
ESPSection:Colorpicker({ Name = "Friendly Color", Default = SETTINGS.ESP.FriendlyColor, Callback = function(c) SETTINGS.ESP.FriendlyColor = c end })

local HUDSection = TabVisuals:Section({ Name = "HUD", Side = "Left", Size = 340 })
HUDSection:Toggle({ Name = "Watermark", Default = SETTINGS.HUD.Watermark, Callback = function(v) SETTINGS.HUD.Watermark = v end })
HUDSection:Toggle({ Name = "Keybind List", Default = SETTINGS.HUD.KeybindList, Callback = function(v) SETTINGS.HUD.KeybindList = v end })
HUDSection:Toggle({ Name = "Crosshair", Default = SETTINGS.HUD.Crosshair, Callback = function(v) SETTINGS.HUD.Crosshair = v end })
HUDSection:Slider({ Name = "Crosshair Size", Default = SETTINGS.HUD.CrosshairSize, Min = 2, Max = 30, Callback = function(v) SETTINGS.HUD.CrosshairSize = v end })
HUDSection:Slider({ Name = "Crosshair Gap", Default = SETTINGS.HUD.CrosshairGap, Min = 0, Max = 20, Callback = function(v) SETTINGS.HUD.CrosshairGap = v end })
HUDSection:Slider({ Name = "Crosshair Thickness", Default = SETTINGS.HUD.CrosshairThickness, Min = 1, Max = 4, Callback = function(v) SETTINGS.HUD.CrosshairThickness = v end })
HUDSection:Colorpicker({ Name = "Crosshair Color", Default = SETTINGS.HUD.CrosshairColor, Callback = function(c) SETTINGS.HUD.CrosshairColor = c end })
HUDSection:Toggle({ Name = "Target Indicator", Default = SETTINGS.HUD.TargetIndicator, Callback = function(v) SETTINGS.HUD.TargetIndicator = v end })
HUDSection:Colorpicker({ Name = "Target Color", Default = SETTINGS.HUD.TargetIndicatorColor, Callback = function(c) SETTINGS.HUD.TargetIndicatorColor = c end })
HUDSection:Toggle({ Name = "Offscreen Arrows", Default = SETTINGS.HUD.OffscreenArrows, Callback = function(v) SETTINGS.HUD.OffscreenArrows = v end })
HUDSection:Slider({ Name = "Arrow Size", Default = SETTINGS.HUD.ArrowSize, Min = 6, Max = 30, Callback = function(v) SETTINGS.HUD.ArrowSize = v end })
HUDSection:Slider({ Name = "Arrow Radius", Default = SETTINGS.HUD.ArrowRadius, Min = 40, Max = 300, Callback = function(v) SETTINGS.HUD.ArrowRadius = v end })
HUDSection:Colorpicker({ Name = "Arrow Color", Default = SETTINGS.HUD.ArrowColor, Callback = function(c) SETTINGS.HUD.ArrowColor = c end })

local ChamsSection = TabVisuals:Section({ Name = "Chams", Side = "Right", Size = 220 })
ChamsSection:Toggle({ Name = "Enabled", Default = SETTINGS.Chams.Enabled, Callback = function(v)
    SETTINGS.Chams.Enabled = v
    if not v then for _, d in next, esp_data do if d.Highlight then d.Highlight.Enabled = false end end end
end })
ChamsSection:Slider({ Name = "Fill Transparency", Default = math.floor(SETTINGS.Chams.FillTransparency * 100), Min = 0, Max = 100, Suffix = " %", Callback = function(v) SETTINGS.Chams.FillTransparency = v / 100 end })
ChamsSection:Slider({ Name = "Outline Transparency", Default = math.floor(SETTINGS.Chams.OutlineTransparency * 100), Min = 0, Max = 100, Suffix = " %", Callback = function(v) SETTINGS.Chams.OutlineTransparency = v / 100 end })
ChamsSection:Toggle({ Name = "Team Check", Default = SETTINGS.Chams.TeamCheck, Callback = function(v) SETTINGS.Chams.TeamCheck = v end })
ChamsSection:Colorpicker({ Name = "Enemy Color", Default = SETTINGS.Chams.EnemyColor, Callback = function(c) SETTINGS.Chams.EnemyColor = c end })
ChamsSection:Colorpicker({ Name = "Friendly Color", Default = SETTINGS.Chams.FriendlyColor, Callback = function(c) SETTINGS.Chams.FriendlyColor = c end })

local SkelSection = TabVisuals:Section({ Name = "Skeleton", Side = "Right", Size = 90 })
SkelSection:Toggle({ Name = "Enabled", Default = SETTINGS.Skeleton.Enabled, Callback = function(v)
    SETTINGS.Skeleton.Enabled = v
    if not v then for _, d in next, esp_data do if d.Bones then for _, b in next, d.Bones do b.Visible = false end end end end
end })
SkelSection:Colorpicker({ Name = "Bone Color", Default = SETTINGS.Skeleton.BoneColor, Callback = function(c) SETTINGS.Skeleton.BoneColor = c end })

local WorldSection = TabVisuals:Section({ Name = "World", Side = "Left", Size = 310 })

WorldSection:Toggle({ Name = "Enable Custom Lighting", Default = SETTINGS.World.LightingEnabled, Callback = function(v) SETTINGS.World.LightingEnabled = v end })
WorldSection:Slider({ Name = "Brightness", Default = SETTINGS.World.Brightness * 10, Min = 0, Max = 100, Callback = function(v) SETTINGS.World.Brightness = v / 10 end })
WorldSection:Colorpicker({ Name = "Ambient Color", Default = SETTINGS.World.Ambient, Callback = function(c) SETTINGS.World.Ambient = c end })
WorldSection:Colorpicker({ Name = "Outdoor Ambient", Default = SETTINGS.World.OutdoorAmbient, Callback = function(c) SETTINGS.World.OutdoorAmbient = c end })

WorldSection:Toggle({ Name = "Enable Fog Changer", Default = SETTINGS.World.FogEnabled, Callback = function(v) SETTINGS.World.FogEnabled = v end })
WorldSection:Slider({ Name = "Fog Start", Default = SETTINGS.World.FogStart, Min = 0, Max = 5000, Callback = function(v) SETTINGS.World.FogStart = v end })
WorldSection:Slider({ Name = "Fog End", Default = SETTINGS.World.FogEnd, Min = 0, Max = 100000, Callback = function(v) SETTINGS.World.FogEnd = v end })
WorldSection:Colorpicker({ Name = "Fog Color", Default = SETTINGS.World.FogColor, Callback = function(c) SETTINGS.World.FogColor = c end })

local SkySection = TabVisuals:Section({ Name = "World: Sky & Weather", Side = "Right", Size = 310 })

local origSky = nil
local origAtmosphere = nil
local skies = {
    ["Purple Nebula"] = {Bk="rbxassetid://159454299",Dn="rbxassetid://159454296",Ft="rbxassetid://159454293",Lf="rbxassetid://159454286",Rt="rbxassetid://159454300",Up="rbxassetid://159454288"},
    ["Night Sky"] = {Bk="rbxassetid://12064107",Dn="rbxassetid://12064152",Ft="rbxassetid://12064121",Lf="rbxassetid://12063984",Rt="rbxassetid://12064115",Up="rbxassetid://12064131"},
    ["Pink Daylight"] = {Bk="rbxassetid://271042516",Dn="rbxassetid://271077243",Ft="rbxassetid://271042556",Lf="rbxassetid://271042310",Rt="rbxassetid://271042467",Up="rbxassetid://271077958"},
    ["Morning Glow"] = {Bk="rbxassetid://1417494030",Dn="rbxassetid://1417494146",Ft="rbxassetid://1417494253",Lf="rbxassetid://1417494402",Rt="rbxassetid://1417494499",Up="rbxassetid://1417494643"},
    ["Setting Sun"] = {Bk="rbxassetid://626460377",Dn="rbxassetid://626460216",Ft="rbxassetid://626460513",Lf="rbxassetid://626473032",Rt="rbxassetid://626458639",Up="rbxassetid://626460625"},
    ["Fade Blue"] = {Bk="rbxassetid://153695414",Dn="rbxassetid://153695352",Ft="rbxassetid://153695452",Lf="rbxassetid://153695320",Rt="rbxassetid://153695383",Up="rbxassetid://153695471"},
    ["Elegant Morning"] = {Bk="rbxassetid://153767241",Dn="rbxassetid://153767216",Ft="rbxassetid://153767266",Lf="rbxassetid://153767200",Rt="rbxassetid://153767231",Up="rbxassetid://153767288"},
    ["Neptune"] = {Bk="rbxassetid://218955819",Dn="rbxassetid://218953419",Ft="rbxassetid://218954524",Lf="rbxassetid://218958493",Rt="rbxassetid://218957134",Up="rbxassetid://218950090"},
    ["Redshift"] = {Bk="rbxassetid://401664839",Dn="rbxassetid://401664862",Ft="rbxassetid://401664960",Lf="rbxassetid://401664881",Rt="rbxassetid://401664901",Up="rbxassetid://401664936"},
    ["Aesthetic Night"] = {Bk="rbxassetid://1045964490",Dn="rbxassetid://1045964368",Ft="rbxassetid://1045964655",Lf="rbxassetid://1045964655",Rt="rbxassetid://1045964655",Up="rbxassetid://1045962969"},
    ["Gloomy Gray"] = {Bk="rbxassetid://4495864450",Dn="rbxassetid://4495864887",Ft="rbxassetid://4495865458",Lf="rbxassetid://4495866035",Rt="rbxassetid://4495866584",Up="rbxassetid://4495867486"},
    ["Light Within Dark"] = {Bk="rbxassetid://15502511288",Dn="rbxassetid://15502508460",Ft="rbxassetid://15502510289",Lf="rbxassetid://15502507918",Rt="rbxassetid://15502509398",Up="rbxassetid://15502511911"},
    ["Green Space"] = {Bk="rbxassetid://16823270864",Dn="rbxassetid://16823272150",Ft="rbxassetid://16823273508",Lf="rbxassetid://16823274898",Rt="rbxassetid://16823276281",Up="rbxassetid://16823277547"},
    ["The Winter"] = {Bk="rbxassetid://7307273436",Dn="rbxassetid://7307275898",Ft="rbxassetid://7307282434",Lf="rbxassetid://7307284944",Rt="rbxassetid://7307287254",Up="rbxassetid://7307290025"},
    ["Oblivion"] = {Bk="rbxassetid://16642312709",Dn="rbxassetid://16642313526",Ft="rbxassetid://16642314757",Lf="rbxassetid://16642315809",Rt="rbxassetid://16642317038",Up="rbxassetid://16642318139"},
    ["Final Bloodmoon"] = {Bk="rbxassetid://15493709538",Dn="rbxassetid://15493710499",Ft="rbxassetid://15493711616",Lf="rbxassetid://15493712720",Rt="rbxassetid://15493713902",Up="rbxassetid://15493714708"},
    ["Clouds"] = {Bk="rbxassetid://570557514",Dn="rbxassetid://570557775",Ft="rbxassetid://570557559",Lf="rbxassetid://570557620",Rt="rbxassetid://570557672",Up="rbxassetid://570557727"},
    ["Twilight"] = {Bk="rbxassetid://264908339",Dn="rbxassetid://264907909",Ft="rbxassetid://264909420",Lf="rbxassetid://264909758",Rt="rbxassetid://264908886",Up="rbxassetid://264907379"},
    ["Red Mountain"] = {Bk="rbxassetid://6636457509",Dn="rbxassetid://6636457509",Ft="rbxassetid://6636457509",Lf="rbxassetid://6636457509",Rt="rbxassetid://6636457509",Up="rbxassetid://6636457509"},
    ["Cloudy Skies"] = {Bk="rbxassetid://252760981",Dn="rbxassetid://252763035",Ft="rbxassetid://252761439",Lf="rbxassetid://252760980",Rt="rbxassetid://252762652",Up="rbxassetid://252762652"},
    ["Dark Blue"] = {Bk="rbxassetid://30306692",Dn="rbxassetid://25901058",Ft="rbxassetid://30306730",Lf="rbxassetid://30306626",Rt="rbxassetid://30306665",Up="rbxassetid://30306603"},
}

local currentSkybox = "Default"
local lastSkybox = "Default"

SkySection:Dropdown({ Name = "Skybox", Options = {"Default", "Purple Nebula", "Night Sky", "Pink Daylight", "Morning Glow", "Setting Sun", "Fade Blue", "Elegant Morning", "Neptune", "Redshift", "Aesthetic Night", "Gloomy Gray", "Light Within Dark", "Green Space", "The Winter", "Oblivion", "Final Bloodmoon", "Clouds", "Twilight", "Red Mountain", "Cloudy Skies", "Dark Blue"}, Default = "Default", Callback = function(v)
    currentSkybox = v
    local Lighting = game:GetService("Lighting")
    local sky = Lighting:FindFirstChildOfClass("Sky")
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    
    if not origSky then
        origSky = {}
        if sky then
            origSky.SkyboxBk = sky.SkyboxBk
            origSky.SkyboxDn = sky.SkyboxDn
            origSky.SkyboxFt = sky.SkyboxFt
            origSky.SkyboxLf = sky.SkyboxLf
            origSky.SkyboxRt = sky.SkyboxRt
            origSky.SkyboxUp = sky.SkyboxUp
        end
    end
    if not origAtmosphere and atmosphere then
        origAtmosphere = atmosphere:Clone()
    end
    
    if v == "Default" then
        if atmosphere then atmosphere:Destroy() end
        if origAtmosphere then origAtmosphere:Clone().Parent = Lighting end
        if sky and origSky.SkyboxBk then
            sky.SkyboxBk = origSky.SkyboxBk
            sky.SkyboxDn = origSky.SkyboxDn
            sky.SkyboxFt = origSky.SkyboxFt
            sky.SkyboxLf = origSky.SkyboxLf
            sky.SkyboxRt = origSky.SkyboxRt
            sky.SkyboxUp = origSky.SkyboxUp
        end
    end
end })

SkySection:Slider({ Name = "Time of Day", Default = 14, Min = 0, Max = 24, Callback = function(v)
    game:GetService("Lighting").ClockTime = v
end })

local WEATHER_PRESETS = {
	["Snow"] = { Count = 120, Color = Color3.fromRGB(255,255,255), Size = Vector3.new(0.14,0.14,0.14), Speed = 18, Drift = 8, Transparency = 0.15, Material = Enum.Material.Neon },
	["Light Rain"] = { Count = 90, Color = Color3.fromRGB(150,190,255), Size = Vector3.new(0.035,2.8,0.035), Speed = 95, Drift = 3, Transparency = 0.25, Material = Enum.Material.Neon },
	["Heavy Rain"] = { Count = 170, Color = Color3.fromRGB(130,180,255), Size = Vector3.new(0.045,4.2,0.045), Speed = 145, Drift = 7, Transparency = 0.15, Material = Enum.Material.Neon },
	["Ash"] = { Count = 130, Color = Color3.fromRGB(255,120,45), Size = Vector3.new(0.22,0.22,0.22), Speed = 9, Drift = 20, Transparency = 0.2, Material = Enum.Material.Neon },
}
local currentWeather = "None"
local weatherParts = {}
local weatherFolder = Instance.new("Folder")
weatherFolder.Name = "WeatherFX"
weatherFolder.Parent = Workspace

local customWeather = { Count = 120, Speed = 18, Drift = 8, Transparency = 0.15, Material = Enum.Material.Neon, Size =  Vector3.new(0.14,0.14,0.14), Color = Color3.fromRGB(255,255,255) }

SkySection:Dropdown({ Name = "Weather", Options = {"None", "Snow", "Light Rain", "Heavy Rain", "Ash"}, Default = "None", Callback = function(v)
    currentWeather = v
    if v == "None" then
        for _, p in next, weatherParts do p:Destroy() end
        table.clear(weatherParts)
    elseif WEATHER_PRESETS[v] then
        customWeather.Count = WEATHER_PRESETS[v].Count
        customWeather.Speed = WEATHER_PRESETS[v].Speed
        customWeather.Drift = WEATHER_PRESETS[v].Drift
        customWeather.Transparency = WEATHER_PRESETS[v].Transparency
        customWeather.Material = WEATHER_PRESETS[v].Material
        customWeather.Size = WEATHER_PRESETS[v].Size
        customWeather.Color = WEATHER_PRESETS[v].Color
    end
end })

SkySection:Slider({ Name = "Weather Count", Default = 120, Min = 0, Max = 500, Callback = function(v) customWeather.Count = v end })
SkySection:Slider({ Name = "Weather Speed", Default = 18, Min = 0, Max = 200, Callback = function(v) customWeather.Speed = v end })
SkySection:Slider({ Name = "Weather Drift", Default = 8, Min = 0, Max = 50, Callback = function(v) customWeather.Drift = v end })
SkySection:Colorpicker({ Name = "Weather Color", Default = Color3.fromRGB(255,255,255), Callback = function(c) customWeather.Color = c end })



local TabMisc = Window:Tab({ Name = "Misc" })

local unlockStatus = "Not Applied"
local UnlockSection = TabMisc:Section({ Name = "Unlock All", Side = "Left", Size = 80 })

UnlockSection:Button({ Name = "Unlock Inventory", Callback = function()
    local ok, msg = unlockAllSkins()
    unlockStatus = tostring(msg)
    Library:Notification(unlockStatus, 3)
end })

local BHopSection = TabMisc:Section({ Name = "BHop", Side = "Left", Size = 200 })

local bhopEnabled = false
local bhopMethod = "Auto"
local bhopKey = Enum.KeyCode.Space

BHopSection:Toggle({ Name = "Enabled", Default = false, Callback = function(v) bhopEnabled = v end })
BHopSection:Dropdown({ Name = "Method", Options = {"Auto", "On Key", "Scroll"}, Default = "Auto", Callback = function(v) bhopMethod = v end })
BHopSection:Keybind({ Name = "BHop Key", Default = Enum.KeyCode.Space, UseKey = true, Mode = "Always", Callback = function(v)
    if typeof(v) == "EnumItem" then bhopKey = v end
end })

task.spawn(function()
    while task.wait() do
        if bhopEnabled then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hum and hrp then
                local onGround = hum.FloorMaterial ~= Enum.Material.Air
                if bhopMethod == "Auto" then
                    if onGround then
                        hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                elseif bhopMethod == "On Key" then
                    if UserInputService:IsKeyDown(bhopKey) and onGround then
                        hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                elseif bhopMethod == "Scroll" then
                    if onGround then
                        hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end
            end
        end
    end
end)

local PixelsurfSection = TabMisc:Section({ Name = "Movement Hacks", Side = "Right", Size = 480 })

local pixelsurfEnabled = false
local pixelsurfKey = Enum.KeyCode.T
local pixelsurfSpeed = 50
local pixelsurfHolding = false
local pixelsurfBV = nil

local function isTouchingWallSurf()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    
    local directions = {
        hrp.CFrame.LookVector,
        -hrp.CFrame.LookVector,
        hrp.CFrame.RightVector,
        -hrp.CFrame.RightVector,
    }
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {char}
    
    for _, dir in next, directions do
        local result = Workspace:Raycast(hrp.Position, dir * 3, params)
        if result then return true end
    end
    return false
end

PixelsurfSection:Toggle({ Name = "Pixelsurf Enabled", Default = false, Callback = function(v) pixelsurfEnabled = v end })
PixelsurfSection:Keybind({ Name = "Pixelsurf Key (Hold)", Default = Enum.KeyCode.T, UseKey = true, Mode = "Always", Callback = function(v)
    if typeof(v) == "EnumItem" then pixelsurfKey = v end
end })
PixelsurfSection:Slider({ Name = "Pixelsurf Speed", Default = 50, Min = 0, Max = 300, Callback = function(v) pixelsurfSpeed = v end })

local airstuckEnabled = false
local airstuckKey = Enum.KeyCode.G
local airstuckActive = false

PixelsurfSection:Toggle({ Name = "Airstuck Enabled", Default = false, Callback = function(v) airstuckEnabled = v end })
PixelsurfSection:Keybind({ Name = "Airstuck Key (Hold)", Default = Enum.KeyCode.G, UseKey = true, Mode = "Always", Callback = function(v)
    if typeof(v) == "EnumItem" then airstuckKey = v end
end })

task.spawn(function()
    while task.wait() do
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        
        if airstuckEnabled and hrp then
            if UserInputService:IsKeyDown(airstuckKey) then
                hrp.Anchored = true
                airstuckActive = true
            elseif airstuckActive then
                hrp.Anchored = false
                airstuckActive = false
            end
        elseif airstuckActive and hrp then
            hrp.Anchored = false
            airstuckActive = false
        end

        if pixelsurfEnabled and hrp and hum then
            local holding = UserInputService:IsKeyDown(pixelsurfKey)
            
            if holding then
                if not pixelsurfBV or not pcall(function() return pixelsurfBV.Parent end) then
                    pixelsurfBV = Instance.new("BodyVelocity")
                end
                
                if isTouchingWallSurf() then
                    pixelsurfBV.MaxForce = Vector3.new(1500, 1500, 1500)
                    pixelsurfBV.Velocity = hum.MoveDirection * pixelsurfSpeed
                    pixelsurfBV.Parent = hrp
                else
                    pixelsurfBV.MaxForce = Vector3.new(0, 0, 0)
                    pixelsurfBV.Parent = nil
                end
            else
                if pixelsurfBV then
                    pcall(function()
                        pixelsurfBV.MaxForce = Vector3.new(0, 0, 0)
                        pixelsurfBV.Parent = nil
                    end)
                end
            end
        end
    end
end)

local edgebugEnabled = false
local edgebugKey = Enum.KeyCode.E
local edgebugDebounce = false
local strafedir = Vector3.new()

local function isTouchingWallEB()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end

    local offsets = {
        CFrame.new(1, 0, 0),
        CFrame.new(-1, 0, 0)
    }
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {char, Workspace:FindFirstChild("Ray_Ignore")}
    
    for _, offset in next, offsets do
        local targetPos = (hrp.CFrame * offset).Position
        local dir = (targetPos - hrp.Position).Unit * 1.8
        
        local result = Workspace:Raycast(hrp.Position, dir, params)
        if result then return true end
    end
    return false
end

PixelsurfSection:Toggle({ Name = "Edgebug Enabled", Default = false, Callback = function(v) edgebugEnabled = v end })
PixelsurfSection:Keybind({ Name = "Edgebug Key (Hold)", Default = Enum.KeyCode.E, UseKey = true, Mode = "Always", Callback = function(v)
    if typeof(v) == "EnumItem" then edgebugKey = v end
end })

task.spawn(function()
    while task.wait() do
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")

        if edgebugEnabled and UserInputService:IsKeyDown(edgebugKey) and hum and hrp then
            if not edgebugDebounce and hum:GetState() == Enum.HumanoidStateType.Landed then
                edgebugDebounce = true
                task.wait()
                
                local vel = hrp.Velocity
                hrp.Velocity = Vector3.new(vel.X * 1.8, -7, vel.Z * 1.8)
                
                local curVel = hrp.Velocity
                local moveDir = (strafedir - hrp.Position).Unit * hum.WalkSpeed
                if moveDir ~= moveDir then moveDir = Vector3.new() end 
                
                for i = 1, 4 do
                    task.wait()
                    hrp.Velocity = curVel + moveDir - Vector3.new(0, 2, 0)
                end
                
                task.wait()
                hrp.Velocity = hrp.Velocity * Vector3.new(1.8, 1, 1.8)
                
                task.delay(0.2, function()
                    edgebugDebounce = false
                end)
            end
        else
            if not UserInputService:IsKeyDown(edgebugKey) then
                edgebugDebounce = false
            end
        end
    end
end)

local FPSSection = TabVisuals:Section({ Name = "FPS Boost", Side = "Right", Size = 150 })

local origSettings = {}
FPSSection:Toggle({ Name = "Disable Shadows", Default = false, Callback = function(v)
    if v then
        origSettings.GlobalShadows = game:GetService("Lighting").GlobalShadows
        game:GetService("Lighting").GlobalShadows = false
    else
        game:GetService("Lighting").GlobalShadows = origSettings.GlobalShadows ~= false
    end
end })

FPSSection:Toggle({ Name = "Disable Materials", Default = false, Callback = function(v)
    if v then
        for _, obj in next, Workspace:GetDescendants() do
            if obj:IsA("BasePart") and not origSettings[obj] then
                origSettings[obj] = obj.Material
                obj.Material = Enum.Material.SmoothPlastic
            end
        end
    else
        for _, obj in next, Workspace:GetDescendants() do
            if obj:IsA("BasePart") and origSettings[obj] then
                obj.Material = origSettings[obj]
                origSettings[obj] = nil
            end
        end
    end
end })

FPSSection:Toggle({ Name = "Remove Textures", Default = false, Callback = function(v)
    for _, obj in next, Workspace:GetDescendants() do
        if obj:IsA("Texture") or obj:IsA("Decal") or obj:IsA("SurfaceAppearance") then
            if v then
                origSettings[obj] = obj.Parent
                obj.Parent = nil
            elseif origSettings[obj] then
                obj.Parent = origSettings[obj]
                origSettings[obj] = nil
            end
        end
    end
end })

local visualsCategoryMode = "Players"
local function setSectionVisible(section, visible)
    if section and section.Elements and section.Elements.SectionContent then
        section.Elements.SectionContent.Parent.Parent.Visible = visible
    end
end

local function updateVisualsTabs()
    local players = visualsCategoryMode == "Players"
    local world = visualsCategoryMode == "World"
    local hud = visualsCategoryMode == "HUD"
    setSectionVisible(ESPSection, players)
    setSectionVisible(ChamsSection, players)
    setSectionVisible(SkelSection, players)
    setSectionVisible(WorldSection, world)
    setSectionVisible(SkySection, world)
    setSectionVisible(FPSSection, world)
    setSectionVisible(HUDSection, hud)
end

VisualsCategory:Button({ Name = "Players", Callback = function()
    visualsCategoryMode = "Players"
    updateVisualsTabs()
end })

VisualsCategory:Button({ Name = "World", Callback = function()
    visualsCategoryMode = "World"
    updateVisualsTabs()
end })

VisualsCategory:Button({ Name = "HUD", Callback = function()
    visualsCategoryMode = "HUD"
    updateVisualsTabs()
end })

task.spawn(function()
    task.wait(0.2)
    updateVisualsTabs()
end)

local TabSettings = Window:Tab({ Name = "Settings" })
local SettingsPlayerList = TabSettings:PlayerList({})
local SettingsSection = TabSettings:Section({ Name = "General", Side = "Left", Size = 190 })
SettingsSection:Label({ Name = "Development - Freezewo" })
SettingsSection:Label({ Name = "Library - 8one4" })

SettingsSection:Colorpicker({ Name = "GUI Accent Color", Default = Library.Accent, Callback = function(c) Library:ChangeAccent(c) end })
SettingsSection:Keybind({
    Name = "Menu Key",
    Default = Library.UIKey or Enum.KeyCode.RightAlt,
    UseKey = true, Mode = "Always",
    Callback = function(v) if typeof(v) == "EnumItem" then Library.UIKey = v end end,
})

local ConfigSection = TabSettings:Section({ Name = "Configuration", Side = "Right", Size = 190 })

local configFolder = "poophook"
if isfolder and not isfolder(configFolder) then
    makefolder(configFolder)
end

local function getConfigs()
    local configs = {}
    if isfolder and isfolder(configFolder) then
        for _, file in next, listfiles(configFolder) do
            if file:sub(-4) == ".cfg" then
                table.insert(configs, file:match("([^/\\]+)%.cfg$"))
            end
        end
    end
    return configs
end

local configName = "default"
local configNameBox = ConfigSection:Textbox({ Name = "Config Name", Default = "default", Callback = function(v)
    configName = v
end })

local configDropdown
configDropdown = ConfigSection:Dropdown({ Name = "Configs", Options = getConfigs(), Default = "", Callback = function(v)
    configName = v
end })

ConfigSection:Button({ Name = "Save Config", Callback = function()
    if configName and configName ~= "" then
        local data = Library:GetConfig()
        if writefile then
            writefile(configFolder .. "/" .. configName .. ".cfg", data)
            if configDropdown and configDropdown.Refresh then
                configDropdown:Refresh(getConfigs())
            end
        end
    end
end })

ConfigSection:Button({ Name = "Load Config", Callback = function()
    if configName and configName ~= "" then
        local path = configFolder .. "/" .. configName .. ".cfg"
        if isfile and isfile(path) then
            local data = readfile(path)
            Library:LoadConfig(data)
        end
    end
end })

ConfigSection:Button({ Name = "Refresh List", Callback = function()
    if configDropdown and configDropdown.Refresh then
        configDropdown:Refresh(getConfigs())
    end
end })


Workspace.DescendantRemoving:Connect(function(desc)
    if desc:IsA("Model") and esp_data[desc] then
        destroyESPData(desc)
    end
end)

RunService.RenderStepped:Connect(function(dt)
    if currentSkybox ~= lastSkybox then
        lastSkybox = currentSkybox
        local Lighting = game:GetService("Lighting")
        
        for _, child in next, Lighting:GetChildren() do
            if child:IsA("Sky") or child:IsA("Atmosphere") then
                child:Destroy()
            end
        end

        if currentSkybox == "Default" then
            if origAtmosphere then origAtmosphere:Clone().Parent = Lighting end
            if origSky and origSky.SkyboxBk then
                local sky = Instance.new("Sky")
                sky.SkyboxBk = origSky.SkyboxBk
                sky.SkyboxDn = origSky.SkyboxDn
                sky.SkyboxFt = origSky.SkyboxFt
                sky.SkyboxLf = origSky.SkyboxLf
                sky.SkyboxRt = origSky.SkyboxRt
                sky.SkyboxUp = origSky.SkyboxUp
                sky.Parent = Lighting
            end
        elseif skies[currentSkybox] then
            local newSky = Instance.new("Sky")
            newSky.Name = currentSkybox
            newSky.SkyboxBk = skies[currentSkybox].Bk
            newSky.SkyboxDn = skies[currentSkybox].Dn
            newSky.SkyboxFt = skies[currentSkybox].Ft
            newSky.SkyboxLf = skies[currentSkybox].Lf
            newSky.SkyboxRt = skies[currentSkybox].Rt
            newSky.SkyboxUp = skies[currentSkybox].Up
            newSky.Parent = Lighting
        end
    end

    if currentWeather ~= "None" then
        local preset = customWeather
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            while #weatherParts < preset.Count do
                local p = Instance.new("Part")
                p.Anchored = true
                p.CanCollide = false
                p.CastShadow = false
                p.Parent = weatherFolder
                p.CFrame = hrp.CFrame * CFrame.new(math.random(-50, 50), math.random(0, 50), math.random(-50, 50))
                table.insert(weatherParts, p)
            end
            while #weatherParts > preset.Count do
                local p = table.remove(weatherParts)
                if p then p:Destroy() end
            end
            for _, p in next, weatherParts do
                p.Color = preset.Color
                p.Size = preset.Size
                p.Transparency = preset.Transparency
                p.Material = preset.Material
                
                local newY = p.Position.Y - (preset.Speed * dt)
                local driftX = (math.noise(p.Position.Y * 0.1) * preset.Drift * dt)
                local driftZ = (math.noise(p.Position.Y * 0.1 + 100) * preset.Drift * dt)
                
                if newY < hrp.Position.Y - 10 then
                    p.CFrame = hrp.CFrame * CFrame.new(math.random(-50, 50), 50 + math.random(0, 20), math.random(-50, 50))
                else
                    p.CFrame = CFrame.new(p.Position.X + driftX, newY, p.Position.Z + driftZ)
                end
            end
        end
    end
    local Lighting = game:GetService("Lighting")
    if SETTINGS.World.LightingEnabled then
        Lighting.Brightness = SETTINGS.World.Brightness
        Lighting.Ambient = SETTINGS.World.Ambient
        Lighting.OutdoorAmbient = SETTINGS.World.OutdoorAmbient
    end
    if SETTINGS.World.FogEnabled then
        Lighting.FogStart = SETTINGS.World.FogStart
        Lighting.FogEnd = SETTINGS.World.FogEnd
        Lighting.FogColor = SETTINGS.World.FogColor
    end

    silent_target, silent_part = getClosestTarget(SETTINGS.SilentAim, stickySilentSlot)
    local camTarget, camPart = getClosestTarget(SETTINGS.Aimbot, stickyAimSlot)

    if SETTINGS.Aimbot.Enabled then
        if isAimKeyDown(SETTINGS.Aimbot.AimKey) and camTarget and camPart then
            local camera = Workspace.CurrentCamera
            if camera then
                local targetPosition = getPredictedPosition(camPart, SETTINGS.Aimbot.Prediction) or camPart.Position
                local currentCameraPosition = camera.CFrame.Position
                local targetCFrame = CFrame.new(currentCameraPosition, targetPosition)

                if SETTINGS.Aimbot.Smoothness > 1 then
                    camera.CFrame = camera.CFrame:Lerp(targetCFrame, 1 / SETTINGS.Aimbot.Smoothness)
                else
                    camera.CFrame = targetCFrame
                end
            end
        end
    end

    if SETTINGS.ESP.Enabled or SETTINGS.Chams.Enabled or SETTINGS.Skeleton.Enabled then
        updateAllESP()
    end

    local mp = UserInputService:GetMouseLocation()
    local camera = Workspace.CurrentCamera
    local vs = camera and camera.ViewportSize or Vector2.new(1920, 1080)
    local center = Vector2.new(vs.X / 2, vs.Y / 2)

    fpsFrameCount = fpsFrameCount + 1
    local now = tick()
    if now - fpsLastTime >= 1 then
        currentFps = fpsFrameCount
        fpsFrameCount = 0
        fpsLastTime = now
    end

    if AimbotFOVCircle and AimbotFOVFill then
        if SETTINGS.Aimbot.Enabled and SETTINGS.Aimbot.ShowFOV then
            AimbotFOVCircle.Position = mp
            AimbotFOVCircle.Radius = SETTINGS.Aimbot.FOV
            AimbotFOVCircle.Color = SETTINGS.Aimbot.FOVColor
            AimbotFOVCircle.Visible = true

            if SETTINGS.Aimbot.FillFOV then
                AimbotFOVFill.Position = mp
                AimbotFOVFill.Radius = SETTINGS.Aimbot.FOV
                AimbotFOVFill.Color = SETTINGS.Aimbot.FOVColor
                AimbotFOVFill.Transparency = SETTINGS.Aimbot.FOVFillTransparency
                AimbotFOVFill.Visible = true
            else
                AimbotFOVFill.Visible = false
            end
        else
            AimbotFOVCircle.Visible = false
            AimbotFOVFill.Visible = false
        end
    end

    if SilentAimFOVCircle and SilentAimFOVFill then
        if SETTINGS.SilentAim.Enabled and SETTINGS.SilentAim.ShowFOV then
            SilentAimFOVCircle.Position = mp
            SilentAimFOVCircle.Radius = SETTINGS.SilentAim.FOV
            SilentAimFOVCircle.Color = SETTINGS.SilentAim.FOVColor
            SilentAimFOVCircle.Visible = true

            if SETTINGS.SilentAim.FillFOV then
                SilentAimFOVFill.Position = mp
                SilentAimFOVFill.Radius = SETTINGS.SilentAim.FOV
                SilentAimFOVFill.Color = SETTINGS.SilentAim.FOVColor
                SilentAimFOVFill.Transparency = SETTINGS.SilentAim.FOVFillTransparency
                SilentAimFOVFill.Visible = true
            else
                SilentAimFOVFill.Visible = false
            end
        else
            SilentAimFOVCircle.Visible = false
            SilentAimFOVFill.Visible = false
        end
    end

    if CrosshairLines and #CrosshairLines > 0 then
        if SETTINGS.HUD.Crosshair then
            local size = SETTINGS.HUD.CrosshairSize
            local gap = SETTINGS.HUD.CrosshairGap
            local thick = SETTINGS.HUD.CrosshairThickness
            local color = SETTINGS.HUD.CrosshairColor
            local segments = {
                {Vector2.new(center.X - gap - size, center.Y), Vector2.new(center.X - gap, center.Y)},
                {Vector2.new(center.X + gap, center.Y), Vector2.new(center.X + gap + size, center.Y)},
                {Vector2.new(center.X, center.Y - gap - size), Vector2.new(center.X, center.Y - gap)},
                {Vector2.new(center.X, center.Y + gap), Vector2.new(center.X, center.Y + gap + size)},
            }
            for i = 1, 4 do
                local line = CrosshairLines[i]
                line.From = segments[i][1]
                line.To = segments[i][2]
                line.Color = color
                line.Thickness = thick
                line.Visible = true
            end
        else
            for i = 1, 4 do
                CrosshairLines[i].Visible = false
            end
        end
    end

    if Watermark.Brand and Watermark.Info then
        if SETTINGS.HUD.Watermark then
            local ping = 0
            pcall(function()
                ping = math.floor(LocalPlayer:GetNetworkPing() * 1000)
            end)

            local accent = Library.Accent or Color3.fromRGB(160, 80, 255)
            local padX, padY = 10, 6
            local posX, posY = 14, 10
            local barH = 2

            Watermark.Brand.Text = "pookhook"
            Watermark.Brand.Color = accent
            Watermark.Info.Text = string.format("  ·  %d fps  ·  %dms  ·  %s", currentFps, ping, LocalPlayer.Name)
            Watermark.Info.Color = Color3.fromRGB(205, 205, 214)

            local brandW = estimateTextWidth(Watermark.Brand)
            local infoW = estimateTextWidth(Watermark.Info)
            local textH = math.max(Watermark.Brand.Size or 13, Watermark.Info.Size or 13)
            local boxW = padX * 2 + brandW + infoW
            local boxH = padY * 2 + textH + 2

            if Watermark.Bg then
                Watermark.Bg.Position = Vector2.new(posX, posY)
                Watermark.Bg.Size = Vector2.new(boxW, boxH)
                Watermark.Bg.Color = Color3.fromRGB(16, 16, 20)
                Watermark.Bg.Transparency = 0.12
            end
            if Watermark.Accent then
                Watermark.Accent.Position = Vector2.new(posX, posY)
                Watermark.Accent.Size = Vector2.new(boxW, barH)
                Watermark.Accent.Color = accent
                Watermark.Accent.Transparency = 0
            end
            if Watermark.Border then
                Watermark.Border.Position = Vector2.new(posX, posY)
                Watermark.Border.Size = Vector2.new(boxW, boxH)
                Watermark.Border.Color = Color3.fromRGB(
                    math.floor(36 + accent.R * 70),
                    math.floor(36 + accent.G * 45),
                    math.floor(42 + accent.B * 80)
                )
                Watermark.Border.Transparency = 0.4
            end

            local textY = posY + padY + 1
            Watermark.Brand.Position = Vector2.new(posX + padX, textY)
            Watermark.Info.Position = Vector2.new(posX + padX + brandW, textY)
            setWatermarkVisible(true)
        else
            setWatermarkVisible(false)
        end
    end

    if KeybindText then
        if SETTINGS.HUD.KeybindList then
            local lines = {"Keybinds"}
            if SETTINGS.Aimbot.Enabled then
                table.insert(lines, "Aimbot [" .. (Library.Keys[SETTINGS.Aimbot.AimKey] or tostring(SETTINGS.Aimbot.AimKey):gsub("Enum%.%w+%.", "")) .. "]")
            end
            if SETTINGS.SilentAim.Enabled then
                table.insert(lines, "Silent Aim")
            end
            if bhopEnabled then
                table.insert(lines, "BHop [" .. (Library.Keys[bhopKey] or "Space") .. "]")
            end
            if pixelsurfEnabled then
                table.insert(lines, "Pixelsurf [" .. (Library.Keys[pixelsurfKey] or "T") .. "]")
            end
            if airstuckEnabled then
                table.insert(lines, "Airstuck [" .. (Library.Keys[airstuckKey] or "G") .. "]")
            end
            if edgebugEnabled then
                table.insert(lines, "Edgebug [" .. (Library.Keys[edgebugKey] or "E") .. "]")
            end
            KeybindText.Text = table.concat(lines, "\n")
            KeybindText.Position = Vector2.new(vs.X - 160, vs.Y * 0.35)
            KeybindText.Visible = true
        else
            KeybindText.Visible = false
        end
    end

    if TargetIndicatorDot then
        local tipPart = silent_part or camPart
        if SETTINGS.HUD.TargetIndicator and tipPart and tipPart.Parent and camera then
            local aimPos = getPredictedPosition(tipPart, SETTINGS.SilentAim.Enabled and SETTINGS.SilentAim.Prediction or SETTINGS.Aimbot.Prediction) or tipPart.Position
            local ok, sp, onScreen = pcall(function()
                return camera:WorldToViewportPoint(aimPos)
            end)
            if ok and onScreen then
                TargetIndicatorDot.Position = Vector2.new(sp.X, sp.Y)
                TargetIndicatorDot.Color = SETTINGS.HUD.TargetIndicatorColor
                TargetIndicatorDot.Visible = true
            else
                TargetIndicatorDot.Visible = false
            end
        else
            TargetIndicatorDot.Visible = false
        end
    end

    if OffscreenArrows then
        local arrowIndex = 0
        if SETTINGS.HUD.OffscreenArrows and camera then
            for _, character in next, getAllEntities() do
                if character ~= LocalPlayer.Character and isEnemy(character, SETTINGS.ESP.TeamCheck) then
                    local hum = character:FindFirstChildOfClass("Humanoid")
                    local hp = hum and hum.Health or character:GetAttribute("Health") or 100
                    if hp > 0 then
                        local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
                        if root then
                            local ok, sp, onScreen = pcall(function()
                                return camera:WorldToViewportPoint(root.Position)
                            end)
                            if ok and (not onScreen or sp.Z < 0) then
                                local nextIndex = arrowIndex + 1
                                local tri = OffscreenArrows[nextIndex]
                                if not tri then break end
                                arrowIndex = nextIndex
                                local dir = Vector2.new(sp.X - center.X, sp.Y - center.Y)
                                if sp.Z < 0 then
                                    dir = -dir
                                end
                                if dir.Magnitude < 1 then
                                    dir = Vector2.new(0, -1)
                                else
                                    dir = dir.Unit
                                end
                                local pos = center + dir * SETTINGS.HUD.ArrowRadius
                                local size = SETTINGS.HUD.ArrowSize
                                local ang = math.atan2(dir.Y, dir.X)
                                local tip = pos + dir * size
                                local left = pos + Vector2.new(math.cos(ang + 2.4), math.sin(ang + 2.4)) * (size * 0.75)
                                local right = pos + Vector2.new(math.cos(ang - 2.4), math.sin(ang - 2.4)) * (size * 0.75)
                                tri.PointA = tip
                                tri.PointB = left
                                tri.PointC = right
                                tri.Color = SETTINGS.HUD.ArrowColor
                                tri.Visible = true
                            end
                        end
                    end
                end
            end
        end
        for i = arrowIndex + 1, MAX_OFFSCREEN_ARROWS do
            local tri = OffscreenArrows[i]
            if tri then
                tri.Visible = false
            end
        end
    end
end)
print("Script made by freezewo thanks for using report if find bugs in discord server")
