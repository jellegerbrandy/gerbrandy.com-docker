#
# copyright Gerbrandy SRL
# www.gerbrandy.com
# 2015-...
#


from modeltranslation.translator import translator, TranslationOptions
from gerbrandy import models


class PageTranslationOptions(TranslationOptions):
    fields = ('title', 'description', 'content', 'image_caption', 'image_description_caption', 'meta_keywords', 'meta_description',)

translator.register(models.Page, PageTranslationOptions)
