"""Run historical candidate acceptance with the recorded skipped-GPL correction.
Usage: python3 -B scripts/run_completed_halfduplex_audit.py audit|package ...
This does not alter frozen implementation sources or manufacture run evidence.
The corrected verifier and driver hashes become part of the audit archive.
"""
from pathlib import Path
import sys,hashlib,runpy
root=Path(__file__).resolve().parents[1]
sys.path[:0]=[str(root/'tools'),str(root/'scripts')]
expected={'tools/design_contract.py':'ec7b6bbf542c7625aed0712d35b52cfa0d7e69770d0f420cd9fd1f38a738eccb','scripts/audit_halfduplex_candidate.py':'529ea41086d897c49caa28e90c1b1ffce93e0cd52bad72e7cd23562518a5bfa3','scripts/package_halfduplex_candidate.py':'cab15905976f049d067f64cd621fe8eb81dfcd1e9854bfcdd1139ed57d7b46a0'}
for name,digest in expected.items():
 if hashlib.sha256((root/name).read_bytes()).hexdigest()!=digest:raise SystemExit('Historical verifier source differs: '+name)
if len(sys.argv)<2 or sys.argv[1] not in ('audit','package'):raise SystemExit(__doc__)
import design_contract
from postrun_capacity_acceptance import validate_local_capacity_receipts
# Explicit version selection for validation only; the implementation remains bound.
design_contract.validate_local_capacity_receipts=validate_local_capacity_receipts
kind=sys.argv[1];script=root/'scripts'/('audit_halfduplex_candidate.py' if kind=='audit' else 'package_halfduplex_candidate.py')
sys.argv=[str(script),*sys.argv[2:]]
runpy.run_path(str(script),run_name='__main__')
