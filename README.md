# Little Farmer 🌱

NodeMCU (ESP8266) WiFi robot with a touch-friendly D-pad web interface.
Open a browser on your phone → drive the robot around.

## Setup

1. Flash NodeMCU firmware to your ESP8266
2. Copy `config.lua` and fill in your WiFi credentials and pin mapping
3. Upload `config.lua` and `init.lua` to the board
4. Open `http://192.168.1.50` (or your configured IP) in a browser

## Wiring (L298N)

| config.lua key | NodeMCU GPIO | L298N Pin |
|----------------|-------------|-----------|
| enA            | 5           | ENA       |
| in1            | 4           | IN1       |
| in2            | 3           | IN2       |
| in3            | 2           | IN3       |
| in4            | 1           | IN4       |
| enB            | 6           | ENB       |

## Controls

Touch or click the D-pad buttons. **Hold** to keep moving, **release** to stop.

```
      [ ▲ ]
[ ◀ ] [ ■ ] [ ▶ ]
      [ ▼ ]
```

## Files

| File         | Purpose                              |
|--------------|--------------------------------------|
| `init.lua`   | Main script — motor control + web UI |
| `config.lua` | WiFi credentials & pin config        |
| `.gitignore` | Keeps zips and secrets out of git    |
