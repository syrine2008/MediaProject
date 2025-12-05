from django.urls import path
from .views import  healthcheck, version
# from .views import upload_image



urlpatterns = [
     #  path('ping/', ping, name='ping'),
      path('healthcheck', healthcheck, name='healthcheck'),
      path('version', version, name='version'),
      # path("upload-image", upload_image, name="upload-image"),



]
