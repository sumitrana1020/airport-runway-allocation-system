# ✈️ Airport Runway Scheduling & Management System

A database-driven **Airport Runway Scheduling and Management System** that applies **Operating System scheduling algorithms** to efficiently allocate limited runway resources to flights.

This project combines concepts from **Operating Systems, System Design, Object-Oriented Programming, and DBMS**.

---

## 📌 Project Overview

Airports have a limited number of runways, while multiple flights may request runway access at the same time.

The system manages these requests and determines:

- Which flight should be scheduled first
- Which runway should be assigned
- How long a flight waits
- How much delay occurs
- How efficiently runways are being utilized

The project implements classical OS scheduling algorithms in a real-world airport scenario.

---

## 🎯 Objectives

- Efficiently allocate limited runway resources to flights
- Implement and compare OS scheduling algorithms
- Handle emergency and high-priority flights
- Prevent runway allocation conflicts
- Track flight delays and scheduling performance
- Maintain airport data using MySQL
- Demonstrate System Design and Object-Oriented Programming principles

---

## 🚀 Features

- ✈️ Flight Management
- 🛫 Runway Management
- 🚪 Gate Management
- 🧠 FCFS Scheduling
- ⭐ Priority Scheduling
- ⚡ Shortest Job First (SJF)
- 🚨 Emergency Flight Handling
- ⏱️ Waiting Time Calculation
- 🔄 Turnaround Time Calculation
- ⏳ Delay Tracking
- 🔒 Runway Conflict Prevention
- 📊 Scheduling Performance Analysis
- 📈 Runway Scheduling Timeline

---

## 🧠 Scheduling Algorithms

### 1. FCFS — First Come First Serve

Flights are scheduled according to their requested time.

Example:

```text
Flight A → 10:00
Flight B → 10:05
Flight C → 10:10

Scheduling Order:
A → B → C
```

FCFS is simple and schedules flights in the order in which they request runway access.

---

### 2. Priority Scheduling

Flights with higher priority are scheduled first.

In this system:

```text
1 → Highest Priority
2 → High Priority
3 → Medium Priority
4 → Low Priority
5 → Normal/Lowest Priority
```

Example:

```text
Flight A → Priority 5
Flight B → Priority 2
Flight C → Priority 1

Scheduling Order:
C → B → A
```

Emergency flights can be assigned the highest priority.

---

### 3. SJF — Shortest Job First

Flights requiring less runway occupancy time are scheduled first.

Example:

```text
Flight A → 30 minutes
Flight B → 15 minutes
Flight C → 45 minutes

Scheduling Order:
B → A → C
```

SJF can reduce average waiting time for certain workloads.

---

## 🚨 Emergency Flight Handling

Emergency flights receive higher scheduling priority.

Example:

```text
Normal Flight → Priority 5
VIP Flight    → Priority 3
Emergency     → Priority 1
```

When an emergency flight enters the scheduling queue, the scheduler prioritizes it over normal flights.

This provides a real-world application of **Priority Scheduling**.

---

## 🔐 Runway Resource Management

Runways are treated as **limited shared resources**.

The system prevents multiple flights from being assigned to the same runway at the same time.

Example:

```text
Flight A → RWY-01 → Occupied
Flight B → RWY-01 → Waiting

Flight A Completes
        ↓
RWY-01 → Available
        ↓
Flight B → Scheduled
```

This demonstrates important Operating System concepts such as:

- Resource Allocation
- Resource Contention
- Mutual Exclusion
- Synchronization

---

## ⏱️ Waiting Time

Waiting time represents how long a flight waits before starting its runway operation.

Example:

```text
Requested Time : 10:00
Assigned Time  : 10:07
Actual Start   : 10:10

Waiting Time = 10 minutes
```

Waiting time is used to evaluate the performance of different scheduling algorithms.

---

## 🔄 Turnaround Time

Turnaround time represents the total time from the flight request until the completion of its runway operation.

Formula:

```text
Turnaround Time =
Actual End Time - Requested Time
```

Example:

```text
Requested Time : 10:00
Actual End     : 10:35

Turnaround Time = 35 minutes
```

---

## ⏳ Delay Tracking

The system maintains delay records for flights.

Possible delay reasons include:

- Weather
- Runway Congestion
- Technical Issues
- Ground Handling
- Air Traffic
- Maintenance
- Other

Example:

```text
Flight: AI202

Delay: 15 minutes
Reason: Heavy Air Traffic
```

