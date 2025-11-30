/**
 * @description Trigger handler for Account object that extends TriggerHandler
 * @author Portfolio Demo
 * @date 2024
 */
public class AccountTriggerHandler extends TriggerHandler {
    
    /**
     * @description Handle before insert operations for Account records
     */
    protected override void beforeInsert() {
        populateDescriptionForNewAccounts();
    }
    
    /**
     * @description Handle after update operations for Account records
     */
    protected override void afterUpdate() {
        createTasksForHotAccounts();
    }
    
    /**
     * @description Auto-populate Description field for new accounts if blank
     */
    private void populateDescriptionForNewAccounts() {
        List<Account> newAccounts = (List<Account>) Trigger.new;
        
        for (Account acc : newAccounts) {
            if (String.isBlank(acc.Description)) {
                acc.Description = 'Account created on ' + Date.today().format();
            }
        }
    }
    
    /**
     * @description Create follow-up tasks when Account Rating changes to "Hot"
     */
    private void createTasksForHotAccounts() {
        List<Account> newAccounts = (List<Account>) Trigger.new;
        Map<Id, Account> oldAccountsMap = (Map<Id, Account>) Trigger.oldMap;
        List<Task> tasksToInsert = new List<Task>();
        
        for (Account acc : newAccounts) {
            Account oldAccount = oldAccountsMap.get(acc.Id);
            
            // Check if Rating changed to "Hot"
            if (acc.Rating == 'Hot' && oldAccount.Rating != 'Hot' && acc.OwnerId != null) {
                Task followUpTask = new Task(
                    Subject = 'Follow up on Hot Account: ' + acc.Name,
                    Description = 'Account rating has been updated to Hot. Please follow up with this high-priority account.',
                    WhatId = acc.Id,
                    OwnerId = acc.OwnerId,
                    ActivityDate = Date.today().addDays(1),
                    Priority = 'High',
                    Status = 'Not Started'
                );
                tasksToInsert.add(followUpTask);
            }
        }
        
        if (!tasksToInsert.isEmpty()) {
            try {
                insert tasksToInsert;
            } catch (DmlException e) {
                System.debug('Error creating follow-up tasks: ' + e.getMessage());
                // In a real implementation, you might want to add error handling
                // such as logging to a custom object or sending notifications
            }
        }
    }
}