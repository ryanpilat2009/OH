if not game:IsLoaded() then
    game.Loaded:Wait()
end

local DEFAULT_RAW = getgenv().hydroxide_raw or "https://git.fable.bz/zyu/hydroxide/raw/branch/main/"
local loader_script = string.format([[
if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(1)
getgenv().hydroxide_raw = "%s"
local s,code=pcall(function() return game:HttpGet("%sloader.lua?nonce="..tostring(math.random())) end)
if not s then
    print("[QUEUE ERROR] HttpGet failed:",code)
    return
end
local fn,compileErr=loadstring(code) if not fn then print("[QUEUE ERROR] Compile failed:",compileErr) print("[QUEUE DEBUG] Response preview:",tostring(code):sub(1,200)) return end local ok,runErr=pcall(fn) if not ok then print("[QUEUE ERROR] Runtime failed:",runErr) print("[QUEUE DEBUG] Traceback:",debug.traceback()) end
]], DEFAULT_RAW, DEFAULT_RAW)

local cloneref = cloneref or function(v) return v end
local Services = setmetatable({}, {
    __index = function(self, name)
        local success, result = pcall(game.GetService, game, name)
        if success then
            local service = cloneref(result)
            rawset(self, name, service)
            return service
        end
        warn("Invalid Service: " .. tostring(name))
    end
})

local Players = Services.Players
repeat task.wait() until Players.LocalPlayer
repeat task.wait() until Players.LocalPlayer.Backpack

local StarterGui = Services.StarterGui
repeat task.wait() until StarterGui:FindFirstChild("LeaderboardGui")

pcall(function()
    if getconnections then
        for _,v in pairs(getconnections(Services.ScriptContext.Error)) do
            v:Disable();
        end
    end
end)

loadstring([[
    function LPH_NO_VIRTUALIZE(f) return f end;
]])();

loadstring([[
    function LPH_ENCSTR(f) return f end;
]])();

loadstring([[
    LPH_OBFUSCATED = false;
]])();

