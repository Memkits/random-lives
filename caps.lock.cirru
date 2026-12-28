
{} (:schema-version |1)
  :modules $ {}
    |Phlox-GL/phlox $ {} (:commit |51b0a995a74e181039f7d4064f06cc77e9432de6)
      :ref-kind :tag
      :reference |0.13.19
      :repository |Phlox-GL/phlox
      :dependencies $ {} (|Triadica/touch-control |0.0.67)
        |calcit-lang/js-ffi |0.2.52
        |mvc-works/pointed-prompt |0.0.55
    |Respo/respo-router.calcit $ {} (:commit |a3eba262b2710e5bfb54c9277950010fd5768478)
      :ref-kind :tag
      :reference |0.12.42
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.21.0)
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo-ui.calcit $ {} (:commit |2503dabb7ae63f1a5993b1ef023c4d0333b5d02f)
      :ref-kind :tag
      :reference |0.17.0
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.12.42)
        |Respo/respo.calcit |0.21.0
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo.calcit $ {} (:commit |ff99569f75200ab1ff8450e06a6d220c75a3b417)
      :ref-kind :tag
      :reference |0.21.1
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.55
    |Triadica/touch-control $ {} (:commit |09af275bb2e578bd1fadbbddb4543b2445af6a9f)
      :ref-kind :tag
      :reference |0.0.67
      :repository |Triadica/touch-control
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
    |calcit-lang/js-ffi $ {} (:commit |1923a2f853579ddaeb87caa48cbf71a2c8406b3f)
      :ref-kind :tag
      :reference |0.2.55
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |mvc-works/pointed-prompt $ {} (:commit |e8a09d8a80ea66ed27f96a0fa7026057b7443d8c)
      :ref-kind :tag
      :reference |0.0.55
      :repository |mvc-works/pointed-prompt
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
