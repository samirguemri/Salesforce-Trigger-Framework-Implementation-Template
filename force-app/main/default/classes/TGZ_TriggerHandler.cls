/**
 * @description Base trigger handler class for the TGZ Trigger Framework.
 * This virtual class provides the foundation for all trigger handlers in the framework,
 * including trigger context handling, recursion control, and bypass functionality.
 * 
 * Framework Features:
 * - Automatic trigger context detection and management
 * - Recursion prevention with configurable loop limits
 * - Handler bypass functionality for testing and debugging
 * - Virtual methods for all trigger events (before/after insert, update, delete, undelete)
 * - Comprehensive trigger context wrapper for easy access to trigger variables
 * 
 * @author TGZ
 * @version 1.0
 * @see TGZ_SOBJECT_TriggerHandler Example implementation of this base class
 */
public virtual class TGZ_TriggerHandler {
    
    // Static map to prevent recursion
    private static Map<String, LoopCount> loopCountMap;
    private static Set<String> bypassedHandlers;
    
    // Current trigger context
    @TestVisible
    protected TriggerContext context;
    
    // Constructor
    public TGZ_TriggerHandler() {
        this.setTriggerContext();
    }
    
    static {
        loopCountMap = new Map<String, LoopCount>();
        bypassedHandlers = new Set<String>();
    }
    
    /**
     * Main execution method - called from trigger
     */
    public void execute() {
        
        // Check if this handler is bypassed
        if (isBypassed()) {
            return;
        }
        
        // Check recursion
        if (!validateRun()) {
            return;
        }
        
        if (context.isBefore) {
            if (context.isInsert) {
                this.beforeInsert();
            } else if (context.isUpdate) {
                this.beforeUpdate();
            } else if (context.isDelete) {
                this.beforeDelete();
            }
        } else if (context.isAfter) {
            if (context.isInsert) {
                this.afterInsert();
            } else if (context.isUpdate) {
                this.afterUpdate();
            } else if (context.isDelete) {
                this.afterDelete();
            } else if (context.isUndelete) {
                this.afterUndelete();
            }
        }
    }
    
    /**
     * Set trigger context variables
     */
    @TestVisible
    private void setTriggerContext() {
        this.context = new TriggerContext();
        this.context.isExecuting = Trigger.isExecuting;
        this.context.isBefore = Trigger.isBefore;
        this.context.isAfter = Trigger.isAfter;
        this.context.isInsert = Trigger.isInsert;
        this.context.isUpdate = Trigger.isUpdate;
        this.context.isDelete = Trigger.isDelete;
        this.context.isUndelete = Trigger.isUndelete;
        this.context.newList = Trigger.new;
        this.context.oldList = Trigger.old;
        this.context.newMap = Trigger.newMap;
        this.context.oldMap = Trigger.oldMap;
        this.context.size = Trigger.size;
    }
    
    // Virtual methods to be overridden
    @TestVisible
    protected virtual void beforeInsert() {}
    
    @TestVisible
    protected virtual void beforeUpdate() {}
    
    @TestVisible
    protected virtual void beforeDelete() {}
    
    @TestVisible
    protected virtual void afterInsert() {}
    
    @TestVisible
    protected virtual void afterUpdate() {}
    
    @TestVisible
    protected virtual void afterDelete() {}
    
    @TestVisible
    protected virtual void afterUndelete() {}
    
    /**
     * Bypass methods for testing and preventing recursion
     */
    public static void bypass(String handlerName) {
        bypassedHandlers.add(handlerName);
    }
    
    public static void clearBypass(String handlerName) {
        bypassedHandlers.remove(handlerName);
    }
    
    public static Boolean isBypassed(String handlerName) {
        return bypassedHandlers.contains(handlerName);
    }
    
    public static void clearAllBypasses() {
        bypassedHandlers.clear();
    }
    
    @TestVisible
    private Boolean isBypassed() {
        return isBypassed(getHandlerName());
    }
    
    @TestVisible
    private String getHandlerName() {
        return String.valueOf(this).substring(0, String.valueOf(this).indexOf(':'));
    }
    
    /**
     * Recursion control
     */
    public static void setMaxLoopCount(String handlerName, Integer max) {
        if (!loopCountMap.containsKey(handlerName)) {
            loopCountMap.put(handlerName, new LoopCount(max));
        } else {
            loopCountMap.get(handlerName).setMax(max);
        }
    }
    
    public static void clearMaxLoopCount(String handlerName) {
        loopCountMap.remove(handlerName);
    }
    
    @TestVisible
    private Boolean validateRun() {
        String handlerName = getHandlerName();
        if (!loopCountMap.containsKey(handlerName)) {
            loopCountMap.put(handlerName, new LoopCount());
            return true;
        }
        
        LoopCount lc = loopCountMap.get(handlerName);
        if (lc.increment()) {
            return true;
        }
        return false;
    }
    
    /**
     * Inner class to track loop counts
     */
    @TestVisible
    private class LoopCount {
        private Integer max;
        private Integer count;
        
        public LoopCount() {
            this.max = 5;
            this.count = 0;
        }
        
        public LoopCount(Integer max) {
            this.max = max;
            this.count = 0;
        }
        
        public Boolean increment() {
            this.count++;
            return this.count <= this.max;
        }
        
        public Integer getCount() {
            return this.count;
        }
        
        public Integer getMax() {
            return this.max;
        }
        
        public void setMax(Integer max) {
            this.max = max;
        }
    }
    
    /**
     * Inner class to hold trigger context
     */
    @TestVisible
    public class TriggerContext {
        public Boolean isExecuting;
        public Boolean isBefore;
        public Boolean isAfter;
        public Boolean isInsert;
        public Boolean isUpdate;
        public Boolean isDelete;
        public Boolean isUndelete;
        public List<SObject> newList;
        public List<SObject> oldList;
        public Map<Id, SObject> newMap;
        public Map<Id, SObject> oldMap;
        public Integer size;
    }
}