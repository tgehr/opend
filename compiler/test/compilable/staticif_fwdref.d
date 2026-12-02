// EXTRA_FILES: imports/staticif_fwdref_b.d imports/staticif_fwdref_c.d

// Symbols declared by a `static if` can be used before the `static if` is
// reached by semantic analysis, e.g. in a function signature that comes
// first, or from a module that is analyzed while this one is still in
// progress (cyclic imports). This used to fail with "undefined identifier".

module staticif_fwdref;

import imports.staticif_fwdref_b;
import imports.staticif_fwdref_c;

void f(Y y) {}

static if (language == 1)
{
    class X {}
    class Y {}
}
else
{
    struct X {}
    struct Y {}
}

static assert(is(X == class));
static assert(is(typeof(g) == function));
