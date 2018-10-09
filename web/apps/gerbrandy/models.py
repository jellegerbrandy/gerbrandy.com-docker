#
# copyright Gerbrandy SRL
# www.gerbrandy.com
#


from django.db import models
from tinymce.models import HTMLField

from utils import sluggify


class Page(models.Model):
    """A page on the website
    """

    title = models.CharField(('Title'), max_length=255)
    subtitle = models.CharField(('Subtitle'), max_length=255, blank=True)
#   description = models.TextField(('Description'), blank=True)
    content = models.TextField(('Content'), blank=True)
#     content = HTMLField(('Content'), blank=True)
    slug = models.CharField(('Slug'), max_length=100, blank=True)  # defined the URL where this page can be found
    tags = models.ManyToManyField('Tag', blank=True)
    image = models.ImageField(blank=True)
    priority  = models.IntegerField(blank=True, null=True)

    class Meta:
        verbose_name = ("Page")
        verbose_name_plural = ("Pages")
        ordering = ['priority', 'title', 'slug']

    def __unicode__(self):
        return u'{self.title} [{self.slug}]'.format(self=self)

    def save(self, *args, **kwargs):
        if not self.slug:
            self.slug = sluggify(self.title)
        super(Page, self).save(*args, **kwargs)


class Tag(models.Model):
    name = models.CharField(max_length=255)

    def __unicode__(self):
        return 'Tag "{self.name}"'.format(self=self)


