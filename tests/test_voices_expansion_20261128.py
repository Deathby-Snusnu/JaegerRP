"""Static compatibility contracts for additive spell/ambient voice packs."""
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LANGS = ("deDE", "enUS", "frFR")
SPELLS = ["MEND_PET","CALL_PET","SERPENT_STING","AUTO_SHOT","BESTIAL_WRATH"]
AMBIENT = ["PET","BOW","FIREARM"]
VERSION = "0.6.1"

class ExpandedVoices(unittest.TestCase):
    def test_toc_load_order(self):
        toc = (ROOT / "JaegerRP.toc").read_text(encoding="utf-8")
        self.assertIn("## Version: " + VERSION, toc)
        for lang in LANGS:
            base = "locales/" + lang + "/Expansion.lua"
            added = "locales/" + lang + "/VoicesExpansion.lua"
            entries = toc.replace(chr(92), "/")
            self.assertIn(base, entries)
            self.assertIn(added, entries)
            self.assertLess(entries.index(base), entries.index(added))

    def test_trilingual_existing_keys_and_content(self):
        for lang in LANGS:
            with self.subTest(lang=lang):
                directory = ROOT / "locales" / lang
                data = (directory / "VoicesExpansion.lua").read_text(encoding="utf-8")
                spell_source = (directory / "Texts.lua").read_text(encoding="utf-8")
                ambient_source = (directory / "Ambient.lua").read_text(encoding="utf-8")
                self.assertIn("local function append(pool, additions, targetPool)", data)
                self.assertNotIn("SendChatMessage", data)
                self.assertNotIn("COMBAT_LOG_EVENT_UNFILTERED", data)
                for key in SPELLS:
                    self.assertRegex(spell_source, r"\b" + key + r"\s*=\s*\{")
                    self.assertIn("append(root.texts." + key + ".gruppe,", data)
                for key in AMBIENT:
                    self.assertRegex(ambient_source, r"\b" + key + r"\s*=\s*\{")
                    self.assertIn("append(root.ambient." + key + ",", data)
                voice_lines = []
                for line in data.splitlines():
                    if line.startswith("append(root.") or line.startswith("local petLines ="):
                        voice_lines.extend(re.findall(r'"([^"]+)"', line))
                self.assertEqual(len(voice_lines), 16)
                self.assertEqual(len(voice_lines), len(set(voice_lines)))
                self.assertEqual(sum(s.startswith("*") for s in voice_lines), 8)
                for line in voice_lines:
                    self.assertLessEqual(len(line.encode("utf-8")), 255)
                    self.assertNotIn("%s", line)
                    self.assertEqual(line.startswith("*"), line.endswith("*"))

if __name__ == "__main__":
    unittest.main()
