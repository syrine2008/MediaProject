
from rest_framework.response import Response
from drf_spectacular.utils import extend_schema
from rest_framework.decorators import api_view

@extend_schema(methods=["GET"], description="Ping endpoint")
@api_view(["GET"])
def ping(request):
    return Response({'message': 'pong'})

