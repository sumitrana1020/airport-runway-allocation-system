✈️ Airport Runway Scheduling & Management System

An intelligent Airport Runway Scheduling and Management System designed as a combined Operating Systems + System Design + DBMS project.

The system manages flights, airlines, gates, runways, runway assignments, and delays while using Operating System scheduling algorithms to efficiently allocate limited runway resources.

📌 Project Overview

Airports have a limited number of runways, while multiple flights may request runway access at the same time.

The main challenge is:

Which flight should get access to which runway, and in what order?

This project addresses this problem by implementing classical Operating System scheduling algorithms in the context of airport runway allocation.

The system supports:

First Come First Serve (FCFS)
Priority Scheduling
Shortest Job First (SJF)

It also handles emergency flights, runway availability, scheduling conflicts, waiting time, turnaround time, delays, and runway utilization.

The project combines:

Operating Systems + System Design + DBMS + Scheduling Algorithms

🎯 Objectives

The main objectives of this project are:

Efficiently allocate limited runway resources to flights.
Implement classical OS scheduling algorithms.
Compare different scheduling algorithms based on performance.
Give emergency flights higher priority.
Prevent conflicting runway assignments.
Track runway assignments and flight execution.
Monitor flight delays and waiting times.
Calculate scheduling performance metrics.
Visualize runway utilization using a timeline/Gantt chart.
Demonstrate Object-Oriented Design and System Design principles.
Maintain airport data using a relational MySQL database.
🚀 Features
✈️ 1. Flight Management

The system allows airport operators to manage incoming and outgoing flights.

Each flight contains:

Flight number
Airline
Flight type
Requested time
Priority
Status
Assigned gate
Flight Types
Arrival
Departure
Flight Status
Pending
Scheduled
Completed
Cancelled

Flights initially enter the system with a pending status and are moved to scheduled when a runway is successfully allocated.

🛫 2. Runway Management

The system manages multiple airport runways.

Each runway contains:

Runway ID
Runway code
Runway length
Current status
Runway Status
Available
Occupied
Maintenance

A runway in maintenance cannot be assigned to a flight.

When a flight starts using a runway:

Available → Occupied

After the flight completes:

Occupied → Available

This allows the runway to behave as a limited shared system resource.

🚪 3. Gate Management

The system also manages airport gates.

Each gate contains:

Gate ID
Gate code
Status
Gate Status
Available
Occupied

A flight can be assigned an available gate.

Once the flight leaves or its operation is completed, the gate can be released for another flight.

🧠 4. Runway Scheduling Engine

The Scheduling Engine is the core component of the project.

It determines:

Which waiting flight should receive a runway and when?

The scheduling engine implements classical OS scheduling algorithms.

🔹 FCFS — First Come First Serve

In FCFS scheduling, flights are handled according to their requested time.

Example:

Flight     Requested Time
-------------------------
AI101      10:00
6E202      10:05
AI303      10:10
EK404      10:15

Scheduling order:

AI101 → 6E202 → AI303 → EK404
Advantages
Simple
Easy to implement
Fair according to arrival/request time
Disadvantage

A long-running flight can make other flights wait for a long time.

🔹 Priority Scheduling

Priority Scheduling assigns runway access according to flight priority.

In this system:

Lower number = Higher priority

Example:

Flight     Priority
-------------------
AI101         5
6E202         3
AI303         1
EK404         4

Scheduling order:

AI303 → 6E202 → EK404 → AI101

Priority 1 represents the highest priority.

This is particularly useful for:

Emergency flights
Medical flights
Critical operations
Other high-priority flights
🔹 SJF — Shortest Job First

Shortest Job First schedules the flight with the shortest expected runway occupancy time first.

Example:

Flight     Runway Time
----------------------
AI101         30 min
6E202         15 min
AI303         45 min

Scheduling order:

6E202 → AI101 → AI303

SJF can reduce average waiting time in certain workloads.

🚨 5. Emergency Flight Handling

Emergency flights are given high scheduling priority.

Example:

Flight Number : AI999
Type          : Arrival
Priority      : 1
Status        : Emergency

If an emergency flight is waiting while normal flights are in the queue, the scheduler can prioritize the emergency flight.

Example:

Normal Flight A → Priority 5
Normal Flight B → Priority 4
Emergency       → Priority 1

Scheduling:

Emergency → Flight B → Flight A

This provides a realistic use case for Priority Scheduling.

🔐 6. Runway Resource Management

Runways are treated as limited shared resources.

The system must ensure that two flights cannot use the same runway at the same time.

For example:

Flight A ───────→ RWY-01
Flight B ───────→ RWY-01

If Flight A is currently using RWY-01:

Flight A → Running
Flight B → Waiting

After Flight A completes:

RWY-01 → Available
       ↓
