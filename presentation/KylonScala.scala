@main def demo(): Unit =

  val Name = "Kylon"
  var counter = 0
  counter = counter + 1

  val count: Int = counter
  val price: Double = 9.99        
  val isReady: Boolean = true     
  val greeting: String = "Hello"  

  println(s"$greeting from $Name! Count: $count, Price: $price, Ready: $isReady")