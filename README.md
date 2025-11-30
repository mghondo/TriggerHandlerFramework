# Salesforce Trigger Handler Framework

A lightweight, maintainable trigger handler framework for Salesforce that promotes clean, pattern-based trigger code architecture.

## Overview

This framework demonstrates enterprise-level Salesforce development patterns by providing:

- **Clean Architecture**: Single trigger per object with business logic in dedicated handler classes
- **Maintainable Code**: Easy to extend with new trigger events and business logic
- **Testable Design**: Comprehensive test coverage with bypass mechanism for data loads
- **Pattern-Based**: Follows established trigger handler patterns used in enterprise Salesforce implementations

## Components

### 1. TriggerHandler (Base Class)
- **File**: `TriggerHandler.cls`
- **Purpose**: Abstract base class providing framework structure
- **Features**:
  - Virtual methods for all trigger events (beforeInsert, afterInsert, beforeUpdate, afterUpdate, beforeDelete, afterDelete, afterUndelete)
  - Smart `run()` method that dispatches based on `Trigger.operationType`
  - Static bypass mechanism for disabling triggers during data loads

### 2. AccountTriggerHandler (Implementation)
- **File**: `AccountTriggerHandler.cls`
- **Purpose**: Concrete implementation for Account object business logic
- **Features**:
  - **beforeInsert**: Auto-populates Description field with "Account created on [date]" if blank
  - **afterUpdate**: Creates high-priority Task for Account Owner when Rating changes to "Hot"

### 3. AccountTrigger (Trigger)
- **File**: `AccountTrigger.trigger`
- **Purpose**: Single, clean trigger that delegates all logic to AccountTriggerHandler
- **Benefits**: One trigger per object, all business logic externalized

### 4. AccountTriggerHandlerTest (Test Class)
- **File**: `AccountTriggerHandlerTest.cls`
- **Purpose**: Comprehensive test coverage for the framework
- **Coverage**: 9 test methods achieving 75%+ code coverage
- **Test Scenarios**:
  - beforeInsert description population
  - afterUpdate Task creation for Hot accounts
  - Bypass mechanism functionality
  - Bulk operations (200+ records)

## Usage

### Basic Implementation
```apex
// In your trigger
trigger YourObjectTrigger on YourObject__c (before insert, before update, before delete, 
                                            after insert, after update, after delete, after undelete) {
    new YourObjectTriggerHandler().run();
}

// In your handler
public class YourObjectTriggerHandler extends TriggerHandler {
    
    protected override void beforeInsert() {
        // Your before insert logic
    }
    
    protected override void afterUpdate() {
        // Your after update logic
    }
}
```

### Bypass Mechanism
```apex
// Disable trigger during data load
TriggerHandler.bypass('AccountTriggerHandler');

// Perform data operations
insert accounts;

// Re-enable trigger
TriggerHandler.clearBypass('AccountTriggerHandler');

// Or clear all bypasses
TriggerHandler.clearAllBypasses();
```

## Deployment

### Prerequisites
- Salesforce CLI installed
- Access to a Salesforce org (scratch org, sandbox, or developer org)

### Deploy to Your Org
```bash
# Deploy all components
sf project deploy start

# Deploy to specific org
sf project deploy start -o your-org-alias

# Deploy specific components only
sf project deploy start --source-dir force-app/main/default/classes/TriggerHandler.cls
```

### Run Tests
```bash
# Run all tests
sf apex test run

# Run specific test class
sf apex test run --tests AccountTriggerHandlerTest
```

## Framework Benefits

### 1. **Maintainability**
- Clear separation of concerns
- Single responsibility principle
- Easy to add new trigger events or business logic

### 2. **Scalability**
- Handles bulk operations efficiently
- Bypass mechanism prevents recursion issues
- Framework can be extended for any SObject

### 3. **Testability**
- Comprehensive test coverage
- Isolated unit tests
- Bypass mechanism for test data setup

### 4. **Enterprise Patterns**
- Follows Salesforce best practices
- Pattern used by major consulting firms
- Demonstrates advanced Apex knowledge

## Best Practices Demonstrated

1. **One Trigger Per Object**: Prevents recursion and order-of-execution issues
2. **Business Logic in Classes**: Keeps triggers lightweight and maintainable  
3. **Comprehensive Testing**: High code coverage with meaningful test scenarios
4. **Bypass Mechanism**: Essential for data migration and complex test scenarios
5. **Bulk Processing**: Efficient handling of large data volumes
6. **Error Handling**: Proper exception handling in business logic

## Portfolio Value

This framework showcases:
- **Advanced Apex Development**: Object-oriented design patterns
- **Enterprise Architecture**: Scalable, maintainable code structure
- **Testing Excellence**: Comprehensive test coverage and scenarios
- **Best Practices**: Industry-standard trigger handling patterns
- **Problem Solving**: Elegant solution to common Salesforce challenges

Perfect for demonstrating Salesforce development expertise to potential employers or clients.