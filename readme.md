# Trivial Stubs

Very short and simple macro to stub certain functions and variables within the
context of the macro body. I use this with testing certain functionality without
having to execute external functions and such.

> [!NOTE]
> Because the function is actually overwritten for the runtime of the macro body,
>  this is not thread-safe. However, as I only use this in the context of tests,
>  threading breaks context anyway, so I do not see this as a problem at the time of
>  writing.

# API
## with-stub
- `WITH-STUB ((name function)) form* => result*`
- `WITH-STUBS (binding* ) form* => result*`
   - `binding ::= (name function)`

## with-stub-value
- `WITH-STUB-VALUE ((name value)) form* => result*`
- `WITH-STUB-VALUES (binding* ) form* => result*`
   - `binding ::= (name value)`