pcall(loadstring([[if not HXD_HWID then HXD_HWID="STUB_HWID" HXD_DISCORD_ID="123456789" HXD_EXPIRES_AT=os.time()+2592000 HXD_STATUS="active" HXD_EXECUTION_COUNT=1 HXD_SECONDS_LEFT=2592000 HXD_UserNote="beta" end]]));
pcall(loadstring([[if not HXD_SANITIZE then function HXD_SANITIZE(value,pattern)if not value or not pattern then return""end;value=tostring(value)local charset=pattern:match("%[(.-)%]")if not charset then return""end;local _,max=pattern:match("{%s*(%d+)%s*,%s*(%d+)%s*}")local max_len=tonumber(max)or#value;local extra_chars="→←↑↓★☆"charset=charset:gsub("%]","%%]")value=value:gsub("[^"..charset..extra_chars.."]","")return value:sub(1,max_len)end end]]));
do
    local existing = rawget(getgenv(), "HXD_SEND_WEBHOOK")
    if not existing or (type(existing) ~= "function" and type(existing) ~= "table") then
        getgenv().HXD_SEND_WEBHOOK = function(url, data)
            local req = http_request or request or (syn and syn.request)
            if not req then warn("[STUB] No HTTP function") return false end
            local body = game:GetService("HttpService"):JSONEncode(data)
            local ok, res = pcall(req, {Url = url, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = body})
            if not ok then warn("[STUB] Request failed:", res) return false end
            if type(res) ~= "table" then return true end
            local code = res.StatusCode or res.statusCode or 200
            return code >= 200 and code < 300
        end
    end
end

local anticheat_mode = "Normal"
pcall(function()
    if isfile and readfile and isfile("HYDROXIDE/anticheat_mode.txt") then
        local saved_mode = readfile("HYDROXIDE/anticheat_mode.txt")
        if saved_mode == "Kick" or saved_mode == "Normal" then
            anticheat_mode = saved_mode
        end
    end
end)

local Required = {
	"hookfunction",
	"getconnections",
	"hookmetamethod",
	"bit32",
	"getgenv",
	"setmetatable",
    "clonefunction",
    "cloneref",
    "getconnections",
    "fireclickdetector",
    "checkcaller"
}

local Kick = clonefunction and clonefunction(Services.Players.LocalPlayer.Kick) or Services.Players.LocalPlayer.Kick
for i = 1, #Required do
	local v = Required[i]
	if not getgenv()[v] then
        Kick(Services.Players.LocalPlayer, `Your executor does not support [{v}], which is required to use hydroxide.sol @ Rogue Lineage.`)
	end
end

local function process_string(str, salt)
    salt = salt or 27
    if not bit32 or not bit32.bxor then
        warn("bit32.bxor not available")
        return str
    end
    local chars = {}
    for i = 1, #str do
        local char = string.byte(str, i)
        local processedChar = bit32.bxor(char, salt + (i % 7))
        chars[i] = string.char(processedChar)
    end
    return table.concat(chars)
end

local function encode(str, salt) return process_string(str, salt) end
local function decode(str, salt) return process_string(str, salt) end

local function generate_key()
    local p = game.PlaceId
    local j = game.JobId
    local u = Services.Players.LocalPlayer.UserId
    return encode(p.."_"..j:sub(1,5).."_"..tostring(u):sub(-4))
end

local key = generate_key()
if game.PlaceId == 3541987450 or game.PlaceId == 5208655184 or game.PlaceId == 109732117428502 or game.PlaceId == 14341521240 then
    if getgenv()[key] and type(getgenv()[key]) == "table" then return end
    getgenv()[key] = setmetatable({}, { __tostring = function() return "nil" end })

    local success, err = xpcall(function()
    local old_destroy = nil
    do
        if not getgenv().lolololol then
            old_destroy = hookfunction(workspace.Destroy, function(Self)
                if not checkcaller() then
                    if tostring(Self) == "CharacterHandler" then
                        return
                    end
                end

                return old_destroy(Self)
            end)

            if anticheat_mode == "Kick" then
                task.spawn(function()
                    local cw
                    local lockThreads = {}

                    cw = hookfunction(coroutine.wrap, newcclosure(function(f,...)
                        if not checkcaller() then
                            if type(f) == "function" and islclosure(f) then
                                local consts, upvals = getconstants(f), getupvalues(f)
                                local g3 = getfenv(3)

                                if typeof(upvals[2]) == "Instance" and upvals[2]:IsA("AnimationTrack") and upvals[1] == upvals[2].Play then
                                    lockThreads[g3] = true
                                end

                                if consts[1] == "scr" and consts[2] == "Parent" then
                                    lockThreads[g3] = true
                                end

                                if consts[1] == "coroutine" and consts[2] == "create" and table.find(consts,"dead") then
                                    lockThreads[g3] = true
                                end

                                if g3 and lockThreads[g3] then
                                    local plrs_local = Services.Players
                                    while true do
                                        plrs_local.LocalPlayer:Kick("Ban Attempt")
                                        task.wait()
                                    end
                                end
                            end

                            if lockThreads[getfenv(3)] then
                                return function() end
                            end
                        end

                        return cw(f,...)
                    end))
                end)
            else
                LPH_NO_VIRTUALIZE(function()
                    local type = type
                    local getupvalues = getupvalues
                    local islclosure = islclosure
                    local EmptyFunc = function() end
                    local RunService = Services.RunService
                    local debug_info = debug.info

                    local old
                    old = hookfunction(coroutine.wrap, newcclosure(function(func)
                        if not checkcaller() then
                            if type(func) == "function" and islclosure(func) then
                                local upvals = getupvalues(func)
                                if #upvals == 1 then
                                    if upvals[1] == RunService then
                                        return old(EmptyFunc)
                                    end
                                end
                            end

                            local stackfunc = debug_info(5, "n")
                            if stackfunc and stackfunc == "pcall" then
                                return
                            end
                        end
                        return old(func)
                    end))
                end)()
            end
        end
    end

    local start = os.clock()
    do
        makefolder("HYDROXIDE")
        if game.PlaceId == 14341521240 then
            makefolder("HYDROXIDE\\rlp_configs")
        else
            makefolder("HYDROXIDE\\configs")
        end
    end

    local cas  = Services.ContextActionService
    local vim  = cloneref(Instance.new("VirtualInputManager"))
    local mem  = Services.MemStorageService
    local rps  = Services.ReplicatedStorage
    local cs   = Services.CollectionService
    local uis  = Services.UserInputService
    local tps  = Services.TeleportService
    local txt  = Services.TextChatService
    local ts   = Services.TweenService
    local vs   = Services.VirtualUser
    local sui  = Services.StarterGui
    local rs   = Services.RunService
    local gui  = Services.GuiService
    local lit  = Services.Lighting
    local plrs = Services.Players
    local ws   = Services.Workspace
    local deb  = Services.Debris
    local cg   = Services.CoreGui

    local plr = plrs.LocalPlayer
    local mouse = cloneref(plr:GetMouse())

    local FindFirstChild = game.FindFirstChild
    local WaitForChild = game.WaitForChild
    local FindFirstChildWhichIsA = game.FindFirstChildWhichIsA
    local FindFirstChildOfClass = game.FindFirstChildOfClass

    local persisted_config_name = nil
    if mem and mem:HasItem("loaded_config") then
        persisted_config_name = mem:GetItem("loaded_config")
    end
    
    local ui = tostring(identifyexecutor()) == "Volt" and cg or (gethui and gethui() or cg)
    local font = (Drawing.Fonts and Drawing.Fonts.UI) or 2


    local flagged_chats = {'clipped','exploiter','banned','blacklisted','clip','hacker'}
    local hidden_folder = Instance.new("Folder", ui)
    local area_markers = ws:WaitForChild("AreaMarkers")
    local area_data = require(rps:WaitForChild("Info"):WaitForChild("AreaData"))

    local get_mouse_remote
    if game.PlaceId == 14341521240 then
        get_mouse_remote = nil
    else
        get_mouse_remote = rps:WaitForChild("Requests"):WaitForChild("GetMouse")
    end

    local join_server
    if game.PlaceId == 14341521240 then
        join_server = nil
    else
        join_server = rps:WaitForChild("Requests"):WaitForChild("JoinPublicServer")
    end

    local live_folder = ws:WaitForChild("Live")
    local headers = {["content-type"] = "application/json"}

    local teleport_failed = false
    local teleport_fail_reason = ""
    local teleport_init_failed_connection = tps.TeleportInitFailed:Connect(function(player, teleportResult, errorMessage)
        teleport_failed = true
        teleport_fail_reason = errorMessage or "Unknown error"
        warn(string.format("[TELEPORT FAILED] %s - Retrying serverhop...", teleport_fail_reason))
		--pcall(function()
        --    task.wait(.25)
		--	Services.GuiService:ClearError()
		--end)
    end)

    local is_gaia = game.PlaceId == 5208655184;
    local is_khei = game.PlaceId == 3541987450 or game.PlaceId == 14341521240;

			local function getMovementState(character: Model?)
	if not character then return {} end
	return {
		sprinting = character:FindFirstChild("Sprinting") ~= nil,
		climbing = character:FindFirstChild("Climbing") ~= nil
			or character:FindFirstChild("IsClimbing") ~= nil,
		climbCooldown = character:FindFirstChild("ClimbCooldown") ~= nil,
		charging = character:FindFirstChild("Charge") ~= nil,
		blocking = character:FindFirstChild("Blocking") ~= nil,
		parryCooldown = character:FindFirstChild("ParryCool") ~= nil,
		broken = character:FindFirstChild("BREAK") ~= nil,
		action = character:FindFirstChild("Action") ~= nil,
	}
end
    local updatePlayerLabel, getPlayerColor
    local last_area_restore = nil
    local ingredient_folder = nil
    local auto_pot_active = false
    local auto_craft_active = false
    local was_noclip_enabled = false

    local mana_overlay = {}
    local transparent_parts = {}
    local original_names = {}
    local original_days = {}
    local original_materials = {}
    local dialogue_remote = nil
    local mana_remote = nil
    local old_remote = nil
    local old_hastag = nil
    local old_newindex = nil
    local old_find_first_child = nil
    local watched_guis = {}
    local hooked_connections = {}
    local playerLabels = {}

    local proximity_gui
    local proximity_label
    local proximity_connection

    local streamer_connections = {}
    local ragoozer_frame = nil
    local disabled_connections = {}

    local done = false
    local busy = false

    local game_client = {}
    local library = {}
    local utility = {
        day_cache = 0,
    }
    local shared = {
        is_unloading = false,
        on_teleport_setup = false,
        on_teleport_connection = nil,
        drawing_containers = {
            menu = {},
            notification = {},
            esp = {},
            status = {},
        },
        connections = {},
        hidden_connections = {},
        blatant_features = {"flight", "better_flight", "no_fall", "no_killbrick", "auto_bag", "NoStun", "PerfloraTeleport", "parry_ignore_visibility", "forcefield", "anti_globus", "fling", "loop_orderly", "start_path", "test_path", "enable_aa_bypass"},
        blatant_toggles = {},
        theme = {
            inline = Color3.fromRGB(3, 3, 3),
            dark = Color3.fromRGB(24, 24, 24),
            text = Color3.fromRGB(155, 155, 155),
            section = Color3.fromRGB(60, 60, 60),
            accent = Color3.fromRGB(255,0,0),
        },
        accents = {},
        moveKeys = {
            ["Movement"] = {
                ["Up"] = "Up",
                ["Down"] = "Down"
            },
            ["Action"] = {
                ["Left"] = "Left",
                ["Right"] = "Right"
            }
        },
        allowedKeyCodes = {"Q","W","E","R","T","Y","U","I","O","P","A","S","D","F","G","H","J","K","L","Z","X","C","V","B","N","M","One","Two","Three","Four","Five","Six","Seven","Eight","Nine","Zero","F1","F2","F3","F4","F5","F6","F7","F8","F9","F10","F11","F12","KeypadOne","KeypadTwo","KeypadThree","KeypadFour","KeypadFive","KeypadSix","KeypadSeven","KeypadEight","KeypadNine","KeypadZero","KeypadPeriod","KeypadDivide","KeypadMultiply","KeypadMinus","KeypadPlus","KeypadEnter","Insert","Tab","Home","End","LeftAlt","LeftControl","LeftShift","RightAlt","RightControl","RightShift","CapsLock","Return","Up","Down","Left","Right"},
        allowedInputTypes = {"MouseButton1","MouseButton2","MouseButton3"},
        shortenedInputs = {
            ["LeftControl"] = 'left control',
            ["RightControl"] = 'right control',
            ["LeftShift"] = 'left shift',
            ["RightShift"] = 'right shift',

            ["Backquote"] = "grave",
            ["Tilde"] = "~",
            ["At"] = "@",
            ["Hash"] = "#",
            ["Dollar"] = "$",
            ["Percent"] = "%",
            ["Caret"] = "^",
            ["Ampersand"] = "&",
            ["Asterisk"] = "*",
            ["LeftParenthesis"] = "(",
            ["RightParenthesis"] = ")",

            ["Underscore"] = '_',
            ["Minus"] = '-',
            ["Plus"] = '+',
            ["Period"] = '.',
            ["Slash"] = '/',
            ["BackSlash"] = '\\',
            ["Question"] = '?',

            ["PageUp"] = "pgup",
            ["PageDown"] = "pgdwn",

            ["Comma"] = ",",
            ["Period"] = ".",
            ["Semicolon"] = ",",
            ["Colon"] = ":",
            ["GreaterThan"] = ">",
            ["LessThan"] = "<",
            ["LeftBracket"] = "[",
            ["RightBracket"] = "]",
            ["LeftCurly"] = "{",
            ["RightCurly"] = "}",
            ["Pipe"] = "|",

            ["NumLock"] = "num lock",
            ["KeypadNine"] = "num 9",
            ["KeypadEight"] = "num 8",
            ["KeypadSeven"] = "num 7",
            ["KeypadSix"] = "num 6",
            ["KeypadFive"] = "num 5",
            ["KeypadFour"] = "num 4",
            ["KeypadThree"] = "num 3",
            ["KeypadTwo"] = "num 2",
            ["KeypadOne"] = "num 1",
            ["KeypadZero"] = "num 0",

            ["KeypadMultiply"] = "num multiply",
            ["KeypadDivide"] = "num divide",
            ["KeypadPeriod"] = "num decimal",
            ["KeypadPlus"] = "num plus",
            ["KeypadMinus"] = "num sub",
            ["KeypadEnter"] = "num enter",
            ["KeypadEquals"] = "num equals",

            ["MouseButton1"] = 'mouse1',
            ["MouseButton2"] = 'mouse2',
            ["MouseButton3"] = 'mouse3',
        },
        colors = {Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 100, 0), Color3.fromRGB(255, 200, 0), Color3.fromRGB(210, 255, 0), Color3.fromRGB(110, 255, 0), Color3.fromRGB(10, 255, 0), Color3.fromRGB(0, 255, 90), Color3.fromRGB(0, 255, 190), Color3.fromRGB(0, 220, 255), Color3.fromRGB(0, 120, 255), Color3.fromRGB(0, 20, 255), Color3.fromRGB(80, 0, 255), Color3.fromRGB(180, 0, 255), Color3.fromRGB(255, 0, 230), Color3.fromRGB(255, 0, 130), Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0)},
        windowActive = true,
        notifications = {},
    }
    local cheat_client = {
        config = {
            anticheat_mode = "Normal",
            movement_trick = false,
            perflora_teleport = false,
            auto_misogi = false,
            anti_backfire_viribus = false,
            hold_block = false,
            hold_block_delay = 0,
            no_stun = false,
            anti_confusion = false,

            auto_perfect_block = false,
            parry_viribus = false,
            parry_owlslash = false,
            parry_shadowrush = false,
            parry_verdien = false,
            parry_grapple = false,

            parry_ping_adjust = true,
            parry_custom_delay = false,
            custom_delay = 0,
            parry_fov_angle = 180,
            parry_disable_when_unfocused = true,
            parry_ignore_visibility = false,
            parry_semi_blatant_block = false,

            silent_aim = false,
            fov = 80,
            aimbot_hitboxes = 1,
            ignore_blocking = false,
            hide_fov_circle = false,
            visible_check = true,
    
            player_esp = true,
            player_box = true,
            player_health = true,
            player_name = true,
            player_tags = true,
            player_intent = true,
            player_mana = true,
            player_mana_text = false,
            player_hover_details = true,
            player_observe = false,
            player_racial = true,
            player_range = 2000,

            player_chams = false,
            player_friendly_chams = false,
            player_low_health = false,
            player_aimbot_chams = false,
            player_racial_chams = false,
            player_chams_fill = false,
            player_chams_pulse = false,
            player_chams_occluded = false,

            player_healthview = false,
            legit_intent = false,
    
            trinket_esp = true,
            trinket_show_area = true,
            trinket_range = 1000,
            trinket_types = {
                ["Common"] = true,
                ["Rare"] = true,
                ["Mythic"] = true,
                ["Artifact"] = true,
                ["Event"] = true
            },
            trinket_ignore_range_types = {
                ["Mythic"] = true,
                ["Artifact"] = true,
                ["Event"] = true
            },

            shrieker_chams = false,
            fallion_esp = false,
            npc_esp = false,
    
            ore_esp = false,
            mythril_esp = false,
            copper_esp = false,
            iron_esp = false,
            tin_esp = false,
            ore_range = 12000,
            
            ingredient_esp = false,
            ingredient_range = 500,
    
            no_fog = false,
            no_blindness = false,
            no_blur = false,
            no_sanity = false,
            better_leaderboard = true,
            fullbright = false,
            brightness_level = 80,
            change_time = false,
            clock_time = 12,

            mana_overlay = false,
    
            no_insane = false,
            instant_mine = false,
            bard_stack = false,
            observe = true,
            invis_cam = false,
            max_zoom = false,
            anti_globus = false,
            fling = false,
            fling_flight_speed = 50,

            flight = false,
            noclip = false,
            auto_fall = false,
            flight_speed = 100,
            better_flight = false,

            auto_dialogue = false,
            auto_bard = false,
            hide_bard = false,
            anti_afk = false,
            auto_trinket = false,
            auto_ingredient = false,
            auto_weapon = false,
            auto_resurrection = false,
            auto_charge = false,
            auto_charge_threshold = 100,
            auto_bag = false,
            show_bag_range = false,
            bag_range = 80,
            reequip_gate_in_loop = true,


            temperature_lock = false,
            textures = false,
            no_fall = false,
            no_killbrick = false,
            no_mob_trigger = false,
            freecam = false,

            double_jump = false,
            the_soul = false,
            better_mana = false,
            better_unequip = false,
            ignore_danger = false,
            execute_on_serverhop = true,
            persistent_configs = true,
            proximity_notifier = false,
            proximity_ignore_allies = false,
            loop_join = false,
            loop_join_player = false,
            roblox_chat = false,
            inventory_search = false,
            unhide_players = true,
            gate_anti_backfire = false,
            streamer_mode = false,

            friendly_keybind = "None",
            create_point_keybind = "None",
            better_flight_keybind = "None",
            flight_keybind = "None",
            noclip_keybind = "None",
            fling_keybind = "None",
            freecam_keybind = "None",
            player_esp_keybind = "None",
            ore_esp_keybind = "None",
            ingredient_esp_keybind = "None",
            attach_to_back_keybind = "None",
            fullbright_keybind = "None",
            no_fog_keybind = "None",
            auto_bag_keybind = "None",
            auto_trinket_pickup_keybind = "None",
            auto_ingredient_pickup_keybind = "None",
            auto_weapon_keybind = "None",
            auto_craft_delay = 0.25,
            ps_heal_button_keybind = "None",
            instant_menu_keybind = "None",
            menu_keybind = "RightShift",
            unload_keybind = "End",

            auto_housemate_ally = false,
            auto_friend_ally = false,
            notifications = true,
            notification_volume = 5,
            ignore_friendly = false,
            blatant_mode = false,
            status_effects = false,
            keybinds_ui = false,
            keybind_frame_position = nil,
            status_frame_position = nil,

            webhook = "",
            webhook_username = "bladee",
            dayfarm_webhook = "",
            show_in_artifact_stream = false,

            custom_name_spoof = "",
            custom_day_spoof = 1,
            spoof_days_enabled = false,

            char_custom_enabled = false,
            char_custom_face = "",
            char_custom_shirt = "",
            char_custom_pants = "",
            char_custom_accessories = "",
            char_custom_skin_color = Color3.fromRGB(255, 253, 247),
            char_custom_rlface_color = Color3.fromRGB(255, 253, 247),
            char_custom_clothing_dye = Color3.fromRGB(255, 253, 247),
            outfit_shirt_color = nil,
            outfit_pants_color = nil,
        },
        stuns = {
            ManaStop = true,
            Sprinting = true,
            Action = true,
            NoJump = true,
            HeavyAttack = true,
            LightAttack = true,
            ForwardDash = true,
            RecentDash = true,
            ClimbCoolDown = true,
            NoDam = true,
            NoDash = true,
            Casting = true,
            BeingExecuted = true,
            IsClimbing = true,
            Blocking = true,
            NoControl = true,
            MustSprint = true,
            AttackExcept = true,
            Poisoned = true,
            BarrierCD = true,
            TimeStop = true,
            TimeStopped = true,
            JumpCool = true,
            Danger = true,
        },
        im_lazy_stuns = {
            HeavyAttack = true,
            LightAttack = true,
            Action = true,
            Blocking = true,
        },
        mental_injuries = {
            Hallucinations = true,
            PsychoInjury = true,
            AttackExcept = true,
            Whispering = true,
            Quivering = true,
            NoControl = true,
            Careless = true,
            Maniacal = true,
            Fearful = true
        },
        physical_injuries = {
            BrokenLeg = false,
            BrokenRib = false,
            BrokenArm = false,
        },
        valid_projectiles = {
            'FlowerProjectile',
        },
        last_names = {
            "Binary", "Rosine", "Tsuyi", "Ceos",
            "Famous", "Mudock", "Billbert", "Revenge", "Legate",
            "Emperor", "King", "Duke", "Warden", "33", "Blunt",
            "Baba", "Bazaar", "Rango", "Otf", "Topuria", "Bodyslam",
            "Hawktuah", "Azelf", "Nightraven", "Gallica", "Hydroxide",
            "Joyuri", "Female", "Democracy", "Kikihub", "Heroinhound"
        },
        class_identifiers = {
            ["Oni"] = {"Misogi"},
            ["Dragon Sage"] = {"DragonDash"},
            ["Illusionist"] = {"Dominus","Intermissum","Globus","Claritum","Custos","Observe"},
            ["Druid"] = {"Verdien","Fon Vitae","Perflora","Floresco","Life Sense", "Poison Soul"},
            ["Necromancer"] = {"Inferi","Reditus","Ligans","Furantur","Secare","Command Monsters","Howler"} ,
            ["Whisperer"] = {"Acrobat", "RapierTraining"},
            ["Bard"] = {"Joyous Dance","Sweet Soothing","Song of Lethargy"},
            ["Faceless"] = {"UpgradedBane"},
            ["Shinobi"] = {"Grapple","Resurrection"},
            ["Dragon Slayer"] = {"Dragon Awakening"},
            ["Spearfisher"] = {"Harpoon","Skewer","Hunter's Focus"},
            ["Deep Knight"] = {"Chain Pull", "PrinceBlessing"},
            ["Sigil Knight"] = {"Hyper Body","White Flame Charge"},
            ["Wraith Knight"] = {"Dark Charged Blow", "Mirror"},
            ["Blacksmith"] = {"Remote Smithing","Grindstone"},
            ["Ronin"] = {"Calm Mind","Swallow Reversal","Triple Slash","Blade Flash","Flowing Counter"},
            ["Abyss Walker"] = {"Abyssal Scream","Wrathful Leap"},
        },
        spell_cost = {
            ["Armis"] = {{40, 60}, {70, 80}},
            ["Trickstus"] = {{30, 70}, {30, 50}},
            ["Scrupus"] = {{30, 100}, {30, 100}},
            ["Celeritas"] = {{70, 90}, {70, 80}},
            ["Ignis"] = {{80, 95}, {53, 57}},
            ["Gelidus"] = {{80, 95}, {85, 100}},
            ["Viribus"] = {{23, 35}, {60, 70}},
            ["Sagitta Sol"] = {{50, 65}, {40, 60}},
            ["Tenebris"] = {{90, 100}, {40, 60}},
            ["Nocere"] = {{70, 85}, {70, 85}},
            ["Hystericus"] = {{75, 90}, {15, 35}},
            ["Shrieker"] = {{30, 50}, {30, 50}},
            ["Verdien"] = {{75, 100}, {75, 85}},
            ["Contrarium"] = {{80, 95}, {70, 90}},
            ["Floresco"] = {{90, 100}, {80, 95}},
            ["Perflora"] = {{70, 90}, {30, 50}},
            ["Manus Dei"] = {{90, 95}, {50, 60}},
            ["Fons Vitae"] = {{75, 100}, {75, 100}},
            ["Trahere"] = {{75, 85}, {75, 85}},
            ["Furantur"] = {{60, 80}, {60, 80}},
            ["Inferi"] = {{10, 30}, {10, 30}},
            ["Howler"] = {{60, 80}, {60, 80}},
            ["Secare"] = {{90, 95}, {90, 95}},
            ["Ligans"] = {{63, 80}, {63, 80}},
            ["Reditus"] = {{50, 100}, {50, 100}},
            ["Fimbulvetr"] = {{86, 90}, {70, 80}},
            ["Gate"] = {{75, 83}, {75, 83}},
            ["Snarvindur"] = {{60, 75}, {20, 30}},
            ["Hoppa"] = {{40, 60}, {50, 60}},
            ["Percutiens"] = {{60, 70}, {70, 80}},
            ["Dominus"] = {{50, 100}, {50, 100}},
            ["Custos"] = {{45, 65}, {45, 65}},
            ["Claritum"] = {{90, 100}, {90, 100}},
            ["Globus"] = {{70, 100}, {70, 100}},
            ["Intermissum"] = {{70, 100}, {70, 100}},
            ["Sraunus"] = {{1, 50}, {1, 50}},
            ["Nosferatus"] = {{95, 100}, {95, 100}},
            ["Gourdus"] = {{80, 90}, {80, 90}},
            ["Telorum"] = {{80, 90}, {75, 85}},
            ["Velo"] = {{0, 100}, {50, 60}}
        },
        trinket_colors = {
            none = {ZIndex = 1,Color = Color3.fromRGB(40, 40, 40)},
            common = {ZIndex = 2,Color = Color3.fromRGB(189, 97, 29)},
            rare = {ZIndex = 3,Color = Color3.fromRGB(60, 150, 150)},
            event = {ZIndex = 4,Color = Color3.fromRGB(0, 255, 0)},
            artifact = {ZIndex = 5,Color = Color3.fromRGB(160, 100, 160)},
            mythic = {ZIndex = 6,Color = Color3.fromRGB(255, 0, 80)},
        },
        custom_flight_functions = {
            ["IsKeyDown"] = uis.IsKeyDown,
            ["GetFocusedTextBox"] = uis.GetFocusedTextBox,
        },
        ingredient_identifiers = {
            ["3293218896"] = "Desert Mist",
            ["2773353559"] = "Blood Thorn",
            ["2960178471"] = "Snowscroom",
            ["2577691737"] = "Lava Flower",
            ["2618765559"] = "Glow Scroom",
            ["2575167210"] = "Moss Plant",
            ["2620905234"] = "Scroom",
            ["2766925289"] = "Trote",
            ["2766925320"] = "Polar Plant",
            ["2766802713"] = "Periashroom",
            ["2766802766"] = "Strange Tentacle",
            ["2766925228"] = "Tellbloom",
            ["2766802731"] = "Dire Flower",   
            ["2573998175"] = "Freeleaf",
            ["2766925214"] = "Crown Flower",
            ["3215371492"] = "Potato",
            ["2766925304"] = "Vile Seed",
            ["3049345298"] = "Zombie Scroom",
            ["2766802752"] = "Orcher Leaf",
            ["2766925267"] = "Creely",
            ["2889328388"] = "Ice Jar",
            ["3049928758"] = "Canewood",
            ["3049556532"] = "Acorn Light",
            ["2766925245"] = "Uncanny Tentacle",
            ["9858299042"] = "Evoflower",
            ["3173538809"] = "Sky Orchid",
        },
        must_touch = {
            [BrickColor.new("Reddish brown").Number] = true,
            [BrickColor.new("Copper").Number] = true,
            [BrickColor.new("Magenta").Number] = true,
        },
        safe_bricks = {
            Fire = true,
            OrderField = true,
            PoisonField = true,
            SolanBall = true,
            SolansGate = true,
            BaalField = true,
            Elevator = true,
            MageField = true,
            TeleportIn = true,
            TeleportOut = true,
        },
        blacklisted_ingredients = {
            [Vector3.new(1967.81348, 177.639648, 1084.42285)] = true,
            [Vector3.new(1987.31, 177.64, 1080.92)] = true,
            [Vector3.new(2511.75, 198.985, -442.45)] = true,
            [Vector3.new(2510.07, 199.709, -518.071)] = true,
            [Vector3.new(2512.57, 199.709, -518.321)] = true,
            [Vector3.new(2511.57, 199.709, -517.071)] = true,
            [Vector3.new(2438.07, 199.709, -466.071)] = true,
            [Vector3.new(2439.07, 199.709, -467.321)] = true,
            [Vector3.new(2439.57, 199.709, -465.071)] = true,
        },
        artifacts = {"Rift Gem", "Lannis's Amulet", "Amulet of the White King", "Scroll of Fimbulvetr", "Scroll of Percutiens", "Scroll of Hoppa", "Scroll of Snarvindur", "Scroll of Manus Dei", "Spider Cloak", "Night Stone", "Philosophers Stone", "Howler Friend", "Phoenix Down", "Azael Horn", "Mysterious Artifact", "Fairfrozen", "Phoenix Flower"},
        spec_skills = {"Eyes of Justice", "Justinian's Helm", "Speech", "Undying Justinian", "Handgun", "StaticField", "Chain Lightning", "Flying Mushroom God", "Flying Flower God", "Overgrowth", "Scroomflora", "Mind Read", "Domination Rune", "Bestowal", "Domination", "Despair", "Better Manus Dei", "Better Mori", "Maledicta Terra", "Terrible Scream", "FrostAura", "Ray of Frost", "Aculeor", "Infettare", "Sylvester's Cloak", "Jester's Trick", "Quick Stop", "Abyssbypass", "VeryCoolBard", "Snowball", "Time Halt", "Time Erase", "Jester's Ruse", "Jester's Scheme", "Wallet Swipe", "Epitaph", "Pondus", "Darkness"},
        mod_list = {
            117075515,
            117092117,
            218915876,
            147287757,
            1992980412,
            2352320475,
            1923314177,
            1315267418,
            1929945985,
            29656,
            3408465701,
            272525488,
            360905811,
            309149657,
            2758900605,
            2052324682,
            1220344444,
            1099784,
            1090716399,
            1754748220,
            78504910,
            364994040,
            96218539,
            434535742,
            19044993,
            411595307,
            1490237662,
            1255256325,
            1306981979,
            20469570,
            71662791,
            77196836,
            28177302,
            8835343,
            88193330,
            83785067,
            2542030529,
            274304909,
            2441088083,
            177436599,
            64992045,
            1866587913,
            1586650903,
            1085890137,
            143241422,
            1014826936,
            1657035,
            2259720861,
            338544906,
            399618581,
            73062,
            167825083,
            110153256,
            266800563,
            1216700054,
            3314396480,
            3292692379,
            1427798376,
            1626803537,
            1311587059,
            988461535,
            3006409955,
            2485656647,
            5710225,
            1255256325,
            2228891194,
            2243463821,
            2252396915,
            1989789343,
            8791234913,
            2260532477,
            677317511,
            2812528388,
            
            --https://www.roblox.com/communities/4895429/powonium-funds#!/about
            1129791035,195989673,1078995119,16385717,111217516,1129801077,1091218954,1070438567,111220022,27964055,1118492856,

            --relation graph to moderators / hidden accounts (test)
            1603601003,
            1518270912,
            4471765800,
            725659608,
            2557939582,
            1682396718,
            1525197437,


            7486049096, --brittmarie poop

            --chud son vs rogue lineage moderator son
            3460406967,
            1252415255,
            1814796338,
            2839783319,
            1301579831,
            1253825419,
            66934974,
            8647176491,
            332950853,
            7749742735,
            1148151081,
            2297159952,
            2612252879,
            41377282,
            1916909354,
            2359491684,
            1280266337,111084238,1769697283 
        },
        aimbot = {
            aimkey_translation = {
                ["mouse1"] = Enum.UserInputType.MouseButton1,
                ["mouse2"] = Enum.UserInputType.MouseButton2,
            },
            silent_vector = nil,
            current_target = nil,
        },
        friends = {},
		robloxFriends = {},
        connections = {},
        window_active = true,
    }

    local friends_file = "HYDROXIDE/friends.json"
    function cheat_client:save_friends()
        local success, err = pcall(function()
            local json = Services.HttpService:JSONEncode(self.friends)
            writefile(friends_file, json)
        end)
        if not success then
            warn("[Friends] Failed to save:", err)
        end
    end

    function cheat_client:load_friends()
        local success, result = pcall(function()
            if isfile(friends_file) then
                local json = readfile(friends_file)
                return Services.HttpService:JSONDecode(json)
            end
            return {}
        end)

        if success and result then
            self.friends = result
        else
            self.friends = {}
        end
    end

    cheat_client:load_friends()

local movement_trick = {
	enabled = false,
	was_active = false,
	conns = {},
	cfg = {
		tapThreshold = 0.18,
		firstHoldThreshold = 0.40,
		doubleTapWindow = 0.50,
		runTapWindow = 0.20,
		runGap = 0.01,
		blockPause = 0.20,
	},
	state = {
		lastA = -10, lastD = -10, lastS = -10, lastW = -10,
		wPressTime = 0, wIsSecond = false,
		wDown = false, aDown = false, sDown = false, dDown = false,
		fDown = false, blockMode = 0,
		dashing = false,
		trick = false, walkEntered = false,
		upHeld = false, downHeld = false,
	},
}

local function track_conn(tbl, signal, fn)
	local conn = utility and utility.Connection and utility:Connection(signal, fn) or signal:Connect(fn)
	table.insert(tbl, conn)
	return conn
end

local function clear_conns(tbl)
	for i = #tbl, 1, -1 do
		local conn = tbl[i]
		if utility and utility.RemoveConnection then
			pcall(utility.RemoveConnection, utility, conn)
		elseif conn and conn.Disconnect then
			pcall(conn.Disconnect, conn)
		end
		tbl[i] = nil
	end
end

function movement_trick:reset_state(restore_physical: boolean)
	local s = self.state
	pcall(sendKey, "W", false)
	pcall(sendKey, "S", false)
	pcall(sendKey, "Up", false)
	pcall(sendKey, "Down", false)
	pcall(sendKey, "Q", false)
	pcall(sendKey, "F", false)

	s.trick = false
	s.walkEntered = false
	s.wIsSecond = false
	s.upHeld = false
	s.downHeld = false
	s.dashing = false
	s.fDown = false
	s.blockMode = 0

	if restore_physical then
		if s.wDown then pcall(sendKey, "W", true) end
		if s.sDown then pcall(sendKey, "S", true) end
	end
	self.was_active = false
end

function movement_trick:set_enabled(enabled: boolean)
	if self.enabled == enabled then return end
	self.enabled = enabled

	clear_conns(self.conns)
	self:reset_state(false)

	if not enabled then return end

	track_conn(self.conns, uis.InputBegan, function(input, gp)
		if gp or not self.enabled or (shared and shared.is_unloading) then return end
		local kc = input.KeyCode
		if kc == Enum.KeyCode.W then self:on_w_down()
		elseif kc == Enum.KeyCode.S then self:on_s_down()
		elseif kc == Enum.KeyCode.A then self:on_side_down("A")
		elseif kc == Enum.KeyCode.D then self:on_side_down("D")
		elseif kc == Enum.KeyCode.Q then self:on_q_down()
		elseif kc == Enum.KeyCode.G then self:on_g_down()
		elseif kc == Enum.KeyCode.F then self:on_f_down()
		end
	end)

	track_conn(self.conns, uis.InputEnded, function(input)
		if not self.enabled or (shared and shared.is_unloading) then return end
		local kc = input.KeyCode
		if kc == Enum.KeyCode.W then self:on_w_up()
		elseif kc == Enum.KeyCode.S then self:on_s_up()
		elseif kc == Enum.KeyCode.A then self:on_side_up("A")
		elseif kc == Enum.KeyCode.D then self:on_side_up("D")
		elseif kc == Enum.KeyCode.Q then self:on_q_up()
		elseif kc == Enum.KeyCode.F then self:on_f_up()
		end
	end)

	track_conn(self.conns, rs.Heartbeat, function()
		if not self.enabled or (shared and shared.is_unloading) then return end
		local char = plr.Character
		local climbing = self:is_climbing_or_locked(char)
		local ok, st = pcall(getMovementState, char)
		st = ok and st or {}
		local active = (not climbing) and (st.sprinting == true or self.state.trick)

		if not active and (self.was_active or self.state.trick) then
			self:reset_state(climbing)
		end
		self.was_active = active
	end)
end

cheat_client.movement_trick = movement_trick

local VK_MAP = {
	W = 0x57,
	S = 0x53,
	A = 0x41,
	D = 0x44,
	Q = 0x51,
	G = 0x47,
	F = 0x46,
	Up = 0x26,
	Down = 0x28,
}

local function sendKey(keyName: string, down: boolean)
	local kc = Enum.KeyCode[keyName]
	if not kc then return end
	local code = VK_MAP[keyName] or kc.Value

	if down and keypress then
		if pcall(keypress, code) then return end
	elseif (not down) and keyrelease then
		if pcall(keyrelease, code) then return end
	end

	if vim and vim.SendKeyEvent then
		pcall(vim.SendKeyEvent, vim, down, kc, false, game)
	end
end

local function tapKey(keyName: string)
	sendKey(keyName, true)
	task.wait(0.015)
	sendKey(keyName, false)
end

function movement_trick:is_active(): boolean
	return self.enabled == true and not (shared and shared.is_unloading)
end

function movement_trick:is_climbing_or_locked(character: Model?): boolean
	if not character then return true end
	local ok, st = pcall(getMovementState, character)
	if not ok or type(st) ~= "table" then return true end
	return (st.climbing or st.climbCooldown or st.broken or st.action) == true
end

function movement_trick:is_sprint_allowed(character: Model?): boolean
	if not character then return false end
	if self:is_climbing_or_locked(character) then return false end
	local ok, st = pcall(getMovementState, character)
	if not ok or type(st) ~= "table" then return false end
	return st.sprinting == true
end

function movement_trick:update_directions()
	local s = self.state
	if not (s.wDown or s.aDown or s.sDown or s.dDown) then
		self:reset_state(false)
		return
	end

	local wantUp = s.wDown and not s.sDown
	local wantDown = s.sDown and not s.wDown

	if wantUp and not s.upHeld then
		pcall(sendKey, "Up", true)
		s.upHeld = true
	elseif not wantUp and s.upHeld then
		pcall(sendKey, "Up", false)
		s.upHeld = false
	end

	if wantDown and not s.downHeld then
		pcall(sendKey, "Down", true)
		s.downHeld = true
	elseif not wantDown and s.downHeld then
		pcall(sendKey, "Down", false)
		s.downHeld = false
	end
end

function movement_trick:enter_trick(holdTime: number?)
	local s = self.state
	s.trick = true
	s.walkEntered = false
	pcall(sendKey, "S", false)
	if s.sDown and not s.wDown and not s.downHeld then
		pcall(sendKey, "Down", true)
		s.downHeld = true
	end
	pcall(sendKey, "Up", true)
	task.wait(holdTime or 0.04)
	if not self:is_active() then
		self:reset_state(false)
		return
	end
	pcall(sendKey, "Up", false)
	s.upHeld = false
	self:update_directions()
end

function movement_trick:start_run()
	if not self:is_active() then return end
	if not self:is_sprint_allowed(plr.Character) then return end
	local s = self.state
	if s.sDown and not s.wDown then
		pcall(sendKey, "Down", true)
		s.downHeld = true
	end
	tapKey("W")
	task.wait(self.cfg.runGap)
	if not self:is_active() then
		self:reset_state(false)
		return
	end
	pcall(sendKey, "W", true)
	self:enter_trick(self.cfg.runGap)
end

-- W
function movement_trick:on_w_down()
	if not self:is_active() then return end
	local s = self.state
	if s.wDown then return end
	s.wDown = true
	local now = os.clock()
	s.wIsSecond = (now - s.lastW) <= self.cfg.doubleTapWindow
	s.lastW = now
	s.wPressTime = now

	if self:is_climbing_or_locked(plr.Character) then
		pcall(sendKey, "W", true)
		return
	end

	if s.trick then
		if s.wIsSecond then
			if s.upHeld then
				pcall(sendKey, "Up", false)
				s.upHeld = false
			end
			pcall(sendKey, "W", false); task.wait(0.015); if not self:is_active() then return end
			pcall(sendKey, "W", true);  task.wait(0.015); if not self:is_active() then return end
			pcall(sendKey, "W", false); task.wait(0.015); if not self:is_active() then return end
			pcall(sendKey, "W", true)
			s.walkEntered = false
		end
		self:update_directions()
	else
		pcall(sendKey, "W", true)
	end
end

function movement_trick:on_w_up()
	if not self:is_active() then return end
	local s = self.state
	s.wDown = false
	local needed = s.wIsSecond and self.cfg.tapThreshold or self.cfg.firstHoldThreshold
	if s.trick then
		self:update_directions()
	elseif self:is_sprint_allowed(plr.Character)
		and (s.aDown or s.dDown or s.sDown)
		and (os.clock() - s.wPressTime >= needed)
	then
		self:enter_trick()
		if s.trick then
			s.walkEntered = not s.wIsSecond
		end
	else
		pcall(sendKey, "W", false)
	end
end

-- S
function movement_trick:on_s_down()
	if not self:is_active() then return end
	local s = self.state
	if s.sDown then return end
	s.sDown = true
	local now = os.clock()
	local dbl = (now - s.lastS) <= self.cfg.runTapWindow
	s.lastS = now

	if self:is_climbing_or_locked(plr.Character) then
		pcall(sendKey, "S", true)
		return
	end

	if s.trick then
		self:update_directions()
	elseif s.wDown and self:is_sprint_allowed(plr.Character) then
		self:enter_trick()
	elseif dbl then
		s.lastS = -10
		self:start_run()
	else
		pcall(sendKey, "S", true)
	end
end

function movement_trick:on_s_up()
	if not self:is_active() then return end
	local s = self.state
	s.sDown = false
	if s.trick then self:update_directions() else pcall(sendKey, "S", false) end
end

-- A / D
function movement_trick:on_side_down(axis: "A" | "D")
	if not self:is_active() then return end
	local s = self.state
	local isA = axis == "A"
	if (isA and s.aDown) or (not isA and s.dDown) then return end
	local now = os.clock()
	if isA then
		s.aDown = true
		local dbl = (now - s.lastA) <= self.cfg.runTapWindow
		s.lastA = now
		if s.trick then
			self:update_directions()
		elseif dbl and not s.wDown and self:is_sprint_allowed(plr.Character) then
			s.lastA = -10
			self:start_run()
		end
	else
		s.dDown = true
		local dbl = (now - s.lastD) <= self.cfg.runTapWindow
		s.lastD = now
		if s.trick then
			self:update_directions()
		elseif dbl and not s.wDown and self:is_sprint_allowed(plr.Character) then
			s.lastD = -10
			self:start_run()
		end
	end
end

function movement_trick:on_side_up(axis: "A" | "D")
	if not self:is_active() then return end
	local s = self.state
	if axis == "A" then s.aDown = false else s.dDown = false end
	if s.trick then self:update_directions() end
end

-- Q (dash cleanup)
function movement_trick:on_q_down()
	if not self:is_active() then return end
	local s = self.state
	if not s.trick or self:is_climbing_or_locked(plr.Character) then
		pcall(sendKey, "Q", true)
		return
	end
	if s.dashing then return end
	s.dashing = true
	if not s.wDown then
		pcall(sendKey, "W", false)
		if s.sDown then pcall(sendKey, "S", true) end
	end
	task.wait(0.015)
	if not self:is_active() then
		s.dashing = false
		return
	end
	pcall(sendKey, "Q", true)
end

function movement_trick:on_q_up()
	pcall(sendKey, "Q", false)
	local s = self.state
	if s.dashing then
		s.dashing = false
		task.wait(0.04)
		if self:is_active() and s.trick then
			self:reset_state(true)
		end
	end
end

-- G (charge cancel cleanup)
function movement_trick:on_g_down()
	if not self:is_active() then return end
	if self.state.trick then self:reset_state(true) end
end

-- F (run-blocking)
function movement_trick:on_f_down()
	if not self:is_active() then return end
	local s = self.state
	if s.fDown then return end
	s.fDown = true
	local char = plr.Character

	if s.trick and self:is_sprint_allowed(char) then
		s.blockMode = 1
		pcall(sendKey, "W", false)
		task.wait(self.cfg.blockPause)
		if not self:is_active() or not self:is_sprint_allowed(plr.Character) then
			s.blockMode = 0
			return
		end
		pcall(sendKey, "W", true);  task.wait(0.001); if not self:is_active() then s.blockMode = 0; return end
		pcall(sendKey, "W", false); task.wait(0.010); if not self:is_active() then s.blockMode = 0; return end
		pcall(sendKey, "F", true);  task.wait(0.001); if not self:is_active() then s.blockMode = 0; return end
		pcall(sendKey, "W", true)
		if not s.wDown then
			pcall(sendKey, "Up", true); task.wait(self.cfg.runGap); pcall(sendKey, "Up", false)
			s.upHeld = false
		end
		if s.downHeld then
			pcall(sendKey, "Down", false); task.wait(0.015); pcall(sendKey, "Down", true)
		end
	elseif s.wDown and self:is_sprint_allowed(char) then
		s.blockMode = 2
		pcall(sendKey, "W", false)
		task.wait(self.cfg.blockPause)
		if not self:is_active() or not self:is_sprint_allowed(plr.Character) then
			s.blockMode = 0
			return
		end
		pcall(sendKey, "W", true);  task.wait(0.001); if not self:is_active() then s.blockMode = 0; return end
		pcall(sendKey, "W", false); task.wait(0.010); if not self:is_active() then s.blockMode = 0; return end
		pcall(sendKey, "F", true);  task.wait(0.001); if not self:is_active() then s.blockMode = 0; return end
		pcall(sendKey, "W", true)
	else
		s.blockMode = 0
		pcall(sendKey, "F", true)
	end
end

function movement_trick:on_f_up()
	local s = self.state
	s.fDown = false
	pcall(sendKey, "F", false)
	if s.blockMode ~= 0 then
		task.wait(0.010)
		if self:is_active() and s.blockMode == 2 and not s.wDown and not s.trick then
			pcall(sendKey, "W", false)
		end
	end
	s.blockMode = 0
end

    local cpu = {
        services = {
            uis = Services.UserInputService,
            vs = Services.VirtualUser,
            rs = Services.RunService,
            ugs = UserSettings():Ge... (2 MB left)
