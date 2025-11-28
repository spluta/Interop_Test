import mojo.importer
import sys
import os

import MojoModule

class MyFactorial:
    def __init__(self):
        self.MojoModule = MojoModule.MojoModule()
    def factorial(self, n: int) -> int:
        return self.MojoModule.factorial(n)