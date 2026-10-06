object Main extends App {
	println("=== Task 1: Scala Introduction ===")

	// Task 1A
	val array = new Array[Int](50)
	for (i <- 1 to 50) array(i-1) = i
	println(array.mkString(", "))

	// Task 1B
	def sumForLoop(array: Array[Int]): Int = {
		var sum = 0
		for (element <- array) sum += element
		sum
	}

	println(s"Sum using for loop: ${sumForLoop(array)}")

	// Task 1C
	def sumRecursive(array: Array[Int]): Int = {
		if (array.isEmpty) 0
		else array.head + sumRecursive(array.tail)
	}

	println(s"Sum using recursion: ${sumRecursive(array)}")

	//Task 1D
	def computeFibonacciRecursive(n: Int): BigInt = {
		if (n == 1 || n == 2) BigInt(1)
		else computeFibonacciRecursive(n - 1) + computeFibonacciRecursive(n - 2)
	}

	println(s"10th Fibonacci number using recursion: ${computeFibonacciRecursive(10)}")
	
	// -> Explanation in pdf

	println("=== Task 2: Higher-Order Programming in Scala ===")

	// Task 2A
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

	println(s"Quadratic(3, 2, 1)(2) = ${quadratic(3, 2, 1)(2)}")

	// TASK 2B
	// -> Explanation in pdf
	
	println("\n=== Task 3: Concurrency ===")

	// Task 3A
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

	// Task 3B
	// -> Explanation in pdf

	// Task 3C
	// -> See ConcurrencyTroubles.scala file and explanation in pdf
}
