// Copyright (c) Microsoft Corporation
// SPDX-License-Identifier: MIT

#pragma once
#include <iostream>
#include <string>
#include <vector>
#include "ebpf.h"

/**
 * @brief Accept an input stream containing BPF instructions and return a vector of ebpf_inst.
 *
 * A label may appear alone or before an instruction separated by whitespace.
 * A label followed only by a # comment also emits no instruction.
 * An explicit exit: label takes precedence over the implicit target at the first exit instruction.
 *
 * @param[in] input Input stream containing BPF instructions to assemble.
 * @return Vector of ebpf_inst
 */
std::vector<ebpf_inst>
bpf_assembler(std::istream& input);
