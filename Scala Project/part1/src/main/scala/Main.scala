object Main extends App {
	println("=== Task 1: Scala Introduction ===")

	val array = new Array[Int](50)
	for (i <- 1 to 50) array(i-1) = i
	println(array.mkString(", "))

	def sumForLoop(array: Array[Int]): Int = {
		var sum = 0
		for (element <- array) sum += element
		sum
	}

	println(s"Sum using for loop: ${sumForLoop(array)}")

	def sumRecursive(array: Array[Int]): Int = {
		if (array.isEmpty) 0
		else array.head + sumRecursive(array.tail)
	}

	println(s"Sum using recursion: ${sumRecursive(array)}")

	def computeFibonacciRecursive(n: Int): BigInt = {
		if (n == 1 || n == 2) BigInt(1)
		else computeFibonacciRecursive(n - 1) + computeFibonacciRecursive(n - 2)
	}

	println(s"10th Fibonacci number using recursion: ${computeFibonacciRecursive(10)}")
	
	// Diff Int and BigInt: Int is 32 bit signed integer, so it has a limited range. BigInt can have any value and is only limited by the available memory.
	// -> Add to pdf

	println("=== Task 2: Higher-Order Programming in Scala ===")

	def quadraticEquation(a: Double, b: Double, c: Double): (Boolean, Option[Double], Option[Double]) = {
		val d = b * b - 4 * a * c
		if (d < 0) (false, None, None)
		else {
			val root1 = (-b + Math.sqrt(d)) / (2 * a)
			val root2 = (-b - Math.sqrt(d)) / (2 * a)
			(true, Some(root1), Some(root2))
		}
	}

	// Test Case 1: 2x^2 + x - 1 = 0
	println("Quadratic Equation Test Case 1: (should return 0.5, -1)")
	val (realSol1, x1_1, x2_1) = quadraticEquation(2, 1, -1)
	println(s"RealSol: $realSol1, X1: $x1_1, X2: $x2_1")

	// Test Case 2: 2x^2 + x + 2 = 0
	println("Quadratic Equation Test Case 2: (should return false, None, None)")
	val (realSol2, x1_2, x2_2) = quadraticEquation(2, 1, 2)
	println(s"RealSol: $realSol2, X1: $x1_2, X2: $x2_2")

	def quadratic(a: Double, b: Double, c: Double): Double => Double = {
		(x: Double) => a * x * x + b * x + c
	}

	// Differences with Oz implementation:
	// Return values instead of unbound variables
	// Use of Optional instead of keeping variable unbound
	// Oz is dynamically typed but no int->double conversion. Scala is statically typed but automatic int->double conversion.
	// "def" used for both procedures (no return value, or void return) and functions (with return value)
	// Anonymous function in oz uses "fun {$ X} ... end". Scala uses lambda expression "(x: Double) => ..."
	// -> Add to pdf
	
	println("\n=== Task 3(a): Thread Creation ===")

	def createThread(function: () => Unit): Thread = {
		new Thread(new Runnable {
			override def run(): Unit = function()
			})
	}

	val thread = createThread(() => println("Hello from initialised thread!"))
	println(s"Thread started? ${thread.isAlive}")
	println("Starting Thread...")
	thread.start()
	thread.join()

	// Task 3
	// -- What is this code supposed to do? --
	// The first value moves one unit to the second value until it has no left, then it is reset to the start values of 1000 and 0
	// The total sum is supposed to be contant at 1000
	// -- Is it working as expected? --
	// No, the sum drifts away from 1000
	// -- What is happening? --
	// There is a race condition. Both thread are manipulating the same shared data and there is no synchronisation.
	// The operations (removing from value1, adding to value2, updating the sum) are not atomic.
	// The threads are interleaving these operations without synchronisation
	// -- Could this happen in Oz? Why or why not? --
	// Variables in oz are immutable. Once assigned it cannot be changed afterwards. 
	// Because you can never overwrite an existing variable, two threads can never overwrite eachothers outcomes.
	// They would need to create a new variable each time, but this would also elimitate the shared data as each thread would make their own seperate local variables
	// But this defeats the purpose of using multiple threads on the same data
	// If the threads would share the data with unbound variables, the threads automatically wait for variables to be bound.
	// -- Real-world impact example: --
	// In financial software, concurrent transfer of money without transactional synchronisation could cause double spending or money to vanish.
	// -> Add to pdf
}
