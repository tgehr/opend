// The alignment of a field of struct type must not require the struct's size
// during the field's semantic, when that size depends on a declaration
// further up the stack: analyzing `S!C` evaluates the `static if` in `H!C`,
// which analyzes `C`, whose field `d` has type `D`, which contains `S!C`.
// This used to fail with "no size because of forward reference" when `S!C`
// was used before `C` (as in `Scope`), but not in the opposite order.

struct H(T)
{
    static if (T.init) {}
}

align(16) struct S(T)
{
    H!T large;
    byte b;
}

class Scope
{
    S!C x;
}

class C
{
    byte b;
    D d;
}

struct D
{
    byte c;
    S!C reads;
    align(4) S!C packed;
}

// The layout is the same as without the forward reference.
static assert(S!C.alignof == 16);
static assert(S!C.sizeof == 16);
static assert(D.reads.offsetof == 16);
static assert(D.reads.alignof == 16);
static assert(D.packed.offsetof == 32);
static assert(D.alignof == 16);
static assert(D.sizeof == 48);
static assert(C.d.offsetof % 16 == 0);
