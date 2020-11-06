Welcome to the iot-lab wiki!

# Setup Raspberry PI.
## Kafka
wget https://ftp.acc.umu.se/mirror/apache.org/kafka/2.6.0/kafka_2.13-2.6.0.tgz
tar -xzf kafka_2.13-2.6.0.tgz
cd kafka_2.13-2.6.0

sudo nano /etc/rc.local
add bin/zookeeper-server-start.sh config/zookeeper.properties &