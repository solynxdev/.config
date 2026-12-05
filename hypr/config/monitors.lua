hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

local monitorConfig = package.searchpath("config/monitors.local", package.path, "/")
if monitorConfig then
    return dofile(monitorConfig)
end

return {}
