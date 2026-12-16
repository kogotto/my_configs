local function Entry(query, desc)
    return {
        query = query,
        desc = desc,
    }
end

local textObjects = {
    af = Entry('@function.outer', 'All function'),
    ['if'] = Entry('@function.inner', 'Function body'),
    ac = Entry('@class.outer', 'All class'),
    ic = Entry('@class.inner', 'Class body'),
    aa = Entry('@parameter.outer', 'Parameter with delimeter'),
    ia = Entry('@parameter.inner', 'Parameter name'),
    as = Entry('@statement.outer', 'Statement'),
    ab = Entry('@block.outer', 'All block'),
    ib = Entry('@block.inner', 'Inner block')
}

local function setSelectMappings(setKeymap)
    local select = require('nvim-treesitter-textobjects.select')

    for key, entry in pairs(textObjects) do
        setKeymap(
            {'x', 'o'},
            key,
            function()
                select.select_textobject(entry.query, 'textobjects')
            end,
            entry.desc
        )
    end
end

local function setMoveMappings(setKeymap)
    local move = require('nvim-treesitter-textobjects.move')

    setKeymap(
        {'n', 'x', 'o'},
        ']m',
        function()
            move.goto_next_start('@function.outer', 'textobjects')
        end,
        'Go to next function start'
    )
    setKeymap(
        {'n', 'x', 'o'},
        ']M',
        function()
            move.goto_next_end('@function.outer', 'textobjects')
        end,
        'Go to next function end'
    )
    setKeymap(
        {'n', 'x', 'o'},
        '[m',
        function()
            move.goto_previous_start('@function.outer', 'textobjects')
        end,
        'Go to previous function start'
    )
    setKeymap(
        {'n', 'x', 'o'},
        '[M',
        function()
            move.goto_previous_end('@function.outer', 'textobjects')
        end,
        'Go to previous function end'
    )
    setKeymap(
        {'n', 'x', 'o'},
        ']c',
        function()
            move.goto_next_start('@class.outer', 'textobjects')
        end,
        'Go to next class start'
    )
    setKeymap(
        {'n', 'x', 'o'},
        '[c',
        function()
            move.goto_previous_start('@class.outer', 'textobjects')
        end,
        'Go to previous class start'
    )
    setKeymap(
        {'n', 'x', 'o'},
        ']C',
        function()
            move.goto_next_end('@class.outer', 'textobjects')
        end,
        'Go to next class end'
    )
    setKeymap(
        {'n', 'x', 'o'},
        '[C',
        function()
            move.goto_previous_end('@class.outer', 'textobjects')
        end,
        'Go to previous class end'
    )
end

local function setSwapMappings(setKeymap)
    local swap = require('nvim-treesitter-textobjects.swap')

    setKeymap(
        'n',
        '<leader>a',
        function()
            swap.swap_next('@parameter.inner')
        end,
        'Swap parameter with next one'
    )
    setKeymap(
        'n',
        '<leader>A',
        function()
            swap.swap_previous('@parameter.inner')
        end,
        'Swap parameter with previous one'
    )
end

local function setMappings()
    local setKeymap = require('core.keymap').global()

    setSelectMappings(setKeymap)
    setMoveMappings(setKeymap)
    setSwapMappings(setKeymap)
end

local function configTreesitterObjects()
    local tsto = require('nvim-treesitter-textobjects')
    tsto.setup({
        select = {
            lookahead = true,
        },
        move = {
            set_jumps = true,
        },
    })

    setMappings()
end

return {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
    },
    config = configTreesitterObjects,
}
