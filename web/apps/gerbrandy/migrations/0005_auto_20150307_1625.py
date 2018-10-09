# -*- coding: utf-8 -*-
from __future__ import unicode_literals

from django.db import models, migrations
import tinymce.models


class Migration(migrations.Migration):

    dependencies = [
        ('gerbrandy', '0004_auto_20150307_1520'),
    ]

    operations = [
        migrations.AddField(
            model_name='page',
            name='content_nl',
            field=tinymce.models.HTMLField(null=True, verbose_name=b'Content', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='description_nl',
            field=models.TextField(null=True, verbose_name=b'Description', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='subtitle_nl',
            field=models.CharField(max_length=255, null=True, verbose_name=b'Subtitle', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='title_nl',
            field=models.CharField(max_length=255, null=True, verbose_name=b'Title'),
            preserve_default=True,
        ),
    ]
