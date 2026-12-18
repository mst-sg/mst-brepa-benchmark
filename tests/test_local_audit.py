import tempfile
import unittest
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from audit_step_folder_local import audit_folder, inspect_step_file

SAMPLE_STEP_A = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('STEP AP214'),'2;1');
FILE_NAME('part_a.step','2026-12-18T00:00:00',('Engineer'),('MST'),'SOLIDWORKS 2024','SOLIDWORKS 2024','');
FILE_SCHEMA(('AUTOMOTIVE_DESIGN'));
ENDSEC;
DATA;
#10=MANIFOLD_SOLID_BREP('Block',#11);
#12=ADVANCED_FACE('',(),#20,.T.);
#13=ADVANCED_FACE('',(),#21,.T.);
#20=PLANE('',#30);
#21=CYLINDRICAL_SURFACE('',#31,5.0);
#40=CIRCLE('',#31,5.0);
#41=EDGE_CURVE('',#50,#51,#40,.T.);
ENDSEC;
END-ISO-10303-21;
"""

SAMPLE_STEP_B_RENAMED = SAMPLE_STEP_A.replace("part_a.step", "supplier_xyz_9981.step").replace("Block", "RenamedBody")


class TestLocalStepAudit(unittest.TestCase):
    def test_detects_origin_and_topological_duplicate(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            p1 = root / "PN-1001.step"
            p2 = root / "PN-2002_copy.step"
            p3 = root / "PN-3003_renamed.stp"
            p1.write_text(SAMPLE_STEP_A, encoding="utf-8")
            p2.write_text(SAMPLE_STEP_A, encoding="utf-8")
            p3.write_text(SAMPLE_STEP_B_RENAMED, encoding="utf-8")

            info = inspect_step_file(p1)
            self.assertEqual(info["cad_system"], "SOLIDWORKS")
            self.assertEqual(info["solids"], 1)
            self.assertEqual(info["faces"], 2)
            self.assertEqual(info["planes"], 1)
            self.assertEqual(info["cylinders"], 1)

            rep = audit_folder(root, cost_per_duplicate_usd=1000)
            self.assertEqual(rep["network_calls"], 0)
            self.assertEqual(rep["total_step_files"], 3)
            self.assertEqual(rep["exact_redundant_files"], 1)
            self.assertEqual(rep["topological_redundant_candidates"], 2)
            self.assertEqual(rep["estimated_annual_savings_usd"], 2000)


if __name__ == "__main__":
    unittest.main()