Flight B → Scheduled

This demonstrates important Operating System concepts such as:

Resource allocation
Resource contention
Mutual exclusion
Critical sections
Synchronization
⏱️ 7. Waiting Time Calculation

The system calculates how long a flight has to wait before getting runway access.

Example:

Requested Time : 10:00
Assigned Time  : 10:08
Actual Start   : 10:10

Therefore:

Waiting Time = Actual Start - Requested Time

Waiting Time = 10 minutes

This metric can be used to evaluate different scheduling algorithms.

🔄 8. Turnaround Time

Turnaround time represents the total time from the flight's request until the completion of its runway operation.

Formula:

Turnaround Time =
Actual End Time - Requested Time

Example:

Requested : 10:00
Completed : 10:35

Turnaround Time = 35 minutes
⏳ 9. Delay Tracking

The system maintains a separate delay log for flights.

Possible delay reasons include:

Weather
Runway Congestion
Technical Issue
Ground Handling
Air Traffic
Maintenance
Other

Example:

Flight: AI202

Delay: 15 minutes
Reason: Heavy Air Traffic

Multiple delay records can be stored for a flight.

📊 10. Scheduling Performance Dashboard

The system provides performance statistics after scheduling.

The dashboard can display:

Total Flights
Completed Flights
Pending Flights
Cancelled Flights

Average Waiting Time
Average Turnaround Time
Total Delay
Runway Utilization

Example:

========================================
       SCHEDULING PERFORMANCE
========================================

Algorithm: Priority Scheduling

Total Flights       : 20
Completed Flights   : 15
Waiting Flights     : 3
Cancelled Flights  : 2

Average Waiting     : 7.4 min
Average Turnaround  : 24.8 min
Total Delay         : 42 min

Runway Utilization  : 83%

========================================
📈 11. Gantt Chart / Runway Timeline

The system provides a visual timeline showing which flight is using which runway.

Example:

Time →       10:00    10:15    10:30    10:45

RWY-01       AI101             AI303
             ███████           ███████

RWY-02              6E202
                    █████████

RWY-03       EK501
             ███████████

The visualization helps users understand:

Scheduling order
Runway occupancy
Waiting periods
Flight execution
Resource utilization

The Gantt chart is also useful for demonstrating OS scheduling concepts during project presentation and viva.

⚖️ 12. Scheduling Algorithm Comparison

One of the major features of the project is the ability to compare scheduling algorithms.

The same set of flights can be processed using:

FCFS
Priority Scheduling
SJF

Example:

                    FCFS    Priority    SJF
------------------------------------------------
Average Waiting     12.4      6.8        8.1
Average Turnaround  31.2     25.6       27.4
Total Delay         62 min   34 min     41 min
Runway Utilization   76%      84%        81%

This allows the system to analyze which scheduling algorithm performs better for a given workload.

🗄️ Database Design

The project uses a MySQL relational database.

Database name:

airport_runway_db

The database contains the following tables:

Airlines
Runways
Gates
Flights
RunwayAssignments
DelayLogs
🧩 Database Tables
Airlines

Stores airline information.

airline_id
airline_name
country

Example:

1 | Air India | India
2 | IndiGo    | India
3 | Emirates  | UAE
Runways

Stores runway information.

runway_id
runway_code
length_meters
status

Example:

1 | RWY-01 | 3500 | available
2 | RWY-02 | 2800 | occupied
3 | RWY-03 | 4000 | maintenance
Gates

Stores airport gate information.

gate_id
gate_code
status

Example:

1 | A1 | available
2 | A2 | occupied
3 | B1 | available
Flights

Stores flight information.

flight_id
flight_no
airline_id
type
requested_time
priority
status
gate_id

The priority field follows:

1 = Highest Priority
2 = High Priority
3 = Medium Priority
4 = Low Priority
5 = Normal/Default Priority
RunwayAssignments

Stores the relationship between flights and runways.

assignment_id
flight_id
runway_id
assigned_time
actual_start
actual_end

This table records the complete runway assignment history.

DelayLogs

Stores flight delay information.

delay_id
flight_id
delay_minutes
reason
logged_at
🔗 Entity Relationships

The major relationships in the database are:

Airlines
    |
    | 1 : N
    ↓
Flights
    |
    ├───────────────→ Gates
    |
    |
    ├───────────────→ RunwayAssignments
    |                         |
    |                         |
    |                         ↓
    |                       Runways
    |
    ↓
DelayLogs
Airline → Flights

One airline can operate many flights.

Air India
   |
   ├── AI101
   ├── AI202
   ├── AI303
   └── AI404

Relationship:

1 Airline → Many Flights
Flight → DelayLogs

A flight can have one or multiple delay records.

