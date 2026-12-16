local qt_colors = {
    white = 'ffffff',
    black = '000000',
    red = 'ff0000',
    darkRed = '800000',
    green = '00ff00',
    darkGreen = '008000',
    blue = '0000ff',
    darkBlue = '000080',
    cyan = '00ffff',
    darkCyan = '008080',
    magenta = 'ff00ff',
    darkMagenta = '800080',
    yellow = 'ffff00',
    darkYellow = '808000',
    gray = 'a0a0a4',
    darkGray = '808080',
    lightGray = 'c0c0c0',
}

return {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
        options = {
            display = {
                mode = 'virtualtext',
            },
            hex = {
                default = true, -- default value for unset format keys (see above)
                rgb = true, -- #RGB (3-digit)
                rgba = true, -- #RGBA (4-digit)
                rrggbb = true, -- #RRGGBB (6-digit)
                rrggbbaa = false, -- #RRGGBBAA (8-digit)
                hash_aarrggbb = false, -- #AARRGGBB (QML-style, alpha first)
                aarrggbb = false, -- 0xAARRGGBB
                no_hash = true, -- hex without '#' at word boundaries
            },
            parsers = {
                custom = {
                    {
                        name = 'QColor',
                        prefixes = {'QColor',},
                        parse = function(ctx)
                            local full_rgb, r, g, b = ctx.line:match('^(QColor[%.%a]*%(%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)[^%)]*%))', ctx.col)
                            if full_rgb then
                                r, g, b = tonumber(r), tonumber(g), tonumber(b)
                                if r <= 255 and g <= 255 and b <= 255 then
                                    return #full_rgb, string.format('%02x%02x%02x', r, g, b)
                                end
                            end
                            return nil
                        end,
                    },
                    {
                        name = 'Qt.GlobalColor',
                        prefixes = { 'Qt.GlobalColor' },
                        parse = function(ctx)
                            local sub = ctx.line:sub(ctx.col)
                            local full_qt, color_name = sub:match('^(Qt%.GlobalColor%.([%a]+))')
                            if full_qt and qt_colors[color_name] then
                                return #full_qt, qt_colors[color_name]
                            end
                        end,
                    },
                },
            },
        },
    },
}
