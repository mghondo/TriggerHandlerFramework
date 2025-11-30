/**
 * @description Single trigger for Account object that delegates to AccountTriggerHandler
 * @author Portfolio Demo
 * @date 2024
 */
trigger AccountTrigger on Account (before insert, before update, before delete, 
                                   after insert, after update, after delete, after undelete) {
    
    new AccountTriggerHandler().run();
}