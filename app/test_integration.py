import unittest
from app import app

class TestIntegration(unittest.TestCase):

    def setUp(self):
        self.client = app.test_client()

    def test_full_flow(self):
        res = self.client.get('/health')
        self.assertEqual(res.status_code, 200)

    def test_api_response(self):
        res = self.client.get('/health')
        self.assertIn("status", res.get_json())

if __name__ == '__main__':
    unittest.main()