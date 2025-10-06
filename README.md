# TGZ Trigger Framework Implementation Template

A comprehensive Salesforce trigger framework template that follows best practices for separation of concerns, maintainability, and scalability.

## Framework Architecture

The TGZ Trigger Framework follows a layered architecture pattern:

```
Trigger → TriggerHandler → Service Class → Selector Class
```

### Components

1. **Trigger** (`TGZ_SOBJECT_Trigger.trigger`)
   - Entry point for all trigger events
   - Delegates execution to the appropriate handler class
   - Handles all trigger contexts (before/after insert, update, delete, undelete)

2. **TriggerHandler** (`TGZ_SOBJECT_TriggerHandler.cls`)
   - Controller layer that orchestrates business logic
   - Extends the base `TGZ_TriggerHandler` class
   - Provides typed context variables and override methods
   - Delegates business logic to service classes

3. **Service Class** (`TGZ_SOBJECT_Service.cls`)
   - Business logic layer containing domain-specific operations
   - Static methods for complex business rules and calculations
   - Called from trigger handlers
   - Delegates data access to selector classes

4. **Selector Class** (`TGZ_SOBJECT_Selector.cls`)
   - Data access layer containing all database operations
   - SOQL queries and data retrieval methods
   - Called from service classes
   - Handles dynamic query building and field validation

5. **Base Handler** (`TGZ_TriggerHandler.cls`)
   - Virtual base class providing framework foundation
   - Trigger context management and recursion control
   - Bypass functionality for testing and debugging

## Getting Started

1. **Clone or download this template**
2. **Replace placeholders**:
   - Replace `_SOBJECT_` with your specific SObject type (e.g., Account, Opportunity)
   - Replace `SOBJECT` in trigger with your SObject type
   - Rename classes to match your SObject (e.g., `Account_TriggerHandler`)
3. **Implement business logic** in the appropriate layer
4. **Customize** the template methods for your specific requirements

## Framework Features

- ✅ **Separation of Concerns**: Clear layer separation for maintainability
- ✅ **Recursion Control**: Built-in prevention of infinite loops
- ✅ **Bypass Functionality**: Testing and debugging capabilities
- ✅ **Type Safety**: Typed context variables for better development experience
- ✅ **Template Structure**: Ready-to-use templates for all layers
- ✅ **Best Practices**: Follows Salesforce development guidelines
- ✅ **Comprehensive Documentation**: Detailed comments and examples

## Usage Examples

### Basic Implementation
```apex
// In your trigger handler
protected override void beforeInsert() {
    TGZ_SOBJECT_Service.processSObjectRecords((List<YourSObject>) context.newList);
}

// In your service class
public static void processSObjectRecords(List<YourSObject> records) {
    // Your business logic here
    List<YourSObject> relatedRecords = TGZ_SOBJECT_Selector.getSObjectRecordsById(recordIds, fields);
    // Process and update records
}
```

## Development Guidelines

1. **Keep triggers simple** - Only delegate to handlers
2. **Implement business logic in service classes** - Not in handlers
3. **Use selector classes for data access** - Centralize database operations
4. **Follow naming conventions** - Use consistent prefixes and suffixes
5. **Add comprehensive error handling** - Use custom exception classes
6. **Write unit tests** - Test each layer independently

## File Structure

```
force-app/main/default/
├── classes/
│   ├── TGZ_TriggerHandler.cls              # Base handler class
│   ├── TGZ_SOBJECT_TriggerHandler.cls      # Template handler
│   ├── TGZ_SOBJECT_Service.cls             # Template service
│   └── TGZ_SOBJECT_Selector.cls            # Template selector
└── triggers/
    └── TGZ_SOBJECT_Trigger.trigger         # Template trigger
```

## Contributing

This template is designed to be customized for your specific needs. Feel free to modify and extend the framework to match your organization's requirements.

## License

This template is provided as-is for educational and development purposes.
