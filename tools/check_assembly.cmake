# Copyright (c) Microsoft Corporation
# SPDX-License-Identifier: MIT

cmake_minimum_required(VERSION 3.16)

# PASS_REGULAR_EXPRESSION ignores the exit code and combines both output streams.
execute_process(
  COMMAND "${BPF_ASM}" --file "${INPUT}"
  RESULT_VARIABLE result
  OUTPUT_VARIABLE stdout
  ERROR_VARIABLE stderr
)

if(DEFINED ERROR)
  set(expected_result 1)
  set(expected_stdout "")
  set(expected_stderr "Error: ${ERROR}\n")
else()
  set(expected_result 0)
  set(expected_stdout "${OUTPUT}\n")
  set(expected_stderr "")
endif()

if(NOT result STREQUAL expected_result OR NOT stdout STREQUAL expected_stdout OR NOT stderr STREQUAL expected_stderr)
  message(FATAL_ERROR
    "Expected exit ${expected_result}, stdout [${expected_stdout}], stderr [${expected_stderr}]\n"
    "Got exit ${result}, stdout [${stdout}], stderr [${stderr}]")
endif()
