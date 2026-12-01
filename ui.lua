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

    LAYER.box = UIBox {
        definition = {
            n = G.UIT.ROOT,
            config = { align = 'cm', padding = 0.1, r = 0.1, colour = G.C.DYN_UI.MAIN, emboss = 0.05 },
            nodes = {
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
    LAYER.ui.target = number_format(L.target)
    LAYER.ui.hand = (LAYER.disp.hand > 0) and ('+' .. number_format(math.floor(LAYER.disp.hand))) or '0'
    if not LAYER.box then create_box() end
    if LAYER.flash and LAYER.box then
        LAYER.box:juice_up(0.15, 0.15)
        LAYER.flash = nil
    end
end
