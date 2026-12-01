#!/usr/bin/env python3
"""Isolated GF180 flow: pinned upstream synthesis plus explicit ICG TE=0."""
from pathlib import Path
from typing import Optional
import hashlib
from librelane.common import Path as ConfigPath, get_script_dir
from librelane.config import Variable
from design_contract import load_contract, validate_config_rtl
from librelane.steps.pyosys import Synthesis
from librelane.flows import Flow
from librelane.flows.classic import Classic

HERE = Path(__file__).resolve().parent
UPSTREAM_SHA256 = '0ef94aa58bb5ff1befe90d40561c8210bf360b3c5923ae5e184471c23a85128c'
FIXED_SHA256 = '1ae39f1218ec425369350b721eb586990b1d7cb351fad0625f77ce3b58fed622'

def verify(path, sha):
    actual = hashlib.sha256(path.read_bytes()).hexdigest()
    if actual != sha:
        raise RuntimeError(f"Unexpected driver hash for {path}: {actual}")

DESIGN_CONTRACT_VARIABLE = Variable(
    "DESIGN_CONTRACT", Optional[ConfigPath],
    "Reviewed source-bound mapping, state and macro contract; absent only for historical baseline replay.",
    default=None,
)
DISCOVERY_VARIABLE = Variable(
    "SYNTH_BALANCED_CLOCK_DISCOVERY", bool,
    "Write pre-balanced native clock/state inventory and unconditionally stop synthesis; cannot produce a physical candidate.",
    default=False,
)

class GF180BalancedClockgateSynthesis(Synthesis):
    config_vars = [*Synthesis.config_vars, DESIGN_CONTRACT_VARIABLE, DISCOVERY_VARIABLE]
    def get_script_path(self):
        contract_path = self.config["DESIGN_CONTRACT"]
        if self.config["SYNTH_BALANCED_CLOCK_DISCOVERY"] and contract_path:
            raise RuntimeError("Discovery and reviewed-contract modes are mutually exclusive")
        if contract_path:
            validate_config_rtl(load_contract(contract_path), self.config["VERILOG_FILES"])
        verify(Path(get_script_dir()) / 'pyosys/synthesize.py', UPSTREAM_SHA256)
        fixed = HERE / 'synthesize_balanced_clockgate.py'
        verify(fixed, FIXED_SHA256)
        return str(fixed)

@Flow.factory.register()
class GF180BalancedClockgateClassic(Classic):
    Substitutions = {'Yosys.Synthesis': GF180BalancedClockgateSynthesis}

if __name__ == '__main__':
    from librelane.__main__ import cli
    cli()
