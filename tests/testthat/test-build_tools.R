test_that("tests always run in environment with dev tools", {
  without_cache({
    expect_true(has_build_tools())
    expect_equal(has_rtools(), is_windows())
  })
})

test_that("unless specifically disabled", {
  without_compiler({
    expect_false(has_build_tools())
    expect_false(has_rtools())
  })
})

test_that("check_build_tools omits debug hint when debug = TRUE", {
  local_mocked_bindings(has_build_tools = function(debug = FALSE) FALSE)

  err_false <- expect_error(check_build_tools(debug = FALSE))
  expect_equal(
    conditionMessage(err_false),
    paste0(
      "Could not find tools necessary to compile a package\n",
      "Call `pkgbuild::check_build_tools(debug = TRUE)` to diagnose the problem."
    )
  )

  err_true <- expect_error(check_build_tools(debug = TRUE))
  expect_equal(
    conditionMessage(err_true),
    "Could not find tools necessary to compile a package"
  )
})
