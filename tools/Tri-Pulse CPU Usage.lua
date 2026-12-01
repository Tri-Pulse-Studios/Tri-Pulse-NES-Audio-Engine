
-- ================================================================
-- Tri-Pulse NES Music Engine CPU Usage Profiler with Histogram
-- Automatically detects Update_Music's JSR through its $4015 read
-- Measures CPU cycles from JSR entry through RTS return
-- ================================================================

local FRAME_LOG_SIZE = 1000
local APU_STATUS_ADDR = 0x4015
local SCANLINE_CYCLE = 113.666

local discovered = false
local measuring = false

local jsrAddress = nil
local returnAddress = nil

local startCycle = 0
local startSP = 0

local frameCycles = 0
local totalFrames = 0
local cycleLog = {}
local maxCycleEver = 0

-- === Histogram settings ===
local histogramBuckets = {
    "<10", "11", "12", "13", "14", "15-16",
    "17-18", "19-20", "21-25", "26-30", "31-35", "36-40",
    "41-50", ">50"
}

local histogramCounts = {}
for i = 1, #histogramBuckets do histogramCounts[i] = 0 end


-- === Forward declarations ===
local onUpdateMusicEntry
local onUpdateMusicReturn


-- === Helper: Read master clock ===
local function getCycleCount()
    return emu.getState().masterClock or 0
end


-- === Helper: Read CPU stack pointer ===
local function getStackPointer()
    return emu.getState()["cpu.sp"]
end


-- === Helper: Read stack memory ===
local function readStackByte(address)
    return emu.read(address, emu.memType.nesDebug, false)
end


-- === Helper: Compute Statistics ===
local function calcStats()
    if #cycleLog == 0 then return nil end

    -- Copy instead of mutating original.
    local sorted = {}
    for i, v in ipairs(cycleLog) do
        sorted[i] = v
    end

    table.sort(sorted, function(a, b) return a > b end)
    local n = #sorted

    local max1000 = sorted[1]
    local sum = 0

    for _, v in ipairs(sorted) do sum = sum + v end
    local avgAll = sum / n

    local function avgTopPercent(p)
        local count = math.max(1, math.floor(n * p))
        local sumP = 0

        for i = 1, count do
            sumP = sumP + sorted[i]
        end

        return sumP / count
    end

    return {
        max1000 = max1000,
        avgAll = avgAll,
        avg10 = avgTopPercent(0.10),
        avg1 = avgTopPercent(0.01),
        avg01 = avgTopPercent(0.001),
    }
end


-- === Callback: Update_Music JSR entry ===
onUpdateMusicEntry = function(addr, value)
    if not discovered or measuring then return end

    local sp = getStackPointer()
    if sp == nil then return end

    measuring = true
    startSP = sp
    startCycle = getCycleCount()
end


-- === Callback: Update_Music RTS return ===
onUpdateMusicReturn = function(addr, value)
    if not measuring then return end

    local sp = getStackPointer()
    if sp == nil then return end

    -- Ensure the original caller's stack has been restored.
    if sp ~= startSP then return end

    local diff = getCycleCount() - startCycle

    measuring = false
    startCycle = 0
    frameCycles = diff

    if frameCycles <= 0 then
        frameCycles = 0
        return
    end

    -- Calculate scanlines.
    local scanlines = math.floor(frameCycles / SCANLINE_CYCLE + 0.5)

    -- Update histogram.
    if scanlines <= 10 then
        histogramCounts[1] = histogramCounts[1] + 1
    elseif scanlines == 11 then
        histogramCounts[2] = histogramCounts[2] + 1
    elseif scanlines == 12 then
        histogramCounts[3] = histogramCounts[3] + 1
    elseif scanlines == 13 then
        histogramCounts[4] = histogramCounts[4] + 1
    elseif scanlines == 14 then
        histogramCounts[5] = histogramCounts[5] + 1
    elseif scanlines == 15 or scanlines == 16 then
        histogramCounts[6] = histogramCounts[6] + 1
    elseif scanlines == 17 or scanlines == 18 then
        histogramCounts[7] = histogramCounts[7] + 1
    elseif scanlines == 19 or scanlines == 20 then
        histogramCounts[8] = histogramCounts[8] + 1
    elseif scanlines >= 21 and scanlines <= 25 then
        histogramCounts[9] = histogramCounts[9] + 1
    elseif scanlines >= 26 and scanlines <= 30 then
        histogramCounts[10] = histogramCounts[10] + 1
    elseif scanlines >= 31 and scanlines <= 35 then
        histogramCounts[11] = histogramCounts[11] + 1
    elseif scanlines >= 36 and scanlines <= 40 then
        histogramCounts[12] = histogramCounts[12] + 1
    elseif scanlines >= 41 and scanlines <= 50 then
        histogramCounts[13] = histogramCounts[13] + 1
    else
        histogramCounts[14] = histogramCounts[14] + 1
    end

    -- Insert into cycle log.
    if #cycleLog >= FRAME_LOG_SIZE then
        table.remove(cycleLog, 1)
    end

    table.insert(cycleLog, frameCycles)

    if frameCycles > maxCycleEver then
        maxCycleEver = frameCycles
    end

    frameCycles = 0
