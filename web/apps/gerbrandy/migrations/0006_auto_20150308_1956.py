# -*- coding: utf-8 -*-
from __future__ import unicode_literals

from django.db import models, migrations


class Migration(migrations.Migration):

    dependencies = [
        ('gerbrandy', '0005_auto_20150307_1625'),
    ]

    operations = [
        migrations.RemoveField(
            model_name='page',
            name='description',
        ),
        migrations.RemoveField(
            model_name='page',
            name='description_en',
        ),
        migrations.RemoveField(
            model_name='page',
            name='description_it',
        ),
        migrations.RemoveField(
            model_name='page',
            name='description_nl',
        ),
    ]
