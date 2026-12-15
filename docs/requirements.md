# Project Description and Requirements

*English translation of the original Persian document ([requirements.fa.md](requirements.fa.md)).*

## Project description

This is the database project of a car manufacturing company. The overall goal is accurate management of the company and its data. Every day the company designs and produces many cars of different models and types from parts it has ordered and received. Many people work there, from production and assembly staff to engineers and industrial designers. The database lets the company use the data it collects to manage its employees and the production and design of its cars, ultimately helping the company grow.

## Requirements

- Know the employees of the different departments: production, quality control, parts warehouse, car warehouse, assembly, design, administration and management.
- Know the produced cars and their specifications: car name (model), car type (SUV, Sedan, Electric, Crossover), manufacture date, expiration date (10 years after manufacture) and price.
- Manage cars entering and leaving the car warehouse.
- Manage the parts entering the warehouse and used in cars, with their specifications: part type, price and part number, plus size (if any), manufacture date and expiration date. Every part must expire 5 years after it is manufactured.
- Manage the different engines, gearboxes, cooling systems and suspension systems.
- Know the material and type of material used in the different parts of a car.
- Know the cities (or countries) cars are shipped to.
- Know the stores cars are shipped to.

## Out of scope (not stored)

- Name and details of the car buyer
- The number of cars produced
- The number of parts produced and used in cars
- The number of partner parts companies
- The number of cities and countries that buy cars
- The number of stores that buy cars

> **Implementation status:** see [known-issues.md](known-issues.md) for requirements that the current schema only partly covers (e.g. part price and part number).
