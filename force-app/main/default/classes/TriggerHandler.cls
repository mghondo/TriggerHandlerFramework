/**
 * @description Base trigger handler class that provides a framework for trigger execution
 * @author Portfolio Demo
 * @date 2024
 */
public virtual class TriggerHandler {
    
    // Static set to track bypassed handlers
    private static Set<String> bypassedHandlers = new Set<String>();
    
    // Instance variable to track if this handler is bypassed
    private Boolean isBypassed = false;
    
    /**
     * @description Main entry point for trigger execution
     */
    public void run() {
        // Check if this handler type is bypassed
        if (isBypassed()) {
            return;
        }
        
        // Dispatch to appropriate handler based on trigger operation
        switch on Trigger.operationType {
            when BEFORE_INSERT {
                beforeInsert();
            }
            when BEFORE_UPDATE {
                beforeUpdate();
            }
            when BEFORE_DELETE {
                beforeDelete();
            }
            when AFTER_INSERT {
                afterInsert();
            }
            when AFTER_UPDATE {
                afterUpdate();
            }
            when AFTER_DELETE {
                afterDelete();
            }
            when AFTER_UNDELETE {
                afterUndelete();
            }
        }
    }
    
    /**
     * @description Virtual method for before insert operations
     */
    protected virtual void beforeInsert() {
        // Override in concrete implementations
    }
    
    /**
     * @description Virtual method for before update operations
     */
    protected virtual void beforeUpdate() {
        // Override in concrete implementations
    }
    
    /**
     * @description Virtual method for before delete operations
     */
    protected virtual void beforeDelete() {
        // Override in concrete implementations
    }
    
    /**
     * @description Virtual method for after insert operations
     */
    protected virtual void afterInsert() {
        // Override in concrete implementations
    }
    
    /**
     * @description Virtual method for after update operations
     */
    protected virtual void afterUpdate() {
        // Override in concrete implementations
    }
    
    /**
     * @description Virtual method for after delete operations
     */
    protected virtual void afterDelete() {
        // Override in concrete implementations
    }
    
    /**
     * @description Virtual method for after undelete operations
     */
    protected virtual void afterUndelete() {
        // Override in concrete implementations
    }
    
    /**
     * @description Bypass trigger execution for a specific handler type
     * @param handlerType The handler class name to bypass
     */
    public static void bypass(String handlerType) {
        bypassedHandlers.add(handlerType);
    }
    
    /**
     * @description Clear bypass for a specific handler type
     * @param handlerType The handler class name to clear bypass for
     */
    public static void clearBypass(String handlerType) {
        bypassedHandlers.remove(handlerType);
    }
    
    /**
     * @description Clear all handler bypasses
     */
    public static void clearAllBypasses() {
        bypassedHandlers.clear();
    }
    
    /**
     * @description Check if a specific handler type is bypassed
     * @param handlerType The handler class name to check
     * @return Boolean indicating if the handler is bypassed
     */
    public static Boolean isBypassed(String handlerType) {
        return bypassedHandlers.contains(handlerType);
    }
    
    /**
     * @description Check if this handler instance is bypassed
     * @return Boolean indicating if this handler is bypassed
     */
    private Boolean isBypassed() {
        return TriggerHandler.isBypassed(String.valueOf(this).substring(0, String.valueOf(this).indexOf(':')));
    }
}