AI202
  |
  ├── Weather → 10 min
  ├── Traffic → 15 min
  └── Ground Handling → 5 min

Relationship:

1 Flight → Many Delay Logs
Flight → RunwayAssignments

A flight can have runway assignment records.

AI202
   ↓
RunwayAssignment
   ↓
RWY-01
Runway → RunwayAssignments

A runway can serve multiple flights at different times.

RWY-01
   |
   ├── AI101
   ├── AI202
   ├── 6E405
   └── EK501

This allows the system to maintain runway usage history.

🏗️ System Architecture

The system follows a modular architecture.

                     USER / ADMIN
                           |
                           ↓
                  ┌─────────────────┐
                  │  User Interface  │
                  └────────┬────────┘
                           ↓
                  ┌─────────────────┐
                  │ Flight Manager  │
                  └────────┬────────┘
                           ↓
                  ┌─────────────────┐
                  │   Scheduling    │
                  │     Engine      │
                  └────────┬────────┘
                           |
              ┌────────────┼────────────┐
              ↓            ↓            ↓
            FCFS       Priority        SJF
              |            |            |
              └────────────┼────────────┘
                           ↓
                  ┌─────────────────┐
                  │ Resource        │
                  │ Manager         │
                  └────────┬────────┘
                           ↓
                  ┌─────────────────┐
                  │ Runway / Gate   │
                  │ Allocation      │
                  └────────┬────────┘
                           ↓
                  ┌─────────────────┐
                  │      MySQL      │
                  │    Database     │
                  └─────────────────┘
🧱 Object-Oriented Design

The system can be designed using object-oriented principles.

Major classes include:

Flight
Airline
Runway
Gate
RunwayAssignment
DelayLog
Scheduler
FCFSScheduler
PriorityScheduler
SJFScheduler
ResourceManager
🔷 Encapsulation

Each entity maintains its own data and operations.

For example:

Flight
 ├── flightId
 ├── flightNo
 ├── priority
 ├── status
 └── requestedTime

The internal state of a flight can be controlled through appropriate methods.

🔷 Abstraction

A common scheduler abstraction can be created:

Scheduler
    |
    └── scheduleFlights()

The user does not need to know the internal implementation of each scheduling algorithm.

🔷 Polymorphism

Different scheduling algorithms can implement the same scheduling interface.

              Scheduler
                  |
        ┌─────────┼─────────┐
        ↓         ↓         ↓
      FCFS     Priority     SJF

Each scheduler can implement:

scheduleFlights()

differently.

🔷 Separation of Concerns

Different components have different responsibilities.

Flight Management
        ↓
Scheduling Engine
        ↓
Resource Management
        ↓
Database Layer
        ↓
Performance Analysis

This makes the system easier to maintain and extend.

🧠 Operating System Concepts Demonstrated

This project applies several Operating System concepts to a real-world scenario.

Process Scheduling

Flights are treated similarly to processes waiting for a resource.

Flight = Process
Runway = Resource
Scheduling Queue = Ready Queue
FCFS Scheduling

Flights are processed according to request time.

Priority Scheduling

High-priority flights are handled before low-priority flights.

SJF Scheduling

Flights with shorter expected runway occupancy are handled first.

Waiting Time

Time spent waiting for runway allocation.

Turnaround Time

Total time from request to completion.

Resource Allocation

Runways are limited resources shared among multiple flights.

Mutual Exclusion

A runway cannot be simultaneously occupied by multiple flights.

Resource Contention

Multiple flights may compete for the same runway.

Synchronization

The system must coordinate runway allocation and release to avoid conflicting operations.

🖥️ Suggested Project Workflow

The complete system workflow is:

1. Flight Request
        ↓
2. Flight Added to Database
        ↓
3. Flight Enters Scheduling Queue
        ↓
4. Scheduling Algorithm Selected
        ↓
5. Scheduler Selects Next Flight
        ↓
6. Available Runway Checked
        ↓
7. Runway Availability Verified
        ↓
8. Runway Assigned
        ↓
9. Flight Status → Scheduled
        ↓
10. Flight Starts
        ↓
11. Runway Status → Occupied
        ↓
12. Flight Completes
        ↓
13. Runway Status → Available
        ↓
14. Delay & Performance Metrics Updated
        ↓
15. Next Flight Scheduled
🧪 Example Scenario

Consider four flights waiting for runway access:

Flight      Requested Time     Priority     Duration
------------------------------------------------------
AI101       10:00              5            30 min
6E202       10:05              3            15 min
AI303       10:10              1            20 min
EK404       10:15              4            25 min
FCFS
AI101 → 6E202 → AI303 → EK404
Priority Scheduling
AI303 → 6E202 → EK404 → AI101
SJF
6E202 → AI303 → EK404 → AI101

