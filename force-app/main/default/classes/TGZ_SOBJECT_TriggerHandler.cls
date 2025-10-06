/**
 * @description Template trigger handler class for SObject operations in the TGZ Trigger Framework.
 * This class extends the base TGZ_TriggerHandler and provides a structured template for implementing
 * trigger logic following the framework's separation of concerns pattern. It includes typed context
 * variables and override methods for all trigger events (before/after insert, update, delete, undelete).
 * 
 * Framework Pattern:
 * - Trigger -> TriggerHandler -> Service Class -> Selector Class
 * - This class acts as the controller layer, delegating business logic to service classes
 * - Replace _SOBJECT_ placeholder with your specific SObject type
 * - Implement business logic calls in the appropriate trigger event methods
 * 
 * @author TGZ
 * @version 1.0
 * @see TGZ_TriggerHandler Base trigger handler class
 * @see TGZ_SOBJECT_Service Service class for business logic
 * @see TGZ_SOBJECT_Selector Selector class for data access
 */
public with sharing class TGZ_SOBJECT_TriggerHandler extends TGZ_TriggerHandler {
    
    // Typed trigger context variables
    private List<_SOBJECT_> newList;
    private List<_SOBJECT_> oldList;
    private Map<Id, _SOBJECT_> newMap;
    private Map<Id, _SOBJECT_> oldMap;
    
    /**
     * Constructor
     */
    public TGZ_SOBJECT_TriggerHandler() {
        super();
        this.newList = (List<_SOBJECT_>) context.newList;
        this.oldList = (List<_SOBJECT_>) context.oldList;
        this.newMap = (Map<Id, _SOBJECT_>) context.newMap;
        this.oldMap = (Map<Id, _SOBJECT_>) context.oldMap;
    }
    
    /**
     * Before Insert
     */
    protected override void beforeInsert() {
        System.debug('TGZ_SOBJECT_TriggerHandler.beforeInsert');

        // Call service class here to execute business logic
    }
    
    /**
     * Before Update
     */
    protected override void beforeUpdate() {
        System.debug('TGZ_SOBJECT_TriggerHandler.beforeUpdate');

        // Call service class here to execute business logic
    }
    
    /**
     * Before Delete
     */
    protected override void beforeDelete() {
        System.debug('TGZ_SOBJECT_TriggerHandler.beforeDelete');
        
        // Call service class here to execute business logic
    }
    
    /**
     * After Insert
     */
    protected override void afterInsert() {
        System.debug('TGZ_SOBJECT_TriggerHandler.afterInsert');
        
        // Call service class here to execute business logic
    }
    
    /**
     * After Update
     */
    protected override void afterUpdate() {
        System.debug('TGZ_SOBJECT_TriggerHandler.afterUpdate');
        
        // Call service class here to execute business logic
    }
    
    /**
     * After Delete
     */
    protected override void afterDelete() {
        System.debug('TGZ_SOBJECT_TriggerHandler.afterDelete');
        
        // Call service class here to execute business logic
    }
    
    /**
     * After Undelete
     */
    protected override void afterUndelete() {
        System.debug('TGZ_SOBJECT_TriggerHandler.afterUndelete');
        
        // Call service class here to execute business logic
    }
}