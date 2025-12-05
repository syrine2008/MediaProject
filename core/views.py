
from django.http import JsonResponse
from rest_framework.response import Response
from drf_spectacular.utils import extend_schema
from rest_framework.decorators import api_view, parser_classes
# from .imageKit import upload_to_imagekit
from rest_framework.parsers import MultiPartParser
import http.client
from django.conf import settings


# @extend_schema(methods=["GET"], description="Ping endpoint")
# @api_view(["GET"])
# def ping(request):
#     return Response({'message': 'pong'})

@extend_schema(methods=["GET"])
@api_view(["GET"])
def healthcheck(request):
    return Response({'message': 'pong'})


@extend_schema(methods=["GET"], description="Retourne la version de l'API")
@api_view(["GET"])
def version(request):
    return Response({'version': '1.0.0'})



@extend_schema(
    summary="Upload image",
    request={
        "multipart/form-data": {
            "type": "object",
            "properties": {
                "image": {"type": "string", "format": "binary"}
            },
            "required": ["image"]
        }
    },
    responses={200: dict},
)
@api_view(["POST"])
@parser_classes([MultiPartParser])
def upload_image(request):
    
    # file = request.FILES.get("image")

    # upload = upload_to_imagekit(
    #     file=file,
    #     file_name=file.name,
    # )

    return Response({
        "success": True,
        # "file_name": upload.name,
        # "full_path":upload.url       
    })

