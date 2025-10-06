/**
 * @description Template trigger for SObject operations in the TGZ Trigger Framework.
 * This trigger handles all trigger events and delegates execution to the corresponding
 * trigger handler class following the framework's separation of concerns pattern.
 * 
 * Framework Pattern:
 * - Trigger -> TriggerHandler -> Service Class -> Selector Class
 * - This trigger acts as the entry point, delegating to the handler layer
 * - Replace SOBJECT with your specific SObject type (e.g., Account, Opportunity)
 * - Replace TGZ_SOBJECT_Handler with your specific handler class name
 * 
 * @author TGZ
 * @version 1.0
 * @see TGZ_SOBJECT_TriggerHandler Handler class that processes trigger logic
 */
trigger TGZ_SOBJECT_Trigger on SOBJECT (
    before insert, 
    before update, 
    before delete,
    after insert, 
    after update, 
    after delete, 
    after undelete
) {
    
    new TGZ_SOBJECT_TriggerHandler().execute();
    
}