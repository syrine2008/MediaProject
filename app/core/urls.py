from django.urls import path

from app.core.views import ping



urlpatterns = [
      path('ping/', ping, name='ping'),
]
