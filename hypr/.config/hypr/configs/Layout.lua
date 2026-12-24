---@module 'hl'

-- "columns" layout: each window gets an equal horizontal slice of the workspace.
-- 1 window → 100%, 2 windows → 50/50, 3 windows → 33/33/33, etc.
hl.layout.register("columns", {
    recalculate = function(ctx)
        local n = #ctx.targets
        for i, target in ipairs(ctx.targets) do
            target:place(ctx:column(i, n))
        end
    end,
})
