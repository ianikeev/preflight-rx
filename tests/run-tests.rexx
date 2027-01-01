#!/usr/bin/env rexx

suite = .TestSuite~new(.FoundationTests)
result = suite~execute

Say "Assertions:" result~assertCount
Say "Failures:  " result~failureCount
Say "Errors:    " result~errorCount

If \result~wasSuccessful Then
    Exit 1

Exit 0

::requires "OOREXXUNIT.CLS"
::requires "test-foundation.rexx"
