import unittest

from fastapi.testclient import TestClient

from api import app

SAMPLE = dict(age='44.0', sex='1', hypertension='0', heart_disease='0', ever_married='1', work_type='4',
              Residence_type='1', avg_glucose_level='225.0', bmi='34.0', smoking_status='1')


class StrokeApi(unittest.TestCase):
    client = TestClient(app)

    def test_same_request_as_the_app(self):
        response = self.client.post('/items/result', json=SAMPLE)
        self.assertEqual(response.status_code, 200)
        self.assertIn(response.json()['result'], (0, 1))

    def test_missing_field(self):
        self.assertEqual(self.client.post('/items/result', json={'age': '44'}).status_code, 422)


if __name__ == '__main__':
    unittest.main()
