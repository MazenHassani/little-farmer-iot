-- init.lua - Little Farmer IoT Robot
-- NodeMCU (ESP8266) WiFi robot controller
-- Serves a D-pad web UI for touch/click control

dofile("config.lua")

-- Pin setup
local pins = {cfg.enA, cfg.in1, cfg.in2, cfg.enB, cfg.in3, cfg.in4}
for _, p in ipairs(pins) do gpio.mode(p, gpio.OUTPUT) end
gpio.write(cfg.enA, gpio.HIGH)
gpio.write(cfg.enB, gpio.HIGH)

-- Motor control
local function stop()
  gpio.write(cfg.in1, gpio.LOW)
  gpio.write(cfg.in2, gpio.LOW)
  gpio.write(cfg.in3, gpio.LOW)
  gpio.write(cfg.in4, gpio.LOW)
end

local function forward()
  stop()
  gpio.write(cfg.in1, gpio.HIGH)
  gpio.write(cfg.in4, gpio.HIGH)
end

local function backward()
  stop()
  gpio.write(cfg.in2, gpio.HIGH)
  gpio.write(cfg.in3, gpio.HIGH)
end

local function turnRight()
  stop()
  gpio.write(cfg.in2, gpio.HIGH)
  gpio.write(cfg.in4, gpio.HIGH)
end

local function turnLeft()
  stop()
  gpio.write(cfg.in1, gpio.HIGH)
  gpio.write(cfg.in3, gpio.HIGH)
end

-- Web UI (D-pad)
local html = [[<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Little Farmer</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body { background: #1a1a2e; display: flex; flex-direction: column;
           align-items: center; justify-content: center; height: 100vh;
           font-family: sans-serif; color: #eee; user-select: none; }
    h1 { margin-bottom: 8px; font-size: 1.4rem; letter-spacing: 2px; }
    #status { font-size: 0.85rem; color: #888; margin-bottom: 32px; }
    .dpad { display: grid; grid-template-columns: repeat(3, 72px);
            grid-template-rows: repeat(3, 72px); gap: 8px; }
    .btn { background: #16213e; border: 2px solid #0f3460; border-radius: 12px;
           display: flex; align-items: center; justify-content: center;
           font-size: 1.8rem; cursor: pointer; transition: background 0.1s;
           -webkit-tap-highlight-color: transparent; }
    .btn:active, .btn.active { background: #e94560; border-color: #e94560; }
    .empty { visibility: hidden; }
  </style>
</head>
<body>
  <h1>🌱 Little Farmer</h1>
  <div id="status">idle</div>
  <div class="dpad">
    <div class="empty"></div>
    <div class="btn" id="btn-forward"  ontouchstart="send('forward')"  ontouchend="send('stop')" onmousedown="send('forward')"  onmouseup="send('stop')">▲</div>
    <div class="empty"></div>
    <div class="btn" id="btn-left"     ontouchstart="send('left')"     ontouchend="send('stop')" onmousedown="send('left')"     onmouseup="send('stop')">◀</div>
    <div class="btn" id="btn-stop"     ontouchstart="send('stop')"     onmousedown="send('stop')">■</div>
    <div class="btn" id="btn-right"    ontouchstart="send('right')"    ontouchend="send('stop')" onmousedown="send('right')"    onmouseup="send('stop')">▶</div>
    <div class="empty"></div>
    <div class="btn" id="btn-backward" ontouchstart="send('backward')" ontouchend="send('stop')" onmousedown="send('backward')" onmouseup="send('stop')">▼</div>
    <div class="empty"></div>
  </div>
  <script>
    var status = document.getElementById('status');
    function send(cmd) {
      status.textContent = cmd;
      var x = new XMLHttpRequest();
      x.open('GET', '/?cmd=' + cmd, true);
      x.send();
    }
  </script>
</body>
</html>]]

-- WiFi connect
wifi.setmode(wifi.STATION)
wifi.sta.config(cfg.wifi_ssid, cfg.wifi_password)
wifi.sta.setip({ip=cfg.static_ip, netmask=cfg.netmask, gateway=cfg.gateway})
print("Connecting to " .. cfg.wifi_ssid .. "...")
print("IP: " .. cfg.static_ip)

-- HTTP server
local srv = net.createServer(net.TCP)
srv:listen(cfg.web_port, function(conn)
  conn:on("receive", function(client, request)
    local cmd = string.match(request, "cmd=(%a+)")
    if     cmd == "forward"  then forward()
    elseif cmd == "backward" then backward()
    elseif cmd == "right"    then turnRight()
    elseif cmd == "left"     then turnLeft()
    else                          stop()
    end
    client:send(html)
    client:close()
    collectgarbage()
  end)
end)

print("Web server running on port " .. cfg.web_port)
