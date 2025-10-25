
# Oulu Bank TODO 

## Bank Account Tests for Deposit and Withdraw (Unit Tests)

- [Done] When deposit using check or cash then bank balance increases.  
- [Done] When deposit using transfer then charge 2% fee to amount deposited.  
- [Done] Depositing negative amount is not allowed. 
- [Done] Withdrawing with insufficient balance results in penalty. 
- [Done] Deposited amount is added to the transaction history. 
- [Done] Withdrawn amount is added to the transaction history. 

## APRService Tests 

- [Done] APR is calculated within expected range for valid SSN.
- [Done] APR calculation fails for ssn with no credit score.  

## Mocking

- [Done] APR service should call get credit score on credit score service
- [Done] APR service does not call get credit score for invalid ssn   

## UITests 

- User can calculate APR successfully for valid SSN. 
- Displays error message when credit score was invalid or not found. 