---

## 📊 Scheduling Performance

The system evaluates scheduling algorithms using important performance metrics:

- Average Waiting Time
- Average Turnaround Time
- Total Delay
- Runway Utilization

Example:

```text
========================================
       SCHEDULING PERFORMANCE
========================================

Algorithm: Priority Scheduling

Average Waiting Time     : 7.4 min
Average Turnaround Time  : 24.8 min
Total Delay              : 42 min
Runway Utilization       : 83%

========================================
```

These metrics allow different scheduling algorithms to be compared objectively.

---

## 📈 Runway Timeline

The system provides a Gantt-style timeline to visualize runway usage.

Example:

```text
Time →       10:00    10:15    10:30    10:45

RWY-01       AI101             AI303
             ███████           ███████

RWY-02              6E202
                    █████████

RWY-03       EK501
             ███████████
```

The timeline helps visualize:

- Scheduling order
- Runway occupancy
- Waiting periods
- Flight execution
- Resource utilization

---

## ⚖️ Algorithm Comparison

The same set of flights can be scheduled using different algorithms.

Example:

```text
                     FCFS    Priority    SJF
------------------------------------------------
Average Waiting      12.4      6.8        8.1
Average Turnaround   31.2     25.6       27.4
Total Delay          62 min   34 min     41 min
Runway Utilization    76%      84%        81%
```

This allows the system to determine which scheduling algorithm performs better for a particular workload.

---

## 🗄️ Database Design

The project uses **MySQL** as the relational database.

### Database Name

```text
airport_runway_db
```

### Tables

```text
Airlines
Runways
Gates
Flights
RunwayAssignments
DelayLogs
```

---

## 📋 Database Schema

### Airlines

Stores information about airlines.

```text
airline_id
airline_name
country
```

---

### Runways

Stores information about airport runways.

```text
runway_id
runway_code
length_meters
status
```

Runway status:

```text
available
occupied
maintenance
```

---

### Gates

Stores airport gate information.

```text
gate_id
gate_code
status
```

Gate status:

```text
available
occupied
```

---

### Flights

Stores flight information.

```text
flight_id
flight_no
airline_id
type
requested_time
priority
status
gate_id
```

Flight type:

```text
arrival
departure
```

Flight status:

```text
pending
scheduled
completed
cancelled
```

---

### RunwayAssignments

Stores runway allocation and execution information.

```text
assignment_id
flight_id
runway_id
assigned_time
actual_start
actual_end
```

---

### DelayLogs

Stores delay information for flights.

```text
delay_id
flight_id
delay_minutes
reason
logged_at
```

---

## 🔗 Entity Relationships

```text
                 Airlines
                    |
                  1 : N
                    |
                    ↓
                  Flights
                /    |    \
               /     |     \
              ↓      ↓      ↓
           Gates  Runway   DelayLogs
                    |
                    ↓
             RunwayAssignments
                    |
                    ↓
                 Runways
```

### Main Relationships

```text
Airline → Flights
1 Airline can have many Flights

Flight → DelayLogs
1 Flight can have multiple Delay Logs

Flight → RunwayAssignments
Flights can have Runway Assignment records

Runway → RunwayAssignments
1 Runway can serve multiple Flights at different times

Gate → Flights
Gates can be assigned to Flights over time
```

---

## 🏗️ System Architecture

The system follows a modular architecture.

```text
                    USER / ADMIN
                         |
                         ↓
                Flight Management
                         |
                         ↓
                 Scheduling Engine
                  /       |       \
                FCFS   Priority    SJF
                  \       |       /
                         ↓
                 Resource Manager
                         |
                         ↓
                 Runway Allocation
                         |
                         ↓
                       MySQL
```

---

## 🧱 Object-Oriented Design

The project follows Object-Oriented Design principles.

### Main Classes

```text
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
```

### Encapsulation

Each entity manages its own data and behavior.

Example:

```text
Flight
 ├── flightId
 ├── flightNo
 ├── priority
 ├── status
 └── requestedTime
```

---

### Abstraction

A common scheduler interface can be used for different scheduling algorithms.

```text
Scheduler
    |
    └── scheduleFlights()
```

The internal implementation of each algorithm remains hidden from the user.

---

### Polymorphism

Different scheduling algorithms can implement the same scheduling interface.

```text
              Scheduler
                  |
        ┌─────────┼─────────┐
        ↓         ↓         ↓
      FCFS     Priority     SJF
```

