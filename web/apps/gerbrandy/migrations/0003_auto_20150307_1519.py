# -*- coding: utf-8 -*-
from __future__ import unicode_literals

from django.db import models, migrations
import tinymce.models


class Migration(migrations.Migration):

    dependencies = [
        ('gerbrandy', '0002_auto_20150307_1043'),
    ]

    operations = [
        migrations.AddField(
            model_name='page',
            name='content_en',
            field=tinymce.models.HTMLField(null=True, verbose_name=b'Content', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='content_it',
            field=tinymce.models.HTMLField(null=True, verbose_name=b'Content', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='description_en',
            field=models.TextField(null=True, verbose_name=b'Description', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='description_it',
            field=models.TextField(null=True, verbose_name=b'Description', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='title_en',
            field=models.CharField(max_length=255, null=True, verbose_name=b'Title'),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='title_it',
            field=models.CharField(max_length=255, null=True, verbose_name=b'Title'),
            preserve_default=True,
        ),
    ]
