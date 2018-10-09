# -*- coding: utf-8 -*-
from __future__ import unicode_literals

from django.db import models, migrations


class Migration(migrations.Migration):

    dependencies = [
        ('gerbrandy', '0001_initial'),
    ]

    operations = [
        migrations.AddField(
            model_name='page',
            name='image',
            field=models.ImageField(upload_to=b'', blank=True),
            preserve_default=True,
        ),
        migrations.AddField(
            model_name='page',
            name='subtitle',
            field=models.CharField(max_length=255, verbose_name=b'Subtitle', blank=True),
            preserve_default=True,
        ),
        migrations.AlterField(
            model_name='page',
            name='tags',
            field=models.ManyToManyField(to='gerbrandy.Tag', blank=True),
            preserve_default=True,
        ),
    ]
