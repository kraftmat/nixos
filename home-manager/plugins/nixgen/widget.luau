local busy = false
local lastRun = 0

local function refresh(force)
    if busy then
        return
    end
    local now = os.time()
    if not force and now - lastRun < 60 then
        return
    end
    lastRun = now
    busy = true
    noctalia.runAsync(
        "du -schL /nix/var/nix/profiles/system-* 2>/dev/null | tail -1 | cut -f1",
        function(result)
            busy = false
            if result.exitCode ~= 0 then
                barWidget.setText("?")
                barWidget.setTooltip("Nix generations: unavailable")
                return
            end
            local size = string.gsub(result.stdout, "%s+$", "")
            if size == "" then
                size = "0B"
            end
            barWidget.setText(size)
            barWidget.setGlyph("package")
            noctalia.runAsync(
                "nix path-info -Sh /run/current-system 2>/dev/null | cut -f2",
                function(nar)
                    local closure = ""
                    if nar.exitCode == 0 then
                        closure = string.gsub(nar.stdout, "%s+$", "")
                    end
                    if closure ~= "" then
                        barWidget.setTooltip(
                            "Nix generations (disk): " .. size .. "\nCurrent generation (NAR closure): " .. closure
                        )
                    else
                        barWidget.setTooltip("Nix generations (disk): " .. size)
                    end
                end,
                10000
            )
        end,
        10000
    )
end

function update()
    refresh(false)
end

function onClick()
    noctalia.runAsync(
        "du -shL /nix/var/nix/profiles/system-* 2>/dev/null | sort -h",
        function(result)
            if result.exitCode == 0 and result.stdout ~= "" then
                barWidget.setTooltip(result.stdout)
            end
        end,
        10000
    )
    refresh(true)
end

refresh(true)
