
class Account(val code : String, val balance: Double) {

    // TODO
    // Implement functions. Account should be immutable.
    // Change return type to the appropriate one
    def withdraw(amount: Double) : Either[String, Account] = this.synchronized {
        if(amount <= 0)
            Left("Invalid amount")
        else if(amount > balance)
            Left("Insufficient funds")
        else
            Right(new Account(code, balance - amount))
    }

    def deposit (amount: Double) : Either[String, Account] = this.synchronized {
        if(amount <= 0)
            Left("Invalid amount")
        else
            Right(new Account(code, balance + amount))
    }

}
