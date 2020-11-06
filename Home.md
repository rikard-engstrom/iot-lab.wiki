Welcome to the iot-lab wiki!

# Setup Raspberry PI.
## Kafka
```
cd /home/pi
mkdir iot
cd iot
wget https://ftp.acc.umu.se/mirror/apache.org/kafka/2.6.0/kafka_2.13-2.6.0.tgz
tar -xzf kafka_2.13-2.6.0.tgz
cd kafka_2.13-2.6.0
sudo nano /etc/rc.local
add: /home/pi/iot/kafka_2.13-2.6.0/bin/zookeeper-server-start.sh /home/pi/iot/kafka_2.13-2.6.0/config/zookeeper.properties &
```
## Syslog with rsyslog
```
sudo apt install rsyslog
```


