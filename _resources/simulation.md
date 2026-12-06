---
title: Simulation for field robotics
description: Choosing a simulator for robot control, perception and contact with natural environments.
author: m_ounally
resource_category: research-tools
order: 1
icon: fas fa-cubes
last_modified_at: 2026-12-06
---

Start with the question you need to test. A navigation experiment may need
realistic sensor data, while a study of wheel slip needs a suitable contact
and terrain model. These requirements lead to different simulation choices.

## Choosing a tool

| Tool | Useful for |
| --- | --- |
| [Gazebo](https://gazebosim.org/docs/latest/) | Testing ROS 2 systems, robot descriptions, controllers and sensor interfaces together. Check the supported ROS/Gazebo combination before setting up a project. |
| [Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/latest/) | Developing perception pipelines and scenes with rendered sensor data. Its RTX sensors require compatible NVIDIA hardware. |
| [Project Chrono](https://api.projectchrono.org/vehicle_terrain.html) | Studying vehicle dynamics and vehicle–terrain interaction. Its terrain models include deformable ground; choose and calibrate the formulation for the phenomenon being studied. |
| [MuJoCo](https://mujoco.readthedocs.io/en/stable/overview.html) | Working on articulated robot dynamics, contact and control. It provides a physics engine with C and Python interfaces. |
| [CropCraft](https://github.com/Romea/cropcraft) | Generating crop fields as Blender scenes and Gazebo models. It can also render RGB images and semantic masks; a simulator is needed for robot dynamics. |

## A few starting points

### I want to test a ROS 2 navigation stack

Start with Gazebo: one robot, flat ground and a short route. Use
[`ros_gz_bridge`](https://gazebosim.org/docs/latest/ros2_integration/) to connect
the required sensors and commands. Check the clock, coordinate frames and
odometry, then measure path tracking error. Add rows, slopes or obstacles once
this small test works.

### I want to test perception in different crop fields

Use CropCraft to vary the row spacing, plants and field layout. For an image
segmentation test, its [rendering example](https://github.com/Romea/cropcraft#image-capture)
produces paired RGB images and semantic masks. To test a moving robot, use
the exported Gazebo model. Isaac Sim is another option for camera and lidar
simulation, with a separate scene import step. Keep the path and sensor
settings fixed while changing the field to compare the effect on your method.

### I want to study wheel slip on soft ground

Start with a wheel and a small terrain patch in Project Chrono. Choose a
[compatible tyre and terrain model](https://api.projectchrono.org/vehicle_terrain.html),
set the wheel load and compare sinkage, slip and traction with measurements.
Calibrate the soil parameters before moving to a full vehicle. A visually
convincing tyre track alone does not validate the contact model.

### I want to test contact control with an articulated robot

MuJoCo is a useful starting point. Begin with a single contact and a simple
motion. Check the force, joint torque limits and sensitivity to the time step
before adding a full manipulation task. Compare against a measured case when
the contact behaviour matters to your result.

## Build a useful experiment

- Keep the initial scene small. Add plants, terrain variation and sensor detail
  when they are needed to answer the research question.
- Check units, coordinate frames, timestamps, collision geometry and actuator
  limits before comparing controllers.
- Record the simulator version, robot model, solver settings, time step and
  random seeds with the results.
- Compare relevant signals with measurements from the robot: trajectories,
  tracking errors, forces, slip or power, depending on the study.
- Keep a simple reference experiment that can be run again after changing a
  model, dependency or controller.

## Describe what the model covers

When reporting an experiment, explain the robot, terrain, sensors and contact
models used. State which parameters were measured and which were assumed.
Discuss the effects that the simulation leaves out. This helps readers judge
what the results support and what still needs to be tested on a real robot.

The [Romea repositories](https://github.com/Romea) provide software for robot
interfaces, localisation and control.
