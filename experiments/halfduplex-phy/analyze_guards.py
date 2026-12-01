#!/usr/bin/env python3
"""Re-read exact local PEX waveforms for continuous-high direction guards."""
from pathlib import Path
import json,hashlib
P=Path(__file__).resolve().parent
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
report={}
for label in ['transient-pex','transient-pex-selfecho']:
    base=P/'build'/label;s=json.loads((base/'summary.json').read_text());worst=10;case=None;wave_hashes={}
    for result in s['results']:
        wave=base/result['name']/'wave.dat';digest=sha(wave);assert digest==result['wave_sha256'];wave_hashes[result['name']]=digest
        lines=wave.read_text().splitlines()
        names=lines[0].split();indices=[i for i,n in enumerate(names) if n in ['v(qa)','v(qb)']]
        assert len(indices)==(1 if label.endswith('selfecho') else 2)
        events=[20e-6,360e-6] if label.endswith('selfecho') else [20e-6,360e-6,400e-6,740e-6]
        for line in lines[1:]:
            fields=line.split();time=float(fields[0])
            if any(event-1e-9<=time<=event+19e-6 for event in events):
                value=min(float(fields[i])/result['supply_V'] for i in indices)
                if value<worst:worst=value;case=result['name']
    report[label]={'minimum_receiver_output_fraction_VDD_during_all_direction_guards':worst,'worst_case':case,'continuous_high_threshold':.8,'passed':worst>=.8,'source_summary_sha256':sha(base/'summary.json'),'analyzer_sha256':sha(Path(__file__)),'waveform_sha256':wave_hashes,'scope':'All waveform samples through19us after each enable/release, every receiver output; not a new simulation.'}
assert all(r['passed'] for r in report.values())
(P/'build/continuous-guard-readback.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
