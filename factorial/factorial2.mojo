struct Factorial(Copyable, Movable):
    fn __init__(out self):
        pass
    
    fn factorial(self, n: Int) -> Int:
        print("Calculating factorial of ", n)
        if n <= 1:
            return 1
        else:
            return n * self.factorial(n - 1)