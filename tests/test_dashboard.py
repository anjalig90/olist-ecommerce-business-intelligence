from pathlib import Path
import unittest
from streamlit.testing.v1 import AppTest

APP = Path(__file__).resolve().parents[1] / "dashboards" / "app.py"
PAGES = ["Executive", "Finance", "Customers", "Products", "Sellers", "Operations", "Experience", "Forecast", "Geography", "Quality"]

class DashboardTest(unittest.TestCase):
    def test_all_pages(self):
        for page in PAGES:
            with self.subTest(page=page):
                app = AppTest.from_file(str(APP), default_timeout=60).run()
                self.assertEqual(len(app.exception), 0)
                app.sidebar.radio[0].set_value(page).run()
                self.assertEqual(len(app.exception), 0, str(app.exception))
                self.assertGreaterEqual(len(app.metric), 4)

if __name__ == "__main__":
    unittest.main()