end


-- === Callback: When $4015 is first read ===
local function onApuStatusRead(addr, value)
    if discovered then return end

    local sp = getStackPointer()
    if sp == nil then
        emu.log("ERROR: Could not read CPU stack pointer.")
        return
    end

    -- JSR pushes the address of its final operand byte.
    -- Stack layout:
    -- $0100 + SP + 1 = low byte
    -- $0100 + SP + 2 = high byte

    local low = readStackByte(0x0100 + sp + 1)
    local high = readStackByte(0x0100 + sp + 2)

    if low == nil or high == nil then
        emu.log("ERROR: Could not read JSR return address from stack.")
        return
    end

    local pushedAddress = low + high * 256

    jsrAddress = pushedAddress - 2
    returnAddress = pushedAddress + 1

    discovered = true

    emu.log("========================================")
    emu.log("Tri-Pulse CPU Profiler")
    emu.log(string.format("Detected JSR:    $%04X", jsrAddress))
    emu.log(string.format("Return address:  $%04X", returnAddress))
    emu.log("Discovery call excluded from measurements.")
    emu.log("========================================")

    -- Watch execution of the discovered JSR.
    emu.addMemoryCallback(
        onUpdateMusicEntry,
        emu.callbackType.exec,
        jsrAddress
    )

    -- Watch execution immediately after the JSR returns.
    emu.addMemoryCallback(
        onUpdateMusicReturn,
        emu.callbackType.exec,
        returnAddress
    )
end


-- === Callback: Draw every frame ===
local function onFrame()
    totalFrames = totalFrames + 1

    local x, y = 10, 10
    local lineHeight = 10
    local bgColor = 0x88888888
    local fgColor = 0xFFFFFFFF
    local shadowColor = 0x80000000

    -- Function to draw a line of text.
    local line = function(txt)
        emu.drawString(x, y, txt, fgColor, shadowColor)
        y = y + lineHeight
    end

    -- Discovery status.
    if not discovered then
        emu.drawRectangle(x - 2, y - 2, 300, 24, bgColor, true, 1)
        line("Tri-Pulse CPU Profiler")
        line("Waiting for first $4015 read...")
        return
    end

    local stats = calcStats()

    -- Draw background rectangle.
    local rectHeight = 10 * (11 + #histogramBuckets)
    emu.drawRectangle(x - 2, y - 2, 300, rectHeight, bgColor, true, 1)

    line(string.format("Update_Music: $%04X", jsrAddress))
    line(string.format("Frames: %d", totalFrames))

    if not stats then
        line("Waiting for first measured call...")
        return
    end

    local labelX = x
    local valueX = x + 110

    local function lineKV(label, value)
        emu.drawString(labelX, y, label, fgColor, shadowColor)
        emu.drawString(valueX, y, value, fgColor, shadowColor)
        y = y + lineHeight
    end

    lineKV(
        string.format("Avg (Last %d):", FRAME_LOG_SIZE),
        string.format("%.1f", stats.avgAll)
    )

    lineKV("Avg Worst 10%:", string.format("%.1f", stats.avg10))
    lineKV("Avg Worst 1%:", string.format("%.1f", stats.avg1))

    lineKV(
        string.format("Max (Last %d):", FRAME_LOG_SIZE),
        string.format("%d", stats.max1000)
    )

    lineKV("Max Ever:", string.format("%d", maxCycleEver))

    -- Histogram.
    line("")
    line("Scanline Histogram:")

    for i, bucket in ipairs(histogramBuckets) do
        line(string.format("%6s: %d", bucket, histogramCounts[i]))
    end
end


-- === Register Callbacks ===
emu.addMemoryCallback(
    onApuStatusRead,
    emu.callbackType.read,
    APU_STATUS_ADDR
)

emu.addEventCallback(onFrame, emu.eventType.endFrame)

emu.displayMessage(
    "CPU Profiler",
    "Initialized — waiting for $4015 read"
)
