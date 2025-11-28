from python import PythonObject
from python.bindings import PythonModuleBuilder
import math
from os import abort
from factorial.factorial2 import Factorial


struct MojoModule(Representable, Movable):
    var factorial_struct: Factorial

    @staticmethod
    fn py_init(out self: MojoModule, args: PythonObject, kwargs: PythonObject) raises:
        self = Self()

    fn __init__(out self):
        self.factorial_struct = Factorial()

    fn __repr__(self) -> String:
        return String("MojoModule")

    @staticmethod
    fn factorial(py_self: LegacyUnsafePointer[Self], py_obj: PythonObject) raises -> PythonObject:
        # Raises an exception if `py_obj` is not convertible to a Mojo `Int`.
        var n = Int(py_obj)

        print("Called MojoModule.factorial with n = ", n)

        return py_self[0].factorial_struct.factorial(n)


@export
fn PyInit_MojoModule() -> PythonObject:
    try:
        var m = PythonModuleBuilder("MojoModule")

        _  = (
            m.add_type[MojoModule]("MojoModule")
            .def_py_init[MojoModule.py_init]()
            .def_method[MojoModule.factorial]("factorial")
        )
        return m.finalize()
    except e:
        return abort[PythonObject](String("error creating Python Mojo module:", e))

