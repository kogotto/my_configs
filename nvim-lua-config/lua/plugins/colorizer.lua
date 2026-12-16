return {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
        options = {
            display = {
                mode = 'virtualtext',
                virtualtext = {
                    position = 'after',
                },
            },
            parsers = {
                custom = {
                    {
                        name = 'QColor',
                        prefixes = {'QColor',},
                        parse = function(ctx)
                            local full_rgb, r, g, b = ctx.line:match("^(QColor[%.%a]*%(%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)[^%)]*%))", ctx.col)
                            if full_rgb then
                                r, g, b = tonumber(r), tonumber(g), tonumber(b)
                                if r <= 255 and g <= 255 and b <= 255 then
                                    return #full_rgb, string.format("%02x%02x%02x", r, g, b)
                                end
                            end
                            return nil
                        end,
                    },
                },
            },
        },
    },
}
