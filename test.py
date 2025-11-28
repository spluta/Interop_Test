import mojo.importer
import sys
import os

# ensure current working directory is on sys.path before importing local package
# sys.path.insert(0, os.path.abspath("."))
sys.path.insert(0, "folder")

import do_the_thing

the_thing = do_the_thing.MyFactorial()
print(the_thing.factorial(5))

