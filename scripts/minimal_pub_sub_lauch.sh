#!/bin/bash

# launch pub and sub nodes with cleanup handling

cleanup(){
  echo "Restarting ROS 2 daemon to cleanup before shutting down"
  ros2 daemon stop
  sleep 1
  ros2 daemon start
  echo "Terminating all ROS 2-related process.."
  kill 0
  exit
}

trap 'cleanup' SIGINT #equal to CTRL+C

#launch pub node
ros2 run ros2_fundamentals_examples py_minimal_publisher.py &

sleep 2

#launch sub node
ros2 run ros2_fundamentals_examples py_minimal_subscriber.py