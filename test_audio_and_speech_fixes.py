"""
test_audio_and_speech_fixes.py
Verifies:
1. CO/Co/co -> Company (while preserving Co-op / co-operative / co-partners)
2. Enhanced Rupees, equals (=, <=, >=, !=), arrows (->), units, and durations
3. Bare Act inclusion by default + user-selectable parts in /api/audio/synthesize
4. UI controls in section.html, chapter.html, and base.html
5. Live Neerja Expressive & Prabhat audio synthesis
"""

import unittest
from fastapi.testclient import TestClient

import api
import audio_generator
import speech_cleaner
import vault_service


class TestSpeechCleanerEnhancements(unittest.TestCase):
    def test_co_becomes_company_without_breaking_coop(self) -> None:
        raw = (
            "FOREIGN CO = Incorporated outside India; PRIVATE CO (R-L-P); "
            "Listed co Rs. 5 Lakhs / Other co Rs. 1 Lakh; Salomon & Co. Ltd.; "
            "Registrar of Co-operative Societies and co-op bank and co-partners."
        )
        out = speech_cleaner.advanced_legal_speech_cleaner(raw)
        self.assertIn("FOREIGN Company is equal to", out)
        self.assertIn("PRIVATE Company", out)
        self.assertIn("Listed Company Rupees 5 Lakh", out)
        self.assertIn("Other Company Rupees 1 Lakh", out)
        self.assertIn("Salomon and Company Limited", out)
        self.assertIn("Co-operative Societies", out)
        self.assertIn("co-op bank", out)
        self.assertIn("co-partners", out)

    def test_multiple_rupee_amounts_and_commas(self) -> None:
        raw = (
            "Sec 2(85) Small Company has capital <= Rs. 10 crore and turnover <= Rs. 100 crore. "
            "Sec 135: Net Worth >= Rs. 500 Cr, OR Turnover >= Rs. 1,000 Cr, OR Net Profit >= Rs. 5 Cr. "
            "Slab: Rs. 4L–8L: 5% | Penalty: Co 1L-3L (+50K/day) and Rs. 10/page."
        )
        out = speech_cleaner.advanced_legal_speech_cleaner(raw)
        self.assertIn("Rupees 10 Crore", out)
        self.assertIn("Rupees 100 Crore", out)
        self.assertIn("Rupees 500 Crore", out)
        self.assertIn("Rupees 1,000 Crore", out)
        self.assertIn("Rupees 5 Crore", out)
        self.assertIn("Rupees 4 Lakh to Rupees 8 Lakh", out)
        self.assertIn("1 Lakh to 3 Lakh", out)
        self.assertIn("plus 50 Thousand per day", out)
        self.assertIn("Rupees 10 per page", out)

    def test_operators_arrows_and_durations(self) -> None:
        raw = (
            "Private -> Public = Special Resolution; x != y; "
            "Transfer = 1m, Shares = 2m, Debentures = 6m; 30d + 60d; Sec 80D and Rule 3D."
        )
        out = speech_cleaner.advanced_legal_speech_cleaner(raw)
        self.assertNotIn("more than", out)
        self.assertIn("Private, then Public is equal to Special Resolution", out)
        self.assertIn("is not equal to", out)
        self.assertIn("1 month", out)
        self.assertIn("2 months", out)
        self.assertIn("6 months", out)
        self.assertIn("30 days plus 60 days", out)
        self.assertIn("Section 80D", out)
        self.assertIn("Rule 3 D", out)


class TestBareActAndAudioChoiceAPI(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.client = TestClient(api.app)
        cls.sec = vault_service.get_section_detail(1)
        assert cls.sec is not None

    def test_default_script_includes_bare_act_and_analysis_and_hooks(self) -> None:
        default_parts = api._parse_audio_parts(None)
        script = api._build_section_speech_text(self.sec, default_parts)
        self.assertIn("Statutory Bare Act.", script)
        if self.sec.get("bare_act_text"):
            self.assertIn(self.sec["bare_act_text"][:40], script)
        if self.sec.get("key_provisions"):
            self.assertIn("Summary and Legal Analysis.", script)
            self.assertIn(self.sec["key_provisions"][:40], script)

    def test_user_selectable_parts_filtering(self) -> None:
        bare_only = api._build_section_speech_text(self.sec, api._parse_audio_parts("bare_act"))
        self.assertIn("Statutory Bare Act.", bare_only)
        self.assertNotIn("Summary and Legal Analysis.", bare_only)
        self.assertNotIn("Memory Hook:", bare_only)

        summary_only = api._build_section_speech_text(self.sec, api._parse_audio_parts("analysis"))
        self.assertNotIn("Statutory Bare Act.", summary_only)
        self.assertIn("Summary and Legal Analysis.", summary_only)

    def test_invalid_parts_rejected_with_422(self) -> None:
        resp = self.client.get("/api/audio/synthesize?section_id=1&voice=neerja&parts=invalid_part")
        self.assertEqual(resp.status_code, 422)

    def test_section_page_exposes_audio_choice_controls(self) -> None:
        resp = self.client.get(self.sec["url"])
        self.assertEqual(resp.status_code, 200)
        html = resp.text
        self.assertIn('id="sec-audio-scope"', html)
        self.assertIn('data-audio-part="bare_act"', html)
        self.assertIn('id="audio-dock-parts"', html)
        self.assertIn("Listen (Neerja)", html)
        self.assertIn("Listen (Prabhat)", html)

    def test_live_audio_synthesis_neerja_and_prabhat_with_parts(self) -> None:
        self.assertEqual(audio_generator.VOICE_PRIMARY, "en-IN-NeerjaExpressiveNeural")
        r_bare_n = self.client.get("/api/audio/synthesize?section_id=1&voice=neerja&parts=bare_act")
        self.assertEqual(r_bare_n.status_code, 200, r_bare_n.text)
        self.assertTrue(r_bare_n.headers["content-type"].startswith("audio/mpeg"))
        self.assertGreater(len(r_bare_n.content), 1500)

        r_full_p = self.client.get(
            "/api/audio/synthesize?section_id=1&voice=prabhat&parts=bare_act,analysis,hooks"
        )
        self.assertEqual(r_full_p.status_code, 200, r_full_p.text)
        self.assertTrue(r_full_p.headers["content-type"].startswith("audio/mpeg"))
        self.assertGreater(len(r_full_p.content), 1500)
        self.assertNotEqual(r_bare_n.content, r_full_p.content)


if __name__ == "__main__":
    unittest.main()
