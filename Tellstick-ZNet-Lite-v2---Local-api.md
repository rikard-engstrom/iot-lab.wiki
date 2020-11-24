The built in documentation for the local api in the ZNet Lite v2 is pretty useless.
Here are my findings about the local api.

# System
```HTTP
GET /api/system/info HTTP/1.1
Host: your-znet-host

{
  "product": "tellstick-znet-lite-v2",
  "time": "2020-11-24T21:22:43.813835",
  "version": "1.3.1"
}
```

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

# Authenticate
To be able to authenticate you need to generate a token that can be used for api calls.
It's a three step process.

1. Request authorization for application
2. Authorize application
3. Get access token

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
[[/images/znet-lite-v2-authorize-app.png|Authorize your application]]

Authorize your application and then you can get an access token.

```HTTP
GET /api/token?token=787c3e6526154z5da2c0d13d4395c64a HTTP/1.1
Host: your-znet-host

{
  "allowRenew": true,
  "expires": 1637786529,
  "token": "eyJhbGciOiJIUzI1NilsInR5cCI6IkpXVCIsImF1ZCI6Im15YXBwIiwiZXhwIjoxNjM3Nzg2NTI5fQ.eyJyZW5ldyIJdHJ1ZSwidHRsljozMTUzNjAwMH0.D8QiYNfEPYvJJ6h8peCUh_MrFTZ7Hmc06LKnMM0mR8U"
}
```