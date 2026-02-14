wifi.setmode(wifi.STATION)
wifi.sta.config("Didi","hosn12345")
print(wifi.sta.getip())
wifi.sta.setip({ip="192.168.1.50",netmask="255.255.255.0",gateway="192.168.1.1"})
enA = 5;    in1 = 4;    in2 = 3;
enB = 6;    in3 = 2;    in4 = 1;

gpio.mode(enA,gpio.OUTPUT)
gpio.mode(in1,gpio.OUTPUT)
gpio.mode(in2,gpio.OUTPUT)

gpio.mode(enB,gpio.OUTPUT)
gpio.mode(in3,gpio.OUTPUT)
gpio.mode(in4,gpio.OUTPUT)

gpio.write(enA, gpio.HIGH);
gpio.write(enB, gpio.HIGH);

function off()
gpio.write(in1, gpio.LOW);
gpio.write(in2, gpio.LOW);
gpio.write(in3, gpio.LOW);
gpio.write(in4, gpio.LOW);
end

function forward() 
off();
gpio.write(in1, gpio.HIGH);
gpio.write(in2, gpio.LOW);
gpio.write(in3, gpio.LOW);
gpio.write(in4, gpio.HIGH);
end

function backward()
off();
gpio.write(in1, gpio.LOW);
gpio.write(in2, gpio.HIGH);
gpio.write(in3, gpio.HIGH);
gpio.write(in4, gpio.LOW);
end

function clockwise()
off()
gpio.write(in1, gpio.LOW);
gpio.write(in2, gpio.HIGH);
gpio.write(in3, gpio.LOW);
gpio.write(in4, gpio.HIGH);
end

function counterclockwise()
off();
gpio.write(in1, gpio.HIGH);
gpio.write(in2, gpio.LOW);
gpio.write(in3, gpio.HIGH);
gpio.write(in4, gpio.LOW);
end

srv=net.createServer(net.TCP) 
srv:listen(80,function(conn) 
    conn:on("receive", function(client,request)
        local buf = "";
        local _, _, method, path, vars = string.find(request, "([A-Z]+) (.+)?(.+) HTTP");
        if(method == nil)then 
            _, _, method, path = string.find(request, "([A-Z]+) (.+) HTTP"); 
        end
        local _GET = {}
        if (vars ~= nil)then 
            for k, v in string.gmatch(vars, "(%w+)=(%w+)&*") do 
                _GET[k] = v 
            end 
        end
        
        buf = buf.."<!DOCTYPE HTML>"
        buf = buf.."<html><head>";
        buf = buf.."<meta charset=\"utf-8\">";
        buf = buf.."<meta http-equiv=\"X-UA-Compatible\" content=\"IE=edge\">";
        buf = buf.."<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">";
        buf = buf.."<script src=\"https://code.jquery.com/jquery-2.1.3.min.js\"></script>";
        buf = buf.."<link rel=\"stylesheet\" href=\"https://maxcdn.bootstrapcdn.com/bootstrap/3.3.5/css/bootstrap.min.css\">";
        buf = buf.."</head><div class=\"container\">";
        buf = buf.."<h1>Decentralized Task Assignment</h1>";
        buf = buf.."<h3>AgentT</h3>";
        buf = buf.."<form role=\"form\">";
        buf = buf.."<div class=\"radio\">";
        buf = buf.."<label><input type=\"radio\" name=\"control\" value=\"selfcontrol\" onclick=\"this.form.submit()\">selfcontrol</input>";
        buf = buf.."<label><label><input type=\"radio\" name=\"control\" value=\"off\" onclick=\"this.form.submit()\">off</input>";
        buf = buf.."<label><label><input type=\"radio\" name=\"control\" value=\"forward\" onclick=\"this.form.submit()\">forward</input>";
        buf = buf.."<label><label><input type=\"radio\" name=\"control\" value=\"backward\" onclick=\"this.form.submit()\">backward</input>";
        buf = buf.."<label><label><input type=\"radio\" name=\"control\" value=\"clockwise\" onclick=\"this.form.submit()\">clockwise</input>";
        buf = buf.."<label><label><input type=\"radio\" name=\"control\" value=\"counterclockwise\" onclick=\"this.form.submit()\">counterclockwise</input>";
        buf = buf.."</label></div>";
        buf = buf.."</form>";
        buf = buf.."</div>";
        buf = buf.."</html>"

        if(_GET.control == "off")then
            off();
        elseif(_GET.control == "forward")then
            forward();
        elseif(_GET.control == "backward")then
            backward();          
        elseif(_GET.control == "clockwise")then
            clockwise();
        elseif(_GET.control == "counterclockwise")then
            counterclockwise();                                    
        end


        client:send(buf);
        client:close();
        collectgarbage();
    end)
end)