::requires "OOREXXUNIT.CLS"

::class FoundationTests subclass TestCase public

::method testBasicAssertions
    self~assertTrue(.true)
    self~assertFalse(.false)
    self~assertEquals("preflight-rx", "preflight-rx")
