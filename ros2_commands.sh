# Comandos de inicialização e build — ROS 2 Jazzy

# 1. Build do workspace
cd ~/ros2_ws
source /opt/ros/jazzy/setup.bash
colcon build
source install/setup.bash

# 2. Inicialização do RPLIDAR A1
ros2 launch sllidar_ros2 sllidar_a1_launch.py serial_port:=/dev/ttyUSB1 serial_baudrate:=115200
