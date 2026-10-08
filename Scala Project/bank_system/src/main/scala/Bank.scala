import collection.mutable.Map

class Bank(val allowedAttempts: Integer = 3) {

    private val accountsRegistry : Map[String,Account] = Map()

    val transactionsPool: TransactionPool = new TransactionPool()
    val completedTransactions: TransactionPool = new TransactionPool()


    def processing : Boolean = !transactionsPool.isEmpty

    // Adds a new transaction for the transfer to the transaction pool
    def transfer(from: String, to: String, amount: Double): Unit = {
        val transaction = new Transaction(from, to, amount, allowedAttempts)
        transactionsPool.add(transaction)
    }

    // Process the transactions in the transaction pool
    // The implementation needs to be completed and possibly fixed
    def processTransactions: Unit = {

        val workers : List[Thread] = transactionsPool.iterator.toList
                                                .filter(_.getStatus() == TransactionStatus.PENDING)
                                                .map(processSingleTransaction)

        workers.foreach( _.start() )
        workers.foreach( _.join() )

        val succeeded : List[Transaction] = transactionsPool.iterator.toList
                                                .filter(_.getStatus() == TransactionStatus.SUCCESS)

        val failed : List[Transaction] = transactionsPool.iterator.toList
                                                .filter(_.getStatus() == TransactionStatus.FAILED)

        succeeded.foreach(t => {
            transactionsPool.remove(t)
            completedTransactions.add(t)
        })

        failed.foreach(t => { 
            if(t.getAttempts() >= allowedAttempts) {
                transactionsPool.remove(t)
                completedTransactions.add(t)
            }
            else {
                t.setStatus(TransactionStatus.PENDING)
            }
        })

        if(!transactionsPool.isEmpty) {
            processTransactions
        }
    }

    // The function creates a new thread ready to process
    // the transaction, and returns it as a return value
    private def processSingleTransaction(t : Transaction) : Thread =  {
        new Thread {
            override def run(): Unit = {
                t.incrementAttempts()

                accountsRegistry.synchronized {
                    val optionalSourceAccount = accountsRegistry.get(t.from)
                    val optionalDestinationAccount = accountsRegistry.get(t.to)

                    (optionalSourceAccount, optionalDestinationAccount) match {
                        case (Some(sourceAccount), Some(destinationAccount)) => {
                            sourceAccount.withdraw(t.amount) match {
                                case Right(newSourceAccount) => {
                                    destinationAccount.deposit(t.amount) match {
                                        case Right(newDestinationAccount) => {
                                            accountsRegistry(t.from) = newSourceAccount
                                            accountsRegistry(t.to) = newDestinationAccount
                                            t.setStatus(TransactionStatus.SUCCESS)
                                        }
                                        case Left(errorMessage) => {
                                            t.setStatus(TransactionStatus.FAILED)
                                        }
                                    }
                                }
                                case Left(errorMessage) => {
                                    t.setStatus(TransactionStatus.FAILED)
                                }
                            }
                        }
                        case _ => {
                            t.setStatus(TransactionStatus.FAILED)
                        }
                    }
                }
            }
        }
    }


    // Creates a new account and returns its code to the user.
    // The account is stored in the local registry of bank accounts.
    def createAccount(initialBalance: Double) : String = accountsRegistry.synchronized {
        val code = java.util.UUID.randomUUID().toString
        val account = new Account(code, initialBalance)
        accountsRegistry += (code -> account)
        code
    }


    // Return information about a certain account based on its code.
    // Remember to handle the case in which the account does not exist
    def getAccount(code : String) : Option[Account] = accountsRegistry.synchronized {
        accountsRegistry.get(code)
    }
}
