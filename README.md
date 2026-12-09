# Supply Chain & Warehouse Optimization System

[![CI](https://github.com/SameeulKhondokerJisan/supply-chain-warehouse-optimization-system/actions/workflows/ci.yml/badge.svg)](https://github.com/SameeulKhondokerJisan/supply-chain-warehouse-optimization-system/actions/workflows/ci.yml)

## Overview
The Supply Chain & Warehouse Optimization System is a console-based logistics management application written in C. The system simulates warehouse operations including product inventory management, supplier tracking, shipment recording, and logistics cost analytics.

The system also includes authentication, activity logging, and file-based storage to maintain supply chain records.

## Features

### Authentication System
- Admin login with username and password
- Passwords stored as djb2 hashes (a simple teaching hash, not secure for real credentials)
- Automatic administrator initialization

### Product Inventory Management
- Add products to warehouse inventory
- View product inventory records
- Track product quantities and cost per unit
- Automatic reorder alerts when stock falls below reorder level

### Supplier Management
- Add supplier information
- Maintain supplier reliability scores

### Shipment Management
- Record incoming shipments
- Automatically update product inventory
- Track shipment quantity and cost
- Store shipment records with timestamps

### Cost Analytics
The system analyzes shipment data and provides statistical insights including:

- Total shipments recorded
- Average shipment cost
- Variance
- Standard deviation

### Activity Logging
All system operations are logged including:

- Admin login
- Product additions
- Supplier registration
- Shipment recording
- Analytics generation
- System exit

## Technologies Used
- C Programming Language
- Standard C Libraries
- File-based persistent storage

## System Data Files

| File | Purpose |
|-----|-----|
| supply_users.dat | Authentication records |
| products.dat | Warehouse product inventory |
| suppliers.dat | Supplier information |
| shipments.dat | Shipment transaction records |
| supply_logs.txt | System activity logs |

## Build and run

Needs a C compiler (gcc or clang) and make.

```bash
make            # builds ./supply_chain_system with -std=c11 -Wall -Wextra -Wpedantic
./supply_chain_system
make test       # smoke test: wrong password, invalid menu input, normal exit, CRLF input, overlong entry
```

Without make: `gcc -std=c11 -O2 supply_chain_system.c -o supply_chain_system -lm`. The program creates its `.dat` data files and its log file on first run.

Every entry is read as a whole line and checked, so typing a letter where a number is expected asks again instead of looping forever. An entry longer than its field is refused and asked for again instead of being cut short, and input with Windows line endings works. GitHub Actions builds the program with gcc and clang, with warnings treated as errors, and runs the smoke test on every push and pull request.

## Project Report

Design and feature walkthrough: [docs/SCWOS-project-report.pdf](docs/SCWOS-project-report.pdf)

## Default Admin Login

Created automatically on first run.

Username: admin  
Password: admin123

The password is stored as a djb2 hash, which is fine for a classroom exercise but not for real accounts; change the default password before using the program with real data.

## Program Menu

1. Add Product  
2. View Products  
3. Add Supplier  
4. Record Shipment  
5. Cost Analytics  
6. Exit  

## Learning Objectives

This project demonstrates:

- Supply chain management simulation
- Inventory control systems
- Logistics tracking
- File handling in C
- Authentication using hashing
- Statistical analytics
- Console-based warehouse management systems

## Author
Jisan
