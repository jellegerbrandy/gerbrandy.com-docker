# -*- coding: utf-8 -*-
from __future__ import unicode_literals

from django.db import models, migrations


class Migration(migrations.Migration):

    dependencies = [
        ('gerbrandy', '0006_auto_20150308_1956'),
    ]

    operations = [
        migrations.RemoveField(
            model_name='page',
            name='content_nl',
        ),
        migrations.RemoveField(
            model_name='page',
            name='subtitle_nl',
        ),
        migrations.RemoveField(
            model_name='page',
            name='title_nl',
        ),
        migrations.AddField(
            model_name='page',
            name='priority',
            field=models.IntegerField(null=True, blank=True),
            preserve_default=True,
        ),
    ]
