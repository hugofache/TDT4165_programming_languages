import scala.collection.mutable.ListBuffer

object TransactionStatus extends Enumeration {
  val SUCCESS, PENDING, FAILED = Value
}

class TransactionPool {
    private val pool: ListBuffer[Transaction] = ListBuffer()

     // Remove and the transaction from the pool
    def remove(transaction: Transaction): Boolean = this.synchronized {
        val index = pool.indexOf(transaction)
        if(index >= 0) {
            pool.remove(index)
            true
        }
        else false
    }

    // Return whether the queue is empty
    def isEmpty: Boolean = this.synchronized {
        pool.isEmpty
    }

    // Return the size of the pool
    def size: Integer = this.synchronized {
        pool.size
    }

    // Add new element to the back of the queue
    def add(t: Transaction): Boolean = this.synchronized {
        pool += t
        true
    }

    // Return an iterator to allow you to iterate over the queue
    def iterator : Iterator[Transaction] = this.synchronized {
        pool.iterator
    }

}

class Transaction(val from: String,
                  val to: String,
                  val amount: Double,
                  val retries: Int = 3) {

  private var status: TransactionStatus.Value = TransactionStatus.PENDING
  private var attempts = 0

  def getStatus() = status

  def setStatus(newStatus: TransactionStatus.Value): Unit = this.synchronized{
    status = newStatus
  }
  
  def getAttempts() = attempts

  def incrementAttempts(): Int = this.synchronized{
    attempts += 1
    attempts
  }
}
