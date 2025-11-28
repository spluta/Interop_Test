import mojo.importer
import sys
import os

# ensure current working directory is on sys.path before importing local package
sys.path.insert(0, os.path.abspath("."))
# sys.path.insert(0, "folder")

import MojoModule

class MyFactorial:
    def __init__(self):
        self.MojoModule = MojoModule.MojoModule()
    def factorial(self, n: int) -> int:
        return self.MojoModule.factorial(n)