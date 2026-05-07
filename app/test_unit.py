import unittest
from app import app

class TestUnit(unittest.TestCase):

    def setUp(self):
        self.client = app.test_client()

    def test_health_status(self):
        res = self.client.get('/health')
        self.assertEqual(res.status_code, 200)

    def test_health_response(self):
        res = self.client.get('/health')
        self.assertIn("OK", str(res.data))

    def test_route_exists(self):
        res = self.client.get('/health')
        self.assertTrue(res)

    def test_content_type(self):
        res = self.client.get('/health')
        self.assertEqual(res.content_type, 'application/json')

    def test_json(self):
        res = self.client.get('/health')
        self.assertTrue(res.is_json)

if __name__ == '__main__':
    unittest.main()