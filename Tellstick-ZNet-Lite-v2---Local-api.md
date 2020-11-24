The built in documentation for the local api in the ZNet Lite v2 is pretty useless.
Here are my findings about the local api.

# Authenticate
```HTTP
PUT /api/token HTTP/1.1
Host: your-znet-host
Content-Type: application/x-www-form-urlencoded
Content-Length: 24

app=my%20cool%20app
```

Response:
```JSON
{
  "authUrl": "http://your-znet-host/api/authorize?token=787c3e6526154z5da2c0d13d4395c64a",
  "token": "787c3e6526154z5da2c0d13d4395c64a"
}
```

Navigate to http://your-znet-host/api/authorize?token=787c3e6526154z5da2c0d13d4395c64a




PUT http://host/api/token
Content-Type: application/x-www-form-urlencoded
Content: app=your%20app%20name


Response
```http
PUT http://host/api/token
Content-Type: application/x-www-form-urlencoded
Content: app=your%20app%20name

{
  "authUrl": "http://host/api/authorize?token=787c3e6526154z5da2c0d13d4395c64a",
  "token": "787c3e6526154z5da2c0d13d4395c64a"
}
```

# System
system/info:

# Sensors
sensors/list: Returns a list of all sensors associated with the current user
sensor/info: Returns information about a specific sensor.
sensor/setName: Renames a sensor

# Devices
devices/list: Returns a list of all devices.
device/bell: Sends bell command to devices supporting this.
device/command: Sends a command to a device.
device/dim: Sends a dim command to devices supporting this.
device/down: Sends a "down" command to devices supporting this.
device/info: Returns information about a specific device.
device/learn: Sends a special learn command to some devices that need a special learn-command to be used from TellStick
device/rgb: Send a command to change color on a device
device/setName: Renames a device
device/stop: Send a "stop" command to device.
device/turnOff: Turns a device off.
device/turnOn: Turns a device on.
device/up: Send an "up" command to device.

# Lua
lua/call: Calls a lua function in a script. Required methods: script: The name of the script. With or witout the .lua extension. function: The name of the function to call. Any extra parameters will be sent to the function as a lua table as the first parameter.
© 2016 Telldus Technologies AB