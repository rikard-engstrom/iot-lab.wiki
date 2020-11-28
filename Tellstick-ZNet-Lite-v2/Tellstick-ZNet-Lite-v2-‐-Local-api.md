The built in documentation for the local api in the ZNet Lite v2 is pretty useless.
Here are my findings about the local api.

# System

## Get system info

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

## List all sensors

```HTTP
GET /api/sensors/list HTTP/1.1
Host: your-znet-host

{
  "sensor": [
    {
      "battery": 253,
      "id": 1,
      "model": "temperaturehumidity",
      "name": "Temp One",
      "novalues": true,
      "protocol": "mandolyn",
      "sensorId": 1
    },
    {
      "id": 2,
      "model": "010f-0102-1000",
      "name": "Window lights",
      "novalues": true,
      "protocol": "zwave",
      "sensorId": 4
    }
  ]
}
```

## Get sensor information

```HTTP
GET /api/sensor/info?id={id} HTTP/1.1
Host: your-znet-host

{
  "data": [
    {
      "name": "temp",
      "scale": 0,
      "value": 11.300000000000001
    },
    {
      "name": "humidity",
      "scale": 0,
      "value": 62.0
    }
  ],
  "id": 1,
  "model": "temperaturehumidity",
  "name": "Temp One",
  "protocol": "mandolyn",
  "sensorId": 1
}
```

## Set sensor name

```HTTP
GET /api/sensor/setName?id=1&name=New Name HTTP/1.1
Host: your-znet-host

{
  "status": "success"
}
```

# Devices

## List devices

```HTTP
GET /api/devices/list HTTP/1.1
Host: your-znet-host

{
  "device": [
    {
      "id": 1,
      "methods": 0,
      "name": "Device One",
      "state": 0,
      "statevalue": "",
      "type": "device"
    },
    {
      "id": 2,
      "methods": 0,
      "name": "Device Two",
      "state": 0,
      "statevalue": "",
      "type": "device"
    }
  ]
}
```

# Get device information

```HTTP
GET /api/device/info?id=1 HTTP/1.1
Host: your-znet-host

{
  "id": 1,
  "methods": 0,
  "model": "selflearning:cleverio-outdoor",
  "name": "Device One",
  "protocol": "kangtai",
  "state": 0,
  "statevalue": "",
  "type": "device"
}
```

# Set device name

```HTTP
GET /api/device/setName?id=1&name=New Name HTTP/1.1
Host: your-znet-host

{
  "status": "success"
}
```

# Turn on device

```HTTP
GET /api/device/turnOn?id=1 HTTP/1.1
Host: your-znet-host

{
  "status": "success"
}
```

# Turn off device

```HTTP
GET /api/device/turnOff?id=1 HTTP/1.1
Host: your-znet-host

{
  "status": "success"
}
```

# Dim device

```HTTP
GET /api/device/dim?id=1&level=200 HTTP/1.1
Host: your-znet-host

{
  "status": "success"
}
```

device/down: Sends a "down" command to devices supporting this.
device/up: Send an "up" command to device.
device/bell: Sends bell command to devices supporting this.
device/command: Sends a command to a device.
device/learn: Sends a special learn command to some devices that need a special learn-command to be used from TellStick
device/rgb: Send a command to change color on a device
device/stop: Send a "stop" command to device.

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