Each scheduler can implement:

```text
scheduleFlights()
```

according to its own scheduling logic.

---

### Separation of Concerns

Different modules handle different responsibilities.

```text
Flight Management
        ↓
Scheduling Engine
        ↓
Resource Management
        ↓
Database Layer
        ↓
Performance Analysis
```

This makes the system easier to maintain and extend.

---

## 🧠 Operating System Concepts

The project demonstrates the practical application of Operating System concepts.

### Process Scheduling

Flights are treated similarly to processes waiting for a shared resource.

```text
Flight              → Process
Runway              → Shared Resource
Waiting Flights     → Scheduling Queue
Scheduler           → CPU Scheduler
Waiting Time        → Process Waiting Time
Completion Time     → Process Completion
```

### Concepts Demonstrated

- FCFS Scheduling
- Priority Scheduling
- SJF Scheduling
- Waiting Time
- Turnaround Time
- Resource Allocation
- Resource Contention
- Mutual Exclusion
- Synchronization

---

## 🔄 System Workflow

```text
Flight Request
      ↓
Flight enters waiting queue
      ↓
Select Scheduling Algorithm
      ↓
Scheduler selects next flight
      ↓
Check available runway
      ↓
Assign runway
      ↓
Flight starts
      ↓
Runway becomes occupied
      ↓
Flight completes
      ↓
Runway becomes available
      ↓
Update delay & performance metrics
      ↓
Next flight is scheduled
```

---

## 🧪 Example Scenario

Consider the following flights:

```text
Flight      Requested Time     Priority     Duration
------------------------------------------------------
AI101       10:00              5            30 min
6E202       10:05              3            15 min
AI303       10:10              1            20 min
EK404       10:15              4            25 min
```

### FCFS

```text
AI101 → 6E202 → AI303 → EK404
```

### Priority Scheduling

```text
AI303 → 6E202 → EK404 → AI101
```

### SJF

```text
6E202 → AI303 → EK404 → AI101
```

The system can calculate waiting time, turnaround time, delay, and runway utilization for each algorithm.

---

## 📌 Functional Requirements

The system should allow users to:

1. Add airlines
2. Add flights
3. Update flight information
4. Cancel flights
5. Add and manage runways
6. Set runway maintenance status
7. Add and manage gates
8. View pending flights
9. Select a scheduling algorithm
10. Schedule flights automatically
11. Assign available runways
12. Handle emergency flights
13. Prevent runway conflicts
14. Mark flights as completed
15. Release runways after completion
16. Record delays
17. Calculate waiting time
18. Calculate turnaround time
19. Calculate runway utilization
20. Compare scheduling algorithms

---

## 💻 Technology Stack

| Technology | Purpose |
|------------|---------|
| HTML | Frontend Structure |
| CSS | Frontend Styling |
| JavaScript | Frontend Logic |
| MySQL | Database |
| C++ / Java / Python | Scheduling & Backend Logic |

---

## 📁 Project Structure

```text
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
│   │   ├── fcfs/
│   │   ├── priority/
│   │   └── sjf/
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
└── docs/
    ├── ER_Diagram.png
    ├── UML_Class_Diagram.png
    ├── Sequence_Diagram.png
    └── System_Architecture.png
```

---

## 🎓 Academic Relevance

### Operating Systems

- Process Scheduling
- FCFS
- Priority Scheduling
- SJF
- Waiting Time
- Turnaround Time
- Resource Allocation
- Resource Contention
- Mutual Exclusion
- Synchronization

### System Design

- Requirement Analysis
- Modular Architecture
- Object-Oriented Design
- Encapsulation
- Abstraction
- Polymorphism
- Separation of Concerns
- UML Class Diagrams
- Sequence Diagrams
- ER Diagrams

### DBMS

- Relational Database Design
- Primary Keys
- Foreign Keys
- Entity Relationships
- Constraints
- SQL Queries
- Data Integrity

---

## 🔮 Future Enhancements

- Real-time airport simulation
- Weather-based runway scheduling
- Live flight tracking
- Advanced scheduling algorithms
- Machine Learning-based delay prediction
- Historical scheduling analytics
- Real-time notifications

---

## 👨‍💻 Project Information

**Project Name:** Airport Runway Scheduling & Management System

**Project Type:** Academic Project

**Domains:**

- Operating Systems
- System Design
- Database Management Systems
- Object-Oriented Programming

---

## 📜 License

This project is developed for academic and educational purposes.
