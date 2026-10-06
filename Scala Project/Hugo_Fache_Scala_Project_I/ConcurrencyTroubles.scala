package example
import java.util.concurrent.locks.ReentrantLock

// Original with race conditions
object ConcurrencyTroubles {
  private var value1: Int = 1000
  private var value2: Int = 0
  private var sum: Int = 0

  def moveOneUnit(): Unit = {
    value1 -= 1
    value2 += 1
    if(value1 == 0) {
      value1 = 1000
      value2 = 0
    }
  }

  def updateSum(): Unit = {
    sum = value1 + value2
  }
  
  def execute(): Unit = {
    while(true) {
      moveOneUnit()
      updateSum()
      Thread.sleep(50)
    }
  }

  // This is the "main" method, the entry point of execution.
  // It could have been placed in a different file.
  def main(args: Array[String]): Unit = {
    for (i <- 1 to 2) {
      val thread = new Thread {
        override def run = execute()
      }
      thread.start()
    }
    
    while(true) {
      updateSum()
      println(sum + " [" + value1 + " " + value2 + "]")
      Thread.sleep(100)
    }
  }

}

// Use of Intrinsic Lock making functions atomic
object ConcurrencyTroublesSafeSync {
  private var value1: Int = 1000
  private var value2: Int = 0
  private var sum: Int = 0
  private val lock = new AnyRef

  def moveOneUnit(): Unit = lock.synchronized {
    value1 -= 1
    value2 += 1
    if(value1 == 0) {
      value1 = 1000
      value2 = 0
    }
  }

  def updateSum(): Unit = lock.synchronized {
    sum = value1 + value2
  }

  def getStatus(): (Int, Int, Int) = lock.synchronized {
    updateSum()
    (sum, value1, value2)
  }
  
  def execute(): Unit = {
    while(true) {
      moveOneUnit()
      updateSum()
      Thread.sleep(50)
    }
  }

  // This is the "main" method, the entry point of execution.
  // It could have been placed in a different file.
  def main(args: Array[String]): Unit = {
    for (i <- 1 to 2) {
      val thread = new Thread {
        override def run = execute()
      }
      thread.start()
    }
    
    while(true) {
      val (sum, value1, value2) = getStatus()
      println(s"$sum [$value1 $value2]")
      Thread.sleep(100)
    }
  }

}

// Use of Explicit Mutex, locking critical sections
object ConcurrencyTroublesSafeLock {
  private var value1: Int = 1000
  private var value2: Int = 0
  private var sum: Int = 0
  private val mutex = new ReentrantLock()

  def moveOneUnit(): Unit = {
    mutex.lock()
    value1 -= 1
    value2 += 1
    if(value1 == 0) {
      value1 = 1000
      value2 = 0
    }
    mutex.unlock()
  }

  def updateSum(): Unit = {
    mutex.lock()
    sum = value1 + value2
    mutex.unlock()
  }

  def getStatus(): (Int, Int, Int) = {
    mutex.lock()
    updateSum()
    val status = (sum, value1, value2)
    mutex.unlock()
    status
  }
  
  def execute(): Unit = {
    while(true) {
      moveOneUnit()
      updateSum()
      Thread.sleep(50)
    }
  }

  // This is the "main" method, the entry point of execution.
  // It could have been placed in a different file.
  def main(args: Array[String]): Unit = {
    for (i <- 1 to 2) {
      val thread = new Thread {
        override def run = execute()
      }
      thread.start()
    }
    
    while(true) {
      val (sum, value1, value2) = getStatus()
      println(s"$sum [$value1 $value2]")
      Thread.sleep(100)
    }
  }

}