The system can calculate the waiting time, turnaround time, delay, and runway utilization for each algorithm.

📊 Performance Metrics

The system evaluates scheduling algorithms using:

Average Waiting Time
Average Waiting Time =
Total Waiting Time / Number of Flights
Average Turnaround Time
Average Turnaround Time =
Total Turnaround Time / Number of Flights
Runway Utilization
Runway Utilization =
Time Runway Was Occupied / Total Available Time × 100
Total Delay
Total Delay =
Sum of all recorded flight delays

These metrics allow objective comparison between scheduling algorithms.

💻 Technology Stack
Programming Language
C++ / Java / Python

The scheduling algorithms can be implemented using a programming language such as C++, Java, or Python.

Database
MySQL
Frontend
HTML
CSS
JavaScript
Core Concepts
Operating Systems
System Design
Object-Oriented Programming
Database Management Systems
Scheduling Algorithms
Resource Management
📁 Suggested Project Structure
airport-runway-management/
│
├── README.md
│
├── database/
│   ├── schema.sql
│   ├── sample_data.sql
│   └── queries.sql
│
├── backend/
│   ├── controllers/
│   ├── models/
│   ├── routes/
│   ├── services/
│   │   ├── fcfs
│   │   ├── priority
│   │   └── sjf
│   └── server
│
├── frontend/
│   ├── index.html
│   ├── dashboard.html
│   ├── flights.html
│   ├── runways.html
│   ├── css/
│   └── js/
│
├── algorithms/
│   ├── fcfs/
│   ├── priority/
│   └── sjf/
│
└── docs/
    ├── ER_Diagram.png
    ├── UML_Class_Diagram.png
    ├── Sequence_Diagram.png
    └── System_Architecture.png
📚 System Design Documentation

The project documentation includes:

Requirements Specification
ER Diagram
UML Class Diagram
UML Sequence Diagram
System Architecture Diagram
Database Schema
Scheduling Algorithm Design
API/Module Design
Performance Analysis
📌 Functional Requirements

The system should allow users to:

Add airlines.
Add flights.
Update flight information.
Cancel flights.
Add and manage runways.
Set runway maintenance status.
Add and manage gates.
View pending flights.
Select a scheduling algorithm.
Schedule flights automatically.
Assign available runways.
Handle emergency flights.
Prevent runway conflicts.
Mark flights as completed.
Release runways after completion.
Record delays.
Calculate waiting time.
Calculate turnaround time.
Calculate runway utilization.
Compare scheduling algorithms.
🔒 Non-Functional Requirements
Performance

The scheduler should process a large number of flight requests efficiently.

Reliability

The system should prevent invalid runway assignments and conflicting resource allocation.

Scalability

The architecture should allow additional scheduling algorithms to be added later.

Maintainability

Modules should have clearly separated responsibilities.

Data Integrity

Foreign keys and database constraints should maintain valid relationships between entities.

🔮 Future Enhancements

The system can be extended with:

Real-time airport simulation
Live flight tracking
Weather-based runway restrictions
Automatic delay prediction
Multiple airport support
Machine Learning-based delay prediction
Real-time notifications
Advanced scheduling algorithms
Historical scheduling analytics
Deadlock detection and avoidance simulation
WebSocket-based real-time updates
Role-based access control
🎓 Academic Relevance

This project is specifically designed to integrate concepts from Operating Systems, System Design, and DBMS.

Operating Systems

The project demonstrates:

Process scheduling
FCFS
Priority Scheduling
SJF
Waiting time
Turnaround time
Resource allocation
Resource contention
Mutual exclusion
Synchronization
Scheduling performance analysis
System Design

The project demonstrates:

Requirement analysis
Modular architecture
Object-Oriented Design
Encapsulation
Abstraction
Polymorphism
Separation of concerns
UML Class Diagrams
Sequence Diagrams
ER Diagrams
Database design
Extensible scheduling architecture
DBMS

The project demonstrates:

Relational database design
Primary keys
Foreign keys
Entity relationships
Constraints
Normalization
SQL queries
Data integrity
Transaction management
🏆 Project Highlights

The major strengths of the project are:

Real-world application of OS scheduling algorithms.
Multiple scheduling algorithms.
Emergency flight prioritization.
Limited-resource management.
Runway conflict prevention.
Scheduling performance analysis.
Gantt chart visualization.
MySQL-based persistent storage.
Object-oriented system architecture.
Modular and extensible design.
👨‍💻 Project Team

Project Name: Airport Runway Scheduling & Management System

Project Domains:

Operating Systems
System Design
Database Management Systems

Purpose:

Academic project developed to demonstrate the practical application of Operating System scheduling algorithms, System Design principles, Object-Oriented Programming, and relational database management.

📜 License

This project is developed for academic and educational purposes.
