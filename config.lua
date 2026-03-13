-- config.lua
-- WiFi and hardware configuration
-- ⚠️  Do NOT commit real credentials — add config.lua to .gitignore if needed

cfg = {
  wifi_ssid     = "YOUR_WIFI_SSID",
  wifi_password = "YOUR_WIFI_PASSWORD",
  static_ip     = "192.168.1.50",
  netmask       = "255.255.255.0",
  gateway       = "192.168.1.1",
  web_port      = 80,

  -- L298N pin mapping (NodeMCU GPIO numbers)
  enA = 5,
  in1 = 4,
  in2 = 3,
  enB = 6,
  in3 = 2,
  in4 = 1,
}
