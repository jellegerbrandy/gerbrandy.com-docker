#
# copyright Gerbrandy SRL
# www.gerbrandy.com
# 2015-...
#


from django.contrib import admin

from gerbrandy import models

from modeltranslation.admin import TranslationAdmin


class PageAdmin(TranslationAdmin):
    list_display = ['__unicode__', 'priority', 'print_tags']

    def print_tags(self, obj):
        return ', '.join(tag.name for tag in obj.tags.all())


admin.site.register(models.Page, PageAdmin)
admin.site.register(models.Tag)
