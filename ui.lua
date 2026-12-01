-- Шкала слоя в стиле счёта раунда:
--   [иконка] Слой
--   [  12 / 18  ]     <- набранные очки блайнда / цель
--   [   +5      ]     <- очки слоя текущей руки (растут во время подсчёта)

local function icon_node()
    local atlas = G.ASSET_ATLAS['layer_icon']
    if not atlas then return nil end
    local sprite = Sprite(0, 0, 0.45, 0.45, atlas, { x = 0, y = 0 })
    return { n = G.UIT.O, config = { object = sprite } }
end

local function create_box()
    local title = {
        { n = G.UIT.T, config = { ref_table = LAYER.ui, ref_value = 'label', scale = 0.42, colour = G.C.UI.TEXT_LIGHT, shadow = true } },
    }
    local icon = icon_node()
    if icon then table.insert(title, 1, icon) end

    -- колба (арт автора), заполняется снизу вверх
    local flask_nodes = {}
    local atlas = G.ASSET_ATLAS['layer_meter']
    if atlas then
        LAYER.flask = Sprite(0, 0, 0.36, 2.4, atlas, { x = 0, y = 0 })
        LAYER.flask_frame = 0
        flask_nodes[1] = { n = G.UIT.C, config = { align = 'cm', padding = 0.05 }, nodes = {
            { n = G.UIT.O, config = { object = LAYER.flask } },
        } }
    end

    LAYER.box = UIBox {
        definition = {
            n = G.UIT.ROOT,
            config = { align = 'cm', padding = 0.1, r = 0.1, colour = G.C.DYN_UI.MAIN, emboss = 0.05 },
            nodes = {
                flask_nodes[1],
                { n = G.UIT.C, config = { align = 'cm', padding = 0.05 }, nodes = {
                    { n = G.UIT.R, config = { align = 'cm', padding = 0.03 }, nodes = title },
                    -- очки блайнда / цель
                    { n = G.UIT.R, config = { align = 'cm', r = 0.1, padding = 0.08, minw = 2.6, minh = 0.7, colour = G.C.DYN_UI.BOSS_DARK or G.C.BLACK, emboss = 0.05 }, nodes = {
                        { n = G.UIT.T, config = { ref_table = LAYER.ui, ref_value = 'points', scale = 0.7, colour = G.C.WHITE, shadow = true } },
                        { n = G.UIT.T, config = { text = ' / ', scale = 0.45, colour = G.C.UI.TEXT_INACTIVE } },
                        { n = G.UIT.T, config = { ref_table = LAYER.ui, ref_value = 'target', scale = 0.45, colour = G.C.UI.TEXT_INACTIVE } },
                    } },
                    -- очки текущей руки
                    { n = G.UIT.R, config = { align = 'cm', r = 0.1, padding = 0.06, minw = 1.6, minh = 0.5, colour = G.C.PURPLE, emboss = 0.05 }, nodes = {
                        { n = G.UIT.T, config = { ref_table = LAYER.ui, ref_value = 'hand', scale = 0.5, colour = G.C.WHITE, shadow = true } },
                    } },
                } },
            },
        },
        config = { major = G.ROOM_ATTACH, align = 'cri', offset = { x = -0.3, y = 0 } },
    }
end

local function remove_box()
    if LAYER.box then
        LAYER.box:remove()
        LAYER.box = nil
        LAYER.flask = nil
    end
end

function LAYER.update_ui(dt)
    local show = LAYER.enabled() and G.ROOM_ATTACH and G.GAME.blind and G.GAME.blind.in_blind
        and G.STATE ~= G.STATES.GAME_OVER
    if not show then
        remove_box()
        return
    end
    local L = G.GAME.layer
    -- после загрузки сохранения подтягиваем экранные числа к настоящим
    if LAYER.disp.round ~= L.round then
        LAYER.disp.points = L.points
        LAYER.disp.hand = 0
        LAYER.disp.round = L.round
    end
    LAYER.ui.label = localize('k_layer')
    LAYER.ui.points = number_format(math.floor(LAYER.disp.points))
    LAYER.ui.target = number_format(LAYER.target())
    LAYER.ui.hand = (LAYER.disp.hand > 0) and ('+' .. number_format(math.floor(LAYER.disp.hand))) or '0'
    if not LAYER.box then create_box() end
    -- уровень в колбе идёт за экранным счётом, поэтому заполняется вместе с анимацией
    if LAYER.flask then
        local t = LAYER.target()
        local ratio = (t <= 0) and 1 or math.min(1, math.max(0, LAYER.disp.points / t))
        local frame = math.floor(ratio * 20 + 1e-9)
        if frame ~= LAYER.flask_frame then
            LAYER.flask_frame = frame
            LAYER.flask:set_sprite_pos({ x = frame, y = 0 })
        end
    end
    if LAYER.flash and LAYER.box then
        LAYER.box:juice_up(0.15, 0.15)
        LAYER.flash = nil
    end
end

-- Экран выбора блайнда: под «Наберите хотя бы N» добавляем «Слой: M»
local function find_score_row(node, label)
    if type(node) ~= 'table' or type(node.nodes) ~= 'table' then return nil end
    for i, child in ipairs(node.nodes) do
        if type(child) == 'table' and type(child.nodes) == 'table' then
            for _, g in ipairs(child.nodes) do
                if type(g) == 'table' and g.config and g.config.text == label then return node, i end
            end
        end
        local p, j = find_score_row(child, label)
        if p then return p, j end
    end
    return nil
end

local blind_choice_ref = create_UIBox_blind_choice
function create_UIBox_blind_choice(type, run_info)
    local t = blind_choice_ref(type, run_info)
    if not LAYER.enabled() then return t end
    local ok, err = pcall(function()
        local parent, i = find_score_row(t, localize('ph_blind_score_at_least'))
        if not parent then return end
        local amt = LAYER.preview_target(type)
        local st = G.GAME.round_resets.blind_states[type]
        local disabled = st == 'Defeated' or st == 'Skipped'
        -- вставляем после строки с числом фишек (она идёт сразу за подписью)
        table.insert(parent.nodes, math.min(i + 2, #parent.nodes + 1), {
            n = G.UIT.R, config = { align = 'cm', padding = 0.03 }, nodes = {
                { n = G.UIT.T, config = { text = localize('k_layer') .. ': ', scale = 0.35, colour = G.C.UI.TEXT_LIGHT } },
                { n = G.UIT.T, config = { text = number_format(amt), scale = 0.45, colour = disabled and G.C.UI.TEXT_INACTIVE or G.C.PURPLE, shadow = true } },
            },
        })
    end)
    if not ok then sendWarnMessage('Layer blind UI: ' .. tostring(err), 'LayerMod') end
    return t
end
