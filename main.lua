return {
    entry = function()
        permit = ui.hide and ui.hide() or ya.hide()
        local output, err_code = Command("hx"):stdin(Command.INHERIT):stdout(Command.INHERIT):stderr(Command.PIPED):spawn()
        if output and not err_code then
            output, err_code = output:wait_with_output()
        end
        if err_code ~= nil then
            ya.notify({
                title = "Failed to run helix command",
                content = "Status: " .. err_code,
                level = "error",
                timeout = 5,
            })
        elseif not output.status.success then
            ya.notify({
                title = "helix in" .. cwd .. "failed, exit code " .. output.status.code,
                content = output.stderr,
                level = "error",
                timeout = 5,
            })
        end
    end,
}
