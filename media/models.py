from django.db import models

class Media(models.Model):
    title = models.CharField(max_length=255)
    description = models.TextField(blank=True)

    def __str__(self):
        return self.title
    
    
class MediaDetail(models.Model):
    media = models.OneToOneField(Media, on_delete=models.CASCADE, related_name='detail')
    genre = models.CharField(max_length=100, blank=True)
    type = models.CharField(max_length=100, blank=True)

    def __str__(self):
        return f"Details of {self.media.title}"    