"""Basic tests supplied by the application developer."""

from app.main import app


def test_home_returns_application_information():
    client = app.test_client()
    response = client.get("/")

    assert response.status_code == 200
    data = response.get_json()
    assert data["application"] == "docker-developer-handover"
    assert data["message"] == "Application is running"


def test_health_returns_ok():
    client = app.test_client()
    response = client.get("/health")

    assert response.status_code == 200
    assert response.get_data(as_text=True) == "OK"
